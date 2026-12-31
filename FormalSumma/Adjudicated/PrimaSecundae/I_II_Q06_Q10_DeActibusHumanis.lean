import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Motus", "Voluntarium", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "Accidens", "Circumstantia", "Gratia", "Ens", "Natura", "Substantia", "Conveniens", "SecundumSe", "BonumCommune", "PerAccidens", "CorpusCaeleste", "MateriaPrima", "PerSe", "Beatitudo", "Contingens"]
@english_summary "Adjudicated formalization of ST I-II, qq. 6-10 (I_II_Q06_Q10_DeActibusHumanis, 25 articles) reconciling competing specifications over an open state record with isolated Scholastic bridge premises (IP-0061..IP-0065), explicit non-bijective Disputatio graphs (I-II.q6.a8, I-II.q8.a1, I-II.q8.a3), and physics-invariance over PhysicalCosmology (I-II.q9.a5)."
-/

namespace FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis

/-! ### Domain Distinctions & Reconciled Taxonomies -/

/-- Qualifying respects (`secundum quid`) separating Scholastic senses of `voluntarium` and `involuntarium` (`ST I-II, q. 6`). -/
inductive RespectusVoluntarii where
  | cognitioImperfectaFinis
  | abstracteExtraCircumstantias
  | quoadActumIgnoratum
  | exConcupiscentia
  deriving DecidableEq, Repr

/-- Threefold relation of ignorance to the act of the will (`ST I-II, q. 6, a. 8`). -/
inductive ModusIgnorantiae where
  | concomitans
  | consequens
  | antecedens
  deriving DecidableEq, Repr

/-- Classical eightfold enumeration of circumstances (`ST I-II, q. 7, a. 3`, Ethics III harmonized with Cicero). -/
inductive SpeciesCircumstantiae where
  | quis
  | quid
  | circaQuid
  | ubi
  | quibusAuxiliis
  | cur
  | quomodo
  | quando
  deriving DecidableEq, Repr

/-- Structural seat of each circumstance relative to the act, its causes, or its effect (`ST I-II, q. 7, a. 3`). -/
inductive SedesCircumstantiae where
  | actusIpseMensura
  | actusIpseQualitas
  | causaFinalis
  | causaMaterialisObiectum
  | causaEfficiensPrincipalis
  | causaInstrumentalis
  | effectusActus
  deriving DecidableEq, Repr

/-- Structural seat classifier for `ST I-II, q. 7, a. 3`. -/
def sedesCircumstantiae : SpeciesCircumstantiae → SedesCircumstantiae
  | .quando         => .actusIpseMensura
  | .ubi            => .actusIpseMensura
  | .quomodo        => .actusIpseQualitas
  | .cur            => .causaFinalis
  | .circaQuid      => .causaMaterialisObiectum
  | .quis           => .causaEfficiensPrincipalis
  | .quibusAuxiliis => .causaInstrumentalis
  | .quid           => .effectusActus

/-- Folding of `circaQuid` into `quid`, reconciling Aristotle's eightfold list with Tully's sevenfold rhetorical list. -/
def inIndiceTulliano : SpeciesCircumstantiae → SpeciesCircumstantiae
  | .circaQuid => .quid
  | s          => s

/-- Indicator for the seven circumstances enumerated outside the substance (`quid`) in Ethics III. -/
def enumerataInEthicaIII : SpeciesCircumstantiae → Bool
  | .quid => false
  | _     => true

/-- Priority rank of circumstances (`ST I-II, q. 7, a. 4`): `cur` (0) > `circaQuid` (1) > remaining (2). -/
def rankCircumstantiae : SpeciesCircumstantiae → Nat
  | .cur       => 0
  | .circaQuid => 1
  | _          => 2

/-- Strict priority relation among circumstances induced by `rankCircumstantiae`. -/
def priorCircumstantia (s₁ s₂ : SpeciesCircumstantiae) : Prop :=
  rankCircumstantiae s₁ < rankCircumstantiae s₂

instance (s₁ s₂ : SpeciesCircumstantiae) : Decidable (priorCircumstantia s₁ s₂) :=
  inferInstanceAs (Decidable (rankCircumstantiae s₁ < rankCircumstantiae s₂))

/-- Twofold mode in which a power of the soul is moved (`ST I-II, q. 9, a. 1`). -/
inductive ModusMotionisVoluntatis where
  | quoadExercitium
  | quoadSpecificationem
  deriving DecidableEq, Repr

/-! ### Explicit Non-Bijective Disputatio Representation (`I-II.q6.a8`, `I-II.q8.a1`, `I-II.q8.a3`) -/

/-- Classification of Disputatio reply edges. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeoDischarge
  deriving DecidableEq, Repr

/-- Source node (objection or `sed contra`) targeted by a reply or directly by the `respondeo`. -/
inductive NodusDisputationis where
  | obj (n : Nat)
  | sc  (n : Nat)
  deriving DecidableEq, Repr

/-- Boolean predicate checking whether a Disputatio node is an objection rather than a `sed contra`. -/
def NodusDisputationis.isObj : NodusDisputationis → Bool
  | .obj _ => true
  | .sc _  => false

/-- Explicit many-to-many Disputatio reply graph for an article. -/
structure DisputatioGraph where
  numObj     : Nat
  numSc      : Nat
  numRes     : Nat
  resEdges   : List (Nat × List NodusDisputationis × ModusResponsionis)
  directResp : List NodusDisputationis
  deriving DecidableEq, Repr

/-- Structural condition for a bijective 1-to-1 reply-to-objection mapping without direct discharge or `sed contra` targets. -/
def isBijectiveDisputatio (g : DisputatioGraph) : Prop :=
  g.numRes = g.numObj ∧
  g.directResp = [] ∧
  ∀ e ∈ g.resEdges, e.2.1.length = 1 ∧ e.2.1.all NodusDisputationis.isObj = true

/-- Objections of `I-II.q6.a8` discharged directly in the `respondeo` (0 separate replies). -/
inductive ObjQ6A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Typed mapping linking each `I-II.q6.a8` objection to the ignorance mode discharging it directly in the `respondeo`. -/
def directRespQ6A8 : ObjQ6A8 → ModusIgnorantiae
  | .obj1 => .concomitans
  | .obj2 => .consequens
  | .obj3 => .antecedens

/-- Exact non-bijective Disputatio graph for `I-II.q6.a8`: 3 OBJs, 1 SC, 0 RES, direct `respondeo` to OBJ 1-3. -/
def disputatio_I_II_q6_a8 : DisputatioGraph :=
  { numObj     := 3
    numSc      := 1
    numRes     := 0
    resEdges   := []
    directResp := [.obj 1, .obj 2, .obj 3] }

/-- Exact non-bijective Disputatio graph for `I-II.q8.a1`: 3 OBJs, 1 SC, 3 RES, with `RES_2` refuting `OBJ_1`, `OBJ_2`, and `OBJ_3`. -/
def disputatio_I_II_q8_a1 : DisputatioGraph :=
  { numObj     := 3
    numSc      := 1
    numRes     := 3
    resEdges   := [ (1, [.obj 1], .refutedPremise)
                  , (2, [.obj 1, .obj 2, .obj 3], .refutedPremise)
                  , (3, [.obj 3], .refutedPremise) ]
    directResp := [] }

/-- Exact non-bijective Disputatio graph for `I-II.q8.a3`: 3 OBJs, 1 SC, 4 RES, with `RES_4` qualifying `SC_1`. -/
def disputatio_I_II_q8_a3 : DisputatioGraph :=
  { numObj     := 3
    numSc      := 1
    numRes     := 4
    resEdges   := [ (1, [.obj 1], .refutedPremise)
                  , (2, [.obj 2], .refutedPremise)
                  , (3, [.obj 3], .refutedPremise)
                  , (4, [.sc 1], .qualifiedSedContra) ]
    directResp := [] }

/-- `I-II.q6.a8` is strictly non-bijective (0 separate replies and 3 direct `respondeo` discharges). -/
theorem q6a8_non_bijective : ¬ isBijectiveDisputatio disputatio_I_II_q6_a8 := by
  intro h
  exact absurd h.1 (by decide)

/-- `I-II.q8.a1` is strictly non-bijective (`RES_2` maps one-to-many onto `OBJ_1`, `OBJ_2`, and `OBJ_3`). -/
theorem q8a1_non_bijective : ¬ isBijectiveDisputatio disputatio_I_II_q8_a1 := by
  intro h
  have h2 := h.2.2 (2, [.obj 1, .obj 2, .obj 3], .refutedPremise) (by simp [disputatio_I_II_q8_a1])
  exact absurd h2.1 (by decide)

/-- `I-II.q8.a3` is strictly non-bijective (4 replies for 3 objections, with `RES_4` qualifying `SC_1`). -/
theorem q8a3_non_bijective : ¬ isBijectiveDisputatio disputatio_I_II_q8_a3 := by
  intro h
  exact absurd h.1 (by decide)

/-- Moreover, `RES_4` of `I-II.q8.a3` specifically targets `SC_1` rather than an objection. -/
theorem q8a3_res4_targets_sed_contra :
    (4, [NodusDisputationis.sc 1], ModusResponsionis.qualifiedSedContra) ∈ disputatio_I_II_q8_a3.resEdges ∧
    NodusDisputationis.isObj (.sc 1) = false :=
  ⟨by simp [disputatio_I_II_q8_a3], rfl⟩

/-- Structural harmonization lemma verifying `ST I-II, q. 7, a. 3` (Ethics III and Tully's Rhetoric). -/
theorem sedes_et_tullius_harmonia :
    sedesCircumstantiae .quando = .actusIpseMensura ∧
    sedesCircumstantiae .ubi = .actusIpseMensura ∧
    sedesCircumstantiae .quomodo = .actusIpseQualitas ∧
    sedesCircumstantiae .cur = .causaFinalis ∧
    sedesCircumstantiae .circaQuid = .causaMaterialisObiectum ∧
    sedesCircumstantiae .quis = .causaEfficiensPrincipalis ∧
    sedesCircumstantiae .quibusAuxiliis = .causaInstrumentalis ∧
    sedesCircumstantiae .quid = .effectusActus ∧
    inIndiceTulliano .circaQuid = inIndiceTulliano .quid ∧
    (∀ s : SpeciesCircumstantiae, s ≠ .quid → enumerataInEthicaIII s = true) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro s hs
  cases s with
  | quid => exact absurd rfl hs
  | _ => rfl

/-- Strict priority ordering lemma verifying `ST I-II, q. 7, a. 4` (`cur` first, `circaQuid` second, irreflexive). -/
theorem prioritas_cur_circaQuid :
    (∀ s : SpeciesCircumstantiae, ¬ priorCircumstantia s s) ∧
    priorCircumstantia .cur .circaQuid ∧
    (∀ s : SpeciesCircumstantiae, s ≠ .cur → priorCircumstantia .cur s) ∧
    (∀ s : SpeciesCircumstantiae, s ≠ .cur → s ≠ .circaQuid → priorCircumstantia .circaQuid s) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro s
    cases s <;> decide
  · decide
  · intro s hs
    cases s with
    | cur => exact absurd rfl hs
    | _ => decide
  · intro s hcur hcirca
    cases s with
    | cur => exact absurd rfl hcur
    | circaQuid => exact absurd rfl hcirca
    | _ => decide

/-! ### Open State Record & Restrictive `RespondeoBody` -/

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Circumstantia", "Motus", "Ratio", "Natura", "Beatitudo", "Contingens"]
@english_summary "Open, mutable state record exposing atomic Prop fields for all doctrinal theses of ST I-II, qq. 6-10, explicit non-bijective Disputatio soundness flags, and the isolated implicit premises bundle (IP-0061..IP-0065) so an external verifier can instantiate the record over Omega0 and flip individual fields for mutant testing."
-/
structure I_II_Q06_Q10_DeActibusHumanisState where
  -- Q. 6: De voluntario et involuntario
  q6a1_human_act_intrinsic_and_ratio_finis : Prop
  q6a1_voluntary_simpliciter_iff_intrinsic_and_ratio_finis : Prop
  q6a1_human_act_is_genus_actusHumanus : Prop
  q6a2_brute_lacks_perfect_ratio_finis_and_simpliciter : Prop
  q6a2_brute_imperfect_apprehension_voluntary_secundum_quid : Prop
  q6a3_direct_voluntary_requires_interior_act : Prop
  q6a3_omission_indirectly_voluntary_when_able_and_obliged : Prop
  q6a3_no_indirect_voluntary_without_power_and_duty : Prop
  q6a4_elicited_act_immune_to_violence : Prop
  q6a4_elicited_act_impossible_to_coerce : Prop
  q6a4_commanded_exterior_act_coercible : Prop
  q6a5_violence_extrinsic_no_patient_contribution : Prop
  q6a5_violence_causes_involuntary_simpliciter_excludes_voluntary : Prop
  q6a6_fear_not_violence_voluntary_simpliciter_hic_et_nunc : Prop
  q6a6_fear_involuntary_secundum_quid_abstracte : Prop
  q6a7_concupiscence_with_reason_increases_voluntariness : Prop
  q6a7_concupiscence_removing_reason_excludes_actusHumanus : Prop
  q6a8_ignorantia_concomitans_non_voluntarium : Prop
  q6a8_ignorantia_consequens_voluntary_in_cause_secundum_quid : Prop
  q6a8_ignorantia_antecedens_involuntary_simpliciter : Prop
  -- Q. 7: De circumstantiis humanorum actuum
  q7a1_circumstance_extra_substantiam_attingit_actum : Prop
  q7a1_circumstance_accidens_inhaerens : Prop
  q7a2_theologus_attends_circumstances : Prop
  q7a2_three_reasons_beatitudo_bonitas_meritum : Prop
  q7a3_aristotle_eight_circumstances_exhaustive : Prop
  q7a3_tully_seven_harmonization_sound : Prop
  q7a4_cur_principalissima_gives_moral_species_from_end : Prop
  q7a4_circa_quid_secunda_principalis_from_object : Prop
  -- Q. 8: De voluntate, quorum sit
  q8a1_will_tends_to_true_or_apparent_good : Prop
  q8a1_will_excludes_evil_per_se : Prop
  q8a2_potentia_extends_to_end_and_means : Prop
  q8a2_actus_proprius_end_electio_means_largo_modo : Prop
  q8a3_end_can_be_willed_without_means : Prop
  q8a3_means_qua_means_presupposes_end : Prop
  q8a3_means_for_end_by_single_act : Prop
  -- Q. 9: De motivo voluntatis (with physics-invariant core for q9.a5)
  q9a1_intellect_moves_will_quoad_specificationem_only : Prop
  q9a1_will_moves_intellect_quoad_exercitium : Prop
  q9a2_sensitive_appetite_not_direct_or_per_se : Prop
  q9a2_sensitive_appetite_indirect_ex_obiecto_conveniens : Prop
  q9a3_no_self_motion_secundum_idem : Prop
  q9a3_self_motion_means_via_end_and_consilium : Prop
  q9a4_not_always_in_act_no_infinite_regress : Prop
  q9a4_first_motion_requires_exterior_principle_exercitium : Prop
  q9a5_celestial_body_no_direct_or_necessitating_motion : Prop
  q9a5_celestial_body_only_per_accidens_via_body_and_sense : Prop
  q9a6_only_actus_purus_moves_interiorly_quoad_exercitium : Prop
  q9a6_no_creature_moves_will_interiorly_quoad_exercitium : Prop
  -- Q. 10: De modo quo voluntas movetur
  q10a1_will_moved_naturally_to_bonum_in_communi : Prop
  q10a1_natural_motion_excludes_violence : Prop
  q10a2_no_object_necessitates_exercitium_in_via : Prop
  q10a2_complete_good_suppositional_necessity_specification : Prop
  q10a2_particular_good_no_necessity_absolute_or_spec : Prop
  q10a3_lower_appetite_no_necessity_with_reason : Prop
  q10a3_passion_binding_reason_drops_to_actusHominis : Prop
  q10a4_god_preserves_nature_moves_without_violence : Prop
  q10a4_efficacious_motion_preserves_contingency_not_absolute_nec : Prop
  -- Explicit non-bijective Disputatio soundness flags
  disputatio_q6a8_sound : Prop
  disputatio_q8a1_sound : Prop
  disputatio_q8a3_sound : Prop
  -- Isolated Scholastic / Aristotelian / Patristic bridge premises (IP-0061..IP-0065)
  ip : FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis.ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis

/-- Conjunction of all doctrinal fields for `ST I-II, q. 6` (*De voluntario et involuntario*). -/
def RespondeoQ6 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.q6a1_human_act_intrinsic_and_ratio_finis ∧
  M.q6a1_voluntary_simpliciter_iff_intrinsic_and_ratio_finis ∧
  M.q6a1_human_act_is_genus_actusHumanus ∧
  M.q6a2_brute_lacks_perfect_ratio_finis_and_simpliciter ∧
  M.q6a2_brute_imperfect_apprehension_voluntary_secundum_quid ∧
  M.q6a3_direct_voluntary_requires_interior_act ∧
  M.q6a3_omission_indirectly_voluntary_when_able_and_obliged ∧
  M.q6a3_no_indirect_voluntary_without_power_and_duty ∧
  M.q6a4_elicited_act_immune_to_violence ∧
  M.q6a4_elicited_act_impossible_to_coerce ∧
  M.q6a4_commanded_exterior_act_coercible ∧
  M.q6a5_violence_extrinsic_no_patient_contribution ∧
  M.q6a5_violence_causes_involuntary_simpliciter_excludes_voluntary ∧
  M.q6a6_fear_not_violence_voluntary_simpliciter_hic_et_nunc ∧
  M.q6a6_fear_involuntary_secundum_quid_abstracte ∧
  M.q6a7_concupiscence_with_reason_increases_voluntariness ∧
  M.q6a7_concupiscence_removing_reason_excludes_actusHumanus ∧
  M.q6a8_ignorantia_concomitans_non_voluntarium ∧
  M.q6a8_ignorantia_consequens_voluntary_in_cause_secundum_quid ∧
  M.q6a8_ignorantia_antecedens_involuntary_simpliciter

/-- Conjunction of all doctrinal fields for `ST I-II, q. 7` (*De circumstantiis humanorum actuum*). -/
def RespondeoQ7 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.q7a1_circumstance_extra_substantiam_attingit_actum ∧
  M.q7a1_circumstance_accidens_inhaerens ∧
  M.q7a2_theologus_attends_circumstances ∧
  M.q7a2_three_reasons_beatitudo_bonitas_meritum ∧
  M.q7a3_aristotle_eight_circumstances_exhaustive ∧
  M.q7a3_tully_seven_harmonization_sound ∧
  M.q7a4_cur_principalissima_gives_moral_species_from_end ∧
  M.q7a4_circa_quid_secunda_principalis_from_object

/-- Conjunction of all doctrinal fields for `ST I-II, q. 8` (*De voluntate, quorum sit*). -/
def RespondeoQ8 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.q8a1_will_tends_to_true_or_apparent_good ∧
  M.q8a1_will_excludes_evil_per_se ∧
  M.q8a2_potentia_extends_to_end_and_means ∧
  M.q8a2_actus_proprius_end_electio_means_largo_modo ∧
  M.q8a3_end_can_be_willed_without_means ∧
  M.q8a3_means_qua_means_presupposes_end ∧
  M.q8a3_means_for_end_by_single_act

/-- Conjunction of all doctrinal fields for `ST I-II, q. 9` (*De motivo voluntatis*). -/
def RespondeoQ9 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.q9a1_intellect_moves_will_quoad_specificationem_only ∧
  M.q9a1_will_moves_intellect_quoad_exercitium ∧
  M.q9a2_sensitive_appetite_not_direct_or_per_se ∧
  M.q9a2_sensitive_appetite_indirect_ex_obiecto_conveniens ∧
  M.q9a3_no_self_motion_secundum_idem ∧
  M.q9a3_self_motion_means_via_end_and_consilium ∧
  M.q9a4_not_always_in_act_no_infinite_regress ∧
  M.q9a4_first_motion_requires_exterior_principle_exercitium ∧
  M.q9a5_celestial_body_no_direct_or_necessitating_motion ∧
  (∀ C : PhysicalCosmology,
    C.motusOrbiumCaelestium → M.q9a5_celestial_body_only_per_accidens_via_body_and_sense) ∧
  M.q9a6_only_actus_purus_moves_interiorly_quoad_exercitium ∧
  M.q9a6_no_creature_moves_will_interiorly_quoad_exercitium

/-- Conjunction of all doctrinal fields for `ST I-II, q. 10` (*De modo quo voluntas movetur*). -/
def RespondeoQ10 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.q10a1_will_moved_naturally_to_bonum_in_communi ∧
  M.q10a1_natural_motion_excludes_violence ∧
  M.q10a2_no_object_necessitates_exercitium_in_via ∧
  M.q10a2_complete_good_suppositional_necessity_specification ∧
  M.q10a2_particular_good_no_necessity_absolute_or_spec ∧
  M.q10a3_lower_appetite_no_necessity_with_reason ∧
  M.q10a3_passion_binding_reason_drops_to_actusHominis ∧
  M.q10a4_god_preserves_nature_moves_without_violence ∧
  M.q10a4_efficacious_motion_preserves_contingency_not_absolute_nec

/-- Conjunction of the three explicit non-bijective Disputatio soundness requirements (`I-II.q6.a8`, `I-II.q8.a1`, `I-II.q8.a3`). -/
def DisputatioSoundness (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.disputatio_q6a8_sound ∧
  M.disputatio_q8a1_sound ∧
  M.disputatio_q8a3_sound ∧
  ¬ isBijectiveDisputatio disputatio_I_II_q6_a8 ∧
  ¬ isBijectiveDisputatio disputatio_I_II_q8_a1 ∧
  ¬ isBijectiveDisputatio disputatio_I_II_q8_a3

/-- Conjunction of all five isolated Scholastic bridge premises (`IP-0061`..`IP-0065`). -/
def ImplicitPremisesSoundness (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
  M.ip.ip_0062_analogia_circumstantiae_et_harmonia_tulliana ∧
  M.ip.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii ∧
  M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor ∧
  M.ip.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae

/-- Restrictive `RespondeoBody` conjoining all key doctrinal propositions (qq. 6-10), non-bijective Disputatio soundness, and all five isolated implicit premises (`IP-0061`..`IP-0065`). -/
def RespondeoBody (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  RespondeoQ6 M ∧
  RespondeoQ7 M ∧
  RespondeoQ8 M ∧
  RespondeoQ9 M ∧
  RespondeoQ10 M ∧
  DisputatioSoundness M ∧
  ImplicitPremisesSoundness M

/-- Suspending the isolated bridge premises (`suspendedIP`) strictly refutes `RespondeoBody`. -/
theorem suspended_ip_refutes_respondeoBody (M : I_II_Q06_Q10_DeActibusHumanisState)
    (hS : M.ip = suspendedIP) : ¬ RespondeoBody M := by
  intro hB
  have h61 := hB.2.2.2.2.2.2.1
  rw [hS] at h61
  exact h61

/-! ### Adjudicated Article Theorems (`I-II.q6.a1` .. `I-II.q10.a4`, 25 Articles) -/

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Ratio", "Simpliciter", "Natura"]
@english_summary "There must be voluntariness simpliciter in human acts, because rational agents act from an intrinsic principle with perfect knowledge of the end and of the proportion of the act to the end, separating actusHumanus from actusHominis."
-/
theorem thm_I_II_q6_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a1_human_act_intrinsic_and_ratio_finis ∧
    M.q6a1_voluntary_simpliciter_iff_intrinsic_and_ratio_finis ∧
    M.q6a1_human_act_is_genus_actusHumanus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, _, hIP⟩
  rcases hQ6 with ⟨h1, h2, h3, _⟩
  exact ⟨h1, h2, h3, fun h => GenusActus.noConfusion h, hIP.1⟩

/--
@provenance st_id="I-II.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Ratio", "Substantia"]
@english_summary "Irrational animals lack perfect knowledge of the ratio finis and therefore have no voluntariness simpliciter; they possess only voluntariness secundum quid through imperfect sensory apprehension of the end."
-/
theorem thm_I_II_q6_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a2_brute_lacks_perfect_ratio_finis_and_simpliciter ∧
    M.q6a2_brute_imperfect_apprehension_voluntary_secundum_quid ∧
    GradusEntis.substantiaCorporeaBruta ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∀ {α : Type} (P : QualifiedPred α RespectusVoluntarii) (x : α),
      ¬ P.simpliciter x →
      P.secundumQuid RespectusVoluntarii.cognitioImperfectaFinis x →
      ¬ P.simpliciter x ∧ P.secundumQuid RespectusVoluntarii.cognitioImperfectaFinis x) ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, _, hIP⟩
  rcases hQ6 with ⟨_, _, _, h1, h2, _⟩
  exact ⟨h1, h2, fun h => GradusEntis.noConfusion h,
    fun P x hNS hS => distinguo_simpliciter_secundumQuid P x .cognitioImperfectaFinis hNS hS, hIP.1⟩

/--
@provenance st_id="I-II.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Direct voluntariness requires an interior act of the will and cannot occur without any act; however, an omission without any interior or exterior act is indirectly voluntary when the agent can and ought to act, and not otherwise."
-/
theorem thm_I_II_q6_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a3_direct_voluntary_requires_interior_act ∧
    M.q6a3_omission_indirectly_voluntary_when_able_and_obliged ∧
    M.q6a3_no_indirect_voluntary_without_power_and_duty ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, _, hIP⟩
  rcases hQ6 with ⟨_, _, _, _, _, h1, h2, h3, _⟩
  exact ⟨h1, h2, h3, fun h => CausalitasModus.noConfusion h, hIP.1⟩

/--
@provenance st_id="I-II.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Imperium", "Motus", "Natura"]
@english_summary "Violence cannot be inflicted upon the elicited act of the will, which proceeds intrinsically from its own inclination; however, violence can impede commanded exterior acts exercised through bodily members."
-/
theorem thm_I_II_q6_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a4_elicited_act_immune_to_violence ∧
    M.q6a4_elicited_act_impossible_to_coerce ∧
    M.q6a4_commanded_exterior_act_coercible ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, _, hIP⟩
  rcases hQ6 with ⟨_, _, _, _, _, _, _, _, h1, h2, h3, _⟩
  exact ⟨h1, h2, h3, hIP.1⟩

/--
@provenance st_id="I-II.q6.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Simpliciter", "Natura"]
@english_summary "Because violence proceeds from an extrinsic principle with nothing contributed by the patient, it is directly opposed to the voluntary and causes involuntariness simpliciter."
-/
theorem thm_I_II_q6_a5 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a5_violence_extrinsic_no_patient_contribution ∧
    M.q6a5_violence_causes_involuntary_simpliciter_excludes_voluntary ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, _, hIP⟩
  rcases hQ6 with ⟨_, _, _, _, _, _, _, _, _, _, _, h1, h2, _⟩
  exact ⟨h1, h2, hIP.1⟩

/--
@provenance st_id="I-II.q6.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "SecundumSe"]
@english_summary "Fear does not constitute violence and does not cause involuntariness simpliciter: acts done from fear are voluntary simpliciter here and now and involuntary only secundum quid when considered abstractly outside present circumstances."
-/
theorem thm_I_II_q6_a6 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a6_fear_not_violence_voluntary_simpliciter_hic_et_nunc ∧
    M.q6a6_fear_involuntary_secundum_quid_abstracte ∧
    (∀ {α : Type} (P : QualifiedPred α RespectusVoluntarii) (x : α),
      ¬ P.simpliciter x →
      P.secundumQuid RespectusVoluntarii.abstracteExtraCircumstantias x →
      ¬ P.simpliciter x ∧ P.secundumQuid RespectusVoluntarii.abstracteExtraCircumstantias x) ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, _, hIP⟩
  rcases hQ6 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, _⟩
  exact ⟨h1, h2,
    fun P x hNS hS => distinguo_simpliciter_secundumQuid P x .abstracteExtraCircumstantias hNS hS, hIP.1⟩

/--
@provenance st_id="I-II.q6.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Ratio", "Simpliciter"]
@english_summary "Concupiscence does not cause involuntariness while the use of reason remains, but inclines the will from within and increases voluntariness; if it wholly destroys the use of reason, the resulting act ceases to be actusHumanus."
-/
theorem thm_I_II_q6_a7 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a7_concupiscence_with_reason_increases_voluntariness ∧
    M.q6a7_concupiscence_removing_reason_excludes_actusHumanus ∧
    RespectusVoluntarii.exConcupiscentia ≠ RespectusVoluntarii.abstracteExtraCircumstantias ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, _, hIP⟩
  rcases hQ6 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, _⟩
  exact ⟨h1, h2, fun h => RespectusVoluntarii.noConfusion h, fun h => GenusActus.noConfusion h, hIP.1⟩

/--
@provenance st_id="I-II.q6.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "Ratio"]
@english_summary "Non-bijective Disputatio (3 objections, 1 sed contra, 0 separate replies, direct respondeo discharge of OBJ_1..OBJ_3): concomitant ignorance yields non-voluntariness, consequent ignorance is voluntary in cause and involuntary only secundum quid, and non-voluntary causal antecedent ignorance yields involuntariness simpliciter."
-/
theorem thm_I_II_q6_a8 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q6a8_ignorantia_concomitans_non_voluntarium ∧
    M.q6a8_ignorantia_consequens_voluntary_in_cause_secundum_quid ∧
    M.q6a8_ignorantia_antecedens_involuntary_simpliciter ∧
    M.disputatio_q6a8_sound ∧
    disputatio_I_II_q6_a8.numObj = 3 ∧
    disputatio_I_II_q6_a8.numSc = 1 ∧
    disputatio_I_II_q6_a8.numRes = 0 ∧
    disputatio_I_II_q6_a8.directResp = [.obj 1, .obj 2, .obj 3] ∧
    directRespQ6A8 .obj1 = .concomitans ∧
    directRespQ6A8 .obj2 = .consequens ∧
    directRespQ6A8 .obj3 = .antecedens ∧
    ¬ isBijectiveDisputatio disputatio_I_II_q6_a8 ∧
    M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, hIP⟩
  rcases hQ6 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3⟩
  exact ⟨h1, h2, h3, hDisp.1, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hDisp.2.2.2.1, hIP.1⟩

/--
@provenance st_id="I-II.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Substantia", "Ens", "SecundumQuid"]
@english_summary "A circumstance stands outside the substance of a human act yet touches and modifies it, and therefore is an inhering accident (accidensInhaerens) retaining aptitude for its subject and actual inherence."
-/
theorem thm_I_II_q7_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q7a1_circumstance_extra_substantiam_attingit_actum ∧
    M.q7a1_circumstance_accidens_inhaerens ∧
    GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (c : U),
      O.gradus c = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum c ∧ O.inhaerentiaActualis c) ∧
    M.ip.ip_0062_analogia_circumstantiae_et_harmonia_tulliana := by
  rcases hB with ⟨_, hQ7, _, _, _, _, hIP⟩
  rcases hQ7 with ⟨h1, h2, _⟩
  exact ⟨h1, h2, fun h => GradusEntis.noConfusion h,
    fun O c hc => ⟨O.accidens_aptitudo c (Or.inl hc), O.inhaerens_actualis c hc⟩, hIP.2.1⟩

/--
@provenance st_id="I-II.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Beatitudo", "Voluntarium", "Ratio"]
@english_summary "Theologians must consider the circumstances of human acts because they bear on order to beatitude, moral goodness or malice, and voluntariness affecting merit or demerit."
-/
theorem thm_I_II_q7_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q7a2_theologus_attends_circumstances ∧
    M.q7a2_three_reasons_beatitudo_bonitas_meritum ∧
    M.ip.ip_0062_analogia_circumstantiae_et_harmonia_tulliana := by
  rcases hB with ⟨_, hQ7, _, _, _, _, hIP⟩
  rcases hQ7 with ⟨_, _, h1, h2, _⟩
  exact ⟨h1, h2, hIP.2.1⟩

/--
@provenance st_id="I-II.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Conveniens", "Ratio"]
@english_summary "The circumstances enumerated in Ethics III exhaustively classify conditions touching the act itself (ubi, quando, quomodo), its causes (cur, circa quid, quis, quibus auxiliis), and its effect or substance (quid), harmonizing Aristotle's eightfold list with Tully's sevenfold list by folding circaQuid into quid."
-/
theorem thm_I_II_q7_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q7a3_aristotle_eight_circumstances_exhaustive ∧
    M.q7a3_tully_seven_harmonization_sound ∧
    sedesCircumstantiae .quando = .actusIpseMensura ∧
    sedesCircumstantiae .ubi = .actusIpseMensura ∧
    sedesCircumstantiae .quomodo = .actusIpseQualitas ∧
    sedesCircumstantiae .cur = .causaFinalis ∧
    sedesCircumstantiae .circaQuid = .causaMaterialisObiectum ∧
    sedesCircumstantiae .quis = .causaEfficiensPrincipalis ∧
    sedesCircumstantiae .quibusAuxiliis = .causaInstrumentalis ∧
    sedesCircumstantiae .quid = .effectusActus ∧
    inIndiceTulliano .circaQuid = inIndiceTulliano .quid ∧
    (∀ s : SpeciesCircumstantiae, s ≠ .quid → enumerataInEthicaIII s = true) ∧
    M.ip.ip_0062_analogia_circumstantiae_et_harmonia_tulliana := by
  rcases hB with ⟨_, hQ7, _, _, _, _, hIP⟩
  rcases hQ7 with ⟨_, _, _, _, h1, h2, _⟩
  rcases sedes_et_tullius_harmonia with ⟨hq, hu, hqm, hcur, hca, hqs, hqa, hqd, htul, heth⟩
  exact ⟨h1, h2, hq, hu, hqm, hcur, hca, hqs, hqa, hqd, htul, heth, hIP.2.1⟩

/--
@provenance st_id="I-II.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Substantia", "Voluntarium", "Ratio"]
@english_summary "The most important circumstance is 'why' (cur, final cause motivating the will and giving moral species from the end), followed secondarily by 'in what the act consists' (circa quid, object/matter), strictly outranking all other circumstances."
-/
theorem thm_I_II_q7_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q7a4_cur_principalissima_gives_moral_species_from_end ∧
    M.q7a4_circa_quid_secunda_principalis_from_object ∧
    (∀ s : SpeciesCircumstantiae, ¬ priorCircumstantia s s) ∧
    priorCircumstantia .cur .circaQuid ∧
    (∀ s : SpeciesCircumstantiae, s ≠ .cur → priorCircumstantia .cur s) ∧
    (∀ s : SpeciesCircumstantiae, s ≠ .cur → s ≠ .circaQuid → priorCircumstantia .circaQuid s) ∧
    M.ip.ip_0062_analogia_circumstantiae_et_harmonia_tulliana := by
  rcases hB with ⟨_, hQ7, _, _, _, _, hIP⟩
  rcases hQ7 with ⟨_, _, _, _, _, _, h1, h2⟩
  rcases prioritas_cur_circaQuid with ⟨hirr, hcc, hcur, hcirca⟩
  exact ⟨h1, h2, hirr, hcc, hcur, hcirca, hIP.2.1⟩

/--
@provenance st_id="I-II.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "Conveniens", "PerSe", "PerAccidens"]
@english_summary "The will as rational appetite tends only to true or apparent good apprehended sub ratione boni, never to evil per se; non-bijective Disputatio records RES_2 refuting the common premise of OBJ_1, OBJ_2, and OBJ_3 alongside RES_1->OBJ_1 and RES_3->OBJ_3."
-/
theorem thm_I_II_q8_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q8a1_will_tends_to_true_or_apparent_good ∧
    M.q8a1_will_excludes_evil_per_se ∧
    M.disputatio_q8a1_sound ∧
    (1, [NodusDisputationis.obj 1], ModusResponsionis.refutedPremise) ∈ disputatio_I_II_q8_a1.resEdges ∧
    (2, [NodusDisputationis.obj 1, .obj 2, .obj 3], ModusResponsionis.refutedPremise) ∈ disputatio_I_II_q8_a1.resEdges ∧
    (3, [NodusDisputationis.obj 3], ModusResponsionis.refutedPremise) ∈ disputatio_I_II_q8_a1.resEdges ∧
    ¬ isBijectiveDisputatio disputatio_I_II_q8_a1 ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    M.ip.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii := by
  rcases hB with ⟨_, _, hQ8, _, _, hDisp, hIP⟩
  rcases hQ8 with ⟨h1, h2, _⟩
  exact ⟨h1, h2, hDisp.2.1,
    by simp [disputatio_I_II_q8_a1],
    by simp [disputatio_I_II_q8_a1],
    by simp [disputatio_I_II_q8_a1],
    hDisp.2.2.2.2.1,
    fun h => CausalitasModus.noConfusion h,
    fun h => AnalogiaEntis.noConfusion h,
    hIP.2.2.1⟩

/--
@provenance st_id="I-II.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "SecundumSe", "PerSe"]
@english_summary "As a power, voluntas extends to both end and means; as a proper act it regards the end in itself, while extending broadly through electio to means ordered to the end."
-/
theorem thm_I_II_q8_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q8a2_potentia_extends_to_end_and_means ∧
    M.q8a2_actus_proprius_end_electio_means_largo_modo ∧
    M.ip.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii := by
  rcases hB with ⟨_, _, hQ8, _, _, _, hIP⟩
  rcases hQ8 with ⟨_, _, h1, h2, _⟩
  exact ⟨h1, h2, hIP.2.2.1⟩

/--
@provenance st_id="I-II.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "PerSe", "Ratio"]
@english_summary "The will can tend to the end alone without the means, cannot will means qua means without willing the end, and wills means for the sake of the end in one single act; non-bijective Disputatio records 4 replies with RES_4 qualifying SC_1."
-/
theorem thm_I_II_q8_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q8a3_end_can_be_willed_without_means ∧
    M.q8a3_means_qua_means_presupposes_end ∧
    M.q8a3_means_for_end_by_single_act ∧
    M.disputatio_q8a3_sound ∧
    disputatio_I_II_q8_a3.numRes = 4 ∧
    (4, [NodusDisputationis.sc 1], ModusResponsionis.qualifiedSedContra) ∈ disputatio_I_II_q8_a3.resEdges ∧
    NodusDisputationis.isObj (.sc 1) = false ∧
    ¬ isBijectiveDisputatio disputatio_I_II_q8_a3 ∧
    M.ip.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii := by
  rcases hB with ⟨_, _, hQ8, _, _, hDisp, hIP⟩
  rcases hQ8 with ⟨_, _, _, _, h1, h2, h3⟩
  rcases q8a3_res4_targets_sed_contra with ⟨hEdge, hNotObj⟩
  exact ⟨h1, h2, h3, hDisp.2.2.1, rfl, hEdge, hNotObj, hDisp.2.2.2.2.2, hIP.2.2.1⟩

/--
@provenance st_id="I-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Voluntarium", "Imperium"]
@english_summary "The intellect moves the will quoad specificationem by presenting the apprehended good as object (and not quoad exercitium), whereas the will moves the intellect and other powers quoad exercitium actus."
-/
theorem thm_I_II_q9_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q9a1_intellect_moves_will_quoad_specificationem_only ∧
    M.q9a1_will_moves_intellect_quoad_exercitium ∧
    ModusMotionisVoluntatis.quoadExercitium ≠ ModusMotionisVoluntatis.quoadSpecificationem ∧
    M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := by
  rcases hB with ⟨_, _, _, hQ9, _, _, hIP⟩
  rcases hQ9 with ⟨h1, h2, _⟩
  exact ⟨h1, h2, fun h => ModusMotionisVoluntatis.noConfusion h, hIP.2.2.2.1⟩

/--
@provenance st_id="I-II.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "PerSe", "PerAccidens", "Conveniens", "Ratio"]
@english_summary "The sensitive appetite cannot move the will directly, per se, or quoad exercitium, yet can incline it per accidens ex obiecto insofar as passion alters how something appears conveniens."
-/
theorem thm_I_II_q9_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q9a2_sensitive_appetite_not_direct_or_per_se ∧
    M.q9a2_sensitive_appetite_indirect_ex_obiecto_conveniens ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := by
  rcases hB with ⟨_, _, _, hQ9, _, _, hIP⟩
  rcases hQ9 with ⟨_, _, h1, h2, _⟩
  exact ⟨h1, h2, fun h => CausalitasModus.noConfusion h, hIP.2.2.2.1⟩

/--
@provenance st_id="I-II.q9.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Voluntarium", "SecundumQuid", "Ratio"]
@english_summary "The will cannot move itself from potency to act in the same respect (secundum idem); insofar as it is in act by willing the end, it moves itself quoad exercitium toward the means through deliberation (consilium)."
-/
theorem thm_I_II_q9_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q9a3_no_self_motion_secundum_idem ∧
    M.q9a3_self_motion_means_via_end_and_consilium ∧
    M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := by
  rcases hB with ⟨_, _, _, hQ9, _, _, hIP⟩
  rcases hQ9 with ⟨_, _, _, _, h1, h2, _⟩
  exact ⟨h1, h2, hIP.2.2.2.1⟩

/--
@provenance st_id="I-II.q9.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Voluntarium", "Ens"]
@english_summary "Because the will is not always in act of willing and cannot regress infinitely in moving itself, its first movement quoad exercitium requires an exterior principle."
-/
theorem thm_I_II_q9_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q9a4_not_always_in_act_no_infinite_regress ∧
    M.q9a4_first_motion_requires_exterior_principle_exercitium ∧
    M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := by
  rcases hB with ⟨_, _, _, hQ9, _, _, hIP⟩
  rcases hQ9 with ⟨_, _, _, _, _, _, h1, h2, _⟩
  exact ⟨h1, h2, hIP.2.2.2.1⟩

/--
@provenance st_id="I-II.q9.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorpusCaeleste", "Motus", "PerSe", "PerAccidens", "MateriaPrima"]
@english_summary "A corporeal heavenly body cannot move the immaterial will directly, per se, quoad exercitium, or quoad specificationem, nor necessitate it, invariant across every PhysicalCosmology instantiation; even under medieval celestial-motion hypotheses, any influence is strictly per accidens via bodily organs and sensitive appetite."
-/
theorem thm_I_II_q9_a5 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ C : PhysicalCosmology,
      M.q9a5_celestial_body_no_direct_or_necessitating_motion ∧
      (C.motusOrbiumCaelestium →
        M.q9a5_celestial_body_only_per_accidens_via_body_and_sense) ∧
      (¬ C.corpusCaelesteIncorruptibile →
        M.q9a5_celestial_body_no_direct_or_necessitating_motion)) ∧
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := by
  rcases hB with ⟨_, _, _, hQ9, _, _, hIP⟩
  rcases hQ9 with ⟨_, _, _, _, _, _, _, _, h1, h2, _⟩
  exact ⟨fun C => ⟨h1, h2 C, fun _ => h1⟩,
    cosmologia_mutabilis,
    fun h => CausalitasModus.noConfusion h,
    hIP.2.2.2.1⟩

/--
Physics-invariance witness (`I-II.q9.a5`): comparing `AristotelianPtolemaicCosmology` and
`ModernDetachedCosmology`, `RespondeoBody` unconditionally guarantees that celestial bodies
cannot directly move or necessitate the human will, while the gated *per accidens* influence
via bodily organs and `IP-PHYS-0061` hold under `AristotelianPtolemaicCosmology` and detach
under `ModernDetachedCosmology`.
-/
theorem respondeoBody_physics_invariant
    (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M)
    (P_hist : @FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis.PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis AristotelianPtolemaicCosmology)
    (P_mod  : @FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis.PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis ModernDetachedCosmology) :
    ((@PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology →
        M.q9a5_celestial_body_no_direct_or_necessitating_motion) ∧
     (¬ @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology →
        M.q9a5_celestial_body_no_direct_or_necessitating_motion) ∧
     M.q9a5_celestial_body_no_direct_or_necessitating_motion) ∧
    (@FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis.PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
       AristotelianPtolemaicCosmology P_hist ∧
     M.q9a5_celestial_body_only_per_accidens_via_body_and_sense) ∧
    (¬ @FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis.PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
       ModernDetachedCosmology P_mod ∧
     ¬ @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology) := by
  have hHist := (thm_I_II_q9_a5 M hB).1 AristotelianPtolemaicCosmology
  have hMod  := (thm_I_II_q9_a5 M hB).1 ModernDetachedCosmology
  refine ⟨⟨fun _ => hHist.1, fun _ => hMod.1, hMod.1⟩,
          ⟨(@FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis.PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_iff_cosmologia
              AristotelianPtolemaicCosmology P_hist).mpr ⟨trivial, trivial, trivial⟩,
            hHist.2.1 trivial⟩,
          ⟨?_, id⟩⟩
  intro hFalse
  exact ((@FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis.PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_iff_cosmologia
    ModernDetachedCosmology P_mod).mp hFalse).1

/--
@provenance st_id="I-II.q9.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ens", "Natura", "BonumCommune", "Motus"]
@english_summary "Only God, as Actus Purus and universal cause of the will's nature, can move the will interiorly quoad exercitium as exterior principle without violence; no creature can do so."
-/
theorem thm_I_II_q9_a6 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q9a6_only_actus_purus_moves_interiorly_quoad_exercitium ∧
    M.q9a6_no_creature_moves_will_interiorly_quoad_exercitium ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaSeparataAngelus ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := by
  rcases hB with ⟨_, _, _, hQ9, _, _, hIP⟩
  rcases hQ9 with ⟨_, _, _, _, _, _, _, _, _, _, h1, h2⟩
  exact ⟨h1, h2, fun h => GradusEntis.noConfusion h,
    fun O g hg => actusPurus_excludit_compositionem O g hg, hIP.2.2.2.1⟩

/--
@provenance st_id="I-II.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Beatitudo", "BonumCommune", "Voluntarium"]
@english_summary "The will is naturally moved toward the universal good (bonum in communi) and beatitude without violence, grounding its deliberate operations in an intrinsic natural principle."
-/
theorem thm_I_II_q10_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q10a1_will_moved_naturally_to_bonum_in_communi ∧
    M.q10a1_natural_motion_excludes_violence ∧
    M.ip.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae := by
  rcases hB with ⟨_, _, _, _, hQ10, _, hIP⟩
  rcases hQ10 with ⟨h1, h2, _⟩
  exact ⟨h1, h2, hIP.2.2.2.2⟩

/--
@provenance st_id="I-II.q10.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Motus", "Conveniens", "Ratio", "SecundumSe"]
@english_summary "In statu viae no object necessitates the will quoad exercitium; quoad specificationem, a good complete ex omni parte actually and clearly considered necessitates by supposition, whereas particular finite goods impose neither absolute necessity nor necessity of specification."
-/
theorem thm_I_II_q10_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q10a2_no_object_necessitates_exercitium_in_via ∧
    M.q10a2_complete_good_suppositional_necessity_specification ∧
    M.q10a2_particular_good_no_necessity_absolute_or_spec ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∀ (O : OrdoModalis) (p : Prop), O.necessariumExSuppositione p → O.possibile p) ∧
    M.ip.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae := by
  rcases hB with ⟨_, _, _, _, hQ10, _, hIP⟩
  rcases hQ10 with ⟨_, _, h1, h2, h3, _⟩
  exact ⟨h1, h2, h3, fun h => StatusViae.noConfusion h,
    fun O p hp => O.supp_impl_poss p hp, hIP.2.2.2.2⟩

/--
@provenance st_id="I-II.q10.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Voluntarium", "SecundumQuid"]
@english_summary "While the use of reason remains, the lower sensitive appetite does not move the will of necessity; only if passion totally binds reason does the resulting act fall out of actusHumanus into actusHominis."
-/
theorem thm_I_II_q10_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q10a3_lower_appetite_no_necessity_with_reason ∧
    M.q10a3_passion_binding_reason_drops_to_actusHominis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.ip.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae := by
  rcases hB with ⟨_, _, _, _, hQ10, _, hIP⟩
  rcases hQ10 with ⟨_, _, _, _, _, h1, h2, _⟩
  exact ⟨h1, h2, fun h => GenusActus.noConfusion h, hIP.2.2.2.2⟩

/--
@provenance st_id="I-II.q10.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Contingens", "Gratia", "Voluntarium", "Motus"]
@english_summary "Because divine providence preserves rather than corrupts each being's proper nature, God moves the will according to its own nature without violence, and His efficacious motion toward particular goods preserves contingency, liberty, and voluntariness rather than imposing absolute necessity."
-/
theorem thm_I_II_q10_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q10a4_god_preserves_nature_moves_without_violence ∧
    M.q10a4_efficacious_motion_preserves_contingency_not_absolute_nec ∧
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    M.ip.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae := by
  rcases hB with ⟨_, _, _, _, hQ10, _, hIP⟩
  rcases hQ10 with ⟨_, _, _, _, _, _, _, h1, h2⟩
  exact ⟨h1, h2, conveniens_non_est_necessariumAbsolute,
    fun O g hg => actusPurus_excludit_compositionem O g hg, hIP.2.2.2.2⟩

end FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis
