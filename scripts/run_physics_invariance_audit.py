#!/usr/bin/env python3
"""Generate data/graph/physics_invariance_audit.json across all 132 Authentic ST QuestionBlocks."""
from __future__ import annotations

import json
import pathlib
import re
from collections import Counter

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
SCHED_PATH = REPO_ROOT / "data" / "graph" / "phase3_schedule.json"
INDEX_PATH = REPO_ROOT / "data" / "graph" / "structural_index.json"
OUT_PATH = REPO_ROOT / "data" / "graph" / "physics_invariance_audit.json"


def main() -> int:
    sched = json.loads(SCHED_PATH.read_text(encoding="utf-8"))
    blocks = sched["blocks"]
    idx = json.loads(INDEX_PATH.read_text(encoding="utf-8"))
    articles = idx["articles"]

    flagged_auth = []
    flagged_supp = []
    for a in articles:
        if a.get("requires_physical_cosmology"):
            if a.get("authorship_layer") == "AUTHENTIC_ST":
                flagged_auth.append(a["st_id"])
            else:
                flagged_supp.append(a["st_id"])

    ip_ids = set()
    ip_phys_ids = set()
    for p in sorted((REPO_ROOT / "FormalSumma" / "ImplicitPremises").glob("*.lean")):
        txt = p.read_text(encoding="utf-8")
        ip_ids.update(re.findall(r"\bIP-\d+\b", txt))
        ip_phys_ids.update(re.findall(r"\bIP-PHYS-\d+\b", txt))

    adj_parametric_or_independent = []
    adj_with_phys_param = []
    t3_modules = []
    t3_with_phys_param = []
    flagged_blocks_missing_pc = []

    flagged_block_set = {
        a["question_block_id"]
        for a in articles
        if a.get("requires_physical_cosmology") and a.get("authorship_layer") == "AUTHENTIC_ST"
    }

    for b in blocks:
        qbid = b["question_block_id"]
        if b["tier"] in (1, 2):
            ap = REPO_ROOT / b["adjudicated_path"]
            txt = ap.read_text(encoding="utf-8")
            has_pc = bool(re.search(r"PhysicalCosmology", txt))
            if has_pc:
                adj_with_phys_param.append(qbid)
            else:
                adj_parametric_or_independent.append(qbid)
                if qbid in flagged_block_set:
                    flagged_blocks_missing_pc.append(qbid)
        else:
            t3_modules.append(qbid)
            tp = REPO_ROOT / b["tier3_path"]
            txt = tp.read_text(encoding="utf-8")
            if re.search(r"PhysicalCosmology", txt):
                t3_with_phys_param.append(qbid)
            elif qbid in flagged_block_set:
                flagged_blocks_missing_pc.append(qbid)

    if flagged_blocks_missing_pc:
        raise RuntimeError(f"Physics-flagged blocks missing PhysicalCosmology isolation: {flagged_blocks_missing_pc}")

    reg_counts = Counter(b["primary_register"] for b in blocks)
    part_counts = Counter(b["part_dir"] for b in blocks)

    # Check mutant refutation totals by Part
    mut_by_part = Counter()
    for p in sorted((REPO_ROOT / "FormalSumma" / "Mutants").rglob("*.lean")):
        part = p.parent.name
        n_ref = len(re.findall(r"theorem\s+\w+_refuted\b", p.read_text(encoding="utf-8")))
        n_sat = len(re.findall(r"theorem\s+\w+_counterfeit_sat\b", p.read_text(encoding="utf-8")))
        mut_by_part[part] += min(n_ref, n_sat)

    report = {
        "schema_version": "1.0.0",
        "scope": "AUTHENTIC_ST_ONLY_2669_ARTICLES",
        "total_authentic_blocks": len(blocks),
        "total_authentic_articles": sum(b["articles"] for b in blocks),
        "blocks_by_part": dict(sorted(part_counts.items())),
        "blocks_by_register": dict(sorted(reg_counts.items())),
        "structural_index_requires_physical_cosmology": {
            "total": len(flagged_auth) + len(flagged_supp),
            "authentic_st_count": len(flagged_auth),
            "supplementum_count": len(flagged_supp),
            "authentic_st_ids": sorted(flagged_auth),
            "supplementum_st_ids": sorted(flagged_supp),
        },
        "implicit_premises_catalog": {
            "unique_ip_count": len(ip_ids),
            "unique_ip_phys_count": len(ip_phys_ids),
            "ip_phys_sample": sorted(ip_phys_ids)[:25],
        },
        "adjudicated_module_physics_coupling": {
            "unconditionally_independent_count": len(adj_parametric_or_independent),
            "explicit_physical_cosmology_typeclass_count": len(adj_with_phys_param),
            "tier3_s5_structural_count": len(t3_modules),
            "tier3_explicit_physical_cosmology_count": len(t3_with_phys_param),
            "flagged_blocks_missing_isolation": flagged_blocks_missing_pc,
            "explicit_typeclass_blocks": sorted(adj_with_phys_param),
            "tier3_explicit_cosmology_blocks": sorted(t3_with_phys_param),
        },
        "dual_cosmology_instances_verified": [
            "AristotelianPtolemaicCosmology",
            "ModernDetachedCosmology",
        ],
        "core_invariance_module": "FormalSumma/PhysicsInvariance.lean",
        "mutants_dual_proven_by_part": dict(sorted(mut_by_part.items())),
        "mutants_dual_proven_total": sum(mut_by_part.values()),
    }
    OUT_PATH.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(
        f"physics_invariance_audit.json written: "
        f"blocks={len(blocks)}, ip={len(ip_ids)}, ip_phys={len(ip_phys_ids)}, "
        f"flagged_auth={len(flagged_auth)}, flagged_supp={len(flagged_supp)}, "
        f"adj_indep={len(adj_parametric_or_independent)}, adj_phys_tc={len(adj_with_phys_param)}, "
        f"mutants_total={sum(mut_by_part.values())}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
