import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q41_Q45_DeCaritate

/-!
@provenance st_id="II-II.q41.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "Pax", "BonumCommune", "Iustitia", "Intentio", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "StatusViae", "Motus", "Ratio", "Virtus", "Natura", "Gratia", "Beatitudo"]
@english_summary "Adjudicated formalization for ST II-II qq. 41-45 (De Caritate: rixa, seditio, scandalum, praecepta caritatis, donum sapientiae), covering all 26 articles, explicit ImplicitPremises (IP-0411..IP-0451) integration without PhysicalCosmology leakage, and many-to-many Disputatio resolution theorems including all 6 non-bijective articles."
-/
namespace FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q41_Q45_DeCaritate

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Subject or act-locus evaluated across `II-II` qq. 41-45 (strife, sedition, scandal, precepts, wisdom). -/
inductive LocusDeCaritate where
  | invasorIniustus
  | defensioModerata
  | auctoritasPublica
  | seditioCivica
  | schismaEcclesiasticum
  | perturbatioTyrannidis
  | scandalumActivumPerSe
  | scandalumActivumPerAccidens
  | scandalumPassivum
  | virPerfectus
  | sapientiaDonum
  | intellectusSpeculativus
  | intellectusPracticus
  deriving DecidableEq, Repr

/-- Abstract civic action carrier for `Lex` instantiation in `q. 42`. -/
inductive ActusCivilis where
  | defensioBoniCommunis
  | concitatioSeditionis
  | coercitioTyranni
  deriving DecidableEq, Repr

/-- Subiectum and faculty specification for the gift of wisdom (`q. 45`, aa. 2-3). -/
inductive FacultasSapientiae where
  | intellectus
  | voluntas
  | appetitusInferior
  | visExecutivaExterior
  deriving DecidableEq, Repr

/-- Distinct severity grades of sin and innocence in strife and scandal (`q. 41`, a. 1; `q. 43`, a. 4). -/
inductive GradusCulpae where
  | sinePeccato
  | peccatumVeniale
  | peccatumMortale
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q41_a1 : ArticulusId := ⟨"II-II.q41.a1"⟩
def id_II_II_q41_a2 : ArticulusId := ⟨"II-II.q41.a2"⟩

def id_II_II_q42_a1 : ArticulusId := ⟨"II-II.q42.a1"⟩
def id_II_II_q42_a2 : ArticulusId := ⟨"II-II.q42.a2"⟩

def id_II_II_q43_a1 : ArticulusId := ⟨"II-II.q43.a1"⟩
def id_II_II_q43_a2 : ArticulusId := ⟨"II-II.q43.a2"⟩
def id_II_II_q43_a3 : ArticulusId := ⟨"II-II.q43.a3"⟩
def id_II_II_q43_a4 : ArticulusId := ⟨"II-II.q43.a4"⟩
def id_II_II_q43_a5 : ArticulusId := ⟨"II-II.q43.a5"⟩
def id_II_II_q43_a6 : ArticulusId := ⟨"II-II.q43.a6"⟩
def id_II_II_q43_a7 : ArticulusId := ⟨"II-II.q43.a7"⟩
def id_II_II_q43_a8 : ArticulusId := ⟨"II-II.q43.a8"⟩

def id_II_II_q44_a1 : ArticulusId := ⟨"II-II.q44.a1"⟩
def id_II_II_q44_a2 : ArticulusId := ⟨"II-II.q44.a2"⟩
def id_II_II_q44_a3 : ArticulusId := ⟨"II-II.q44.a3"⟩
def id_II_II_q44_a4 : ArticulusId := ⟨"II-II.q44.a4"⟩
def id_II_II_q44_a5 : ArticulusId := ⟨"II-II.q44.a5"⟩
def id_II_II_q44_a6 : ArticulusId := ⟨"II-II.q44.a6"⟩
def id_II_II_q44_a7 : ArticulusId := ⟨"II-II.q44.a7"⟩
def id_II_II_q44_a8 : ArticulusId := ⟨"II-II.q44.a8"⟩

def id_II_II_q45_a1 : ArticulusId := ⟨"II-II.q45.a1"⟩
def id_II_II_q45_a2 : ArticulusId := ⟨"II-II.q45.a2"⟩
def id_II_II_q45_a3 : ArticulusId := ⟨"II-II.q45.a3"⟩
def id_II_II_q45_a4 : ArticulusId := ⟨"II-II.q45.a4"⟩
def id_II_II_q45_a5 : ArticulusId := ⟨"II-II.q45.a5"⟩
def id_II_II_q45_a6 : ArticulusId := ⟨"II-II.q45.a6"⟩

def ratio_RepellendiIniuriam      : Ratio := ⟨"solo animo repellendi iniuriam cum debita moderatione"⟩
def ratio_InordinataPerturbatio   : Ratio := ⟨"quando multitudo maius detrimentum patitur"⟩
def ratio_NecessitasConditionata  : Ratio := ⟨"secundum praescientiam vel conditionem hominum"⟩
def ratio_ImpletioInVia           : Ratio := ⟨"habitualiter et imperfecte in via"⟩
def ratio_ProximusSimiliter       : Ratio := ⟨"similiter non aequaliter"⟩
def ratio_SapientiaSimpliciter    : Ratio := ⟨"per causam altissimam simpliciter quae est Deus"⟩

/-! ### Canonical Domain State (`II_II_Q41_Q45_DeCaritateState`) -/

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "BonumCommune", "Iustitia", "Simpliciter", "SecundumQuid", "StatusViae"]
@english_summary "Open record state for ST II-II qq. 41-45 unifying explicit ImplicitPremises (IP-0411..IP-0451), Kernel interfaces, doctrinal propositions for all 26 articles, and the many-to-many Disputatio resolution graph. Free of PhysicalCosmology."
-/
structure II_II_Q41_Q45_DeCaritateState where
  -- Explicit unstated bridge premises (IP-0411..IP-0451; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q41_Q45_DeCaritate.ImplicitPremisesII_II_Q41_Q45_DeCaritate

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  lexCivilis                : Lex ActusCivilis
  qualDefensioRixae         : QualifiedPred LocusDeCaritate Ratio
  qualSeditioContraTyrannum : QualifiedPred LocusDeCaritate Ratio
  qualImpletioPraecepti     : QualifiedPred StatusViae Ratio
  distSeditioEtSchisma      : DistinctioReEtRatione LocusDeCaritate
  distSapientiaEtCaritas    : DistinctioReEtRatione FacultasSapientiae
  causalitasIraeInRixa      : CausalitasModus
  causalitasGloriaInRixa    : CausalitasModus
  causalitasScandaliPerSe   : CausalitasModus
  subiectumSapientiae       : FacultasSapientiae
  causaSapientiaeInVoluntate : FacultasSapientiae
  statusImpletionisPerfectae : StatusViae
  genusDefensionisPublicae  : GenusActus

  -- Core doctrinal state: Quaestio 41 (De Rixa)
  -- a1: Whether strife is always a sin?
  rixaEstContradictioInFactis             : Prop
  rixaSemperImportatPeccatum              : Prop
  rixaInInvasoreIniustoMortale            : Prop
  defensioModerataSinePeccato             : Prop
  defensioCumLeviExcessuVeniale           : Prop
  defensioObfirmataAdOccidendumMortale    : Prop
  auctoritasPublicaNonRixatur             : Prop
  -- a2: Whether strife is a daughter of anger?
  rixaProprieFiliaIrae                    : Prop
  rixaIntenditLaesionemScientiEtRepugnanti : Prop
  rixaPropriusEffectusOdii                : Prop
  rixaDirecteFiliaInanisGloriae           : Prop
  concupiscentiaRadixRemotaIrae           : Prop

  -- Core doctrinal state: Quaestio 42 (De Seditione)
  -- a1: Whether sedition is a special sin?
  seditioEstSpecialePeccatum              : Prop
  seditioInterPartesUniusMultitudinis     : Prop
  seditioIncluditPraeparationemAdPugnam   : Prop
  seditioOpponiturUnitatiEtPaciMultitudinis : Prop
  -- a2: Whether sedition is always a mortal sin?
  seditioExGenereEstPeccatumMortale       : Prop
  seditioOpponiturIustitiaeEtBonoCommuni  : Prop
  defensoresBoniCommunisNonSuntSeditiosi  : Prop
  perturbatioTyrannidisEstSeditioSimpliciter : Prop
  tyrannusMagisEstSeditiosus              : Prop

  -- Core doctrinal state: Quaestio 43 (De Scandalo)
  -- a1: Definition of scandal
  scandalumEstDictumVelFactumMinusRectum  : Prop
  scandalumPraebetOccasionemRuinae        : Prop
  cogitatioOccultaEstScandalum            : Prop
  minusRectumIncluditSpeciemMali          : Prop
  occasioSignificatCausamImperfectam      : Prop
  -- a2: Whether scandal is a sin?
  scandalumPassivumSemperPeccatumInPatiente : Prop
  passivumSinePeccatoAgentisPossibile     : Prop
  scandalumActivumSemperPeccatumInAgente  : Prop
  activumSinePeccatoAlteriusPossibile    : Prop
  necessitasScandaliEstAbsoluta           : Prop
  -- a3: Whether scandal is a special sin?
  scandalumPassivumEstSpecialePeccatum    : Prop
  scandalumActivumPerAccidensEstSpeciale  : Prop
  scandalumActivumPerSeEstSpecialePeccatum : Prop
  scandalumActivumOpponiturCorrectioni    : Prop
  -- a4: Whether scandal is a mortal sin?
  scandalumPassivumVenialeVelMortale      : Prop
  scandalumActivumPerAccidensVenialeVelMortale : Prop
  scandalumActivumPerSeMortaleInGravi     : Prop
  scandalumActivumPerSeVenialePossibile   : Prop
  scandalumSemperEstPeccatumMortale       : Prop
  -- a5: Passive scandal in the perfect
  scandalumPassivumProprieInPerfectis     : Prop
  perfectiFirmiterInhaerentDeo            : Prop
  appropinquatioAdScandalumVenialis       : Prop
  -- a6: Active scandal in the perfect
  scandalumActivumProprieInPerfectis      : Prop
  perfectiOrdinantActusSecundumRationem   : Prop
  venialiaPerfectorumLeviaSineScandalo    : Prop
  -- a7: Spiritual goods vs. scandal
  nihilCumScandaloActivoFaciendum         : Prop
  spiritualiaNecessariaNonDimittenda      : Prop
  spiritualiaDimittendaPropterMalitiam    : Prop
  spiritualiaDifferendaPropterPusillos    : Prop
  -- a8: Temporal goods vs. scandal
  temporaliaCommissaAliisNonDimittenda    : Prop
  temporaliaPropriaDimittendaPropterPusillos : Prop
  temporaliaDimittendaPropterMalitiam     : Prop

  -- Core doctrinal state: Quaestio 44 (De Praeceptis Caritatis)
  -- a1: Precepts about charity
  praeceptumImportatRationemDebiti        : Prop
  finisVitaeSpiritualisEstCaritas         : Prop
  maximeDandaSuntPraeceptaDeCaritate      : Prop
  praeceptumCaritatisRepugnatLibertati    : Prop
  praeceptaDecalogiOrdinanturAdCaritatem  : Prop
  -- a2: Two precepts of charity
  dilectioDeiEstFinisDilectionisProximi   : Prop
  duoPraeceptaCaritatisExpliciteDanda     : Prop
  unumPraeceptumSineAlteroSufficit        : Prop
  -- a3: Sufficiency of the two precepts
  duoPraeceptaCaritatisSufficiunt         : Prop
  dilectioSuiEtCorporisOrdinaturPerDeumEtProximum : Prop
  praeceptaNegativaEtAliiActusIncludunturVirtute : Prop
  -- a4: Loving God with one's whole heart
  totalitasDilectionisDeiCaditSubPraecepto : Prop
  modusPropriaeVirtutisInPraecepto        : Prop
  habitualisTotalitasInViaNonTolliturVeniali : Prop
  -- a5: Addition of whole soul, mind, strength
  quattuorPrincipiaAdDeumOrdinata         : Prop
  corSignificatVoluntatemUtPrincipium     : Prop
  -- a6: Fulfillment in this life
  impletioPerfectaInPatria                : Prop
  impletioPerfectaInVia                   : Prop
  impletioImperfectaPossibilisInVia       : Prop
  -- a7: Precept of love of neighbor
  praeceptumProximiIndicatRationemEtModum : Prop
  diligereProximumAequaliterSibi          : Prop
  diligereProximumSimiliterSibi           : Prop
  -- a8: Order of charity under the precept
  ordoCaritatisPertinetAdRationemVirtutis : Prop
  ordoCaritatisCaditSubPraecepto          : Prop

  -- Core doctrinal state: Quaestio 45 (De Dono Sapientiae)
  -- a1: Wisdom among the gifts of the Holy Ghost
  sapientiaEstDonumSpiritusSancti         : Prop
  sapiensSimpliciterIudicatPerDeum        : Prop
  sapientiaDonumPraesupponitFidem         : Prop
  -- a2: Subject of wisdom
  sapientiaIudicatPerConnaturalitatem     : Prop
  sapientiaEssentiaInIntellectu           : Prop
  sapientiaCausaInVoluntatePerCaritatem   : Prop
  -- a3: Speculative and practical
  sapientiaEstSpeculativaEtPractica       : Prop
  sapientiaEstSpeculativaTantum           : Prop
  superiorRatioConspicitEtConsulit        : Prop
  -- a4: Wisdom incompatible with mortal sin
  sapientiaDonumPraesupponitCaritatem     : Prop
  sapientiaDonumCumPeccatoMortali         : Prop
  sapientiaAcquisitaCumPeccatoMortali     : Prop
  -- a5: Wisdom in all who have grace
  sapientiaNecessariaAdSalutemInOmnibusGratiamHabentibus : Prop
  altiorGradusSapientiaeCommunisOmnibus   : Prop
  habitusSineActuInAmentibusEtPueris      : Prop
  -- a6: Seventh beatitude
  septimaBeatitudoRespondetSapientiae     : Prop
  paxEstTranquillitasOrdinisPerSapientiam : Prop
  filiatioDeiPerSapientiamGenitam         : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra         : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 26 Articles, Including 6 Non-Bijective) -/

/-- Non-bijective Disputatio predicate for `II-II.q41.a1`
(`RES_1->OBJ_1:distinguishedSecundumQuid`, `RES_2->OBJ_1:refutedPremise`, `RES_3->OBJ_3:refutedPremise`, `DirectResp: OBJ_2`). -/
def disputatio_q41_a1 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q41_a1 ∧
  M.numObiectiones id_II_II_q41_a1 = 3 ∧
  M.numSedContra id_II_II_q41_a1 = 1 ∧
  M.numResponsiones id_II_II_q41_a1 = 3 ∧
  M.directeResponsus id_II_II_q41_a1 2 ∧
  M.resolvit id_II_II_q41_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q41_a1 2 1 .refutedPremise ∧
  M.resolvit id_II_II_q41_a1 3 3 .refutedPremise

def disputatio_q41_a2 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q41_a2 = 5 ∧
  M.numSedContra id_II_II_q41_a2 = 1 ∧
  M.numResponsiones id_II_II_q41_a2 = 5 ∧
  M.resolvit id_II_II_q41_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q41_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q41_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q41_a2 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q41_a2 5 5 .refutedPremise

def disputatio_q42_a1 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q42_a1 = 3 ∧
  M.numSedContra id_II_II_q42_a1 = 1 ∧
  M.numResponsiones id_II_II_q42_a1 = 3 ∧
  M.resolvit id_II_II_q42_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q42_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q42_a1 3 3 .refutedPremise

def disputatio_q42_a2 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q42_a2 = 3 ∧
  M.numSedContra id_II_II_q42_a2 = 1 ∧
  M.numResponsiones id_II_II_q42_a2 = 3 ∧
  M.resolvit id_II_II_q42_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q42_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q42_a2 3 3 .refutedPremise

def disputatio_q43_a1 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q43_a1 = 5 ∧
  M.numSedContra id_II_II_q43_a1 = 1 ∧
  M.numResponsiones id_II_II_q43_a1 = 5 ∧
  M.resolvit id_II_II_q43_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q43_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q43_a1 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q43_a1 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q43_a1 5 5 .refutedPremise

def disputatio_q43_a2 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q43_a2 = 3 ∧
  M.numSedContra id_II_II_q43_a2 = 1 ∧
  M.numResponsiones id_II_II_q43_a2 = 3 ∧
  M.resolvit id_II_II_q43_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q43_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q43_a2 3 3 .refutedPremise

def disputatio_q43_a3 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q43_a3 = 3 ∧
  M.numSedContra id_II_II_q43_a3 = 1 ∧
  M.numResponsiones id_II_II_q43_a3 = 3 ∧
  M.resolvit id_II_II_q43_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q43_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q43_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q43.a4`
(`3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q43_a4 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q43_a4 ∧
  M.numObiectiones id_II_II_q43_a4 = 3 ∧
  M.numSedContra id_II_II_q43_a4 = 1 ∧
  M.numResponsiones id_II_II_q43_a4 = 0 ∧
  M.directeResponsus id_II_II_q43_a4 1 ∧
  M.directeResponsus id_II_II_q43_a4 2 ∧
  M.directeResponsus id_II_II_q43_a4 3

def disputatio_q43_a5 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q43_a5 = 3 ∧
  M.numSedContra id_II_II_q43_a5 = 1 ∧
  M.numResponsiones id_II_II_q43_a5 = 3 ∧
  M.resolvit id_II_II_q43_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q43_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q43_a5 3 3 .refutedPremise

def disputatio_q43_a6 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q43_a6 = 3 ∧
  M.numSedContra id_II_II_q43_a6 = 1 ∧
  M.numResponsiones id_II_II_q43_a6 = 3 ∧
  M.resolvit id_II_II_q43_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q43_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q43_a6 3 3 .refutedPremise

def disputatio_q43_a7 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q43_a7 = 5 ∧
  M.numSedContra id_II_II_q43_a7 = 1 ∧
  M.numResponsiones id_II_II_q43_a7 = 5 ∧
  M.resolvit id_II_II_q43_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q43_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q43_a7 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q43_a7 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q43_a7 5 5 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q43.a8`
(`5 OBJ, 1 SC, 4 RES; RES_1->OBJ_2..RES_4->OBJ_5; DirectResp: OBJ_1`). -/
def disputatio_q43_a8 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q43_a8 ∧
  M.numObiectiones id_II_II_q43_a8 = 5 ∧
  M.numSedContra id_II_II_q43_a8 = 1 ∧
  M.numResponsiones id_II_II_q43_a8 = 4 ∧
  M.directeResponsus id_II_II_q43_a8 1 ∧
  M.resolvit id_II_II_q43_a8 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q43_a8 2 3 .refutedPremise ∧
  M.resolvit id_II_II_q43_a8 3 4 .refutedPremise ∧
  M.resolvit id_II_II_q43_a8 4 5 .refutedPremise

def disputatio_q44_a1 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q44_a1 = 3 ∧
  M.numSedContra id_II_II_q44_a1 = 1 ∧
  M.numResponsiones id_II_II_q44_a1 = 3 ∧
  M.resolvit id_II_II_q44_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q44_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q44_a1 3 3 .refutedPremise

def disputatio_q44_a2 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q44_a2 = 4 ∧
  M.numSedContra id_II_II_q44_a2 = 1 ∧
  M.numResponsiones id_II_II_q44_a2 = 4 ∧
  M.resolvit id_II_II_q44_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q44_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q44_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q44_a2 4 4 .refutedPremise

def disputatio_q44_a3 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q44_a3 = 3 ∧
  M.numSedContra id_II_II_q44_a3 = 1 ∧
  M.numResponsiones id_II_II_q44_a3 = 3 ∧
  M.resolvit id_II_II_q44_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q44_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q44_a3 3 3 .refutedPremise

def disputatio_q44_a4 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q44_a4 = 3 ∧
  M.numSedContra id_II_II_q44_a4 = 1 ∧
  M.numResponsiones id_II_II_q44_a4 = 3 ∧
  M.resolvit id_II_II_q44_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q44_a4 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q44_a4 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q44.a5`
(`3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q44_a5 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q44_a5 ∧
  M.numObiectiones id_II_II_q44_a5 = 3 ∧
  M.numSedContra id_II_II_q44_a5 = 1 ∧
  M.numResponsiones id_II_II_q44_a5 = 0 ∧
  M.directeResponsus id_II_II_q44_a5 1 ∧
  M.directeResponsus id_II_II_q44_a5 2 ∧
  M.directeResponsus id_II_II_q44_a5 3

def disputatio_q44_a6 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q44_a6 = 3 ∧
  M.numSedContra id_II_II_q44_a6 = 1 ∧
  M.numResponsiones id_II_II_q44_a6 = 3 ∧
  M.resolvit id_II_II_q44_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q44_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q44_a6 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q44.a7`
(`3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q44_a7 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q44_a7 ∧
  M.numObiectiones id_II_II_q44_a7 = 3 ∧
  M.numSedContra id_II_II_q44_a7 = 1 ∧
  M.numResponsiones id_II_II_q44_a7 = 0 ∧
  M.directeResponsus id_II_II_q44_a7 1 ∧
  M.directeResponsus id_II_II_q44_a7 2 ∧
  M.directeResponsus id_II_II_q44_a7 3

def disputatio_q44_a8 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q44_a8 = 3 ∧
  M.numSedContra id_II_II_q44_a8 = 1 ∧
  M.numResponsiones id_II_II_q44_a8 = 3 ∧
  M.resolvit id_II_II_q44_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q44_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q44_a8 3 3 .refutedPremise

def disputatio_q45_a1 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q45_a1 = 3 ∧
  M.numSedContra id_II_II_q45_a1 = 1 ∧
  M.numResponsiones id_II_II_q45_a1 = 3 ∧
  M.resolvit id_II_II_q45_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q45_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q45_a1 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q45.a2`
(`3 OBJ, 1 SC, 2 RES; RES_1->OBJ_1:refutedPremise, RES_2->OBJ_3:distinguishedSecundumQuid; DirectResp: OBJ_2`). -/
def disputatio_q45_a2 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q45_a2 ∧
  M.numObiectiones id_II_II_q45_a2 = 3 ∧
  M.numSedContra id_II_II_q45_a2 = 1 ∧
  M.numResponsiones id_II_II_q45_a2 = 2 ∧
  M.directeResponsus id_II_II_q45_a2 2 ∧
  M.resolvit id_II_II_q45_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q45_a2 2 3 .distinguishedSecundumQuid

def disputatio_q45_a3 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q45_a3 = 3 ∧
  M.numSedContra id_II_II_q45_a3 = 1 ∧
  M.numResponsiones id_II_II_q45_a3 = 3 ∧
  M.resolvit id_II_II_q45_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q45_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q45_a3 3 3 .refutedPremise

def disputatio_q45_a4 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q45_a4 = 3 ∧
  M.numSedContra id_II_II_q45_a4 = 1 ∧
  M.numResponsiones id_II_II_q45_a4 = 3 ∧
  M.resolvit id_II_II_q45_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q45_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q45_a4 3 3 .refutedPremise

def disputatio_q45_a5 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q45_a5 = 3 ∧
  M.numSedContra id_II_II_q45_a5 = 1 ∧
  M.numResponsiones id_II_II_q45_a5 = 3 ∧
  M.resolvit id_II_II_q45_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q45_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q45_a5 3 3 .refutedPremise

def disputatio_q45_a6 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q45_a6 = 3 ∧
  M.numSedContra id_II_II_q45_a6 = 1 ∧
  M.numResponsiones id_II_II_q45_a6 = 3 ∧
  M.resolvit id_II_II_q45_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q45_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q45_a6 3 3 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit `IP-0411`..`IP-0451` conjunction for `II_II_Q41_Q45_DeCaritate`. -/
def body_implicit_premises (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.ip.ip_0411_intentio_et_causalitas_rixae ∧
  M.ip.ip_0421_unitas_multitudinis_et_bonum_commune ∧
  M.ip.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum ∧
  M.ip.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
  M.ip.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis

/-- Core doctrinal conjunction for `ST II-II, q. 41` (aa. 1-2: De Rixa). -/
def body_q41 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  (M.rixaEstContradictioInFactis ∧
   M.rixaSemperImportatPeccatum ∧
   M.rixaInInvasoreIniustoMortale ∧
   M.defensioModerataSinePeccato ∧
   M.defensioCumLeviExcessuVeniale ∧
   M.defensioObfirmataAdOccidendumMortale ∧
   M.auctoritasPublicaNonRixatur ∧
   M.genusDefensionisPublicae = .actusHumanus ∧
   ¬ M.qualDefensioRixae.simpliciter .defensioModerata ∧
   M.qualDefensioRixae.secundumQuid ratio_RepellendiIniuriam .defensioModerata) ∧
  (M.rixaProprieFiliaIrae ∧
   M.rixaIntenditLaesionemScientiEtRepugnanti ∧
   ¬ M.rixaPropriusEffectusOdii ∧
   ¬ M.rixaDirecteFiliaInanisGloriae ∧
   M.concupiscentiaRadixRemotaIrae ∧
   M.causalitasIraeInRixa = .perSe ∧
   M.causalitasGloriaInRixa = .perAccidens)

/-- Core doctrinal conjunction for `ST II-II, q. 42` (aa. 1-2: De Seditione). -/
def body_q42 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  (M.seditioEstSpecialePeccatum ∧
   M.seditioInterPartesUniusMultitudinis ∧
   M.seditioIncluditPraeparationemAdPugnam ∧
   M.seditioOpponiturUnitatiEtPaciMultitudinis ∧
   ¬ M.distSeditioEtSchisma.idemRe .seditioCivica .schismaEcclesiasticum ∧
   M.distSeditioEtSchisma.differensRatione .seditioCivica .schismaEcclesiasticum) ∧
  (M.seditioExGenereEstPeccatumMortale ∧
   M.seditioOpponiturIustitiaeEtBonoCommuni ∧
   M.defensoresBoniCommunisNonSuntSeditiosi ∧
   ¬ M.perturbatioTyrannidisEstSeditioSimpliciter ∧
   M.tyrannusMagisEstSeditiosus ∧
   estLexVera M.lexCivilis ∧
   ¬ M.qualSeditioContraTyrannum.simpliciter .perturbatioTyrannidis ∧
   M.qualSeditioContraTyrannum.secundumQuid ratio_InordinataPerturbatio .perturbatioTyrannidis)

/-- Core doctrinal conjunction for `ST II-II, q. 43` (aa. 1-8: De Scandalo). -/
def body_q43 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  -- a1
  (M.scandalumEstDictumVelFactumMinusRectum ∧
   M.scandalumPraebetOccasionemRuinae ∧
   ¬ M.cogitatioOccultaEstScandalum ∧
   M.minusRectumIncluditSpeciemMali ∧
   M.occasioSignificatCausamImperfectam ∧
   M.causalitasScandaliPerSe = .perSe) ∧
  -- a2
  (M.scandalumPassivumSemperPeccatumInPatiente ∧
   M.passivumSinePeccatoAgentisPossibile ∧
   M.scandalumActivumSemperPeccatumInAgente ∧
   M.activumSinePeccatoAlteriusPossibile ∧
   ¬ M.necessitasScandaliEstAbsoluta ∧
   ¬ M.ordoModalis.necessariumAbsolute M.scandalumActivumSemperPeccatumInAgente) ∧
  -- a3
  (¬ M.scandalumPassivumEstSpecialePeccatum ∧
   ¬ M.scandalumActivumPerAccidensEstSpeciale ∧
   M.scandalumActivumPerSeEstSpecialePeccatum ∧
   M.scandalumActivumOpponiturCorrectioni) ∧
  -- a4
  (M.scandalumPassivumVenialeVelMortale ∧
   M.scandalumActivumPerAccidensVenialeVelMortale ∧
   M.scandalumActivumPerSeMortaleInGravi ∧
   M.scandalumActivumPerSeVenialePossibile ∧
   ¬ M.scandalumSemperEstPeccatumMortale) ∧
  -- a5
  (¬ M.scandalumPassivumProprieInPerfectis ∧
   M.perfectiFirmiterInhaerentDeo ∧
   M.appropinquatioAdScandalumVenialis) ∧
  -- a6
  (¬ M.scandalumActivumProprieInPerfectis ∧
   M.perfectiOrdinantActusSecundumRationem ∧
   M.venialiaPerfectorumLeviaSineScandalo) ∧
  -- a7
  (M.nihilCumScandaloActivoFaciendum ∧
   M.spiritualiaNecessariaNonDimittenda ∧
   ¬ M.spiritualiaDimittendaPropterMalitiam ∧
   M.spiritualiaDifferendaPropterPusillos) ∧
  -- a8
  (M.temporaliaCommissaAliisNonDimittenda ∧
   M.temporaliaPropriaDimittendaPropterPusillos ∧
   ¬ M.temporaliaDimittendaPropterMalitiam)

/-- Core doctrinal conjunction for `ST II-II, q. 44` (aa. 1-8: De Praeceptis Caritatis). -/
def body_q44 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  -- a1
  (M.praeceptumImportatRationemDebiti ∧
   M.finisVitaeSpiritualisEstCaritas ∧
   M.maximeDandaSuntPraeceptaDeCaritate ∧
   ¬ M.praeceptumCaritatisRepugnatLibertati ∧
   M.praeceptaDecalogiOrdinanturAdCaritatem) ∧
  -- a2
  (M.dilectioDeiEstFinisDilectionisProximi ∧
   M.duoPraeceptaCaritatisExpliciteDanda ∧
   ¬ M.unumPraeceptumSineAlteroSufficit) ∧
  -- a3
  (M.duoPraeceptaCaritatisSufficiunt ∧
   M.dilectioSuiEtCorporisOrdinaturPerDeumEtProximum ∧
   M.praeceptaNegativaEtAliiActusIncludunturVirtute) ∧
  -- a4
  (M.totalitasDilectionisDeiCaditSubPraecepto ∧
   M.modusPropriaeVirtutisInPraecepto ∧
   M.habitualisTotalitasInViaNonTolliturVeniali) ∧
  -- a5
  (M.ordoModalis.conveniens M.quattuorPrincipiaAdDeumOrdinata ∧
   M.quattuorPrincipiaAdDeumOrdinata ∧
   M.corSignificatVoluntatemUtPrincipium) ∧
  -- a6
  (M.impletioPerfectaInPatria ∧
   ¬ M.impletioPerfectaInVia ∧
   M.impletioImperfectaPossibilisInVia ∧
   M.statusImpletionisPerfectae = .comprehensorBeatus ∧
   ¬ M.qualImpletioPraecepti.simpliciter .inVia ∧
   M.qualImpletioPraecepti.secundumQuid ratio_ImpletioInVia .inVia) ∧
  -- a7
  (M.ordoModalis.conveniens M.praeceptumProximiIndicatRationemEtModum ∧
   M.praeceptumProximiIndicatRationemEtModum ∧
   ¬ M.diligereProximumAequaliterSibi ∧
   M.diligereProximumSimiliterSibi) ∧
  -- a8
  (M.ordoCaritatisPertinetAdRationemVirtutis ∧
   M.ordoCaritatisCaditSubPraecepto)

/-- Core doctrinal conjunction for `ST II-II, q. 45` (aa. 1-6: De Dono Sapientiae). -/
def body_q45 (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  -- a1
  (M.sapientiaEstDonumSpiritusSancti ∧
   M.sapiensSimpliciterIudicatPerDeum ∧
   M.sapientiaDonumPraesupponitFidem) ∧
  -- a2
  (M.sapientiaIudicatPerConnaturalitatem ∧
   M.sapientiaEssentiaInIntellectu ∧
   M.sapientiaCausaInVoluntatePerCaritatem ∧
   M.subiectumSapientiae = .intellectus ∧
   M.causaSapientiaeInVoluntate = .voluntas ∧
   ¬ M.distSapientiaEtCaritas.idemRe .intellectus .voluntas ∧
   M.distSapientiaEtCaritas.differensRatione .intellectus .voluntas) ∧
  -- a3
  (M.sapientiaEstSpeculativaEtPractica ∧
   ¬ M.sapientiaEstSpeculativaTantum ∧
   M.superiorRatioConspicitEtConsulit) ∧
  -- a4
  (M.sapientiaDonumPraesupponitCaritatem ∧
   ¬ M.sapientiaDonumCumPeccatoMortali ∧
   M.sapientiaAcquisitaCumPeccatoMortali) ∧
  -- a5
  (M.sapientiaNecessariaAdSalutemInOmnibusGratiamHabentibus ∧
   ¬ M.altiorGradusSapientiaeCommunisOmnibus ∧
   M.habitusSineActuInAmentibusEtPueris) ∧
  -- a6
  (M.septimaBeatitudoRespondetSapientiae ∧
   M.paxEstTranquillitasOrdinisPerSapientiam ∧
   M.filiatioDeiPerSapientiamGenitam)

/-- Conjunction of all 26 Disputatio resolution topologies (including the 6 non-bijective articles). -/
def body_disputatio (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  disputatio_q41_a1 M ∧ disputatio_q41_a2 M ∧
  disputatio_q42_a1 M ∧ disputatio_q42_a2 M ∧
  disputatio_q43_a1 M ∧ disputatio_q43_a2 M ∧ disputatio_q43_a3 M ∧ disputatio_q43_a4 M ∧
  disputatio_q43_a5 M ∧ disputatio_q43_a6 M ∧ disputatio_q43_a7 M ∧ disputatio_q43_a8 M ∧
  disputatio_q44_a1 M ∧ disputatio_q44_a2 M ∧ disputatio_q44_a3 M ∧ disputatio_q44_a4 M ∧
  disputatio_q44_a5 M ∧ disputatio_q44_a6 M ∧ disputatio_q44_a7 M ∧ disputatio_q44_a8 M ∧
  disputatio_q45_a1 M ∧ disputatio_q45_a2 M ∧ disputatio_q45_a3 M ∧ disputatio_q45_a4 M ∧
  disputatio_q45_a5 M ∧ disputatio_q45_a6 M

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 41-45, explicitly integrating ImplicitPremises IP-0411..IP-0451 and all 26 Disputatio graphs (including 6 non-bijective articles) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  body_implicit_premises M ∧
  body_q41 M ∧
  body_q42 M ∧
  body_q43 M ∧
  body_q44 M ∧
  body_q45 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 26 Articles) -/

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "Intentio", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Private strife is a contradiction in deeds and always sinful; unjust aggression is mortal sin, whereas moderate self-defense solely to repel injury is without sin (and not properly strife), and public authority coercing malefactors does not commit strife (IP-0411; non-bijective Disputatio)."
-/
theorem thm_II_II_q41_a1 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0411_intentio_et_causalitas_rixae ∧
    M.rixaEstContradictioInFactis ∧
    M.rixaSemperImportatPeccatum ∧
    M.rixaInInvasoreIniustoMortale ∧
    M.defensioModerataSinePeccato ∧
    M.defensioCumLeviExcessuVeniale ∧
    M.defensioObfirmataAdOccidendumMortale ∧
    M.auctoritasPublicaNonRixatur ∧
    M.genusDefensionisPublicae = .actusHumanus ∧
    ¬ M.qualDefensioRixae.simpliciter .defensioModerata ∧
    M.qualDefensioRixae.secundumQuid ratio_RepellendiIniuriam .defensioModerata ∧
    M.estArticulusNonBijectivus id_II_II_q41_a1 := by
  rcases hB with ⟨hIP, hQ41, _, _, _, _, hDisp⟩
  exact ⟨hIP.1, hQ41.1.1, hQ41.1.2.1, hQ41.1.2.2.1, hQ41.1.2.2.2.1, hQ41.1.2.2.2.2.1,
         hQ41.1.2.2.2.2.2.1, hQ41.1.2.2.2.2.2.2.1, hQ41.1.2.2.2.2.2.2.2.1,
         hQ41.1.2.2.2.2.2.2.2.2.1, hQ41.1.2.2.2.2.2.2.2.2.2, hDisp.1.1⟩

/--
@provenance st_id="II-II.q41.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "Intentio", "PerSe", "PerAccidens", "Motus"]
@english_summary "Strife is properly a daughter of anger because it intends open harm to one who knows and resists in vengeance, rather than being the proper effect of hatred or directly a daughter of vainglory (IP-0411)."
-/
theorem thm_II_II_q41_a2 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0411_intentio_et_causalitas_rixae ∧
    M.rixaProprieFiliaIrae ∧
    M.rixaIntenditLaesionemScientiEtRepugnanti ∧
    ¬ M.rixaPropriusEffectusOdii ∧
    ¬ M.rixaDirecteFiliaInanisGloriae ∧
    M.concupiscentiaRadixRemotaIrae ∧
    M.causalitasIraeInRixa = .perSe ∧
    M.causalitasGloriaInRixa = .perAccidens ∧
    M.causalitasIraeInRixa ≠ M.causalitasGloriaInRixa := by
  rcases hB with ⟨hIP, hQ41, _, _, _, _, _⟩
  refine ⟨hIP.1, hQ41.2.1, hQ41.2.2.1, hQ41.2.2.2.1, hQ41.2.2.2.2.1,
          hQ41.2.2.2.2.2.1, hQ41.2.2.2.2.2.2.1, hQ41.2.2.2.2.2.2.2, ?_⟩
  rw [hQ41.2.2.2.2.2.2.1, hQ41.2.2.2.2.2.2.2]
  decide

/--
@provenance st_id="II-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Seditio", "Pax", "BonumCommune", "DifferensRatione"]
@english_summary "Sedition is a special sin distinct from war, strife, and schism because it prepares or wages conflict between parts of one temporal multitude against civic unity and peace (IP-0421)."
-/
theorem thm_II_II_q42_a1 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0421_unitas_multitudinis_et_bonum_commune ∧
    M.seditioEstSpecialePeccatum ∧
    M.seditioInterPartesUniusMultitudinis ∧
    M.seditioIncluditPraeparationemAdPugnam ∧
    M.seditioOpponiturUnitatiEtPaciMultitudinis ∧
    ¬ M.distSeditioEtSchisma.idemRe .seditioCivica .schismaEcclesiasticum ∧
    M.distSeditioEtSchisma.differensRatione .seditioCivica .schismaEcclesiasticum := by
  rcases hB with ⟨hIP, _, hQ42, _, _, _, _⟩
  exact ⟨hIP.2.1, hQ42.1.1, hQ42.1.2.1, hQ42.1.2.2.1, hQ42.1.2.2.2.1,
         hQ42.1.2.2.2.2.1, hQ42.1.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q42.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Seditio", "PeccatumMortale", "Iustitia", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Sedition is of its genus a mortal sin because it opposes justice and the common good of a multitude under true law; resisting a tyrant is not simpliciter sedition unless carried out so inordinately as to inflict greater harm on the multitude (IP-0421)."
-/
theorem thm_II_II_q42_a2 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0421_unitas_multitudinis_et_bonum_commune ∧
    M.seditioExGenereEstPeccatumMortale ∧
    M.seditioOpponiturIustitiaeEtBonoCommuni ∧
    M.defensoresBoniCommunisNonSuntSeditiosi ∧
    ¬ M.perturbatioTyrannidisEstSeditioSimpliciter ∧
    M.tyrannusMagisEstSeditiosus ∧
    estLexVera M.lexCivilis ∧
    M.lexCivilis.adBonumCommune ∧
    ¬ M.qualSeditioContraTyrannum.simpliciter .perturbatioTyrannidis ∧
    M.qualSeditioContraTyrannum.secundumQuid ratio_InordinataPerturbatio .perturbatioTyrannidis := by
  rcases hB with ⟨hIP, _, hQ42, _, _, _, _⟩
  refine ⟨hIP.2.1, hQ42.2.1, hQ42.2.2.1, hQ42.2.2.2.1, hQ42.2.2.2.2.1, hQ42.2.2.2.2.2.1,
          hQ42.2.2.2.2.2.2.1, ?_, hQ42.2.2.2.2.2.2.2.1, hQ42.2.2.2.2.2.2.2.2⟩
  exact (hIP.2.1 |> M.ip.bridge_ip_0421_lex_et_bonum_commune).1 M.lexCivilis hQ42.2.2.2.2.2.2.1

/--
@provenance st_id="II-II.q43.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "PerSe", "PerAccidens", "Ratio"]
@english_summary "Scandal is fittingly defined as something less rightly said or done (comprising both sin and the appearance of evil, excluding hidden thoughts) that affords an occasion (an imperfect cause) of spiritual downfall (IP-0431)."
-/
theorem thm_II_II_q43_a1 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum ∧
    M.scandalumEstDictumVelFactumMinusRectum ∧
    M.scandalumPraebetOccasionemRuinae ∧
    ¬ M.cogitatioOccultaEstScandalum ∧
    M.minusRectumIncluditSpeciemMali ∧
    M.occasioSignificatCausamImperfectam ∧
    M.causalitasScandaliPerSe = .perSe := by
  rcases hB with ⟨hIP, _, _, hQ43, _, _, _⟩
  exact ⟨hIP.2.2.1, hQ43.1.1, hQ43.1.2.1, hQ43.1.2.2.1, hQ43.1.2.2.2.1,
         hQ43.1.2.2.2.2.1, hQ43.1.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q43.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "NecessariumAbsolute", "Caritas"]
@english_summary "Passive scandal is always a sin in the one scandalized (even without sin in the occasioning agent), and active scandal is always a sin in the giver (even if the other does not fall), while the Scriptural necessity of scandals is conditional rather than absolute."
-/
theorem thm_II_II_q43_a2 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.scandalumPassivumSemperPeccatumInPatiente ∧
    M.passivumSinePeccatoAgentisPossibile ∧
    M.scandalumActivumSemperPeccatumInAgente ∧
    M.activumSinePeccatoAlteriusPossibile ∧
    ¬ M.necessitasScandaliEstAbsoluta ∧
    ¬ M.ordoModalis.necessariumAbsolute M.scandalumActivumSemperPeccatumInAgente := by
  rcases hB with ⟨_, _, _, hQ43, _, _, _⟩
  exact ⟨hQ43.2.1.1, hQ43.2.1.2.1, hQ43.2.1.2.2.1, hQ43.2.1.2.2.2.1,
         hQ43.2.1.2.2.2.2.1, hQ43.2.1.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q43.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "PerSe", "PerAccidens", "Intentio"]
@english_summary "Neither passive scandal nor accidental active scandal is a special sin, whereas direct (per se) active scandal intending to draw a neighbor into sin is a special sin directly opposed to fraternal correction (IP-0431)."
-/
theorem thm_II_II_q43_a3 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum ∧
    ¬ M.scandalumPassivumEstSpecialePeccatum ∧
    ¬ M.scandalumActivumPerAccidensEstSpeciale ∧
    M.scandalumActivumPerSeEstSpecialePeccatum ∧
    M.scandalumActivumOpponiturCorrectioni := by
  rcases hB with ⟨hIP, _, _, hQ43, _, _, _⟩
  exact ⟨hIP.2.2.1, hQ43.2.2.1.1, hQ43.2.2.1.2.1, hQ43.2.2.1.2.2.1, hQ43.2.2.1.2.2.2⟩

/--
@provenance st_id="II-II.q43.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens"]
@english_summary "Scandal is not always a mortal sin: both passive and active scandal (accidental or direct) can be either venial or mortal depending on the gravity of the fall, contempt of neighbor's salvation, or intention (non-bijective Disputatio)."
-/
theorem thm_II_II_q43_a4 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.scandalumPassivumVenialeVelMortale ∧
    M.scandalumActivumPerAccidensVenialeVelMortale ∧
    M.scandalumActivumPerSeMortaleInGravi ∧
    M.scandalumActivumPerSeVenialePossibile ∧
    ¬ M.scandalumSemperEstPeccatumMortale ∧
    M.estArticulusNonBijectivus id_II_II_q43_a4 := by
  rcases hB with ⟨_, _, _, hQ43, _, _, hDisp⟩
  exact ⟨hQ43.2.2.2.1.1, hQ43.2.2.2.1.2.1, hQ43.2.2.2.1.2.2.1, hQ43.2.2.2.1.2.2.2.1,
         hQ43.2.2.2.1.2.2.2.2, hDisp.2.2.2.2.2.2.2.1.1⟩

/--
@provenance st_id="II-II.q43.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "PeccatumVeniale", "Caritas"]
@english_summary "Passive scandal properly so called cannot be found in the perfect, because they adhere firmly to God's unchangeable goodness, though they may suffer an approach to scandal through slight venial weakness."
-/
theorem thm_II_II_q43_a5 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    ¬ M.scandalumPassivumProprieInPerfectis ∧
    M.perfectiFirmiterInhaerentDeo ∧
    M.appropinquatioAdScandalumVenialis := by
  rcases hB with ⟨_, _, _, hQ43, _, _, _⟩
  exact ⟨hQ43.2.2.2.2.1.1, hQ43.2.2.2.2.1.2.1, hQ43.2.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q43.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "Ratio", "PeccatumVeniale"]
@english_summary "Active scandal properly so called cannot be found in the perfect, because they direct their public actions according to the rule of reason and any slight external venial failings lack gravity to occasion sin."
-/
theorem thm_II_II_q43_a6 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    ¬ M.scandalumActivumProprieInPerfectis ∧
    M.perfectiOrdinantActusSecundumRationem ∧
    M.venialiaPerfectorumLeviaSineScandalo := by
  rcases hB with ⟨_, _, _, hQ43, _, _, _⟩
  exact ⟨hQ43.2.2.2.2.2.1.1, hQ43.2.2.2.2.2.1.2.1, hQ43.2.2.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q43.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "Caritas"]
@english_summary "Nothing involving active scandal may be done, and spiritual goods necessary for salvation may never be foregone; non-necessary spiritual goods may be concealed or deferred for the scandal of little ones, never abandoned for malicious Pharisaic scandal (IP-0431)."
-/
theorem thm_II_II_q43_a7 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum ∧
    M.nihilCumScandaloActivoFaciendum ∧
    M.spiritualiaNecessariaNonDimittenda ∧
    ¬ M.spiritualiaDimittendaPropterMalitiam ∧
    M.spiritualiaDifferendaPropterPusillos := by
  rcases hB with ⟨hIP, _, _, hQ43, _, _, _⟩
  exact ⟨hIP.2.2.1, hQ43.2.2.2.2.2.2.1.1, hQ43.2.2.2.2.2.2.1.2.1,
         hQ43.2.2.2.2.2.2.1.2.2.1, hQ43.2.2.2.2.2.2.1.2.2.2⟩

/--
@provenance st_id="II-II.q43.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "BonumCommune"]
@english_summary "Temporal goods held in trust for others must not be foregone on account of scandal; one's own temporal goods should be foregone or mitigated by admonition for the weakness of little ones, but not surrendered to malicious Pharisaic extortion (IP-0431; non-bijective Disputatio)."
-/
theorem thm_II_II_q43_a8 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum ∧
    M.temporaliaCommissaAliisNonDimittenda ∧
    M.temporaliaPropriaDimittendaPropterPusillos ∧
    ¬ M.temporaliaDimittendaPropterMalitiam ∧
    M.estArticulusNonBijectivus id_II_II_q43_a8 := by
  rcases hB with ⟨hIP, _, _, hQ43, _, _, hDisp⟩
  exact ⟨hIP.2.2.1, hQ43.2.2.2.2.2.2.2.1, hQ43.2.2.2.2.2.2.2.2.1,
         hQ43.2.2.2.2.2.2.2.2.2, hDisp.2.2.2.2.2.2.2.2.2.2.2.1.1⟩

/--
@provenance st_id="II-II.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Caritas", "PerSe", "Virtus"]
@english_summary "Precepts must be given about charity because union with God through charity is the very end due for its own sake in the spiritual life, does not oppose liberty, and encompasses all Decalogue precepts (IP-0441)."
-/
theorem thm_II_II_q44_a1 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
    M.praeceptumImportatRationemDebiti ∧
    M.finisVitaeSpiritualisEstCaritas ∧
    M.maximeDandaSuntPraeceptaDeCaritate ∧
    ¬ M.praeceptumCaritatisRepugnatLibertati ∧
    M.praeceptaDecalogiOrdinanturAdCaritatem := by
  rcases hB with ⟨hIP, _, _, _, hQ44, _, _⟩
  exact ⟨hIP.2.2.2.1, hQ44.1.1, hQ44.1.2.1, hQ44.1.2.2.1, hQ44.1.2.2.2.1, hQ44.1.2.2.2.2⟩

/--
@provenance st_id="II-II.q44.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Caritas", "Ratio"]
@english_summary "Two explicit precepts of charity (love of God as end and love of neighbor as ordered to God) were rightly given so that even less discerning minds grasp what is virtually contained in the first principle (IP-0441)."
-/
theorem thm_II_II_q44_a2 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
    M.dilectioDeiEstFinisDilectionisProximi ∧
    M.duoPraeceptaCaritatisExpliciteDanda ∧
    ¬ M.unumPraeceptumSineAlteroSufficit := by
  rcases hB with ⟨hIP, _, _, _, hQ44, _, _⟩
  exact ⟨hIP.2.2.2.1, hQ44.2.1.1, hQ44.2.1.2.1, hQ44.2.1.2.2⟩

/--
@provenance st_id="II-II.q44.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Caritas"]
@english_summary "Two precepts of charity suffice because charity is friendship toward another (end and means), ordinately regulating natural love of self and body and virtually including all other acts and prohibitions of charity."
-/
theorem thm_II_II_q44_a3 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.duoPraeceptaCaritatisSufficiunt ∧
    M.dilectioSuiEtCorporisOrdinaturPerDeumEtProximum ∧
    M.praeceptaNegativaEtAliiActusIncludunturVirtute := by
  rcases hB with ⟨_, _, _, _, hQ44, _, _⟩
  exact ⟨hQ44.2.2.1.1, hQ44.2.2.1.2.1, hQ44.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q44.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Caritas", "PeccatumVeniale", "StatusViae"]
@english_summary "Because God is the last end to which all must be referred, totality ('with thy whole heart') belongs to the proper mode of charity under the precept, and its habitual perfection in via is not destroyed by venial sin (IP-0441)."
-/
theorem thm_II_II_q44_a4 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
    M.totalitasDilectionisDeiCaditSubPraecepto ∧
    M.modusPropriaeVirtutisInPraecepto ∧
    M.habitualisTotalitasInViaNonTolliturVeniali := by
  rcases hB with ⟨hIP, _, _, _, hQ44, _, _⟩
  exact ⟨hIP.2.2.2.1, hQ44.2.2.2.1.1, hQ44.2.2.2.1.2.1, hQ44.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q44.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Conveniens", "Intentio"]
@english_summary "It was fitting (conveniens) to add whole soul, mind, and strength to whole heart so as to subject all four principles of human action (will-intention, intellect, lower appetite, and exterior execution) to God (non-bijective Disputatio)."
-/
theorem thm_II_II_q44_a5 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.quattuorPrincipiaAdDeumOrdinata ∧
    M.quattuorPrincipiaAdDeumOrdinata ∧
    M.corSignificatVoluntatemUtPrincipium ∧
    M.estArticulusNonBijectivus id_II_II_q44_a5 := by
  rcases hB with ⟨_, _, _, _, hQ44, _, hDisp⟩
  exact ⟨hQ44.2.2.2.2.1.1, hQ44.2.2.2.2.1.2.1, hQ44.2.2.2.2.1.2.2,
         hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1.1⟩

/--
@provenance st_id="II-II.q44.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "StatusViae", "ComprehensorBeatus", "Simpliciter", "SecundumQuid"]
@english_summary "The precept to love God with one's whole heart is fulfilled perfectly only in patria (comprehensorBeatus), yet can be fulfilled imperfectly and habitually in via without mortal sin (IP-0441)."
-/
theorem thm_II_II_q44_a6 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
    M.impletioPerfectaInPatria ∧
    ¬ M.impletioPerfectaInVia ∧
    M.impletioImperfectaPossibilisInVia ∧
    M.statusImpletionisPerfectae = .comprehensorBeatus ∧
    M.statusImpletionisPerfectae ≠ .inVia ∧
    ¬ M.qualImpletioPraecepti.simpliciter .inVia ∧
    M.qualImpletioPraecepti.secundumQuid ratio_ImpletioInVia .inVia := by
  rcases hB with ⟨hIP, _, _, _, hQ44, _, _⟩
  refine ⟨hIP.2.2.2.1, hQ44.2.2.2.2.2.1.1, hQ44.2.2.2.2.2.1.2.1, hQ44.2.2.2.2.2.1.2.2.1,
          hQ44.2.2.2.2.2.1.2.2.2.1, ?_, hQ44.2.2.2.2.2.1.2.2.2.2.1, hQ44.2.2.2.2.2.1.2.2.2.2.2⟩
  rw [hQ44.2.2.2.2.2.1.2.2.2.1]
  decide

/--
@provenance st_id="II-II.q44.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Ratio", "Conveniens"]
@english_summary "The precept 'Thou shalt love thy neighbor as thyself' fittingly expresses both the ratio of loving (image of God and capacity for glory) and the mode: not equally as oneself, but similarly in holiness, justice, and truth (non-bijective Disputatio)."
-/
theorem thm_II_II_q44_a7 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.praeceptumProximiIndicatRationemEtModum ∧
    M.praeceptumProximiIndicatRationemEtModum ∧
    ¬ M.diligereProximumAequaliterSibi ∧
    M.diligereProximumSimiliterSibi ∧
    M.estArticulusNonBijectivus id_II_II_q44_a7 := by
  rcases hB with ⟨_, _, _, _, hQ44, _, hDisp⟩
  exact ⟨hQ44.2.2.2.2.2.2.1.1, hQ44.2.2.2.2.2.2.1.2.1, hQ44.2.2.2.2.2.2.1.2.2.1,
         hQ44.2.2.2.2.2.2.1.2.2.2, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1.1⟩

/--
@provenance st_id="II-II.q44.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Caritas", "Virtus"]
@english_summary "Because the order of charity follows the proportion of love to its object and belongs essentially to the virtue of charity, the order of charity falls under the precept (IP-0441)."
-/
theorem thm_II_II_q44_a8 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
    M.ordoCaritatisPertinetAdRationemVirtutis ∧
    M.ordoCaritatisCaditSubPraecepto := by
  rcases hB with ⟨hIP, _, _, _, hQ44, _, _⟩
  exact ⟨hIP.2.2.2.1, hQ44.2.2.2.2.2.2.2.1, hQ44.2.2.2.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q45.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "Simpliciter", "Gratia"]
@english_summary "Wisdom is rightly numbered among the gifts of the Holy Ghost because it enables man to judge and order all things through the simply highest cause, God, presupposing faith (IP-0451)."
-/
theorem thm_II_II_q45_a1 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis ∧
    M.sapientiaEstDonumSpiritusSancti ∧
    M.sapiensSimpliciterIudicatPerDeum ∧
    M.sapientiaDonumPraesupponitFidem := by
  rcases hB with ⟨hIP, _, _, _, _, hQ45, _⟩
  exact ⟨hIP.2.2.2.2, hQ45.1.1, hQ45.1.2.1, hQ45.1.2.2⟩

/--
@provenance st_id="II-II.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "Caritas", "DifferensRatione"]
@english_summary "The gift of wisdom judges divine things through connaturality caused by charity in the will, yet has its essence in the intellect as its subject (IP-0451; non-bijective Disputatio)."
-/
theorem thm_II_II_q45_a2 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis ∧
    M.sapientiaIudicatPerConnaturalitatem ∧
    M.sapientiaEssentiaInIntellectu ∧
    M.sapientiaCausaInVoluntatePerCaritatem ∧
    M.subiectumSapientiae = .intellectus ∧
    M.causaSapientiaeInVoluntate = .voluntas ∧
    ¬ M.distSapientiaEtCaritas.idemRe .intellectus .voluntas ∧
    M.distSapientiaEtCaritas.differensRatione .intellectus .voluntas ∧
    M.estArticulusNonBijectivus id_II_II_q45_a2 := by
  rcases hB with ⟨hIP, _, _, _, _, hQ45, hDisp⟩
  exact ⟨hIP.2.2.2.2, hQ45.2.1.1, hQ45.2.1.2.1, hQ45.2.1.2.2.1, hQ45.2.1.2.2.2.1,
         hQ45.2.1.2.2.2.2.1, hQ45.2.1.2.2.2.2.2.1, hQ45.2.1.2.2.2.2.2.2,
         hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1.1⟩

/--
@provenance st_id="II-II.q45.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "Ratio"]
@english_summary "The gift of wisdom is not merely speculative but also practical, since higher reason both contemplates divine realities in themselves and consults them to direct human acts."
-/
theorem thm_II_II_q45_a3 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.sapientiaEstSpeculativaEtPractica ∧
    ¬ M.sapientiaEstSpeculativaTantum ∧
    M.superiorRatioConspicitEtConsulit := by
  rcases hB with ⟨_, _, _, _, _, hQ45, _⟩
  exact ⟨hQ45.2.2.1.1, hQ45.2.2.1.2.1, hQ45.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "Caritas", "PeccatumMortale", "Gratia"]
@english_summary "Because the gift of wisdom depends on connatural union with God through charity, it cannot exist without sanctifying grace or together with mortal sin, unlike acquired knowledge of divine truths (IP-0451)."
-/
theorem thm_II_II_q45_a4 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis ∧
    M.sapientiaDonumPraesupponitCaritatem ∧
    ¬ M.sapientiaDonumCumPeccatoMortali ∧
    M.sapientiaAcquisitaCumPeccatoMortali := by
  rcases hB with ⟨hIP, _, _, _, _, hQ45, _⟩
  exact ⟨hIP.2.2.2.2, hQ45.2.2.2.1.1, hQ45.2.2.2.1.2.1, hQ45.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q45.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "Gratia"]
@english_summary "The degree of wisdom necessary for salvation is present in all who have sanctifying grace (even as an impeded habit in infants and the mentally incapacitated), whereas a higher prophetic degree is a gratuitous grace."
-/
theorem thm_II_II_q45_a5 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.sapientiaNecessariaAdSalutemInOmnibusGratiamHabentibus ∧
    ¬ M.altiorGradusSapientiaeCommunisOmnibus ∧
    M.habitusSineActuInAmentibusEtPueris := by
  rcases hB with ⟨_, _, _, _, _, hQ45, _⟩
  exact ⟨hQ45.2.2.2.2.1.1, hQ45.2.2.2.2.1.2.1, hQ45.2.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q45.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "Pax", "Beatitudo"]
@english_summary "The seventh beatitude ('Blessed are the peacemakers, for they shall be called the children of God') corresponds to the gift of wisdom both as to merit (peace as tranquility of order) and as to reward (sonship by likeness to Begotten Wisdom) (IP-0451)."
-/
theorem thm_II_II_q45_a6 (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis ∧
    M.septimaBeatitudoRespondetSapientiae ∧
    M.paxEstTranquillitasOrdinisPerSapientiam ∧
    M.filiatioDeiPerSapientiamGenitam := by
  rcases hB with ⟨hIP, _, _, _, _, hQ45, _⟩
  exact ⟨hIP.2.2.2.2, hQ45.2.2.2.2.2.1, hQ45.2.2.2.2.2.2.1, hQ45.2.2.2.2.2.2.2⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (All 6 Flagged Articles) -/

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q41.a1 certifying 3 OBJ, 1 SC, 3 RES with RES_1->OBJ_1 (distinguishedSecundumQuid), RES_2->OBJ_1 (refutedPremise), RES_3->OBJ_3, and DirectRespondeo on OBJ_2."
-/
theorem disputatio_II_II_q41_a1_non_bijective
    (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q41_a1 ∧
    M.numObiectiones id_II_II_q41_a1 = 3 ∧
    M.numResponsiones id_II_II_q41_a1 = 3 ∧
    M.directeResponsus id_II_II_q41_a1 2 ∧
    M.resolvit id_II_II_q41_a1 1 1 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q41_a1 2 1 .refutedPremise ∧
    M.resolvit id_II_II_q41_a1 3 3 .refutedPremise := by
  rcases hB.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2, hR3⟩
  exact ⟨hNB, hObj, hRes, hDir, hR1, hR2, hR3⟩

/--
@provenance st_id="II-II.q43.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "PeccatumMortale"]
@english_summary "Non-bijective Disputatio theorem for II-II.q43.a4 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q43_a4_non_bijective
    (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q43_a4 ∧
    M.numObiectiones id_II_II_q43_a4 = 3 ∧
    M.numResponsiones id_II_II_q43_a4 = 0 ∧
    M.directeResponsus id_II_II_q43_a4 1 ∧
    M.directeResponsus id_II_II_q43_a4 2 ∧
    M.directeResponsus id_II_II_q43_a4 3 := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q43.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "BonumCommune"]
@english_summary "Non-bijective Disputatio theorem for II-II.q43.a8 certifying 5 OBJ, 1 SC, 4 RES, DirectRespondeo on OBJ_1, and shifted replies RES_1->OBJ_2 through RES_4->OBJ_5."
-/
theorem disputatio_II_II_q43_a8_non_bijective
    (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q43_a8 ∧
    M.numObiectiones id_II_II_q43_a8 = 5 ∧
    M.numResponsiones id_II_II_q43_a8 = 4 ∧
    M.numResponsiones id_II_II_q43_a8 < M.numObiectiones id_II_II_q43_a8 ∧
    M.directeResponsus id_II_II_q43_a8 1 ∧
    M.resolvit id_II_II_q43_a8 1 2 .refutedPremise ∧
    M.resolvit id_II_II_q43_a8 2 3 .refutedPremise ∧
    M.resolvit id_II_II_q43_a8 3 4 .refutedPremise ∧
    M.resolvit id_II_II_q43_a8 4 5 .refutedPremise := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2, hR3, hR4⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2, hR3, hR4⟩
  omega

/--
@provenance st_id="II-II.q44.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Intentio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q44.a5 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q44_a5_non_bijective
    (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q44_a5 ∧
    M.numObiectiones id_II_II_q44_a5 = 3 ∧
    M.numResponsiones id_II_II_q44_a5 = 0 ∧
    M.directeResponsus id_II_II_q44_a5 1 ∧
    M.directeResponsus id_II_II_q44_a5 2 ∧
    M.directeResponsus id_II_II_q44_a5 3 := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q44.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Ratio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q44.a7 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q44_a7_non_bijective
    (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q44_a7 ∧
    M.numObiectiones id_II_II_q44_a7 = 3 ∧
    M.numResponsiones id_II_II_q44_a7 = 0 ∧
    M.directeResponsus id_II_II_q44_a7 1 ∧
    M.directeResponsus id_II_II_q44_a7 2 ∧
    M.directeResponsus id_II_II_q44_a7 3 := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q45.a2 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_2, RES_1->OBJ_1 (refutedPremise), and RES_2->OBJ_3 (distinguishedSecundumQuid)."
-/
theorem disputatio_II_II_q45_a2_non_bijective
    (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q45_a2 ∧
    M.numObiectiones id_II_II_q45_a2 = 3 ∧
    M.numResponsiones id_II_II_q45_a2 = 2 ∧
    M.numResponsiones id_II_II_q45_a2 < M.numObiectiones id_II_II_q45_a2 ∧
    M.directeResponsus id_II_II_q45_a2 2 ∧
    M.resolvit id_II_II_q45_a2 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q45_a2 2 3 .distinguishedSecundumQuid := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "Scandalum", "Praeceptum", "Sapientia"]
@english_summary "Summary theorem certifying all 6 non-bijective Disputatio articles across II_II_Q41_Q45_DeCaritate (q41.a1, q43.a4, q43.a8, q44.a5, q44.a7, q45.a2)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q41_Q45_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q41_a1 ∧
    M.estArticulusNonBijectivus id_II_II_q43_a4 ∧
    M.estArticulusNonBijectivus id_II_II_q43_a8 ∧
    M.estArticulusNonBijectivus id_II_II_q44_a5 ∧
    M.estArticulusNonBijectivus id_II_II_q44_a7 ∧
    M.estArticulusNonBijectivus id_II_II_q45_a2 := by
  exact ⟨(disputatio_II_II_q41_a1_non_bijective M hB).1,
         (disputatio_II_II_q43_a4_non_bijective M hB).1,
         (disputatio_II_II_q43_a8_non_bijective M hB).1,
         (disputatio_II_II_q44_a5_non_bijective M hB).1,
         (disputatio_II_II_q44_a7_non_bijective M hB).1,
         (disputatio_II_II_q45_a2_non_bijective M hB).1⟩

/-! ### Constructive Consistency and Non-Vacuity Witnesses -/

private def canonicalWitness : II_II_Q41_Q45_DeCaritateState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  lexCivilis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun a => a = .defensioBoniCommunis
  }
  qualDefensioRixae := {
    simpliciter := fun x => x = .invasorIniustus
    secundumQuid := fun r x =>
      r = ratio_RepellendiIniuriam ∧ x = .defensioModerata
  }
  qualSeditioContraTyrannum := {
    simpliciter := fun x => x = .seditioCivica
    secundumQuid := fun r x =>
      r = ratio_InordinataPerturbatio ∧ x = .perturbatioTyrannidis
  }
  qualImpletioPraecepti := {
    simpliciter := fun s => s = .comprehensorBeatus
    secundumQuid := fun r s =>
      r = ratio_ImpletioInVia ∧ s = .inVia
  }
  distSeditioEtSchisma := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distSapientiaEtCaritas := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  causalitasIraeInRixa := .perSe
  causalitasGloriaInRixa := .perAccidens
  causalitasScandaliPerSe := .perSe
  subiectumSapientiae := .intellectus
  causaSapientiaeInVoluntate := .voluntas
  statusImpletionisPerfectae := .comprehensorBeatus
  genusDefensionisPublicae := .actusHumanus
  rixaEstContradictioInFactis := True
  rixaSemperImportatPeccatum := True
  rixaInInvasoreIniustoMortale := True
  defensioModerataSinePeccato := True
  defensioCumLeviExcessuVeniale := True
  defensioObfirmataAdOccidendumMortale := True
  auctoritasPublicaNonRixatur := True
  rixaProprieFiliaIrae := True
  rixaIntenditLaesionemScientiEtRepugnanti := True
  rixaPropriusEffectusOdii := False
  rixaDirecteFiliaInanisGloriae := False
  concupiscentiaRadixRemotaIrae := True
  seditioEstSpecialePeccatum := True
  seditioInterPartesUniusMultitudinis := True
  seditioIncluditPraeparationemAdPugnam := True
  seditioOpponiturUnitatiEtPaciMultitudinis := True
  seditioExGenereEstPeccatumMortale := True
  seditioOpponiturIustitiaeEtBonoCommuni := True
  defensoresBoniCommunisNonSuntSeditiosi := True
  perturbatioTyrannidisEstSeditioSimpliciter := False
  tyrannusMagisEstSeditiosus := True
  scandalumEstDictumVelFactumMinusRectum := True
  scandalumPraebetOccasionemRuinae := True
  cogitatioOccultaEstScandalum := False
  minusRectumIncluditSpeciemMali := True
  occasioSignificatCausamImperfectam := True
  scandalumPassivumSemperPeccatumInPatiente := True
  passivumSinePeccatoAgentisPossibile := True
  scandalumActivumSemperPeccatumInAgente := True
  activumSinePeccatoAlteriusPossibile := True
  necessitasScandaliEstAbsoluta := False
  scandalumPassivumEstSpecialePeccatum := False
  scandalumActivumPerAccidensEstSpeciale := False
  scandalumActivumPerSeEstSpecialePeccatum := True
  scandalumActivumOpponiturCorrectioni := True
  scandalumPassivumVenialeVelMortale := True
  scandalumActivumPerAccidensVenialeVelMortale := True
  scandalumActivumPerSeMortaleInGravi := True
  scandalumActivumPerSeVenialePossibile := True
  scandalumSemperEstPeccatumMortale := False
  scandalumPassivumProprieInPerfectis := False
  perfectiFirmiterInhaerentDeo := True
  appropinquatioAdScandalumVenialis := True
  scandalumActivumProprieInPerfectis := False
  perfectiOrdinantActusSecundumRationem := True
  venialiaPerfectorumLeviaSineScandalo := True
  nihilCumScandaloActivoFaciendum := True
  spiritualiaNecessariaNonDimittenda := True
  spiritualiaDimittendaPropterMalitiam := False
  spiritualiaDifferendaPropterPusillos := True
  temporaliaCommissaAliisNonDimittenda := True
  temporaliaPropriaDimittendaPropterPusillos := True
  temporaliaDimittendaPropterMalitiam := False
  praeceptumImportatRationemDebiti := True
  finisVitaeSpiritualisEstCaritas := True
  maximeDandaSuntPraeceptaDeCaritate := True
  praeceptumCaritatisRepugnatLibertati := False
  praeceptaDecalogiOrdinanturAdCaritatem := True
  dilectioDeiEstFinisDilectionisProximi := True
  duoPraeceptaCaritatisExpliciteDanda := True
  unumPraeceptumSineAlteroSufficit := False
  duoPraeceptaCaritatisSufficiunt := True
  dilectioSuiEtCorporisOrdinaturPerDeumEtProximum := True
  praeceptaNegativaEtAliiActusIncludunturVirtute := True
  totalitasDilectionisDeiCaditSubPraecepto := True
  modusPropriaeVirtutisInPraecepto := True
  habitualisTotalitasInViaNonTolliturVeniali := True
  quattuorPrincipiaAdDeumOrdinata := True
  corSignificatVoluntatemUtPrincipium := True
  impletioPerfectaInPatria := True
  impletioPerfectaInVia := False
  impletioImperfectaPossibilisInVia := True
  praeceptumProximiIndicatRationemEtModum := True
  diligereProximumAequaliterSibi := False
  diligereProximumSimiliterSibi := True
  ordoCaritatisPertinetAdRationemVirtutis := True
  ordoCaritatisCaditSubPraecepto := True
  sapientiaEstDonumSpiritusSancti := True
  sapiensSimpliciterIudicatPerDeum := True
  sapientiaDonumPraesupponitFidem := True
  sapientiaIudicatPerConnaturalitatem := True
  sapientiaEssentiaInIntellectu := True
  sapientiaCausaInVoluntatePerCaritatem := True
  sapientiaEstSpeculativaEtPractica := True
  sapientiaEstSpeculativaTantum := False
  superiorRatioConspicitEtConsulit := True
  sapientiaDonumPraesupponitCaritatem := True
  sapientiaDonumCumPeccatoMortali := False
  sapientiaAcquisitaCumPeccatoMortali := True
  sapientiaNecessariaAdSalutemInOmnibusGratiamHabentibus := True
  altiorGradusSapientiaeCommunisOmnibus := False
  habitusSineActuInAmentibusEtPueris := True
  septimaBeatitudoRespondetSapientiae := True
  paxEstTranquillitasOrdinisPerSapientiam := True
  filiatioDeiPerSapientiamGenitam := True
  numObiectiones := fun aid =>
    match aid.stId with
    | "II-II.q41.a2" => 5
    | "II-II.q43.a1" => 5
    | "II-II.q43.a7" => 5
    | "II-II.q43.a8" => 5
    | "II-II.q44.a2" => 4
    | _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    match aid.stId with
    | "II-II.q41.a2" => 5
    | "II-II.q43.a1" => 5
    | "II-II.q43.a7" => 5
    | "II-II.q43.a8" => 4
    | "II-II.q44.a2" => 4
    | "II-II.q43.a4" => 0
    | "II-II.q44.a5" => 0
    | "II-II.q44.a7" => 0
    | "II-II.q45.a2" => 2
    | _ => 3
  resolvit := fun aid res obj mode =>
    match aid.stId with
    | "II-II.q41.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 2 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)
    | "II-II.q41.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 5 ∧ mode = .refutedPremise
    | "II-II.q42.a1" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q42.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise)
    | "II-II.q43.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a4" => False
    | "II-II.q43.a5" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a7" =>
      ((res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 5) ∧ obj = res ∧ mode = .refutedPremise) ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q43.a8" => obj = res + 1 ∧ 1 ≤ res ∧ res ≤ 4 ∧ mode = .refutedPremise
    | "II-II.q44.a1" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 4 ∧ mode = .refutedPremise
    | "II-II.q44.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a4" =>
      ((res = 1 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q44.a5" => False
    | "II-II.q44.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a7" => False
    | "II-II.q44.a8" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise)
    | "II-II.q45.a2" =>
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q45.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a4" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a5" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | _ => False
  resolvitSedContra := fun _ _ _ _ => False
  directeResponsus := fun aid obj =>
    match aid.stId with
    | "II-II.q41.a1" => obj = 2
    | "II-II.q43.a4" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q43.a8" => obj = 1
    | "II-II.q44.a5" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q44.a7" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q45.a2" => obj = 2
    | _ => False
  estArticulusNonBijectivus := fun aid =>
    aid.stId = "II-II.q41.a1" ∨
    aid.stId = "II-II.q43.a4" ∨
    aid.stId = "II-II.q43.a8" ∨
    aid.stId = "II-II.q44.a5" ∨
    aid.stId = "II-II.q44.a7" ∨
    aid.stId = "II-II.q45.a2"

/--
@provenance st_id="II-II.q45.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Sapientia", "Pax", "Beatitudo"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q41_Q45_DeCaritateState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0411_holds, defaultIP_0421_holds, defaultIP_0431_holds,
           defaultIP_0441_holds, defaultIP_0451_holds⟩, ?_⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- body_q41
    refine ⟨⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, rfl, ?_, ?_⟩,
            ⟨trivial, trivial, id, id, trivial, rfl, rfl⟩⟩
    · intro h; cases h
    · exact ⟨rfl, rfl⟩
  · -- body_q42
    refine ⟨⟨trivial, trivial, trivial, trivial, ?_, ?_⟩,
            ⟨trivial, trivial, trivial, id, trivial, ⟨trivial, trivial, trivial, trivial⟩, ?_, ?_⟩⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · exact ⟨rfl, rfl⟩
  · -- body_q43
    refine ⟨⟨trivial, trivial, id, trivial, trivial, rfl⟩,
            ⟨trivial, trivial, trivial, trivial, id, id⟩,
            ⟨id, id, trivial, trivial⟩,
            ⟨trivial, trivial, trivial, trivial, id⟩,
            ⟨id, trivial, trivial⟩,
            ⟨id, trivial, trivial⟩,
            ⟨trivial, trivial, id, trivial⟩,
            ⟨trivial, trivial, id⟩⟩
  · -- body_q44
    refine ⟨⟨trivial, trivial, trivial, id, trivial⟩,
            ⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, trivial⟩,
            ⟨trivial, trivial, trivial⟩,
            ⟨trivial, trivial, trivial⟩,
            ⟨trivial, id, trivial, rfl, ?_, ?_⟩,
            ⟨trivial, trivial, id, trivial⟩,
            ⟨trivial, trivial⟩⟩
    · intro h; cases h
    · exact ⟨rfl, rfl⟩
  · -- body_q45
    refine ⟨⟨trivial, trivial, trivial⟩,
            ⟨trivial, trivial, trivial, rfl, rfl, ?_, ?_⟩,
            ⟨trivial, id, trivial⟩,
            ⟨trivial, id, trivial⟩,
            ⟨trivial, id, trivial⟩,
            ⟨trivial, trivial, trivial⟩⟩
    · intro h; cases h
    · intro h; cases h
  · -- body_disputatio
    simp [body_disputatio, canonicalWitness,
          disputatio_q41_a1, disputatio_q41_a2,
          disputatio_q42_a1, disputatio_q42_a2,
          disputatio_q43_a1, disputatio_q43_a2, disputatio_q43_a3, disputatio_q43_a4,
          disputatio_q43_a5, disputatio_q43_a6, disputatio_q43_a7, disputatio_q43_a8,
          disputatio_q44_a1, disputatio_q44_a2, disputatio_q44_a3, disputatio_q44_a4,
          disputatio_q44_a5, disputatio_q44_a6, disputatio_q44_a7, disputatio_q44_a8,
          disputatio_q45_a1, disputatio_q45_a2, disputatio_q45_a3, disputatio_q45_a4,
          disputatio_q45_a5, disputatio_q45_a6,
          id_II_II_q41_a1, id_II_II_q41_a2,
          id_II_II_q42_a1, id_II_II_q42_a2,
          id_II_II_q43_a1, id_II_II_q43_a2, id_II_II_q43_a3, id_II_II_q43_a4,
          id_II_II_q43_a5, id_II_II_q43_a6, id_II_II_q43_a7, id_II_II_q43_a8,
          id_II_II_q44_a1, id_II_II_q44_a2, id_II_II_q44_a3, id_II_II_q44_a4,
          id_II_II_q44_a5, id_II_II_q44_a6, id_II_II_q44_a7, id_II_II_q44_a8,
          id_II_II_q45_a1, id_II_II_q45_a2, id_II_II_q45_a3, id_II_II_q45_a4,
          id_II_II_q45_a5, id_II_II_q45_a6]

/--
@provenance st_id="II-II.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "Seditio", "Scandalum", "Sapientia", "PeccatumMortale"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (denying strife's sinfulness, claiming tyrannicide is simpliciter sedition, or claiming the gift of wisdom coexists with mortal sin) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q41_Q45_DeCaritateState, ¬ M.rixaSemperImportatPeccatum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q41_Q45_DeCaritateState, M.perturbatioTyrannidisEstSeditioSimpliciter ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q41_Q45_DeCaritateState, M.sapientiaDonumCumPeccatoMortali ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with rixaSemperImportatPeccatum := False }, id, ?_⟩,
          ⟨{ canonicalWitness with perturbatioTyrannidisEstSeditioSimpliciter := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with sapientiaDonumCumPeccatoMortali := True }, trivial, ?_⟩⟩
  · intro hB
    exact hB.2.1.1.2.1
  · intro hB
    exact hB.2.2.1.2.2.2.2.1 trivial
  · intro hB
    exact hB.2.2.2.2.2.1.2.2.2.1.2.1 trivial

end FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate
