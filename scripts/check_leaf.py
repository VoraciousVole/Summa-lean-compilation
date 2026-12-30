#!/usr/bin/env python3
"""Quote-free, pipe-free, timeout-bounded single-file Lean 4 leaf checker for parallel sub-agents."""
from __future__ import annotations

import argparse
import pathlib
import re
import subprocess
import sys

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "scripts"))
from verify_gate import strip_lean_comments  # noqa: E402


def main() -> int:
    ap = argparse.ArgumentParser(description="Verify a single Lean leaf module (zero pipes/quotes)")
    ap.add_argument("--file", required=True, help="Relative path from repo root (e.g. FormalSumma/...)")
    ap.add_argument("--expect-articles", type=int, default=0)
    ap.add_argument("--forbid-tactics", action="store_true")
    ap.add_argument("--min-mutants", type=int, default=0)
    ap.add_argument("--forbid-import", action="append", default=[])
    ap.add_argument("--timeout", type=int, default=120)
    args = ap.parse_args()

    rel = args.file.replace("\\", "/")
    if rel.startswith("/"):
        fp = pathlib.Path(rel)
    else:
        fp = REPO_ROOT / rel
    if not fp.exists():
        print(f"LEAF_CHECK_FAIL missing file: {fp}", file=sys.stderr)
        return 1

    raw = fp.read_text(encoding="utf-8")
    clean = strip_lean_comments(raw)
    errs = []

    for pat, label in [
        (r"\bsorry\b", "sorry"),
        (r"\badmit\b", "admit"),
        (r"(?m)^\s*(?:private\s+|noncomputable\s+)?axiom\b", "axiom"),
        (r"(?m)^\s*(?:private\s+)?constant\b", "constant"),
        (r"(?m)^\s*(?:private\s+|noncomputable\s+)?opaque\b", "opaque"),
        (r"\bnative_decide\b", "native_decide"),
    ]:
        if re.search(pat, clean):
            errs.append(f"forbidden {label}")

    if args.forbid_tactics:
        if re.search(r":=\s*by\b", clean):
            errs.append("forbidden tactic block (:= by)")
    else:
        if re.search(r":\s*True\s*:=", clean):
            errs.append("vacuous ': True :=' theorem")

    for bad_imp in args.forbid_import:
        if re.search(rf"import\s+FormalSumma\.{re.escape(bad_imp)}\b", clean):
            errs.append(f"forbidden import FormalSumma.{bad_imp}")

    if args.expect_articles > 0:
        st_ids = set(re.findall(r'st_id="([^"]+)"', raw))
        if len(st_ids) < args.expect_articles:
            errs.append(f"expected >= {args.expect_articles} unique st_id tags, got {len(st_ids)}")

    if args.min_mutants > 0:
        rn = len(re.findall(r"theorem\s+\w+_refuted\b", raw))
        sn = len(re.findall(r"theorem\s+\w+_counterfeit_sat\b", raw))
        if rn < args.min_mutants or sn < args.min_mutants:
            errs.append(f"expected >= {args.min_mutants} dual-proven mutants, got refuted={rn}, counterfeit_sat={sn}")

    if errs:
        print(f"LEAF_CHECK_FAIL {rel}: " + "; ".join(errs), file=sys.stderr)
        return 1

    env = {"PATH": "/root/.elan/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin", "HOME": "/root"}
    try:
        res = subprocess.run(
            ["lake", "env", "lean", str(fp)],
            cwd=str(REPO_ROOT),
            env=env,
            capture_output=True,
            text=True,
            timeout=args.timeout,
        )
    except subprocess.TimeoutExpired:
        print(f"LEAF_CHECK_FAIL {rel}: lake env lean timed out after {args.timeout}s", file=sys.stderr)
        return 1

    if res.returncode != 0:
        print(f"LEAF_CHECK_FAIL {rel} (lean exit {res.returncode}):", file=sys.stderr)
        if res.stdout:
            print(res.stdout[-2000:], file=sys.stderr)
        if res.stderr:
            print(res.stderr[-2000:], file=sys.stderr)
        return 1

    print(f"LEAF_CHECK_OK {rel}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
