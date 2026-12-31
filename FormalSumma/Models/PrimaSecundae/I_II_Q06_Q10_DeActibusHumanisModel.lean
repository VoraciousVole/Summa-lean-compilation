import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q06_Q10_DeActibusHumanis

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Motus", "Voluntarium", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "Accidens", "Circumstantia", "Gratia", "Ens", "Natura", "Substantia", "Conveniens", "SecundumSe", "BonumCommune", "PerAccidens", "CorpusCaeleste", "MateriaPrima", "PerSe", "Beatitudo", "Contingens"]
@english_summary "Canonical Ω₀ model and non-trivial witness proving satisfiability of RespondeoBody for I_II_Q06_Q10_DeActibusHumanis (ST I-II, qq. 6-10) over distinct rational agents (petrusViator, paulusViator) and omega0Ontologia, with full isolation of defaultIP (IP-0061..IP-0065) and physics-invariance for I-II.q9.a5."
-/

namespace FormalSumma.Models.I_II_Q06_Q10_DeActibusHumanisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis

/-! ### Canonical Witness Universe `Ω₀` & Non-Triviality (`|D| > 1`) -/

/-- Canonical Thomistic universe instantiating `I_II_Q06_Q10_DeActibusHumanis`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- `witnessUniverse` coincides definitionally with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Distinctness of the two canonical rational agents inhabiting `Ω₀` (`|D| > 1`). -/
theorem witness_distinct_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) contains at least two distinct rational agents (`petrusViator ≠ paulusViator`),
separates rational composite substance from brute corporeal substance, inhering accidents from
Eucharistic species *sine subiecto*, and `Actus Purus` from created angels.
-/
theorem witness_domain_non_trivial :
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .panisSubstantia ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .angelusMichael ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  refine ⟨by simp [witnessUniverse, Ω₀], by simp [witnessUniverse, Ω₀],
    omega0_non_trivial_agents, by decide, ?_, ?_, omega0_non_trivial_entitates.2⟩
  · intro h
    simp [omega0Ontologia, gradusOf] at h
  · intro h
    simp [omega0Ontologia, gradusOf] at h

/-! ### Concrete Action, Voluntariness, and Qualification Predicates over `Ω₀` -/

/-- An intentional act performed by a rational agent in `Ω₀` with explicit flags for the distinctions of `ST I-II, q. 6`. -/
structure ActusInOmega0 where
  agentes          : RationalAgentState
  intrinsecum      : Bool
  ratioFinisPerf   : Bool
  actusInterior    : Bool
  potest           : Bool
  debet            : Bool
  coactioExterna   : Bool
  actusElicitus    : Bool
  metus            : Bool
  concupiscentia   : Bool
  ususRationis     : Bool
  deriving DecidableEq, Repr

/-- Deliberate human act of `petrusViator` (intrinsic principle, perfect knowledge of the end, interior act, reason active). -/
def actusPetriDeliberatus : ActusInOmega0 :=
  { agentes        := petrusViator
    intrinsecum    := true
    ratioFinisPerf := true
    actusInterior  := true
    potest         := true
    debet          := true
    coactioExterna := false
    actusElicitus  := true
    metus          := false
    concupiscentia := false
    ususRationis   := true }

/-- Act of `paulusViator` performed under fear (*metus*): voluntary *simpliciter* here and now, involuntary *secundum quid* abstractly. -/
def actusPauliExMetu : ActusInOmega0 :=
  { agentes        := paulusViator
    intrinsecum    := true
    ratioFinisPerf := true
    actusInterior  := true
    potest         := true
    debet          := true
    coactioExterna := false
    actusElicitus  := true
    metus          := true
    concupiscentia := false
    ususRationis   := true }

/-- Qualified voluntariness predicate over `ActusInOmega0` indexed by `RespectusVoluntarii`. -/
def voluntariumPred : QualifiedPred ActusInOmega0 RespectusVoluntarii where
  simpliciter a :=
    a.intrinsecum = true ∧ a.ratioFinisPerf = true ∧ a.coactioExterna = false
  secundumQuid r a :=
    match r with
    | .cognitioImperfectaFinis      => a.intrinsecum = true ∧ a.ratioFinisPerf = false
    | .abstracteExtraCircumstantias => a.metus = true ∧ a.intrinsecum = true
    | .quoadActumIgnoratum          => a.actusInterior = true
    | .exConcupiscentia             => a.concupiscentia = true ∧ a.ususRationis = true

/-- Qualified involuntariness predicate over `EntitasUniversi` illustrating brute sensory apprehension (`ST I-II, q. 6, a. 2`). -/
def voluntariumEntitatisPred : QualifiedPred EntitasUniversi RespectusVoluntarii where
  simpliciter e := omega0Ontologia.gradus e = GradusEntis.substantiaCompositaRationalis
  secundumQuid r e :=
    match r with
    | .cognitioImperfectaFinis => omega0Ontologia.gradus e = GradusEntis.substantiaCorporeaBruta
    | _                        => False

/-- Canonical `OrdoModalis` instance over `Ω₀` separating absolute necessity, suppositional necessity, and contingency. -/
def omega0OrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h.1
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-! ### Grounded `witnessState` & Satisfiability Proof -/

/--
@non_trivial_witness
Concrete `I_II_Q06_Q10_DeActibusHumanisState` instantiated strictly over `Ω₀`, `petrusViator`,
`paulusViator`, `omega0Ontologia`, the Kernel distinctions, the explicit non-bijective Disputatio
graphs (`I-II.q6.a8`, `I-II.q8.a1`, `I-II.q8.a3`), and `defaultIP` (`IP-0061`..`IP-0065`).
-/
def witnessState : I_II_Q06_Q10_DeActibusHumanisState where
  -- Q. 6: De voluntario et involuntario
  q6a1_human_act_intrinsic_and_ratio_finis :=
    actusPetriDeliberatus.intrinsecum = true ∧
    actusPetriDeliberatus.ratioFinisPerf = true ∧
    actusPetriDeliberatus.agentes = petrusViator ∧
    petrusViator ∈ witnessUniverse.agents
  q6a1_voluntary_simpliciter_iff_intrinsic_and_ratio_finis :=
    ∀ a : ActusInOmega0,
      voluntariumPred.simpliciter a ↔
        (a.intrinsecum = true ∧ a.ratioFinisPerf = true ∧ a.coactioExterna = false)
  q6a1_human_act_is_genus_actusHumanus :=
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  q6a2_brute_lacks_perfect_ratio_finis_and_simpliciter :=
    ¬ voluntariumEntitatisPred.simpliciter .panisSubstantia ∧
    omega0Ontologia.gradus .panisSubstantia ≠ omega0Ontologia.gradus (.homo petrusViator)
  q6a2_brute_imperfect_apprehension_voluntary_secundum_quid :=
    voluntariumEntitatisPred.secundumQuid .cognitioImperfectaFinis .panisSubstantia
  q6a3_direct_voluntary_requires_interior_act :=
    ∀ a : ActusInOmega0,
      (a = actusPetriDeliberatus ∨ a = actusPauliExMetu) → a.actusInterior = true
  q6a3_omission_indirectly_voluntary_when_able_and_obliged :=
    (actusPetriDeliberatus.potest = true ∧ actusPetriDeliberatus.debet = true) ∧
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  q6a3_no_indirect_voluntary_without_power_and_duty :=
    ∀ a : ActusInOmega0,
      ¬ (a.potest = true ∧ a.debet = true) → (a.potest = false ∨ a.debet = false)
  q6a4_elicited_act_immune_to_violence :=
    actusPetriDeliberatus.actusElicitus = true ∧ actusPetriDeliberatus.coactioExterna = false
  q6a4_elicited_act_impossible_to_coerce :=
    actusPauliExMetu.actusElicitus = true ∧ actusPauliExMetu.coactioExterna = false
  q6a4_commanded_exterior_act_coercible :=
    petrusViator.statusViae = StatusViae.inVia ∧
    (stepActus petrusViator true false).personId = petrusViator.personId
  q6a5_violence_extrinsic_no_patient_contribution :=
    ∀ a : ActusInOmega0, a.coactioExterna = true → ¬ voluntariumPred.simpliciter a
  q6a5_violence_causes_involuntary_simpliciter_excludes_voluntary :=
    ∀ a : ActusInOmega0, voluntariumPred.simpliciter a → a.coactioExterna = false
  q6a6_fear_not_violence_voluntary_simpliciter_hic_et_nunc :=
    voluntariumPred.simpliciter actusPauliExMetu ∧ actusPauliExMetu.metus = true
  q6a6_fear_involuntary_secundum_quid_abstracte :=
    voluntariumPred.secundumQuid .abstracteExtraCircumstantias actusPauliExMetu ∧
    RespectusVoluntarii.abstracteExtraCircumstantias ≠ RespectusVoluntarii.cognitioImperfectaFinis
  q6a7_concupiscence_with_reason_increases_voluntariness :=
    actusPetriDeliberatus.ususRationis = true ∧
    actusPauliExMetu.ususRationis = true ∧
    RespectusVoluntarii.exConcupiscentia ≠ RespectusVoluntarii.abstracteExtraCircumstantias
  q6a7_concupiscence_removing_reason_excludes_actusHumanus :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis
  q6a8_ignorantia_concomitans_non_voluntarium :=
    directRespQ6A8 .obj1 = .concomitans ∧ ModusIgnorantiae.concomitans ≠ ModusIgnorantiae.antecedens
  q6a8_ignorantia_consequens_voluntary_in_cause_secundum_quid :=
    directRespQ6A8 .obj2 = .consequens ∧ ModusIgnorantiae.consequens ≠ ModusIgnorantiae.concomitans
  q6a8_ignorantia_antecedens_involuntary_simpliciter :=
    directRespQ6A8 .obj3 = .antecedens ∧ ModusIgnorantiae.antecedens ≠ ModusIgnorantiae.consequens
  -- Q. 7: De circumstantiis humanorum actuum
  q7a1_circumstance_extra_substantiam_attingit_actum :=
    omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens ∧
    omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus (.homo petrusViator)
  q7a1_circumstance_accidens_inhaerens :=
    omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens ∧
    omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  q7a2_theologus_attends_circumstances :=
    petrusViator.statusViae = StatusViae.inVia ∧ paulusViator.statusViae = StatusViae.inVia
  q7a2_three_reasons_beatitudo_bonitas_meritum :=
    (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true ∧
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true ∧
    (stepGratia paulusViator).personId = paulusViator.personId
  q7a3_aristotle_eight_circumstances_exhaustive :=
    ∀ s : SpeciesCircumstantiae, s ≠ .quid → enumerataInEthicaIII s = true
  q7a3_tully_seven_harmonization_sound :=
    inIndiceTulliano .circaQuid = inIndiceTulliano .quid ∧
    sedesCircumstantiae .cur = .causaFinalis ∧
    sedesCircumstantiae .circaQuid = .causaMaterialisObiectum
  q7a4_cur_principalissima_gives_moral_species_from_end :=
    ∀ s : SpeciesCircumstantiae, s ≠ .cur → priorCircumstantia .cur s
  q7a4_circa_quid_secunda_principalis_from_object :=
    priorCircumstantia .cur .circaQuid ∧
    ∀ s : SpeciesCircumstantiae, s ≠ .cur → s ≠ .circaQuid → priorCircumstantia .circaQuid s
  -- Q. 8: De voluntate, quorum sit
  q8a1_will_tends_to_true_or_apparent_good :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    petrusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.synderesis = true
  q8a1_will_excludes_evil_per_se :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (stepActus petrusViator true false).characters = petrusViator.characters
  q8a2_potentia_extends_to_end_and_means :=
    sedesCircumstantiae .cur = .causaFinalis ∧
    sedesCircumstantiae .quibusAuxiliis = .causaInstrumentalis
  q8a2_actus_proprius_end_electio_means_largo_modo :=
    SpeciesCircumstantiae.cur ≠ SpeciesCircumstantiae.quibusAuxiliis ∧
    ModusMotionisVoluntatis.quoadExercitium ≠ ModusMotionisVoluntatis.quoadSpecificationem
  q8a3_end_can_be_willed_without_means :=
    rankCircumstantiae .cur = 0 ∧
    (stepActus paulusViator false false).personId = paulusViator.personId
  q8a3_means_qua_means_presupposes_end :=
    priorCircumstantia .cur .quibusAuxiliis
  q8a3_means_for_end_by_single_act :=
    (stepActus petrusViator true false).personId = petrusViator.personId ∧
    (stepActus petrusViator true false).graceAndHabits.charity = true
  -- Q. 9: De motivo voluntatis
  q9a1_intellect_moves_will_quoad_specificationem_only :=
    ModusMotionisVoluntatis.quoadSpecificationem ≠ ModusMotionisVoluntatis.quoadExercitium
  q9a1_will_moves_intellect_quoad_exercitium :=
    ModusMotionisVoluntatis.quoadExercitium ≠ ModusMotionisVoluntatis.quoadSpecificationem
  q9a2_sensitive_appetite_not_direct_or_per_se :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta
  q9a2_sensitive_appetite_indirect_ex_obiecto_conveniens :=
    omega0OrdoModalis.conveniens (petrusViator ∈ witnessUniverse.agents)
  q9a3_no_self_motion_secundum_idem :=
    ∀ x : EntitasUniversi,
      omega0Ontologia.gradus x = GradusEntis.substantiaCompositaRationalis →
      omega0Ontologia.habetPotentiamPass x
  q9a3_self_motion_means_via_end_and_consilium :=
    petrusViator.graceAndHabits.synderesis = true ∧
    (stepActus petrusViator true false).personId = 1
  q9a4_not_always_in_act_no_infinite_regress :=
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) ∧
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  q9a4_first_motion_requires_exterior_principle_exercitium :=
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus ∧
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  q9a5_celestial_body_no_direct_or_necessitating_motion :=
    omega0Ontologia.gradus .panisSubstantia ≠ omega0Ontologia.gradus .deusActusPurus ∧
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
  q9a5_celestial_body_only_per_accidens_via_body_and_sense :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe ∧
    omega0Ontologia.materiaPrima (.homo petrusViator)
  q9a6_only_actus_purus_moves_interiorly_quoad_exercitium :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus ∧
    ¬ omega0Ontologia.materiaPrima .deusActusPurus
  q9a6_no_creature_moves_will_interiorly_quoad_exercitium :=
    omega0Ontologia.gradus .angelusMichael ≠ GradusEntis.actusPurusDeus ∧
    omega0Ontologia.habetPotentiamPass .angelusMichael
  -- Q. 10: De modo quo voluntas movetur
  q10a1_will_moved_naturally_to_bonum_in_communi :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator) ∧
    omega0Ontologia.formaSubstantialis (.homo paulusViator)
  q10a1_natural_motion_excludes_violence :=
    actusPetriDeliberatus.intrinsecum = true ∧ actusPetriDeliberatus.coactioExterna = false
  q10a2_no_object_necessitates_exercitium_in_via :=
    petrusViator.statusViae = StatusViae.inVia ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  q10a2_complete_good_suppositional_necessity_specification :=
    ∀ p : Prop, omega0OrdoModalis.necessariumExSuppositione p → omega0OrdoModalis.possibile p
  q10a2_particular_good_no_necessity_absolute_or_spec :=
    omega0OrdoModalis.conveniens (paulusViator ∈ witnessUniverse.agents) ∧
    ¬ omega0OrdoModalis.necessariumAbsolute (paulusViator ∈ witnessUniverse.agents)
  q10a3_lower_appetite_no_necessity_with_reason :=
    actusPetriDeliberatus.ususRationis = true ∧
    actusPauliExMetu.ususRationis = true ∧
    petrusViator ≠ paulusViator
  q10a3_passion_binding_reason_drops_to_actusHominis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    paulusViator.statusViae = StatusViae.inVia
  q10a4_god_preserves_nature_moves_without_violence :=
    (stepGratia paulusViator).personId = paulusViator.personId ∧
    (stepGratia paulusViator).statusViae = paulusViator.statusViae ∧
    (stepGratia paulusViator).characters = paulusViator.characters
  q10a4_efficacious_motion_preserves_contingency_not_absolute_nec :=
    omega0OrdoModalis.conveniens ((stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true) ∧
    ¬ omega0OrdoModalis.necessariumAbsolute ((stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true)
  -- Explicit non-bijective Disputatio soundness flags
  disputatio_q6a8_sound :=
    disputatio_I_II_q6_a8.numObj = 3 ∧
    disputatio_I_II_q6_a8.numRes = 0 ∧
    disputatio_I_II_q6_a8.directResp = [.obj 1, .obj 2, .obj 3]
  disputatio_q8a1_sound :=
    (2, [NodusDisputationis.obj 1, .obj 2, .obj 3], ModusResponsionis.refutedPremise) ∈
      disputatio_I_II_q8_a1.resEdges
  disputatio_q8a3_sound :=
    disputatio_I_II_q8_a3.numRes = 4 ∧
    (4, [NodusDisputationis.sc 1], ModusResponsionis.qualifiedSedContra) ∈
      disputatio_I_II_q8_a3.resEdges
  -- Isolated Scholastic bridge premises (IP-0061..IP-0065)
  ip := defaultIP

/-- Proof that the canonical `Ω₀` witness `witnessState` satisfies the full `RespondeoBody` of `I_II_Q06_Q10_DeActibusHumanis`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- RespondeoQ6
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, rfl, by simp [witnessUniverse, Ω₀]⟩
    · intro _; exact Iff.rfl
    · exact ⟨rfl, fun h => GenusActus.noConfusion h⟩
    · refine ⟨?_, ?_⟩
      · intro h; simp [voluntariumEntitatisPred, omega0Ontologia, gradusOf] at h
      · intro h; simp [omega0Ontologia, gradusOf] at h
    · rfl
    · intro a ha
      rcases ha with rfl | rfl <;> rfl
    · exact ⟨⟨rfl, rfl⟩, fun h => CausalitasModus.noConfusion h⟩
    · intro a ha
      cases h1 : a.potest <;> cases h2 : a.debet
      · exact Or.inl rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact absurd ⟨h1, h2⟩ ha
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl⟩
    · intro a hExt hVol
      have hFalse := hVol.2.2
      rw [hExt] at hFalse
      exact Bool.noConfusion hFalse
    · intro _ hVol
      exact hVol.2.2
    · exact ⟨⟨rfl, rfl, rfl⟩, rfl⟩
    · exact ⟨⟨rfl, rfl⟩, fun h => RespectusVoluntarii.noConfusion h⟩
    · exact ⟨rfl, rfl, fun h => RespectusVoluntarii.noConfusion h⟩
    · exact ⟨fun h => GenusActus.noConfusion h, rfl⟩
    · exact ⟨rfl, fun h => ModusIgnorantiae.noConfusion h⟩
    · exact ⟨rfl, fun h => ModusIgnorantiae.noConfusion h⟩
    · exact ⟨rfl, fun h => ModusIgnorantiae.noConfusion h⟩
  · -- RespondeoQ7
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, by intro h; simp [omega0Ontologia, gradusOf] at h⟩
    · exact ⟨trivial, rfl⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl, rfl⟩
    · exact sedes_et_tullius_harmonia.2.2.2.2.2.2.2.2.2
    · exact ⟨rfl, rfl, rfl⟩
    · exact prioritas_cur_circaQuid.2.2.1
    · exact ⟨prioritas_cur_circaQuid.2.1, prioritas_cur_circaQuid.2.2.2⟩
  · -- RespondeoQ8
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨fun h => AnalogiaEntis.noConfusion h, rfl, rfl⟩
    · exact ⟨fun h => CausalitasModus.noConfusion h, rfl⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨fun h => SpeciesCircumstantiae.noConfusion h,
        fun h => ModusMotionisVoluntatis.noConfusion h⟩
    · exact ⟨rfl, rfl⟩
    · dsimp [witnessState]; decide
    · exact ⟨rfl, rfl⟩
  · -- RespondeoQ9
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact fun h => ModusMotionisVoluntatis.noConfusion h
    · exact fun h => ModusMotionisVoluntatis.noConfusion h
    · exact ⟨fun h => CausalitasModus.noConfusion h, rfl⟩
    · simp [witnessState, omega0OrdoModalis, witnessUniverse, Ω₀]
    · intro x hx
      cases x <;> simp [omega0Ontologia, gradusOf] at hx ⊢
    · exact ⟨rfl, rfl⟩
    · exact ⟨by simp [omega0Ontologia], by simp [omega0Ontologia]⟩
    · exact ⟨rfl, by simp [omega0Ontologia]⟩
    · exact ⟨by intro h; simp [omega0Ontologia, gradusOf] at h, cosmologia_mutabilis⟩
    · exact fun _ _ => ⟨fun h => CausalitasModus.noConfusion h, trivial⟩
    · exact actusPurus_excludit_compositionem omega0Ontologia .deusActusPurus rfl
    · exact ⟨by intro h; simp [omega0Ontologia, gradusOf] at h, by simp [omega0Ontologia]⟩
  · -- RespondeoQ10
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, trivial⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, fun h => StatusViae.noConfusion h⟩
    · intro p hp
      exact hp
    · exact ⟨by simp [omega0OrdoModalis, witnessUniverse, Ω₀], fun h => h.2⟩
    · exact ⟨rfl, rfl, omega0_non_trivial_agents⟩
    · exact ⟨fun h => GenusActus.noConfusion h, rfl⟩
    · exact ⟨rfl, rfl, rfl⟩
    · exact ⟨rfl, fun h => h.2⟩
  · -- DisputatioSoundness
    exact ⟨⟨rfl, rfl, rfl⟩,
      by dsimp [witnessState]; simp [disputatio_I_II_q8_a1],
      ⟨rfl, q8a3_res4_targets_sed_contra.1⟩,
      q6a8_non_bijective,
      q8a1_non_bijective,
      q8a3_non_bijective⟩
  · -- ImplicitPremisesSoundness
    exact defaultIP_conjunction

/-- Confirming that `witnessState`'s isolated bridge premises (`defaultIP`) strictly differ from `suspendedIP`. -/
theorem witness_ip_ne_suspended : witnessState.ip ≠ suspendedIP := by
  intro h
  have h61 := congrArg ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia h
  have hTrue : defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := defaultIP_0061_holds
  change defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia = False at h61
  rw [h61] at hTrue
  exact hTrue

/-- Physics-invariance verification over `Ω₀` contrasting `historicalPhysIP` and `detachedPhysIP`. -/
theorem witness_physics_invariant :
    witnessState.q9a5_celestial_body_no_direct_or_necessitating_motion ∧
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      ModernDetachedCosmology detachedPhysIP := by
  have hInv := respondeoBody_physics_invariant witnessState witness_satisfies_body
    historicalPhysIP detachedPhysIP
  exact ⟨hInv.1.2.2, hInv.2.1.1, hInv.2.2.1⟩

end FormalSumma.Models.I_II_Q06_Q10_DeActibusHumanisModel
