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
import FormalSumma.Models.CanonicalUniverse
import FormalSumma.ImplicitPremises.I_Q01_Q03
import FormalSumma.Adjudicated.PrimaPars.I_Q01_Q03
import FormalSumma.Models.PrimaPars.I_Q01_Q03Model
import FormalSumma.Mutants.PrimaPars.I_Q01_Q03Mutants
import FormalSumma.ImplicitPremises.I_Q04_Q08_DeDeoUno
import FormalSumma.Adjudicated.PrimaPars.I_Q04_Q08_DeDeoUno
import FormalSumma.Models.PrimaPars.I_Q04_Q08_DeDeoUnoModel
import FormalSumma.Mutants.PrimaPars.I_Q04_Q08_DeDeoUnoMutants
import FormalSumma.ImplicitPremises.I_Q09_Q12_DeDeoUno
import FormalSumma.Adjudicated.PrimaPars.I_Q09_Q12_DeDeoUno
import FormalSumma.Models.PrimaPars.I_Q09_Q12_DeDeoUnoModel
import FormalSumma.Mutants.PrimaPars.I_Q09_Q12_DeDeoUnoMutants
import FormalSumma.ImplicitPremises.I_Q13_Q14_DeDeoUno
import FormalSumma.Adjudicated.PrimaPars.I_Q13_Q14_DeDeoUno
import FormalSumma.Models.PrimaPars.I_Q13_Q14_DeDeoUnoModel
import FormalSumma.Mutants.PrimaPars.I_Q13_Q14_DeDeoUnoMutants
import FormalSumma.ImplicitPremises.I_Q15_Q18_DeDeoUno
import FormalSumma.Adjudicated.PrimaPars.I_Q15_Q18_DeDeoUno
import FormalSumma.Models.PrimaPars.I_Q15_Q18_DeDeoUnoModel
import FormalSumma.Mutants.PrimaPars.I_Q15_Q18_DeDeoUnoMutants
import FormalSumma.ImplicitPremises.I_Q19_Q22_DeDeoUno
import FormalSumma.Adjudicated.PrimaPars.I_Q19_Q22_DeDeoUno
import FormalSumma.Models.PrimaPars.I_Q19_Q22_DeDeoUnoModel
import FormalSumma.Mutants.PrimaPars.I_Q19_Q22_DeDeoUnoMutants
import FormalSumma.ImplicitPremises.I_Q23_Q26_DeDeoUno
import FormalSumma.Adjudicated.PrimaPars.I_Q23_Q26_DeDeoUno
import FormalSumma.Models.PrimaPars.I_Q23_Q26_DeDeoUnoModel
import FormalSumma.Mutants.PrimaPars.I_Q23_Q26_DeDeoUnoMutants
import FormalSumma.ImplicitPremises.I_Q27_Q31_DeDeoTrino
import FormalSumma.Adjudicated.PrimaPars.I_Q27_Q31_DeDeoTrino
import FormalSumma.Models.PrimaPars.I_Q27_Q31_DeDeoTrinoModel
import FormalSumma.Mutants.PrimaPars.I_Q27_Q31_DeDeoTrinoMutants
import FormalSumma.ImplicitPremises.I_Q32_Q36_DeDeoTrino
import FormalSumma.Adjudicated.PrimaPars.I_Q32_Q36_DeDeoTrino
import FormalSumma.Models.PrimaPars.I_Q32_Q36_DeDeoTrinoModel
import FormalSumma.Mutants.PrimaPars.I_Q32_Q36_DeDeoTrinoMutants
import FormalSumma.ImplicitPremises.I_Q37_Q41_DeDeoTrino
import FormalSumma.Adjudicated.PrimaPars.I_Q37_Q41_DeDeoTrino
import FormalSumma.Models.PrimaPars.I_Q37_Q41_DeDeoTrinoModel
import FormalSumma.Mutants.PrimaPars.I_Q37_Q41_DeDeoTrinoMutants
import FormalSumma.ImplicitPremises.I_Q42_Q43_DeDeoTrino
import FormalSumma.Adjudicated.PrimaPars.I_Q42_Q43_DeDeoTrino
import FormalSumma.Models.PrimaPars.I_Q42_Q43_DeDeoTrinoModel
import FormalSumma.Mutants.PrimaPars.I_Q42_Q43_DeDeoTrinoMutants
import FormalSumma.ImplicitPremises.I_Q44_Q48_DeCreatio
import FormalSumma.Adjudicated.PrimaPars.I_Q44_Q48_DeCreatio
import FormalSumma.Models.PrimaPars.I_Q44_Q48_DeCreatioModel
import FormalSumma.Mutants.PrimaPars.I_Q44_Q48_DeCreatioMutants
import FormalSumma.ImplicitPremises.I_Q49_DeCreatio
import FormalSumma.Adjudicated.PrimaPars.I_Q49_DeCreatio
import FormalSumma.Models.PrimaPars.I_Q49_DeCreatioModel
import FormalSumma.Mutants.PrimaPars.I_Q49_DeCreatioMutants
import FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis
import FormalSumma.Adjudicated.PrimaPars.I_Q50_Q54_DeAngelis
import FormalSumma.Models.PrimaPars.I_Q50_Q54_DeAngelisModel
import FormalSumma.Mutants.PrimaPars.I_Q50_Q54_DeAngelisMutants
import FormalSumma.ImplicitPremises.I_Q55_Q59_DeAngelis
import FormalSumma.Adjudicated.PrimaPars.I_Q55_Q59_DeAngelis
import FormalSumma.Models.PrimaPars.I_Q55_Q59_DeAngelisModel
import FormalSumma.Mutants.PrimaPars.I_Q55_Q59_DeAngelisMutants
import FormalSumma.ImplicitPremises.I_Q60_Q63_DeAngelis
import FormalSumma.Adjudicated.PrimaPars.I_Q60_Q63_DeAngelis
import FormalSumma.Models.PrimaPars.I_Q60_Q63_DeAngelisModel
import FormalSumma.Mutants.PrimaPars.I_Q60_Q63_DeAngelisMutants
import FormalSumma.ImplicitPremises.I_Q64_DeAngelis
import FormalSumma.Adjudicated.PrimaPars.I_Q64_DeAngelis
import FormalSumma.Models.PrimaPars.I_Q64_DeAngelisModel
import FormalSumma.Mutants.PrimaPars.I_Q64_DeAngelisMutants
import FormalSumma.Structure.Tier3.PrimaPars.I_Q65_Q69_Hexaemeron
import FormalSumma.Structure.Tier3.PrimaPars.I_Q70_Q74_Hexaemeron
import FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine
import FormalSumma.Adjudicated.PrimaPars.I_Q75_Q78_DeHomine
import FormalSumma.Models.PrimaPars.I_Q75_Q78_DeHomineModel
import FormalSumma.Mutants.PrimaPars.I_Q75_Q78_DeHomineMutants
import FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine
import FormalSumma.Adjudicated.PrimaPars.I_Q79_Q83_DeHomine
import FormalSumma.Models.PrimaPars.I_Q79_Q83_DeHomineModel
import FormalSumma.Mutants.PrimaPars.I_Q79_Q83_DeHomineMutants
import FormalSumma.ImplicitPremises.I_Q84_Q88_DeHomine
import FormalSumma.Adjudicated.PrimaPars.I_Q84_Q88_DeHomine
import FormalSumma.Models.PrimaPars.I_Q84_Q88_DeHomineModel
import FormalSumma.Mutants.PrimaPars.I_Q84_Q88_DeHomineMutants
import FormalSumma.ImplicitPremises.I_Q89_Q92_DeHomine
import FormalSumma.Adjudicated.PrimaPars.I_Q89_Q92_DeHomine
import FormalSumma.Models.PrimaPars.I_Q89_Q92_DeHomineModel
import FormalSumma.Mutants.PrimaPars.I_Q89_Q92_DeHomineMutants
import FormalSumma.ImplicitPremises.I_Q93_Q97_DeHomine
import FormalSumma.Adjudicated.PrimaPars.I_Q93_Q97_DeHomine
import FormalSumma.Models.PrimaPars.I_Q93_Q97_DeHomineModel
import FormalSumma.Mutants.PrimaPars.I_Q93_Q97_DeHomineMutants
import FormalSumma.ImplicitPremises.I_Q98_Q102_DeHomine
import FormalSumma.Adjudicated.PrimaPars.I_Q98_Q102_DeHomine
import FormalSumma.Models.PrimaPars.I_Q98_Q102_DeHomineModel
import FormalSumma.Mutants.PrimaPars.I_Q98_Q102_DeHomineMutants
import FormalSumma.ImplicitPremises.I_Q103_Q106_DeGubernatione
import FormalSumma.Adjudicated.PrimaPars.I_Q103_Q106_DeGubernatione
import FormalSumma.Models.PrimaPars.I_Q103_Q106_DeGubernationeModel
import FormalSumma.Mutants.PrimaPars.I_Q103_Q106_DeGubernationeMutants
import FormalSumma.ImplicitPremises.I_Q107_Q111_DeGubernatione
import FormalSumma.Adjudicated.PrimaPars.I_Q107_Q111_DeGubernatione
import FormalSumma.Models.PrimaPars.I_Q107_Q111_DeGubernationeModel
import FormalSumma.Mutants.PrimaPars.I_Q107_Q111_DeGubernationeMutants
import FormalSumma.ImplicitPremises.I_Q112_Q116_DeGubernatione
import FormalSumma.Adjudicated.PrimaPars.I_Q112_Q116_DeGubernatione
import FormalSumma.Models.PrimaPars.I_Q112_Q116_DeGubernationeModel
import FormalSumma.Mutants.PrimaPars.I_Q112_Q116_DeGubernationeMutants
import FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione
import FormalSumma.Adjudicated.PrimaPars.I_Q117_Q119_DeGubernatione
import FormalSumma.Models.PrimaPars.I_Q117_Q119_DeGubernationeModel
import FormalSumma.Mutants.PrimaPars.I_Q117_Q119_DeGubernationeMutants
import FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q90_Q91_Q94
import FormalSumma.Models.PrimaSecundae.I_II_Q90_Q91_Q94Model
import FormalSumma.Mutants.PrimaSecundae.I_II_Q90_Q91_Q94Mutants
import FormalSumma.ImplicitPremises.II_II_Q57_Q58
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q57_Q58
import FormalSumma.Models.SecundaSecundae.II_II_Q57_Q58Model
import FormalSumma.Mutants.SecundaSecundae.II_II_Q57_Q58Mutants
import FormalSumma.ImplicitPremises.III_Q75_Q77
import FormalSumma.Adjudicated.TertiaPars.III_Q75_Q77
import FormalSumma.Models.TertiaPars.III_Q75_Q77Model
import FormalSumma.Mutants.TertiaPars.III_Q75_Q77Mutants
import FormalSumma.Models.Spine.PrimaPars.I_T01_SacraDoctrina_Shard1
import FormalSumma.Models.Spine.PrimaPars.I_T02_DeDeoUno_Shard1
import FormalSumma.Models.Spine.PrimaPars.I_T03_DeDeoTrino_Shard1
import FormalSumma.Models.Spine.PrimaPars.I_T04_DeCreatio_Shard1
import FormalSumma.Models.Spine.PrimaPars.I_T05_DeAngelis_Shard1
import FormalSumma.Models.Spine.PrimaPars.I_T07_DeHomine_Shard1
import FormalSumma.Models.Spine.PrimaPars.I_T08_DeGubernatione_Shard1
import FormalSumma.Models.Spine.PrimaParsCoherence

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
