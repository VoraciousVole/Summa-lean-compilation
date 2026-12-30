import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q90_Q94_DeIustitia

/-!
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for ST II-II qq. 90-94 (De Iustitia), proving both refutation under RespondeoBody and counterfeit satisfiability for six objection and historical counter-position mutants without importing the Model witness module."
-/
namespace FormalSumma.Mutants.II_II_Q90_Q94_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Adjudicated.II_II_Q90_Q94_DeIustitia

/--
@provenance st_id="II-II.q90.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio"]
@english_summary "Objection mutant claiming demons may lawfully be adjured per modum deprecationis."
-/
def OBJ_q90_a2_DemonicDeprecationLawful (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.adiuratioDaemonumPerDeprecationemLicita

theorem OBJ_q90_a2_DemonicDeprecationLawful_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q90_a2_DemonicDeprecationLawful M := by
  intro M hB hMut
  exact (thm_II_II_q90_a2 M hB).2.2.2 hMut

theorem OBJ_q90_a2_DemonicDeprecationLawful_counterfeit_sat :
    ∃ M_counter, OBJ_q90_a2_DemonicDeprecationLawful M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with adiuratioDaemonumPerDeprecationemLicita := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q90_a2 _ hB).2.2.2 trivial

/--
@provenance st_id="II-II.q91.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Laus", "Cantus", "Conveniens"]
@english_summary "Objection mutant claiming sacred song is absolutely necessary for everyone rather than merely conveniens."
-/
def OBJ_q91_a2_SacredSongStrictlyNecessary (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.cantusEstNecessariusAbsoluteProOmnibus

theorem OBJ_q91_a2_SacredSongStrictlyNecessary_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q91_a2_SacredSongStrictlyNecessary M := by
  intro M hB hMut
  exact (thm_II_II_q91_a2 M hB).2.2.2.1 hMut

theorem OBJ_q91_a2_SacredSongStrictlyNecessary_counterfeit_sat :
    ∃ M_counter, OBJ_q91_a2_SacredSongStrictlyNecessary M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with cantusEstNecessariusAbsoluteProOmnibus := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q91_a2 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superstitio", "MediumRei", "MediumRationis", "Vitium"]
@english_summary "Historical counter-position mutant claiming superstition is a vice solely by defect and religion observes medium rei."
-/
def MUT_q92_a1_SuperstitionByDefectOnly (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.superstitioEstVitiumPerDefectumTantum ∧ M.mediumReligionis = .mediumRei

theorem MUT_q92_a1_SuperstitionByDefectOnly_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q92_a1_SuperstitionByDefectOnly M := by
  intro M hB hMut
  exact (thm_II_II_q92_a1 M hB).2.2.2.1 hMut.1

theorem MUT_q92_a1_SuperstitionByDefectOnly_counterfeit_sat :
    ∃ M_counter, MUT_q92_a1_SuperstitionByDefectOnly M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
              superstitioEstVitiumPerDefectumTantum := True
              mediumReligionis := .mediumRei }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q92_a1 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q93.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CultusDivinus", "Superstitio"]
@english_summary "Objection mutant claiming an absolute excess of quantity is possible in the worship of the true God."
-/
def OBJ_q93_a2_AbsoluteExcessInWorshipPossible (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.superfluumAbsolutumInCultuDeiEstPossibile

theorem OBJ_q93_a2_AbsoluteExcessInWorshipPossible_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q93_a2_AbsoluteExcessInWorshipPossible M := by
  intro M hB hMut
  exact (thm_II_II_q93_a2 M hB).2.2.2.1 hMut

theorem OBJ_q93_a2_AbsoluteExcessInWorshipPossible_counterfeit_sat :
    ∃ M_counter, OBJ_q93_a2_AbsoluteExcessInWorshipPossible M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with superfluumAbsolutumInCultuDeiEstPossibile := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q93_a2 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Latria"]
@english_summary "Historical counter-position mutant (external conformism) claiming outward simulation of idolatry without internal assent is innocent."
-/
def MUT_q94_a2_ExternalIdolatrySimulationInnocent (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.simulatioExternaIdololatriaeEstInnocens

theorem MUT_q94_a2_ExternalIdolatrySimulationInnocent_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q94_a2_ExternalIdolatrySimulationInnocent M := by
  intro M hB hMut
  exact (thm_II_II_q94_a2 M hB).2.2.2.1 hMut

theorem MUT_q94_a2_ExternalIdolatrySimulationInnocent_counterfeit_sat :
    ∃ M_counter, MUT_q94_a2_ExternalIdolatrySimulationInnocent M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with simulatioExternaIdololatriaeEstInnocens := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q94_a2 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q94.a3" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Simpliciter", "SecundumQuid"]
@english_summary "Objection mutant claiming idolatry is always a slight venial sin rather than the gravest sin ex parte ipsius peccati."
-/
def OBJ_q94_a3_IdolatryAlwaysVenial (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.idololatriaEstSemperLevePeccatumVeniale

theorem OBJ_q94_a3_IdolatryAlwaysVenial_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q94_a3_IdolatryAlwaysVenial M := by
  intro M hB hMut
  exact (thm_II_II_q94_a3 M hB).2.2.2.1 hMut

theorem OBJ_q94_a3_IdolatryAlwaysVenial_counterfeit_sat :
    ∃ M_counter, OBJ_q94_a3_IdolatryAlwaysVenial M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with idololatriaEstSemperLevePeccatumVeniale := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q94_a3 _ hB).2.2.2.1 trivial

end FormalSumma.Mutants.II_II_Q90_Q94_DeIustitiaMutants
