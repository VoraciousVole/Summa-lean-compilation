import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q87_Q89_DeIustitia

/-!
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "Determinatio", "Voluntarium", "Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Adversarial mutant suite for ST II-II qq. 87-89 (De decimis, de voto, de iuramento), independently refuting 6 objection and historical counter-position mutants against RespondeoBody and proving counterfeit satisfiability for each."
-/
namespace FormalSumma.Mutants.II_II_Q87_Q89_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia

/--
`OBJ_q87_a1_decimaEstLexNaturalisSimpliciter` (`ST II-II, q. 87, a. 1, obj. 1`):
Objection claiming the fixed tenth quota of tithes belongs to natural law *simpliciter* rather
than positive ecclesiastical *determinatio*.
-/
def OBJ_q87_a1_decimaEstLexNaturalisSimpliciter (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.decimaQuotaEstLexNaturalisSimpliciter

theorem OBJ_q87_a1_decimaEstLexNaturalisSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q87_a1_decimaEstLexNaturalisSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q87_a1 M hB).2.2.2.2.1 hMut

theorem OBJ_q87_a1_decimaEstLexNaturalisSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q87_a1_decimaEstLexNaturalisSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with decimaQuotaEstLexNaturalisSimpliciter := True }, trivial, ?_⟩
  intro hB
  exact OBJ_q87_a1_decimaEstLexNaturalisSimpliciter_refuted _ hB trivial

/--
`MUT_q87_a1_quotaConclusioExPrincipiis` (`ST II-II, q. 87, a. 1` counter-position):
Counter-position deriving the tenth quota as a deductive *conclusio ex principiis* of natural law
rather than positive *determinatio*.
-/
def MUT_q87_a1_quotaConclusioExPrincipiis (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.derivatioQuotaeDecimae = .conclusioExPrincipiis

theorem MUT_q87_a1_quotaConclusioExPrincipiis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ MUT_q87_a1_quotaConclusioExPrincipiis M := by
  intro M hB hMut
  exact (thm_II_II_q87_a1 M hB).2.2.2.2.2.2.1 hMut

theorem MUT_q87_a1_quotaConclusioExPrincipiis_counterfeit_sat :
    ∃ M_counter, MUT_q87_a1_quotaConclusioExPrincipiis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with derivatioQuotaeDecimae := .conclusioExPrincipiis }, rfl, ?_⟩
  intro hB
  exact MUT_q87_a1_quotaConclusioExPrincipiis_refuted _ hB rfl

/--
`OBJ_q88_a1_votumSolumPropositum` (`ST II-II, q. 88, a. 1, obj. 1-2`):
Objection reducing a vow to a bare interior purpose of the will (*solum propositum voluntatis*)
without a deliberate promise made to God.
-/
def OBJ_q88_a1_votumSolumPropositum (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.votumConsistitInSoloPropositoVoluntatis

theorem OBJ_q88_a1_votumSolumPropositum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q88_a1_votumSolumPropositum M := by
  intro M hB hMut
  exact (thm_II_II_q88_a1 M hB).2.1 hMut

theorem OBJ_q88_a1_votumSolumPropositum_counterfeit_sat :
    ∃ M_counter, OBJ_q88_a1_votumSolumPropositum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with votumConsistitInSoloPropositoVoluntatis := True }, trivial, ?_⟩
  intro hB
  exact OBJ_q88_a1_votumSolumPropositum_refuted _ hB trivial

/--
`MUT_q88_a11_dispensatioVotiSolemniContinentiae` (`ST II-II, q. 88, a. 11` historical counter-position):
Counter-position asserting that human authority can dispense from a solemn vow of continence.
-/
def MUT_q88_a11_dispensatioVotiSolemniContinentiae (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.inSolemniVotoContinentiaePotestDispensari

theorem MUT_q88_a11_dispensatioVotiSolemniContinentiae_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ MUT_q88_a11_dispensatioVotiSolemniContinentiae M := by
  intro M hB hMut
  exact (thm_II_II_q88_a11 M hB).2.1 hMut

theorem MUT_q88_a11_dispensatioVotiSolemniContinentiae_counterfeit_sat :
    ∃ M_counter, MUT_q88_a11_dispensatioVotiSolemniContinentiae M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with inSolemniVotoContinentiaePotestDispensari := True }, trivial, ?_⟩
  intro hB
  exact MUT_q88_a11_dispensatioVotiSolemniContinentiae_refuted _ hB trivial

/--
`OBJ_q89_a2_omneIuramentumEstPeccatum` (`ST II-II, q. 89, a. 2, obj. 1-3`):
Rigorist objection claiming that every oath is intrinsically sinful rather than lawful *secundum se*.
-/
def OBJ_q89_a2_omneIuramentumEstPeccatum (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.omneIuramentumEstPeccatum

theorem OBJ_q89_a2_omneIuramentumEstPeccatum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q89_a2_omneIuramentumEstPeccatum M := by
  intro M hB hMut
  exact (thm_II_II_q89_a2 M hB).2.2.1 hMut

theorem OBJ_q89_a2_omneIuramentumEstPeccatum_counterfeit_sat :
    ∃ M_counter, OBJ_q89_a2_omneIuramentumEstPeccatum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with omneIuramentumEstPeccatum := True }, trivial, ?_⟩
  intro hB
  exact OBJ_q89_a2_omneIuramentumEstPeccatum_refuted _ hB trivial

/--
`OBJ_q89_a6_iurarePerCreaturamSimpliciter` (`ST II-II, q. 89, a. 6, obj. 1-3`):
Objection claiming it is lawful *simpliciter* to swear by creatures rather than only *secundum quid*
insofar as divine truth shines forth in them.
-/
def OBJ_q89_a6_iurarePerCreaturamSimpliciter (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.licitumIurarePerCreaturamSimpliciter

theorem OBJ_q89_a6_iurarePerCreaturamSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q89_a6_iurarePerCreaturamSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q89_a6 M hB).2.1 hMut

theorem OBJ_q89_a6_iurarePerCreaturamSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q89_a6_iurarePerCreaturamSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with licitumIurarePerCreaturamSimpliciter := True }, trivial, ?_⟩
  intro hB
  exact OBJ_q89_a6_iurarePerCreaturamSimpliciter_refuted _ hB trivial

end FormalSumma.Mutants.II_II_Q87_Q89_DeIustitiaMutants
