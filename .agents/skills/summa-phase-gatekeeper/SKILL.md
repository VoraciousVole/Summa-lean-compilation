---
name: summa-phase-gatekeeper
description: Run objective exit-gate checks for Phases 0-4 of the Summa Theologiae Formal Coherence Audit, enforcing zero sorry/custom axioms, pure-Latin Kernel identifiers with English docstrings, many-to-many disputatio coverage, counterfeit-satisfiable mutants, orthogonal Ω₀ unification, token telemetry tracking, and the mandatory Gate 2 Cost-Review Hard Stop.
---
# Summa Phase Gatekeeper Skill

Use this skill at the end of every wave and every phase (`0`, `1`, `2`, `3`, `4`) before advancing `STATE.json` or reporting phase completion.

## Procedure

1. **Verify Native Linux / WSL2 Filesystem (When Running on Windows Homelab):**
   - Confirm `pwd` is on native WSL2 `ext4` (e.g., `/home/<user>/Summa-lean-compilation`), **NOT** under `/mnt/c/`.

2. **Run Serialized Build, Gate Verification & Token Ledger Update** (never concurrently with leaf workers):
   ```bash
   python3 scripts/verify_gate.py --phase <N>
   python3 scripts/token_tracker.py --report
   ```

3. **Enforce Core Phase Checks:**
   - **Zero Theater:** `0` `sorry`, `0` `admit`, `0` custom `axiom`/`constant`/`opaque` across `FormalSumma/`; live `Lean.collectAxioms` clean.
   - **Bilingual Precision:** Pure Thomistic Latin technical identifiers in `FormalSumma/Kernel/` locked to `data/lexicon/thomistic_lexicon.json`; mandatory `@provenance`, `@latin_terms`, and `@english_summary` docstrings.
   - **Many-to-Many *Disputatio*:** Every `ObjectionNode` and qualified `SedContraNode` is accounted for by either a `ResolutionNode` (`targets` may be multi-target) or `respondeo.directly_resolves_targets`.
   - **Epistemic Isolation:** Zero cross-imports between `BlindA/`, `BlindB/`, and `Adjudicated/`.
   - **Orthogonal `Ω₀` & Counterfeit-Satisfiable Mutants (Phases 2–4):** `CanonicalUniverse.lean` uses orthogonal product-record state + `GradusEntis`; every `OBJ-*` / `MUT-*` mutant proves both canonical refutation and `∃ M_counter, Mutant M_counter ∧ ¬ Body M_counter`.
   - **Physics Isolation:** 13th-century Aristotelian/Ptolemaic physical hypotheses stay inside `IP-PHYS-*` / `PhysicalCosmology`.

4. **Mandatory Gate 2 Hard Stop (DO NOT Bypass):**
   - When `--phase 2` exits `0`, update `STATE.json` (`PHASE_2_VERIFIED`), commit `chore(gate): verify phase 2`, print the empirical `python3 scripts/token_tracker.py --report` p50/p90 full-*Summa* completion cost forecasts (`Authentic ST` vs. `Authentic ST + Supplementum`), and **STOP immediately** until the user explicitly approves Phase 3 scaling and `Supplementum` scope.

5. **Record Checkpoint:**
   Once `--phase <N>` exits `0`, update `STATE.json` and `TOKEN_LEDGER.json`, then commit atomically:
   ```bash
   git add -A
   git commit -m "chore(gate): verify phase <N>"
   ```
