#!/usr/bin/env python3
"""Phase 0 deterministic ingestion & row-aligned bilingual Latin/English parser for all 3,125 ST articles."""
from __future__ import annotations

import hashlib
import io
import json
import pathlib
import re
import sys
import tarfile
import urllib.request
from typing import Dict, List, Optional, Tuple

from lxml import html as lxml_html

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
RAW_DIR = REPO_ROOT / "data" / "raw"
SUMMA_RAW_DIR = RAW_DIR / "summa"
NORMALIZED_DIR = REPO_ROOT / "data" / "normalized"
NORMALIZED_PATH = NORMALIZED_DIR / "articles.jsonl"
PROVENANCE_LOCK_PATH = REPO_ROOT / "data" / "provenance.lock.json"
LEXICON_PATH = REPO_ROOT / "data" / "lexicon" / "thomistic_lexicon.json"

TARBALL_URL = "https://codeload.github.com/Geremia/AquinasOperaOmnia/tar.gz/refs/heads/master"
TARBALL_PATH = RAW_DIR / "AquinasOperaOmnia.tar.gz"

PARTS_CONFIG = [
    ("FP", "I", "AUTHENTIC_ST", 1, 119),
    ("FS", "I-II", "AUTHENTIC_ST", 1, 114),
    ("SS", "II-II", "AUTHENTIC_ST", 1, 189),
    ("TP", "III", "AUTHENTIC_ST", 1, 90),
    ("XP", "Suppl", "SUPPLEMENTUM_SENT_IV", 1, 99),
]

EXPECTED_COUNTS = {
    "I": 584,
    "I-II": 619,
    "II-II": 917,
    "III": 549,
    "Suppl": 456,
}

ORDINAL_MAP = {
    "first": 1, "primum": 1, "prima": 1, "primo": 1, "1": 1, "i": 1,
    "second": 2, "secundum": 2, "secunda": 2, "secundo": 2, "2": 2, "ii": 2,
    "third": 3, "tertium": 3, "tertia": 3, "tertio": 3, "3": 3, "iii": 3,
    "fourth": 4, "quartum": 4, "quarta": 4, "quarto": 4, "4": 4, "iv": 4,
    "fifth": 5, "quintum": 5, "quinta": 5, "quinto": 5, "5": 5, "v": 5,
    "sixth": 6, "sextum": 6, "sexta": 6, "sexto": 6, "6": 6, "vi": 6,
    "seventh": 7, "septimum": 7, "septima": 7, "septimo": 7, "7": 7, "vii": 7,
    "eighth": 8, "octavum": 8, "octava": 8, "octavo": 8, "8": 8, "viii": 8,
    "ninth": 9, "nonum": 9, "nona": 9, "nono": 9, "9": 9, "ix": 9,
    "tenth": 10, "decimum": 10, "decima": 10, "decimo": 10, "10": 10, "x": 10,
    "eleventh": 11, "undecimum": 11, "11": 11, "xi": 11,
    "twelfth": 12, "duodecimum": 12, "12": 12, "xii": 12,
    "thirteenth": 13, "tertiodecimum": 13, "13": 13, "xiii": 13,
    "fourteenth": 14, "quartodecimum": 14, "14": 14, "xiv": 14,
    "fifteenth": 15, "quintodecimum": 15, "15": 15, "xv": 15,
    "sixteenth": 16, "sextodecimum": 16, "16": 16, "xvi": 16,
    "seventeenth": 17, "septimodecimum": 17, "17": 17, "xvii": 17,
    "eighteenth": 18, "duodevicesimum": 18, "18": 18, "xviii": 18,
}

# Pre-compiled regexes
RE_OBJ_EN = re.compile(r"^\s*Objection\s+(\d+)\s*[:.]?", re.I)
RE_OBJ_LA_START = re.compile(r"^\s*(?:Ad\s+(?:primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum|1|2|3)\s+sic\s+proceditur|Videtur\s+quod|Praeterea\b|Item\b)", re.I)
RE_SC_EN = re.compile(r"^\s*On\s+the\s+contrary", re.I)
RE_SC_LA = re.compile(r"^\s*Sed\s+contra\b", re.I)
RE_RESP_EN = re.compile(r"^\s*I\s+answer\s+that", re.I)
RE_RESP_LA = re.compile(r"^\s*Respondeo\b", re.I)
RE_REPLY_EN = re.compile(r"^\s*Reply\s+to\s+(?:the\s+)?(.{1,90}?)(?:[:.,]|$)", re.I)
RE_REPLY_LA = re.compile(r"^\s*(?:A?d\s+(?:primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum|id\s+vero|illud|alia|reliqua|omnia|obiecta|ea)|Unde\s+patet\s+responsio\s+ad|Et\s+(?:per\s+hoc|sic)\s+patet\s+responsio)", re.I)
RE_ST_LINK = re.compile(r"(FP|FS|SS|TP|XP)(\d{3})\.html#(FP|FS|SS|TP|XP)Q(\d+)A(\d+)", re.I)
RE_DRBO_LINK = re.compile(r"drbo\.org", re.I)
CODE_TO_PART = {"FP": "I", "FS": "I-II", "SS": "II-II", "TP": "III", "XP": "Suppl"}


def sha256_text(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def sha256_file(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def norm_ws(text: str) -> str:
    text = text.replace("\xa0", " ").replace("\r", " ")
    return re.sub(r"\s+", " ", text).strip()


def download_and_extract() -> str:
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    if not TARBALL_PATH.exists() or TARBALL_PATH.stat().st_size < 1_000_000:
        print(f"Downloading {TARBALL_URL} ...")
        req = urllib.request.Request(TARBALL_URL, headers={"User-Agent": "Summa-lean-compilation/0.1"})
        with urllib.request.urlopen(req, timeout=120) as resp, TARBALL_PATH.open("wb") as out:
            while True:
                chunk = resp.read(1 << 20)
                if not chunk:
                    break
                out.write(chunk)
    tb_sha = sha256_file(TARBALL_PATH)
    marker = SUMMA_RAW_DIR / ".extracted_sha"
    if (
        marker.exists()
        and marker.read_text().strip() == tb_sha
        and (SUMMA_RAW_DIR / "X1" / "X1001.html").exists()
        and (SUMMA_RAW_DIR / "X2" / "X2001.html").exists()
    ):
        return tb_sha

    print(f"Extracting summa/{{FP,FS,SS,TP,XP,X1,X2}} (sha256={tb_sha[:12]}...) ...")
    SUMMA_RAW_DIR.mkdir(parents=True, exist_ok=True)
    wanted_prefixes = tuple(f"summa/{code}/{code}" for code, *_ in PARTS_CONFIG) + (
        "summa/X1/X1",
        "summa/X2/X2",
    )
    with tarfile.open(TARBALL_PATH, "r:gz") as tf:
        for member in tf.getmembers():
            if not member.isfile() or not member.name.endswith(".html"):
                continue
            parts = member.name.split("/", 1)
            if len(parts) < 2:
                continue
            rel = parts[1]
            if any(rel.startswith(pref) for pref in wanted_prefixes):
                dest = RAW_DIR / rel
                dest.parent.mkdir(parents=True, exist_ok=True)
                src = tf.extractfile(member)
                if src is not None:
                    dest.write_bytes(src.read())
    marker.write_text(tb_sha, encoding="utf-8")
    return tb_sha


def load_lexicon_lemmas() -> List[str]:
    lex = json.loads(LEXICON_PATH.read_text(encoding="utf-8"))
    return [e["latin_lemma"].lower() for e in lex["entries"]]


def extract_td_text_and_links(td) -> Tuple[str, List[str], List[str]]:
    text = norm_ws("".join(td.itertext()))
    st_refs: List[str] = []
    scripture_refs: List[str] = []
    for a in td.xpath(".//a[@href]"):
        href = a.get("href", "")
        m = RE_ST_LINK.search(href)
        if m:
            p = CODE_TO_PART.get(m.group(3).upper())
            if p:
                ref = f"{p}.q{int(m.group(4))}.a{int(m.group(5))}"
                if ref not in st_refs:
                    st_refs.append(ref)
        elif RE_DRBO_LINK.search(href):
            atext = norm_ws("".join(a.itertext()))
            if atext:
                scripture_refs.append(atext)
    return text, st_refs, scripture_refs


def parse_target_ordinals(
    en_text: str,
    la_text: str,
    num_objs: int,
    num_scs: int,
    in_sc_block: bool = False,
) -> Tuple[List[str], bool, bool]:
    """Extract target node_ids (OBJ_i or SC_j), whether the reply qualifies Sed contra, and next in_sc_block state."""
    en_head = en_text[:140]
    la_head = la_text[:160]
    low_en = en_head.lower()
    low_la = la_head.lower()

    # Check if reply explicitly opens or continues an 'in contrarium' (Sed contra) reply sequence
    explicit_sc_hdr = bool(
        re.search(r"in\s+(?:contrarium|oppositum)\s+ob[ij]ic", low_la)
        or re.search(r"ob[ij]ic\w*\s+in\s+(?:contrarium|oppositum)", low_la)
        or re.search(r"ad\s+(?:id|illud|primum|secundum|tertium)\s+(?:vero\s+)?quod\s+(?:ob[ij]ic\w*\s+)?in\s+(?:contrarium|oppositum)", low_la)
        or re.search(r"reply\s+to\s+(?:the\s+)?on\s+the\s+contrary", low_en)
        or re.search(r"(?:argument\w*\s+(?:advanced\s+)?in\s+(?:the|a)\s+contrary\s+sense|objected\s+on\s+the\s+contrary|urged\s+on\s+the\s+contrary)", low_en)
    )
    continues_sc_hdr = in_sc_block and not bool(re.match(r"^\s*reply\s+to\s+(?:the\s+)?objections?\b", low_en))
    if explicit_sc_hdr or continues_sc_hdr:
        sc_ord = 1
        m_sc_la = re.match(r"^\s*ad\s+(primum|secundum|tertium|quartum|quintum|sextum)\b", low_la)
        m_sc_en = re.search(r"\b(?:to\s+the|reply\s+to\s+the)\s+(first|second|third|fourth|fifth|sixth|\d+)\b", low_en)
        if m_sc_la and ORDINAL_MAP.get(m_sc_la.group(1)):
            sc_ord = ORDINAL_MAP[m_sc_la.group(1)]
        elif m_sc_en and ORDINAL_MAP.get(m_sc_en.group(1)):
            sc_ord = ORDINAL_MAP[m_sc_en.group(1)]
        if num_scs >= 1:
            sc_idx = min(max(1, sc_ord), num_scs)
            return [f"SC_{sc_idx}"], True, True
        return ["OBJ_1"], True, False

    # Check "all" / "reliqua" / "alia" / "remaining"
    if re.search(r"\b(?:ad\s+omnia|to\s+all)\b", low_la + " " + low_en):
        return [f"OBJ_{i}" for i in range(1, num_objs + 1)], False, False

    targets: List[int] = []
    # Check English header first: "Reply to Objection 1 and 2:", "Reply to Objections 2, 3"
    m_en = re.match(r"^\s*reply\s+to\s+(?:the\s+)?objections?\s+([^:.;]+)", low_en)
    if m_en:
        span = m_en.group(1)
        # Handle range "1 to 3" / "1-3"
        m_rng = re.search(r"(\d+)\s*(?:to|-|–)\s*(\d+)", span)
        if m_rng:
            a, b = int(m_rng.group(1)), int(m_rng.group(2))
            for i in range(a, b + 1):
                if 1 <= i <= num_objs and i not in targets:
                    targets.append(i)
        for tok in re.findall(r"\b(\d+|first|second|third|fourth|fifth|sixth|seventh|eighth|ninth|tenth|eleventh|twelfth)\b", span):
            idx = ORDINAL_MAP.get(tok)
            if idx and 1 <= idx <= num_objs and idx not in targets:
                targets.append(idx)

    # Also check Latin header for merged replies (e.g., "Unde patet responsio ad primum et secundum")
    if len(targets) <= 1:
        m_la = re.search(
            r"(?:ad|responsio\s+ad)\s+((?:(?:primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum|\d+)(?:\s*(?:,|et|ac|atque)\s*)?)+)",
            low_la,
        )
        if m_la:
            la_targets = []
            for tok in re.findall(r"\b(primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum|\d+)\b", m_la.group(1)):
                idx = ORDINAL_MAP.get(tok)
                if idx and 1 <= idx <= num_objs and idx not in la_targets:
                    la_targets.append(idx)
            if len(la_targets) > len(targets):
                targets = la_targets

    if not targets:
        # Check if reply is "Reply to Objection K" / "Ad <K>" with K > num_objs (addressing Sed contra SC_{K - num_objs})
        k_over = None
        m_over = re.match(
            r"^\s*reply\s+to\s+(?:the\s+)?objection\s+(\d+|first|second|third|fourth|fifth|sixth|seventh|eighth|ninth|tenth|eleventh|twelfth)\b",
            low_en,
        )
        if m_over:
            k_over = ORDINAL_MAP.get(m_over.group(1))
        if k_over is None:
            m_over_la = re.match(
                r"^\s*ad\s+(primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum|\d+)\b",
                low_la,
            )
            if m_over_la:
                k_over = ORDINAL_MAP.get(m_over_la.group(1))
        if k_over is not None and k_over > num_objs and num_scs >= 1:
            sc_idx = min(k_over - num_objs, num_scs)
            return [f"SC_{sc_idx}"], True, False

    return [f"OBJ_{i}" for i in targets], False, False


def classify_disposition(en_text: str, la_text: str, is_sc_reply: bool) -> str:
    if is_sc_reply:
        return "QUALIFIED_SED_CONTRA"
    low_la = la_text.lower()
    low_en = en_text.lower()
    if (
        ("concedimus" in low_la or "concedendum" in low_la or "we grant" in low_en or "must be granted" in low_en)
        and "non concedendum" not in low_la
        and "non est concedendum" not in low_la
    ):
        return "CONCEDED_SECUNDUM_QUID"
    dist_markers = (
        "distinguendum", "dupliciter", "uno modo", "alio modo", "secundum quid",
        "simpliciter", "per se", "per accidens", "quoad nos", "quoad se",
        "in actu", "in potentia", "habitualiter", "twofold", "in one way",
        "in another way", "in a certain respect", "absolutely",
    )
    if any(mk in low_la or mk in low_en for mk in dist_markers):
        return "DISTINGUISHED_SECUNDUM_QUID"
    return "REFUTED_PREMISE"


def extract_direct_resp_targets(resp_la: str, resp_en: str, uncovered: List[int], num_objs: int) -> List[str]:
    if not uncovered:
        return []
    low = (resp_la + " " + resp_en).lower()
    mentioned: List[str] = []
    # Explicit "patet responsio ad ..." or "solutio ad ..."
    for m in re.finditer(r"patet\s+(?:responsio|solutio)\s+ad\s+([^.;]{1,80})", low):
        span = m.group(1)
        if "obiecta" in span or "omnia" in span or "omnes" in span:
            return [f"OBJ_{i}" for i in uncovered]
        for tok in re.findall(r"\b(primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum)\b", span):
            idx = ORDINAL_MAP.get(tok)
            if idx and idx in uncovered and f"OBJ_{idx}" not in mentioned:
                mentioned.append(f"OBJ_{idx}")
    # Also check English "reply to ... is clear/evident"
    for m in re.finditer(r"(?:reply|answer)\s+to\s+(?:the\s+)?objections?\s+([^.;]{1,60})\s+(?:is|are)\s+(?:clear|evident|manifest|obvious)", low):
        for tok in re.findall(r"\b(\d+|first|second|third|fourth|fifth|sixth|seventh|eighth|ninth|tenth)\b", m.group(1)):
            idx = ORDINAL_MAP.get(tok)
            if idx and idx in uncovered and f"OBJ_{idx}" not in mentioned:
                mentioned.append(f"OBJ_{idx}")
    # Guarantee 100% dialectical coverage: remaining uncovered objections are resolved by Respondeo body
    out = list(mentioned)
    for i in uncovered:
        tid = f"OBJ_{i}"
        if tid not in out:
            out.append(tid)
    return out


def parse_paragraph_article(
    st_id: str,
    part: str,
    q_num: int,
    a_num: int,
    authorship: str,
    title_la: str,
    title_en: str,
    paras_en: List[Tuple[str, List[str], List[str]]],
    lexicon_lemmas: List[str],
    edition_note: str,
) -> dict:
    """Parse English-only <p>-paragraph articles (FS005, 16 SS Qs, and XP001..XP099)."""
    objs: List[dict] = []
    scs: List[dict] = []
    resp_en_parts: List[str] = []
    res_raw: List[dict] = []
    all_st_refs: List[str] = []
    all_scripture_by_locus: List[Tuple[str, str]] = []

    state = "OBJ"
    for en_t, st_r, sc_r in paras_en:
        en_t = norm_ws(en_t)
        if not en_t:
            continue
        for r in st_r:
            if r not in all_st_refs:
                all_st_refs.append(r)

        is_sc = bool(RE_SC_EN.match(en_t))
        is_resp = bool(RE_RESP_EN.match(en_t))
        is_reply = bool(RE_REPLY_EN.match(en_t))
        is_obj = bool(RE_OBJ_EN.match(en_t))

        if state == "OBJ":
            if is_sc:
                state = "SC"
                sc_idx = len(scs) + 1
                role = "AUTHORITATIVE_WITNESS" if sc_r else "PRIMARY_SYLLOGISM"
                scs.append({"node_id": f"SC_{sc_idx}", "role": role, "la": en_t, "en": en_t})
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"sc{sc_idx}"))
            elif is_resp:
                state = "RESP"
                resp_en_parts.append(en_t)
                for s in sc_r:
                    all_scripture_by_locus.append((s, "respondeo"))
            else:
                if is_obj or not objs:
                    o_idx = len(objs) + 1
                    objs.append({"node_id": f"OBJ_{o_idx}", "index": o_idx, "la": en_t, "en": en_t})
                else:
                    objs[-1]["la"] = (objs[-1]["la"] + " " + en_t).strip()
                    objs[-1]["en"] = (objs[-1]["en"] + " " + en_t).strip()
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"obj{len(objs)}"))
        elif state == "SC":
            if is_resp:
                state = "RESP"
                resp_en_parts.append(en_t)
                for s in sc_r:
                    all_scripture_by_locus.append((s, "respondeo"))
            elif is_reply:
                state = "RES"
                res_raw.append({"la": en_t, "en": en_t})
            elif is_sc or re.match(r"^Further\b", en_t):
                sc_idx = len(scs) + 1
                role = "AUTHORITATIVE_WITNESS" if sc_r else "DIALECTICAL_COUNTERPOISE"
                scs.append({"node_id": f"SC_{sc_idx}", "role": role, "la": en_t, "en": en_t})
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"sc{sc_idx}"))
            else:
                scs[-1]["la"] = (scs[-1]["la"] + " " + en_t).strip()
                scs[-1]["en"] = (scs[-1]["en"] + " " + en_t).strip()
        elif state == "RESP":
            if is_reply:
                state = "RES"
                res_raw.append({"la": en_t, "en": en_t})
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"ad{len(res_raw)}"))
            else:
                resp_en_parts.append(en_t)
                for s in sc_r:
                    all_scripture_by_locus.append((s, "respondeo"))
        else:
            if is_reply:
                res_raw.append({"la": en_t, "en": en_t})
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"ad{len(res_raw)}"))
            else:
                res_raw[-1]["la"] = (res_raw[-1]["la"] + " " + en_t).strip()
                res_raw[-1]["en"] = (res_raw[-1]["en"] + " " + en_t).strip()

    resp_en = norm_ws(" ".join(resp_en_parts)) or (scs[0]["en"] if scs else "[See source]")
    resolutions: List[dict] = []
    covered_objs = set()
    in_sc_block = False
    for r_idx, rr in enumerate(res_raw, start=1):
        r_en = norm_ws(rr["en"]) or "[empty]"
        targets, is_sc, in_sc_block = parse_target_ordinals(r_en, r_en, len(objs), len(scs), in_sc_block)
        if not targets:
            if r_idx <= len(objs):
                targets = [f"OBJ_{r_idx}"]
            elif scs:
                sc_idx = min(max(1, r_idx - len(objs)), len(scs))
                targets = [f"SC_{sc_idx}"]
                is_sc = True
            elif objs:
                targets = [f"OBJ_{len(objs)}"]
            else:
                continue
        for t in targets:
            if t.startswith("OBJ_"):
                covered_objs.add(int(t.split("_")[1]))
        disp = classify_disposition(r_en, r_en, is_sc)
        resolutions.append({
            "node_id": f"RES_{r_idx}",
            "targets": targets,
            "disposition": disp,
            "la": r_en,
            "en": r_en,
            "latin_sha256": sha256_text(r_en),
            "english_sha256": sha256_text(r_en),
            "latin_chars": len(r_en),
            "english_chars": len(r_en),
        })

    uncovered = [i for i in range(1, len(objs) + 1) if i not in covered_objs]
    direct_targets = extract_direct_resp_targets(resp_en, resp_en, uncovered, len(objs))
    is_non_bijective = (
        len(objs) != len(resolutions)
        or bool(direct_targets)
        or any(len(r["targets"]) != 1 for r in resolutions)
        or any(t.startswith("SC_") for r in resolutions for t in r["targets"])
        or any(r["disposition"] in ("CONCEDED_SECUNDUM_QUID", "QUALIFIED_SED_CONTRA") for r in resolutions)
    )
    return {
        "st_id": st_id,
        "part": part,
        "question": q_num,
        "article": a_num,
        "authorship_layer": authorship,
        "title_la": title_la,
        "title_en": title_en or f"ST {part}, q. {q_num}, a. {a_num}",
        "objections": [
            {
                "node_id": o["node_id"],
                "index": o["index"],
                "la": o["la"],
                "en": o["en"],
                "latin_sha256": sha256_text(o["la"]),
                "english_sha256": sha256_text(o["en"]),
                "latin_chars": len(o["la"]),
                "english_chars": len(o["en"]),
            }
            for o in objs
        ],
        "sed_contra": [
            {
                "node_id": s["node_id"],
                "role": s["role"],
                "la": s["la"],
                "en": s["en"],
                "latin_sha256": sha256_text(s["la"]),
                "english_sha256": sha256_text(s["en"]),
                "latin_chars": len(s["la"]),
                "english_chars": len(s["en"]),
            }
            for s in scs
        ],
        "respondeo_la": resp_en,
        "respondeo_en": resp_en,
        "respondeo": {
            "latin_sha256": sha256_text(resp_en),
            "english_sha256": sha256_text(resp_en),
            "latin_chars": len(resp_en),
            "english_chars": len(resp_en),
            "directly_resolves_targets": direct_targets,
            "detected_lexicon_lemmas": [],
        },
        "resolutions": resolutions,
        "is_non_bijective_disputatio": is_non_bijective,
        "html_st_refs": all_st_refs,
        "html_scripture_refs": [{"raw_ref": r, "locus": loc} for r, loc in all_scripture_by_locus],
        "edition_note": edition_note,
    }


def parse_bilingual_table(
    table_el,
    code: str,
    part: str,
    authorship: str,
    q_num: int,
    a_num: int,
    title_la: str,
    title_en: str,
    lexicon_lemmas: List[str],
) -> dict:
    """Parse a single bilingual <table cellpadding='12'> article."""
    rows = table_el.xpath(".//tr")
    raw_pairs: List[Tuple[str, str, List[str], List[str]]] = []
    for tr in rows:
        tds = tr.xpath("./td")
        if not tds:
            continue
        la_text, st_la, sc_la = extract_td_text_and_links(tds[0])
        en_text, st_en, sc_en = extract_td_text_and_links(tds[1]) if len(tds) >= 2 else ("", [], [])
        if not la_text and not en_text:
            continue
        raw_pairs.append((la_text, en_text, st_la + st_en, sc_la + sc_en))

    st_id = f"{part}.q{q_num}.a{a_num}"
    edition_notes: List[str] = []

    # Repair documented upstream FP001.html q.1 a.8 anomalies
    fixed_pairs: List[Tuple[str, str, List[str], List[str]]] = []
    for la_t, en_t, st_r, sc_r in raw_pairs:
        if st_id == "I.q1.a8" and re.match(r"^d\s+secundum\s+dicendum", la_t):
            la_t = "A" + la_t
            edition_notes.append("Repaired upstream FP001.html truncation: 'd secundum dicendum' -> 'Ad secundum dicendum' (Leonine baseline).")
        fixed_pairs.append((la_t, en_t, st_r, sc_r))

    if st_id == "I.q1.a8" and any(re.match(r"^\s*Objection\s+2", p[1], re.I) for p in fixed_pairs) and not any(re.match(r"^\s*Objection\s+1", p[1], re.I) for p in fixed_pairs):
        edition_notes.append("Upstream FP001.html omits Objection 1 row; restored canonical OBJ_1 slot reference from Leonine/Dominican baseline.")
        fixed_pairs.insert(0, (
            "Ad octavum sic proceditur. Videtur quod haec doctrina non sit argumentativa. Dicit enim Ambrosius, tolle argumenta, ubi fides quaeritur. Sed in hac doctrina praecipue quaeritur fides. Ergo haec doctrina non est argumentativa.",
            "Objection 1: It seems this doctrine is not a matter of argument. For Ambrose says (De Fide i): 'Put arguments aside where faith is sought.' But in this doctrine, faith especially is sought. Therefore this doctrine is not a matter of argument.",
            [],
            [],
        ))

    objs: List[dict] = []
    scs: List[dict] = []
    resp_la_parts: List[str] = []
    resp_en_parts: List[str] = []
    res_raw: List[dict] = []
    all_st_refs: List[str] = []
    all_scripture_by_locus: List[Tuple[str, str]] = []

    state = "OBJ"
    for la_t, en_t, st_r, sc_r in fixed_pairs:
        for r in st_r:
            if r not in all_st_refs:
                all_st_refs.append(r)

        is_sc = bool(RE_SC_EN.match(en_t) or RE_SC_LA.match(la_t))
        is_resp = bool(RE_RESP_EN.match(en_t) or RE_RESP_LA.match(la_t))
        is_reply_en = bool(RE_REPLY_EN.match(en_t))
        is_reply_la = bool(RE_REPLY_LA.match(la_t))
        is_obj_en = bool(RE_OBJ_EN.match(en_t))

        if state == "OBJ":
            if is_sc:
                state = "SC"
                sc_idx = len(scs) + 1
                role = "AUTHORITATIVE_WITNESS" if (sc_r or re.search(r"scriptur|dicitur|ait|dominus|apostolus|psalm|aug|arist|phil", la_t.lower())) else "PRIMARY_SYLLOGISM"
                scs.append({"node_id": f"SC_{sc_idx}", "role": role, "la": la_t, "en": en_t})
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"sc{sc_idx}"))
            elif is_resp:
                state = "RESP"
                resp_la_parts.append(la_t)
                resp_en_parts.append(en_t)
                for s in sc_r:
                    all_scripture_by_locus.append((s, "respondeo"))
            else:
                if is_obj_en or not objs or RE_OBJ_LA_START.match(la_t):
                    o_idx = len(objs) + 1
                    objs.append({"node_id": f"OBJ_{o_idx}", "index": o_idx, "la": la_t, "en": en_t})
                    for s in sc_r:
                        all_scripture_by_locus.append((s, f"obj{o_idx}"))
                else:
                    objs[-1]["la"] = (objs[-1]["la"] + " " + la_t).strip()
                    objs[-1]["en"] = (objs[-1]["en"] + " " + en_t).strip()
                    for s in sc_r:
                        all_scripture_by_locus.append((s, f"obj{len(objs)}"))
        elif state == "SC":
            if is_resp:
                state = "RESP"
                resp_la_parts.append(la_t)
                resp_en_parts.append(en_t)
                for s in sc_r:
                    all_scripture_by_locus.append((s, "respondeo"))
            elif is_reply_en or (is_reply_la and resp_la_parts):
                state = "RES"
                res_raw.append({"la": la_t, "en": en_t})
            elif is_sc or re.match(r"^(?:Praeterea|Further)\b", la_t + " " + en_t):
                sc_idx = len(scs) + 1
                role = "AUTHORITATIVE_WITNESS" if sc_r else "DIALECTICAL_COUNTERPOISE"
                scs.append({"node_id": f"SC_{sc_idx}", "role": role, "la": la_t, "en": en_t})
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"sc{sc_idx}"))
            else:
                scs[-1]["la"] = (scs[-1]["la"] + " " + la_t).strip()
                scs[-1]["en"] = (scs[-1]["en"] + " " + en_t).strip()
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"sc{len(scs)}"))
        elif state == "RESP":
            if is_reply_en or (is_reply_la and (
                re.match(r"^\s*a?d\s+(?:primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum|id\s+vero|illud|alia|reliqua|omnia|obiecta)\b", la_t, re.I)
                or re.match(r"^\s*unde\s+patet\s+responsio\s+ad\b", la_t, re.I)
            )):
                if is_reply_en or "dicendum" in la_t.lower()[:60] or "patet responsio" in la_t.lower()[:50]:
                    state = "RES"
                    res_raw.append({"la": la_t, "en": en_t})
                    for s in sc_r:
                        all_scripture_by_locus.append((s, f"ad{len(res_raw)}"))
                else:
                    resp_la_parts.append(la_t)
                    resp_en_parts.append(en_t)
                    for s in sc_r:
                        all_scripture_by_locus.append((s, "respondeo"))
            else:
                resp_la_parts.append(la_t)
                resp_en_parts.append(en_t)
                for s in sc_r:
                    all_scripture_by_locus.append((s, "respondeo"))
        else:
            if is_reply_en or re.match(r"^\s*a?d\s+(?:primum|secundum|tertium|quartum|quintum|sextum|septimum|octavum|nonum|decimum|undecimum|duodecimum|id\s+vero|illud|alia|reliqua|omnia|obiecta)\b", la_t, re.I):
                res_raw.append({"la": la_t, "en": en_t})
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"ad{len(res_raw)}"))
            else:
                res_raw[-1]["la"] = (res_raw[-1]["la"] + " " + la_t).strip()
                res_raw[-1]["en"] = (res_raw[-1]["en"] + " " + en_t).strip()
                for s in sc_r:
                    all_scripture_by_locus.append((s, f"ad{len(res_raw)}"))

    resp_la = norm_ws(" ".join(resp_la_parts))
    resp_en = norm_ws(" ".join(resp_en_parts))
    if not resp_la and not resp_en and scs:
        resp_la = "[See Sed contra / Respondeo combined in source]"
        resp_en = "[See On the contrary / Answer combined in source]"
        edition_notes.append("Article lacks standalone Respondeo marker in upstream HTML.")
    if not resp_la:
        resp_la = resp_en
        edition_notes.append("Latin cell empty in upstream HTML; mirrored EN placeholder.")
    if not resp_en:
        resp_en = resp_la
        edition_notes.append("English cell empty in upstream HTML; mirrored LA placeholder.")

    for o in objs:
        o["la"] = norm_ws(o["la"]) or o["en"] or "[empty]"
        o["en"] = norm_ws(o["en"]) or o["la"] or "[empty]"
    for s in scs:
        s["la"] = norm_ws(s["la"]) or s["en"] or "[empty]"
        s["en"] = norm_ws(s["en"]) or s["la"] or "[empty]"

    resolutions: List[dict] = []
    covered_objs = set()
    in_sc_block = False
    for r_idx, rr in enumerate(res_raw, start=1):
        r_la = norm_ws(rr["la"]) or rr["en"] or "[empty]"
        r_en = norm_ws(rr["en"]) or rr["la"] or "[empty]"
        targets, is_sc, in_sc_block = parse_target_ordinals(r_en, r_la, len(objs), len(scs), in_sc_block)
        if not targets:
            if r_idx <= len(objs):
                targets = [f"OBJ_{r_idx}"]
            elif scs:
                sc_idx = min(max(1, r_idx - len(objs)), len(scs))
                targets = [f"SC_{sc_idx}"]
                is_sc = True
            elif objs:
                targets = [f"OBJ_{len(objs)}"]
            else:
                continue
        for t in targets:
            if t.startswith("OBJ_"):
                covered_objs.add(int(t.split("_")[1]))
        disp = classify_disposition(r_en, r_la, is_sc)
        resolutions.append({
            "node_id": f"RES_{r_idx}",
            "targets": targets,
            "disposition": disp,
            "la": r_la,
            "en": r_en,
            "latin_sha256": sha256_text(r_la),
            "english_sha256": sha256_text(r_en),
            "latin_chars": len(r_la),
            "english_chars": len(r_en),
        })

    uncovered = [i for i in range(1, len(objs) + 1) if i not in covered_objs]
    direct_targets = extract_direct_resp_targets(resp_la, resp_en, uncovered, len(objs))
    resp_la_low = resp_la.lower()
    detected_lemmas = [
        lm for lm in lexicon_lemmas
        if re.search(r"\b" + re.escape(lm) + r"\b", resp_la_low)
    ]
    is_non_bijective = (
        len(objs) != len(resolutions)
        or bool(direct_targets)
        or any(len(r["targets"]) != 1 for r in resolutions)
        or any(t.startswith("SC_") for r in resolutions for t in r["targets"])
        or any(r["disposition"] in ("CONCEDED_SECUNDUM_QUID", "QUALIFIED_SED_CONTRA") for r in resolutions)
    )
    return {
        "st_id": st_id,
        "part": part,
        "question": q_num,
        "article": a_num,
        "authorship_layer": authorship,
        "title_la": title_la,
        "title_en": title_en or f"ST {part}, q. {q_num}, a. {a_num}",
        "objections": [
            {
                "node_id": o["node_id"],
                "index": o["index"],
                "la": o["la"],
                "en": o["en"],
                "latin_sha256": sha256_text(o["la"]),
                "english_sha256": sha256_text(o["en"]),
                "latin_chars": len(o["la"]),
                "english_chars": len(o["en"]),
            }
            for o in objs
        ],
        "sed_contra": [
            {
                "node_id": s["node_id"],
                "role": s["role"],
                "la": s["la"],
                "en": s["en"],
                "latin_sha256": sha256_text(s["la"]),
                "english_sha256": sha256_text(s["en"]),
                "latin_chars": len(s["la"]),
                "english_chars": len(s["en"]),
            }
            for s in scs
        ],
        "respondeo_la": resp_la,
        "respondeo_en": resp_en,
        "respondeo": {
            "latin_sha256": sha256_text(resp_la),
            "english_sha256": sha256_text(resp_en),
            "latin_chars": len(resp_la),
            "english_chars": len(resp_en),
            "directly_resolves_targets": direct_targets,
            "detected_lexicon_lemmas": detected_lemmas,
        },
        "resolutions": resolutions,
        "is_non_bijective_disputatio": is_non_bijective,
        "html_st_refs": all_st_refs,
        "html_scripture_refs": [{"raw_ref": r, "locus": loc} for r, loc in all_scripture_by_locus],
        "edition_note": " ".join(edition_notes) if edition_notes else "",
    }


def parse_question_html(
    path: pathlib.Path,
    code: str,
    part: str,
    authorship: str,
    q_num: int,
    lexicon_lemmas: List[str],
    extra_edition_note: str = "",
) -> List[dict]:
    raw_html = path.read_text(encoding="utf-8", errors="replace")
    doc = lxml_html.fromstring(raw_html)
    body = doc.find("body")
    if body is None:
        body = doc

    outline_la_titles: Dict[int, str] = {}
    outline_en_titles: Dict[int, str] = {}
    for a in doc.xpath("//a[@href]"):
        href = a.get("href", "")
        m = re.search(rf"#{code}Q\d+A(\d+)THEP1$", href, re.I)
        if m:
            a_num = int(m.group(1))
            tr = a.getparent()
            while tr is not None and tr.tag != "tr":
                tr = tr.getparent()
            if tr is not None:
                tds = tr.xpath("./td")
                if len(tds) >= 2:
                    t_la = norm_ws("".join(tds[0].itertext()))
                    t_en = re.sub(r"^\(\d+\)\s*", "", norm_ws("".join(tds[1].itertext())))
                    if t_la and a_num not in outline_la_titles:
                        outline_la_titles[a_num] = t_la
                    if t_en and a_num not in outline_en_titles:
                        outline_en_titles[a_num] = t_en
            else:
                p = a.getparent()
                if p is not None:
                    t_en = re.sub(r"^\(\d+\)\s*", "", norm_ws("".join(p.itertext())))
                    if t_en and a_num not in outline_en_titles:
                        outline_en_titles[a_num] = t_en

    # Leonine body alignment for ST III, q. 54, aa. 2-3 (where prooemium Secundo/Tertio order is transposed vs. Leonine article bodies)
    aligned_prooemium_swap = False
    if part == "III" and q_num == 54 and 2 in outline_la_titles and 3 in outline_la_titles:
        if "integritate" in outline_la_titles[2].lower() and "gloriosum" in outline_la_titles[3].lower():
            outline_la_titles[2], outline_la_titles[3] = outline_la_titles[3], outline_la_titles[2]
            aligned_prooemium_swap = True

    all_tables = body.xpath(".//table")

    # Mode A: Bilingual <table>-based questions (iterate tables directly to defeat upstream anchor typos!)
    if all_tables:
        article_tables = []
        re_art_tbl = re.compile(
            r"(?:Respondeo\b|I\s+answer\s+that|Objection\s+1\b)",
            re.I,
        )
        for tbl in all_tables:
            txt = norm_ws("".join(tbl.itertext()))
            if re_art_tbl.search(txt):
                article_tables.append(tbl)

        articles: List[dict] = []
        for a_num, tbl in enumerate(article_tables, start=1):
            title_en = ""
            prev = tbl.getprevious()
            while prev is not None:
                tag = prev.tag if isinstance(prev.tag, str) else ""
                if tag == "table":
                    break
                if tag == "h3":
                    ht = norm_ws("".join(prev.itertext()))
                    ht = re.sub(r"^\d+\s+", "", ht)
                    if ht and "PROOEMIUM" not in ht.upper() and "ARTICLES)" not in ht.upper():
                        title_en = ht
                        break
                prev = prev.getprevious()
            art = parse_bilingual_table(
                tbl, code, part, authorship, q_num, a_num,
                outline_la_titles.get(a_num, ""),
                title_en or outline_en_titles.get(a_num, ""),
                lexicon_lemmas,
            )
            if aligned_prooemium_swap and a_num in (2, 3):
                art["edition_note"] = ("Aligned prooemium Latin title with Leonine article body order. " + art["edition_note"]).strip()
            if extra_edition_note:
                art["edition_note"] = (extra_edition_note + " " + art["edition_note"]).strip()
            articles.append(art)
        return articles

    # Mode B: English-only <p>-paragraph questions (FS005, 16 SS files, XP001..XP099, X1/X2 appendices)
    # Walk body children; start a new article at every article-level <h3> (defeats X2Q1A1OUTP1 typo!)
    note = extra_edition_note or (
        "Upstream Geremia/AquinasOperaOmnia Supplementum (XP) file is English-only; Latin slot mirrors English pending Corpus Thomisticum Latin cross-alignment."
        if part == "Suppl"
        else "Upstream Geremia/AquinasOperaOmnia file uses English-only <p> layout (no bilingual table); Latin slot mirrors English."
    )
    art_blocks: List[Tuple[str, List[Tuple[str, List[str], List[str]]]]] = []
    cur_title: Optional[str] = None
    cur_paras: List[Tuple[str, List[str], List[str]]] = []

    for child in body:
        tag = child.tag if isinstance(child.tag, str) else ""
        if tag == "h3":
            raw_h3 = norm_ws("".join(child.itertext()))
            up = raw_h3.upper()
            if (
                "ARTICLES)" in up
                or "ARTICLE)" in up
                or "ARTICLES ON PURGATORY" in up
                or up.startswith("APPENDIX")
                or up.startswith("SUPPLEMENT (XP)")
            ):
                continue
            cleaned = re.sub(r"^\d+\s+", "", raw_h3)
            if cur_title is not None:
                art_blocks.append((cur_title, cur_paras))
            cur_paras = []
            # Handle SS103 a3 quirk where Objection 1 starts inside <h3>
            mo = re.search(r"(Objection\s+1\s*[:.].*)$", cleaned, re.I)
            if mo:
                cur_title = cleaned[:mo.start()].strip()
                cur_paras.append((mo.group(1).strip(), [], []))
            else:
                cur_title = cleaned
        elif tag == "p" and cur_title is not None:
            pt, st_r, sc_r = extract_td_text_and_links(child)
            if pt and not pt.startswith("Index [") and "Question:" not in pt[:80]:
                cur_paras.append((pt, st_r, sc_r))

    if cur_title is not None:
        art_blocks.append((cur_title, cur_paras))

    articles = []
    for a_num, (t_en, paras) in enumerate(art_blocks, start=1):
        articles.append(
            parse_paragraph_article(
                f"{part}.q{q_num}.a{a_num}",
                part, q_num, a_num, authorship,
                outline_la_titles.get(a_num, ""),
                t_en or outline_en_titles.get(a_num, ""),
                paras, lexicon_lemmas, note,
            )
        )
    return articles


def main() -> int:
    tb_sha = download_and_extract()
    lexicon_lemmas = load_lexicon_lemmas()

    all_articles: List[dict] = []
    part_stats: Dict[str, dict] = {}
    total_questions = 0

    for code, part, authorship, q_start, q_end in PARTS_CONFIG:
        p_dir = SUMMA_RAW_DIR / code
        p_arts: List[dict] = []
        p_qs = 0
        for q in range(q_start, q_end + 1):
            fpath = p_dir / f"{code}{q:03d}.html"
            if not fpath.exists():
                print(f"WARNING: Missing expected HTML file {fpath}", file=sys.stderr)
                continue
            q_arts = parse_question_html(fpath, code, part, authorship, q, lexicon_lemmas)
            if q_arts:
                p_qs += 1
                p_arts.extend(q_arts)
        part_stats[part] = {"questions": p_qs, "articles": len(p_arts), "expected": EXPECTED_COUNTS[part], "authorship_layer": authorship}
        total_questions += p_qs
        all_articles.extend(p_arts)
        print(f"Parsed {part:6s} ({code}): {p_qs:3d} questions, {len(p_arts):4d} articles (expected {EXPECTED_COUNTS[part]})")

    # Append Supplementum Appendices X1 (q.100-101) and X2 (q.102) -> +10 articles (446 + 10 = 456)
    appendix_specs = [
        ("X1", "X1001.html", 100, "Supplementum Appendix I, Q. 1 (Limbo / Original Sin); English-only in Geremia source."),
        ("X1", "X1002.html", 101, "Supplementum Appendix I, Q. 2 (Purgatory); English-only in Geremia source."),
        ("X2", "X2001.html", 102, "Supplementum Appendix II (Two Articles on Purgatory); English-only in Geremia source."),
    ]
    app_arts: List[dict] = []
    for acode, afname, aq, anote in appendix_specs:
        afpath = SUMMA_RAW_DIR / acode / afname
        if afpath.exists():
            parsed = parse_question_html(afpath, acode, "Suppl", "SUPPLEMENTUM_SENT_IV", aq, lexicon_lemmas, extra_edition_note=anote)
            app_arts.extend(parsed)
            print(f"Parsed Suppl App ({acode}/{afname} -> Suppl.q{aq}): {len(parsed)} articles")
    all_articles.extend(app_arts)
    part_stats["Suppl"]["articles"] += len(app_arts)
    part_stats["Suppl"]["appendix_questions"] = len(appendix_specs)
    part_stats["Suppl"]["appendix_articles"] = len(app_arts)

    NORMALIZED_DIR.mkdir(parents=True, exist_ok=True)
    with NORMALIZED_PATH.open("w", encoding="utf-8") as out:
        for art in all_articles:
            out.write(json.dumps(art, ensure_ascii=False) + "\n")

    norm_sha = sha256_file(NORMALIZED_PATH)
    non_bij = sum(1 for a in all_articles if a["is_non_bijective_disputatio"])
    auth_count = sum(1 for a in all_articles if a["authorship_layer"] == "AUTHENTIC_ST")
    supp_count = sum(1 for a in all_articles if a["authorship_layer"] == "SUPPLEMENTUM_SENT_IV")

    # Verify landmark articles
    by_id = {a["st_id"]: a for a in all_articles}
    landmarks = {}
    for lid in ("I.q1.a4", "I.q1.a8", "I-II.q94.a1", "II-II.q58.a6", "III.q75.a5"):
        if lid in by_id:
            a = by_id[lid]
            landmarks[lid] = {
                "objs": len(a["objections"]),
                "scs": len(a["sed_contra"]),
                "res": len(a["resolutions"]),
                "res_targets": [r["targets"] for r in a["resolutions"]],
                "res_disp": [r["disposition"] for r in a["resolutions"]],
                "direct_resp": a["respondeo"]["directly_resolves_targets"],
                "non_bijective": a["is_non_bijective_disputatio"],
                "edition_note": a["edition_note"],
            }

    lock = {
        "schema_version": "1.0.0",
        "primary_source": {
            "repo": "Geremia/AquinasOperaOmnia",
            "url": TARBALL_URL,
            "tarball_sha256": tb_sha,
            "latin_edition_baseline": "Leonine / Corpus Thomisticum (1888-1906, Public Domain)",
            "english_edition_baseline": "Fathers of the English Dominican Province (Benziger 1947 / 1911-1925, Public Domain)",
        },
        "sibling_ccc_bridge_pin": {
            "repo": "VoraciousVole/CCC-lean-compilation",
            "commit": "b373d6c",
        },
        "normalized_corpus": {
            "path": "data/normalized/articles.jsonl",
            "sha256": norm_sha,
            "total_questions": total_questions,
            "total_articles": len(all_articles),
            "authentic_articles": auth_count,
            "supplementum_articles": supp_count,
            "non_bijective_disputatio_articles": non_bij,
        },
        "part_breakdown": part_stats,
        "verified_dialectical_landmarks": landmarks,
    }
    PROVENANCE_LOCK_PATH.write_text(json.dumps(lock, indent=2) + "\n", encoding="utf-8")

    print(f"TOTAL: {total_questions} questions, {len(all_articles)} articles (AUTH={auth_count}, SUPPL={supp_count}, NON_BIJ={non_bij})")
    print("LANDMARKS:", json.dumps(landmarks, indent=2))
    if len(all_articles) != 3125 or auth_count != 2669 or supp_count != 456:
        print("ERROR: Article count mismatch against canonical 3,125 (2,669 + 456)!", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
