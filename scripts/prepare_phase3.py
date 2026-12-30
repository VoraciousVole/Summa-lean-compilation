#!/usr/bin/env python3
"""Generate deterministic data/graph/phase3_schedule.json for all 132 Authentic ST QuestionBlocks and slice all 128 remaining packets."""
from __future__ import annotations

import json
import pathlib
import subprocess
import sys
from collections import Counter, defaultdict

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
QB_PATH = REPO_ROOT / "data" / "graph" / "question_blocks.json"
STRUCT_PATH = REPO_ROOT / "data" / "graph" / "structural_index.json"
SCHEDULE_PATH = REPO_ROOT / "data" / "graph" / "phase3_schedule.json"

PART_DIR = {
    "I": "PrimaPars",
    "I-II": "PrimaSecundae",
    "II-II": "SecundaSecundae",
    "III": "TertiaPars",
}

PILOT_STEMS = {
    "I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas": "I_Q01_Q03",
    "I_II_Q90_Q91_Q94_LexAeternaEtNaturalis": "I_II_Q90_Q91_Q94",
    "II_II_Q57_Q58_IusEtIustitia": "II_II_Q57_Q58",
    "III_Q75_Q77_TranssubstantiatioEtAccidentia": "III_Q75_Q77",
}

TIER_1_HUBS = {
    # 4 Phase-2 pilots
    "I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas",
    "I_II_Q90_Q91_Q94_LexAeternaEtNaturalis",
    "II_II_Q57_Q58_IusEtIustitia",
    "III_Q75_Q77_TranssubstantiatioEtAccidentia",
    # M3.1 (I, 7 hubs)
    "I_Q04_Q08_DeDeoUno",
    "I_Q13_Q14_DeDeoUno",
    "I_Q19_Q22_DeDeoUno",
    "I_Q27_Q31_DeDeoTrino",
    "I_Q44_Q48_DeCreatio",
    "I_Q75_Q78_DeHomine",
    "I_Q79_Q83_DeHomine",
    # M3.2 (I-II, 6 hubs)
    "I_II_Q01_Q03_DeBeatitudine",
    "I_II_Q06_Q10_DeActibusHumanis",
    "I_II_Q16_Q18_DeActibusHumanis",
    "I_II_Q54_Q58_DeHabitibusEtVirtutibus",
    "I_II_Q71_Q73_DeVitiisEtPeccatis",
    "I_II_Q109_Q112_DeGratia",
    # M3.3 (II-II, 6 hubs)
    "II_II_Q01_Q03_DeFide",
    "II_II_Q23_Q24_DeCaritate",
    "II_II_Q47_Q49_DePrudentia",
    "II_II_Q59_Q63_DeIustitia",
    "II_II_Q123_Q127_DeFortitudine",
    "II_II_Q141_Q145_DeTemperantia",
    # M3.4 (III, 4 hubs)
    "III_Q01_Q03_DeIncarnatione",
    "III_Q15_Q17_DeIncarnatione",
    "III_Q60_Q63_DeSacramentisInGenere",
    "III_Q66_Q67_DeBaptismoEtConfirmatione",
}


def assign_wave(b: dict) -> str:
    if b["is_pilot"]:
        return "PHASE_2_DONE"
    p = b["part"]
    tid = b["treatise_id"]
    if p == "I":
        return "M3.1"
    if p == "I-II":
        return "M3.2"
    if p == "III":
        return "M3.4"
    # II-II split into 3 balanced waves
    if tid in ("II_II_T01_DeFide", "II_II_T02_DeSpe", "II_II_T03_DeCaritate", "II_II_T04_DePrudentia"):
        return "M3.3a"
    if tid == "II_II_T05_DeIustitia":
        return "M3.3b"
    return "M3.3c"


def main() -> int:
    qb = json.loads(QB_PATH.read_text(encoding="utf-8"))
    idx = json.loads(STRUCT_PATH.read_text(encoding="utf-8"))

    by_block_arts = defaultdict(list)
    by_block_nb = defaultdict(list)
    by_block_phys = defaultdict(list)
    for a in idx["articles"]:
        if a["authorship_layer"] != "AUTHENTIC_ST":
            continue
        bid = a["question_block_id"]
        by_block_arts[bid].append(a["st_id"])
        if a["is_non_bijective_disputatio"]:
            by_block_nb[bid].append(a["st_id"])
        if a["requires_physical_cosmology"]:
            by_block_phys[bid].append(a["st_id"])

    auth_blocks = [b for b in qb["blocks"] if b["authorship_layer"] == "AUTHENTIC_ST"]
    assert len(auth_blocks) == 132, f"Expected 132 Authentic blocks, got {len(auth_blocks)}"

    # Assign spine shards (<= 8 blocks per shard within each treatise)
    by_treatise = defaultdict(list)
    for b in auth_blocks:
        by_treatise[b["treatise_id"]].append(b)
    block_to_shard = {}
    for tid, blks in by_treatise.items():
        if len(blks) <= 8:
            for b in blks:
                block_to_shard[b["question_block_id"]] = f"{tid}_Shard1"
        else:
            for i, b in enumerate(blks):
                shard_idx = (i // 8) + 1
                block_to_shard[b["question_block_id"]] = f"{tid}_Shard{shard_idx}"

    entries = []
    for b in auth_blocks:
        bid = b["question_block_id"]
        part_dir = PART_DIR[b["part"]]
        stem = PILOT_STEMS.get(bid, bid)
        is_tier3 = b["primary_register"] == "S5_EXEGETICAL_HISTORICAL"
        if is_tier3:
            tier = 3
        elif bid in TIER_1_HUBS:
            tier = 1
        else:
            tier = 2
        wave = assign_wave(b)
        entry = {
            "question_block_id": bid,
            "part": b["part"],
            "part_dir": part_dir,
            "treatise_id": b["treatise_id"],
            "spine_shard": block_to_shard[bid],
            "file_stem": stem,
            "tier": tier,
            "wave": wave,
            "is_pilot": b["is_pilot"],
            "primary_register": b["primary_register"],
            "questions": b["questions"],
            "articles": b["articles"],
            "st_ids": by_block_arts[bid],
            "non_bijective_st_ids": by_block_nb[bid],
            "phys_cosmology_st_ids": by_block_phys[bid],
            "packet_path": f"data/cache/packets/{bid}.md",
            "blind_a_path": f"FormalSumma/BlindA/{part_dir}/{stem}.lean" if tier == 1 else None,
            "blind_b_path": f"FormalSumma/BlindB/{part_dir}/{stem}.lean" if tier == 1 else None,
            "ip_path": f"FormalSumma/ImplicitPremises/{stem}.lean" if tier in (1, 2) else None,
            "adjudicated_path": f"FormalSumma/Adjudicated/{part_dir}/{stem}.lean" if tier in (1, 2) else None,
            "tier3_path": f"FormalSumma/Structure/Tier3/{part_dir}/{stem}.lean" if tier == 3 else None,
            "model_path": f"FormalSumma/Models/{part_dir}/{stem}Model.lean" if tier in (1, 2) else None,
            "mutant_path": f"FormalSumma/Mutants/{part_dir}/{stem}Mutants.lean" if tier in (1, 2) else None,
        }
        entries.append(entry)

    # Sanity checks
    wave_counts = Counter(e["wave"] for e in entries)
    tier_counts = Counter(e["tier"] for e in entries)
    total_arts = sum(e["articles"] for e in entries)
    assert total_arts == 2669, f"Expected 2669 Authentic articles, got {total_arts}"

    schedule = {
        "schema_version": "1.0.0",
        "scope": "AUTHENTIC_ST_ONLY_2669_ARTICLES",
        "total_blocks": len(entries),
        "total_articles": total_arts,
        "tier_counts": {f"tier_{k}": v for k, v in sorted(tier_counts.items())},
        "wave_counts": dict(sorted(wave_counts.items())),
        "blocks": entries,
    }
    SCHEDULE_PATH.write_text(json.dumps(schedule, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {SCHEDULE_PATH}: {len(entries)} blocks, {total_arts} articles")
    print("Tiers:", dict(sorted(tier_counts.items())))
    print("Waves:", dict(sorted(wave_counts.items())))
    for w in ["M3.1", "M3.2", "M3.3a", "M3.3b", "M3.3c", "M3.4"]:
        wb = [e for e in entries if e["wave"] == w]
        print(
            f"  {w:6s}: blocks={len(wb):2d} arts={sum(e['articles'] for e in wb):3d} "
            f"(T1={sum(e['tier']==1 for e in wb)}, T2={sum(e['tier']==2 for e in wb)}, T3={sum(e['tier']==3 for e in wb)})"
        )

    # Slice all 128 remaining packets
    rem = [e for e in entries if not e["is_pilot"]]
    print(f"\nSlicing {len(rem)} context packets (< 10 KB each)...")
    max_bytes = 0
    for e in rem:
        pkt = REPO_ROOT / e["packet_path"]
        if not pkt.exists():
            subprocess.run(
                [
                    sys.executable,
                    str(REPO_ROOT / "scripts" / "slice_context.py"),
                    "--cluster", e["question_block_id"],
                    "--log-tokens",
                    "--phase", "3",
                    "--wave", f"{e['wave']}_SLICE",
                    "--tier", str(e["tier"]),
                ],
                check=True,
                stdout=subprocess.DEVNULL,
            )
        sz = pkt.stat().st_size
        if sz >= 10240:
            raise SystemExit(f"ERROR: Packet {pkt} exceeds 10 KB ({sz} bytes)")
        if sz > max_bytes:
            max_bytes = sz
    print(f"ALL {len(rem)} PACKETS SIZED < 10 KB (max={max_bytes} bytes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
