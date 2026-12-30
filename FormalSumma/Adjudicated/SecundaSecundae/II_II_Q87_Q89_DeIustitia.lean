import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia

/-!
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Imperium", "Persona", "PerSe", "Possibile", "Simpliciter", "SecundumSe", "Ratio", "Esse", "Conveniens"]
@english_summary "Adjudicated formalization for ST II-II qq. 87-89 (De decimis, de voto, de iuramento — 26 articles), integrating explicit ImplicitPremises (IP-0871..IP-0875) without PhysicalCosmology leakage and capturing all 26 Disputatio topologies including non-bijective II-II.q87.a1 and II-II.q89.a6."
-/
namespace FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Tripartition of Old Law precepts (`ST I-II, q. 99, aa. 3-4`; `II-II.q87.a1`). -/
inductive GenusPraeceptiLegis where
  | morale
  | caeremoniale
  | iudiciale
  deriving DecidableEq, Repr

/-- Matter evaluated for liability to tithes (`II-II.q87.a2`). -/
inductive GenusBonorumDecimae where
  | fructusTerraeEtAnimalium
  | lucrumIndustriaeLicitae
  | resIniusteAcquisita
  | bonumSpiritualeIncommensurabile
  deriving DecidableEq, Repr

/-- Distinction of clerical vs. private patrimonial holdings (`II-II.q87.a4`). -/
inductive StatusPossessionisCleri where
  | bonaEcclesiasticaEtDecimae
  | patrimoniumPropriumPrivatum
  deriving DecidableEq, Repr

/-- Three integral acts constituting a vow (`II-II.q88.a1`). -/
inductive GradusActusVoti where
  | deliberatio
  | propositumVoluntatis
  | promissioDeoFacta
  deriving DecidableEq, Repr

/-- Forms of legitimate subjection to another's power (`II-II.q88.a8-a9`). -/
inductive GenusSubiectionisPotestati where
  | servusSubDomino
  | filiusSubPatre
  | uxorQuoadDebitum
  | religiosusSubPraelato
  deriving DecidableEq, Repr

/-- Comparative respects between a vow and an oath (`II-II.q89.a8`). -/
inductive RatioComparativaObligationis where
  | exPartePromissionisDeo
  | exParteTestisInvocati
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q87_a1  : ArticulusId := ⟨"II-II.q87.a1"⟩
def id_II_II_q87_a2  : ArticulusId := ⟨"II-II.q87.a2"⟩
def id_II_II_q87_a3  : ArticulusId := ⟨"II-II.q87.a3"⟩
def id_II_II_q87_a4  : ArticulusId := ⟨"II-II.q87.a4"⟩

def id_II_II_q88_a1  : ArticulusId := ⟨"II-II.q88.a1"⟩
def id_II_II_q88_a2  : ArticulusId := ⟨"II-II.q88.a2"⟩
def id_II_II_q88_a3  : ArticulusId := ⟨"II-II.q88.a3"⟩
def id_II_II_q88_a4  : ArticulusId := ⟨"II-II.q88.a4"⟩
def id_II_II_q88_a5  : ArticulusId := ⟨"II-II.q88.a5"⟩
def id_II_II_q88_a6  : ArticulusId := ⟨"II-II.q88.a6"⟩
def id_II_II_q88_a7  : ArticulusId := ⟨"II-II.q88.a7"⟩
def id_II_II_q88_a8  : ArticulusId := ⟨"II-II.q88.a8"⟩
def id_II_II_q88_a9  : ArticulusId := ⟨"II-II.q88.a9"⟩
def id_II_II_q88_a10 : ArticulusId := ⟨"II-II.q88.a10"⟩
def id_II_II_q88_a11 : ArticulusId := ⟨"II-II.q88.a11"⟩
def id_II_II_q88_a12 : ArticulusId := ⟨"II-II.q88.a12"⟩

def id_II_II_q89_a1  : ArticulusId := ⟨"II-II.q89.a1"⟩
def id_II_II_q89_a2  : ArticulusId := ⟨"II-II.q89.a2"⟩
def id_II_II_q89_a3  : ArticulusId := ⟨"II-II.q89.a3"⟩
def id_II_II_q89_a4  : ArticulusId := ⟨"II-II.q89.a4"⟩
def id_II_II_q89_a5  : ArticulusId := ⟨"II-II.q89.a5"⟩
def id_II_II_q89_a6  : ArticulusId := ⟨"II-II.q89.a6"⟩
def id_II_II_q89_a7  : ArticulusId := ⟨"II-II.q89.a7"⟩
def id_II_II_q89_a8  : ArticulusId := ⟨"II-II.q89.a8"⟩
def id_II_II_q89_a9  : ArticulusId := ⟨"II-II.q89.a9"⟩
def id_II_II_q89_a10 : ArticulusId := ⟨"II-II.q89.a10"⟩

def ratio_DebitumSustentationisMinistrorum : Ratio := ⟨"debitum sustentationis ministrorum"⟩
def ratio_QuotaDecimaeDeterminata          : Ratio := ⟨"quota decimae determinata"⟩
def ratio_VotumIndiscretumSecundumQuid     : Ratio := ⟨"votum indiscretum secundum quid"⟩
def ratio_IuramentumPerCreaturas           : Ratio := ⟨"iuramentumPerCreaturas"⟩
def ratio_VotumUtPromissioDeo              : Ratio := ⟨"votum"⟩
def ratio_IuramentumUtTestimoniumDivinum   : Ratio := ⟨"iuramentum"⟩

/-! ### Canonical Domain State (`II_II_Q87_Q89_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Imperium", "Persona", "PerSe", "Possibile", "Simpliciter", "SecundumSe", "Ratio", "Esse"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 87-89 unifying explicit ImplicitPremises (IP-0871..IP-0875), Kernel interfaces, doctrinal propositions for all 26 articles, and the many-to-many Disputatio graph (with non-bijective II-II.q87.a1 and II-II.q89.a6). Individual Prop fields can be flipped for mutant verification."
-/
structure II_II_Q87_Q89_DeIustitiaState where
  -- Explicit unstated bridge premises (`IP-0871..IP-0875`; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia.ImplicitPremisesII_II_Q87_Q89_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                  : OrdoModalis
  lexEcclesiasticaDecimarum    : Lex GenusBonorumDecimae
  lexVetusIudicialis           : Lex GenusPraeceptiLegis
  qualPraeceptumDecimae        : QualifiedPred Ratio DerivatioLegis
  qualVotumExpediens           : QualifiedPred Ratio CausalitasModus
  qualIuramentumPerCreaturas   : QualifiedPred Ratio CausalitasModus
  distVotumEtIuramentum        : DistinctioReEtRatione Ratio

  -- Quaestio 87 (De decimis, aa. 1-4)
  sustentatioMinistrorumEstDebitumIustitiae          : Prop
  determinatioDecimaeExInstitutioneEcclesiae         : Prop
  decimaQuotaEstLexNaturalisSimpliciter              : Prop
  derivatioQuotaeDecimae                             : DerivatioLegis
  tenenturAdDecimasExNecessitatePraecepti            : Prop
  decimaeDebenturDeFructibusTerraeEtIndustriaLicita  : Prop
  decimaeDebenturDeOmnibusSineExceptione             : Prop
  resIniusteAcquisitaeMateriaDecimaePropria          : Prop
  bonaSpiritualiaSubiectaDecimis                     : Prop
  iusAccipiendiDecimasCompetitClericis               : Prop
  laiciHabentIusAccipiendiDecimasPerSe               : Prop
  decimaeDebenturPropterMinisteriumSacrum            : Prop
  causaDandiNonEstCausaAccipiendi                    : Prop
  clericiExemptiADecimisDeBonisClericalibus          : Prop
  clericiTenenturADecimisDePatrimonioProprio         : Prop
  clericiAbsolutiAbOmniSolutioneDecimarum            : Prop

  -- Quaestio 88 (De voto, aa. 1-12)
  votumConsistitInSoloPropositoVoluntatis            : Prop
  votumEstPromissioDeoFacta                          : Prop
  votumRequiritDeliberationemPropositumEtPromissionem : Prop
  genusActusVoti                                     : GenusActus
  votumSemperDeMelioriBono                           : Prop
  votumDeMaloVelIndifferentiValidum                  : Prop
  votumDeNecessarioAdditBonitatemReligionis          : Prop
  omneVotumValidumObligat                            : Prop
  fractioVotiEstInfidelitasErgaDeum                  : Prop
  obligatioVotiEstNecessitasExSuppositione           : Prop
  obligatioVotiEstNecessitasAbsolute                 : Prop
  expeditVovereSimpliciter                           : Prop
  votumConfirmatVoluntatemInBono                     : Prop
  votumIndiscretumPericulosumSecundumQuid            : Prop
  vovereEstSemperIllicitum                           : Prop
  votumEstActusReligionisSiveLatriae                 : Prop
  votumImperatActusAliarumVirtutum                   : Prop
  votumEstActusSoliusIustitiaeCommutativae           : Prop
  facereExVotoMagisMeritoriumQuamSineVoto            : Prop
  votumOffertDeoRadicemEtFructum                     : Prop
  facereSineVotoSemperMeliusQuamExVoto               : Prop
  votumSolemnizaturPerSacrumOrdinem                 : Prop
  votumSolemnizaturPerProfessionemCertaeRegulae      : Prop
  solemnitasVotiRequiritConsecrationemSpiritualem    : Prop
  votumPrivatumHabetSolemnitatemConsecrationis       : Prop
  subiectiPotestatiAlteriusImpediunturInRebusSubiectis : Prop
  subiectusPotestVovereAbsqueConsensuContraIusSuperioris : Prop
  subiectusPotestVovereExtraPotestatemSuperioris     : Prop
  speciesIurisSubiectionisDomesticae                 : SpeciesIuris
  pueriAnteDiscretionemNonObliganturPerpetuoSinePatre : Prop
  pueriPostAetatemDiscretionisPossuntVovereReligionem : Prop
  pueriAntePubertatemSolemniterProfessiObliganturIrrevocabiliter : Prop
  votumEstDispensabileVelCommutabile                 : Prop
  dispensatioVotiEstEpikeiaCircaParticularia         : Prop
  nullumVotumUmquamDispensabile                      : Prop
  inSolemniVotoContinentiaePotestDispensari          : Prop
  votumSolemneContinentiaeEstResConsecrataDeo        : Prop
  votumSimplexContinentiaePotestExCausaDispensari    : Prop
  requiriturAuctoritasPraelatiInDispensationeVoti    : Prop
  homoPotestSeipsumDispensareAVotoPropriaAuctoritate : Prop
  praelatusAgitViceDeiInDispensatione                : Prop

  -- Quaestio 89 (De iuramento, aa. 1-10)
  iurareEstDeumTestemInvocare                        : Prop
  testimoniumHumanumSemperSufficitSineDeo            : Prop
  divinaVeritasInfallibilisEstFundamentumIuramenti   : Prop
  iurareEstLicitumSecundumSe                         : Prop
  omneIuramentumEstPeccatum                          : Prop
  iuramentumFalsumVelIrreverensEstPeccatum           : Prop
  tresComitesIuramentiConvenientes                   : Prop
  veritasIudiciumIustitiaNecessariaInIuramento       : Prop
  iuramentumSineIustitiaEtVeritateEstLicitum         : Prop
  iuramentumEstActusReligionisSiveLatriae            : Prop
  iuramentumExhibetReverentiamDivinaeVeritati        : Prop
  iuramentumNonPertinetAdReligionem                  : Prop
  iuramentumEstRemediumDefectusIncredulitatis        : Prop
  iuramentumEstAppetendumEtFrequentandumPerSe        : Prop
  frequentiaIuramentiDucitAdIrreverentiamEtPeriurium : Prop
  licitumIurarePerCreaturamSimpliciter               : Prop
  licitumIurarePerCreaturamSecundumQuidUtRelucetDeus : Prop
  iurarePerCreaturamUtDeumEstIdolatria               : Prop
  iuramentumPromissoriumObligatPerSe                 : Prop
  iuramentumDeIllicitoVelImpossibiliObligat          : Prop
  iuramentumLicitaeEtPossibilisReiEstVinculumObligationis : Prop
  obligatioVotiMaiorSimpliciterExParteRei            : Prop
  obligatioIuramentiMaiorExParteTestisInvocati       : Prop
  iuramentumObligatSimpliciterPlusQuamVotum          : Prop
  votumEtIuramentumDifferuntRationeSubReligionis     : Prop
  inIuramentoPromissorioPotestDispensariExCausa      : Prop
  inIuramentoAssertorioDePraeteritoPotestDispensari  : Prop
  dispensatioIuramentiExigitCausamIustam             : Prop
  iuramentumEvacuaturPerConditionemPersonaeVelTemporis : Prop
  invocatioDeiInSeLicitaOmniTemporeEtPersonae        : Prop
  conditioPersonaeVelTemporisNumquamImpeditIuramentum : Prop

  -- Many-to-many Disputatio resolution topology (26 articles; 2 non-bijective)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (All 26 Articles) -/

/-- Non-bijective Disputatio predicate for `II-II.q87.a1` (5 OBJ, 1 SC, 4 RES, DirectResp OBJ_1). -/
def disputatio_q87_a1 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q87_a1 ∧
  M.numObiectiones id_II_II_q87_a1 = 5 ∧
  M.numSedContra id_II_II_q87_a1 = 1 ∧
  M.numResponsiones id_II_II_q87_a1 = 4 ∧
  M.directeResponsus id_II_II_q87_a1 1 ∧
  M.resolvit id_II_II_q87_a1 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q87_a1 2 3 .refutedPremise ∧
  M.resolvit id_II_II_q87_a1 3 4 .refutedPremise ∧
  M.resolvit id_II_II_q87_a1 4 5 .refutedPremise

/-- Disputatio predicate for `II-II.q87.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q87_a2 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q87_a2 ∧
  M.numObiectiones id_II_II_q87_a2 = 4 ∧
  M.numSedContra id_II_II_q87_a2 = 1 ∧
  M.numResponsiones id_II_II_q87_a2 = 4 ∧
  M.resolvit id_II_II_q87_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q87_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q87_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q87_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q87.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q87_a3 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q87_a3 ∧
  M.numObiectiones id_II_II_q87_a3 = 3 ∧
  M.numSedContra id_II_II_q87_a3 = 1 ∧
  M.numResponsiones id_II_II_q87_a3 = 3 ∧
  M.resolvit id_II_II_q87_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q87_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q87_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q87.a4` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q87_a4 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q87_a4 ∧
  M.numObiectiones id_II_II_q87_a4 = 4 ∧
  M.numSedContra id_II_II_q87_a4 = 1 ∧
  M.numResponsiones id_II_II_q87_a4 = 4 ∧
  M.resolvit id_II_II_q87_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q87_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q87_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q87_a4 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a1 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a1 ∧
  M.numObiectiones id_II_II_q88_a1 = 3 ∧
  M.numSedContra id_II_II_q88_a1 = 1 ∧
  M.numResponsiones id_II_II_q88_a1 = 3 ∧
  M.resolvit id_II_II_q88_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a2 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a2 ∧
  M.numObiectiones id_II_II_q88_a2 = 3 ∧
  M.numSedContra id_II_II_q88_a2 = 1 ∧
  M.numResponsiones id_II_II_q88_a2 = 3 ∧
  M.resolvit id_II_II_q88_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q88_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a3 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a3 ∧
  M.numObiectiones id_II_II_q88_a3 = 3 ∧
  M.numSedContra id_II_II_q88_a3 = 1 ∧
  M.numResponsiones id_II_II_q88_a3 = 3 ∧
  M.resolvit id_II_II_q88_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a4 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a4 ∧
  M.numObiectiones id_II_II_q88_a4 = 3 ∧
  M.numSedContra id_II_II_q88_a4 = 1 ∧
  M.numResponsiones id_II_II_q88_a4 = 3 ∧
  M.resolvit id_II_II_q88_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a4 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q88_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a5 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a5 ∧
  M.numObiectiones id_II_II_q88_a5 = 3 ∧
  M.numSedContra id_II_II_q88_a5 = 1 ∧
  M.numResponsiones id_II_II_q88_a5 = 3 ∧
  M.resolvit id_II_II_q88_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a6 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a6 ∧
  M.numObiectiones id_II_II_q88_a6 = 3 ∧
  M.numSedContra id_II_II_q88_a6 = 1 ∧
  M.numResponsiones id_II_II_q88_a6 = 3 ∧
  M.resolvit id_II_II_q88_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a6 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a7` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a7 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a7 ∧
  M.numObiectiones id_II_II_q88_a7 = 3 ∧
  M.numSedContra id_II_II_q88_a7 = 1 ∧
  M.numResponsiones id_II_II_q88_a7 = 3 ∧
  M.resolvit id_II_II_q88_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a7 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a8` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q88_a8 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a8 ∧
  M.numObiectiones id_II_II_q88_a8 = 4 ∧
  M.numSedContra id_II_II_q88_a8 = 1 ∧
  M.numResponsiones id_II_II_q88_a8 = 4 ∧
  M.resolvit id_II_II_q88_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a8 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q88_a8 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a9` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a9 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a9 ∧
  M.numObiectiones id_II_II_q88_a9 = 3 ∧
  M.numSedContra id_II_II_q88_a9 = 1 ∧
  M.numResponsiones id_II_II_q88_a9 = 3 ∧
  M.resolvit id_II_II_q88_a9 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a9 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a9 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a10` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a10 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a10 ∧
  M.numObiectiones id_II_II_q88_a10 = 3 ∧
  M.numSedContra id_II_II_q88_a10 = 1 ∧
  M.numResponsiones id_II_II_q88_a10 = 3 ∧
  M.resolvit id_II_II_q88_a10 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a10 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a10 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q88.a11` (4 OBJ, 2 SC, 4 RES; bijective). -/
def disputatio_q88_a11 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a11 ∧
  M.numObiectiones id_II_II_q88_a11 = 4 ∧
  M.numSedContra id_II_II_q88_a11 = 2 ∧
  M.numResponsiones id_II_II_q88_a11 = 4 ∧
  M.resolvit id_II_II_q88_a11 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a11 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q88_a11 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q88_a11 4 4 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q88.a12` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q88_a12 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q88_a12 ∧
  M.numObiectiones id_II_II_q88_a12 = 3 ∧
  M.numSedContra id_II_II_q88_a12 = 1 ∧
  M.numResponsiones id_II_II_q88_a12 = 3 ∧
  M.resolvit id_II_II_q88_a12 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q88_a12 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q88_a12 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q89.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a1 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a1 ∧
  M.numObiectiones id_II_II_q89_a1 = 3 ∧
  M.numSedContra id_II_II_q89_a1 = 1 ∧
  M.numResponsiones id_II_II_q89_a1 = 3 ∧
  M.resolvit id_II_II_q89_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q89_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q89.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a2 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a2 ∧
  M.numObiectiones id_II_II_q89_a2 = 3 ∧
  M.numSedContra id_II_II_q89_a2 = 1 ∧
  M.numResponsiones id_II_II_q89_a2 = 3 ∧
  M.resolvit id_II_II_q89_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q89_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q89.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a3 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a3 ∧
  M.numObiectiones id_II_II_q89_a3 = 3 ∧
  M.numSedContra id_II_II_q89_a3 = 1 ∧
  M.numResponsiones id_II_II_q89_a3 = 3 ∧
  M.resolvit id_II_II_q89_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q89_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q89.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a4 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a4 ∧
  M.numObiectiones id_II_II_q89_a4 = 3 ∧
  M.numSedContra id_II_II_q89_a4 = 1 ∧
  M.numResponsiones id_II_II_q89_a4 = 3 ∧
  M.resolvit id_II_II_q89_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q89_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q89.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a5 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a5 ∧
  M.numObiectiones id_II_II_q89_a5 = 3 ∧
  M.numSedContra id_II_II_q89_a5 = 1 ∧
  M.numResponsiones id_II_II_q89_a5 = 3 ∧
  M.resolvit id_II_II_q89_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q89_a5 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q89.a6` (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_2). -/
def disputatio_q89_a6 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q89_a6 ∧
  M.numObiectiones id_II_II_q89_a6 = 3 ∧
  M.numSedContra id_II_II_q89_a6 = 1 ∧
  M.numResponsiones id_II_II_q89_a6 = 2 ∧
  M.directeResponsus id_II_II_q89_a6 2 ∧
  M.resolvit id_II_II_q89_a6 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q89_a6 2 3 .refutedPremise

/-- Disputatio predicate for `II-II.q89.a7` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q89_a7 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a7 ∧
  M.numObiectiones id_II_II_q89_a7 = 4 ∧
  M.numSedContra id_II_II_q89_a7 = 1 ∧
  M.numResponsiones id_II_II_q89_a7 = 4 ∧
  M.resolvit id_II_II_q89_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a7 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q89_a7 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q89_a7 4 4 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q89.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a8 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a8 ∧
  M.numObiectiones id_II_II_q89_a8 = 3 ∧
  M.numSedContra id_II_II_q89_a8 = 1 ∧
  M.numResponsiones id_II_II_q89_a8 = 3 ∧
  M.resolvit id_II_II_q89_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q89_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q89.a9` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q89_a9 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a9 ∧
  M.numObiectiones id_II_II_q89_a9 = 3 ∧
  M.numSedContra id_II_II_q89_a9 = 1 ∧
  M.numResponsiones id_II_II_q89_a9 = 3 ∧
  M.resolvit id_II_II_q89_a9 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a9 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q89_a9 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q89.a10` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q89_a10 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q89_a10 ∧
  M.numObiectiones id_II_II_q89_a10 = 4 ∧
  M.numSedContra id_II_II_q89_a10 = 1 ∧
  M.numResponsiones id_II_II_q89_a10 = 4 ∧
  M.resolvit id_II_II_q89_a10 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q89_a10 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q89_a10 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q89_a10 4 4 .refutedPremise

/-! ### Restrictive Per-Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated Scholastic/Aristotelian/Patristic bridge premises (`IP-0871..IP-0875`). -/
def implicitPremisesBundle (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.ip.ip_0871_tripartitio_legis_et_determinatio_decimarum ∧
  M.ip.ip_0872_voluntarium_promissio_et_melius_bonum ∧
  M.ip.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
  M.ip.ip_0874_testimonium_divinum_et_remedium_defectus ∧
  M.ip.ip_0875_obligatio_veritatis_et_comites_iuramenti

/-- `II-II.q87.a1` clause: supporting ministers is natural justice; the tenth quota is positive `Determinatio`. -/
def clause_q87_a1 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  estLexVera M.lexEcclesiasticaDecimarum ∧
  M.sustentatioMinistrorumEstDebitumIustitiae ∧
  M.determinatioDecimaeExInstitutioneEcclesiae ∧
  ¬ M.decimaQuotaEstLexNaturalisSimpliciter ∧
  M.derivatioQuotaeDecimae = .determinatio ∧
  M.tenenturAdDecimasExNecessitatePraecepti ∧
  M.qualPraeceptumDecimae.simpliciter ratio_DebitumSustentationisMinistrorum ∧
  ¬ M.qualPraeceptumDecimae.simpliciter ratio_QuotaDecimaeDeterminata ∧
  M.qualPraeceptumDecimae.secundumQuid .determinatio ratio_QuotaDecimaeDeterminata ∧
  disputatio_q87_a1 M

/-- `II-II.q87.a2` clause: tithes are paid from lawful earth/animal fruits and lawful industry, not unjust gains or spiritual goods. -/
def clause_q87_a2 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.decimaeDebenturDeFructibusTerraeEtIndustriaLicita ∧
  M.lexEcclesiasticaDecimarum.praecipit .fructusTerraeEtAnimalium ∧
  M.lexEcclesiasticaDecimarum.praecipit .lucrumIndustriaeLicitae ∧
  ¬ M.lexEcclesiasticaDecimarum.praecipit .resIniusteAcquisita ∧
  ¬ M.lexEcclesiasticaDecimarum.praecipit .bonumSpiritualeIncommensurabile ∧
  ¬ M.decimaeDebenturDeOmnibusSineExceptione ∧
  ¬ M.resIniusteAcquisitaeMateriaDecimaePropria ∧
  ¬ M.bonaSpiritualiaSubiectaDecimis ∧
  disputatio_q87_a2 M

/-- `II-II.q87.a3` clause: the right to receive tithes belongs properly to the clergy in virtue of sacred ministry. -/
def clause_q87_a3 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.iusAccipiendiDecimasCompetitClericis ∧
  ¬ M.laiciHabentIusAccipiendiDecimasPerSe ∧
  M.decimaeDebenturPropterMinisteriumSacrum ∧
  disputatio_q87_a3 M

/-- `II-II.q87.a4` clause: clergy are exempt on clerical benefices/tithes but bound on private patrimony. -/
def clause_q87_a4 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.causaDandiNonEstCausaAccipiendi ∧
  M.clericiExemptiADecimisDeBonisClericalibus ∧
  M.clericiTenenturADecimisDePatrimonioProprio ∧
  ¬ M.clericiAbsolutiAbOmniSolutioneDecimarum ∧
  disputatio_q87_a4 M

/-- `II-II.q88.a1` clause: a vow is not a bare purpose of will, but a deliberate promise made to God. -/
def clause_q88_a1 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.votumConsistitInSoloPropositoVoluntatis ∧
  M.votumEstPromissioDeoFacta ∧
  M.votumRequiritDeliberationemPropositumEtPromissionem ∧
  M.genusActusVoti = .actusHumanus ∧
  disputatio_q88_a1 M

/-- `II-II.q88.a2` clause: a vow must always concern a better good (*melius bonum*), never evil or indifferent vanity. -/
def clause_q88_a2 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.votumSemperDeMelioriBono ∧
  ¬ M.votumDeMaloVelIndifferentiValidum ∧
  M.votumDeNecessarioAdditBonitatemReligionis ∧
  disputatio_q88_a2 M

/-- `II-II.q88.a3` clause: every valid vow binds under suppositional necessity of fidelity toward God. -/
def clause_q88_a3 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.omneVotumValidumObligat ∧
  M.fractioVotiEstInfidelitasErgaDeum ∧
  M.obligatioVotiEstNecessitasExSuppositione ∧
  ¬ M.obligatioVotiEstNecessitasAbsolute ∧
  M.ordoModalis.necessariumExSuppositione M.omneVotumValidumObligat ∧
  ¬ M.ordoModalis.necessariumAbsolute M.omneVotumValidumObligat ∧
  disputatio_q88_a3 M

/-- `II-II.q88.a4` clause: taking vows is expedient *simpliciter* to confirm the will, though indiscretion is perilous *secundum quid*. -/
def clause_q88_a4 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.expeditVovereSimpliciter ∧
  M.votumConfirmatVoluntatemInBono ∧
  M.votumIndiscretumPericulosumSecundumQuid ∧
  ¬ M.vovereEstSemperIllicitum ∧
  M.qualVotumExpediens.simpliciter ratio_VotumUtPromissioDeo ∧
  ¬ M.qualVotumExpediens.simpliciter ratio_VotumIndiscretumSecundumQuid ∧
  M.qualVotumExpediens.secundumQuid .perAccidens ratio_VotumIndiscretumSecundumQuid ∧
  disputatio_q88_a4 M

/-- `II-II.q88.a5` clause: a vow is an act of religion (*latria*), commanding acts of other virtues toward God's worship. -/
def clause_q88_a5 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.votumEstActusReligionisSiveLatriae ∧
  M.votumImperatActusAliarumVirtutum ∧
  ¬ M.votumEstActusSoliusIustitiaeCommutativae ∧
  disputatio_q88_a5 M

/-- `II-II.q88.a6` clause: fulfilling a work by vow is more meritorious than without a vow (offering both tree and fruit). -/
def clause_q88_a6 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.facereExVotoMagisMeritoriumQuamSineVoto ∧
  M.votumOffertDeoRadicemEtFructum ∧
  ¬ M.facereSineVotoSemperMeliusQuamExVoto ∧
  disputatio_q88_a6 M

/-- `II-II.q88.a7` clause: a vow is solemnized by sacred orders and solemn profession of a fixed rule. -/
def clause_q88_a7 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.votumSolemnizaturPerSacrumOrdinem ∧
  M.votumSolemnizaturPerProfessionemCertaeRegulae ∧
  M.solemnitasVotiRequiritConsecrationemSpiritualem ∧
  ¬ M.votumPrivatumHabetSolemnitatemConsecrationis ∧
  disputatio_q88_a7 M

/-- `II-II.q88.a8` clause: those subject to another's rightful power are hindered from vowing matters under that power without consent. -/
def clause_q88_a8 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.subiectiPotestatiAlteriusImpediunturInRebusSubiectis ∧
  ¬ M.subiectusPotestVovereAbsqueConsensuContraIusSuperioris ∧
  M.subiectusPotestVovereExtraPotestatemSuperioris ∧
  M.speciesIurisSubiectionisDomesticae = .iusPaternum ∧
  disputatio_q88_a8 M

/-- `II-II.q88.a9` clause: children before discretion cannot irrevocably bind themselves without parental authority, though they may after discretion. -/
def clause_q88_a9 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.pueriAnteDiscretionemNonObliganturPerpetuoSinePatre ∧
  M.pueriPostAetatemDiscretionisPossuntVovereReligionem ∧
  ¬ M.pueriAntePubertatemSolemniterProfessiObliganturIrrevocabiliter ∧
  disputatio_q88_a9 M

/-- `II-II.q88.a10` clause: vows admit of dispensation or commutation in the manner of *epikeia*. -/
def clause_q88_a10 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.votumEstDispensabileVelCommutabile ∧
  M.dispensatioVotiEstEpikeiaCircaParticularia ∧
  ¬ M.nullumVotumUmquamDispensabile ∧
  disputatio_q88_a10 M

/-- `II-II.q88.a11` clause: a solemn vow of continency cannot be dispensed because the consecrated state belongs irrevocably to God. -/
def clause_q88_a11 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.inSolemniVotoContinentiaePotestDispensari ∧
  M.votumSolemneContinentiaeEstResConsecrataDeo ∧
  M.votumSimplexContinentiaePotestExCausaDispensari ∧
  disputatio_q88_a11 M

/-- `II-II.q88.a12` clause: superior prelatial authority acting *vice Dei* is required to dispense or commute a vow. -/
def clause_q88_a12 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.requiriturAuctoritasPraelatiInDispensationeVoti ∧
  ¬ M.homoPotestSeipsumDispensareAVotoPropriaAuctoritate ∧
  M.praelatusAgitViceDeiInDispensatione ∧
  disputatio_q88_a12 M

/-- `II-II.q89.a1` clause: to swear is to call God to witness in confirmation of doubtful human speech. -/
def clause_q89_a1 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.iurareEstDeumTestemInvocare ∧
  ¬ M.testimoniumHumanumSemperSufficitSineDeo ∧
  M.divinaVeritasInfallibilisEstFundamentumIuramenti ∧
  disputatio_q89_a1 M

/-- `II-II.q89.a2` clause: swearing is lawful *secundum se* when ordered to truth and necessity. -/
def clause_q89_a2 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.iurareEstLicitumSecundumSe ∧
  ¬ M.omneIuramentumEstPeccatum ∧
  M.iuramentumFalsumVelIrreverensEstPeccatum ∧
  disputatio_q89_a2 M

/-- `II-II.q89.a3` clause: truth, judgment, and justice are fittingly (`conveniens`) assigned as the three companions of an oath. -/
def clause_q89_a3 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.ordoModalis.conveniens M.tresComitesIuramentiConvenientes ∧
  M.tresComitesIuramentiConvenientes ∧
  M.veritasIudiciumIustitiaNecessariaInIuramento ∧
  ¬ M.iuramentumSineIustitiaEtVeritateEstLicitum ∧
  disputatio_q89_a3 M

/-- `II-II.q89.a4` clause: an oath is an act of religion (*latria*) reverencing divine truth and omniscience. -/
def clause_q89_a4 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.iuramentumEstActusReligionisSiveLatriae ∧
  M.iuramentumExhibetReverentiamDivinaeVeritati ∧
  ¬ M.iuramentumNonPertinetAdReligionem ∧
  disputatio_q89_a4 M

/-- `II-II.q89.a5` clause: oaths are a remedy for human defect, hence not desirable or to be multiplied *per se*. -/
def clause_q89_a5 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.iuramentumEstRemediumDefectusIncredulitatis ∧
  ¬ M.iuramentumEstAppetendumEtFrequentandumPerSe ∧
  M.frequentiaIuramentiDucitAdIrreverentiamEtPeriurium ∧
  disputatio_q89_a5 M

/-- `II-II.q89.a6` clause: swearing by creatures is unlawful *simpliciter*, yet lawful *secundum quid* insofar as God's truth shines in them. -/
def clause_q89_a6 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  ¬ M.licitumIurarePerCreaturamSimpliciter ∧
  M.licitumIurarePerCreaturamSecundumQuidUtRelucetDeus ∧
  M.iurarePerCreaturamUtDeumEstIdolatria ∧
  ¬ M.qualIuramentumPerCreaturas.simpliciter ratio_IuramentumPerCreaturas ∧
  M.qualIuramentumPerCreaturas.secundumQuid .perAccidens ratio_IuramentumPerCreaturas ∧
  disputatio_q89_a6 M

/-- `II-II.q89.a7` clause: a promissory oath binds *per se* when its matter is lawful and possible (`Possibile`), never as a bond of iniquity. -/
def clause_q89_a7 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.iuramentumPromissoriumObligatPerSe ∧
  ¬ M.iuramentumDeIllicitoVelImpossibiliObligat ∧
  M.iuramentumLicitaeEtPossibilisReiEstVinculumObligationis ∧
  M.ordoModalis.possibile M.iuramentumLicitaeEtPossibilisReiEstVinculumObligationis ∧
  disputatio_q89_a7 M

/-- `II-II.q89.a8` clause: a vow binds more strictly *ex parte rei* than an oath, though an oath adds gravity *ex parte testis*, differing *ratione* under religion. -/
def clause_q89_a8 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.obligatioVotiMaiorSimpliciterExParteRei ∧
  M.obligatioIuramentiMaiorExParteTestisInvocati ∧
  ¬ M.iuramentumObligatSimpliciterPlusQuamVotum ∧
  M.votumEtIuramentumDifferuntRationeSubReligionis ∧
  M.distVotumEtIuramentum.idemRe ratio_VotumUtPromissioDeo ratio_VotumUtPromissioDeo ∧
  M.distVotumEtIuramentum.differensRatione ratio_VotumUtPromissioDeo ratio_IuramentumUtTestimoniumDivinum ∧
  disputatio_q89_a8 M

/-- `II-II.q89.a9` clause: promissory oaths admit of dispensation for just cause, whereas assertive oaths about past/present facts do not. -/
def clause_q89_a9 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.inIuramentoPromissorioPotestDispensariExCausa ∧
  ¬ M.inIuramentoAssertorioDePraeteritoPotestDispensari ∧
  M.dispensatioIuramentiExigitCausamIustam ∧
  disputatio_q89_a9 M

/-- `II-II.q89.a10` clause: while invoking God is lawful in itself, an oath's act or obligation can be voided by condition of person or time. -/
def clause_q89_a10 (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.iuramentumEvacuaturPerConditionemPersonaeVelTemporis ∧
  M.invocatioDeiInSeLicitaOmniTemporeEtPersonae ∧
  ¬ M.conditioPersonaeVelTemporisNumquamImpeditIuramentum ∧
  disputatio_q89_a10 M

/-- Quaestio 87 conjunction (`II-II.q87.a1`..`a4`). -/
def q87Bundle (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  clause_q87_a1 M ∧ clause_q87_a2 M ∧ clause_q87_a3 M ∧ clause_q87_a4 M

/-- Quaestio 88 conjunction (`II-II.q88.a1`..`a12`). -/
def q88Bundle (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  clause_q88_a1 M ∧ clause_q88_a2 M ∧ clause_q88_a3 M ∧ clause_q88_a4 M ∧
  clause_q88_a5 M ∧ clause_q88_a6 M ∧ clause_q88_a7 M ∧ clause_q88_a8 M ∧
  clause_q88_a9 M ∧ clause_q88_a10 M ∧ clause_q88_a11 M ∧ clause_q88_a12 M

/-- Quaestio 89 conjunction (`II-II.q89.a1`..`a10`). -/
def q89Bundle (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  clause_q89_a1 M ∧ clause_q89_a2 M ∧ clause_q89_a3 M ∧ clause_q89_a4 M ∧
  clause_q89_a5 M ∧ clause_q89_a6 M ∧ clause_q89_a7 M ∧ clause_q89_a8 M ∧
  clause_q89_a9 M ∧ clause_q89_a10 M

/--
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Imperium", "Persona", "PerSe", "Possibile", "Simpliciter", "SecundumSe", "Ratio", "Esse"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 87-89 (26 articles), explicitly integrating ImplicitPremises IP-0871..IP-0875 and all 26 Disputatio graphs (including non-bijective II-II.q87.a1 and II-II.q89.a6) without PhysicalCosmology leakage."
-/
def RespondeoBody (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  implicitPremisesBundle M ∧ q87Bundle M ∧ q88Bundle M ∧ q89Bundle M

/-! ### Per-Article Adjudicated Theorems (All 26 Articles) -/

/--
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "Determinatio", "Simpliciter"]
@english_summary "Men are bound to pay tithes under necessity of precept because natural justice dictates supporting divine ministers, while the fixed tenth quota is a positive ecclesiastical determinatio rather than natural law simpliciter (IP-0871; non-bijective Disputatio with DirectResp OBJ_1)."
-/
theorem thm_II_II_q87_a1 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0871_tripartitio_legis_et_determinatio_decimarum ∧
    estLexVera M.lexEcclesiasticaDecimarum ∧
    M.sustentatioMinistrorumEstDebitumIustitiae ∧
    M.determinatioDecimaeExInstitutioneEcclesiae ∧
    ¬ M.decimaQuotaEstLexNaturalisSimpliciter ∧
    M.derivatioQuotaeDecimae = .determinatio ∧
    M.derivatioQuotaeDecimae ≠ .conclusioExPrincipiis ∧
    M.tenenturAdDecimasExNecessitatePraecepti ∧
    (¬ M.qualPraeceptumDecimae.simpliciter ratio_QuotaDecimaeDeterminata ∧
     M.qualPraeceptumDecimae.secundumQuid .determinatio ratio_QuotaDecimaeDeterminata) ∧
    disputatio_q87_a1 M := by
  rcases hB with ⟨hIP, hQ87, _⟩
  rcases hQ87 with ⟨hA1, _⟩
  rcases hA1 with ⟨hLex, hSust, hDet, hNonNat, hDeriv, hTen, _, hNonSimp, hSec, hDisp⟩
  refine ⟨hIP.1, hLex, hSust, hDet, hNonNat, hDeriv, ?_, hTen,
          distinguo_simpliciter_secundumQuid M.qualPraeceptumDecimae
            ratio_QuotaDecimaeDeterminata .determinatio hNonSimp hSec,
          hDisp⟩
  rw [hDeriv]
  decide

/--
@provenance st_id="II-II.q87.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "Ius"]
@english_summary "Tithes are owed from lawful fruits of earth and animals and from lawful industry, not indiscriminately from all things without exception, since unjustly acquired goods require restitution and spiritual goods exceed temporal commensuration."
-/
theorem thm_II_II_q87_a2 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0871_tripartitio_legis_et_determinatio_decimarum ∧
    M.decimaeDebenturDeFructibusTerraeEtIndustriaLicita ∧
    M.lexEcclesiasticaDecimarum.praecipit .fructusTerraeEtAnimalium ∧
    M.lexEcclesiasticaDecimarum.praecipit .lucrumIndustriaeLicitae ∧
    ¬ M.lexEcclesiasticaDecimarum.praecipit .resIniusteAcquisita ∧
    ¬ M.lexEcclesiasticaDecimarum.praecipit .bonumSpiritualeIncommensurabile ∧
    ¬ M.decimaeDebenturDeOmnibusSineExceptione ∧
    ¬ M.resIniusteAcquisitaeMateriaDecimaePropria ∧
    ¬ M.bonaSpiritualiaSubiectaDecimis ∧
    disputatio_q87_a2 M := by
  rcases hB with ⟨hIP, hQ87, _⟩
  rcases hQ87 with ⟨_, hA2, _⟩
  rcases hA2 with ⟨hFruct, hPF, hPL, hPR, hPB, hNonOmn, hNonInj, hNonSp, hDisp⟩
  exact ⟨hIP.1, hFruct, hPF, hPL, hPR, hPB, hNonOmn, hNonInj, hNonSp, hDisp⟩

/--
@provenance st_id="II-II.q87.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "PerSe"]
@english_summary "The right (ius) to receive tithes belongs properly to the clergy in virtue of their sacred ministry for the people, not to laypersons per se."
-/
theorem thm_II_II_q87_a3 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0871_tripartitio_legis_et_determinatio_decimarum ∧
    M.iusAccipiendiDecimasCompetitClericis ∧
    ¬ M.laiciHabentIusAccipiendiDecimasPerSe ∧
    M.decimaeDebenturPropterMinisteriumSacrum ∧
    disputatio_q87_a3 M := by
  rcases hB with ⟨hIP, hQ87, _⟩
  rcases hQ87 with ⟨_, _, hA3, _⟩
  rcases hA3 with ⟨hCler, hNonLaic, hMin, hDisp⟩
  exact ⟨hIP.1, hCler, hNonLaic, hMin, hDisp⟩

/--
@provenance st_id="II-II.q87.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Ratio"]
@english_summary "Because the cause of giving cannot be the cause of receiving, clergy are exempt from paying tithes on clerical benefices and tithes, yet remain bound on private patrimonial possessions."
-/
theorem thm_II_II_q87_a4 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0871_tripartitio_legis_et_determinatio_decimarum ∧
    M.causaDandiNonEstCausaAccipiendi ∧
    M.clericiExemptiADecimisDeBonisClericalibus ∧
    M.clericiTenenturADecimisDePatrimonioProprio ∧
    ¬ M.clericiAbsolutiAbOmniSolutioneDecimarum ∧
    StatusPossessionisCleri.bonaEcclesiasticaEtDecimae ≠ StatusPossessionisCleri.patrimoniumPropriumPrivatum ∧
    disputatio_q87_a4 M := by
  rcases hB with ⟨hIP, hQ87, _⟩
  rcases hQ87 with ⟨_, _, _, hA4⟩
  rcases hA4 with ⟨hCausa, hEx, hPat, hNonAbs, hDisp⟩
  refine ⟨hIP.1, hCausa, hEx, hPat, hNonAbs, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "Esse"]
@english_summary "A vow does not consist in a bare interior purpose of the will, but is a deliberate human act (actusHumanus) completed by a promise made to God (IP-0872)."
-/
theorem thm_II_II_q88_a1 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0872_voluntarium_promissio_et_melius_bonum ∧
    ¬ M.votumConsistitInSoloPropositoVoluntatis ∧
    M.votumEstPromissioDeoFacta ∧
    M.votumRequiritDeliberationemPropositumEtPromissionem ∧
    M.genusActusVoti = .actusHumanus ∧
    M.genusActusVoti ≠ .actusHominis ∧
    disputatio_q88_a1 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨hA1, _⟩
  rcases hA1 with ⟨hNonSolo, hProm, hReq, hGen, hDisp⟩
  refine ⟨hIP.2.1, hNonSolo, hProm, hReq, hGen, ?_, hDisp⟩
  rw [hGen]
  decide

/--
@provenance st_id="II-II.q88.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio"]
@english_summary "A vow must always concern a better good (melius bonum), never something evil or wholly indifferent, and when directed to necessary duty adds the goodness of religion."
-/
theorem thm_II_II_q88_a2 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0872_voluntarium_promissio_et_melius_bonum ∧
    M.votumSemperDeMelioriBono ∧
    ¬ M.votumDeMaloVelIndifferentiValidum ∧
    M.votumDeNecessarioAdditBonitatemReligionis ∧
    disputatio_q88_a2 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, hA2, _⟩
  rcases hA2 with ⟨hMel, hNonMal, hNec, hDisp⟩
  exact ⟨hIP.2.1, hMel, hNonMal, hNec, hDisp⟩

/--
@provenance st_id="II-II.q88.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Iustitia", "Possibile"]
@english_summary "Every valid vow binds under suppositional necessity of fidelity toward God (distinct from absolute necessity), such that breaking it is a sin of infidelity."
-/
theorem thm_II_II_q88_a3 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0872_voluntarium_promissio_et_melius_bonum ∧
    M.omneVotumValidumObligat ∧
    M.fractioVotiEstInfidelitasErgaDeum ∧
    M.obligatioVotiEstNecessitasExSuppositione ∧
    ¬ M.obligatioVotiEstNecessitasAbsolute ∧
    M.ordoModalis.necessariumExSuppositione M.omneVotumValidumObligat ∧
    ¬ M.ordoModalis.necessariumAbsolute M.omneVotumValidumObligat ∧
    M.ordoModalis.possibile M.omneVotumValidumObligat ∧
    disputatio_q88_a3 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, hA3, _⟩
  rcases hA3 with ⟨hObl, hFrac, hSupp, hNonAbs, hModSupp, hModNonAbs, hDisp⟩
  exact ⟨hIP.2.1, hObl, hFrac, hSupp, hNonAbs, hModSupp, hModNonAbs,
         M.ordoModalis.supp_impl_poss _ hModSupp, hDisp⟩

/--
@provenance st_id="II-II.q88.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumSe"]
@english_summary "It is expedient simpliciter to take vows because they confirm the will in good, though indiscreet vows can prove perilous secundum quid (per accidens)."
-/
theorem thm_II_II_q88_a4 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0872_voluntarium_promissio_et_melius_bonum ∧
    M.expeditVovereSimpliciter ∧
    M.votumConfirmatVoluntatemInBono ∧
    M.votumIndiscretumPericulosumSecundumQuid ∧
    ¬ M.vovereEstSemperIllicitum ∧
    M.qualVotumExpediens.simpliciter ratio_VotumUtPromissioDeo ∧
    (¬ M.qualVotumExpediens.simpliciter ratio_VotumIndiscretumSecundumQuid ∧
     M.qualVotumExpediens.secundumQuid .perAccidens ratio_VotumIndiscretumSecundumQuid) ∧
    disputatio_q88_a4 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, hA4, _⟩
  rcases hA4 with ⟨hExp, hConf, hInd, hNonIll, hSimp, hNonSimpI, hSecI, hDisp⟩
  exact ⟨hIP.2.1, hExp, hConf, hInd, hNonIll, hSimp,
         distinguo_simpliciter_secundumQuid M.qualVotumExpediens
           ratio_VotumIndiscretumSecundumQuid .perAccidens hNonSimpI hSecI,
         hDisp⟩

/--
@provenance st_id="II-II.q88.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Imperium", "Voluntarium"]
@english_summary "A vow is properly an act of religion or latria because it directly promises a work to God in worship, commanding the acts of other virtues toward God."
-/
theorem thm_II_II_q88_a5 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0872_voluntarium_promissio_et_melius_bonum ∧
    M.votumEstActusReligionisSiveLatriae ∧
    M.votumImperatActusAliarumVirtutum ∧
    ¬ M.votumEstActusSoliusIustitiaeCommutativae ∧
    disputatio_q88_a5 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, hA5, _⟩
  rcases hA5 with ⟨hRel, hImp, hNonComm, hDisp⟩
  exact ⟨hIP.2.1, hRel, hImp, hNonComm, hDisp⟩

/--
@provenance st_id="II-II.q88.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Iustitia", "Ratio"]
@english_summary "Fulfilling a good work from a vow is more praiseworthy and meritorious than doing it without a vow, because a vow offers God both the tree (the bound will) and its fruit."
-/
theorem thm_II_II_q88_a6 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0872_voluntarium_promissio_et_melius_bonum ∧
    M.facereExVotoMagisMeritoriumQuamSineVoto ∧
    M.votumOffertDeoRadicemEtFructum ∧
    ¬ M.facereSineVotoSemperMeliusQuamExVoto ∧
    disputatio_q88_a6 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, _, hA6, _⟩
  rcases hA6 with ⟨hMagis, hRadix, hNonSine, hDisp⟩
  exact ⟨hIP.2.1, hMagis, hRadix, hNonSine, hDisp⟩

/--
@provenance st_id="II-II.q88.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Persona", "Ratio"]
@english_summary "A vow is solemnized by spiritual consecration through the reception of sacred orders and through religious profession of a fixed rule."
-/
theorem thm_II_II_q88_a7 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
    M.votumSolemnizaturPerSacrumOrdinem ∧
    M.votumSolemnizaturPerProfessionemCertaeRegulae ∧
    M.solemnitasVotiRequiritConsecrationemSpiritualem ∧
    ¬ M.votumPrivatumHabetSolemnitatemConsecrationis ∧
    disputatio_q88_a7 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, _, _, hA7, _⟩
  rcases hA7 with ⟨hOrd, hProf, hCons, hNonPriv, hDisp⟩
  exact ⟨hIP.2.2.1, hOrd, hProf, hCons, hNonPriv, hDisp⟩

/--
@provenance st_id="II-II.q88.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Imperium", "Persona"]
@english_summary "Those subject to another's rightful power (paternal, dominative, conjugal, or prelatial) cannot validly vow matters falling under that superior's right without consent (IP-0873)."
-/
theorem thm_II_II_q88_a8 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
    M.subiectiPotestatiAlteriusImpediunturInRebusSubiectis ∧
    ¬ M.subiectusPotestVovereAbsqueConsensuContraIusSuperioris ∧
    M.subiectusPotestVovereExtraPotestatemSuperioris ∧
    M.speciesIurisSubiectionisDomesticae = .iusPaternum ∧
    M.speciesIurisSubiectionisDomesticae ≠ .iusDominativum ∧
    disputatio_q88_a8 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, _, _, _, hA8, _⟩
  rcases hA8 with ⟨hImp, hNonContra, hExtra, hSp, hDisp⟩
  refine ⟨hIP.2.2.1, hImp, hNonContra, hExtra, hSp, ?_, hDisp⟩
  rw [hSp]
  decide

/--
@provenance st_id="II-II.q88.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Ius", "Voluntarium"]
@english_summary "Children before the age of discretion cannot irrevocably bind themselves to enter religion without parental authority, though upon attaining discretion they may validly bind themselves."
-/
theorem thm_II_II_q88_a9 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
    M.pueriAnteDiscretionemNonObliganturPerpetuoSinePatre ∧
    M.pueriPostAetatemDiscretionisPossuntVovereReligionem ∧
    ¬ M.pueriAntePubertatemSolemniterProfessiObliganturIrrevocabiliter ∧
    disputatio_q88_a9 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, _, _, _, _, hA9, _⟩
  rcases hA9 with ⟨hAnte, hPost, hNonIrrev, hDisp⟩
  exact ⟨hIP.2.2.1, hAnte, hPost, hNonIrrev, hDisp⟩

/--
@provenance st_id="II-II.q88.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Possibile", "Ratio"]
@english_summary "Vows admit of dispensation or commutation in the manner of epikeia when contingent singular circumstances render observance harmful, impossible, or an obstacle to a greater good."
-/
theorem thm_II_II_q88_a10 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
    M.votumEstDispensabileVelCommutabile ∧
    M.dispensatioVotiEstEpikeiaCircaParticularia ∧
    ¬ M.nullumVotumUmquamDispensabile ∧
    disputatio_q88_a10 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, _, _, _, _, _, hA10, _⟩
  rcases hA10 with ⟨hDispV, hEpik, hNonNull, hDisp⟩
  exact ⟨hIP.2.2.1, hDispV, hEpik, hNonNull, hDisp⟩

/--
@provenance st_id="II-II.q88.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Ius", "Lex"]
@english_summary "No human authority can dispense from a solemn vow of continence because spiritual consecration permanently dedicates the person to God, though a simple vow admits of dispensation for grave cause (4 OBJ, 2 SC, 4 RES)."
-/
theorem thm_II_II_q88_a11 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
    ¬ M.inSolemniVotoContinentiaePotestDispensari ∧
    M.votumSolemneContinentiaeEstResConsecrataDeo ∧
    M.votumSimplexContinentiaePotestExCausaDispensari ∧
    disputatio_q88_a11 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, _, _, _, _, _, _, hA11, _⟩
  rcases hA11 with ⟨hNonSol, hResCons, hSimp, hDisp⟩
  exact ⟨hIP.2.2.1, hNonSol, hResCons, hSimp, hDisp⟩

/--
@provenance st_id="II-II.q88.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Persona", "Ius"]
@english_summary "The authority of an ecclesiastical prelate acting in the place of God (vice Dei) is required to dispense or commute a vow; no one can dispense himself on private authority."
-/
theorem thm_II_II_q88_a12 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0873_potestas_alterius_et_epikeia_dispensationis ∧
    M.requiriturAuctoritasPraelatiInDispensationeVoti ∧
    ¬ M.homoPotestSeipsumDispensareAVotoPropriaAuctoritate ∧
    M.praelatusAgitViceDeiInDispensatione ∧
    disputatio_q88_a12 M := by
  rcases hB with ⟨hIP, _, hQ88, _⟩
  rcases hQ88 with ⟨_, _, _, _, _, _, _, _, _, _, _, hA12⟩
  rcases hA12 with ⟨hAuth, hNonSelf, hVice, hDisp⟩
  exact ⟨hIP.2.2.1, hAuth, hNonSelf, hVice, hDisp⟩

/--
@provenance st_id="II-II.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Ratio", "Esse"]
@english_summary "To swear (iurare) is to call God to witness, invoking His infallible divine truth to confirm doubtful human assertions or promises (IP-0874)."
-/
theorem thm_II_II_q89_a1 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0874_testimonium_divinum_et_remedium_defectus ∧
    M.iurareEstDeumTestemInvocare ∧
    ¬ M.testimoniumHumanumSemperSufficitSineDeo ∧
    M.divinaVeritasInfallibilisEstFundamentumIuramenti ∧
    disputatio_q89_a1 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨hA1, _⟩
  rcases hA1 with ⟨hInv, hNonHum, hFund, hDisp⟩
  exact ⟨hIP.2.2.2.1, hInv, hNonHum, hFund, hDisp⟩

/--
@provenance st_id="II-II.q89.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SecundumSe", "Iustitia", "Ratio"]
@english_summary "Swearing is lawful in itself (secundum se) because invoking God's infallible truth in a just and necessary cause honors God, though false or irreverent oaths are sinful."
-/
theorem thm_II_II_q89_a2 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0874_testimonium_divinum_et_remedium_defectus ∧
    M.iurareEstLicitumSecundumSe ∧
    ¬ M.omneIuramentumEstPeccatum ∧
    M.iuramentumFalsumVelIrreverensEstPeccatum ∧
    disputatio_q89_a2 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, hA2, _⟩
  rcases hA2 with ⟨hLic, hNonOmne, hFals, hDisp⟩
  exact ⟨hIP.2.2.2.1, hLic, hNonOmne, hFals, hDisp⟩

/--
@provenance st_id="II-II.q89.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Conveniens", "Ratio"]
@english_summary "Truth, judgment, and justice are fittingly (conveniens) assigned as the three essential companions (comites) of a lawful oath (IP-0875)."
-/
theorem thm_II_II_q89_a3 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0875_obligatio_veritatis_et_comites_iuramenti ∧
    M.ordoModalis.conveniens M.tresComitesIuramentiConvenientes ∧
    M.tresComitesIuramentiConvenientes ∧
    M.veritasIudiciumIustitiaNecessariaInIuramento ∧
    ¬ M.iuramentumSineIustitiaEtVeritateEstLicitum ∧
    disputatio_q89_a3 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, hA3, _⟩
  rcases hA3 with ⟨hConv, hCom, hNec, hNonSin, hDisp⟩
  exact ⟨hIP.2.2.2.2, hConv, hCom, hNec, hNonSin, hDisp⟩

/--
@provenance st_id="II-II.q89.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Persona", "Ratio"]
@english_summary "An oath is an act of religion or latria because calling God to witness renders reverence to divine truth and omniscience."
-/
theorem thm_II_II_q89_a4 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0874_testimonium_divinum_et_remedium_defectus ∧
    M.iuramentumEstActusReligionisSiveLatriae ∧
    M.iuramentumExhibetReverentiamDivinaeVeritati ∧
    ¬ M.iuramentumNonPertinetAdReligionem ∧
    disputatio_q89_a4 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, _, hA4, _⟩
  rcases hA4 with ⟨hRel, hRev, hNonRel, hDisp⟩
  exact ⟨hIP.2.2.2.1, hRel, hRev, hNonRel, hDisp⟩

/--
@provenance st_id="II-II.q89.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "Ratio", "SecundumSe"]
@english_summary "Because an oath exists as a medicine for human incredulity (remedium defectus), it is not desirable or to be used frequently per se, lest frequent swearing lead to irreverence and perjury."
-/
theorem thm_II_II_q89_a5 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0874_testimonium_divinum_et_remedium_defectus ∧
    M.iuramentumEstRemediumDefectusIncredulitatis ∧
    ¬ M.iuramentumEstAppetendumEtFrequentandumPerSe ∧
    M.frequentiaIuramentiDucitAdIrreverentiamEtPeriurium ∧
    disputatio_q89_a5 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, _, _, hA5, _⟩
  rcases hA5 with ⟨hRem, hNonApp, hFreq, hDisp⟩
  exact ⟨hIP.2.2.2.1, hRem, hNonApp, hFreq, hDisp⟩

/--
@provenance st_id="II-II.q89.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Swearing by creatures is unlawful simpliciter (as idolatrous if attributing divine authority to creatures) yet lawful secundum quid insofar as divine truth shines forth in them (non-bijective Disputatio with DirectResp OBJ_2)."
-/
theorem thm_II_II_q89_a6 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0874_testimonium_divinum_et_remedium_defectus ∧
    ¬ M.licitumIurarePerCreaturamSimpliciter ∧
    M.licitumIurarePerCreaturamSecundumQuidUtRelucetDeus ∧
    M.iurarePerCreaturamUtDeumEstIdolatria ∧
    (¬ M.qualIuramentumPerCreaturas.simpliciter ratio_IuramentumPerCreaturas ∧
     M.qualIuramentumPerCreaturas.secundumQuid .perAccidens ratio_IuramentumPerCreaturas) ∧
    disputatio_q89_a6 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, _, _, _, hA6, _⟩
  rcases hA6 with ⟨hNonSimp, hSec, hIdol, hQNonS, hQSec, hDisp⟩
  exact ⟨hIP.2.2.2.1, hNonSimp, hSec, hIdol,
         distinguo_simpliciter_secundumQuid M.qualIuramentumPerCreaturas
           ratio_IuramentumPerCreaturas .perAccidens hQNonS hQSec,
         hDisp⟩

/--
@provenance st_id="II-II.q89.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "Possibile", "Iustitia"]
@english_summary "A promissory oath binds per se out of reverence for God invoked as witness when its matter is lawful and possible (Possibile), whereas an oath to do what is unlawful or impossible has no binding force."
-/
theorem thm_II_II_q89_a7 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0875_obligatio_veritatis_et_comites_iuramenti ∧
    M.iuramentumPromissoriumObligatPerSe ∧
    ¬ M.iuramentumDeIllicitoVelImpossibiliObligat ∧
    M.iuramentumLicitaeEtPossibilisReiEstVinculumObligationis ∧
    M.ordoModalis.possibile M.iuramentumLicitaeEtPossibilisReiEstVinculumObligationis ∧
    disputatio_q89_a7 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, _, _, _, _, hA7, _⟩
  rcases hA7 with ⟨hObl, hNonIll, hVinc, hPoss, hDisp⟩
  exact ⟨hIP.2.2.2.2, hObl, hNonIll, hVinc, hPoss, hDisp⟩

/--
@provenance st_id="II-II.q89.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "Ratio", "Iustitia"]
@english_summary "Simpliciter and ex parte rei promissae a vow has a greater obligation than an oath (since a vow is a direct promise to God), though an oath adds gravity ex parte testis invocati, differing in ratio under religion."
-/
theorem thm_II_II_q89_a8 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0875_obligatio_veritatis_et_comites_iuramenti ∧
    M.obligatioVotiMaiorSimpliciterExParteRei ∧
    M.obligatioIuramentiMaiorExParteTestisInvocati ∧
    ¬ M.iuramentumObligatSimpliciterPlusQuamVotum ∧
    M.votumEtIuramentumDifferuntRationeSubReligionis ∧
    M.distVotumEtIuramentum.idemRe ratio_VotumUtPromissioDeo ratio_VotumUtPromissioDeo ∧
    M.distVotumEtIuramentum.differensRatione ratio_VotumUtPromissioDeo ratio_IuramentumUtTestimoniumDivinum ∧
    RatioComparativaObligationis.exPartePromissionisDeo ≠ RatioComparativaObligationis.exParteTestisInvocati ∧
    disputatio_q89_a8 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, _, _, _, _, _, hA8, _⟩
  rcases hA8 with ⟨hVot, hIur, hNonIur, hDiff, hIdem, hDiffR, hDisp⟩
  refine ⟨hIP.2.2.2.2, hVot, hIur, hNonIur, hDiff, hIdem, hDiffR, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q89.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "Possibile"]
@english_summary "Promissory oaths admit of dispensation by rightful authority for a just cause, whereas assertive oaths concerning past or present truth cannot be dispensed."
-/
theorem thm_II_II_q89_a9 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0875_obligatio_veritatis_et_comites_iuramenti ∧
    M.inIuramentoPromissorioPotestDispensariExCausa ∧
    ¬ M.inIuramentoAssertorioDePraeteritoPotestDispensari ∧
    M.dispensatioIuramentiExigitCausamIustam ∧
    disputatio_q89_a9 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, _, _, _, _, _, _, hA9, _⟩
  rcases hA9 with ⟨hProm, hNonAss, hCausa, hDisp⟩
  exact ⟨hIP.2.2.2.2, hProm, hNonAss, hCausa, hDisp⟩

/--
@provenance st_id="II-II.q89.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Lex", "Ius"]
@english_summary "While invoking God is lawful in itself at any time, an oath can be voided or prohibited by a condition of person (defect of discretion or subjection) or time (ecclesiastical discipline)."
-/
theorem thm_II_II_q89_a10 (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0875_obligatio_veritatis_et_comites_iuramenti ∧
    M.iuramentumEvacuaturPerConditionemPersonaeVelTemporis ∧
    M.invocatioDeiInSeLicitaOmniTemporeEtPersonae ∧
    ¬ M.conditioPersonaeVelTemporisNumquamImpeditIuramentum ∧
    disputatio_q89_a10 M := by
  rcases hB with ⟨hIP, _, _, hQ89⟩
  rcases hQ89 with ⟨_, _, _, _, _, _, _, _, _, hA10⟩
  rcases hA10 with ⟨hEvac, hLic, hNonNumq, hDisp⟩
  exact ⟨hIP.2.2.2.2, hEvac, hLic, hNonNumq, hDisp⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (`II-II.q87.a1` & `II-II.q89.a6`) -/

/--
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Determinatio", "Iustitia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q87.a1 certifying 5 OBJ, 1 SC, 4 RES, DirectRespondeo on OBJ_1, and RES_1..RES_4 resolving OBJ_2..OBJ_5."
-/
theorem disputatio_II_II_q87_a1_non_bijective
    (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q87_a1 ∧
    M.numObiectiones id_II_II_q87_a1 = 5 ∧
    M.numResponsiones id_II_II_q87_a1 = 4 ∧
    M.numResponsiones id_II_II_q87_a1 < M.numObiectiones id_II_II_q87_a1 ∧
    M.directeResponsus id_II_II_q87_a1 1 ∧
    M.resolvit id_II_II_q87_a1 1 2 .refutedPremise ∧
    M.resolvit id_II_II_q87_a1 2 3 .refutedPremise ∧
    M.resolvit id_II_II_q87_a1 3 4 .refutedPremise ∧
    M.resolvit id_II_II_q87_a1 4 5 .refutedPremise := by
  have hD := (thm_II_II_q87_a1 M hB).2.2.2.2.2.2.2.2.2
  rcases hD with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2, hR3, hR4⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2, hR3, hR4⟩
  omega

/--
@provenance st_id="II-II.q89.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q89.a6 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_2, RES_1->OBJ_1 DISTINGUISHED_SECUNDUM_QUID, and RES_2->OBJ_3 REFUTED_PREMISE."
-/
theorem disputatio_II_II_q89_a6_non_bijective
    (M : II_II_Q87_Q89_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q89_a6 ∧
    M.numObiectiones id_II_II_q89_a6 = 3 ∧
    M.numResponsiones id_II_II_q89_a6 = 2 ∧
    M.numResponsiones id_II_II_q89_a6 < M.numObiectiones id_II_II_q89_a6 ∧
    M.directeResponsus id_II_II_q89_a6 2 ∧
    M.resolvit id_II_II_q89_a6 1 1 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q89_a6 2 3 .refutedPremise := by
  have hD := (thm_II_II_q89_a6 M hB).2.2.2.2.2
  rcases hD with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical kernel-grounded witness instantiating `II_II_Q87_Q89_DeIustitiaState` over `defaultIP`. -/
def canonicalWitness : II_II_Q87_Q89_DeIustitiaState where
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
  lexEcclesiasticaDecimarum := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun g =>
      g = .fructusTerraeEtAnimalium ∨ g = .lucrumIndustriaeLicitae
  }
  lexVetusIudicialis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun g => g = .iudiciale
  }
  qualPraeceptumDecimae := {
    simpliciter := fun r => r = ratio_DebitumSustentationisMinistrorum
    secundumQuid := fun d r =>
      d = .determinatio ∧ r = ratio_QuotaDecimaeDeterminata
  }
  qualVotumExpediens := {
    simpliciter := fun r => r = ratio_VotumUtPromissioDeo
    secundumQuid := fun c r =>
      c = .perAccidens ∧ r = ratio_VotumIndiscretumSecundumQuid
  }
  qualIuramentumPerCreaturas := {
    simpliciter := fun _ => False
    secundumQuid := fun c r =>
      c = .perAccidens ∧ r = ratio_IuramentumPerCreaturas
  }
  distVotumEtIuramentum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }

  -- Quaestio 87
  sustentatioMinistrorumEstDebitumIustitiae := True
  determinatioDecimaeExInstitutioneEcclesiae := True
  decimaQuotaEstLexNaturalisSimpliciter := False
  derivatioQuotaeDecimae := .determinatio
  tenenturAdDecimasExNecessitatePraecepti := True
  decimaeDebenturDeFructibusTerraeEtIndustriaLicita := True
  decimaeDebenturDeOmnibusSineExceptione := False
  resIniusteAcquisitaeMateriaDecimaePropria := False
  bonaSpiritualiaSubiectaDecimis := False
  iusAccipiendiDecimasCompetitClericis := True
  laiciHabentIusAccipiendiDecimasPerSe := False
  decimaeDebenturPropterMinisteriumSacrum := True
  causaDandiNonEstCausaAccipiendi := True
  clericiExemptiADecimisDeBonisClericalibus := True
  clericiTenenturADecimisDePatrimonioProprio := True
  clericiAbsolutiAbOmniSolutioneDecimarum := False

  -- Quaestio 88
  votumConsistitInSoloPropositoVoluntatis := False
  votumEstPromissioDeoFacta := True
  votumRequiritDeliberationemPropositumEtPromissionem := True
  genusActusVoti := .actusHumanus
  votumSemperDeMelioriBono := True
  votumDeMaloVelIndifferentiValidum := False
  votumDeNecessarioAdditBonitatemReligionis := True
  omneVotumValidumObligat := True
  fractioVotiEstInfidelitasErgaDeum := True
  obligatioVotiEstNecessitasExSuppositione := True
  obligatioVotiEstNecessitasAbsolute := False
  expeditVovereSimpliciter := True
  votumConfirmatVoluntatemInBono := True
  votumIndiscretumPericulosumSecundumQuid := True
  vovereEstSemperIllicitum := False
  votumEstActusReligionisSiveLatriae := True
  votumImperatActusAliarumVirtutum := True
  votumEstActusSoliusIustitiaeCommutativae := False
  facereExVotoMagisMeritoriumQuamSineVoto := True
  votumOffertDeoRadicemEtFructum := True
  facereSineVotoSemperMeliusQuamExVoto := False
  votumSolemnizaturPerSacrumOrdinem := True
  votumSolemnizaturPerProfessionemCertaeRegulae := True
  solemnitasVotiRequiritConsecrationemSpiritualem := True
  votumPrivatumHabetSolemnitatemConsecrationis := False
  subiectiPotestatiAlteriusImpediunturInRebusSubiectis := True
  subiectusPotestVovereAbsqueConsensuContraIusSuperioris := False
  subiectusPotestVovereExtraPotestatemSuperioris := True
  speciesIurisSubiectionisDomesticae := .iusPaternum
  pueriAnteDiscretionemNonObliganturPerpetuoSinePatre := True
  pueriPostAetatemDiscretionisPossuntVovereReligionem := True
  pueriAntePubertatemSolemniterProfessiObliganturIrrevocabiliter := False
  votumEstDispensabileVelCommutabile := True
  dispensatioVotiEstEpikeiaCircaParticularia := True
  nullumVotumUmquamDispensabile := False
  inSolemniVotoContinentiaePotestDispensari := False
  votumSolemneContinentiaeEstResConsecrataDeo := True
  votumSimplexContinentiaePotestExCausaDispensari := True
  requiriturAuctoritasPraelatiInDispensationeVoti := True
  homoPotestSeipsumDispensareAVotoPropriaAuctoritate := False
  praelatusAgitViceDeiInDispensatione := True

  -- Quaestio 89
  iurareEstDeumTestemInvocare := True
  testimoniumHumanumSemperSufficitSineDeo := False
  divinaVeritasInfallibilisEstFundamentumIuramenti := True
  iurareEstLicitumSecundumSe := True
  omneIuramentumEstPeccatum := False
  iuramentumFalsumVelIrreverensEstPeccatum := True
  tresComitesIuramentiConvenientes := True
  veritasIudiciumIustitiaNecessariaInIuramento := True
  iuramentumSineIustitiaEtVeritateEstLicitum := False
  iuramentumEstActusReligionisSiveLatriae := True
  iuramentumExhibetReverentiamDivinaeVeritati := True
  iuramentumNonPertinetAdReligionem := False
  iuramentumEstRemediumDefectusIncredulitatis := True
  iuramentumEstAppetendumEtFrequentandumPerSe := False
  frequentiaIuramentiDucitAdIrreverentiamEtPeriurium := True
  licitumIurarePerCreaturamSimpliciter := False
  licitumIurarePerCreaturamSecundumQuidUtRelucetDeus := True
  iurarePerCreaturamUtDeumEstIdolatria := True
  iuramentumPromissoriumObligatPerSe := True
  iuramentumDeIllicitoVelImpossibiliObligat := False
  iuramentumLicitaeEtPossibilisReiEstVinculumObligationis := True
  obligatioVotiMaiorSimpliciterExParteRei := True
  obligatioIuramentiMaiorExParteTestisInvocati := True
  iuramentumObligatSimpliciterPlusQuamVotum := False
  votumEtIuramentumDifferuntRationeSubReligionis := True
  inIuramentoPromissorioPotestDispensariExCausa := True
  inIuramentoAssertorioDePraeteritoPotestDispensari := False
  dispensatioIuramentiExigitCausamIustam := True
  iuramentumEvacuaturPerConditionemPersonaeVelTemporis := True
  invocatioDeiInSeLicitaOmniTemporeEtPersonae := True
  conditioPersonaeVelTemporisNumquamImpeditIuramentum := False

  -- Disputatio topology
  numObiectiones := fun aid =>
    if aid = id_II_II_q87_a1 then 5
    else if aid = id_II_II_q87_a2 ∨ aid = id_II_II_q87_a4 ∨
            aid = id_II_II_q88_a8 ∨ aid = id_II_II_q88_a11 ∨
            aid = id_II_II_q89_a7 ∨ aid = id_II_II_q89_a10 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q88_a11 then 2 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q87_a1 then 4
    else if aid = id_II_II_q89_a6 then 2
    else if aid = id_II_II_q87_a2 ∨ aid = id_II_II_q87_a4 ∨
            aid = id_II_II_q88_a8 ∨ aid = id_II_II_q88_a11 ∨
            aid = id_II_II_q89_a7 ∨ aid = id_II_II_q89_a10 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q87_a1 ∧
      ((res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q87_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q87_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q87_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q88_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a4 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q88_a5 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a6 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a7 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a8 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a9 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a10 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a11 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q88_a12 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q89_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a5 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a6 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q89_a7 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a8 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a9 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a10 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise)
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q87_a1 ∧ obj = 1) ∨
    (aid = id_II_II_q89_a6 ∧ obj = 2)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q87_a1 ∨ aid = id_II_II_q89_a6

/--
@provenance st_id="II-II.q89.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "Determinatio", "Voluntarium"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable over canonicalWitness without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q87_Q89_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0871_holds, defaultIP_0872_holds, defaultIP_0873_holds,
           defaultIP_0874_holds, defaultIP_0875_holds⟩, ?_, ?_, ?_⟩
  · simp [canonicalWitness, q87Bundle,
          clause_q87_a1, clause_q87_a2, clause_q87_a3, clause_q87_a4,
          disputatio_q87_a1, disputatio_q87_a2, disputatio_q87_a3, disputatio_q87_a4,
          estLexVera, ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a3, id_II_II_q87_a4,
          id_II_II_q88_a8, id_II_II_q88_a11, id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a10,
          ratio_DebitumSustentationisMinistrorum, ratio_QuotaDecimaeDeterminata] <;> decide
  · simp [canonicalWitness, q88Bundle,
          clause_q88_a1, clause_q88_a2, clause_q88_a3, clause_q88_a4,
          clause_q88_a5, clause_q88_a6, clause_q88_a7, clause_q88_a8,
          clause_q88_a9, clause_q88_a10, clause_q88_a11, clause_q88_a12,
          disputatio_q88_a1, disputatio_q88_a2, disputatio_q88_a3, disputatio_q88_a4,
          disputatio_q88_a5, disputatio_q88_a6, disputatio_q88_a7, disputatio_q88_a8,
          disputatio_q88_a9, disputatio_q88_a10, disputatio_q88_a11, disputatio_q88_a12,
          ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a4,
          id_II_II_q88_a1, id_II_II_q88_a2, id_II_II_q88_a3, id_II_II_q88_a4,
          id_II_II_q88_a5, id_II_II_q88_a6, id_II_II_q88_a7, id_II_II_q88_a8,
          id_II_II_q88_a9, id_II_II_q88_a10, id_II_II_q88_a11, id_II_II_q88_a12,
          id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a10,
          ratio_VotumUtPromissioDeo, ratio_VotumIndiscretumSecundumQuid] <;> decide
  · simp [canonicalWitness, q89Bundle,
          clause_q89_a1, clause_q89_a2, clause_q89_a3, clause_q89_a4,
          clause_q89_a5, clause_q89_a6, clause_q89_a7, clause_q89_a8,
          clause_q89_a9, clause_q89_a10,
          disputatio_q89_a1, disputatio_q89_a2, disputatio_q89_a3, disputatio_q89_a4,
          disputatio_q89_a5, disputatio_q89_a6, disputatio_q89_a7, disputatio_q89_a8,
          disputatio_q89_a9, disputatio_q89_a10,
          ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a4,
          id_II_II_q88_a8, id_II_II_q88_a11,
          id_II_II_q89_a1, id_II_II_q89_a2, id_II_II_q89_a3, id_II_II_q89_a4,
          id_II_II_q89_a5, id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a8,
          id_II_II_q89_a9, id_II_II_q89_a10,
          ratio_IuramentumPerCreaturas, ratio_VotumUtPromissioDeo,
          ratio_IuramentumUtTestimoniumDivinum] <;> decide

/--
@provenance st_id="II-II.q88.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Determinatio", "Voluntarium", "Simpliciter"]
@english_summary "Non-vacuity proof demonstrating representative mutant states (collapsing tithe quota into natural law simpliciter, reducing vows to bare interior purpose, permitting dispensation from a solemn vow of continence, or swearing by creatures simpliciter) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q87_Q89_DeIustitiaState, M.decimaQuotaEstLexNaturalisSimpliciter ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q87_Q89_DeIustitiaState, M.votumConsistitInSoloPropositoVoluntatis ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q87_Q89_DeIustitiaState, M.inSolemniVotoContinentiaePotestDispensari ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q87_Q89_DeIustitiaState, M.licitumIurarePerCreaturamSimpliciter ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with decimaQuotaEstLexNaturalisSimpliciter := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with votumConsistitInSoloPropositoVoluntatis := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with inSolemniVotoContinentiaePotestDispensari := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with licitumIurarePerCreaturamSimpliciter := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q87_a1 _ hB).2.2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q88_a1 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q88_a11 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q89_a6 _ hB).2.1 trivial

/--
@provenance st_id="II-II.q87.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ratio", "Possibile"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0871) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q87_Q89_DeIustitiaState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q87_Q89_DeIustitia.ip_phys_0871_incidental_natural_creature_framing
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0871_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia
