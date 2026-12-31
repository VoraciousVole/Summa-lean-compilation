# System Architecture — `Summa-lean-compilation`

## 1. Four-Level Fractal Corpus Partition

The *Summa Theologiae* (~1.8M Latin words) is roughly 5× the size of the CCC, with wildly uneven treatise lengths (`I q. 1` has 10 articles; `II-II qq. 57–122` *De Iustitia* spans 66 questions / ~300 articles). To keep every subagent packet small, Lean compilation fast, and global coherence strict, the corpus is partitioned into four levels:

```mermaid
flowchart TD
    G["FormalSumma/GlobalCoherence.lean (Exitus-Reditus Traces over Ω₀)"]
    P1["Prima Pars (I, qq. 1–119 | 584 arts)"]
    P2["Prima Secundae (I-II, qq. 1–114 | 619 arts)"]
    P3["Secunda Secundae (II-II, qq. 1–189 | 917 arts)"]
    P4["Tertia Pars (III, qq. 1–90 | 549 arts)"]
    P5["Supplementum (Suppl., qq. 1–99 + App. qq. 100–102 | 456 arts, SUPPLEMENTUM_SENT_IV)"]

    G --> P1 & P2 & P3 & P4
    G -. "Optional Phase 3E / Developmental Diff" .-> P5

    P1 --> T["~28 Treatises (TractatusCoherence.lean shards, <= 8 clusters/shard)"]
    T --> C["~130 Authentic + ~22 Suppl. QuestionBlocks (1–5 Qs, 12–28 Articles)"]
    C --> A["Articulus (3,125 total: Utrum + Obj + SedContra + Respondeo + Res)"]
```

| Level | Count | Role & Compilation Target |
| :--- | :--- | :--- |
| **1. `Pars`** | `4` Authentic + `1` `Supplementum` | Major *Exitus–Reditus* integration hubs (`PartCoherence.lean`). |
| **2. `Tractatus`** | `~28` (large treatises sharded `<= 8` clusters/shard) | `.olean` fan-in boundary and local coherence spine (`FormalSumma/Models/Spine/`). |
| **3. `QuestionBlock`** | `~130` Authentic + `~22` `Supplementum` | Primary unit of subagent dispatch (`1–5` Questions, `12–28` Articles per `.lean` file, `< 10 KB` sliced input packet, ~2–5s `lake env lean` check). |
| **4. `Articulus`** | `2,669` Authentic + `456` `Supplementum` (`3,125` total) | Atomic `@provenance st_id="<Part>.q<Q>.a<A>"` citation and *Disputatio* graph node. |

---

## 2. Five Summa-Native Logical Registers

| Register | Dominant Corpus Locus | Logical Treatment & Core Guardrails |
| :--- | :--- | :--- |
| **`S1_METAPHYSICS`** | `I` (*De Deo Uno*, Creation, Angels, Soul), `III qq. 1–26` (Hypostatic Union) | Act/potency, `Esse`/`Essentia` composition vs. `ActusPurus` simplicity, hylomorphism (`MateriaPrima`, `MateriaSignata`, unicity of `FormaSubstantialis`), `Analogia`, `QuoadSe` vs. `QuoadNos`, modal separation (`NecessariumAbsolute` vs. `Conveniens`). |
| **`S2_TRINITARIAN`** | `I qq. 27–43` (*De Deo Trino*) & Divine Missions | Processions (`generatio`, `spiratio`), 4 real relations, 3 subsistent Persons (`relatio subsistens`) identical `re` with `EssentiaDivina` yet distinct `ratione` and opposed by relation of origin (`relatio oppositionis`). |
| **`S3_ACTION_LAW_VIRTUE`** | `I-II` & `II-II` (*Beatitudo*, Human Acts, Passions, Virtues, Law, Grace) | 12-step human-act psychology, `ActusHumanus` vs. `ActusHominis`, `LexAeterna → LexNaturalis → LexHumana`, `Ius` (*ipsa res iusta*) vs. `Lex`, infused vs. acquired `Habitus`, `GratiaOperans` vs. `GratiaCooperans`. |
| **`S4_SACRAMENTAL`** | `III qq. 60–90` (+ `Suppl.`) | Principal vs. instrumental efficient causality (`CausaInstrumentalis`), tripartite `SacramentumTantum / ResEtSacramentum / ResTantum`, indelible character, `Transsubstantiatio`, and accidents sustained *divinitus sine subiecto* (`III q. 77`). |
| **`S5_EXEGETICAL_HISTORICAL`** | *Hexaemeron* details, Old Law ceremonial/judicial taxonomies (`I-II qq. 99–105`), *Vita Christi* fittingness (`III qq. 27–59`) | Typed structural & `Conveniens`-modal taxonomy integration without fabricating metaphysical necessity (`□`) where Aquinas explicitly argues `ex convenientia` or historical positive precept. |

---

## 3. Bilingual Architecture & Pure-Latin `Kernel/` Design

### 3.1 Planned `FormalSumma/Kernel/` Modules
- **`Lexicon.lean`:** Concept-locked Latin identifiers mirroring `data/lexicon/thomistic_lexicon.json` (`Ens`, `Esse`, `Essentia`, `Quidditas`, `Natura`, `Suppositum`, `Hypostasis`, `Ratio`, `ActusPurus`, `ActusPrimus`, `ActusSecundus`, `MateriaPrima`, `MateriaSignata`, `FormaSubstantialis`, `FormaAccidentalis`, `Ius`, `LexNaturalis`, `ActusHumanus`, `ActusHominis`).
- **`Distinctions.lean`:** Reusable Scholastic *distinguo* operators modeling ~70% of Aquinas's `Ad N` moves:
  ```lean
  /-- Formal Scholastic qualification: unqualified (`simpliciter`) vs. in a respect (`secundumQuid r`). -/
  structure QualifiedPred (α : Type) (Respect : Type) where
    simpliciter  : α → Prop
    secundumQuid : Respect → α → Prop

  /-- Epistemic vs. ontological self-evidence (`ST I, q. 2, a. 1`). -/
  structure PerSeNotumStatus where
    secundumSe : Prop
    quoadNos   : Prop
  ```
  Plus `PerSe` vs. `PerAccidens`, `IdemRe` vs. `DifferensRatione`, `QuodIntelligitur` vs. `QuoIntelligitur`, and `Analogia`.
- **`Modality.lean`:** Separates `NecessariumAbsolute`, `NecessariumExSuppositione`, and `Conveniens` (*fittingness*, crucial in `III qq. 1, 27–59`).
- **`Metaphysics.lean` & `Trinity.lean`:** `Ousia`/`EssentiaDivina` vs. `RelatioSubsistens`, `GradusEntis`, substance vs. accident with *aptitude for a subject* (NOT mandatory actual inherence—preventing a false clash between `I` and `III q. 77`).
- **`ActionLaw.lean`:** `Beatitudo`, `ActusHumanus` moral specification (`obiectum`, `finis`, `circumstantiae`), `Habitus` & `Virtus`, `LexAeterna` / `LexNaturalis` / `LexHumana`, `Ius`, `Gratia`.
- **`Sacraments.lean`:** `CausaInstrumentalis`, `SacramentumTantum` / `ResEtSacramentum` / `ResTantum`, indelible `Character`, `Transsubstantiatio`.
- **`PhysicalCosmology.lean`:** Modular typeclass isolating 13th-century Aristotelian/Ptolemaic physical hypotheses (`IP-PHYS-*`: celestial spheres, four-element physics, spontaneous generation, delayed hominization). Downstream audit theorems quantify over `[PhysicalCosmology]` *only* where required, proving which core theorems are physics-invariant!

### 3.2 Orthogonal Product-State `Ω₀` (`FormalSumma/Models/CanonicalUniverse.lean`)

Learning from CCC's flat 22-constructor `CanonicalSoulStage` enum (which caused `bishop_demotion_anomaly`, `deacon_mortal_sin_noop_anomaly`, and `.beatificVision` drift), `FormalSumma` builds `Ω₀` **upfront in Phase 2** with orthogonal product records:

```lean
/-- Metaphysical grade accommodating Eucharistic accidents sustained sine subiecto (`ST III, q. 77`). -/
inductive GradusEntis where
  | actusPurusDeus
  | substantiaSeparataAngelus
  | substantiaCompositaRationalis
  | substantiaCorporeaBruta
  | accidensInhaerens
  | speciesSacramentalisSineSubiecto
  deriving DecidableEq, Repr

/-- Orthogonal rational-creature state preventing enum cross-product anomalies. -/
structure RationalAgentState where
  personId       : CanonicalPersonId
  statusViae     : StatusViae             -- .inVia | .comprehensorBeatus | .damnatus | .animaSeparataBeata
  characters     : SacramentalCharacters  -- { baptism : Bool, confirmation : Bool, orders : Option OrdersDegree }
  graceAndHabits : HabitLedger            -- sanctifyingGrace, charity, infusedVirtues, acquiredHabits
  ecclesialBonds : BondLedger             -- matrimony, vows, jurisdiction
```

Identity-preserving transition operators (`stepActus`, `stepGratia`, `stepSacramentum`, `stepMors`) update only the relevant record fields, proving `(step* s x).personId = s.personId` by `rfl`.

### 3.3 Architectural Note: Closed `EntitasUniversi` vs. Open Sigma-Fibered Sub-Universes & Kripke Modality

In v1, `EntitasUniversi` in `FormalSumma/Models/CanonicalUniverse.lean` is a closed finite inductive spanning all six `GradusEntis` grades (including non-sacramental natural/moral constructors `corpusNaturaleLapideum`, `animalIrrationaleBrutum`, and `habitusQualitasInhaerens` alongside `homo` states and Eucharistic `panisSubstantia` / `speciesEucharisticaSineSubiecto`). Two clean v2 extensions are documented for future cross-corpus integration:

1. **Sigma-Fibered / Open Typeclass Universe (`Σ g : GradusEntis, FibraEntis g` or `[UniversusThomisticus U]`):** Replacing the closed `EntitasUniversi` sum with a grade-indexed fiber family or open projection typeclass allows individual treatises (e.g., *De Homine*, *De Iustitia*, *De Incarnatione*) to introduce local natural kinds, artifacts, or Christological states without adding global match arms or reusing sibling constructors across treatises.
2. **Intensional Kripke World-Indexed Modality (`(W → Prop) → (W → Prop)`):** Because Lean's `propext` collapses extensional propositions to two truth values (`True`/`False`), monotone `Prop → Prop` operators in `OrdoModalis` admit at most three distinct extensional tiers (`False < id < True`). Indexing modal propositions over possible creation/salvation-history worlds `W` (`statusInnocens`, `statusLapsus`, `ordoNaturaePurae`) separates `necessariumAbsolute`, `necessariumExSuppositione`, `conveniens`, and unrealized counterfactual `possibile` intensionally across all four tiers simultaneously.

---

## 4. Many-to-Many *Disputatio* Schema (`schemas/summa_corpus.schema.json`)

Aquinas does **not** maintain a 1-to-1 bijection between `Objections` and `Replies`. Our corpus scan across the proposed Phase-2 pilots verified all four real-world patterns:

| Pattern | Verified Example | Schema Encoding (`ResolutionNode`) |
| :--- | :--- | :--- |
| **Zero separate `Ad N` blocks** | `ST I, q. 1, a. 4` (`2` objections, `0` standalone replies; *"Et per hoc patet responsio ad obiecta"*) | `respondeo.directly_resolves_targets: ["OBJ_1", "OBJ_2"]` |
| **Merged reply covering multiple objections** | `ST II-II, q. 58, a. 6` (*"Unde patet responsio ad primum et secundum"*); also `II-II q. 57 a. 3`, `q. 58 a. 2, 11`, `III q. 75 a. 5` | `targets: ["OBJ_1", "OBJ_2"]` |
| **Conceded objection (`secundum quid`)** | `ST I-II, q. 94, a. 1` (`obj3`: *"Et hoc concedimus"* — natural law held *habitualiter*) | `disposition: "CONCEDED_SECUNDUM_QUID"` |
| **Formal reply qualifying the `Sed contra`** | `ST I-II, q. 94, a. 1` (`3` objections, `4` replies; *"Ad id vero quod in contrarium obiicitur..."*) | `targets: ["SC_1"]`, `disposition: "QUALIFIED_SED_CONTRA"` |

Known upstream HTML normalization targets (to be handled deterministically in Phase 0 `scripts/acquire_and_align_summa.py`):
- Unclosed `<tr>` / `<td>` tags in `Geremia/AquinasOperaOmnia` HTML tables (parse via resilient DOM parser such as `lxml` / `html5lib` + row-count checks, never naive regex).
- Missing leading `"A"` / anchor quirk observed in `FP001.html` q. 1 a. 8 (`d secundum dicendum` vs. `"Reply to Objection 2"`), reconciled against Corpus Thomisticum / Leonine Latin witness.

---

## 5. Planned Repository Layout & CCC Citation Bridge

```text
Summa-lean-compilation/
  AGENTS.md / CHARTER.md / ARCHITECTURE.md / EXECUTION_PLAN.md / REPRODUCE.md / README.md
  STATE.json / TOKEN_LEDGER.json / LICENSE / .gitignore
  lakefile.lean / lake-manifest.json / lean-toolchain  (created in Phase 0, packages: [])
  FormalSumma.lean
  FormalSumma/
    Kernel/            -- Lexicon, Distinctions, Modality, Metaphysics, Trinity, ActionLaw,
                       -- Sacraments, PhysicalCosmology
    Structure/         -- All 3,125 Article nodes, citation DAG, authority index, registers
    BlindA/ & BlindB/  -- Tier-1 signature-first isolated specs (zero tactics)
    Adjudicated/       -- Locked canonical theories, Respondeo -> Thesis & Ad 1..k proofs
    ImplicitPremises/  -- IP-<NNN> (Scholastic/Aristotelian/Patristic) & IP-PHYS-<NNN>
    Models/
      CanonicalUniverse.lean  -- Upfront orthogonal Ω₀ (Phase 2)
      PrimaPars/ PrimaSecundae/ SecundaSecundae/ TertiaPars/ [Supplementum/]
      Spine/                  -- TractatusCoherence.lean shards (<= 8 clusters/shard)
    Mutants/           -- Counterfeit-satisfiable OBJ-* & MUT-* refutations
    GlobalCoherence.lean
  schemas/summa_corpus.schema.json
  data/
    provenance.lock.json           -- SHA-256 lockfile for Latin/English sources + CCC@b373d6c
    lexicon/thomistic_lexicon.json -- Latin-to-Lean concept bijection & English glosses
    graph/                         -- structural_index.json, ccc_to_summa_citations.json, divergences.jsonl
    telemetry/token_events.jsonl   -- Append-only token event log
  scripts/
    bootstrap_wsl_homelab.sh       -- Idempotent WSL2 Ubuntu 24.04 environment setup
    acquire_and_align_summa.py     -- Phase 0 ingestion & bilingual alignment
    build_summa_graph.py           -- Phase 1 citation DAG, PageRank, QuestionBlock partition, CCC link
    slice_context.py               -- Compact < 10 KB context packet slicer (+ token logger)
    token_tracker.py               -- Zero-LLM token ledger, credit calibration & p50/p90 forecaster
    z3_preflight.py                -- Optional SMT satisfiability pre-flight for counterfeit mutants
    verify_gate.py                 -- Phase 0..4 AST, lexicon, disputatio, Ω₀ & hygiene gatekeeper
  docs/AGENT_TOPOLOGY_AND_WORKFLOW.md
  .agents/skills/summa-phase-gatekeeper/SKILL.md
```

### Data-Level Citation Bridge to `CCC-lean-compilation`
- `Summa-lean-compilation` keeps `packages: []` in `lakefile.lean` (zero Lean cross-repo coupling).
- During Phase 1, `scripts/build_summa_graph.py` optionally fetches/pins `VoraciousVole/CCC-lean-compilation@b373d6c` (`data/graph/structural_index.json`) and emits `data/graph/ccc_to_summa_citations.json`, mapping CCC's *Summa* footnotes to verified `st_id` nodes. A formal Lean bridge repository is deferred until after `Summa` reaches `PHASE_4_VERIFIED`.
