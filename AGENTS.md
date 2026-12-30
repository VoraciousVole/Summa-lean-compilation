---
description: Core formal verification, bilingual Latin/English rigor, disputatio resolution, epistemic isolation, token telemetry, and WSL2 concurrency laws for Summa-lean-compilation.
---
# Repository Governance & Multi-Agent Laws (`Summa-lean-compilation`)

Every orchestrator, formalizer, verifier, and gatekeeper operating in `Summa-lean-compilation` MUST obey these seven invariants:

## 1. Zero "Verification Theater" & Orthogonal Product-State `Ω₀` Law
- **Zero `sorry` / `admit`:** No verified module under `FormalSumma/` may contain `sorry` or `admit`.
- **Zero Custom Doctrinal `axiom`s:** Never declare theological, metaphysical, moral, or sacramental claims as Lean `axiom`, `constant`, or `opaque` declarations. Package doctrinal systems as `structure` or `class` definitions so inconsistent premises cannot silently compile.
- **Upfront Orthogonal Product-State `Ω₀` (Phase 2):** Build `FormalSumma/Models/CanonicalUniverse.lean` (`CanonicalThomisticUniverse`, `Ω₀`) *before* Phase 3 scaling. Decompose rational-creature state into orthogonal record fields (`personId × statusViae × sacramentalCharacters × habitAndGraceLedger × ecclesialBonds`) rather than a monolithic flat enum, and distinguish metaphysical grades via `GradusEntis` so Eucharistic accidents sustained *divinitus sine subiecto* (`ST III, q. 77, a. 1 ad 2`) coexist coherently with *Prima Pars* substance/accident ontology.
- **Non-Degenerate Model Witnesses (`|D| > 1`):** Every doctrinal `structure`/`class` must have an inhabited model witness in `FormalSumma/Models/` unifying with `Ω₀` by `rfl`, paired with explicit non-triviality/distinctness proofs (`@non_trivial_witness`) ruling out 1-element collapse.
- **Counterfeit-Satisfiable Mutants (Day 1):** Every mutant in `FormalSumma/Mutants/` (`OBJ-*` from Aquinas's own *Videtur quod* objections and `MUT-*` historical counter-positions) must prove **both**:
  1. **Canonical Refutation:** `∀ M, RespondeoBody M → ¬ Mutant M`
  2. **Counterfeit Satisfiability without `Body`:** `∃ M_counter, Mutant M_counter ∧ ¬ RespondeoBody M_counter`

## 2. Bilingual Pure-Latin Rigor & Mandatory English Interpretability
- **Pure Thomistic Latin Identifiers:** Canonical `FormalSumma/Kernel/` types, fields, and operators MUST use exact Thomistic Latin technical identifiers (`Ens`, `Esse`, `Essentia`, `Quidditas`, `Natura`, `Suppositum`, `Ratio`, `ActusPurus`, `ActusPrimus`, `ActusSecundus`, `MateriaPrima`, `MateriaSignata`, `Simpliciter`, `SecundumQuid`, `QuoadSe`, `QuoadNos`, `PerSe`, `PerAccidens`, `IdemRe`, `DifferensRatione`, `NecessariumAbsolute`, `NecessariumExSuppositione`, `Conveniens`, `ActusHumanus`, `ActusHominis`, `Ius`, `LexNaturalis`, `SacramentumTantum`, `ResEtSacramentum`, `ResTantum`), locked bijectively to `data/lexicon/thomistic_lexicon.json`.
- **Mandatory Provenance & Bilingual Docstrings:** Every Lean declaration translating *Summa* text MUST carry structured provenance, Latin concept tags, and an English interpretability summary:
  ```lean
  /-!
  @provenance st_id="<Part>.q<Q>.a<A>" locus="<prooemium|obj1..|sc1..|respondeo|ad1..>" authorship=<AUTHENTIC_ST|SUPPLEMENTUM_SENT_IV> register=<S1_METAPHYSICS|S2_TRINITARIAN|S3_ACTION_LAW_VIRTUE|S4_SACRAMENTAL|S5_EXEGETICAL_HISTORICAL>
  @latin_terms ["...", "..."]
  @english_summary "..."
  -/
  ```
- **Public-Domain Short-Quote Discipline:** Both the Leonine Latin (1888–1906) and English Dominican Province translation (1911–1925) are Public Domain. Short exact Latin phrases and English glosses are encouraged inside Lean docstrings for scholarly precision; keep bulk raw/normalized corpus dumps strictly inside `.gitignore`d `data/raw/` and `data/normalized/`.

## 3. Many-to-Many *Disputatio* Resolution & Implicit Premise Isolation (`IP-*` / `IP-PHYS-*`)
- **Never Assume 1-to-1 Objections ↔ Replies:** Model resolutions as a **many-to-many** relation over `ObjectionNode ∪ SedContraNode` so merged replies (e.g., `ST II-II, q. 58, a. 6`: *"Unde patet responsio ad primum et secundum"*), sweeping `Respondeo` resolutions with zero separate `Ad N` blocks (e.g., `ST I, q. 1, a. 4`: *"Et per hoc patet responsio ad obiecta"*), conceded objections (e.g., `ST I-II, q. 94, a. 1`: *"Et hoc concedimus"*), and formal replies qualifying the `Sed contra` (e.g., `ST I-II, q. 94, a. 1`: *"Ad id vero quod in contrarium obiicitur"*) are faithfully represented.
- **Explicit Implicit Premise Separation:** Never sneak unstated Scholastic, Aristotelian, or Patristic bridge assumptions into `FormalSumma/Adjudicated/` just to close a *Respondeo* or `Ad N` proof. Isolate every uncovered bridge premise in `FormalSumma/ImplicitPremises/` with an explicit premise ID (`IP-<NNN>`).
- **Modular 13th-Century Physics Isolation:** Isolate medieval Aristotelian/Ptolemaic physical hypotheses (celestial spheres, four-element physics, spontaneous generation, delayed hominization, etc.) as `IP-PHYS-<NNN>` behind the swappable `FormalSumma/Kernel/PhysicalCosmology.lean` typeclass so the audit measures both historical internal consistency *and* physics-invariance.

## 4. Epistemic Siloing & Token-Efficient Tiered Verification (`Workspace: inherit`)
All subagents share this filesystem. Respect strict directory read/write boundaries and pre-sliced context discipline:
- **Pre-Sliced Context Only:** Leaf workers MUST read compact context packets produced by `python3 scripts/slice_context.py --cluster <ID>` instead of dumping multi-megabyte raw HTML/JSON files into context.
- **Directory Ownership:**
  - `FormalSumma/Kernel/` — **Write:** Kernel Architect ONLY (between waves). **Read:** All agents.
  - `FormalSumma/BlindA/` — **Write:** Blind Specifier A ONLY. **FORBIDDEN READS:** `FormalSumma/BlindB/`, `FormalSumma/Adjudicated/`.
  - `FormalSumma/BlindB/` — **Write:** Blind Specifier B ONLY. **FORBIDDEN READS:** `FormalSumma/BlindA/`, `FormalSumma/Adjudicated/`.
  - `FormalSumma/Adjudicated/` & `FormalSumma/ImplicitPremises/` — **Write:** Adjudicator / Formalizer (freezes theorem signatures before tactic proofs).
  - `FormalSumma/Models/` & `FormalSumma/Mutants/` — **Write:** Separate Adversarial Verifier / Model Prover (never the same thread that formalized the cluster).
- **Verification Tiers:**
  - **Tier 1 (~30 load-bearing hubs):** Signature-first dual-blind (`BlindA/` and `BlindB/` write *only* `structure`/`Prop`/theorem signatures with zero proof tactics) → Adjudicated lock → single tactic-proof pass → `Ω₀` model + counterfeit-satisfiable `OBJ-*`/`MUT-*` mutants.
  - **Tier 2 (~100 standard `QuestionBlock`s):** Single Formalizer (`Adjudicated/` + `ImplicitPremises/`) paired with a **separate** Adversarial Verifier (`Models/` + counterfeit-satisfiable `Mutants/`). Zero self-grading.
  - **Tier 3 (`S5_EXEGETICAL_HISTORICAL`):** Typed structural & `Conveniens`/taxonomy integration in `FormalSumma/Structure/`; vacuous `True` theorems are prohibited.

## 5. `nproc`-Adaptive Concurrency, WSL2 Native `ext4` Rule & Serialized `lake build`
- **Dynamic Worker Cap:** Parallel leaf workers MUST ONLY typecheck isolated modules via `lake env lean <path/to/File.lean>` against precompiled `.olean` caches. Cap concurrent leaf Lean workers at `clamp(2, nproc - 2, 12)`.
- **Serialized `lake build`:** Only the **Kernel Architect** or **Checkpoint Gatekeeper** runs full `lake build`, strictly between waves.
- **WSL2 Native Filesystem Mandate:** On Windows Homelab + WSL2, the repository and `.lake/` cache MUST reside on native WSL2 `ext4` (`~/Summa-lean-compilation`), **NEVER** under `/mnt/c/` (NTFS drvfs drastically slows Lean `.olean` I/O and degrades file locking).

## 6. Zero-Overhead Token Telemetry (`TOKEN_LEDGER.json`) & Mandatory Gate 2 Hard Stop
- **Continuous Accounting:** Every wave and phase gate runs `python3 scripts/token_tracker.py` to log exact input packet sizes, output `.lean`/`.json` tokens, retry churn, and projected completion costs in `TOKEN_LEDGER.json` and `data/telemetry/token_events.jsonl`.
- **Mandatory Gate 2 Hard Pause:** Upon passing `verify_gate.py --phase 2` and reaching `PHASE_2_VERIFIED`, the orchestrator **MUST STOP** before launching any Phase 3 wave, present the calibrated p50/p90 full-*Summa* completion cost forecast from `token_tracker.py --report`, and await explicit user approval covering:
  1. Go/no-go approval for Phase 3 scaling (and any wave budget cap), and
  2. Whether Phase 3 formalizes only **Authentic *Summa*** (`2,669` articles) or also **Posthumous *Supplementum*** (`+456` articles, tagged `SUPPLEMENTUM_SENT_IV`).

## 7. Automated Gatekeeping & Disk-Backed State (`STATE.json`)
- No phase transition (`0 -> 1 -> 2 -> 3 -> 4`) is valid until `python3 scripts/verify_gate.py --phase <N>` exits with code `0`, `STATE.json` and `TOKEN_LEDGER.json` are updated, and an atomic Git commit (`chore(gate): verify phase <N>`) is recorded.
