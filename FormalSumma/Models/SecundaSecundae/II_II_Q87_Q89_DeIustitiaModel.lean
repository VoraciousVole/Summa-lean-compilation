import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q87_Q89_DeIustitia

/-!
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Imperium", "Persona", "PerSe", "Possibile", "Simpliciter", "SecundumSe", "Ratio", "Esse"]
@english_summary "Explicit non-trivial model witness for ST II-II qq. 87-89 (De decimis, de voto, de iuramento) grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving joint satisfiability of RespondeoBody without axioms."
-/
namespace FormalSumma.Models.II_II_Q87_Q89_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia
open FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia

/-- Canonical Thomistic universe alias anchoring the `II_II_Q87_Q89_DeIustitia` witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of `witnessUniverse` (`Ω₀`): domain cardinality `|D| > 1` with distinct rational
agents (`petrusViator ≠ paulusViator`, clergy vs. married layperson) and distinct ontological
grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo paulusViator) := by
  decide

/--
@non_trivial_witness
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Persona", "Esse"]
@english_summary "Constructive witness state for II_II_Q87_Q89_DeIustitiaState grounded in Ω₀ (petrusViator as ordained presbyter under vows and jurisdiction, paulusViator as married layperson without orders, and omega0Ontologia separating ActusPurus from created substances)."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.II_II_Q87_Q89_DeIustitiaState :=
  { canonicalWitness with
    iusAccipiendiDecimasCompetitClericis :=
      petrusViator ∈ witnessUniverse.agents ∧ petrusViator.characters.orders = some .presbyter
    laiciHabentIusAccipiendiDecimasPerSe :=
      paulusViator.characters.orders = some .presbyter
    clericiExemptiADecimisDeBonisClericalibus :=
      petrusViator.characters.orders.isSome = true ∧ petrusViator.ecclesialBonds.jurisdiction = true
    clericiAbsolutiAbOmniSolutioneDecimarum :=
      petrusViator = paulusViator
    votumSolemnizaturPerSacrumOrdinem :=
      petrusViator.characters.orders.isSome = true ∧ petrusViator.ecclesialBonds.vows = true
    votumPrivatumHabetSolemnitatemConsecrationis :=
      paulusViator.characters.orders.isSome = true
    subiectiPotestatiAlteriusImpediunturInRebusSubiectis :=
      paulusViator ∈ witnessUniverse.agents ∧ paulusViator.ecclesialBonds.matrimony = true
    divinaVeritasInfallibilisEstFundamentumIuramenti :=
      omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    omneIuramentumEstPeccatum :=
      omega0Ontologia.gradus (.homo petrusViator) = .actusPurusDeus
    licitumIurarePerCreaturamSimpliciter :=
      omega0Ontologia.esseIdemCumEssentia .panisSubstantia
    iurarePerCreaturamUtDeumEstIdolatria :=
      omega0Ontologia.gradus .panisSubstantia ≠ omega0Ontologia.gradus .deusActusPurus }

/--
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Simpliciter", "SecundumSe"]
@english_summary "Proof that the Ω₀-grounded witnessState jointly satisfies RespondeoBody across all 26 articles of ST II-II qq. 87-89 and IP-0871..IP-0875."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_0871_holds, defaultIP_0872_holds, defaultIP_0873_holds,
           defaultIP_0874_holds, defaultIP_0875_holds⟩, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalWitness, witnessUniverse, Ω₀,
          petrusViator, paulusViator,
          q87Bundle,
          clause_q87_a1, clause_q87_a2, clause_q87_a3, clause_q87_a4,
          disputatio_q87_a1, disputatio_q87_a2, disputatio_q87_a3, disputatio_q87_a4,
          estLexVera, ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a3, id_II_II_q87_a4,
          id_II_II_q88_a8, id_II_II_q88_a11, id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a10,
          ratio_DebitumSustentationisMinistrorum, ratio_QuotaDecimaeDeterminata] <;> decide
  · simp [witnessState, canonicalWitness, witnessUniverse, Ω₀,
          petrusViator, paulusViator,
          q88Bundle,
          clause_q88_a1, clause_q88_a2, clause_q88_a3, clause_q88_a4,
          clause_q88_a5, clause_q88_a6, clause_q88_a7, clause_q88_a8,
          clause_q88_a9, clause_q88_a10, clause_q88_a11, clause_q88_a12,
          disputatio_q88_a1, disputatio_q88_a2, disputatio_q88_a3, disputatio_q88_a4,
          disputatio_q88_a5, disputatio_q88_a6, disputatio_q88_a7, disputatio_q88_a8,
          disputatio_q88_a9, disputatio_q88_a10, disputatio_q88_a11, disputatio_q88_a12,
          ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a4,
          id_II_II_q88_a1, id_II_II_q88_a2, id_II_II_q88_a3, id_II_II_q88_a4,
          id_II_II_q88_a5, id_II_II_q88_a6, id_II_II_q88_a7, id_II_II_q88_a8,
          id_II_II_q88_a9, id_II_II_q88_a10, id_II_II_q88_a11, id_II_II_q88_a12,
          id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a10,
          ratio_VotumUtPromissioDeo, ratio_VotumIndiscretumSecundumQuid] <;> decide
  · simp [witnessState, canonicalWitness, omega0Ontologia, gradusOf,
          petrusViator, paulusViator,
          q89Bundle,
          clause_q89_a1, clause_q89_a2, clause_q89_a3, clause_q89_a4,
          clause_q89_a5, clause_q89_a6, clause_q89_a7, clause_q89_a8,
          clause_q89_a9, clause_q89_a10,
          disputatio_q89_a1, disputatio_q89_a2, disputatio_q89_a3, disputatio_q89_a4,
          disputatio_q89_a5, disputatio_q89_a6, disputatio_q89_a7, disputatio_q89_a8,
          disputatio_q89_a9, disputatio_q89_a10,
          ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a4,
          id_II_II_q88_a8, id_II_II_q88_a11,
          id_II_II_q89_a1, id_II_II_q89_a2, id_II_II_q89_a3, id_II_II_q89_a4,
          id_II_II_q89_a5, id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a8,
          id_II_II_q89_a9, id_II_II_q89_a10,
          ratio_IuramentumPerCreaturas, ratio_VotumUtPromissioDeo,
          ratio_IuramentumUtTestimoniumDivinum] <;> decide

end FormalSumma.Models.II_II_Q87_Q89_DeIustitiaModel
