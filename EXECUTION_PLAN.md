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

---

### Phase 5 — Semantic Deepening, Cross-Treatise Deductive Corridors & Thomistic Scholarship Audit

#### 5.1 Live AST Semantic Depth Census Baseline (`59033f0`, `data/graph/semantic_depth_census.json`)
Generated deterministically via `scripts/run_semantic_depth_census.py` across all `132` Authentic ST `QuestionBlock`s (`2,669` articles):

| Depth Tier | Blocks | Description |
| :--- | ---: | :--- |
| **`D3_FIRST_ORDER_DEEP`** | **7** | `>=60%` rich typed fields, explicit `Type` carrier, `Option`-valued negatively-guarded *Disputatio*, `100%` structural countermodel mutants (`I_II_Q01_Q03`, `I_II_Q06_Q10`, `I_II_Q16_Q18`, `I_II_Q54_Q58`, `II_II_Q23_Q24`, `II_II_Q47_Q49`, `II_II_Q141_Q145`) |
| **`D2_MIXED_RELATIONAL`** | **82** | `25%–59%` rich fields (or `>=60%` rich fields lacking negatively-guarded *Disputatio* / deductive `bridge_ip_*` traversal): includes `19` Tier-1 hubs (`10` already `55%–100%` rich, `9` at `25%–48%` rich) + `63` Tier-2 blocks |
| **`D1_FLAT_PROP_BAG`** | **27** | `<25%` rich fields (`1` Tier-1 hub `III_Q15_Q17_DeIncarnatione` + `26` Tier-2 blocks, including `II_II_Q64_Q67` double effect & `II_II_Q78_Q82` usury) |
| **`D0_TIER3_S5_STRUCTURAL`** | **16** | `S5_EXEGETICAL_HISTORICAL` Tier-3 modules (*Hexaemeron*, Old Law catalogs, *Vita Christi*, States of Life) — legitimately preserved as typed `Conveniens`/taxonomic modules |

**Key Quantitative Gaps Exposed by the Live Census (`116` Tier-1/2 Blocks):**
- **State Fields (`9,505` doctrinal fields):** `5,635` (`59.3%`) bare `: Prop` flags vs. `3,870` (`40.7%`) rich typed fields (`54/116` blocks declare a `Type` carrier).
- **Deductive `bridge_ip_*` Consumption (`2,365` `thm_*`):** `467` (`19.7%`) actively invoke `bridge_ip_*`, while `1,083` (`45.8%`) are pure tuple projections.
- ***Disputatio* Rigor (`116` blocks):** `82` (`70.7%`) use `POSITIVE_ONLY_OPEN_PROP` without negative edge guards; `65` (`56.0%`) constrain `NON_BIJ_LANDMARKS_ONLY`; only `7` (`6.0%`) use `OPTION_TOTAL_NEG_GUARDED`.
- **Adversarial Mutants (`752` dual-proven pairs):** `323` (`43.0%`) are single-field bare `: Prop` flips vs. `429` (`57.0%`) structural countermodels.

#### 5.2 Phase 5 Architecture & `Ω₀` Projection Strategy
- **Modular Projection Interfaces (Zero Spine Shattering):** Rather than inflating `EntitasUniversi` into a brittle mega-enum, Phase 5 introduces a shared first-order corridor layer (`FormalSumma/Kernel/ActionCorridor.lean` + `FormalSumma/Models/CorridorProjection.lean`) projecting cleanly onto `Ω₀` (`RationalAgentState`, `EntitasUniversi`, `omega0Ontologia`, `omega0OrdoModalis`). Shared carriers (`ActusRecord`, `HabitusRecord`, `CausalitasIntentio`, `Lex`) let `I` faculty psychology, `I-II` 12-step action/passion/habit/law theory, `II-II` moral casuistry, and `III` Christology/sacraments operate over **identical first-order predicates** while preserving every existing `Spine` and `GlobalCoherence` signature.
- **Wave Plan & Gate 5A Checkpoint:**
  - **Wave 5A (Foundation + Pilot Cross-Treatise Corridor + `verify_gate.py --phase 5`):** Build `ActionCorridor.lean` + `CorridorProjection.lean`, deepen the pilot corridor (`I_II_Q19_Q21` erring conscience + `II_II_Q64_Q67` *praeter intentionem* double effect `q64.a7` + `II_II_Q110_Q114` lying `q110.a3`), prove `FormalSumma/Corridors/ActionToCasuistryBridge.lean`, and add `--phase 5` semantic-depth checks to `scripts/verify_gate.py`.
  - **Wave 5B (All `27 / 27` Tier-1 Hubs → `D3_FIRST_ORDER_DEEP`):** Deepen the `10` flat/mixed Tier-1 hubs (`III_Q15_Q17`, `II_II_Q01_Q03`, `II_II_Q123_Q127`, `I_II_Q109_Q112`, `I_Q75_Q78`, `II_II_Q57_Q58`, `II_II_Q59_Q63`, `I_II_Q71_Q73`, `III_Q60_Q63`, `I_Q79_Q83`) to `>=70%` rich typed fields + structural mutants + `Option` negatively-guarded *Disputatio* + active `bridge_ip_*` proofs; upgrade the `10` already-rich Tier-1 hubs (`I_Q01_Q03`, `I_Q04_Q08`, `I_Q13_Q14`, `I_Q19_Q22`, `I_Q27_Q31`, `I_Q44_Q48`, `I_II_Q90_Q91_Q94`, `III_Q01_Q03`, `III_Q66_Q67`, `III_Q75_Q77`) with `Option` negatively-guarded *Disputatio* and active `bridge_ip_*` traversal.
  - **Wave 5C (Cross-Treatise Casuistry & Psychology Corridors — `8` Remaining Landmark Tier-2 Blocks + 3 Corridor Bridges):** Deepen `I_II_Q11_Q15`, `I_II_Q22_Q26`, `I_II_Q49_Q53`, `I_II_Q59_Q63`, `I_II_Q74_Q77`, `II_II_Q36_Q40` (just war `q40`), `II_II_Q78_Q82` (usury `q78`), `II_II_Q155_Q159` (continence `q155–156`), and complete all three cross-Part bridge modules (`ActionToCasuistryBridge.lean`, `HabitLawToJusticeBridge.lean`, `MetaphysicsToSacramentsBridge.lean`).
  - **Wave 5D *(Optional Scope Upgrade — Zero-`D1` Sweep)*:** Deepen the remaining `24` `D1_FLAT_PROP_BAG` Tier-2 blocks so `D1_FLAT_PROP_BAG = 0` corpus-wide.
  - **Wave 5E (Thomistic Scholarship Synthesis & `PHASE_5_VERIFIED` Gate):** Synthesize `data/graph/thomistic_friction_ledger.jsonl` into `AUDIT_REPORT.md` §11, verify `verify_gate.py --phase 5` + `AxiomAudit` + `0` warnings, commit & push.

#### 5.3 Thomistic Scholarship Extraction Pipeline (`data/graph/thomistic_friction_ledger.jsonl`)
Every deepened block and cross-treatise corridor bridge logs machine-structured scholarship entries (`{id, category, source_st_ids, target_st_ids, lean_module, friction_summary, resolution_type, newly_exposed_ip_id, analogical_split_terms}`) across three categories:
1. **`EXPOSED_ENTHYMEME`**: Previously hidden premises (`IP-*`) forced into the open once bare `: Prop` projections are replaced by first-order deductions.
2. **`CROSS_TREATISE_TENSION`**: Cases where `I-II` action/passion/habit/law primitives resist naive instantiation in `II-II` casuistry or `III` Christology/sacraments.
3. **`FORCED_ANALOGICAL_SPLIT`**: Terms where Lean's typechecker proves Aquinas shifts a Latin term analogically (`AnalogiaEntis` / `Ratio`-indexed `QualifiedPred`) rather than univocally across treatises.

- **Exit Gate 5:** `python3 scripts/run_semantic_depth_census.py` + `python3 scripts/verify_gate.py --phase 5` (`27/27` Tier-1 hubs at `D3_FIRST_ORDER_DEEP`, all 3 `FormalSumma/Corridors/*Bridge.lean` modules compiling cleanly over `Ω₀`, `thomistic_friction_ledger.jsonl` synthesized in `AUDIT_REPORT.md` §11, `0` warnings, live `Lean.collectAxioms` pass).
