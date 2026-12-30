import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q84_Q87_DePaenitentia

/-!
@cluster "III_Q84_Q87_DePaenitentia"
@part "III"
@articles 26
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Virtus", "Gratia", "Substantia", "Accidens", "PerSe", "PerAccidens", "Natura", "Possibile", "Habitus", "Ratio", "Simpliciter", "SecundumQuid", "Iustitia", "Motus", "PeccatumMortale", "PeccatumVeniale", "CausaPrincipalis", "CausaInstrumentalis", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "NecessariumExSuppositione", "MediumRei", "StatusViae"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 84-87 (26 articles): the sacrament of Penance (q. 84: sacramental nature, proximate/remote matter, indicative absolution 'Ego te absolvo', non-necessity of imposition of hands, suppositional necessity, 'second plank after shipwreck', institution in the New Law, lifelong internal vs. timed external duration, habitual continuity, indefinite iterability), the virtue of penance (q. 85: moral virtue, special virtue, species of commutative justice secundum quid, will as subject, servile and filial fear, order among virtues), remission of mortal sin (q. 86: remissibility of all sins in via, impossibility without the virtue of penance, indivisible remission of all mortal sins, eternal vs. temporal debt, residual reliquiae, causal primacy of the sacrament), and remission of venial sin (q. 87: virtual displeasure, motion of grace without fresh habitual infusion, sacramentals, impossibility while mortal sin remains). Integrates ImplicitPremisesIII_Q84_Q87_DePaenitentia (IP-0841..IP-0845), explicitly models the non-bijective Disputatio article III.q85.a3, and remains invariant under PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q84_Q87_DePaenitentia

/-! ### Support Types & Canonical Article Identifiers -/

/-- Dialectical resolution mode connecting `Respondeo` or `Ad n` replies to objections or *Sed contra* nodes. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Target node kind inside an article's *Disputatio* graph (`OBJ_i` or `SC_k`). -/
inductive TargetDisputationis where
  | obj (index : Nat)
  | sc  (index : Nat)
  deriving DecidableEq, Repr

/-- Directed edge in an article's many-to-many *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  target    : TargetDisputationis
  resIndex  : Option Nat
  modus     : ModusResolutionis
  deriving DecidableEq, Repr

/-- Static census entry summarizing an article's *Disputatio* shape. -/
structure CensusDisputationis where
  articulus       : ArticulusId
  numObiectiones  : Nat
  numSedContra    : Nat
  numResponsiones : Nat
  estBiectiva     : Bool
  deriving DecidableEq, Repr

/-- Kinds of sin distinguished across `III.q84.a2`, `III.q86`, and `III.q87`. -/
inductive SpeciesPeccati where
  | originale
  | mortaleActuale
  | veniale
  deriving DecidableEq, Repr

/-- Fear stages leading into the act of penance (`III.q85.a5`). -/
inductive SpeciesTimoris where
  | servilis
  | filialis
  deriving DecidableEq, Repr

/-- Three ways venial sins are remitted (`III.q87.a3`). -/
inductive ModusRemissionisVenialis where
  | infusioGratiaePerSacramenta
  | motusDetestationisPeccati
  | motusReverentiaeAdDeum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundum quid`) for Scholastic `distinguo` resolutions across `qq. 84-87`. -/
inductive RespectusPaenitentiae where
  | quoadOccultationemInActuPeccati
  | quoadFundamentumSecundaeAedificationis
  | quoadTabulamSecundamPostNaufragium
  | quoadActumVoluntatisDiversisRespectibus
  | quoadActumImperatumACaritate
  | quoadIustumInterInaequales
  | quoadOrdinemTemporisActus
  | quoadOrdinemNaturaeVirtutum
  | quoadRemissionemSineSacramento
  | quoadRemissionemSineVirtute
  | quoadMaculamPrivationisGratiae
  | quoadMaculamInordinataeAffectionis
  deriving DecidableEq, Repr

/-- Canonical register tag shared across the cluster (`S4_SACRAMENTAL`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 84–87` (26 articles). -/
abbrev id_III_q84_a1  : ArticulusId := ⟨"III.q84.a1"⟩
abbrev id_III_q84_a2  : ArticulusId := ⟨"III.q84.a2"⟩
abbrev id_III_q84_a3  : ArticulusId := ⟨"III.q84.a3"⟩
abbrev id_III_q84_a4  : ArticulusId := ⟨"III.q84.a4"⟩
abbrev id_III_q84_a5  : ArticulusId := ⟨"III.q84.a5"⟩
abbrev id_III_q84_a6  : ArticulusId := ⟨"III.q84.a6"⟩
abbrev id_III_q84_a7  : ArticulusId := ⟨"III.q84.a7"⟩
abbrev id_III_q84_a8  : ArticulusId := ⟨"III.q84.a8"⟩
abbrev id_III_q84_a9  : ArticulusId := ⟨"III.q84.a9"⟩
abbrev id_III_q84_a10 : ArticulusId := ⟨"III.q84.a10"⟩
abbrev id_III_q85_a1  : ArticulusId := ⟨"III.q85.a1"⟩
abbrev id_III_q85_a2  : ArticulusId := ⟨"III.q85.a2"⟩
abbrev id_III_q85_a3  : ArticulusId := ⟨"III.q85.a3"⟩
abbrev id_III_q85_a4  : ArticulusId := ⟨"III.q85.a4"⟩
abbrev id_III_q85_a5  : ArticulusId := ⟨"III.q85.a5"⟩
abbrev id_III_q85_a6  : ArticulusId := ⟨"III.q85.a6"⟩
abbrev id_III_q86_a1  : ArticulusId := ⟨"III.q86.a1"⟩
abbrev id_III_q86_a2  : ArticulusId := ⟨"III.q86.a2"⟩
abbrev id_III_q86_a3  : ArticulusId := ⟨"III.q86.a3"⟩
abbrev id_III_q86_a4  : ArticulusId := ⟨"III.q86.a4"⟩
abbrev id_III_q86_a5  : ArticulusId := ⟨"III.q86.a5"⟩
abbrev id_III_q86_a6  : ArticulusId := ⟨"III.q86.a6"⟩
abbrev id_III_q87_a1  : ArticulusId := ⟨"III.q87.a1"⟩
abbrev id_III_q87_a2  : ArticulusId := ⟨"III.q87.a2"⟩
abbrev id_III_q87_a3  : ArticulusId := ⟨"III.q87.a3"⟩
abbrev id_III_q87_a4  : ArticulusId := ⟨"III.q87.a4"⟩

/-! ### Canonical Carrier State (`III_Q84_Q87_DePaenitentiaState`) -/

/--
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CausaPrincipalis", "CausaInstrumentalis", "Simpliciter", "SecundumQuid", "Iustitia", "MediumRei", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Open canonical state record for ST III, qq. 84-87 (26 articles). All substantive doctrinal propositions, implicit bridge premises (ip), and Disputatio soundness constraints reside in RespondeoBody so a separate Verifier can instantiate Ω₀ and negate individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q84_Q87_DePaenitentiaState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0841`..`IP-0845`)
  ip : ImplicitPremisesIII_Q84_Q87_DePaenitentia
  -- Kernel ontological, modal, distinction, and sacramental backbones
  U                      : Type
  ontologia              : OntologiaPrima U
  ordoModalis            : OrdoModalis
  distinctioConceptualis : DistinctioReEtRatione Ratio
  triplexPaenitentia     : TriplexSacramentum Ratio Ratio Ratio
  -- Designated subjects in `U`
  deus                   : U
  paenitens              : U
  sacerdos               : U
  viator                 : U
  damnatus               : U
  -- Concept-locked Lexicon & status witnesses
  ratioSacramenti        : Ratio
  ratioVirtutis          : Ratio
  statusPaenitentis      : StatusViae
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predOccultatioPeccati  : QualifiedPred U RespectusPaenitentiae
  predFundamentumPoenit  : QualifiedPred U RespectusPaenitentiae
  predGaudiumEtTristitia : QualifiedPred U RespectusPaenitentiae
  predActusCaritatis     : QualifiedPred U RespectusPaenitentiae
  predIustumPaenitentiae : QualifiedPred U RespectusPaenitentiae
  predPrioritasVirtutis  : QualifiedPred U RespectusPaenitentiae
  predRemissioSinePoenit : QualifiedPred U RespectusPaenitentiae
  predMaculaAnimae       : QualifiedPred SpeciesPeccati RespectusPaenitentiae
  -- Question 84, Article 1: Whether Penance is a sacrament
  poenitentiaEstSacramentum              : Prop
  actusPaenitentisProMateriaSensibili    : Prop
  absolutioSacerdotisCompletaForma       : Prop
  sacramentumTantumActusExterni          : Prop
  resEtSacramentumPoenitentiaInterior    : Prop
  resTantumRemissioPeccati               : Prop
  -- Question 84, Article 2: Proper matter of Penance
  actusPaenitentisMateriaProxima         : Prop
  peccataMateriaRemotaDetestanda         : Prop
  respicitPrincipaliter                  : SpeciesPeccati → Prop
  poenitentiaAdProbandumPeccata          : Prop
  -- Question 84, Article 3: Form of Penance ("Ego te absolvo")
  formaSacramentiEgoTeAbsolvo            : Prop
  sacerdosAbsolvitMinisterialiter        : Prop
  formaMereDeprecativaSufficit           : Prop
  requiriturSpecialisRevelatioSacerdoti  : Prop
  -- Question 84, Article 4: Non-necessity of imposition of hands
  impositioManusSignificatAbundantiam    : Prop
  impositioManusNecessariaInPoenitentia  : Prop
  verbaAbsolutionisPerficiuntSacramentum : Prop
  -- Question 84, Article 5: Necessity for salvation
  necessariaExSuppositionePostPeccatum   : Prop
  necessariaAbsoluteProInnocentibus      : Prop
  christusPotuitSineSacramentoAbsolvere  : Prop
  sinePoenitentiaInternaRemissioAdulti   : Prop
  -- Question 84, Article 6: Second plank after shipwreck
  sacramentaPerSePraeceduntPerAccidens   : Prop
  poenitentiaSecundaTabulaPostNaufragium : Prop
  occultatioPeccatiPostFactumEstTabula   : Prop
  -- Question 84, Article 7: Institution in the New Law
  materiaExPrincipioNaturaliRationis     : Prop
  determinatioClaviumExChristiPassione   : Prop
  convenienterInstitutaInNovaLege        : Prop
  christusDebuitIpsaUtendoPeccare        : Prop
  -- Question 84, Article 8: Duration until the end of life
  poenitentiaInternaDuratUsqueAdFinem    : Prop
  poenitentiaExternaAdCertumTempus       : Prop
  licetUnquamDePeccatoPraeteritoComplacere : Prop
  -- Question 84, Article 9: Continuity (habitual vs. actual)
  poenitentiaActualisContinuaPossibilis  : Prop
  poenitentiaHabitualisContinuaDebita    : Prop
  dolorSensitivusEtGaudiumSensitivumSimul : Prop
  dolorModerationeVirtutisRegulatur      : Prop
  -- Question 84, Article 10: Iterability of Penance
  poenitentiaIterariPotestIndefinite     : Prop
  novatianiErraveruntNegandoIterationem  : Prop
  caritasInViaAmittiPotest               : Prop
  misericordiaDeiSuperatNumerumPeccatorum : Prop
  poenitentiaSolemnisSemperIteratur      : Prop
  -- Question 85, Article 1: Whether penance is a virtue
  poenitentiaEstVirtusElectiva           : Prop
  poenitentiaUtPassioEstVirtus           : Prop
  intentioRemovendiOffensamDeiRationabilis : Prop
  -- Question 85, Article 2: Whether penance is a special virtue
  poenitentiaEstVirtusSpecialis          : Prop
  destruitPeccatumUtOffensamDei          : Prop
  poenitentiaEstVirtusGeneralisUtCaritas : Prop
  -- Question 85, Article 3 [NON-BIJ]: Species of justice
  poenitentiaEstSpeciesIustitiae         : Prop
  poenitentiaEstIustitiaCommutativa      : Prop
  poenitentiaEstVirtusTheologica         : Prop
  participatPrudentiamTemperantiamFortitudinem : Prop
  -- Question 85, Article 4: Will as subject of penance
  poenitentiaVirtusInVoluntateSubiectatur : Prop
  poenitentiaPassioInConcupiscibili      : Prop
  poenitentiaInMemoriaSubiectatur        : Prop
  voluntasMovetOmnesPotentiasAnimae      : Prop
  -- Question 85, Article 5: Origin from fear
  principiumActusEstConversioDei         : Prop
  oriturExTimore                         : SpeciesTimoris → Prop
  timorFilialisImmediatumPrincipium      : Prop
  oriturExSoloHomineSineDeo              : Prop
  -- Question 85, Article 6: Order among virtues
  virtutesConnectunturSimulInInfusione   : Prop
  theologicaePraeceduntNaturaPoenitentiam : Prop
  poenitentiaSimpliciterPrimaVirtutum    : Prop
  -- Question 86, Article 1: Remissibility of all mortal sins in via
  omnePeccatumInViaRemissibile           : Prop
  peccatumDamnatorumEtDaemonumRemissibile : Prop
  blasphemiaInSpiritumSanctumImpaenitentiaFinalis : Prop
  -- Question 86, Article 2: Impossibility of pardon without penance
  sineVirtutePoenitentiaeRemissibileAdulti : Prop
  gratiaDeiCausatBonumInGrato            : Prop
  inParvulisSineActuProprioPerGratiam    : Prop
  -- Question 86, Article 3: Indivisible remission of mortal sins
  unumMortaleSineAlioRemittiPotest       : Prop
  omniaMortaliaHabentAversionemADeo      : Prop
  misericordiaDeiPerfecteRemittit        : Prop
  -- Question 86, Article 4: Debt of temporal punishment remaining
  remissaCulpaRemittiturPoenaAeterna     : Prop
  reatusPoenaeTemporalisRemanerePotest   : Prop
  gratiaOperansTollitCulpamEtAeternam    : Prop
  gratiaCooperansTollitTemporalem        : Prop
  -- Question 86, Article 5: Remnants of sin (reliquiae)
  reliquiaeDispositionesRemanerePossunt  : Prop
  reliquiaeSuntDebilitataeNonDominantes  : Prop
  reliquiaeSemperAequaliterInstantaneoTolluntur : Prop
  -- Question 86, Article 6: Forgiveness as effect of penance as virtue and sacrament
  remissioPrincipaliterPerClavesSacramenti : Prop
  remissioSecundarioPerActusVirtutis     : Prop
  virtusPoenitentiaeSolaSineGratiaRemittit : Prop
  -- Question 87, Article 1: Venial sin and virtual displeasure
  venialeSinePoenitentiaSaltemVirtualiRemittitur : Prop
  displicentiaHabitualisSolaSufficitProVeniali : Prop
  requiriturPropositumMinusPeccandiVenialiter : Prop
  -- Question 87, Article 2: No fresh infusion of habitual grace required for venial sin
  venialeContrariaturHabituiCaritatis    : Prop
  venialeImpeditFervoremCaritatis        : Prop
  requiriturNovaInfusioHabitualisProVeniali : Prop
  sufficitMotusGratiaeVelCaritatis       : Prop
  -- Question 87, Article 3: Holy water, breast-beating, and sacramentals
  remittunturVenialiaPer                 : ModusRemissionisVenialis → Prop
  aspersioneAquaeBenedictaeExcitaturFervor : Prop
  tunsioPectorisSemperTollitTotamPoenam  : Prop
  -- Question 87, Article 4: Venial sin not remitted while mortal sin remains
  venialeSineMortaliRemittiPotest        : Prop
  peccatumMortaleExcluditHabitumGratiae  : Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness linking every `nexusResolvit` edge (including many-to-one / fan-out edges
in non-bijective `Disputatio` graphs) to the corresponding resolution and refutation. -/
def DisputatioSound (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, .obj i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i) ∧
  (∀ a k j, M.nexusResolvit ⟨a, .sc k, some j, ModusResolutionis.qualifiedSedContra⟩ →
    M.responsioHold a j ∧ ¬ M.sedContraHold a k)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic implicit premises
`IP-0841..IP-0845`. -/
def ImplicitPremisesActive (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.ip.ip_0841_hylomorphic_penance_and_absolutory_form ∧
  M.ip.ip_0842_suppositional_necessity_and_iterability ∧
  M.ip.ip_0843_penance_virtue_justice_and_will_subject ∧
  M.ip.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
  M.ip.ip_0845_venial_remission_virtual_displeasure_and_grace

/-- `III.q84.a1`: Penance is a true sacrament of the New Law with sensible penitent acts and
priestly absolution (`sacramentum tantum`), interior repentance (`res et sacramentum`), and
remission of sin (`res tantum`). -/
def Body_III_q84_a1 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.poenitentiaEstSacramentum ∧
  M.actusPaenitentisProMateriaSensibili ∧
  M.absolutioSacerdotisCompletaForma ∧
  M.sacramentumTantumActusExterni ∧
  M.resEtSacramentumPoenitentiaInterior ∧
  M.resTantumRemissioPeccati ∧
  M.triplexPaenitentia.sacramentumTantum ≠ M.triplexPaenitentia.resEtSacramentum ∧
  M.triplexPaenitentia.resEtSacramentum ≠ M.triplexPaenitentia.resTantum ∧
  M.respondeoHold id_III_q84_a1 ∧
  M.sedContraHold id_III_q84_a1 1 ∧
  M.nexusResolvit ⟨id_III_q84_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a2`: The penitent's acts are the proximate matter of Penance, while sins (properly
and chiefly actual mortal sins, secondarily venial, not original) are the remote matter to be
detested and destroyed. -/
def Body_III_q84_a2 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.actusPaenitentisMateriaProxima ∧
  M.peccataMateriaRemotaDetestanda ∧
  M.respicitPrincipaliter SpeciesPeccati.mortaleActuale ∧
  ¬ M.respicitPrincipaliter SpeciesPeccati.originale ∧
  ¬ M.respicitPrincipaliter SpeciesPeccati.veniale ∧
  ¬ M.poenitentiaAdProbandumPeccata ∧
  M.respondeoHold id_III_q84_a2 ∧
  M.sedContraHold id_III_q84_a2 1 ∧
  M.nexusResolvit ⟨id_III_q84_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a3`: The sacramental form is the indicative "Ego te absolvo", signifying and
effecting ministerially the loosing of sin's fetters without requiring a special revelation. -/
def Body_III_q84_a3 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.formaSacramentiEgoTeAbsolvo ∧
  M.sacerdosAbsolvitMinisterialiter ∧
  ¬ M.formaMereDeprecativaSufficit ∧
  ¬ M.requiriturSpecialisRevelatioSacerdoti ∧
  M.respondeoHold id_III_q84_a3 ∧
  M.sedContraHold id_III_q84_a3 1 ∧
  M.nexusResolvit ⟨id_III_q84_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a3, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a3, .obj 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a4`: Imposition of the priest's hands is not required for Penance because it
signifies an abundance of ministerial grace rather than the removal of sin. -/
def Body_III_q84_a4 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.impositioManusSignificatAbundantiam ∧
  ¬ M.impositioManusNecessariaInPoenitentia ∧
  M.verbaAbsolutionisPerficiuntSacramentum ∧
  M.respondeoHold id_III_q84_a4 ∧
  M.sedContraHold id_III_q84_a4 1 ∧
  M.nexusResolvit ⟨id_III_q84_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a5`: Penance is necessary for salvation not *absolute* for all, but *ex
suppositione* of post-baptismal mortal sin; Christ could forgive without the rite by His power of
excellence, yet never without interior repentance. -/
def Body_III_q84_a5 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.necessariaExSuppositionePostPeccatum ∧
  M.ordoModalis.necessariumExSuppositione M.necessariaExSuppositionePostPeccatum ∧
  ¬ M.necessariaAbsoluteProInnocentibus ∧
  M.christusPotuitSineSacramentoAbsolvere ∧
  ¬ M.sinePoenitentiaInternaRemissioAdulti ∧
  M.respondeoHold id_III_q84_a5 ∧
  M.sedContraHold id_III_q84_a5 1 ∧
  M.nexusResolvit ⟨id_III_q84_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a6`: Penance is rightly called a second plank after shipwreck relative to the state
of baptismal integrity, distinguishing `OBJ_1` and `OBJ_2` *secundum quid*. -/
def Body_III_q84_a6 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.sacramentaPerSePraeceduntPerAccidens ∧
  M.poenitentiaSecundaTabulaPostNaufragium ∧
  ¬ M.occultatioPeccatiPostFactumEstTabula ∧
  ¬ M.predOccultatioPeccati.simpliciter M.paenitens ∧
  M.predOccultatioPeccati.secundumQuid RespectusPaenitentiae.quoadOccultationemInActuPeccati M.paenitens ∧
  ¬ M.predFundamentumPoenit.simpliciter M.paenitens ∧
  M.predFundamentumPoenit.secundumQuid RespectusPaenitentiae.quoadFundamentumSecundaeAedificationis M.paenitens ∧
  M.respondeoHold id_III_q84_a6 ∧
  M.sedContraHold id_III_q84_a6 1 ∧
  M.nexusResolvit ⟨id_III_q84_a6, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a6, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a7`: Penance was suitably instituted in the New Law, determining natural-law
sorrow by the keys efficacious through Christ's Passion and Resurrection. -/
def Body_III_q84_a7 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.materiaExPrincipioNaturaliRationis ∧
  M.determinatioClaviumExChristiPassione ∧
  M.convenienterInstitutaInNovaLege ∧
  M.ordoModalis.conveniens M.convenienterInstitutaInNovaLege ∧
  ¬ M.christusDebuitIpsaUtendoPeccare ∧
  M.respondeoHold id_III_q84_a7 ∧
  M.sedContraHold id_III_q84_a7 1 ∧
  M.nexusResolvit ⟨id_III_q84_a7, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a7, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a7, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a7, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a8`: Internal penance lasts until the end of this life (never taking complacency
in past sin), whereas external canonical penance is measured for a fixed time. -/
def Body_III_q84_a8 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.poenitentiaInternaDuratUsqueAdFinem ∧
  M.poenitentiaExternaAdCertumTempus ∧
  ¬ M.licetUnquamDePeccatoPraeteritoComplacere ∧
  M.respondeoHold id_III_q84_a8 ∧
  M.sedContraHold id_III_q84_a8 1 ∧
  M.nexusResolvit ⟨id_III_q84_a8, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a8, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a8, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a9`: Actual penance cannot be continuous due to bodily necessities, whereas
habitual penance must be continuous; in the will, saving sorrow coexists with joy over sorrow
under distinct respects (`OBJ_2` distinguished *secundum quid*). -/
def Body_III_q84_a9 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ¬ M.poenitentiaActualisContinuaPossibilis ∧
  M.poenitentiaHabitualisContinuaDebita ∧
  ¬ M.dolorSensitivusEtGaudiumSensitivumSimul ∧
  M.dolorModerationeVirtutisRegulatur ∧
  ¬ M.predGaudiumEtTristitia.simpliciter M.paenitens ∧
  M.predGaudiumEtTristitia.secundumQuid RespectusPaenitentiae.quoadActumVoluntatisDiversisRespectibus M.paenitens ∧
  M.respondeoHold id_III_q84_a9 ∧
  M.sedContraHold id_III_q84_a9 1 ∧
  M.nexusResolvit ⟨id_III_q84_a9, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a9, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a9, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q84.a10`: Penance may be repeated indefinitely as a spiritual medicine (refuting
Novatianism), because charity can be lost in *via* and God's mercy exceeds all sins. -/
def Body_III_q84_a10 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.poenitentiaIterariPotestIndefinite ∧
  M.novatianiErraveruntNegandoIterationem ∧
  M.caritasInViaAmittiPotest ∧
  M.misericordiaDeiSuperatNumerumPeccatorum ∧
  ¬ M.poenitentiaSolemnisSemperIteratur ∧
  M.respondeoHold id_III_q84_a10 ∧
  M.sedContraHold id_III_q84_a10 1 ∧
  M.nexusResolvit ⟨id_III_q84_a10, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a10, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a10, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a10, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a10, .obj 5, some 5, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q84_a10, .obj 6, some 6, ModusResolutionis.refutedPremise⟩

/-- `III.q85.a1`: Penance (as rational election of moderated grief to remove divine offense)
is a virtue, distinct from penance as a sensitive passion. -/
def Body_III_q85_a1 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.poenitentiaEstVirtusElectiva ∧
  ¬ M.poenitentiaUtPassioEstVirtus ∧
  M.intentioRemovendiOffensamDeiRationabilis ∧
  M.respondeoHold id_III_q85_a1 ∧
  M.sedContraHold id_III_q85_a1 1 ∧
  M.nexusResolvit ⟨id_III_q85_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q85.a2`: Penance is a special virtue aiming at the destruction of past sin as an
offense against God, commanded by charity (`OBJ_1` distinguished *secundum quid*). -/
def Body_III_q85_a2 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.poenitentiaEstVirtusSpecialis ∧
  M.destruitPeccatumUtOffensamDei ∧
  ¬ M.poenitentiaEstVirtusGeneralisUtCaritas ∧
  ¬ M.predActusCaritatis.simpliciter M.paenitens ∧
  M.predActusCaritatis.secundumQuid RespectusPaenitentiae.quoadActumImperatumACaritate M.paenitens ∧
  M.respondeoHold id_III_q85_a2 ∧
  M.sedContraHold id_III_q85_a2 1 ∧
  M.nexusResolvit ⟨id_III_q85_a2, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q85.a3` [NON-BIJ]: Penance is a species of commutative justice (*iustum secundum quid*
between unequals, God and man), while participating prudence, temperance, and fortitude.
4 OBJ, 1 SC, 4 RES with fan-out `RES_4 -> OBJ_1, OBJ_2, OBJ_3, OBJ_4`. -/
def Body_III_q85_a3 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.poenitentiaEstSpeciesIustitiae ∧
  M.poenitentiaEstIustitiaCommutativa ∧
  ¬ M.poenitentiaEstVirtusTheologica ∧
  M.participatPrudentiamTemperantiamFortitudinem ∧
  ¬ M.predIustumPaenitentiae.simpliciter M.paenitens ∧
  M.predIustumPaenitentiae.secundumQuid RespectusPaenitentiae.quoadIustumInterInaequales M.paenitens ∧
  M.respondeoHold id_III_q85_a3 ∧
  M.sedContraHold id_III_q85_a3 1 ∧
  M.nexusResolvit ⟨id_III_q85_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a3, .obj 1, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a3, .obj 2, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a3, .obj 3, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a3, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q85.a4`: Penance as a virtue is subjected in the rational appetite (the will), moving
all powers of the soul while presupposing memory of the past. -/
def Body_III_q85_a4 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.poenitentiaVirtusInVoluntateSubiectatur ∧
  M.poenitentiaPassioInConcupiscibili ∧
  ¬ M.poenitentiaInMemoriaSubiectatur ∧
  M.voluntasMovetOmnesPotentiasAnimae ∧
  M.respondeoHold id_III_q85_a4 ∧
  M.sedContraHold id_III_q85_a4 1 ∧
  M.nexusResolvit ⟨id_III_q85_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a4, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q85.a5`: Under God's heart-turning grace, the act of penance arises dispositively
from servile fear and proximately from filial fear. -/
def Body_III_q85_a5 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.principiumActusEstConversioDei ∧
  M.oriturExTimore SpeciesTimoris.servilis ∧
  M.oriturExTimore SpeciesTimoris.filialis ∧
  M.timorFilialisImmediatumPrincipium ∧
  ¬ M.oriturExSoloHomineSineDeo ∧
  M.respondeoHold id_III_q85_a5 ∧
  M.sedContraHold id_III_q85_a5 1 ∧
  M.nexusResolvit ⟨id_III_q85_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q85.a6`: Penance is not *simpliciter* the first of the virtues (theological virtues
precede it in the order of nature), though its act is first in time against sin during
justification. -/
def Body_III_q85_a6 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.virtutesConnectunturSimulInInfusione ∧
  M.theologicaePraeceduntNaturaPoenitentiam ∧
  ¬ M.poenitentiaSimpliciterPrimaVirtutum ∧
  ¬ M.predPrioritasVirtutis.simpliciter M.paenitens ∧
  M.predPrioritasVirtutis.secundumQuid RespectusPaenitentiae.quoadOrdinemTemporisActus M.paenitens ∧
  ¬ M.predPrioritasVirtutis.secundumQuid RespectusPaenitentiae.quoadOrdinemNaturaeVirtutum M.paenitens ∧
  M.respondeoHold id_III_q85_a6 ∧
  M.sedContraHold id_III_q85_a6 1 ∧
  M.nexusResolvit ⟨id_III_q85_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q85_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q86.a1`: Every sin of a wayfarer (*in via*) is remissible by true Penance through
flexible free will, grace, and Christ's Passion (whereas only final impenitence and confirmed
obstinacy of the damned exclude pardon). -/
def Body_III_q86_a1 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.statusPaenitentis = StatusViae.inVia ∧
  M.omnePeccatumInViaRemissibile ∧
  ¬ M.peccatumDamnatorumEtDaemonumRemissibile ∧
  M.blasphemiaInSpiritumSanctumImpaenitentiaFinalis ∧
  M.respondeoHold id_III_q86_a1 ∧
  M.sedContraHold id_III_q86_a1 1 ∧
  M.nexusResolvit ⟨id_III_q86_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q86.a2`: Actual mortal sin cannot be pardoned in adults without the virtue of penance
(though God can pardon without the outward sacrament), distinguishing infant original sin (`OBJ_1`
*secundum quid*). -/
def Body_III_q86_a2 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ¬ M.sineVirtutePoenitentiaeRemissibileAdulti ∧
  M.gratiaDeiCausatBonumInGrato ∧
  M.inParvulisSineActuProprioPerGratiam ∧
  ¬ M.predRemissioSinePoenit.simpliciter M.paenitens ∧
  M.predRemissioSinePoenit.secundumQuid RespectusPaenitentiae.quoadRemissionemSineSacramento M.paenitens ∧
  ¬ M.predRemissioSinePoenit.secundumQuid RespectusPaenitentiae.quoadRemissionemSineVirtute M.paenitens ∧
  M.respondeoHold id_III_q86_a2 ∧
  M.sedContraHold id_III_q86_a2 1 ∧
  M.nexusResolvit ⟨id_III_q86_a2, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q86.a3`: One mortal sin cannot be pardoned without all others, because all mortal
sins share formal *aversio* from God and exclude grace. -/
def Body_III_q86_a3 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ¬ M.unumMortaleSineAlioRemittiPotest ∧
  M.omniaMortaliaHabentAversionemADeo ∧
  M.misericordiaDeiPerfecteRemittit ∧
  M.respondeoHold id_III_q86_a3 ∧
  M.sedContraHold id_III_q86_a3 1 ∧
  M.nexusResolvit ⟨id_III_q86_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a3, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a3, .obj 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q86.a4`: Operating grace remits mortal guilt and eternal punishment immediately,
while a debt of temporal punishment can remain to be satisfied through cooperating grace. -/
def Body_III_q86_a4 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.remissaCulpaRemittiturPoenaAeterna ∧
  M.reatusPoenaeTemporalisRemanerePotest ∧
  M.gratiaOperansTollitCulpamEtAeternam ∧
  M.gratiaCooperansTollitTemporalem ∧
  M.distinctioConceptualis.differensRatione ⟨"reatus_poenae_aeternae"⟩ ⟨"reatus_poenae_temporalis"⟩ ∧
  M.respondeoHold id_III_q86_a4 ∧
  M.sedContraHold id_III_q86_a4 1 ∧
  M.nexusResolvit ⟨id_III_q86_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q86.a5`: Weakened residual dispositions (*reliquiae peccatorum*) may remain after
mortal guilt is remitted, no longer dominating the soul. -/
def Body_III_q86_a5 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.reliquiaeDispositionesRemanerePossunt ∧
  M.reliquiaeSuntDebilitataeNonDominantes ∧
  ¬ M.reliquiaeSemperAequaliterInstantaneoTolluntur ∧
  M.respondeoHold id_III_q86_a5 ∧
  M.sedContraHold id_III_q86_a5 1 ∧
  M.nexusResolvit ⟨id_III_q86_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q86.a6`: Forgiveness of guilt is an effect of penance as a virtue (ordered to grace
and the keys), and still more chiefly of Penance as a sacrament through the power of the keys. -/
def Body_III_q86_a6 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.remissioPrincipaliterPerClavesSacramenti ∧
  M.remissioSecundarioPerActusVirtutis ∧
  ¬ M.virtusPoenitentiaeSolaSineGratiaRemittit ∧
  M.respondeoHold id_III_q86_a6 ∧
  M.sedContraHold id_III_q86_a6 1 ∧
  M.nexusResolvit ⟨id_III_q86_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q86_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q87.a1`: Venial sin cannot be remitted without at least virtual displeasure of penance
(habitual displeasure alone does not suffice), together with a purpose of lessening venial faults. -/
def Body_III_q87_a1 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ¬ M.venialeSinePoenitentiaSaltemVirtualiRemittitur ∧
  ¬ M.displicentiaHabitualisSolaSufficitProVeniali ∧
  M.requiriturPropositumMinusPeccandiVenialiter ∧
  M.respondeoHold id_III_q87_a1 ∧
  M.sedContraHold id_III_q87_a1 1 ∧
  M.nexusResolvit ⟨id_III_q87_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q87.a2`: Remission of venial sin requires not a fresh infusion of habitual grace,
but a movement proceeding from grace/charity (`OBJ_3` stain distinguished *secundum quid*). -/
def Body_III_q87_a2 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ¬ M.venialeContrariaturHabituiCaritatis ∧
  M.venialeImpeditFervoremCaritatis ∧
  ¬ M.requiriturNovaInfusioHabitualisProVeniali ∧
  M.sufficitMotusGratiaeVelCaritatis ∧
  ¬ M.predMaculaAnimae.simpliciter SpeciesPeccati.veniale ∧
  M.predMaculaAnimae.secundumQuid RespectusPaenitentiae.quoadMaculamInordinataeAffectionis SpeciesPeccati.veniale ∧
  ¬ M.predMaculaAnimae.secundumQuid RespectusPaenitentiae.quoadMaculamPrivationisGratiae SpeciesPeccati.veniale ∧
  M.respondeoHold id_III_q87_a2 ∧
  M.sedContraHold id_III_q87_a2 1 ∧
  M.nexusResolvit ⟨id_III_q87_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a2, .obj 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q87.a3`: Holy water, breast-beating, the *Pater Noster*, episcopal blessing, and all
New Law sacraments remit venial sins (and temporal debt proportionally to aroused fervor). -/
def Body_III_q87_a3 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.remittunturVenialiaPer ModusRemissionisVenialis.infusioGratiaePerSacramenta ∧
  M.remittunturVenialiaPer ModusRemissionisVenialis.motusDetestationisPeccati ∧
  M.remittunturVenialiaPer ModusRemissionisVenialis.motusReverentiaeAdDeum ∧
  M.aspersioneAquaeBenedictaeExcitaturFervor ∧
  ¬ M.tunsioPectorisSemperTollitTotamPoenam ∧
  M.respondeoHold id_III_q87_a3 ∧
  M.sedContraHold id_III_q87_a3 1 ∧
  M.nexusResolvit ⟨id_III_q87_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q87.a4`: No venial sin can be remitted without mortal sin being remitted, because
mortal sin wholly excludes the habit of grace required for any act of grace. -/
def Body_III_q87_a4 (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ¬ M.venialeSineMortaliRemittiPotest ∧
  M.peccatumMortaleExcluditHabitumGratiae ∧
  M.respondeoHold id_III_q87_a4 ∧
  M.sedContraHold id_III_q87_a4 1 ∧
  M.nexusResolvit ⟨id_III_q87_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q87_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine across all 26
articles of `III_Q84_Q87_DePaenitentia`, explicitly gated on `ImplicitPremisesActive`
(`IP-0841..IP-0845`) and `DisputatioSound`. Negating any thesis, implicit premise, or dialectical
edge yields a counterfeit-satisfiable mutant witnessing `Mutant M ∧ ¬ RespondeoBody M`. -/
def RespondeoBody (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q84_a1 M ∧
  Body_III_q84_a2 M ∧
  Body_III_q84_a3 M ∧
  Body_III_q84_a4 M ∧
  Body_III_q84_a5 M ∧
  Body_III_q84_a6 M ∧
  Body_III_q84_a7 M ∧
  Body_III_q84_a8 M ∧
  Body_III_q84_a9 M ∧
  Body_III_q84_a10 M ∧
  Body_III_q85_a1 M ∧
  Body_III_q85_a2 M ∧
  Body_III_q85_a3 M ∧
  Body_III_q85_a4 M ∧
  Body_III_q85_a5 M ∧
  Body_III_q85_a6 M ∧
  Body_III_q86_a1 M ∧
  Body_III_q86_a2 M ∧
  Body_III_q86_a3 M ∧
  Body_III_q86_a4 M ∧
  Body_III_q86_a5 M ∧
  Body_III_q86_a6 M ∧
  Body_III_q87_a1 M ∧
  Body_III_q87_a2 M ∧
  Body_III_q87_a3 M ∧
  Body_III_q87_a4 M

/-! ### Twenty-Six Proved Article Theorems (`ST III, qq. 84–87`) -/

/--
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "Gratia"]
@english_summary "Whether Penance is a sacrament. Proves Penance is a true sacrament of the New Law uniting the penitent's sensible acts and the priest's absolution (sacramentum tantum), interior repentance (res et sacramentum), and remission of sin (res tantum) (IP-0841), refuting all three objections."
-/
theorem thm_III_q84_a1 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    M.poenitentiaEstSacramentum ∧
    M.actusPaenitentisProMateriaSensibili ∧
    M.absolutioSacerdotisCompletaForma ∧
    M.sacramentumTantumActusExterni ∧
    M.resEtSacramentumPoenitentiaInterior ∧
    M.resTantumRemissioPeccati ∧
    M.triplexPaenitentia.sacramentumTantum ≠ M.triplexPaenitentia.resEtSacramentum ∧
    M.triplexPaenitentia.resEtSacramentum ≠ M.triplexPaenitentia.resTantum ∧
    M.sedContraHold id_III_q84_a1 1 ∧
    ¬ M.obiectioHold id_III_q84_a1 1 ∧
    ¬ M.obiectioHold id_III_q84_a1 2 ∧
    ¬ M.obiectioHold id_III_q84_a1 3 := by
  rcases hB with ⟨hIP, hDisp, h84_1, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_1 with ⟨hSac, hMat, hForm, hST, hRS, hRT, hNeq1, hNeq2, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hSac, hMat, hForm, hST, hRS, hRT, hNeq1, hNeq2, hSC,
         (hRef id_III_q84_a1 1 1 hE1).2,
         (hRef id_III_q84_a1 2 2 hE2).2,
         (hRef id_III_q84_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q84.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PeccatumMortale", "PeccatumVeniale", "Ratio"]
@english_summary "Whether sins are the proper matter of Penance. Proves the penitent's acts are proximate matter while sins are remote matter for detestation and destruction—properly and chiefly actual mortal sins, secondarily venial, not original (IP-0841), refuting all three objections."
-/
theorem thm_III_q84_a2 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    M.actusPaenitentisMateriaProxima ∧
    M.peccataMateriaRemotaDetestanda ∧
    M.respicitPrincipaliter SpeciesPeccati.mortaleActuale ∧
    ¬ M.respicitPrincipaliter SpeciesPeccati.originale ∧
    ¬ M.respicitPrincipaliter SpeciesPeccati.veniale ∧
    ¬ M.poenitentiaAdProbandumPeccata ∧
    M.sedContraHold id_III_q84_a2 1 ∧
    ¬ M.obiectioHold id_III_q84_a2 1 ∧
    ¬ M.obiectioHold id_III_q84_a2 2 ∧
    ¬ M.obiectioHold id_III_q84_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, h84_2, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_2 with ⟨hProx, hRem, hMort, hNotOrig, hNotVen, hNotProb, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hProx, hRem, hMort, hNotOrig, hNotVen, hNotProb, hSC,
         (hRef id_III_q84_a2 1 1 hE1).2,
         (hRef id_III_q84_a2 2 2 hE2).2,
         (hRef id_III_q84_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q84.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaInstrumentalis", "CausaPrincipalis", "Virtus"]
@english_summary "Whether the form of this sacrament is 'I absolve thee'. Proves the indicative 'Ego te absolvo' is the fitting instrumental form perfecting Penance by removing sin's fetters without requiring special revelation (IP-0841), refuting all five objections."
-/
theorem thm_III_q84_a3 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    M.formaSacramentiEgoTeAbsolvo ∧
    M.sacerdosAbsolvitMinisterialiter ∧
    ¬ M.formaMereDeprecativaSufficit ∧
    ¬ M.requiriturSpecialisRevelatioSacerdoti ∧
    M.sedContraHold id_III_q84_a3 1 ∧
    ¬ M.obiectioHold id_III_q84_a3 1 ∧
    ¬ M.obiectioHold id_III_q84_a3 2 ∧
    ¬ M.obiectioHold id_III_q84_a3 3 ∧
    ¬ M.obiectioHold id_III_q84_a3 4 ∧
    ¬ M.obiectioHold id_III_q84_a3 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, h84_3, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_3 with ⟨hForm, hMin, hNotDep, hNotRev, _, hSC, hE1, hE2, hE3, hE4, hE5⟩
  exact ⟨hIP1, hForm, hMin, hNotDep, hNotRev, hSC,
         (hRef id_III_q84_a3 1 1 hE1).2,
         (hRef id_III_q84_a3 2 2 hE2).2,
         (hRef id_III_q84_a3 3 3 hE3).2,
         (hRef id_III_q84_a3 4 4 hE4).2,
         (hRef id_III_q84_a3 5 5 hE5).2⟩

/--
@provenance st_id="III.q84.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Virtus"]
@english_summary "Whether imposition of the priest's hands is necessary for this sacrament. Proves imposition of hands signifies an abundance of grace (as in Confirmation and Order) rather than removal of sin, so absolving words alone perfect Penance (IP-0841), refuting all three objections."
-/
theorem thm_III_q84_a4 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    M.impositioManusSignificatAbundantiam ∧
    ¬ M.impositioManusNecessariaInPoenitentia ∧
    M.verbaAbsolutionisPerficiuntSacramentum ∧
    M.sedContraHold id_III_q84_a4 1 ∧
    ¬ M.obiectioHold id_III_q84_a4 1 ∧
    ¬ M.obiectioHold id_III_q84_a4 2 ∧
    ¬ M.obiectioHold id_III_q84_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, h84_4, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_4 with ⟨hAbund, hNotNec, hPerf, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hAbund, hNotNec, hPerf, hSC,
         (hRef id_III_q84_a4 1 1 hE1).2,
         (hRef id_III_q84_a4 2 2 hE2).2,
         (hRef id_III_q84_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q84.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["NecessariumExSuppositione", "Possibile", "Gratia", "Sacramentum"]
@english_summary "Whether this sacrament is necessary for salvation. Proves Penance is necessary ex suppositione (and therefore possible) for post-baptismal sinners, not absolutely for the innocent, and while Christ could forgive without the outward rite by His power of excellence, adults are never forgiven without interior repentance (IP-0842), refuting all three objections."
-/
theorem thm_III_q84_a5 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0842_suppositional_necessity_and_iterability ∧
    M.necessariaExSuppositionePostPeccatum ∧
    M.ordoModalis.possibile M.necessariaExSuppositionePostPeccatum ∧
    ¬ M.necessariaAbsoluteProInnocentibus ∧
    M.christusPotuitSineSacramentoAbsolvere ∧
    ¬ M.sinePoenitentiaInternaRemissioAdulti ∧
    M.sedContraHold id_III_q84_a5 1 ∧
    ¬ M.obiectioHold id_III_q84_a5 1 ∧
    ¬ M.obiectioHold id_III_q84_a5 2 ∧
    ¬ M.obiectioHold id_III_q84_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, h84_5, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_5 with ⟨hNec, hSupp, hNotAbs, hExc, hNotInt, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hNec, M.ordoModalis.supp_impl_poss _ hSupp, hNotAbs, hExc, hNotInt, hSC,
         (hRef id_III_q84_a5 1 1 hE1).2,
         (hRef id_III_q84_a5 2 2 hE2).2,
         (hRef id_III_q84_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q84.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Sacramentum"]
@english_summary "Whether Penance is a second plank after shipwreck. Proves per se sacraments precede per accidens remedies so Penance stands second to the state of baptismal integrity (IP-0842), distinguishing OBJ_1 and OBJ_2 secundum quid and refuting OBJ_3."
-/
theorem thm_III_q84_a6 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0842_suppositional_necessity_and_iterability ∧
    M.sacramentaPerSePraeceduntPerAccidens ∧
    M.poenitentiaSecundaTabulaPostNaufragium ∧
    ¬ M.occultatioPeccatiPostFactumEstTabula ∧
    (¬ M.predOccultatioPeccati.simpliciter M.paenitens ∧
     M.predOccultatioPeccati.secundumQuid RespectusPaenitentiae.quoadOccultationemInActuPeccati M.paenitens) ∧
    (¬ M.predFundamentumPoenit.simpliciter M.paenitens ∧
     M.predFundamentumPoenit.secundumQuid RespectusPaenitentiae.quoadFundamentumSecundaeAedificationis M.paenitens) ∧
    M.sedContraHold id_III_q84_a6 1 ∧
    ¬ M.obiectioHold id_III_q84_a6 1 ∧
    ¬ M.obiectioHold id_III_q84_a6 2 ∧
    ¬ M.obiectioHold id_III_q84_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, h84_6, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h84_6 with ⟨hPS, hTab, hNotOcc, hNS1, hSec1, hNS2, hSec2, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hPS, hTab, hNotOcc,
         distinguo_simpliciter_secundumQuid M.predOccultatioPeccati M.paenitens
           RespectusPaenitentiae.quoadOccultationemInActuPeccati hNS1 hSec1,
         distinguo_simpliciter_secundumQuid M.predFundamentumPoenit M.paenitens
           RespectusPaenitentiae.quoadFundamentumSecundaeAedificationis hNS2 hSec2,
         hSC,
         (hDist id_III_q84_a6 1 1 hE1).2,
         (hDist id_III_q84_a6 2 2 hE2).2,
         (hRef id_III_q84_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q84.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Natura", "Ratio", "Possibile", "Sacramentum"]
@english_summary "Whether this sacrament was suitably instituted in the New Law. Proves natural-law sorrow is specifically determined by Christ's institution of the keys efficacious through His Passion and Resurrection (IP-0841), establishing fittingness and possibility while refuting all four objections."
-/
theorem thm_III_q84_a7 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    M.materiaExPrincipioNaturaliRationis ∧
    M.determinatioClaviumExChristiPassione ∧
    M.convenienterInstitutaInNovaLege ∧
    M.ordoModalis.possibile M.convenienterInstitutaInNovaLege ∧
    ¬ M.christusDebuitIpsaUtendoPeccare ∧
    M.sedContraHold id_III_q84_a7 1 ∧
    ¬ M.obiectioHold id_III_q84_a7 1 ∧
    ¬ M.obiectioHold id_III_q84_a7 2 ∧
    ¬ M.obiectioHold id_III_q84_a7 3 ∧
    ¬ M.obiectioHold id_III_q84_a7 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, h84_7, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_7 with ⟨hNat, hDet, hConv, hModConv, hNotSin, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP1, hNat, hDet, hConv, M.ordoModalis.conv_impl_poss _ hModConv, hNotSin, hSC,
         (hRef id_III_q84_a7 1 1 hE1).2,
         (hRef id_III_q84_a7 2 2 hE2).2,
         (hRef id_III_q84_a7 3 3 hE3).2,
         (hRef id_III_q84_a7 4 4 hE4).2⟩

/--
@provenance st_id="III.q84.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["StatusViae", "Sacramentum", "PeccatumMortale"]
@english_summary "Whether Penance should last till the end of life. Proves internal penance (never taking complacency in past sin) endures until death in this sorrow-susceptible life, whereas external canonical penance is bounded to a fixed time (IP-0842), refuting all three objections."
-/
theorem thm_III_q84_a8 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0842_suppositional_necessity_and_iterability ∧
    M.poenitentiaInternaDuratUsqueAdFinem ∧
    M.poenitentiaExternaAdCertumTempus ∧
    ¬ M.licetUnquamDePeccatoPraeteritoComplacere ∧
    M.sedContraHold id_III_q84_a8 1 ∧
    ¬ M.obiectioHold id_III_q84_a8 1 ∧
    ¬ M.obiectioHold id_III_q84_a8 2 ∧
    ¬ M.obiectioHold id_III_q84_a8 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, h84_8, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_8 with ⟨hInt, hExt, hNotComp, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hInt, hExt, hNotComp, hSC,
         (hRef id_III_q84_a8 1 1 hE1).2,
         (hRef id_III_q84_a8 2 2 hE2).2,
         (hRef id_III_q84_a8 3 3 hE3).2⟩

/--
@provenance st_id="III.q84.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Habitus", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Whether Penance can be continuous. Proves actual penance is interrupted by bodily needs while habitual penance must be continuous, and distinguishes OBJ_2 secundum quid so joy and sorrow coexist in the will under distinct respects (IP-0842), refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q84_a9 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0842_suppositional_necessity_and_iterability ∧
    ¬ M.poenitentiaActualisContinuaPossibilis ∧
    M.poenitentiaHabitualisContinuaDebita ∧
    ¬ M.dolorSensitivusEtGaudiumSensitivumSimul ∧
    M.dolorModerationeVirtutisRegulatur ∧
    (¬ M.predGaudiumEtTristitia.simpliciter M.paenitens ∧
     M.predGaudiumEtTristitia.secundumQuid RespectusPaenitentiae.quoadActumVoluntatisDiversisRespectibus M.paenitens) ∧
    M.sedContraHold id_III_q84_a9 1 ∧
    ¬ M.obiectioHold id_III_q84_a9 1 ∧
    ¬ M.obiectioHold id_III_q84_a9 2 ∧
    ¬ M.obiectioHold id_III_q84_a9 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, h84_9, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h84_9 with ⟨hNotAct, hHab, hNotSens, hMod, hNS, hSec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hNotAct, hHab, hNotSens, hMod,
         distinguo_simpliciter_secundumQuid M.predGaudiumEtTristitia M.paenitens
           RespectusPaenitentiae.quoadActumVoluntatisDiversisRespectibus hNS hSec,
         hSC,
         (hRef id_III_q84_a9 1 1 hE1).2,
         (hDist id_III_q84_a9 2 2 hE2).2,
         (hRef id_III_q84_a9 3 3 hE3).2⟩

/--
@provenance st_id="III.q84.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "StatusViae", "Gratia", "PeccatumMortale"]
@english_summary "Whether the sacrament of Penance may be repeated. Proves Penance is repeatable indefinitely as a spiritual medicine (refuting Novatianism), since charity can be lost in via and God's mercy exceeds all sins (IP-0842), refuting all six objections."
-/
theorem thm_III_q84_a10 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0842_suppositional_necessity_and_iterability ∧
    M.poenitentiaIterariPotestIndefinite ∧
    M.novatianiErraveruntNegandoIterationem ∧
    M.caritasInViaAmittiPotest ∧
    M.misericordiaDeiSuperatNumerumPeccatorum ∧
    ¬ M.poenitentiaSolemnisSemperIteratur ∧
    M.sedContraHold id_III_q84_a10 1 ∧
    ¬ M.obiectioHold id_III_q84_a10 1 ∧
    ¬ M.obiectioHold id_III_q84_a10 2 ∧
    ¬ M.obiectioHold id_III_q84_a10 3 ∧
    ¬ M.obiectioHold id_III_q84_a10 4 ∧
    ¬ M.obiectioHold id_III_q84_a10 5 ∧
    ¬ M.obiectioHold id_III_q84_a10 6 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, h84_10, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h84_10 with ⟨hIter, hNov, hCar, hMis, hNotSol, _, hSC, hE1, hE2, hE3, hE4, hE5, hE6⟩
  exact ⟨hIP2, hIter, hNov, hCar, hMis, hNotSol, hSC,
         (hRef id_III_q84_a10 1 1 hE1).2,
         (hRef id_III_q84_a10 2 2 hE2).2,
         (hRef id_III_q84_a10 3 3 hE3).2,
         (hRef id_III_q84_a10 4 4 hE4).2,
         (hRef id_III_q84_a10 5 5 hE5).2,
         (hRef id_III_q84_a10 6 6 hE6).2⟩

/--
@provenance st_id="III.q85.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Habitus", "Ratio", "ActusHumanus"]
@english_summary "Whether Penance is a virtue. Proves penance as rational election of moderated sorrow intending to remove divine offense is a moral virtue, unlike penance merely as a sensitive passion (IP-0843), refuting all three objections."
-/
theorem thm_III_q85_a1 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0843_penance_virtue_justice_and_will_subject ∧
    M.poenitentiaEstVirtusElectiva ∧
    ¬ M.poenitentiaUtPassioEstVirtus ∧
    M.intentioRemovendiOffensamDeiRationabilis ∧
    M.sedContraHold id_III_q85_a1 1 ∧
    ¬ M.obiectioHold id_III_q85_a1 1 ∧
    ¬ M.obiectioHold id_III_q85_a1 2 ∧
    ¬ M.obiectioHold id_III_q85_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, h85_1, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h85_1 with ⟨hVirt, hNotPas, hInt, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hVirt, hNotPas, hInt, hSC,
         (hRef id_III_q85_a1 1 1 hE1).2,
         (hRef id_III_q85_a1 2 2 hE2).2,
         (hRef id_III_q85_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q85.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "Whether penance is a special virtue. Proves penance is a special virtue aiming at destroying past sin as an offense against God (commanded rather than simply elicited by charity), distinguishing OBJ_1 secundum quid and refuting OBJ_2 and OBJ_3 (IP-0843)."
-/
theorem thm_III_q85_a2 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0843_penance_virtue_justice_and_will_subject ∧
    M.poenitentiaEstVirtusSpecialis ∧
    M.destruitPeccatumUtOffensamDei ∧
    ¬ M.poenitentiaEstVirtusGeneralisUtCaritas ∧
    (¬ M.predActusCaritatis.simpliciter M.paenitens ∧
     M.predActusCaritatis.secundumQuid RespectusPaenitentiae.quoadActumImperatumACaritate M.paenitens) ∧
    M.sedContraHold id_III_q85_a2 1 ∧
    ¬ M.obiectioHold id_III_q85_a2 1 ∧
    ¬ M.obiectioHold id_III_q85_a2 2 ∧
    ¬ M.obiectioHold id_III_q85_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, h85_2, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h85_2 with ⟨hSpec, hDest, hNotGen, hNS, hSec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hSpec, hDest, hNotGen,
         distinguo_simpliciter_secundumQuid M.predActusCaritatis M.paenitens
           RespectusPaenitentiae.quoadActumImperatumACaritate hNS hSec,
         hSC,
         (hDist id_III_q85_a2 1 1 hE1).2,
         (hRef id_III_q85_a2 2 2 hE2).2,
         (hRef id_III_q85_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q85.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Iustitia", "MediumRei", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Whether the virtue of penance is a species of justice. Proves penance is a species of commutative justice (iustum secundum quid between unequals, God and creature) while sharing in prudence, temperance, and fortitude (IP-0843), explicitly representing the non-bijective Disputatio fan-out RES_4 -> OBJ_1..OBJ_4."
-/
theorem thm_III_q85_a3 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0843_penance_virtue_justice_and_will_subject ∧
    M.poenitentiaEstSpeciesIustitiae ∧
    M.poenitentiaEstIustitiaCommutativa ∧
    ¬ M.poenitentiaEstVirtusTheologica ∧
    M.participatPrudentiamTemperantiamFortitudinem ∧
    (¬ M.predIustumPaenitentiae.simpliciter M.paenitens ∧
     M.predIustumPaenitentiae.secundumQuid RespectusPaenitentiae.quoadIustumInterInaequales M.paenitens) ∧
    M.sedContraHold id_III_q85_a3 1 ∧
    M.responsioHold id_III_q85_a3 4 ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 1, some 4, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 2, some 4, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 3, some 4, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
    ¬ M.obiectioHold id_III_q85_a3 1 ∧
    ¬ M.obiectioHold id_III_q85_a3 2 ∧
    ¬ M.obiectioHold id_III_q85_a3 3 ∧
    ¬ M.obiectioHold id_III_q85_a3 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, h85_3, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h85_3 with ⟨hIust, hComm, hNotTheol, hPart, hNS, hSec, _, hSC, hE1, hE2, hE3, hE41, hE42, hE43, hE44⟩
  exact ⟨hIP3, hIust, hComm, hNotTheol, hPart,
         distinguo_simpliciter_secundumQuid M.predIustumPaenitentiae M.paenitens
           RespectusPaenitentiae.quoadIustumInterInaequales hNS hSec,
         hSC, (hRef id_III_q85_a3 4 4 hE44).1,
         hE41, hE42, hE43, hE44,
         (hRef id_III_q85_a3 1 1 hE1).2,
         (hRef id_III_q85_a3 2 2 hE2).2,
         (hRef id_III_q85_a3 3 3 hE3).2,
         (hRef id_III_q85_a3 4 4 hE44).2⟩

/--
@provenance st_id="III.q85.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Iustitia", "Habitus"]
@english_summary "Whether the will is properly the subject of penance. Proves penance as a virtue resides in the rational appetite (the will), moving all soul-powers while presupposing memory (IP-0843), refuting all four objections."
-/
theorem thm_III_q85_a4 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0843_penance_virtue_justice_and_will_subject ∧
    M.poenitentiaVirtusInVoluntateSubiectatur ∧
    M.poenitentiaPassioInConcupiscibili ∧
    ¬ M.poenitentiaInMemoriaSubiectatur ∧
    M.voluntasMovetOmnesPotentiasAnimae ∧
    M.sedContraHold id_III_q85_a4 1 ∧
    ¬ M.obiectioHold id_III_q85_a4 1 ∧
    ¬ M.obiectioHold id_III_q85_a4 2 ∧
    ¬ M.obiectioHold id_III_q85_a4 3 ∧
    ¬ M.obiectioHold id_III_q85_a4 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, h85_4, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h85_4 with ⟨hVol, hConc, hNotMem, hMov, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP3, hVol, hConc, hNotMem, hMov, hSC,
         (hRef id_III_q85_a4 1 1 hE1).2,
         (hRef id_III_q85_a4 2 2 hE2).2,
         (hRef id_III_q85_a4 3 3 hE3).2,
         (hRef id_III_q85_a4 4 4 hE4).2⟩

/--
@provenance st_id="III.q85.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Motus", "Gratia", "Virtus"]
@english_summary "Whether penance originates from fear. Proves under God's heart-turning grace, the act of penance originates dispositively from servile fear and proximately from filial fear (IP-0843), refuting all three objections."
-/
theorem thm_III_q85_a5 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0843_penance_virtue_justice_and_will_subject ∧
    M.principiumActusEstConversioDei ∧
    M.oriturExTimore SpeciesTimoris.servilis ∧
    M.oriturExTimore SpeciesTimoris.filialis ∧
    M.timorFilialisImmediatumPrincipium ∧
    ¬ M.oriturExSoloHomineSineDeo ∧
    M.sedContraHold id_III_q85_a5 1 ∧
    ¬ M.obiectioHold id_III_q85_a5 1 ∧
    ¬ M.obiectioHold id_III_q85_a5 2 ∧
    ¬ M.obiectioHold id_III_q85_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h85_5, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h85_5 with ⟨hConv, hServ, hFil, hImm, hNotHom, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hConv, hServ, hFil, hImm, hNotHom, hSC,
         (hRef id_III_q85_a5 1 1 hE1).2,
         (hRef id_III_q85_a5 2 2 hE2).2,
         (hRef id_III_q85_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q85.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Whether penance is the first of the virtues. Proves penance is not simpliciter first (theological virtues precede it in the order of nature), though its act stands first in time against sin in justification (IP-0843), refuting all three objections."
-/
theorem thm_III_q85_a6 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0843_penance_virtue_justice_and_will_subject ∧
    M.virtutesConnectunturSimulInInfusione ∧
    M.theologicaePraeceduntNaturaPoenitentiam ∧
    ¬ M.poenitentiaSimpliciterPrimaVirtutum ∧
    (¬ M.predPrioritasVirtutis.simpliciter M.paenitens ∧
     M.predPrioritasVirtutis.secundumQuid RespectusPaenitentiae.quoadOrdinemTemporisActus M.paenitens) ∧
    ¬ M.predPrioritasVirtutis.secundumQuid RespectusPaenitentiae.quoadOrdinemNaturaeVirtutum M.paenitens ∧
    M.sedContraHold id_III_q85_a6 1 ∧
    ¬ M.obiectioHold id_III_q85_a6 1 ∧
    ¬ M.obiectioHold id_III_q85_a6 2 ∧
    ¬ M.obiectioHold id_III_q85_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h85_6, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h85_6 with ⟨hConn, hTheol, hNotSimp, hNS, hTemp, hNotNat, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hConn, hTheol, hNotSimp,
         distinguo_simpliciter_secundumQuid M.predPrioritasVirtutis M.paenitens
           RespectusPaenitentiae.quoadOrdinemTemporisActus hNS hTemp,
         hNotNat, hSC,
         (hRef id_III_q85_a6 1 1 hE1).2,
         (hRef id_III_q85_a6 2 2 hE2).2,
         (hRef id_III_q85_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q86.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["StatusViae", "PeccatumMortale", "Gratia", "Possibile"]
@english_summary "Whether all sins are taken away by Penance. Proves every sin of a wayfarer (inVia) can be blotted out by true Penance through flexible free will, grace, and Christ's Passion, excluding only final impenitence and confirmed obstinacy of the damned (IP-0844), refuting all three objections."
-/
theorem thm_III_q86_a1 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
    M.statusPaenitentis = StatusViae.inVia ∧
    M.omnePeccatumInViaRemissibile ∧
    ¬ M.peccatumDamnatorumEtDaemonumRemissibile ∧
    M.blasphemiaInSpiritumSanctumImpaenitentiaFinalis ∧
    M.sedContraHold id_III_q86_a1 1 ∧
    ¬ M.obiectioHold id_III_q86_a1 1 ∧
    ¬ M.obiectioHold id_III_q86_a1 2 ∧
    ¬ M.obiectioHold id_III_q86_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h86_1, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h86_1 with ⟨hVia, hRem, hNotDam, hBlasp, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hVia, hRem, hNotDam, hBlasp, hSC,
         (hRef id_III_q86_a1 1 1 hE1).2,
         (hRef id_III_q86_a1 2 2 hE2).2,
         (hRef id_III_q86_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q86.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Gratia", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Whether sin can be pardoned without Penance. Proves actual mortal sin in adults cannot be pardoned without the virtue of penance (since divine grace causes goodness in the graced), though God can pardon without the outward sacrament (IP-0844), distinguishing OBJ_1 secundum quid and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q86_a2 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
    ¬ M.sineVirtutePoenitentiaeRemissibileAdulti ∧
    M.gratiaDeiCausatBonumInGrato ∧
    M.inParvulisSineActuProprioPerGratiam ∧
    (¬ M.predRemissioSinePoenit.simpliciter M.paenitens ∧
     M.predRemissioSinePoenit.secundumQuid RespectusPaenitentiae.quoadRemissionemSineSacramento M.paenitens) ∧
    ¬ M.predRemissioSinePoenit.secundumQuid RespectusPaenitentiae.quoadRemissionemSineVirtute M.paenitens ∧
    M.sedContraHold id_III_q86_a2 1 ∧
    ¬ M.obiectioHold id_III_q86_a2 1 ∧
    ¬ M.obiectioHold id_III_q86_a2 2 ∧
    ¬ M.obiectioHold id_III_q86_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h86_2, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h86_2 with ⟨hNotSinV, hCaus, hParv, hNS, hSecSac, hNotSecV, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hNotSinV, hCaus, hParv,
         distinguo_simpliciter_secundumQuid M.predRemissioSinePoenit M.paenitens
           RespectusPaenitentiae.quoadRemissionemSineSacramento hNS hSecSac,
         hNotSecV, hSC,
         (hDist id_III_q86_a2 1 1 hE1).2,
         (hRef id_III_q86_a2 2 2 hE2).2,
         (hRef id_III_q86_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q86.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Gratia", "Ratio"]
@english_summary "Whether by Penance one sin can be pardoned without another. Proves one mortal sin cannot be pardoned without all others because every mortal sin shares formal aversio from God, excludes grace, and opposes the perfection of divine mercy (IP-0844), refuting all five objections."
-/
theorem thm_III_q86_a3 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
    ¬ M.unumMortaleSineAlioRemittiPotest ∧
    M.omniaMortaliaHabentAversionemADeo ∧
    M.misericordiaDeiPerfecteRemittit ∧
    M.sedContraHold id_III_q86_a3 1 ∧
    ¬ M.obiectioHold id_III_q86_a3 1 ∧
    ¬ M.obiectioHold id_III_q86_a3 2 ∧
    ¬ M.obiectioHold id_III_q86_a3 3 ∧
    ¬ M.obiectioHold id_III_q86_a3 4 ∧
    ¬ M.obiectioHold id_III_q86_a3 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h86_3, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h86_3 with ⟨hNotOne, hAv, hPerf, _, hSC, hE1, hE2, hE3, hE4, hE5⟩
  exact ⟨hIP4, hNotOne, hAv, hPerf, hSC,
         (hRef id_III_q86_a3 1 1 hE1).2,
         (hRef id_III_q86_a3 2 2 hE2).2,
         (hRef id_III_q86_a3 3 3 hE3).2,
         (hRef id_III_q86_a3 4 4 hE4).2,
         (hRef id_III_q86_a3 5 5 hE5).2⟩

/--
@provenance st_id="III.q86.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Gratia", "DifferensRatione", "Iustitia"]
@english_summary "Whether the debt of punishment remains after the guilt has been forgiven through Penance. Proves operating grace immediately remits mortal guilt and eternal punishment by removing aversio from God, while a debt of temporal punishment may remain to be satisfied via cooperating grace (IP-0844), refuting all three objections."
-/
theorem thm_III_q86_a4 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
    M.remissaCulpaRemittiturPoenaAeterna ∧
    M.reatusPoenaeTemporalisRemanerePotest ∧
    M.gratiaOperansTollitCulpamEtAeternam ∧
    M.gratiaCooperansTollitTemporalem ∧
    M.distinctioConceptualis.differensRatione ⟨"reatus_poenae_aeternae"⟩ ⟨"reatus_poenae_temporalis"⟩ ∧
    M.sedContraHold id_III_q86_a4 1 ∧
    ¬ M.obiectioHold id_III_q86_a4 1 ∧
    ¬ M.obiectioHold id_III_q86_a4 2 ∧
    ¬ M.obiectioHold id_III_q86_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h86_4, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h86_4 with ⟨hAet, hTemp, hOp, hCoop, hDiff, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hAet, hTemp, hOp, hCoop, hDiff, hSC,
         (hRef id_III_q86_a4 1 1 hE1).2,
         (hRef id_III_q86_a4 2 2 hE2).2,
         (hRef id_III_q86_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q86.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Habitus", "Gratia"]
@english_summary "Whether the remnants of sin are removed when a mortal sin is forgiven. Proves weakened residual dispositions (reliquiae peccatorum) can remain after mortal guilt is pardoned, no longer holding dominion over the penitent (IP-0844), refuting all three objections."
-/
theorem thm_III_q86_a5 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
    M.reliquiaeDispositionesRemanerePossunt ∧
    M.reliquiaeSuntDebilitataeNonDominantes ∧
    ¬ M.reliquiaeSemperAequaliterInstantaneoTolluntur ∧
    M.sedContraHold id_III_q86_a5 1 ∧
    ¬ M.obiectioHold id_III_q86_a5 1 ∧
    ¬ M.obiectioHold id_III_q86_a5 2 ∧
    ¬ M.obiectioHold id_III_q86_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h86_5, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h86_5 with ⟨hRem, hDeb, hNotInst, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hRem, hDeb, hNotInst, hSC,
         (hRef id_III_q86_a5 1 1 hE1).2,
         (hRef id_III_q86_a5 2 2 hE2).2,
         (hRef id_III_q86_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q86.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "CausaInstrumentalis", "Gratia"]
@english_summary "Whether the forgiveness of guilt is an effect of penance as a virtue or as a sacrament. Proves forgiveness comes chiefly from Penance as a sacrament by the power of the keys and secondarily through the penitent's acts of virtue subordinated to grace and the keys (IP-0844), refuting all three objections."
-/
theorem thm_III_q86_a6 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
    M.remissioPrincipaliterPerClavesSacramenti ∧
    M.remissioSecundarioPerActusVirtutis ∧
    ¬ M.virtusPoenitentiaeSolaSineGratiaRemittit ∧
    M.sedContraHold id_III_q86_a6 1 ∧
    ¬ M.obiectioHold id_III_q86_a6 1 ∧
    ¬ M.obiectioHold id_III_q86_a6 2 ∧
    ¬ M.obiectioHold id_III_q86_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h86_6, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h86_6 with ⟨hClav, hAct, hNotSol, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hClav, hAct, hNotSol, hSC,
         (hRef id_III_q86_a6 1 1 hE1).2,
         (hRef id_III_q86_a6 2 2 hE2).2,
         (hRef id_III_q86_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumVeniale", "Virtus", "Habitus", "Gratia"]
@english_summary "Whether venial sin can be forgiven without Penance. Proves venial sin cannot be remitted without at least virtual displeasure of penance (habitual displeasure alone is insufficient) and a purpose of lessening venial faults (IP-0845), refuting all three objections."
-/
theorem thm_III_q87_a1 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0845_venial_remission_virtual_displeasure_and_grace ∧
    ¬ M.venialeSinePoenitentiaSaltemVirtualiRemittitur ∧
    ¬ M.displicentiaHabitualisSolaSufficitProVeniali ∧
    M.requiriturPropositumMinusPeccandiVenialiter ∧
    M.sedContraHold id_III_q87_a1 1 ∧
    ¬ M.obiectioHold id_III_q87_a1 1 ∧
    ¬ M.obiectioHold id_III_q87_a1 2 ∧
    ¬ M.obiectioHold id_III_q87_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h87_1, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h87_1 with ⟨hNotSinV, hNotHab, hProp, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hNotSinV, hNotHab, hProp, hSC,
         (hRef id_III_q87_a1 1 1 hE1).2,
         (hRef id_III_q87_a1 2 2 hE2).2,
         (hRef id_III_q87_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q87.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumVeniale", "Gratia", "Habitus", "Motus", "Simpliciter", "SecundumQuid"]
@english_summary "Whether infusion of grace is necessary for the remission of venial sins. Proves venial sin hampers charity's fervor without opposing habitual grace, so a movement of grace or charity suffices without fresh habitual infusion (IP-0845), distinguishing OBJ_3 stain secundum quid and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q87_a2 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0845_venial_remission_virtual_displeasure_and_grace ∧
    ¬ M.venialeContrariaturHabituiCaritatis ∧
    M.venialeImpeditFervoremCaritatis ∧
    ¬ M.requiriturNovaInfusioHabitualisProVeniali ∧
    M.sufficitMotusGratiaeVelCaritatis ∧
    (¬ M.predMaculaAnimae.simpliciter SpeciesPeccati.veniale ∧
     M.predMaculaAnimae.secundumQuid RespectusPaenitentiae.quoadMaculamInordinataeAffectionis SpeciesPeccati.veniale) ∧
    ¬ M.predMaculaAnimae.secundumQuid RespectusPaenitentiae.quoadMaculamPrivationisGratiae SpeciesPeccati.veniale ∧
    M.sedContraHold id_III_q87_a2 1 ∧
    ¬ M.obiectioHold id_III_q87_a2 1 ∧
    ¬ M.obiectioHold id_III_q87_a2 2 ∧
    ¬ M.obiectioHold id_III_q87_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h87_2, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h87_2 with ⟨hNotCont, hImp, hNotInf, hMot, hNS, hSecAff, hNotPriv, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hNotCont, hImp, hNotInf, hMot,
         distinguo_simpliciter_secundumQuid M.predMaculaAnimae SpeciesPeccati.veniale
           RespectusPaenitentiae.quoadMaculamInordinataeAffectionis hNS hSecAff,
         hNotPriv, hSC,
         (hRef id_III_q87_a2 1 1 hE1).2,
         (hRef id_III_q87_a2 2 2 hE2).2,
         (hDist id_III_q87_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q87.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumVeniale", "Gratia", "Sacramentum", "Motus"]
@english_summary "Whether venial sins are removed by the sprinkling of holy water and the like. Proves venial sins are remitted through infusion of grace (sacraments), detestation of sin (Confiteor, Pater Noster), and reverence (holy water, episcopal blessing), remitting temporal debt in proportion to fervor (IP-0845), refuting all three objections."
-/
theorem thm_III_q87_a3 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0845_venial_remission_virtual_displeasure_and_grace ∧
    M.remittunturVenialiaPer ModusRemissionisVenialis.infusioGratiaePerSacramenta ∧
    M.remittunturVenialiaPer ModusRemissionisVenialis.motusDetestationisPeccati ∧
    M.remittunturVenialiaPer ModusRemissionisVenialis.motusReverentiaeAdDeum ∧
    M.aspersioneAquaeBenedictaeExcitaturFervor ∧
    ¬ M.tunsioPectorisSemperTollitTotamPoenam ∧
    M.sedContraHold id_III_q87_a3 1 ∧
    ¬ M.obiectioHold id_III_q87_a3 1 ∧
    ¬ M.obiectioHold id_III_q87_a3 2 ∧
    ¬ M.obiectioHold id_III_q87_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h87_3, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h87_3 with ⟨hInf, hDet, hRev, hFerv, hNotTot, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hInf, hDet, hRev, hFerv, hNotTot, hSC,
         (hRef id_III_q87_a3 1 1 hE1).2,
         (hRef id_III_q87_a3 2 2 hE2).2,
         (hRef id_III_q87_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q87.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumVeniale", "PeccatumMortale", "Gratia", "Habitus"]
@english_summary "Whether venial sin can be taken away without mortal sin. Proves no venial sin can be remitted while mortal sin remains because mortal sin excludes the habit of grace required for any grace-proceeding act (IP-0845), refuting all three objections."
-/
theorem thm_III_q87_a4 (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0845_venial_remission_virtual_displeasure_and_grace ∧
    ¬ M.venialeSineMortaliRemittiPotest ∧
    M.peccatumMortaleExcluditHabitumGratiae ∧
    M.sedContraHold id_III_q87_a4 1 ∧
    ¬ M.obiectioHold id_III_q87_a4 1 ∧
    ¬ M.obiectioHold id_III_q87_a4 2 ∧
    ¬ M.obiectioHold id_III_q87_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h87_4⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h87_4 with ⟨hNotSin, hExcl, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hNotSin, hExcl, hSC,
         (hRef id_III_q87_a4 1 1 hE1).2,
         (hRef id_III_q87_a4 2 2 hE2).2,
         (hRef id_III_q87_a4 3 3 hE3).2⟩

/-! ### Cluster Synthesis, Non-Bijective Landmark & Cosmology Independence -/

/-- Full-cluster doctrinal synthesis uniting the sacrament of Penance, the virtue of penance,
indivisible mortal remission, and grace-dependent venial remission (`ST III, qq. 84–87`) with
`ImplicitPremisesActive`. -/
theorem doctrina_III_Q84_Q87_completa (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.poenitentiaEstSacramentum ∧
    M.formaSacramentiEgoTeAbsolvo ∧
    M.poenitentiaSecundaTabulaPostNaufragium ∧
    M.poenitentiaIterariPotestIndefinite ∧
    M.poenitentiaEstVirtusSpecialis ∧
    M.poenitentiaEstSpeciesIustitiae ∧
    M.omnePeccatumInViaRemissibile ∧
    ¬ M.unumMortaleSineAlioRemittiPotest ∧
    ¬ M.venialeSineMortaliRemittiPotest ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q84_a1 M hB).2.1,
   (thm_III_q84_a3 M hB).2.1,
   (thm_III_q84_a6 M hB).2.2.1,
   (thm_III_q84_a10 M hB).2.1,
   (thm_III_q85_a2 M hB).2.1,
   (thm_III_q85_a3 M hB).2.1,
   (thm_III_q86_a1 M hB).2.2.1,
   (thm_III_q86_a3 M hB).2.1,
   (thm_III_q87_a4 M hB).2.1,
   hB.1⟩

/-- Explicit landmark witness verifying the non-bijective *Disputatio* article in the cluster
(`III.q85.a3`, where `RES_4` fans out to resolve `OBJ_1`, `OBJ_2`, `OBJ_3`, and `OBJ_4`). -/
theorem disputatio_non_biectiva_III_q85_a3
    (M : III_Q84_Q87_DePaenitentiaState) (hB : RespondeoBody M) :
    M.responsioHold id_III_q85_a3 4 ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 1, some 4, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 2, some 4, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 3, some 4, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q85_a3, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
    ¬ M.obiectioHold id_III_q85_a3 1 ∧
    ¬ M.obiectioHold id_III_q85_a3 2 ∧
    ¬ M.obiectioHold id_III_q85_a3 3 ∧
    ¬ M.obiectioHold id_III_q85_a3 4 := by
  have h85_3 := thm_III_q85_a3 M hB
  exact ⟨h85_3.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
         h85_3.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-- **Cosmology-Isolation Witness**: all five core Penance implicit premises (`IP-0841..IP-0845`)
hold under `defaultIP` independently of `PhysicalCosmology`, whereas `IP-PHYS-0841` fails under
`ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.ip_0841_hylomorphic_penance_and_absolutory_form ∧
     defaultIP.ip_0842_suppositional_necessity_and_iterability ∧
     defaultIP.ip_0843_penance_virtue_justice_and_will_subject ∧
     defaultIP.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
     defaultIP.ip_0845_venial_remission_virtual_displeasure_and_grace) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia.ip_phys_0841_penance_non_cosmological
      ModernDetachedCosmology detachedPhysIP :=
  paenitentia_ip_independent_of_physical_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 26-article *Disputatio* census matching the packet (1 non-bijective: `III.q85.a3`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q84_a1,  3, 1, 3, true⟩
  , ⟨id_III_q84_a2,  3, 1, 3, true⟩
  , ⟨id_III_q84_a3,  5, 1, 5, true⟩
  , ⟨id_III_q84_a4,  3, 1, 3, true⟩
  , ⟨id_III_q84_a5,  3, 1, 3, true⟩
  , ⟨id_III_q84_a6,  3, 1, 3, true⟩
  , ⟨id_III_q84_a7,  4, 1, 4, true⟩
  , ⟨id_III_q84_a8,  3, 1, 3, true⟩
  , ⟨id_III_q84_a9,  3, 1, 3, true⟩
  , ⟨id_III_q84_a10, 6, 1, 6, true⟩
  , ⟨id_III_q85_a1,  3, 1, 3, true⟩
  , ⟨id_III_q85_a2,  3, 1, 3, true⟩
  , ⟨id_III_q85_a3,  4, 1, 4, false⟩
  , ⟨id_III_q85_a4,  4, 1, 4, true⟩
  , ⟨id_III_q85_a5,  3, 1, 3, true⟩
  , ⟨id_III_q85_a6,  3, 1, 3, true⟩
  , ⟨id_III_q86_a1,  3, 1, 3, true⟩
  , ⟨id_III_q86_a2,  3, 1, 3, true⟩
  , ⟨id_III_q86_a3,  5, 1, 5, true⟩
  , ⟨id_III_q86_a4,  3, 1, 3, true⟩
  , ⟨id_III_q86_a5,  3, 1, 3, true⟩
  , ⟨id_III_q86_a6,  3, 1, 3, true⟩
  , ⟨id_III_q87_a1,  3, 1, 3, true⟩
  , ⟨id_III_q87_a2,  3, 1, 3, true⟩
  , ⟨id_III_q87_a3,  3, 1, 3, true⟩
  , ⟨id_III_q87_a4,  3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 26 articles, 1 non-bijective (`III.q85.a3`),
88 objections, 26 *sed contra*, 88 explicit replies. -/
theorem census_III_Q84_Q87_verificatus :
    censusCluster.length = 26 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 1 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 88 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 26 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 88 := by
  decide

end FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia
