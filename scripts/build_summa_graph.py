#!/usr/bin/env python3
"""Phase 1: Build citation DAG, authority index, 5-register classification, QuestionBlock partition, CCC@b373d6c bridge, and Lean 4 Structure modules."""
from __future__ import annotations

import hashlib
import json
import pathlib
import re
import sys
import urllib.request
from collections import Counter, defaultdict
from typing import Dict, List, Set, Tuple

import jsonschema
import networkx as nx

REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
NORMALIZED_PATH = REPO_ROOT / "data" / "normalized" / "articles.jsonl"
LEXICON_PATH = REPO_ROOT / "data" / "lexicon" / "thomistic_lexicon.json"
SCHEMA_PATH = REPO_ROOT / "schemas" / "summa_corpus.schema.json"
GRAPH_DIR = REPO_ROOT / "data" / "graph"
STRUCTURAL_INDEX_PATH = GRAPH_DIR / "structural_index.json"
QUESTION_BLOCKS_PATH = GRAPH_DIR / "question_blocks.json"
DAG_SUMMARY_PATH = GRAPH_DIR / "dag_summary.json"
CCC_BRIDGE_PATH = GRAPH_DIR / "ccc_to_summa_citations.json"
STRUCTURE_LEAN_DIR = REPO_ROOT / "FormalSumma" / "Structure"

CCC_COMMIT = "b373d6c"
CCC_INDEX_URL = f"https://raw.githubusercontent.com/VoraciousVole/CCC-lean-compilation/{CCC_COMMIT}/data/graph/structural_index.json"

# Canonical Thomistic treatise ranges: (part, q_start, q_end, treatise_id, default_register)
TREATISE_RANGES: List[Tuple[str, int, int, str, str]] = [
    # Prima Pars
    ("I", 1, 1, "I_T01_SacraDoctrina", "S1_METAPHYSICS"),
    ("I", 2, 26, "I_T02_DeDeoUno", "S1_METAPHYSICS"),
    ("I", 27, 43, "I_T03_DeDeoTrino", "S2_TRINITARIAN"),
    ("I", 44, 49, "I_T04_DeCreatio", "S1_METAPHYSICS"),
    ("I", 50, 64, "I_T05_DeAngelis", "S1_METAPHYSICS"),
    ("I", 65, 74, "I_T06_Hexaemeron", "S5_EXEGETICAL_HISTORICAL"),
    ("I", 75, 102, "I_T07_DeHomine", "S1_METAPHYSICS"),
    ("I", 103, 119, "I_T08_DeGubernatione", "S1_METAPHYSICS"),
    # Prima Secundae
    ("I-II", 1, 5, "I_II_T01_DeBeatitudine", "S3_ACTION_LAW_VIRTUE"),
    ("I-II", 6, 21, "I_II_T02_DeActibusHumanis", "S3_ACTION_LAW_VIRTUE"),
    ("I-II", 22, 48, "I_II_T03_DePassionibus", "S3_ACTION_LAW_VIRTUE"),
    ("I-II", 49, 70, "I_II_T04_DeHabitibusEtVirtutibus", "S3_ACTION_LAW_VIRTUE"),
    ("I-II", 71, 89, "I_II_T05_DeVitiisEtPeccatis", "S3_ACTION_LAW_VIRTUE"),
    ("I-II", 90, 97, "I_II_T06_DeLege", "S3_ACTION_LAW_VIRTUE"),
    ("I-II", 98, 105, "I_II_T07_DeLegeVeteri", "S5_EXEGETICAL_HISTORICAL"),
    ("I-II", 106, 108, "I_II_T08_DeLegeNova", "S3_ACTION_LAW_VIRTUE"),
    ("I-II", 109, 114, "I_II_T09_DeGratia", "S3_ACTION_LAW_VIRTUE"),
    # Secunda Secundae
    ("II-II", 1, 16, "II_II_T01_DeFide", "S3_ACTION_LAW_VIRTUE"),
    ("II-II", 17, 22, "II_II_T02_DeSpe", "S3_ACTION_LAW_VIRTUE"),
    ("II-II", 23, 46, "II_II_T03_DeCaritate", "S3_ACTION_LAW_VIRTUE"),
    ("II-II", 47, 56, "II_II_T04_DePrudentia", "S3_ACTION_LAW_VIRTUE"),
    ("II-II", 57, 122, "II_II_T05_DeIustitia", "S3_ACTION_LAW_VIRTUE"),
    ("II-II", 123, 140, "II_II_T06_DeFortitudine", "S3_ACTION_LAW_VIRTUE"),
    ("II-II", 141, 170, "II_II_T07_DeTemperantia", "S3_ACTION_LAW_VIRTUE"),
    ("II-II", 171, 189, "II_II_T08_DeGratiisGratisDatisEtStatibus", "S5_EXEGETICAL_HISTORICAL"),
    # Tertia Pars
    ("III", 1, 26, "III_T01_DeIncarnatione", "S1_METAPHYSICS"),
    ("III", 27, 59, "III_T02_VitaChristi", "S5_EXEGETICAL_HISTORICAL"),
    ("III", 60, 65, "III_T03_DeSacramentisInGenere", "S4_SACRAMENTAL"),
    ("III", 66, 72, "III_T04_DeBaptismoEtConfirmatione", "S4_SACRAMENTAL"),
    ("III", 73, 83, "III_T05_DeEucharistia", "S4_SACRAMENTAL"),
    ("III", 84, 90, "III_T06_DePaenitentia", "S4_SACRAMENTAL"),
    # Supplementum (Sentences IV)
    ("Suppl", 1, 28, "SUPPL_T01_DePaenitentia", "S4_SACRAMENTAL"),
    ("Suppl", 29, 33, "SUPPL_T02_DeExtremaUnctione", "S4_SACRAMENTAL"),
    ("Suppl", 34, 40, "SUPPL_T03_DeOrdine", "S4_SACRAMENTAL"),
    ("Suppl", 41, 68, "SUPPL_T04_DeMatrimonio", "S4_SACRAMENTAL"),
    ("Suppl", 69, 102, "SUPPL_T05_DeNovissimisEtAppendicibus", "S5_EXEGETICAL_HISTORICAL"),
]

# Exact locked pilot block mappings (matching STATE.json)
LOCKED_QUESTION_BLOCKS: Dict[Tuple[str, int], str] = {
    ("I", 1): "I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas",
    ("I", 2): "I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas",
    ("I", 3): "I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas",
    ("I-II", 90): "I_II_Q90_Q91_Q94_LexAeternaEtNaturalis",
    ("I-II", 91): "I_II_Q90_Q91_Q94_LexAeternaEtNaturalis",
    ("I-II", 94): "I_II_Q90_Q91_Q94_LexAeternaEtNaturalis",
    ("I-II", 92): "I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana",
    ("I-II", 93): "I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana",
    ("I-II", 95): "I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana",
    ("II-II", 57): "II_II_Q57_Q58_IusEtIustitia",
    ("II-II", 58): "II_II_Q57_Q58_IusEtIustitia",
    ("III", 75): "III_Q75_Q77_TranssubstantiatioEtAccidentia",
    ("III", 77): "III_Q75_Q77_TranssubstantiatioEtAccidentia",
    ("III", 76): "III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae",
    ("III", 78): "III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae",
}

AUTHORITY_PATTERNS: List[Tuple[str, re.Pattern]] = [
    ("ARISTOTLE", re.compile(r"\b(?:philosophus|aristotel(?:es|is)|metaphys\.?|physic\.?|ethic\.?|politic\.?|de\s+anima|poster\.|topic\.|de\s+caelo)\b", re.I)),
    ("AUGUSTINE", re.compile(r"\b(?:augustin(?:us|i|e)?|aug\.|de\s+trin\.?|de\s+civ\.?\s+dei|confess\.?|de\s+doctr\.?\s+christ\.?|super\s+gen\.?\s+ad\s+litt)\b", re.I)),
    ("DIONYSIUS", re.compile(r"\b(?:dionys(?:ius|ii)|de\s+div\.?\s+nom\.?|cael\.?\s+hier\.?|eccl\.?\s+hier\.?)\b", re.I)),
    ("BOETHIUS", re.compile(r"\b(?:boeth(?:ius|ii)|de\s+hebdom\.?|de\s+consol\.?|de\s+duab\.?\s+nat\.?)\b", re.I)),
    ("DAMASCENE", re.compile(r"\b(?:damascen(?:us|i)|de\s+fide\s+orth\.?)\b", re.I)),
    ("LOMBARD", re.compile(r"\b(?:magister\s+sententiarum|in\s+[iv]+\s+sent\.?|lombard)\b", re.I)),
    ("COUNCIL", re.compile(r"\b(?:concil(?:ium|io)|nicaen|chalcedon|ephesin|lateran|constantinop|toletan)\b", re.I)),
    ("CANON_LAW", re.compile(r"\b(?:decret(?:um|alis)|extra\b|iurisperit|digest\.?|codex)\b", re.I)),
    ("PATRISTIC_OTHER", re.compile(r"\b(?:chrysostom|gregor(?:ius|y)|ambros(?:ius|e)|hieronym|jerome|basil(?:ius)?|hilari|anselm|bernard|origen|athans|cyril|isidor(?:us|e))\b", re.I)),
    ("PHILOSOPHER_OTHER", re.compile(r"\b(?:plato|avicenna|averroes|commentator|cicero|tullius|seneca|macrobius|simplicius|themistius|porphyry|boetius)\b", re.I)),
]

PHYS_COSMO_RE = re.compile(
    r"\b(?:corpus\s+caeleste|corpora\s+caelestia|sphaera|orbibus\s+caelest|quatuor\s+element|quattuor\s+element|"
    r"empyre|firmament|putrefaction|ex\s+putrefactione|generatio\s+aequivoca|loco\s+naturali|terra\s+est\s+rotunda|"
    r"astrologus\s+et\s+naturalis|motus\s+caeli|motus\s+orb|solis\s+et\s+lunae|humores|sanguinis\s+menstrui|semen\s+decid|"
    r"anima\s+sensitiva\s+praecedit|corruptibilibus\s+et\s+incorruptibilibus)\b",
    re.I,
)

# ST text cross-reference pattern (English/Latin)
RE_INLINE_ST = re.compile(
    r"\b(I-II|II-II|I|III|Suppl)\.?,?\s*[Qq]\.?\s*(\d+)(?:,?\s*[Aa]\.?\s*(\d+))?\b"
)

# CCC citation pattern to Summa
RE_CCC_ST = re.compile(
    r"\b(?:St\.\s*Thomas\s+Aquinas,?\s*)?S\.?\s*Th\.?\s*(I-II|II-II|I|III|Suppl\.?)\s*,?\s*(?:q\.?)?\s*(\d+)\s*,?\s*(?:a\.?\s*(\d+))?",
    re.I,
)


def lookup_treatise(part: str, q: int) -> Tuple[str, str]:
    for p, qs, qe, tid, reg in TREATISE_RANGES:
        if p == part and qs <= q <= qe:
            return tid, reg
    return f"{part}_Misc", "S1_METAPHYSICS"


def extract_authorities_from_article(art: dict) -> List[dict]:
    auths: List[dict] = []
    seen: Set[Tuple[str, str, str]] = set()

    # Scripture references harvested from drbo.org links
    for sr in art.get("html_scripture_refs", []):
        ref = sr["raw_ref"][:120].strip()
        loc = sr["locus"]
        if ref and (ref, "SCRIPTURE", loc) not in seen:
            seen.add((ref, "SCRIPTURE", loc))
            auths.append({"raw_ref": ref, "category": "SCRIPTURE", "locus": loc})

    # Scan locus texts for patristic/philosophical authorities
    loci: List[Tuple[str, str]] = []
    for o in art.get("objections", []):
        loci.append((f"obj{o['index']}", o["la"]))
    for idx_s, s in enumerate(art.get("sed_contra", []), start=1):
        loci.append((f"sc{idx_s}", s["la"]))
    loci.append(("respondeo", art.get("respondeo_la", "")))
    for idx_r, r in enumerate(art.get("resolutions", []), start=1):
        loci.append((f"ad{idx_r}", r["la"]))

    for loc, txt in loci:
        for cat, pat in AUTHORITY_PATTERNS:
            m = pat.search(txt)
            if m:
                raw = m.group(0).strip()
                key = (raw, cat, loc)
                if key not in seen:
                    seen.add(key)
                    auths.append({"raw_ref": raw, "category": cat, "locus": loc})
    return auths


def classify_registers(art: dict, default_reg: str) -> Tuple[str, List[str], str]:
    title_resp = (art.get("title_la", "") + " " + art.get("title_en", "") + " " + art.get("respondeo_la", "")[:500]).lower()
    sec: List[str] = []
    primary = default_reg
    rationale = f"Treatise default register {default_reg}"

    # Specific overrides for cross-register hubs
    if art["part"] == "III" and art["question"] in (75, 76, 77) and ("substanti" in title_resp or "acciden" in title_resp or "subiect" in title_resp):
        sec.append("S1_METAPHYSICS")
        rationale = "Sacramental ontology intersecting substance/accident metaphysics (ST I & III q.77)"
    elif art["part"] == "I" and art["question"] == 1 and art["article"] in (9, 10):
        primary = "S5_EXEGETICAL_HISTORICAL"
        sec.append("S1_METAPHYSICS")
        rationale = "Scriptural metaphor & literal/spiritual exegesis within Sacra Doctrina"
    elif art["part"] == "I" and 27 <= art["question"] <= 43:
        primary = "S2_TRINITARIAN"
        sec.append("S1_METAPHYSICS")
        rationale = "De Deo Trino: processions, real/subsistent relations, and divine persons"
    elif art["part"] == "I-II" and 90 <= art["question"] <= 97:
        primary = "S3_ACTION_LAW_VIRTUE"
        if art["question"] in (91, 93):
            sec.append("S1_METAPHYSICS")
        rationale = "Treatise on Law: LexAeterna -> LexNaturalis -> LexHumana"
    elif art["part"] == "II-II" and 57 <= art["question"] <= 58:
        primary = "S3_ACTION_LAW_VIRTUE"
        rationale = "Treatise on Right (Ius) and Justice (Iustitia)"
    elif "convenien" in title_resp and primary not in ("S5_EXEGETICAL_HISTORICAL",):
        sec.append("S5_EXEGETICAL_HISTORICAL")

    sec = [r for r in dict.fromkeys(sec) if r != primary]
    return primary, sec, rationale


def partition_question_blocks(articles: List[dict]) -> Tuple[Dict[Tuple[str, int], str], List[dict]]:
    # Group articles by (part, question)
    by_pq: Dict[Tuple[str, int], List[dict]] = defaultdict(list)
    for a in articles:
        by_pq[(a["part"], a["question"])].append(a)

    # Order questions by part order
    part_order = {"I": 0, "I-II": 1, "II-II": 2, "III": 3, "Suppl": 4}
    pq_list = sorted(by_pq.keys(), key=lambda x: (part_order[x[0]], x[1]))

    pq_to_block: Dict[Tuple[str, int], str] = {}
    blocks_meta: Dict[str, dict] = {}

    # 1. Lock explicit pilot & sibling neighbor blocks first
    for pq, bid in LOCKED_QUESTION_BLOCKS.items():
        if pq in by_pq:
            pq_to_block[pq] = bid

    # 2. Group remaining questions within each treatise into blocks targeting 1..5 Qs and 12..28 articles
    by_treatise: Dict[str, List[Tuple[str, int]]] = defaultdict(list)
    for pq in pq_list:
        if pq in pq_to_block:
            continue
        tid, _ = lookup_treatise(pq[0], pq[1])
        by_treatise[tid].append(pq)

    for tid, pqs in by_treatise.items():
        # Split into contiguous runs (in case locked pilot questions split a treatise)
        runs: List[List[Tuple[str, int]]] = []
        for pq in pqs:
            if not runs or pq[0] != runs[-1][-1][0] or pq[1] != runs[-1][-1][1] + 1:
                runs.append([pq])
            else:
                runs[-1].append(pq)
        for run in runs:
            cur_qs: List[Tuple[str, int]] = []
            cur_arts = 0
            for pq in run:
                n = len(by_pq[pq])
                if cur_qs and (len(cur_qs) >= 5 or cur_arts + n > 28):
                    bid = _block_id(tid, cur_qs)
                    for cpq in cur_qs:
                        pq_to_block[cpq] = bid
                    cur_qs = [pq]
                    cur_arts = n
                else:
                    cur_qs.append(pq)
                    cur_arts += n
            if cur_qs:
                bid = _block_id(tid, cur_qs)
                for cpq in cur_qs:
                    pq_to_block[cpq] = bid

    # 3. Compile block metadata
    for pq in pq_list:
        bid = pq_to_block[pq]
        arts = by_pq[pq]
        tid, _ = lookup_treatise(pq[0], pq[1])
        rec = blocks_meta.setdefault(
            bid,
            {
                "question_block_id": bid,
                "part": pq[0],
                "authorship_layer": arts[0]["authorship_layer"],
                "treatise_id": tid,
                "questions": [],
                "articles": 0,
                "primary_register": arts[0]["primary_register"],
                "is_pilot": bid in set(LOCKED_QUESTION_BLOCKS.values()) and bid in {
                    "I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas",
                    "I_II_Q90_Q91_Q94_LexAeternaEtNaturalis",
                    "II_II_Q57_Q58_IusEtIustitia",
                    "III_Q75_Q77_TranssubstantiatioEtAccidentia",
                },
                "non_bijective_articles": 0,
                "phys_cosmology_articles": 0,
            },
        )
        rec["questions"].append(pq[1])
        rec["articles"] += len(arts)
        rec["non_bijective_articles"] += sum(1 for a in arts if a["is_non_bijective_disputatio"])
        rec["phys_cosmology_articles"] += sum(1 for a in arts if a["requires_physical_cosmology"])

    ordered_blocks = sorted(blocks_meta.values(), key=lambda b: (part_order[b["part"]], b["questions"][0]))
    return pq_to_block, ordered_blocks


def _block_id(tid: str, qs: List[Tuple[str, int]]) -> str:
    p = qs[0][0].replace("-", "_")
    q0, q1 = qs[0][1], qs[-1][1]
    short_t = re.sub(r"^(?:I_II|II_II|I|III|SUPPL)_T\d+_", "", tid)
    if q0 == q1:
        return f"{p}_Q{q0:02d}_{short_t}"
    return f"{p}_Q{q0:02d}_Q{q1:02d}_{short_t}"


def build_ccc_bridge(valid_st_ids: Set[str], valid_part_qs: Set[Tuple[str, int]]) -> dict:
    print(f"Fetching CCC@b373d6c structural_index.json from {CCC_INDEX_URL} ...")
    req = urllib.request.Request(CCC_INDEX_URL, headers={"User-Agent": "Summa-lean-compilation/0.1"})
    raw = urllib.request.urlopen(req, timeout=60).read()
    ccc_sha = hashlib.sha256(raw).hexdigest()
    ccc = json.loads(raw.decode("utf-8"))

    # Build lookup for first article of a question when CCC cites only Q without A
    first_art: Dict[Tuple[str, int], str] = {}
    for sid in sorted(valid_st_ids):
        m = re.match(r"^(I|I-II|II-II|III|Suppl)\.q(\d+)\.a(\d+)$", sid)
        if m:
            key = (m.group(1), int(m.group(2)))
            if key not in first_art:
                first_art[key] = sid

    edges: List[dict] = []
    seen_edges: Set[Tuple[int, str]] = set()
    ccc_paras_with_st = set()
    for p in ccc.get("paragraphs", []):
        cid = p.get("ccc_id")
        for fn in p.get("footnotes", []):
            ref = fn.get("raw_ref", "")
            if "Th" not in ref and "Thomas" not in ref and "Summa" not in ref:
                continue
            for m in RE_CCC_ST.finditer(ref):
                part_raw = m.group(1).rstrip(".")
                part = "Suppl" if part_raw.lower().startswith("sup") else part_raw
                q = int(m.group(2))
                a = int(m.group(3)) if m.group(3) else None
                st_id = f"{part}.q{q}.a{a}" if a else first_art.get((part, q))
                if st_id and st_id in valid_st_ids and (cid, st_id) not in seen_edges:
                    seen_edges.add((cid, st_id))
                    ccc_paras_with_st.add(cid)
                    edges.append({
                        "ccc_id": cid,
                        "st_id": st_id,
                        "exact_article": bool(a),
                        "footnote_num": fn.get("footnote_num"),
                        "raw_ref": ref[:180],
                    })

    bridge = {
        "schema_version": "1.0.0",
        "ccc_repo": "VoraciousVole/CCC-lean-compilation",
        "ccc_commit": CCC_COMMIT,
        "ccc_structural_index_sha256": ccc_sha,
        "ccc_paragraphs_citing_summa": len(ccc_paras_with_st),
        "resolved_edge_count": len(edges),
        "edges": edges,
    }
    CCC_BRIDGE_PATH.write_text(json.dumps(bridge, indent=2) + "\n", encoding="utf-8")
    print(f"CCC bridge built: {len(ccc_paras_with_st)} CCC paragraphs -> {len(edges)} resolved Summa edges")
    return bridge


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def generate_structure_lean(articles: List[dict], blocks: List[dict]) -> None:
    STRUCTURE_LEAN_DIR.mkdir(parents=True, exist_ok=True)

    # 1. Types.lean
    types_src = """/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "SacraDoctrina"]
@english_summary "Core algebraic types representing Summa Theologiae structural metadata and many-to-many Disputatio topology."
-/
namespace FormalSumma.Structure

inductive SummaPart where
  | I | I_II | II_II | III | Suppl
  deriving DecidableEq, Repr, BEq

inductive AuthorshipLayer where
  | AUTHENTIC_ST
  | SUPPLEMENTUM_SENT_IV
  deriving DecidableEq, Repr, BEq

inductive SummaRegister where
  | S1_METAPHYSICS
  | S2_TRINITARIAN
  | S3_ACTION_LAW_VIRTUE
  | S4_SACRAMENTAL
  | S5_EXEGETICAL_HISTORICAL
  deriving DecidableEq, Repr, BEq

inductive DisputatioDisposition where
  | REFUTED_PREMISE
  | DISTINGUISHED_SECUNDUM_QUID
  | CONCEDED_SECUNDUM_QUID
  | QUALIFIED_SED_CONTRA
  deriving DecidableEq, Repr, BEq

inductive DisputatioTarget where
  | obj (idx : Nat)
  | sc  (idx : Nat)
  deriving DecidableEq, Repr, BEq

structure ResolutionSpec where
  targets     : List DisputatioTarget
  disposition : DisputatioDisposition
  deriving DecidableEq, Repr

structure ArticleRecord where
  stId                    : String
  part                    : SummaPart
  question                : Nat
  article                 : Nat
  authorship              : AuthorshipLayer
  register                : SummaRegister
  numObjections           : Nat
  numSedContra            : Nat
  resolutions             : List ResolutionSpec
  directRespondeoTargets  : List DisputatioTarget
  isNonBijective          : Bool
  requiresPhysCosmology   : Bool
  deriving DecidableEq, Repr

def natRange1 (n : Nat) : List Nat :=
  (List.range n).map (· + 1)

/-- Number of standalone resolution nodes (`RES_1`..`RES_k`) recorded for an article. -/
def numResponses (a : ArticleRecord) : Nat :=
  a.resolutions.length

/-- Decidable check that every resolution target (`OBJ_i` or `SC_j`) falls within `1..numObjections` or `1..numSedContra`. -/
def allTargetsInBounds (a : ArticleRecord) : Bool :=
  let okTarget : DisputatioTarget → Bool
    | .obj idx => decide (1 ≤ idx ∧ idx ≤ a.numObjections)
    | .sc idx  => decide (1 ≤ idx ∧ idx ≤ a.numSedContra)
  a.resolutions.all (fun r => r.targets.all okTarget) &&
  a.directRespondeoTargets.all okTarget

/-- Decidable check that every OBJ_1..OBJ_k is covered by either a ResolutionSpec target or direct Respondeo resolution. -/
def allObjectionsCovered (a : ArticleRecord) : Bool :=
  let coveredFromRes := a.resolutions.foldl (fun acc r => acc ++ r.targets) []
  let covered := coveredFromRes ++ a.directRespondeoTargets
  (natRange1 a.numObjections).all (fun idx => covered.contains (DisputatioTarget.obj idx))

end FormalSumma.Structure
"""
    (STRUCTURE_LEAN_DIR / "Types.lean").write_text(types_src, encoding="utf-8")

    def target_ctor(t: str) -> str:
        kind, num = t.split("_", 1)
        return f"DisputatioTarget.obj {num}" if kind == "OBJ" else f"DisputatioTarget.sc {num}"

    # 2. Per-Part article data modules (chunked cleanly in defs so Lean kernel rfl reduction is instantaneous!)
    part_map = {
        "I": ("PrimaPars", "SummaPart.I"),
        "I-II": ("PrimaSecundae", "SummaPart.I_II"),
        "II-II": ("SecundaSecundae", "SummaPart.II_II"),
        "III": ("TertiaPars", "SummaPart.III"),
        "Suppl": ("Supplementum", "SummaPart.Suppl"),
    }

    for p_key, (mod_name, p_ctor) in part_map.items():
        p_arts = [a for a in articles if a["part"] == p_key]
        lines = [
            "import FormalSumma.Structure.Types",
            "",
            "/-!",
            f'@provenance st_id="{p_key}.q1.a1" locus="prooemium" authorship={p_arts[0]["authorship_layer"]} register={p_arts[0]["primary_register"]}',
            '@latin_terms ["SacraDoctrina", "Ens"]',
            f'@english_summary "Compiled structural DAG records and many-to-many Disputatio index for Summa Part {p_key} ({len(p_arts)} articles)."',
            "-/",
            f"namespace FormalSumma.Structure.{mod_name}",
            "open FormalSumma.Structure",
            "",
        ]
        chunk_names: List[str] = []
        chunk_size = 50
        for ci in range(0, len(p_arts), chunk_size):
            chunk = p_arts[ci : ci + chunk_size]
            cname = f"chunk_{ci // chunk_size}"
            chunk_names.append(cname)
            lines.append(f"def {cname} : List ArticleRecord := [")
            for a in chunk:
                res_items = []
                for r in a["resolutions"]:
                    tgts = "[" + ", ".join(target_ctor(t) for t in r["targets"]) + "]"
                    res_items.append(f"{{ targets := {tgts}, disposition := DisputatioDisposition.{r['disposition']} }}")
                res_str = "[" + ", ".join(res_items) + "]"
                dir_str = "[" + ", ".join(target_ctor(t) for t in a["respondeo"]["directly_resolves_targets"]) + "]"
                nb = "true" if a["is_non_bijective_disputatio"] else "false"
                ph = "true" if a["requires_physical_cosmology"] else "false"
                lines.append(
                    f"  {{ stId := {lean_str(a['st_id'])}, part := {p_ctor}, question := {a['question']}, "
                    f"article := {a['article']}, authorship := AuthorshipLayer.{a['authorship_layer']}, "
                    f"register := SummaRegister.{a['primary_register']}, numObjections := {len(a['objections'])}, "
                    f"numSedContra := {len(a['sed_contra'])}, resolutions := {res_str}, "
                    f"directRespondeoTargets := {dir_str}, isNonBijective := {nb}, requiresPhysCosmology := {ph} }},"
                )
            lines.append("]")
            lines.append("")
            lines.append(f"theorem {cname}_covered : {cname}.all allObjectionsCovered = true := rfl")
            lines.append(f"theorem {cname}_len : {cname}.length = {len(chunk)} := rfl")
            if p_key == "Suppl":
                lines.append(f"theorem {cname}_auth : {cname}.all (fun a => a.authorship == AuthorshipLayer.SUPPLEMENTUM_SENT_IV) = true := rfl")
            else:
                lines.append(f"theorem {cname}_auth : {cname}.all (fun a => a.authorship == AuthorshipLayer.AUTHENTIC_ST) = true := rfl")
            lines.append("")

        concat_expr = " ++ ".join(chunk_names)
        lines.append(f"def articles : List ArticleRecord := {concat_expr}")
        lines.append("def articleCount : Nat := articles.length")
        lines.append("theorem articleCount_eq : articleCount = " + str(len(p_arts)) + " := by")
        lines.append("  unfold articleCount articles")
        lines.append("  simp only [List.length_append, " + ", ".join(f"{c}_len" for c in chunk_names) + "]")
        tag_name = "all_supplementum_tagged" if p_key == "Suppl" else "all_authentic_tagged"
        tag_ctor = "AuthorshipLayer.SUPPLEMENTUM_SENT_IV" if p_key == "Suppl" else "AuthorshipLayer.AUTHENTIC_ST"
        lines.append(f"theorem {tag_name} : articles.all (fun a => a.authorship == {tag_ctor}) = true := by")
        lines.append("  unfold articles")
        lines.append("  simp only [List.all_append, Bool.and_eq_true, " + ", ".join(f"{c}_auth" for c in chunk_names) + ", and_self]")
        lines.append("theorem all_chunks_covered : articles.all allObjectionsCovered = true := by")
        lines.append("  unfold articles")
        lines.append("  simp only [List.all_append, Bool.and_eq_true, " + ", ".join(f"{c}_covered" for c in chunk_names) + ", and_self]")
        lines.append("")
        lines.append(f"end FormalSumma.Structure.{mod_name}")
        (STRUCTURE_LEAN_DIR / f"{mod_name}.lean").write_text("\n".join(lines) + "\n", encoding="utf-8")

    corpus_idx = f"""import FormalSumma.Structure.Types
import FormalSumma.Structure.PrimaPars
import FormalSumma.Structure.PrimaSecundae
import FormalSumma.Structure.SecundaSecundae
import FormalSumma.Structure.TertiaPars
import FormalSumma.Structure.Supplementum

/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ens"]
@english_summary "Corpus-wide structural counts and authorship-layer separation theorems across all 3,125 Summa articles (2,669 Authentic ST + 456 Supplementum)."
-/
namespace FormalSumma.Structure.CorpusIndex

open FormalSumma.Structure

def authenticCount : Nat :=
  PrimaPars.articleCount + PrimaSecundae.articleCount + SecundaSecundae.articleCount + TertiaPars.articleCount

def totalCount : Nat :=
  authenticCount + Supplementum.articleCount

def questionBlockCount : Nat := {len(blocks)}

theorem authenticCount_eq_2669 : authenticCount = 2669 := by
  unfold authenticCount
  rw [PrimaPars.articleCount_eq, PrimaSecundae.articleCount_eq, SecundaSecundae.articleCount_eq, TertiaPars.articleCount_eq]

theorem supplementumCount_eq_456 : Supplementum.articleCount = 456 :=
  Supplementum.articleCount_eq

theorem totalCount_eq_3125 : totalCount = 3125 := by
  unfold totalCount
  rw [authenticCount_eq_2669, supplementumCount_eq_456]

theorem authentic_parts_sum :
    PrimaPars.articleCount = 584 ∧
    PrimaSecundae.articleCount = 619 ∧
    SecundaSecundae.articleCount = 917 ∧
    TertiaPars.articleCount = 549 :=
  ⟨PrimaPars.articleCount_eq, PrimaSecundae.articleCount_eq, SecundaSecundae.articleCount_eq, TertiaPars.articleCount_eq⟩

end FormalSumma.Structure.CorpusIndex
"""
    (STRUCTURE_LEAN_DIR / "CorpusIndex.lean").write_text(corpus_idx, encoding="utf-8")


def main() -> int:
    GRAPH_DIR.mkdir(parents=True, exist_ok=True)
    lex = json.loads(LEXICON_PATH.read_text(encoding="utf-8"))

    raw_articles: List[dict] = []
    with NORMALIZED_PATH.open("r", encoding="utf-8") as f:
        for line in f:
            if line.strip():
                raw_articles.append(json.loads(line))

    if len(raw_articles) != 3125:
        raise SystemExit(f"ERROR: Expected 3125 normalized articles, got {len(raw_articles)}")

    valid_st_ids = {a["st_id"] for a in raw_articles}
    valid_pqs = {(a["part"], a["question"]) for a in raw_articles}

    # First pass: assign treatise, register, authorities, internal_st_refs, requires_physical_cosmology
    enriched: List[dict] = []
    for a in raw_articles:
        tid, default_reg = lookup_treatise(a["part"], a["question"])
        primary_reg, sec_regs, reg_rat = classify_registers(a, default_reg)
        auths = extract_authorities_from_article(a)

        # Internal ST refs from HTML anchors + inline citations
        int_refs: List[str] = list(a.get("html_st_refs", []))
        for m in RE_INLINE_ST.finditer(a.get("respondeo_en", "")):
            p, q, ar = m.group(1), int(m.group(2)), m.group(3)
            cand = f"{p}.q{q}.a{int(ar)}" if ar else f"{p}.q{q}"
            if (p, q) in valid_pqs and cand not in int_refs:
                int_refs.append(cand)
        int_refs = [r for r in int_refs if r != a["st_id"]]

        req_phys = bool(PHYS_COSMO_RE.search(a.get("respondeo_la", "") + " " + " ".join(o["la"] for o in a.get("objections", []))))
        a["_treatise_id"] = tid
        a["treatise_id"] = tid
        a["primary_register"] = primary_reg
        a["secondary_registers"] = sec_regs
        a["register_rationale"] = reg_rat
        a["authorities"] = auths
        a["internal_st_refs"] = int_refs
        a["requires_physical_cosmology"] = req_phys
        enriched.append(a)

    # Partition into QuestionBlocks
    pq_to_block, blocks = partition_question_blocks(enriched)

    # Build schema-validated article nodes (strictly no extra keys)
    schema_articles: List[dict] = []
    for a in enriched:
        bid = pq_to_block[(a["part"], a["question"])]
        node: dict = {
            "st_id": a["st_id"],
            "part": a["part"],
            "question": a["question"],
            "article": a["article"],
            "authorship_layer": a["authorship_layer"],
            "treatise_id": a["treatise_id"],
            "question_block_id": bid,
            "primary_register": a["primary_register"],
            "secondary_registers": a["secondary_registers"],
            "register_rationale": a["register_rationale"],
            "title_en": a["title_en"],
            "objections": [
                {
                    "node_id": o["node_id"],
                    "index": o["index"],
                    "latin_sha256": o["latin_sha256"],
                    "english_sha256": o["english_sha256"],
                    "latin_chars": o["latin_chars"],
                    "english_chars": o["english_chars"],
                }
                for o in a["objections"]
            ],
            "sed_contra": [
                {
                    "node_id": s["node_id"],
                    "role": s["role"],
                    "latin_sha256": s["latin_sha256"],
                    "english_sha256": s["english_sha256"],
                    "latin_chars": s["latin_chars"],
                    "english_chars": s["english_chars"],
                }
                for s in a["sed_contra"]
            ],
            "respondeo": a["respondeo"],
            "resolutions": [
                {
                    "node_id": r["node_id"],
                    "targets": r["targets"],
                    "disposition": r["disposition"],
                    "latin_sha256": r["latin_sha256"],
                    "english_sha256": r["english_sha256"],
                    "latin_chars": r["latin_chars"],
                    "english_chars": r["english_chars"],
                }
                for r in a["resolutions"]
            ],
            "is_non_bijective_disputatio": a["is_non_bijective_disputatio"],
            "internal_st_refs": a["internal_st_refs"],
            "authorities": a["authorities"],
            "requires_physical_cosmology": a["requires_physical_cosmology"],
        }
        if a.get("title_la"):
            node["title_la"] = a["title_la"]
        if a.get("edition_note"):
            node["edition_note"] = a["edition_note"]
        schema_articles.append(node)

    # Build NetworkX citation DAG + PageRank + SCCs
    G = nx.DiGraph()
    for n in schema_articles:
        G.add_node(n["st_id"])
    for n in schema_articles:
        src = n["st_id"]
        for dst in n["internal_st_refs"]:
            if dst in valid_st_ids:
                G.add_edge(src, dst)
    # Pure-Python PageRank (avoids optional numpy/scipy dependency)
    nodes_list = list(G.nodes())
    N = len(nodes_list)
    pr = {u: 1.0 / N for u in nodes_list}
    damping = 0.85
    out_deg = {u: G.out_degree(u) for u in nodes_list}
    dangling = [u for u in nodes_list if out_deg[u] == 0]
    for _ in range(40):
        dsum = damping * sum(pr[u] for u in dangling) / N
        new_pr = {u: (1.0 - damping) / N + dsum for u in nodes_list}
        for u in nodes_list:
            d = out_deg[u]
            if d > 0:
                share = damping * pr[u] / d
                for v in G.successors(u):
                    new_pr[v] += share
        pr = new_pr
    top_hubs = [{"st_id": k, "pagerank": round(v, 6), "in_degree": G.in_degree(k)} for k, v in sorted(pr.items(), key=lambda kv: -kv[1])[:25]]
    sccs = [c for c in nx.strongly_connected_components(G) if len(c) > 1]
    reg_counts = Counter(n["primary_register"] for n in schema_articles)
    auth_cat_counts = Counter(au["category"] for n in schema_articles for au in n["authorities"])

    dag_summary = {
        "nodes": G.number_of_nodes(),
        "edges": G.number_of_edges(),
        "nontrivial_sccs": len(sccs),
        "largest_scc_size": max((len(c) for c in sccs), default=1),
        "top_pagerank_hubs": top_hubs,
        "register_counts": dict(sorted(reg_counts.items())),
        "authority_category_counts": dict(sorted(auth_cat_counts.items())),
        "non_bijective_disputatio_articles": sum(1 for n in schema_articles if n["is_non_bijective_disputatio"]),
        "physical_cosmology_flagged_articles": sum(1 for n in schema_articles if n["requires_physical_cosmology"]),
        "authentic_question_blocks": sum(1 for b in blocks if b["authorship_layer"] == "AUTHENTIC_ST"),
        "supplementum_question_blocks": sum(1 for b in blocks if b["authorship_layer"] == "SUPPLEMENTUM_SENT_IV"),
    }
    DAG_SUMMARY_PATH.write_text(json.dumps(dag_summary, indent=2) + "\n", encoding="utf-8")
    QUESTION_BLOCKS_PATH.write_text(json.dumps({"total_blocks": len(blocks), "blocks": blocks}, indent=2) + "\n", encoding="utf-8")

    # Fetch & build CCC@b373d6c citation bridge
    build_ccc_bridge(valid_st_ids, valid_pqs)

    # Assemble & validate structural_index.json
    structural_index = {
        "schema_version": "1.0.0",
        "expected_total_articles": 3125,
        "authentic_articles": 2669,
        "supplementum_articles": 456,
        "ccc_bridge_ref": "data/graph/ccc_to_summa_citations.json",
        "articles": schema_articles,
    }
    schema = json.loads(SCHEMA_PATH.read_text(encoding="utf-8"))
    jsonschema.Draft202012Validator(schema).validate(structural_index)
    STRUCTURAL_INDEX_PATH.write_text(json.dumps(structural_index, ensure_ascii=False) + "\n", encoding="utf-8")

    # Generate Lean 4 Structure/*.lean modules
    generate_structure_lean(schema_articles, blocks)

    print("PHASE 1 GRAPH & LEAN STRUCTURE GENERATED:")
    print(json.dumps(dag_summary, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
