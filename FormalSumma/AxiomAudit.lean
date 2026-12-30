import Lean
import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.Structure.CorpusIndex
import FormalSumma.ImplicitPremises.I_Q01_Q03
import FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94
import FormalSumma.ImplicitPremises.II_II_Q57_Q58
import FormalSumma.ImplicitPremises.III_Q75_Q77
import FormalSumma.Adjudicated.PrimaPars.I_Q01_Q03
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q90_Q91_Q94
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q57_Q58
import FormalSumma.Adjudicated.TertiaPars.III_Q75_Q77
import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.PrimaPars.I_Q01_Q03Model
import FormalSumma.Models.PrimaSecundae.I_II_Q90_Q91_Q94Model
import FormalSumma.Models.SecundaSecundae.II_II_Q57_Q58Model
import FormalSumma.Models.TertiaPars.III_Q75_Q77Model
import FormalSumma.Mutants.PrimaPars.I_Q01_Q03Mutants
import FormalSumma.Mutants.PrimaSecundae.I_II_Q90_Q91_Q94Mutants
import FormalSumma.Mutants.SecundaSecundae.II_II_Q57_Q58Mutants
import FormalSumma.Mutants.TertiaPars.III_Q75_Q77Mutants

/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ens"]
@english_summary "Live Lean.collectAxioms compile-time metaprogram verifying zero sorryAx, zero Lean.ofReduceBool, and zero custom doctrinal axioms across all FormalSumma declarations."
-/
namespace FormalSumma.AxiomAudit

open Lean Elab Command

def allowedAxioms : List Name :=
  [``propext, ``Quot.sound, ``Classical.choice]

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mut checked : Nat := 0
  let mut offenders : List (Name × List Name) := []
  for (modIdx, modData) in env.header.moduleData.mapIdx (fun i d => (i, d)) do
    let modName := env.header.moduleNames[modIdx]!
    if modName.toString.startsWith "FormalSumma." && modName != `FormalSumma.AxiomAudit then
      for cn in modData.constNames do
        let axs ← Lean.collectAxioms cn
        let bad := axs.toList.filter (fun ax => !allowedAxioms.contains ax)
        checked := checked + 1
        if bad.length > 0 then
          offenders := (cn, bad) :: offenders
  if offenders.length > 0 then
    let sample := offenders.take 10 |>.map (fun (cn, axs) => s!"  {cn}: {axs}")
    throwError "AXIOM AUDIT FAILED ({offenders.length} offending declaration(s) out of {checked} checked):\n{"\n".intercalate sample}"
  else
    logInfo m!"[AXIOM AUDIT PASS] Checked {checked} FormalSumma declarations; all axioms subset of {allowedAxioms}."

end FormalSumma.AxiomAudit
