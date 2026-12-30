import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-!
Adjudicated formalization of `ST I-II, qq. 54-58` (*De habitibus et virtutibus*; 25 articles,
Tier 1, `AUTHENTIC_ST`, `S3_ACTION_LAW_VIRTUE`).

Reconciles the two independent pure-specification blind drafts into a single open state record
(`I_II_Q54_Q58_DeHabitibusEtVirtutibusState`), restrictive `RespondeoBody`, explicit non-bijective
Disputatio topologies (`I-II.q56.a5`, `I-II.q57.a2`, `I-II.q58.a2`, `I-II.q58.a4`), explicit
implicit-premise coupling (`IP-0541`..`IP-0545`), and modular isolation of `IP-PHYS-0541`
behind `FormalSumma.Kernel.PhysicalCosmology`.

Key reconciliations across the two blind specifications:
- `I-II.q54.a1`: core habit-multiplicity thesis kept independent of `PhysicalCosmology`
  (`IP-PHYS-0541` remains isolated in `PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus`).
- `I-II.q54.a2`: preserves both the three *per se* species principles and the formal-vs.-material
  object distinction.
- `I-II.q55.a1`-`a2`: preserves rational indeterminacy, exclusion of powers determined *ad unum*,
  `actusHumanus` ordering, and *secundum quid* status of entitative habits and powers/acts.
- `I-II.q55.a4`: preserves all four Augustinian-Lombard causes for infused virtue *simpliciter*
  and omits *sine nobis* for acquired natural virtue *secundum quid*.
- `I-II.q56.a4`-`a6`: preserves *secundum se* vs. rational-participation appetitive subjects,
  `mediumRationis` (fortitude/temperance) vs. `mediumRei` (justice, plus charity for divine good),
  and interior dispositive *secundum quid* vs. exterior sensitive apprehensive powers.
- `I-II.q57.a2`, `a5`, `a6`: preserves `quoadSe`/`quoadNos` specification for *intellectus*,
  `inVia` + `electio` breakdown under `necessariumExSuppositione` for prudence, and *imperium*
  architectonic subordination of *eubulia*, *synesis*, and *gnome*.
- `I-II.q58.a2`-`a5`: preserves *politicus et regalis* vs. *despoticus* rule, `essentialiter` vs.
  *per participationem*, real non-identity (`¬ idemRe`) refuting Socratic intellectualism,
  mutual exclusivity of natural moral/intellectual virtues (excluding theological virtues), and
  biconditional inseparability of prudence and moral virtue.
-/

namespace FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-- Canonical register tag for this adjudicated module (`S3_ACTION_LAW_VIRTUE`). -/
def regestumModuli : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-! ### Reconciled Domain Taxonomies -/

/-- Operative habit (ordered to operation) versus entitative habit (ordered to *esse*). -/
inductive ModusHabitus where
  | entitativus
  | operativus
  deriving DecidableEq, Repr

/-- Specific division of habits into good (convenient to nature) and bad (repugnant to nature). -/
inductive QualitasMoralisHabitus where
  | bonus
  | malus
  deriving DecidableEq, Repr

/-- Threefold *per se* basis for distinguishing habit species (`ST I-II, q. 54, a. 2`). -/
inductive RatioSpecieiHabitus where
  | principiumActivum
  | naturaConveniensVelNon
  | ratioFormalisObiecti
  deriving DecidableEq, Repr

/-- Four-cause clauses of the Augustinian-Lombard definition of virtue (`ST I-II, q. 55, a. 4`). -/
inductive CausaVirtutis where
  | formalisBonaQualitas
  | materialisMens
  | finalisRecteVivere
  | efficiensDeusSineNobis
  deriving DecidableEq, Repr

/-- Origin distinguishing infused virtue (*sine nobis*) from acquired natural virtue. -/
inductive OrigoVirtutis where
  | infusaADeo
  | acquisitaPerActus
  deriving DecidableEq, Repr

/-- Powers and interior principles considered as candidate subjects of virtue (`ST I-II, q. 56`). -/
inductive SpeciesPotentiaeAnimae where
  | essentiaAnimae
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  | irascibilis
  | concupiscibilis
  | apprehensivaSensitivaInterior
  | apprehensivaSensitivaExterior
  deriving DecidableEq, Repr

/-- The five intellectual habits treated in `ST I-II, q. 57`: three speculative and two practical. -/
inductive SpeciesHabitusIntellectualis where
  | intellectusPrincipiorum
  | scientia
  | sapientia
  | ars
  | prudentia
  deriving DecidableEq, Repr

/-- Threefold mode of knowing speculative truth (`ST I-II, q. 57, a. 2`). -/
inductive ModusCognoscendiVerum where
  | perSeNotumQuoadSeEtQuoadNos
  | perAliudUltimaInGenere
  | perAliudUltimaSimpliciter
  deriving DecidableEq, Repr

/-- Immanent moral doing (*agibile*) versus transitive making (*factibile*). -/
inductive OrdoOperationis where
  | agibileImmanens
  | factibileTransiens
  deriving DecidableEq, Repr

/-- Potential (annexed) parts subordinate to prudence (`ST I-II, q. 57, a. 6`). -/
inductive PartesPotentialesPrudentiae where
  | eubulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Ordered acts of practical reason governed by prudence and its annexed virtues. -/
inductive ActusPrudentiae where
  | consilium
  | iudiciumSecundumLegesCommunes
  | iudiciumSecundumAltioraPrincipia
  | imperium
  deriving DecidableEq, Repr

/-- Broad division of virtues (`ST I-II, q. 58, a. 1-3`). -/
inductive GenusVirtutis where
  | intellectualis
  | moralis
  | theologica
  deriving DecidableEq, Repr

/-- Key moral virtues situated in appetitive powers (`ST I-II, q. 56, a. 4, 6`). -/
inductive GenusVirtutisMoralis where
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Mode by which reason governs appetitive powers (`ST I-II, q. 58, a. 2`). -/
inductive OrdoImperiiRationis where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Way in which a power shares in reason (`ST I-II, q. 58, a. 2`). -/
inductive ModusParticipandiRationem where
  | essentialiter
  | perParticipationem
  | nonParticipans
  deriving DecidableEq, Repr

/-- Canonical *secundum quid* qualification tags recurring across `ST I-II, qq. 54-58`. -/
inductive RespectusHabitus where
  | ordinatioAdPluraObiecta
  | denominatioPotentiaeVelActus
  | habitusEntitativus
  | virtusAcquisita
  | mediantePotentia
  | secundumOrdinemAdPrincipalem
  | ministerRationis
  | facultasBonaeOperationis
  deriving DecidableEq, Repr

/-! ### Explicit Many-to-Many Disputatio Topology -/

/-- Dialectical mode by which a reply or *respondeo* addresses an objection. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Indexed node (`OBJ_k` or `RES_k`) inside a Scholastic Disputatio. -/
structure NodusDisputationis where
  index : Nat
  deriving DecidableEq, Repr

/-- Explicit directed edge from a numbered reply (`some res`) or *respondeo* (`none`) to an objection. -/
structure NexusDisputationis where
  res   : Option NodusDisputationis
  obj   : NodusDisputationis
  modus : ModusResponsionis
  deriving DecidableEq, Repr

/-- Explicit Disputatio topology capturing non-bijective reply-to-objection maps. -/
structure StructuraDisputationis where
  numObj   : Nat
  numSc    : Nat
  numRes   : Nat
  nexus    : List NexusDisputationis
  directos : List NodusDisputationis
  deriving DecidableEq, Repr

/-- Predicate witnessing that objection `objIdx` is answered directly inside *respondeo*. -/
def isDirectRespondeo (d : StructuraDisputationis) (objIdx : Nat) : Prop :=
  { index := objIdx } ∈ d.directos ∧
  { res := none, obj := { index := objIdx }, modus := ModusResponsionis.directRespondeo } ∈ d.nexus

/-- Predicate witnessing that reply `resIdx` jointly refutes three distinct objections. -/
def isJointTripleReply (d : StructuraDisputationis) (resIdx o₁ o₂ o₃ : Nat) : Prop :=
  o₁ ≠ o₂ ∧ o₂ ≠ o₃ ∧ o₁ ≠ o₃ ∧
  { res := some { index := resIdx }, obj := { index := o₁ }, modus := ModusResponsionis.refutedPremise } ∈ d.nexus ∧
  { res := some { index := resIdx }, obj := { index := o₂ }, modus := ModusResponsionis.refutedPremise } ∈ d.nexus ∧
  { res := some { index := resIdx }, obj := { index := o₃ }, modus := ModusResponsionis.refutedPremise } ∈ d.nexus

/-- Predicate certifying non-bijective Disputatio topology (count mismatch, direct reply, or multi-target reply). -/
def nonBijectiveTopology (d : StructuraDisputationis) : Prop :=
  d.numObj ≠ d.numRes ∨
  d.directos ≠ [] ∨
  (∃ r o₁ o₂, o₁ ≠ o₂ ∧
    (∃ m₁, { res := some r, obj := o₁, modus := m₁ } ∈ d.nexus) ∧
    (∃ m₂, { res := some r, obj := o₂, modus := m₂ } ∈ d.nexus))

/-- Standard bijective 3-objection / 1-sed-contra / 3-reply default topology. -/
def disputatio_bijectiva_tres : StructuraDisputationis :=
  { numObj   := 3
    numSc    := 1
    numRes   := 3
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 2 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 3 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      ]
    directos := [] }

/-- Non-bijective Disputatio for `I-II.q56.a5`: 3 OBJ, 1 SC, 2 RES; `OBJ_2` resolved directly in *respondeo*. -/
def disputatio_I_II_q56_a5 : StructuraDisputationis :=
  { numObj   := 3
    numSc    := 1
    numRes   := 2
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := none,                obj := { index := 2 }, modus := ModusResponsionis.directRespondeo }
      , { res := some { index := 2 }, obj := { index := 3 }, modus := ModusResponsionis.distinguishedSecundumQuid }
      ]
    directos := [ { index := 2 } ] }

/-- Non-bijective Disputatio for `I-II.q57.a2`: 3 OBJ, 1 SC, 3 RES; `RES_1` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_I_II_q57_a2 : StructuraDisputationis :=
  { numObj   := 3
    numSc    := 1
    numRes   := 3
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 1 }, obj := { index := 2 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 1 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 2 }, modus := ModusResponsionis.distinguishedSecundumQuid }
      , { res := some { index := 3 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      ]
    directos := [] }

/-- Non-bijective Disputatio for `I-II.q58.a2`: 4 OBJ, 1 SC, 3 RES; `OBJ_3` resolved directly in *respondeo*. -/
def disputatio_I_II_q58_a2 : StructuraDisputationis :=
  { numObj   := 4
    numSc    := 1
    numRes   := 3
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 2 }, modus := ModusResponsionis.refutedPremise }
      , { res := none,                obj := { index := 3 }, modus := ModusResponsionis.directRespondeo }
      , { res := some { index := 3 }, obj := { index := 4 }, modus := ModusResponsionis.refutedPremise }
      ]
    directos := [ { index := 3 } ] }

/-- Non-bijective Disputatio for `I-II.q58.a4`: 3 OBJ, 1 SC, 3 RES; `RES_2` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_I_II_q58_a4 : StructuraDisputationis :=
  { numObj   := 3
    numSc    := 1
    numRes   := 3
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 2 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 3 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      ]
    directos := [] }

/-- Default Disputatio lookup supplying exact non-bijective graphs for the four flagged articles. -/
def defaultDisputatio : ArticulusId → StructuraDisputationis
  | ⟨"I-II.q56.a5"⟩ => disputatio_I_II_q56_a5
  | ⟨"I-II.q57.a2"⟩ => disputatio_I_II_q57_a2
  | ⟨"I-II.q58.a2"⟩ => disputatio_I_II_q58_a2
  | ⟨"I-II.q58.a4"⟩ => disputatio_I_II_q58_a4
  | _               => disputatio_bijectiva_tres

/-- Structural proof that `disputatio_I_II_q56_a5` is non-bijective (`3 OBJ ≠ 2 RES`, direct reply to `OBJ_2`). -/
theorem disputatio_I_II_q56_a5_non_bijective :
    disputatio_I_II_q56_a5.numObj = 3 ∧
    disputatio_I_II_q56_a5.numSc = 1 ∧
    disputatio_I_II_q56_a5.numRes = 2 ∧
    isDirectRespondeo disputatio_I_II_q56_a5 2 ∧
    nonBijectiveTopology disputatio_I_II_q56_a5 :=
  ⟨rfl, rfl, rfl,
   ⟨List.Mem.head _, List.Mem.tail _ (List.Mem.head _)⟩,
   Or.inl (by decide)⟩

/-- Structural proof that `disputatio_I_II_q57_a2` is non-bijective (`RES_1` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`). -/
theorem disputatio_I_II_q57_a2_non_bijective :
    disputatio_I_II_q57_a2.numObj = 3 ∧
    disputatio_I_II_q57_a2.numSc = 1 ∧
    disputatio_I_II_q57_a2.numRes = 3 ∧
    isJointTripleReply disputatio_I_II_q57_a2 1 1 2 3 ∧
    nonBijectiveTopology disputatio_I_II_q57_a2 :=
  ⟨rfl, rfl, rfl,
   ⟨by decide, by decide, by decide,
    List.Mem.head _,
    List.Mem.tail _ (List.Mem.head _),
    List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))⟩,
   Or.inr (Or.inr
     ⟨{ index := 1 }, { index := 1 }, { index := 2 }, by decide,
      ⟨ModusResponsionis.refutedPremise, List.Mem.head _⟩,
      ⟨ModusResponsionis.refutedPremise, List.Mem.tail _ (List.Mem.head _)⟩⟩)⟩

/-- Structural proof that `disputatio_I_II_q58_a2` is non-bijective (`4 OBJ ≠ 3 RES`, direct reply to `OBJ_3`). -/
theorem disputatio_I_II_q58_a2_non_bijective :
    disputatio_I_II_q58_a2.numObj = 4 ∧
    disputatio_I_II_q58_a2.numSc = 1 ∧
    disputatio_I_II_q58_a2.numRes = 3 ∧
    isDirectRespondeo disputatio_I_II_q58_a2 3 ∧
    nonBijectiveTopology disputatio_I_II_q58_a2 :=
  ⟨rfl, rfl, rfl,
   ⟨List.Mem.head _, List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))⟩,
   Or.inl (by decide)⟩

/-- Structural proof that `disputatio_I_II_q58_a4` is non-bijective (`RES_2` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`). -/
theorem disputatio_I_II_q58_a4_non_bijective :
    disputatio_I_II_q58_a4.numObj = 3 ∧
    disputatio_I_II_q58_a4.numSc = 1 ∧
    disputatio_I_II_q58_a4.numRes = 3 ∧
    isJointTripleReply disputatio_I_II_q58_a4 2 1 2 3 ∧
    nonBijectiveTopology disputatio_I_II_q58_a4 :=
  ⟨rfl, rfl, rfl,
   ⟨by decide, by decide, by decide,
    List.Mem.tail _ (List.Mem.head _),
    List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _)),
    List.Mem.tail _ (List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _)))⟩,
   Or.inr (Or.inr
     ⟨{ index := 2 }, { index := 1 }, { index := 2 }, by decide,
      ⟨ModusResponsionis.refutedPremise, List.Mem.tail _ (List.Mem.head _)⟩,
      ⟨ModusResponsionis.refutedPremise, List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))⟩⟩)⟩

/-! ### Open State Record (`I_II_Q54_Q58_DeHabitibusEtVirtutibusState`) -/

/-- Open, flat state record capturing the reconciled Aquinas theses for `ST I-II, qq. 54-58`
as individual `Prop` fields (plus the Disputatio map and isolated `ImplicitPremises` record) so an
independent Verifier can instantiate `Ω₀` and flip individual fields for counterfeit-satisfiable
mutants. -/
structure I_II_Q54_Q58_DeHabitibusEtVirtutibusState where
  -- Q. 54: Distinction of habits
  q54_a1_multi_habitus_in_una_potentia          : Prop
  q54_a1_potentia_indeterminata_requiritur      : Prop
  q54_a2_distinction_per_se_tres_causae         : Prop
  q54_a2_ratio_formalis_non_solum_materialis    : Prop
  q54_a3_divisio_bonum_malum_secundum_naturam   : Prop
  q54_a3_bonus_malus_specie_distincti           : Prop
  q54_a4_habitus_operativus_qualitas_simplex    : Prop
  q54_a4_multiplicitas_obiectorum_secundum_quid : Prop

  -- Q. 55: Essence and definition of virtue
  q55_a1_virtus_humana_est_habitus              : Prop
  q55_a1_potentia_ad_unum_non_subiectum         : Prop
  q55_a1_potentia_vel_actus_secundum_quid       : Prop
  q55_a2_virtus_est_habitus_operativus          : Prop
  q55_a2_habitus_entitativus_secundum_quid      : Prop
  q55_a3_virtus_est_habitus_bonus               : Prop
  q55_a3_habitus_ad_malum_est_vitium            : Prop
  q55_a4_definitio_quattuor_causae_infusa       : Prop
  q55_a4_virtus_acquisita_sine_clause_sine_nobis : Prop

  -- Q. 56: Subjects of virtue
  q56_a1_subiectum_virtutis_est_potentia_per_se : Prop
  q56_a1_essentia_animae_radicaliter_secundum_quid : Prop
  q56_a2_non_ex_aequo_in_pluribus_potentiis     : Prop
  q56_a2_secundum_ordinem_participative         : Prop
  q56_a3_intellectus_facultas_vs_usus           : Prop
  q56_a3_prudentia_in_intellectu_simpliciter    : Prop
  q56_a4_irascibilis_concupiscibilis_participatio : Prop
  q56_a4_fortitudo_temperantia_medium_rationis  : Prop
  q56_a5_sensitiva_apprehensiva_non_simpliciter : Prop
  q56_a5_interior_dispositiva_minister_rationis : Prop
  q56_a6_voluntas_ad_alteritatem_vel_divinum    : Prop
  q56_a6_iustitia_medium_rei_et_caritas         : Prop

  -- Q. 57: Intellectual virtues and prudence
  q57_a1_speculativi_secundum_quid_facultas     : Prop
  q57_a1_speculativi_non_garantizant_bonus_usus : Prop
  q57_a2_tres_speculativi_intellectus_scientia_sapientia : Prop
  q57_a2_ars_et_prudentia_non_speculativi       : Prop
  q57_a3_ars_recta_ratio_factibilium            : Prop
  q57_a3_ars_secundum_quid_non_simpliciter      : Prop
  q57_a4_prudentia_recta_ratio_agibilium        : Prop
  q57_a4_prudentia_specie_distincta_ab_arte     : Prop
  q57_a5_prudentia_necessaria_ex_suppositione   : Prop
  q57_a5_electio_recta_requirit_prudentiam      : Prop
  q57_a6_eubulia_synesis_gnome_distinctae       : Prop
  q57_a6_subordinatae_imperio_prudentiae        : Prop

  -- Q. 58: Distinction and interdependence of moral and intellectual virtues
  q58_a1_non_omnis_virtus_est_moralis           : Prop
  q58_a1_moralis_ex_inclinatione_appetitus      : Prop
  q58_a2_principatus_politicus_et_regalis       : Prop
  q58_a2_distinctio_realis_moralis_intellectualis : Prop
  q58_a2_refutatio_socratismi                   : Prop
  q58_a3_divisio_sufficienter_intellectualis_moralis : Prop
  q58_a3_theologicae_supra_naturam_humanam      : Prop
  q58_a4_moralis_sine_sapientia_scientia_arte   : Prop
  q58_a4_moralis_requirit_prudentiam_intellectum : Prop
  q58_a5_aliae_intellectuales_sine_morali       : Prop
  q58_a5_prudentia_requirit_moralem_rectum_appetitum : Prop

  -- Disputatio topology map (captures the 4 non-bijective articles)
  disputatio : ArticulusId → StructuraDisputationis

  -- Explicit Scholastic/Aristotelian/Patristic bridge premises (IP-0541..IP-0545)
  ip : ImplicitPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus

/-! ### Modular Restrictive `RespondeoBody` Components -/

/-- Doctrinal premises for `ST I-II, q. 54` (Distinction of habits). -/
def RespondeoQ54 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.q54_a1_multi_habitus_in_una_potentia ∧
  M.q54_a1_potentia_indeterminata_requiritur ∧
  M.q54_a2_distinction_per_se_tres_causae ∧
  M.q54_a2_ratio_formalis_non_solum_materialis ∧
  M.q54_a3_divisio_bonum_malum_secundum_naturam ∧
  M.q54_a3_bonus_malus_specie_distincti ∧
  M.q54_a4_habitus_operativus_qualitas_simplex ∧
  M.q54_a4_multiplicitas_obiectorum_secundum_quid

/-- Doctrinal premises for `ST I-II, q. 55` (Essence and definition of virtue). -/
def RespondeoQ55 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.q55_a1_virtus_humana_est_habitus ∧
  M.q55_a1_potentia_ad_unum_non_subiectum ∧
  M.q55_a1_potentia_vel_actus_secundum_quid ∧
  M.q55_a2_virtus_est_habitus_operativus ∧
  M.q55_a2_habitus_entitativus_secundum_quid ∧
  M.q55_a3_virtus_est_habitus_bonus ∧
  M.q55_a3_habitus_ad_malum_est_vitium ∧
  M.q55_a4_definitio_quattuor_causae_infusa ∧
  M.q55_a4_virtus_acquisita_sine_clause_sine_nobis

/-- Doctrinal premises for `ST I-II, q. 56` (Subjects of virtue). -/
def RespondeoQ56 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.q56_a1_subiectum_virtutis_est_potentia_per_se ∧
  M.q56_a1_essentia_animae_radicaliter_secundum_quid ∧
  M.q56_a2_non_ex_aequo_in_pluribus_potentiis ∧
  M.q56_a2_secundum_ordinem_participative ∧
  M.q56_a3_intellectus_facultas_vs_usus ∧
  M.q56_a3_prudentia_in_intellectu_simpliciter ∧
  M.q56_a4_irascibilis_concupiscibilis_participatio ∧
  M.q56_a4_fortitudo_temperantia_medium_rationis ∧
  M.q56_a5_sensitiva_apprehensiva_non_simpliciter ∧
  M.q56_a5_interior_dispositiva_minister_rationis ∧
  M.q56_a6_voluntas_ad_alteritatem_vel_divinum ∧
  M.q56_a6_iustitia_medium_rei_et_caritas

/-- Doctrinal premises for `ST I-II, q. 57` (Intellectual virtues and prudence). -/
def RespondeoQ57 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.q57_a1_speculativi_secundum_quid_facultas ∧
  M.q57_a1_speculativi_non_garantizant_bonus_usus ∧
  M.q57_a2_tres_speculativi_intellectus_scientia_sapientia ∧
  M.q57_a2_ars_et_prudentia_non_speculativi ∧
  M.q57_a3_ars_recta_ratio_factibilium ∧
  M.q57_a3_ars_secundum_quid_non_simpliciter ∧
  M.q57_a4_prudentia_recta_ratio_agibilium ∧
  M.q57_a4_prudentia_specie_distincta_ab_arte ∧
  M.q57_a5_prudentia_necessaria_ex_suppositione ∧
  M.q57_a5_electio_recta_requirit_prudentiam ∧
  M.q57_a6_eubulia_synesis_gnome_distinctae ∧
  M.q57_a6_subordinatae_imperio_prudentiae

/-- Doctrinal premises for `ST I-II, q. 58` (Distinction and interdependence of moral and intellectual virtues). -/
def RespondeoQ58 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.q58_a1_non_omnis_virtus_est_moralis ∧
  M.q58_a1_moralis_ex_inclinatione_appetitus ∧
  M.q58_a2_principatus_politicus_et_regalis ∧
  M.q58_a2_distinctio_realis_moralis_intellectualis ∧
  M.q58_a2_refutatio_socratismi ∧
  M.q58_a3_divisio_sufficienter_intellectualis_moralis ∧
  M.q58_a3_theologicae_supra_naturam_humanam ∧
  M.q58_a4_moralis_sine_sapientia_scientia_arte ∧
  M.q58_a4_moralis_requirit_prudentiam_intellectum ∧
  M.q58_a5_aliae_intellectuales_sine_morali ∧
  M.q58_a5_prudentia_requirit_moralem_rectum_appetitum

/-- Explicit non-bijective Disputatio soundness across all four flagged articles. -/
def DisputatioSoundness (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.disputatio (ArticulusId.mk "I-II.q56.a5") = disputatio_I_II_q56_a5 ∧
  M.disputatio (ArticulusId.mk "I-II.q57.a2") = disputatio_I_II_q57_a2 ∧
  M.disputatio (ArticulusId.mk "I-II.q58.a2") = disputatio_I_II_q58_a2 ∧
  M.disputatio (ArticulusId.mk "I-II.q58.a4") = disputatio_I_II_q58_a4

/-- Explicit conjunction of the five Scholastic/Aristotelian/Patristic bridge premises (`IP-0541`..`IP-0545`). -/
def ImplicitPremisesHold (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  M.ip.ip_0541_quality_ontology_object_spec_and_habit_simplicity ∧
  M.ip.ip_0542_perfection_teleology_and_four_cause_virtue_definition ∧
  M.ip.ip_0543_faculty_mediation_non_equal_inherence_and_participation ∧
  M.ip.ip_0544_facultas_usus_agibile_factibile_and_prudential_parts ∧
  M.ip.ip_0545_politic_rule_anti_socratism_and_virtue_interdependence

/-- Restrictive `RespondeoBody` conjoining all 25 articles' doctrinal propositions,
non-bijective Disputatio soundness, and `IP-0541`..`IP-0545`. -/
def RespondeoBody (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) : Prop :=
  RespondeoQ54 M ∧
  RespondeoQ55 M ∧
  RespondeoQ56 M ∧
  RespondeoQ57 M ∧
  RespondeoQ58 M ∧
  DisputatioSoundness M ∧
  ImplicitPremisesHold M

/-! ### The 25 Adjudicated Article Theorems (`ST I-II, qq. 54-58`) -/

/--
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PotentiaPassiva", "AccidensInhaerens", "AptitudoAdSubiectum", "Natura"]
@english_summary "Many distinct habits can reside in one passive power insofar as that power is indeterminate and extends to diverse formal object ratios; as accidental qualities they retain aptitude and actual inherence, and the thesis holds independently of 13th-century PhysicalCosmology."
-/
theorem thm_I_II_q54_a1 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q54_a1_multi_habitus_in_una_potentia ∧
    M.q54_a1_potentia_indeterminata_requiritur ∧
    (∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum h ∧ O.inhaerentiaActualis h) ∧
    (∀ c : PhysicalCosmology,
      (c.elementaQuattuorLocusNat ∨ ¬ c.elementaQuattuorLocusNat) →
      M.q54_a1_multi_habitus_in_una_potentia) := by
  have hQ54 := hB.1
  have hIp := hB.2.2.2.2.2.2.1
  exact ⟨hQ54.1, hQ54.2.1, (M.ip.bridge_ip_0541_quality_and_simplicity hIp).1, fun _ _ => hQ54.1⟩

/--
@provenance st_id="I-II.q54.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Obiectum", "Ratio", "Natura", "PerSe", "Conveniens"]
@english_summary "Habits are specifically distinguished per se by three principles—active principle, conformity to nature, and formal object ratio—not merely by material object."
-/
theorem thm_I_II_q54_a2 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q54_a2_distinction_per_se_tres_causae ∧
    M.q54_a2_ratio_formalis_non_solum_materialis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  have hQ54 := hB.1
  have hIp3 := hB.2.2.2.2.2.2.2.2.1
  exact ⟨hQ54.2.2.1, hQ54.2.2.2.1, (M.ip.bridge_ip_0543_subject_and_medium hIp3).2.1⟩

/--
@provenance st_id="I-II.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Bonum", "Malum", "Conveniens", "Natura", "Virtus", "Vitium"]
@english_summary "Habits are specifically divided into good and bad according to whether they dispose to acts suitable (conveniens) or repugnant to the agent's nature, yielding distinct habit species."
-/
theorem thm_I_II_q54_a3 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q54_a3_divisio_bonum_malum_secundum_naturam ∧
    M.q54_a3_bonus_malus_specie_distincti ∧
    M.q54_a2_distinction_per_se_tres_causae := by
  have hQ54 := hB.1
  exact ⟨hQ54.2.2.2.2.1, hQ54.2.2.2.2.2.1, hQ54.2.2.1⟩

/--
@provenance st_id="I-II.q54.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Simpliciter", "SecundumQuid", "QualitasSimplex", "Ratio"]
@english_summary "An operative habit is a simple quality uncompounded of many habits simpliciter, exhibiting multiplicity only secundum quid insofar as it extends to diverse objects under one formal ratio."
-/
theorem thm_I_II_q54_a4 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q54_a4_habitus_operativus_qualitas_simplex ∧
    M.q54_a4_multiplicitas_obiectorum_secundum_quid ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) := by
  have hQ54 := hB.1
  have hIp1 := hB.2.2.2.2.2.2.1
  exact ⟨hQ54.2.2.2.2.2.2.1, hQ54.2.2.2.2.2.2.2,
    (M.ip.bridge_ip_0541_quality_and_simplicity hIp1).2⟩

/--
@provenance st_id="I-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "PotentiaPassiva", "Simpliciter", "SecundumQuid"]
@english_summary "Human virtue is a habit perfecting rational powers open to opposites (unlike powers determined ad unum by nature); virtue is predicated of power or act only secundum quid."
-/
theorem thm_I_II_q55_a1 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q55_a1_virtus_humana_est_habitus ∧
    M.q55_a1_potentia_ad_unum_non_subiectum ∧
    M.q55_a1_potentia_vel_actus_secundum_quid ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) := by
  have hQ55 := hB.2.1
  have hIp2 := hB.2.2.2.2.2.2.2.1
  exact ⟨hQ55.1, hQ55.2.1, hQ55.2.2.1,
    (M.ip.bridge_ip_0542_perfection_and_definition hIp2).2.2⟩

/--
@provenance st_id="I-II.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Esse", "ActusHumanus", "SecundumQuid", "Simpliciter"]
@english_summary "Human virtue simpliciter is an operative habit ordered to deliberate operation (actusHumanus, distinct from actusHominis); entitative habits ordered merely to esse are virtue only secundum quid."
-/
theorem thm_I_II_q55_a2 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q55_a2_virtus_est_habitus_operativus ∧
    M.q55_a2_habitus_entitativus_secundum_quid ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  have hQ55 := hB.2.1
  have hIp2 := hB.2.2.2.2.2.2.2.1
  exact ⟨hQ55.2.2.2.1, hQ55.2.2.2.2.1,
    (M.ip.bridge_ip_0542_perfection_and_definition hIp2).1⟩

/--
@provenance st_id="I-II.q55.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Bonum", "Malum", "Natura", "Conveniens"]
@english_summary "Human virtue is essentially a good operative habit ordered solely to good operation, because virtue denotes the perfection of a power; habits ordered to evil are vices and exclude virtue."
-/
theorem thm_I_II_q55_a3 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q55_a1_virtus_humana_est_habitus ∧
    M.q55_a2_virtus_est_habitus_operativus ∧
    M.q55_a3_virtus_est_habitus_bonus ∧
    M.q55_a3_habitus_ad_malum_est_vitium ∧
    M.q54_a3_divisio_bonum_malum_secundum_naturam := by
  have hQ54 := hB.1
  have hQ55 := hB.2.1
  exact ⟨hQ55.1, hQ55.2.2.2.1, hQ55.2.2.2.2.2.1, hQ55.2.2.2.2.2.2.1, hQ54.2.2.2.2.1⟩

/--
@provenance st_id="I-II.q55.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "AccidensInhaerens"]
@english_summary "The Augustinian-Lombard definition comprises all four causes of infused virtue simpliciter (bona qualitas, mentis, qua recte vivitur et nullus male utitur, quam Deus in nobis sine nobis operatur), while omitting sine nobis yields acquired natural virtue secundum quid; created virtue remains an accidental quality distinct from actusPurusDeus."
-/
theorem thm_I_II_q55_a4 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q55_a4_definitio_quattuor_causae_infusa ∧
    M.q55_a4_virtus_acquisita_sine_clause_sine_nobis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (v : U),
      O.gradus v = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum v ∧ O.gradus v ≠ GradusEntis.actusPurusDeus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) := by
  have hQ55 := hB.2.1
  have hIp2 := hB.2.2.2.2.2.2.2.1
  have hBr2 := M.ip.bridge_ip_0542_perfection_and_definition hIp2
  exact ⟨hQ55.2.2.2.2.2.2.2.1, hQ55.2.2.2.2.2.2.2.2, hBr2.2.1, hBr2.2.2⟩

/--
@provenance st_id="I-II.q56.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PotentiaPassiva", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "The immediate subject of human virtue per se is a power of the soul, while the essence of the soul serves as its radical subject only secundum quid through the mediation of its powers."
-/
theorem thm_I_II_q56_a1 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q56_a1_subiectum_virtutis_est_potentia_per_se ∧
    M.q56_a1_essentia_animae_radicaliter_secundum_quid ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  have hQ56 := hB.2.2.1
  have hIp3 := hB.2.2.2.2.2.2.2.2.1
  exact ⟨hQ56.1, hQ56.2.1, (M.ip.bridge_ip_0543_subject_and_medium hIp3).2.1⟩

/--
@provenance st_id="I-II.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PotentiaPassiva", "Ratio", "SecundumSe", "SecundumQuid"]
@english_summary "One virtue cannot reside equally (ex aequo) in several really distinct powers, but belongs principally to one power and extends secundum quid by order and participation to subordinate powers."
-/
theorem thm_I_II_q56_a2 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q56_a2_non_ex_aequo_in_pluribus_potentiis ∧
    M.q56_a2_secundum_ordinem_participative ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (p₁ p₂ : α),
      ¬ D.idemRe p₁ p₂ → D.differensRatione p₁ p₂ → ¬ D.idemRe p₁ p₂ ∧ D.differensRatione p₁ p₂) := by
  have hQ56 := hB.2.2.1
  have hIp3 := hB.2.2.2.2.2.2.2.2.1
  exact ⟨hQ56.2.2.1, hQ56.2.2.2.1, (M.ip.bridge_ip_0543_subject_and_medium hIp3).2.2⟩

/--
@provenance st_id="I-II.q56.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "The intellect can be the subject of virtue: secundum quid when a habit confers only aptitude (facultas) without guaranteeing right use, and simpliciter when paired with rectified appetite as in prudence."
-/
theorem thm_I_II_q56_a3 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q56_a3_intellectus_facultas_vs_usus ∧
    M.q56_a3_prudentia_in_intellectu_simpliciter ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) := by
  have hQ56 := hB.2.2.1
  have hIp4 := hB.2.2.2.2.2.2.2.2.2.1
  exact ⟨hQ56.2.2.2.2.1, hQ56.2.2.2.2.2.1, (M.ip.bridge_ip_0544_intellect_and_modality hIp4).2.2.2⟩

/--
@provenance st_id="I-II.q56.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Imperium", "Ratio", "SecundumSe", "MediumRationis"]
@english_summary "The irascible and concupiscible powers are subjects of fortitude and temperance not secundum se as merely animal, but insofar as they participate in reason under a medium rationis distinct from medium rei."
-/
theorem thm_I_II_q56_a4 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q56_a4_irascibilis_concupiscibilis_participatio ∧
    M.q56_a4_fortitudo_temperantia_medium_rationis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis := by
  have hQ56 := hB.2.2.1
  have hIp3 := hB.2.2.2.2.2.2.2.2.1
  exact ⟨hQ56.2.2.2.2.2.2.1, hQ56.2.2.2.2.2.2.2.1, (M.ip.bridge_ip_0543_subject_and_medium hIp3).1⟩

/--
@provenance st_id="I-II.q56.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid", "Imperium"]
@english_summary "Sensitive apprehensive powers are not subjects of virtue simpliciter; interior sensitive powers hold only dispositive habits secundum quid as ministers of reason. Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES with OBJ_2 answered directly in respondeo."
-/
theorem thm_I_II_q56_a5 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q56_a5_sensitiva_apprehensiva_non_simpliciter ∧
    M.q56_a5_interior_dispositiva_minister_rationis ∧
    (M.disputatio (ArticulusId.mk "I-II.q56.a5")).numObj = 3 ∧
    (M.disputatio (ArticulusId.mk "I-II.q56.a5")).numSc = 1 ∧
    (M.disputatio (ArticulusId.mk "I-II.q56.a5")).numRes = 2 ∧
    isDirectRespondeo (M.disputatio (ArticulusId.mk "I-II.q56.a5")) 2 ∧
    nonBijectiveTopology (M.disputatio (ArticulusId.mk "I-II.q56.a5")) := by
  have hQ56 := hB.2.2.1
  have hD := hB.2.2.2.2.2.1.1
  have hNB := disputatio_I_II_q56_a5_non_bijective
  refine ⟨hQ56.2.2.2.2.2.2.2.2.1, hQ56.2.2.2.2.2.2.2.2.2.1, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hD]; exact hNB.1
  · rw [hD]; exact hNB.2.1
  · rw [hD]; exact hNB.2.2.1
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q56.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "Ius", "MediumRei", "Intentio", "Conveniens"]
@english_summary "The will is a proper subject of virtue when inclined toward goods exceeding the individual agent's natural proportion, namely another's or the common good (justice with medium rei) and the divine good (charity)."
-/
theorem thm_I_II_q56_a6 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q56_a6_voluntas_ad_alteritatem_vel_divinum ∧
    M.q56_a6_iustitia_medium_rei_et_caritas ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis := by
  have hQ56 := hB.2.2.1
  have hIp3 := hB.2.2.2.2.2.2.2.2.1
  exact ⟨hQ56.2.2.2.2.2.2.2.2.2.2.1, hQ56.2.2.2.2.2.2.2.2.2.2.2,
    (M.ip.bridge_ip_0543_subject_and_medium hIp3).1⟩

/--
@provenance st_id="I-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Speculative intellectual habits are virtues secundum quid because they confer aptness (facultas) for contemplating truth, not simpliciter because they do not guarantee right use through rectified appetite."
-/
theorem thm_I_II_q57_a1 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q57_a1_speculativi_secundum_quid_facultas ∧
    M.q57_a1_speculativi_non_garantizant_bonus_usus ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) := by
  have hQ57 := hB.2.2.2.1
  have hIp4 := hB.2.2.2.2.2.2.2.2.2.1
  exact ⟨hQ57.1, hQ57.2.1, (M.ip.bridge_ip_0544_intellect_and_modality hIp4).2.2.2⟩

/--
@provenance st_id="I-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSeNotum", "QuoadNos", "Ratio", "Habitus"]
@english_summary "There are precisely three speculative intellectual virtues—intellectus (per se notum quoad se et quoad nos), scientia (ultimate in a genus), and sapientia (highest causes simpliciter)—excluding art and prudence. Non-bijective Disputatio: 3 OBJ, 1 SC, 3 RES with RES_1 jointly answering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_I_II_q57_a2 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q57_a2_tres_speculativi_intellectus_scientia_sapientia ∧
    M.q57_a2_ars_et_prudentia_non_speculativi ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (M.disputatio (ArticulusId.mk "I-II.q57.a2")).numObj = 3 ∧
    (M.disputatio (ArticulusId.mk "I-II.q57.a2")).numSc = 1 ∧
    (M.disputatio (ArticulusId.mk "I-II.q57.a2")).numRes = 3 ∧
    isJointTripleReply (M.disputatio (ArticulusId.mk "I-II.q57.a2")) 1 1 2 3 ∧
    nonBijectiveTopology (M.disputatio (ArticulusId.mk "I-II.q57.a2")) := by
  have hQ57 := hB.2.2.2.1
  have hD := hB.2.2.2.2.2.1.2.1
  have hIp4 := hB.2.2.2.2.2.2.2.2.2.1
  have hNB := disputatio_I_II_q57_a2_non_bijective
  refine ⟨hQ57.2.2.1, hQ57.2.2.2.1,
    (M.ip.bridge_ip_0544_intellect_and_modality hIp4).1, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hD]; exact hNB.1
  · rw [hD]; exact hNB.2.1
  · rw [hD]; exact hNB.2.2.1
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Art (recta ratio factibilium, governing external making) is a virtue secundum quid conferring capacity for good workmanship, not simpliciter because it does not guarantee right moral use."
-/
theorem thm_I_II_q57_a3 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q57_a3_ars_recta_ratio_factibilium ∧
    M.q57_a3_ars_secundum_quid_non_simpliciter ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) := by
  have hQ57 := hB.2.2.2.1
  have hIp4 := hB.2.2.2.2.2.2.2.2.2.1
  exact ⟨hQ57.2.2.2.2.1, hQ57.2.2.2.2.2.1,
    (M.ip.bridge_ip_0544_intellect_and_modality hIp4).2.2.2⟩

/--
@provenance st_id="I-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Intentio", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence (recta ratio agibilium, immanent moral doing perfecting the agent and ensuring right use via rectified appetite) is a virtue simpliciter specifically distinct from art (recta ratio factibilium)."
-/
theorem thm_I_II_q57_a4 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q57_a4_prudentia_recta_ratio_agibilium ∧
    M.q57_a4_prudentia_specie_distincta_ab_arte ∧
    M.q57_a3_ars_recta_ratio_factibilium ∧
    M.q57_a3_ars_secundum_quid_non_simpliciter := by
  have hQ57 := hB.2.2.2.1
  exact ⟨hQ57.2.2.2.2.2.2.1, hQ57.2.2.2.2.2.2.2.1,
    hQ57.2.2.2.2.1, hQ57.2.2.2.2.2.1⟩

/--
@provenance st_id="I-II.q57.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Electio", "Intentio", "Ratio", "Conveniens"]
@english_summary "Prudence is suppositionally necessary (necessariumExSuppositione, not absolute necessity) for living well in via, because right action requires right choice (electio) of means ordered to the right end."
-/
theorem thm_I_II_q57_a5 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q57_a5_prudentia_necessaria_ex_suppositione ∧
    M.q57_a5_electio_recta_requirit_prudentiam ∧
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p) ∧
    (∀ (O : OrdoModalis) (p : Prop), O.necessariumExSuppositione p → O.possibile p) := by
  have hQ57 := hB.2.2.2.1
  have hIp4 := hB.2.2.2.2.2.2.2.2.2.1
  have hBr4 := M.ip.bridge_ip_0544_intellect_and_modality hIp4
  exact ⟨hQ57.2.2.2.2.2.2.2.2.1, hQ57.2.2.2.2.2.2.2.2.2.1, hBr4.2.1, hBr4.2.2.1⟩

/--
@provenance st_id="I-II.q57.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Consilium", "Imperium", "Ratio"]
@english_summary "Eubulia (good counsel), synesis (judgment by common rules), and gnome (judgment by higher principles in exceptional cases) are three distinct virtues annexed to prudence, subordinate to its principal act of command (imperium)."
-/
theorem thm_I_II_q57_a6 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q57_a6_eubulia_synesis_gnome_distinctae ∧
    M.q57_a6_subordinatae_imperio_prudentiae ∧
    M.q57_a4_prudentia_recta_ratio_agibilium := by
  have hQ57 := hB.2.2.2.1
  exact ⟨hQ57.2.2.2.2.2.2.2.2.2.2.1, hQ57.2.2.2.2.2.2.2.2.2.2.2,
    hQ57.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Natura", "Ratio"]
@english_summary "Not every virtue is a moral virtue: moral virtue derives from mos (inclination to act) belonging properly to appetitive powers, whereas intellectual virtues reside in intellect and perfect knowing."
-/
theorem thm_I_II_q58_a1 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q58_a1_non_omnis_virtus_est_moralis ∧
    M.q58_a1_moralis_ex_inclinatione_appetitus ∧
    M.q57_a1_speculativi_secundum_quid_facultas := by
  have hQ57 := hB.2.2.2.1
  have hQ58 := hB.2.2.2.2.1
  exact ⟨hQ58.1, hQ58.2.1, hQ57.1⟩

/--
@provenance st_id="I-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Imperium", "Simpliciter", "SecundumSe"]
@english_summary "Moral virtue differs really from intellectual virtue because reason governs sensitive appetite by politic and royal (not despotic) rule, refuting Socratic intellectualism. Non-bijective Disputatio: 4 OBJ, 1 SC, 3 RES with OBJ_3 answered directly in respondeo."
-/
theorem thm_I_II_q58_a2 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q58_a2_principatus_politicus_et_regalis ∧
    M.q58_a2_distinctio_realis_moralis_intellectualis ∧
    M.q58_a2_refutatio_socratismi ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (vm vi : α),
      ¬ D.idemRe vm vi → D.differensRatione vm vi → ¬ D.idemRe vm vi ∧ D.differensRatione vm vi) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (M.disputatio (ArticulusId.mk "I-II.q58.a2")).numObj = 4 ∧
    (M.disputatio (ArticulusId.mk "I-II.q58.a2")).numSc = 1 ∧
    (M.disputatio (ArticulusId.mk "I-II.q58.a2")).numRes = 3 ∧
    isDirectRespondeo (M.disputatio (ArticulusId.mk "I-II.q58.a2")) 3 ∧
    nonBijectiveTopology (M.disputatio (ArticulusId.mk "I-II.q58.a2")) := by
  have hQ58 := hB.2.2.2.2.1
  have hD := hB.2.2.2.2.2.1.2.2.1
  have hIp5 := hB.2.2.2.2.2.2.2.2.2.2
  have hBr5 := M.ip.bridge_ip_0545_anti_socratism_and_interdependence hIp5
  have hNB := disputatio_I_II_q58_a2_non_bijective
  refine ⟨hQ58.2.2.1, hQ58.2.2.2.1, hQ58.2.2.2.2.1, hBr5.1, hBr5.2.1, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hD]; exact hNB.1
  · rw [hD]; exact hNB.2.1
  · rw [hD]; exact hNB.2.2.1
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Natura", "Simpliciter"]
@english_summary "Natural human virtue is adequately and exhaustively divided into intellectual (perfecting intellect) and moral (perfecting appetite), mutually exclusive and distinct from supernatural theological virtues."
-/
theorem thm_I_II_q58_a3 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q58_a3_divisio_sufficienter_intellectualis_moralis ∧
    M.q58_a3_theologicae_supra_naturam_humanam ∧
    M.q58_a1_non_omnis_virtus_est_moralis ∧
    M.q58_a2_distinctio_realis_moralis_intellectualis := by
  have hQ58 := hB.2.2.2.2.1
  exact ⟨hQ58.2.2.2.2.2.1, hQ58.2.2.2.2.2.2.1, hQ58.1, hQ58.2.2.2.1⟩

/--
@provenance st_id="I-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Electio", "Intentio", "Consilium", "Imperium", "Ratio"]
@english_summary "Moral virtue can exist without wisdom, science, and art, but cannot exist without prudence and understanding of first practical principles, because right choice (electio) requires both. Non-bijective Disputatio: 3 OBJ, 1 SC, 3 RES with RES_2 jointly answering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_I_II_q58_a4 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q58_a4_moralis_sine_sapientia_scientia_arte ∧
    M.q58_a4_moralis_requirit_prudentiam_intellectum ∧
    M.q57_a5_electio_recta_requirit_prudentiam ∧
    (M.disputatio (ArticulusId.mk "I-II.q58.a4")).numObj = 3 ∧
    (M.disputatio (ArticulusId.mk "I-II.q58.a4")).numSc = 1 ∧
    (M.disputatio (ArticulusId.mk "I-II.q58.a4")).numRes = 3 ∧
    isJointTripleReply (M.disputatio (ArticulusId.mk "I-II.q58.a4")) 2 1 2 3 ∧
    nonBijectiveTopology (M.disputatio (ArticulusId.mk "I-II.q58.a4")) := by
  have hQ57 := hB.2.2.2.1
  have hQ58 := hB.2.2.2.2.1
  have hD := hB.2.2.2.2.2.1.2.2.2
  have hNB := disputatio_I_II_q58_a4_non_bijective
  refine ⟨hQ58.2.2.2.2.2.2.2.1, hQ58.2.2.2.2.2.2.2.2.1,
    hQ57.2.2.2.2.2.2.2.2.2.1, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hD]; exact hNB.1
  · rw [hD]; exact hNB.2.1
  · rw [hD]; exact hNB.2.2.1
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Intentio", "Electio", "Ratio"]
@english_summary "Wisdom, science, understanding, and art can each exist without moral virtue, whereas prudence cannot exist without moral virtue because right estimate of human ends requires rectified appetite, establishing the biconditional inseparability of prudence and moral virtue."
-/
theorem thm_I_II_q58_a5 (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q58_a5_aliae_intellectuales_sine_morali ∧
    M.q58_a5_prudentia_requirit_moralem_rectum_appetitum ∧
    M.q58_a4_moralis_requirit_prudentiam_intellectum ∧
    (∀ (pMoral pPrud : Prop), (pMoral → pPrud) → (pPrud → pMoral) → (pMoral ↔ pPrud)) := by
  have hQ58 := hB.2.2.2.2.1
  have hIp5 := hB.2.2.2.2.2.2.2.2.2.2
  exact ⟨hQ58.2.2.2.2.2.2.2.2.2.1, hQ58.2.2.2.2.2.2.2.2.2.2,
    hQ58.2.2.2.2.2.2.2.2.1,
    (M.ip.bridge_ip_0545_anti_socratism_and_interdependence hIp5).2.2⟩

/-! ### Physics-Invariance Certificate -/

/-- Certifies that all core habit-and-virtue theses under `RespondeoBody M` remain intact while
`IP-PHYS-0541` fails under `ModernDetachedCosmology`. -/
theorem respondeo_independent_of_phys_cosmology
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.q54_a1_multi_habitus_in_una_potentia ∧
    M.q58_a5_prudentia_requirit_moralem_rectum_appetitum ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.ip_phys_0541_elemental_bodily_disposition_analogy
      ModernDetachedCosmology detachedPhysIP :=
  ⟨hB.1.1, hB.2.2.2.2.1.2.2.2.2.2.2.2.2.2.2, ip_phys_0541_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus
