import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q115_Q119_DeIustitia

/-!
@provenance st_id="II-II.q115.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Vitium", "PeccatumMortale", "PeccatumVeniale", "AnalogiaEntis", "SecundumSe"]
@english_summary "Adversarial mutant suite for ST II-II qq. 115-119 (II_II_Q115_Q119_DeIustitia), dual-proving refutation from RespondeoBody and counterfeit satisfiability without importing the Model file."
-/
namespace FormalSumma.Mutants.II_II_Q115_Q119_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.II_II_Q115_Q119_DeIustitia

/-- Objection mutant (`II-II.q115.a2` obj. 1-3): asserts that all flattery is a mortal sin without distinguishing charity-contrary flattery from light desire to please. -/
def OBJ_q115_a2_AdulatioSemperMortale (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.adulatioSemperEstMortale

theorem OBJ_q115_a2_AdulatioSemperMortale_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q115_a2_AdulatioSemperMortale M := by
  intro M hB hMut
  exact (thm_II_II_q115_a2 M hB).2.1 hMut

theorem OBJ_q115_a2_AdulatioSemperMortale_counterfeit_sat :
    ∃ M_counter, OBJ_q115_a2_AdulatioSemperMortale M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with adulatioSemperEstMortale := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q115_a2 _ hB).2.1 trivial

/-- Objection mutant (`II-II.q117.a5` obj. 1-3): collapses liberality from a potential part of justice into a strict species of justice. -/
def OBJ_q117_a5_LiberalitasEstSpeciesIustitiae (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.liberalitasEstSpeciesIustitiae

theorem OBJ_q117_a5_LiberalitasEstSpeciesIustitiae_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q117_a5_LiberalitasEstSpeciesIustitiae M := by
  intro M hB hMut
  exact (thm_II_II_q117_a5 M hB).2.2.2.1 hMut

theorem OBJ_q117_a5_LiberalitasEstSpeciesIustitiae_counterfeit_sat :
    ∃ M_counter, OBJ_q117_a5_LiberalitasEstSpeciesIustitiae M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with liberalitasEstSpeciesIustitiae := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q117_a5 _ hB).2.2.2.1 trivial

/-- Historical/objection counter-position (`II-II.q118.a5` obj. 1-4): claims covetousness is the greatest of all sins, overriding the hierarchy of goods corrupted. -/
def MUT_q118_a5_AvaritiaGravissimumPeccatorum (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaEstGravissimumPeccatorum

theorem MUT_q118_a5_AvaritiaGravissimumPeccatorum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q118_a5_AvaritiaGravissimumPeccatorum M := by
  intro M hB hMut
  exact (thm_II_II_q118_a5 M hB).2.1 hMut

theorem MUT_q118_a5_AvaritiaGravissimumPeccatorum_counterfeit_sat :
    ∃ M_counter, MUT_q118_a5_AvaritiaGravissimumPeccatorum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with avaritiaEstGravissimumPeccatorum := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q118_a5 _ hB).2.1 trivial

/-- Structural Disputatio mutant (`II-II.q118.a7`): erases the non-bijective resolution topology of `II-II.q118.a7` (`RES_2` resolving `OBJ_1`, `OBJ_2`, and `OBJ_3`). -/
def OBJ_q118_a7_DisputatioBijectiva (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a7

theorem OBJ_q118_a7_DisputatioBijectiva_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q118_a7_DisputatioBijectiva M := by
  intro M hB hMut
  rcases thm_II_II_q118_a7 M hB with ⟨_, _, _, _, _, hNonBij, _⟩
  exact hMut hNonBij

theorem OBJ_q118_a7_DisputatioBijectiva_counterfeit_sat :
    ∃ M_counter, OBJ_q118_a7_DisputatioBijectiva M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with estArticulusNonBijectivus := fun _ => False }, id, ?_⟩
  intro hB
  rcases thm_II_II_q118_a7 _ hB with ⟨_, _, _, _, _, hNonBij, _⟩
  exact hNonBij

/-- Objection mutant (`II-II.q119.a3` obj. 1-3): asserts that prodigality is a more grievous sin than covetousness. -/
def OBJ_q119_a3_ProdigalitasGraviorAvaritia (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.prodigalitasGraviorAvaritia

theorem OBJ_q119_a3_ProdigalitasGraviorAvaritia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q119_a3_ProdigalitasGraviorAvaritia M := by
  intro M hB hMut
  exact (thm_II_II_q119_a3 M hB).2.1 hMut

theorem OBJ_q119_a3_ProdigalitasGraviorAvaritia_counterfeit_sat :
    ∃ M_counter, OBJ_q119_a3_ProdigalitasGraviorAvaritia M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with prodigalitasGraviorAvaritia := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q119_a3 _ hB).2.1 trivial

end FormalSumma.Mutants.II_II_Q115_Q119_DeIustitiaMutants
