import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q89_Q92_DeHomine

/-!
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Esse", "Essentia", "Natura", "Substantia", "Accidens", "Ens", "ActusPurus", "Habitus", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "Conveniens", "Sacramentum", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 89-92 (I_Q89_Q92_DeHomine, 20 articles): Knowledge of the Separated Soul (q. 89), Production of the Human Soul (q. 90), Production of the First Man's Body (q. 91), and Production of Woman (q. 92). Imports Kernel interfaces and ImplicitPremisesI_Q89_Q92_DeHomine (IP-0891..IP-0895), explicitly represents all six non-bijective Disputatio articles (I.q89.a1, I.q89.a3, I.q89.a4, I.q90.a3, I.q91.a4, I.q92.a3), and maintains strict invariance from PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_Q89_Q92_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q89_Q92_DeHomine

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 20 articles in cluster `I_Q89_Q92_DeHomine`. -/
inductive ArticulusCluster where
  | I_q89_a1 | I_q89_a2 | I_q89_a3 | I_q89_a4 | I_q89_a5 | I_q89_a6 | I_q89_a7 | I_q89_a8
  | I_q90_a1 | I_q90_a2 | I_q90_a3 | I_q90_a4
  | I_q91_a1 | I_q91_a2 | I_q91_a3 | I_q91_a4
  | I_q92_a1 | I_q92_a2 | I_q92_a3 | I_q92_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q89_a1 => ⟨"I.q89.a1"⟩
  | .I_q89_a2 => ⟨"I.q89.a2"⟩
  | .I_q89_a3 => ⟨"I.q89.a3"⟩
  | .I_q89_a4 => ⟨"I.q89.a4"⟩
  | .I_q89_a5 => ⟨"I.q89.a5"⟩
  | .I_q89_a6 => ⟨"I.q89.a6"⟩
  | .I_q89_a7 => ⟨"I.q89.a7"⟩
  | .I_q89_a8 => ⟨"I.q89.a8"⟩
  | .I_q90_a1 => ⟨"I.q90.a1"⟩
  | .I_q90_a2 => ⟨"I.q90.a2"⟩
  | .I_q90_a3 => ⟨"I.q90.a3"⟩
  | .I_q90_a4 => ⟨"I.q90.a4"⟩
  | .I_q91_a1 => ⟨"I.q91.a1"⟩
  | .I_q91_a2 => ⟨"I.q91.a2"⟩
  | .I_q91_a3 => ⟨"I.q91.a3"⟩
  | .I_q91_a4 => ⟨"I.q91.a4"⟩
  | .I_q92_a1 => ⟨"I.q92.a1"⟩
  | .I_q92_a2 => ⟨"I.q92.a2"⟩
  | .I_q92_a3 => ⟨"I.q92.a3"⟩
  | .I_q92_a4 => ⟨"I.q92.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (5 in `I.q91.a4`). -/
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

/-- Reply tags (`Ad primum` .. `Ad quartum`) up to the maximum reply count in this cluster (4). -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `ReplyTag`. -/
def ReplyTag.toNat : ReplyTag → Nat
  | .res1 => 1
  | .res2 => 2
  | .res3 => 3
  | .res4 => 4

/-- Sed contra tags up to the maximum Sed Contra count in this cluster (2 in `I.q89.a3`). -/
inductive SedContraTag where
  | sc1 | sc2
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `SedContraTag`. -/
def SedContraTag.toNat : SedContraTag → Nat
  | .sc1 => 1
  | .sc2 => 2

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

/-- Qualification respects (`secundumQuid`) for separated soul intellection without phantasms (`I.q89.a1`). -/
inductive RespectusCognoscendiAnimae where
  | inStatuSeparationis
  | secundumNaturamConiunctam
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for separated soul knowledge of all natural things (`I.q89.a3`). -/
inductive RespectusCognitionisNaturalis where
  | cognitioConfusaInCommuni
  | cognitioPropriaEtDeterminata
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for knowledge of earthly affairs (`I.q89.a8`). -/
inductive RespectusStatusAnimarum where
  | secundumCognitionemNaturalem
  | secundumGloriamEtRevelationem
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for the teleological disposition of the human body (`I.q91.a3`). -/
inductive RespectusDispositionisCorporis where
  | secundumOrdinemAdAnimamRationalem
  | impassibilitasSimpliciter
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for woman's production relative to particular vs. universal nature (`I.q92.a1 ad 1`). -/
inductive RespectusNaturaeMulieris where
  | secundumNaturamParticularem
  | secundumNaturamUniversalem
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for economic/civil vs. servile subjection (`I.q92.a1 ad 2`). -/
inductive RespectusSubiectionis where
  | oeconomicaVelCivilisAdBonum
  | servilisAdUtilitatemPraesidentis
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

/-- Exact packet-grounded *Disputatio* signature for each of the 20 articles in `I_Q89_Q92_DeHomine`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q89_a1 => ⟨.I_q89_a1, 3, 1, 2, false, [.obj2],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj3, .refutedPremise)]⟩
  | .I_q89_a2 => ⟨.I_q89_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q89_a3 => ⟨.I_q89_a3, 2, 2, 4, false, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .sc .sc1, .qualifiedSedContra), (.res4, .sc .sc2, .qualifiedSedContra)]⟩
  | .I_q89_a4 => ⟨.I_q89_a4, 3, 1, 3, false, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj1, .refutedPremise), (.res3, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q89_a5 => ⟨.I_q89_a5, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q89_a6 => ⟨.I_q89_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q89_a7 => ⟨.I_q89_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q89_a8 => ⟨.I_q89_a8, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q90_a1 => ⟨.I_q90_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q90_a2 => ⟨.I_q90_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q90_a3 => ⟨.I_q90_a3, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q90_a4 => ⟨.I_q90_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q91_a1 => ⟨.I_q91_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q91_a2 => ⟨.I_q91_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q91_a3 => ⟨.I_q91_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q91_a4 => ⟨.I_q91_a4, 5, 1, 4, false, [.obj1],
      [(.res1, .obj .obj2, .refutedPremise), (.res2, .obj .obj3, .refutedPremise),
       (.res3, .obj .obj4, .refutedPremise), (.res4, .obj .obj5, .distinguishedSecundumQuid)]⟩
  | .I_q92_a1 => ⟨.I_q92_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q92_a2 => ⟨.I_q92_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q92_a3 => ⟨.I_q92_a3, 3, 1, 2, false, [.obj3],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q92_a4 => ⟨.I_q92_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q89_Q92_DeHomineState`) -/

/--
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Esse", "Essentia", "Natura", "Substantia", "Accidens", "Ens", "ActusPurus", "Habitus", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "Conveniens", "Sacramentum"]
@english_summary "Open canonical state record for ST I, qq. 89-92 (20 articles). Substantive doctrinal assertions are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_Q89_Q92_DeHomineState where
  -- Explicit isolated bridge assumptions (`IP-0891`..`IP-0895`)
  ip                                                   : ImplicitPremisesI_Q89_Q92_DeHomine
  -- Core Kernel backbones
  U                                                    : Type
  ontologia                                            : OntologiaPrima U
  ordoModalis                                          : OrdoModalis
  distinctioActus                                      : DistinctioReEtRatione Ratio
  mediumAnimaeSeparatae                                : CognitioMedium U Ratio
  deus                                                 : U
  animaConiuncta                                       : U
  animaSeparata                                        : U
  animaBeata                                           : U
  homoPrimus                                           : U
  mulierPrima                                          : U
  intelligereSinePhantasmatibus                        : QualifiedPred U RespectusCognoscendiAnimae
  cognitioNaturaliumAnimaeSeparatae                    : QualifiedPred U RespectusCognitionisNaturalis
  cognitioActuumVivorum                                : QualifiedPred U RespectusStatusAnimarum
  dispositioCorporisHumani                             : QualifiedPred U RespectusDispositionisCorporis
  productioMulierisOccasionata                         : QualifiedPred U RespectusNaturaeMulieris
  subiectioMulieris                                    : QualifiedPred U RespectusSubiectionis
  -- Many-to-many *Disputatio* interface
  hasObjection                                         : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                         : ArticulusCluster → SedContraTag → Prop
  hasReply                                             : ArticulusCluster → ReplyTag → Prop
  replyResolves                                        : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                              : ArticulusCluster → ObjectionTag → Prop
  -- Question 89: De cognitione animae separatae (aa. 1-8)
  animaSeparataPotestIntelligere                       : Prop
  modusOperandiSequiturModumEssendi                    : Prop
  naturaAnimaeInvariataInSeparatione                   : Prop
  unioCorporisPerSeNonPerAccidens                      : Prop
  intelligerePerPhantasmataNaturale                    : Prop
  intelligerePerSpeciesParticipatasExLumineDivino      : Prop
  animaSeparataNihilOmninoIntelligit                   : Prop
  unioCorporisPropterMeliusAnimae                      : Prop
  animaSeparataIntelligitSeipsamPerSeipsam             : Prop
  animaSeparataPerfecteCognoscitAliasAnimasSeparatas   : Prop
  animaSeparataImperfecteCognoscitAngelosNaturaliter   : Prop
  animaSeparataPerfecteCognoscitAngelosNaturaliter     : Prop
  modusSubstantiaeAnimaeInfraAngelum                   : Prop
  ultimaFelicitasInSolaCognitioneAngelorum            : Prop
  animaSeparataCognoscitOmniaNaturaliaInCommuni        : Prop
  animaSeparataCognoscitOmniaNaturaliaProprie          : Prop
  angeliCognoscuntOmniaNaturaliaPerfectePerSpecies     : Prop
  studiumHicAcquisitumFrustraEst                       : Prop
  animaSeparataCognoscitAliquaSingularia               : Prop
  animaSeparataCognoscitOmniaSingulariaPraesentia      : Prop
  cognitioSingulariumDeterminaturPerHabitudinem        : Prop
  receptumInAliquoSecundumModumRecipientis             : Prop
  intellectusDirectePerAbstractionemCognoscitSingularia : Prop
  habitusScientiaeRemanetInIntellectuPossibili         : Prop
  habitusScientiaeFormaliterInIntellectuMaterialiterInSensu : Prop
  habitusSensitivusRemanetInAnimaSeparata              : Prop
  intellectusPossibilisLocusSpecierumIncorruptibilis   : Prop
  speciesIntelligibilesCorruptibilesPerContrarium      : Prop
  actusScientiaeAcquisitaeRemanetSecundumSpeciem       : Prop
  actusScientiaeAcquisitaeRemanetSecundumEundemModum  : Prop
  speciesActusExObiectoEtModusExVirtuteAgentis         : Prop
  animaSeparataUtiPotestHabituScientiaeAcquisitae      : Prop
  distantiaLocalisImpeditCognitionemAnimaeSeparatae    : Prop
  lumenDivinumAequaliterSeHabetAdPropinquumEtDistans   : Prop
  cognitioAnimaeSeparataeFitPerAbstractionemASensibilibus : Prop
  distantiaTemporisFuturaNonSuntEntiaInActu            : Prop
  animaeSeparataeNaturaliterCognoscuntQuaeHicAguntur   : Prop
  animaeMortuorumSegregataeAConversationeViventium     : Prop
  animaeBeatorumVidentesDeumProbabiliusCognoscuntHicActa : Prop
  curaDeViventibusExigitCognitionemPraesentium         : Prop
  -- Question 90: De productione hominis quantum ad animam (aa. 1-4)
  animaHumanaFactaEstNonDeSubstantiaDei                : Prop
  animaEstDeSubstantiaDei                              : Prop
  animaQuandoqueInPotentiaEtDiversasPotentiasHabet     : Prop
  solusDeusActusPurusSinePotentiaEtDiversitate         : Prop
  animaEstEnsPerParticipationemNonSuumEsse             : Prop
  animaRationalisProduciturPerCreationem               : Prop
  animaEduciturDePotentiaMateriae                      : Prop
  animaEstFormaSubsistensCuiProprieCompetitEsse        : Prop
  accidensEtFormaNonSubsistensProprieFiuntPerSe        : Prop
  animaFactaExMateriaCorporaliVelSpirituali            : Prop
  animaRationalisProduciturImmediateADeo               : Prop
  animaProduciturMediantibusAngelis                    : Prop
  solusDeusPotestCreareSinePraesupposito               : Prop
  agensSecundumAgitTransmutandoPraesuppositum          : Prop
  animaHumanaCreataSimulCumCorpore                     : Prop
  animaHumanaProductaAnteCorpus                        : Prop
  animaParsHumanaeNaturaeFormaCorporis                 : Prop
  animaHabetPerfectionemNaturalemSineCorpore           : Prop
  deusInstituitResInPerfectoStatuNaturae               : Prop
  -- Question 91: De productione corporis primi hominis (aa. 1-4)
  corpusPrimiHominisFormatumExLimoTerrae               : Prop
  corpusPrimiHominisFormatumExNihilo                   : Prop
  corpusHumanumExQuintaEssentiaMaterialiter            : Prop
  homoMinorMundusMediumInterSpiritualiaEtCorporalia    : Prop
  tactusFundamentumAliorumSensuumExigitAequalemComplexionem : Prop
  primaFormatioCorporisHumaniImmediateADeo             : Prop
  primaFormatioCorporisHumaniPerVirtutemCreatam        : Prop
  formaMaterialisPerSeFitSineComposito                 : Prop
  agensDebetEsseSimileEffectui                         : Prop
  angeliPossuntFormareCorpusSineSeminibus               : Prop
  solusDeusProducitMateriamEtFormamSinePraecedentiForma : Prop
  corpusHumanumOptimeDispositumProFineSuo              : Prop
  corpusHumanumOptimeDispositumSimpliciterAbsqueDefectu : Prop
  finisProximusCorporisAnimaRationalisEtOperationesEius : Prop
  staturaRectaEtManusOrganumOrganorumConveniuntRationi : Prop
  productioCorporisConvenienterInScripturaDescribitur  : Prop
  specialisModusLoquendiPropterDignitatemImaginisDei   : Prop
  faciamusHominemDictumAdAngelos                       : Prop
  spiraculumVitaeEstAnimaFormaCorporis                 : Prop
  corpusPrimiHominisPriusTemporeSineAnimaFormatum      : Prop
  -- Question 92: De productione mulieris (aa. 1-4)
  mulierDebuitProduciInPrimaRerumProductione           : Prop
  mulierFactaInAdiutoriumGenerationis                  : Prop
  distinctioSexuumInHominePropterNobiliusOpusIntelligendi : Prop
  mulierOccasionataSecundumNaturamUniversalem          : Prop
  subiectioServilisAntePeccatum                        : Prop
  mulierConveniensFieriDeViro                          : Prop
  primusHomoPrincipiumTotiusSpecieiAdSimilitudinemDei  : Prop
  commansioPerTotamVitamEtVitaDomestica                : Prop
  significatioSacramentalisEcclesiaeExChristo          : Prop
  evaFuitFiliaAdaePerGenerationemNaturalem             : Prop
  mulierConvenienterFormataDeCostaViri                 : Prop
  significatioSocialisConiunctionisNecDominatioNecDespectio : Prop
  sacramentumFluxusSanguinisEtAquaeExLatereChristi     : Prop
  multiplicatioMateriaeAbsqueRarefactioneVelAdditione  : Prop
  dolorInSeparationeCostaeAntePeccatum                : Prop
  mulierFormataImmediateADeo                           : Prop
  mulierFormataPerAngelosVelNaturalemGenerationem      : Prop
  generatioNaturalisHominisExDeterminatoSemine         : Prop
  solusDeusAuctorNaturaeOperaturPraeterNaturam         : Prop
  corpusMulierisPraeextititInRationibusCausalibusPassive : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0891`..`IP-0895`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.ip.ip_0891_modus_essendi_et_cognitio_animae_separatae ∧
  M.ip.ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus ∧
  M.ip.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis ∧
  M.ip.ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis ∧
  M.ip.ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum

/--
Many-to-many *Disputatio* well-formedness matching the packet across all 20 articles,
explicitly capturing all six non-bijective *Disputatio* articles:
- `I.q89.a1` (3 OBJ, 1 SC, 2 RES, `DirectResp:OBJ_2`)
- `I.q89.a3` (2 OBJ, 2 SC, 4 RES with `RES_3->SC_1` and `RES_4->SC_2`)
- `I.q89.a4` (3 OBJ, 1 SC, 3 RES with one-to-many `RES_3->OBJ_1,OBJ_2,OBJ_3`)
- `I.q90.a3` (3 OBJ, 1 SC, 0 RES, `DirectResp:OBJ_1,OBJ_2,OBJ_3`)
- `I.q91.a4` (5 OBJ, 1 SC, 4 RES `RES_1..4->OBJ_2..5`, `DirectResp:OBJ_1`)
- `I.q92.a3` (3 OBJ, 1 SC, 2 RES, `DirectResp:OBJ_3`)
-/
def DisputatioWellFormed (M : I_Q89_Q92_DeHomineState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolves a r t m ↔ (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a o, M.directRespondeoResolves a o ↔ o ∈ (disputatioOf a).directRespObjs) ∧
  (∀ a o, M.hasObjection a o ↔ o.toNat ≤ (disputatioOf a).objectionCount) ∧
  (∀ a r, M.hasReply a r ↔ r.toNat ≤ (disputatioOf a).replyCount) ∧
  (∀ a s, M.hasSedContra a s ↔ s.toNat ≤ (disputatioOf a).sedContraCount) ∧
  -- 1. Non-bijective Disputatio structure for I.q89.a1
  (M.hasObjection .I_q89_a1 .obj1 ∧
   M.hasObjection .I_q89_a1 .obj2 ∧
   M.hasObjection .I_q89_a1 .obj3 ∧
   M.hasSedContra .I_q89_a1 .sc1 ∧
   M.hasReply .I_q89_a1 .res1 ∧
   M.hasReply .I_q89_a1 .res2 ∧
   ¬ M.hasReply .I_q89_a1 .res3 ∧
   ¬ M.hasReply .I_q89_a1 .res4 ∧
   M.replyResolves .I_q89_a1 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q89_a1 .res2 (.obj .obj3) .refutedPremise ∧
   M.directRespondeoResolves .I_q89_a1 .obj2) ∧
  -- 2. Non-bijective Disputatio structure for I.q89.a3
  (M.hasObjection .I_q89_a3 .obj1 ∧
   M.hasObjection .I_q89_a3 .obj2 ∧
   ¬ M.hasObjection .I_q89_a3 .obj3 ∧
   M.hasSedContra .I_q89_a3 .sc1 ∧
   M.hasSedContra .I_q89_a3 .sc2 ∧
   M.hasReply .I_q89_a3 .res1 ∧
   M.hasReply .I_q89_a3 .res2 ∧
   M.hasReply .I_q89_a3 .res3 ∧
   M.hasReply .I_q89_a3 .res4 ∧
   M.replyResolves .I_q89_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q89_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q89_a3 .res3 (.sc .sc1) .qualifiedSedContra ∧
   M.replyResolves .I_q89_a3 .res4 (.sc .sc2) .qualifiedSedContra) ∧
  -- 3. Non-bijective Disputatio structure for I.q89.a4
  (M.hasObjection .I_q89_a4 .obj1 ∧
   M.hasObjection .I_q89_a4 .obj2 ∧
   M.hasObjection .I_q89_a4 .obj3 ∧
   M.hasSedContra .I_q89_a4 .sc1 ∧
   M.hasReply .I_q89_a4 .res1 ∧
   M.hasReply .I_q89_a4 .res2 ∧
   M.hasReply .I_q89_a4 .res3 ∧
   ¬ M.hasReply .I_q89_a4 .res4 ∧
   M.replyResolves .I_q89_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q89_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q89_a4 .res3 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q89_a4 .res3 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q89_a4 .res3 (.obj .obj3) .refutedPremise) ∧
  -- 4. Non-bijective Disputatio structure for I.q90.a3
  (M.hasObjection .I_q90_a3 .obj1 ∧
   M.hasObjection .I_q90_a3 .obj2 ∧
   M.hasObjection .I_q90_a3 .obj3 ∧
   M.hasSedContra .I_q90_a3 .sc1 ∧
   ¬ M.hasReply .I_q90_a3 .res1 ∧
   ¬ M.hasReply .I_q90_a3 .res2 ∧
   ¬ M.hasReply .I_q90_a3 .res3 ∧
   ¬ M.hasReply .I_q90_a3 .res4 ∧
   M.directRespondeoResolves .I_q90_a3 .obj1 ∧
   M.directRespondeoResolves .I_q90_a3 .obj2 ∧
   M.directRespondeoResolves .I_q90_a3 .obj3) ∧
  -- 5. Non-bijective Disputatio structure for I.q91.a4
  (M.hasObjection .I_q91_a4 .obj1 ∧
   M.hasObjection .I_q91_a4 .obj2 ∧
   M.hasObjection .I_q91_a4 .obj3 ∧
   M.hasObjection .I_q91_a4 .obj4 ∧
   M.hasObjection .I_q91_a4 .obj5 ∧
   M.hasSedContra .I_q91_a4 .sc1 ∧
   M.hasReply .I_q91_a4 .res1 ∧
   M.hasReply .I_q91_a4 .res2 ∧
   M.hasReply .I_q91_a4 .res3 ∧
   M.hasReply .I_q91_a4 .res4 ∧
   M.replyResolves .I_q91_a4 .res1 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q91_a4 .res2 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q91_a4 .res3 (.obj .obj4) .refutedPremise ∧
   M.replyResolves .I_q91_a4 .res4 (.obj .obj5) .distinguishedSecundumQuid ∧
   M.directRespondeoResolves .I_q91_a4 .obj1) ∧
  -- 6. Non-bijective Disputatio structure for I.q92.a3
  (M.hasObjection .I_q92_a3 .obj1 ∧
   M.hasObjection .I_q92_a3 .obj2 ∧
   M.hasObjection .I_q92_a3 .obj3 ∧
   M.hasSedContra .I_q92_a3 .sc1 ∧
   M.hasReply .I_q92_a3 .res1 ∧
   M.hasReply .I_q92_a3 .res2 ∧
   ¬ M.hasReply .I_q92_a3 .res3 ∧
   ¬ M.hasReply .I_q92_a3 .res4 ∧
   M.replyResolves .I_q92_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q92_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.directRespondeoResolves .I_q92_a3 .obj3)

/-! ### Per-Article Core Doctrinal Theses (Questions 89–92) -/

/-- Doctrinal theses of `I.q89.a1`: The separated soul can understand through participated species from divine light. -/
def Thesis_I_q89_a1 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.ontologia.gradus M.animaSeparata = GradusEntis.substantiaCompositaRationalis ∧
  M.mediumAnimaeSeparatae.quodIntelligitur = M.animaSeparata ∧
  M.mediumAnimaeSeparatae.quoIntelligitur = ⟨"speciesParticipataExLumineDivino"⟩ ∧
  M.animaSeparataPotestIntelligere ∧
  M.modusOperandiSequiturModumEssendi ∧
  M.naturaAnimaeInvariataInSeparatione ∧
  M.unioCorporisPerSeNonPerAccidens ∧
  M.intelligerePerPhantasmataNaturale ∧
  M.intelligerePerSpeciesParticipatasExLumineDivino ∧
  ¬ M.animaSeparataNihilOmninoIntelligit ∧
  M.unioCorporisPropterMeliusAnimae ∧
  ¬ M.intelligereSinePhantasmatibus.simpliciter M.animaSeparata ∧
  M.intelligereSinePhantasmatibus.secundumQuid .inStatuSeparationis M.animaSeparata

/-- Doctrinal theses of `I.q89.a2`: The separated soul knows itself and other separated souls perfectly, angels imperfectly. -/
def Thesis_I_q89_a2 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaSeparataIntelligitSeipsamPerSeipsam ∧
  M.animaSeparataPerfecteCognoscitAliasAnimasSeparatas ∧
  M.animaSeparataImperfecteCognoscitAngelosNaturaliter ∧
  ¬ M.animaSeparataPerfecteCognoscitAngelosNaturaliter ∧
  M.modusSubstantiaeAnimaeInfraAngelum ∧
  ¬ M.ultimaFelicitasInSolaCognitioneAngelorum

/-- Doctrinal theses of `I.q89.a3`: The separated soul knows all natural things in a general and confused manner. -/
def Thesis_I_q89_a3 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaSeparataCognoscitOmniaNaturaliaInCommuni ∧
  ¬ M.animaSeparataCognoscitOmniaNaturaliaProprie ∧
  M.angeliCognoscuntOmniaNaturaliaPerfectePerSpecies ∧
  ¬ M.studiumHicAcquisitumFrustraEst ∧
  ¬ M.cognitioNaturaliumAnimaeSeparatae.simpliciter M.animaSeparata ∧
  M.cognitioNaturaliumAnimaeSeparatae.secundumQuid .cognitioConfusaInCommuni M.animaSeparata

/-- Doctrinal theses of `I.q89.a4`: The separated soul knows some singulars by determinate relation, not all present singulars. -/
def Thesis_I_q89_a4 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaSeparataCognoscitAliquaSingularia ∧
  ¬ M.animaSeparataCognoscitOmniaSingulariaPraesentia ∧
  M.cognitioSingulariumDeterminaturPerHabitudinem ∧
  M.receptumInAliquoSecundumModumRecipientis ∧
  ¬ M.intellectusDirectePerAbstractionemCognoscitSingularia

/-- Doctrinal theses of `I.q89.a5`: The habit of acquired science remains in the incorruptible passive intellect. -/
def Thesis_I_q89_a5 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.habitusScientiaeRemanetInIntellectuPossibili ∧
  M.habitusScientiaeFormaliterInIntellectuMaterialiterInSensu ∧
  ¬ M.habitusSensitivusRemanetInAnimaSeparata ∧
  M.intellectusPossibilisLocusSpecierumIncorruptibilis ∧
  ¬ M.speciesIntelligibilesCorruptibilesPerContrarium

/-- Doctrinal theses of `I.q89.a6`: The act of acquired knowledge remains in species, though in a mode suited to separation. -/
def Thesis_I_q89_a6 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.distinctioActus.idemRe ⟨"speciesActus"⟩ ⟨"modusActus"⟩ ∧
  M.distinctioActus.differensRatione ⟨"speciesActus"⟩ ⟨"modusActus"⟩ ∧
  M.actusScientiaeAcquisitaeRemanetSecundumSpeciem ∧
  ¬ M.actusScientiaeAcquisitaeRemanetSecundumEundemModum ∧
  M.speciesActusExObiectoEtModusExVirtuteAgentis ∧
  M.animaSeparataUtiPotestHabituScientiaeAcquisitae

/-- Doctrinal theses of `I.q89.a7`: Local distance does not impede the separated soul's knowledge via infused divine light. -/
def Thesis_I_q89_a7 (M : I_Q89_Q92_DeHomineState) : Prop :=
  ¬ M.distantiaLocalisImpeditCognitionemAnimaeSeparatae ∧
  M.lumenDivinumAequaliterSeHabetAdPropinquumEtDistans ∧
  ¬ M.cognitioAnimaeSeparataeFitPerAbstractionemASensibilibus ∧
  M.distantiaTemporisFuturaNonSuntEntiaInActu

/-- Doctrinal theses of `I.q89.a8`: By natural knowledge separated souls do not know earthly affairs; blessed souls probably do. -/
def Thesis_I_q89_a8 (M : I_Q89_Q92_DeHomineState) : Prop :=
  ¬ M.animaeSeparataeNaturaliterCognoscuntQuaeHicAguntur ∧
  M.animaeMortuorumSegregataeAConversationeViventium ∧
  M.animaeBeatorumVidentesDeumProbabiliusCognoscuntHicActa ∧
  ¬ M.curaDeViventibusExigitCognitionemPraesentium ∧
  ¬ M.cognitioActuumVivorum.simpliciter M.animaSeparata ∧
  M.cognitioActuumVivorum.secundumQuid .secundumGloriamEtRevelationem M.animaBeata

/-- Doctrinal theses of `I.q90.a1`: The human soul is made and is not of the divine substance. -/
def Thesis_I_q90_a1 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.ontologia.gradus M.animaConiuncta = GradusEntis.substantiaCompositaRationalis ∧
  ¬ M.ontologia.esseIdemCumEssentia M.animaConiuncta ∧
  M.ontologia.habetPotentiamPass M.animaConiuncta ∧
  M.animaHumanaFactaEstNonDeSubstantiaDei ∧
  ¬ M.animaEstDeSubstantiaDei ∧
  M.animaQuandoqueInPotentiaEtDiversasPotentiasHabet ∧
  M.solusDeusActusPurusSinePotentiaEtDiversitate ∧
  M.animaEstEnsPerParticipationemNonSuumEsse

/-- Doctrinal theses of `I.q90.a2`: As a subsistent form, the rational soul can be made only by creation ex nihilo. -/
def Thesis_I_q90_a2 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaRationalisProduciturPerCreationem ∧
  ¬ M.animaEduciturDePotentiaMateriae ∧
  M.animaEstFormaSubsistensCuiProprieCompetitEsse ∧
  ¬ M.accidensEtFormaNonSubsistensProprieFiuntPerSe ∧
  ¬ M.animaFactaExMateriaCorporaliVelSpirituali

/-- Doctrinal theses of `I.q90.a3`: The rational soul is produced immediately by God alone, since God alone creates. -/
def Thesis_I_q90_a3 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaRationalisProduciturImmediateADeo ∧
  ¬ M.animaProduciturMediantibusAngelis ∧
  M.solusDeusPotestCreareSinePraesupposito ∧
  M.agensSecundumAgitTransmutandoPraesuppositum

/-- Doctrinal theses of `I.q90.a4`: Because the soul is naturally the form of the body, it was fittingly created with the body. -/
def Thesis_I_q90_a4 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaHumanaCreataSimulCumCorpore ∧
  ¬ M.animaHumanaProductaAnteCorpus ∧
  M.animaParsHumanaeNaturaeFormaCorporis ∧
  ¬ M.animaHabetPerfectionemNaturalemSineCorpore ∧
  M.deusInstituitResInPerfectoStatuNaturae

/-- Doctrinal theses of `I.q91.a1`: The body of the first man was formed from earthly matter (slime of the earth), not ex nihilo. -/
def Thesis_I_q91_a1 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.corpusPrimiHominisFormatumExLimoTerrae ∧
  ¬ M.corpusPrimiHominisFormatumExNihilo ∧
  ¬ M.corpusHumanumExQuintaEssentiaMaterialiter ∧
  M.homoMinorMundusMediumInterSpiritualiaEtCorporalia ∧
  M.tactusFundamentumAliorumSensuumExigitAequalemComplexionem

/-- Doctrinal theses of `I.q91.a2`: The first human body was produced immediately by God without prior corporeal seed. -/
def Thesis_I_q91_a2 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.primaFormatioCorporisHumaniImmediateADeo ∧
  ¬ M.primaFormatioCorporisHumaniPerVirtutemCreatam ∧
  ¬ M.formaMaterialisPerSeFitSineComposito ∧
  M.agensDebetEsseSimileEffectui ∧
  ¬ M.angeliPossuntFormareCorpusSineSeminibus ∧
  M.solusDeusProducitMateriamEtFormamSinePraecedentiForma

/-- Doctrinal theses of `I.q91.a3`: The human body received the best disposition proportioned to the rational soul. -/
def Thesis_I_q91_a3 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.ordoModalis.conveniens M.staturaRectaEtManusOrganumOrganorumConveniuntRationi ∧
  M.corpusHumanumOptimeDispositumProFineSuo ∧
  ¬ M.corpusHumanumOptimeDispositumSimpliciterAbsqueDefectu ∧
  M.finisProximusCorporisAnimaRationalisEtOperationesEius ∧
  M.staturaRectaEtManusOrganumOrganorumConveniuntRationi ∧
  ¬ M.dispositioCorporisHumani.simpliciter M.homoPrimus ∧
  M.dispositioCorporisHumani.secundumQuid .secundumOrdinemAdAnimamRationalem M.homoPrimus

/-- Doctrinal theses of `I.q91.a4`: Scripture fittingly describes the formation of man's body in view of his dignity as God's image. -/
def Thesis_I_q91_a4 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.productioCorporisConvenienterInScripturaDescribitur ∧
  M.specialisModusLoquendiPropterDignitatemImaginisDei ∧
  ¬ M.faciamusHominemDictumAdAngelos ∧
  M.spiraculumVitaeEstAnimaFormaCorporis ∧
  ¬ M.corpusPrimiHominisPriusTemporeSineAnimaFormatum

/-- Doctrinal theses of `I.q92.a1`: Woman was necessarily produced at the first creation as a helper in generation. -/
def Thesis_I_q92_a1 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.mulierDebuitProduciInPrimaRerumProductione ∧
  M.mulierFactaInAdiutoriumGenerationis ∧
  M.distinctioSexuumInHominePropterNobiliusOpusIntelligendi ∧
  ¬ M.mulierOccasionataSecundumNaturamUniversalem ∧
  ¬ M.subiectioServilisAntePeccatum ∧
  ¬ M.productioMulierisOccasionata.simpliciter M.mulierPrima ∧
  M.productioMulierisOccasionata.secundumQuid .secundumNaturamParticularem M.mulierPrima ∧
  ¬ M.subiectioMulieris.simpliciter M.mulierPrima ∧
  M.subiectioMulieris.secundumQuid .oeconomicaVelCivilisAdBonum M.mulierPrima

/-- Doctrinal theses of `I.q92.a2`: Woman was fittingly made from man for race-principle dignity, conjugal love, domestic order, and sacrament. -/
def Thesis_I_q92_a2 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.ordoModalis.conveniens M.mulierConveniensFieriDeViro ∧
  M.mulierConveniensFieriDeViro ∧
  M.primusHomoPrincipiumTotiusSpecieiAdSimilitudinemDei ∧
  M.commansioPerTotamVitamEtVitaDomestica ∧
  M.significatioSacramentalisEcclesiaeExChristo ∧
  ¬ M.evaFuitFiliaAdaePerGenerationemNaturalem

/-- Doctrinal theses of `I.q92.a3`: Woman was fittingly made from man's rib to signify social equality and the Church from Christ's side. -/
def Thesis_I_q92_a3 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.ordoModalis.conveniens M.mulierConvenienterFormataDeCostaViri ∧
  M.mulierConvenienterFormataDeCostaViri ∧
  M.significatioSocialisConiunctionisNecDominatioNecDespectio ∧
  M.sacramentumFluxusSanguinisEtAquaeExLatereChristi ∧
  ¬ M.multiplicatioMateriaeAbsqueRarefactioneVelAdditione ∧
  ¬ M.dolorInSeparationeCostaeAntePeccatum

/-- Doctrinal theses of `I.q92.a4`: Woman was formed from man's rib immediately by God, the Author of nature. -/
def Thesis_I_q92_a4 (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.mulierFormataImmediateADeo ∧
  ¬ M.mulierFormataPerAngelosVelNaturalemGenerationem ∧
  M.generatioNaturalisHominisExDeterminatoSemine ∧
  M.solusDeusAuctorNaturaeOperaturPraeterNaturam ∧
  M.corpusMulierisPraeextititInRationibusCausalibusPassive

/-- Core Thomistic theses of Question 89: *De cognitione animae separatae* (`I.q89.a1`–`I.q89.a8`). -/
def CoreQ89_DeCognitioneAnimaeSeparatae (M : I_Q89_Q92_DeHomineState) : Prop :=
  Thesis_I_q89_a1 M ∧
  Thesis_I_q89_a2 M ∧
  Thesis_I_q89_a3 M ∧
  Thesis_I_q89_a4 M ∧
  Thesis_I_q89_a5 M ∧
  Thesis_I_q89_a6 M ∧
  Thesis_I_q89_a7 M ∧
  Thesis_I_q89_a8 M

/-- Core Thomistic theses of Question 90: *De productione hominis quantum ad animam* (`I.q90.a1`–`I.q90.a4`). -/
def CoreQ90_DeProductioneAnimae (M : I_Q89_Q92_DeHomineState) : Prop :=
  Thesis_I_q90_a1 M ∧
  Thesis_I_q90_a2 M ∧
  Thesis_I_q90_a3 M ∧
  Thesis_I_q90_a4 M

/-- Core Thomistic theses of Question 91: *De productione corporis primi hominis* (`I.q91.a1`–`I.q91.a4`). -/
def CoreQ91_DeProductioneCorporisPrimiHominis (M : I_Q89_Q92_DeHomineState) : Prop :=
  Thesis_I_q91_a1 M ∧
  Thesis_I_q91_a2 M ∧
  Thesis_I_q91_a3 M ∧
  Thesis_I_q91_a4 M

/-- Core Thomistic theses of Question 92: *De productione mulieris* (`I.q92.a1`–`I.q92.a4`). -/
def CoreQ92_DeProductioneMulieris (M : I_Q89_Q92_DeHomineState) : Prop :=
  Thesis_I_q92_a1 M ∧
  Thesis_I_q92_a2 M ∧
  Thesis_I_q92_a3 M ∧
  Thesis_I_q92_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q89_Q92_DeHomine`.
Conjoins the active `ImplicitPremises` (`IP-0891`..`IP-0895`), full packet-faithful many-to-many
*Disputatio* soundness (including non-bijective `I.q89.a1`, `I.q89.a3`, `I.q89.a4`, `I.q90.a3`,
`I.q91.a4`, and `I.q92.a3`), and all core doctrinal theses of ST I, qq. 89–92, keeping
13th-century `PhysicalCosmology` modularly detached.
-/
def RespondeoBody (M : I_Q89_Q92_DeHomineState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ89_DeCognitioneAnimaeSeparatae M ∧
  CoreQ90_DeProductioneAnimae M ∧
  CoreQ91_DeProductioneCorporisPrimiHominis M ∧
  CoreQ92_DeProductioneMulieris M

/-! ## Per-Article Proved Theorems (20 Articles) -/

/--
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Natura", "Esse", "PerSe", "Simpliciter", "SecundumQuid", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Because operation follows mode of being while the soul's nature remains invariant (IP-0891), the separated soul understands without phantasms secundum quid in the state of separation via species participated from divine light (non-bijective Disputatio: RES_1->OBJ_1, RES_2->OBJ_3, DirectResp->OBJ_2)."
-/
theorem thm_I_q89_a1 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.animaSeparata = GradusEntis.substantiaCompositaRationalis ∧
    M.mediumAnimaeSeparatae.quodIntelligitur = M.animaSeparata ∧
    M.mediumAnimaeSeparatae.quoIntelligitur = ⟨"speciesParticipataExLumineDivino"⟩ ∧
    M.animaSeparataPotestIntelligere ∧
    M.modusOperandiSequiturModumEssendi ∧
    M.naturaAnimaeInvariataInSeparatione ∧
    M.unioCorporisPerSeNonPerAccidens ∧
    M.intelligerePerPhantasmataNaturale ∧
    M.intelligerePerSpeciesParticipatasExLumineDivino ∧
    ¬ M.animaSeparataNihilOmninoIntelligit ∧
    M.unioCorporisPropterMeliusAnimae ∧
    (¬ M.intelligereSinePhantasmatibus.simpliciter M.animaSeparata ∧
     M.intelligereSinePhantasmatibus.secundumQuid .inStatuSeparationis M.animaSeparata) ∧
    StatusViae.animaSeparataBeata ≠ StatusViae.inVia ∧
    M.ip.ip_0891_modus_essendi_et_cognitio_animae_separatae ∧
    (disputatioOf .I_q89_a1).bijective = false ∧
    M.replyResolves .I_q89_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a1 .res2 (.obj .obj3) .refutedPremise ∧
    M.directRespondeoResolves .I_q89_a1 .obj2 := by
  obtain ⟨hIP, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.1 with ⟨hGrad, hQuod, hQuo, hPot, hMod, hInv, hUnio, hPhant, hLum, hNoNihil, hMel, hNotSimp, hSec⟩
  have hBridge := M.ip.bridge_ip_0891_cognitio_et_distinguo hIP.1
  rcases hDisp.2.2.2.2.2.2.1 with ⟨_, _, _, _, _, _, _, _, hR1, hR2, hDir2⟩
  exact ⟨hGrad, hQuod, hQuo, hPot, hMod, hInv, hUnio, hPhant, hLum, hNoNihil, hMel,
    hBridge.1 M.intelligereSinePhantasmatibus M.animaSeparata .inStatuSeparationis hNotSimp hSec,
    hBridge.2, hIP.1, rfl, hR1, hR2, hDir2⟩

/--
@provenance st_id="I.q89.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Substantia", "SecundumSe", "Natura"]
@english_summary "Separated from the body, the soul understands itself through itself and knows other separated souls perfectly because they share the same mode of substance, while knowing angels imperfectly by natural knowledge since angelic substance exceeds the soul's mode."
-/
theorem thm_I_q89_a2 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.animaSeparataIntelligitSeipsamPerSeipsam ∧
    M.animaSeparataPerfecteCognoscitAliasAnimasSeparatas ∧
    M.animaSeparataImperfecteCognoscitAngelosNaturaliter ∧
    ¬ M.animaSeparataPerfecteCognoscitAngelosNaturaliter ∧
    M.modusSubstantiaeAnimaeInfraAngelum ∧
    ¬ M.ultimaFelicitasInSolaCognitioneAngelorum ∧
    M.replyResolves .I_q89_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.2.1 with ⟨hSe, hAl, hImp, hNoPerf, hInf, hNoFel⟩
  have hMap := hDisp.2.1 .I_q89_a2
  exact ⟨hSe, hAl, hImp, hNoPerf, hInf, hNoFel,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q89.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Because human souls are inferior in intellectual efficacy to angels, separated souls know all natural things through infused species not properly and determinately (simpliciter), but in a general and confused way (non-bijective Disputatio: 2 OBJ, 2 SC, 4 RES with RES_3->SC_1, RES_4->SC_2)."
-/
theorem thm_I_q89_a3 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.animaSeparataCognoscitOmniaNaturaliaInCommuni ∧
    ¬ M.animaSeparataCognoscitOmniaNaturaliaProprie ∧
    M.angeliCognoscuntOmniaNaturaliaPerfectePerSpecies ∧
    ¬ M.studiumHicAcquisitumFrustraEst ∧
    (¬ M.cognitioNaturaliumAnimaeSeparatae.simpliciter M.animaSeparata ∧
     M.cognitioNaturaliumAnimaeSeparatae.secundumQuid .cognitioConfusaInCommuni M.animaSeparata) ∧
    (disputatioOf .I_q89_a3).bijective = false ∧
    M.hasSedContra .I_q89_a3 .sc2 ∧
    M.replyResolves .I_q89_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a3 .res3 (.sc .sc1) .qualifiedSedContra ∧
    M.replyResolves .I_q89_a3 .res4 (.sc .sc2) .qualifiedSedContra := by
  obtain ⟨_, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.2.2.1 with ⟨hComm, hNoProp, hAng, hNoFrust, hNotSimp, hSec⟩
  rcases hDisp.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, hSC2, _, _, _, _, hR1, hR2, hR3, hR4⟩
  exact ⟨hComm, hNoProp, hAng, hNoFrust,
    distinguo_simpliciter_secundumQuid M.cognitioNaturaliumAnimaeSeparatae M.animaSeparata
      .cognitioConfusaInCommuni hNotSimp hSec,
    rfl, hSC2, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q89.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Natura"]
@english_summary "Separated souls know some singulars—those to which they are determined by prior knowledge, affection, natural aptitude, or divine order—but not all present singulars (non-bijective Disputatio: one-to-many RES_3->OBJ_1,OBJ_2,OBJ_3)."
-/
theorem thm_I_q89_a4 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.animaSeparataCognoscitAliquaSingularia ∧
    ¬ M.animaSeparataCognoscitOmniaSingulariaPraesentia ∧
    M.cognitioSingulariumDeterminaturPerHabitudinem ∧
    M.receptumInAliquoSecundumModumRecipientis ∧
    ¬ M.intellectusDirectePerAbstractionemCognoscitSingularia ∧
    (disputatioOf .I_q89_a4).bijective = false ∧
    M.replyResolves .I_q89_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a4 .res3 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a4 .res3 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.2.2.2.1 with ⟨hAliq, hNoOmn, hDet, hRec, hNoDir⟩
  rcases hDisp.2.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, _, _, _, _, hR1, hR2, hR31, hR32, hR33⟩
  exact ⟨hAliq, hNoOmn, hDet, hRec, hNoDir, rfl, hR1, hR2, hR31, hR32, hR33⟩

/--
@provenance st_id="I.q89.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "AnimaSeparata", "PerSe", "PerAccidens"]
@english_summary "The habit of knowledge acquired in this life resides formally in the incorruptible passive intellect and only materially in organic sensitive powers; because quidditative intelligible species have neither a contrary nor a corruptible subject (IP-0892), the intellectual habit remains in the separated soul."
-/
theorem thm_I_q89_a5 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.habitusScientiaeRemanetInIntellectuPossibili ∧
    M.habitusScientiaeFormaliterInIntellectuMaterialiterInSensu ∧
    ¬ M.habitusSensitivusRemanetInAnimaSeparata ∧
    M.intellectusPossibilisLocusSpecierumIncorruptibilis ∧
    ¬ M.speciesIntelligibilesCorruptibilesPerContrarium ∧
    M.ip.ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus ∧
    M.replyResolves .I_q89_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a5 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q89_a5 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.2.2.2.2.1 with ⟨hRem, hForm, hNoSens, hLocus, hNoCorr⟩
  have hMap := hDisp.2.1 .I_q89_a5
  exact ⟨hRem, hForm, hNoSens, hLocus, hNoCorr, hIP.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q89.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "AnimaSeparata", "Virtus", "Ratio", "PerSe", "PerAccidens"]
@english_summary "Distinguishing the species of an act (from its object) from the mode of an act (from the agent's power and state, IP-0892), the separated soul retains the act of knowledge acquired here according to species, though not in the same phantasmic mode."
-/
theorem thm_I_q89_a6 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.distinctioActus.idemRe ⟨"speciesActus"⟩ ⟨"modusActus"⟩ ∧
    M.distinctioActus.differensRatione ⟨"speciesActus"⟩ ⟨"modusActus"⟩ ∧
    M.actusScientiaeAcquisitaeRemanetSecundumSpeciem ∧
    ¬ M.actusScientiaeAcquisitaeRemanetSecundumEundemModum ∧
    M.speciesActusExObiectoEtModusExVirtuteAgentis ∧
    M.animaSeparataUtiPotestHabituScientiaeAcquisitae ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus ∧
    M.replyResolves .I_q89_a6 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a6 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.2.2.2.2.2.1 with ⟨hId, hDiff, hSpec, hNoMod, hObj, hUti⟩
  have hBridge := M.ip.bridge_ip_0892_habitus_et_modus hIP.2.1
  have hPair := hBridge.2 M.distinctioActus ⟨"speciesActus"⟩ ⟨"modusActus"⟩ hId hDiff
  have hMap := hDisp.2.1 .I_q89_a6
  exact ⟨hPair.1, hPair.2, hSpec, hNoMod, hObj, hUti, hBridge.1, hIP.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q89.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "SecundumSe", "Ens"]
@english_summary "Because the separated soul knows singulars not by sense abstraction requiring determinate spatial distance, but through species infused from the divine light equally present to near and far, local distance does not impede its knowledge."
-/
theorem thm_I_q89_a7 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.distantiaLocalisImpeditCognitionemAnimaeSeparatae ∧
    M.lumenDivinumAequaliterSeHabetAdPropinquumEtDistans ∧
    ¬ M.cognitioAnimaeSeparataeFitPerAbstractionemASensibilibus ∧
    M.distantiaTemporisFuturaNonSuntEntiaInActu ∧
    M.replyResolves .I_q89_a7 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a7 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a7 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.2.2.2.2.2.2.1 with ⟨hNoLoc, hLum, hNoAbs, hFut⟩
  have hMap := hDisp.2.1 .I_q89_a7
  exact ⟨hNoLoc, hLum, hNoAbs, hFut,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q89.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Esse", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "By natural knowledge separated souls are cut off from the affairs of the living and do not know what passes on earth; yet the souls of the blessed seeing God more probably know earthly events through glory and divine order."
-/
theorem thm_I_q89_a8 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.animaeSeparataeNaturaliterCognoscuntQuaeHicAguntur ∧
    M.animaeMortuorumSegregataeAConversationeViventium ∧
    M.animaeBeatorumVidentesDeumProbabiliusCognoscuntHicActa ∧
    ¬ M.curaDeViventibusExigitCognitionemPraesentium ∧
    (¬ M.cognitioActuumVivorum.simpliciter M.animaSeparata ∧
     M.cognitioActuumVivorum.secundumQuid .secundumGloriamEtRevelationem M.animaBeata) ∧
    M.replyResolves .I_q89_a8 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q89_a8 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a8 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ89, _, _, _⟩ := hB
  rcases hQ89.2.2.2.2.2.2.2 with ⟨hNoNat, hSegr, hBeat, hNoCura, hNotSimp, hSec⟩
  have hMap := hDisp.2.1 .I_q89_a8
  exact ⟨hNoNat, hSegr, hBeat, hNoCura, ⟨hNotSimp, hSec⟩,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Substantia", "Essentia", "Esse", "Ens", "Natura"]
@english_summary "Because the human soul is sometimes in potentiality to intellection, acquires knowledge, and possesses diverse powers, it cannot be of the substance of God, who alone is ActusPurus with essence identical to esse (IP-0893)."
-/
theorem thm_I_q90_a1 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.ontologia.gradus M.animaConiuncta = GradusEntis.substantiaCompositaRationalis ∧
    M.ontologia.gradus M.animaConiuncta ≠ GradusEntis.actusPurusDeus ∧
    ¬ M.ontologia.esseIdemCumEssentia M.animaConiuncta ∧
    M.ontologia.habetPotentiamPass M.animaConiuncta ∧
    M.animaHumanaFactaEstNonDeSubstantiaDei ∧
    ¬ M.animaEstDeSubstantiaDei ∧
    M.animaQuandoqueInPotentiaEtDiversasPotentiasHabet ∧
    M.solusDeusActusPurusSinePotentiaEtDiversitate ∧
    M.animaEstEnsPerParticipationemNonSuumEsse ∧
    M.ip.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis ∧
    M.replyResolves .I_q90_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q90_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q90_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ90, _, _⟩ := hB
  rcases hQ90.1 with ⟨hDeus, hAnima, hNoIdem, hPass, hFacta, hNoSubst, hPot, hSol, hPart⟩
  have hBridge := M.ip.bridge_ip_0893_actusPurus_vs_anima hIP.2.2.1 M.ontologia M.deus M.animaConiuncta hDeus hAnima
  have hMap := hDisp.2.1 .I_q90_a1
  exact ⟨hDeus, hBridge.1, hBridge.2.1, hAnima, hBridge.2.2, hNoIdem, hPass,
    hFacta, hNoSubst, hPot, hSol, hPart, hIP.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Substantia", "Accidens", "Ens", "PerSe"]
@english_summary "Because becoming tracks being and only subsisting substances properly have esse, whereas accidents and non-subsistent forms are entis rather than ens, the subsistent rational soul cannot arise from pre-existing corporeal or spiritual matter and must be created ex nihilo."
-/
theorem thm_I_q90_a2 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.animaRationalisProduciturPerCreationem ∧
    ¬ M.animaEduciturDePotentiaMateriae ∧
    M.animaEstFormaSubsistensCuiProprieCompetitEsse ∧
    ¬ M.accidensEtFormaNonSubsistensProprieFiuntPerSe ∧
    ¬ M.animaFactaExMateriaCorporaliVelSpirituali ∧
    M.replyResolves .I_q90_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q90_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q90_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ90, _, _⟩ := hB
  rcases hQ90.2.1 with ⟨hCre, hNoEd, hSubs, hNoAcc, hNoMat⟩
  have hMap := hDisp.2.1 .I_q90_a2
  exact ⟨hCre, hNoEd, hSubs, hNoAcc, hNoMat,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura"]
@english_summary "Because only the First Agent can act without presupposing anything, whereas every secondary agent acts only by transmuting a presupposed subject, the rational soul—producible only by creation—must be produced immediately by God without angelic mediation (non-bijective Disputatio: 0 standalone replies, DirectResp resolves OBJ_1, OBJ_2, OBJ_3)."
-/
theorem thm_I_q90_a3 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.animaRationalisProduciturImmediateADeo ∧
    ¬ M.animaProduciturMediantibusAngelis ∧
    M.solusDeusPotestCreareSinePraesupposito ∧
    M.agensSecundumAgitTransmutandoPraesuppositum ∧
    (disputatioOf .I_q90_a3).bijective = false ∧
    (¬ M.hasReply .I_q90_a3 .res1 ∧ ¬ M.hasReply .I_q90_a3 .res2 ∧ ¬ M.hasReply .I_q90_a3 .res3) ∧
    M.directRespondeoResolves .I_q90_a3 .obj1 ∧
    M.directRespondeoResolves .I_q90_a3 .obj2 ∧
    M.directRespondeoResolves .I_q90_a3 .obj3 := by
  obtain ⟨_, hDisp, _, hQ90, _, _⟩ := hB
  rcases hQ90.2.2.1 with ⟨hImm, hNoAng, hSol, hSec⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, hNoR1, hNoR2, hNoR3, _, hD1, hD2, hD3⟩
  exact ⟨hImm, hNoAng, hSol, hSec, rfl, ⟨hNoR1, hNoR2, hNoR3⟩, hD1, hD2, hD3⟩

/--
@provenance st_id="I.q90.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "FormaSubstantialis", "Conveniens", "PerSe"]
@english_summary "Because the soul is naturally the substantial form of the body and has its natural perfection only in union with the body, it would not be fitting for God to create the soul apart from the body; hence it is created simultaneously with the body (IP-0893)."
-/
theorem thm_I_q90_a4 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.animaHumanaCreataSimulCumCorpore ∧
    ¬ M.animaHumanaProductaAnteCorpus ∧
    M.animaParsHumanaeNaturaeFormaCorporis ∧
    ¬ M.animaHabetPerfectionemNaturalemSineCorpore ∧
    M.deusInstituitResInPerfectoStatuNaturae ∧
    M.ip.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis ∧
    M.replyResolves .I_q90_a4 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q90_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q90_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ90, _, _⟩ := hB
  rcases hQ90.2.2.2 with ⟨hSim, hNoAnte, hForm, hNoPerf, hInst⟩
  have hMap := hDisp.2.1 .I_q90_a4
  exact ⟨hSim, hNoAnte, hForm, hNoPerf, hInst, hIP.2.2.1,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q91.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Substantia", "Simpliciter"]
@english_summary "Man stands as a microcosm uniting spiritual and corporeal nature: the first human body was formed from earthly matter (not ex nihilo nor materially from celestial fifth essence) with an equable temperament proportioned to touch as foundation of the senses, invariant under PhysicalCosmology."
-/
theorem thm_I_q91_a1 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.corpusPrimiHominisFormatumExLimoTerrae ∧
    ¬ M.corpusPrimiHominisFormatumExNihilo ∧
    ¬ M.corpusHumanumExQuintaEssentiaMaterialiter ∧
    M.homoMinorMundusMediumInterSpiritualiaEtCorporalia ∧
    M.tactusFundamentumAliorumSensuumExigitAequalemComplexionem ∧
    M.replyResolves .I_q91_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q91_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q91_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q91_a1 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ91, _⟩ := hB
  rcases hQ91.1 with ⟨hLim, hNoNih, hNoQuint, hMin, hTact⟩
  have hMap := hDisp.2.1 .I_q91_a1
  exact ⟨hLim, hNoNih, hNoQuint, hMin, hTact,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q91.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "PerSe", "Virtus"]
@english_summary "Because corporeal forms are made not per se but in the composite and agents must resemble their effects (IP-0894), no purely immaterial or created power without pre-existing seed could form the first human body; God alone produced it immediately, invariant under PhysicalCosmology."
-/
theorem thm_I_q91_a2 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.primaFormatioCorporisHumaniImmediateADeo ∧
    ¬ M.primaFormatioCorporisHumaniPerVirtutemCreatam ∧
    ¬ M.formaMaterialisPerSeFitSineComposito ∧
    M.agensDebetEsseSimileEffectui ∧
    ¬ M.angeliPossuntFormareCorpusSineSeminibus ∧
    M.solusDeusProducitMateriamEtFormamSinePraecedentiForma ∧
    M.ip.ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis ∧
    M.replyResolves .I_q91_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q91_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q91_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q91_a2 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, hQ91, _⟩ := hB
  rcases hQ91.2.1 with ⟨hImm, hNoCre, hNoPerSe, hSim, hNoAng, hSol⟩
  have hMap := hDisp.2.1 .I_q91_a2
  exact ⟨hImm, hNoCre, hNoPerSe, hSim, hNoAng, hSol, hIP.2.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q91.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Possibile", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "As a work of divine art, the human body received the optimal disposition not simpliciter (as maximal impassibility or animal swiftness), but secundum quid in order to its proximate end—the rational soul, erect stature, and hands as organ of organs (IP-0894)."
-/
theorem thm_I_q91_a3 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.staturaRectaEtManusOrganumOrganorumConveniuntRationi ∧
    M.ordoModalis.possibile M.staturaRectaEtManusOrganumOrganorumConveniuntRationi ∧
    M.corpusHumanumOptimeDispositumProFineSuo ∧
    ¬ M.corpusHumanumOptimeDispositumSimpliciterAbsqueDefectu ∧
    M.finisProximusCorporisAnimaRationalisEtOperationesEius ∧
    M.staturaRectaEtManusOrganumOrganorumConveniuntRationi ∧
    (¬ M.dispositioCorporisHumani.simpliciter M.homoPrimus ∧
     M.dispositioCorporisHumani.secundumQuid .secundumOrdinemAdAnimamRationalem M.homoPrimus) ∧
    M.ip.ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis ∧
    M.replyResolves .I_q91_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q91_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q91_a3 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, hQ91, _⟩ := hB
  rcases hQ91.2.2.1 with ⟨hConv, hOpt, hNoAbs, hFin, hStat, hNotSimp, hSec⟩
  have hPoss := M.ip.bridge_ip_0894_dispositio_conveniens hIP.2.2.2.1 M.ordoModalis _ hConv
  have hMap := hDisp.2.1 .I_q91_a3
  exact ⟨hConv, hPoss, hOpt, hNoAbs, hFin, hStat,
    distinguo_simpliciter_secundumQuid M.dispositioCorporisHumani M.homoPrimus
      .secundumOrdinemAdAnimamRationalem hNotSimp hSec,
    hIP.2.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q91.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "FormaSubstantialis", "Conveniens"]
@english_summary "Scripture fittingly describes the formation of man's body with special deliberation to signify that man is made to God's image (Trinity) with the soul breathed in as form of the body simultaneously with it (non-bijective Disputatio: 5 OBJ, 4 RES->OBJ_2..5, DirectResp->OBJ_1)."
-/
theorem thm_I_q91_a4 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.productioCorporisConvenienterInScripturaDescribitur ∧
    M.specialisModusLoquendiPropterDignitatemImaginisDei ∧
    ¬ M.faciamusHominemDictumAdAngelos ∧
    M.spiraculumVitaeEstAnimaFormaCorporis ∧
    ¬ M.corpusPrimiHominisPriusTemporeSineAnimaFormatum ∧
    (disputatioOf .I_q91_a4).bijective = false ∧
    M.hasObjection .I_q91_a4 .obj5 ∧
    M.replyResolves .I_q91_a4 .res1 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q91_a4 .res2 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q91_a4 .res3 (.obj .obj4) .refutedPremise ∧
    M.replyResolves .I_q91_a4 .res4 (.obj .obj5) .distinguishedSecundumQuid ∧
    M.directRespondeoResolves .I_q91_a4 .obj1 := by
  obtain ⟨_, hDisp, _, _, hQ91, _⟩ := hB
  rcases hQ91.2.2.2 with ⟨hProd, hSpec, hNoAng, hSpir, hNoPrius⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, hO5, _, _, _, _, _, hR1, hR2, hR3, hR4, hD1⟩
  exact ⟨hProd, hSpec, hNoAng, hSpir, hNoPrius, rfl, hO5, hR1, hR2, hR3, hR4, hD1⟩

/--
@provenance st_id="I.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Because humans are ordered to a vital operation nobler than generation (intellection), active and passive generative powers are fittingly separated into man and woman; with respect to universal nature woman is intentionally formed by God (not misbegotten), and economic order of reason is distinct from post-lapsarian servile subjection."
-/
theorem thm_I_q92_a1 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.mulierDebuitProduciInPrimaRerumProductione ∧
    M.mulierFactaInAdiutoriumGenerationis ∧
    M.distinctioSexuumInHominePropterNobiliusOpusIntelligendi ∧
    ¬ M.mulierOccasionataSecundumNaturamUniversalem ∧
    ¬ M.subiectioServilisAntePeccatum ∧
    (¬ M.productioMulierisOccasionata.simpliciter M.mulierPrima ∧
     M.productioMulierisOccasionata.secundumQuid .secundumNaturamParticularem M.mulierPrima) ∧
    (¬ M.subiectioMulieris.simpliciter M.mulierPrima ∧
     M.subiectioMulieris.secundumQuid .oeconomicaVelCivilisAdBonum M.mulierPrima) ∧
    M.replyResolves .I_q92_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q92_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q92_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ92⟩ := hB
  rcases hQ92.1 with ⟨hDeb, hAdi, hDist, hNoOcc, hNoServ, hNoOS, hOS, hNoSS, hSS⟩
  have hMap := hDisp.2.1 .I_q92_a1
  exact ⟨hDeb, hAdi, hDist, hNoOcc, hNoServ, ⟨hNoOS, hOS⟩, ⟨hNoSS, hSS⟩,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q92.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Sacramentum", "Ratio", "Natura", "Possibile"]
@english_summary "It was fitting (conveniens, IP-0895) for woman to be formed from man: to honor the first man as principle of his species like God, to foster lifelong conjugal love and domestic society, and to signify the sacrament of the Church arising from Christ."
-/
theorem thm_I_q92_a2 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.mulierConveniensFieriDeViro ∧
    M.ordoModalis.possibile M.mulierConveniensFieriDeViro ∧
    M.mulierConveniensFieriDeViro ∧
    M.primusHomoPrincipiumTotiusSpecieiAdSimilitudinemDei ∧
    M.commansioPerTotamVitamEtVitaDomestica ∧
    M.significatioSacramentalisEcclesiaeExChristo ∧
    ¬ M.evaFuitFiliaAdaePerGenerationemNaturalem ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    M.ip.ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum ∧
    M.replyResolves .I_q92_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q92_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q92_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ92⟩ := hB
  rcases hQ92.2.1 with ⟨hConv, hVir, hPrin, hComm, hSacr, hNoFil⟩
  have hBridge := M.ip.bridge_ip_0895_conveniens_et_sacramentum hIP.2.2.2.2
  have hMap := hDisp.2.1 .I_q92_a2
  exact ⟨hConv, M.ordoModalis.conv_impl_poss _ hConv, hVir, hPrin, hComm, hSacr, hNoFil,
    hBridge.1, hIP.2.2.2.2,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q92.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Sacramentum", "Natura"]
@english_summary "Woman was fittingly formed from man's rib (non-bijective Disputatio: RES_1->OBJ_1, RES_2->OBJ_2, DirectResp->OBJ_3) to signify social partnership (neither domination from the head nor servile contempt from the feet) and the sacramental birth of the Church from Christ's pierced side, without pain before sin."
-/
theorem thm_I_q92_a3 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.mulierConvenienterFormataDeCostaViri ∧
    M.mulierConvenienterFormataDeCostaViri ∧
    M.significatioSocialisConiunctionisNecDominatioNecDespectio ∧
    M.sacramentumFluxusSanguinisEtAquaeExLatereChristi ∧
    ¬ M.multiplicatioMateriaeAbsqueRarefactioneVelAdditione ∧
    ¬ M.dolorInSeparationeCostaeAntePeccatum ∧
    (disputatioOf .I_q92_a3).bijective = false ∧
    ¬ M.hasReply .I_q92_a3 .res3 ∧
    M.replyResolves .I_q92_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q92_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.directRespondeoResolves .I_q92_a3 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, hQ92⟩ := hB
  rcases hQ92.2.2.1 with ⟨hConv, hCos, hSoc, hSacr, hNoMult, hNoDol⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, hNoR3, _, hR1, hR2, hD3⟩
  exact ⟨hConv, hCos, hSoc, hSacr, hNoMult, hNoDol, rfl, hNoR3, hR1, hR2, hD3⟩

/--
@provenance st_id="I.q92.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Esse"]
@english_summary "Because natural human generation requires determinate seminal matter, only God—the Author of nature acting beyond nature's ordinary course—could form woman immediately from man's rib (IP-0895)."
-/
theorem thm_I_q92_a4 (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.mulierFormataImmediateADeo ∧
    ¬ M.mulierFormataPerAngelosVelNaturalemGenerationem ∧
    M.generatioNaturalisHominisExDeterminatoSemine ∧
    M.solusDeusAuctorNaturaeOperaturPraeterNaturam ∧
    M.corpusMulierisPraeextititInRationibusCausalibusPassive ∧
    M.ip.ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum ∧
    M.replyResolves .I_q92_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q92_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q92_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ92⟩ := hB
  rcases hQ92.2.2.2 with ⟨hImm, hNoAng, hSem, hSol, hPass⟩
  have hMap := hDisp.2.1 .I_q92_a4
  exact ⟨hImm, hNoAng, hSem, hSol, hPass, hIP.2.2.2.2,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/-! ## Non-Bijective *Disputatio* Landmarks & Universal Coverage -/

/--
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Natura"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q89.a1: 3 objections and 2 replies (RES_1->OBJ_1, RES_2->OBJ_3) with direct Respondeo resolution of OBJ_2."
-/
theorem landmark_disputatio_I_q89_a1_non_bijective
    (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    (disputatioOf .I_q89_a1).bijective = false ∧
    (disputatioOf .I_q89_a1).objectionCount = 3 ∧
    (disputatioOf .I_q89_a1).replyCount = 2 ∧
    (disputatioOf .I_q89_a1).directRespObjs = [.obj2] ∧
    ¬ M.hasReply .I_q89_a1 .res3 ∧
    M.replyResolves .I_q89_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a1 .res2 (.obj .obj3) .refutedPremise ∧
    M.directRespondeoResolves .I_q89_a1 .obj2 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.1 with ⟨_, _, _, _, _, _, hNoR3, _, hR1, hR2, hDir2⟩
  exact ⟨rfl, rfl, rfl, rfl, hNoR3, hR1, hR2, hDir2⟩

/--
@provenance st_id="I.q89.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Natura"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q89.a3: 2 objections, 2 sed contra witnesses, and 4 replies where RES_3 qualifies SC_1 and RES_4 (Ad quartum) qualifies SC_2."
-/
theorem landmark_disputatio_I_q89_a3_non_bijective
    (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    (disputatioOf .I_q89_a3).bijective = false ∧
    (disputatioOf .I_q89_a3).objectionCount = 2 ∧
    (disputatioOf .I_q89_a3).sedContraCount = 2 ∧
    (disputatioOf .I_q89_a3).replyCount = 4 ∧
    M.hasSedContra .I_q89_a3 .sc1 ∧
    M.hasSedContra .I_q89_a3 .sc2 ∧
    M.replyResolves .I_q89_a3 .res3 (.sc .sc1) .qualifiedSedContra ∧
    M.replyResolves .I_q89_a3 .res4 (.sc .sc2) .qualifiedSedContra := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.2.1 with ⟨_, _, _, hSC1, hSC2, _, _, _, _, _, _, hR3, hR4⟩
  exact ⟨rfl, rfl, rfl, rfl, hSC1, hSC2, hR3, hR4⟩

/--
@provenance st_id="I.q89.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q89.a4: one-to-many resolution where RES_3 simultaneously resolves OBJ_1, OBJ_2, and OBJ_3."
-/
theorem landmark_disputatio_I_q89_a4_non_bijective
    (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    (disputatioOf .I_q89_a4).bijective = false ∧
    (disputatioOf .I_q89_a4).objectionCount = 3 ∧
    (disputatioOf .I_q89_a4).replyCount = 3 ∧
    M.replyResolves .I_q89_a4 .res3 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q89_a4 .res3 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q89_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, _, _, _, _, _, _, hR31, hR32, hR33⟩
  exact ⟨rfl, rfl, rfl, hR31, hR32, hR33⟩

/--
@provenance st_id="I.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q90.a3: 3 objections and 0 standalone replies, with Respondeo directly resolving OBJ_1, OBJ_2, and OBJ_3."
-/
theorem landmark_disputatio_I_q90_a3_non_bijective
    (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    (disputatioOf .I_q90_a3).bijective = false ∧
    (disputatioOf .I_q90_a3).objectionCount = 3 ∧
    (disputatioOf .I_q90_a3).replyCount = 0 ∧
    (disputatioOf .I_q90_a3).directRespObjs = [.obj1, .obj2, .obj3] ∧
    ¬ M.hasReply .I_q90_a3 .res1 ∧
    M.directRespondeoResolves .I_q90_a3 .obj1 ∧
    M.directRespondeoResolves .I_q90_a3 .obj2 ∧
    M.directRespondeoResolves .I_q90_a3 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, hNoR1, _, _, _, hD1, hD2, hD3⟩
  exact ⟨rfl, rfl, rfl, rfl, hNoR1, hD1, hD2, hD3⟩

/--
@provenance st_id="I.q91.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "FormaSubstantialis"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q91.a4: 5 objections and 4 shifted replies (RES_1..RES_4->OBJ_2..OBJ_5) while Respondeo directly resolves OBJ_1."
-/
theorem landmark_disputatio_I_q91_a4_non_bijective
    (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    (disputatioOf .I_q91_a4).bijective = false ∧
    (disputatioOf .I_q91_a4).objectionCount = 5 ∧
    (disputatioOf .I_q91_a4).replyCount = 4 ∧
    (disputatioOf .I_q91_a4).directRespObjs = [.obj1] ∧
    M.hasObjection .I_q91_a4 .obj5 ∧
    M.replyResolves .I_q91_a4 .res1 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q91_a4 .res2 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q91_a4 .res3 (.obj .obj4) .refutedPremise ∧
    M.replyResolves .I_q91_a4 .res4 (.obj .obj5) .distinguishedSecundumQuid ∧
    M.directRespondeoResolves .I_q91_a4 .obj1 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, hO5, _, _, _, _, _, hR1, hR2, hR3, hR4, hD1⟩
  exact ⟨rfl, rfl, rfl, rfl, hO5, hR1, hR2, hR3, hR4, hD1⟩

/--
@provenance st_id="I.q92.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Sacramentum"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q92.a3: 3 objections and 2 replies (RES_1->OBJ_1, RES_2->OBJ_2) with direct Respondeo resolution of OBJ_3."
-/
theorem landmark_disputatio_I_q92_a3_non_bijective
    (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    (disputatioOf .I_q92_a3).bijective = false ∧
    (disputatioOf .I_q92_a3).objectionCount = 3 ∧
    (disputatioOf .I_q92_a3).replyCount = 2 ∧
    (disputatioOf .I_q92_a3).directRespObjs = [.obj3] ∧
    ¬ M.hasReply .I_q92_a3 .res3 ∧
    M.replyResolves .I_q92_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q92_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.directRespondeoResolves .I_q92_a3 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, hNoR3, _, hR1, hR2, hD3⟩
  exact ⟨rfl, rfl, rfl, rfl, hNoR3, hR1, hR2, hD3⟩

/-- Universal *Disputatio* coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-! ## Non-Vacuity, Implicit-Premise Coupling, Physics Invariance, & Consistency -/

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0891`..`IP-0895`). -/
theorem respondeoBody_requires_implicitPremises (M : I_Q89_Q92_DeHomineState) (hB : RespondeoBody M) :
    M.ip.ip_0891_modus_essendi_et_cognitio_animae_separatae ∧
    M.ip.ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus ∧
    M.ip.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis ∧
    M.ip.ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis ∧
    M.ip.ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q89_Q92_DeHomineState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h891 : M.ip.ip_0891_modus_essendi_et_cognitio_animae_separatae := hB.1.1
  rw [hSusp] at h891
  exact h891

/-- Minimal six-entity domain separating God (`actusPurusDeus`) and the human states across qq. 89–92. -/
private inductive HumanDomain where
  | deusW
  | animaConiunctaW
  | animaSeparataW
  | animaBeataW
  | homoPrimusW
  | mulierPrimaW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q89_Q92_DeHomineState, RespondeoBody M := by
  let ont : OntologiaPrima HumanDomain := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | _ => .substantiaCompositaRationalis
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
      | animaConiunctaW => cases hx
      | animaSeparataW => cases hx
      | animaBeataW => cases hx
      | homoPrimusW => cases hx
      | mulierPrimaW => cases hx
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
  let M : I_Q89_Q92_DeHomineState := {
    ip := defaultIP
    U := HumanDomain
    ontologia := ont
    ordoModalis := ordM
    distinctioActus := ⟨fun _ _ => True, fun a b => a ≠ b⟩
    mediumAnimaeSeparatae := ⟨.animaSeparataW, ⟨"speciesParticipataExLumineDivino"⟩⟩
    deus := .deusW
    animaConiuncta := .animaConiunctaW
    animaSeparata := .animaSeparataW
    animaBeata := .animaBeataW
    homoPrimus := .homoPrimusW
    mulierPrima := .mulierPrimaW
    intelligereSinePhantasmatibus :=
      ⟨fun _ => False, fun r x => x = .animaSeparataW ∧ r = .inStatuSeparationis⟩
    cognitioNaturaliumAnimaeSeparatae :=
      ⟨fun _ => False, fun r x => x = .animaSeparataW ∧ r = .cognitioConfusaInCommuni⟩
    cognitioActuumVivorum :=
      ⟨fun _ => False, fun r x => x = .animaBeataW ∧ r = .secundumGloriamEtRevelationem⟩
    dispositioCorporisHumani :=
      ⟨fun _ => False, fun r x => x = .homoPrimusW ∧ r = .secundumOrdinemAdAnimamRationalem⟩
    productioMulierisOccasionata :=
      ⟨fun _ => False, fun r x => x = .mulierPrimaW ∧ r = .secundumNaturamParticularem⟩
    subiectioMulieris :=
      ⟨fun _ => False, fun r x => x = .mulierPrimaW ∧ r = .oeconomicaVelCivilisAdBonum⟩
    hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
    hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
    hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
    replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    animaSeparataPotestIntelligere := True
    modusOperandiSequiturModumEssendi := True
    naturaAnimaeInvariataInSeparatione := True
    unioCorporisPerSeNonPerAccidens := True
    intelligerePerPhantasmataNaturale := True
    intelligerePerSpeciesParticipatasExLumineDivino := True
    animaSeparataNihilOmninoIntelligit := False
    unioCorporisPropterMeliusAnimae := True
    animaSeparataIntelligitSeipsamPerSeipsam := True
    animaSeparataPerfecteCognoscitAliasAnimasSeparatas := True
    animaSeparataImperfecteCognoscitAngelosNaturaliter := True
    animaSeparataPerfecteCognoscitAngelosNaturaliter := False
    modusSubstantiaeAnimaeInfraAngelum := True
    ultimaFelicitasInSolaCognitioneAngelorum := False
    animaSeparataCognoscitOmniaNaturaliaInCommuni := True
    animaSeparataCognoscitOmniaNaturaliaProprie := False
    angeliCognoscuntOmniaNaturaliaPerfectePerSpecies := True
    studiumHicAcquisitumFrustraEst := False
    animaSeparataCognoscitAliquaSingularia := True
    animaSeparataCognoscitOmniaSingulariaPraesentia := False
    cognitioSingulariumDeterminaturPerHabitudinem := True
    receptumInAliquoSecundumModumRecipientis := True
    intellectusDirectePerAbstractionemCognoscitSingularia := False
    habitusScientiaeRemanetInIntellectuPossibili := True
    habitusScientiaeFormaliterInIntellectuMaterialiterInSensu := True
    habitusSensitivusRemanetInAnimaSeparata := False
    intellectusPossibilisLocusSpecierumIncorruptibilis := True
    speciesIntelligibilesCorruptibilesPerContrarium := False
    actusScientiaeAcquisitaeRemanetSecundumSpeciem := True
    actusScientiaeAcquisitaeRemanetSecundumEundemModum := False
    speciesActusExObiectoEtModusExVirtuteAgentis := True
    animaSeparataUtiPotestHabituScientiaeAcquisitae := True
    distantiaLocalisImpeditCognitionemAnimaeSeparatae := False
    lumenDivinumAequaliterSeHabetAdPropinquumEtDistans := True
    cognitioAnimaeSeparataeFitPerAbstractionemASensibilibus := False
    distantiaTemporisFuturaNonSuntEntiaInActu := True
    animaeSeparataeNaturaliterCognoscuntQuaeHicAguntur := False
    animaeMortuorumSegregataeAConversationeViventium := True
    animaeBeatorumVidentesDeumProbabiliusCognoscuntHicActa := True
    curaDeViventibusExigitCognitionemPraesentium := False
    animaHumanaFactaEstNonDeSubstantiaDei := True
    animaEstDeSubstantiaDei := False
    animaQuandoqueInPotentiaEtDiversasPotentiasHabet := True
    solusDeusActusPurusSinePotentiaEtDiversitate := True
    animaEstEnsPerParticipationemNonSuumEsse := True
    animaRationalisProduciturPerCreationem := True
    animaEduciturDePotentiaMateriae := False
    animaEstFormaSubsistensCuiProprieCompetitEsse := True
    accidensEtFormaNonSubsistensProprieFiuntPerSe := False
    animaFactaExMateriaCorporaliVelSpirituali := False
    animaRationalisProduciturImmediateADeo := True
    animaProduciturMediantibusAngelis := False
    solusDeusPotestCreareSinePraesupposito := True
    agensSecundumAgitTransmutandoPraesuppositum := True
    animaHumanaCreataSimulCumCorpore := True
    animaHumanaProductaAnteCorpus := False
    animaParsHumanaeNaturaeFormaCorporis := True
    animaHabetPerfectionemNaturalemSineCorpore := False
    deusInstituitResInPerfectoStatuNaturae := True
    corpusPrimiHominisFormatumExLimoTerrae := True
    corpusPrimiHominisFormatumExNihilo := False
    corpusHumanumExQuintaEssentiaMaterialiter := False
    homoMinorMundusMediumInterSpiritualiaEtCorporalia := True
    tactusFundamentumAliorumSensuumExigitAequalemComplexionem := True
    primaFormatioCorporisHumaniImmediateADeo := True
    primaFormatioCorporisHumaniPerVirtutemCreatam := False
    formaMaterialisPerSeFitSineComposito := False
    agensDebetEsseSimileEffectui := True
    angeliPossuntFormareCorpusSineSeminibus := False
    solusDeusProducitMateriamEtFormamSinePraecedentiForma := True
    corpusHumanumOptimeDispositumProFineSuo := True
    corpusHumanumOptimeDispositumSimpliciterAbsqueDefectu := False
    finisProximusCorporisAnimaRationalisEtOperationesEius := True
    staturaRectaEtManusOrganumOrganorumConveniuntRationi := True
    productioCorporisConvenienterInScripturaDescribitur := True
    specialisModusLoquendiPropterDignitatemImaginisDei := True
    faciamusHominemDictumAdAngelos := False
    spiraculumVitaeEstAnimaFormaCorporis := True
    corpusPrimiHominisPriusTemporeSineAnimaFormatum := False
    mulierDebuitProduciInPrimaRerumProductione := True
    mulierFactaInAdiutoriumGenerationis := True
    distinctioSexuumInHominePropterNobiliusOpusIntelligendi := True
    mulierOccasionataSecundumNaturamUniversalem := False
    subiectioServilisAntePeccatum := False
    mulierConveniensFieriDeViro := True
    primusHomoPrincipiumTotiusSpecieiAdSimilitudinemDei := True
    commansioPerTotamVitamEtVitaDomestica := True
    significatioSacramentalisEcclesiaeExChristo := True
    evaFuitFiliaAdaePerGenerationemNaturalem := False
    mulierConvenienterFormataDeCostaViri := True
    significatioSocialisConiunctionisNecDominatioNecDespectio := True
    sacramentumFluxusSanguinisEtAquaeExLatereChristi := True
    multiplicatioMateriaeAbsqueRarefactioneVelAdditione := False
    dolorInSeparationeCostaeAntePeccatum := False
    mulierFormataImmediateADeo := True
    mulierFormataPerAngelosVelNaturalemGenerationem := False
    generatioNaturalisHominisExDeterminatoSemine := True
    solusDeusAuctorNaturaeOperaturPraeterNaturam := True
    corpusMulierisPraeextititInRationibusCausalibusPassive := True
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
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
    · intro _ _ _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide⟩
  · -- CoreQ89_DeCognitioneAnimaeSeparatae
    exact ⟨⟨rfl, rfl, rfl, trivial, trivial, trivial, trivial, trivial, trivial, id, trivial, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, trivial, id, trivial, id⟩,
      ⟨trivial, id, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, id, trivial, trivial, id⟩,
      ⟨trivial, trivial, id, trivial, id⟩,
      ⟨trivial, by decide, trivial, id, trivial, trivial⟩,
      ⟨id, trivial, id, trivial⟩,
      ⟨id, trivial, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩⟩
  · -- CoreQ90_DeProductioneAnimae
    exact ⟨⟨rfl, rfl, id, trivial, trivial, id, trivial, trivial, trivial⟩,
      ⟨trivial, id, trivial, id, id⟩,
      ⟨trivial, id, trivial, trivial⟩,
      ⟨trivial, id, trivial, id, trivial⟩⟩
  · -- CoreQ91_DeProductioneCorporisPrimiHominis
    exact ⟨⟨trivial, id, id, trivial, trivial⟩,
      ⟨trivial, id, id, trivial, id, trivial⟩,
      ⟨trivial, trivial, id, trivial, trivial, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, id, trivial, id⟩⟩
  · -- CoreQ92_DeProductioneMulieris
    exact ⟨⟨trivial, trivial, trivial, id, id, (fun h => by cases h), ⟨rfl, rfl⟩, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, id⟩,
      ⟨trivial, trivial, trivial, trivial, id, id⟩,
      ⟨trivial, id, trivial, trivial, trivial⟩⟩

/-- Metaphysical independence: `RespondeoBody` and flagged `thm_I_q91_a1` / `thm_I_q91_a2` remain satisfiable even when `IP-PHYS-0891` fails under `ModernDetachedCosmology`. -/
theorem respondeoBody_independent_of_phys_cosmology :
    (∃ M : I_Q89_Q92_DeHomineState, RespondeoBody M ∧
      M.corpusPrimiHominisFormatumExLimoTerrae ∧
      M.primaFormatioCorporisHumaniImmediateADeo) ∧
    ¬ @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine.ip_phys_0891_elementa_caelestia_et_generatio_aequivoca
      ModernDetachedCosmology detachedPhysIP := by
  rcases respondeoBody_consistent with ⟨M, hB⟩
  exact ⟨⟨M, hB, (thm_I_q91_a1 M hB).1, (thm_I_q91_a2 M hB).1⟩,
    core_ip_independent_of_phys_cosmology.2⟩

end FormalSumma.Adjudicated.I_Q89_Q92_DeHomine
