import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.TertiaPars.III_Q84_Q87_DePaenitentiaModel
import FormalSumma.Models.TertiaPars.III_Q88_Q90_DePaenitentiaModel

/-!
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["GradusEntis", "ActusPurus", "Substantia"]
@english_summary "Treatise spine shard III_T06_DePaenitentia_Shard1 jointly certifying simultaneous Ω₀ unification across 2 QuestionBlocks."
-/
namespace FormalSumma.Models.Spine.TertiaPars.III_T06_DePaenitentia_Shard1
open FormalSumma.Models

def shardUniverse : CanonicalThomisticUniverse := Ω₀
theorem shardUniverse_eq_omega0 : shardUniverse = Ω₀ := rfl

theorem III_T06_DePaenitentia_Shard1_joint_coherence :
    FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody FormalSumma.Models.III_Q84_Q87_DePaenitentiaModel.witnessState ∧
    FormalSumma.Adjudicated.III_Q88_Q90_DePaenitentia.RespondeoBody FormalSumma.Models.III_Q88_Q90_DePaenitentiaModel.witnessState :=
  ⟨FormalSumma.Models.III_Q84_Q87_DePaenitentiaModel.witness_satisfies_body, FormalSumma.Models.III_Q88_Q90_DePaenitentiaModel.witness_satisfies_body⟩

end FormalSumma.Models.Spine.TertiaPars.III_T06_DePaenitentia_Shard1
