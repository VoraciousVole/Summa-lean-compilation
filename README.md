# Summa-lean-compilation

Machine-verified **Lean 4 (`v4.36.0`) + Z3 (`5.5.0`) bilingual (Latin/English) formal self-coherence audit** of St. Thomas Aquinas's ***Summa Theologiae*** — designed as a standalone sibling repository to [`VoraciousVole/CCC-lean-compilation`](https://github.com/VoraciousVole/CCC-lean-compilation).

> **Current Status:** `PHASE_4_VERIFIED` — All `2,669 / 2,669` Authentic *Summa* articles across `132 / 132` `QuestionBlock`s (`586` standalone Lean 4 `v4.36.0` modules, `97,390` declarations, `0` custom axioms/`sorry`, `0` compiler warnings) are compiled, audited via live `Lean.collectAxioms`, unified over `Ω₀` (`FormalSumma/GlobalCoherence.lean`), and certified for Swappable `PhysicalCosmology` Invariance (`FormalSumma/PhysicsInvariance.lean`, [`AUDIT_REPORT.md`](AUDIT_REPORT.md)).

---

## Core Design Highlights

1. **Bilingual Precision (Latin Rigor + English Interpretability):**
   - Pure Thomistic Latin identifiers in `FormalSumma/Kernel/` (`Esse`, `Essentia`, `Quidditas`, `Ratio`, `Suppositum`, `ActusPurus`, `Simpliciter`, `SecundumQuid`, `QuoadSe`, `QuoadNos`, `Ius`, `LexNaturalis`, `ResEtSacramentum`), bijectively locked to `data/lexicon/thomistic_lexicon.json`.
   - Mandatory `@english_summary` docstrings and `@latin_terms` provenance tags on every formal declaration.
2. **All `3,125` Articles Ingested Upfront (`AuthorshipLayer` Separated):**
   - `2,669` **Authentic *Summa*** articles (`512` questions across `I`, `I-II`, `II-II`, `III qq. 1–90`, tagged `AUTHENTIC_ST`) — **100% compiled & verified across Phases 0–4**.
   - `456` posthumous ***Supplementum*** articles (`Suppl. qq. 1–99` plus `3` Appendix question units `qq. 100–102` = `102` distinct `(part, question)` units; `614` total corpus question units, compiled by Reginald of Piperno from Aquinas's earlier *Scriptum super Sententiis* IV, tagged `SUPPLEMENTUM_SENT_IV`) — structurally indexed in `data/graph/structural_index.json` and `FormalSumma/Structure/Supplementum.lean`.
3. **Many-to-Many *Disputatio* Oracle:**
   - Models Aquinas's actual Scholastic argumentation without assuming a 1-to-1 bijection between `Objections` and `Replies`—supporting merged replies (`II-II q. 58 a. 6`), sweeping `Respondeo` resolutions with zero separate `Ad N` blocks (`I q. 1 a. 4`), conceded objections (`I-II q. 94 a. 1`), and formal qualifications of the `Sed contra` (`I-II q. 94 a. 1`).
4. **Upfront Orthogonal Product-State `Ω₀` + Modular Physics Isolation:**
   - `FormalSumma/Models/CanonicalUniverse.lean` separates `GradusEntis` (accommodating `ST III, q. 77` Eucharistic accidents *sine subiecto*) and orthogonal rational-agent records (`personId × statusViae × sacramentalCharacters × habitAndGraceLedger × ecclesialBonds`).
   - 13th-century Aristotelian/Ptolemaic natural philosophy (`IP-PHYS-*`) is isolated behind a swappable `PhysicalCosmology` typeclass to test both historical coherence and physics-invariance.
5. **Token-Efficient Execution & Mandatory Gate 2 Cost Forecast:**
   - Compact bilingual context packets (`scripts/slice_context.py`), signature-first dual-blind on Tier-1 hubs, zero-LLM telemetry (`scripts/token_tracker.py` → `TOKEN_LEDGER.json`), and a **mandatory hard stop after Phase 2 (`69` pilot articles across all 4 Parts)** to review empirical p50/p90 full-*Summa* completion cost estimates before scaling Phase 3.

---

## Repository Map

| Path | Purpose |
| :--- | :--- |
| [`AUDIT_REPORT.md`](AUDIT_REPORT.md) | Complete Phase 0–4 bilingual formalization, axiom-purity (`97,390` decls), `Ω₀` coherence, mutant (`752` dual-proven pairs), and physics-invariance audit report |
| [`FormalSumma.lean`](FormalSumma.lean) | Root Lean 4 library importing Kernel, `Ω₀`, `GlobalCoherence.lean`, `PhysicsInvariance.lean`, and live `AxiomAudit.lean` |
| [`FormalSumma/GlobalCoherence.lean`](FormalSumma/GlobalCoherence.lean) | Cross-Part *Exitus–Reditus* integration unifying all 4 `PartCoherence` hubs (`132` blocks, `2,669` articles) over `Ω₀` |
| [`FormalSumma/PhysicsInvariance.lean`](FormalSumma/PhysicsInvariance.lean) | Parametric `PhysicalCosmology` invariance certification (`AristotelianPtolemaicCosmology` vs. `ModernDetachedCosmology`) |
| [`AGENTS.md`](AGENTS.md) | Automated workspace laws & epistemic siloing rules |
| [`CHARTER.md`](CHARTER.md) | Mission, bilingual corpus discipline, *Disputatio* oracle, and physics isolation charter |
| [`ARCHITECTURE.md`](ARCHITECTURE.md) | 4-level fractal decomposition, 5 registers, orthogonal `Ω₀`, `schemas/`, and CCC link |
| [`EXECUTION_PLAN.md`](EXECUTION_PLAN.md) | Phase 0–4 roadmap, 4 pilot clusters (`69` articles), and Gate 2 Hard Stop |
| [`REPRODUCE.md`](REPRODUCE.md) | WSL2 Ubuntu setup, cold reproduction, and open-source hygiene instructions |
| [`docs/AGENT_TOPOLOGY_AND_WORKFLOW.md`](docs/AGENT_TOPOLOGY_AND_WORKFLOW.md) | Multi-agent roles, `nproc`-adaptive concurrency, and Homelab kickoff commands |
| [`schemas/summa_corpus.schema.json`](schemas/summa_corpus.schema.json) | Closed Draft 2020-12 schema with many-to-many *Disputatio* nodes |
| [`scripts/bootstrap_wsl_homelab.sh`](scripts/bootstrap_wsl_homelab.sh) | Idempotent WSL2 Ubuntu bootstrap script (Lean 4 `v4.36.0`, Python, Z3) |
| [`.agents/skills/summa-phase-gatekeeper/SKILL.md`](.agents/skills/summa-phase-gatekeeper/SKILL.md) | Gatekeeper workflow skill enforcing Gates 0–4 and the Gate 2 Hard Pause |
| [`STATE.json`](STATE.json) / [`TOKEN_LEDGER.json`](TOKEN_LEDGER.json) | Disk-backed phase state machine & rolling token/cost telemetry ledger |

## Relationship to `CCC-lean-compilation`

`Summa-lean-compilation` is kept **build-independent** (`packages: []` in `lakefile.lean`) so both corpora evolve cleanly at their own Lean/ontology cadence. In Phase 1, `data/graph/ccc_to_summa_citations.json` provides a version-pinned data-level citation bridge to `VoraciousVole/CCC-lean-compilation@b373d6c`.

## License

Apache-2.0 (`LICENSE`). Raw bulk corpus downloads remain in `.gitignore`d `data/raw/` and `data/normalized/` and are reconstructed deterministically from public-domain sources.
