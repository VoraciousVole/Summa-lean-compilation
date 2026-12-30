import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaPassiva", "Natura", "Ratio", "Simpliciter", "SecundumQuid", "Iustitia", "Electio", "Imperium", "MediumRationis", "MediumRei"]
@english_summary "Independent adversarial mutant suite for ST I-II, qq. 54-58 (De habitibus et virtutibus), defining 8 distinct OBJ_* and MUT_* counter-positions flipping key doctrinal and Disputatio fields, proving every mutant is refuted by RespondeoBody and admits a counterfeit state falsifying RespondeoBody."
-/

namespace FormalSumma.Mutants.I_II_Q54_Q58_DeHabitibusEtVirtutibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-- Independent local baseline state grounded in `petrusViator` and `paulusViator` so each
counterfeit witness mutates only the targeted thesis or Disputatio entry. -/
private def baselineState : I_II_Q54_Q58_DeHabitibusEtVirtutibusState where
  q54_a1_multi_habitus_in_una_potentia               := petrusViator ≠ paulusViator
  q54_a1_potentia_indeterminata_requiritur           := petrusViator ≠ paulusViator
  q54_a2_distinction_per_se_tres_causae              := petrusViator ≠ paulusViator
  q54_a2_ratio_formalis_non_solum_materialis         := petrusViator ≠ paulusViator
  q54_a3_divisio_bonum_malum_secundum_naturam        := petrusViator ≠ paulusViator
  q54_a3_bonus_malus_specie_distincti                := petrusViator ≠ paulusViator
  q54_a4_habitus_operativus_qualitas_simplex         := petrusViator ≠ paulusViator
  q54_a4_multiplicitas_obiectorum_secundum_quid      := petrusViator ≠ paulusViator
  q55_a1_virtus_humana_est_habitus                   := petrusViator ≠ paulusViator
  q55_a1_potentia_ad_unum_non_subiectum              := petrusViator ≠ paulusViator
  q55_a1_potentia_vel_actus_secundum_quid            := petrusViator ≠ paulusViator
  q55_a2_virtus_est_habitus_operativus               := petrusViator ≠ paulusViator
  q55_a2_habitus_entitativus_secundum_quid           := petrusViator ≠ paulusViator
  q55_a3_virtus_est_habitus_bonus                    := petrusViator ≠ paulusViator
  q55_a3_habitus_ad_malum_est_vitium                 := petrusViator ≠ paulusViator
  q55_a4_definitio_quattuor_causae_infusa            := petrusViator ≠ paulusViator
  q55_a4_virtus_acquisita_sine_clause_sine_nobis     := petrusViator ≠ paulusViator
  q56_a1_subiectum_virtutis_est_potentia_per_se      := petrusViator ≠ paulusViator
  q56_a1_essentia_animae_radicaliter_secundum_quid   := petrusViator ≠ paulusViator
  q56_a2_non_ex_aequo_in_pluribus_potentiis          := petrusViator ≠ paulusViator
  q56_a2_secundum_ordinem_participative              := petrusViator ≠ paulusViator
  q56_a3_intellectus_facultas_vs_usus                := petrusViator ≠ paulusViator
  q56_a3_prudentia_in_intellectu_simpliciter         := petrusViator ≠ paulusViator
  q56_a4_irascibilis_concupiscibilis_participatio    := petrusViator ≠ paulusViator
  q56_a4_fortitudo_temperantia_medium_rationis       := petrusViator ≠ paulusViator
  q56_a5_sensitiva_apprehensiva_non_simpliciter      := petrusViator ≠ paulusViator
  q56_a5_interior_dispositiva_minister_rationis      := petrusViator ≠ paulusViator
  q56_a6_voluntas_ad_alteritatem_vel_divinum         := petrusViator ≠ paulusViator
  q56_a6_iustitia_medium_rei_et_caritas              := petrusViator ≠ paulusViator
  q57_a1_speculativi_secundum_quid_facultas          := petrusViator ≠ paulusViator
  q57_a1_speculativi_non_garantizant_bonus_usus      := petrusViator ≠ paulusViator
  q57_a2_tres_speculativi_intellectus_scientia_sapientia := petrusViator ≠ paulusViator
  q57_a2_ars_et_prudentia_non_speculativi            := petrusViator ≠ paulusViator
  q57_a3_ars_recta_ratio_factibilium                 := petrusViator ≠ paulusViator
  q57_a3_ars_secundum_quid_non_simpliciter           := petrusViator ≠ paulusViator
  q57_a4_prudentia_recta_ratio_agibilium             := petrusViator ≠ paulusViator
  q57_a4_prudentia_specie_distincta_ab_arte          := petrusViator ≠ paulusViator
  q57_a5_prudentia_necessaria_ex_suppositione        := petrusViator ≠ paulusViator
  q57_a5_electio_recta_requirit_prudentiam           := petrusViator ≠ paulusViator
  q57_a6_eubulia_synesis_gnome_distinctae            := petrusViator ≠ paulusViator
  q57_a6_subordinatae_imperio_prudentiae             := petrusViator ≠ paulusViator
  q58_a1_non_omnis_virtus_est_moralis                := petrusViator ≠ paulusViator
  q58_a1_moralis_ex_inclinatione_appetitus           := petrusViator ≠ paulusViator
  q58_a2_principatus_politicus_et_regalis            := petrusViator ≠ paulusViator
  q58_a2_distinctio_realis_moralis_intellectualis    := petrusViator ≠ paulusViator
  q58_a2_refutatio_socratismi                        := petrusViator ≠ paulusViator
  q58_a3_divisio_sufficienter_intellectualis_moralis := petrusViator ≠ paulusViator
  q58_a3_theologicae_supra_naturam_humanam           := petrusViator ≠ paulusViator
  q58_a4_moralis_sine_sapientia_scientia_arte        := petrusViator ≠ paulusViator
  q58_a4_moralis_requirit_prudentiam_intellectum     := petrusViator ≠ paulusViator
  q58_a5_aliae_intellectuales_sine_morali            := petrusViator ≠ paulusViator
  q58_a5_prudentia_requirit_moralem_rectum_appetitum := petrusViator ≠ paulusViator
  disputatio := defaultDisputatio
  ip := defaultIP

/-- Mutant 1 (`ST I-II, q. 54, a. 1, obj. 1-3`): denies that multiple distinct habits can reside
in a single passive power. -/
def OBJ_q54_a1_single_habit_per_power (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.q54_a1_multi_habitus_in_una_potentia

theorem OBJ_q54_a1_single_habit_per_power_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_q54_a1_single_habit_per_power M :=
  fun M hB hMut => hMut (thm_I_II_q54_a1 M hB).1

theorem OBJ_q54_a1_single_habit_per_power_counterfeit_sat :
    ∃ M_counter, OBJ_q54_a1_single_habit_per_power M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter :=
  ⟨{ baselineState with q54_a1_multi_habitus_in_una_potentia := (petrusViator = paulusViator) },
   omega0_non_trivial_agents,
   fun hB => omega0_non_trivial_agents (thm_I_II_q54_a1 _ hB).1⟩

/-- Mutant 2 (`ST I-II, q. 55, a. 3`): denies that human virtue is essentially a good habit
ordered solely to good operation. -/
def MUT_q55_a3_neutral_or_evil_virtue (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.q55_a3_virtus_est_habitus_bonus

theorem MUT_q55_a3_neutral_or_evil_virtue_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_q55_a3_neutral_or_evil_virtue M :=
  fun M hB hMut => hMut (thm_I_II_q55_a3 M hB).2.2.1

theorem MUT_q55_a3_neutral_or_evil_virtue_counterfeit_sat :
    ∃ M_counter, MUT_q55_a3_neutral_or_evil_virtue M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter :=
  ⟨{ baselineState with q55_a3_virtus_est_habitus_bonus := (petrusViator = paulusViator) },
   omega0_non_trivial_agents,
   fun hB => omega0_non_trivial_agents (thm_I_II_q55_a3 _ hB).2.2.1⟩

/-- Mutant 3 (`ST I-II, q. 55, a. 4`, Pelagian collapse): denies the four-cause Augustinian-Lombard
definition of infused virtue *sine nobis*. -/
def OBJ_q55_a4_omits_sine_nobis_for_infused (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.q55_a4_definitio_quattuor_causae_infusa

theorem OBJ_q55_a4_omits_sine_nobis_for_infused_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_q55_a4_omits_sine_nobis_for_infused M :=
  fun M hB hMut => hMut (thm_I_II_q55_a4 M hB).1

theorem OBJ_q55_a4_omits_sine_nobis_for_infused_counterfeit_sat :
    ∃ M_counter, OBJ_q55_a4_omits_sine_nobis_for_infused M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter :=
  ⟨{ baselineState with q55_a4_definitio_quattuor_causae_infusa := (petrusViator = paulusViator) },
   omega0_non_trivial_agents,
   fun hB => omega0_non_trivial_agents (thm_I_II_q55_a4 _ hB).1⟩

/-- Mutant 4 (`ST I-II, q. 56, a. 1, obj. 1-3`): denies that a power of the soul is the immediate
subject of virtue *per se*. -/
def OBJ_q56_a1_essence_as_immediate_subject (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.q56_a1_subiectum_virtutis_est_potentia_per_se

theorem OBJ_q56_a1_essence_as_immediate_subject_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_q56_a1_essence_as_immediate_subject M :=
  fun M hB hMut => hMut (thm_I_II_q56_a1 M hB).1

theorem OBJ_q56_a1_essence_as_immediate_subject_counterfeit_sat :
    ∃ M_counter, OBJ_q56_a1_essence_as_immediate_subject M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter :=
  ⟨{ baselineState with q56_a1_subiectum_virtutis_est_potentia_per_se := (petrusViator = paulusViator) },
   omega0_non_trivial_agents,
   fun hB => omega0_non_trivial_agents (thm_I_II_q56_a1 _ hB).1⟩

/-- Mutant 5 (`ST I-II, q. 57, a. 4`): collapses prudence (*recta ratio agibilium*) into technical
art (*recta ratio factibilium*) by denying their specific distinction. -/
def MUT_q57_a4_collapses_prudence_into_art (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.q57_a4_prudentia_specie_distincta_ab_arte

theorem MUT_q57_a4_collapses_prudence_into_art_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_q57_a4_collapses_prudence_into_art M :=
  fun M hB hMut => hMut (thm_I_II_q57_a4 M hB).2.1

theorem MUT_q57_a4_collapses_prudence_into_art_counterfeit_sat :
    ∃ M_counter, MUT_q57_a4_collapses_prudence_into_art M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter :=
  ⟨{ baselineState with q57_a4_prudentia_specie_distincta_ab_arte := (petrusViator = paulusViator) },
   omega0_non_trivial_agents,
   fun hB => omega0_non_trivial_agents (thm_I_II_q57_a4 _ hB).2.1⟩

/-- Mutant 6 (`ST I-II, q. 58, a. 2`, Socratic intellectualism): reduces moral virtue to knowledge,
denying both the real distinction between moral and intellectual virtues and the refutation of
Socratism. -/
def MUT_q58_a2_socratic_intellectualism (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.q58_a2_distinctio_realis_moralis_intellectualis ∧
  ¬ M.q58_a2_refutatio_socratismi

theorem MUT_q58_a2_socratic_intellectualism_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_q58_a2_socratic_intellectualism M :=
  fun M hB hMut => hMut.1 (thm_I_II_q58_a2 M hB).2.1

theorem MUT_q58_a2_socratic_intellectualism_counterfeit_sat :
    ∃ M_counter, MUT_q58_a2_socratic_intellectualism M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter :=
  ⟨{ baselineState with
     q58_a2_distinctio_realis_moralis_intellectualis := (petrusViator = paulusViator)
     q58_a2_refutatio_socratismi := (petrusViator = paulusViator) },
   ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩,
   fun hB => omega0_non_trivial_agents (thm_I_II_q58_a2 _ hB).2.1⟩

/-- Mutant 7 (`ST I-II, q. 58, a. 5`): decouples prudence from moral virtue and rectified appetite. -/
def OBJ_q58_a5_prudence_without_moral_virtue (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.q58_a5_prudentia_requirit_moralem_rectum_appetitum

theorem OBJ_q58_a5_prudence_without_moral_virtue_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_q58_a5_prudence_without_moral_virtue M :=
  fun M hB hMut => hMut (thm_I_II_q58_a5 M hB).2.1

theorem OBJ_q58_a5_prudence_without_moral_virtue_counterfeit_sat :
    ∃ M_counter, OBJ_q58_a5_prudence_without_moral_virtue M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter :=
  ⟨{ baselineState with q58_a5_prudentia_requirit_moralem_rectum_appetitum := (petrusViator = paulusViator) },
   omega0_non_trivial_agents,
   fun hB => omega0_non_trivial_agents (thm_I_II_q58_a5 _ hB).2.1⟩

/-- Mutant 8 (`ST I-II, q. 58, a. 2` Disputatio flattening): replaces the non-bijective 4-OBJ / 3-RES
Disputatio graph of `I-II.q58.a2` with the default bijective 3-to-3 template. -/
def MUT_q58_a2_bijective_disputatio_flattening (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.disputatio (ArticulusId.mk "I-II.q58.a2") = disputatio_bijectiva_tres

theorem MUT_q58_a2_bijective_disputatio_flattening_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_q58_a2_bijective_disputatio_flattening M := by
  intro M hB hMut
  have hObj4 : (M.disputatio (ArticulusId.mk "I-II.q58.a2")).numObj = 4 :=
    (thm_I_II_q58_a2 M hB).2.2.2.2.2.1
  have hObj3 : (M.disputatio (ArticulusId.mk "I-II.q58.a2")).numObj = 3 :=
    congrArg StructuraDisputationis.numObj hMut
  exact (by decide : (4 : Nat) ≠ 3) (hObj4.symm.trans hObj3)

theorem MUT_q58_a2_bijective_disputatio_flattening_counterfeit_sat :
    ∃ M_counter, MUT_q58_a2_bijective_disputatio_flattening M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  refine ⟨{ baselineState with disputatio := fun _ => disputatio_bijectiva_tres }, rfl, ?_⟩
  intro hB
  have hObj4 : disputatio_bijectiva_tres.numObj = 4 :=
    (thm_I_II_q58_a2 { baselineState with disputatio := fun _ => disputatio_bijectiva_tres } hB).2.2.2.2.2.1
  exact (by decide : disputatio_bijectiva_tres.numObj ≠ 4) hObj4

end FormalSumma.Mutants.I_II_Q54_Q58_DeHabitibusEtVirtutibusMutants
