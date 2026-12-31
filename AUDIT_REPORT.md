# Formal Verification Audit Report — `Summa-lean-compilation`

> **Verdict:** **`PHASE_4_VERIFIED`** — Complete Authentic *Summa Theologiae* (`2,669 / 2,669` articles across `132 / 132` `QuestionBlock`s) formally verified in standalone Lean 4 (`v4.36.0`, zero external packages, zero `sorry`/`admit`/`native_decide`/custom `axiom`, zero compiler warnings across all `586` `.trace` files), unified over the extended upfront orthogonal universe `Ω₀`, stress-tested against `752` dual-proven counterfeit-satisfiable adversarial mutants (`760` `_refuted` theorems), audited for independence from 13th-century Aristotelian/Ptolemaic physics (`0` unisolated flagged blocks), and certified live by `Lean.collectAxioms` across **`97,390` declarations**.

---

## 1. Executive Summary & Approved Corpus Scope

| Metric | Value | Source Artifact |
| :--- | ---: | :--- |
| **Total Corpus Ingested & Indexed (`la`/`en`)** | **3,125 articles / 614 question units (`611` numbered + `3` Appendix units)** | `data/provenance.lock.json`, `FormalSumma/Structure/CorpusIndex.lean` |
| **Authentic *Summa Theologiae* Formalized (`AUTHENTIC_ST`)** | **2,669 articles / 512 questions / 132 `QuestionBlock`s** | `STATE.json`, `FormalSumma/GlobalCoherence.lean` |
| **Posthumous *Supplementum* Indexed (`SUPPLEMENTUM_SENT_IV`)** | **456 articles / 102 question units (`99` numbered + `3` Appendix units) / 23 `QuestionBlock`s** | `FormalSumma/Structure/Supplementum.lean` |
| **Phase-3 Scope Decision (Gate 2 User Approval)** | `AUTHENTIC_ST_ONLY_2669_ARTICLES` | `STATE.json` (`M3.5` *Supplementum* excluded from formalization) |
| **Non-Bijective *Disputatio* Articles Indexed** | **438 / 3,125** | `data/graph/dag_summary.json` |
| **Bijective Latin→Lean Lexicon Entries** | **240 entries** | `data/lexicon/thomistic_lexicon.json` |
| **Dual-Blind Specification Pairs (Tier-1 Hubs)** | **27 hubs (`54` isolated `BlindA`/`BlindB` modules)** | `FormalSumma/BlindA/`, `FormalSumma/BlindB/` |
| **Logged Dual-Blind Divergence Records** | **216 records** | `data/graph/divergences.jsonl` |
| **Isolated Implicit Premises (`IP-*` / `IP-PHYS-*`)** | **421 `IP-*` / 82 `IP-PHYS-*` (`116/116` modules with `bridge_ip_*`)** | `FormalSumma/ImplicitPremises/`, `data/graph/physics_invariance_audit.json` |
| **Adversarial Mutants (Dual-Proven Pairs / Total `_refuted`)** | **752 dual-proven pairs (`+8` `all_mutants_refuted` rollups = `760` `_refuted`)** | `FormalSumma/Mutants/` |
| **Live `Lean.collectAxioms` Verified Declarations** | **97,390 declarations (`0` warnings)** | `FormalSumma/AxiomAudit.lean` (`1,174` Lake jobs) |
| **Sibling Repo Citation Bridge (`CCC@b373d6c`)** | **46 resolved edges** | `data/graph/ccc_to_summa_citations.json` |

### Breakdown of Formalized Authentic ST by *Pars*

| *Pars* | `QuestionBlock`s | Articles | Spine Shards | Tier-3 S5 Modules | Dual-Proven Mutants | Integration Hub |
| :--- | ---: | ---: | ---: | ---: | ---: | :--- |
| ***Prima Pars* (`I`)** | 29 | 584 | 7 | 2 | 164 | `FormalSumma/Models/Spine/PrimaParsCoherence.lean` |
| ***Prima Secundae* (`I-II`)** | 30 | 619 | 8 | 2 | 185 | `FormalSumma/Models/Spine/PrimaSecundaeCoherence.lean` |
| ***Secunda Secundae* (`II-II`)** | 47 | 917 | 8 | 5 | 278 | `FormalSumma/Models/Spine/SecundaSecundaeCoherence.lean` |
| ***Tertia Pars* (`III`)** | 26 | 549 | 5 | 7 | 125 | `FormalSumma/Models/Spine/TertiaParsCoherence.lean` |
| **Total Authentic ST** | **132** | **2,669** | **28** | **16** | **752** | `FormalSumma/GlobalCoherence.lean` |

### Register Distribution Across Authentic ST Blocks (`132` Blocks)

| Logical Register | Corpus Articles (All `3,125`) | Authentic ST Blocks (`132`) |
| :--- | ---: | ---: |
| `S1_METAPHYSICS` | 630 | 30 |
| `S2_TRINITARIAN` | 74 | 4 |
| `S3_ACTION_LAW_VIRTUE` | 1,384 | 70 |
| `S4_SACRAMENTAL` | 516 | 12 |
| `S5_EXEGETICAL_HISTORICAL` | 521 | 16 |

---

## 2. Standalone Lean 4 Toolchain & Live `Lean.collectAxioms` Certificate

- **Pinned Toolchain (`lean-toolchain`):** `leanprover/lean4:v4.36.0`
- **Zero External Dependencies (`lakefile.lean`):** Standalone `package FormalSumma` with `packages: []` (no Mathlib, no external Lean packages).
- **Execution Venue:** Native WSL2 Ubuntu 24.04 `ext4` (`/root/Summa-lean-compilation`), `16` logical CPUs, `24 GB` RAM / `12 GB` swap, `MAX_LEAF_LEAN_WORKERS=12` (batched at `BATCH_SIZE=8` during `run_workflow` passes, with serialized `lake build` strictly between passes).
- **Static AST Hygiene (`scripts/verify_gate.py`):** Scans every `.lean` file under `FormalSumma/` and `FormalSumma.lean` after stripping nested block comments (`/- ... -/`), line comments (`-- ...`), and string literals. Verified **`0`** occurrences of `sorry`, `admit`, custom `axiom`, `constant`, `opaque`, `native_decide`, or vacuous `: True :=` theorem stubs.
- **Dynamic Kernel Axiom Certificate (`FormalSumma/AxiomAudit.lean`):** Imports all `525` compiled modules (Kernel, Structure, `ImplicitPremises`, `Adjudicated`, `Tier3`, `Models`, `Mutants`, `Spine`, `GlobalCoherence`, `PhysicsInvariance`) and executes a live Lean 4 metaprogram calling `Lean.collectAxioms` on every declaration in the `FormalSumma.*` namespace:

```text
info: FormalSumma/AxiomAudit.lean:539:0: [AXIOM AUDIT PASS] Checked 97390 FormalSumma declarations; all axioms subset of [propext, Quot.sound, Classical.choice].
```

Because `native_decide` introduces `Lean.ofReduceBool` and `Lean.trustCompiler`, and `sorry` introduces `sorryAx`, this compile-time audit guarantees strictly kernel-checked proofs relying solely on Lean's three standard logical axioms (`propext`, `Quot.sound`, `Classical.choice`).

---

## 3. Bilingual Corpus Alignment & Non-Bijective *Disputatio* Graphs

The corpus was deterministically ingested from `Geremia/AquinasOperaOmnia` (`sha256=1c320cefc510...`, stored in `.gitignore`d `data/raw/` and normalized into `.gitignore`d `data/normalized/articles.jsonl`; hashes locked in `data/provenance.lock.json`).

### Upstream HTML Repairs & Normalization
- Handled bilingual table HTML (`<table>`) and English-only paragraph HTML (`<h3>` + `<p>`) across `summa/{FP,FS,SS,TP,XP,X1,X2}`, repairing anchor typos/omissions in `FP114`, `FS101`, `FS102`, `SS064`, `SS066`, `SS123`, `FP071`, `FP072`, and `X2/X2001`.
- Included all `10` *Supplementum* appendix articles (`X1/X1001.html` q. 100 [2], `X1/X1002.html` q. 101 [6], `X2/X2001.html` q. 102 [2]) alongside `Suppl. qq. 1–99` (`446` + `10` = `456`), achieving the exact canonical **`3,125`-article** census.
- Preserved `edition_note` provenance metadata whenever English-only upstream HTML required Latin mirroring (`FS005`, 16 `SS` files, and `XP`/`X1`/`X2`).
- Repaired `FP001.html` `I.q1.a8` (`"d secundum"` → `"Ad secundum"` and restored omitted `OBJ_1`).

### Many-to-Many *Disputatio* Graph & Five Canonical Landmarks
Rather than enforcing a naive 1-to-1 bijection between *Objectiones* and *Responsiones ad obiecta*, `schemas/summa_corpus.schema.json` (Draft 2020-12, `0` validation errors) and `FormalSumma/Structure/*.lean` encode explicit `direct_resp` and multi-target `ResolutionNode` edges across all **`3,125` articles**, covering **`100%` of `ObjectionNode`s** and capturing **`438` non-bijective *Disputatio* articles**:

1. **`I.q1.a4`** (*Sacra Doctrina*): `2` objections, `0` standalone replies — resolved directly in *Respondeo* (`direct_resp: ["OBJ_1", "OBJ_2"]`).
2. **`I.q1.a8`** (*Argumentation in Sacred Doctrine*): OCR/anchor repair (`d secundum` → `Ad secundum`) and omitted `OBJ_1` restored.
3. **`I-II.q94.a1`** (*Synderesis / Natural Law Habit*): `3` objections, **`4` replies** — `CONCEDED_SECUNDUM_QUID` on *habitualiter* plus `QUALIFIED_SED_CONTRA -> SC_1`.
4. **`II-II.q58.a6`** (*Justice as General Virtue*): Multi-target / direct *Respondeo* absorption jointly covering `["OBJ_1", "OBJ_2"]`.
5. **`III.q75.a5`** (*Remaining Eucharistic Accidents*): Absorbed reply (`direct_resp: ["OBJ_3"]`).

### Structural Citation DAG Summary (`data/graph/dag_summary.json`)
- **Nodes:** `3,125` articles | **Internal `ST → ST` Edges:** `4,089` | **Non-trivial SCCs:** `31` (largest SCC size: `16`).
- **Top PageRank Hubs:** `I-II.q1.a1` (`0.006148`), `I.q3.a4` (`0.006117`), `I-II.q22.a3` (`0.005790`), `I.q2.a3` (`0.005771`), `I-II.q1.a2` (`0.005762`), `I-II.q9.a1` (`0.005442`, in-degree `21`), `I-II.q1.a3` (`0.004144`, in-degree `21`).
- **External Authority Citations (`12,770` total):** Scripture (`4,627`), Augustine (`2,799`), Aristotle / *Philosophus* (`2,515`), Patristic Other (`1,198`), Dionysius (`537`), Philosopher Other (`446`), John Damascene (`308`), Canon Law (`246`), Boethius (`50`), Councils (`36`), Peter Lombard (`8`).

---

## 4. Orthogonal `Ω₀` Universe & Global *Exitus–Reditus* Coherence

### Pure-Latin Kernel (`FormalSumma/Kernel/*.lean`)
All eight foundational modules preserve concept-locked Scholastic Latin terminology with `@provenance`, `@latin_terms`, and `@english_summary` docstrings:
`Lexicon`, `Distinctions` (`QualifiedPred`, `PerSeNotumStatus`, `DistinctioReEtRatione`, `AnalogiaEntis`), `Modality` (`OrdoModalis`, `conveniens_non_est_necessariumAbsolute`), `Metaphysics` (`GradusEntis`, `OntologiaPrima` with `AptitudoAdSubiectum` vs. `inhaerentiaActualis`), `Trinity` (`SystemaTrinitarium`, opposite-relation distinction), `ActionLaw` (`GenusActus`, `Lex`, `estLexVera`, `SpeciesIuris`, `MediumVirtutis`), `Sacraments` (`OrdoSacramentalis`, `StatusConsecrationis`, `estTranssubstantiatioVera`), and `PhysicalCosmology` (`AristotelianPtolemaicCosmology`, `ModernDetachedCosmology`).

- **Upfront Orthogonal Universe `Ω₀` (`FormalSumma/Models/CanonicalUniverse.lean`):**
  - **`RationalAgentState`:** Product state `personId × statusViae × characters × graceAndHabits × ecclesialBonds` (`petrusViator`, `paulusViator`, `christusComprehensorHumanitas`), plus canonical three-tier `omega0OrdoModalis` separating `necessariumAbsolute` from `necessariumExSuppositione`, `conveniens`, and `possibile`.
  - **Identity-Preserving Transitions (`rfl`):** `stepActus`, `stepGratia`, `stepSacramentum`, `stepMors` preserve `personId`; `stepActus_preserves_characters` certifies that mortal sin never erases indelible sacramental characters (`ST III, q. 63, a. 5`).
  - **`GradusEntis` + `omega0Ontologia`:** Simultaneously accommodates `deusActusPurus` (*Prima Pars* simplicity: `esseIdemCumEssentia ∧ ¬ habetPotentiamPass`), `angelusMichael`, `homo s` (`|D| > 1` proven by `omega0_non_trivial_agents`), non-sacramental sub-rational natural bodies/animals/habits (`corpusNaturaleLapideum`, `animalIrrationaleBrutum`, `habitusQualitasInhaerens`), `panisSubstantia`, `albedoInhaerens`, and `speciesEucharisticaSineSubiecto` (*Tertia Pars* accidents sustained *sine subiecto*). Documented alongside an architectural note comparing closed inductive carriers with Sigma-fibered sub-universes and intensional Kripke world-indexed modality (`ARCHITECTURE.md` §3.3).

### Global Integration Theorems (`FormalSumma/GlobalCoherence.lean`)
- `all_four_parts_unify_omega0`: All four `PartCoherence.partUniverse` hubs unify definitionally on `Ω₀`.
- `authentic_summa_block_and_article_totals`: `29 + 30 + 47 + 26 = 132` blocks and `584 + 619 + 917 + 549 = 2,669` articles verified by `rfl`.
- `cross_part_pilots_joint_satisfaction`: Simultaneous satisfaction of `RespondeoBody` across all four cross-Part calibration witnesses (`I_Q01_Q03`, `I_II_Q90_Q91_Q94`, `II_II_Q57_Q58`, `III_Q75_Q77`).
- `exitus_reditus_paulus_trace`: Concrete lifecycle trace `paulusViator → paulusOrdinatus → paulusLapsus → paulusIustificatus → paulusBeatus` proving by `rfl` that mortal sin drops `sanctifyingGrace`/`charity` while growing `acquiredJustice` and preserving `characters`, grace restores charity without erasing character, and `.comprehensorBeatus` preserves `personId` and `orders = some .presbyter`.
- `exitus_reditus_ontological_coherence`: Reconciles *Prima Pars* `ActusPurus` simplicity with *Tertia Pars* `Transsubstantiatio` and `speciesEucharisticaSineSubiecto` (`aptitudoAdSubiectum ∧ ¬ inhaerentiaActualis`) inside `omega0Ontologia`.

---

## 5. Signature-First Dual-Blind Isolation & Divergence Audit

Every Tier-1 hub (`4` Phase-2 pilots + `23` Phase-3 load-bearing hubs = **`27` hubs**) underwent strict signature-first dual-blind specification:
- `BlindA` and `BlindB` agents were forbidden from reading each other, `Adjudicated/`, `Models/`, or `Mutants/`.
- `scripts/check_leaf.py` mechanically enforced `--forbid-tactics` (zero `:= by`), `--forbid-import`, and full per-article `@provenance` coverage across all `54` blind modules.
- Reconciliations generated **`216` substantive divergence records** in `data/graph/divergences.jsonl`, resolving choices between `QualifiedPred` vs. flat predicates, typed algebraic *Disputatio* edges vs. untyped strings, modal separation (`conveniens` vs. `necessariumAbsolute`), and `DistinctioReEtRatione` real-identity/conceptual-distinction pairs.

### Real Formalization Defects Caught & Repaired by Separate Adversarial Verifiers
Separating the Verifier role from the Formalizer role caught **three genuine logical defects** during Phase-3 scaling, all repaired cleanly before Gate 3 (zero workarounds, zero `sorry`):

1. **`II_II_Q83_Q86_DeIustitia` (Wave `M3.3b`):** `clause_q83_a1` inadvertently reused `ratio_DeusPrincipalis` instead of `ratio_OratioAppetitus`, directly contradicting `clause_q83_a4` on `qualOratioAppetitus.simpliciter`. Split into distinct `Ratio` tokens and re-verified cleanly.
2. **`II_II_Q59_Q63_DeIustitia` (Wave `M3.3b`):** All five `ip0591`–`ip0595` fields in `FormalSumma/ImplicitPremises/II_II_Q59_Q63_DeIustitia.lean` over-quantified universally over arbitrary Kernel types, making `II_II_Q59_Q63_DeIustitiaState` mathematically uninhabited (`→ False`). Refactored `ImplicitPremises` to plain `Prop` fields (prompt hardened for all subsequent waves to include `def defaultIP`), retained instantiated checks in `ImplicitPremisesApplied`, and passed adversarial verification with `6` dual-proven mutants.
3. **`III_Q01_Q03_DeIncarnatione` (Wave `M3.4`):** The Verifier proved a formal Lean theorem (`respondeoBody_unsatisfiable`) exposing a **`propext` extensionality collapse**: `ordinatioPrincipalis : Prop → Prop` had to separate `remissioPeccatiOriginalis` from `remissioPeccatiActualis` while `Body_III_q1_a4` forced both to `True` under `M.incarnatio`. Introduced `inductive GenusPeccati | originale | actuale` so `ordinatioPrincipalis : GenusPeccati → Prop` preserves the exact doctrinal distinction of *ST III, q. 1, a. 4* without collapsing under Lean's `propext`.

---

## 6. Implicit Premise Catalog (`IP-*`) & `PhysicalCosmology` Invariance Audit

Per `data/graph/physics_invariance_audit.json` (generated by `scripts/run_physics_invariance_audit.py`):

- **Unique Cataloged Implicit Premises:** **`421` `IP-*`** Scholastic/Aristotelian/Patristic bridge premises and **`82` `IP-PHYS-*`** natural-philosophy hooks across `116` `FormalSumma/ImplicitPremises/*.lean` modules.
- **Corpus Articles Flagged `requires_physical_cosmology` (`structural_index.json`):** **`42` articles** (all `42` in `AUTHENTIC_ST`, `0` in `SUPPLEMENTUM_SENT_IV`), concentrated in cosmology/astronomy/angelic motion/elements/embryology (`I.q65–q73`, `I.q115–q116`, `I.q91`, `I.q97`, `I-II.q9.a5`, `I-II.q49.a4`, `II-II.q95.a5–a6`, `III.q5.a2`, `III.q39.a5`, `III.q54.a3`).
- **Module-Level Coupling Across `132` Authentic ST Blocks:**
  - **`31`** Tier-1/Tier-2 `Adjudicated` modules are **unconditionally independent** of `[PhysicalCosmology]`.
  - **`85`** Tier-1/Tier-2 `Adjudicated` modules explicitly isolate incidental medieval physical hypotheses behind `[PhysicalCosmology]` invariance theorems (`0` physics-flagged blocks lacking isolation).
  - **`16`** Tier-3 `S5_EXEGETICAL_HISTORICAL` structural/modal modules live under `FormalSumma/Structure/Tier3/` (`14` carrying explicit `PhysicalCosmology` invariance theorems across all flagged *Hexaemeron* and *Vita Christi* articles).

### Machine-Checked Cosmology Swap (`FormalSumma/PhysicsInvariance.lean`)
- `aristotelian_vs_modern_cosmology_contrast`: Certifies all 5 fields of `AristotelianPtolemaicCosmology` (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`, `elementaQuattuorLocusNat`, `generatioAequivocaPossibilis`, `animatioSuccessivaEmbryonis`) hold as `True`, while all 5 fields are refuted (`¬ ...`) under `ModernDetachedCosmology`.
- `core_synthesis_parametric_invariance`, `core_synthesis_holds_under_aristotelian_cosmology`, `core_synthesis_holds_under_modern_detached_cosmology`, and `core_synthesis_iff_across_cosmology_swap`: Certify that the entire core `S1–S4` `GlobalCoherence` synthesis holds **identically** with all 5 medieval physics hypotheses detached.

---

## 7. Counterfeit-Satisfiable Adversarial Mutant Suite

To prevent tautological or vacuous formalizations, **separate** Adversarial Verifier agents constructed `FormalSumma/Models/` (forbidden from being imported by `Mutants/`) and `FormalSumma/Mutants/`, proving **both** sides for every mutant:
1. `<name>_refuted : ∀ M, RespondeoBody M → ¬ <name> M` (proves the formalization rejects the objection or historical heresy/counter-position).
2. `<name>_counterfeit_sat : ∃ M_counter, <name> M_counter ∧ ¬ RespondeoBody M_counter` (proves the mutant is genuinely satisfiable — never trivially `False`!).

Totals across the Authentic ST: **`752` dual-proven mutant pairs** (`164` *Prima Pars*, `185` *Prima Secundae*, `278` *Secunda Secundae*, `125` *Tertia Pars*; `760` total `_refuted` theorems), all `116/116` `Mutants` suites grounded directly in `Ω₀` without importing `Models/*`. Representative refuted historical positions include Arianism, Sabellianism, Nestorianism, Eutychianism, Pelagianism, Nominalist voluntarism, absolute-necessity collapse of creation/Incarnation/divine will, Eucharistic annihilation/consubstantiation, and *Sola Littera* legalism.

---

## 8. Sibling Repository Citation Bridge (`VoraciousVole/CCC-lean-compilation@b373d6c`)

`data/graph/ccc_to_summa_citations.json` maintains a version-pinned, read-only data-level bridge mapping **`46` *Catechism of the Catholic Church* paragraphs** from `VoraciousVole/CCC-lean-compilation@b373d6c` to **`46` verified `st_id` nodes** in `structural_index.json` (`0` dangling references, `0` modifications to the sibling repository).

---

## 9. Empirical Token & Cost Telemetry vs. Gate-2 Forecast

### Wave-by-Wave Logged Workflow Totals (`data/telemetry/token_events.jsonl`, `675` events)

| Phase / Wave | Input Tokens | Cache-Read Tokens | Output Tokens | Total Workflow Tokens |
| :--- | ---: | ---: | ---: | ---: |
| **Phase 2 Pilots (69 arts)** | 1,775,766 | 11,931,816 | 537,417 | **14,245,001** |
| **Wave `M3.1` (*Prima Pars*, 563 rem. arts)†** | 6,478,723 | 42,658,593 | 1,512,207 | **50,649,508** |
| **Wave `M3.2` (*Prima Secundae*, 603 rem. arts)** | 8,993,872 | 56,314,689 | 2,753,056 | **68,061,610** |
| **Wave `M3.3a` (*II-II* I, 313 arts)** | 4,445,855 | 28,660,275 | 1,449,099 | **34,555,230** |
| **Wave `M3.3b` (*II-II* II *De Iustitia*, 287 arts)‡** | 4,195,198 | 25,002,414 | 1,099,241 | **30,296,739** |
| **Wave `M3.3c` (*II-II* III, 301 arts)** | 3,951,242 | 23,570,611 | 1,082,998 | **28,604,844** |
| **Wave `M3.4` (*Tertia Pars*, 533 arts)** | 6,217,417 | 48,806,524 | 1,879,652 | **56,904,592** |
| **Logged Grand Total (`2,669` Authentic ST)** | **36,058,073** | **236,944,922** | **10,313,670** | **283,317,524** |

> *Notes:* † `M3.1` Pass 3 (`task-405`) was interrupted after completing 24/28 blocks due to a sub-agent `grep` stdin hang (subsequently fixed via `scripts/check_leaf.py`); only the resumed 4-block workflow (`5,951,982` tokens) is included in the logged sum, while output `.lean` tokens for all 28 blocks were counted accurately on disk (`cl100k_base`). ‡ `M3.3b` Pass 1 (`task-560`) hit an HTTP 429 limit after writing both `BlindA`/`BlindB` files for `II_II_Q59_Q63_DeIustitia` before returning final workflow telemetry (`0` logged).

### Actuals vs. Gate-2 Projection (`TOKEN_LEDGER.json`)
- **Gate-2 p50 Forecast (Authentic ST `2,669` articles):** `343,197,979` total tokens (`~$298.43` ref API rates).
- **Gate-2 p90 Forecast (Authentic ST `2,669` articles):** `432,242,373` total tokens (`~$375.86` ref API rates).
- **Observed Logged Total:** **`283,317,524` total tokens** (`416,553` raw sliced input + `5,198,031` raw Lean output tokens across `cl100k_base`; `0` tracked retry churn), finishing substantially below the p50 projection thanks to `flash` tiering on Tier-2/Tier-3 blocks, idempotent `check_leaf.py` verification, and upfront `Ω₀` reuse.

---

## 10. Cold Reproduction Checklist

```bash
git clone https://github.com/VoraciousVole/Summa-lean-compilation.git ~/Summa-lean-compilation
cd ~/Summa-lean-compilation
bash scripts/bootstrap_wsl_homelab.sh
.venv/bin/python3 scripts/acquire_and_align_summa.py
.venv/bin/python3 scripts/build_summa_graph.py
.venv/bin/python3 scripts/run_physics_invariance_audit.py
.venv/bin/python3 scripts/verify_gate.py --phase 4
.venv/bin/python3 scripts/token_tracker.py --report
```

**Final Gate & Post-Audit Hardening Commits:** `4c4de69` (Gate 0) → `61ad133` (Gate 1) → `d7765f2` (Gate 2) → `4eb6053` (`M3.1`) → `02f9c07` (`M3.2`) → `a81869e` (`M3.3a`) → `7124a30` (`M3.3b`) → `7882b1e` (`M3.3c`) → `a5b20ad` (Gate 3) → `e800195` (Gate 4) → `b8b032c` (QA Wave 1: multi-`SC` *Disputatio* parser/Lean sync & zero warnings) → `c3e3d8a` (QA Wave 2: doctrinal polarities, `PhysicalCosmology` isolation & modal/Trinitarian repairs) → `d2310f6` (QA Wave 3: extended `Ω₀` universe, `canonicalWitness` privatization, `OrdoModalis` & `QualifiedPred` separation) → QA Wave 4 (Tier-1 divergence deepening, `116/116` `bridge_ip_*` completion, `240`-entry lexicon & hardened `verify_gate.py`).
