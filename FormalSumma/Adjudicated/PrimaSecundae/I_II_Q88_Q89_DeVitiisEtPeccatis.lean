import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q88_Q89_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "SecundumSe", "PeccatumMortale", "PeccatumVeniale", "PerSe", "ActusHumanus", "ActusHominis", "Possibile", "Accidens", "Circumstantia", "SecundumQuid", "Simpliciter", "PerAccidens", "AnalogiaEntis", "Substantia", "Ratio", "Motus", "Natura", "StatusViae", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 88-89 (I_II_Q88_Q89_DeVitiisEtPeccatis, 12 articles): Distinction, Generic Difference, Disposition, Transformation, Circumstances of Venial and Mortal Sin (q. 88), and Stain, Pauline Foundation, State of Innocence, Angels, Unbelievers' First Movements, and Original Sin Alone (q. 89). Imports Kernel interfaces and ImplicitPremisesI_II_Q88_Q89_DeVitiisEtPeccatis (IP-0881..IP-0885), explicitly models both non-bijective Disputatio articles (I-II.q89.a4, I-II.q89.a5), and exposes open Prop fields for counterfactual mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q88_Q89_DeVitiisEtPeccatis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q88_Q89_DeVitiisEtPeccatis

/-! ## Adjudicated Cluster Vocabulary -/

/-- Analogy of mortal vs. venial sin to bodily disease (`ST I-II, q. 88, a. 1`). -/
inductive SpeciesPeccati where
  | peccatumMortale
  | peccatumVeniale
  deriving DecidableEq, Repr

/-- Respectus in which venial sin affects order to the ultimate end (`ST I-II, q. 88, a. 1, ad 3`). -/
inductive RespectusOrdinisAdFinem where
  | habitualiterPerCaritatem
  | actualiterInActuSingulari
  deriving DecidableEq, Repr

/-- Three senses in which a sin is called venial (`ST I-II, q. 88, a. 2`). -/
inductive ModusVenialitatis where
  | exEventuPerPaenitentiam
  | exCausaPerInfirmitatemVelIgnorantiam
  | exGenereExObiecto
  deriving DecidableEq, Repr

/-- Modes of dispositive causality from venial to mortal sin (`ST I-II, q. 88, a. 3`). -/
inductive ModusDispositionis where
  | perSeExParteSpeciei
  | perAccidensRemovensProhibens
  | perSeExParteAgentisFinemPonentis
  deriving DecidableEq, Repr

/-- Three senses of a venial sin becoming mortal (`ST I-II, q. 88, a. 4`). -/
inductive ModusTransitionisVenialisAdMortale where
  | idemActusNumeroPrimoVenialisDeindeMortalis
  | perAdditionemNovaeDeformitatisMortalis
  | perAggregationemMultorumVenialium
  deriving DecidableEq, Repr

/-- Spiritual comeliness (*nitor*) affected by sin (`ST I-II, q. 89, a. 1`). -/
inductive RespectusNitorisAnimae where
  | nitorHabitualisGratiaeEtCaritatis
  | nitorActualisActuumVirtutis
  deriving DecidableEq, Repr

/-- Moral agents considered with respect to capacity for venial sin (`ST I-II, q. 89, aa. 3-6`). -/
inductive SubiectumPeccati where
  | homoInStatuInnocentiae
  | angelusBonus
  | angelusMalus
  | infidelisInPrimisMotibus
  | fidelisInPrimisMotibus
  | homoCumSoloPeccatoOriginali
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including direct Respondeo resolution). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | sc1
  | respondeo
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q88_Q89_DeVitiisEtPeccatis`.
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
predicate) alongside `ip : ImplicitPremisesI_II_Q88_Q89_DeVitiisEtPeccatis`, enabling
faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q88_Q89_DeVitiisEtPeccatisState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0881`..`IP-0885`). -/
  ip : ImplicitPremisesI_II_Q88_Q89_DeVitiisEtPeccatis
  /-- Three-tier Thomistic modality separating absolute, suppositional, and fittingness claims. -/
  modalis : OrdoModalis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q88 a.1: Condivision of venial and mortal sin
  venialeEtMortaleConvenienterCondividuntur     : Prop
  divisioAnalogicaPerPriusEtPosterius          : Prop
  mortaleCorruptioPrincipiiVitaeSpiritualis    : Prop
  venialeExcluditOrdinemAdFinem                : QualifiedPred Unit RespectusOrdinisAdFinem
  -- Q88 a.2: Generic difference of mortal and venial sin
  mortalEtVenialeDifferuntGenere               : Prop
  modusVenialitatisValet                       : ModusVenialitatis → Prop
  venialeExGenereAdmittitDistinctasSpecies     : Prop
  -- Q88 a.3: Venial sin as disposition to mortal sin
  venialeEstDispositioAdMortale                : QualifiedPred Unit ModusDispositionis
  -- Q88 a.4: Whether venial sin can become mortal
  transitusVenialisAdMortale                   : ModusTransitionisVenialisAdMortale → Prop
  infinitaeVenialesNonAequantUnamPoenamDamni    : Prop
  -- Q88 a.5: Whether circumstance makes venial sin mortal
  circumstantiaInquantumAccidensFacitMortale   : Prop
  circumstantiaUtDifferentiaSpecificaFacitMortale : Prop
  delectatioMorosaInVenialiNonEstMortalis      : Prop
  -- Q88 a.6: Whether mortal sin can become venial
  mortalePotestFieriVenialeSimpliciter         : Prop
  mortaleExGenereFitVenialeExCausaPerSubstractionemRationis : Prop
  -- Q89 a.1: Stain (macula) in the soul from venial sin
  venialeCausatMaculam                         : QualifiedPred Unit RespectusNitorisAnimae
  venialeNonDiminuitHabitualemCaritatem        : Prop
  -- Q89 a.2: "Wood, hay, and stubble" upon the foundation
  fundamentumEstFidesCaritateFormata           : Prop
  venialiaSignificanturPerLignumFaenumStipulam : Prop
  ignisPurgatoriusVelTribulatioConsumatPraeterFundamentum : Prop
  -- Q89 a.3: Venial sin in the state of innocence
  potuitPeccareVenialiterAnteMortale           : SubiectumPeccati → Prop
  iustitiaOriginalisInfallibiliterOrdinatInferioraRationi : Prop
  -- Q89 a.4: Venial sin in good or wicked angels
  intellectusAngelicusNonEstDiscursivus        : Prop
  potestPeccareVenialiter                      : SubiectumPeccati → Prop
  -- Q89 a.5: First movements of sensuality in unbelievers
  primiMotusInfideliumSuntMortalia             : Prop
  sensualitasFidelisEtInfidelis                : DistinctioReEtRatione SubiectumPeccati
  gratiaSacramentalisNonMinuitCulpaConsensu    : Prop
  -- Q89 a.6: Venial sin with original sin alone
  venialeCumSoloOriginaliAbsqueMortaliPossibile : Prop
  ususRationisObligatAdOrdinationemInDebitumFinem : Prop

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Standard 4-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_4obj_refuted (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q88.a1` core doctrinal clause: venial and mortal sin are fittingly condivided analogically (`IP-0881`). -/
def clause_q88_a1 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem →
    M.venialeEtMortaleConvenienterCondividuntur ∧
    M.divisioAnalogicaPerPriusEtPosterius ∧
    M.mortaleCorruptioPrincipiiVitaeSpiritualis ∧
    ¬ M.venialeExcluditOrdinemAdFinem.simpliciter () ∧
    ¬ M.venialeExcluditOrdinemAdFinem.secundumQuid .habitualiterPerCaritatem () ∧
    M.venialeExcluditOrdinemAdFinem.secundumQuid .actualiterInActuSingulari ()) ∧
  M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q88.a2` core doctrinal clause: mortal and venial sin differ generically (`IP-0881`). -/
def clause_q88_a2 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem →
    M.mortalEtVenialeDifferuntGenere ∧
    (∀ m : ModusVenialitatis, M.modusVenialitatisValet m) ∧
    M.venialeExGenereAdmittitDistinctasSpecies) ∧
  disputatio_3obj_refuted M "I-II.q88.a2"

/-- `I-II.q88.a3` core doctrinal clause: venial sin disposes to mortal sin *per accidens* and *ex parte agentis*, not *per se* by species (`IP-0882`). -/
def clause_q88_a3 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis →
    ¬ M.venialeEstDispositioAdMortale.simpliciter () ∧
    ¬ M.venialeEstDispositioAdMortale.secundumQuid .perSeExParteSpeciei () ∧
    M.venialeEstDispositioAdMortale.secundumQuid .perAccidensRemovensProhibens () ∧
    M.venialeEstDispositioAdMortale.secundumQuid .perSeExParteAgentisFinemPonentis ()) ∧
  M.disputatioEdge ⟨"I-II.q88.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q88.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q88.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q88.a4` core doctrinal clause: one identical venial act cannot become mortal, nor does repetition sum to mortal (`IP-0882`). -/
def clause_q88_a4 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis →
    ¬ M.transitusVenialisAdMortale .idemActusNumeroPrimoVenialisDeindeMortalis ∧
    M.transitusVenialisAdMortale .perAdditionemNovaeDeformitatisMortalis ∧
    ¬ M.transitusVenialisAdMortale .perAggregationemMultorumVenialium ∧
    M.infinitaeVenialesNonAequantUnamPoenamDamni) ∧
  disputatio_4obj_refuted M "I-II.q88.a4"

/-- `I-II.q88.a5` core doctrinal clause: circumstance as accident cannot make venial sin mortal unless it yields a new specific difference (`IP-0883`). -/
def clause_q88_a5 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis →
    ¬ M.circumstantiaInquantumAccidensFacitMortale ∧
    M.circumstantiaUtDifferentiaSpecificaFacitMortale ∧
    M.delectatioMorosaInVenialiNonEstMortalis) ∧
  M.disputatioEdge ⟨"I-II.q88.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q88.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q88.a5"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q88.a6` core doctrinal clause: mortal sin cannot become venial *simpliciter*, only *ex causa* via sudden unreflective act (`IP-0882`). -/
def clause_q88_a6 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis →
    ¬ M.mortalePotestFieriVenialeSimpliciter ∧
    M.mortaleExGenereFitVenialeExCausaPerSubstractionemRationis) ∧
  disputatio_3obj_refuted M "I-II.q88.a6"

/-- `I-II.q89.a1` core doctrinal clause: venial sin causes no stain *simpliciter* on the soul, only impeding actual splendor *secundum quid* (`IP-0883`). -/
def clause_q89_a1 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis →
    ¬ M.venialeCausatMaculam.simpliciter () ∧
    ¬ M.venialeCausatMaculam.secundumQuid .nitorHabitualisGratiaeEtCaritatis () ∧
    M.venialeCausatMaculam.secundumQuid .nitorActualisActuumVirtutis () ∧
    M.venialeNonDiminuitHabitualemCaritatem) ∧
  disputatio_3obj_refuted M "I-II.q89.a1"

/-- `I-II.q89.a2` core doctrinal clause: venial sins are signified by wood, hay, and stubble built beside living faith (`IP-0884`). -/
def clause_q89_a2 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae →
    M.fundamentumEstFidesCaritateFormata ∧
    M.venialiaSignificanturPerLignumFaenumStipulam ∧
    M.ignisPurgatoriusVelTribulatioConsumatPraeterFundamentum) ∧
  disputatio_4obj_refuted M "I-II.q89.a2"

/-- `I-II.q89.a3` core doctrinal clause: man could not commit venial sin in the state of innocence before mortal sin (`IP-0884`). -/
def clause_q89_a3 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae →
    ¬ M.potuitPeccareVenialiterAnteMortale .homoInStatuInnocentiae ∧
    M.iustitiaOriginalisInfallibiliterOrdinatInferioraRationi ∧
    M.modalis.necessariumExSuppositione
      (¬ M.potuitPeccareVenialiterAnteMortale .homoInStatuInnocentiae)) ∧
  disputatio_3obj_refuted M "I-II.q89.a3"

/-- `I-II.q89.a4` core doctrinal clause (non-bijective *Disputatio*): neither good nor wicked angels can sin venially (`IP-0885`). -/
def clause_q89_a4 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis →
    M.intellectusAngelicusNonEstDiscursivus ∧
    ¬ M.potestPeccareVenialiter .angelusBonus ∧
    ¬ M.potestPeccareVenialiter .angelusMalus) ∧
  M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q89.a5` core doctrinal clause (non-bijective *Disputatio*): unconsented first movements of sensuality in unbelievers are not mortal sins (`IP-0885`). -/
def clause_q89_a5 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis →
    ¬ M.primiMotusInfideliumSuntMortalia ∧
    M.potestPeccareVenialiter .infidelisInPrimisMotibus ∧
    M.sensualitasFidelisEtInfidelis.idemRe .infidelisInPrimisMotibus .fidelisInPrimisMotibus ∧
    M.sensualitasFidelisEtInfidelis.differensRatione .infidelisInPrimisMotibus .fidelisInPrimisMotibus ∧
    M.gratiaSacramentalisNonMinuitCulpaConsensu) ∧
  M.disputatioEdge ⟨"I-II.q89.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q89.a5"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q89.a5"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q89.a6` core doctrinal clause: venial sin cannot exist in anyone with original sin alone without mortal sin (`IP-0885`). -/
def clause_q89_a6 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis →
    ¬ M.venialeCumSoloOriginaliAbsqueMortaliPossibile ∧
    ¬ M.potestPeccareVenialiter .homoCumSoloPeccatoOriginali ∧
    M.ususRationisObligatAdOrdinationemInDebitumFinem) ∧
  disputatio_3obj_refuted M "I-II.q89.a6"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 88 sub-conjunction (`I-II.q88.a1` – `I-II.q88.a6`). -/
def RespondeoBodyQ88 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  clause_q88_a1 M ∧ clause_q88_a2 M ∧ clause_q88_a3 M ∧
  clause_q88_a4 M ∧ clause_q88_a5 M ∧ clause_q88_a6 M

/-- Question 89 sub-conjunction (`I-II.q89.a1` – `I-II.q89.a6`). -/
def RespondeoBodyQ89 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  clause_q89_a1 M ∧ clause_q89_a2 M ∧ clause_q89_a3 M ∧
  clause_q89_a4 M ∧ clause_q89_a5 M ∧ clause_q89_a6 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 12 articles of
`ST I-II, qq. 88-89` together with explicit `IP-0881..IP-0885` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfactual-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ88 M ∧
  RespondeoBodyQ89 M

/-! ## Question 88: De veniali et mortali peccato secundum se (`I-II.q88.a1` – `I-II.q88.a6`) -/

/--
@provenance st_id="I-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "AnalogiaEntis", "Simpliciter", "SecundumQuid"]
@english_summary "Venial sin is fittingly condivided with mortal sin analogically (per prius et posterius, non-univocally): mortal sin corrupts the principle of spiritual life (order to the ultimate end), whereas venial sin leaves habitual order intact while erring in actual referral of means (IP-0881). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q88_a1 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    M.venialeEtMortaleConvenienterCondividuntur ∧
    M.divisioAnalogicaPerPriusEtPosterius ∧
    M.mortaleCorruptioPrincipiiVitaeSpiritualis ∧
    ¬ M.venialeExcluditOrdinemAdFinem.simpliciter () ∧
    M.venialeExcluditOrdinemAdFinem.secundumQuid .actualiterInActuSingulari () ∧
    ¬ M.venialeExcluditOrdinemAdFinem.secundumQuid .habitualiterPerCaritatem () ∧
    M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q88.a1"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.1
  have hBridge := M.ip.bridge_ip_0881_analogia_et_qualified_ordo hIP
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.1
  have ⟨hConv, hAnal, hCorr, hNSimp, hNHab, hAct⟩ := hCore hIP
  have hDist := hBridge.2 M.venialeExcluditOrdinemAdFinem () .actualiterInActuSingulari hNSimp hAct
  exact ⟨hBridge.1, hConv, hAnal, hCorr, hDist.1, hDist.2, hNHab, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q88.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "SecundumSe"]
@english_summary "Mortal and venial sin differ generically (ex genere) according to their moral objects—aversion from the ultimate end versus disorder in things toward the end—alongside veniality ex causa and ex eventu (IP-0881). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q88_a2 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.mortalEtVenialeDifferuntGenere ∧
    M.modusVenialitatisValet .exGenereExObiecto ∧
    M.modusVenialitatisValet .exCausaPerInfirmitatemVelIgnorantiam ∧
    M.modusVenialitatisValet .exEventuPerPaenitentiam ∧
    M.venialeExGenereAdmittitDistinctasSpecies ∧
    disputatio_3obj_refuted M "I-II.q88.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hDiff, hModes, hSpec⟩ := hCore hIP
  exact ⟨hDiff, hModes .exGenereExObiecto, hModes .exCausaPerInfirmitatemVelIgnorantiam,
    hModes .exEventuPerPaenitentiam, hSpec, hDisp⟩

/--
@provenance st_id="I-II.q88.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "PeccatumMortale", "PerSe", "PerAccidens"]
@english_summary "Venial sin disposes to mortal sin per accidens (removens prohibens, eroding reverence) and per se only ex parte agentis when delight fixes the end in the venial act, never per se ex parte speciei (IP-0882). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q88_a3 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    ¬ M.venialeEstDispositioAdMortale.simpliciter () ∧
    ¬ M.venialeEstDispositioAdMortale.secundumQuid .perSeExParteSpeciei () ∧
    M.venialeEstDispositioAdMortale.secundumQuid .perAccidensRemovensProhibens () ∧
    M.venialeEstDispositioAdMortale.secundumQuid .perSeExParteAgentisFinemPonentis () ∧
    M.disputatioEdge ⟨"I-II.q88.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q88.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q88.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.1
  have hSep := (M.ip.bridge_ip_0882_causalitas_et_genus_actus hIP).1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.1
  have ⟨hNSimp, hNSpec, hAcc, hAg⟩ := hCore hIP
  exact ⟨hSep, hNSimp, hNSpec, hAcc, hAg, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q88.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "PeccatumMortale", "ActusHumanus", "Possibile"]
@english_summary "One numerically identical venial act cannot become mortal, nor can any accumulation of venial sins equal one mortal sin; a venial sin becomes mortal only dispositively by adding a new mortal deformity (IP-0882). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q88_a4 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.transitusVenialisAdMortale .idemActusNumeroPrimoVenialisDeindeMortalis ∧
    M.transitusVenialisAdMortale .perAdditionemNovaeDeformitatisMortalis ∧
    ¬ M.transitusVenialisAdMortale .perAggregationemMultorumVenialium ∧
    M.infinitaeVenialesNonAequantUnamPoenamDamni ∧
    disputatio_4obj_refuted M "I-II.q88.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.1
  have ⟨hNIdem, hAdd, hNAggr, hInf⟩ := hCore hIP
  exact ⟨hNIdem, hAdd, hNAggr, hInf, hDisp⟩

/--
@provenance st_id="I-II.q88.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Substantia", "PeccatumVeniale", "PeccatumMortale"]
@english_summary "A circumstance insofar as it remains an accident (Accidens) only aggravates within the same species and cannot turn a venial sin mortal unless it introduces a new formal repugnance functioning as specific difference (IP-0883). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q88_a5 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens) ∧
    ¬ M.circumstantiaInquantumAccidensFacitMortale ∧
    M.circumstantiaUtDifferentiaSpecificaFacitMortale ∧
    M.delectatioMorosaInVenialiNonEstMortalis ∧
    M.disputatioEdge ⟨"I-II.q88.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q88.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q88.a5"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have hOnt := (M.ip.bridge_ip_0883_ontologia_accidentis_et_macula hIP).1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.1
  have ⟨hNAcc, hDiff, hMor⟩ := hCore hIP
  exact ⟨hOnt, hNAcc, hDiff, hMor, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q88.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "ActusHominis", "Ratio"]
@english_summary "A mortal sin cannot become venial simpliciter, because perfect and imperfect in sin cannot pass downward by addition; only a generically mortal sin becomes venial ex causa when deliberation of Ratio is subtracted in a sudden movement (IP-0882). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q88_a6 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    ¬ M.mortalePotestFieriVenialeSimpliciter ∧
    M.mortaleExGenereFitVenialeExCausaPerSubstractionemRationis ∧
    disputatio_3obj_refuted M "I-II.q88.a6" := by
  have hIP := hB.1.2.1
  have hGen := (M.ip.bridge_ip_0882_causalitas_et_genus_actus hIP).2
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2
  have ⟨hNSimp, hSub⟩ := hCore hIP
  exact ⟨hGen, hNSimp, hSub, hDisp⟩

/-! ## Question 89: De veniali peccato secundum se et in relatione ad subiecta (`I-II.q89.a1` – `I-II.q89.a6`) -/

/--
@provenance st_id="I-II.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Venial sin causes no stain (macula) simpliciter on the soul because it neither destroys nor diminishes habitual grace and charity, impeding actual comeliness of virtuous acts only secundum quid (IP-0883). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q89_a1 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.venialeCausatMaculam.simpliciter () ∧
    ¬ M.venialeCausatMaculam.secundumQuid .nitorHabitualisGratiaeEtCaritatis () ∧
    M.venialeCausatMaculam.secundumQuid .nitorActualisActuumVirtutis () ∧
    M.venialeNonDiminuitHabitualemCaritatem ∧
    disputatio_3obj_refuted M "I-II.q89.a1" := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0883_ontologia_accidentis_et_macula hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.1
  have ⟨hNSimp, hNHab, hAct, hNDim⟩ := hCore hIP
  have hDist := hBridge.2 M.venialeCausatMaculam () .nitorActualisActuumVirtutis hNSimp hAct
  exact ⟨hDist.1, hNHab, hDist.2, hNDim, hDisp⟩

/--
@provenance st_id="I-II.q89.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "StatusViae", "InVia", "ComprehensorBeatus"]
@english_summary "Venial sins are suitably signified by 'wood, hay, and stubble' built beside the foundation of living faith formed by charity (fides caritate formata), consumed in temporal trials or purgatorial fire while the foundation endures (IP-0884). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q89_a2 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.fundamentumEstFidesCaritateFormata ∧
    M.venialiaSignificanturPerLignumFaenumStipulam ∧
    M.ignisPurgatoriusVelTribulatioConsumatPraeterFundamentum ∧
    disputatio_4obj_refuted M "I-II.q89.a2" := by
  have hIP := hB.1.2.2.2.1
  have hStat := (M.ip.bridge_ip_0884_status_et_modalitas hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1
  have ⟨hFund, hLig, hIgn⟩ := hCore hIP
  exact ⟨hStat, hFund, hLig, hIgn, hDisp⟩

/--
@provenance st_id="I-II.q89.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "Ratio", "Possibile", "Natura"]
@english_summary "Man could not commit a venial sin in the state of innocence before mortal sin, because original justice infallibly subjected the lower powers to Ratio and Ratio to God (IP-0884). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q89_a3 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.potuitPeccareVenialiterAnteMortale .homoInStatuInnocentiae ∧
    M.iustitiaOriginalisInfallibiliterOrdinatInferioraRationi ∧
    M.modalis.possibile (¬ M.potuitPeccareVenialiterAnteMortale .homoInStatuInnocentiae) ∧
    disputatio_3obj_refuted M "I-II.q89.a3" := by
  have hIP := hB.1.2.2.2.1
  have hMod := (M.ip.bridge_ip_0884_status_et_modalitas hIP).2 M.modalis
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hNPot, hIust, hSupp⟩ := hCore hIP
  exact ⟨hNPot, hIust, hMod _ hSupp, hDisp⟩

/--
@provenance st_id="I-II.q89.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "Ratio", "Natura"]
@english_summary "Neither a good nor a wicked angel can commit a venial sin because angelic intellect is non-discursive, apprehending conclusions immediately in principles and tying disordered means directly to aversion from the ultimate end (IP-0885). Non-bijective Disputatio: RES_3 resolves OBJ_1, OBJ_2, and OBJ_3 together. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_1,OBJ_2,OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q89_a4 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCompositaRationalis) ∧
    M.intellectusAngelicusNonEstDiscursivus ∧
    ¬ M.potestPeccareVenialiter .angelusBonus ∧
    ¬ M.potestPeccareVenialiter .angelusMalus ∧
    M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have hSep := (M.ip.bridge_ip_0885_angelus_et_distinctio_rationis hIP).1
  have ⟨hCore, hR1, hR2, hR31, hR32, hR33⟩ := hB.2.2.2.2.2.1
  have ⟨hNonDisc, hNBon, hNMal⟩ := hCore hIP
  exact ⟨hSep, hNonDisc, hNBon, hNMal, hR1, hR2, hR31, hR32, hR33⟩

/--
@provenance st_id="I-II.q89.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "PeccatumMortale", "PeccatumVeniale", "Natura", "IdemRe", "DifferensRatione"]
@english_summary "Unconsented first movements of sensuality in unbelievers are venial rather than mortal sins, because human sensuality shares the same real nature across belief states and grace increases rather than diminishes guilt when consented (IP-0885). Non-bijective Disputatio: RES_1->OBJ_1, RES_2->OBJ_3, OBJ_2 answered directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_2]"
-/
theorem thm_I_II_q89_a5 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.primiMotusInfideliumSuntMortalia ∧
    M.potestPeccareVenialiter .infidelisInPrimisMotibus ∧
    M.sensualitasFidelisEtInfidelis.idemRe .infidelisInPrimisMotibus .fidelisInPrimisMotibus ∧
    M.sensualitasFidelisEtInfidelis.differensRatione .infidelisInPrimisMotibus .fidelisInPrimisMotibus ∧
    M.gratiaSacramentalisNonMinuitCulpaConsensu ∧
    M.disputatioEdge ⟨"I-II.q89.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q89.a5"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q89.a5"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hD2, hR2⟩ := hB.2.2.2.2.2.2.1
  have ⟨hNMort, hVen, hId, hDiff, hGrat⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0885_angelus_et_distinctio_rationis hIP).2
    M.sensualitasFidelisEtInfidelis .infidelisInPrimisMotibus .fidelisInPrimisMotibus hId hDiff
  exact ⟨hNMort, hVen, hDist.1, hDist.2, hGrat, hR1, hD2, hR2⟩

/--
@provenance st_id="I-II.q89.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "PeccatumMortale", "Ratio", "Possibile"]
@english_summary "Venial sin cannot exist in anyone with original sin alone and without mortal sin: prior to the use of reason no actual sin is possible, and at the age of discretion one either orders oneself to God (receiving grace) or commits mortal sin by omission (IP-0885). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q89_a6 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.venialeCumSoloOriginaliAbsqueMortaliPossibile ∧
    ¬ M.potestPeccareVenialiter .homoCumSoloPeccatoOriginali ∧
    M.ususRationisObligatAdOrdinationemInDebitumFinem ∧
    disputatio_3obj_refuted M "I-II.q89.a6" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2
  have ⟨hNPoss, hNPec, hUsus⟩ := hCore hIP
  exact ⟨hNPoss, hNPec, hUsus, hDisp⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of both non-bijective *Disputatio* signatures (`I-II.q89.a4`, `I-II.q89.a5`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q88_Q89_DeVitiisEtPeccatisState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q89.a4"⟩ .res3 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q89.a5"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q89.a5"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q89.a5"⟩ .res2 .obj3 .refutedPremise) := by
  have h89_4 := thm_I_II_q89_a4 M hB
  have h89_5 := thm_I_II_q89_a5 M hB
  exact ⟨⟨h89_4.2.2.2.2.1, h89_4.2.2.2.2.2.1, h89_4.2.2.2.2.2.2.1,
          h89_4.2.2.2.2.2.2.2.1, h89_4.2.2.2.2.2.2.2.2⟩,
         ⟨h89_5.2.2.2.2.2.1, h89_5.2.2.2.2.2.2.1, h89_5.2.2.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 12 article theorems of `I_II_Q88_Q89_DeVitiisEtPeccatis` together. -/
theorem thm_cluster_all_12 (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.venialeEtMortaleConvenienterCondividuntur ∧
    M.mortalEtVenialeDifferuntGenere ∧
    (¬ M.venialeEstDispositioAdMortale.secundumQuid .perSeExParteSpeciei () ∧
      M.venialeEstDispositioAdMortale.secundumQuid .perAccidensRemovensProhibens ()) ∧
    (¬ M.transitusVenialisAdMortale .idemActusNumeroPrimoVenialisDeindeMortalis ∧
      ¬ M.transitusVenialisAdMortale .perAggregationemMultorumVenialium) ∧
    (¬ M.circumstantiaInquantumAccidensFacitMortale ∧
      M.circumstantiaUtDifferentiaSpecificaFacitMortale) ∧
    (¬ M.mortalePotestFieriVenialeSimpliciter ∧
      M.mortaleExGenereFitVenialeExCausaPerSubstractionemRationis) ∧
    (¬ M.venialeCausatMaculam.simpliciter () ∧
      M.venialeCausatMaculam.secundumQuid .nitorActualisActuumVirtutis ()) ∧
    M.fundamentumEstFidesCaritateFormata ∧
    ¬ M.potuitPeccareVenialiterAnteMortale .homoInStatuInnocentiae ∧
    (¬ M.potestPeccareVenialiter .angelusBonus ∧
      ¬ M.potestPeccareVenialiter .angelusMalus) ∧
    (¬ M.primiMotusInfideliumSuntMortalia ∧
      M.potestPeccareVenialiter .infidelisInPrimisMotibus) ∧
    ¬ M.venialeCumSoloOriginaliAbsqueMortaliPossibile :=
  ⟨(thm_I_II_q88_a1 M hB).2.1,
   (thm_I_II_q88_a2 M hB).1,
   ⟨(thm_I_II_q88_a3 M hB).2.2.1, (thm_I_II_q88_a3 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q88_a4 M hB).1, (thm_I_II_q88_a4 M hB).2.2.1⟩,
   ⟨(thm_I_II_q88_a5 M hB).2.1, (thm_I_II_q88_a5 M hB).2.2.1⟩,
   ⟨(thm_I_II_q88_a6 M hB).2.1, (thm_I_II_q88_a6 M hB).2.2.1⟩,
   ⟨(thm_I_II_q89_a1 M hB).1, (thm_I_II_q89_a1 M hB).2.2.1⟩,
   (thm_I_II_q89_a2 M hB).2.1,
   (thm_I_II_q89_a3 M hB).1,
   ⟨(thm_I_II_q89_a4 M hB).2.2.1, (thm_I_II_q89_a4 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q89_a5 M hB).1, (thm_I_II_q89_a5 M hB).2.1⟩,
   (thm_I_II_q89_a6 M hB).1⟩

end FormalSumma.Adjudicated.I_II_Q88_Q89_DeVitiisEtPeccatis
