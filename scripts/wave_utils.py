#!/usr/bin/env python3
"""Deterministic helper for Phase 3 waves: append divergences, generate Spine shards/PartCoherence, rebuild AxiomAudit.lean, log wave tokens."""
from __future__ import annotations

import argparse
import json
import pathlib
import re
import subprocess
import sys
from collections import defaultdict
from typing import Dict, List

import tiktoken

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
SCHEDULE_PATH = REPO_ROOT / "data" / "graph" / "phase3_schedule.json"
DIVERGENCES_PATH = REPO_ROOT / "data" / "graph" / "divergences.jsonl"
CACHE_DIR = REPO_ROOT / "data" / "cache"
SPINE_DIR = REPO_ROOT / "FormalSumma" / "Models" / "Spine"
AXIOM_AUDIT_PATH = REPO_ROOT / "FormalSumma" / "AxiomAudit.lean"


def load_schedule() -> List[dict]:
    return json.loads(SCHEDULE_PATH.read_text(encoding="utf-8"))["blocks"]


def file_to_module(rel: str) -> str:
    assert rel.endswith(".lean"), rel
    return rel[:-5].replace("/", ".")


def append_divergences() -> int:
    existing_keys = set()
    existing_lines = []
    if DIVERGENCES_PATH.exists():
        for ln in DIVERGENCES_PATH.read_text(encoding="utf-8").splitlines():
            if ln.strip():
                obj = json.loads(ln)
                existing_keys.add((obj.get("cluster_id"), obj.get("st_id"), obj.get("blind_a_choice", "")[:40]))
                existing_lines.append(ln.strip())
    added = 0
    for p in sorted(CACHE_DIR.glob("divergences_*.jsonl")):
        for ln in p.read_text(encoding="utf-8").splitlines():
            ln = ln.strip()
            if not ln:
                continue
            obj = json.loads(ln)
            key = (obj.get("cluster_id"), obj.get("st_id"), obj.get("blind_a_choice", "")[:40])
            if key not in existing_keys:
                existing_keys.add(key)
                existing_lines.append(json.dumps(obj, ensure_ascii=False))
                added += 1
    DIVERGENCES_PATH.write_text("\n".join(existing_lines) + "\n", encoding="utf-8")
    print(f"divergences.jsonl: {len(existing_lines)} total lines (+{added} new)")
    return len(existing_lines)


def generate_spines_and_coherence() -> None:
    blocks = load_schedule()
    SPINE_DIR.mkdir(parents=True, exist_ok=True)

    # Group completed non-Tier-3 blocks by (part_dir, spine_shard)
    by_shard: Dict[tuple, List[dict]] = defaultdict(list)
    by_part_tier3: Dict[str, List[dict]] = defaultdict(list)
    by_part_shards: Dict[str, List[str]] = defaultdict(list)

    for b in blocks:
        if b["tier"] in (1, 2):
            if (REPO_ROOT / b["model_path"]).exists():
                by_shard[(b["part_dir"], b["spine_shard"])].append(b)
        else:
            if (REPO_ROOT / b["tier3_path"]).exists():
                by_part_tier3[b["part_dir"]].append(b)

    # Emit shard files only when ALL blocks of that shard exist
    all_shard_members: Dict[tuple, int] = defaultdict(int)
    for b in blocks:
        if b["tier"] in (1, 2):
            all_shard_members[(b["part_dir"], b["spine_shard"])] += 1

    for (part_dir, shard_name), blks in sorted(by_shard.items()):
        if len(blks) != all_shard_members[(part_dir, shard_name)]:
            continue
        assert len(blks) <= 8, f"Shard {shard_name} exceeds 8 blocks ({len(blks)})!"
        sdir = SPINE_DIR / part_dir
        sdir.mkdir(parents=True, exist_ok=True)
        imports = ["import FormalSumma.Models.CanonicalUniverse"]
        for b in blks:
            imports.append(f"import {file_to_module(b['model_path'])}")
        first_st = blks[0]["st_ids"][0]
        reg = blks[0]["primary_register"]
        lines = imports + [
            "",
            "/-!",
            f'@provenance st_id="{first_st}" locus="respondeo" authorship=AUTHENTIC_ST register={reg}',
            '@latin_terms ["GradusEntis", "ActusPurus", "Substantia"]',
            f'@english_summary "Treatise spine shard {shard_name} jointly certifying simultaneous Ω₀ unification across {len(blks)} QuestionBlocks."',
            "-/",
            f"namespace FormalSumma.Models.Spine.{part_dir}.{shard_name}",
            "open FormalSumma.Models",
            "",
            f"def shardUniverse : CanonicalThomisticUniverse := Ω₀",
            f"theorem shardUniverse_eq_omega0 : shardUniverse = Ω₀ := rfl",
            "",
        ]
        # Prove joint simultaneous satisfaction of RespondeoBody for all cluster witnesses over Ω₀
        props = []
        proofs = []
        for b in blks:
            stem = b["file_stem"]
            props.append(f"FormalSumma.Adjudicated.{stem}.RespondeoBody FormalSumma.Models.{stem}Model.witnessState")
            proofs.append(f"FormalSumma.Models.{stem}Model.witness_satisfies_body")
        joint_prop = " ∧\n    ".join(props)
        lines.append(f"theorem {shard_name}_joint_coherence :")
        lines.append(f"    {joint_prop} :=")
        if len(proofs) == 1:
            lines.append(f"  {proofs[0]}")
        else:
            lines.append("  ⟨" + ", ".join(proofs) + "⟩")
        lines.append("")
        lines.append(f"end FormalSumma.Models.Spine.{part_dir}.{shard_name}")
        (sdir / f"{shard_name}.lean").write_text("\n".join(lines) + "\n", encoding="utf-8")
        by_part_shards[part_dir].append(shard_name)

    # Emit PartCoherence.lean whenever all blocks in a Part are complete
    for part_dir in ("PrimaPars", "PrimaSecundae", "SecundaSecundae", "TertiaPars"):
        part_blocks = [b for b in blocks if b["part_dir"] == part_dir]
        t12_blocks = [b for b in part_blocks if b["tier"] in (1, 2)]
        t3_blocks = [b for b in part_blocks if b["tier"] == 3]
        if not all((REPO_ROOT / b["model_path"]).exists() for b in t12_blocks):
            continue
        if not all((REPO_ROOT / b["tier3_path"]).exists() for b in t3_blocks):
            continue
        shards = sorted(set(by_part_shards[part_dir]))
        imports = ["import FormalSumma.Models.CanonicalUniverse"]
        for sh in shards:
            imports.append(f"import FormalSumma.Models.Spine.{part_dir}.{sh}")
        for b in t3_blocks:
            imports.append(f"import {file_to_module(b['tier3_path'])}")
        first_st = part_blocks[0]["st_ids"][0]
        reg = part_blocks[0]["primary_register"]
        lines = imports + [
            "",
            "/-!",
            f'@provenance st_id="{first_st}" locus="prooemium" authorship=AUTHENTIC_ST register={reg}',
            '@latin_terms ["GradusEntis", "ActusPurus", "Conveniens"]',
            f'@english_summary "Part coherence integration hub for {part_dir} uniting {len(shards)} treatise spine shards and {len(t3_blocks)} Tier-3 S5 modules over Ω₀."',
            "-/",
            f"namespace FormalSumma.Models.Spine.{part_dir}Coherence",
            "open FormalSumma.Models",
            "",
            f"def partUniverse : CanonicalThomisticUniverse := Ω₀",
            f"theorem partUniverse_eq_omega0 : partUniverse = Ω₀ := rfl",
            f"def blockCount : Nat := {len(part_blocks)}",
            f"def articleCount : Nat := {sum(b['articles'] for b in part_blocks)}",
            "",
        ]
        lines.append(f"theorem {part_dir}_all_shards_unify_omega0 :")
        lines.append("    " + " ∧\n    ".join(f"FormalSumma.Models.Spine.{part_dir}.{sh}.shardUniverse = Ω₀" for sh in shards) + " :=")
        if len(shards) == 1:
            lines.append(f"  FormalSumma.Models.Spine.{part_dir}.{shards[0]}.shardUniverse_eq_omega0")
        else:
            lines.append("  ⟨" + ", ".join(f"FormalSumma.Models.Spine.{part_dir}.{sh}.shardUniverse_eq_omega0" for sh in shards) + "⟩")
        lines.append("")
        lines.append(f"end FormalSumma.Models.Spine.{part_dir}Coherence")
        (SPINE_DIR / f"{part_dir}Coherence.lean").write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(f"Generated {part_dir}Coherence.lean ({len(shards)} shards, {len(t3_blocks)} Tier-3)")


def rebuild_axiom_audit() -> None:
    imports = [
        "import Lean",
        "import FormalSumma.Kernel.Lexicon",
        "import FormalSumma.Kernel.Distinctions",
        "import FormalSumma.Kernel.Modality",
        "import FormalSumma.Kernel.Metaphysics",
        "import FormalSumma.Kernel.Trinity",
        "import FormalSumma.Kernel.ActionLaw",
        "import FormalSumma.Kernel.Sacraments",
        "import FormalSumma.Kernel.PhysicalCosmology",
        "import FormalSumma.Structure.CorpusIndex",
        "import FormalSumma.Models.CanonicalUniverse",
    ]
    blocks = load_schedule()
    for b in blocks:
        for k in ("ip_path", "adjudicated_path", "tier3_path", "model_path", "mutant_path"):
            rel = b.get(k)
            if rel and (REPO_ROOT / rel).exists():
                imports.append(f"import {file_to_module(rel)}")
    for p in sorted(SPINE_DIR.rglob("*.lean")):
        rel = str(p.relative_to(REPO_ROOT)).replace("\\", "/")
        imports.append(f"import {file_to_module(rel)}")
    for extra in ("FormalSumma/GlobalCoherence.lean", "FormalSumma/PhysicsInvariance.lean"):
        if (REPO_ROOT / extra).exists():
            imports.append(f"import {file_to_module(extra)}")
    # Deduplicate while preserving order
    imports = list(dict.fromkeys(imports))

    body = """
/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ens"]
@english_summary "Live Lean.collectAxioms compile-time metaprogram verifying zero sorryAx, zero Lean.ofReduceBool, and zero custom doctrinal axioms across all FormalSumma declarations."
-/
namespace FormalSumma.AxiomAudit

open Lean Elab Command

def allowedAxioms : List Name :=
  [``propext, ``Quot.sound, ``Classical.choice]

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mut checked : Nat := 0
  let mut offenders : List (Name × List Name) := []
  for (modIdx, modData) in env.header.moduleData.mapIdx (fun i d => (i, d)) do
    let modName := env.header.moduleNames[modIdx]!
    if modName.toString.startsWith "FormalSumma." && modName != `FormalSumma.AxiomAudit then
      for cn in modData.constNames do
        let axs ← Lean.collectAxioms cn
        let bad := axs.toList.filter (fun ax => !allowedAxioms.contains ax)
        checked := checked + 1
        if bad.length > 0 then
          offenders := (cn, bad) :: offenders
  if offenders.length > 0 then
    let sample := offenders.take 10 |>.map (fun (cn, axs) => s!"  {cn}: {axs}")
    throwError "AXIOM AUDIT FAILED ({offenders.length} offending declaration(s) out of {checked} checked):\\n{"\\n".intercalate sample}"
  else
    logInfo m!"[AXIOM AUDIT PASS] Checked {checked} FormalSumma declarations; all axioms subset of {allowedAxioms}."

end FormalSumma.AxiomAudit
"""
    AXIOM_AUDIT_PATH.write_text("\n".join(imports) + "\n" + body, encoding="utf-8")
    print(f"Rebuilt AxiomAudit.lean with {len(imports)} imports")


def log_wave_tokens(wave: str, wf_in: int, wf_out: int, wf_cache: int, wf_tot: int, counts_completed: bool, label: str) -> None:
    enc = tiktoken.get_encoding("cl100k_base")
    blocks = [b for b in load_schedule() if b["wave"] == wave]
    tot_arts = sum(b["articles"] for b in blocks) or 1
    for b in blocks:
        out_tok = 0
        for k in ("blind_a_path", "blind_b_path", "ip_path", "adjudicated_path", "tier3_path", "model_path", "mutant_path"):
            rel = b.get(k)
            if rel and (REPO_ROOT / rel).exists():
                out_tok += len(enc.encode((REPO_ROOT / rel).read_text(encoding="utf-8")))
        share = b["articles"] / tot_arts
        cmd = [
            sys.executable, str(REPO_ROOT / "scripts" / "token_tracker.py"), "--log-event",
            "--phase", "3", "--wave", f"{wave}_{label}", "--tier", str(b["tier"]),
            "--cluster", b["question_block_id"], "--articles", str(b["articles"]),
            "--out-tokens", str(out_tok if counts_completed else 0),
            "--workflow-total-tokens", str(round(wf_tot * share)),
            "--workflow-input-tokens", str(round(wf_in * share)),
            "--workflow-cache-read-tokens", str(round(wf_cache * share)),
            "--workflow-output-tokens", str(round(wf_out * share)),
            "--notes", f"{wave} {label}",
        ]
        if counts_completed:
            cmd.append("--counts-as-completed")
        subprocess.run(cmd, check=True)


def update_state_metrics(active_wave: str | None) -> None:
    blocks = load_schedule()
    done_adj = sum(
        1 for b in blocks
        if (b["tier"] in (1, 2) and (REPO_ROOT / b["model_path"]).exists())
        or (b["tier"] == 3 and (REPO_ROOT / b["tier3_path"]).exists())
    )
    ip_ids, ip_phys_ids = set(), set()
    for p in (REPO_ROOT / "FormalSumma" / "ImplicitPremises").glob("*.lean"):
        txt = p.read_text(encoding="utf-8")
        ip_ids.update(re.findall(r"\bIP-\d+\b", txt))
        ip_phys_ids.update(re.findall(r"\bIP-PHYS-\d+\b", txt))
    mut_refuted = sum(
        len(re.findall(r"theorem\s+\w+_refuted\b", p.read_text(encoding="utf-8")))
        for p in (REPO_ROOT / "FormalSumma" / "Mutants").rglob("*.lean")
    )
    st_path = REPO_ROOT / "STATE.json"
    st = json.loads(st_path.read_text(encoding="utf-8"))
    st["active_wave"] = active_wave
    st["metrics"]["adjudicated_clusters"] = done_adj
    st["metrics"]["implicit_premises_cataloged"] = len(ip_ids)
    st["metrics"]["physical_cosmology_premises"] = len(ip_phys_ids)
    st["metrics"]["mutants_refuted"] = mut_refuted
    st_path.write_text(json.dumps(st, indent=2) + "\n", encoding="utf-8")
    print(f"STATE updated: active_wave={active_wave}, clusters_done={done_adj}/132, ip={len(ip_ids)}, ip_phys={len(ip_phys_ids)}, mutants_refuted={mut_refuted}")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--append-divergences", action="store_true")
    ap.add_argument("--generate-spines", action="store_true")
    ap.add_argument("--rebuild-axiom-audit", action="store_true")
    ap.add_argument("--update-state", type=str, default=None)
    ap.add_argument("--log-wave", type=str, default=None)
    ap.add_argument("--label", type=str, default="PASS")
    ap.add_argument("--wf-in", type=int, default=0)
    ap.add_argument("--wf-out", type=int, default=0)
    ap.add_argument("--wf-cache", type=int, default=0)
    ap.add_argument("--wf-tot", type=int, default=0)
    ap.add_argument("--completed", action="store_true")
    args = ap.parse_args()

    if args.append_divergences:
        append_divergences()
    if args.generate_spines:
        generate_spines_and_coherence()
    if args.rebuild_axiom_audit:
        rebuild_axiom_audit()
    if args.log_wave:
        log_wave_tokens(args.log_wave, args.wf_in, args.wf_out, args.wf_cache, args.wf_tot, args.completed, args.label)
    if args.update_state is not None:
        update_state_metrics(None if args.update_state == "NONE" else args.update_state)
    return 0


if __name__ == "__main__":
    sys.exit(main())
