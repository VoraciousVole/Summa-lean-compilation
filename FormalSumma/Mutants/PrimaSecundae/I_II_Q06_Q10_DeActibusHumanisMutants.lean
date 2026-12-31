import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q06_Q10_DeActibusHumanis

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "PerSe", "CorpusCaeleste", "Contingens", "Motus"]
@english_summary "Independent adversarial mutant suite for I_II_Q06_Q10_DeActibusHumanis (ST I-II, qq. 6-10) without importing the Model file. Dual-proves refutation under RespondeoBody and counterfeit satisfiability on non-trivial Ω₀-grounded counter-states across 8 distinct objection and historical counter-position mutants."
-/

namespace FormalSumma.Mutants.I_II_Q06_Q10_DeActibusHumanisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis

/-! ### Independent `Ω₀`-Grounded Counterfeit Baseline (No Import of Model File) -/

/-- Local counterfeit baseline grounded in `Ω₀` (`petrusViator`, `paulusViator`, `omega0Ontologia`, `defaultIP`),
allowing each mutant below to isolate and flip strictly one doctrinal field. -/
private def counterfeitBase : I_II_Q06_Q10_DeActibusHumanisState where
  q6a1_human_act_intrinsic_and_ratio_finis :=
    petrusViator ∈ Ω₀.agents ∧ petrusViator.statusViae = StatusViae.inVia
  q6a1_voluntary_simpliciter_iff_intrinsic_and_ratio_finis :=
    petrusViator ≠ paulusViator
  q6a1_human_act_is_genus_actusHumanus :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  q6a2_brute_lacks_perfect_ratio_finis_and_simpliciter :=
    omega0Ontologia.gradus .panisSubstantia ≠ omega0Ontologia.gradus (.homo petrusViator)
  q6a2_brute_imperfect_apprehension_voluntary_secundum_quid :=
    omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta
  q6a3_direct_voluntary_requires_interior_act :=
    petrusViator.graceAndHabits.synderesis = true
  q6a3_omission_indirectly_voluntary_when_able_and_obliged :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  q6a3_no_indirect_voluntary_without_power_and_duty :=
    paulusViator.graceAndHabits.synderesis = true
  q6a4_elicited_act_immune_to_violence :=
    (stepActus petrusViator true false).personId = petrusViator.personId
  q6a4_elicited_act_impossible_to_coerce :=
    (stepActus paulusViator false false).personId = paulusViator.personId
  q6a4_commanded_exterior_act_coercible :=
    paulusViator.statusViae = StatusViae.inVia
  q6a5_violence_extrinsic_no_patient_contribution :=
    (stepActus petrusViator true false).characters = petrusViator.characters
  q6a5_violence_causes_involuntary_simpliciter_excludes_voluntary :=
    RespectusVoluntarii.cognitioImperfectaFinis ≠ RespectusVoluntarii.exConcupiscentia
  q6a6_fear_not_violence_voluntary_simpliciter_hic_et_nunc :=
    RespectusVoluntarii.abstracteExtraCircumstantias ≠ RespectusVoluntarii.exConcupiscentia
  q6a6_fear_involuntary_secundum_quid_abstracte :=
    RespectusVoluntarii.abstracteExtraCircumstantias ≠ RespectusVoluntarii.quoadActumIgnoratum
  q6a7_concupiscence_with_reason_increases_voluntariness :=
    RespectusVoluntarii.exConcupiscentia ≠ RespectusVoluntarii.quoadActumIgnoratum
  q6a7_concupiscence_removing_reason_excludes_actusHumanus :=
    omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis
  q6a8_ignorantia_concomitans_non_voluntarium :=
    directRespQ6A8 .obj1 = .concomitans
  q6a8_ignorantia_consequens_voluntary_in_cause_secundum_quid :=
    directRespQ6A8 .obj2 = .consequens
  q6a8_ignorantia_antecedens_involuntary_simpliciter :=
    directRespQ6A8 .obj3 = .antecedens
  q7a1_circumstance_extra_substantiam_attingit_actum :=
    omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens
  q7a1_circumstance_accidens_inhaerens :=
    omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  q7a2_theologus_attends_circumstances :=
    petrusViator.personId = 1
  q7a2_three_reasons_beatitudo_bonitas_meritum :=
    paulusViator.personId = 2
  q7a3_aristotle_eight_circumstances_exhaustive :=
    ∀ s : SpeciesCircumstantiae, s ≠ .quid → enumerataInEthicaIII s = true
  q7a3_tully_seven_harmonization_sound :=
    inIndiceTulliano .circaQuid = inIndiceTulliano .quid
  q7a4_cur_principalissima_gives_moral_species_from_end :=
    priorCircumstantia .cur .circaQuid
  q7a4_circa_quid_secunda_principalis_from_object :=
    sedesCircumstantiae .circaQuid = .causaMaterialisObiectum
  q8a1_will_tends_to_true_or_apparent_good :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  q8a1_will_excludes_evil_per_se :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  q8a2_potentia_extends_to_end_and_means :=
    sedesCircumstantiae .cur = .causaFinalis
  q8a2_actus_proprius_end_electio_means_largo_modo :=
    sedesCircumstantiae .quibusAuxiliis = .causaInstrumentalis
  q8a3_end_can_be_willed_without_means :=
    rankCircumstantiae .cur = 0
  q8a3_means_qua_means_presupposes_end :=
    rankCircumstantiae .circaQuid = 1
  q8a3_means_for_end_by_single_act :=
    (stepGratia paulusViator).personId = paulusViator.personId
  q9a1_intellect_moves_will_quoad_specificationem_only :=
    ModusMotionisVoluntatis.quoadSpecificationem ≠ ModusMotionisVoluntatis.quoadExercitium
  q9a1_will_moves_intellect_quoad_exercitium :=
    ModusMotionisVoluntatis.quoadExercitium ≠ ModusMotionisVoluntatis.quoadSpecificationem
  q9a2_sensitive_appetite_not_direct_or_per_se :=
    omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta
  q9a2_sensitive_appetite_indirect_ex_obiecto_conveniens :=
    omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus .speciesEucharisticaSineSubiecto
  q9a3_no_self_motion_secundum_idem :=
    omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q9a3_self_motion_means_via_end_and_consilium :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  q9a4_not_always_in_act_no_infinite_regress :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  q9a4_first_motion_requires_exterior_principle_exercitium :=
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  q9a5_celestial_body_no_direct_or_necessitating_motion :=
    omega0Ontologia.gradus .panisSubstantia ≠ omega0Ontologia.gradus .deusActusPurus
  q9a5_celestial_body_only_per_accidens_via_body_and_sense :=
    omega0Ontologia.materiaPrima (.homo petrusViator)
  q9a6_only_actus_purus_moves_interiorly_quoad_exercitium :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q9a6_no_creature_moves_will_interiorly_quoad_exercitium :=
    omega0Ontologia.gradus .angelusMichael ≠ GradusEntis.actusPurusDeus
  q10a1_will_moved_naturally_to_bonum_in_communi :=
    omega0Ontologia.formaSubstantialis (.homo paulusViator)
  q10a1_natural_motion_excludes_violence :=
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  q10a2_no_object_necessitates_exercitium_in_via :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  q10a2_complete_good_suppositional_necessity_specification :=
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus
  q10a2_particular_good_no_necessity_absolute_or_spec :=
    ∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p
  q10a3_lower_appetite_no_necessity_with_reason :=
    paulusViator.personId ≠ petrusViator.personId
  q10a3_passion_binding_reason_drops_to_actusHominis :=
    GenusActus.actusHominis ≠ GenusActus.actusHumanus
  q10a4_god_preserves_nature_moves_without_violence :=
    (stepGratia paulusViator).characters = paulusViator.characters
  q10a4_efficacious_motion_preserves_contingency_not_absolute_nec :=
    (stepGratia paulusViator).statusViae = StatusViae.inVia
  disputatio_q6a8_sound := disputatio_I_II_q6_a8.numRes = 0
  disputatio_q8a1_sound := disputatio_I_II_q8_a1.numObj = 3
  disputatio_q8a3_sound := disputatio_I_II_q8_a3.numRes = 4
  ip := defaultIP

/-! ### Mutant 1: `OBJ_I_II_q6_a6_fear_involuntary_simpliciter` -/

/-- Objection position (`ST I-II, q. 6, a. 6`, obj. 1–3): fear is equivalent to violence and renders acts involuntary *simpliciter*. -/
def OBJ_I_II_q6_a6_fear_involuntary_simpliciter (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ¬ M.q6a6_fear_not_violence_voluntary_simpliciter_hic_et_nunc

theorem OBJ_I_II_q6_a6_fear_involuntary_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_II_q6_a6_fear_involuntary_simpliciter M := by
  intro M hB hMut
  exact hMut (thm_I_II_q6_a6 M hB).1

theorem OBJ_I_II_q6_a6_fear_involuntary_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q6_a6_fear_involuntary_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with q6a6_fear_not_violence_voluntary_simpliciter_hic_et_nunc := False },
    id, ?_⟩
  intro hB
  exact (thm_I_II_q6_a6 _ hB).1

/-! ### Mutant 2: `OBJ_I_II_q6_a8_antecedent_ignorance_not_involuntary` -/

/-- Counter-position denying that non-voluntary causal antecedent ignorance produces involuntariness *simpliciter* (`ST I-II, q. 6, a. 8`). -/
def OBJ_I_II_q6_a8_antecedent_ignorance_not_involuntary (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ¬ M.q6a8_ignorantia_antecedens_involuntary_simpliciter

theorem OBJ_I_II_q6_a8_antecedent_ignorance_not_involuntary_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_II_q6_a8_antecedent_ignorance_not_involuntary M := by
  intro M hB hMut
  exact hMut (thm_I_II_q6_a8 M hB).2.2.1

theorem OBJ_I_II_q6_a8_antecedent_ignorance_not_involuntary_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q6_a8_antecedent_ignorance_not_involuntary M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with q6a8_ignorantia_antecedens_involuntary_simpliciter := False },
    id, ?_⟩
  intro hB
  exact (thm_I_II_q6_a8 _ hB).2.2.1

/-! ### Mutant 3: `OBJ_I_II_q7_a4_cur_not_principalissima` -/

/-- Objection position (`ST I-II, q. 7, a. 4`, obj. 1–2): denying that *cur* (final cause) is the most principal circumstance giving moral species. -/
def OBJ_I_II_q7_a4_cur_not_principalissima (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ¬ M.q7a4_cur_principalissima_gives_moral_species_from_end

theorem OBJ_I_II_q7_a4_cur_not_principalissima_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_II_q7_a4_cur_not_principalissima M := by
  intro M hB hMut
  exact hMut (thm_I_II_q7_a4 M hB).1

theorem OBJ_I_II_q7_a4_cur_not_principalissima_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q7_a4_cur_not_principalissima M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with q7a4_cur_principalissima_gives_moral_species_from_end := False },
    id, ?_⟩
  intro hB
  exact (thm_I_II_q7_a4 _ hB).1

/-! ### Mutant 4: `MUT_manichaean_evil_per_se_willed` -/

/-- Historical counter-position (`ST I-II, q. 8, a. 1`, obj. 1–3): holding that the will can tend to evil *per se* rather than solely *sub ratione boni*. -/
def MUT_manichaean_evil_per_se_willed (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ¬ M.q8a1_will_excludes_evil_per_se

theorem MUT_manichaean_evil_per_se_willed_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_manichaean_evil_per_se_willed M := by
  intro M hB hMut
  exact hMut (thm_I_II_q8_a1 M hB).2.1

theorem MUT_manichaean_evil_per_se_willed_counterfeit_sat :
    ∃ M_counter, MUT_manichaean_evil_per_se_willed M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with q8a1_will_excludes_evil_per_se := False },
    id, ?_⟩
  intro hB
  exact (thm_I_II_q8_a1 _ hB).2.1

/-! ### Mutant 5: `MUT_astrological_celestial_determinism` -/

/-- Historical astrological determinism (`ST I-II, q. 9, a. 5`): asserting that heavenly bodies move or necessitate the human will directly. -/
def MUT_astrological_celestial_determinism (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ¬ M.q9a5_celestial_body_no_direct_or_necessitating_motion

theorem MUT_astrological_celestial_determinism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_astrological_celestial_determinism M := by
  intro M hB hMut
  exact hMut ((thm_I_II_q9_a5 M hB).1 ModernDetachedCosmology).1

theorem MUT_astrological_celestial_determinism_counterfeit_sat :
    ∃ M_counter, MUT_astrological_celestial_determinism M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with q9a5_celestial_body_no_direct_or_necessitating_motion := False },
    id, ?_⟩
  intro hB
  exact ((thm_I_II_q9_a5 _ hB).1 ModernDetachedCosmology).1

/-! ### Mutant 5b: `MUT_q9a5_celestial_per_accidens_denied_under_ptolemaic` -/

/-- Counter-position denying *per accidens* celestial bodily influence even under Aristotelian/Ptolemaic celestial motion. -/
def MUT_q9a5_celestial_per_accidens_denied_under_ptolemaic
    (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
  ¬ M.q9a5_celestial_body_only_per_accidens_via_body_and_sense

theorem MUT_q9a5_celestial_per_accidens_denied_under_ptolemaic_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q9a5_celestial_per_accidens_denied_under_ptolemaic M := by
  intro M hB hMut
  exact hMut.2 (((thm_I_II_q9_a5 M hB).1 AristotelianPtolemaicCosmology).2.1 hMut.1)

theorem MUT_q9a5_celestial_per_accidens_denied_under_ptolemaic_counterfeit_sat :
    ∃ M_counter, MUT_q9a5_celestial_per_accidens_denied_under_ptolemaic M_counter ∧
      ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with q9a5_celestial_body_only_per_accidens_via_body_and_sense := False },
    ⟨trivial, id⟩, ?_⟩
  intro hB
  exact ((thm_I_II_q9_a5 _ hB).1 AristotelianPtolemaicCosmology).2.1 trivial

/-! ### Mutant 6: `OBJ_I_II_q10_a4_divine_motion_destroys_contingency` -/

/-- Objection position / hard determinism (`ST I-II, q. 10, a. 4`, obj. 1–3): denying that efficacious divine motion preserves contingency and freedom. -/
def OBJ_I_II_q10_a4_divine_motion_destroys_contingency (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ¬ M.q10a4_efficacious_motion_preserves_contingency_not_absolute_nec

theorem OBJ_I_II_q10_a4_divine_motion_destroys_contingency_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_II_q10_a4_divine_motion_destroys_contingency M := by
  intro M hB hMut
  exact hMut (thm_I_II_q10_a4 M hB).2.1

theorem OBJ_I_II_q10_a4_divine_motion_destroys_contingency_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q10_a4_divine_motion_destroys_contingency M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with q10a4_efficacious_motion_preserves_contingency_not_absolute_nec := False },
    id, ?_⟩
  intro hB
  exact (thm_I_II_q10_a4 _ hB).2.1

/-! ### Mutant 7: `MUT_bijective_disputatio_q6a8` -/

/-- Structural mutant collapsing the direct-`respondeo` non-bijective Disputatio graph of `I-II.q6.a8`. -/
def MUT_bijective_disputatio_q6a8 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ¬ M.disputatio_q6a8_sound

theorem MUT_bijective_disputatio_q6a8_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_bijective_disputatio_q6a8 M := by
  intro M hB hMut
  exact hMut (thm_I_II_q6_a8 M hB).2.2.2.1

theorem MUT_bijective_disputatio_q6a8_counterfeit_sat :
    ∃ M_counter, MUT_bijective_disputatio_q6a8 M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with disputatio_q6a8_sound := False },
    id, ?_⟩
  intro hB
  exact (thm_I_II_q6_a8 _ hB).2.2.2.1

/-! ### Mutant 8: `MUT_suspended_implicit_premises` -/

/-- Structural mutant withholding all five isolated Scholastic bridge premises (`IP-0061`..`IP-0065`). -/
def MUT_suspended_implicit_premises (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.ip = suspendedIP

theorem MUT_suspended_implicit_premises_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_suspended_implicit_premises M := by
  intro M hB hMut
  exact suspended_ip_refutes_respondeoBody M hMut hB

theorem MUT_suspended_implicit_premises_counterfeit_sat :
    ∃ M_counter, MUT_suspended_implicit_premises M_counter ∧ ¬ RespondeoBody M_counter :=
  ⟨{ counterfeitBase with ip := suspendedIP }, rfl, suspended_ip_refutes_respondeoBody _ rfl⟩

end FormalSumma.Mutants.I_II_Q06_Q10_DeActibusHumanisMutants
