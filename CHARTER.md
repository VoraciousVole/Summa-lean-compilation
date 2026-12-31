# Project Charter: Formal Self-Coherence Audit of the *Summa Theologiae* (`Summa-lean-compilation`)

## 1. Mission & Strategic Context

`Summa-lean-compilation` conducts an end-to-end, machine-verified **philosophical, metaphysical, moral, sacramental, and deductive self-coherence audit** of St. Thomas Aquinas's ***Summa Theologiae*** using **Lean 4 (`v4.36.0`)** and **Z3 (`5.5.0`)**.

It is a standalone public sibling repository to [`VoraciousVole/CCC-lean-compilation`](https://github.com/VoraciousVole/CCC-lean-compilation), importing every hard-won anti-theater, concurrency, and provenance lesson while redesigning the formal kernel, state spine, dialectical oracle, and bilingual vocabulary specifically for 13th-century Scholastic Latin disputation.

---

## 2. Corpus Scope, Public-Domain Provenance & Authorship Separation

1. **Full Ingestion Upfront (`3,125` Articles / `614` Question Units [`611` Numbered Questions + `3` *Supplementum* Appendix Units]):**
   - **Authentic *Summa* (`AUTHENTIC_ST`):** `I` (*Prima Pars*), `I-II` (*Prima Secundae*), `II-II` (*Secunda Secundae*), and `III qq. 1–90` (*Tertia Pars*) — **512 Questions / 2,669 Articles** (1265–1273).
   - **Posthumous *Supplementum* (`SUPPLEMENTUM_SENT_IV`):** `Suppl. qq. 1–99` plus Appendices I & II (`qq. 100–102`) — **102 Question Units (`99` numbered + `3` Appendix units) / 456 Articles**, compiled by Reginald of Piperno from Aquinas's earlier *Scriptum super Sententiis* Book IV (1252–1256).
   - Ingesting all `3,125` articles in deterministic Python during Phases 0–1 incurs negligible LLM token cost while preserving exact developmental separation via `AuthorshipLayer` so juvenile *Sentences* theses never silently overwrite mature `ST III` teaching (e.g., instrumental sacramental causality in `III q. 62`). Phase 3 formalization of `Supplementum` is explicitly deferred to the **Gate 2 Cost & Scope Review**.
2. **Public-Domain Bilingual Sources (Row-Aligned Latin + English):**
   - **Primary Aligned Corpus:** `Geremia/AquinasOperaOmnia` (`summa/{FP,FS,SS,TP,XP}`), providing `<tr valign="top"><td>Latin</td><td>English</td></tr>` alignment across prologues, titles, objections, *sed contra*, *respondeo*, and replies, plus embedded `ST -> ST` and Scripture anchors.
   - **Latin Critical Cross-Verification:** Leonine / Corpus Thomisticum Latin baseline (1888–1906 critical edition) to detect OCR gaps, dropped clauses, or missing prefixes (e.g., `FP001.html` q. 1 a. 8 `d secundum` → `Ad secundum`).
   - **English Cross-Verification:** CCEL ThML XML of the *Fathers of the English Dominican Province* translation (1911–1925).
   - **Bulk Storage Hygiene:** Even though both the Latin originals and 1911–1925 English translation are **Public Domain**, bulk HTML/JSON dumps stay inside `.gitignore`d `data/raw/` and `data/normalized/`, locked by SHA-256 in `data/provenance.lock.json` and rebuilt deterministically via `REPRODUCE.md`. Short exact Latin phrases and English glosses are permitted directly inside `.lean` docstrings and `AUDIT_REPORT.md` for scholarly fidelity.

---

## 3. Core Formalization Laws (Lessons from `CCC-lean-compilation`)

1. **Zero Verification Theater:**
   - Zero `sorry`, zero `admit`, zero custom doctrinal `axiom`, `constant`, or `opaque` declarations under `FormalSumma/`.
   - Doctrinal systems are packaged as Lean `structure`/`class` types backed by inhabited non-trivial (`|D| > 1`) model witnesses (`@non_trivial_witness`) verified via live `Lean.collectAxioms`.
2. **Pure Thomistic Latin Precision + Mandatory English Interpretability:**
   - English translations frequently collapse distinct Scholastic terms (e.g., in `ST I, q. 2, a. 1`, `ratio`, `quid sit`, and `essentia` are all rendered `"essence"`, and `beatitudo` alternates between `"beatitude"` and `"happiness"`).
   - All `FormalSumma/Kernel/` types, fields, and operators use **pure Latin technical identifiers** mapped bijectively in `data/lexicon/thomistic_lexicon.json`, while every formal declaration carries mandatory `@latin_terms` and `@english_summary` docstrings so readers need zero Latin to audit any theorem or proof.
3. **The Scholastic *Disputatio* Oracle (Many-to-Many):**
   - Unlike the CCC (which relied on concluding *"In Brief"* summary paragraphs), every *Summa* article is already a structured formal disputation.
   - Each article tests whether the `Respondeo` distinctions (plus isolated `IP-*` implicit premises) deductively entail both the article's conclusion *and* the exact resolution (`REFUTED_PREMISE`, `DISTINGUISHED_SECUNDUM_QUID`, `CONCEDED_SECUNDUM_QUID`, or `QUALIFIED_SED_CONTRA`) targeting every `Objection` and qualified `Sed contra`—without assuming a 1-to-1 count bijection.
4. **Day-1 Counterfeit-Satisfiable Mutants (`OBJ-*` & `MUT-*`):**
   - Every cluster converts Aquinas's own *Videtur quod* objections (`OBJ-*`) plus classic historical counter-positions (`MUT-*`: Averroism, Modalism, Arianism, Nestorianism, Monophysitism, Pelagianism, Voluntarism, Nominalism, occasionalism, etc.) into formal mutant predicates proving *both* canonical refutation (`RespondeoBody M → ¬ Mutant M`) and counterfeit satisfiability without `Body` (`∃ M_counter, Mutant M_counter ∧ ¬ RespondeoBody M_counter`).
5. **Upfront Orthogonal Product-State `Ω₀`:**
   - Built in Phase 2 *before* Phase 3 scaling so zero legacy pre-spine wrappers are needed, and using orthogonal record fields rather than a monolithic soul-stage enum (eliminating CCC-style exhaustive-match drift such as `bishop_demotion_anomaly`, `deacon_mortal_sin_noop_anomaly`, and `.beatificVision` `personOpenToGrace` divergence).
6. **Modular Isolation of 13th-Century Natural Philosophy (`PhysicalCosmology` / `IP-PHYS-*`):**
   - Inspired by Aquinas's own methodological caution in `ST I, q. 32, a. 1, ad 2` (astronomical hypotheses save appearances without demonstrating metaphysical necessity), Aristotelian/Ptolemaic physical premises (celestial spheres, four-element physics, spontaneous generation, delayed hominization) are isolated behind a swappable `PhysicalCosmology` typeclass (`FormalSumma/Kernel/PhysicalCosmology.lean`). The final audit explicitly reports *both* historical internal consistency *and* which metaphysical/moral/sacramental theorems remain invariant when medieval physics is detached.

---

## 4. Token Efficiency, Cost Control & Sibling Repo Discipline

1. **Signature-First Dual-Blind (Tier 1):** Cuts Tier-1 proof-synthesis tokens by ~55% relative to full `BlindA`/`BlindB` proof duplication while preserving full epistemic independence on theorem specifications.
2. **Pre-Sliced Context Packets (`scripts/slice_context.py`):** Cuts input prompt tokens by ~75–80% by excluding raw corpora and stripping `Kernel` proof bodies down to compact `.sig` headers.
3. **Zero-LLM Token Telemetry (`scripts/token_tracker.py`):** Tracks exact input/output/retry token usage per cluster stratified by Tier and produces empirical p50/p90 completion cost forecasts.
4. **Mandatory Gate 2 Hard Stop:** Execution halts at `PHASE_2_VERIFIED` (`69` pilot articles across all 4 Parts) so the user reviews the calibrated completion cost forecast and approves Phase 3 scope (`Authentic ST` vs. `+ Supplementum`) before scaling.
5. **Independent Sibling Repository:** Keeps `VoraciousVole/CCC-lean-compilation` untouched and frozen at commit `b373d6c`. Cross-corpus connection in this project is strictly data-level (`ccc_to_summa_citations.json`); any formal Lean cross-repo bridge is deferred until after `Summa` reaches `PHASE_4_VERIFIED`.
