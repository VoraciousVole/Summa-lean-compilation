import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q90_Q94_DeIustitia

/-!
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Iuramentum", "Laus", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "ActusHumanus", "GradusEntis", "ActusPurus", "MediumRationis", "Conveniens", "Virtus", "Vitium"]
@english_summary "Constructive canonical Ω₀ model witness for ST II-II qq. 90-94 (De Iustitia: adjuration, divine praise and song, superstition, undue worship of the true God, and idolatry), proving RespondeoBody satisfiability and domain non-triviality (|D| > 1) without axioms."
-/
namespace FormalSumma.Models.II_II_Q90_Q94_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.II_II_Q90_Q94_DeIustitia

/-- Canonical Thomistic product-state universe `Ω₀` instantiating the model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness theorem certifying `|D| > 1` in `witnessUniverse` (`Ω₀`):
`petrusViator` and `paulusViator` are distinct rational agents in `Ω₀.agents`,
and `omega0Ontologia` distinguishes `ActusPurus` from created substances.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · decide

/--
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Laus", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "GradusEntis"]
@english_summary "Constructive witness state for II_II_Q90_Q94_DeIustitiaState grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState : II_II_Q90_Q94_DeIustitiaState :=
  { canonicalWitness with
    gradusSoliDeoDebitus := omega0Ontologia.gradus .deusActusPurus
    adiuratioHominisPerDeprecationemLicita :=
      petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents ∧ petrusViator ≠ paulusViator
    adiuratioSubditiPerNecessitatemLicita :=
      petrusViator.ecclesialBonds.jurisdiction = true ∧ paulusViator.ecclesialBonds.jurisdiction = false
    latriaSoliDeoIncreatoEstIncommunicabilis :=
      ∀ e : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia e → omega0Ontologia.gradus e = .actusPurusDeus
    lausVocalisPropterUtilitatemLaudantium :=
      petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  }

/--
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Laus", "Superstitio", "CultusDivinus", "Idololatria"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies RespondeoBody for all 13 articles of ST II-II qq. 90-94."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  have hBase : RespondeoBody canonicalWitness := by
    refine ⟨⟨FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0901_holds,
             FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0902_holds,
             FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0903_holds,
             FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0904_holds,
             FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0905_holds⟩, ?_⟩
    simp [body_q90, body_q91, body_q92, body_q93, body_q94, body_disputatio,
          canonicalWitness, estLexVera,
          disputatio_q90_a1, disputatio_q90_a2, disputatio_q90_a3,
          disputatio_q91_a1, disputatio_q91_a2,
          disputatio_q92_a1, disputatio_q92_a2,
          disputatio_q93_a1, disputatio_q93_a2,
          disputatio_q94_a1, disputatio_q94_a2, disputatio_q94_a3, disputatio_q94_a4,
          id_II_II_q90_a1, id_II_II_q90_a2, id_II_II_q90_a3,
          id_II_II_q91_a1, id_II_II_q91_a2,
          id_II_II_q92_a1, id_II_II_q92_a2,
          id_II_II_q93_a1, id_II_II_q93_a2,
          id_II_II_q94_a1, id_II_II_q94_a2, id_II_II_q94_a3, id_II_II_q94_a4,
          ratio_RelataAdMoventem, ratio_ExQuantitateProportionis, ratio_ExPartePeccantis]
  rcases hBase with ⟨hIP, hQ90, hQ91, hQ92, hQ93, hQ94, hDisp⟩
  refine ⟨hIP, ?_, ?_, hQ92, hQ93, ?_, hDisp⟩
  · rcases hQ90 with ⟨⟨_, _, h3, h4, h5⟩, hQ90a2, hQ90a3⟩
    refine ⟨⟨?_, ?_, h3, h4, h5⟩, hQ90a2, hQ90a3⟩
    · refine ⟨?_, ?_, omega0_non_trivial_agents⟩ <;> simp [witnessUniverse, Ω₀]
    · exact ⟨rfl, rfl⟩
  · rcases hQ91 with ⟨⟨_, h2, h3, h4, h5, h6, h7⟩, hQ91a2⟩
    refine ⟨⟨?_, h2, h3, h4, h5, h6, h7⟩, hQ91a2⟩
    exact ⟨rfl, rfl⟩
  · rcases hQ94 with ⟨hQ94a1, ⟨h1, _, h3, _⟩, hQ94a3, hQ94a4⟩
    refine ⟨hQ94a1, ⟨h1, ?_, h3, rfl⟩, hQ94a3, hQ94a4⟩
    intro e he
    cases e <;> simp [omega0Ontologia, gradusOf] at he ⊢

end FormalSumma.Models.II_II_Q90_Q94_DeIustitiaModel
