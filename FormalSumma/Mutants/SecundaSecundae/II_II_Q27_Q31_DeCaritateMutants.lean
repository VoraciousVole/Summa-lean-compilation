import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q27_Q31_DeCaritate

/-!
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Amari", "Gaudium", "Pax", "Concordia", "Misericordia", "Beneficentia", "Virtus", "Simpliciter", "SecundumQuid", "PerSe", "MediumRei"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II qq. 27-31 (De Caritate), each dual-proven refuted by RespondeoBody and counterfeit-satisfiable without importing the Model file."
-/

namespace FormalSumma.Mutants.II_II_Q27_Q31_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.II_II_Q27_Q31_DeCaritate

/-- Objection mutant (`II-II.q27.a1` obj. 1-3): claims passive reception (*amari*) is more proper to charity than active loving (*amare*). -/
def OBJ_q27_a1_amari_potius_quam_amare (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.amariMagisPropriumCaritatisQuamAmare ∧
  M.actusCaritatisPrior = .amariPassivum

theorem OBJ_q27_a1_amari_potius_quam_amare_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q27_a1_amari_potius_quam_amare M := by
  intro M hB hMut
  exact (thm_II_II_q27_a1 M hB).2.2.1 hMut.1

theorem OBJ_q27_a1_amari_potius_quam_amare_counterfeit_sat :
    ∃ M_counter, OBJ_q27_a1_amari_potius_quam_amare M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            amariMagisPropriumCaritatisQuamAmare := True
            actusCaritatisPrior := .amariPassivum }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q27_a1 _ hB).2.2.1 trivial

/-- Objection mutant (`II-II.q27.a7` obj. 1-3): claims loving an enemy is better *simpliciter* and *per se* than loving a friend. -/
def OBJ_q27_a7_inimicum_diligere_melius_simpliciter (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.diligereInimicumMeliusSimpliciter ∧
  M.causalitasAmorisInimici = .perSe

theorem OBJ_q27_a7_inimicum_diligere_melius_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q27_a7_inimicum_diligere_melius_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q27_a7 M hB).2.1 hMut.1

theorem OBJ_q27_a7_inimicum_diligere_melius_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q27_a7_inimicum_diligere_melius_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            diligereInimicumMeliusSimpliciter := True
            causalitasAmorisInimici := .perSe }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q27_a7 _ hB).2.1 trivial

/-- Counter-position mutant (`II-II.q28.a4` obj. 1-3): claims spiritual joy (*gaudium*) is a distinct virtue rather than an act/effect proceeding from charity. -/
def MUT_q28_a4_gaudium_virtus_distincta (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.gaudiumEstVirtusDistincta ∧
  ¬ M.gaudiumEstActusProcedensACaritate

theorem MUT_q28_a4_gaudium_virtus_distincta_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q28_a4_gaudium_virtus_distincta M := by
  intro M hB hMut
  exact (thm_II_II_q28_a4 M hB).2.1 hMut.1

theorem MUT_q28_a4_gaudium_virtus_distincta_counterfeit_sat :
    ∃ M_counter, MUT_q28_a4_gaudium_virtus_distincta M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            gaudiumEstVirtusDistincta := True
            gaudiumEstActusProcedensACaritate := False }, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact (thm_II_II_q28_a4 _ hB).2.1 trivial

/-- Counter-position mutant (`II-II.q29.a1` & `q29.a4` obj.): collapses peace into bare concord and posits peace as a distinct special virtue. -/
def MUT_q29_a1_pax_idem_quod_concordia (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.paxEstIdemAdaequateQuodConcordia ∧
  M.paxEstVirtusSpecialis

theorem MUT_q29_a1_pax_idem_quod_concordia_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q29_a1_pax_idem_quod_concordia M := by
  intro M hB hMut
  exact (thm_II_II_q29_a1 M hB).2.1 hMut.1

theorem MUT_q29_a1_pax_idem_quod_concordia_counterfeit_sat :
    ∃ M_counter, MUT_q29_a1_pax_idem_quod_concordia M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            paxEstIdemAdaequateQuodConcordia := True
            paxEstVirtusSpecialis := True }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q29_a1 _ hB).2.1 trivial

/-- Objection mutant (`II-II.q30.a4` obj. 1-3): claims mercy is the greatest virtue *simpliciter* even in comparison with charity's union with God. -/
def OBJ_q30_a4_misericordia_maxima_simpliciter (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.misericordiaMaximaSimpliciterQuoadDeum ∧
  M.qualMaximaVirtutum.simpliciter .misericordiaVirtus

theorem OBJ_q30_a4_misericordia_maxima_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q30_a4_misericordia_maxima_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q30_a4 M hB).2.1 hMut.1

theorem OBJ_q30_a4_misericordia_maxima_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q30_a4_misericordia_maxima_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            misericordiaMaximaSimpliciterQuoadDeum := True
            qualMaximaVirtutum := {
              simpliciter := fun x => x = .misericordiaVirtus
              secundumQuid := fun r x => r = ratio_QuoadNosInOperibus ∧ x = .misericordiaVirtus
            } }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q30_a4 _ hB).2.1 trivial

/-- Counter-position mutant (`II-II.q31.a4` obj. 1-3): claims beneficence is a special virtue distinct from charity with an objective `mediumRei`. -/
def MUT_q31_a4_beneficentia_virtus_specialis (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.beneficentiaEstVirtusSpecialis ∧
  M.mediumBeneficentiae = .mediumRei

theorem MUT_q31_a4_beneficentia_virtus_specialis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q31_a4_beneficentia_virtus_specialis M := by
  intro M hB hMut
  exact (thm_II_II_q31_a4 M hB).2.1 hMut.1

theorem MUT_q31_a4_beneficentia_virtus_specialis_counterfeit_sat :
    ∃ M_counter, MUT_q31_a4_beneficentia_virtus_specialis M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            beneficentiaEstVirtusSpecialis := True
            mediumBeneficentiae := .mediumRei }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q31_a4 _ hB).2.1 trivial

end FormalSumma.Mutants.II_II_Q27_Q31_DeCaritateMutants
