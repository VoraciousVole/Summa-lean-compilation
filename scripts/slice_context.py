#!/usr/bin/env python3
"""Slice compact < 10 KB bilingual context packets per QuestionBlock cluster for leaf workers."""
from __future__ import annotations

import argparse
import json
import pathlib
import subprocess
import sys
from typing import Dict, List

import tiktoken

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
NORMALIZED_PATH = REPO_ROOT / "data" / "normalized" / "articles.jsonl"
STRUCTURAL_INDEX_PATH = REPO_ROOT / "data" / "graph" / "structural_index.json"
LEXICON_PATH = REPO_ROOT / "data" / "lexicon" / "thomistic_lexicon.json"
PACKETS_DIR = REPO_ROOT / "data" / "cache" / "packets"
MAX_PACKET_BYTES = 10200  # Strictly < 10 KB (10,240 bytes)


def load_articles_map() -> Dict[str, dict]:
    out: Dict[str, dict] = {}
    with NORMALIZED_PATH.open("r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line:
                rec = json.loads(line)
                out[rec["st_id"]] = rec
    return out


def truncate_words(text: str, limit: int) -> str:
    clean = " ".join(text.split())
    if len(clean) <= limit:
        return clean
    return clean[: max(0, limit - 3)].rsplit(" ", 1)[0] + "..."


def build_packet(cluster_id: str, max_bytes: int = MAX_PACKET_BYTES) -> pathlib.Path:
    idx = json.loads(STRUCTURAL_INDEX_PATH.read_text(encoding="utf-8"))
    nodes = [a for a in idx["articles"] if a["question_block_id"] == cluster_id]
    if not nodes:
        raise SystemExit(f"ERROR: No articles found for question_block_id={cluster_id}")

    norm_map = load_articles_map()
    lex = json.loads(LEXICON_PATH.read_text(encoding="utf-8"))
    lex_by_lemma = {e["latin_lemma"].lower(): e for e in lex["entries"]}

    # Collect referenced lexicon terms across cluster
    used_lemmas = []
    seen = set()
    for n in nodes:
        for lm in n["respondeo"]["detected_lexicon_lemmas"]:
            if lm.lower() not in seen and lm.lower() in lex_by_lemma:
                seen.add(lm.lower())
                used_lemmas.append(lex_by_lemma[lm.lower()])

    def render(la_lim: int, en_lim: int, obj_lim: int) -> str:
        lines: List[str] = []
        lines.append(f"# Sliced Context Packet: `{cluster_id}`")
        lines.append(
            f"- Articles: {len(nodes)} | Part: `{nodes[0]['part']}` | "
            f"Authorship: `{nodes[0]['authorship_layer']}` | Register: `{nodes[0]['primary_register']}`"
        )
        lines.append(
            f"- Non-bijective Disputatio articles: "
            f"{sum(1 for n in nodes if n['is_non_bijective_disputatio'])} | "
            f"PhysicalCosmology flagged: {sum(1 for n in nodes if n['requires_physical_cosmology'])}"
        )
        lines.append("\n## Locked Lexicon Lemmas (`thomistic_lexicon.json`)")
        if used_lemmas:
            lines.append(", ".join(f"`{e['lean_identifier']}` ({e['latin_lemma']})" for e in used_lemmas[:32]))
        else:
            lines.append("(See `FormalSumma/Kernel/*.lean`)")

        lines.append("\n## Articles (Bilingual Compressed Digest & Many-to-Many Disputatio Map)")
        for n in nodes:
            st_id = n["st_id"]
            raw = norm_map.get(st_id, {})
            nb_tag = " [NON-BIJ]" if n["is_non_bijective_disputatio"] else ""
            phys_tag = " [PHYS]" if n["requires_physical_cosmology"] else ""
            lines.append(f"\n### `{st_id}`{nb_tag}{phys_tag} — {truncate_words(n['title_en'], 120)}")
            if n.get("title_la"):
                lines.append(f"  LA: {truncate_words(n['title_la'], 110)}")
            res_map = "; ".join(
                f"{r['node_id']}->{','.join(r['targets'])}:{r['disposition']}" for r in n["resolutions"]
            )
            direct = n["respondeo"]["directly_resolves_targets"]
            d_str = f" | DirectResp:{','.join(direct)}" if direct else ""
            lines.append(
                f"  Disputatio: {len(n['objections'])} OBJ, {len(n['sed_contra'])} SC, "
                f"{len(n['resolutions'])} RES [{res_map}]{d_str}"
            )
            if la_lim > 0:
                la_resp = raw.get("respondeo_la", "")
                if la_resp:
                    lines.append(f"  Resp(LA): {truncate_words(la_resp, la_lim)}")
            if en_lim > 0:
                en_resp = raw.get("respondeo_en", "")
                if en_resp:
                    lines.append(f"  Resp(EN): {truncate_words(en_resp, en_lim)}")
            if obj_lim > 0 and raw.get("objections"):
                objs = [f"{o['node_id']}:{truncate_words(o.get('en',''), obj_lim)}" for o in raw["objections"][:3]]
                lines.append("  Obj: " + " | ".join(objs))
        return "\n".join(lines) + "\n"

    # Progressively tighten digest budgets so final packet is strictly < 10 KB
    content = ""
    for la_lim, en_lim, obj_lim in [
        (220, 260, 75),
        (160, 200, 55),
        (120, 150, 40),
        (80, 110, 0),
        (0, 95, 0),
        (0, 65, 0),
    ]:
        cand = render(la_lim, en_lim, obj_lim)
        if len(cand.encode("utf-8")) <= max_bytes:
            content = cand
            break
    if not content:
        content = render(0, 0, 0)[:max_bytes]

    PACKETS_DIR.mkdir(parents=True, exist_ok=True)
    out_path = PACKETS_DIR / f"{cluster_id}.md"
    out_path.write_text(content, encoding="utf-8")
    return out_path


def main() -> int:
    parser = argparse.ArgumentParser(description="Slice compact <10 KB context packet for a QuestionBlock cluster")
    parser.add_argument("--cluster", required=True)
    parser.add_argument("--log-tokens", action="store_true")
    parser.add_argument("--phase", default="2")
    parser.add_argument("--wave", default="WAVE_2A_SLICE")
    parser.add_argument("--tier", type=int, default=1)
    args = parser.parse_args()

    out_path = build_packet(args.cluster)
    raw = out_path.read_bytes()
    enc = tiktoken.get_encoding("cl100k_base")
    tok_count = len(enc.encode(raw.decode("utf-8")))
    idx = json.loads(STRUCTURAL_INDEX_PATH.read_text(encoding="utf-8"))
    n_arts = sum(1 for a in idx["articles"] if a["question_block_id"] == args.cluster)

    print(f"[SLICE OK] cluster={args.cluster} articles={n_arts} bytes={len(raw)} tokens={tok_count} path={out_path}")
    if len(raw) >= 10240:
        print(f"ERROR: Packet exceeds 10 KB limit ({len(raw)} bytes)!", file=sys.stderr)
        return 1

    if args.log_tokens:
        subprocess.run(
            [
                sys.executable,
                str(REPO_ROOT / "scripts" / "token_tracker.py"),
                "--log-event",
                "--phase", str(args.phase),
                "--wave", str(args.wave),
                "--tier", str(args.tier),
                "--cluster", args.cluster,
                "--articles", str(n_arts),
                "--in-tokens", str(tok_count),
                "--notes", f"Sliced packet {out_path.name} ({len(raw)} bytes)",
            ],
            check=True,
        )
    return 0


if __name__ == "__main__":
    sys.exit(main())
