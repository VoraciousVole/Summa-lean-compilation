import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Veritas", "Mendacium", "Intentio", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "Amicitia", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "ActusHominis", "Lex", "MediumRei", "MediumRationis", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Virtus", "Vitium"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 110-114 (De Iustitia / truth and allied social virtues and vices: lying, dissimulation, hypocrisy, boasting, irony, and friendliness/affability), covering all 14 articles, explicit ImplicitPremises (IP-1101..IP-1105) integration without PhysicalCosmology dependence, and many-to-many Disputatio resolution theorems including both non-bijective articles (II-II.q110.a2 and II-II.q111.a4)."
-/
namespace FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Teleological/moral division of lying by sin-aggravating or diminishing end (`II-II.q110.a2`). -/
inductive SpeciesMendaciiTeleologica where
  | perniciosum
  | officiosum
  | iocosum
  deriving DecidableEq, Repr

/-- Essential division of lying relative to truth by excess or defect (`II-II.q110.a2`). -/
inductive SpeciesMendaciiEssentialis where
  | iactantia
  | ironia
  deriving DecidableEq, Repr

/-- Canonical locus carrier across `ST II-II, qq. 110-114`. -/
inductive LocusMendaciiEtVirtutis where
  | falsitasMaterialis
  | falsitasFormalis
  | mendaciumPerniciosum
  | mendaciumOfficiosum
  | mendaciumIocosum
  | simulatioCommunis
  | hypocrisisUtSpecies
  | iactantiaUtExcessus
  | ironiaUtDefectus
  | affabilitasSocialis
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q110_a1 : ArticulusId := ⟨"II-II.q110.a1"⟩
def id_II_II_q110_a2 : ArticulusId := ⟨"II-II.q110.a2"⟩
def id_II_II_q110_a3 : ArticulusId := ⟨"II-II.q110.a3"⟩
def id_II_II_q110_a4 : ArticulusId := ⟨"II-II.q110.a4"⟩

def id_II_II_q111_a1 : ArticulusId := ⟨"II-II.q111.a1"⟩
def id_II_II_q111_a2 : ArticulusId := ⟨"II-II.q111.a2"⟩
def id_II_II_q111_a3 : ArticulusId := ⟨"II-II.q111.a3"⟩
def id_II_II_q111_a4 : ArticulusId := ⟨"II-II.q111.a4"⟩

def id_II_II_q112_a1 : ArticulusId := ⟨"II-II.q112.a1"⟩
def id_II_II_q112_a2 : ArticulusId := ⟨"II-II.q112.a2"⟩

def id_II_II_q113_a1 : ArticulusId := ⟨"II-II.q113.a1"⟩
def id_II_II_q113_a2 : ArticulusId := ⟨"II-II.q113.a2"⟩

def id_II_II_q114_a1 : ArticulusId := ⟨"II-II.q114.a1"⟩
def id_II_II_q114_a2 : ArticulusId := ⟨"II-II.q114.a2"⟩

def ratio_PerAccidensExScandaloVelFine : Ratio := ⟨"per accidens ex scandalo vel fine contra caritatem"⟩
def ratio_ExDefectuSanctitatisEtFine   : Ratio := ⟨"secundum quid ex fine contra caritatem vel defectu caritatis"⟩
def ratio_ExIntentioneVanaSineMalitia  : Ratio := ⟨"ex sola vanitate mendacii sine malitia"⟩

/-! ### Canonical Domain State (`II_II_Q110_Q114_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Veritas", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis"]
@english_summary "Open record state for ST II-II qq. 110-114 unifying explicit ImplicitPremises (IP-1101..IP-1105), Kernel interfaces, doctrinal propositions for all 14 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q110_Q114_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-1101..IP-1105; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia.ImplicitPremisesII_II_Q110_Q114_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                      : OrdoModalis
  actusManifestationis             : GenusActus
  distFalsitasMaterialisEtFormalis : DistinctioReEtRatione LocusMendaciiEtVirtutis
  causalitasMendaciiPerSe          : CausalitasModus
  qualGravitasMendacii             : QualifiedPred LocusMendaciiEtVirtutis Ratio
  distSimulatioEtHypocrisis        : DistinctioReEtRatione LocusMendaciiEtVirtutis
  qualGravitasHypocrisis           : QualifiedPred LocusMendaciiEtVirtutis Ratio
  distIactantiaEtIronia            : DistinctioReEtRatione LocusMendaciiEtVirtutis
  mediumAffabilitatis              : MediumVirtutis
  lexOrdinationisSocialis          : Lex LocusMendaciiEtVirtutis

  -- Core doctrinal state: Quaestio 110 (De Mendacio)
  -- a1: Whether lying is always opposed to truth
  mendaciumSemperVeritatiOpponitur          : Prop
  ratioMendaciiExFalsitateFormaliSumitur    : Prop
  mendaciumNonOpponiturVeritati             : Prop
  -- a2: Sufficiency of division into officious, jocose, and mischievous lies
  divisioMendaciiTripartitaSufficiens       : Prop
  speciesTeleologicaeDistinctae             : SpeciesMendaciiTeleologica → Prop
  speciesEssentialesPerExcessumEtDefectum   : SpeciesMendaciiEssentialis → Prop
  divisioMendaciiInsufficiens               : Prop
  -- a3: Whether every lie is a sin
  omneMendaciumEstPeccatum                  : Prop
  mendaciumExGenereInIndebitamMateriamFertur : Prop
  finisBonusExcusatMendaciumAPeccato        : Prop
  licetMentiriAdLiberandumAPericulo         : Prop
  licetVeritatemOccultarePrudenter          : Prop
  -- a4: Whether every lie is a mortal sin
  mendaciumPerniciosumEstMortalePerSe       : Prop
  mendaciumIocosumEtOfficiosumVenialiaPerSe : Prop
  omneMendaciumEstPeccatumMortale           : Prop

  -- Core doctrinal state: Quaestio 111 (De Simulatione et Hypocrisi)
  -- a1: Whether all dissimulation is a sin
  omnisSimulatioEstPeccatum                 : Prop
  simulatioEstMendaciumInFactis             : Prop
  occultatioPrudensSineFalsitateEstSimulatio : Prop
  -- a2: Whether hypocrisy is the same as dissimulation
  hypocrisisEstSpeciesSimulationis          : Prop
  hypocritaSimulatPersonamAlterius          : Prop
  omnisSimulatioEstHypocrisis               : Prop
  -- a3: Whether hypocrisy is contrary to the virtue of truth
  hypocrisisDirecteOpponiturVeritati        : Prop
  hypocrisisPerAccidensAdSuperbiamOrdinatur : Prop
  hypocrisisEstVirtutiVeritatisConsona      : Prop
  -- a4: Whether hypocrisy is always a mortal sin
  hypocrisisSineCuraSanctitatisEstMortalis  : Prop
  simulatioExVanitateSolaPotestEsseVenialis : Prop
  omnisHypocrisisSemperEstPeccatumMortale   : Prop

  -- Core doctrinal state: Quaestio 112 (De Iactantia)
  -- a1: Whether boasting is opposed to the virtue of truth
  iactantiaOpponiturVeritatiPerExcessum     : Prop
  mensuraVeritatisPrimariaEstSecundumSe     : Prop
  iactantiaEstConformisVirtutiVeritatis     : Prop
  -- a2: Whether boasting is a mortal sin
  iactantiaContraCaritatemEstMortalis       : Prop
  iactantiaExSolaVanitateEstVenialis        : Prop
  omnisIactantiaSemperEstPeccatumMortale    : Prop

  -- Core doctrinal state: Quaestio 113 (De Ironia)
  -- a1: Whether irony is a sin
  ironiaFalsaPerDefectumEstPeccatum         : Prop
  occultatioModestaSalvaVeritateNonEstPeccatum : Prop
  ironiaNumquamEstPeccatum                  : Prop
  -- a2: Whether irony is a less grievous sin than boasting
  ironiaEstMinusGravisQuamIactantiaPerSe    : Prop
  iactantiaExVilioreMotivoProcedit          : Prop
  ironiaPerSeEstGraviorQuamIactantia        : Prop

  -- Core doctrinal state: Quaestio 114 (De Amicitia sive Affabilitate)
  -- a1: Whether friendliness is a special virtue
  affabilitasEstSpecialisVirtus             : Prop
  affabilitasOrdinatConvictumHumanum        : Prop
  affabilitasNonEstSpecialisVirtus          : Prop
  -- a2: Whether friendliness is a part of justice
  affabilitasEstParsPotentialisIustitiae    : Prop
  affabilitasRedditDebitumHonestatis        : Prop
  affabilitasRedditDebitumLegaleStrictum    : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 14 Articles) -/

def disputatio_q110_a1 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q110_a1 = 3 ∧
  M.numSedContra id_II_II_q110_a1 = 1 ∧
  M.numResponsiones id_II_II_q110_a1 = 3 ∧
  M.resolvit id_II_II_q110_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q110_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q110_a1 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q110.a2` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q110_a2 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q110_a2 ∧
  M.numObiectiones id_II_II_q110_a2 = 3 ∧
  M.numSedContra id_II_II_q110_a2 = 1 ∧
  M.numResponsiones id_II_II_q110_a2 = 0 ∧
  M.directeResponsus id_II_II_q110_a2 1 ∧
  M.directeResponsus id_II_II_q110_a2 2 ∧
  M.directeResponsus id_II_II_q110_a2 3

def disputatio_q110_a3 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q110_a3 = 6 ∧
  M.numSedContra id_II_II_q110_a3 = 1 ∧
  M.numResponsiones id_II_II_q110_a3 = 6 ∧
  M.resolvit id_II_II_q110_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q110_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q110_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q110_a3 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q110_a3 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q110_a3 6 6 .refutedPremise

def disputatio_q110_a4 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q110_a4 = 5 ∧
  M.numSedContra id_II_II_q110_a4 = 1 ∧
  M.numResponsiones id_II_II_q110_a4 = 5 ∧
  M.resolvit id_II_II_q110_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q110_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q110_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q110_a4 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q110_a4 5 5 .refutedPremise

def disputatio_q111_a1 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q111_a1 = 4 ∧
  M.numSedContra id_II_II_q111_a1 = 1 ∧
  M.numResponsiones id_II_II_q111_a1 = 4 ∧
  M.resolvit id_II_II_q111_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q111_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q111_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q111_a1 4 4 .refutedPremise

def disputatio_q111_a2 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q111_a2 = 3 ∧
  M.numSedContra id_II_II_q111_a2 = 1 ∧
  M.numResponsiones id_II_II_q111_a2 = 3 ∧
  M.resolvit id_II_II_q111_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q111_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q111_a2 3 3 .refutedPremise

def disputatio_q111_a3 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q111_a3 = 3 ∧
  M.numSedContra id_II_II_q111_a3 = 1 ∧
  M.numResponsiones id_II_II_q111_a3 = 3 ∧
  M.resolvit id_II_II_q111_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q111_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q111_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q111.a4` (3 OBJ, 3 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q111_a4 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q111_a4 ∧
  M.numObiectiones id_II_II_q111_a4 = 3 ∧
  M.numSedContra id_II_II_q111_a4 = 3 ∧
  M.numResponsiones id_II_II_q111_a4 = 0 ∧
  M.directeResponsus id_II_II_q111_a4 1 ∧
  M.directeResponsus id_II_II_q111_a4 2 ∧
  M.directeResponsus id_II_II_q111_a4 3

def disputatio_q112_a1 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q112_a1 = 3 ∧
  M.numSedContra id_II_II_q112_a1 = 1 ∧
  M.numResponsiones id_II_II_q112_a1 = 3 ∧
  M.resolvit id_II_II_q112_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q112_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q112_a1 3 3 .distinguishedSecundumQuid

def disputatio_q112_a2 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q112_a2 = 3 ∧
  M.numSedContra id_II_II_q112_a2 = 1 ∧
  M.numResponsiones id_II_II_q112_a2 = 3 ∧
  M.resolvit id_II_II_q112_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q112_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q112_a2 3 3 .refutedPremise

def disputatio_q113_a1 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q113_a1 = 3 ∧
  M.numSedContra id_II_II_q113_a1 = 1 ∧
  M.numResponsiones id_II_II_q113_a1 = 3 ∧
  M.resolvit id_II_II_q113_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q113_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q113_a1 3 3 .refutedPremise

def disputatio_q113_a2 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q113_a2 = 3 ∧
  M.numSedContra id_II_II_q113_a2 = 1 ∧
  M.numResponsiones id_II_II_q113_a2 = 3 ∧
  M.resolvit id_II_II_q113_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q113_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q113_a2 3 3 .refutedPremise

def disputatio_q114_a1 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q114_a1 = 3 ∧
  M.numSedContra id_II_II_q114_a1 = 1 ∧
  M.numResponsiones id_II_II_q114_a1 = 3 ∧
  M.resolvit id_II_II_q114_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q114_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q114_a1 3 3 .refutedPremise

def disputatio_q114_a2 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q114_a2 = 3 ∧
  M.numSedContra id_II_II_q114_a2 = 1 ∧
  M.numResponsiones id_II_II_q114_a2 = 3 ∧
  M.resolvit id_II_II_q114_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q114_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q114_a2 3 3 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-1101..IP-1105 conjunction for `II_II_Q110_Q114_DeIustitia`. -/
def body_implicit_premises (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.ip.ip_1101_specification_actus_et_falsitas_formalis ∧
  M.ip.ip_1102_teleologia_signi_et_criterium_caritatis ∧
  M.ip.ip_1103_simulatio_operum_et_contrarietas_hypocrisis ∧
  M.ip.ip_1104_excessus_iactantiae_et_defectus_ironiae ∧
  M.ip.ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis

/-- Core doctrinal conjunction for `ST II-II, q. 110` (aa. 1-4: De Mendacio). -/
def body_q110 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  -- q110.a1: Lying is always opposed to truth via formal falsehood
  (M.mendaciumSemperVeritatiOpponitur ∧
   M.ratioMendaciiExFalsitateFormaliSumitur ∧
   ¬ M.mendaciumNonOpponiturVeritati ∧
   M.actusManifestationis = .actusHumanus ∧
   M.distFalsitasMaterialisEtFormalis.idemRe .mendaciumPerniciosum .mendaciumPerniciosum ∧
   M.distFalsitasMaterialisEtFormalis.differensRatione .falsitasMaterialis .falsitasFormalis) ∧
  -- q110.a2: Sufficiency of division of lies
  (M.divisioMendaciiTripartitaSufficiens ∧
   ¬ M.divisioMendaciiInsufficiens ∧
   M.speciesTeleologicaeDistinctae .perniciosum ∧
   M.speciesTeleologicaeDistinctae .officiosum ∧
   M.speciesTeleologicaeDistinctae .iocosum ∧
   M.speciesEssentialesPerExcessumEtDefectum .iactantia ∧
   M.speciesEssentialesPerExcessumEtDefectum .ironia) ∧
  -- q110.a3: Every lie is a sin ex genere
  (M.omneMendaciumEstPeccatum ∧
   M.mendaciumExGenereInIndebitamMateriamFertur ∧
   ¬ M.finisBonusExcusatMendaciumAPeccato ∧
   M.causalitasMendaciiPerSe = .perSe ∧
   ¬ M.licetMentiriAdLiberandumAPericulo ∧
   M.licetVeritatemOccultarePrudenter) ∧
  -- q110.a4: Not every lie is a mortal sin
  (M.mendaciumPerniciosumEstMortalePerSe ∧
   M.mendaciumIocosumEtOfficiosumVenialiaPerSe ∧
   ¬ M.omneMendaciumEstPeccatumMortale ∧
   M.qualGravitasMendacii.simpliciter .mendaciumPerniciosum ∧
   ¬ M.qualGravitasMendacii.simpliciter .mendaciumIocosum ∧
   ¬ M.qualGravitasMendacii.simpliciter .mendaciumOfficiosum ∧
   M.qualGravitasMendacii.secundumQuid ratio_PerAccidensExScandaloVelFine .mendaciumOfficiosum)

/-- Core doctrinal conjunction for `ST II-II, q. 111` (aa. 1-4: De Simulatione et Hypocrisi). -/
def body_q111 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  -- q111.a1: All dissimulation is a sin (lie in deeds)
  (M.omnisSimulatioEstPeccatum ∧
   M.simulatioEstMendaciumInFactis ∧
   ¬ M.occultatioPrudensSineFalsitateEstSimulatio) ∧
  -- q111.a2: Hypocrisy is a species of dissimulation (feigning another's persona)
  (M.hypocrisisEstSpeciesSimulationis ∧
   M.hypocritaSimulatPersonamAlterius ∧
   ¬ M.omnisSimulatioEstHypocrisis ∧
   M.distSimulatioEtHypocrisis.idemRe .simulatioCommunis .simulatioCommunis ∧
   M.distSimulatioEtHypocrisis.differensRatione .simulatioCommunis .hypocrisisUtSpecies) ∧
  -- q111.a3: Hypocrisy is directly opposed to truth by specific form
  (M.hypocrisisDirecteOpponiturVeritati ∧
   M.hypocrisisPerAccidensAdSuperbiamOrdinatur ∧
   ¬ M.hypocrisisEstVirtutiVeritatisConsona) ∧
  -- q111.a4: Hypocrisy is not always a mortal sin
  (M.hypocrisisSineCuraSanctitatisEstMortalis ∧
   M.simulatioExVanitateSolaPotestEsseVenialis ∧
   ¬ M.omnisHypocrisisSemperEstPeccatumMortale ∧
   M.qualGravitasHypocrisis.simpliciter .hypocrisisUtSpecies ∧
   ¬ M.qualGravitasHypocrisis.simpliciter .simulatioCommunis ∧
   M.qualGravitasHypocrisis.secundumQuid ratio_ExDefectuSanctitatisEtFine .simulatioCommunis)

/-- Core doctrinal conjunction for `ST II-II, q. 112` (aa. 1-2: De Iactantia). -/
def body_q112 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  -- q112.a1: Boasting is opposed to truth by excess
  (M.iactantiaOpponiturVeritatiPerExcessum ∧
   M.mensuraVeritatisPrimariaEstSecundumSe ∧
   ¬ M.iactantiaEstConformisVirtutiVeritatis) ∧
  -- q112.a2: Boasting is mortal when contrary to charity, venial from mere vanity
  (M.iactantiaContraCaritatemEstMortalis ∧
   M.iactantiaExSolaVanitateEstVenialis ∧
   ¬ M.omnisIactantiaSemperEstPeccatumMortale)

/-- Core doctrinal conjunction for `ST II-II, q. 113` (aa. 1-2: De Ironia). -/
def body_q113 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  -- q113.a1: Irony falsely belittling oneself is a sin (modest concealment is not)
  (M.ironiaFalsaPerDefectumEstPeccatum ∧
   M.occultatioModestaSalvaVeritateNonEstPeccatum ∧
   ¬ M.ironiaNumquamEstPeccatum) ∧
  -- q113.a2: Irony is per se a less grievous sin than boasting
  (M.ironiaEstMinusGravisQuamIactantiaPerSe ∧
   M.iactantiaExVilioreMotivoProcedit ∧
   ¬ M.ironiaPerSeEstGraviorQuamIactantia ∧
   M.distIactantiaEtIronia.idemRe .iactantiaUtExcessus .iactantiaUtExcessus ∧
   M.distIactantiaEtIronia.differensRatione .iactantiaUtExcessus .ironiaUtDefectus)

/-- Core doctrinal conjunction for `ST II-II, q. 114` (aa. 1-2: De Affabilitate). -/
def body_q114 (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  -- q114.a1: Friendliness (affabilitas) is a special virtue
  (M.affabilitasEstSpecialisVirtus ∧
   M.affabilitasOrdinatConvictumHumanum ∧
   ¬ M.affabilitasNonEstSpecialisVirtus ∧
   M.mediumAffabilitatis = .mediumRationis) ∧
  -- q114.a2: Friendliness is a potential part of justice (debitum honestatis)
  (M.affabilitasEstParsPotentialisIustitiae ∧
   M.affabilitasRedditDebitumHonestatis ∧
   ¬ M.affabilitasRedditDebitumLegaleStrictum ∧
   estLexVera M.lexOrdinationisSocialis ∧
   M.lexOrdinationisSocialis.praecipit .affabilitasSocialis ∧
   M.ordoModalis.conveniens M.affabilitasRedditDebitumHonestatis ∧
   ¬ M.ordoModalis.necessariumAbsolute M.affabilitasRedditDebitumHonestatis)

/-- Conjunction of all 14 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  disputatio_q110_a1 M ∧ disputatio_q110_a2 M ∧ disputatio_q110_a3 M ∧ disputatio_q110_a4 M ∧
  disputatio_q111_a1 M ∧ disputatio_q111_a2 M ∧ disputatio_q111_a3 M ∧ disputatio_q111_a4 M ∧
  disputatio_q112_a1 M ∧ disputatio_q112_a2 M ∧
  disputatio_q113_a1 M ∧ disputatio_q113_a2 M ∧
  disputatio_q114_a1 M ∧ disputatio_q114_a2 M

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 110-114, explicitly integrating ImplicitPremises IP-1101..IP-1105 and all 14 Disputatio graphs (including both non-bijective articles II-II.q110.a2 and II-II.q111.a4) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  body_implicit_premises M ∧
  body_q110 M ∧
  body_q111 M ∧
  body_q112 M ∧
  body_q113 M ∧
  body_q114 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 14 Articles) -/

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Veritas", "ActusHumanus", "ActusHominis", "Intentio", "IdemRe", "DifferensRatione"]
@english_summary "Lying is always opposed to the virtue of truth because its specific ratio is taken from formal falsehood (the deliberate will to speak contrary to one's mind), distinct conceptually from material falsehood (IP-1101)."
-/
theorem thm_II_II_q110_a1 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1101_specification_actus_et_falsitas_formalis ∧
    M.mendaciumSemperVeritatiOpponitur ∧
    M.ratioMendaciiExFalsitateFormaliSumitur ∧
    ¬ M.mendaciumNonOpponiturVeritati ∧
    M.actusManifestationis = .actusHumanus ∧
    M.distFalsitasMaterialisEtFormalis.idemRe .mendaciumPerniciosum .mendaciumPerniciosum ∧
    M.distFalsitasMaterialisEtFormalis.differensRatione .falsitasMaterialis .falsitasFormalis ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, h5, h6, (M.ip.bridge_ip_1101_falsitas_formalis hip1).1⟩

/--
@provenance st_id="II-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Iactantia", "Ironia", "Ratio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q110.a2: lies divide essentially by excess (iactantia) and defect (ironia), and sufficiently on the part of the sin-aggravating or diminishing end into mischievous, officious, and jocose lies (IP-1101)."
-/
theorem thm_II_II_q110_a2 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1101_specification_actus_et_falsitas_formalis ∧
    M.divisioMendaciiTripartitaSufficiens ∧
    ¬ M.divisioMendaciiInsufficiens ∧
    M.speciesTeleologicaeDistinctae .perniciosum ∧
    M.speciesTeleologicaeDistinctae .officiosum ∧
    M.speciesTeleologicaeDistinctae .iocosum ∧
    M.speciesEssentialesPerExcessumEtDefectum .iactantia ∧
    M.speciesEssentialesPerExcessumEtDefectum .ironia ∧
    (SpeciesMendaciiEssentialis.iactantia ≠ SpeciesMendaciiEssentialis.ironia) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, ⟨h1, h2, h3, h4, h5, h6, h7⟩, _⟩, _⟩
  refine ⟨hip1, h1, h2, h3, h4, h5, h6, h7, ?_⟩
  decide

/--
@provenance st_id="II-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "PerSe", "PerAccidens", "Intentio"]
@english_summary "Every lie is intrinsically a sin per se because words naturally signify mental concepts and speaking against one's mind bears on undue matter, so no good intention can make a lie lawful—not even to rescue another from danger or death, whereas prudent concealment without falsehood remains lawful (ad 4, IP-1102)."
-/
theorem thm_II_II_q110_a3 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1102_teleologia_signi_et_criterium_caritatis ∧
    M.omneMendaciumEstPeccatum ∧
    M.mendaciumExGenereInIndebitamMateriamFertur ∧
    ¬ M.finisBonusExcusatMendaciumAPeccato ∧
    M.causalitasMendaciiPerSe = .perSe ∧
    ¬ M.licetMentiriAdLiberandumAPericulo ∧
    M.licetVeritatemOccultarePrudenter ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  rcases hB with ⟨⟨_, hip2, _⟩, ⟨_, _, ⟨h1, h2, h3, h4, hNonLib, hOcc⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4, hNonLib, hOcc, (M.ip.bridge_ip_1102_signum_et_caritas hip2).1⟩

/--
@provenance st_id="II-II.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Not every lie is a mortal sin: mischievous lies oppose charity and are mortal per se (simpliciter), whereas jocose and officious lies are venial per se unless aggravated per accidens (secundum quid) by scandal or malice (IP-1102)."
-/
theorem thm_II_II_q110_a4 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1102_teleologia_signi_et_criterium_caritatis ∧
    M.mendaciumPerniciosumEstMortalePerSe ∧
    M.mendaciumIocosumEtOfficiosumVenialiaPerSe ∧
    ¬ M.omneMendaciumEstPeccatumMortale ∧
    M.qualGravitasMendacii.simpliciter .mendaciumPerniciosum ∧
    ¬ M.qualGravitasMendacii.simpliciter .mendaciumIocosum ∧
    ¬ M.qualGravitasMendacii.simpliciter .mendaciumOfficiosum ∧
    M.qualGravitasMendacii.secundumQuid ratio_PerAccidensExScandaloVelFine .mendaciumOfficiosum := by
  rcases hB with ⟨⟨_, hip2, _⟩, ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6, h7⟩⟩, _⟩
  have hDist := (M.ip.bridge_ip_1102_signum_et_caritas hip2).2
    M.qualGravitasMendacii .mendaciumOfficiosum ratio_PerAccidensExScandaloVelFine h6 h7
  exact ⟨hip2, h1, h2, h3, h4, h5, hDist.1, hDist.2⟩

/--
@provenance st_id="II-II.q111.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simulatio", "Mendacium", "Veritas", "PerSe"]
@english_summary "All dissimulation (simulatio) is a sin because outward deeds signify like words, making dissimulation a lie told in deeds—distinct from prudent non-disclosure without contrary signification (IP-1103)."
-/
theorem thm_II_II_q111_a1 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1103_simulatio_operum_et_contrarietas_hypocrisis ∧
    M.omnisSimulatioEstPeccatum ∧
    M.simulatioEstMendaciumInFactis ∧
    ¬ M.occultatioPrudensSineFalsitateEstSimulatio := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "Simulatio", "Persona", "IdemRe", "DifferensRatione"]
@english_summary "Hypocrisy is not identical with all dissimulation but is a determinate species of dissimulation wherein a person feigns another's persona, especially a sinner simulating sanctity (IP-1103)."
-/
theorem thm_II_II_q111_a2 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1103_simulatio_operum_et_contrarietas_hypocrisis ∧
    M.hypocrisisEstSpeciesSimulationis ∧
    M.hypocritaSimulatPersonamAlterius ∧
    ¬ M.omnisSimulatioEstHypocrisis ∧
    M.distSimulatioEtHypocrisis.idemRe .simulatioCommunis .simulatioCommunis ∧
    M.distSimulatioEtHypocrisis.differensRatione .simulatioCommunis .hypocrisisUtSpecies ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "simulatio") (Ratio.mk "simulatio") ∧
      D.differensRatione (Ratio.mk "simulatioCommunis") (Ratio.mk "hypocrisis")) := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨_, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3, h4, h5, (M.ip.bridge_ip_1103_simulatio_et_hypocrisis hip3).2⟩

/--
@provenance st_id="II-II.q111.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "Veritas", "Virtus", "PerAccidens"]
@english_summary "By its specific form (Metaphysics X), hypocrisy is directly contrary to the virtue of truth because it signifies a sanctity one lacks, though per accidens it may be ordered to pride or other vices (IP-1103)."
-/
theorem thm_II_II_q111_a3 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1103_simulatio_operum_et_contrarietas_hypocrisis ∧
    M.hypocrisisDirecteOpponiturVeritati ∧
    M.hypocrisisPerAccidensAdSuperbiamOrdinatur ∧
    ¬ M.hypocrisisEstVirtutiVeritatisConsona := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨_, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q111.a4: hypocrisy is a mortal sin when one cares only to appear holy without charity or acts against charity, whereas simulation from mere vanity without opposing charity can be venial (IP-1103)."
-/
theorem thm_II_II_q111_a4 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1103_simulatio_operum_et_contrarietas_hypocrisis ∧
    M.hypocrisisSineCuraSanctitatisEstMortalis ∧
    M.simulatioExVanitateSolaPotestEsseVenialis ∧
    ¬ M.omnisHypocrisisSemperEstPeccatumMortale ∧
    M.qualGravitasHypocrisis.simpliciter .hypocrisisUtSpecies ∧
    ¬ M.qualGravitasHypocrisis.simpliciter .simulatioCommunis ∧
    M.qualGravitasHypocrisis.secundumQuid ratio_ExDefectuSanctitatisEtFine .simulatioCommunis ∧
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter (Ratio.mk "simulatioPerfectaVenialis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "simulatioPerfectaVenialis")) := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6⟩⟩, _⟩
  exact ⟨hip3, h1, h2, h3, h4, h5, h6, (M.ip.bridge_ip_1103_simulatio_et_hypocrisis hip3).1⟩

/--
@provenance st_id="II-II.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iactantia", "Veritas", "SecundumSe"]
@english_summary "Boasting (iactantia) is opposed to the virtue of truth by way of excess, measured primarily against what one actually is in se rather than merely against others' esteem (IP-1104)."
-/
theorem thm_II_II_q112_a1 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1104_excessus_iactantiae_et_defectus_ironiae ∧
    M.iactantiaOpponiturVeritatiPerExcessum ∧
    M.mensuraVeritatisPrimariaEstSecundumSe ∧
    ¬ M.iactantiaEstConformisVirtutiVeritatis := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q112.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iactantia", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Boasting is a mortal sin when opposed to charity (in its matter or malicious end), whereas boasting merely from vain delight in self-praise without opposing God or neighbor is a venial sin (IP-1104)."
-/
theorem thm_II_II_q112_a2 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1104_excessus_iactantiae_et_defectus_ironiae ∧
    M.iactantiaContraCaritatemEstMortalis ∧
    M.iactantiaExSolaVanitateEstVenialis ∧
    ¬ M.omnisIactantiaSemperEstPeccatumMortale := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, ⟨_, ⟨h1, h2, h3⟩⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ironia", "Veritas", "PeccatumVeniale"]
@english_summary "Irony (falsely attributing defect or denying real excellence) is a sin by defect against truth, whereas modestly concealing greater gifts while speaking truth is not irony and not a sin (IP-1104)."
-/
theorem thm_II_II_q113_a1 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1104_excessus_iactantiae_et_defectus_ironiae ∧
    M.ironiaFalsaPerDefectumEstPeccatum ∧
    M.occultatioModestaSalvaVeritateNonEstPeccatum ∧
    ¬ M.ironiaNumquamEstPeccatum := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q113.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ironia", "Iactantia", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Sharing personal matter with boasting, irony is per se a less grievous sin than boasting because boasting ordinarily springs from viler motives (gain or honor), unless irony aims per accidens at cunning deception (IP-1104)."
-/
theorem thm_II_II_q113_a2 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1104_excessus_iactantiae_et_defectus_ironiae ∧
    M.ironiaEstMinusGravisQuamIactantiaPerSe ∧
    M.iactantiaExVilioreMotivoProcedit ∧
    ¬ M.ironiaPerSeEstGraviorQuamIactantia ∧
    M.distIactantiaEtIronia.idemRe .iactantiaUtExcessus .iactantiaUtExcessus ∧
    M.distIactantiaEtIronia.differensRatione .iactantiaUtExcessus .ironiaUtDefectus ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, ⟨h1, h2, h3, h4, h5⟩⟩, _⟩
  exact ⟨hip4, h1, h2, h3, h4, h5, (M.ip.bridge_ip_1104_iactantia_vs_ironia hip4).2⟩

/--
@provenance st_id="II-II.q114.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Amicitia", "Virtus", "MediumRationis", "MediumRei"]
@english_summary "Friendliness (affabilitas) is a special moral virtue because human social cohabitation requires a distinct ratio boni—becoming order in mutual words and deeds—observing a rational mean (mediumRationis) (IP-1105)."
-/
theorem thm_II_II_q114_a1 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis ∧
    M.affabilitasEstSpecialisVirtus ∧
    M.affabilitasOrdinatConvictumHumanum ∧
    ¬ M.affabilitasNonEstSpecialisVirtus ∧
    M.mediumAffabilitatis = .mediumRationis ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, (M.ip.bridge_ip_1105_affabilitas_et_debitum hip5).2.2⟩

/--
@provenance st_id="II-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Iustitia", "DebitumHonestatis", "Lex", "Conveniens"]
@english_summary "Friendliness is annexed to justice as a potential part: directed ad alterum, it renders a debt of equity (debitum honestatis) rather than strict legal debt, fittingly yielding when a higher good requires displeasing another (IP-1105)."
-/
theorem thm_II_II_q114_a2 (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis ∧
    M.affabilitasEstParsPotentialisIustitiae ∧
    M.affabilitasRedditDebitumHonestatis ∧
    ¬ M.affabilitasRedditDebitumLegaleStrictum ∧
    M.lexOrdinationisSocialis.estOrdinatioRationis ∧
    M.lexOrdinationisSocialis.adBonumCommune ∧
    M.lexOrdinationisSocialis.praecipit .affabilitasSocialis ∧
    M.ordoModalis.conveniens M.affabilitasRedditDebitumHonestatis ∧
    M.ordoModalis.possibile M.affabilitasRedditDebitumHonestatis ∧
    ¬ M.ordoModalis.necessariumAbsolute M.affabilitasRedditDebitumHonestatis := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, ⟨h1, h2, h3, h4, h5, h6, h7⟩⟩, _⟩
  have hLex := (M.ip.bridge_ip_1105_affabilitas_et_debitum hip5).1 M.lexOrdinationisSocialis h4
  exact ⟨hip5, h1, h2, h3, hLex.1, hLex.2, h5, h6, M.ordoModalis.conv_impl_poss _ h6, h7⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (Both Flagged Articles) -/

/--
@provenance st_id="II-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Iactantia", "Ironia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q110.a2 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q110_a2_non_bijective
    (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q110_a2 ∧
    M.numObiectiones id_II_II_q110_a2 = 3 ∧
    M.numSedContra id_II_II_q110_a2 = 1 ∧
    M.numResponsiones id_II_II_q110_a2 = 0 ∧
    M.numResponsiones id_II_II_q110_a2 < M.numObiectiones id_II_II_q110_a2 ∧
    M.directeResponsus id_II_II_q110_a2 1 ∧
    M.directeResponsus id_II_II_q110_a2 2 ∧
    M.directeResponsus id_II_II_q110_a2 3 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Non-bijective Disputatio theorem for II-II.q111.a4 certifying 3 OBJ, 3 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q111_a4_non_bijective
    (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q111_a4 ∧
    M.numObiectiones id_II_II_q111_a4 = 3 ∧
    M.numSedContra id_II_II_q111_a4 = 3 ∧
    M.numResponsiones id_II_II_q111_a4 = 0 ∧
    M.numResponsiones id_II_II_q111_a4 < M.numObiectiones id_II_II_q111_a4 ∧
    M.directeResponsus id_II_II_q111_a4 1 ∧
    M.directeResponsus id_II_II_q111_a4 2 ∧
    M.directeResponsus id_II_II_q111_a4 3 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Hypocrisis"]
@english_summary "Summary theorem certifying both non-bijective Disputatio articles across II_II_Q110_Q114_DeIustitia (II-II.q110.a2 and II-II.q111.a4)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q110_Q114_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q110_a2 ∧
    M.estArticulusNonBijectivus id_II_II_q111_a4 :=
  ⟨(disputatio_II_II_q110_a2_non_bijective M hB).1,
   (disputatio_II_II_q111_a4_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical Ω₀ witness satisfying `RespondeoBody` for Verifier instantiation and mutant flipping. -/
private def canonicalWitness : II_II_Q110_Q114_DeIustitiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  actusManifestationis := .actusHumanus
  distFalsitasMaterialisEtFormalis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  causalitasMendaciiPerSe := .perSe
  qualGravitasMendacii := {
    simpliciter := fun x => x = .mendaciumPerniciosum
    secundumQuid := fun r x =>
      r = ratio_PerAccidensExScandaloVelFine ∧ x = .mendaciumOfficiosum
  }
  distSimulatioEtHypocrisis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualGravitasHypocrisis := {
    simpliciter := fun x => x = .hypocrisisUtSpecies
    secundumQuid := fun r x =>
      r = ratio_ExDefectuSanctitatisEtFine ∧ x = .simulatioCommunis
  }
  distIactantiaEtIronia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  mediumAffabilitatis := .mediumRationis
  lexOrdinationisSocialis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .affabilitasSocialis
  }
  mendaciumSemperVeritatiOpponitur := True
  ratioMendaciiExFalsitateFormaliSumitur := True
  mendaciumNonOpponiturVeritati := False
  divisioMendaciiTripartitaSufficiens := True
  speciesTeleologicaeDistinctae := fun _ => True
  speciesEssentialesPerExcessumEtDefectum := fun _ => True
  divisioMendaciiInsufficiens := False
  omneMendaciumEstPeccatum := True
  mendaciumExGenereInIndebitamMateriamFertur := True
  finisBonusExcusatMendaciumAPeccato := False
  licetMentiriAdLiberandumAPericulo := False
  licetVeritatemOccultarePrudenter := True
  mendaciumPerniciosumEstMortalePerSe := True
  mendaciumIocosumEtOfficiosumVenialiaPerSe := True
  omneMendaciumEstPeccatumMortale := False
  omnisSimulatioEstPeccatum := True
  simulatioEstMendaciumInFactis := True
  occultatioPrudensSineFalsitateEstSimulatio := False
  hypocrisisEstSpeciesSimulationis := True
  hypocritaSimulatPersonamAlterius := True
  omnisSimulatioEstHypocrisis := False
  hypocrisisDirecteOpponiturVeritati := True
  hypocrisisPerAccidensAdSuperbiamOrdinatur := True
  hypocrisisEstVirtutiVeritatisConsona := False
  hypocrisisSineCuraSanctitatisEstMortalis := True
  simulatioExVanitateSolaPotestEsseVenialis := True
  omnisHypocrisisSemperEstPeccatumMortale := False
  iactantiaOpponiturVeritatiPerExcessum := True
  mensuraVeritatisPrimariaEstSecundumSe := True
  iactantiaEstConformisVirtutiVeritatis := False
  iactantiaContraCaritatemEstMortalis := True
  iactantiaExSolaVanitateEstVenialis := True
  omnisIactantiaSemperEstPeccatumMortale := False
  ironiaFalsaPerDefectumEstPeccatum := True
  occultatioModestaSalvaVeritateNonEstPeccatum := True
  ironiaNumquamEstPeccatum := False
  ironiaEstMinusGravisQuamIactantiaPerSe := True
  iactantiaExVilioreMotivoProcedit := True
  ironiaPerSeEstGraviorQuamIactantia := False
  affabilitasEstSpecialisVirtus := True
  affabilitasOrdinatConvictumHumanum := True
  affabilitasNonEstSpecialisVirtus := False
  affabilitasEstParsPotentialisIustitiae := True
  affabilitasRedditDebitumHonestatis := True
  affabilitasRedditDebitumLegaleStrictum := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q110_a3 then 6
    else if aid = id_II_II_q110_a4 then 5
    else if aid = id_II_II_q111_a1 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q111_a4 then 3
    else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q110_a3 then 6
    else if aid = id_II_II_q110_a4 then 5
    else if aid = id_II_II_q111_a1 then 4
    else if aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q110_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q110_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨ (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q110_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q111_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q111_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q111_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q112_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q112_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q113_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q113_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q114_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q114_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4) ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4

/--
@provenance st_id="II-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q110_Q114_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_1101_holds, defaultIP_1102_holds, defaultIP_1103_holds,
           defaultIP_1104_holds, defaultIP_1105_holds⟩, ?_⟩
  simp [body_q110, body_q111, body_q112, body_q113, body_q114, body_disputatio,
        canonicalWitness, estLexVera,
        disputatio_q110_a1, disputatio_q110_a2, disputatio_q110_a3, disputatio_q110_a4,
        disputatio_q111_a1, disputatio_q111_a2, disputatio_q111_a3, disputatio_q111_a4,
        disputatio_q112_a1, disputatio_q112_a2,
        disputatio_q113_a1, disputatio_q113_a2,
        disputatio_q114_a1, disputatio_q114_a2,
        id_II_II_q110_a1, id_II_II_q110_a2, id_II_II_q110_a3, id_II_II_q110_a4,
        id_II_II_q111_a1, id_II_II_q111_a2, id_II_II_q111_a3, id_II_II_q111_a4,
        id_II_II_q112_a1, id_II_II_q112_a2,
        id_II_II_q113_a1, id_II_II_q113_a2,
        id_II_II_q114_a1, id_II_II_q114_a2,
        ratio_PerAccidensExScandaloVelFine, ratio_ExDefectuSanctitatisEtFine]

/--
@provenance st_id="II-II.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Hypocrisis", "Affabilitas"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (claiming a good end excuses lying from sin, every lie is a mortal sin, or friendliness renders strict legal debt) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q110_Q114_DeIustitiaState, M.finisBonusExcusatMendaciumAPeccato ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q110_Q114_DeIustitiaState, M.omneMendaciumEstPeccatumMortale ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q110_Q114_DeIustitiaState, M.affabilitasRedditDebitumLegaleStrictum ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with finisBonusExcusatMendaciumAPeccato := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with omneMendaciumEstPeccatumMortale := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with affabilitasRedditDebitumLegaleStrictum := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q110_a3 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q110_a4 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q114_a2 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q114.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Iustitia"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-1101) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q110_Q114_DeIustitiaState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia.ip_phys_1101_incidental_natural_sign_framing
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_1101_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia
