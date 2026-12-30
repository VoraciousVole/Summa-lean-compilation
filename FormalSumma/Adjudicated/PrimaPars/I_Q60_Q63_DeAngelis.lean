import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q60_Q63_DeAngelis

/-!
@provenance st_id="I.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "ActusPurus", "Beatitudo", "Gratia", "UltimusFinis", "Fruitio", "Intentio", "Virtus", "Habitus", "Conveniens", "Possibile", "Simpliciter", "SecundumQuid", "PerSe", "Accidens", "PerAccidens"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 60-63 (I_Q60_Q63_DeAngelis, 27 articles): Angelic Love (q. 60), Creation of Angels (q. 61), Perfection in Grace and Glory (q. 62), and Sin and Fall of Angels (q. 63). Imports Kernel interfaces and explicit ImplicitPremisesI_Q60_Q63_DeAngelis (IP-0601..IP-0605) with explicit non-bijective Disputatio representation for I.q61.a1, I.q63.a3, and I.q63.a9, and strict PhysicalCosmology invariance for flagged article I.q63.a1."
-/

namespace FormalSumma.Adjudicated.I_Q60_Q63_DeAngelis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q60_Q63_DeAngelis

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 27 articles in cluster `I_Q60_Q63_DeAngelis`. -/
inductive ArticulusCluster where
  | I_q60_a1 | I_q60_a2 | I_q60_a3 | I_q60_a4 | I_q60_a5
  | I_q61_a1 | I_q61_a2 | I_q61_a3 | I_q61_a4
  | I_q62_a1 | I_q62_a2 | I_q62_a3 | I_q62_a4 | I_q62_a5 | I_q62_a6 | I_q62_a7 | I_q62_a8 | I_q62_a9
  | I_q63_a1 | I_q63_a2 | I_q63_a3 | I_q63_a4 | I_q63_a5 | I_q63_a6 | I_q63_a7 | I_q63_a8 | I_q63_a9
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q60_a1 => ⟨"I.q60.a1"⟩
  | .I_q60_a2 => ⟨"I.q60.a2"⟩
  | .I_q60_a3 => ⟨"I.q60.a3"⟩
  | .I_q60_a4 => ⟨"I.q60.a4"⟩
  | .I_q60_a5 => ⟨"I.q60.a5"⟩
  | .I_q61_a1 => ⟨"I.q61.a1"⟩
  | .I_q61_a2 => ⟨"I.q61.a2"⟩
  | .I_q61_a3 => ⟨"I.q61.a3"⟩
  | .I_q61_a4 => ⟨"I.q61.a4"⟩
  | .I_q62_a1 => ⟨"I.q62.a1"⟩
  | .I_q62_a2 => ⟨"I.q62.a2"⟩
  | .I_q62_a3 => ⟨"I.q62.a3"⟩
  | .I_q62_a4 => ⟨"I.q62.a4"⟩
  | .I_q62_a5 => ⟨"I.q62.a5"⟩
  | .I_q62_a6 => ⟨"I.q62.a6"⟩
  | .I_q62_a7 => ⟨"I.q62.a7"⟩
  | .I_q62_a8 => ⟨"I.q62.a8"⟩
  | .I_q62_a9 => ⟨"I.q62.a9"⟩
  | .I_q63_a1 => ⟨"I.q63.a1"⟩
  | .I_q63_a2 => ⟨"I.q63.a2"⟩
  | .I_q63_a3 => ⟨"I.q63.a3"⟩
  | .I_q63_a4 => ⟨"I.q63.a4"⟩
  | .I_q63_a5 => ⟨"I.q63.a5"⟩
  | .I_q63_a6 => ⟨"I.q63.a6"⟩
  | .I_q63_a7 => ⟨"I.q63.a7"⟩
  | .I_q63_a8 => ⟨"I.q63.a8"⟩
  | .I_q63_a9 => ⟨"I.q63.a9"⟩

/-- Objection tags up to the maximum objection count in this cluster (5 in `I.q60.a5`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- 1-based ordinal index of an `ObjectionTag`. -/
def ObjectionTag.toNat : ObjectionTag → Nat
  | .obj1 => 1
  | .obj2 => 2
  | .obj3 => 3
  | .obj4 => 4
  | .obj5 => 5

/-- Reply tags (`Ad primum` .. `Ad quintum`) up to the maximum reply count in this cluster (5 in `I.q60.a5`). -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `ReplyTag`. -/
def ReplyTag.toNat : ReplyTag → Nat
  | .res1 => 1
  | .res2 => 2
  | .res3 => 3
  | .res4 => 4
  | .res5 => 5

/-- Sed contra tag (`SC_1` across all 27 articles). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `SedContraTag`. -/
def SedContraTag.toNat : SedContraTag → Nat
  | .sc1 => 1

/-- Target of a reply node in the many-to-many *Disputatio* graph (`OBJ_*` or `SC_*`). -/
inductive DisputatioTarget where
  | obj : ObjectionTag → DisputatioTarget
  | sc  : SedContraTag → DisputatioTarget
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for one angel loving another as himself (`I.q60.a4`). -/
inductive RespectusSimilitudinisAngeli where
  | unitatemSpecieiNaturalis
  | unionemNonNaturalem
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for angelic beatitude at creation (`I.q62.a1`). -/
inductive RespectusBeatitudinisCreationis where
  | perfectioNaturalis
  | visioEssentiaeSupernaturalis
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for desiring to be as God (`I.q63.a3`). -/
inductive RespectusAppetitusDeitatis where
  | perAequiparantiam
  | perSimilitudinemOrdinatam
  | perSimilitudinemInordinatam
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many *Disputatio* structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for each of the 27 articles in `I_Q60_Q63_DeAngelis`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q60_a1 => ⟨.I_q60_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q60_a2 => ⟨.I_q60_a2, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q60_a3 => ⟨.I_q60_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q60_a4 => ⟨.I_q60_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q60_a5 => ⟨.I_q60_a5, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q61_a1 => ⟨.I_q61_a1, 3, 1, 2, false, [.obj3],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q61_a2 => ⟨.I_q61_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q61_a3 => ⟨.I_q61_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q61_a4 => ⟨.I_q61_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q62_a1 => ⟨.I_q62_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q62_a2 => ⟨.I_q62_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q62_a3 => ⟨.I_q62_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q62_a4 => ⟨.I_q62_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q62_a5 => ⟨.I_q62_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q62_a6 => ⟨.I_q62_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q62_a7 => ⟨.I_q62_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q62_a8 => ⟨.I_q62_a8, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q62_a9 => ⟨.I_q62_a9, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q63_a1 => ⟨.I_q63_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q63_a2 => ⟨.I_q63_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q63_a3 => ⟨.I_q63_a3, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q63_a4 => ⟨.I_q63_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q63_a5 => ⟨.I_q63_a5, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q63_a6 => ⟨.I_q63_a6, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q63_a7 => ⟨.I_q63_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q63_a8 => ⟨.I_q63_a8, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q63_a9 => ⟨.I_q63_a9, 3, 1, 2, false, [.obj2],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj3, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q60_Q63_DeAngelisState`) -/

/--
@provenance st_id="I.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "Beatitudo", "Gratia", "UltimusFinis", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Open canonical state record for ST I, qq. 60-63 (27 articles). Substantive doctrinal assertions are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_Q60_Q63_DeAngelisState where
  -- Explicit isolated bridge assumptions (`IP-0601`..`IP-0605`)
  ip                                        : ImplicitPremisesI_Q60_Q63_DeAngelis
  -- Core Kernel backbones
  U                                         : Type
  ontologia                                 : OntologiaPrima U
  ordoModalis                               : OrdoModalis
  deus                                      : U
  angelusViator                             : U
  angelusBeatus                             : U
  angelusLapsus                             : U
  dilectioAlteriSicutSeipsum                : QualifiedPred U RespectusSimilitudinisAngeli
  beatitudoInCreatione                      : QualifiedPred U RespectusBeatitudinisCreationis
  appetitusDeitatis                         : QualifiedPred U RespectusAppetitusDeitatis
  -- Many-to-many *Disputatio* interface
  hasObjection                              : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                              : ArticulusCluster → SedContraTag → Prop
  hasReply                                  : ArticulusCluster → ReplyTag → Prop
  replyResolves                             : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                   : ArticulusCluster → ObjectionTag → Prop
  -- Question 60: De dilectione angelorum (aa. 1-5)
  dilectioNaturalisInAngelis                : Prop
  priusSalvaturInPosteriori                 : Prop
  naturaPriorIntellectu                     : Prop
  inclinatioNaturalisInVoluntate            : Prop
  inclinatioSecundumModumNaturae            : Prop
  dilectioElectivaInAngelis                 : Prop
  dilectioNaturalisPrincipiumElectivae      : Prop
  finisInVoluntateUtPrincipiumInIntellectu  : Prop
  cognitioDiscursivaInAngelis               : Prop
  dilectioElectivaImportatImperfectionem    : Prop
  angelusDiligitSeDilectioneNaturali        : Prop
  angelusDiligitSeDilectioneElectiva         : Prop
  amorAmicitiaeAdBonumSubsistens            : Prop
  amorConcupiscentiaeAdBonumInhaerens       : Prop
  angelusDiligitAliumDilectioneNaturali     : Prop
  quilibetDiligitUnumSibiNaturaliter        : Prop
  unitioSecundumSpeciemFundatDilectionem    : Prop
  aequalitasIntensitatisErgaAliumEtSe       : Prop
  angelusNaturaliterDiligitDeumPlusQuamSe   : Prop
  parsNaturaliterExponitSeProToto           : Prop
  deusBonumUniversaleCuiusCreaturaEstPars   : Prop
  caritasDestruitDilectionemNaturalem       : Prop
  dilectioNaturalisPerversaSineCaritate     : Prop
  -- Question 61: De creatione angelorum (aa. 1-4)
  angelusHabetCausamSuiEsse                 : Prop
  angeliADeoCreatiSunt                      : Prop
  solusDeusEstSuumEsse                      : Prop
  inAngelisDiffertEssentiaEtEsse            : Prop
  angeliEntiaPerParticipationem             : Prop
  angeliHabentCausamFormalemVelMaterialem   : Prop
  angelusAbAeterno                          : Prop
  solusDeusAbAeterno                        : Prop
  creatioExNihiloPostNonEsse                : Prop
  angeliCreatiAnteCorporea                  : Prop
  angeliSimulCumCorporeaCreati              : Prop
  angeliEtCorporeaUnumUniversumConstituunt  : Prop
  nullaParsPerfectaSeparataAToto            : Prop
  angeliInSupremoCorporeCreati              : Prop
  spiritualesCreaturaeCorporaliPraesident   : Prop
  angeliLocaliterCircumscriptiInCaelo       : Prop
  -- Question 62: De perfectione angelorum in esse gratiae et gloriae (aa. 1-9)
  duplexPerfectioIntellectualisNaturae      : Prop
  angeliCreatiInBeatitudineNaturali         : Prop
  angeliCreatiInBeatitudineSupernaturali    : Prop
  angelusIndiguitGratiaAdConversionem       : Prop
  visioEssentiaeDivinaeSuperNaturam         : Prop
  voluntasInclinariPotestSuperNaturamExSe   : Prop
  angeliCreatiInGratiaGratumFaciente        : Prop
  gratiaUtSemenGloriaSicutRationesSeminales : Prop
  angelusMeruitBeatitudinem                 : Prop
  soliDeoBeatitudoEstNaturalis              : Prop
  beatitudoUltimaMeritoriaPerGratiam        : Prop
  meritumEtFruitioSimulInEodemActu          : Prop
  angelusStatimPostUnumActumBeatus          : Prop
  gratiaPerficitNaturamSecundumModumEius    : Prop
  angelusAcquiritPerfectionemPerDiscursum   : Prop
  gratiaEtGloriaSecundumGradumNaturalium    : Prop
  gradusNaturaeOrdinatiAdGradusGloria       : Prop
  passioSensitivaRetardatAngelum            : Prop
  cognitioEtDilectioNaturalisRemanetInBeatis : Prop
  naturaSalvaturInBeatitudine               : Prop
  gloriaDestruitNaturam                     : Prop
  angelusBeatusPotestPeccare                : Prop
  beatiVidentDeumPerEssentiam               : Prop
  essentiaDeiEstIpsaEssentiaBonitatis       : Prop
  necessitasVoluntatisAdBonumInCommuni      : Prop
  angeliBeatiProficiuntInBeatitudine        : Prop
  intentioMotorisAdFinemDeterminatum        : Prop
  angelusComprehenditDeumInfinite           : Prop
  gaudiumAccidentaleAugeriPotest            : Prop
  -- Question 63: De malitia angelorum quantum ad culpam (aa. 1-9)
  malumCulpaeInAngeloEssePotest             : Prop
  peccareEstDeclinareARectitudineActus      : Prop
  solaVoluntasDivinaEstSuaRegula            : Prop
  voluntasCreataPotestNonAttendereAdRegulam : Prop
  errorVelIgnorantiaPraeceditPrimumPeccatum : Prop
  impeccabilitasExConditioneNaturae        : Prop
  solaSuperbiaEtInvidiaSecundumAffectum     : Prop
  primumPeccatumAngeliEstSuperbia           : Prop
  secundumReatumOmniaPeccataInDaemonibus    : Prop
  voluptatesCorporalesInAngelis             : Prop
  diabolusPeccavitAppetendoEsseUtDeus       : Prop
  appetitusEsseUtDeusPerAequiparantiam      : Prop
  appetitusBeatitudinisExVirtutePropria     : Prop
  appetitusDominiiSuperAlios                : Prop
  aliquiDaemonesNaturaliterMali             : Prop
  omneEnsNaturaliterTenditInBonum           : Prop
  naturaIntellectualisTenditInBonumUniversale : Prop
  daemonesMaliPerPropriamVoluntatem         : Prop
  diabolusMalusInPrimoInstantiCreationis    : Prop
  motusLiberiArbitriiAngeliInstantaneus     : Prop
  operatioInPrimoInstantiACausaNaturamDante : Prop
  moraInterCreationemEtLapsum               : Prop
  diabolusPeccavitStatimPostPrimumInstans   : Prop
  actusMeritoriusInPrimoInstanti            : Prop
  supremusInterCadentesSimpliciterSummus    : Prop
  motivumSuperbiaeEstExcellentia           : Prop
  peccatumAngeliExPronitateNaturae          : Prop
  peccatumPrimiAngeliCausaAliisInducens     : Prop
  peccatumPrimiAngeliCausaCogens            : Prop
  consentientesInCulpaSubdunturInPoena      : Prop
  pluresAngeliPermanseruntQuamPeccaverunt   : Prop
  totCecideruntQuotRemanserunt              : Prop
  peccatumContraInclinationemNaturalemRarius : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0601`..`IP-0605`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.ip.ip_0601_natura_prior_et_amor_totius_super_partem ∧
  M.ip.ip_0602_esse_participatum_et_perfectio_universi ∧
  M.ip.ip_0603_beatitudo_supernaturalis_et_meritum_instans ∧
  M.ip.ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum ∧
  M.ip.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem

/-- Many-to-many *Disputatio* well-formedness matching the packet across all 27 articles,
    including explicit non-bijective resolution for `I.q61.a1` (2 replies for 3 objections,
    `DirectResp:OBJ_3`), `I.q63.a3` (0 replies for 3 objections, `DirectResp:OBJ_1,OBJ_2,OBJ_3`),
    and `I.q63.a9` (`RES_2->OBJ_3`, `DirectResp:OBJ_2`). -/
def DisputatioWellFormed (M : I_Q60_Q63_DeAngelisState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolves a r t m ↔ (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a o, M.directRespondeoResolves a o ↔ o ∈ (disputatioOf a).directRespObjs) ∧
  (∀ a o, M.hasObjection a o ↔ o.toNat ≤ (disputatioOf a).objectionCount) ∧
  (∀ a r, M.hasReply a r ↔ r.toNat ≤ (disputatioOf a).replyCount) ∧
  (∀ a s, M.hasSedContra a s ↔ s.toNat ≤ (disputatioOf a).sedContraCount) ∧
  -- Explicit non-bijective Disputatio structure for I.q61.a1
  (M.hasObjection .I_q61_a1 .obj1 ∧
   M.hasObjection .I_q61_a1 .obj2 ∧
   M.hasObjection .I_q61_a1 .obj3 ∧
   M.hasSedContra .I_q61_a1 .sc1 ∧
   M.hasReply .I_q61_a1 .res1 ∧
   M.hasReply .I_q61_a1 .res2 ∧
   ¬ M.hasReply .I_q61_a1 .res3 ∧
   ¬ M.hasReply .I_q61_a1 .res4 ∧
   ¬ M.hasReply .I_q61_a1 .res5 ∧
   M.replyResolves .I_q61_a1 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q61_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.directRespondeoResolves .I_q61_a1 .obj3) ∧
  -- Explicit non-bijective Disputatio structure for I.q63.a3
  (M.hasObjection .I_q63_a3 .obj1 ∧
   M.hasObjection .I_q63_a3 .obj2 ∧
   M.hasObjection .I_q63_a3 .obj3 ∧
   M.hasSedContra .I_q63_a3 .sc1 ∧
   ¬ M.hasReply .I_q63_a3 .res1 ∧
   ¬ M.hasReply .I_q63_a3 .res2 ∧
   ¬ M.hasReply .I_q63_a3 .res3 ∧
   ¬ M.hasReply .I_q63_a3 .res4 ∧
   ¬ M.hasReply .I_q63_a3 .res5 ∧
   M.directRespondeoResolves .I_q63_a3 .obj1 ∧
   M.directRespondeoResolves .I_q63_a3 .obj2 ∧
   M.directRespondeoResolves .I_q63_a3 .obj3) ∧
  -- Explicit non-bijective Disputatio structure for I.q63.a9
  (M.hasObjection .I_q63_a9 .obj1 ∧
   M.hasObjection .I_q63_a9 .obj2 ∧
   M.hasObjection .I_q63_a9 .obj3 ∧
   M.hasSedContra .I_q63_a9 .sc1 ∧
   M.hasReply .I_q63_a9 .res1 ∧
   M.hasReply .I_q63_a9 .res2 ∧
   ¬ M.hasReply .I_q63_a9 .res3 ∧
   ¬ M.hasReply .I_q63_a9 .res4 ∧
   ¬ M.hasReply .I_q63_a9 .res5 ∧
   M.replyResolves .I_q63_a9 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q63_a9 .res2 (.obj .obj3) .refutedPremise ∧
   M.directRespondeoResolves .I_q63_a9 .obj2)

/-! ### Per-Article Core Doctrinal Theses (Questions 60–63) -/

/-- Doctrinal theses of `I.q60.a1`: Natural love resides in the angelic will. -/
def Thesis_I_q60_a1 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.ontologia.gradus M.angelusViator = GradusEntis.substantiaSeparataAngelus ∧
  M.dilectioNaturalisInAngelis ∧
  M.priusSalvaturInPosteriori ∧
  M.naturaPriorIntellectu ∧
  M.inclinatioNaturalisInVoluntate ∧
  M.inclinatioSecundumModumNaturae

/-- Doctrinal theses of `I.q60.a2`: Love of choice exists in angels grounded in natural love. -/
def Thesis_I_q60_a2 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.dilectioElectivaInAngelis ∧
  M.dilectioNaturalisPrincipiumElectivae ∧
  M.finisInVoluntateUtPrincipiumInIntellectu ∧
  ¬ M.cognitioDiscursivaInAngelis ∧
  ¬ M.dilectioElectivaImportatImperfectionem

/-- Doctrinal theses of `I.q60.a3`: Angels love themselves with both natural love and love of choice. -/
def Thesis_I_q60_a3 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusDiligitSeDilectioneNaturali ∧
  M.angelusDiligitSeDilectioneElectiva ∧
  M.amorAmicitiaeAdBonumSubsistens ∧
  M.amorConcupiscentiaeAdBonumInhaerens

/-- Doctrinal theses of `I.q60.a4`: An angel loves another naturally by specific likeness, not numerical equality. -/
def Thesis_I_q60_a4 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusDiligitAliumDilectioneNaturali ∧
  M.quilibetDiligitUnumSibiNaturaliter ∧
  M.unitioSecundumSpeciemFundatDilectionem ∧
  ¬ M.aequalitasIntensitatisErgaAliumEtSe ∧
  ¬ M.dilectioAlteriSicutSeipsum.simpliciter M.angelusViator ∧
  M.dilectioAlteriSicutSeipsum.secundumQuid .unitatemSpecieiNaturalis M.angelusViator

/-- Doctrinal theses of `I.q60.a5`: By natural love an angel loves God more than himself. -/
def Thesis_I_q60_a5 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusNaturaliterDiligitDeumPlusQuamSe ∧
  M.parsNaturaliterExponitSeProToto ∧
  M.deusBonumUniversaleCuiusCreaturaEstPars ∧
  ¬ M.caritasDestruitDilectionemNaturalem ∧
  ¬ M.dilectioNaturalisPerversaSineCaritate

/-- Doctrinal theses of `I.q61.a1`: Angels are caused by God as entities by participation. -/
def Thesis_I_q61_a1 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  ¬ M.ontologia.esseIdemCumEssentia M.angelusViator ∧
  M.angelusHabetCausamSuiEsse ∧
  M.angeliADeoCreatiSunt ∧
  M.solusDeusEstSuumEsse ∧
  M.inAngelisDiffertEssentiaEtEsse ∧
  M.angeliEntiaPerParticipationem ∧
  ¬ M.angeliHabentCausamFormalemVelMaterialem

/-- Doctrinal theses of `I.q61.a2`: God alone is from eternity; angels were created ex nihilo. -/
def Thesis_I_q61_a2 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ¬ M.angelusAbAeterno ∧
  M.solusDeusAbAeterno ∧
  M.creatioExNihiloPostNonEsse

/-- Doctrinal theses of `I.q61.a3`: Angels were created simultaneously with the corporeal world as parts of one universe. -/
def Thesis_I_q61_a3 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ¬ M.angeliCreatiAnteCorporea ∧
  M.angeliSimulCumCorporeaCreati ∧
  M.angeliEtCorporeaUnumUniversumConstituunt ∧
  M.nullaParsPerfectaSeparataAToto

/-- Doctrinal theses of `I.q61.a4`: It was fitting for angels to be created in the highest corporeal place. -/
def Thesis_I_q61_a4 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.ordoModalis.conveniens M.angeliInSupremoCorporeCreati ∧
  M.angeliInSupremoCorporeCreati ∧
  M.spiritualesCreaturaeCorporaliPraesident ∧
  ¬ M.angeliLocaliterCircumscriptiInCaelo

/-- Doctrinal theses of `I.q62.a1`: Angels were created in natural perfection, not supernatural beatitude. -/
def Thesis_I_q62_a1 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.duplexPerfectioIntellectualisNaturae ∧
  M.angeliCreatiInBeatitudineNaturali ∧
  ¬ M.angeliCreatiInBeatitudineSupernaturali ∧
  ¬ M.beatitudoInCreatione.simpliciter M.angelusViator ∧
  M.beatitudoInCreatione.secundumQuid .perfectioNaturalis M.angelusViator

/-- Doctrinal theses of `I.q62.a2`: Angels needed grace to turn toward God as object of supernatural beatitude. -/
def Thesis_I_q62_a2 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusIndiguitGratiaAdConversionem ∧
  M.visioEssentiaeDivinaeSuperNaturam ∧
  ¬ M.voluntasInclinariPotestSuperNaturamExSe

/-- Doctrinal theses of `I.q62.a3`: Angels were more probably created in sanctifying grace. -/
def Thesis_I_q62_a3 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angeliCreatiInGratiaGratumFaciente ∧
  M.gratiaUtSemenGloriaSicutRationesSeminales

/-- Doctrinal theses of `I.q62.a4`: Angels merited ultimate beatitude through grace prior to fruition. -/
def Thesis_I_q62_a4 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusMeruitBeatitudinem ∧
  M.soliDeoBeatitudoEstNaturalis ∧
  M.beatitudoUltimaMeritoriaPerGratiam ∧
  ¬ M.meritumEtFruitioSimulInEodemActu

/-- Doctrinal theses of `I.q62.a5`: Angels obtained beatitude immediately after a single meritorious act of charity. -/
def Thesis_I_q62_a5 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusStatimPostUnumActumBeatus ∧
  M.gratiaPerficitNaturamSecundumModumEius ∧
  ¬ M.angelusAcquiritPerfectionemPerDiscursum

/-- Doctrinal theses of `I.q62.a6`: Angels received grace and glory in proportion to their natural capacity. -/
def Thesis_I_q62_a6 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.gratiaEtGloriaSecundumGradumNaturalium ∧
  M.gradusNaturaeOrdinatiAdGradusGloria ∧
  ¬ M.passioSensitivaRetardatAngelum

/-- Doctrinal theses of `I.q62.a7`: Natural knowledge and natural love remain in beatified angels. -/
def Thesis_I_q62_a7 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.cognitioEtDilectioNaturalisRemanetInBeatis ∧
  M.naturaSalvaturInBeatitudine ∧
  ¬ M.gloriaDestruitNaturam

/-- Doctrinal theses of `I.q62.a8`: Beatified angels beholding God's essence cannot sin. -/
def Thesis_I_q62_a8 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.ontologia.gradus M.angelusBeatus = GradusEntis.substantiaSeparataAngelus ∧
  ¬ M.angelusBeatusPotestPeccare ∧
  M.beatiVidentDeumPerEssentiam ∧
  M.essentiaDeiEstIpsaEssentiaBonitatis ∧
  M.necessitasVoluntatisAdBonumInCommuni

/-- Doctrinal theses of `I.q62.a9`: Beatified angels cannot advance to a higher essential degree of beatitude. -/
def Thesis_I_q62_a9 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ¬ M.angeliBeatiProficiuntInBeatitudine ∧
  M.intentioMotorisAdFinemDeterminatum ∧
  ¬ M.angelusComprehenditDeumInfinite ∧
  M.gaudiumAccidentaleAugeriPotest

/-- Doctrinal theses of `I.q63.a1`: Considered in nature alone, an angel can incur the evil of fault. -/
def Thesis_I_q63_a1 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.malumCulpaeInAngeloEssePotest ∧
  M.peccareEstDeclinareARectitudineActus ∧
  M.solaVoluntasDivinaEstSuaRegula ∧
  M.voluntasCreataPotestNonAttendereAdRegulam ∧
  ¬ M.errorVelIgnorantiaPraeceditPrimumPeccatum ∧
  ¬ M.impeccabilitasExConditioneNaturae

/-- Doctrinal theses of `I.q63.a2`: Only pride and envy can exist in angels according to affection. -/
def Thesis_I_q63_a2 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.solaSuperbiaEtInvidiaSecundumAffectum ∧
  M.primumPeccatumAngeliEstSuperbia ∧
  M.secundumReatumOmniaPeccataInDaemonibus ∧
  ¬ M.voluptatesCorporalesInAngelis

/-- Doctrinal theses of `I.q63.a3`: The devil sinned by seeking God-likeness inordinately through his own power. -/
def Thesis_I_q63_a3 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.ontologia.gradus M.angelusLapsus = GradusEntis.substantiaSeparataAngelus ∧
  M.diabolusPeccavitAppetendoEsseUtDeus ∧
  ¬ M.appetitusEsseUtDeusPerAequiparantiam ∧
  M.appetitusBeatitudinisExVirtutePropria ∧
  M.appetitusDominiiSuperAlios ∧
  ¬ M.appetitusDeitatis.simpliciter M.angelusLapsus ∧
  M.appetitusDeitatis.secundumQuid .perSimilitudinemInordinatam M.angelusLapsus

/-- Doctrinal theses of `I.q63.a4`: No demons are naturally evil; their wickedness is from their own will. -/
def Thesis_I_q63_a4 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ¬ M.aliquiDaemonesNaturaliterMali ∧
  M.omneEnsNaturaliterTenditInBonum ∧
  M.naturaIntellectualisTenditInBonumUniversale ∧
  M.daemonesMaliPerPropriamVoluntatem

/-- Doctrinal theses of `I.q63.a5`: The devil could not be wicked by free choice in the first instant of creation. -/
def Thesis_I_q63_a5 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ¬ M.diabolusMalusInPrimoInstantiCreationis ∧
  M.motusLiberiArbitriiAngeliInstantaneus ∧
  M.operatioInPrimoInstantiACausaNaturamDante

/-- Doctrinal theses of `I.q63.a6`: The devil sinned immediately after the first instant of creation. -/
def Thesis_I_q63_a6 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ¬ M.moraInterCreationemEtLapsum ∧
  M.diabolusPeccavitStatimPostPrimumInstans ∧
  ¬ M.actusMeritoriusInPrimoInstanti

/-- Doctrinal theses of `I.q63.a7`: The highest among the fallen angels was more probably the highest of all. -/
def Thesis_I_q63_a7 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.supremusInterCadentesSimpliciterSummus ∧
  M.motivumSuperbiaeEstExcellentia ∧
  ¬ M.peccatumAngeliExPronitateNaturae

/-- Doctrinal theses of `I.q63.a8`: The first angel's sin induced others to sin by exhortation, not compulsion. -/
def Thesis_I_q63_a8 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.peccatumPrimiAngeliCausaAliisInducens ∧
  ¬ M.peccatumPrimiAngeliCausaCogens ∧
  M.consentientesInCulpaSubdunturInPoena

/-- Doctrinal theses of `I.q63.a9`: More angels stood firm than sinned. -/
def Thesis_I_q63_a9 (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.pluresAngeliPermanseruntQuamPeccaverunt ∧
  ¬ M.totCecideruntQuotRemanserunt ∧
  M.peccatumContraInclinationemNaturalemRarius

/-- Core Thomistic theses of Question 60: *De dilectione angelorum* (`I.q60.a1`–`I.q60.a5`). -/
def CoreQ60_DeDilectioneAngelorum (M : I_Q60_Q63_DeAngelisState) : Prop :=
  Thesis_I_q60_a1 M ∧
  Thesis_I_q60_a2 M ∧
  Thesis_I_q60_a3 M ∧
  Thesis_I_q60_a4 M ∧
  Thesis_I_q60_a5 M

/-- Core Thomistic theses of Question 61: *De creatione angelorum* (`I.q61.a1`–`I.q61.a4`). -/
def CoreQ61_DeCreationeAngelorum (M : I_Q60_Q63_DeAngelisState) : Prop :=
  Thesis_I_q61_a1 M ∧
  Thesis_I_q61_a2 M ∧
  Thesis_I_q61_a3 M ∧
  Thesis_I_q61_a4 M

/-- Core Thomistic theses of Question 62: *De perfectione angelorum in esse gratiae et gloriae* (`I.q62.a1`–`I.q62.a9`). -/
def CoreQ62_DePerfectioneAngelorum (M : I_Q60_Q63_DeAngelisState) : Prop :=
  Thesis_I_q62_a1 M ∧
  Thesis_I_q62_a2 M ∧
  Thesis_I_q62_a3 M ∧
  Thesis_I_q62_a4 M ∧
  Thesis_I_q62_a5 M ∧
  Thesis_I_q62_a6 M ∧
  Thesis_I_q62_a7 M ∧
  Thesis_I_q62_a8 M ∧
  Thesis_I_q62_a9 M

/-- Core Thomistic theses of Question 63: *De malitia angelorum quantum ad culpam* (`I.q63.a1`–`I.q63.a9`). -/
def CoreQ63_DeMalitiaAngelorum (M : I_Q60_Q63_DeAngelisState) : Prop :=
  Thesis_I_q63_a1 M ∧
  Thesis_I_q63_a2 M ∧
  Thesis_I_q63_a3 M ∧
  Thesis_I_q63_a4 M ∧
  Thesis_I_q63_a5 M ∧
  Thesis_I_q63_a6 M ∧
  Thesis_I_q63_a7 M ∧
  Thesis_I_q63_a8 M ∧
  Thesis_I_q63_a9 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q60_Q63_DeAngelis`.
Conjoins the active `ImplicitPremises` (`IP-0601`..`IP-0605`), full packet-faithful many-to-many
*Disputatio* structure (including non-bijective `I.q61.a1`, `I.q63.a3`, and `I.q63.a9`), and all
core doctrinal theses of ST I, qq. 60–63, with 13th-century `PhysicalCosmology` kept modularly detached.
-/
def RespondeoBody (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ60_DeDilectioneAngelorum M ∧
  CoreQ61_DeCreationeAngelorum M ∧
  CoreQ62_DePerfectioneAngelorum M ∧
  CoreQ63_DeMalitiaAngelorum M

/-! ## Per-Article Proved Theorems (27 Articles) -/

/--
@provenance st_id="I.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia"]
@english_summary "Because what comes first (nature/essence) is always preserved in what follows (intellect) and every nature has an inclination according to its mode (IP-0601), natural love must exist in the angelic will."
-/
theorem thm_I_q60_a1 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.angelusViator = GradusEntis.substantiaSeparataAngelus ∧
    M.dilectioNaturalisInAngelis ∧
    M.priusSalvaturInPosteriori ∧
    M.naturaPriorIntellectu ∧
    M.inclinatioNaturalisInVoluntate ∧
    M.inclinatioSecundumModumNaturae ∧
    M.ip.ip_0601_natura_prior_et_amor_totius_super_partem ∧
    M.replyResolves .I_q60_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q60_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q60_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ60, _, _, _⟩ := hB
  rcases hQ60.1 with ⟨hGrad, hDil, hPrius, hNat, hIncl, hMod⟩
  have hMap := hDisp.2.1 .I_q60_a1
  exact ⟨hGrad, hDil, hPrius, hNat, hIncl, hMod, hIP.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "UltimusFinis"]
@english_summary "Angels possess both natural love and love of choice, with natural love of the end acting as principle of elective love of means; unlike discursive reasoning, seeking means for an end implies no imperfection in angelic appetite."
-/
theorem thm_I_q60_a2 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.dilectioElectivaInAngelis ∧
    M.dilectioNaturalisPrincipiumElectivae ∧
    M.finisInVoluntateUtPrincipiumInIntellectu ∧
    ¬ M.cognitioDiscursivaInAngelis ∧
    ¬ M.dilectioElectivaImportatImperfectionem ∧
    M.replyResolves .I_q60_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q60_a2 .res2 (.obj .obj2) .refutedPremise := by
  obtain ⟨_, hDisp, hQ60, _, _, _⟩ := hB
  rcases hQ60.2.1 with ⟨hEl, hPrin, hFin, hNoDisc, hNoImp⟩
  have hMap := hDisp.2.1 .I_q60_a2
  exact ⟨hEl, hPrin, hFin, hNoDisc, hNoImp,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Accidens", "Natura"]
@english_summary "Distinguishing love of friendship (willing good to a subsisting good) from love of concupiscence (desiring an accidental good for someone), an angel loves himself both with natural love and with love of choice."
-/
theorem thm_I_q60_a3 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.angelusDiligitSeDilectioneNaturali ∧
    M.angelusDiligitSeDilectioneElectiva ∧
    M.amorAmicitiaeAdBonumSubsistens ∧
    M.amorConcupiscentiaeAdBonumInhaerens ∧
    M.replyResolves .I_q60_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q60_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q60_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ60, _, _, _⟩ := hB
  rcases hQ60.2.2.1 with ⟨hNat, hEl, hAmic, hConc⟩
  have hMap := hDisp.2.1 .I_q60_a3
  exact ⟨hNat, hEl, hAmic, hConc,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Simpliciter", "SecundumQuid"]
@english_summary "One angel loves another with natural love insofar as they are one in specific nature (secundum quid by likeness of species), though not with equal intensity simpliciter as he loves himself who is numerically one."
-/
theorem thm_I_q60_a4 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.angelusDiligitAliumDilectioneNaturali ∧
    M.quilibetDiligitUnumSibiNaturaliter ∧
    M.unitioSecundumSpeciemFundatDilectionem ∧
    ¬ M.aequalitasIntensitatisErgaAliumEtSe ∧
    (¬ M.dilectioAlteriSicutSeipsum.simpliciter M.angelusViator ∧
     M.dilectioAlteriSicutSeipsum.secundumQuid .unitatemSpecieiNaturalis M.angelusViator) ∧
    M.replyResolves .I_q60_a4 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q60_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q60_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ60, _, _, _⟩ := hB
  rcases hQ60.2.2.2.1 with ⟨hAl, hUnum, hSpec, hNoAeq, hNotSimp, hSec⟩
  have hMap := hDisp.2.1 .I_q60_a4
  exact ⟨hAl, hUnum, hSpec, hNoAeq,
    distinguo_simpliciter_secundumQuid M.dilectioAlteriSicutSeipsum M.angelusViator
      .unitatemSpecieiNaturalis hNotSimp hSec,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Simpliciter", "SecundumQuid"]
@english_summary "Because every natural part loves the whole more than itself and every creature in its entire being belongs to God the universal good (IP-0601), an angel naturally loves God more than himself; otherwise charity would destroy rather than perfect nature."
-/
theorem thm_I_q60_a5 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.angelusNaturaliterDiligitDeumPlusQuamSe ∧
    M.parsNaturaliterExponitSeProToto ∧
    M.deusBonumUniversaleCuiusCreaturaEstPars ∧
    ¬ M.caritasDestruitDilectionemNaturalem ∧
    ¬ M.dilectioNaturalisPerversaSineCaritate ∧
    M.ip.ip_0601_natura_prior_et_amor_totius_super_partem ∧
    M.replyResolves .I_q60_a5 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q60_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q60_a5 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q60_a5 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolves .I_q60_a5 .res5 (.obj .obj5) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ60, _, _, _⟩ := hB
  rcases hQ60.2.2.2.2 with ⟨hPlus, hPars, hUniv, hNoDestr, hNoPerv⟩
  have hMap := hDisp.2.1 .I_q60_a5
  exact ⟨hPlus, hPars, hUniv, hNoDestr, hNoPerv, hIP.1,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide),
    (hMap .res5 (.obj .obj5) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Essentia", "Esse", "Ens", "PerSe"]
@english_summary "Angels have an efficient cause of their existence (non-bijective Disputatio: 2 replies for 3 objections, DirectResp resolves OBJ_3): God alone is ActusPurus whose essence is His esse, whereas angels exist by participation (IP-0602) without formal or material cause."
-/
theorem thm_I_q61_a1 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    ¬ M.ontologia.esseIdemCumEssentia M.angelusViator ∧
    M.angelusHabetCausamSuiEsse ∧
    M.angeliADeoCreatiSunt ∧
    M.solusDeusEstSuumEsse ∧
    M.inAngelisDiffertEssentiaEtEsse ∧
    M.angeliEntiaPerParticipationem ∧
    ¬ M.angeliHabentCausamFormalemVelMaterialem ∧
    M.ip.ip_0602_esse_participatum_et_perfectio_universi ∧
    (disputatioOf .I_q61_a1).bijective = false ∧
    M.replyResolves .I_q61_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q61_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.directRespondeoResolves .I_q61_a1 .obj3 := by
  obtain ⟨hIP, hDisp, _, hQ61, _, _⟩ := hB
  rcases hQ61.1 with ⟨hDeus, hAngDiff, hCausa, hCreat, hSol, hDiff, hPart, hNoForm⟩
  have hAP := actusPurus_excludit_compositionem M.ontologia M.deus hDeus
  rcases hDisp.2.2.2.2.2.2.1 with ⟨_, _, _, _, _, _, hNoR3, _, _, hR1, hR2, hDir3⟩
  have _ := hNoR3
  exact ⟨hDeus, hAP.1, hAP.2.1, hAngDiff, hCausa, hCreat, hSol, hDiff, hPart, hNoForm,
    hIP.2.1, rfl, hR1, hR2, hDir3⟩

/--
@provenance st_id="I.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura"]
@english_summary "God alone is from eternity; angels were not produced from eternity, because God produced creatures ex nihilo, that is, after they had not been."
-/
theorem thm_I_q61_a2 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.angelusAbAeterno ∧
    M.solusDeusAbAeterno ∧
    M.creatioExNihiloPostNonEsse ∧
    M.replyResolves .I_q61_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q61_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q61_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ61, _, _⟩ := hB
  rcases hQ61.2.1 with ⟨hNoAet, hSol, hExNih⟩
  have hMap := hDisp.2.1 .I_q61_a2
  exact ⟨hNoAet, hSol, hExNih,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "PerSe"]
@english_summary "Angels and corporeal creatures together constitute one universe, and no part is perfect separated from its whole (IP-0602); hence it is more probable that angels were created simultaneously with the corporeal world."
-/
theorem thm_I_q61_a3 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.angeliCreatiAnteCorporea ∧
    M.angeliSimulCumCorporeaCreati ∧
    M.angeliEtCorporeaUnumUniversumConstituunt ∧
    M.nullaParsPerfectaSeparataAToto ∧
    M.ip.ip_0602_esse_participatum_et_perfectio_universi ∧
    M.replyResolves .I_q61_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q61_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q61_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ61, _, _⟩ := hB
  rcases hQ61.2.2.1 with ⟨hNoAnte, hSimul, hUnum, hPars⟩
  have hMap := hDisp.2.1 .I_q61_a3
  exact ⟨hNoAnte, hSimul, hUnum, hPars, hIP.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Possibile", "Natura"]
@english_summary "Because spiritual creatures bear an order of governance over corporeal nature, it was fitting (conveniens, hence possible) that angels be created in the highest corporeal place without being locally circumscribed by it."
-/
theorem thm_I_q61_a4 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.angeliInSupremoCorporeCreati ∧
    M.ordoModalis.possibile M.angeliInSupremoCorporeCreati ∧
    M.angeliInSupremoCorporeCreati ∧
    M.spiritualesCreaturaeCorporaliPraesident ∧
    ¬ M.angeliLocaliterCircumscriptiInCaelo ∧
    M.replyResolves .I_q61_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q61_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q61_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ61, _, _⟩ := hB
  rcases hQ61.2.2.2 with ⟨hConv, hSup, hPraes, hNoCirc⟩
  have hMap := hDisp.2.1 .I_q61_a4
  exact ⟨hConv, M.ordoModalis.conv_impl_poss _ hConv, hSup, hPraes, hNoCirc,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Angels were created in natural perfection (beatitude secundum quid), but did not possess from the beginning of creation that ultimate supernatural beatitude of seeing God per essentiam (simpliciter), which transcends created nature (IP-0603)."
-/
theorem thm_I_q62_a1 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.duplexPerfectioIntellectualisNaturae ∧
    M.angeliCreatiInBeatitudineNaturali ∧
    ¬ M.angeliCreatiInBeatitudineSupernaturali ∧
    (¬ M.beatitudoInCreatione.simpliciter M.angelusViator ∧
     M.beatitudoInCreatione.secundumQuid .perfectioNaturalis M.angelusViator) ∧
    M.ip.ip_0603_beatitudo_supernaturalis_et_meritum_instans ∧
    M.replyResolves .I_q62_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q62_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.1 with ⟨hDup, hNat, hNoSup, hNotSimp, hSec⟩
  have hMap := hDisp.2.1 .I_q62_a1
  exact ⟨hDup, hNat, hNoSup,
    distinguo_simpliciter_secundumQuid M.beatitudoInCreatione M.angelusViator
      .perfectioNaturalis hNotSimp hSec,
    hIP.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Beatitudo", "Essentia", "Natura"]
@english_summary "Because seeing God in His essence transcends the natural capacity of every created intellect, an angel's will could not be turned toward supernatural beatitude without the supernatural help of grace."
-/
theorem thm_I_q62_a2 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.angelusIndiguitGratiaAdConversionem ∧
    M.visioEssentiaeDivinaeSuperNaturam ∧
    ¬ M.voluntasInclinariPotestSuperNaturamExSe ∧
    M.replyResolves .I_q62_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q62_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.1 with ⟨hInd, hVis, hNoExSe⟩
  have hMap := hDisp.2.1 .I_q62_a2
  exact ⟨hInd, hVis, hNoExSe,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Beatitudo", "Natura"]
@english_summary "As corporeal things were created with seminal principles for their natural effects, so it is more probable that angels were created in sanctifying grace as the seed of glory."
-/
theorem thm_I_q62_a3 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.angeliCreatiInGratiaGratumFaciente ∧
    M.gratiaUtSemenGloriaSicutRationesSeminales ∧
    M.replyResolves .I_q62_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q62_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.2.1 with ⟨hGrat, hSem⟩
  have hMap := hDisp.2.1 .I_q62_a3
  exact ⟨hGrat, hSem,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "UltimusFinis", "Gratia", "Fruitio"]
@english_summary "Perfect beatitude is natural to God alone; for every creature it is an ultimate end exceeding nature, so the angel merited beatitude by an act informed by grace prior to fruition (not simultaneously meriting and enjoying)."
-/
theorem thm_I_q62_a4 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.angelusMeruitBeatitudinem ∧
    M.soliDeoBeatitudoEstNaturalis ∧
    M.beatitudoUltimaMeritoriaPerGratiam ∧
    ¬ M.meritumEtFruitioSimulInEodemActu ∧
    M.replyResolves .I_q62_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q62_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.2.2.1 with ⟨hMer, hSol, hGrat, hNoSim⟩
  have hMap := hDisp.2.1 .I_q62_a4
  exact ⟨hMer, hSol, hGrat, hNoSim,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Gratia", "Natura"]
@english_summary "Because grace perfects nature according to the mode of the nature and angels attain perfection without discursive delay (IP-0603), the angel obtained beatitude immediately after one meritorious act of charity."
-/
theorem thm_I_q62_a5 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.angelusStatimPostUnumActumBeatus ∧
    M.gratiaPerficitNaturamSecundumModumEius ∧
    ¬ M.angelusAcquiritPerfectionemPerDiscursum ∧
    M.ip.ip_0603_beatitudo_supernaturalis_et_meritum_instans ∧
    M.replyResolves .I_q62_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q62_a5 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.2.2.2.1 with ⟨hStat, hPerf, hNoDisc⟩
  have hMap := hDisp.2.1 .I_q62_a5
  exact ⟨hStat, hPerf, hNoDisc, hIP.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Beatitudo", "Natura", "SecundumQuid"]
@english_summary "Because divine wisdom ordains grades of angelic nature to grades of grace and glory and no sensitive passion retards the angelic intellect, angels received grace and glory according to the degree of their natural gifts."
-/
theorem thm_I_q62_a6 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.gratiaEtGloriaSecundumGradumNaturalium ∧
    M.gradusNaturaeOrdinatiAdGradusGloria ∧
    ¬ M.passioSensitivaRetardatAngelum ∧
    M.replyResolves .I_q62_a6 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q62_a6 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.2.2.2.2.1 with ⟨hGrad, hOrd, hNoPass⟩
  have hMap := hDisp.2.1 .I_q62_a6
  exact ⟨hGrad, hOrd, hNoPass,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Beatitudo", "Gratia"]
@english_summary "Because nature stands to beatitude as prior to posterior and grace perfects rather than destroys nature (IP-0604), natural knowledge and natural love remain in beatified angels."
-/
theorem thm_I_q62_a7 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.cognitioEtDilectioNaturalisRemanetInBeatis ∧
    M.naturaSalvaturInBeatitudine ∧
    ¬ M.gloriaDestruitNaturam ∧
    M.ip.ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum ∧
    M.replyResolves .I_q62_a7 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a7 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q62_a7 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.2.2.2.2.2.1 with ⟨hRem, hSalv, hNoDestr⟩
  have hMap := hDisp.2.1 .I_q62_a7
  exact ⟨hRem, hSalv, hNoDestr, hIP.2.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Essentia", "SubstantiaSeparataAngelus"]
@english_summary "Beatified angels cannot sin (IP-0604), because seeing God's essence—which is the very essence of goodness—fixes their will upon God just as any rational will is necessitated toward good in general."
-/
theorem thm_I_q62_a8 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.angelusBeatus = GradusEntis.substantiaSeparataAngelus ∧
    ¬ M.angelusBeatusPotestPeccare ∧
    M.beatiVidentDeumPerEssentiam ∧
    M.essentiaDeiEstIpsaEssentiaBonitatis ∧
    M.necessitasVoluntatisAdBonumInCommuni ∧
    M.ip.ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum ∧
    M.replyResolves .I_q62_a8 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a8 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q62_a8 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.2.2.2.2.2.2.1 with ⟨hGrad, hNoSin, hVid, hEss, hNec⟩
  have hMap := hDisp.2.1 .I_q62_a8
  exact ⟨hGrad, hNoSin, hVid, hEss, hNec, hIP.2.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q62.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Intentio", "UltimusFinis", "SecundumQuid"]
@english_summary "Because every movement intends a determinate end and finite creatures cannot comprehend the infinite God, each blessed angel reaches the determinate degree of essential beatitude fixed by God and cannot advance further, though accidental joy may increase."
-/
theorem thm_I_q62_a9 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.angeliBeatiProficiuntInBeatitudine ∧
    M.intentioMotorisAdFinemDeterminatum ∧
    ¬ M.angelusComprehenditDeumInfinite ∧
    M.gaudiumAccidentaleAugeriPotest ∧
    M.replyResolves .I_q62_a9 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q62_a9 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q62_a9 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ62, _⟩ := hB
  rcases hQ62.2.2.2.2.2.2.2.2 with ⟨hNoProf, hInt, hNoComp, hGaud⟩
  have hMap := hDisp.2.1 .I_q62_a9
  exact ⟨hNoProf, hInt, hNoComp, hGaud,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Virtus", "Gratia"]
@english_summary "Only the divine will is its own rule; every created will can deviate from rectitude merely by not attending to the divine rule without prior error or ignorance (IP-0605). Thus an angel considered in his nature alone can sin, invariant across PhysicalCosmology."
-/
theorem thm_I_q63_a1 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.malumCulpaeInAngeloEssePotest ∧
    M.peccareEstDeclinareARectitudineActus ∧
    M.solaVoluntasDivinaEstSuaRegula ∧
    M.voluntasCreataPotestNonAttendereAdRegulam ∧
    ¬ M.errorVelIgnorantiaPraeceditPrimumPeccatum ∧
    ¬ M.impeccabilitasExConditioneNaturae ∧
    M.ip.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem ∧
    M.replyResolves .I_q63_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q63_a1 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q63_a1 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.1 with ⟨hMal, hDecl, hReg, hNonAtt, hNoErr, hNoImp⟩
  have hMap := hDisp.2.1 .I_q63_a1
  exact ⟨hMal, hDecl, hReg, hNonAtt, hNoErr, hNoImp, hIP.2.2.2.2,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "SecundumQuid"]
@english_summary "In terms of guilt, demons incur all sins by tempting men; in terms of affection, a purely spiritual nature cannot suffer bodily lusts and is capable only of pride (its first sin) and consequent envy."
-/
theorem thm_I_q63_a2 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.solaSuperbiaEtInvidiaSecundumAffectum ∧
    M.primumPeccatumAngeliEstSuperbia ∧
    M.secundumReatumOmniaPeccataInDaemonibus ∧
    ¬ M.voluptatesCorporalesInAngelis ∧
    M.replyResolves .I_q63_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q63_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.1 with ⟨hSupInv, hPrim, hReat, hNoCorp⟩
  have hMap := hDisp.2.1 .I_q63_a2
  exact ⟨hSupInv, hPrim, hReat, hNoCorp,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Beatitudo", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "The devil sinned by desiring to be as God (non-bijective Disputatio: 0 standalone replies, DirectResp resolves OBJ_1, OBJ_2, OBJ_3): not by impossible equality of nature, but by seeking final beatitude from his own natural power rather than divine grace and by desiring dominion over others."
-/
theorem thm_I_q63_a3 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.angelusLapsus = GradusEntis.substantiaSeparataAngelus ∧
    M.diabolusPeccavitAppetendoEsseUtDeus ∧
    ¬ M.appetitusEsseUtDeusPerAequiparantiam ∧
    M.appetitusBeatitudinisExVirtutePropria ∧
    M.appetitusDominiiSuperAlios ∧
    (¬ M.appetitusDeitatis.simpliciter M.angelusLapsus ∧
     M.appetitusDeitatis.secundumQuid .perSimilitudinemInordinatam M.angelusLapsus) ∧
    (disputatioOf .I_q63_a3).bijective = false ∧
    (¬ M.hasReply .I_q63_a3 .res1 ∧ ¬ M.hasReply .I_q63_a3 .res2 ∧ ¬ M.hasReply .I_q63_a3 .res3) ∧
    M.directRespondeoResolves .I_q63_a3 .obj1 ∧
    M.directRespondeoResolves .I_q63_a3 .obj2 ∧
    M.directRespondeoResolves .I_q63_a3 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.2.1 with ⟨hGrad, hApp, hNoAeq, hProp, hDom, hNotSimp, hSec⟩
  rcases hDisp.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, hNoR1, hNoR2, hNoR3, _, _, hD1, hD2, hD3⟩
  exact ⟨hGrad, hApp, hNoAeq, hProp, hDom,
    distinguo_simpliciter_secundumQuid M.appetitusDeitatis M.angelusLapsus
      .perSimilitudinemInordinatam hNotSimp hSec,
    rfl, ⟨hNoR1, hNoR2, hNoR3⟩, hD1, hD2, hD3⟩

/--
@provenance st_id="I.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Every being naturally tends toward good, and every intellectual nature is ordered to universal good (with which no evil can be connected); hence no demons are naturally wicked, but became evil through their own free will."
-/
theorem thm_I_q63_a4 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.aliquiDaemonesNaturaliterMali ∧
    M.omneEnsNaturaliterTenditInBonum ∧
    M.naturaIntellectualisTenditInBonumUniversale ∧
    M.daemonesMaliPerPropriamVoluntatem ∧
    M.replyResolves .I_q63_a4 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q63_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q63_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.2.2.1 with ⟨hNoNat, hEns, hInt, hVol⟩
  have hMap := hDisp.2.1 .I_q63_a4
  exact ⟨hNoNat, hEns, hInt, hVol,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Motus", "Possibile"]
@english_summary "Although both creation and angelic free choice are instantaneous, any operation in the very first instant of existence proceeds from the Creator giving the nature; since God cannot cause sin, the devil could not be wicked in the first instant."
-/
theorem thm_I_q63_a5 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.diabolusMalusInPrimoInstantiCreationis ∧
    M.motusLiberiArbitriiAngeliInstantaneus ∧
    M.operatioInPrimoInstantiACausaNaturamDante ∧
    M.replyResolves .I_q63_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q63_a5 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q63_a5 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.2.2.2.1 with ⟨hNoPrim, hInst, hCaus⟩
  have hMap := hDisp.2.1 .I_q63_a5
  exact ⟨hNoPrim, hInst, hCaus,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Beatitudo"]
@english_summary "Because angels were created in grace and attain beatitude immediately after a single meritorious act (IP-0605), the devil must have sinned immediately after the first instant of creation with no interval intervening."
-/
theorem thm_I_q63_a6 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.moraInterCreationemEtLapsum ∧
    M.diabolusPeccavitStatimPostPrimumInstans ∧
    ¬ M.actusMeritoriusInPrimoInstanti ∧
    M.ip.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem ∧
    M.replyResolves .I_q63_a6 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q63_a6 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q63_a6 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.2.2.2.2.1 with ⟨hNoMora, hStatim, hNoMer⟩
  have hMap := hDisp.2.1 .I_q63_a6
  exact ⟨hNoMora, hStatim, hNoMer, hIP.2.2.2.2,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "Natura"]
@english_summary "Because angelic sin sprang not from natural proneness but from free choice alone and the motive of pride is excellence, it is more probable that the highest among the fallen angels was simpliciter the highest of all."
-/
theorem thm_I_q63_a7 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.supremusInterCadentesSimpliciterSummus ∧
    M.motivumSuperbiaeEstExcellentia ∧
    ¬ M.peccatumAngeliExPronitateNaturae ∧
    M.replyResolves .I_q63_a7 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a7 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q63_a7 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.2.2.2.2.2.1 with ⟨hSup, hMot, hNoPron⟩
  have hMap := hDisp.2.1 .I_q63_a7
  exact ⟨hSup, hMot, hNoPron,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "Natura"]
@english_summary "The first angel's sin was a cause of the others sinning not by compulsion, but by inducing them through a kind of exhortation; by divine justice, those who consented in guilt are subjected to him in punishment."
-/
theorem thm_I_q63_a8 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.peccatumPrimiAngeliCausaAliisInducens ∧
    ¬ M.peccatumPrimiAngeliCausaCogens ∧
    M.consentientesInCulpaSubdunturInPoena ∧
    M.replyResolves .I_q63_a8 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a8 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q63_a8 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.2.2.2.2.2.2.1 with ⟨hInd, hNoCog, hSub⟩
  have hMap := hDisp.2.1 .I_q63_a8
  exact ⟨hInd, hNoCog, hSub,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q63.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "SecundumQuid"]
@english_summary "More angels stood firm than sinned (non-bijective Disputatio: RES_1 -> OBJ_1, RES_2 -> OBJ_3, DirectResp resolves OBJ_2), because sin is contrary to natural inclination and what occurs against nature happens less frequently."
-/
theorem thm_I_q63_a9 (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.pluresAngeliPermanseruntQuamPeccaverunt ∧
    ¬ M.totCecideruntQuotRemanserunt ∧
    M.peccatumContraInclinationemNaturalemRarius ∧
    (disputatioOf .I_q63_a9).bijective = false ∧
    ¬ M.hasReply .I_q63_a9 .res3 ∧
    M.replyResolves .I_q63_a9 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a9 .res2 (.obj .obj3) .refutedPremise ∧
    M.directRespondeoResolves .I_q63_a9 .obj2 := by
  obtain ⟨_, hDisp, _, _, _, hQ63⟩ := hB
  rcases hQ63.2.2.2.2.2.2.2.2 with ⟨hPlures, hNoTot, hRar⟩
  rcases hDisp.2.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, hNoR3, _, _, hR1, hR2, hDir2⟩
  exact ⟨hPlures, hNoTot, hRar, rfl, hNoR3, hR1, hR2, hDir2⟩

/-! ## Non-Bijective *Disputatio* Landmarks & Universal Coverage -/

/--
@provenance st_id="I.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Essentia", "Esse"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q61.a1: 3 objections and 2 standalone replies (RES_1 -> OBJ_1, RES_2 -> OBJ_2), while Respondeo and RES_2 jointly resolve OBJ_3."
-/
theorem landmark_disputatio_I_q61_a1_non_bijective
    (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    (disputatioOf .I_q61_a1).bijective = false ∧
    (disputatioOf .I_q61_a1).objectionCount = 3 ∧
    (disputatioOf .I_q61_a1).replyCount = 2 ∧
    (disputatioOf .I_q61_a1).directRespObjs = [.obj3] ∧
    M.hasObjection .I_q61_a1 .obj1 ∧
    M.hasObjection .I_q61_a1 .obj2 ∧
    M.hasObjection .I_q61_a1 .obj3 ∧
    M.hasSedContra .I_q61_a1 .sc1 ∧
    ¬ M.hasReply .I_q61_a1 .res3 ∧
    M.replyResolves .I_q61_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q61_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.directRespondeoResolves .I_q61_a1 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.1 with ⟨hO1, hO2, hO3, hSC, _, _, hNoR3, _, _, hR1, hR2, hDir3⟩
  exact ⟨rfl, rfl, rfl, rfl, hO1, hO2, hO3, hSC, hNoR3, hR1, hR2, hDir3⟩

/--
@provenance st_id="I.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Gratia", "SubstantiaSeparataAngelus"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q63.a3: 3 objections and 0 standalone replies, with Respondeo directly resolving OBJ_1, OBJ_2, and OBJ_3."
-/
theorem landmark_disputatio_I_q63_a3_non_bijective
    (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    (disputatioOf .I_q63_a3).bijective = false ∧
    (disputatioOf .I_q63_a3).objectionCount = 3 ∧
    (disputatioOf .I_q63_a3).replyCount = 0 ∧
    (disputatioOf .I_q63_a3).directRespObjs = [.obj1, .obj2, .obj3] ∧
    M.hasObjection .I_q63_a3 .obj1 ∧
    M.hasObjection .I_q63_a3 .obj2 ∧
    M.hasObjection .I_q63_a3 .obj3 ∧
    ¬ M.hasReply .I_q63_a3 .res1 ∧
    M.directRespondeoResolves .I_q63_a3 .obj1 ∧
    M.directRespondeoResolves .I_q63_a3 .obj2 ∧
    M.directRespondeoResolves .I_q63_a3 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.2.1 with ⟨hO1, hO2, hO3, _, hNoR1, _, _, _, _, hD1, hD2, hD3⟩
  exact ⟨rfl, rfl, rfl, rfl, hO1, hO2, hO3, hNoR1, hD1, hD2, hD3⟩

/--
@provenance st_id="I.q63.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "SecundumQuid"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q63.a9: 3 objections and 2 replies (RES_1 -> OBJ_1, RES_2 -> OBJ_3) with direct Respondeo resolution of OBJ_2."
-/
theorem landmark_disputatio_I_q63_a9_non_bijective
    (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    (disputatioOf .I_q63_a9).bijective = false ∧
    (disputatioOf .I_q63_a9).objectionCount = 3 ∧
    (disputatioOf .I_q63_a9).replyCount = 2 ∧
    (disputatioOf .I_q63_a9).directRespObjs = [.obj2] ∧
    ¬ M.hasReply .I_q63_a9 .res3 ∧
    M.replyResolves .I_q63_a9 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q63_a9 .res2 (.obj .obj3) .refutedPremise ∧
    M.directRespondeoResolves .I_q63_a9 .obj2 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, hNoR3, _, _, hR1, hR2, hDir2⟩
  exact ⟨rfl, rfl, rfl, rfl, hNoR3, hR1, hR2, hDir2⟩

/-- Universal *Disputatio* coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-! ## Non-Vacuity, Implicit-Premise Coupling, Physics Invariance, & Consistency -/

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0601`..`IP-0605`). -/
theorem respondeoBody_requires_implicitPremises (M : I_Q60_Q63_DeAngelisState) (hB : RespondeoBody M) :
    M.ip.ip_0601_natura_prior_et_amor_totius_super_partem ∧
    M.ip.ip_0602_esse_participatum_et_perfectio_universi ∧
    M.ip.ip_0603_beatitudo_supernaturalis_et_meritum_instans ∧
    M.ip.ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum ∧
    M.ip.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q60_Q63_DeAngelisState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h601 : M.ip.ip_0601_natura_prior_et_amor_totius_super_partem := hB.1.1
  rw [hSusp] at h601
  exact h601

/-- Minimal four-entity domain separating God (`actusPurusDeus`), a wayfaring angel, a beatified angel, and a fallen angel. -/
private inductive AngelicDomain where
  | deusW
  | angelusViatorW
  | angelusBeatusW
  | angelusLapsusW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q60_Q63_DeAngelisState, RespondeoBody M := by
  let ont : OntologiaPrima AngelicDomain := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | .angelusViatorW => .substantiaSeparataAngelus
      | .angelusBeatusW => .substantiaSeparataAngelus
      | .angelusLapsusW => .substantiaSeparataAngelus
    esseIdemCumEssentia := fun
      | .deusW => True
      | _ => False
    habetPotentiamPass := fun
      | .deusW => False
      | _ => True
    materiaPrima := fun _ => False
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      cases x with
      | deusW => exact ⟨trivial, id, id⟩
      | angelusViatorW => cases hx
      | angelusBeatusW => cases hx
      | angelusLapsusW => cases hx
    accidens_aptitudo := by
      intro x hx
      cases x <;> rcases hx with h | h <;> cases h
    inhaerens_actualis := by
      intro x hx
      cases x <;> cases hx
    species_sine_subiecto := by
      intro x hx
      cases x <;> cases hx
  }
  let ordM : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let M : I_Q60_Q63_DeAngelisState := {
    ip := defaultIP
    U := AngelicDomain
    ontologia := ont
    ordoModalis := ordM
    deus := .deusW
    angelusViator := .angelusViatorW
    angelusBeatus := .angelusBeatusW
    angelusLapsus := .angelusLapsusW
    dilectioAlteriSicutSeipsum :=
      ⟨fun _ => False, fun r x => x = .angelusViatorW ∧ r = .unitatemSpecieiNaturalis⟩
    beatitudoInCreatione :=
      ⟨fun _ => False, fun r x => x = .angelusViatorW ∧ r = .perfectioNaturalis⟩
    appetitusDeitatis :=
      ⟨fun _ => False, fun r x => x = .angelusLapsusW ∧ r = .perSimilitudinemInordinatam⟩
    hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
    hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
    hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
    replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    dilectioNaturalisInAngelis := True
    priusSalvaturInPosteriori := True
    naturaPriorIntellectu := True
    inclinatioNaturalisInVoluntate := True
    inclinatioSecundumModumNaturae := True
    dilectioElectivaInAngelis := True
    dilectioNaturalisPrincipiumElectivae := True
    finisInVoluntateUtPrincipiumInIntellectu := True
    cognitioDiscursivaInAngelis := False
    dilectioElectivaImportatImperfectionem := False
    angelusDiligitSeDilectioneNaturali := True
    angelusDiligitSeDilectioneElectiva := True
    amorAmicitiaeAdBonumSubsistens := True
    amorConcupiscentiaeAdBonumInhaerens := True
    angelusDiligitAliumDilectioneNaturali := True
    quilibetDiligitUnumSibiNaturaliter := True
    unitioSecundumSpeciemFundatDilectionem := True
    aequalitasIntensitatisErgaAliumEtSe := False
    angelusNaturaliterDiligitDeumPlusQuamSe := True
    parsNaturaliterExponitSeProToto := True
    deusBonumUniversaleCuiusCreaturaEstPars := True
    caritasDestruitDilectionemNaturalem := False
    dilectioNaturalisPerversaSineCaritate := False
    angelusHabetCausamSuiEsse := True
    angeliADeoCreatiSunt := True
    solusDeusEstSuumEsse := True
    inAngelisDiffertEssentiaEtEsse := True
    angeliEntiaPerParticipationem := True
    angeliHabentCausamFormalemVelMaterialem := False
    angelusAbAeterno := False
    solusDeusAbAeterno := True
    creatioExNihiloPostNonEsse := True
    angeliCreatiAnteCorporea := False
    angeliSimulCumCorporeaCreati := True
    angeliEtCorporeaUnumUniversumConstituunt := True
    nullaParsPerfectaSeparataAToto := True
    angeliInSupremoCorporeCreati := True
    spiritualesCreaturaeCorporaliPraesident := True
    angeliLocaliterCircumscriptiInCaelo := False
    duplexPerfectioIntellectualisNaturae := True
    angeliCreatiInBeatitudineNaturali := True
    angeliCreatiInBeatitudineSupernaturali := False
    angelusIndiguitGratiaAdConversionem := True
    visioEssentiaeDivinaeSuperNaturam := True
    voluntasInclinariPotestSuperNaturamExSe := False
    angeliCreatiInGratiaGratumFaciente := True
    gratiaUtSemenGloriaSicutRationesSeminales := True
    angelusMeruitBeatitudinem := True
    soliDeoBeatitudoEstNaturalis := True
    beatitudoUltimaMeritoriaPerGratiam := True
    meritumEtFruitioSimulInEodemActu := False
    angelusStatimPostUnumActumBeatus := True
    gratiaPerficitNaturamSecundumModumEius := True
    angelusAcquiritPerfectionemPerDiscursum := False
    gratiaEtGloriaSecundumGradumNaturalium := True
    gradusNaturaeOrdinatiAdGradusGloria := True
    passioSensitivaRetardatAngelum := False
    cognitioEtDilectioNaturalisRemanetInBeatis := True
    naturaSalvaturInBeatitudine := True
    gloriaDestruitNaturam := False
    angelusBeatusPotestPeccare := False
    beatiVidentDeumPerEssentiam := True
    essentiaDeiEstIpsaEssentiaBonitatis := True
    necessitasVoluntatisAdBonumInCommuni := True
    angeliBeatiProficiuntInBeatitudine := False
    intentioMotorisAdFinemDeterminatum := True
    angelusComprehenditDeumInfinite := False
    gaudiumAccidentaleAugeriPotest := True
    malumCulpaeInAngeloEssePotest := True
    peccareEstDeclinareARectitudineActus := True
    solaVoluntasDivinaEstSuaRegula := True
    voluntasCreataPotestNonAttendereAdRegulam := True
    errorVelIgnorantiaPraeceditPrimumPeccatum := False
    impeccabilitasExConditioneNaturae := False
    solaSuperbiaEtInvidiaSecundumAffectum := True
    primumPeccatumAngeliEstSuperbia := True
    secundumReatumOmniaPeccataInDaemonibus := True
    voluptatesCorporalesInAngelis := False
    diabolusPeccavitAppetendoEsseUtDeus := True
    appetitusEsseUtDeusPerAequiparantiam := False
    appetitusBeatitudinisExVirtutePropria := True
    appetitusDominiiSuperAlios := True
    aliquiDaemonesNaturaliterMali := False
    omneEnsNaturaliterTenditInBonum := True
    naturaIntellectualisTenditInBonumUniversale := True
    daemonesMaliPerPropriamVoluntatem := True
    diabolusMalusInPrimoInstantiCreationis := False
    motusLiberiArbitriiAngeliInstantaneus := True
    operatioInPrimoInstantiACausaNaturamDante := True
    moraInterCreationemEtLapsum := False
    diabolusPeccavitStatimPostPrimumInstans := True
    actusMeritoriusInPrimoInstanti := False
    supremusInterCadentesSimpliciterSummus := True
    motivumSuperbiaeEstExcellentia := True
    peccatumAngeliExPronitateNaturae := False
    peccatumPrimiAngeliCausaAliisInducens := True
    peccatumPrimiAngeliCausaCogens := False
    consentientesInCulpaSubdunturInPoena := True
    pluresAngeliPermanseruntQuamPeccaverunt := True
    totCecideruntQuotRemanserunt := False
    peccatumContraInclinationemNaturalemRarius := True
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf, ObjectionTag.toNat] at hO <;>
        first
        | exact Or.inr (by decide)
        | exact Or.inl ⟨.res1, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res5, .refutedPremise, by decide, by decide⟩
    · intro _ _ _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide⟩
  · -- CoreQ60_DeDilectioneAngelorum
    exact ⟨⟨rfl, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id, id⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, trivial, id, id⟩⟩
  · -- CoreQ61_DeCreationeAngelorum
    exact ⟨⟨rfl, (fun h => by cases h), trivial, trivial, trivial, trivial, trivial, id⟩,
      ⟨id, trivial, trivial⟩,
      ⟨id, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩⟩
  · -- CoreQ62_DePerfectioneAngelorum
    exact ⟨⟨trivial, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨rfl, id, trivial, trivial, trivial⟩,
      ⟨id, trivial, id, trivial⟩⟩
  · -- CoreQ63_DeMalitiaAngelorum
    exact ⟨⟨trivial, trivial, trivial, trivial, id, id⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨rfl, trivial, id, trivial, trivial, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨id, trivial, trivial, trivial⟩,
      ⟨id, trivial, trivial⟩,
      ⟨id, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, id, trivial⟩,
      ⟨trivial, id, trivial⟩⟩

/-- Metaphysical independence: `RespondeoBody` (and flagged `thm_I_q63_a1`) remain satisfiable even when `IP-PHYS-0601` fails under `ModernDetachedCosmology`. -/
theorem respondeoBody_independent_of_phys_cosmology :
    (∃ M : I_Q60_Q63_DeAngelisState, RespondeoBody M ∧
      (M.malumCulpaeInAngeloEssePotest ∧ M.peccareEstDeclinareARectitudineActus)) ∧
    ¬ @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis.ip_phys_0601_corpora_caelestia_et_empyreum
      ModernDetachedCosmology detachedPhysIP := by
  rcases respondeoBody_consistent with ⟨M, hB⟩
  exact ⟨⟨M, hB, (thm_I_q63_a1 M hB).1, (thm_I_q63_a1 M hB).2.1⟩,
    core_ip_independent_of_phys_cosmology.2⟩

end FormalSumma.Adjudicated.I_Q60_Q63_DeAngelis
