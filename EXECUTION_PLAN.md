# Execution Plan — `Summa-lean-compilation`

## 1. Current Checkpoint Status

- **Current Phase:** `PHASE_4_VERIFIED` (**COMPLETE** — All `132/132` Authentic ST `QuestionBlock`s / `2,669/2,669` articles unified in `FormalSumma/GlobalCoherence.lean` over `Ω₀`, `FormalSumma/PhysicsInvariance.lean` certified across `AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`, `data/graph/physics_invariance_audit.json` generated, `AUDIT_REPORT.md` published, `97,390` declarations passing live `Lean.collectAxioms` with `0` compiler warnings, `752` dual-proven adversarial mutant pairs [`+8` `all_mutants_refuted` rollups = `760` `_refuted` theorems], `240` bijective lexicon entries, `421` `IP-*` + `82` `IP-PHYS-*` cataloged across `116/116` `bridge_ip_*`-equipped modules, `216` dual-blind divergence records)
- **Active Wave:** `null`
- **Target Corpus:** All **`3,125` articles / `614` question units** (`611` numbered questions + `3` *Supplementum* Appendix units) ingested deterministically in Phases 0–1:
  - **Authentic *Summa* (`AUTHENTIC_ST`):** `2,669` articles / `512` questions (`I`, `I-II`, `II-II`, `III qq. 1–90`) — **APPROVED & VERIFIED (`AUTHENTIC_ST_ONLY_2669_ARTICLES`)**
  - **Posthumous *Supplementum* (`SUPPLEMENTUM_SENT_IV`):** `456` articles / `102` question units (`Suppl. qq. 1–99` + Appendices `qq. 100–102`) — **structurally indexed only; excluded from Phase 3 formalization by Gate-2 decision**
- **Mandatory Gate 2 Cost-Review Hard Stop:** `false` (resolved: Option A — Authentic ST only, `2,669` articles)

---

## 2. Four Phase-2 Vertical Calibration Pilots (`69` Articles Across All 4 Parts)

| Pilot | Corpus Slice | Articles | Primary Register | Dialectical & Ontological Stress Tests |
| :--- | :--- | ---: | :--- | :--- |
| **Pilot 1 (`Prima Pars`)** | **`ST I, qq. 1–3`** (*Sacra Doctrina, Existence & Simplicity of God*) | **21** | `S1_METAPHYSICS` | **`I q. 1 a. 4`:** `2` objections, `0` standalone replies (*"Et per hoc patet responsio ad obiecta"*); **`I q. 1 a. 8`:** authority methodology & HTML anchor/OCR repair test (`d secundum` → `Ad secundum`); **`I q. 2 a. 1`:** `quoad se` vs. `quoad nos`; **`I q. 2 a. 3`:** Five Ways; **`I q. 3 a. 4`:** `Esse = Essentia` in God / `ActusPurus`. |
| **Pilot 2 (`Prima Secundae`)** | **`ST I-II, qq. 90–91, 94`** (*Essence of Law, Kinds of Law & Natural Law*) | **16** | `S3_ACTION_LAW_VIRTUE` | **`I-II q. 94 a. 1`:** `3` objections, **`4` replies** — Objection 3 conceded *habitualiter* (`"Et hoc concedimus"`), **plus Reply 4 qualifying the `Sed contra`** (`"Ad id vero quod in contrarium obiicitur"`); `LexAeterna → LexNaturalis → LexHumana`; `Synderesis`. |
| **Pilot 3 (`Secunda Secundae`)** | **`ST II-II, qq. 57–58`** (*Right / `Ius` & Justice*) | **16** | `S3_ACTION_LAW_VIRTUE` | **`II-II q. 58 a. 6`:** merged reply (`"Unde patet responsio ad primum et secundum"`); also **`q. 57 a. 3`**, **`q. 58 a. 2`**, and **`q. 58 a. 11`** (`patet responsio` non-1-to-1 cases); `Ius` (*ipsa res iusta*) vs. `Lex`. |
| **Pilot 4 (`Tertia Pars`)** | **`ST III, qq. 75, 77`** (*Eucharistic Conversion & Remaining Accidents*) | **16** | `S4_SACRAMENTAL` + `S1_METAPHYSICS` | **`III q. 75 a. 5`:** absorbed reply (`"Et sic patet responsio ad tertium"`); **`III q. 77`:** accidents sustained *divinitus sine subiecto* directly stress-testing `Ω₀`'s `GradusEntis` compatibility with *Prima Pars* substance/accident ontology. |

---

## 3. Five-Phase Execution Schedule & Automated Exit Gates

### Phase 0 — Toolchain, Bilingual Corpus Alignment, Lexicon v1 & Token Tracker
- **Environment:** Run `scripts/bootstrap_wsl_homelab.sh` inside native WSL2 Ubuntu 24.04 (`ext4`, `~/Summa-lean-compilation`), pinning `leanprover/lean4:v4.36.0` + `z3-solver` + Python `3.12+` (`jsonschema`, `beautifulsoup4`, `lxml`, `networkx`, `tiktoken`, `pytest`).
- **Artifacts:**
  - `lean-toolchain`, `lakefile.lean` (`packages: []`), `lake-manifest.json`, `FormalSumma.lean`, `requirements.txt`.
  - `scripts/acquire_and_align_summa.py`: Ingests all **`3,125` articles** row-aligned in `{la, en}` from `Geremia/AquinasOperaOmnia`, cross-verifies Latin against Corpus Thomisticum / Leonine edition and English against CCEL 1911–1925 Dominican ThML XML, parses resiliently with `lxml`/`beautifulsoup4`, repairs documented upstream quirks (e.g., `FP001.html` q. 1 a. 8 `d secundum` → `Ad secundum`), outputs `.gitignore`d `data/normalized/articles.jsonl`, and locks SHA-256 hashes in `data/provenance.lock.json`.
  - `data/lexicon/thomistic_lexicon.json`: Seeds ~120 core Latin→Lean technical lemmas with English glosses.
  - `scripts/token_tracker.py` & `scripts/slice_context.py`: Zero-LLM token accounting (`TOKEN_LEDGER.json`, `data/telemetry/token_events.jsonl`) and `< 10 KB` bilingual packet slicer.
  - `scripts/verify_gate.py`: AST `sorry`/`admit`/`axiom` scanner, copyright/git hygiene, schema validation, lexicon enforcer, many-to-many *Disputatio* checker, `Ω₀` projection checker.
- **Exit Gate 0:** `python3 scripts/verify_gate.py --phase 0` exits `0` + clean `lake build` + `STATE.json` & `TOKEN_LEDGER.json` updated + atomic commit `chore(gate): verify phase 0`.

### Phase 1 — Full-Corpus Citation DAG, Authority Graph, 5-Register Classification & Question-Blocks
- **Artifacts:**
  - `scripts/build_summa_graph.py`: Parses internal `ST -> ST` cross-references and external authority citations (*Scripture*, *Aristotle / "Philosophus"*, *Augustine*, *Dionysius*, *Boethius*, *Damascene*, *Lombard*, *Councils*, *Other*), computes PageRank/centrality/SCCs, identifies all non-1-to-1 *Disputatio* articles across the full `3,125`-article corpus, partitions into **`~130` Authentic + `~22` *Supplementum* `QuestionBlock`s** (`1–5` Qs, `12–28` Articles each), classifies all `3,125` articles across `S1..S5`, and generates `data/graph/structural_index.json` (validating strictly against `schemas/summa_corpus.schema.json`).
  - `data/graph/ccc_to_summa_citations.json`: Version-pinned data-level citation bridge to `VoraciousVole/CCC-lean-compilation@b373d6c`.
  - `FormalSumma/Structure/*.lean`: Compiled Lean 4 structural DAG encoding all `3,125` articles (no `True` stubs, zero `sorry`/custom `axiom`).
- **Exit Gate 1:** `python3 scripts/verify_gate.py --phase 1` exits `0` + clean `lake build` + `STATE.json` & `TOKEN_LEDGER.json` updated + atomic commit `chore(gate): verify phase 1`.

### Phase 2 — `Kernel/`, Orthogonal `Ω₀`, 4 Cross-Part Pilots (`69` Articles) & Empirical Cost Forecast
- **Wave 2A (Kernel Architect — Serialized):**
  - Implement `FormalSumma/Kernel/` (`Lexicon`, `Distinctions`, `Modality`, `Metaphysics`, `Trinity`, `ActionLaw`, `Sacraments`, `PhysicalCosmology`) and **upfront orthogonal product-state `Ω₀`** (`FormalSumma/Models/CanonicalUniverse.lean` with `GradusEntis` + `RationalAgentState`). Run serialized `lake build`.
- **Wave 2B (Signature-First Dual-Blind on the 4 Pilots — `nproc`-adaptive leaf workers):**
  - `BlindA/` and `BlindB/` independently author **specification-only** modules (`structure`/`Prop`/theorem signatures + `@latin_terms` + `@english_summary`, zero proof tactics) from `slice_context.py` packets across Pilots 1–4 (`69` articles).
- **Wave 2C (Adjudication, Single Proof Synthesis, `Ω₀` Models, Counterfeit-Satisfiable `OBJ-*`/`MUT-*` Mutants & Z3 Pre-Flight):**
  - Reconcile `BlindA`/`BlindB` into locked `FormalSumma/Adjudicated/` signatures, log divergences in `data/graph/divergences.jsonl`, isolate uncovered premises into `FormalSumma/ImplicitPremises/` (`IP-*`, `IP-PHYS-*`), synthesize tactic proofs **once**, and assign a **separate** Adversarial Verifier to construct `|D| > 1` `Ω₀` witnesses + counterfeit-satisfiable `OBJ-*` & `MUT-*` refutations (using `scripts/z3_preflight.py` when helpful).
- **Exit Gate 2 (`MANDATORY HARD STOP`):**
  1. `python3 scripts/verify_gate.py --phase 2` exits `0` + clean `lake build` + live `Lean.collectAxioms` clean.
  2. Run `python3 scripts/token_tracker.py --report` (with optional `--calibrate-credits <observed_delta>`) to generate empirical **p50 / p90 total completion cost forecasts** stratified by `{Tier 1, Tier 2, Tier 3}` and `{Authentic ST, Authentic ST + Supplementum}`.
  3. Commit `chore(gate): verify phase 2`, update `STATE.json` (`PHASE_2_VERIFIED`), and **STOP AND AWAIT USER APPROVAL** before starting any Phase 3 wave.

### Phase 3 — Wave-Scheduled Treatise Scaling *(Gated on User Gate-2 Approval)*
- **Wave Order (following Aquinas's *Exitus–Reditus* DAG):**
  - `M3.1`: *Prima Pars* (`I`, `qq. 4–119`, excluding Pilots) — `De Deo Uno`, `De Deo Trino`, Creation, Angels, Soul/Intellect, Divine Government.
  - `M3.2`: *Prima Secundae* (`I-II`, excluding Pilot 2) — `Beatitudo`, Human Acts, Passions, Habits/Virtues, Vice/Sin, Law, Grace.
  - `M3.3`: *Secunda Secundae* (`II-II`, excluding Pilot 3) — Theological & Cardinal Virtues (with *De Iustitia* sub-sharded `<= 8` clusters/shard), Gifts, States of Life.
  - `M3.4`: *Tertia Pars* (`III qq. 1–90`, excluding Pilot 4) — Incarnation, Hypostatic Union, *Vita Christi*, Sacraments.
  - `M3.5` *(Optional — decided at Gate 2)*: *Supplementum* (`Suppl. qq. 1–99`, tagged `SUPPLEMENTUM_SENT_IV`), with explicit developmental-diff theorems comparing *In IV Sent.* vs. mature `ST III`.
- **Exit Gate 3:** `python3 scripts/verify_gate.py --phase 3` + `TractatusCoherence` / `PartCoherence` spine verification + clean `lake build` + atomic commit `chore(gate): verify phase 3`.

### Phase 4 — Global *Exitus–Reditus* Integration, Physics-Invariance Audit & Release Report
- **Wave 4A:** Author `FormalSumma/GlobalCoherence.lean` proving concrete pointwise cross-Part *Exitus–Reditus* lifecycle traces over `Ω₀` (`ActusPurus` creation → rational soul & natural law → `ActusHumanus` & grace/virtues → Incarnation & sacramental `CausaInstrumentalis` / Eucharistic accidents *sine subiecto* → beatific vision).
- **Wave 4B:** Run the **Physics-Invariance Audit** detaching `PhysicalCosmology` (`IP-PHYS-*`) to certify which core theorems hold strictly independent of 13th-century Aristotelian/Ptolemaic cosmology.
- **Wave 4C:** Cold reproduction check per `REPRODUCE.md` + comprehensive bilingual `AUDIT_REPORT.md` (with optional interactive `SummaExplorer.html`).
- **Exit Gate 4:** `python3 scripts/verify_gate.py --phase 4` + clean `lake build` + atomic commit `chore(gate): verify phase 4`.
