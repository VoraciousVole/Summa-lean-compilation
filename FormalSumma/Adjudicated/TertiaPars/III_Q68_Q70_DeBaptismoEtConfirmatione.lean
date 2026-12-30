import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q68_Q70_DeBaptismoEtConfirmatione

/-!
@cluster "III_Q68_Q70_DeBaptismoEtConfirmatione"
@part "III"
@articles 26
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Intentio", "Gratia", "Virtus", "Habitus", "Ius", "IusNaturale", "Iustitia", "Conveniens", "Participatio", "Simpliciter", "SecundumQuid", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaInstrumentalis", "PeccatumMortale"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 68-70 (26 articles): the recipients of Baptism (q. 68: universal obligation, necessity of means with baptism of desire and blood, delay vs. urgency, sinners, satisfaction, confession, recipient intention and faith, infants, children of unbelievers, unborn infants, madmen and imbeciles), the effects of Baptism (q. 69: remission of all sins, remission of debt of punishment, persistence of present-life penalties until the resurrection, grace and virtues, incorporation/enlightenment/fruitfulness, infant grace as habitus, opening heaven, equality vs. proportionality, hindrance by fictio, reviviscence on penance), and circumcision as Old Law figure (q. 70: figurative preparation, institution in Abraham, rite, and grace through faith in Christ to come). Integrates ImplicitPremisesIII_Q68_Q70_DeBaptismoEtConfirmatione (IP-0681..IP-0701) and remains invariant under PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q68_Q70_DeBaptismoEtConfirmatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q68_Q70_DeBaptismoEtConfirmatione

/-! ### Support Types & Canonical Article Identifiers -/

/-- Dialectical resolution mode connecting `Ad n` replies to objection nodes (`OBJ_i`). -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Target node kind inside an article's *Disputatio* graph (`OBJ_i`). -/
inductive TargetDisputationis where
  | obj (index : Nat)
  deriving DecidableEq, Repr

/-- Directed edge in an article's *Disputatio* resolution graph. -/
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

/-- Three modes of baptismal sanctification (`III.q68.a2`). -/
inductive GenusBaptismi where
  | baptismusAquae
  | baptismusFlaminis
  | baptismusSanguinis
  deriving DecidableEq, Repr

/-- Twofold sense of "sinner" approaching Baptism (`III.q68.a4`). -/
inductive StatusPeccatoris where
  | peccatorDePraeterito
  | peccatorCumPropositoPeccandi
  deriving DecidableEq, Repr

/-- Modes of confession prior to Baptism (`III.q68.a6`). -/
inductive SpeciesConfessionis where
  | confessioInternaDeo
  | confessioGeneralisInRitu
  | confessioExternaSacerdoti
  deriving DecidableEq, Repr

/-- Four clinical/rational conditions of madmen and imbeciles (`III.q68.a12`). -/
inductive GenusAmentis where
  | amensANativitateSineLucido
  | lapsusInAmentiamPostSanitatem
  | amensCumIntervallisLucidis
  | semiSanusCapaxSalutis
  deriving DecidableEq, Repr

/-- Qualification respects (`secundum quid`) for `distinguo` resolutions across `ST III, qq. 68–70`. -/
inductive RespectusBaptismalis where
  | quoadConversionemInteriorem
  | quoadPropositumPermanendiInPeccato
  | quoadActumProprium
  | quoadFidemEtIntentionemEcclesiae
  | quoadImpedimentumOrganiCorporalis
  | quoadPoenamInferniEtReatumPersonae
  | quoadPoenalitatesVitaePraesentisNaturae
  | quoadEffectumEssentialemInParvulis
  | quoadDispositionemAdultiEtDevotionem
  | quoadEffectumAccidentalemMiraculosum
  | quoadCharacteremSacramentalem
  | quoadGratiaeConformitatem
  | quoadCausamEffectivamDirectam
  | quoadCausamRemoventemProhibens
  deriving DecidableEq, Repr

/-- Canonical register tag shared across the cluster (`S4_SACRAMENTAL`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 68–70` (26 articles). -/
abbrev id_III_q68_a1  : ArticulusId := ⟨"III.q68.a1"⟩
abbrev id_III_q68_a2  : ArticulusId := ⟨"III.q68.a2"⟩
abbrev id_III_q68_a3  : ArticulusId := ⟨"III.q68.a3"⟩
abbrev id_III_q68_a4  : ArticulusId := ⟨"III.q68.a4"⟩
abbrev id_III_q68_a5  : ArticulusId := ⟨"III.q68.a5"⟩
abbrev id_III_q68_a6  : ArticulusId := ⟨"III.q68.a6"⟩
abbrev id_III_q68_a7  : ArticulusId := ⟨"III.q68.a7"⟩
abbrev id_III_q68_a8  : ArticulusId := ⟨"III.q68.a8"⟩
abbrev id_III_q68_a9  : ArticulusId := ⟨"III.q68.a9"⟩
abbrev id_III_q68_a10 : ArticulusId := ⟨"III.q68.a10"⟩
abbrev id_III_q68_a11 : ArticulusId := ⟨"III.q68.a11"⟩
abbrev id_III_q68_a12 : ArticulusId := ⟨"III.q68.a12"⟩
abbrev id_III_q69_a1  : ArticulusId := ⟨"III.q69.a1"⟩
abbrev id_III_q69_a2  : ArticulusId := ⟨"III.q69.a2"⟩
abbrev id_III_q69_a3  : ArticulusId := ⟨"III.q69.a3"⟩
abbrev id_III_q69_a4  : ArticulusId := ⟨"III.q69.a4"⟩
abbrev id_III_q69_a5  : ArticulusId := ⟨"III.q69.a5"⟩
abbrev id_III_q69_a6  : ArticulusId := ⟨"III.q69.a6"⟩
abbrev id_III_q69_a7  : ArticulusId := ⟨"III.q69.a7"⟩
abbrev id_III_q69_a8  : ArticulusId := ⟨"III.q69.a8"⟩
abbrev id_III_q69_a9  : ArticulusId := ⟨"III.q69.a9"⟩
abbrev id_III_q69_a10 : ArticulusId := ⟨"III.q69.a10"⟩
abbrev id_III_q70_a1  : ArticulusId := ⟨"III.q70.a1"⟩
abbrev id_III_q70_a2  : ArticulusId := ⟨"III.q70.a2"⟩
abbrev id_III_q70_a3  : ArticulusId := ⟨"III.q70.a3"⟩
abbrev id_III_q70_a4  : ArticulusId := ⟨"III.q70.a4"⟩

/-! ### Canonical Carrier State (`III_Q68_Q70_DeBaptismoEtConfirmationeState`) -/

/--
@provenance st_id="III.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Intentio", "Gratia", "Virtus", "Habitus", "IusNaturale", "CharacterSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Open canonical state record for ST III, qq. 68-70 (26 articles). All substantive doctrinal propositions, implicit bridge premises, and Disputatio soundness constraints reside in RespondeoBody so a separate Verifier can instantiate Ω₀ and negate individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q68_Q70_DeBaptismoEtConfirmationeState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0681`..`IP-0701`)
  ip : ImplicitPremisesIII_Q68_Q70_DeBaptismoEtConfirmatione
  -- Kernel ontological, modal, distinction, action-law, and sacramental backbones
  U                     : Type
  ontologia             : OntologiaPrima U
  ordoModalis           : OrdoModalis
  triplexBaptismus      : TriplexSacramentum Ratio Ratio Ratio
  -- Designated subjects in `U`
  peccator              : U
  parvulus              : U
  amens                 : U
  baptizatus            : U
  fictus                : U
  -- Concept-locked Lexicon & ActionLaw witnesses
  causaInstrumentalBapt : ModusCausalitatisSacramentalis
  iusCustodiaeParentum  : SpeciesIuris
  statusBaptizatiInVia  : StatusViae
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predMedicinaPeccatoris    : QualifiedPred U RespectusBaptismalis
  predIntentioParvuli       : QualifiedPred U RespectusBaptismalis
  predFidesEtConscParvuli   : QualifiedPred U RespectusBaptismalis
  predAmentiaEtBruta        : QualifiedPred U RespectusBaptismalis
  predRemotioPoenae         : QualifiedPred U RespectusBaptismalis
  predAequalitasEffectus    : QualifiedPred U RespectusBaptismalis
  predInduereChristum       : QualifiedPred U RespectusBaptismalis
  predConcursusReviviscent  : QualifiedPred U RespectusBaptismalis

  -- Question 68, Article 1: Universal obligation to receive Baptism
  omnesTenenturAdBaptismum                       : Prop
  salusSineChristoPossibilis                     : Prop
  sacramentumBaptismiSemperAnteChristumNecess    : Prop
  fidesInChristumSemperNecessaria                : Prop
  parentesBaptizatiTransfunduntOriginale         : Prop
  sanctificatiInUteroAccipiuntCharacterem        : Prop

  -- Question 68, Article 2: Salvation without Baptism (reality vs. desire)
  salusSineBaptismoReEtVotoPossibilis            : Prop
  salusPerGenusBaptismiPossibilis                : GenusBaptismi → Prop
  deusAlligavitVirtutemSacramentisVisibilibus    : Prop
  martyriumContinetPlenamVirtutemBaptismi        : Prop
  baptismusFlaminisSemperTollitOmnemPoenam       : Prop

  -- Question 68, Article 3: Deferring Baptism
  baptismusParvulorumDifferendus                 : Prop
  baptismusAdultorumRegulatimDifferendus         : Prop
  periculumMortisVelPlenaInstructioTollitMoram   : Prop
  differreUltraTempusStatutumSineCausaPeccatum   : Prop
  baptismusImpeditPeccataFuturaPerGratiam        : Prop

  -- Question 68, Article 4: Baptizing sinners
  baptizandiSunt                                 : StatusPeccatoris → Prop
  voluntasPeccandiImpeditUnionemCumChristo       : Prop
  signumSacramentaleFalsumInPermanente           : Prop
  characterInPermanenteDisponitAdGratiam         : Prop

  -- Question 68, Article 5: Enjoining works of satisfaction on baptized sinners
  operaSatisfactoriaBaptizatisImponenda          : Prop
  passioChristiPleneSatisfecitProBaptizatis      : Prop
  exercitiaFaciliaProNoviterBaptizatisLicita     : Prop
  restitutioProximoBaptizatoIniungenda           : Prop

  -- Question 68, Article 6: Confession of sins before Baptism
  confessioRequisitaAnteBaptismum                : SpeciesConfessionis → Prop
  baptismusEstIanuaSacramentorum                 : Prop
  confessioExDevotioneAudiendaAdInstructionem    : Prop

  -- Question 68, Article 7: Intention of the recipient
  intentioSuscipiendiRequiriturInAdulto          : Prop
  passioIustificationisEstViolenta               : Prop
  adultusSineIntentioneRebaptizandus             : Prop

  -- Question 68, Article 8: Faith of the recipient
  rectaFidesNecessariaAdGratiamBaptismi          : Prop
  rectaFidesNecessariaAdCharacteremBaptismi      : Prop
  sacramentumPerficiturVirtuteDei                : Prop
  licetConferreBaptismumPermanentiInInfidelitate : Prop

  -- Question 68, Article 9: Baptism of children
  pueriSuntBaptizandi                            : Prop
  pueriContrahuntPeccatumOriginale               : Prop
  pueriPossuntAccipereGratiamPerChristum         : Prop
  infidelitasParentumPostBaptismumNocetParvulo   : Prop

  -- Question 68, Article 10: Children of Jews or unbelievers against parents' will
  pueriInfideliumCumUsuRationisPossuntSponte     : Prop
  pueriInfideliumSineUsuRationisInvitisParentib  : Prop
  puerSubCuraParentumSecundumIusNaturale         : Prop
  servitusCivilisTollitIusNaturale               : Prop

  -- Question 68, Article 11: Baptism in the mother's womb
  puerInUteroExistensPotestBaptizari             : Prop
  contactioSensibilisAquaeInCorporeNecessaria    : Prop
  animaEtCorpusInfantisDistinctaAMatre           : Prop
  licetOccidereMatremUtBaptizeturPuer            : Prop
  parsEgressaInPericuloMortisBaptizanda          : Prop

  -- Question 68, Article 12: Madmen and imbeciles
  amentesBaptizandiSecundumStatum                : GenusAmentis → Prop
  desideriumPraecedensInSanitateDeterminat       : Prop
  dormientesOrdinarieBaptizandi                  : Prop

  -- Question 69, Article 1: Remission of all sins
  omniaPeccataOriginaliaEtActualiaTolluntur      : Prop
  passioChristiEstUniversaleRemedium             : Prop
  baptismusRemittitPeccataFutura                 : Prop

  -- Question 69, Article 2: Liberation from all debt of punishment
  baptizatusLiberaturAbOmniReatuPoenaeCoramDeo   : Prop
  aquaSignificatAblutionemEtRefrigerationem      : Prop
  baptismusTollitPoenamForiHumani                : Prop

  -- Question 69, Article 3: Penalties of this life
  baptismusAufertPoenalitatesVitaePraesStatim    : Prop
  baptismusAuferetPoenalitatesInResurrectione    : Prop
  conformatioChristoPatientiAnteGloriamConven    : Prop

  -- Question 69, Article 4: Grace and virtues bestowed
  gratiaEtVirtutesConferunturPerBaptismum        : Prop
  iamHabensGratiamPerVotumAccipitPlenitudinem    : Prop
  concupiscentiaRemanensTollitHabitumVirtutis    : Prop

  -- Question 69, Article 5: Incorporation, enlightenment, fruitfulness
  incorporatioChristoEstEffectusBaptismi         : Prop
  illuminatioSpiritualisEstEffectusBaptismi      : Prop
  fecunditasBonorumOperumEstEffectusBaptismi     : Prop
  fecunditasSignificatGenerationemActivamAliorum : Prop

  -- Question 69, Article 6: Grace and virtues in infants
  parvuliRecipiuntGratiamEtVirtutesInBaptismo    : Prop
  parvuliHabentVirtutesQuoadHabitumNonActum      : Prop
  parvuliSuscipiuntSolumCharacteremSineGratia    : Prop
  intentioCarnalisOfferentiumImpeditGratiam      : Prop

  -- Question 69, Article 7: Opening the gates of heaven
  baptismusAperitIanuamRegniCaelestis            : Prop
  baptismusApplicatVirtutemPassionisChristi      : Prop
  baptizatiAntePassionemStatimIntraverunt        : Prop

  -- Question 69, Article 8: Equal vs. proportional effect
  characterSacramentalisAequalisInOmnibus        : Prop
  gratiaInParvulisAequalis                       : Prop
  gratiaInAdultisSecundumDispositionem           : Prop
  diversitasCapacitatisNaturalisDiversificatGrat : Prop

  -- Question 69, Article 9: Insincerity (fictio) hinders grace
  fictioImpeditEffectumGratiae                   : Prop
  fictioImpeditImpressionemCharacteris           : Prop
  peccatumVenialeInducitFictionem                : Prop

  -- Question 69, Article 10: Reviviscence when insincerity ceases
  recedenteFictioneBaptismusConsequiturEffectum  : Prop
  baptismusImpeditusEstOpusMortuumIrrevocabile   : Prop
  baptismusReviviscensTollitPeccataPosteaCommissa : Prop

  -- Question 70, Article 1: Circumcision as preparation and figure
  circumcisioPraeparatoriaEtFigurativaBaptismi   : Prop
  nubemEtMareFueruntSacramenta                   : Prop
  baptismusIoannisSuperfluusPropterCircumcis     : Prop

  -- Question 70, Article 2: Fittingness of institution of circumcision
  circumcisioConvenientiModoInstitutaInAbraham   : Prop
  statimPostPeccatumPrimiHominisDebuitInstitui   : Prop
  circumcisioDebuitDariOmnibusGentibus           : Prop
  circumcisioMaribusTantumConveniens             : Prop

  -- Question 70, Article 3: Fittingness of the rite of circumcision
  ritusCircumcisionisConveniens                  : Prop
  circumcisioInMembroGenerationisConveniens      : Prop
  cultellusPetrinusDeNecessitateSacramenti       : Prop
  octavusDiesDeNecessitatePraeceptiNonValidit    : Prop

  -- Question 70, Article 4: Sanctifying grace in circumcision
  circumcisioConferebatGratiamIustificantem      : Prop
  circumcisioExOpereOperatoUtBaptismus           : Prop
  circumcisioImprimebatCharacterem               : Prop
  circumcisioStatimAperiebatIanuamCaeli          : Prop
  circumcisioAdultisRemittebatOmnemPoenam        : Prop

  -- Bijective *Disputatio* predicates across all 26 articles
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness linking every `nexusResolvit` edge to its corresponding reply and
refuted objection node across the 26 bijective articles of `ST III, qq. 68–70`. -/
def DisputatioSound (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic implicit premises
`IP-0681..IP-0701`. -/
def ImplicitPremisesActive (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
  M.ip.IP_0682_ius_naturale_parentum_et_signum_sensibile ∧
  M.ip.IP_0691_remissio_culpae_et_remanentia_poenalitatum ∧
  M.ip.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
  M.ip.IP_0701_circumcisio_figurativa_et_fides_venturi

/-- `III.q68.a1`: All are bound to receive Baptism because none attain salvation except as members
incorporated into Christ. -/
def Body_III_q68_a1 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.omnesTenenturAdBaptismum ∧
  M.ordoModalis.necessariumExSuppositione M.omnesTenenturAdBaptismum ∧
  ¬ M.salusSineChristoPossibilis ∧
  ¬ M.sacramentumBaptismiSemperAnteChristumNecess ∧
  M.fidesInChristumSemperNecessaria ∧
  M.parentesBaptizatiTransfunduntOriginale ∧
  ¬ M.sanctificatiInUteroAccipiuntCharacterem ∧
  M.respondeoHold id_III_q68_a1 ∧
  M.sedContraHold id_III_q68_a1 1 ∧
  M.nexusResolvit ⟨id_III_q68_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a2`: None can be saved if Baptism is wanting both in reality and in desire; yet God
is not bound to visible sacraments, and desire (*flaminis*) or martyrdom (*sanguinis*) can save. -/
def Body_III_q68_a2 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.salusSineBaptismoReEtVotoPossibilis ∧
  M.salusPerGenusBaptismiPossibilis GenusBaptismi.baptismusAquae ∧
  M.salusPerGenusBaptismiPossibilis GenusBaptismi.baptismusFlaminis ∧
  M.salusPerGenusBaptismiPossibilis GenusBaptismi.baptismusSanguinis ∧
  ¬ M.deusAlligavitVirtutemSacramentisVisibilibus ∧
  M.martyriumContinetPlenamVirtutemBaptismi ∧
  ¬ M.baptismusFlaminisSemperTollitOmnemPoenam ∧
  M.respondeoHold id_III_q68_a2 ∧
  M.sedContraHold id_III_q68_a2 1 ∧
  M.nexusResolvit ⟨id_III_q68_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a3`: Infant Baptism must never be deferred; adult Baptism is ordinarily deferred for
probation, catechesis, and solemn feasts unless death threatens or the candidate is fully ready. -/
def Body_III_q68_a3 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.baptismusParvulorumDifferendus ∧
  M.baptismusAdultorumRegulatimDifferendus ∧
  M.periculumMortisVelPlenaInstructioTollitMoram ∧
  M.differreUltraTempusStatutumSineCausaPeccatum ∧
  M.baptismusImpeditPeccataFuturaPerGratiam ∧
  M.respondeoHold id_III_q68_a3 ∧
  M.sedContraHold id_III_q68_a3 1 ∧
  M.nexusResolvit ⟨id_III_q68_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a4`: Sinners by past guilt who repent should be baptized, whereas those who will to
remain in sin must not be baptized (distinguishing `OBJ_2` *secundum quid*). -/
def Body_III_q68_a4 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.baptizandiSunt StatusPeccatoris.peccatorDePraeterito ∧
  ¬ M.baptizandiSunt StatusPeccatoris.peccatorCumPropositoPeccandi ∧
  M.voluntasPeccandiImpeditUnionemCumChristo ∧
  M.signumSacramentaleFalsumInPermanente ∧
  ¬ M.characterInPermanenteDisponitAdGratiam ∧
  ¬ M.predMedicinaPeccatoris.simpliciter M.peccator ∧
  M.predMedicinaPeccatoris.secundumQuid RespectusBaptismalis.quoadConversionemInteriorem M.peccator ∧
  ¬ M.predMedicinaPeccatoris.secundumQuid RespectusBaptismalis.quoadPropositumPermanendiInPeccato M.peccator ∧
  M.respondeoHold id_III_q68_a4 ∧
  M.sedContraHold id_III_q68_a4 1 ∧
  M.nexusResolvit ⟨id_III_q68_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a4, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a5`: No works of penal satisfaction are to be enjoined on the baptized, since
Baptism incorporates them into Christ's plenary Passion (restitution to neighbor remains due). -/
def Body_III_q68_a5 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.operaSatisfactoriaBaptizatisImponenda ∧
  M.passioChristiPleneSatisfecitProBaptizatis ∧
  M.exercitiaFaciliaProNoviterBaptizatisLicita ∧
  M.restitutioProximoBaptizatoIniungenda ∧
  M.respondeoHold id_III_q68_a5 ∧
  M.sedContraHold id_III_q68_a5 1 ∧
  M.nexusResolvit ⟨id_III_q68_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a6`: Inward contrition before God and general liturgical renunciation are required
before Baptism, not special auricular confession to a priest. -/
def Body_III_q68_a6 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.confessioRequisitaAnteBaptismum SpeciesConfessionis.confessioInternaDeo ∧
  M.confessioRequisitaAnteBaptismum SpeciesConfessionis.confessioGeneralisInRitu ∧
  ¬ M.confessioRequisitaAnteBaptismum SpeciesConfessionis.confessioExternaSacerdoti ∧
  M.baptismusEstIanuaSacramentorum ∧
  M.confessioExDevotioneAudiendaAdInstructionem ∧
  M.respondeoHold id_III_q68_a6 ∧
  M.sedContraHold id_III_q68_a6 1 ∧
  M.nexusResolvit ⟨id_III_q68_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a7`: An adult recipient must voluntarily intend to receive Baptism, because
justification into newness of life is voluntary rather than violent. -/
def Body_III_q68_a7 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.intentioSuscipiendiRequiriturInAdulto ∧
  ¬ M.passioIustificationisEstViolenta ∧
  M.adultusSineIntentioneRebaptizandus ∧
  M.respondeoHold id_III_q68_a7 ∧
  M.sedContraHold id_III_q68_a7 1 ∧
  M.nexusResolvit ⟨id_III_q68_a7, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a7, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a7, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a8`: Right faith is necessary to obtain the ultimate effect (grace), though not for
validly receiving the sacramental character when essentials and intention hold. -/
def Body_III_q68_a8 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.rectaFidesNecessariaAdGratiamBaptismi ∧
  ¬ M.rectaFidesNecessariaAdCharacteremBaptismi ∧
  M.sacramentumPerficiturVirtuteDei ∧
  ¬ M.licetConferreBaptismumPermanentiInInfidelitate ∧
  M.respondeoHold id_III_q68_a8 ∧
  M.sedContraHold id_III_q68_a8 1 ∧
  M.nexusResolvit ⟨id_III_q68_a8, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a8, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a8, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a8, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a9`: Children should be baptized to be freed from original sin and receive grace;
they intend, believe, and confess not by their own act (`OBJ_1`, `OBJ_3`) but via the Church. -/
def Body_III_q68_a9 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.pueriSuntBaptizandi ∧
  M.pueriContrahuntPeccatumOriginale ∧
  M.pueriPossuntAccipereGratiamPerChristum ∧
  ¬ M.infidelitasParentumPostBaptismumNocetParvulo ∧
  ¬ M.predIntentioParvuli.simpliciter M.parvulus ∧
  ¬ M.predIntentioParvuli.secundumQuid RespectusBaptismalis.quoadActumProprium M.parvulus ∧
  M.predIntentioParvuli.secundumQuid RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae M.parvulus ∧
  ¬ M.predFidesEtConscParvuli.simpliciter M.parvulus ∧
  ¬ M.predFidesEtConscParvuli.secundumQuid RespectusBaptismalis.quoadActumProprium M.parvulus ∧
  M.predFidesEtConscParvuli.secundumQuid RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae M.parvulus ∧
  M.respondeoHold id_III_q68_a9 ∧
  M.sedContraHold id_III_q68_a9 1 ∧
  M.nexusResolvit ⟨id_III_q68_a9, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a9, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a9, .obj 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q68.a10`: Unbelievers' children lacking the use of reason must not be baptized against
their parents' will, since by natural law (*ius naturale*) they are under parental custody. -/
def Body_III_q68_a10 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.pueriInfideliumCumUsuRationisPossuntSponte ∧
  ¬ M.pueriInfideliumSineUsuRationisInvitisParentib ∧
  M.puerSubCuraParentumSecundumIusNaturale ∧
  M.iusCustodiaeParentum = SpeciesIuris.iusNaturale ∧
  ¬ M.servitusCivilisTollitIusNaturale ∧
  M.respondeoHold id_III_q68_a10 ∧
  M.sedContraHold id_III_q68_a10 1 ∧
  M.nexusResolvit ⟨id_III_q68_a10, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a10, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a10, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a11`: An unborn child wholly within the mother's womb cannot be baptized, because
sensible water must wash the child's own distinct body (and a mother may never be killed). -/
def Body_III_q68_a11 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.puerInUteroExistensPotestBaptizari ∧
  M.contactioSensibilisAquaeInCorporeNecessaria ∧
  M.animaEtCorpusInfantisDistinctaAMatre ∧
  ¬ M.licetOccidereMatremUtBaptizeturPuer ∧
  M.parsEgressaInPericuloMortisBaptizanda ∧
  M.respondeoHold id_III_q68_a11 ∧
  M.sedContraHold id_III_q68_a11 1 ∧
  M.nexusResolvit ⟨id_III_q68_a11, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a11, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a11, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a11, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q68.a12`: Congenital imbeciles without lucidity are baptized in the Church's faith;
those once sane or having lucid intervals follow prior/lucid desire (`OBJ_2` distinguished). -/
def Body_III_q68_a12 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.amentesBaptizandiSecundumStatum GenusAmentis.amensANativitateSineLucido ∧
  M.amentesBaptizandiSecundumStatum GenusAmentis.lapsusInAmentiamPostSanitatem ∧
  M.amentesBaptizandiSecundumStatum GenusAmentis.amensCumIntervallisLucidis ∧
  M.amentesBaptizandiSecundumStatum GenusAmentis.semiSanusCapaxSalutis ∧
  M.desideriumPraecedensInSanitateDeterminat ∧
  ¬ M.dormientesOrdinarieBaptizandi ∧
  ¬ M.predAmentiaEtBruta.simpliciter M.amens ∧
  M.predAmentiaEtBruta.secundumQuid RespectusBaptismalis.quoadImpedimentumOrganiCorporalis M.amens ∧
  M.respondeoHold id_III_q68_a12 ∧
  M.sedContraHold id_III_q68_a12 1 ∧
  M.nexusResolvit ⟨id_III_q68_a12, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a12, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q68_a12, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a1`: Baptism takes away every past and present sin—both original and actual—as
incorporation into Christ's Passion, the universal remedy. -/
def Body_III_q69_a1 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.omniaPeccataOriginaliaEtActualiaTolluntur ∧
  M.passioChristiEstUniversaleRemedium ∧
  ¬ M.baptismusRemittitPeccataFutura ∧
  M.causaInstrumentalBapt = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  M.respondeoHold id_III_q69_a1 ∧
  M.sedContraHold id_III_q69_a1 1 ∧
  M.nexusResolvit ⟨id_III_q69_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a2`: Baptism frees the recipient from all debt of punishment due to sin before God
(without cancelling civil penalties owed to a human tribunal). -/
def Body_III_q69_a2 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.baptizatusLiberaturAbOmniReatuPoenaeCoramDeo ∧
  M.aquaSignificatAblutionemEtRefrigerationem ∧
  ¬ M.baptismusTollitPoenamForiHumani ∧
  M.respondeoHold id_III_q69_a2 ∧
  M.sedContraHold id_III_q69_a2 1 ∧
  M.nexusResolvit ⟨id_III_q69_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a3`: Baptism abolishes eternal punishment now, but leaves present-life penalties
(mortality, passibility, *fomes*) until the general resurrection (`OBJ_2` distinguished). -/
def Body_III_q69_a3 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.baptismusAufertPoenalitatesVitaePraesStatim ∧
  M.baptismusAuferetPoenalitatesInResurrectione ∧
  M.conformatioChristoPatientiAnteGloriamConven ∧
  M.ordoModalis.conveniens M.conformatioChristoPatientiAnteGloriamConven ∧
  M.statusBaptizatiInVia = StatusViae.inVia ∧
  ¬ M.predRemotioPoenae.simpliciter M.baptizatus ∧
  M.predRemotioPoenae.secundumQuid RespectusBaptismalis.quoadPoenamInferniEtReatumPersonae M.baptizatus ∧
  ¬ M.predRemotioPoenae.secundumQuid RespectusBaptismalis.quoadPoenalitatesVitaePraesentisNaturae M.baptizatus ∧
  M.respondeoHold id_III_q69_a3 ∧
  M.sedContraHold id_III_q69_a3 1 ∧
  M.nexusResolvit ⟨id_III_q69_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a3, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a4`: Sanctifying grace and infused virtues flow from Christ the Head to all
baptized members (increasing even in those previously justified by desire). -/
def Body_III_q69_a4 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.gratiaEtVirtutesConferunturPerBaptismum ∧
  M.iamHabensGratiamPerVotumAccipitPlenitudinem ∧
  ¬ M.concupiscentiaRemanensTollitHabitumVirtutis ∧
  M.respondeoHold id_III_q69_a4 ∧
  M.sedContraHold id_III_q69_a4 1 ∧
  M.nexusResolvit ⟨id_III_q69_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a5`: Incorporation in Christ, interior enlightenment of truth, and fruitfulness in
good works are fittingly assigned as effects of Baptism. -/
def Body_III_q69_a5 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.incorporatioChristoEstEffectusBaptismi ∧
  M.illuminatioSpiritualisEstEffectusBaptismi ∧
  M.fecunditasBonorumOperumEstEffectusBaptismi ∧
  ¬ M.fecunditasSignificatGenerationemActivamAliorum ∧
  M.respondeoHold id_III_q69_a5 ∧
  M.sedContraHold id_III_q69_a5 1 ∧
  M.nexusResolvit ⟨id_III_q69_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a6`: Children receive sanctifying grace and infused virtues in Baptism as *habitus*,
even though bodily immaturity impedes their elicited acts. -/
def Body_III_q69_a6 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.parvuliRecipiuntGratiamEtVirtutesInBaptismo ∧
  M.parvuliHabentVirtutesQuoadHabitumNonActum ∧
  ¬ M.parvuliSuscipiuntSolumCharacteremSineGratia ∧
  ¬ M.intentioCarnalisOfferentiumImpeditGratiam ∧
  M.respondeoHold id_III_q69_a6 ∧
  M.sedContraHold id_III_q69_a6 1 ∧
  M.nexusResolvit ⟨id_III_q69_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a6, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a7`: Baptism opens the gates of the heavenly kingdom by removing all guilt and debt
of punishment through the applied power of Christ's Passion. -/
def Body_III_q69_a7 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.baptismusAperitIanuamRegniCaelestis ∧
  M.baptismusApplicatVirtutemPassionisChristi ∧
  ¬ M.baptizatiAntePassionemStatimIntraverunt ∧
  M.respondeoHold id_III_q69_a7 ∧
  M.sedContraHold id_III_q69_a7 1 ∧
  M.nexusResolvit ⟨id_III_q69_a7, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a7, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a7, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a8`: Baptism impresses character equally and confers equal grace on infants, while
adults receive grace unequally *secundum dispositionem*, and miraculous bodily effects vary. -/
def Body_III_q69_a8 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.characterSacramentalisAequalisInOmnibus ∧
  M.gratiaInParvulisAequalis ∧
  M.gratiaInAdultisSecundumDispositionem ∧
  ¬ M.diversitasCapacitatisNaturalisDiversificatGrat ∧
  ¬ M.predAequalitasEffectus.simpliciter M.baptizatus ∧
  M.predAequalitasEffectus.secundumQuid RespectusBaptismalis.quoadEffectumEssentialemInParvulis M.baptizatus ∧
  ¬ M.predAequalitasEffectus.secundumQuid RespectusBaptismalis.quoadDispositionemAdultiEtDevotionem M.baptizatus ∧
  ¬ M.predAequalitasEffectus.secundumQuid RespectusBaptismalis.quoadEffectumAccidentalemMiraculosum M.baptizatus ∧
  M.respondeoHold id_III_q69_a8 ∧
  M.sedContraHold id_III_q69_a8 1 ∧
  M.nexusResolvit ⟨id_III_q69_a8, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a8, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a8, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a8, .obj 4, some 4, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q69.a9`: Insincerity (*fictio*) hinders the effect of grace without preventing the
character, so the insincere put on Christ by character, not grace (`OBJ_1` distinguished). -/
def Body_III_q69_a9 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.fictioImpeditEffectumGratiae ∧
  ¬ M.fictioImpeditImpressionemCharacteris ∧
  ¬ M.peccatumVenialeInducitFictionem ∧
  ¬ M.predInduereChristum.simpliciter M.fictus ∧
  M.predInduereChristum.secundumQuid RespectusBaptismalis.quoadCharacteremSacramentalem M.fictus ∧
  ¬ M.predInduereChristum.secundumQuid RespectusBaptismalis.quoadGratiaeConformitatem M.fictus ∧
  M.respondeoHold id_III_q69_a9 ∧
  M.sedContraHold id_III_q69_a9 1 ∧
  M.nexusResolvit ⟨id_III_q69_a9, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a9, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a9, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q69.a10`: When insincerity ceases through Penance, the valid Baptism produces grace by
reviviscence—Baptism as direct efficient cause, Penance as removing the obstacle (`OBJ_2`). -/
def Body_III_q69_a10 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.recedenteFictioneBaptismusConsequiturEffectum ∧
  ¬ M.baptismusImpeditusEstOpusMortuumIrrevocabile ∧
  ¬ M.baptismusReviviscensTollitPeccataPosteaCommissa ∧
  ¬ M.predConcursusReviviscent.simpliciter M.fictus ∧
  M.predConcursusReviviscent.secundumQuid RespectusBaptismalis.quoadCausamEffectivamDirectam M.fictus ∧
  M.predConcursusReviviscent.secundumQuid RespectusBaptismalis.quoadCausamRemoventemProhibens M.fictus ∧
  M.respondeoHold id_III_q69_a10 ∧
  M.sedContraHold id_III_q69_a10 1 ∧
  M.nexusResolvit ⟨id_III_q69_a10, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a10, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q69_a10, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q70.a1`: Circumcision was a sacramental preparation for and figure of Baptism by
protesting the same faith in Christ to come. -/
def Body_III_q70_a1 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.circumcisioPraeparatoriaEtFigurativaBaptismi ∧
  ¬ M.nubemEtMareFueruntSacramenta ∧
  ¬ M.baptismusIoannisSuperfluusPropterCircumcis ∧
  M.respondeoHold id_III_q70_a1 ∧
  M.sedContraHold id_III_q70_a1 1 ∧
  M.nexusResolvit ⟨id_III_q70_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q70.a2`: Circumcision was fittingly instituted in Abraham, who received the promise of
Christ and separated from unbelievers, for males of that nation. -/
def Body_III_q70_a2 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.circumcisioConvenientiModoInstitutaInAbraham ∧
  M.ordoModalis.conveniens M.circumcisioConvenientiModoInstitutaInAbraham ∧
  ¬ M.statimPostPeccatumPrimiHominisDebuitInstitui ∧
  ¬ M.circumcisioDebuitDariOmnibusGentibus ∧
  M.circumcisioMaribusTantumConveniens ∧
  M.respondeoHold id_III_q70_a2 ∧
  M.sedContraHold id_III_q70_a2 1 ∧
  M.nexusResolvit ⟨id_III_q70_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a2, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q70.a3`: The rite of circumcision (on the eighth day, upon the generative organ, using
a stone knife figuratively) was fittingly ordered by divine wisdom. -/
def Body_III_q70_a3 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.ritusCircumcisionisConveniens ∧
  M.ordoModalis.conveniens M.ritusCircumcisionisConveniens ∧
  M.circumcisioInMembroGenerationisConveniens ∧
  ¬ M.cultellusPetrinusDeNecessitateSacramenti ∧
  M.octavusDiesDeNecessitatePraeceptiNonValidit ∧
  M.respondeoHold id_III_q70_a3 ∧
  M.sedContraHold id_III_q70_a3 1 ∧
  M.nexusResolvit ⟨id_III_q70_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q70.a4`: Circumcision conferred sanctifying grace as to all its effects, yet through
faith in Christ to come rather than *ex opere operato* or by imprinting a character. -/
def Body_III_q70_a4 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.circumcisioConferebatGratiamIustificantem ∧
  ¬ M.circumcisioExOpereOperatoUtBaptismus ∧
  ¬ M.circumcisioImprimebatCharacterem ∧
  ¬ M.circumcisioStatimAperiebatIanuamCaeli ∧
  ¬ M.circumcisioAdultisRemittebatOmnemPoenam ∧
  M.respondeoHold id_III_q70_a4 ∧
  M.sedContraHold id_III_q70_a4 1 ∧
  M.nexusResolvit ⟨id_III_q70_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a4, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q70_a4, .obj 5, some 5, ModusResolutionis.refutedPremise⟩

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine across all 26
articles of `III_Q68_Q70_DeBaptismoEtConfirmatione`, explicitly gated on `ImplicitPremisesActive`
(`IP-0681..IP-0701`) and `DisputatioSound`. Negating any thesis, implicit premise, or dialectical
edge yields a counterfeit-satisfiable mutant witnessing `Mutant M ∧ ¬ RespondeoBody M`. -/
def RespondeoBody (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q68_a1 M ∧
  Body_III_q68_a2 M ∧
  Body_III_q68_a3 M ∧
  Body_III_q68_a4 M ∧
  Body_III_q68_a5 M ∧
  Body_III_q68_a6 M ∧
  Body_III_q68_a7 M ∧
  Body_III_q68_a8 M ∧
  Body_III_q68_a9 M ∧
  Body_III_q68_a10 M ∧
  Body_III_q68_a11 M ∧
  Body_III_q68_a12 M ∧
  Body_III_q69_a1 M ∧
  Body_III_q69_a2 M ∧
  Body_III_q69_a3 M ∧
  Body_III_q69_a4 M ∧
  Body_III_q69_a5 M ∧
  Body_III_q69_a6 M ∧
  Body_III_q69_a7 M ∧
  Body_III_q69_a8 M ∧
  Body_III_q69_a9 M ∧
  Body_III_q69_a10 M ∧
  Body_III_q70_a1 M ∧
  Body_III_q70_a2 M ∧
  Body_III_q70_a3 M ∧
  Body_III_q70_a4 M

/-! ### Twenty-Six Proved Article Theorems (`ST III, qq. 68–70`) -/

/--
@provenance st_id="III.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "CharacterSacramentalis", "Participatio"]
@english_summary "Whether all are bound to receive Baptism. Proves all are bound by suppositional necessity because none attain salvation without incorporation into Christ (IP-0681), even children of baptized parents or those sanctified in the womb lacking the character, refuting all three objections."
-/
theorem thm_III_q68_a1 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    M.omnesTenenturAdBaptismum ∧
    M.ordoModalis.possibile M.omnesTenenturAdBaptismum ∧
    ¬ M.salusSineChristoPossibilis ∧
    ¬ M.sacramentumBaptismiSemperAnteChristumNecess ∧
    M.fidesInChristumSemperNecessaria ∧
    M.parentesBaptizatiTransfunduntOriginale ∧
    ¬ M.sanctificatiInUteroAccipiuntCharacterem ∧
    M.sedContraHold id_III_q68_a1 1 ∧
    ¬ M.obiectioHold id_III_q68_a1 1 ∧
    ¬ M.obiectioHold id_III_q68_a1 2 ∧
    ¬ M.obiectioHold id_III_q68_a1 3 := by
  rcases hB with ⟨hIP, hDisp, h68_1, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_1 with ⟨hOmn, hSupp, hNotSC, hNotAnte, hFides, hPar, hNotChar, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hOmn, M.ordoModalis.supp_impl_poss _ hSupp, hNotSC, hNotAnte, hFides, hPar, hNotChar,
         hSC, (hRef id_III_q68_a1 1 1 hE1).2, (hRef id_III_q68_a1 2 2 hE2).2, (hRef id_III_q68_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Intentio", "Virtus"]
@english_summary "Whether a man can be saved without Baptism. Proves none is saved if Baptism is wanting both in reality and desire, yet God's power is not bound to visible sacraments so baptism of desire (flaminis) and martyrdom (sanguinis) supply salvation (IP-0681), refuting all three objections."
-/
theorem thm_III_q68_a2 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    ¬ M.salusSineBaptismoReEtVotoPossibilis ∧
    M.salusPerGenusBaptismiPossibilis GenusBaptismi.baptismusAquae ∧
    M.salusPerGenusBaptismiPossibilis GenusBaptismi.baptismusFlaminis ∧
    M.salusPerGenusBaptismiPossibilis GenusBaptismi.baptismusSanguinis ∧
    ¬ M.deusAlligavitVirtutemSacramentisVisibilibus ∧
    M.martyriumContinetPlenamVirtutemBaptismi ∧
    ¬ M.baptismusFlaminisSemperTollitOmnemPoenam ∧
    M.sedContraHold id_III_q68_a2 1 ∧
    ¬ M.obiectioHold id_III_q68_a2 1 ∧
    ¬ M.obiectioHold id_III_q68_a2 2 ∧
    ¬ M.obiectioHold id_III_q68_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, h68_2, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_2 with ⟨hNotRV, hAq, hFl, hSa, hNotAll, hMart, hNotPoen, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hNotRV, hAq, hFl, hSa, hNotAll, hMart, hNotPoen,
         hSC, (hRef id_III_q68_a2 1 1 hE1).2, (hRef id_III_q68_a2 2 2 hE2).2, (hRef id_III_q68_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Conveniens", "PeccatumMortale"]
@english_summary "Whether Baptism should be deferred. Proves infant Baptism must not be deferred due to danger of death, whereas adult Baptism is ordinarily deferred for probation, instruction, and solemn feasts unless death threatens or full readiness exists (IP-0681), refuting all three objections."
-/
theorem thm_III_q68_a3 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    ¬ M.baptismusParvulorumDifferendus ∧
    M.baptismusAdultorumRegulatimDifferendus ∧
    M.periculumMortisVelPlenaInstructioTollitMoram ∧
    M.differreUltraTempusStatutumSineCausaPeccatum ∧
    M.baptismusImpeditPeccataFuturaPerGratiam ∧
    M.sedContraHold id_III_q68_a3 1 ∧
    ¬ M.obiectioHold id_III_q68_a3 1 ∧
    ¬ M.obiectioHold id_III_q68_a3 2 ∧
    ¬ M.obiectioHold id_III_q68_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, h68_3, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_3 with ⟨hNotParv, hAd, hPer, hPecc, hImp, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hNotParv, hAd, hPer, hPecc, hImp,
         hSC, (hRef id_III_q68_a3 1 1 hE1).2, (hRef id_III_q68_a3 2 2 hE2).2, (hRef id_III_q68_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Participatio", "CharacterSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Whether sinners should be baptized. Proves penitent past sinners should be baptized while those who purpose to remain in sin must not, distinguishing OBJ_2 secundum quid between signs of interior conversion and obstinate will (IP-0681), and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q68_a4 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    M.baptizandiSunt StatusPeccatoris.peccatorDePraeterito ∧
    ¬ M.baptizandiSunt StatusPeccatoris.peccatorCumPropositoPeccandi ∧
    M.voluntasPeccandiImpeditUnionemCumChristo ∧
    M.signumSacramentaleFalsumInPermanente ∧
    ¬ M.characterInPermanenteDisponitAdGratiam ∧
    (¬ M.predMedicinaPeccatoris.simpliciter M.peccator ∧
     M.predMedicinaPeccatoris.secundumQuid RespectusBaptismalis.quoadConversionemInteriorem M.peccator) ∧
    ¬ M.predMedicinaPeccatoris.secundumQuid RespectusBaptismalis.quoadPropositumPermanendiInPeccato M.peccator ∧
    M.sedContraHold id_III_q68_a4 1 ∧
    ¬ M.obiectioHold id_III_q68_a4 1 ∧
    ¬ M.obiectioHold id_III_q68_a4 2 ∧
    ¬ M.obiectioHold id_III_q68_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, h68_4, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h68_4 with ⟨hPast, hNotProp, hVol, hFals, hNotChar, hNS, hConv, hNotPerm, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hPast, hNotProp, hVol, hFals, hNotChar,
         distinguo_simpliciter_secundumQuid M.predMedicinaPeccatoris M.peccator
           RespectusBaptismalis.quoadConversionemInteriorem hNS hConv,
         hNotPerm, hSC,
         (hRef id_III_q68_a4 1 1 hE1).2,
         (hDist id_III_q68_a4 2 2 hE2).2,
         (hRef id_III_q68_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Iustitia", "Participatio", "Gratia"]
@english_summary "Whether works of satisfaction should be enjoined on sinners that have been baptized. Proves no penal satisfaction is enjoined because Baptism incorporates man into Christ's plenary satisfaction, though easy exercises and restitution to neighbors remain proper (IP-0681), refuting all three objections."
-/
theorem thm_III_q68_a5 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    ¬ M.operaSatisfactoriaBaptizatisImponenda ∧
    M.passioChristiPleneSatisfecitProBaptizatis ∧
    M.exercitiaFaciliaProNoviterBaptizatisLicita ∧
    M.restitutioProximoBaptizatoIniungenda ∧
    M.sedContraHold id_III_q68_a5 1 ∧
    ¬ M.obiectioHold id_III_q68_a5 1 ∧
    ¬ M.obiectioHold id_III_q68_a5 2 ∧
    ¬ M.obiectioHold id_III_q68_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, h68_5, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_5 with ⟨hNotSat, hPass, hEx, hRest, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hNotSat, hPass, hEx, hRest,
         hSC, (hRef id_III_q68_a5 1 1 hE1).2, (hRef id_III_q68_a5 2 2 hE2).2, (hRef id_III_q68_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "Gratia"]
@english_summary "Whether sinners going to be baptized are bound to confess their sins. Proves inward contrition to God and general liturgical renunciation are required, whereas special external confession to a priest is not required before Baptism, the door of all sacraments (IP-0681), refuting all three objections."
-/
theorem thm_III_q68_a6 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    M.confessioRequisitaAnteBaptismum SpeciesConfessionis.confessioInternaDeo ∧
    M.confessioRequisitaAnteBaptismum SpeciesConfessionis.confessioGeneralisInRitu ∧
    ¬ M.confessioRequisitaAnteBaptismum SpeciesConfessionis.confessioExternaSacerdoti ∧
    M.baptismusEstIanuaSacramentorum ∧
    M.confessioExDevotioneAudiendaAdInstructionem ∧
    M.sedContraHold id_III_q68_a6 1 ∧
    ¬ M.obiectioHold id_III_q68_a6 1 ∧
    ¬ M.obiectioHold id_III_q68_a6 2 ∧
    ¬ M.obiectioHold id_III_q68_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, h68_6, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_6 with ⟨hInt, hGen, hNotExt, hIan, hDev, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hInt, hGen, hNotExt, hIan, hDev,
         hSC, (hRef id_III_q68_a6 1 1 hE1).2, (hRef id_III_q68_a6 2 2 hE2).2, (hRef id_III_q68_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Intentio", "Sacramentum", "Motus"]
@english_summary "Whether the intention of receiving Baptism is required on the part of the one baptized. Proves adult recipients must voluntarily intend to receive the sacrament because justification into new life is not violent (IP-0681), refuting all three objections."
-/
theorem thm_III_q68_a7 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    M.intentioSuscipiendiRequiriturInAdulto ∧
    ¬ M.passioIustificationisEstViolenta ∧
    M.adultusSineIntentioneRebaptizandus ∧
    M.sedContraHold id_III_q68_a7 1 ∧
    ¬ M.obiectioHold id_III_q68_a7 1 ∧
    ¬ M.obiectioHold id_III_q68_a7 2 ∧
    ¬ M.obiectioHold id_III_q68_a7 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, h68_7, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_7 with ⟨hInt, hNotViol, hReb, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hInt, hNotViol, hReb,
         hSC, (hRef id_III_q68_a7 1 1 hE1).2, (hRef id_III_q68_a7 2 2 hE2).2, (hRef id_III_q68_a7 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CharacterSacramentalis", "Gratia", "Virtus"]
@english_summary "Whether faith is required on the part of the one baptized. Proves right faith is necessary to obtain sanctifying grace, yet not required for validly imprinting the baptismal character since the sacrament is perfected by God's power (IP-0681), refuting all four objections."
-/
theorem thm_III_q68_a8 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    M.rectaFidesNecessariaAdGratiamBaptismi ∧
    ¬ M.rectaFidesNecessariaAdCharacteremBaptismi ∧
    M.sacramentumPerficiturVirtuteDei ∧
    ¬ M.licetConferreBaptismumPermanentiInInfidelitate ∧
    M.sedContraHold id_III_q68_a8 1 ∧
    ¬ M.obiectioHold id_III_q68_a8 1 ∧
    ¬ M.obiectioHold id_III_q68_a8 2 ∧
    ¬ M.obiectioHold id_III_q68_a8 3 ∧
    ¬ M.obiectioHold id_III_q68_a8 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, h68_8, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_8 with ⟨hGrat, hNotChar, hVirt, hNotLic, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP1, hGrat, hNotChar, hVirt, hNotLic,
         hSC, (hRef id_III_q68_a8 1 1 hE1).2, (hRef id_III_q68_a8 2 2 hE2).2,
         (hRef id_III_q68_a8 3 3 hE3).2, (hRef id_III_q68_a8 4 4 hE4).2⟩

/--
@provenance st_id="III.q68.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Intentio", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Whether children should be baptized. Proves children are to be baptized against original sin to receive grace through Christ, distinguishing OBJ_1 (intention) and OBJ_3 (faith/conscience) secundum quid via the faith and act of Mother Church (IP-0681), and refuting OBJ_2."
-/
theorem thm_III_q68_a9 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    M.pueriSuntBaptizandi ∧
    M.pueriContrahuntPeccatumOriginale ∧
    M.pueriPossuntAccipereGratiamPerChristum ∧
    ¬ M.infidelitasParentumPostBaptismumNocetParvulo ∧
    (¬ M.predIntentioParvuli.simpliciter M.parvulus ∧
     M.predIntentioParvuli.secundumQuid RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae M.parvulus) ∧
    (¬ M.predFidesEtConscParvuli.simpliciter M.parvulus ∧
     M.predFidesEtConscParvuli.secundumQuid RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae M.parvulus) ∧
    M.sedContraHold id_III_q68_a9 1 ∧
    ¬ M.obiectioHold id_III_q68_a9 1 ∧
    ¬ M.obiectioHold id_III_q68_a9 2 ∧
    ¬ M.obiectioHold id_III_q68_a9 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, h68_9, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h68_9 with ⟨hBap, hOrig, hGrat, hNotNoc, hNIS, _, hNIE, hNFS, _, hNFE, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hBap, hOrig, hGrat, hNotNoc,
         distinguo_simpliciter_secundumQuid M.predIntentioParvuli M.parvulus
           RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae hNIS hNIE,
         distinguo_simpliciter_secundumQuid M.predFidesEtConscParvuli M.parvulus
           RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae hNFS hNFE,
         hSC, (hDist id_III_q68_a9 1 1 hE1).2,
         (hRef id_III_q68_a9 2 2 hE2).2, (hDist id_III_q68_a9 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ius", "IusNaturale", "Iustitia", "Lex", "Sacramentum"]
@english_summary "Whether children of Jews or other unbelievers should be baptized against their parents' will. Proves that while those having use of reason may freely choose Baptism, children lacking reason are under natural parental custody by ius naturale so forced baptism violates natural justice (IP-0682), refuting all three objections."
-/
theorem thm_III_q68_a10 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0682_ius_naturale_parentum_et_signum_sensibile ∧
    M.pueriInfideliumCumUsuRationisPossuntSponte ∧
    ¬ M.pueriInfideliumSineUsuRationisInvitisParentib ∧
    M.puerSubCuraParentumSecundumIusNaturale ∧
    M.iusCustodiaeParentum = SpeciesIuris.iusNaturale ∧
    ¬ M.servitusCivilisTollitIusNaturale ∧
    M.sedContraHold id_III_q68_a10 1 ∧
    ¬ M.obiectioHold id_III_q68_a10 1 ∧
    ¬ M.obiectioHold id_III_q68_a10 2 ∧
    ¬ M.obiectioHold id_III_q68_a10 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, h68_10, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_10 with ⟨hSponte, hNotInv, hCura, hIus, hNotServ, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hSponte, hNotInv, hCura, hIus, hNotServ,
         hSC, (hRef id_III_q68_a10 1 1 hE1).2, (hRef id_III_q68_a10 2 2 hE2).2, (hRef id_III_q68_a10 3 3 hE3).2⟩

/--
@provenance st_id="III.q68.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Accidens"]
@english_summary "Whether a child can be baptized while yet in its mother's womb. Proves it cannot because sensible washing of the child's own distinct body is essential and evil may never be done by killing the mother, though an emerging part in danger of death may be baptized (IP-0682), refuting all four objections."
-/
theorem thm_III_q68_a11 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0682_ius_naturale_parentum_et_signum_sensibile ∧
    ¬ M.puerInUteroExistensPotestBaptizari ∧
    M.contactioSensibilisAquaeInCorporeNecessaria ∧
    M.animaEtCorpusInfantisDistinctaAMatre ∧
    ¬ M.licetOccidereMatremUtBaptizeturPuer ∧
    M.parsEgressaInPericuloMortisBaptizanda ∧
    M.sedContraHold id_III_q68_a11 1 ∧
    ¬ M.obiectioHold id_III_q68_a11 1 ∧
    ¬ M.obiectioHold id_III_q68_a11 2 ∧
    ¬ M.obiectioHold id_III_q68_a11 3 ∧
    ¬ M.obiectioHold id_III_q68_a11 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, h68_11, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h68_11 with ⟨hNotUt, hCont, hDist, hNotKill, hPars, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP2, hNotUt, hCont, hDist, hNotKill, hPars,
         hSC, (hRef id_III_q68_a11 1 1 hE1).2, (hRef id_III_q68_a11 2 2 hE2).2,
         (hRef id_III_q68_a11 3 3 hE3).2, (hRef id_III_q68_a11 4 4 hE4).2⟩

/--
@provenance st_id="III.q68.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Intentio", "Sacramentum", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Whether madmen and imbeciles should be baptized. Proves lifelong imbeciles are baptized in the Church's faith and those once sane or with lucid intervals according to their rational desire, distinguishing OBJ_2 secundum quid (bodily impediment of rational use vs. brute nature) (IP-0681), and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q68_a12 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
    M.amentesBaptizandiSecundumStatum GenusAmentis.amensANativitateSineLucido ∧
    M.amentesBaptizandiSecundumStatum GenusAmentis.lapsusInAmentiamPostSanitatem ∧
    M.amentesBaptizandiSecundumStatum GenusAmentis.amensCumIntervallisLucidis ∧
    M.amentesBaptizandiSecundumStatum GenusAmentis.semiSanusCapaxSalutis ∧
    M.desideriumPraecedensInSanitateDeterminat ∧
    ¬ M.dormientesOrdinarieBaptizandi ∧
    (¬ M.predAmentiaEtBruta.simpliciter M.amens ∧
     M.predAmentiaEtBruta.secundumQuid RespectusBaptismalis.quoadImpedimentumOrganiCorporalis M.amens) ∧
    M.sedContraHold id_III_q68_a12 1 ∧
    ¬ M.obiectioHold id_III_q68_a12 1 ∧
    ¬ M.obiectioHold id_III_q68_a12 2 ∧
    ¬ M.obiectioHold id_III_q68_a12 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, h68_12, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h68_12 with ⟨hNat, hLap, hLuc, hSem, hDes, hNotDorm, hNS, hSec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hNat, hLap, hLuc, hSem, hDes, hNotDorm,
         distinguo_simpliciter_secundumQuid M.predAmentiaEtBruta M.amens
           RespectusBaptismalis.quoadImpedimentumOrganiCorporalis hNS hSec,
         hSC, (hRef id_III_q68_a12 1 1 hE1).2, (hDist id_III_q68_a12 2 2 hE2).2,
         (hRef id_III_q68_a12 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "CausaInstrumentalis", "Participatio"]
@english_summary "Whether all sins are taken away by Baptism. Proves Baptism removes every original and actual sin as instrumental application of Christ's Passion, the universal remedy, without remitting future sins beforehand (IP-0691), refuting all three objections."
-/
theorem thm_III_q69_a1 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0691_remissio_culpae_et_remanentia_poenalitatum ∧
    M.omniaPeccataOriginaliaEtActualiaTolluntur ∧
    M.passioChristiEstUniversaleRemedium ∧
    ¬ M.baptismusRemittitPeccataFutura ∧
    M.causaInstrumentalBapt = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    M.sedContraHold id_III_q69_a1 1 ∧
    ¬ M.obiectioHold id_III_q69_a1 1 ∧
    ¬ M.obiectioHold id_III_q69_a1 2 ∧
    ¬ M.obiectioHold id_III_q69_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, h69_1, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h69_1 with ⟨hOmn, hRem, hNotFut, hInst, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hOmn, hRem, hNotFut, hInst,
         hSC, (hRef id_III_q69_a1 1 1 hE1).2, (hRef id_III_q69_a1 2 2 hE2).2, (hRef id_III_q69_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Participatio", "Iustitia"]
@english_summary "Whether man is freed by Baptism from all debt of punishment due to sin. Proves Baptism frees the recipient from all debt of punishment before God through Christ's sufficient Passion (signified by water's refreshment), without abolishing human judicial debts (IP-0691), refuting all three objections."
-/
theorem thm_III_q69_a2 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0691_remissio_culpae_et_remanentia_poenalitatum ∧
    M.baptizatusLiberaturAbOmniReatuPoenaeCoramDeo ∧
    M.aquaSignificatAblutionemEtRefrigerationem ∧
    ¬ M.baptismusTollitPoenamForiHumani ∧
    M.sedContraHold id_III_q69_a2 1 ∧
    ¬ M.obiectioHold id_III_q69_a2 1 ∧
    ¬ M.obiectioHold id_III_q69_a2 2 ∧
    ¬ M.obiectioHold id_III_q69_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_2, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h69_2 with ⟨hLib, hAq, hNotFor, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hLib, hAq, hNotFor,
         hSC, (hRef id_III_q69_a2 1 1 hE1).2, (hRef id_III_q69_a2 2 2 hE2).2, (hRef id_III_q69_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Conveniens", "Simpliciter", "SecundumQuid", "Gratia"]
@english_summary "Whether Baptism should take away the penalties of this life. Proves temporal penalties remain now so Christians conform to Christ suffering and merit victory until the resurrection, distinguishing OBJ_2 secundum quid between eternal punishment (removed now) and temporal nature-penalties (IP-0691), refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q69_a3 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0691_remissio_culpae_et_remanentia_poenalitatum ∧
    ¬ M.baptismusAufertPoenalitatesVitaePraesStatim ∧
    M.baptismusAuferetPoenalitatesInResurrectione ∧
    M.ordoModalis.possibile M.conformatioChristoPatientiAnteGloriamConven ∧
    M.statusBaptizatiInVia = StatusViae.inVia ∧
    (¬ M.predRemotioPoenae.simpliciter M.baptizatus ∧
     M.predRemotioPoenae.secundumQuid RespectusBaptismalis.quoadPoenamInferniEtReatumPersonae M.baptizatus) ∧
    ¬ M.predRemotioPoenae.secundumQuid RespectusBaptismalis.quoadPoenalitatesVitaePraesentisNaturae M.baptizatus ∧
    M.sedContraHold id_III_q69_a3 1 ∧
    ¬ M.obiectioHold id_III_q69_a3 1 ∧
    ¬ M.obiectioHold id_III_q69_a3 2 ∧
    ¬ M.obiectioHold id_III_q69_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_3, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h69_3 with ⟨hNotStat, hRes, _, hConv, hVia, hNS, hSecInf, hNotSecTemp, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hNotStat, hRes, M.ordoModalis.conv_impl_poss _ hConv, hVia,
         distinguo_simpliciter_secundumQuid M.predRemotioPoenae M.baptizatus
           RespectusBaptismalis.quoadPoenamInferniEtReatumPersonae hNS hSecInf,
         hNotSecTemp, hSC,
         (hRef id_III_q69_a3 1 1 hE1).2, (hDist id_III_q69_a3 2 2 hE2).2, (hRef id_III_q69_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "Virtus", "Habitus", "Participatio"]
@english_summary "Whether grace and virtues are bestowed on man by Baptism. Proves grace and infused virtues flow from Christ the Head to baptized members (increasing even in prior believers like Cornelius) without being destroyed by remaining concupiscence (IP-0692), refuting all three objections."
-/
theorem thm_III_q69_a4 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
    M.gratiaEtVirtutesConferunturPerBaptismum ∧
    M.iamHabensGratiamPerVotumAccipitPlenitudinem ∧
    ¬ M.concupiscentiaRemanensTollitHabitumVirtutis ∧
    M.sedContraHold id_III_q69_a4 1 ∧
    ¬ M.obiectioHold id_III_q69_a4 1 ∧
    ¬ M.obiectioHold id_III_q69_a4 2 ∧
    ¬ M.obiectioHold id_III_q69_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_4, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h69_4 with ⟨hGV, hPlen, hNotConc, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hGV, hPlen, hNotConc,
         hSC, (hRef id_III_q69_a4 1 1 hE1).2, (hRef id_III_q69_a4 2 2 hE2).2, (hRef id_III_q69_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Gratia", "Motus", "SensusSpiritualis"]
@english_summary "Whether incorporation in Christ, enlightenment, and fruitfulness are fittingly set down as effects of Baptism. Proves spiritual life from Christ the Head produces sacramental incorporation, interior enlightenment of truth, and fruitfulness in good works (IP-0692), refuting all three objections."
-/
theorem thm_III_q69_a5 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
    M.incorporatioChristoEstEffectusBaptismi ∧
    M.illuminatioSpiritualisEstEffectusBaptismi ∧
    M.fecunditasBonorumOperumEstEffectusBaptismi ∧
    ¬ M.fecunditasSignificatGenerationemActivamAliorum ∧
    M.sedContraHold id_III_q69_a5 1 ∧
    ¬ M.obiectioHold id_III_q69_a5 1 ∧
    ¬ M.obiectioHold id_III_q69_a5 2 ∧
    ¬ M.obiectioHold id_III_q69_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_5, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h69_5 with ⟨hInc, hIll, hFec, hNotGen, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hInc, hIll, hFec, hNotGen,
         hSC, (hRef id_III_q69_a5 1 1 hE1).2, (hRef id_III_q69_a5 2 2 hE2).2, (hRef id_III_q69_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "Virtus", "Habitus", "CharacterSacramentalis"]
@english_summary "Whether children receive grace and virtue in Baptism. Proves infants receive sanctifying grace and infused virtues as habitus (not character alone), unhindered by carnal intentions of sponsors (IP-0692), refuting all four objections."
-/
theorem thm_III_q69_a6 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
    M.parvuliRecipiuntGratiamEtVirtutesInBaptismo ∧
    M.parvuliHabentVirtutesQuoadHabitumNonActum ∧
    ¬ M.parvuliSuscipiuntSolumCharacteremSineGratia ∧
    ¬ M.intentioCarnalisOfferentiumImpeditGratiam ∧
    M.sedContraHold id_III_q69_a6 1 ∧
    ¬ M.obiectioHold id_III_q69_a6 1 ∧
    ¬ M.obiectioHold id_III_q69_a6 2 ∧
    ¬ M.obiectioHold id_III_q69_a6 3 ∧
    ¬ M.obiectioHold id_III_q69_a6 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_6, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h69_6 with ⟨hRec, hHab, hNotSol, hNotCarn, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP4, hRec, hHab, hNotSol, hNotCarn,
         hSC, (hRef id_III_q69_a6 1 1 hE1).2, (hRef id_III_q69_a6 2 2 hE2).2,
         (hRef id_III_q69_a6 3 3 hE3).2, (hRef id_III_q69_a6 4 4 hE4).2⟩

/--
@provenance st_id="III.q69.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Participatio"]
@english_summary "Whether the effect of Baptism is to open the gates of the heavenly kingdom. Proves Baptism opens heaven by removing every obstacle of guilt and punishment through applying Christ's Passion, whereas before Christ's Passion it opened heaven only in hope (IP-0691), refuting all three objections."
-/
theorem thm_III_q69_a7 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0691_remissio_culpae_et_remanentia_poenalitatum ∧
    M.baptismusAperitIanuamRegniCaelestis ∧
    M.baptismusApplicatVirtutemPassionisChristi ∧
    ¬ M.baptizatiAntePassionemStatimIntraverunt ∧
    M.sedContraHold id_III_q69_a7 1 ∧
    ¬ M.obiectioHold id_III_q69_a7 1 ∧
    ¬ M.obiectioHold id_III_q69_a7 2 ∧
    ¬ M.obiectioHold id_III_q69_a7 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_7, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h69_7 with ⟨hAp, hApp, hNotAnte, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hAp, hApp, hNotAnte,
         hSC, (hRef id_III_q69_a7 1 1 hE1).2, (hRef id_III_q69_a7 2 2 hE2).2, (hRef id_III_q69_a7 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CharacterSacramentalis", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Whether Baptism has an equal effect in all. Proves the character is equal in all and grace is equal in infants, whereas adults receive grace according to devotion and miraculous bodily effects vary, distinguishing OBJ_2 and OBJ_4 secundum quid (IP-0692), and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q69_a8 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
    M.characterSacramentalisAequalisInOmnibus ∧
    M.gratiaInParvulisAequalis ∧
    M.gratiaInAdultisSecundumDispositionem ∧
    ¬ M.diversitasCapacitatisNaturalisDiversificatGrat ∧
    (¬ M.predAequalitasEffectus.simpliciter M.baptizatus ∧
     M.predAequalitasEffectus.secundumQuid RespectusBaptismalis.quoadEffectumEssentialemInParvulis M.baptizatus) ∧
    ¬ M.predAequalitasEffectus.secundumQuid RespectusBaptismalis.quoadDispositionemAdultiEtDevotionem M.baptizatus ∧
    ¬ M.predAequalitasEffectus.secundumQuid RespectusBaptismalis.quoadEffectumAccidentalemMiraculosum M.baptizatus ∧
    M.sedContraHold id_III_q69_a8 1 ∧
    ¬ M.obiectioHold id_III_q69_a8 1 ∧
    ¬ M.obiectioHold id_III_q69_a8 2 ∧
    ¬ M.obiectioHold id_III_q69_a8 3 ∧
    ¬ M.obiectioHold id_III_q69_a8 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_8, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h69_8 with ⟨hCh, hParv, hAd, hNotCap, hNS, hSecParv, hNotSecAd, hNotSecMir, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP4, hCh, hParv, hAd, hNotCap,
         distinguo_simpliciter_secundumQuid M.predAequalitasEffectus M.baptizatus
           RespectusBaptismalis.quoadEffectumEssentialemInParvulis hNS hSecParv,
         hNotSecAd, hNotSecMir, hSC,
         (hRef id_III_q69_a8 1 1 hE1).2, (hDist id_III_q69_a8 2 2 hE2).2,
         (hRef id_III_q69_a8 3 3 hE3).2, (hDist id_III_q69_a8 4 4 hE4).2⟩

/--
@provenance st_id="III.q69.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Intentio", "Gratia", "CharacterSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Whether insincerity hinders the effect of Baptism. Proves fictio blocks sanctifying grace without blocking the sacramental character, distinguishing OBJ_1 secundum quid between putting on Christ by character vs. by grace (IP-0692), and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q69_a9 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
    M.fictioImpeditEffectumGratiae ∧
    ¬ M.fictioImpeditImpressionemCharacteris ∧
    ¬ M.peccatumVenialeInducitFictionem ∧
    (¬ M.predInduereChristum.simpliciter M.fictus ∧
     M.predInduereChristum.secundumQuid RespectusBaptismalis.quoadCharacteremSacramentalem M.fictus) ∧
    ¬ M.predInduereChristum.secundumQuid RespectusBaptismalis.quoadGratiaeConformitatem M.fictus ∧
    M.sedContraHold id_III_q69_a9 1 ∧
    ¬ M.obiectioHold id_III_q69_a9 1 ∧
    ¬ M.obiectioHold id_III_q69_a9 2 ∧
    ¬ M.obiectioHold id_III_q69_a9 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_9, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h69_9 with ⟨hFict, hNotChar, hNotVen, hNS, hSecChar, hNotSecGr, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hFict, hNotChar, hNotVen,
         distinguo_simpliciter_secundumQuid M.predInduereChristum M.fictus
           RespectusBaptismalis.quoadCharacteremSacramentalem hNS hSecChar,
         hNotSecGr, hSC,
         (hDist id_III_q69_a9 1 1 hE1).2, (hRef id_III_q69_a9 2 2 hE2).2, (hRef id_III_q69_a9 3 3 hE3).2⟩

/--
@provenance st_id="III.q69.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Whether Baptism produces its effect when insincerity ceases. Proves that once fictio is removed by Penance, Baptism forthwith yields grace through the enduring character (though post-baptismal sins are remitted by Penance), distinguishing OBJ_2 secundum quid between direct efficient cause and obstacle-removing cause (IP-0692), and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q69_a10 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
    M.recedenteFictioneBaptismusConsequiturEffectum ∧
    ¬ M.baptismusImpeditusEstOpusMortuumIrrevocabile ∧
    ¬ M.baptismusReviviscensTollitPeccataPosteaCommissa ∧
    (¬ M.predConcursusReviviscent.simpliciter M.fictus ∧
     M.predConcursusReviviscent.secundumQuid RespectusBaptismalis.quoadCausamEffectivamDirectam M.fictus) ∧
    M.predConcursusReviviscent.secundumQuid RespectusBaptismalis.quoadCausamRemoventemProhibens M.fictus ∧
    M.sedContraHold id_III_q69_a10 1 ∧
    ¬ M.obiectioHold id_III_q69_a10 1 ∧
    ¬ M.obiectioHold id_III_q69_a10 2 ∧
    ¬ M.obiectioHold id_III_q69_a10 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h69_10, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h69_10 with ⟨hRec, hNotMort, hNotPost, hNS, hSecDir, hSecRem, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hRec, hNotMort, hNotPost,
         distinguo_simpliciter_secundumQuid M.predConcursusReviviscent M.fictus
           RespectusBaptismalis.quoadCausamEffectivamDirectam hNS hSecDir,
         hSecRem, hSC,
         (hRef id_III_q69_a10 1 1 hE1).2, (hDist id_III_q69_a10 2 2 hE2).2, (hRef id_III_q69_a10 3 3 hE3).2⟩

/--
@provenance st_id="III.q70.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SensusSpiritualis", "Lex"]
@english_summary "Whether circumcision was a preparation for, and a figure of Baptism. Proves circumcision was a preparatory sacrament and figure of Baptism by protesting the same faith in Christ to come (IP-0701), refuting all three objections."
-/
theorem thm_III_q70_a1 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0701_circumcisio_figurativa_et_fides_venturi ∧
    M.circumcisioPraeparatoriaEtFigurativaBaptismi ∧
    ¬ M.nubemEtMareFueruntSacramenta ∧
    ¬ M.baptismusIoannisSuperfluusPropterCircumcis ∧
    M.sedContraHold id_III_q70_a1 1 ∧
    ¬ M.obiectioHold id_III_q70_a1 1 ∧
    ¬ M.obiectioHold id_III_q70_a1 2 ∧
    ¬ M.obiectioHold id_III_q70_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h70_1, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h70_1 with ⟨hPrep, hNotNub, hNotSup, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hPrep, hNotNub, hNotSup,
         hSC, (hRef id_III_q70_a1 1 1 hE1).2, (hRef id_III_q70_a1 2 2 hE2).2, (hRef id_III_q70_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q70.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "Sacramentum", "Lex"]
@english_summary "Whether circumcision was instituted in a fitting manner. Proves it was fittingly instituted in Abraham (recipient of the promise of Christ) for males of the Jewish people, neither immediately after Adam's sin nor for all nations (IP-0701), refuting all four objections."
-/
theorem thm_III_q70_a2 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0701_circumcisio_figurativa_et_fides_venturi ∧
    M.circumcisioConvenientiModoInstitutaInAbraham ∧
    M.ordoModalis.possibile M.circumcisioConvenientiModoInstitutaInAbraham ∧
    ¬ M.statimPostPeccatumPrimiHominisDebuitInstitui ∧
    ¬ M.circumcisioDebuitDariOmnibusGentibus ∧
    M.circumcisioMaribusTantumConveniens ∧
    M.sedContraHold id_III_q70_a2 1 ∧
    ¬ M.obiectioHold id_III_q70_a2 1 ∧
    ¬ M.obiectioHold id_III_q70_a2 2 ∧
    ¬ M.obiectioHold id_III_q70_a2 3 ∧
    ¬ M.obiectioHold id_III_q70_a2 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h70_2, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h70_2 with ⟨hInst, hConv, hNotStat, hNotOmn, hMar, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP5, hInst, M.ordoModalis.conv_impl_poss _ hConv, hNotStat, hNotOmn, hMar,
         hSC, (hRef id_III_q70_a2 1 1 hE1).2, (hRef id_III_q70_a2 2 2 hE2).2,
         (hRef id_III_q70_a2 3 3 hE3).2, (hRef id_III_q70_a2 4 4 hE4).2⟩

/--
@provenance st_id="III.q70.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "Sacramentum", "SensusSpiritualis"]
@english_summary "Whether the rite of circumcision was fitting. Proves the rite—on the eighth day (precept, not validity) and on the generative organ (remedy of transmitted original sin)—was fittingly ordained by divine wisdom, with the stone knife figurative rather than essential (IP-0701), refuting all three objections."
-/
theorem thm_III_q70_a3 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0701_circumcisio_figurativa_et_fides_venturi ∧
    M.ritusCircumcisionisConveniens ∧
    M.ordoModalis.possibile M.ritusCircumcisionisConveniens ∧
    M.circumcisioInMembroGenerationisConveniens ∧
    ¬ M.cultellusPetrinusDeNecessitateSacramenti ∧
    M.octavusDiesDeNecessitatePraeceptiNonValidit ∧
    M.sedContraHold id_III_q70_a3 1 ∧
    ¬ M.obiectioHold id_III_q70_a3 1 ∧
    ¬ M.obiectioHold id_III_q70_a3 2 ∧
    ¬ M.obiectioHold id_III_q70_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h70_3, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h70_3 with ⟨hRit, hConv, hMem, hNotCult, hOct, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hRit, M.ordoModalis.conv_impl_poss _ hConv, hMem, hNotCult, hOct,
         hSC, (hRef id_III_q70_a3 1 1 hE1).2, (hRef id_III_q70_a3 2 2 hE2).2, (hRef id_III_q70_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q70.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "CharacterSacramentalis", "Sacramentum", "CausaInstrumentalis"]
@english_summary "Whether circumcision bestowed sanctifying grace. Proves circumcision conferred sanctifying grace as to all its effects through faith in Christ's future Passion, yet neither ex opere operato nor by imprinting a character nor by opening heaven or remitting all debt of punishment like Baptism (IP-0701), refuting all five objections."
-/
theorem thm_III_q70_a4 (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0701_circumcisio_figurativa_et_fides_venturi ∧
    M.circumcisioConferebatGratiamIustificantem ∧
    ¬ M.circumcisioExOpereOperatoUtBaptismus ∧
    ¬ M.circumcisioImprimebatCharacterem ∧
    ¬ M.circumcisioStatimAperiebatIanuamCaeli ∧
    ¬ M.circumcisioAdultisRemittebatOmnemPoenam ∧
    M.sedContraHold id_III_q70_a4 1 ∧
    ¬ M.obiectioHold id_III_q70_a4 1 ∧
    ¬ M.obiectioHold id_III_q70_a4 2 ∧
    ¬ M.obiectioHold id_III_q70_a4 3 ∧
    ¬ M.obiectioHold id_III_q70_a4 4 ∧
    ¬ M.obiectioHold id_III_q70_a4 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h70_4⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h70_4 with ⟨hGr, hNotExOp, hNotChar, hNotAp, hNotPoen, _, hSC, hE1, hE2, hE3, hE4, hE5⟩
  exact ⟨hIP5, hGr, hNotExOp, hNotChar, hNotAp, hNotPoen,
         hSC, (hRef id_III_q70_a4 1 1 hE1).2, (hRef id_III_q70_a4 2 2 hE2).2,
         (hRef id_III_q70_a4 3 3 hE3).2, (hRef id_III_q70_a4 4 4 hE4).2, (hRef id_III_q70_a4 5 5 hE5).2⟩

/-! ### Cluster Synthesis & Cosmology Independence -/

/-- Full-cluster doctrinal synthesis uniting recipients of Baptism (q. 68), effects of Baptism
(q. 69), and circumcision as Old Law figure (q. 70) with `ImplicitPremisesActive`. -/
theorem doctrina_III_Q68_Q70_completa (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.omnesTenenturAdBaptismum ∧
    M.salusPerGenusBaptismiPossibilis GenusBaptismi.baptismusFlaminis ∧
    M.pueriSuntBaptizandi ∧
    ¬ M.pueriInfideliumSineUsuRationisInvitisParentib ∧
    M.omniaPeccataOriginaliaEtActualiaTolluntur ∧
    M.baptizatusLiberaturAbOmniReatuPoenaeCoramDeo ∧
    M.parvuliRecipiuntGratiamEtVirtutesInBaptismo ∧
    M.recedenteFictioneBaptismusConsequiturEffectum ∧
    M.circumcisioConferebatGratiamIustificantem ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q68_a1 M hB).2.1,
   (thm_III_q68_a2 M hB).2.2.2.1,
   (thm_III_q68_a9 M hB).2.1,
   (thm_III_q68_a10 M hB).2.2.1,
   (thm_III_q69_a1 M hB).2.1,
   (thm_III_q69_a2 M hB).2.1,
   (thm_III_q69_a6 M hB).2.1,
   (thm_III_q69_a10 M hB).2.1,
   (thm_III_q70_a4 M hB).2.1,
   hB.1⟩

/-- **Cosmology-Isolation Witness**: all five core sacramental implicit premises (`IP-0681..IP-0701`)
hold under `defaultIP` independently of `PhysicalCosmology`, whereas `IP-PHYS-0681` fails under
`ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.IP_0681_necessitas_baptismi_et_suppletio_gratiae ∧
     defaultIP.IP_0682_ius_naturale_parentum_et_signum_sensibile ∧
     defaultIP.IP_0691_remissio_culpae_et_remanentia_poenalitatum ∧
     defaultIP.IP_0692_habitus_infusus_dispositio_et_recessus_fictionis ∧
     defaultIP.IP_0701_circumcisio_figurativa_et_fides_venturi) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q68_Q70_DeBaptismoEtConfirmatione.IP_PHYS_0681_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0681_cosmologia_discriminat.2⟩

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 26-article *Disputatio* census matching the packet (0 non-bijective). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q68_a1,  3, 1, 3, true⟩
  , ⟨id_III_q68_a2,  3, 1, 3, true⟩
  , ⟨id_III_q68_a3,  3, 1, 3, true⟩
  , ⟨id_III_q68_a4,  3, 1, 3, true⟩
  , ⟨id_III_q68_a5,  3, 1, 3, true⟩
  , ⟨id_III_q68_a6,  3, 1, 3, true⟩
  , ⟨id_III_q68_a7,  3, 1, 3, true⟩
  , ⟨id_III_q68_a8,  4, 1, 4, true⟩
  , ⟨id_III_q68_a9,  3, 1, 3, true⟩
  , ⟨id_III_q68_a10, 3, 1, 3, true⟩
  , ⟨id_III_q68_a11, 4, 1, 4, true⟩
  , ⟨id_III_q68_a12, 3, 1, 3, true⟩
  , ⟨id_III_q69_a1,  3, 1, 3, true⟩
  , ⟨id_III_q69_a2,  3, 1, 3, true⟩
  , ⟨id_III_q69_a3,  3, 1, 3, true⟩
  , ⟨id_III_q69_a4,  3, 1, 3, true⟩
  , ⟨id_III_q69_a5,  3, 1, 3, true⟩
  , ⟨id_III_q69_a6,  4, 1, 4, true⟩
  , ⟨id_III_q69_a7,  3, 1, 3, true⟩
  , ⟨id_III_q69_a8,  4, 1, 4, true⟩
  , ⟨id_III_q69_a9,  3, 1, 3, true⟩
  , ⟨id_III_q69_a10, 3, 1, 3, true⟩
  , ⟨id_III_q70_a1,  3, 1, 3, true⟩
  , ⟨id_III_q70_a2,  4, 1, 4, true⟩
  , ⟨id_III_q70_a3,  3, 1, 3, true⟩
  , ⟨id_III_q70_a4,  5, 1, 5, true⟩
  ]

/-- Kernel-checked census invariants: 26 articles, 0 non-bijective, 85 objections, 26 *sed contra*,
85 explicit replies. -/
theorem census_III_Q68_Q70_verificatus :
    censusCluster.length = 26 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 0 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 85 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 26 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 85 := by
  decide

end FormalSumma.Adjudicated.III_Q68_Q70_DeBaptismoEtConfirmatione
