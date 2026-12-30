import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.PrimaSecundae.I_II_Q71_Q73_DeVitiisEtPeccatisModel
import FormalSumma.Models.PrimaSecundae.I_II_Q74_Q77_DeVitiisEtPeccatisModel
import FormalSumma.Models.PrimaSecundae.I_II_Q78_Q82_DeVitiisEtPeccatisModel
import FormalSumma.Models.PrimaSecundae.I_II_Q83_Q87_DeVitiisEtPeccatisModel
import FormalSumma.Models.PrimaSecundae.I_II_Q88_Q89_DeVitiisEtPeccatisModel

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "ActusPurus", "Substantia"]
@english_summary "Treatise spine shard I_II_T05_DeVitiisEtPeccatis_Shard1 jointly certifying simultaneous Ω₀ unification across 5 QuestionBlocks."
-/
namespace FormalSumma.Models.Spine.PrimaSecundae.I_II_T05_DeVitiisEtPeccatis_Shard1
open FormalSumma.Models

def shardUniverse : CanonicalThomisticUniverse := Ω₀
theorem shardUniverse_eq_omega0 : shardUniverse = Ω₀ := rfl

theorem I_II_T05_DeVitiisEtPeccatis_Shard1_joint_coherence :
    FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis.RespondeoBody FormalSumma.Models.I_II_Q71_Q73_DeVitiisEtPeccatisModel.witnessState ∧
    FormalSumma.Adjudicated.I_II_Q74_Q77_DeVitiisEtPeccatis.RespondeoBody FormalSumma.Models.I_II_Q74_Q77_DeVitiisEtPeccatisModel.witnessState ∧
    FormalSumma.Adjudicated.I_II_Q78_Q82_DeVitiisEtPeccatis.RespondeoBody FormalSumma.Models.I_II_Q78_Q82_DeVitiisEtPeccatisModel.witnessState ∧
    FormalSumma.Adjudicated.I_II_Q83_Q87_DeVitiisEtPeccatis.RespondeoBody FormalSumma.Models.I_II_Q83_Q87_DeVitiisEtPeccatisModel.witnessState ∧
    FormalSumma.Adjudicated.I_II_Q88_Q89_DeVitiisEtPeccatis.RespondeoBody FormalSumma.Models.I_II_Q88_Q89_DeVitiisEtPeccatisModel.witnessState :=
  ⟨FormalSumma.Models.I_II_Q71_Q73_DeVitiisEtPeccatisModel.witness_satisfies_body, FormalSumma.Models.I_II_Q74_Q77_DeVitiisEtPeccatisModel.witness_satisfies_body, FormalSumma.Models.I_II_Q78_Q82_DeVitiisEtPeccatisModel.witness_satisfies_body, FormalSumma.Models.I_II_Q83_Q87_DeVitiisEtPeccatisModel.witness_satisfies_body, FormalSumma.Models.I_II_Q88_Q89_DeVitiisEtPeccatisModel.witness_satisfies_body⟩

end FormalSumma.Models.Spine.PrimaSecundae.I_II_T05_DeVitiisEtPeccatis_Shard1
