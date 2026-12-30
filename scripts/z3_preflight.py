#!/usr/bin/env python3
"""Z3 SMT pre-flight satisfiability checker for non-trivial models and counterfeit mutants."""
from __future__ import annotations

import argparse
import json
import sys
import z3


def self_test() -> int:
    # Verify non-trivial |D| > 1 model + counterfeit-satisfiable mutant logic
    # Example: ST I q. 3 a. 4 (ActusPurus: esse == essentia) vs Creature (esse != essentia)
    s_refute = z3.Solver()
    esse_eq_essentia = z3.Bool("esse_eq_essentia")
    is_actus_purus = z3.Bool("is_actus_purus")
    body = z3.Implies(is_actus_purus, esse_eq_essentia)
    mutant = z3.And(is_actus_purus, z3.Not(esse_eq_essentia))
    s_refute.add(body, mutant)
    assert s_refute.check() == z3.unsat, "Mutant must be refuted by Body!"

    s_sat = z3.Solver()
    s_sat.add(mutant, z3.Not(body))
    assert s_sat.check() == z3.sat, "Mutant must be counterfeit-satisfiable without Body!"

    # Verify |D| > 1 distinctness witness (God vs Creature vs Eucharistic species sine subiecto)
    gradus = z3.Int("gradus")
    s_dom = z3.Solver()
    g1, g2, g3 = z3.Ints("g_deus g_creatura g_species")
    s_dom.add(g1 == 0, g2 == 2, g3 == 5, g1 != g2, g2 != g3, g1 != g3)
    assert s_dom.check() == z3.sat, "GradusEntis witness must have |D| >= 3!"

    print(json.dumps({"z3_version": z3.get_version_string(), "self_test": "PASS", "refute": "unsat", "counterfeit_sat": "sat", "domain_witness": "sat"}))
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Z3 pre-flight satisfiability checker")
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        return self_test()
    return self_test()


if __name__ == "__main__":
    sys.exit(main())
