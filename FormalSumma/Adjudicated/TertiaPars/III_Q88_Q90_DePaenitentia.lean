import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q88_Q90_DePaenitentia

/-!
@cluster "III_Q88_Q90_DePaenitentia"
@part "III"
@articles 14
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q88.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "SecundumSe", "PeccatumMortale", "Gratia", "Motus", "Natura", "Ratio", "Circumstantia", "Essentia", "SanguisChristi", "Sacramentum", "Iustitia", "Virtus", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Conveniens", "Possibile", "MediumRationis"]
@english_summary "Adjudicated Lean 4 formalization for ST III, qq. 88-90 (De reditu peccatorum dimissorum, de recuperatione virtutum, et de partibus poenitentiae in generali; 14 articles), integrating ImplicitPremisesIII_Q88_Q90_DePaenitentia (IP-0881..IP-0901), Kernel contracts, PhysicalCosmology invariance, and explicit non-bijective Disputatio representations for III.q88.a4 (0 RES, DirectResp OBJ_1..OBJ_3) and III.q89.a2 (4 RES > 3 OBJ, RES_4 -> SC_1 QUALIFIED_SED_CONTRA)."
-/

namespace FormalSumma.Adjudicated.III_Q88_Q90_DePaenitentia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q88_Q90_DePaenitentia

/-! ### Support Taxonomies & Canonical Article Identifiers -/

/-- Dialectical resolution mode connecting a `Respondeo` or `Ad n` reply to objections or `Sed Contra`. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespAbsorption
  deriving DecidableEq, Repr

/-- Four classic modes of ingratitude by which forgiven sins are said to return *secundum quid* (`III.q88.a2`). -/
inductive SpeciesIngratitudinis where
  | odiumFratris
  | apostasiaAFide
  | contemptusConfessionis
  | poenitereDePoenitentia
  deriving DecidableEq, Repr

/-- Degree of virtue restored to the penitent relative to prior charity (`III.q89.a2`). -/
inductive MensuraRestitutionis where
  | maiorVirtus
  | aequalisVirtus
  | minorVirtus
  deriving DecidableEq, Repr

/-- Twofold dignity lost by sin (`III.q89.a3`): spiritual dignity *coram Deo* vs. canonical/innocence dignity *coram Ecclesia*. -/
inductive SpeciesDignitatis where
  | dignitasGratiaeCoramDeo
  | dignitasInnocentiaeEtOrdinis
  deriving DecidableEq, Repr

/-- Classification of parts in Aristotelian-Thomistic mereology (`III.q90.aa.1-4`). -/
inductive GenusPartis where
  | parsEssentialis
  | parsIntegralis
  | parsSubiectiva
  | parsPotentialis
  deriving DecidableEq, Repr

/-- Three integral parts (*quasi-materia*) of the `Sacramentum` of Penance (`III.q90.aa.2-3`). -/
inductive ParsIntegralisPaenitentiae where
  | contritioCordis
  | confessioOris
  | satisfactioOperis
  deriving DecidableEq, Repr

/-- Three subjective parts (species) of Penance as a `Virtus` (`III.q90.a4`). -/
inductive ParsSubiectivaPaenitentiae where
  | anteBaptismum
  | proPeccatisMortalibus
  | proPeccatisVenialibus
  deriving DecidableEq, Repr

/-- Canonical register tag shared across all 14 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 88-90`. -/
abbrev id_III_q88_a1 : ArticulusId := ⟨"III.q88.a1"⟩
abbrev id_III_q88_a2 : ArticulusId := ⟨"III.q88.a2"⟩
abbrev id_III_q88_a3 : ArticulusId := ⟨"III.q88.a3"⟩
abbrev id_III_q88_a4 : ArticulusId := ⟨"III.q88.a4"⟩
abbrev id_III_q89_a1 : ArticulusId := ⟨"III.q89.a1"⟩
abbrev id_III_q89_a2 : ArticulusId := ⟨"III.q89.a2"⟩
abbrev id_III_q89_a3 : ArticulusId := ⟨"III.q89.a3"⟩
abbrev id_III_q89_a4 : ArticulusId := ⟨"III.q89.a4"⟩
abbrev id_III_q89_a5 : ArticulusId := ⟨"III.q89.a5"⟩
abbrev id_III_q89_a6 : ArticulusId := ⟨"III.q89.a6"⟩
abbrev id_III_q90_a1 : ArticulusId := ⟨"III.q90.a1"⟩
abbrev id_III_q90_a2 : ArticulusId := ⟨"III.q90.a2"⟩
abbrev id_III_q90_a3 : ArticulusId := ⟨"III.q90.a3"⟩
abbrev id_III_q90_a4 : ArticulusId := ⟨"III.q90.a4"⟩

/-- Canonical `Ratio` tokens anchoring conceptual distinctions across `qq. 88-90`. -/
def ratio_ReditusPeccatorum     : Ratio := ⟨"reditusPeccatorumDimissorum"⟩
def ratio_IngratitudoPeccatoris : Ratio := ⟨"ingratitudoPeccatoris"⟩
def ratio_RestitutioDignitatis  : Ratio := ⟨"restitutioDignitatis"⟩
def ratio_OpusMortificatum      : Ratio := ⟨"opusMortificatum"⟩
def ratio_OpusMortuum           : Ratio := ⟨"opusMortuum"⟩
def ratio_MateriaPaenitentiae   : Ratio := ⟨"contritioConfessioSatisfactio"⟩
def ratio_FormaPaenitentiae     : Ratio := ⟨"absolutioSacerdotalis"⟩
def ratio_ResTantumPaenitentiae : Ratio := ⟨"remissioEtReconciliatio"⟩

/-! ### Open Carrier State (`III_Q88_Q90_DePaenitentiaState`) -/

/--
@provenance st_id="III.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "PeccatumMortale", "Gratia", "Motus", "Natura", "Ratio", "Circumstantia", "Sacramentum", "Iustitia", "Virtus"]
@english_summary "Open, clean record state for ST III, qq. 88-90 integrating explicit ImplicitPremises (IP-0881..IP-0901), Kernel contracts, atomic doctrinal Prop fields for all 14 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the many-to-many Disputatio topology including DirectResp absorption (III.q88.a4) and Sed Contra qualification (III.q89.a2)."
-/
structure III_Q88_Q90_DePaenitentiaState where
  -- Explicit unstated bridge premises (`IP-0881..IP-0901`; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.III_Q88_Q90_DePaenitentia.ImplicitPremisesIII_Q88_Q90_DePaenitentia

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  qualReditusPeccatorum     : QualifiedPred Ratio CausalitasModus
  qualIngratitudo           : QualifiedPred Ratio CausalitasModus
  qualRestitutioDignitatis  : QualifiedPred Ratio SpeciesDignitatis
  distOperaMeritoria        : DistinctioReEtRatione Ratio
  triplexPaenitentia        : TriplexSacramentum Ratio Ratio Ratio
  mediumIustitiae           : MediumVirtutis
  genusActusPaenitentiae    : GenusActus
  modusCausaeAbsolutionis   : ModusCausalitatisSacramentalis

  -- Quaestio 88: De reditu peccatorum dimissorum per sequens peccatum (4 articles)
  q88_a1_peccataDimissaNonRedeuntSimpliciter   : Prop
  q88_a1_actusPraeteritusNonFitIterumInEsse    : Prop
  q88_a1_remissioExParteDeiIrrevocabilis       : Prop
  q88_a1_redeuntSecundumQuidPerNovumReatum     : Prop
  q88_a1_peccataDimissaRedeuntSimpliciter      : Prop

  q88_a2_redeuntPerIngratitudinemSecundumQuid  : Prop
  q88_a2_specialiusInQuattuorGeneribusPeccati  : SpeciesIngratitudinis → Prop
  q88_a2_contemptusBeneficiiJustificationis    : Prop
  q88_a2_nullaIngratitudoInSequentiPeccato     : Prop

  q88_a3_reatusProportionalisGravitatiSequentis : Prop
  q88_a3_poenaAeternaSecundumDurationem        : Prop
  q88_a3_distinctioIntensivaSecundumSpecies    : Prop
  q88_a3_reatusSemperMechaniceAequalisPrioribus : Prop

  q88_a4_ingratitudoQuandoqueSpecialePeccatum  : Prop
  q88_a4_ingratitudoQuandoqueCircumstantia     : Prop
  q88_a4_specialisExContemptuDirectoBeneficii  : Prop
  q88_a4_ingratitudoSemperEtSolumSpeciale      : Prop

  -- Quaestio 89: De recuperatione virtutum per poenitentiam (6 articles)
  q89_a1_virtutesInfusaeRestituuntur           : Prop
  q89_a1_gratiaEtCaritasConnectuntVirtutes     : Prop
  q89_a1_sanguisChristiMeritoriusGratiae       : Prop
  q89_a1_gratiaRestituiturSineVirtutibus       : Prop

  q89_a2_restitutioNonSemperInAequaliQuantitate : Prop
  q89_a2_mensuraSecundumMotumLiberiArbitrii     : MensuraRestitutionis → Prop
  q89_a2_cooperatioGratiaeEtFervorisCaritatis   : Prop
  q89_a2_virtutesSemperAequaliterRestituuntur   : Prop

  q89_a3_duplexDignitasAmissaPerPeccatum       : Prop
  q89_a3_dignitasGratiaeCoramDeoRestituibilis  : Prop
  q89_a3_dignitasInnocentiaeNonRestituiturSimp : Prop
  q89_a3_totaDignitasInnocentiaeSemperRedit    : Prop

  q89_a4_operaVirtutumPerPeccatumMortificantur : Prop
  q89_a4_amissioCaritatisImpeditFructumVitae   : Prop
  q89_a4_operaManentInAcceptanceDivinaRadiciter : Prop
  q89_a4_operaInCaritateImpossibiliterMortif   : Prop

  q89_a5_operaMortificataReviviscunt           : Prop
  q89_a5_restitutaCaritasTollitImpedimentum    : Prop
  q89_a5_praemiumSecundumMensuramCaritatis     : Prop
  q89_a5_operaMortificataNunquamReviviscunt    : Prop

  q89_a6_operaMortuaNonVivificantur            : Prop
  q89_a6_operaMortuaSineCaritateAbInitio       : Prop
  q89_a6_duplexSensumOperisMortui              : Prop
  q89_a6_operaMortuaPerPaenitentiamVivificantur : Prop

  -- Quaestio 90: De partibus poenitentiae in generali (4 articles)
  q90_a1_sacramentumPaenitentiaeHabetPartes    : Prop
  q90_a1_actusPaenitentisUtQuasiMateria        : Prop
  q90_a1_virtusHabitusSimplexSinePartibusQuant : Prop
  q90_a1_paenitentiaNullasPartesHabet          : Prop

  q90_a2_tresPartesConvenienterAssignantur     : ParsIntegralisPaenitentiae → Prop
  q90_a2_satisfactioOffensaeCordisOrisEtOperis : Prop
  q90_a2_recompensatioIustitiaeSecundumTriplex : Prop
  q90_a2_partesAssignataeSuntInconvenientes    : Prop

  q90_a3_triaSuntPartesIntegrales                : ParsIntegralisPaenitentiae → Prop
  q90_a3_parsIntegralisRequiriturAdPerfectionem : Prop
  q90_a3_genusPartisIntegralis                 : GenusPartis
  q90_a3_triaSuntPartesSubiectivaeNonIntegrales : Prop

  q90_a4_divisioVirtutisInPartesSubiectivas    : ParsSubiectivaPaenitentiae → Prop
  q90_a4_distinctioSecundumObiectaPeccatorum   : Prop
  q90_a4_genusPartisSubiectivae                : GenusPartis
  q90_a4_divisioInTresSpeciesInconveniens      : Prop

  -- Many-to-many Disputatio resolution topology (2 non-bijective articles: III.q88.a4, III.q89.a2)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  obiectioHold              : ArticulusId → Nat → Prop
  sedContraHold             : ArticulusId → Nat → Prop
  respondeoHold             : ArticulusId → Prop
  responsioHold             : ArticulusId → Nat → Prop
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitDirectResp        : ArticulusId → Nat → Prop
  resolvitSedContra         : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Dialectical Soundness & Per-Article Disputatio Predicates -/

/-- Dialectical soundness linking every resolution edge (`resolvit`, `resolvitDirectResp`, `resolvitSedContra`)
    to refuted objections and active `Respondeo`/`Ad n` replies. -/
def DisputatioSound (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  (∀ a j i, M.resolvit a j i .refutedPremise →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a j i, M.resolvit a j i .distinguishedSecundumQuid →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.resolvitDirectResp a i →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i) ∧
  (∀ a j k, M.resolvitSedContra a j k .qualifiedSedContra →
    M.responsioHold a j ∧ M.sedContraHold a k)

/-- Disputatio predicate for `III.q88.a1` (4 OBJ, 2 SC, 4 RES; bijective). -/
def disputatio_q88_a1 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q88_a1 ∧
  M.numObiectiones id_III_q88_a1 = 4 ∧
  M.numSedContra id_III_q88_a1 = 2 ∧
  M.numResponsiones id_III_q88_a1 = 4 ∧
  M.respondeoHold id_III_q88_a1 ∧
  M.sedContraHold id_III_q88_a1 1 ∧
  M.sedContraHold id_III_q88_a1 2 ∧
  M.resolvit id_III_q88_a1 1 1 .refutedPremise ∧
  M.resolvit id_III_q88_a1 2 2 .refutedPremise ∧
  M.resolvit id_III_q88_a1 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_III_q88_a1 4 4 .distinguishedSecundumQuid

/-- Disputatio predicate for `III.q88.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a2 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q88_a2 ∧
  M.numObiectiones id_III_q88_a2 = 3 ∧
  M.numSedContra id_III_q88_a2 = 1 ∧
  M.numResponsiones id_III_q88_a2 = 3 ∧
  M.respondeoHold id_III_q88_a2 ∧
  M.sedContraHold id_III_q88_a2 1 ∧
  M.resolvit id_III_q88_a2 1 1 .refutedPremise ∧
  M.resolvit id_III_q88_a2 2 2 .refutedPremise ∧
  M.resolvit id_III_q88_a2 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `III.q88.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a3 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q88_a3 ∧
  M.numObiectiones id_III_q88_a3 = 3 ∧
  M.numSedContra id_III_q88_a3 = 1 ∧
  M.numResponsiones id_III_q88_a3 = 3 ∧
  M.respondeoHold id_III_q88_a3 ∧
  M.sedContraHold id_III_q88_a3 1 ∧
  M.resolvit id_III_q88_a3 1 1 .refutedPremise ∧
  M.resolvit id_III_q88_a3 2 2 .refutedPremise ∧
  M.resolvit id_III_q88_a3 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `III.q88.a4` (3 OBJ, 1 SC, 0 RES; `DirectResp` resolves `OBJ_1`, `OBJ_2`, and `OBJ_3`). -/
def disputatio_q88_a4 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.estArticulusNonBijectivus id_III_q88_a4 ∧
  M.numObiectiones id_III_q88_a4 = 3 ∧
  M.numSedContra id_III_q88_a4 = 1 ∧
  M.numResponsiones id_III_q88_a4 = 0 ∧
  M.respondeoHold id_III_q88_a4 ∧
  M.sedContraHold id_III_q88_a4 1 ∧
  M.resolvitDirectResp id_III_q88_a4 1 ∧
  M.resolvitDirectResp id_III_q88_a4 2 ∧
  M.resolvitDirectResp id_III_q88_a4 3 ∧
  (∀ j i m, ¬ M.resolvit id_III_q88_a4 j i m)

/-- Disputatio predicate for `III.q89.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a1 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q89_a1 ∧
  M.numObiectiones id_III_q89_a1 = 3 ∧
  M.numSedContra id_III_q89_a1 = 1 ∧
  M.numResponsiones id_III_q89_a1 = 3 ∧
  M.respondeoHold id_III_q89_a1 ∧
  M.sedContraHold id_III_q89_a1 1 ∧
  M.resolvit id_III_q89_a1 1 1 .refutedPremise ∧
  M.resolvit id_III_q89_a1 2 2 .refutedPremise ∧
  M.resolvit id_III_q89_a1 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `III.q89.a2` (3 OBJ, 1 SC, 4 RES; `RES_4` qualifies `SC_1` via `QUALIFIED_SED_CONTRA`). -/
def disputatio_q89_a2 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.estArticulusNonBijectivus id_III_q89_a2 ∧
  M.numObiectiones id_III_q89_a2 = 3 ∧
  M.numSedContra id_III_q89_a2 = 1 ∧
  M.numResponsiones id_III_q89_a2 = 4 ∧
  M.respondeoHold id_III_q89_a2 ∧
  M.sedContraHold id_III_q89_a2 1 ∧
  M.resolvit id_III_q89_a2 1 1 .refutedPremise ∧
  M.resolvit id_III_q89_a2 2 2 .refutedPremise ∧
  M.resolvit id_III_q89_a2 3 3 .refutedPremise ∧
  M.resolvitSedContra id_III_q89_a2 4 1 .qualifiedSedContra

/-- Disputatio predicate for `III.q89.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a3 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q89_a3 ∧
  M.numObiectiones id_III_q89_a3 = 3 ∧
  M.numSedContra id_III_q89_a3 = 1 ∧
  M.numResponsiones id_III_q89_a3 = 3 ∧
  M.respondeoHold id_III_q89_a3 ∧
  M.sedContraHold id_III_q89_a3 1 ∧
  M.resolvit id_III_q89_a3 1 1 .refutedPremise ∧
  M.resolvit id_III_q89_a3 2 2 .refutedPremise ∧
  M.resolvit id_III_q89_a3 3 3 .refutedPremise

/-- Disputatio predicate for `III.q89.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a4 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q89_a4 ∧
  M.numObiectiones id_III_q89_a4 = 3 ∧
  M.numSedContra id_III_q89_a4 = 1 ∧
  M.numResponsiones id_III_q89_a4 = 3 ∧
  M.respondeoHold id_III_q89_a4 ∧
  M.sedContraHold id_III_q89_a4 1 ∧
  M.resolvit id_III_q89_a4 1 1 .refutedPremise ∧
  M.resolvit id_III_q89_a4 2 2 .refutedPremise ∧
  M.resolvit id_III_q89_a4 3 3 .refutedPremise

/-- Disputatio predicate for `III.q89.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a5 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q89_a5 ∧
  M.numObiectiones id_III_q89_a5 = 3 ∧
  M.numSedContra id_III_q89_a5 = 1 ∧
  M.numResponsiones id_III_q89_a5 = 3 ∧
  M.respondeoHold id_III_q89_a5 ∧
  M.sedContraHold id_III_q89_a5 1 ∧
  M.resolvit id_III_q89_a5 1 1 .refutedPremise ∧
  M.resolvit id_III_q89_a5 2 2 .refutedPremise ∧
  M.resolvit id_III_q89_a5 3 3 .refutedPremise

/-- Disputatio predicate for `III.q89.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a6 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q89_a6 ∧
  M.numObiectiones id_III_q89_a6 = 3 ∧
  M.numSedContra id_III_q89_a6 = 1 ∧
  M.numResponsiones id_III_q89_a6 = 3 ∧
  M.respondeoHold id_III_q89_a6 ∧
  M.sedContraHold id_III_q89_a6 1 ∧
  M.resolvit id_III_q89_a6 1 1 .refutedPremise ∧
  M.resolvit id_III_q89_a6 2 2 .refutedPremise ∧
  M.resolvit id_III_q89_a6 3 3 .refutedPremise

/-- Disputatio predicate for `III.q90.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q90_a1 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q90_a1 ∧
  M.numObiectiones id_III_q90_a1 = 3 ∧
  M.numSedContra id_III_q90_a1 = 1 ∧
  M.numResponsiones id_III_q90_a1 = 3 ∧
  M.respondeoHold id_III_q90_a1 ∧
  M.sedContraHold id_III_q90_a1 1 ∧
  M.resolvit id_III_q90_a1 1 1 .refutedPremise ∧
  M.resolvit id_III_q90_a1 2 2 .refutedPremise ∧
  M.resolvit id_III_q90_a1 3 3 .refutedPremise

/-- Disputatio predicate for `III.q90.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q90_a2 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q90_a2 ∧
  M.numObiectiones id_III_q90_a2 = 4 ∧
  M.numSedContra id_III_q90_a2 = 1 ∧
  M.numResponsiones id_III_q90_a2 = 4 ∧
  M.respondeoHold id_III_q90_a2 ∧
  M.sedContraHold id_III_q90_a2 1 ∧
  M.resolvit id_III_q90_a2 1 1 .refutedPremise ∧
  M.resolvit id_III_q90_a2 2 2 .refutedPremise ∧
  M.resolvit id_III_q90_a2 3 3 .refutedPremise ∧
  M.resolvit id_III_q90_a2 4 4 .refutedPremise

/-- Disputatio predicate for `III.q90.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q90_a3 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q90_a3 ∧
  M.numObiectiones id_III_q90_a3 = 3 ∧
  M.numSedContra id_III_q90_a3 = 1 ∧
  M.numResponsiones id_III_q90_a3 = 3 ∧
  M.respondeoHold id_III_q90_a3 ∧
  M.sedContraHold id_III_q90_a3 1 ∧
  M.resolvit id_III_q90_a3 1 1 .refutedPremise ∧
  M.resolvit id_III_q90_a3 2 2 .refutedPremise ∧
  M.resolvit id_III_q90_a3 3 3 .refutedPremise

/-- Disputatio predicate for `III.q90.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q90_a4 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_III_q90_a4 ∧
  M.numObiectiones id_III_q90_a4 = 3 ∧
  M.numSedContra id_III_q90_a4 = 1 ∧
  M.numResponsiones id_III_q90_a4 = 3 ∧
  M.respondeoHold id_III_q90_a4 ∧
  M.sedContraHold id_III_q90_a4 1 ∧
  M.resolvit id_III_q90_a4 1 1 .refutedPremise ∧
  M.resolvit id_III_q90_a4 2 2 .refutedPremise ∧
  M.resolvit id_III_q90_a4 3 3 .refutedPremise

/-! ### Restrictive Per-Article Clauses & Master `RespondeoBody` -/

/-- `III.q88.a1` clause: forgiven sins never return *simpliciter*, only *secundum quid* by contracting a new *reatus* of ingratitude. -/
def clause_q88_a1 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q88_a1_peccataDimissaNonRedeuntSimpliciter ∧
  M.q88_a1_actusPraeteritusNonFitIterumInEsse ∧
  M.q88_a1_remissioExParteDeiIrrevocabilis ∧
  M.q88_a1_redeuntSecundumQuidPerNovumReatum ∧
  ¬ M.q88_a1_peccataDimissaRedeuntSimpliciter ∧
  ¬ M.qualReditusPeccatorum.simpliciter ratio_ReditusPeccatorum ∧
  M.qualReditusPeccatorum.secundumQuid .perAccidens ratio_ReditusPeccatorum ∧
  disputatio_q88_a1 M

/-- `III.q88.a2` clause: forgiven sins return *secundum quid* via ingratitude, especially in four sins opposed to justification's benefits. -/
def clause_q88_a2 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q88_a2_redeuntPerIngratitudinemSecundumQuid ∧
  M.q88_a2_specialiusInQuattuorGeneribusPeccati .odiumFratris ∧
  M.q88_a2_specialiusInQuattuorGeneribusPeccati .apostasiaAFide ∧
  M.q88_a2_specialiusInQuattuorGeneribusPeccati .contemptusConfessionis ∧
  M.q88_a2_specialiusInQuattuorGeneribusPeccati .poenitereDePoenitentia ∧
  M.q88_a2_contemptusBeneficiiJustificationis ∧
  ¬ M.q88_a2_nullaIngratitudoInSequentiPeccato ∧
  disputatio_q88_a2 M

/-- `III.q88.a3` clause: added *reatus* from ingratitude scales proportionately to the subsequent sin rather than mechanically equalling all prior debts. -/
def clause_q88_a3 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q88_a3_reatusProportionalisGravitatiSequentis ∧
  M.q88_a3_poenaAeternaSecundumDurationem ∧
  M.q88_a3_distinctioIntensivaSecundumSpecies ∧
  ¬ M.q88_a3_reatusSemperMechaniceAequalisPrioribus ∧
  disputatio_q88_a3 M

/-- `III.q88.a4` [NON-BIJ] clause: ingratitude is a *speciale peccatum* (*per se*) when directly contemning a benefit, and a general aggravating circumstance (*per accidens*) in other mortal sins. -/
def clause_q88_a4 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q88_a4_ingratitudoQuandoqueSpecialePeccatum ∧
  M.q88_a4_ingratitudoQuandoqueCircumstantia ∧
  M.q88_a4_specialisExContemptuDirectoBeneficii ∧
  ¬ M.q88_a4_ingratitudoSemperEtSolumSpeciale ∧
  M.qualIngratitudo.secundumQuid .perSe ratio_IngratitudoPeccatoris ∧
  M.qualIngratitudo.secundumQuid .perAccidens ratio_IngratitudoPeccatoris ∧
  ¬ M.qualIngratitudo.simpliciter ratio_IngratitudoPeccatoris ∧
  disputatio_q88_a4 M

/-- `III.q89.a1` clause: all infused virtues are restored through Penance because they are connected with charity and sanctifying grace. -/
def clause_q89_a1 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a1_virtutesInfusaeRestituuntur ∧
  M.q89_a1_gratiaEtCaritasConnectuntVirtutes ∧
  M.q89_a1_sanguisChristiMeritoriusGratiae ∧
  ¬ M.q89_a1_gratiaRestituiturSineVirtutibus ∧
  M.ordoModalis.necessariumExSuppositione M.q89_a1_virtutesInfusaeRestituuntur ∧
  disputatio_q89_a1 M

/-- `III.q89.a2` [NON-BIJ] clause: virtues are restored in greater, equal, or lesser degree according to the penitent's free-will `Motus` and `Gratia`. -/
def clause_q89_a2 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a2_restitutioNonSemperInAequaliQuantitate ∧
  M.q89_a2_mensuraSecundumMotumLiberiArbitrii .maiorVirtus ∧
  M.q89_a2_mensuraSecundumMotumLiberiArbitrii .aequalisVirtus ∧
  M.q89_a2_mensuraSecundumMotumLiberiArbitrii .minorVirtus ∧
  M.q89_a2_cooperatioGratiaeEtFervorisCaritatis ∧
  ¬ M.q89_a2_virtutesSemperAequaliterRestituuntur ∧
  M.ordoModalis.possibile (M.q89_a2_mensuraSecundumMotumLiberiArbitrii .maiorVirtus) ∧
  disputatio_q89_a2 M

/-- `III.q89.a3` clause: grace dignity *coram Deo* is restorable, whereas canonical/innocence dignity is not restored *simpliciter*. -/
def clause_q89_a3 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a3_duplexDignitasAmissaPerPeccatum ∧
  M.q89_a3_dignitasGratiaeCoramDeoRestituibilis ∧
  M.q89_a3_dignitasInnocentiaeNonRestituiturSimp ∧
  ¬ M.q89_a3_totaDignitasInnocentiaeSemperRedit ∧
  ¬ M.qualRestitutioDignitatis.simpliciter ratio_RestitutioDignitatis ∧
  M.qualRestitutioDignitatis.secundumQuid .dignitasGratiaeCoramDeo ratio_RestitutioDignitatis ∧
  ¬ M.qualRestitutioDignitatis.secundumQuid .dignitasInnocentiaeEtOrdinis ratio_RestitutioDignitatis ∧
  disputatio_q89_a3 M

/-- `III.q89.a4` clause: virtuous works done in charity are deadened (*mortificantur*) by subsequent mortal sin, losing vital efficacy without erasure of their past reality. -/
def clause_q89_a4 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a4_operaVirtutumPerPeccatumMortificantur ∧
  M.q89_a4_amissioCaritatisImpeditFructumVitae ∧
  M.q89_a4_operaManentInAcceptanceDivinaRadiciter ∧
  ¬ M.q89_a4_operaInCaritateImpossibiliterMortif ∧
  disputatio_q89_a4 M

/-- `III.q89.a5` clause: works deadened by sin revive (*reviviscant*) through Penance when restored charity removes the impediment. -/
def clause_q89_a5 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a5_operaMortificataReviviscunt ∧
  M.q89_a5_restitutaCaritasTollitImpedimentum ∧
  M.q89_a5_praemiumSecundumMensuramCaritatis ∧
  ¬ M.q89_a5_operaMortificataNunquamReviviscunt ∧
  disputatio_q89_a5 M

/-- `III.q89.a6` clause: dead works (*opera mortua*) performed without charity are never quickened to merit eternal life by subsequent Penance. -/
def clause_q89_a6 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a6_operaMortuaNonVivificantur ∧
  M.q89_a6_operaMortuaSineCaritateAbInitio ∧
  M.q89_a6_duplexSensumOperisMortui ∧
  ¬ M.q89_a6_operaMortuaPerPaenitentiamVivificantur ∧
  M.distOperaMeritoria.idemRe ratio_OpusMortificatum ratio_OpusMortificatum ∧
  M.distOperaMeritoria.differensRatione ratio_OpusMortificatum ratio_OpusMortuum ∧
  disputatio_q89_a6 M

/-- `III.q90.a1` clause: Penance as a `Sacramentum` has parts on the side of the penitent's acts (*quasi-materia*). -/
def clause_q90_a1 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q90_a1_sacramentumPaenitentiaeHabetPartes ∧
  M.q90_a1_actusPaenitentisUtQuasiMateria ∧
  M.q90_a1_virtusHabitusSimplexSinePartibusQuant ∧
  ¬ M.q90_a1_paenitentiaNullasPartesHabet ∧
  M.genusActusPaenitentiae = .actusHumanus ∧
  M.modusCausaeAbsolutionis = .causaInstrumentalis ∧
  disputatio_q90_a1 M

/-- `III.q90.a2` clause: contrition, confession, and satisfaction are fittingly assigned as parts answering offense of heart, mouth, and deed. -/
def clause_q90_a2 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q90_a2_tresPartesConvenienterAssignantur .contritioCordis ∧
  M.q90_a2_tresPartesConvenienterAssignantur .confessioOris ∧
  M.q90_a2_tresPartesConvenienterAssignantur .satisfactioOperis ∧
  M.q90_a2_satisfactioOffensaeCordisOrisEtOperis ∧
  M.q90_a2_recompensatioIustitiaeSecundumTriplex ∧
  ¬ M.q90_a2_partesAssignataeSuntInconvenientes ∧
  M.mediumIustitiae = .mediumRei ∧
  M.triplexPaenitentia.sacramentumTantum = ratio_MateriaPaenitentiae ∧
  M.triplexPaenitentia.resEtSacramentum = ratio_FormaPaenitentiae ∧
  M.triplexPaenitentia.resTantum = ratio_ResTantumPaenitentiae ∧
  M.ordoModalis.conveniens M.q90_a2_recompensatioIustitiaeSecundumTriplex ∧
  disputatio_q90_a2 M

/-- `III.q90.a3` clause: contrition, confession, and satisfaction are integral parts (*partes integrales*) perfecting the sacramental whole, not subjective species. -/
def clause_q90_a3 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q90_a3_triaSuntPartesIntegrales .contritioCordis ∧
  M.q90_a3_triaSuntPartesIntegrales .confessioOris ∧
  M.q90_a3_triaSuntPartesIntegrales .satisfactioOperis ∧
  M.q90_a3_parsIntegralisRequiriturAdPerfectionem ∧
  M.q90_a3_genusPartisIntegralis = .parsIntegralis ∧
  ¬ M.q90_a3_triaSuntPartesSubiectivaeNonIntegrales ∧
  disputatio_q90_a3 M

/-- `III.q90.a4` clause: Penance as a `Virtus` is fittingly divided into three subjective parts: before Baptism, for mortal sins, and for venial sins. -/
def clause_q90_a4 (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q90_a4_divisioVirtutisInPartesSubiectivas .anteBaptismum ∧
  M.q90_a4_divisioVirtutisInPartesSubiectivas .proPeccatisMortalibus ∧
  M.q90_a4_divisioVirtutisInPartesSubiectivas .proPeccatisVenialibus ∧
  M.q90_a4_distinctioSecundumObiectaPeccatorum ∧
  M.q90_a4_genusPartisSubiectivae = .parsSubiectiva ∧
  ¬ M.q90_a4_divisioInTresSpeciesInconveniens ∧
  M.ordoModalis.conveniens M.q90_a4_distinctioSecundumObiectaPeccatorum ∧
  disputatio_q90_a4 M

/-- Restrictive master body for `III_Q88_Q90_DePaenitentia`, conjoining all five explicit
    `ImplicitPremises` (`IP-0881..IP-0901`), full `DisputatioSound` (12 bijective + 2 non-bijective),
    and all 14 article doctrinal clauses. -/
def RespondeoBody (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  allNonPhysicalIP M.ip ∧
  DisputatioSound M ∧
  clause_q88_a1 M ∧
  clause_q88_a2 M ∧
  clause_q88_a3 M ∧
  clause_q88_a4 M ∧
  clause_q89_a1 M ∧
  clause_q89_a2 M ∧
  clause_q89_a3 M ∧
  clause_q89_a4 M ∧
  clause_q89_a5 M ∧
  clause_q89_a6 M ∧
  clause_q90_a1 M ∧
  clause_q90_a2 M ∧
  clause_q90_a3 M ∧
  clause_q90_a4 M

/-! ### Quaestio 88: De Reditu Peccatorum Dimissorum (4 Articles) -/

/--
@provenance st_id="III.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "PeccatumMortale", "Gratia"]
@english_summary "Sins forgiven through Penance never return simpliciter because a past act cannot return in numerical esse and God does not retract remission; they return only secundum quid insofar as subsequent mortal sin contracts a new reatus by ingratitude (IP-0881). Refutes OBJ_1..2 and distinguishes OBJ_3..4."
-/
theorem thm_III_q88_a1 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q88_a1_peccataDimissaNonRedeuntSimpliciter ∧
    M.q88_a1_actusPraeteritusNonFitIterumInEsse ∧
    M.q88_a1_remissioExParteDeiIrrevocabilis ∧
    M.q88_a1_redeuntSecundumQuidPerNovumReatum ∧
    ¬ M.q88_a1_peccataDimissaRedeuntSimpliciter ∧
    ¬ M.qualReditusPeccatorum.simpliciter ratio_ReditusPeccatorum ∧
    M.qualReditusPeccatorum.secundumQuid .perAccidens ratio_ReditusPeccatorum ∧
    M.ip.ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter ∧
    M.sedContraHold id_III_q88_a1 1 ∧
    M.sedContraHold id_III_q88_a1 2 ∧
    ¬ M.obiectioHold id_III_q88_a1 1 ∧
    ¬ M.obiectioHold id_III_q88_a1 2 ∧
    ¬ M.obiectioHold id_III_q88_a1 3 ∧
    ¬ M.obiectioHold id_III_q88_a1 4 ∧
    disputatio_q88_a1 M := by
  rcases hB with ⟨hIP, hDS, hC1, _⟩
  rcases hC1 with ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hSC2, hR1, hR2, hR3, hR4⟩
  have hO1 := (hDS.1 id_III_q88_a1 1 1 hR1).2
  have hO2 := (hDS.1 id_III_q88_a1 2 2 hR2).2
  have hO3 := (hDS.2.1 id_III_q88_a1 3 3 hR3).2
  have hO4 := (hDS.2.1 id_III_q88_a1 4 4 hR4).2
  exact ⟨h1, h2, h3, h4, hNot, hNS, hSec, hIP.1, hSC1, hSC2, hO1, hO2, hO3, hO4,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hSC2, hR1, hR2, hR3, hR4⟩⟩

/--
@provenance st_id="III.q88.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "SecundumQuid", "Gratia", "Circumstantia"]
@english_summary "Forgiven sins return secundum quid through ingratitude in subsequent mortal sin, and more specially in four sins directly opposed to the benefits of justification: hatred of brother, apostasy from faith, contempt of confession, and regret for penance (IP-0882)."
-/
theorem thm_III_q88_a2 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q88_a2_redeuntPerIngratitudinemSecundumQuid ∧
    M.q88_a2_specialiusInQuattuorGeneribusPeccati .odiumFratris ∧
    M.q88_a2_specialiusInQuattuorGeneribusPeccati .apostasiaAFide ∧
    M.q88_a2_specialiusInQuattuorGeneribusPeccati .contemptusConfessionis ∧
    M.q88_a2_specialiusInQuattuorGeneribusPeccati .poenitereDePoenitentia ∧
    M.q88_a2_contemptusBeneficiiJustificationis ∧
    ¬ M.q88_a2_nullaIngratitudoInSequentiPeccato ∧
    ¬ M.obiectioHold id_III_q88_a2 1 ∧
    ¬ M.obiectioHold id_III_q88_a2 2 ∧
    ¬ M.obiectioHold id_III_q88_a2 3 ∧
    disputatio_q88_a2 M := by
  rcases hB with ⟨_, hDS, _, hC2, _⟩
  rcases hC2 with ⟨h1, hO, hA, hC, hP, hCon, hNot, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  exact ⟨h1, hO, hA, hC, hP, hCon, hNot,
    (hDS.1 id_III_q88_a2 1 1 hR1).2,
    (hDS.1 id_III_q88_a2 2 2 hR2).2,
    (hDS.2.1 id_III_q88_a2 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q88.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Ratio", "Circumstantia"]
@english_summary "The debt of punishment incurred by ingratitude in a subsequent sin is not mechanically equal to the sum of all prior forgiven sins, but scales proportionately with the species and gravity of the subsequent sin while incurring eternal duration (IP-0882)."
-/
theorem thm_III_q88_a3 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q88_a3_reatusProportionalisGravitatiSequentis ∧
    M.q88_a3_poenaAeternaSecundumDurationem ∧
    M.q88_a3_distinctioIntensivaSecundumSpecies ∧
    ¬ M.q88_a3_reatusSemperMechaniceAequalisPrioribus ∧
    M.ip.ip_0882_ingratitudo_specialis_et_proportionalitas_reatus ∧
    ¬ M.obiectioHold id_III_q88_a3 1 ∧
    ¬ M.obiectioHold id_III_q88_a3 2 ∧
    ¬ M.obiectioHold id_III_q88_a3 3 ∧
    disputatio_q88_a3 M := by
  rcases hB with ⟨hIP, hDS, _, _, hC3, _⟩
  rcases hC3 with ⟨h1, h2, h3, hNot, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  exact ⟨h1, h2, h3, hNot, hIP.2.1,
    (hDS.1 id_III_q88_a3 1 1 hR1).2,
    (hDS.1 id_III_q88_a3 2 2 hR2).2,
    (hDS.2.1 id_III_q88_a3 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q88.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Circumstantia", "PerSe", "PerAccidens", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "The sinner's ingratitude is a special sin (per se) when directly contemning the benefit of remission, and a general aggravating circumstance (per accidens) in every subsequent mortal sin (IP-0882). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 0 RES; DirectResp resolves OBJ_1, OBJ_2, and OBJ_3)."
-/
theorem thm_III_q88_a4 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q88_a4_ingratitudoQuandoqueSpecialePeccatum ∧
    M.q88_a4_ingratitudoQuandoqueCircumstantia ∧
    M.q88_a4_specialisExContemptuDirectoBeneficii ∧
    ¬ M.q88_a4_ingratitudoSemperEtSolumSpeciale ∧
    M.qualIngratitudo.secundumQuid .perSe ratio_IngratitudoPeccatoris ∧
    M.qualIngratitudo.secundumQuid .perAccidens ratio_IngratitudoPeccatoris ∧
    ¬ M.qualIngratitudo.simpliciter ratio_IngratitudoPeccatoris ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.estArticulusNonBijectivus id_III_q88_a4 ∧
    M.numResponsiones id_III_q88_a4 = 0 ∧
    M.respondeoHold id_III_q88_a4 ∧
    ¬ M.obiectioHold id_III_q88_a4 1 ∧
    ¬ M.obiectioHold id_III_q88_a4 2 ∧
    ¬ M.obiectioHold id_III_q88_a4 3 ∧
    disputatio_q88_a4 M := by
  rcases hB with ⟨_, hDS, _, _, _, hC4, _⟩
  rcases hC4 with ⟨h1, h2, h3, hNot, hPS, hPA, hNS, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hD1, hD2, hD3, hNoRes⟩
  have hNe : CausalitasModus.perSe ≠ CausalitasModus.perAccidens := fun h => CausalitasModus.noConfusion h
  exact ⟨h1, h2, h3, hNot, hPS, hPA, hNS, hNe, hNB, hNR, hResp,
    (hDS.2.2.1 id_III_q88_a4 1 hD1).2,
    (hDS.2.2.1 id_III_q88_a4 2 hD2).2,
    (hDS.2.2.1 id_III_q88_a4 3 hD3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hD1, hD2, hD3, hNoRes⟩⟩

/-! ### Quaestio 89: De Recuperatione Virtutum per Poenitentiam (6 Articles) -/

/--
@provenance st_id="III.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Gratia", "SanguisChristi", "Sacramentum"]
@english_summary "Because sins are pardoned through Penance by the infusion of grace and charity merited by the Blood of Christ, and all infused moral virtues are connected in charity, the virtues are necessarily restored through Penance (IP-0891)."
-/
theorem thm_III_q89_a1 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q89_a1_virtutesInfusaeRestituuntur ∧
    M.q89_a1_gratiaEtCaritasConnectuntVirtutes ∧
    M.q89_a1_sanguisChristiMeritoriusGratiae ∧
    ¬ M.q89_a1_gratiaRestituiturSineVirtutibus ∧
    M.ordoModalis.possibile M.q89_a1_virtutesInfusaeRestituuntur ∧
    M.ip.ip_0891_connexio_virtutum_et_duplex_dignitas ∧
    ¬ M.obiectioHold id_III_q89_a1 1 ∧
    ¬ M.obiectioHold id_III_q89_a1 2 ∧
    ¬ M.obiectioHold id_III_q89_a1 3 ∧
    disputatio_q89_a1 M := by
  rcases hB with ⟨hIP, hDS, _, _, _, _, hC1, _⟩
  rcases hC1 with ⟨h1, h2, h3, hNot, hNec, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  have hPoss := M.ordoModalis.supp_impl_poss _ hNec
  exact ⟨h1, h2, h3, hNot, hPoss, hIP.2.2.1,
    (hDS.1 id_III_q89_a1 1 1 hR1).2,
    (hDS.1 id_III_q89_a1 2 2 hR2).2,
    (hDS.2.1 id_III_q89_a1 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q89.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Motus", "Gratia", "Possibile"]
@english_summary "After Penance the penitent does not necessarily rise to equal virtue, but to greater, equal, or lesser virtue according to the intensity of the free-will movement cooperating with grace (IP-0891). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 4 RES; RES_4 qualifies SC_1 via QUALIFIED_SED_CONTRA)."
-/
theorem thm_III_q89_a2 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q89_a2_restitutioNonSemperInAequaliQuantitate ∧
    M.q89_a2_mensuraSecundumMotumLiberiArbitrii .maiorVirtus ∧
    M.q89_a2_mensuraSecundumMotumLiberiArbitrii .aequalisVirtus ∧
    M.q89_a2_mensuraSecundumMotumLiberiArbitrii .minorVirtus ∧
    M.q89_a2_cooperatioGratiaeEtFervorisCaritatis ∧
    ¬ M.q89_a2_virtutesSemperAequaliterRestituuntur ∧
    M.ordoModalis.possibile (M.q89_a2_mensuraSecundumMotumLiberiArbitrii .maiorVirtus) ∧
    M.estArticulusNonBijectivus id_III_q89_a2 ∧
    M.numObiectiones id_III_q89_a2 < M.numResponsiones id_III_q89_a2 ∧
    M.resolvitSedContra id_III_q89_a2 4 1 .qualifiedSedContra ∧
    M.sedContraHold id_III_q89_a2 1 ∧
    M.responsioHold id_III_q89_a2 4 ∧
    ¬ M.obiectioHold id_III_q89_a2 1 ∧
    ¬ M.obiectioHold id_III_q89_a2 2 ∧
    ¬ M.obiectioHold id_III_q89_a2 3 ∧
    disputatio_q89_a2 M := by
  rcases hB with ⟨_, hDS, _, _, _, _, _, hC2, _⟩
  rcases hC2 with ⟨h1, hMaj, hAeq, hMin, hCoop, hNot, hPoss, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3, hRSC⟩
  have hLt : M.numObiectiones id_III_q89_a2 < M.numResponsiones id_III_q89_a2 := by omega
  have hQSC := hDS.2.2.2 id_III_q89_a2 4 1 hRSC
  exact ⟨h1, hMaj, hAeq, hMin, hCoop, hNot, hPoss, hNB, hLt, hRSC, hQSC.2, hQSC.1,
    (hDS.1 id_III_q89_a2 1 1 hR1).2,
    (hDS.1 id_III_q89_a2 2 2 hR2).2,
    (hDS.1 id_III_q89_a2 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3, hRSC⟩⟩

/--
@provenance st_id="III.q89.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Sin deprives man of a twofold dignity: spiritual dignity before God through grace (which can be restored by Penance) and the dignity of pristine innocence and canonical status before the Church (which is not restored simpliciter) (IP-0891)."
-/
theorem thm_III_q89_a3 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q89_a3_duplexDignitasAmissaPerPeccatum ∧
    M.q89_a3_dignitasGratiaeCoramDeoRestituibilis ∧
    M.q89_a3_dignitasInnocentiaeNonRestituiturSimp ∧
    ¬ M.q89_a3_totaDignitasInnocentiaeSemperRedit ∧
    ¬ M.qualRestitutioDignitatis.simpliciter ratio_RestitutioDignitatis ∧
    M.qualRestitutioDignitatis.secundumQuid .dignitasGratiaeCoramDeo ratio_RestitutioDignitatis ∧
    ¬ M.qualRestitutioDignitatis.secundumQuid .dignitasInnocentiaeEtOrdinis ratio_RestitutioDignitatis ∧
    ¬ M.obiectioHold id_III_q89_a3 1 ∧
    ¬ M.obiectioHold id_III_q89_a3 2 ∧
    ¬ M.obiectioHold id_III_q89_a3 3 ∧
    disputatio_q89_a3 M := by
  rcases hB with ⟨_, hDS, _, _, _, _, _, _, hC3, _⟩
  rcases hC3 with ⟨h1, h2, h3, hNot, hNS, hDG, hDI, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  exact ⟨h1, h2, h3, hNot, hNS, hDG, hDI,
    (hDS.1 id_III_q89_a3 1 1 hR1).2,
    (hDS.1 id_III_q89_a3 2 2 hR2).2,
    (hDS.1 id_III_q89_a3 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q89.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "PeccatumMortale", "Gratia"]
@english_summary "Meritorious works done in charity are deadened (mortificantur) by subsequent mortal sin, because losing charity suspends their actual efficacy toward eternal life without erasing their historical ordination in divine acceptance (IP-0892)."
-/
theorem thm_III_q89_a4 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q89_a4_operaVirtutumPerPeccatumMortificantur ∧
    M.q89_a4_amissioCaritatisImpeditFructumVitae ∧
    M.q89_a4_operaManentInAcceptanceDivinaRadiciter ∧
    ¬ M.q89_a4_operaInCaritateImpossibiliterMortif ∧
    ¬ M.obiectioHold id_III_q89_a4 1 ∧
    ¬ M.obiectioHold id_III_q89_a4 2 ∧
    ¬ M.obiectioHold id_III_q89_a4 3 ∧
    disputatio_q89_a4 M := by
  rcases hB with ⟨_, hDS, _, _, _, _, _, _, _, hC4, _⟩
  rcases hC4 with ⟨h1, h2, h3, hNot, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  exact ⟨h1, h2, h3, hNot,
    (hDS.1 id_III_q89_a4 1 1 hR1).2,
    (hDS.1 id_III_q89_a4 2 2 hR2).2,
    (hDS.1 id_III_q89_a4 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q89.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Gratia", "PeccatumMortale"]
@english_summary "Deeds deadened by subsequent mortal sin are revived by Penance, since restored grace and charity remove the impediment of sin so those works again produce the reward of eternal life according to the measure of recovered charity (IP-0892)."
-/
theorem thm_III_q89_a5 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q89_a5_operaMortificataReviviscunt ∧
    M.q89_a5_restitutaCaritasTollitImpedimentum ∧
    M.q89_a5_praemiumSecundumMensuramCaritatis ∧
    ¬ M.q89_a5_operaMortificataNunquamReviviscunt ∧
    M.ip.ip_0892_vivificatio_operum_per_caritatem_et_mortificatio ∧
    ¬ M.obiectioHold id_III_q89_a5 1 ∧
    ¬ M.obiectioHold id_III_q89_a5 2 ∧
    ¬ M.obiectioHold id_III_q89_a5 3 ∧
    disputatio_q89_a5 M := by
  rcases hB with ⟨hIP, hDS, _, _, _, _, _, _, _, _, hC5, _⟩
  rcases hC5 with ⟨h1, h2, h3, hNot, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  exact ⟨h1, h2, h3, hNot, hIP.2.2.2.1,
    (hDS.1 id_III_q89_a5 1 1 hR1).2,
    (hDS.1 id_III_q89_a5 2 2 hR2).2,
    (hDS.1 id_III_q89_a5 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q89.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Gratia", "Ratio", "IdemRe", "DifferensRatione"]
@english_summary "Dead works (opera mortua), whether sinful or generically good acts done without charity, are not quickened to merit eternal life by subsequent Penance because they lacked the vital principle of charity ab initio, unlike deadened meritorious works (IP-0892)."
-/
theorem thm_III_q89_a6 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q89_a6_operaMortuaNonVivificantur ∧
    M.q89_a6_operaMortuaSineCaritateAbInitio ∧
    M.q89_a6_duplexSensumOperisMortui ∧
    ¬ M.q89_a6_operaMortuaPerPaenitentiamVivificantur ∧
    M.distOperaMeritoria.idemRe ratio_OpusMortificatum ratio_OpusMortificatum ∧
    M.distOperaMeritoria.differensRatione ratio_OpusMortificatum ratio_OpusMortuum ∧
    ¬ M.obiectioHold id_III_q89_a6 1 ∧
    ¬ M.obiectioHold id_III_q89_a6 2 ∧
    ¬ M.obiectioHold id_III_q89_a6 3 ∧
    disputatio_q89_a6 M := by
  rcases hB with ⟨_, hDS, _, _, _, _, _, _, _, _, _, hC6, _⟩
  rcases hC6 with ⟨h1, h2, h3, hNot, hIdem, hDiff, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  exact ⟨h1, h2, h3, hNot, hIdem, hDiff,
    (hDS.1 id_III_q89_a6 1 1 hR1).2,
    (hDS.1 id_III_q89_a6 2 2 hR2).2,
    (hDS.1 id_III_q89_a6 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/-! ### Quaestio 90: De Partibus Poenitentiae in Generali (4 Articles) -/

/--
@provenance st_id="III.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "ActusHumanus", "CausaInstrumentalis"]
@english_summary "While Penance as a habitual virtue is a simple quality without quantitative parts, the Sacrament of Penance has parts on the side of the penitent's human acts serving as quasi-matter alongside instrumental priestly absolution (IP-0901)."
-/
theorem thm_III_q90_a1 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q90_a1_sacramentumPaenitentiaeHabetPartes ∧
    M.q90_a1_actusPaenitentisUtQuasiMateria ∧
    M.q90_a1_virtusHabitusSimplexSinePartibusQuant ∧
    ¬ M.q90_a1_paenitentiaNullasPartesHabet ∧
    M.genusActusPaenitentiae = .actusHumanus ∧
    M.genusActusPaenitentiae ≠ .actusHominis ∧
    M.modusCausaeAbsolutionis = .causaInstrumentalis ∧
    M.modusCausaeAbsolutionis ≠ .causaPrincipalis ∧
    ¬ M.obiectioHold id_III_q90_a1 1 ∧
    ¬ M.obiectioHold id_III_q90_a1 2 ∧
    ¬ M.obiectioHold id_III_q90_a1 3 ∧
    disputatio_q90_a1 M := by
  rcases hB with ⟨_, hDS, _, _, _, _, _, _, _, _, _, _, hC1, _⟩
  rcases hC1 with ⟨h1, h2, h3, hNot, hGA, hMC, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  have hNeGA : M.genusActusPaenitentiae ≠ .actusHominis := by rw [hGA]; intro h; cases h
  have hNeMC : M.modusCausaeAbsolutionis ≠ .causaPrincipalis := by rw [hMC]; intro h; cases h
  exact ⟨h1, h2, h3, hNot, hGA, hNeGA, hMC, hNeMC,
    (hDS.1 id_III_q90_a1 1 1 hR1).2,
    (hDS.1 id_III_q90_a1 2 2 hR2).2,
    (hDS.1 id_III_q90_a1 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Iustitia", "MediumRei", "Conveniens", "Ratio"]
@english_summary "Contrition of heart, confession of mouth, and satisfaction of deed are fittingly assigned as the three parts of Penance constituting its quasi-matter, answering the threefold offense against God and fulfilling the real mean of punitive justice (IP-0901)."
-/
theorem thm_III_q90_a2 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q90_a2_tresPartesConvenienterAssignantur .contritioCordis ∧
    M.q90_a2_tresPartesConvenienterAssignantur .confessioOris ∧
    M.q90_a2_tresPartesConvenienterAssignantur .satisfactioOperis ∧
    M.q90_a2_satisfactioOffensaeCordisOrisEtOperis ∧
    M.q90_a2_recompensatioIustitiaeSecundumTriplex ∧
    ¬ M.q90_a2_partesAssignataeSuntInconvenientes ∧
    M.mediumIustitiae = .mediumRei ∧
    M.mediumIustitiae ≠ .mediumRationis ∧
    M.triplexPaenitentia.sacramentumTantum = ratio_MateriaPaenitentiae ∧
    M.triplexPaenitentia.resEtSacramentum = ratio_FormaPaenitentiae ∧
    M.triplexPaenitentia.resTantum = ratio_ResTantumPaenitentiae ∧
    M.ordoModalis.possibile M.q90_a2_recompensatioIustitiaeSecundumTriplex ∧
    M.ip.ip_0901_mereologia_partium_et_hylomorphia_sacramentalis ∧
    ¬ M.obiectioHold id_III_q90_a2 1 ∧
    ¬ M.obiectioHold id_III_q90_a2 2 ∧
    ¬ M.obiectioHold id_III_q90_a2 3 ∧
    ¬ M.obiectioHold id_III_q90_a2 4 ∧
    disputatio_q90_a2 M := by
  rcases hB with ⟨hIP, hDS, _, _, _, _, _, _, _, _, _, _, _, hC2, _⟩
  rcases hC2 with ⟨hCon, hConf, hSat, hOff, hRec, hNot, hMed, hT1, hT2, hT3, hConv, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3, hR4⟩
  have hNeMed : M.mediumIustitiae ≠ .mediumRationis := by rw [hMed]; intro h; cases h
  have hPoss := M.ordoModalis.conv_impl_poss _ hConv
  exact ⟨hCon, hConf, hSat, hOff, hRec, hNot, hMed, hNeMed, hT1, hT2, hT3, hPoss, hIP.2.2.2.2,
    (hDS.1 id_III_q90_a2 1 1 hR1).2,
    (hDS.1 id_III_q90_a2 2 2 hR2).2,
    (hDS.1 id_III_q90_a2 3 3 hR3).2,
    (hDS.1 id_III_q90_a2 4 4 hR4).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3, hR4⟩⟩

/--
@provenance st_id="III.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Ratio"]
@english_summary "Contrition, confession, and satisfaction are not subjective species of Penance, but integral parts concurring together to perfect the one sacramental whole (IP-0901)."
-/
theorem thm_III_q90_a3 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q90_a3_triaSuntPartesIntegrales .contritioCordis ∧
    M.q90_a3_triaSuntPartesIntegrales .confessioOris ∧
    M.q90_a3_triaSuntPartesIntegrales .satisfactioOperis ∧
    M.q90_a3_parsIntegralisRequiriturAdPerfectionem ∧
    M.q90_a3_genusPartisIntegralis = .parsIntegralis ∧
    M.q90_a3_genusPartisIntegralis ≠ .parsSubiectiva ∧
    ¬ M.q90_a3_triaSuntPartesSubiectivaeNonIntegrales ∧
    ¬ M.obiectioHold id_III_q90_a3 1 ∧
    ¬ M.obiectioHold id_III_q90_a3 2 ∧
    ¬ M.obiectioHold id_III_q90_a3 3 ∧
    disputatio_q90_a3 M := by
  rcases hB with ⟨_, hDS, _, _, _, _, _, _, _, _, _, _, _, _, hC3, _⟩
  rcases hC3 with ⟨hCon, hConf, hSat, hPerf, hGen, hNot, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  have hNeGen : M.q90_a3_genusPartisIntegralis ≠ .parsSubiectiva := by rw [hGen]; intro h; cases h
  exact ⟨hCon, hConf, hSat, hPerf, hGen, hNeGen, hNot,
    (hDS.1 id_III_q90_a3 1 1 hR1).2,
    (hDS.1 id_III_q90_a3 2 2 hR2).2,
    (hDS.1 id_III_q90_a3 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/--
@provenance st_id="III.q90.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "PeccatumMortale", "Conveniens"]
@english_summary "Considered as a virtue acting toward distinct moral objects, Penance is fittingly divided into three subjective parts: penance before Baptism, penance for mortal sins, and penance for venial sins (IP-0901)."
-/
theorem thm_III_q90_a4 (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.q90_a4_divisioVirtutisInPartesSubiectivas .anteBaptismum ∧
    M.q90_a4_divisioVirtutisInPartesSubiectivas .proPeccatisMortalibus ∧
    M.q90_a4_divisioVirtutisInPartesSubiectivas .proPeccatisVenialibus ∧
    M.q90_a4_distinctioSecundumObiectaPeccatorum ∧
    M.q90_a4_genusPartisSubiectivae = .parsSubiectiva ∧
    M.q90_a4_genusPartisSubiectivae ≠ .parsIntegralis ∧
    ¬ M.q90_a4_divisioInTresSpeciesInconveniens ∧
    M.ordoModalis.possibile M.q90_a4_distinctioSecundumObiectaPeccatorum ∧
    ¬ M.obiectioHold id_III_q90_a4 1 ∧
    ¬ M.obiectioHold id_III_q90_a4 2 ∧
    ¬ M.obiectioHold id_III_q90_a4 3 ∧
    disputatio_q90_a4 M := by
  rcases hB with ⟨_, hDS, _, _, _, _, _, _, _, _, _, _, _, _, _, hC4⟩
  rcases hC4 with ⟨hBap, hMor, hVen, hDist, hGen, hNot, hConv, hDisp⟩
  rcases hDisp with ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩
  have hNeGen : M.q90_a4_genusPartisSubiectivae ≠ .parsIntegralis := by rw [hGen]; intro h; cases h
  have hPoss := M.ordoModalis.conv_impl_poss _ hConv
  exact ⟨hBap, hMor, hVen, hDist, hGen, hNeGen, hNot, hPoss,
    (hDS.1 id_III_q90_a4 1 1 hR1).2,
    (hDS.1 id_III_q90_a4 2 2 hR2).2,
    (hDS.1 id_III_q90_a4 3 3 hR3).2,
    ⟨hNB, hNO, hNSC, hNR, hResp, hSC1, hR1, hR2, hR3⟩⟩

/-! ### Non-Bijective Disputatio Landmarks, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="III.q88.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Virtus", "Circumstantia", "Motus"]
@english_summary "Certifies both non-bijective Disputatio structures in III_Q88_Q90_DePaenitentia: III.q88.a4 (0 RES with DirectResp absorbing OBJ_1..OBJ_3) and III.q89.a2 (4 RES > 3 OBJ with RES_4 qualifying SC_1 via QUALIFIED_SED_CONTRA)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_III_q88_a4 ∧
    M.numResponsiones id_III_q88_a4 = 0 ∧
    M.resolvitDirectResp id_III_q88_a4 1 ∧
    M.resolvitDirectResp id_III_q88_a4 2 ∧
    M.resolvitDirectResp id_III_q88_a4 3 ∧
    M.estArticulusNonBijectivus id_III_q89_a2 ∧
    M.numObiectiones id_III_q89_a2 < M.numResponsiones id_III_q89_a2 ∧
    M.resolvitSedContra id_III_q89_a2 4 1 .qualifiedSedContra := by
  have h88 := thm_III_q88_a4 M hB
  have h89 := thm_III_q89_a2 M hB
  rcases h88.2.2.2.2.2.2.2.2.2.2.2.2.2.2 with ⟨hNB1, _, _, hNR1, _, _, hD1, hD2, hD3, _⟩
  rcases h89.2.2.2.2.2.2.2 with ⟨hNB2, hLt, hRSC, _⟩
  exact ⟨hNB1, hNR1, hD1, hD2, hD3, hNB2, hLt, hRSC⟩

/--
@provenance st_id="III.q89.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Virtus", "Sacramentum"]
@english_summary "Demonstrates that key doctrinal mutations across qq. 88-90 are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : III_Q88_Q90_DePaenitentiaState) :
    (M.q88_a1_peccataDimissaRedeuntSimpliciter → ¬ RespondeoBody M) ∧
    (M.q88_a3_reatusSemperMechaniceAequalisPrioribus → ¬ RespondeoBody M) ∧
    (M.q89_a1_gratiaRestituiturSineVirtutibus → ¬ RespondeoBody M) ∧
    (M.q89_a2_virtutesSemperAequaliterRestituuntur → ¬ RespondeoBody M) ∧
    (M.q89_a5_operaMortificataNunquamReviviscunt → ¬ RespondeoBody M) ∧
    (M.q89_a6_operaMortuaPerPaenitentiamVivificantur → ¬ RespondeoBody M) ∧
    (M.q90_a3_triaSuntPartesSubiectivaeNonIntegrales → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_III_q88_a1 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_III_q88_a3 M hB).2.2.2.1 h
  · intro h hB; exact (thm_III_q89_a1 M hB).2.2.2.1 h
  · intro h hB; exact (thm_III_q89_a2 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_III_q89_a5 M hB).2.2.2.1 h
  · intro h hB; exact (thm_III_q89_a6 M hB).2.2.2.1 h
  · intro h hB; exact (thm_III_q90_a3 M hB).2.2.2.2.2.2.1 h

/--
@provenance st_id="III.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "Gratia"]
@english_summary "Physics-invariance witness (IP-PHYS-0881) showing core penitential doctrines hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : III_Q88_Q90_DePaenitentiaState) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile →
      M.q88_a1_peccataDimissaNonRedeuntSimpliciter ∧ M.q89_a1_virtutesInfusaeRestituuntur) ∧
    (¬ C.corpusCaelesteIncorruptibile →
      M.q88_a1_peccataDimissaNonRedeuntSimpliciter ∧ M.q89_a1_virtutesInfusaeRestituuntur) ∧
    (C.elementaQuattuorLocusNat →
      M.q89_a5_operaMortificataReviviscunt ∧ M.q90_a1_sacramentumPaenitentiaeHabetPartes) ∧
    (¬ C.elementaQuattuorLocusNat →
      M.q89_a5_operaMortificataReviviscunt ∧ M.q90_a1_sacramentumPaenitentiaeHabetPartes) := by
  have h88 := (thm_III_q88_a1 M hB).1
  have h89a := (thm_III_q89_a1 M hB).1
  have h89b := (thm_III_q89_a5 M hB).1
  have h90 := (thm_III_q90_a1 M hB).1
  exact ⟨fun _ => ⟨h88, h89a⟩, fun _ => ⟨h88, h89a⟩,
    fun _ => ⟨h89b, h90⟩, fun _ => ⟨h89b, h90⟩⟩

end FormalSumma.Adjudicated.III_Q88_Q90_DePaenitentia
