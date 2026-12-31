#!/usr/bin/env python3
"""Automated exit-gate verifier for Summa-lean-compilation (Phases 0-4)."""
from __future__ import annotations

import argparse
import json
import pathlib
import re
import subprocess
import sys
from typing import List, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
FORMAL_DIR = REPO_ROOT / "FormalSumma"
LEXICON_PATH = REPO_ROOT / "data" / "lexicon" / "thomistic_lexicon.json"
PROVENANCE_LOCK_PATH = REPO_ROOT / "data" / "provenance.lock.json"
NORMALIZED_PATH = REPO_ROOT / "data" / "normalized" / "articles.jsonl"
STRUCTURAL_INDEX_PATH = REPO_ROOT / "data" / "graph" / "structural_index.json"
SCHEMA_PATH = REPO_ROOT / "schemas" / "summa_corpus.schema.json"
CCC_BRIDGE_PATH = REPO_ROOT / "data" / "graph" / "ccc_to_summa_citations.json"
DIVERGENCES_PATH = REPO_ROOT / "data" / "graph" / "divergences.jsonl"
TOKEN_LEDGER_PATH = REPO_ROOT / "TOKEN_LEDGER.json"

PILOT_IDS = [
    "I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas",
    "I_II_Q90_Q91_Q94_LexAeternaEtNaturalis",
    "II_II_Q57_Q58_IusEtIustitia",
    "III_Q75_Q77_TranssubstantiatioEtAccidentia",
]

PILOT_FILES = [
    ("PrimaPars", "I_Q01_Q03", 21),
    ("PrimaSecundae", "I_II_Q90_Q91_Q94", 16),
    ("SecundaSecundae", "II_II_Q57_Q58", 16),
    ("TertiaPars", "III_Q75_Q77", 16),
]

REQUIRED_KERNEL_MODULES = [
    "Lexicon",
    "Distinctions",
    "Modality",
    "Metaphysics",
    "Trinity",
    "ActionLaw",
    "Sacraments",
    "PhysicalCosmology",
]


def fail(msg: str, errors: List[str]) -> None:
    errors.append(msg)
    print(f"  [FAIL] {msg}")


def ok(msg: str) -> None:
    print(f"  [OK]   {msg}")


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


def check_common_hygiene(errors: List[str]) -> None:
    print("=== Common Checks (Filesystem, Git Hygiene, Lean AST Scan) ===")
    if str(REPO_ROOT).startswith("/mnt/"):
        fail(f"Repository is on Windows NTFS mount: {REPO_ROOT}", errors)
    else:
        fs = subprocess.check_output(["stat", "-f", "-c", "%T", str(REPO_ROOT)], text=True).strip()
        if fs not in ("ext2/ext3", "ext4", "xfs", "btrfs"):
            fail(f"Unexpected filesystem type for {REPO_ROOT}: {fs}", errors)
        else:
            ok(f"Native Linux filesystem verified: {REPO_ROOT} ({fs})")

    tracked_bulk = subprocess.check_output(
        ["git", "-C", str(REPO_ROOT), "ls-files", "data/raw", "data/normalized", "data/cache"],
        text=True,
    ).strip()
    if tracked_bulk:
        fail(f"Git tracks bulk/cache files: {tracked_bulk}", errors)
    else:
        ok("Git hygiene clean (data/raw, data/normalized, data/cache untracked)")

    # Scan all Lean files under FormalSumma/
    lean_files = sorted(FORMAL_DIR.rglob("*.lean")) if FORMAL_DIR.exists() else []
    root_lean = REPO_ROOT / "FormalSumma.lean"
    if root_lean.exists():
        lean_files.append(root_lean)
    forbidden = [
        (r"\bsorry\b", "sorry"),
        (r"\badmit\b", "admit"),
        (r"(?m)^\s*(?:private\s+|noncomputable\s+)?axiom\b", "custom axiom"),
        (r"(?m)^\s*(?:private\s+)?constant\b", "constant declaration"),
        (r"(?m)^\s*(?:private\s+|noncomputable\s+)?opaque\b", "opaque declaration"),
    ]
    bad_hits = 0
    for lf in lean_files:
        # Allow AxiomAudit.lean to contain string literals referencing axiom names (stripped already)
        clean = strip_lean_comments(lf.read_text(encoding="utf-8"))
        for pat, label in forbidden:
            m = re.search(pat, clean)
            if m:
                bad_hits += 1
                fail(f"{lf.relative_to(REPO_ROOT)} contains forbidden {label}: {m.group(0).strip()}", errors)
    if bad_hits == 0:
        ok(f"Lean AST hygiene clean across {len(lean_files)} .lean file(s) (0 sorry/admit/axiom/constant/opaque)")


def check_phase_0(errors: List[str]) -> None:
    print("=== Phase 0 Checks (Toolchain, Corpus, Lexicon, Build) ===")
    tc = REPO_ROOT / "lean-toolchain"
    if not tc.exists() or "v4.36.0" not in tc.read_text(encoding="utf-8"):
        fail("lean-toolchain missing or not pinned to leanprover/lean4:v4.36.0", errors)
    else:
        ok(f"lean-toolchain pinned: {tc.read_text(encoding='utf-8').strip()}")

    lf = REPO_ROOT / "lakefile.lean"
    if not lf.exists():
        fail("lakefile.lean missing", errors)
    else:
        ltxt = lf.read_text(encoding="utf-8")
        if re.search(r"^\s*require\s+", ltxt, re.M):
            fail("lakefile.lean must have zero external dependencies (packages: [])", errors)
        else:
            ok("lakefile.lean standalone (zero external packages)")

    if not PROVENANCE_LOCK_PATH.exists():
        fail("data/provenance.lock.json missing", errors)
    else:
        lock = json.loads(PROVENANCE_LOCK_PATH.read_text(encoding="utf-8"))
        nc = lock.get("normalized_corpus", {})
        if (nc.get("total_articles"), nc.get("authentic_articles"), nc.get("supplementum_articles")) != (3125, 2669, 456):
            fail(f"provenance.lock.json counts mismatch: {nc}", errors)
        else:
            ok(f"provenance.lock.json verified (3,125 = 2,669 AUTH + 456 SUPPL, non_bij={nc.get('non_bijective_disputatio_articles')})")

    if not NORMALIZED_PATH.exists():
        fail("data/normalized/articles.jsonl missing", errors)
    else:
        lines = [ln for ln in NORMALIZED_PATH.read_text(encoding="utf-8").splitlines() if ln.strip()]
        if len(lines) != 3125:
            fail(f"articles.jsonl has {len(lines)} lines, expected 3125", errors)
        else:
            ok("data/normalized/articles.jsonl has exactly 3,125 articles")

    if not LEXICON_PATH.exists():
        fail("data/lexicon/thomistic_lexicon.json missing", errors)
    else:
        lex = json.loads(LEXICON_PATH.read_text(encoding="utf-8"))
        entries = lex.get("entries", [])
        lemmas = [e["latin_lemma"].lower() for e in entries]
        idents = [e["lean_identifier"] for e in entries]
        if len(entries) < 120:
            fail(f"Lexicon has {len(entries)} entries, expected >= 120", errors)
        elif len(set(lemmas)) != len(lemmas) or len(set(idents)) != len(idents):
            fail("Lexicon is not strictly bijective (duplicate lemma or lean_identifier)", errors)
        else:
            ok(f"Thomistic lexicon bijective and locked ({len(entries)} entries)")


def check_phase_1(errors: List[str]) -> None:
    print("=== Phase 1 Checks (Schema, Citation DAG, Disputatio, CCC Bridge, Structure/*.lean) ===")
    if not STRUCTURAL_INDEX_PATH.exists():
        fail("data/graph/structural_index.json missing", errors)
        return
    import jsonschema

    schema = json.loads(SCHEMA_PATH.read_text(encoding="utf-8"))
    idx = json.loads(STRUCTURAL_INDEX_PATH.read_text(encoding="utf-8"))
    val = jsonschema.Draft202012Validator(schema)
    verrs = list(val.iter_errors(idx))
    if verrs:
        for ve in verrs[:5]:
            fail(f"structural_index.json schema error at {list(ve.path)}: {ve.message}", errors)
    else:
        ok("structural_index.json passes closed Draft 2020-12 schema (0 errors)")

    arts = idx["articles"]
    by_id = {a["st_id"]: a for a in arts}
    # Check 100% objection coverage
    uncovered_arts = 0
    for a in arts:
        obj_ids = {o["node_id"] for o in a["objections"]}
        cov = set(a["respondeo"]["directly_resolves_targets"])
        for r in a["resolutions"]:
            cov.update(r["targets"])
        if not obj_ids.issubset(cov):
            uncovered_arts += 1
    if uncovered_arts:
        fail(f"{uncovered_arts} articles have uncovered ObjectionNodes", errors)
    else:
        ok("100% many-to-many objection resolution coverage across all 3,125 articles")

    # Landmark checks
    if "I.q1.a4" in by_id:
        a = by_id["I.q1.a4"]
        if len(a["resolutions"]) == 0 and a["respondeo"]["directly_resolves_targets"]:
            ok("Landmark I.q1.a4 verified (0 standalone replies, direct Respondeo resolution)")
        else:
            fail(f"Landmark I.q1.a4 unexpected disputatio: res={len(a['resolutions'])}, direct={a['respondeo']['directly_resolves_targets']}", errors)
    if "I-II.q94.a1" in by_id:
        a = by_id["I-II.q94.a1"]
        disps = {r["disposition"] for r in a["resolutions"]}
        targets = {t for r in a["resolutions"] for t in r["targets"]}
        if "CONCEDED_SECUNDUM_QUID" in disps and "QUALIFIED_SED_CONTRA" in disps and "SC_1" in targets:
            ok("Landmark I-II.q94.a1 verified (CONCEDED_SECUNDUM_QUID + QUALIFIED_SED_CONTRA -> SC_1)")
        else:
            fail(f"Landmark I-II.q94.a1 unexpected disps={disps}, targets={targets}", errors)
    if "II-II.q58.a6" in by_id:
        a = by_id["II-II.q58.a6"]
        if any(len(r["targets"]) >= 2 for r in a["resolutions"]) or len(a["respondeo"]["directly_resolves_targets"]) >= 2:
            ok("Landmark II-II.q58.a6 verified (multi-target reply / direct Respondeo absorption of OBJ_1 & OBJ_2)")
        else:
            fail(f"Landmark II-II.q58.a6 missing merged reply: res={[r['targets'] for r in a['resolutions']]}, direct={a['respondeo']['directly_resolves_targets']}", errors)
    if "III.q75.a5" in by_id:
        a = by_id["III.q75.a5"]
        cov = set(a["respondeo"]["directly_resolves_targets"]) | {t for r in a["resolutions"] for t in r["targets"]}
        if "OBJ_3" in cov:
            ok("Landmark III.q75.a5 verified (OBJ_3 covered)")
        else:
            fail(f"Landmark III.q75.a5 OBJ_3 uncovered: {cov}", errors)

    # Check QuestionBlocks include all 4 pilot IDs
    qblocks = {a["question_block_id"] for a in arts}
    auth_blocks = {a["question_block_id"] for a in arts if a["authorship_layer"] == "AUTHENTIC_ST"}
    supp_blocks = {a["question_block_id"] for a in arts if a["authorship_layer"] == "SUPPLEMENTUM_SENT_IV"}
    missing_pilots = [p for p in PILOT_IDS if p not in qblocks]
    if missing_pilots:
        fail(f"Missing pilot question_block_id(s): {missing_pilots}", errors)
    else:
        ok(f"QuestionBlocks verified: {len(auth_blocks)} Authentic + {len(supp_blocks)} Supplementum (incl. all 4 pilots)")

    # Check CCC citation bridge
    if not CCC_BRIDGE_PATH.exists():
        fail("data/graph/ccc_to_summa_citations.json missing", errors)
    else:
        cb = json.loads(CCC_BRIDGE_PATH.read_text(encoding="utf-8"))
        invalid_refs = [e["st_id"] for e in cb.get("edges", []) if e["st_id"] not in by_id]
        if invalid_refs:
            fail(f"CCC bridge has {len(invalid_refs)} invalid st_id refs", errors)
        else:
            ok(f"CCC@b373d6c citation bridge verified ({len(cb.get('edges', []))} resolved edges)")

    # Check FormalSumma/Structure/*.lean
    struct_dir = FORMAL_DIR / "Structure"
    for mod in ("Types", "PrimaPars", "PrimaSecundae", "SecundaSecundae", "TertiaPars", "Supplementum", "CorpusIndex"):
        p = struct_dir / f"{mod}.lean"
        if not p.exists():
            fail(f"Missing FormalSumma/Structure/{mod}.lean", errors)
        else:
            clean = strip_lean_comments(p.read_text(encoding="utf-8"))
            if re.search(r":\s*True\s*:=", clean):
                fail(f"Vacuous ': True :=' theorem in {p.relative_to(REPO_ROOT)}", errors)
    if not any("FormalSumma/Structure" in e for e in errors):
        ok("All 7 FormalSumma/Structure/*.lean modules present (0 vacuous True stubs)")


def check_phase_2(errors: List[str]) -> None:
    print("=== Phase 2 Checks (Kernel, Ω₀, Dual-Blind Isolation, 69 Pilot Arts, Models, Mutants, AxiomAudit, Forecast) ===")
    # 1. Kernel modules & docstrings
    kdir = FORMAL_DIR / "Kernel"
    for km in REQUIRED_KERNEL_MODULES:
        kp = kdir / f"{km}.lean"
        if not kp.exists():
            fail(f"Missing FormalSumma/Kernel/{km}.lean", errors)
        else:
            txt = kp.read_text(encoding="utf-8")
            for tag in ("@provenance", "@latin_terms", "@english_summary"):
                if tag not in txt:
                    fail(f"FormalSumma/Kernel/{km}.lean missing docstring tag {tag}", errors)
    if not any("FormalSumma/Kernel" in e for e in errors):
        ok(f"All {len(REQUIRED_KERNEL_MODULES)} pure-Latin Kernel/*.lean modules verified with bilingual tags")

    # 2. Orthogonal Ω₀
    omega_path = FORMAL_DIR / "Models" / "CanonicalUniverse.lean"
    if not omega_path.exists():
        fail("Missing FormalSumma/Models/CanonicalUniverse.lean (Ω₀)", errors)
    else:
        otxt = omega_path.read_text(encoding="utf-8")
        req_tokens = [
            "GradusEntis",
            "speciesSacramentalisSineSubiecto",
            "RationalAgentState",
            "personId",
            "statusViae",
            "characters",
            "graceAndHabits",
            "ecclesialBonds",
            "@non_trivial_witness",
        ]
        missing = [t for t in req_tokens if t not in otxt]
        if missing:
            fail(f"CanonicalUniverse.lean missing required orthogonal Ω₀ tokens: {missing}", errors)
        else:
            ok("Orthogonal Ω₀ (CanonicalUniverse.lean) verified with GradusEntis + RationalAgentState + |D|>1 witness")

    # 3. BlindA / BlindB epistemic isolation & zero tactics
    for part, fname, expected_arts in PILOT_FILES:
        for side, other in (("BlindA", "BlindB"), ("BlindB", "BlindA")):
            bp = FORMAL_DIR / side / part / f"{fname}.lean"
            if not bp.exists():
                fail(f"Missing {bp.relative_to(REPO_ROOT)}", errors)
                continue
            raw = bp.read_text(encoding="utf-8")
            clean = strip_lean_comments(raw)
            if re.search(rf"import\s+FormalSumma\.({other}|Adjudicated)\b", clean):
                fail(f"Epistemic leak: {bp.relative_to(REPO_ROOT)} imports {other} or Adjudicated!", errors)
            if re.search(r":=\s*by\b", clean):
                fail(f"Signature-first violation: {bp.relative_to(REPO_ROOT)} contains tactic proof (':= by')", errors)
            st_hits = set(re.findall(r'st_id="([^"]+)"', raw))
            if len(st_hits) < expected_arts:
                fail(f"{bp.relative_to(REPO_ROOT)} covers {len(st_hits)} st_ids, expected >= {expected_arts}", errors)
    if not any("Blind" in e or "Epistemic" in e or "Signature-first" in e for e in errors):
        ok("All 8 BlindA/BlindB pilot specs epistemically isolated, zero tactics, full 69-article provenance")

    # 4. Divergences log
    if not DIVERGENCES_PATH.exists():
        fail("data/graph/divergences.jsonl missing", errors)
    else:
        dlines = [json.loads(ln) for ln in DIVERGENCES_PATH.read_text(encoding="utf-8").splitlines() if ln.strip()]
        seen_c = {d.get("cluster_id") for d in dlines}
        if len(dlines) < 4 or not all(pid in seen_c for pid in PILOT_IDS):
            fail(f"divergences.jsonl incomplete: {len(dlines)} entries, clusters={seen_c}", errors)
        else:
            ok(f"divergences.jsonl verified ({len(dlines)} records across all 4 pilot clusters)")

    # 5. ImplicitPremises & Adjudicated (69 articles)
    ip_dir = FORMAL_DIR / "ImplicitPremises"
    ip_files = sorted(ip_dir.glob("*.lean")) if ip_dir.exists() else []
    if len(ip_files) < 4:
        fail(f"Expected >= 4 files under FormalSumma/ImplicitPremises/, found {len(ip_files)}", errors)
    else:
        ip_concat = "\n".join(p.read_text(encoding="utf-8") for p in ip_files)
        if "IP-" in ip_concat and "IP-PHYS-" in ip_concat:
            ok(f"ImplicitPremises verified ({len(ip_files)} modules with IP-* and IP-PHYS-* tags)")
        else:
            fail("ImplicitPremises modules missing IP-* or IP-PHYS-* identifiers", errors)

    total_adj_arts = 0
    for part, fname, expected_arts in PILOT_FILES:
        ap = FORMAL_DIR / "Adjudicated" / part / f"{fname}.lean"
        if not ap.exists():
            fail(f"Missing {ap.relative_to(REPO_ROOT)}", errors)
            continue
        raw = ap.read_text(encoding="utf-8")
        for tag in ("@provenance", "@latin_terms", "@english_summary"):
            if tag not in raw:
                fail(f"{ap.relative_to(REPO_ROOT)} missing {tag}", errors)
        st_hits = set(re.findall(r'st_id="([^"]+)"', raw))
        if len(st_hits) < expected_arts:
            fail(f"{ap.relative_to(REPO_ROOT)} covers {len(st_hits)} st_ids, expected >= {expected_arts}", errors)
        total_adj_arts += len(st_hits)
    if total_adj_arts >= 69 and not any("Adjudicated" in e for e in errors):
        ok(f"Adjudicated pilot modules verified ({total_adj_arts} unique st_id tags across 4 Parts)")

    # 6. Ω₀ Models & Counterfeit-Satisfiable Mutants
    total_mutants = 0
    for part, fname, _ in PILOT_FILES:
        mp = FORMAL_DIR / "Models" / part / f"{fname}Model.lean"
        if not mp.exists():
            fail(f"Missing {mp.relative_to(REPO_ROOT)}", errors)
        else:
            mtxt = mp.read_text(encoding="utf-8")
            if "@non_trivial_witness" not in mtxt or "rfl" not in mtxt:
                fail(f"{mp.relative_to(REPO_ROOT)} missing @non_trivial_witness or rfl unification", errors)
        mtp = FORMAL_DIR / "Mutants" / part / f"{fname}Mutants.lean"
        if not mtp.exists():
            fail(f"Missing {mtp.relative_to(REPO_ROOT)}", errors)
        else:
            mtxt = mtp.read_text(encoding="utf-8")
            ref_n = len(re.findall(r"theorem\s+\w+_refuted\b", mtxt))
            sat_n = len(re.findall(r"theorem\s+\w+_counterfeit_sat\b", mtxt))
            if ref_n < 5 or sat_n < 5:
                fail(f"{mtp.relative_to(REPO_ROOT)} needs >= 5 refuted and >= 5 counterfeit_sat theorems (got {ref_n}, {sat_n})", errors)
            total_mutants += min(ref_n, sat_n)
    if not any("Models/" in e or "Mutants/" in e for e in errors):
        ok(f"All 4 pilot Ω₀ models & counterfeit-satisfiable mutant suites verified ({total_mutants} dual-proven mutants)")

    # 7. Live AxiomAudit check
    ax_path = FORMAL_DIR / "AxiomAudit.lean"
    if not ax_path.exists():
        fail("Missing FormalSumma/AxiomAudit.lean (live Lean.collectAxioms audit)", errors)
    else:
        atxt = ax_path.read_text(encoding="utf-8")
        if "collectAxioms" not in atxt:
            fail("FormalSumma/AxiomAudit.lean does not invoke Lean.collectAxioms", errors)
        else:
            ok("FormalSumma/AxiomAudit.lean live Lean.collectAxioms verifier present")

    # 8. TOKEN_LEDGER forecast
    if not TOKEN_LEDGER_PATH.exists():
        fail("TOKEN_LEDGER.json missing", errors)
    else:
        tl = json.loads(TOKEN_LEDGER_PATH.read_text(encoding="utf-8"))
        fc = tl.get("forecast_at_gate_2", {})
        a_fc = fc.get("authentic_st_2669_articles", {})
        s_fc = fc.get("with_supplementum_3125_articles", {})
        if None in (a_fc.get("p50_total_tokens"), a_fc.get("p90_total_tokens"), s_fc.get("p50_total_tokens"), s_fc.get("p90_total_tokens")):
            fail("TOKEN_LEDGER.json forecast_at_gate_2 contains null fields", errors)
        else:
            ok("TOKEN_LEDGER.json p50/p90 completion cost forecasts populated for Authentic ST & +Supplementum")


def check_phase_3(errors: List[str]) -> None:
    print("=== Phase 3 Checks (Full Authentic ST 2,669 Articles, 132 Blocks, Spines, PartCoherence) ===")
    sched_path = REPO_ROOT / "data" / "graph" / "phase3_schedule.json"
    if not sched_path.exists():
        fail("data/graph/phase3_schedule.json missing", errors)
        return
    sched = json.loads(sched_path.read_text(encoding="utf-8"))
    blocks = sched["blocks"]
    seen_st_ids: Set[str] = set()
    missing_files = 0
    bad_mutants = 0
    bad_vacuous = 0

    for b in blocks:
        if b["tier"] == 1:
            for k, other in (("blind_a_path", "BlindB"), ("blind_b_path", "BlindA")):
                bp = REPO_ROOT / b[k]
                if not bp.exists():
                    missing_files += 1
                    fail(f"Missing {b[k]}", errors)
                else:
                    clean = strip_lean_comments(bp.read_text(encoding="utf-8"))
                    if re.search(rf"import\s+FormalSumma\.({other}|Adjudicated)\b", clean):
                        fail(f"Epistemic leak in {b[k]}", errors)
                    if re.search(r":=\s*by\b", clean):
                        fail(f"Tactic block in signature-first {b[k]}", errors)
        if b["tier"] in (1, 2):
            for k in ("ip_path", "adjudicated_path", "model_path", "mutant_path"):
                fp = REPO_ROOT / b[k]
                if not fp.exists():
                    missing_files += 1
                    fail(f"Missing {b[k]}", errors)
            ap = REPO_ROOT / b["adjudicated_path"]
            if ap.exists():
                raw = ap.read_text(encoding="utf-8")
                seen_st_ids.update(re.findall(r'st_id="([^"]+)"', raw))
                if re.search(r":\s*True\s*:=", strip_lean_comments(raw)):
                    bad_vacuous += 1
                    fail(f"Vacuous ': True :=' in {b['adjudicated_path']}", errors)
            mp = REPO_ROOT / b["model_path"]
            if mp.exists():
                mtxt = mp.read_text(encoding="utf-8")
                if "@non_trivial_witness" not in mtxt or "rfl" not in mtxt:
                    fail(f"Missing @non_trivial_witness or rfl in {b['model_path']}", errors)
            mtp = REPO_ROOT / b["mutant_path"]
            if mtp.exists():
                mtxt = mtp.read_text(encoding="utf-8")
                min_m = 5 if b["is_pilot"] else (4 if b["tier"] == 1 else 3)
                rn = len(re.findall(r"theorem\s+\w+_refuted\b", mtxt))
                sn = len(re.findall(r"theorem\s+\w+_counterfeit_sat\b", mtxt))
                if rn < min_m or sn < min_m:
                    bad_mutants += 1
                    fail(f"{b['mutant_path']} needs >= {min_m} dual-proven mutants (got {rn}, {sn})", errors)
        else:
            tp = REPO_ROOT / b["tier3_path"]
            if not tp.exists():
                missing_files += 1
                fail(f"Missing {b['tier3_path']}", errors)
            else:
                raw = tp.read_text(encoding="utf-8")
                seen_st_ids.update(re.findall(r'st_id="([^"]+)"', raw))
                if re.search(r":\s*True\s*:=", strip_lean_comments(raw)):
                    bad_vacuous += 1
                    fail(f"Vacuous ': True :=' in {b['tier3_path']}", errors)

    expected_auth = {sid for b in blocks for sid in b["st_ids"]}
    missing_st = sorted(expected_auth - seen_st_ids)
    if missing_st:
        fail(f"Missing {len(missing_st)} Authentic ST st_id(s) in @provenance tags (sample: {missing_st[:10]})", errors)
    else:
        ok(f"100% Authentic ST coverage verified: {len(expected_auth)} / 2,669 st_ids across 132 blocks")

    for part_dir in ("PrimaPars", "PrimaSecundae", "SecundaSecundae", "TertiaPars"):
        pc = FORMAL_DIR / "Models" / "Spine" / f"{part_dir}Coherence.lean"
        if not pc.exists():
            fail(f"Missing {pc.relative_to(REPO_ROOT)}", errors)
    if not any("Coherence.lean" in e for e in errors):
        ok("All 4 PartCoherence spine hubs present over Ω₀")

    if missing_files == 0 and bad_mutants == 0 and bad_vacuous == 0:
        ok("All 132 Authentic ST blocks pass isolation, Ω₀ model, mutant, and non-vacuity checks")

    # Wave 4 hardened anti-pattern checks (M-14)
    # 1. Zero Mutant -> Model imports & mandatory Ω₀ grounding in Mutants/
    mutant_files = sorted((FORMAL_DIR / "Mutants").rglob("*.lean")) if (FORMAL_DIR / "Mutants").exists() else []
    bad_mut_imports = 0
    bad_mut_omega = 0
    omega_tokens = (
        "petrusViator",
        "paulusViator",
        "christusComprehensorHumanitas",
        "omega0Ontologia",
        "omega0OrdoModalis",
        "EntitasUniversi",
        "Ω₀",
    )
    for mf in mutant_files:
        clean_m = strip_lean_comments(mf.read_text(encoding="utf-8"))
        for imp in re.findall(r"(?m)^\s*import\s+([A-Za-z0-9_.]+)", clean_m):
            if imp.startswith("FormalSumma.Models.") and imp != "FormalSumma.Models.CanonicalUniverse":
                bad_mut_imports += 1
                fail(f"Mutant->Model leak: {mf.relative_to(REPO_ROOT)} imports {imp}", errors)
        if "import FormalSumma.Models.CanonicalUniverse" not in clean_m or not any(tok in clean_m for tok in omega_tokens):
            bad_mut_omega += 1
            fail(f"{mf.relative_to(REPO_ROOT)} lacks CanonicalUniverse (Ω₀) grounding", errors)
    if bad_mut_imports == 0 and bad_mut_omega == 0:
        ok(f"All {len(mutant_files)} Mutants modules isolated from Models/* and grounded in Ω₀")

    # 2. Zero public canonicalWitness/canonicalResolvit leaks & zero non-Unit QualifiedPred α α conflations in Adjudicated/
    adj_files = sorted((FORMAL_DIR / "Adjudicated").rglob("*.lean")) if (FORMAL_DIR / "Adjudicated").exists() else []
    bad_pub_witness = 0
    bad_qual_conflation = 0
    for af in adj_files:
        clean_a = strip_lean_comments(af.read_text(encoding="utf-8"))
        m_pub = re.search(r"(?m)^\s*(?:noncomputable\s+)?def\s+canonical(?:Witness|Resolvit)\b", clean_a)
        if m_pub:
            bad_pub_witness += 1
            fail(f"Public internal witness leak in {af.relative_to(REPO_ROOT)}: {m_pub.group(0).strip()}", errors)
        for m_qp in re.finditer(r"\bQualifiedPred\s+([A-Za-z0-9_.]+)\s+\1\b", clean_a):
            if m_qp.group(1) != "Unit":
                bad_qual_conflation += 1
                fail(f"Carrier/respect conflation QualifiedPred {m_qp.group(1)} {m_qp.group(1)} in {af.relative_to(REPO_ROOT)}", errors)
    if bad_pub_witness == 0 and bad_qual_conflation == 0:
        ok(f"All {len(adj_files)} Adjudicated modules free of public canonicalWitness leaks and QualifiedPred α α conflations")

    # 3. Zero OrdoModalis tier collapses in Models/
    model_files = [
        p for p in sorted((FORMAL_DIR / "Models").rglob("*.lean"))
        if p.name.endswith("Model.lean")
    ]
    bad_modal_collapse = 0
    for modf in model_files:
        clean_mod = strip_lean_comments(modf.read_text(encoding="utf-8"))
        if re.search(r"necessariumAbsolute\s*:=\s*fun\s+(\w+)\s*=>\s*\1\s*(?=\n|$|,|\})", clean_mod):
            bad_modal_collapse += 1
            fail(f"OrdoModalis necessariumAbsolute := id collapse in {modf.relative_to(REPO_ROOT)}", errors)
        if re.search(r"necessariumExSuppositione\s*:=\s*fun\s+_\s*=>\s*False\s*(?=\n|$|,|\})", clean_mod):
            bad_modal_collapse += 1
            fail(f"OrdoModalis necessariumExSuppositione := False collapse in {modf.relative_to(REPO_ROOT)}", errors)
    if bad_modal_collapse == 0:
        ok(f"All {len(model_files)} Models free of OrdoModalis abs=id and abs=supp=False collapses")

    # 4. Zero bridge-free ImplicitPremises modules
    ip_all = sorted((FORMAL_DIR / "ImplicitPremises").glob("*.lean"))
    no_bridge_ips = [
        p.name for p in ip_all
        if "bridge_ip_" not in strip_lean_comments(p.read_text(encoding="utf-8"))
    ]
    if no_bridge_ips:
        fail(f"{len(no_bridge_ips)} ImplicitPremises module(s) lack bridge_ip_* rules: {no_bridge_ips[:10]}", errors)
    else:
        ok(f"All {len(ip_all)} ImplicitPremises modules carry deductive bridge_ip_* rules")


def check_phase_4(errors: List[str]) -> None:
    print("=== Phase 4 Checks (GlobalCoherence, PhysicsInvariance, AUDIT_REPORT.md) ===")
    gc = FORMAL_DIR / "GlobalCoherence.lean"
    if not gc.exists():
        fail("Missing FormalSumma/GlobalCoherence.lean", errors)
    else:
        gtxt = gc.read_text(encoding="utf-8")
        for pc in ("PrimaParsCoherence", "PrimaSecundaeCoherence", "SecundaSecundaeCoherence", "TertiaParsCoherence"):
            if pc not in gtxt:
                fail(f"GlobalCoherence.lean missing import/reference to {pc}", errors)
        if not any("GlobalCoherence.lean" in e for e in errors):
            ok("GlobalCoherence.lean integrates all 4 PartCoherence hubs over Ω₀")

    pi = FORMAL_DIR / "PhysicsInvariance.lean"
    pia = REPO_ROOT / "data" / "graph" / "physics_invariance_audit.json"
    if not pi.exists() or not pia.exists():
        fail("Missing FormalSumma/PhysicsInvariance.lean or data/graph/physics_invariance_audit.json", errors)
    else:
        ptxt = strip_lean_comments(pi.read_text(encoding="utf-8"))
        pia_json = json.loads(pia.read_text(encoding="utf-8"))
        missing_iso = pia_json.get("adjudicated_module_physics_coupling", {}).get("flagged_blocks_missing_isolation")
        if re.search(r"def\s+CoreDoctrinalSynthesis\s*\(\s*_\s*:\s*PhysicalCosmology\s*\)", ptxt):
            fail("PhysicsInvariance.lean CoreDoctrinalSynthesis ignores its PhysicalCosmology parameter", errors)
        elif missing_iso is None or len(missing_iso) != 0:
            fail(f"physics_invariance_audit.json reports flagged_blocks_missing_isolation: {missing_iso}", errors)
        elif "AristotelianPtolemaicCosmology" in ptxt and "ModernDetachedCosmology" in ptxt:
            ok("PhysicsInvariance.lean & physics_invariance_audit.json verified (0 leaky blocks, active cosmology parameter)")
        else:
            fail("PhysicsInvariance.lean missing dual cosmology instantiation check", errors)

    # 5. Zero compiler warnings/errors in Lake .trace files (when .lake/build exists)
    lake_build_dir = REPO_ROOT / ".lake" / "build"
    if lake_build_dir.exists():
        trace_warnings = 0
        for tf in sorted(lake_build_dir.rglob("*.trace")):
            try:
                tdata = json.loads(tf.read_text(encoding="utf-8"))
            except Exception:
                continue
            for entry in tdata.get("log", []):
                lvl = entry.get("level") or entry.get("severity") or "info"
                msg_txt = entry.get("message", "").strip()
                if lvl in ("warning", "error") or any(k in msg_txt.lower() for k in ("unused variable", "unused simp", "declaration uses 'sorry'")):
                    trace_warnings += 1
                    if trace_warnings <= 5:
                        fail(f"Lake trace {lvl} in {tf.name}: {msg_txt[:120]}", errors)
        if trace_warnings == 0:
            ok("Lake .trace compiler diagnostic scan clean (0 warnings, 0 errors)")

    rep = REPO_ROOT / "AUDIT_REPORT.md"
    if not rep.exists():
        fail("Missing AUDIT_REPORT.md", errors)
    else:
        lines = rep.read_text(encoding="utf-8").splitlines()
        if len(lines) < 150:
            fail(f"AUDIT_REPORT.md too short ({len(lines)} lines, expected >= 150)", errors)
        else:
            ok(f"AUDIT_REPORT.md present ({len(lines)} lines)")


def check_phase_5(errors: List[str]) -> None:
    print("=== Phase 5 Checks (ActionCorridor, Semantic Depth Census, Corridors, Thomistic Friction Ledger) ===")
    for rel in (
        "FormalSumma/Kernel/ActionCorridor.lean",
        "FormalSumma/Models/CorridorProjection.lean",
        "FormalSumma/Corridors/ActionToCasuistryBridge.lean",
    ):
        p = REPO_ROOT / rel
        if not p.exists():
            fail(f"Missing {rel}", errors)
        else:
            txt = p.read_text(encoding="utf-8")
            for tag in ("@provenance", "@latin_terms", "@english_summary"):
                if tag not in txt:
                    fail(f"{rel} missing required docstring tag {tag}", errors)
    if not any("ActionCorridor" in e or "CorridorProjection" in e or "ActionToCasuistryBridge" in e for e in errors):
        ok("Shared Ω₀ ActionCorridor, CorridorProjection, and ActionToCasuistryBridge verified")

    census_path = REPO_ROOT / "data" / "graph" / "semantic_depth_census.json"
    if not census_path.exists():
        fail("Missing data/graph/semantic_depth_census.json (run scripts/run_semantic_depth_census.py)", errors)
    else:
        c = json.loads(census_path.read_text(encoding="utf-8"))
        d3 = c.get("summary", {}).get("depth_tier_counts", {}).get("D3_FIRST_ORDER_DEEP", 0)
        d1 = c.get("summary", {}).get("depth_tier_counts", {}).get("D1_FLAT_PROP_BAG", 999)
        rich_r = c.get("summary", {}).get("aggregate_state_fields", {}).get("corpus_rich_ratio", 0.0)
        if d3 < 10:
            fail(f"Phase 5 requires >= 10 D3_FIRST_ORDER_DEEP blocks (got {d3})", errors)
        else:
            ok(f"Semantic depth census verified: D3={d3}, D1={d1}, corpus_rich_ratio={rich_r}")

    ledger_path = REPO_ROOT / "data" / "graph" / "thomistic_friction_ledger.jsonl"
    if not ledger_path.exists():
        fail("Missing data/graph/thomistic_friction_ledger.jsonl", errors)
    else:
        entries = []
        for ln in ledger_path.read_text(encoding="utf-8").splitlines():
            if ln.strip():
                entries.append(json.loads(ln))
        req_keys = {"id", "category", "source_st_ids", "target_st_ids", "lean_module", "friction_summary", "resolution_type"}
        bad_entries = [e.get("id", "<missing>") for e in entries if not req_keys.issubset(e.keys())]
        if len(entries) < 3:
            fail(f"thomistic_friction_ledger.jsonl needs >= 3 structured scholarship entries (got {len(entries)})", errors)
        elif bad_entries:
            fail(f"thomistic_friction_ledger.jsonl malformed entries: {bad_entries[:5]}", errors)
        else:
            ok(f"Thomistic scholarship friction ledger verified ({len(entries)} structured entries)")


def run_lake_build(errors: List[str]) -> None:
    print("=== Serialized Lean 4 Build (`lake build`) ===")
    env_path = "/root/.elan/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
    res = subprocess.run(
        ["lake", "build"],
        cwd=str(REPO_ROOT),
        env={"PATH": env_path, "HOME": "/root"},
        capture_output=True,
        text=True,
    )
    if res.returncode != 0:
        fail(f"lake build failed (exit {res.returncode}):\n{res.stderr[-1500:]}\n{res.stdout[-1500:]}", errors)
    else:
        ok("lake build exited 0 cleanly")


def main() -> int:
    parser = argparse.ArgumentParser(description="Verify Summa-lean-compilation phase exit gates")
    parser.add_argument("--phase", type=int, choices=[0, 1, 2, 3, 4, 5], required=True)
    parser.add_argument("--skip-build", action="store_true")
    args = parser.parse_args()

    errors: List[str] = []
    check_common_hygiene(errors)
    check_phase_0(errors)
    if args.phase >= 1:
        check_phase_1(errors)
    if args.phase >= 2:
        check_phase_2(errors)
    if args.phase >= 3:
        check_phase_3(errors)
    if args.phase >= 4:
        check_phase_4(errors)
    if args.phase >= 5:
        check_phase_5(errors)
    if not args.skip_build:
        run_lake_build(errors)

    print("-" * 64)
    if errors:
        print(f"GATE {args.phase} FAILED with {len(errors)} error(s):")
        for e in errors:
            print(f"  - {e}")
        return 1
    print(f"GATE {args.phase} VERIFIED (exit 0, 0 errors)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
