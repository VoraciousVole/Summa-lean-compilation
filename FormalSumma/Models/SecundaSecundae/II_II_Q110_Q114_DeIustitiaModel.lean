import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Veritas", "Mendacium", "Intentio", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "Amicitia", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "MediumRationis"]
@english_summary "Constructive Ω₀ semantic model witness for ST II-II qq. 110-114 (De Iustitia: lying, dissimulation, hypocrisy, boasting, irony, and friendliness/affability), grounding witnessState in CanonicalThomisticUniverse Ω₀, petrusViator, paulusViator, and omega0Ontologia and proving RespondeoBody witnessState."
-/
namespace FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia
open FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

/-- Canonical Thomistic universe `Ω₀` instantiating the model domain. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of `witnessUniverse` (`|D| > 1`): `petrusViator` and `paulusViator` are distinct
rational agents in `witnessUniverse.agents`, and `omega0Ontologia` separates distinct ontological
grades (`deusActusPurus ≠ panisSubstantia`).
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, rfl, ?_⟩
  · decide
  · simp [omega0Ontologia]

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis"]
@english_summary "Constructive II_II_Q110_Q114_DeIustitiaState grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState :
    FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.II_II_Q110_Q114_DeIustitiaState :=
  { canonicalWitness with
    lexOrdinationisSocialis := {
      estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := witnessUniverse.agents.length > 1
      aCuraCommunitatis    := petrusViator ∈ witnessUniverse.agents
      promulgatio          := paulusViator ∈ witnessUniverse.agents
      praecipit            := fun x => x = .affabilitasSocialis
    }
    mendaciumSemperVeritatiOpponitur          := petrusViator.personId ≠ paulusViator.personId
    ratioMendaciiExFalsitateFormaliSumitur    := petrusViator.graceAndHabits.synderesis = true
    mendaciumNonOpponiturVeritati             := petrusViator = paulusViator
    omneMendaciumEstPeccatum                  := petrusViator ∈ witnessUniverse.agents
    finisBonusExcusatMendaciumAPeccato        := paulusViator.graceAndHabits.acquiredJustice = true
    licetMentiriAdLiberandumAPericulo         := petrusViator = paulusViator
    licetVeritatemOccultarePrudenter          := petrusViator.graceAndHabits.synderesis = true
    omneMendaciumEstPeccatumMortale           := petrusViator.personId = paulusViator.personId
    omnisSimulatioEstPeccatum                 := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
    omnisSimulatioEstHypocrisis               := petrusViator = paulusViator
    affabilitasEstSpecialisVirtus             := petrusViator.graceAndHabits.acquiredJustice = true
    affabilitasOrdinatConvictumHumanum        := witnessUniverse.agents.length > 1
    affabilitasNonEstSpecialisVirtus          := paulusViator.graceAndHabits.acquiredJustice = true
    affabilitasEstParsPotentialisIustitiae    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    affabilitasRedditDebitumHonestatis        := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
    affabilitasRedditDebitumLegaleStrictum    := paulusViator.characters.confirmation = true }

/--
@provenance st_id="II-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas"]
@english_summary "Proof that the Ω₀-grounded witnessState satisfies the full adjudicated RespondeoBody across ST II-II qq. 110-114."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_1101_holds, defaultIP_1102_holds, defaultIP_1103_holds,
           defaultIP_1104_holds, defaultIP_1105_holds⟩, ?_⟩
  simp [body_q110, body_q111, body_q112, body_q113, body_q114, body_disputatio,
        witnessState, canonicalWitness, estLexVera,
        witnessUniverse, Ω₀, petrusViator, paulusViator, omega0Ontologia,
        disputatio_q110_a1, disputatio_q110_a2, disputatio_q110_a3, disputatio_q110_a4,
        disputatio_q111_a1, disputatio_q111_a2, disputatio_q111_a3, disputatio_q111_a4,
        disputatio_q112_a1, disputatio_q112_a2,
        disputatio_q113_a1, disputatio_q113_a2,
        disputatio_q114_a1, disputatio_q114_a2,
        id_II_II_q110_a1, id_II_II_q110_a2, id_II_II_q110_a3, id_II_II_q110_a4,
        id_II_II_q111_a1, id_II_II_q111_a2, id_II_II_q111_a3, id_II_II_q111_a4,
        id_II_II_q112_a1, id_II_II_q112_a2,
        id_II_II_q113_a1, id_II_II_q113_a2,
        id_II_II_q114_a1, id_II_II_q114_a2,
        ratio_PerAccidensExScandaloVelFine, ratio_ExDefectuSanctitatisEtFine]

end FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel
