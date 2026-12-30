import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q133_Q137_DeFortitudine

/-!
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Pusillanimitas", "Magnificentia", "Parvificentia", "Consumptio", "Patientia", "Longanimitas", "Perseverantia", "Constantia", "Virtus", "Vitium", "Ratio", "Electio", "Gratia", "Caritas", "Tristitia", "Timor", "Spes", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "StatusViae", "Esse", "UltimusFinis"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 133-137 (De pusillanimitate, de magnificentia, de parvificentia, de patientia, et de perseverantia, 17 articles), integrating explicit ImplicitPremises (IP-1331..IP-1335) with PhysicalCosmology invariance and explicitly representing the non-bijective Disputatio article (II-II.q136.a5)."
-/
namespace FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q133_Q137_DeFortitudine

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  deriving DecidableEq, Repr

/-- Tripartite division of the parts of a cardinal moral virtue (`ST II-II, q. 48`; `qq. 134, 136, 137`). -/
inductive ParsVirtutis where
  | parsSubiectiva
  | parsIntegralis
  | parsPotentialis
  deriving DecidableEq, Repr

/-- Distinction of appetite and passion-object separating potential parts of fortitude. -/
inductive AppetitusSubiectum where
  | irascibilisCircaPericulaMortis
  | irascibilisCircaSpemMagniOperis
  | irascibilisCircaDiuturnitatemTemporis
  | concupiscibilisCircaTristitiamPresentem
  deriving DecidableEq, Repr

/-- Formal mode of opposition to a virtue (`ST II-II, q. 133, a. 2`; `q. 135, aa. 1-2`). -/
inductive OppositioVitii where
  | perDefectum
  | perExcessum
  deriving DecidableEq, Repr

/-- Twofold meaning of perseverance (`ST II-II, q. 137, a. 1 ad 2`; `a. 4`). -/
inductive ModusPerseverantiae where
  | habitusInfusus
  | actusFinalisUsqueAdMortem
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q133_a1 : ArticulusId := ⟨"II-II.q133.a1"⟩
def id_II_II_q133_a2 : ArticulusId := ⟨"II-II.q133.a2"⟩
def id_II_II_q134_a1 : ArticulusId := ⟨"II-II.q134.a1"⟩
def id_II_II_q134_a2 : ArticulusId := ⟨"II-II.q134.a2"⟩
def id_II_II_q134_a3 : ArticulusId := ⟨"II-II.q134.a3"⟩
def id_II_II_q134_a4 : ArticulusId := ⟨"II-II.q134.a4"⟩
def id_II_II_q135_a1 : ArticulusId := ⟨"II-II.q135.a1"⟩
def id_II_II_q135_a2 : ArticulusId := ⟨"II-II.q135.a2"⟩
def id_II_II_q136_a1 : ArticulusId := ⟨"II-II.q136.a1"⟩
def id_II_II_q136_a2 : ArticulusId := ⟨"II-II.q136.a2"⟩
def id_II_II_q136_a3 : ArticulusId := ⟨"II-II.q136.a3"⟩
def id_II_II_q136_a4 : ArticulusId := ⟨"II-II.q136.a4"⟩
def id_II_II_q136_a5 : ArticulusId := ⟨"II-II.q136.a5"⟩
def id_II_II_q137_a1 : ArticulusId := ⟨"II-II.q137.a1"⟩
def id_II_II_q137_a2 : ArticulusId := ⟨"II-II.q137.a2"⟩
def id_II_II_q137_a3 : ArticulusId := ⟨"II-II.q137.a3"⟩
def id_II_II_q137_a4 : ArticulusId := ⟨"II-II.q137.a4"⟩

def ratio_NocumentumPusillanimitatis   : Ratio := ⟨"pusillanimusEstMalusNocensProximo"⟩
def ratio_Magnificentia                : Ratio := ⟨"magnificentia"⟩
def ratio_ElectioInteriorMagnifici     : Ratio := ⟨"electioInteriorMagnifici"⟩
def ratio_InstrumentumFortunae         : Ratio := ⟨"instrumentumFortunaeExterioris"⟩
def ratio_TristitiaInExpendendo        : Ratio := ⟨"tristitiaInExpendendo"⟩
def ratio_ParvificentiaMagnosSumptus   : Ratio := ⟨"parvificentiaCircaMagnosSumptus"⟩
def ratio_IlliberalitasCommunesSumptus : Ratio := ⟨"illiberalitasCircaCommunesSumptus"⟩
def ratio_PatientiaMaxima              : Ratio := ⟨"patientiaMaximaVirtutum"⟩
def ratio_SustinentiaPropterBonum      : Ratio := ⟨"sustinentiaPropterBonum"⟩
def ratio_PatientiaContraTristitiam    : Ratio := ⟨"patientiaContraTristitiam"⟩
def ratio_LonganimitasPerSpemDistantis : Ratio := ⟨"longanimitasPerSpemDistantis"⟩
def ratio_FirmitasInBono               : Ratio := ⟨"firmitasInBono"⟩
def ratio_PerseverantiaDiuturnitas     : Ratio := ⟨"perseverantiaContraDiuturnitatem"⟩
def ratio_ConstantiaExternaImpedimenta : Ratio := ⟨"constantiaContraExternaImpedimenta"⟩
def ratio_HabitusPerseverantiae        : Ratio := ⟨"habitusPerseverantiae"⟩
def ratio_ActusFinalisPerseverantiae   : Ratio := ⟨"actusFinalisPerseverantiaeUsqueAdFinem"⟩

/-! ### Canonical Domain State (`II_II_Q133_Q137_DeFortitudineState`) -/

/--
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "Magnanimitas", "Magnificentia", "Parvificentia", "Consumptio", "Patientia", "Longanimitas", "Perseverantia", "Constantia", "Virtus", "Vitium", "Ratio", "Electio", "Gratia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Open, clean record state for ST II-II qq. 133-137 unifying explicit ImplicitPremises (IP-1331..IP-1335), Kernel contracts, atomic doctrinal Prop fields for all 17 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the many-to-many Disputatio resolution graph."
-/
structure II_II_Q133_Q137_DeFortitudineState where
  -- Explicit unstated bridge premises (IP-1331..IP-1335; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q133_Q137_DeFortitudine.ImplicitPremisesII_II_Q133_Q137_DeFortitudine

  -- Kernel structural interfaces
  ordoModalis                : OrdoModalis
  genusActusHumani           : GenusActus
  mediumMagnificentiae       : MediumVirtutis
  statusInVia                : StatusViae
  statusInPatria             : StatusViae
  qualNocumentumProximo      : QualifiedPred Ratio CausalitasModus
  qualPatientiaMaxima        : QualifiedPred Ratio CausalitasModus
  distMagnificentiaElectio   : DistinctioReEtRatione Ratio
  distParvificentiaIllib     : DistinctioReEtRatione Ratio
  distPatientiaLonganimitas  : DistinctioReEtRatione Ratio
  distPerseverantiaConstantia : DistinctioReEtRatione Ratio
  distPerseverantiaActus     : DistinctioReEtRatione Ratio

  -- Quaestio 133: De pusillanimitate (2 articles)
  q133_a1_pusillanimitasEstPeccatum                       : Prop
  q133_a1_contrariaturNaturaliInclinationiCommensuratae   : Prop
  q133_a1_omissioActusCommensuratiPotentiaeEstPeccatum    : Prop
  q133_a1_habitusVirtutisNonExcluditPeccatumInUsu         : Prop
  q133_a1_nocumentumProximoPerAccidensPerOmissionem       : Prop
  q133_a1_pusillanimitasEstVirtusVelIndifferens           : Prop

  q133_a2_pusillanimitasOpponiturMagnanimitati            : Prop
  q133_a2_classificatioSecundumSpeciemNonCausamVelEffectum : Prop
  q133_a2_parvitasAnimiCircaMagnaOpponiturMagnitudini     : Prop
  q133_a2_graviorPraesumptioneSecundumPropriamSpeciem     : Prop
  q133_a2_oppositioPusillanimitatis                       : OppositioVitii
  q133_a2_pusillanimitasOpponiturDirectePrudentiae        : Prop

  -- Quaestio 134: De magnificentia (4 articles)
  q134_a1_magnificentiaEstVirtus                          : Prop
  q134_a1_virtusSecundumUltimumPotentiaeInBono            : Prop
  q134_a1_facereMagnumSecundumRegulamRationisEstVirtus    : Prop
  q134_a1_facereStrictumCircaFactibileExteriusPerArtem    : Prop
  q134_a1_magnificentiaEstSolaArsVelSuperfluitas          : Prop

  q134_a2_magnificentiaEstVirtusSpecialis                 : Prop
  q134_a2_distinctaAMagnanimitateCircaFactibileMagnum     : Prop
  q134_a2_ordinaturChieflyAdHonoremDeiEtReligionem        : Prop
  q134_a2_distinctaALiberalitateCircaMagnitudinemOperis   : Prop
  q134_a2_magnificentiaIdemCumMagnanimitate               : Prop

  q134_a3_materiaMagnificentiaeSuntMagniSumptus           : Prop
  q134_a3_moderaturAmoremPecuniaeCircaMagnasExpensas      : Prop
  q134_a3_principalisActusEstElectioInteriorNonDivitiae   : Prop
  q134_a3_pauperPotestHabereHabitualiterMagnificentiam    : Prop
  q134_a3_pauperesExcludunturAbHabituMagnificentiae       : Prop

  q134_a4_magnificentiaEstParsPotentialisFortitudinis     : Prop
  q134_a4_tenditAdArduumPerSpemCircaDamnumPecuniae        : Prop
  q134_a4_parsMagnificentiae                              : ParsVirtutis
  q134_a4_subiectumMagnificentiae                         : AppetitusSubiectum
  q134_a4_magnificentiaEstParsSubiectivaFortitudinis      : Prop

  -- Quaestio 135: De parvificentia (2 articles)
  q135_a1_parvificentiaEstVitium                          : Prop
  q135_a1_speciesActusMoralisSumiturAFinisIntentione      : Prop
  q135_a1_parvificusPrincipaliterIntenditMinimumImpendere : Prop
  q135_a1_corrumpitProportionemOperisEtSumptusExTimore    : Prop
  q135_a1_differtAbIlliberalitateCircaMagnosSumptus       : Prop
  q135_a1_parvificentiaIdemCumIlliberalitate              : Prop

  q135_a2_vitiumExcessusOpponiturParvificentiae           : Prop
  q135_a2_consumptioSiveBanausiaExceditProportionemOperis : Prop
  q135_a2_consumptioSquandersInParvisEtDeficitInMagnis    : Prop
  q135_a2_oppositioConsumptionis                          : OppositioVitii
  q135_a2_consumptioNonOpponiturMagnificentiaePerExcessum : Prop

  -- Quaestio 136: De patientia (5 articles; q136.a5 non-bijective)
  q136_a1_patientiaEstVirtus                              : Prop
  q136_a1_conservatBonumRationisContraTristitiamPraesentem : Prop
  q136_a1_manetInPatriaSecundumHabitualemDispositionem    : Prop
  q136_a1_fundatFructumInDelectationeOperationis          : Prop
  q136_a1_patientiaEstSolaPassioVelNonManetInPatria       : Prop

  q136_a2_patientiaNonEstMaximaVirtutumSimpliciter        : Prop
  q136_a2_virtutesConstitutivaeBoniPraecelluntRemoventes  : Prop
  q136_a2_theologicaePrudentiaIustitiaFortitudoPraecellunt : Prop
  q136_a2_patientiaEstSimpliciterMaximaVirtutum           : Prop

  q136_a3_veraPatientiaNonHabeturSineGratia               : Prop
  q136_a3_tristitiaNumquamEligiturPerSeSedPropterBonum    : Prop
  q136_a3_praeferreBonumGratiaeOmnibusExigitCaritatem     : Prop
  q136_a3_distinguiturADuritiaEtPatientiaPoliticaNaturali : Prop
  q136_a3_veraPatientiaHabeturSineGratiaEtCaritate        : Prop

  q136_a4_patientiaEstParsPotentialisFortitudinis         : Prop
  q136_a4_sustinetTristitiasMinoresMortalibusInConcupisc  : Prop
  q136_a4_parsPatientiae                                  : ParsVirtutis
  q136_a4_subiectumPatientiae                             : AppetitusSubiectum
  q136_a4_patientiaEstParsSubiectivaFortitudinis          : Prop

  q136_a5_patientiaDiffertALonganimitatePropriaRatione    : Prop
  q136_a5_patientiaSustinetTristitiamPraesentem           : Prop
  q136_a5_longanimitasSustinetDilationemBoniDistantis     : Prop
  q136_a5_conveniuntSecundumQuidInSustinentiaFortitudinis : Prop
  q136_a5_patientiaEtLonganimitasNonDifferuntRatione      : Prop

  -- Quaestio 137: De perseverantia (4 articles)
  q137_a1_perseverantiaEstVirtusSpecialis                 : Prop
  q137_a1_diuturnitasTemporisInducitSpecialemDifficultatem : Prop
  q137_a1_distinguiturHabitusAbActuUsqueInFinem           : Prop
  q137_a1_diuturnitasNonFacitSpecialemDifficultatem       : Prop

  q137_a2_perseverantiaEstParsPotentialisFortitudinis     : Prop
  q137_a2_annectiturSecundumModumFirmitatisNonMateriam    : Prop
  q137_a2_parsPerseverantiae                              : ParsVirtutis
  q137_a2_subiectumPerseverantiae                         : AppetitusSubiectum
  q137_a2_perseverantiaEstParsSubiectivaFortitudinis      : Prop

  q137_a3_constantiaPertinetAdPerseverantiamQuoadFinem    : Prop
  q137_a3_perseverantiaSustinetDifficultatemExDiuturnitate : Prop
  q137_a3_constantiaSustinetDifficultatemExExternisImped  : Prop
  q137_a3_perseverantiaEtConstantiaNonDifferuntCircaImped : Prop

  q137_a4_habitusPerseverantiaeExigitGratiamHabitualem    : Prop
  q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale : Prop
  q137_a4_liberumArbitriumRemanetVertibileSubGratia       : Prop
  q137_a4_modusHabitus                                    : ModusPerseverantiae
  q137_a4_modusActusFinalis                               : ModusPerseverantiae
  q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio    : Prop

  -- Many-to-many Disputatio resolution topology (1 non-bijective article: q136.a5)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (16 Bijective, 1 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q133.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q133_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q133_a1 ∧
  M.numObiectiones id_II_II_q133_a1 = 4 ∧
  M.numSedContra id_II_II_q133_a1 = 1 ∧
  M.numResponsiones id_II_II_q133_a1 = 4 ∧
  M.resolvit id_II_II_q133_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q133_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q133_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q133_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q133.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q133_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q133_a2 ∧
  M.numObiectiones id_II_II_q133_a2 = 4 ∧
  M.numSedContra id_II_II_q133_a2 = 1 ∧
  M.numResponsiones id_II_II_q133_a2 = 4 ∧
  M.resolvit id_II_II_q133_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q133_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q133_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q133_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q134.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q134_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q134_a1 ∧
  M.numObiectiones id_II_II_q134_a1 = 4 ∧
  M.numSedContra id_II_II_q134_a1 = 1 ∧
  M.numResponsiones id_II_II_q134_a1 = 4 ∧
  M.resolvit id_II_II_q134_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q134_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q134_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q134_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q134.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q134_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q134_a2 ∧
  M.numObiectiones id_II_II_q134_a2 = 3 ∧
  M.numSedContra id_II_II_q134_a2 = 1 ∧
  M.numResponsiones id_II_II_q134_a2 = 3 ∧
  M.resolvit id_II_II_q134_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q134_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q134_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q134.a3` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q134_a3 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q134_a3 ∧
  M.numObiectiones id_II_II_q134_a3 = 4 ∧
  M.numSedContra id_II_II_q134_a3 = 1 ∧
  M.numResponsiones id_II_II_q134_a3 = 4 ∧
  M.resolvit id_II_II_q134_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q134_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q134_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q134_a3 4 4 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q134.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q134_a4 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q134_a4 ∧
  M.numObiectiones id_II_II_q134_a4 = 3 ∧
  M.numSedContra id_II_II_q134_a4 = 1 ∧
  M.numResponsiones id_II_II_q134_a4 = 3 ∧
  M.resolvit id_II_II_q134_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q134_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q134_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q135.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q135_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q135_a1 ∧
  M.numObiectiones id_II_II_q135_a1 = 3 ∧
  M.numSedContra id_II_II_q135_a1 = 1 ∧
  M.numResponsiones id_II_II_q135_a1 = 3 ∧
  M.resolvit id_II_II_q135_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q135_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q135_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q135.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q135_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q135_a2 ∧
  M.numObiectiones id_II_II_q135_a2 = 3 ∧
  M.numSedContra id_II_II_q135_a2 = 1 ∧
  M.numResponsiones id_II_II_q135_a2 = 3 ∧
  M.resolvit id_II_II_q135_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q135_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q135_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q136.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q136_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q136_a1 ∧
  M.numObiectiones id_II_II_q136_a1 = 3 ∧
  M.numSedContra id_II_II_q136_a1 = 1 ∧
  M.numResponsiones id_II_II_q136_a1 = 3 ∧
  M.resolvit id_II_II_q136_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q136_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q136_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q136.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q136_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q136_a2 ∧
  M.numObiectiones id_II_II_q136_a2 = 3 ∧
  M.numSedContra id_II_II_q136_a2 = 1 ∧
  M.numResponsiones id_II_II_q136_a2 = 3 ∧
  M.resolvit id_II_II_q136_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q136_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q136_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q136.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q136_a3 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q136_a3 ∧
  M.numObiectiones id_II_II_q136_a3 = 3 ∧
  M.numSedContra id_II_II_q136_a3 = 1 ∧
  M.numResponsiones id_II_II_q136_a3 = 3 ∧
  M.resolvit id_II_II_q136_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q136_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q136_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q136.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q136_a4 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q136_a4 ∧
  M.numObiectiones id_II_II_q136_a4 = 3 ∧
  M.numSedContra id_II_II_q136_a4 = 1 ∧
  M.numResponsiones id_II_II_q136_a4 = 3 ∧
  M.resolvit id_II_II_q136_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q136_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q136_a4 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q136.a5` (3 OBJ, 1 SC, 1 RES; `RES_1→OBJ_3:CONCEDED_SECUNDUM_QUID`, `DirectResp:OBJ_1,OBJ_2`). -/
def disputatio_q136_a5 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q136_a5 ∧
  M.numObiectiones id_II_II_q136_a5 = 3 ∧
  M.numSedContra id_II_II_q136_a5 = 1 ∧
  M.numResponsiones id_II_II_q136_a5 = 1 ∧
  M.directeResponsus id_II_II_q136_a5 1 ∧
  M.directeResponsus id_II_II_q136_a5 2 ∧
  M.resolvit id_II_II_q136_a5 1 3 .concededSecundumQuid

/-- Disputatio predicate for `II-II.q137.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q137_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q137_a1 ∧
  M.numObiectiones id_II_II_q137_a1 = 3 ∧
  M.numSedContra id_II_II_q137_a1 = 1 ∧
  M.numResponsiones id_II_II_q137_a1 = 3 ∧
  M.resolvit id_II_II_q137_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q137_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q137_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q137.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q137_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q137_a2 ∧
  M.numObiectiones id_II_II_q137_a2 = 3 ∧
  M.numSedContra id_II_II_q137_a2 = 1 ∧
  M.numResponsiones id_II_II_q137_a2 = 3 ∧
  M.resolvit id_II_II_q137_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q137_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q137_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q137.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q137_a3 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q137_a3 ∧
  M.numObiectiones id_II_II_q137_a3 = 3 ∧
  M.numSedContra id_II_II_q137_a3 = 1 ∧
  M.numResponsiones id_II_II_q137_a3 = 3 ∧
  M.resolvit id_II_II_q137_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q137_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q137_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q137.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q137_a4 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q137_a4 ∧
  M.numObiectiones id_II_II_q137_a4 = 3 ∧
  M.numSedContra id_II_II_q137_a4 = 1 ∧
  M.numResponsiones id_II_II_q137_a4 = 3 ∧
  M.resolvit id_II_II_q137_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q137_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q137_a4 3 3 .distinguishedSecundumQuid

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1331..IP-1335`). -/
def implicitPremisesBundle (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.ip.ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis ∧
  M.ip.ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae ∧
  M.ip.ip_1333_species_a_fine_et_proportio_parvificentiae ∧
  M.ip.ip_1334_patientia_tristitia_gratia_et_longanimitas ∧
  M.ip.ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae

/-- `II-II.q133.a1` clause: pusillanimity is a sin contrary to natural inclination and commensuration of power, harming neighbors only *per accidens* by omission. -/
def clause_q133_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.genusActusHumani = .actusHumanus ∧
  M.q133_a1_pusillanimitasEstPeccatum ∧
  M.q133_a1_contrariaturNaturaliInclinationiCommensuratae ∧
  M.q133_a1_omissioActusCommensuratiPotentiaeEstPeccatum ∧
  M.q133_a1_habitusVirtutisNonExcluditPeccatumInUsu ∧
  M.q133_a1_nocumentumProximoPerAccidensPerOmissionem ∧
  ¬ M.q133_a1_pusillanimitasEstVirtusVelIndifferens ∧
  ¬ M.qualNocumentumProximo.simpliciter ratio_NocumentumPusillanimitatis ∧
  M.qualNocumentumProximo.secundumQuid .perAccidens ratio_NocumentumPusillanimitatis ∧
  disputatio_q133_a1 M

/-- `II-II.q133.a2` clause: pusillanimity is directly opposed by defect to magnanimity according to its proper species, and is graver than presumption in its species. -/
def clause_q133_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q133_a2_pusillanimitasOpponiturMagnanimitati ∧
  M.q133_a2_classificatioSecundumSpeciemNonCausamVelEffectum ∧
  M.q133_a2_parvitasAnimiCircaMagnaOpponiturMagnitudini ∧
  M.q133_a2_graviorPraesumptioneSecundumPropriamSpeciem ∧
  M.q133_a2_oppositioPusillanimitatis = .perDefectum ∧
  ¬ M.q133_a2_pusillanimitasOpponiturDirectePrudentiae ∧
  disputatio_q133_a2 M

/-- `II-II.q134.a1` clause: magnificence is a virtue ordered to the extreme limit of power in doing great external works (*factibile*) according to the rule of reason. -/
def clause_q134_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q134_a1_magnificentiaEstVirtus ∧
  M.q134_a1_virtusSecundumUltimumPotentiaeInBono ∧
  M.q134_a1_facereMagnumSecundumRegulamRationisEstVirtus ∧
  M.q134_a1_facereStrictumCircaFactibileExteriusPerArtem ∧
  M.mediumMagnificentiae = .mediumRationis ∧
  M.ordoModalis.conveniens M.q134_a1_magnificentiaEstVirtus ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q134_a1_magnificentiaEstVirtus ∧
  ¬ M.q134_a1_magnificentiaEstSolaArsVelSuperfluitas ∧
  disputatio_q134_a1 M

/-- `II-II.q134.a2` clause: magnificence is a special virtue governing great external production, distinct from magnanimity, liberality, and religion (though serving God's honor). -/
def clause_q134_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q134_a2_magnificentiaEstVirtusSpecialis ∧
  M.q134_a2_distinctaAMagnanimitateCircaFactibileMagnum ∧
  M.q134_a2_ordinaturChieflyAdHonoremDeiEtReligionem ∧
  M.q134_a2_distinctaALiberalitateCircaMagnitudinemOperis ∧
  ¬ M.q134_a2_magnificentiaIdemCumMagnanimitate ∧
  disputatio_q134_a2 M

/-- `II-II.q134.a3` clause: the matter of magnificence is great expenditure and the love of money; its principal act is inward choice (*electio*), accessible even to the poor. -/
def clause_q134_a3 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q134_a3_materiaMagnificentiaeSuntMagniSumptus ∧
  M.q134_a3_moderaturAmoremPecuniaeCircaMagnasExpensas ∧
  M.q134_a3_principalisActusEstElectioInteriorNonDivitiae ∧
  M.q134_a3_pauperPotestHabereHabitualiterMagnificentiam ∧
  M.distMagnificentiaElectio.idemRe ratio_Magnificentia ratio_Magnificentia ∧
  M.distMagnificentiaElectio.differensRatione ratio_ElectioInteriorMagnifici ratio_InstrumentumFortunae ∧
  ¬ M.q134_a3_pauperesExcludunturAbHabituMagnificentiae ∧
  disputatio_q134_a3 M

/-- `II-II.q134.a4` clause: magnificence is a potential part of fortitude, aiming at the arduous through irascible hope over property loss rather than mortal peril. -/
def clause_q134_a4 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q134_a4_magnificentiaEstParsPotentialisFortitudinis ∧
  M.q134_a4_tenditAdArduumPerSpemCircaDamnumPecuniae ∧
  M.q134_a4_parsMagnificentiae = .parsPotentialis ∧
  M.q134_a4_subiectumMagnificentiae = .irascibilisCircaSpemMagniOperis ∧
  ¬ M.q134_a4_magnificentiaEstParsSubiectivaFortitudinis ∧
  disputatio_q134_a4 M

/-- `II-II.q135.a1` clause: meanness (*parvificentia*) is a vice taking its species from intending minimal expenditure, corrupting the work's proportion and distinct from illiberality. -/
def clause_q135_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q135_a1_parvificentiaEstVitium ∧
  M.q135_a1_speciesActusMoralisSumiturAFinisIntentione ∧
  M.q135_a1_parvificusPrincipaliterIntenditMinimumImpendere ∧
  M.q135_a1_corrumpitProportionemOperisEtSumptusExTimore ∧
  M.q135_a1_differtAbIlliberalitateCircaMagnosSumptus ∧
  M.distParvificentiaIllib.idemRe ratio_TristitiaInExpendendo ratio_TristitiaInExpendendo ∧
  M.distParvificentiaIllib.differensRatione ratio_ParvificentiaMagnosSumptus ratio_IlliberalitasCommunesSumptus ∧
  ¬ M.q135_a1_parvificentiaIdemCumIlliberalitate ∧
  disputatio_q135_a1 M

/-- `II-II.q135.a2` clause: wastefulness (*consumptio* / *banausia*) is a vice opposed by excess to meanness and magnificence, squandering in small things and failing in great ones. -/
def clause_q135_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q135_a2_vitiumExcessusOpponiturParvificentiae ∧
  M.q135_a2_consumptioSiveBanausiaExceditProportionemOperis ∧
  M.q135_a2_consumptioSquandersInParvisEtDeficitInMagnis ∧
  M.q135_a2_oppositioConsumptionis = .perExcessum ∧
  ¬ M.q135_a2_consumptioNonOpponiturMagnificentiaePerExcessum ∧
  disputatio_q135_a2 M

/-- `II-II.q136.a1` clause: patience is a moral virtue preserving the good of reason against present sorrow, remaining in *patria* as a habit. -/
def clause_q136_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a1_patientiaEstVirtus ∧
  M.q136_a1_conservatBonumRationisContraTristitiamPraesentem ∧
  M.q136_a1_manetInPatriaSecundumHabitualemDispositionem ∧
  M.q136_a1_fundatFructumInDelectationeOperationis ∧
  M.statusInPatria = .comprehensorBeatus ∧
  ¬ M.q136_a1_patientiaEstSolaPassioVelNonManetInPatria ∧
  disputatio_q136_a1 M

/-- `II-II.q136.a2` clause: patience is not *simpliciter* the greatest of the virtues, because virtues constituting good (theological, prudence, justice, fortitude) precede obstacle-removing ones. -/
def clause_q136_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a2_patientiaNonEstMaximaVirtutumSimpliciter ∧
  M.q136_a2_virtutesConstitutivaeBoniPraecelluntRemoventes ∧
  M.q136_a2_theologicaePrudentiaIustitiaFortitudoPraecellunt ∧
  ¬ M.q136_a2_patientiaEstSimpliciterMaximaVirtutum ∧
  ¬ M.qualPatientiaMaxima.simpliciter ratio_PatientiaMaxima ∧
  M.qualPatientiaMaxima.secundumQuid .perAccidens ratio_PatientiaMaxima ∧
  disputatio_q136_a2 M

/-- `II-II.q136.a3` clause: true patience cannot be had without grace and charity, since sorrow is never chosen *per se* and preferring grace over all natural goods requires charity. -/
def clause_q136_a3 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a3_veraPatientiaNonHabeturSineGratia ∧
  M.q136_a3_tristitiaNumquamEligiturPerSeSedPropterBonum ∧
  M.q136_a3_praeferreBonumGratiaeOmnibusExigitCaritatem ∧
  M.q136_a3_distinguiturADuritiaEtPatientiaPoliticaNaturali ∧
  ¬ M.q136_a3_veraPatientiaHabeturSineGratiaEtCaritate ∧
  disputatio_q136_a3 M

/-- `II-II.q136.a4` clause: patience is a quasi-potential part of fortitude, seated in the concupiscible appetite regarding sorrows inflicted by others rather than mortal dangers. -/
def clause_q136_a4 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a4_patientiaEstParsPotentialisFortitudinis ∧
  M.q136_a4_sustinetTristitiasMinoresMortalibusInConcupisc ∧
  M.q136_a4_parsPatientiae = .parsPotentialis ∧
  M.q136_a4_subiectumPatientiae = .concupiscibilisCircaTristitiamPresentem ∧
  ¬ M.q136_a4_patientiaEstParsSubiectivaFortitudinis ∧
  disputatio_q136_a4 M

/-- `II-II.q136.a5` clause (NON-BIJECTIVE): patience differs *secundum propriam rationem* from longanimity (enduring present sorrow vs. delay of a distant hoped-for good). -/
def clause_q136_a5 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a5_patientiaDiffertALonganimitatePropriaRatione ∧
  M.q136_a5_patientiaSustinetTristitiamPraesentem ∧
  M.q136_a5_longanimitasSustinetDilationemBoniDistantis ∧
  M.q136_a5_conveniuntSecundumQuidInSustinentiaFortitudinis ∧
  M.distPatientiaLonganimitas.idemRe ratio_SustinentiaPropterBonum ratio_SustinentiaPropterBonum ∧
  M.distPatientiaLonganimitas.differensRatione ratio_PatientiaContraTristitiam ratio_LonganimitasPerSpemDistantis ∧
  ¬ M.q136_a5_patientiaEtLonganimitasNonDifferuntRatione ∧
  disputatio_q136_a5 M

/-- `II-II.q137.a1` clause: perseverance is a special moral virtue because *diuturnitas temporis* introduces a special difficulty; habit is distinct from final act *usque in finem*. -/
def clause_q137_a1 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q137_a1_perseverantiaEstVirtusSpecialis ∧
  M.q137_a1_diuturnitasTemporisInducitSpecialemDifficultatem ∧
  M.q137_a1_distinguiturHabitusAbActuUsqueInFinem ∧
  M.distPerseverantiaActus.idemRe ratio_FirmitasInBono ratio_FirmitasInBono ∧
  M.distPerseverantiaActus.differensRatione ratio_HabitusPerseverantiae ratio_ActusFinalisPerseverantiae ∧
  ¬ M.q137_a1_diuturnitasNonFacitSpecialemDifficultatem ∧
  disputatio_q137_a1 M

/-- `II-II.q137.a2` clause: perseverance is annexed to fortitude as a potential part by its *modus* of firmness against weariness-fear rather than by mortal-peril *materia*. -/
def clause_q137_a2 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q137_a2_perseverantiaEstParsPotentialisFortitudinis ∧
  M.q137_a2_annectiturSecundumModumFirmitatisNonMateriam ∧
  M.q137_a2_parsPerseverantiae = .parsPotentialis ∧
  M.q137_a2_subiectumPerseverantiae = .irascibilisCircaDiuturnitatemTemporis ∧
  ¬ M.q137_a2_perseverantiaEstParsSubiectivaFortitudinis ∧
  disputatio_q137_a2 M

/-- `II-II.q137.a3` clause: constancy pertains to perseverance as to the end of firm persistence, differing in source of difficulty (*diuturnitas* vs. *externa impedimenta*). -/
def clause_q137_a3 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q137_a3_constantiaPertinetAdPerseverantiamQuoadFinem ∧
  M.q137_a3_perseverantiaSustinetDifficultatemExDiuturnitate ∧
  M.q137_a3_constantiaSustinetDifficultatemExExternisImped ∧
  M.distPerseverantiaConstantia.idemRe ratio_FirmitasInBono ratio_FirmitasInBono ∧
  M.distPerseverantiaConstantia.differensRatione ratio_PerseverantiaDiuturnitas ratio_ConstantiaExternaImpedimenta ∧
  ¬ M.q137_a3_perseverantiaEtConstantiaNonDifferuntCircaImped ∧
  disputatio_q137_a3 M

/-- `II-II.q137.a4` clause: perseverance as habit requires habitual grace, while final perseverance unto death requires special divine *auxilium* because *liberum arbitrium* remains *vertibile*. -/
def clause_q137_a4 (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q137_a4_habitusPerseverantiaeExigitGratiamHabitualem ∧
  M.q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale ∧
  M.q137_a4_liberumArbitriumRemanetVertibileSubGratia ∧
  M.statusInVia = .inVia ∧
  M.q137_a4_modusHabitus = .habitusInfusus ∧
  M.q137_a4_modusActusFinalis = .actusFinalisUsqueAdMortem ∧
  ¬ M.q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio ∧
  disputatio_q137_a4 M

/-- Conjunction of all 17 Disputatio resolution predicates (16 bijective, 1 non-bijective). -/
def DisputatioSoundness (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  disputatio_q133_a1 M ∧ disputatio_q133_a2 M ∧
  disputatio_q134_a1 M ∧ disputatio_q134_a2 M ∧ disputatio_q134_a3 M ∧ disputatio_q134_a4 M ∧
  disputatio_q135_a1 M ∧ disputatio_q135_a2 M ∧
  disputatio_q136_a1 M ∧ disputatio_q136_a2 M ∧ disputatio_q136_a3 M ∧ disputatio_q136_a4 M ∧
  disputatio_q136_a5 M ∧
  disputatio_q137_a1 M ∧ disputatio_q137_a2 M ∧ disputatio_q137_a3 M ∧ disputatio_q137_a4 M

/-- Restrictive adjudicated body for `II_II_Q133_Q137_DeFortitudine`, conjoining all 17 article
    doctrines, explicit `ImplicitPremises` (`IP-1331..IP-1335`), and full `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q133_a1 M ∧
  clause_q133_a2 M ∧
  clause_q134_a1 M ∧
  clause_q134_a2 M ∧
  clause_q134_a3 M ∧
  clause_q134_a4 M ∧
  clause_q135_a1 M ∧
  clause_q135_a2 M ∧
  clause_q136_a1 M ∧
  clause_q136_a2 M ∧
  clause_q136_a3 M ∧
  clause_q136_a4 M ∧
  clause_q136_a5 M ∧
  clause_q137_a1 M ∧
  clause_q137_a2 M ∧
  clause_q137_a3 M ∧
  clause_q137_a4 M

/-! ### Quaestio 133: De Pusillanimitate (2 Articles) -/

/--
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "ActusHumanus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Pusillanimity is a sin because whatever contradicts natural inclination to act commensurately with one's power violates natural law; possessing a virtuous habit does not exclude sin in failing to use it, and injury to neighbors follows only per accidens by omission (IP-1331)."
-/
theorem thm_II_II_q133_a1 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q133_a1_pusillanimitasEstPeccatum ∧
    M.q133_a1_contrariaturNaturaliInclinationiCommensuratae ∧
    M.q133_a1_omissioActusCommensuratiPotentiaeEstPeccatum ∧
    M.q133_a1_habitusVirtutisNonExcluditPeccatumInUsu ∧
    M.q133_a1_nocumentumProximoPerAccidensPerOmissionem ∧
    ¬ M.q133_a1_pusillanimitasEstVirtusVelIndifferens ∧
    ¬ M.qualNocumentumProximo.simpliciter ratio_NocumentumPusillanimitatis ∧
    M.qualNocumentumProximo.secundumQuid .perAccidens ratio_NocumentumPusillanimitatis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q133_a1 M := by
  rcases hB with ⟨hIP, hQ133_1, _⟩
  rcases hQ133_1 with ⟨_, h1, h2, h3, h4, h5, hNot, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1331_pusillanimitas_et_inclinatio hIP.1
  exact ⟨h1, h2, h3, h4, h5, hNot, hNS, hSec, hBridge.1, hBridge.2.1, hDisp⟩

/--
@provenance st_id="II-II.q133.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "Magnanimitas", "Vitium", "Virtus", "Ratio"]
@english_summary "Considered in its proper species rather than its cause (ignorance/sluggishness) or effect (fear), pusillanimity (parvitas animi around great things) is directly opposed by defect to magnanimity, and by its species is graver than presumption (IP-1331)."
-/
theorem thm_II_II_q133_a2 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q133_a2_pusillanimitasOpponiturMagnanimitati ∧
    M.q133_a2_classificatioSecundumSpeciemNonCausamVelEffectum ∧
    M.q133_a2_parvitasAnimiCircaMagnaOpponiturMagnitudini ∧
    M.q133_a2_graviorPraesumptioneSecundumPropriamSpeciem ∧
    M.q133_a2_oppositioPusillanimitatis = .perDefectum ∧
    M.q133_a2_oppositioPusillanimitatis ≠ .perExcessum ∧
    ¬ M.q133_a2_pusillanimitasOpponiturDirectePrudentiae ∧
    disputatio_q133_a2 M := by
  rcases hB with ⟨_, _, hQ133_2, _⟩
  rcases hQ133_2 with ⟨h1, h2, h3, h4, hOpp, hNot, hDisp⟩
  have hNe : M.q133_a2_oppositioPusillanimitatis ≠ .perExcessum := by
    rw [hOpp]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hOpp, hNe, hNot, hDisp⟩

/-! ### Quaestio 134: De Magnificentia (4 Articles) -/

/--
@provenance st_id="II-II.q134.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnificentia", "Virtus", "Ratio", "Conveniens"]
@english_summary "Virtue is said relative to the extreme limit of power (ultimum potentiae) in good; hence magnificence, which governs producing a great external work (factibile) according to the rational mean, is a moral virtue and not mere art or excess (IP-1332)."
-/
theorem thm_II_II_q134_a1 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q134_a1_magnificentiaEstVirtus ∧
    M.q134_a1_virtusSecundumUltimumPotentiaeInBono ∧
    M.q134_a1_facereMagnumSecundumRegulamRationisEstVirtus ∧
    M.q134_a1_facereStrictumCircaFactibileExteriusPerArtem ∧
    M.mediumMagnificentiae = .mediumRationis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    M.ordoModalis.conveniens M.q134_a1_magnificentiaEstVirtus ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q134_a1_magnificentiaEstVirtus ∧
    ¬ M.q134_a1_magnificentiaEstSolaArsVelSuperfluitas ∧
    disputatio_q134_a1 M := by
  rcases hB with ⟨hIP, _, _, hQ134_1, _⟩
  rcases hQ134_1 with ⟨h1, h2, h3, h4, hMed, hConv, hNAbs, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1332_magnificentia_et_factibile hIP.2.1
  exact ⟨h1, h2, h3, h4, hMed, hBridge.1, hConv, hNAbs, hNot, hDisp⟩

/--
@provenance st_id="II-II.q134.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnificentia", "Magnanimitas", "Virtus", "Ratio"]
@english_summary "Taking facere strictly for producing an external work, magnificence is a special virtue distinct from magnanimity (which concerns greatness across all matter) and liberality, while chiefly serving religion in ordine ad honorem Dei (IP-1332)."
-/
theorem thm_II_II_q134_a2 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q134_a2_magnificentiaEstVirtusSpecialis ∧
    M.q134_a2_distinctaAMagnanimitateCircaFactibileMagnum ∧
    M.q134_a2_ordinaturChieflyAdHonoremDeiEtReligionem ∧
    M.q134_a2_distinctaALiberalitateCircaMagnitudinemOperis ∧
    ¬ M.q134_a2_magnificentiaIdemCumMagnanimitate ∧
    disputatio_q134_a2 M := by
  rcases hB with ⟨_, _, _, _, hQ134_2, _⟩
  rcases hQ134_2 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q134.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnificentia", "Electio", "IdemRe", "DifferensRatione"]
@english_summary "The matter of magnificence is great expenditure (magni sumptus) and moderating love of money; its principal act is inward choice (electio), whereas wealth is merely an external instrument, so even the poor can possess the habit of magnificence (IP-1332)."
-/
theorem thm_II_II_q134_a3 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q134_a3_materiaMagnificentiaeSuntMagniSumptus ∧
    M.q134_a3_moderaturAmoremPecuniaeCircaMagnasExpensas ∧
    M.q134_a3_principalisActusEstElectioInteriorNonDivitiae ∧
    M.q134_a3_pauperPotestHabereHabitualiterMagnificentiam ∧
    M.distMagnificentiaElectio.idemRe ratio_Magnificentia ratio_Magnificentia ∧
    M.distMagnificentiaElectio.differensRatione ratio_ElectioInteriorMagnifici ratio_InstrumentumFortunae ∧
    ¬ M.q134_a3_pauperesExcludunturAbHabituMagnificentiae ∧
    disputatio_q134_a3 M := by
  rcases hB with ⟨_, _, _, _, _, hQ134_3, _⟩
  rcases hQ134_3 with ⟨h1, h2, h3, h4, hIdem, hDiff, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hIdem, hDiff, hNot, hDisp⟩

/--
@provenance st_id="II-II.q134.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnificentia", "Fortitudo", "Spes", "Virtus"]
@english_summary "Magnificence is annexed to fortitude as a potential part rather than a subjective part: both tend to the arduous in the irascible appetite, fortitude in mortal peril and magnificence in hope of great works despite loss of wealth (IP-1332)."
-/
theorem thm_II_II_q134_a4 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q134_a4_magnificentiaEstParsPotentialisFortitudinis ∧
    M.q134_a4_tenditAdArduumPerSpemCircaDamnumPecuniae ∧
    M.q134_a4_parsMagnificentiae = .parsPotentialis ∧
    M.q134_a4_parsMagnificentiae ≠ .parsSubiectiva ∧
    M.q134_a4_subiectumMagnificentiae = .irascibilisCircaSpemMagniOperis ∧
    ¬ M.q134_a4_magnificentiaEstParsSubiectivaFortitudinis ∧
    disputatio_q134_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, hQ134_4, _⟩
  rcases hQ134_4 with ⟨h1, h2, hPart, hSub, hNot, hDisp⟩
  have hNe : M.q134_a4_parsMagnificentiae ≠ .parsSubiectiva := by
    rw [hPart]; intro h; cases h
  exact ⟨h1, h2, hPart, hNe, hSub, hNot, hDisp⟩

/-! ### Quaestio 135: De Parvificentia (2 Articles) -/

/--
@provenance st_id="II-II.q135.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Parvificentia", "Vitium", "Ratio", "IdemRe", "DifferensRatione"]
@english_summary "Because moral acts take their species from their intended end, meanness (parvificentia) is a vice: the mean man intends primarily to spend least and thereby ruins the work's proportion out of fear, differing conceptually from illiberality in bearing on great outlays (IP-1333)."
-/
theorem thm_II_II_q135_a1 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q135_a1_parvificentiaEstVitium ∧
    M.q135_a1_speciesActusMoralisSumiturAFinisIntentione ∧
    M.q135_a1_parvificusPrincipaliterIntenditMinimumImpendere ∧
    M.q135_a1_corrumpitProportionemOperisEtSumptusExTimore ∧
    M.q135_a1_differtAbIlliberalitateCircaMagnosSumptus ∧
    M.distParvificentiaIllib.idemRe ratio_TristitiaInExpendendo ratio_TristitiaInExpendendo ∧
    M.distParvificentiaIllib.differensRatione ratio_ParvificentiaMagnosSumptus ratio_IlliberalitasCommunesSumptus ∧
    ¬ M.q135_a1_parvificentiaIdemCumIlliberalitate ∧
    disputatio_q135_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, hQ135_1, _⟩
  rcases hQ135_1 with ⟨h1, h2, h3, h4, h5, hIdem, hDiff, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, h5, hIdem, hDiff, hNot, hDisp⟩

/--
@provenance st_id="II-II.q135.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consumptio", "Parvificentia", "Magnificentia", "Vitium", "Ratio"]
@english_summary "Great and little are relative terms measured proportionally to the work; hence wastefulness (consumptio/banausia) is a vice opposed by excess to both meanness and magnificence, squandering much on trifles while failing where great outlay is due (IP-1333)."
-/
theorem thm_II_II_q135_a2 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q135_a2_vitiumExcessusOpponiturParvificentiae ∧
    M.q135_a2_consumptioSiveBanausiaExceditProportionemOperis ∧
    M.q135_a2_consumptioSquandersInParvisEtDeficitInMagnis ∧
    M.q135_a2_oppositioConsumptionis = .perExcessum ∧
    M.q135_a2_oppositioConsumptionis ≠ M.q133_a2_oppositioPusillanimitatis ∧
    ¬ M.q135_a2_consumptioNonOpponiturMagnificentiaePerExcessum ∧
    disputatio_q135_a2 M := by
  rcases hB with ⟨_, _, hQ133_2, _, _, _, _, _, hQ135_2, _⟩
  rcases hQ133_2 with ⟨_, _, _, _, hOppP, _⟩
  rcases hQ135_2 with ⟨h1, h2, h3, hOppC, hNot, hDisp⟩
  have hNe : M.q135_a2_oppositioConsumptionis ≠ M.q133_a2_oppositioPusillanimitatis := by
    rw [hOppC, hOppP]; intro h; cases h
  exact ⟨h1, h2, h3, hOppC, hNe, hNot, hDisp⟩

/-! ### Quaestio 136: De Patientia (5 Articles; `q136.a5` Non-Bijective) -/

/--
@provenance st_id="II-II.q136.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Patientia", "Virtus", "Tristitia", "Ratio", "StatusViae"]
@english_summary "Patience is a moral virtue because it safeguards the good of reason from being overcome by present sorrow; it remains in patria as a habitual disposition and grounds its joy in operational delectatio (IP-1334)."
-/
theorem thm_II_II_q136_a1 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q136_a1_patientiaEstVirtus ∧
    M.q136_a1_conservatBonumRationisContraTristitiamPraesentem ∧
    M.q136_a1_manetInPatriaSecundumHabitualemDispositionem ∧
    M.q136_a1_fundatFructumInDelectationeOperationis ∧
    M.statusInPatria = .comprehensorBeatus ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    ¬ M.q136_a1_patientiaEstSolaPassioVelNonManetInPatria ∧
    disputatio_q136_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, hQ136_1, _⟩
  rcases hQ136_1 with ⟨h1, h2, h3, h4, hSt, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1334_patientia_et_gratia hIP.2.2.2.1
  exact ⟨h1, h2, h3, h4, hSt, hBridge.1, hNot, hDisp⟩

/--
@provenance st_id="II-II.q136.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Patientia", "Virtus", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Patience is not simpliciter the greatest of the virtues: theological virtues and cardinal virtues that directly constitute good (prudence, justice, fortitude) excel virtues that merely remove sorrow-obstacles, though patience precedes others secundum quid (IP-1334)."
-/
theorem thm_II_II_q136_a2 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q136_a2_patientiaNonEstMaximaVirtutumSimpliciter ∧
    M.q136_a2_virtutesConstitutivaeBoniPraecelluntRemoventes ∧
    M.q136_a2_theologicaePrudentiaIustitiaFortitudoPraecellunt ∧
    ¬ M.q136_a2_patientiaEstSimpliciterMaximaVirtutum ∧
    ¬ M.qualPatientiaMaxima.simpliciter ratio_PatientiaMaxima ∧
    M.qualPatientiaMaxima.secundumQuid .perAccidens ratio_PatientiaMaxima ∧
    disputatio_q136_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, hQ136_2, _⟩
  rcases hQ136_2 with ⟨h1, h2, h3, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hNS, hSec, hDisp⟩

/--
@provenance st_id="II-II.q136.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Patientia", "Gratia", "Caritas", "Tristitia", "PerSe"]
@english_summary "Because sorrow is never chosen per se but only for a greater loved good, preferring the good of grace above all natural goods requires charity and infused grace; hence true patience cannot be had without grace, unlike worldly hardness or political endurance (IP-1334)."
-/
theorem thm_II_II_q136_a3 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q136_a3_veraPatientiaNonHabeturSineGratia ∧
    M.q136_a3_tristitiaNumquamEligiturPerSeSedPropterBonum ∧
    M.q136_a3_praeferreBonumGratiaeOmnibusExigitCaritatem ∧
    M.q136_a3_distinguiturADuritiaEtPatientiaPoliticaNaturali ∧
    ¬ M.q136_a3_veraPatientiaHabeturSineGratiaEtCaritate ∧
    disputatio_q136_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, hQ136_3, _⟩
  rcases hQ136_3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q136.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Patientia", "Fortitudo", "Tristitia", "Virtus"]
@english_summary "Patience is a quasi-potential part of fortitude: seated in the concupiscible appetite regarding sorrows inflicted by others, it shares fortitude's firm endurance in lesser hardships than mortal danger (IP-1334)."
-/
theorem thm_II_II_q136_a4 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q136_a4_patientiaEstParsPotentialisFortitudinis ∧
    M.q136_a4_sustinetTristitiasMinoresMortalibusInConcupisc ∧
    M.q136_a4_parsPatientiae = .parsPotentialis ∧
    M.q136_a4_parsPatientiae ≠ .parsSubiectiva ∧
    M.q136_a4_subiectumPatientiae = .concupiscibilisCircaTristitiamPresentem ∧
    ¬ M.q136_a4_patientiaEstParsSubiectivaFortitudinis ∧
    disputatio_q136_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hQ136_4, _⟩
  rcases hQ136_4 with ⟨h1, h2, hPart, hSub, hNot, hDisp⟩
  have hNe : M.q136_a4_parsPatientiae ≠ .parsSubiectiva := by
    rw [hPart]; intro h; cases h
  exact ⟨h1, h2, hPart, hNe, hSub, hNot, hDisp⟩

/--
@provenance st_id="II-II.q136.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Patientia", "Longanimitas", "Spes", "Tristitia", "IdemRe", "DifferensRatione", "SecundumQuid"]
@english_summary "Patience and longanimity share endurance as potential parts of fortitude, yet differ secundum propriam rationem: patience endures present inflicted sorrow whereas longanimity sustains delay of a distant hoped-for good (IP-1334). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 1 RES; RES_1->OBJ_3 conceded secundum quid, DirectResp OBJ_1 and OBJ_2)."
-/
theorem thm_II_II_q136_a5 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q136_a5_patientiaDiffertALonganimitatePropriaRatione ∧
    M.q136_a5_patientiaSustinetTristitiamPraesentem ∧
    M.q136_a5_longanimitasSustinetDilationemBoniDistantis ∧
    M.q136_a5_conveniuntSecundumQuidInSustinentiaFortitudinis ∧
    M.distPatientiaLonganimitas.idemRe ratio_SustinentiaPropterBonum ratio_SustinentiaPropterBonum ∧
    M.distPatientiaLonganimitas.differensRatione ratio_PatientiaContraTristitiam ratio_LonganimitasPerSpemDistantis ∧
    ¬ M.q136_a5_patientiaEtLonganimitasNonDifferuntRatione ∧
    M.numResponsiones id_II_II_q136_a5 < M.numObiectiones id_II_II_q136_a5 ∧
    disputatio_q136_a5 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hQ136_5, _⟩
  rcases hQ136_5 with ⟨h1, h2, h3, h4, hIdem, hDiff, hNot, hDisp⟩
  have hLt : M.numResponsiones id_II_II_q136_a5 < M.numObiectiones id_II_II_q136_a5 := by
    have hO := hDisp.2.1
    have hR := hDisp.2.2.2.1
    omega
  exact ⟨h1, h2, h3, h4, hIdem, hDiff, hNot, hLt, hDisp⟩

/-! ### Quaestio 137: De Perseverantia (4 Articles) -/

/--
@provenance st_id="II-II.q137.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Perseverantia", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "Because virtue concerns the difficult and the good, continuing firmly in good over extended duration (diuturnitas temporis) presents a special difficulty, making perseverance a special moral virtue whose habit is distinct from its consummate final act (IP-1335)."
-/
theorem thm_II_II_q137_a1 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q137_a1_perseverantiaEstVirtusSpecialis ∧
    M.q137_a1_diuturnitasTemporisInducitSpecialemDifficultatem ∧
    M.q137_a1_distinguiturHabitusAbActuUsqueInFinem ∧
    M.distPerseverantiaActus.idemRe ratio_FirmitasInBono ratio_FirmitasInBono ∧
    M.distPerseverantiaActus.differensRatione ratio_HabitusPerseverantiae ratio_ActusFinalisPerseverantiae ∧
    ¬ M.q137_a1_diuturnitasNonFacitSpecialemDifficultatem ∧
    disputatio_q137_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ137_1, _⟩
  rcases hQ137_1 with ⟨h1, h2, h3, hIdem, hDiff, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hIdem, hDiff, hNot, hDisp⟩

/--
@provenance st_id="II-II.q137.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Perseverantia", "Fortitudo", "Timor", "Virtus"]
@english_summary "Perseverance is a potential part of fortitude, annexed to it not by sharing mortal-peril matter but by sharing its modus of firmness against weariness-fear from long continuance (IP-1335)."
-/
theorem thm_II_II_q137_a2 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q137_a2_perseverantiaEstParsPotentialisFortitudinis ∧
    M.q137_a2_annectiturSecundumModumFirmitatisNonMateriam ∧
    M.q137_a2_parsPerseverantiae = .parsPotentialis ∧
    M.q137_a2_parsPerseverantiae ≠ .parsSubiectiva ∧
    M.q137_a2_subiectumPerseverantiae = .irascibilisCircaDiuturnitatemTemporis ∧
    ¬ M.q137_a2_perseverantiaEstParsSubiectivaFortitudinis ∧
    disputatio_q137_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ137_2, _⟩
  rcases hQ137_2 with ⟨h1, h2, hPart, hSub, hNot, hDisp⟩
  have hNe : M.q137_a2_parsPerseverantiae ≠ .parsSubiectiva := by
    rw [hPart]; intro h; cases h
  exact ⟨h1, h2, hPart, hNe, hSub, hNot, hDisp⟩

/--
@provenance st_id="II-II.q137.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Perseverantia", "Constantia", "IdemRe", "DifferensRatione"]
@english_summary "Perseverance and constancy agree in their end of persisting firmly in good, yet differ conceptually in the source of difficulty: perseverance endures weariness from temporal continuance (diuturnitas), while constancy endures external impediments (IP-1335)."
-/
theorem thm_II_II_q137_a3 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q137_a3_constantiaPertinetAdPerseverantiamQuoadFinem ∧
    M.q137_a3_perseverantiaSustinetDifficultatemExDiuturnitate ∧
    M.q137_a3_constantiaSustinetDifficultatemExExternisImped ∧
    M.distPerseverantiaConstantia.idemRe ratio_FirmitasInBono ratio_FirmitasInBono ∧
    M.distPerseverantiaConstantia.differensRatione ratio_PerseverantiaDiuturnitas ratio_ConstantiaExternaImpedimenta ∧
    ¬ M.q137_a3_perseverantiaEtConstantiaNonDifferuntCircaImped ∧
    disputatio_q137_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ137_3, _⟩
  rcases hQ137_3 with ⟨h1, h2, h3, hIdem, hDiff, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hIdem, hDiff, hNot, hDisp⟩

/--
@provenance st_id="II-II.q137.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Perseverantia", "Gratia", "StatusViae", "Electio"]
@english_summary "While the infused habit of perseverance requires habitual grace, the consummate act of final perseverance unto death requires a special divine auxilium because free choice (liberum arbitrium) remains intrinsically mutable in status viae even under habitual grace (IP-1335)."
-/
theorem thm_II_II_q137_a4 (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.q137_a4_habitusPerseverantiaeExigitGratiamHabitualem ∧
    M.q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale ∧
    M.q137_a4_liberumArbitriumRemanetVertibileSubGratia ∧
    M.statusInVia = .inVia ∧
    M.q137_a4_modusHabitus ≠ M.q137_a4_modusActusFinalis ∧
    ¬ M.q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q137_a4 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ137_4⟩
  rcases hQ137_4 with ⟨h1, h2, h3, hSt, hMH, hMA, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1335_perseverantia_et_auxilium hIP.2.2.2.2
  have hNe : M.q137_a4_modusHabitus ≠ M.q137_a4_modusActusFinalis := by
    rw [hMH, hMA]; intro h; cases h
  exact ⟨h1, h2, h3, hSt, hNe, hNot, hBridge.2.1, hDisp⟩

/-! ### Non-Bijective Disputatio Landmarks, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q136.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Patientia", "Longanimitas", "SecundumQuid"]
@english_summary "Certifies the non-bijective Disputatio structure in qq. 133-137: II-II.q136.a5 (3 OBJ, 1 SC, 1 RES; RES_1->OBJ_3 conceded secundum quid with DirectResp OBJ_1 and OBJ_2)."
-/
theorem disputatio_non_bijective_landmarks
    (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q136_a5 ∧
    M.directeResponsus id_II_II_q136_a5 1 ∧
    M.directeResponsus id_II_II_q136_a5 2 ∧
    M.resolvit id_II_II_q136_a5 1 3 .concededSecundumQuid ∧
    M.numResponsiones id_II_II_q136_a5 < M.numObiectiones id_II_II_q136_a5 := by
  rcases thm_II_II_q136_a5 M hB with ⟨_, _, _, _, _, _, _, hLt, hDisp⟩
  rcases hDisp with ⟨hNB, _, _, _, hDir1, hDir2, hRes13⟩
  exact ⟨hNB, hDir1, hDir2, hRes13, hLt⟩

/--
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "Magnificentia", "Parvificentia", "Patientia", "Perseverantia"]
@english_summary "Demonstrates that key doctrinal mutations across qq. 133-137 (treating pusillanimity as indifferent, excluding the poor from magnificence, claiming patience is simpliciter greatest or attainable without grace, collapsing patience and longanimity, or denying special divine auxilium for final perseverance) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q133_Q137_DeFortitudineState) :
    (M.q133_a1_pusillanimitasEstVirtusVelIndifferens → ¬ RespondeoBody M) ∧
    (M.q134_a3_pauperesExcludunturAbHabituMagnificentiae → ¬ RespondeoBody M) ∧
    (M.q136_a2_patientiaEstSimpliciterMaximaVirtutum → ¬ RespondeoBody M) ∧
    (M.q136_a3_veraPatientiaHabeturSineGratiaEtCaritate → ¬ RespondeoBody M) ∧
    (M.q136_a5_patientiaEtLonganimitasNonDifferuntRatione → ¬ RespondeoBody M) ∧
    (M.q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q133_a1 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q134_a3 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q136_a2 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q136_a3 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q136_a5 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q137_a4 M hB).2.2.2.2.2.1 h

/--
@provenance st_id="II-II.q134.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnificentia", "Patientia", "Perseverantia", "Natura"]
@english_summary "Physics-invariance witness (IP-PHYS-1331) showing that core moral and theological theorems derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q133_Q137_DeFortitudineState) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile → M.q134_a1_magnificentiaEstVirtus ∧ M.q136_a3_veraPatientiaNonHabeturSineGratia) ∧
    (¬ C.corpusCaelesteIncorruptibile → M.q134_a1_magnificentiaEstVirtus ∧ M.q136_a3_veraPatientiaNonHabeturSineGratia) ∧
    (C.elementaQuattuorLocusNat → M.q135_a2_vitiumExcessusOpponiturParvificentiae ∧ M.q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale) ∧
    (¬ C.elementaQuattuorLocusNat → M.q135_a2_vitiumExcessusOpponiturParvificentiae ∧ M.q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale) := by
  have h134 := (thm_II_II_q134_a1 M hB).1
  have h135 := (thm_II_II_q135_a2 M hB).1
  have h136 := (thm_II_II_q136_a3 M hB).1
  have h137 := (thm_II_II_q137_a4 M hB).2.1
  exact ⟨fun _ => ⟨h134, h136⟩, fun _ => ⟨h134, h136⟩,
    fun _ => ⟨h135, h137⟩, fun _ => ⟨h135, h137⟩⟩

end FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine
