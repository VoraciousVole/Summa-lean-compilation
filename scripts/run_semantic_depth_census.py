#!/usr/bin/env python3
"""Machine-computed Semantic Depth & Deductive Coupling Census across all 132 Authentic ST QuestionBlocks."""
from __future__ import annotations

import json
import pathlib
import re
from collections import Counter, defaultdict
from typing import Dict, List, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
SCHEDULE_PATH = REPO_ROOT / "data" / "graph" / "phase3_schedule.json"
OUT_PATH = REPO_ROOT / "data" / "graph" / "semantic_depth_census.json"


def strip_lean_comments(src: str) -> str:
    """Strip nested block comments (/- ... -/) and line comments (-- ...) while preserving newlines."""
    out: List[str] = []
    i = 0
    n = len(src)
    depth = 0
    in_str = False
    while i < n:
        ch = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if depth > 0:
            if ch == "/" and nxt == "-":
                depth += 1
                i += 2
            elif ch == "-" and nxt == "/":
                depth -= 1
                i += 2
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
        elif in_str:
            out.append(" ")
            if ch == "\\" and i + 1 < n:
                out.append(" ")
                i += 2
            elif ch == '"':
                in_str = False
                i += 1
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
        else:
            if ch == "/" and nxt == "-":
                depth = 1
                i += 2
            elif ch == "-" and nxt == "-":
                while i < n and src[i] != "\n":
                    i += 1
            elif ch == '"':
                in_str = True
                out.append(" ")
                i += 1
            else:
                out.append(ch)
                i += 1
    return "".join(out)


def extract_state_structure(clean: str) -> Tuple[str, bool, List[Tuple[str, str]]]:
    """Extract primary *State structure name, whether it has a Type carrier, and its (field_name, field_type) list."""
    # Match structure FooState ... where
    m = re.search(r"(?m)^structure\s+(\w+State)\b([^\n]*)\bwhere\s*$", clean)
    if not m:
        # Try multiline header up to where
        m = re.search(r"(?ms)^structure\s+(\w+State)\b(.*?)\bwhere\s*$", clean)
    if not m:
        return ("", False, [])
    sname = m.group(1)
    header = m.group(2)
    has_type_param = bool(re.search(r":\s*Type\b", header))

    # Extract indented body after `where`
    start = m.end()
    lines = clean[start:].splitlines()
    fields: List[Tuple[str, str]] = []
    cur_name = ""
    cur_type_parts: List[str] = []

    def flush() -> None:
        nonlocal cur_name, cur_type_parts
        if cur_name:
            fields.append((cur_name, " ".join(cur_type_parts).strip()))
            cur_name = ""
            cur_type_parts = []

    for ln in lines:
        if not ln.strip():
            continue
        # Top-level declaration ends structure
        if not ln.startswith(" ") and not ln.startswith("\t"):
            break
        # Check if new field at 2-space indent: `  fieldName : TypeExpr`
        fm = re.match(r"^[ \t]{1,4}([A-Za-z_][A-Za-z0-9_']*)\s*:\s*(.*)$", ln)
        if fm and not ln.strip().startswith("deriving "):
            flush()
            cur_name = fm.group(1)
            cur_type_parts = [fm.group(2).strip()]
        elif cur_name:
            if ln.strip().startswith("deriving "):
                flush()
                break
            cur_type_parts.append(ln.strip())
    flush()

    has_type_field = any(re.fullmatch(r"Type(?:\s+\d+)?", ft) for _, ft in fields)
    return (sname, has_type_param or has_type_field, fields)


def classify_field(fname: str, ftype: str) -> str:
    """Return 'ip', 'bare_prop', or 'rich'."""
    if fname == "ip" or "ImplicitPremises" in ftype:
        return "ip"
    ft = re.sub(r"\s+", " ", ftype).strip()
    if ft == "Prop":
        return "bare_prop"
    return "rich"


def analyze_disputatio(clean: str, num_articles: int, num_non_bij: int) -> Dict[str, object]:
    has_option_mode = bool(re.search(r"Option\s+\w*(?:Modus|Status|Dispositio|Relatio|Responsio)", clean))
    has_none_guard = bool(re.search(r"=\s*none\b", clean))
    has_iff_guard = bool(re.search(r"disputatio\w*[^\n]*↔|resolvit\w*[^\n]*↔", clean))
    has_neg_guard = bool(re.search(r"¬\s*M\.(?:disputatio|resolvit|directe|estArticulusNonBijectivus)", clean))
    has_schema_fin = bool(re.search(r"\bSchemaDisputatio\b|\bStructuraDisputationis\b|\bFin\s+\d+", clean))

    if has_option_mode and has_none_guard:
        encoding = "OPTION_TOTAL_NEG_GUARDED"
    elif has_iff_guard or (has_schema_fin and has_neg_guard):
        encoding = "CLOSED_OR_IFF_NEG_GUARDED"
    elif has_neg_guard:
        encoding = "OPEN_PROP_WITH_NEG_GUARD"
    elif has_schema_fin:
        encoding = "CLOSED_FIN_NO_NEG_GUARD"
    else:
        encoding = "POSITIVE_ONLY_OPEN_PROP"

    # Estimate per-article disputatio predicate coverage
    disp_defs = set(re.findall(r"(?m)^(?:private\s+)?def\s+(?:disputatio|disp)_(?:[A-Za-z0-9_]+)", clean))
    art_disp_refs = set(re.findall(r"\b(?:disputatio|disp)_(?:[A-Z]+_)?q\d+_a\d+\b", clean))
    id_refs = set(re.findall(r"\bid_(?:I|I_II|II_II|III)_q\d+_a\d+\b", clean))
    est_covered = max(len(art_disp_refs), len(id_refs))
    if est_covered >= num_articles:
        coverage = "ALL_ARTICLES"
    elif est_covered > max(num_non_bij, 0):
        coverage = "PARTIAL_ARTICLES"
    else:
        coverage = "NON_BIJ_LANDMARKS_ONLY"

    return {
        "encoding": encoding,
        "coverage": coverage,
        "estimated_articles_constrained": min(est_covered, num_articles),
        "has_option_none_guard": has_option_mode and has_none_guard,
        "has_neg_guard": has_neg_guard or has_none_guard or has_iff_guard,
    }


def analyze_theorems_and_ip(clean_adj: str, clean_ip: str) -> Dict[str, object]:
    # Extract thm_* declarations in Adjudicated
    thm_matches = list(re.finditer(r"(?m)^theorem\s+(thm_\w+)\b", clean_adj))
    thm_count = len(thm_matches)
    thm_uses_bridge = 0
    thm_uses_ip = 0
    thm_pure_proj = 0

    for idx, m in enumerate(thm_matches):
        start = m.start()
        end = thm_matches[idx + 1].start() if idx + 1 < thm_count else len(clean_adj)
        chunk = clean_adj[start:end]
        # Split signature vs proof body at `:=`
        parts = chunk.split(":=", 1)
        body = parts[1] if len(parts) > 1 else ""
        if "bridge_ip_" in body:
            thm_uses_bridge += 1
        if ".ip" in body or "rb_ip" in body or "bridge_ip_" in body:
            thm_uses_ip += 1
        # Pure projection heuristic: proof body has no bridge_ip_, no intro/cases/match/omega/decide/simp/rw/constructor/obtain/rcases-with-deduction
        if (
            "bridge_ip_" not in body
            and not re.search(r"\b(intro|cases|match|omega|decide|simp|rw|induction|refine|obtain)\b", body)
            and re.search(r"\b(exact|hB\.\d|⟨)", body)
        ):
            thm_pure_proj += 1

    # Analyze ImplicitPremises file
    ip_bridge_theorems = re.findall(r"(?m)^(?:theorem|def)\s+(bridge_ip_\w+)\b", clean_ip)
    ip_bridge_fields = re.findall(r"(?m)^\s+(bridge_ip_\w+)\s*:", clean_ip)
    ip_prop_slots = re.findall(r"(?m)^\s+(ip_\w+|IP_\w+)\s*:\s*Prop\b", clean_ip)
    # Count how many bridge_ip_* declarations contain ∀ or ∃ or Kernel record quantifiers
    ip_quantified_bridges = len(
        re.findall(r"bridge_ip_\w+[\s\S]{0,400}?(?:∀|∃|OntologiaPrima|OrdoModalis|QualifiedPred|DistinctioReEtRatione|SystemaTrinitarium|estLexVera|estTranssubstantiatioVera)", clean_ip)
    )

    return {
        "thm_count": thm_count,
        "thm_uses_bridge_ip": thm_uses_bridge,
        "thm_uses_ip": thm_uses_ip,
        "thm_pure_projection": thm_pure_proj,
        "thm_bridge_ratio": round(thm_uses_bridge / thm_count, 3) if thm_count else 0.0,
        "ip_prop_slots": len(ip_prop_slots),
        "ip_bridge_count": len(ip_bridge_theorems) + len(ip_bridge_fields),
        "ip_quantified_bridges": ip_quantified_bridges,
    }


def analyze_mutants(clean_mut: str, bare_prop_names: Set[str]) -> Dict[str, object]:
    ref_n = len(re.findall(r"(?m)^theorem\s+\w+_refuted\b", clean_mut))
    sat_matches = list(re.finditer(r"(?m)^theorem\s+(\w+_counterfeit_sat)\b", clean_mut))
    sat_n = len(sat_matches)
    single_prop_flips = 0
    for idx, m in enumerate(sat_matches):
        start = m.start()
        end = sat_matches[idx + 1].start() if idx + 1 < sat_n else len(clean_mut)
        body = clean_mut[start:end]
        # Find `{ base with field1 := ..., field2 := ... }`
        upd = re.search(r"\{\s*\w+\s+with\s+([^}]+)\}", body)
        if upd:
            updated_fields = re.findall(r"([A-Za-z_][A-Za-z0-9_']*)\s*:=", upd.group(1))
            if updated_fields and all(f in bare_prop_names for f in updated_fields):
                single_prop_flips += 1
    structural = max(0, sat_n - single_prop_flips)
    return {
        "mutants_refuted": ref_n,
        "mutants_counterfeit_sat": sat_n,
        "single_prop_flip_mutants": single_prop_flips,
        "structural_countermodel_mutants": structural,
        "structural_mutant_ratio": round(structural / sat_n, 3) if sat_n else 0.0,
    }


def assign_corridor(b: dict) -> str:
    qid = b["question_block_id"]
    part = b["part"]
    qs = b["questions"]
    if b["tier"] == 3:
        return "TIER3_S5_EXEGETICAL_HISTORICAL"
    if part == "I" and any(75 <= q <= 89 for q in qs):
        return "CORRIDOR_A_FACULTY_PSYCHOLOGY_TO_ACTION_CASUISTRY"
    if part == "I-II" and any(1 <= q <= 48 for q in qs):
        return "CORRIDOR_A_FACULTY_PSYCHOLOGY_TO_ACTION_CASUISTRY"
    if part == "I-II" and any(49 <= q <= 114 for q in qs):
        return "CORRIDOR_B_HABITS_VIRTUES_SIN_LAW_GRACE"
    if part == "II-II" and any(q in (1, 2, 3, 4, 17, 23, 24, 40, 47, 48, 49, 57, 58, 59, 60, 61, 64, 78, 110, 123, 141, 155) for q in qs):
        return "CORRIDOR_B_CASUISTRY_LANDMARKS_II_II"
    if part == "II-II":
        return "CORRIDOR_B_SPECIAL_MORALS_II_II"
    if part == "I" and any(1 <= q <= 26 for q in qs):
        return "CORRIDOR_C_METAPHYSICS_TO_INCARNATION_SACRAMENTS"
    if part == "III":
        return "CORRIDOR_C_METAPHYSICS_TO_INCARNATION_SACRAMENTS"
    return "CORRIDOR_D_TRINITY_CREATION_ANGELS_GOVERNANCE"


def main() -> int:
    sched = json.loads(SCHEDULE_PATH.read_text(encoding="utf-8"))
    blocks = sched["blocks"]
    records = []
    tier_depth_counts = Counter()
    part_depth_counts = defaultdict(Counter)
    corridor_depth_counts = defaultdict(Counter)
    disp_encoding_counts = Counter()
    disp_coverage_counts = Counter()

    tot_fields = 0
    tot_bare = 0
    tot_rich = 0
    tot_thm = 0
    tot_thm_bridge = 0
    tot_thm_proj = 0
    tot_mut_sat = 0
    tot_mut_flip = 0
    tot_mut_struct = 0

    for b in blocks:
        corridor = assign_corridor(b)
        if b["tier"] == 3:
            tp = REPO_ROOT / b["tier3_path"]
            clean_t3 = strip_lean_comments(tp.read_text(encoding="utf-8"))
            thm_n = len(re.findall(r"(?m)^theorem\s+", clean_t3))
            has_phys = "PhysicalCosmology" in clean_t3
            rec = {
                "question_block_id": b["question_block_id"],
                "part": b["part"],
                "tier": 3,
                "primary_register": b["primary_register"],
                "articles": b["articles"],
                "corridor": corridor,
                "depth_tier": "D0_TIER3_S5_STRUCTURAL",
                "tier3_theorems": thm_n,
                "tier3_has_physical_cosmology": has_phys,
            }
            records.append(rec)
            tier_depth_counts["D0_TIER3_S5_STRUCTURAL"] += 1
            part_depth_counts[b["part"]]["D0_TIER3_S5_STRUCTURAL"] += 1
            corridor_depth_counts[corridor]["D0_TIER3_S5_STRUCTURAL"] += 1
            continue

        adj_p = REPO_ROOT / b["adjudicated_path"]
        ip_p = REPO_ROOT / b["ip_path"]
        mut_p = REPO_ROOT / b["mutant_path"]

        clean_adj = strip_lean_comments(adj_p.read_text(encoding="utf-8"))
        clean_ip = strip_lean_comments(ip_p.read_text(encoding="utf-8"))
        clean_mut = strip_lean_comments(mut_p.read_text(encoding="utf-8"))

        sname, has_carrier, fields = extract_state_structure(clean_adj)
        bare_names: Set[str] = set()
        rich_n = 0
        bare_n = 0
        ip_field_n = 0
        for fn, ft in fields:
            c = classify_field(fn, ft)
            if c == "ip":
                ip_field_n += 1
            elif c == "bare_prop":
                bare_n += 1
                bare_names.add(fn)
            else:
                rich_n += 1
        doctrinal_fields = bare_n + rich_n
        rich_ratio = round(rich_n / doctrinal_fields, 3) if doctrinal_fields else 0.0
        bare_ratio = round(bare_n / doctrinal_fields, 3) if doctrinal_fields else 0.0

        disp = analyze_disputatio(clean_adj, b["articles"], len(b.get("non_bijective_st_ids", [])))
        thm_ip = analyze_theorems_and_ip(clean_adj, clean_ip)
        mut = analyze_mutants(clean_mut, bare_names)

        local_inductives = re.findall(r"(?m)^(?:private\s+)?(?:inductive|structure)\s+(\w+)", clean_adj)
        local_locus_carriers = [t for t in local_inductives if re.match(r"^(?:Locus|Subiectum|Obiectum|Candidatus)", t)]
        kernel_types_used = sorted(
            set(
                re.findall(
                    r"\b(OntologiaPrima|GradusEntis|OrdoModalis|QualifiedPred|DistinctioReEtRatione|PerSeNotumStatus|AnalogiaEntis|SystemaTrinitarium|Lex|GenusActus|StatusViae|MediumVirtutis|DerivatioLegis|SpeciesIuris|OrdoSacramentalis|PhysicalCosmology|CausalitasModus)\b",
                    clean_adj,
                )
            )
        )

        # Depth classification
        if rich_ratio >= 0.60 and (has_carrier or rich_n >= 10) and disp["has_neg_guard"]:
            depth_tier = "D3_FIRST_ORDER_DEEP"
        elif rich_ratio >= 0.25:
            depth_tier = "D2_MIXED_RELATIONAL"
        else:
            depth_tier = "D1_FLAT_PROP_BAG"

        tot_fields += doctrinal_fields
        tot_bare += bare_n
        tot_rich += rich_n
        tot_thm += thm_ip["thm_count"]
        tot_thm_bridge += thm_ip["thm_uses_bridge_ip"]
        tot_thm_proj += thm_ip["thm_pure_projection"]
        tot_mut_sat += mut["mutants_counterfeit_sat"]
        tot_mut_flip += mut["single_prop_flip_mutants"]
        tot_mut_struct += mut["structural_countermodel_mutants"]

        tier_depth_counts[depth_tier] += 1
        part_depth_counts[b["part"]][depth_tier] += 1
        corridor_depth_counts[corridor][depth_tier] += 1
        disp_encoding_counts[disp["encoding"]] += 1
        disp_coverage_counts[disp["coverage"]] += 1

        records.append(
            {
                "question_block_id": b["question_block_id"],
                "part": b["part"],
                "tier": b["tier"],
                "is_pilot": b["is_pilot"],
                "primary_register": b["primary_register"],
                "articles": b["articles"],
                "corridor": corridor,
                "depth_tier": depth_tier,
                "state_structure": sname,
                "has_type_carrier": has_carrier,
                "doctrinal_fields": doctrinal_fields,
                "bare_prop_fields": bare_n,
                "rich_fields": rich_n,
                "rich_ratio": rich_ratio,
                "bare_prop_ratio": bare_ratio,
                "disputatio": disp,
                "theorems_and_ip": thm_ip,
                "mutants": mut,
                "local_type_count": len(local_inductives),
                "local_locus_carriers": local_locus_carriers,
                "kernel_types_used": kernel_types_used,
            }
        )

    summary = {
        "total_authentic_blocks": len(blocks),
        "tier1_and_tier2_blocks": 116,
        "tier3_s5_blocks": 16,
        "depth_tier_counts": dict(tier_depth_counts),
        "depth_tier_by_part": {k: dict(v) for k, v in part_depth_counts.items()},
        "depth_tier_by_corridor": {k: dict(v) for k, v in corridor_depth_counts.items()},
        "aggregate_state_fields": {
            "total_doctrinal_fields": tot_fields,
            "bare_prop_fields": tot_bare,
            "rich_fields": tot_rich,
            "corpus_rich_ratio": round(tot_rich / tot_fields, 3) if tot_fields else 0.0,
            "corpus_bare_prop_ratio": round(tot_bare / tot_fields, 3) if tot_fields else 0.0,
        },
        "aggregate_theorems_and_ip": {
            "total_thm_declarations": tot_thm,
            "thm_invoking_bridge_ip": tot_thm_bridge,
            "thm_pure_projection": tot_thm_proj,
            "bridge_ip_invocation_ratio": round(tot_thm_bridge / tot_thm, 3) if tot_thm else 0.0,
        },
        "aggregate_disputatio": {
            "by_encoding": dict(disp_encoding_counts),
            "by_coverage": dict(disp_coverage_counts),
        },
        "aggregate_mutants": {
            "total_counterfeit_sat": tot_mut_sat,
            "single_prop_flip_mutants": tot_mut_flip,
            "structural_countermodel_mutants": tot_mut_struct,
            "structural_mutant_ratio": round(tot_mut_struct / tot_mut_sat, 3) if tot_mut_sat else 0.0,
        },
    }

    payload = {
        "schema_version": "1.0.0",
        "scope": "AUTHENTIC_ST_132_BLOCKS_2669_ARTICLES",
        "summary": summary,
        "blocks": records,
    }
    OUT_PATH.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2))
    print("\n--- Top 20 D3_FIRST_ORDER_DEEP blocks ---")
    d3 = [r for r in records if r["depth_tier"] == "D3_FIRST_ORDER_DEEP"]
    for r in sorted(d3, key=lambda x: (-x["rich_ratio"], -x["articles"]))[:20]:
        print(f"  {r['question_block_id']} (T{r['tier']}, {r['articles']}a): rich={r['rich_fields']}/{r['doctrinal_fields']} ({r['rich_ratio']}), carrier={r['has_type_carrier']}, disp={r['disputatio']['encoding']}, struct_mut={r['mutants']['structural_countermodel_mutants']}/{r['mutants']['mutants_counterfeit_sat']}")
    print(f"\n--- D1_FLAT_PROP_BAG count={tier_depth_counts['D1_FLAT_PROP_BAG']} (Tier-1 flats first) ---")
    d1 = [r for r in records if r["depth_tier"] == "D1_FLAT_PROP_BAG"]
    for r in sorted(d1, key=lambda x: (x["tier"], x["rich_ratio"], -x["articles"]))[:25]:
        print(f"  {r['question_block_id']} (T{r['tier']}, {r['articles']}a): rich={r['rich_fields']}/{r['doctrinal_fields']} ({r['rich_ratio']}), disp={r['disputatio']['encoding']}/{r['disputatio']['coverage']}, flip_mut={r['mutants']['single_prop_flip_mutants']}/{r['mutants']['mutants_counterfeit_sat']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
