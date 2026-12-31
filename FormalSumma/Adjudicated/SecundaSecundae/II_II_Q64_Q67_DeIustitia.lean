import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia

/-!
@provenance st_id="II-II.q64.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusPurus", "GenusActus", "ActusHumanus", "SpeciesIuris", "IusNaturale", "IusGentium", "IusPositivum", "IusPaternum", "IusDominativum", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PeccatumMortale", "Persona", "Voluntarium"]
@english_summary "Adjudicated formalization for ST II-II qq. 64-67 (De vitiis oppositis iustitiae commutativae in personis, rebus, et iudicio, 25 articles), integrating explicit ImplicitPremises (IP-0641..IP-0645) and Kernel interfaces without PhysicalCosmology leakage, and certifying both bijective and non-bijective (II-II.q64.a7) Disputatio topologies."
-/
namespace FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Subject status with respect to authority to inflict capital or corporal punishment (`II-II.q64.a3-a4`, `q. 65.a1-a2`). -/
inductive AuctoritasOccidendi where
  | auctoritasPublicaPrincipum
  | personaPrivata
  | clericusMinisterAltaris
  deriving DecidableEq, Repr

/-- Moral status of a person considered in relation to the common good (`II-II.q64.a2`, `q. 64.a6`). -/
inductive StatusMoralisHominis where
  | innocensEtIustus
  | peccatorPericulosusCommunitati
  deriving DecidableEq, Repr

/-- Species and causal qualification of homicidal or defensive acts (`II-II.q64.a7-a8`). -/
inductive ModusOccisionis where
  | defensioModerataPraeterIntentionem
  | defensioImmoderata
  | occisioIntentaInDefensionePrivata
  | occisioIntentaPublicaProBonoCommuni
  | casualisInReLicitaCumDiligentia
  | casualisInReIllicitaVelSineDiligentia
  deriving DecidableEq, Repr

/-- Ordered triad of corporeal harms (`II-II.q65.a1-a3`): substantial integrity, sensory ease, bodily movement. -/
inductive LaesioCorporalis where
  | occisio
  | mutilatioMembri
  | verberatio
  | incarceratioDetentio
  deriving DecidableEq, Repr

/-- Twofold relation of man to exterior things (`II-II.q66.a2`): stewardship vs. common use. -/
inductive ModusPossessionisRerum where
  | potestasProcurandiEtDispensandi
  | ususCommunisInNecessitate
  deriving DecidableEq, Repr

/-- Twofold mode of involuntariness separating theft from robbery (`II-II.q66.a4`, `q. 66.a9`). -/
inductive ModusInvoluntarii where
  | perIgnorantiamOcculte
  | perViolentiamManifeste
  deriving DecidableEq, Repr

/-- Judicial rank distinguishing supreme sovereign authority from subordinate delegated judges (`II-II.q67.a1`, `q. 67.a4`). -/
inductive GradusIudicis where
  | iudexSupremusPrinceps
  | iudexInferiorDelegatus
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q64_a1 : ArticulusId := ⟨"II-II.q64.a1"⟩
def id_II_II_q64_a2 : ArticulusId := ⟨"II-II.q64.a2"⟩
def id_II_II_q64_a3 : ArticulusId := ⟨"II-II.q64.a3"⟩
def id_II_II_q64_a4 : ArticulusId := ⟨"II-II.q64.a4"⟩
def id_II_II_q64_a5 : ArticulusId := ⟨"II-II.q64.a5"⟩
def id_II_II_q64_a6 : ArticulusId := ⟨"II-II.q64.a6"⟩
def id_II_II_q64_a7 : ArticulusId := ⟨"II-II.q64.a7"⟩
def id_II_II_q64_a8 : ArticulusId := ⟨"II-II.q64.a8"⟩
def id_II_II_q65_a1 : ArticulusId := ⟨"II-II.q65.a1"⟩
def id_II_II_q65_a2 : ArticulusId := ⟨"II-II.q65.a2"⟩
def id_II_II_q65_a3 : ArticulusId := ⟨"II-II.q65.a3"⟩
def id_II_II_q65_a4 : ArticulusId := ⟨"II-II.q65.a4"⟩
def id_II_II_q66_a1 : ArticulusId := ⟨"II-II.q66.a1"⟩
def id_II_II_q66_a2 : ArticulusId := ⟨"II-II.q66.a2"⟩
def id_II_II_q66_a3 : ArticulusId := ⟨"II-II.q66.a3"⟩
def id_II_II_q66_a4 : ArticulusId := ⟨"II-II.q66.a4"⟩
def id_II_II_q66_a5 : ArticulusId := ⟨"II-II.q66.a5"⟩
def id_II_II_q66_a6 : ArticulusId := ⟨"II-II.q66.a6"⟩
def id_II_II_q66_a7 : ArticulusId := ⟨"II-II.q66.a7"⟩
def id_II_II_q66_a8 : ArticulusId := ⟨"II-II.q66.a8"⟩
def id_II_II_q66_a9 : ArticulusId := ⟨"II-II.q66.a9"⟩
def id_II_II_q67_a1 : ArticulusId := ⟨"II-II.q67.a1"⟩
def id_II_II_q67_a2 : ArticulusId := ⟨"II-II.q67.a2"⟩
def id_II_II_q67_a3 : ArticulusId := ⟨"II-II.q67.a3"⟩
def id_II_II_q67_a4 : ArticulusId := ⟨"II-II.q67.a4"⟩

def ratio_OccisioSecundumSe               : Ratio := ⟨"secundum se"⟩
def ratio_OccisioPerComparationemAdBonum  : Ratio := ⟨"per comparationem ad bonum commune"⟩
def ratio_CasualeSimpliciter              : Ratio := ⟨"casuale simpliciter"⟩
def ratio_VoluntariumPerAccidens          : Ratio := ⟨"voluntarium per accidens"⟩
def ratio_IudexSubiectum                  : Ratio := ⟨"iudex"⟩
def ratio_PersonaPublica                  : Ratio := ⟨"persona publica"⟩
def ratio_PersonaPrivata                  : Ratio := ⟨"persona privata"⟩

/-! ### Canonical Domain State (`II_II_Q64_Q67_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusHumanus", "SpeciesIuris", "PerSe", "PerAccidens", "PeccatumMortale", "Persona"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 64-67 unifying explicit ImplicitPremises (IP-0641..IP-0645), Kernel interfaces, doctrinal propositions for all 25 articles, and the Disputatio resolution graph including non-bijective II-II.q64.a7. Individual Prop fields can be flipped for counterfeit-satisfiable mutant verification."
-/
structure II_II_Q64_Q67_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0641..IP-0645; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q64_Q67_DeIustitia

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  lexCivilis                : Lex AuctoritasOccidendi
  qualOccisioHominis        : QualifiedPred StatusMoralisHominis Ratio
  qualCasualeVoluntarium    : QualifiedPred ModusOccisionis Ratio
  distPersonaIudicis        : DistinctioReEtRatione Ratio

  -- Quaestio 64, aa. 1-4: Plantae/bruta, peccatores, auctoritas publica, clerici
  imperfectaPropterPerfectiora               : Prop
  gradusHominisEstRationalis                 : GradusEntis
  gradusBrutorumEstCorporeus                 : GradusEntis
  licitumOcciderePlantasEtBrutaProUsu        : Prop
  occidereBrutaEstPeccatum                   : Prop
  parsOrdinaturAdTotum                       : Prop
  personaEstParsCommunitatis                 : Prop
  licitumOcciderePeccatoremPropterBonumCommune : Prop
  soliAuctoritatiPublicaeLicetOccidere       : Prop
  licetPrivataePersonaeOccidereMalefactorem  : Prop
  clericiMinistriAltarisRepraesentantChristum : Prop
  ministeriumNovaeLegisSinePoenaMortis       : Prop
  licetClericoOccidere                       : Prop

  -- Quaestio 64, aa. 5-8: Suicidium, innocentes, defensio moderata, homicidium casuale
  licetOccidereSeipsum                       : Prop
  occisioSuiSemperPeccatumMortale            : Prop
  contraInclinationemNaturalemEtCaritatem    : Prop
  iniuriaCommunitatiPerSuicidium             : Prop
  usurpatioDominiiDeiSuperVitam              : Prop
  licetOccidereHominemSecundumSe             : Prop
  vitaIustorumConservatBonumCommune          : Prop
  licetOccidereInnocentem                    : Prop
  speciesActusExIntentionePerSe              : Prop
  genusActusDefensionis                      : GenusActus
  causalitasEffectusPraeterIntentionem       : CausalitasModus
  licitaDefensioModerata                     : Prop
  licitaDefensioImmoderata                   : Prop
  licetIntendereOccisionemInDefensionePrivata : Prop
  licetPublicoMinistroIntendereProBonoCommuni : Prop
  ministerPublicusPeccatSiExPrivatoOdio      : Prop
  casusEstCausaPraeterIntentionem            : Prop
  causaPerAccidensRemovensProhibens         : CausalitasModus
  omneHomicidiumCasualeEstPeccatum           : Prop
  homicidiumCasualeInReLicitaCumDiligentiaNonReatus : Prop
  homicidiumCasualeInReIllicitaVelNegligensReatus   : Prop

  -- Quaestio 65, aa. 1-4: Mutilatio, verberatio, incarceratio, persona coniuncta
  membrumEstParsTotiusCorporis               : Prop
  licetMutilarePrivatoConsensuSanum          : Prop
  licetMutilarePerPublicamPotestatemInPoenam : Prop
  licetPraescindereMembrumPutridumProSalute  : Prop
  verberatioNonTollitIntegritatem            : Prop
  punitioExigitSubiectionemPotestati         : Prop
  speciesIurisPatris                         : SpeciesIuris
  speciesIurisDomini                         : SpeciesIuris
  licetPatriEtDominoVerberareCausaCorrectionis : Prop
  licetVerberareSinePotestate                : Prop
  impedimentumMotusPerIncarcerationem        : Prop
  incarceratioLicitaSolumSecundumOrdinemIustitiae : Prop
  licetIncarcerareExtraOrdinemIustitiae     : Prop
  iniuriaInPluresRedundansGraviusPeccatum    : Prop
  iniuriaInPersonamConiunctamAggravaturCeterisParibus : Prop
  circumstantiaDignitatisVelMagnitudinisPraeponderat  : Prop

  -- Quaestio 66, aa. 1-9: Possessio, proprietas, furtum, rapina, extrema necessitas
  dominiumHabeturInNaturamRerumExteriorum    : Prop
  dominiumNaturaleInUsumRerumExteriorum      : Prop
  possessioRerumExteriorumEstNaturalisHomini : Prop
  licitaEtNecessariaProprietasQuoadProcurandum : Prop
  ususRerumDebetEsseCommunisInNecessitate    : Prop
  ususRerumDebetEssePropriusSineCommunicatione : Prop
  triaConcurruntAdRationemFurti              : Prop
  furtumCircaRemPossessamNonPersonam         : Prop
  furtumEstOccultaAcceptioReiAlienae         : Prop
  acceptioInvoluntariaContraIustitiam        : Prop
  involuntariumFurti                         : ModusInvoluntarii
  involuntariumRapinae                       : ModusInvoluntarii
  furtumEtRapinaDifferuntSpecie              : Prop
  furtumEtRapinaIdemSpecie                   : Prop
  omneFurtumEstPeccatum                      : Prop
  furtumPotestEsseSinePeccato                : Prop
  oppositioAdIustitiamEtFrausInFurto         : Prop
  peccatumMortaleOpponiturCaritati           : Prop
  furtumDestrueretSocietatemHumanam          : Prop
  furtumEstPeccatumMortale                   : Prop
  speciesIurisProprietatis                   : SpeciesIuris
  speciesIurisSubsidii                       : SpeciesIuris
  iusHumanumNonDerogatIuriNaturali           : Prop
  licitumAccipereInExtremaNecessitate        : Prop
  necessitasExtremaHabetRationemFurti        : Prop
  rapinaImportatViolentiamContraIustitiam    : Prop
  privataCoactioViolentaEstRapinaIllicita    : Prop
  coactioSecundumIustitiamNonEstRapina       : Prop
  violentaAblatioPerPublicamContraIustitiamEstRapina : Prop
  rapinaGraviusPeccatumQuamFurtum            : Prop
  furtumGraviusQuamRapina                    : Prop
  violentiaDirectiusOpponiturVoluntatiQuamIgnorantia : Prop
  rapinaInfertIgnominiamPersonaePraeterDamnum : Prop

  -- Quaestio 67, aa. 1-4: Iudicium, iurisdictio, allegata et probata, accusatio, relaxatio poenae
  sententiaIudicisUtLexParticularisCoactiva  : Prop
  iudiciumExigitSubiectionemOrdinariamVelDelegatam : Prop
  iudexPotestIudicareNonSubditum             : Prop
  iudexIudicatUtPersonaPublica               : Prop
  iudicandumSecundumAllegataEtProbata        : Prop
  iudexSequaturScientiamPrivatamContraProbatam : Prop
  scientiaPrivataAdhibendaAdDiscutiendasProbationes : Prop
  iudexEstInterpresIustitiae                 : Prop
  iustitiaAdAlterumExigitDuasPartes          : Prop
  condemnatioCriminalisExigitAccusatorem     : Prop
  iudexPotestCondemnareNonAccusatum          : Prop
  impedimentumExParteAccusatorisEtReipublicae : Prop
  iudexInferiorPotestRelaxarePoenam          : Prop
  princepsSupremusPotestRelaxareCumConsensuEtSineDamno : Prop
  gradusSupremiIudicis                       : GradusIudicis

  -- Disputatio resolution topology (1 non-bijective article: II-II.q64.a7)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (All 25 Articles; Non-Bijective `II-II.q64.a7`) -/

/-- Disputatio predicate for `II-II.q64.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q64_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q64_a1 ∧
  M.numObiectiones id_II_II_q64_a1 = 3 ∧
  M.numSedContra id_II_II_q64_a1 = 1 ∧
  M.numResponsiones id_II_II_q64_a1 = 3 ∧
  M.resolvit id_II_II_q64_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q64_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q64.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q64_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q64_a2 ∧
  M.numObiectiones id_II_II_q64_a2 = 3 ∧
  M.numSedContra id_II_II_q64_a2 = 1 ∧
  M.numResponsiones id_II_II_q64_a2 = 3 ∧
  M.resolvit id_II_II_q64_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q64_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q64.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q64_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q64_a3 ∧
  M.numObiectiones id_II_II_q64_a3 = 3 ∧
  M.numSedContra id_II_II_q64_a3 = 1 ∧
  M.numResponsiones id_II_II_q64_a3 = 3 ∧
  M.resolvit id_II_II_q64_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q64_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q64.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q64_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q64_a4 ∧
  M.numObiectiones id_II_II_q64_a4 = 3 ∧
  M.numSedContra id_II_II_q64_a4 = 1 ∧
  M.numResponsiones id_II_II_q64_a4 = 3 ∧
  M.resolvit id_II_II_q64_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q64_a4 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q64.a5` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q64_a5 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q64_a5 ∧
  M.numObiectiones id_II_II_q64_a5 = 5 ∧
  M.numSedContra id_II_II_q64_a5 = 1 ∧
  M.numResponsiones id_II_II_q64_a5 = 5 ∧
  M.resolvit id_II_II_q64_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q64_a5 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q64_a5 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q64_a5 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q64.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q64_a6 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q64_a6 ∧
  M.numObiectiones id_II_II_q64_a6 = 3 ∧
  M.numSedContra id_II_II_q64_a6 = 1 ∧
  M.numResponsiones id_II_II_q64_a6 = 3 ∧
  M.resolvit id_II_II_q64_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a6 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q64_a6 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q64.a7` (5 OBJ, 1 SC, 4 RES; DirectResp `OBJ_2`). -/
def disputatio_q64_a7 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q64_a7 ∧
  M.numObiectiones id_II_II_q64_a7 = 5 ∧
  M.numSedContra id_II_II_q64_a7 = 1 ∧
  M.numResponsiones id_II_II_q64_a7 = 4 ∧
  M.directeResponsus id_II_II_q64_a7 2 ∧
  M.resolvit id_II_II_q64_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a7 2 3 .refutedPremise ∧
  M.resolvit id_II_II_q64_a7 3 4 .refutedPremise ∧
  M.resolvit id_II_II_q64_a7 4 5 .refutedPremise

/-- Disputatio predicate for `II-II.q64.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q64_a8 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q64_a8 ∧
  M.numObiectiones id_II_II_q64_a8 = 3 ∧
  M.numSedContra id_II_II_q64_a8 = 1 ∧
  M.numResponsiones id_II_II_q64_a8 = 3 ∧
  M.resolvit id_II_II_q64_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q64_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q64_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q65.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q65_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q65_a1 ∧
  M.numObiectiones id_II_II_q65_a1 = 3 ∧
  M.numSedContra id_II_II_q65_a1 = 1 ∧
  M.numResponsiones id_II_II_q65_a1 = 3 ∧
  M.resolvit id_II_II_q65_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q65_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q65_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q65.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q65_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q65_a2 ∧
  M.numObiectiones id_II_II_q65_a2 = 3 ∧
  M.numSedContra id_II_II_q65_a2 = 1 ∧
  M.numResponsiones id_II_II_q65_a2 = 3 ∧
  M.resolvit id_II_II_q65_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q65_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q65_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q65.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q65_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q65_a3 ∧
  M.numObiectiones id_II_II_q65_a3 = 3 ∧
  M.numSedContra id_II_II_q65_a3 = 1 ∧
  M.numResponsiones id_II_II_q65_a3 = 3 ∧
  M.resolvit id_II_II_q65_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q65_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q65_a3 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q65.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q65_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q65_a4 ∧
  M.numObiectiones id_II_II_q65_a4 = 3 ∧
  M.numSedContra id_II_II_q65_a4 = 1 ∧
  M.numResponsiones id_II_II_q65_a4 = 3 ∧
  M.resolvit id_II_II_q65_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q65_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q65_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a1 ∧
  M.numObiectiones id_II_II_q66_a1 = 3 ∧
  M.numSedContra id_II_II_q66_a1 = 1 ∧
  M.numResponsiones id_II_II_q66_a1 = 3 ∧
  M.resolvit id_II_II_q66_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q66_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a2 ∧
  M.numObiectiones id_II_II_q66_a2 = 3 ∧
  M.numSedContra id_II_II_q66_a2 = 1 ∧
  M.numResponsiones id_II_II_q66_a2 = 3 ∧
  M.resolvit id_II_II_q66_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q66_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a3 ∧
  M.numObiectiones id_II_II_q66_a3 = 3 ∧
  M.numSedContra id_II_II_q66_a3 = 1 ∧
  M.numResponsiones id_II_II_q66_a3 = 3 ∧
  M.resolvit id_II_II_q66_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q66_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a3 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q66.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a4 ∧
  M.numObiectiones id_II_II_q66_a4 = 3 ∧
  M.numSedContra id_II_II_q66_a4 = 1 ∧
  M.numResponsiones id_II_II_q66_a4 = 3 ∧
  M.resolvit id_II_II_q66_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q66_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a5 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a5 ∧
  M.numObiectiones id_II_II_q66_a5 = 3 ∧
  M.numSedContra id_II_II_q66_a5 = 1 ∧
  M.numResponsiones id_II_II_q66_a5 = 3 ∧
  M.resolvit id_II_II_q66_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q66_a5 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q66_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a6 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a6 ∧
  M.numObiectiones id_II_II_q66_a6 = 3 ∧
  M.numSedContra id_II_II_q66_a6 = 1 ∧
  M.numResponsiones id_II_II_q66_a6 = 3 ∧
  M.resolvit id_II_II_q66_a6 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q66_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a6 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a7` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a7 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a7 ∧
  M.numObiectiones id_II_II_q66_a7 = 3 ∧
  M.numSedContra id_II_II_q66_a7 = 1 ∧
  M.numResponsiones id_II_II_q66_a7 = 3 ∧
  M.resolvit id_II_II_q66_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q66_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a7 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a8 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a8 ∧
  M.numObiectiones id_II_II_q66_a8 = 3 ∧
  M.numSedContra id_II_II_q66_a8 = 1 ∧
  M.numResponsiones id_II_II_q66_a8 = 3 ∧
  M.resolvit id_II_II_q66_a8 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q66_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q66.a9` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q66_a9 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q66_a9 ∧
  M.numObiectiones id_II_II_q66_a9 = 3 ∧
  M.numSedContra id_II_II_q66_a9 = 1 ∧
  M.numResponsiones id_II_II_q66_a9 = 3 ∧
  M.resolvit id_II_II_q66_a9 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q66_a9 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q66_a9 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q67.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q67_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q67_a1 ∧
  M.numObiectiones id_II_II_q67_a1 = 3 ∧
  M.numSedContra id_II_II_q67_a1 = 1 ∧
  M.numResponsiones id_II_II_q67_a1 = 3 ∧
  M.resolvit id_II_II_q67_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q67_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q67_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q67.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q67_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q67_a2 ∧
  M.numObiectiones id_II_II_q67_a2 = 4 ∧
  M.numSedContra id_II_II_q67_a2 = 1 ∧
  M.numResponsiones id_II_II_q67_a2 = 4 ∧
  M.resolvit id_II_II_q67_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q67_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q67_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q67_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q67.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q67_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q67_a3 ∧
  M.numObiectiones id_II_II_q67_a3 = 3 ∧
  M.numSedContra id_II_II_q67_a3 = 1 ∧
  M.numResponsiones id_II_II_q67_a3 = 3 ∧
  M.resolvit id_II_II_q67_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q67_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q67_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q67.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q67_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q67_a4 ∧
  M.numObiectiones id_II_II_q67_a4 = 3 ∧
  M.numSedContra id_II_II_q67_a4 = 1 ∧
  M.numResponsiones id_II_II_q67_a4 = 3 ∧
  M.resolvit id_II_II_q67_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q67_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q67_a4 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-0641..IP-0645`). -/
def implicitPremisesBundle (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.ip.ip_0641_teleologia_graduum_entis_et_dominii ∧
  M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
  M.ip.ip_0643_intentio_per_se_et_imputatio_casualis ∧
  M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
  M.ip.ip_0645_ordo_iudiciarius_et_persona_publica

/-- `II-II.q64.a1` clause: killing plants and brute animals for human use follows the teleological order of `GradusEntis`. -/
def clause_q64_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.imperfectaPropterPerfectiora ∧
  M.gradusHominisEstRationalis = .substantiaCompositaRationalis ∧
  M.gradusBrutorumEstCorporeus = .substantiaCorporeaBruta ∧
  M.licitumOcciderePlantasEtBrutaProUsu ∧
  ¬ M.occidereBrutaEstPeccatum ∧
  disputatio_q64_a1 M

/-- `II-II.q64.a2` clause: killing dangerous sinners is lawful for safeguarding the `BonumCommune`. -/
def clause_q64_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.parsOrdinaturAdTotum ∧
  M.personaEstParsCommunitatis ∧
  M.licitumOcciderePeccatoremPropterBonumCommune ∧
  disputatio_q64_a2 M

/-- `II-II.q64.a3` clause: only public authority entrusted with the `BonumCommune`, never private persons, may execute malefactors. -/
def clause_q64_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  estLexVera M.lexCivilis ∧
  M.lexCivilis.praecipit .auctoritasPublicaPrincipum ∧
  ¬ M.lexCivilis.praecipit .personaPrivata ∧
  M.soliAuctoritatiPublicaeLicetOccidere ∧
  ¬ M.licetPrivataePersonaeOccidereMalefactorem ∧
  disputatio_q64_a3 M

/-- `II-II.q64.a4` clause: clerics consecrated to Christ's Passion and the New Law may not kill evildoers. -/
def clause_q64_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.clericiMinistriAltarisRepraesentantChristum ∧
  M.ministeriumNovaeLegisSinePoenaMortis ∧
  ¬ M.licetClericoOccidere ∧
  ¬ M.lexCivilis.praecipit .clericusMinisterAltaris ∧
  disputatio_q64_a4 M

/-- `II-II.q64.a5` clause: suicide is altogether unlawful and always a mortal sin against nature/charity, community, and God. -/
def clause_q64_a5 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.licetOccidereSeipsum ∧
  M.occisioSuiSemperPeccatumMortale ∧
  M.contraInclinationemNaturalemEtCaritatem ∧
  M.iniuriaCommunitatiPerSuicidium ∧
  M.usurpatioDominiiDeiSuperVitam ∧
  disputatio_q64_a5 M

/-- `II-II.q64.a6` clause: it is never lawful to kill the innocent, who preserve the `BonumCommune`. -/
def clause_q64_a6 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.licetOccidereHominemSecundumSe ∧
  M.vitaIustorumConservatBonumCommune ∧
  ¬ M.licetOccidereInnocentem ∧
  ¬ M.qualOccisioHominis.simpliciter .innocensEtIustus ∧
  ¬ M.qualOccisioHominis.simpliciter .peccatorPericulosusCommunitati ∧
  M.qualOccisioHominis.secundumQuid ratio_OccisioPerComparationemAdBonum .peccatorPericulosusCommunitati ∧
  disputatio_q64_a6 M

/-- `II-II.q64.a7` clause: moderate self-defense is lawful when killing is *praeter intentionem*; private intent to kill or excess is unlawful, and even a public minister intending lethal force for the common good sins if moved by private animosity. -/
def clause_q64_a7 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.speciesActusExIntentionePerSe ∧
  M.genusActusDefensionis = .actusHumanus ∧
  M.causalitasEffectusPraeterIntentionem = .perAccidens ∧
  M.licitaDefensioModerata ∧
  ¬ M.licitaDefensioImmoderata ∧
  ¬ M.licetIntendereOccisionemInDefensionePrivata ∧
  M.licetPublicoMinistroIntendereProBonoCommuni ∧
  M.ministerPublicusPeccatSiExPrivatoOdio ∧
  disputatio_q64_a7 M

/-- `II-II.q64.a8` clause: accidental killing as such is not a sin, unless linked to an unlawful act or lack of due diligence. -/
def clause_q64_a8 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.casusEstCausaPraeterIntentionem ∧
  M.causaPerAccidensRemovensProhibens = .perAccidens ∧
  ¬ M.omneHomicidiumCasualeEstPeccatum ∧
  M.homicidiumCasualeInReLicitaCumDiligentiaNonReatus ∧
  M.homicidiumCasualeInReIllicitaVelNegligensReatus ∧
  ¬ M.qualCasualeVoluntarium.simpliciter .casualisInReLicitaCumDiligentia ∧
  M.qualCasualeVoluntarium.secundumQuid ratio_VoluntariumPerAccidens .casualisInReIllicitaVelSineDiligentia ∧
  disputatio_q64_a8 M

/-- `II-II.q65.a1` clause: maiming is unlawful privately even with consent, lawful only by public penalty or consent for a decayed member. -/
def clause_q65_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.membrumEstParsTotiusCorporis ∧
  ¬ M.licetMutilarePrivatoConsensuSanum ∧
  M.licetMutilarePerPublicamPotestatemInPoenam ∧
  M.licetPraescindereMembrumPutridumProSalute ∧
  disputatio_q65_a1 M

/-- `II-II.q65.a2` clause: parents and masters may strike children or slaves for corrective discipline under domestic authority. -/
def clause_q65_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.verberatioNonTollitIntegritatem ∧
  M.punitioExigitSubiectionemPotestati ∧
  M.speciesIurisPatris = .iusPaternum ∧
  M.speciesIurisDomini = .iusDominativum ∧
  M.licetPatriEtDominoVerberareCausaCorrectionis ∧
  ¬ M.licetVerberareSinePotestate ∧
  disputatio_q65_a2 M

/-- `II-II.q65.a3` clause: imprisonment impedes bodily movement and is lawful solely according to justice for punishment or precaution. -/
def clause_q65_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.impedimentumMotusPerIncarcerationem ∧
  M.incarceratioLicitaSolumSecundumOrdinemIustitiae ∧
  ¬ M.licetIncarcerareExtraOrdinemIustitiae ∧
  disputatio_q65_a3 M

/-- `II-II.q65.a4` clause: injury against one connected with another aggravates the sin *ceteris paribus*, though dignity or harm may outweigh. -/
def clause_q65_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.iniuriaInPluresRedundansGraviusPeccatum ∧
  M.iniuriaInPersonamConiunctamAggravaturCeterisParibus ∧
  M.circumstantiaDignitatisVelMagnitudinisPraeponderat ∧
  disputatio_q65_a4 M

/-- `II-II.q66.a1` clause: man has natural dominion over the use (not the intrinsic nature) of external things. -/
def clause_q66_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.dominiumHabeturInNaturamRerumExteriorum ∧
  M.dominiumNaturaleInUsumRerumExteriorum ∧
  M.possessioRerumExteriorumEstNaturalisHomini ∧
  disputatio_q66_a1 M

/-- `II-II.q66.a2` clause: private property is lawful and necessary as to procurement/stewardship, while use must remain common for need. -/
def clause_q66_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.licitaEtNecessariaProprietasQuoadProcurandum ∧
  M.ususRerumDebetEsseCommunisInNecessitate ∧
  ¬ M.ususRerumDebetEssePropriusSineCommunicatione ∧
  disputatio_q66_a2 M

/-- `II-II.q66.a3` clause: theft is constituted by three elements, properly defined as taking another's possessed thing secretly. -/
def clause_q66_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.triaConcurruntAdRationemFurti ∧
  M.furtumCircaRemPossessamNonPersonam ∧
  M.furtumEstOccultaAcceptioReiAlienae ∧
  disputatio_q66_a3 M

/-- `II-II.q66.a4` clause: theft and robbery differ specifically as involuntary through ignorance vs. involuntary through violence. -/
def clause_q66_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.acceptioInvoluntariaContraIustitiam ∧
  M.involuntariumFurti = .perIgnorantiamOcculte ∧
  M.involuntariumRapinae = .perViolentiamManifeste ∧
  M.furtumEtRapinaDifferuntSpecie ∧
  ¬ M.furtumEtRapinaIdemSpecie ∧
  disputatio_q66_a4 M

/-- `II-II.q66.a5` clause: every theft is a sin through opposition to justice and secret guile/fraud. -/
def clause_q66_a5 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.omneFurtumEstPeccatum ∧
  ¬ M.furtumPotestEsseSinePeccato ∧
  M.oppositioAdIustitiamEtFrausInFurto ∧
  disputatio_q66_a5 M

/-- `II-II.q66.a6` clause: theft is a mortal sin as opposed to charity toward one's neighbor and destructive of human society. -/
def clause_q66_a6 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.peccatumMortaleOpponiturCaritati ∧
  M.furtumDestrueretSocietatemHumanam ∧
  M.furtumEstPeccatumMortale ∧
  disputatio_q66_a6 M

/-- `II-II.q66.a7` clause: human law cannot derogate from natural law; taking what is needed in urgent extreme need is neither theft nor sin. -/
def clause_q66_a7 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.speciesIurisProprietatis = .iusPositivum ∧
  M.speciesIurisSubsidii = .iusNaturale ∧
  M.iusHumanumNonDerogatIuriNaturali ∧
  M.licitumAccipereInExtremaNecessitate ∧
  ¬ M.necessitasExtremaHabetRationemFurti ∧
  disputatio_q66_a7 M

/-- `II-II.q66.a8` clause: private violent seizure or unjust official coercion is robbery; just public coercion is not robbery. -/
def clause_q66_a8 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.rapinaImportatViolentiamContraIustitiam ∧
  M.privataCoactioViolentaEstRapinaIllicita ∧
  M.coactioSecundumIustitiamNonEstRapina ∧
  M.violentaAblatioPerPublicamContraIustitiamEstRapina ∧
  disputatio_q66_a8 M

/-- `II-II.q66.a9` clause: robbery is a graver sin than theft because violence opposes the will more directly and inflicts personal ignominy. -/
def clause_q66_a9 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.rapinaGraviusPeccatumQuamFurtum ∧
  ¬ M.furtumGraviusQuamRapina ∧
  M.violentiaDirectiusOpponiturVoluntatiQuamIgnorantia ∧
  M.rapinaInfertIgnominiamPersonaePraeterDamnum ∧
  disputatio_q66_a9 M

/-- `II-II.q67.a1` clause: a judge's coercive sentence requires ordinary or delegated jurisdiction over subjects. -/
def clause_q67_a1 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.sententiaIudicisUtLexParticularisCoactiva ∧
  M.iudiciumExigitSubiectionemOrdinariamVelDelegatam ∧
  ¬ M.iudexPotestIudicareNonSubditum ∧
  disputatio_q67_a1 M

/-- `II-II.q67.a2` clause: a judge must pronounce sentence as a public person *secundum allegata et probata*, not private knowledge. -/
def clause_q67_a2 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.iudexIudicatUtPersonaPublica ∧
  M.iudicandumSecundumAllegataEtProbata ∧
  ¬ M.iudexSequaturScientiamPrivatamContraProbatam ∧
  M.scientiaPrivataAdhibendaAdDiscutiendasProbationes ∧
  M.distPersonaIudicis.idemRe ratio_IudexSubiectum ratio_IudexSubiectum ∧
  M.distPersonaIudicis.differensRatione ratio_PersonaPublica ratio_PersonaPrivata ∧
  disputatio_q67_a2 M

/-- `II-II.q67.a3` clause: as interpreter of justice (*ad alterum*), a judge cannot criminally condemn one without an accuser. -/
def clause_q67_a3 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.iudexEstInterpresIustitiae ∧
  M.iustitiaAdAlterumExigitDuasPartes ∧
  M.condemnatioCriminalisExigitAccusatorem ∧
  ¬ M.iudexPotestCondemnareNonAccusatum ∧
  disputatio_q67_a3 M

/-- `II-II.q67.a4` clause: inferior judges may not remit punishment; only the supreme sovereign may do so with victim consent and no public harm. -/
def clause_q67_a4 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.impedimentumExParteAccusatorisEtReipublicae ∧
  ¬ M.iudexInferiorPotestRelaxarePoenam ∧
  M.princepsSupremusPotestRelaxareCumConsensuEtSineDamno ∧
  M.gradusSupremiIudicis = .iudexSupremusPrinceps ∧
  disputatio_q67_a4 M

/-- Question 64 sub-conjunction (`II-II.q64.a1` – `II-II.q64.a8`). -/
def RespondeoBodyQ64 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  clause_q64_a1 M ∧ clause_q64_a2 M ∧ clause_q64_a3 M ∧ clause_q64_a4 M ∧
  clause_q64_a5 M ∧ clause_q64_a6 M ∧ clause_q64_a7 M ∧ clause_q64_a8 M

/-- Question 65 sub-conjunction (`II-II.q65.a1` – `II-II.q65.a4`). -/
def RespondeoBodyQ65 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  clause_q65_a1 M ∧ clause_q65_a2 M ∧ clause_q65_a3 M ∧ clause_q65_a4 M

/-- Question 66 sub-conjunction (`II-II.q66.a1` – `II-II.q66.a9`). -/
def RespondeoBodyQ66 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  clause_q66_a1 M ∧ clause_q66_a2 M ∧ clause_q66_a3 M ∧ clause_q66_a4 M ∧
  clause_q66_a5 M ∧ clause_q66_a6 M ∧ clause_q66_a7 M ∧ clause_q66_a8 M ∧
  clause_q66_a9 M

/-- Question 67 sub-conjunction (`II-II.q67.a1` – `II-II.q67.a4`). -/
def RespondeoBodyQ67 (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  clause_q67_a1 M ∧ clause_q67_a2 M ∧ clause_q67_a3 M ∧ clause_q67_a4 M

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "PerSe", "PerAccidens", "PeccatumMortale", "Persona"]
@english_summary "Restrictive conjunction encoding Aquinas's core doctrinal theses across all 25 articles of ST II-II qq. 64-67 together with explicit ImplicitPremises (IP-0641..IP-0645) and complete Disputatio soundness including non-bijective II-II.q64.a7."
-/
def RespondeoBody (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  implicitPremisesBundle M ∧
  RespondeoBodyQ64 M ∧
  RespondeoBodyQ65 M ∧
  RespondeoBodyQ66 M ∧
  RespondeoBodyQ67 M

/-! ### Per-Article Adjudicated Theorems (All 25 Articles) -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "Natura", "Esse", "PerSe"]
@english_summary "It is no sin to kill plants for animals or brute animals for man's food and use, because in the order of beings the imperfect are naturally ordered to the perfect (IP-0641)."
-/
theorem thm_II_II_q64_a1 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0641_teleologia_graduum_entis_et_dominii ∧
    M.imperfectaPropterPerfectiora ∧
    M.gradusHominisEstRationalis = .substantiaCompositaRationalis ∧
    M.gradusBrutorumEstCorporeus = .substantiaCorporeaBruta ∧
    M.gradusHominisEstRationalis ≠ M.gradusBrutorumEstCorporeus ∧
    M.licitumOcciderePlantasEtBrutaProUsu ∧
    ¬ M.occidereBrutaEstPeccatum ∧
    disputatio_q64_a1 M := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hImp, hGH, hGB, hLic, hNonPec, hDisp⟩
  refine ⟨hIP1, hImp, hGH, hGB, ?_, hLic, hNonPec, hDisp⟩
  rw [hGH, hGB]
  decide

/--
@provenance st_id="II-II.q64.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Persona", "Iustitia"]
@english_summary "Just as a decayed bodily member is excised for the health of the whole body, it is lawful to put to death a sinner who is dangerous and infectious to the community in order to safeguard the common good (IP-0642)."
-/
theorem thm_II_II_q64_a2 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    M.parsOrdinaturAdTotum ∧
    M.personaEstParsCommunitatis ∧
    M.licitumOcciderePeccatoremPropterBonumCommune ∧
    disputatio_q64_a2 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hPars, hPers, hLic, hDisp⟩
  exact ⟨hIP2, hPars, hPers, hLic, hDisp⟩

/--
@provenance st_id="II-II.q64.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Persona"]
@english_summary "Executing evildoers belongs exclusively to public authorities entrusted with the care of the common good (aCuraCommunitatis), and is never lawful for a private individual (IP-0642)."
-/
theorem thm_II_II_q64_a3 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    estLexVera M.lexCivilis ∧
    M.lexCivilis.adBonumCommune ∧
    M.lexCivilis.aCuraCommunitatis ∧
    M.lexCivilis.praecipit .auctoritasPublicaPrincipum ∧
    ¬ M.lexCivilis.praecipit .personaPrivata ∧
    M.soliAuctoritatiPublicaeLicetOccidere ∧
    ¬ M.licetPrivataePersonaeOccidereMalefactorem ∧
    disputatio_q64_a3 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hLex, hPub, hNonPriv, hSoli, hNonL, hDisp⟩
  exact ⟨hIP2, hLex, hLex.2.1, hLex.2.2.1, hPub, hNonPriv, hSoli, hNonL, hDisp⟩

/--
@provenance st_id="II-II.q64.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Persona", "Iustitia"]
@english_summary "It is unlawful for clerics to kill evildoers because they are chosen for the ministry of the altar representing Christ's Passion and entrusted with the New Law, which appoints no penalty of death or mutilation (IP-0642)."
-/
theorem thm_II_II_q64_a4 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    M.clericiMinistriAltarisRepraesentantChristum ∧
    M.ministeriumNovaeLegisSinePoenaMortis ∧
    ¬ M.licetClericoOccidere ∧
    ¬ M.lexCivilis.praecipit .clericusMinisterAltaris ∧
    disputatio_q64_a4 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨_, _, _, hA4, _⟩, _⟩
  rcases hA4 with ⟨hAlt, hNL, hNonC, hNonLex, hDisp⟩
  exact ⟨hIP2, hAlt, hNL, hNonC, hNonLex, hDisp⟩

/--
@provenance st_id="II-II.q64.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "LexNaturalis", "BonumCommune", "Esse"]
@english_summary "Suicide is altogether unlawful and always a mortal sin for three reasons: it violates natural inclination and self-charity, injures the community of which man is a part, and usurps God's sole dominion over life and death (IP-0641, IP-0642)."
-/
theorem thm_II_II_q64_a5 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0641_teleologia_graduum_entis_et_dominii ∧
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    ¬ M.licetOccidereSeipsum ∧
    M.occisioSuiSemperPeccatumMortale ∧
    M.contraInclinationemNaturalemEtCaritatem ∧
    M.iniuriaCommunitatiPerSuicidium ∧
    M.usurpatioDominiiDeiSuperVitam ∧
    disputatio_q64_a5 M := by
  rcases hB with ⟨⟨hIP1, hIP2, _⟩, ⟨_, _, _, _, hA5, _⟩, _⟩
  rcases hA5 with ⟨hNon, hMort, hNat, hCom, hDei, hDisp⟩
  exact ⟨hIP1, hIP2, hNon, hMort, hNat, hCom, hDei, hDisp⟩

/--
@provenance st_id="II-II.q64.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SecundumSe", "Simpliciter", "SecundumQuid", "BonumCommune", "Natura"]
@english_summary "Considered in himself (secundum se), no man may be slain because we must love the nature God made; while a dangerous sinner may be slain per comparationem ad bonum commune, the righteous preserve and promote the common good, so it is in no way lawful to kill the innocent (IP-0641, IP-0642)."
-/
theorem thm_II_II_q64_a6 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0641_teleologia_graduum_entis_et_dominii ∧
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    ¬ M.licetOccidereHominemSecundumSe ∧
    M.vitaIustorumConservatBonumCommune ∧
    ¬ M.licetOccidereInnocentem ∧
    ¬ M.qualOccisioHominis.simpliciter .innocensEtIustus ∧
    ¬ M.qualOccisioHominis.simpliciter .peccatorPericulosusCommunitati ∧
    M.qualOccisioHominis.secundumQuid ratio_OccisioPerComparationemAdBonum .peccatorPericulosusCommunitati ∧
    disputatio_q64_a6 M := by
  rcases hB with ⟨⟨hIP1, hIP2, _⟩, ⟨_, _, _, _, _, hA6, _⟩, _⟩
  rcases hA6 with ⟨hSec, hVita, hNonInn, hSimpI, hSimpP, hSecP, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualOccisioHominis
    .peccatorPericulosusCommunitati
    ratio_OccisioPerComparationemAdBonum
    hSimpP hSecP
  exact ⟨hIP1, hIP2, hSec, hVita, hNonInn, hSimpI, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens", "BonumCommune"]
@english_summary "Moderate self-defense is lawful when saving one's own life is intended per se and the aggressor's death occurs praeter intentionem (per accidens), whereas disproportionate violence or private intent to kill is unlawful, and even a public minister intending lethal force for the common good sins if moved by private animosity; certifies the non-bijective Disputatio topology (5 OBJ, 1 SC, 4 RES, DirectResp OBJ_2) (IP-0643)."
-/
theorem thm_II_II_q64_a7 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0643_intentio_per_se_et_imputatio_casualis ∧
    M.speciesActusExIntentionePerSe ∧
    M.genusActusDefensionis = .actusHumanus ∧
    M.causalitasEffectusPraeterIntentionem = .perAccidens ∧
    M.licitaDefensioModerata ∧
    ¬ M.licitaDefensioImmoderata ∧
    ¬ M.licetIntendereOccisionemInDefensionePrivata ∧
    M.licetPublicoMinistroIntendereProBonoCommuni ∧
    M.ministerPublicusPeccatSiExPrivatoOdio ∧
    disputatio_q64_a7 M := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨_, _, _, _, _, _, hA7, _⟩, _⟩
  rcases hA7 with ⟨hSpec, hGen, hCaus, hMod, hNonIm, hNonInt, hPub, hOdio, hDisp⟩
  exact ⟨hIP3, hSpec, hGen, hCaus, hMod, hNonIm, hNonInt, hPub, hOdio, hDisp⟩

/--
@provenance st_id="II-II.q64.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerAccidens", "Voluntarium", "PeccatumMortale", "Simpliciter", "SecundumQuid"]
@english_summary "Because chance acts beside intention, accidental homicide as such is not a sin when one performs a lawful deed with due diligence; yet it becomes voluntary per accidens and incurs guilt when engaged in something unlawful or lacking due care (IP-0643)."
-/
theorem thm_II_II_q64_a8 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0643_intentio_per_se_et_imputatio_casualis ∧
    M.casusEstCausaPraeterIntentionem ∧
    M.causaPerAccidensRemovensProhibens = .perAccidens ∧
    ¬ M.omneHomicidiumCasualeEstPeccatum ∧
    M.homicidiumCasualeInReLicitaCumDiligentiaNonReatus ∧
    M.homicidiumCasualeInReIllicitaVelNegligensReatus ∧
    ¬ M.qualCasualeVoluntarium.simpliciter .casualisInReLicitaCumDiligentia ∧
    M.qualCasualeVoluntarium.secundumQuid ratio_VoluntariumPerAccidens .casualisInReIllicitaVelSineDiligentia ∧
    disputatio_q64_a8 M := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨_, _, _, _, _, _, _, hA8⟩, _⟩
  rcases hA8 with ⟨hCas, hRem, hNonOm, hLic, hIll, hSimp, hSec, hDisp⟩
  exact ⟨hIP3, hCas, hRem, hNonOm, hLic, hIll, hSimp, hSec, hDisp⟩

/--
@provenance st_id="II-II.q65.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Persona", "PerSe", "PerAccidens"]
@english_summary "Because a member is part of the body and the whole man belongs to the community, maiming a healthy member privately (even with consent) is unlawful, whereas public authority may impose mutilation as punishment and a decayed member corrupting the body may be amputated with consent (IP-0642)."
-/
theorem thm_II_II_q65_a1 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    M.membrumEstParsTotiusCorporis ∧
    ¬ M.licetMutilarePrivatoConsensuSanum ∧
    M.licetMutilarePerPublicamPotestatemInPoenam ∧
    M.licetPraescindereMembrumPutridumProSalute ∧
    disputatio_q65_a1 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hMem, hNonP, hPub, hPut, hDisp⟩
  exact ⟨hIP2, hMem, hNonP, hPub, hPut, hDisp⟩

/--
@provenance st_id="II-II.q65.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IusPaternum", "IusDominativum"]
@english_summary "Striking causes sensory pain without destroying bodily integrity and is lawful solely as corrective punishment by one having jurisdiction; hence parents under ius paternum and masters under ius dominativum may strike children or slaves for discipline (IP-0642)."
-/
theorem thm_II_II_q65_a2 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    M.verberatioNonTollitIntegritatem ∧
    M.punitioExigitSubiectionemPotestati ∧
    M.speciesIurisPatris = .iusPaternum ∧
    M.speciesIurisDomini = .iusDominativum ∧
    M.speciesIurisPatris ≠ M.speciesIurisDomini ∧
    M.licetPatriEtDominoVerberareCausaCorrectionis ∧
    ¬ M.licetVerberareSinePotestate ∧
    disputatio_q65_a2 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hInt, hSub, hPat, hDom, hLic, hNonS, hDisp⟩
  refine ⟨hIP2, hInt, hSub, hPat, hDom, ?_, hLic, hNonS, hDisp⟩
  rw [hPat, hDom]
  decide

/--
@provenance st_id="II-II.q65.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Motus", "Persona"]
@english_summary "Imprisonment or detention impedes bodily movement and use of members, and is unlawful unless executed according to the order of justice either as punishment or as a precaution against evil (IP-0642)."
-/
theorem thm_II_II_q65_a3 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    M.impedimentumMotusPerIncarcerationem ∧
    M.incarceratioLicitaSolumSecundumOrdinemIustitiae ∧
    ¬ M.licetIncarcerareExtraOrdinemIustitiae ∧
    disputatio_q65_a3 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hImp, hOrd, hNonE, hDisp⟩
  exact ⟨hIP2, hImp, hOrd, hNonE, hDisp⟩

/--
@provenance st_id="II-II.q65.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "PeccatumMortale", "Iustitia"]
@english_summary "Other things being equal, an injury is graver the more persons it redounds upon; thus injuring someone connected with another affects two persons and aggravates the sin ceteris paribus, unless outweighed by dignity or greatness of harm (IP-0642)."
-/
theorem thm_II_II_q65_a4 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
    M.iniuriaInPluresRedundansGraviusPeccatum ∧
    M.iniuriaInPersonamConiunctamAggravaturCeterisParibus ∧
    M.circumstantiaDignitatisVelMagnitudinisPraeponderat ∧
    disputatio_q65_a4 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, ⟨_, _, _, hA4⟩, _⟩
  rcases hA4 with ⟨hPlu, hCon, hCirc, hDisp⟩
  exact ⟨hIP2, hPlu, hCon, hCirc, hDisp⟩

/--
@provenance st_id="II-II.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Voluntarium", "GradusEntis"]
@english_summary "While the intrinsic nature of external things is subject solely to God, man has natural dominion over their use through reason and will, making the possession of external things natural to man (IP-0641)."
-/
theorem thm_II_II_q66_a1 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0641_teleologia_graduum_entis_et_dominii ∧
    ¬ M.dominiumHabeturInNaturamRerumExteriorum ∧
    M.dominiumNaturaleInUsumRerumExteriorum ∧
    M.possessioRerumExteriorumEstNaturalisHomini ∧
    disputatio_q66_a1 M := by
  rcases hB with ⟨⟨hIP1, _⟩, _, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hNonN, hUsum, hNat, hDisp⟩
  exact ⟨hIP1, hNonN, hUsum, hNat, hDisp⟩

/--
@provenance st_id="II-II.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusNaturale", "Iustitia"]
@english_summary "Private possession is lawful and necessary to human life as to the power of procuring and dispensing (care, order, peace), whereas as to use man must hold external things as common and ready to share with those in need (IP-0644)."
-/
theorem thm_II_II_q66_a2 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.licitaEtNecessariaProprietasQuoadProcurandum ∧
    M.ususRerumDebetEsseCommunisInNecessitate ∧
    ¬ M.ususRerumDebetEssePropriusSineCommunicatione ∧
    disputatio_q66_a2 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hProp, hUsus, hNonP, hDisp⟩
  exact ⟨hIP4, hProp, hUsus, hNonP, hDisp⟩

/--
@provenance st_id="II-II.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Persona"]
@english_summary "Three elements concur in the notion of theft: usurping another's property contrary to justice, bearing on a possessed thing rather than a person or bodily member, and taking secretly (occulta acceptio rei alienae) (IP-0644)."
-/
theorem thm_II_II_q66_a3 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.triaConcurruntAdRationemFurti ∧
    M.furtumCircaRemPossessamNonPersonam ∧
    M.furtumEstOccultaAcceptioReiAlienae ∧
    disputatio_q66_a3 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hTria, hRem, hOcc, hDisp⟩
  exact ⟨hIP4, hTria, hRem, hOcc, hDisp⟩

/--
@provenance st_id="II-II.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntarium", "Ratio"]
@english_summary "Theft and robbery are sins of different species: both are involuntary on the part of the victim, but theft is involuntary through ignorance (secret taking) whereas robbery is involuntary through violence (IP-0644)."
-/
theorem thm_II_II_q66_a4 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.acceptioInvoluntariaContraIustitiam ∧
    M.involuntariumFurti = .perIgnorantiamOcculte ∧
    M.involuntariumRapinae = .perViolentiamManifeste ∧
    M.involuntariumFurti ≠ M.involuntariumRapinae ∧
    M.furtumEtRapinaDifferuntSpecie ∧
    ¬ M.furtumEtRapinaIdemSpecie ∧
    disputatio_q66_a4 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, _, _, hA4, _⟩, _⟩
  rcases hA4 with ⟨hInv, hF, hR, hDiff, hNonId, hDisp⟩
  refine ⟨hIP4, hInv, hF, hR, ?_, hDiff, hNonId, hDisp⟩
  rw [hF, hR]
  decide

/--
@provenance st_id="II-II.q66.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio"]
@english_summary "Every theft is a sin on two counts: by contrariety to justice which renders to each what is his, and by the guile or fraud committed in taking another's goods secretly (IP-0644)."
-/
theorem thm_II_II_q66_a5 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.omneFurtumEstPeccatum ∧
    ¬ M.furtumPotestEsseSinePeccato ∧
    M.oppositioAdIustitiamEtFrausInFurto ∧
    disputatio_q66_a5 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, _, _, _, hA5, _⟩, _⟩
  rcases hA5 with ⟨hOm, hNonS, hOpp, hDisp⟩
  exact ⟨hIP4, hOm, hNonS, hOpp, hDisp⟩

/--
@provenance st_id="II-II.q66.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Iustitia"]
@english_summary "Theft is a mortal sin because it opposes charity toward one's neighbor by harming him in his goods, and if men habitually stole from one another human society would perish (IP-0644)."
-/
theorem thm_II_II_q66_a6 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.peccatumMortaleOpponiturCaritati ∧
    M.furtumDestrueretSocietatemHumanam ∧
    M.furtumEstPeccatumMortale ∧
    disputatio_q66_a6 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, _, _, _, _, hA6, _⟩, _⟩
  rcases hA6 with ⟨hCar, hSoc, hMort, hDisp⟩
  exact ⟨hIP4, hCar, hSoc, hMort, hDisp⟩

/--
@provenance st_id="II-II.q66.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "LexNaturalis"]
@english_summary "Things of human positive right cannot derogate from natural or divine right; hence in manifest and urgent extreme necessity, taking another's property openly or secretly to sustain life is lawful and is not properly theft or robbery (IP-0644)."
-/
theorem thm_II_II_q66_a7 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.speciesIurisProprietatis = .iusPositivum ∧
    M.speciesIurisSubsidii = .iusNaturale ∧
    M.speciesIurisProprietatis ≠ M.speciesIurisSubsidii ∧
    M.iusHumanumNonDerogatIuriNaturali ∧
    M.licitumAccipereInExtremaNecessitate ∧
    ¬ M.necessitasExtremaHabetRationemFurti ∧
    disputatio_q66_a7 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, _, _, _, _, _, hA7, _⟩, _⟩
  rcases hA7 with ⟨hPos, hNat, hNonD, hLic, hNonF, hDisp⟩
  refine ⟨hIP4, hPos, hNat, ?_, hNonD, hLic, hNonF, hDisp⟩
  rw [hPos, hNat]
  decide

/--
@provenance st_id="II-II.q66.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "PeccatumMortale", "Persona"]
@english_summary "Robbery implies violent coercion contrary to justice: private violent seizure is always unlawful robbery, public coercion within justice (just war or criminal penalty) is not robbery, while unjust violent seizure even by public officials is robbery requiring restitution (IP-0644)."
-/
theorem thm_II_II_q66_a8 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.rapinaImportatViolentiamContraIustitiam ∧
    M.privataCoactioViolentaEstRapinaIllicita ∧
    M.coactioSecundumIustitiamNonEstRapina ∧
    M.violentaAblatioPerPublicamContraIustitiamEstRapina ∧
    disputatio_q66_a8 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, _, _, _, _, _, _, hA8, _⟩, _⟩
  rcases hA8 with ⟨hImp, hPriv, hIust, hPub, hDisp⟩
  exact ⟨hIP4, hImp, hPriv, hIust, hPub, hDisp⟩

/--
@provenance st_id="II-II.q66.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Persona", "Iustitia"]
@english_summary "Robbery is a graver sin than theft both because violence opposes the will more directly than ignorance and because robbery adds personal ignominy and injury beyond material loss (IP-0644)."
-/
theorem thm_II_II_q66_a9 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.rapinaGraviusPeccatumQuamFurtum ∧
    ¬ M.furtumGraviusQuamRapina ∧
    M.violentiaDirectiusOpponiturVoluntatiQuamIgnorantia ∧
    M.rapinaInfertIgnominiamPersonaePraeterDamnum ∧
    disputatio_q66_a9 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, ⟨_, _, _, _, _, _, _, _, hA9⟩, _⟩
  rcases hA9 with ⟨hGrav, hNonF, hViol, hIgn, hDisp⟩
  exact ⟨hIP4, hGrav, hNonF, hViol, hIgn, hDisp⟩

/--
@provenance st_id="II-II.q67.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Iustitia", "Persona"]
@english_summary "Because a judge's sentence is a particular law requiring coercive power, which belongs solely to public authority over subjects, no one can justly judge a person not subject to his ordinary or delegated jurisdiction (IP-0645)."
-/
theorem thm_II_II_q67_a1 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0645_ordo_iudiciarius_et_persona_publica ∧
    M.sententiaIudicisUtLexParticularisCoactiva ∧
    M.iudiciumExigitSubiectionemOrdinariamVelDelegatam ∧
    ¬ M.iudexPotestIudicareNonSubditum ∧
    disputatio_q67_a1 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, ⟨hA1, _⟩⟩
  rcases hA1 with ⟨hSent, hSub, hNonSub, hDisp⟩
  exact ⟨hIP5, hSent, hSub, hNonSub, hDisp⟩

/--
@provenance st_id="II-II.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "IdemRe", "DifferensRatione", "Lex"]
@english_summary "A judge acts as a public person (differensRatione from private person in the same subject) and must pronounce sentence according to public laws and legally attested proofs (allegata et probata) rather than private knowledge, using private knowledge only to sift evidence more rigorously (IP-0645)."
-/
theorem thm_II_II_q67_a2 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0645_ordo_iudiciarius_et_persona_publica ∧
    M.iudexIudicatUtPersonaPublica ∧
    M.iudicandumSecundumAllegataEtProbata ∧
    ¬ M.iudexSequaturScientiamPrivatamContraProbatam ∧
    M.scientiaPrivataAdhibendaAdDiscutiendasProbationes ∧
    M.distPersonaIudicis.idemRe ratio_IudexSubiectum ratio_IudexSubiectum ∧
    M.distPersonaIudicis.differensRatione ratio_PersonaPublica ratio_PersonaPrivata ∧
    disputatio_q67_a2 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, ⟨_, hA2, _⟩⟩
  rcases hA2 with ⟨hPub, hAll, hNonPriv, hDisc, hIdem, hDiff, hDisp⟩
  exact ⟨hIP5, hPub, hAll, hNonPriv, hDisc, hIdem, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q67.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Persona"]
@english_summary "Because a judge is an interpreter of justice and justice is ad alterum requiring two parties (accuser and defendant), a judge cannot criminally condemn anyone who has not been accused (IP-0645)."
-/
theorem thm_II_II_q67_a3 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0645_ordo_iudiciarius_et_persona_publica ∧
    M.iudexEstInterpresIustitiae ∧
    M.iustitiaAdAlterumExigitDuasPartes ∧
    M.condemnatioCriminalisExigitAccusatorem ∧
    ¬ M.iudexPotestCondemnareNonAccusatum ∧
    disputatio_q67_a3 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, ⟨_, _, hA3, _⟩⟩
  rcases hA3 with ⟨hInt, hAlt, hAcc, hNonAcc, hDisp⟩
  exact ⟨hIP5, hInt, hAlt, hAcc, hNonAcc, hDisp⟩

/--
@provenance st_id="II-II.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "BonumCommune", "Lex", "Persona"]
@english_summary "Inferior judges cannot remit punishment against superior laws and the rights of the accuser or commonwealth; only the supreme sovereign holding full public authority may lawfully remit punishment if the injured party consents and the public good is not harmed (IP-0645)."
-/
theorem thm_II_II_q67_a4 (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0645_ordo_iudiciarius_et_persona_publica ∧
    M.impedimentumExParteAccusatorisEtReipublicae ∧
    ¬ M.iudexInferiorPotestRelaxarePoenam ∧
    M.princepsSupremusPotestRelaxareCumConsensuEtSineDamno ∧
    M.gradusSupremiIudicis = .iudexSupremusPrinceps ∧
    M.gradusSupremiIudicis ≠ .iudexInferiorDelegatus ∧
    disputatio_q67_a4 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, ⟨_, _, _, hA4⟩⟩
  rcases hA4 with ⟨hImp, hNonInf, hSup, hGrad, hDisp⟩
  refine ⟨hIP5, hImp, hNonInf, hSup, hGrad, ?_, hDisp⟩
  rw [hGrad]
  decide

/-! ### Non-Bijective Disputatio Landmark Theorem (`II-II.q64.a7`) -/

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Explicit non-bijective Disputatio theorem for II-II.q64.a7 certifying 5 OBJ, 1 SC, 4 RES (fewer replies than objections), DirectRespondeo answering OBJ_2 inside the body, and explicit resolution links RES_1->OBJ_1, RES_2->OBJ_3, RES_3->OBJ_4, RES_4->OBJ_5."
-/
theorem disputatio_II_II_q64_a7_non_bijective
    (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q64_a7 ∧
    M.numObiectiones id_II_II_q64_a7 = 5 ∧
    M.numSedContra id_II_II_q64_a7 = 1 ∧
    M.numResponsiones id_II_II_q64_a7 = 4 ∧
    M.numResponsiones id_II_II_q64_a7 < M.numObiectiones id_II_II_q64_a7 ∧
    M.directeResponsus id_II_II_q64_a7 2 ∧
    M.resolvit id_II_II_q64_a7 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q64_a7 2 3 .refutedPremise ∧
    M.resolvit id_II_II_q64_a7 3 4 .refutedPremise ∧
    M.resolvit id_II_II_q64_a7 4 5 .refutedPremise := by
  have ha7 := thm_II_II_q64_a7 M hB
  rcases ha7.2.2.2.2.2.2.2.2.2 with ⟨hNB, hObj, hSC, hRes, hDir, hR1, hR2, hR3, hR4⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hDir, hR1, hR2, hR3, hR4⟩
  omega

/-! ### Constructive Consistency & Mutant-Refutation Witness -/

private def witnessResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q64_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q64_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q64_a6 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q64_a7 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q65_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q65_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q66_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q66_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  ((aid = id_II_II_q66_a6 ∨ aid = id_II_II_q66_a8) ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q67_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  ((aid = id_II_II_q64_a1 ∨ aid = id_II_II_q64_a2 ∨ aid = id_II_II_q64_a3 ∨
    aid = id_II_II_q64_a8 ∨ aid = id_II_II_q65_a1 ∨ aid = id_II_II_q65_a4 ∨
    aid = id_II_II_q66_a1 ∨ aid = id_II_II_q66_a2 ∨ aid = id_II_II_q66_a4 ∨
    aid = id_II_II_q66_a7 ∨ aid = id_II_II_q66_a9 ∨ aid = id_II_II_q67_a1 ∨
    aid = id_II_II_q67_a3 ∨ aid = id_II_II_q67_a4) ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))

private def canonicalWitness : II_II_Q64_Q67_DeIustitiaState where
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
    praecipit := fun a => a = .auctoritasPublicaPrincipum
  }
  qualOccisioHominis := {
    simpliciter := fun _ => False
    secundumQuid := fun r s =>
      r = ratio_OccisioPerComparationemAdBonum ∧ s = .peccatorPericulosusCommunitati
  }
  qualCasualeVoluntarium := {
    simpliciter := fun _ => False
    secundumQuid := fun r m =>
      r = ratio_VoluntariumPerAccidens ∧ m = .casualisInReIllicitaVelSineDiligentia
  }
  distPersonaIudicis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  imperfectaPropterPerfectiora := True
  gradusHominisEstRationalis := .substantiaCompositaRationalis
  gradusBrutorumEstCorporeus := .substantiaCorporeaBruta
  licitumOcciderePlantasEtBrutaProUsu := True
  occidereBrutaEstPeccatum := False
  parsOrdinaturAdTotum := True
  personaEstParsCommunitatis := True
  licitumOcciderePeccatoremPropterBonumCommune := True
  soliAuctoritatiPublicaeLicetOccidere := True
  licetPrivataePersonaeOccidereMalefactorem := False
  clericiMinistriAltarisRepraesentantChristum := True
  ministeriumNovaeLegisSinePoenaMortis := True
  licetClericoOccidere := False
  licetOccidereSeipsum := False
  occisioSuiSemperPeccatumMortale := True
  contraInclinationemNaturalemEtCaritatem := True
  iniuriaCommunitatiPerSuicidium := True
  usurpatioDominiiDeiSuperVitam := True
  licetOccidereHominemSecundumSe := False
  vitaIustorumConservatBonumCommune := True
  licetOccidereInnocentem := False
  speciesActusExIntentionePerSe := True
  genusActusDefensionis := .actusHumanus
  causalitasEffectusPraeterIntentionem := .perAccidens
  licitaDefensioModerata := True
  licitaDefensioImmoderata := False
  licetIntendereOccisionemInDefensionePrivata := False
  licetPublicoMinistroIntendereProBonoCommuni := True
  ministerPublicusPeccatSiExPrivatoOdio := True
  casusEstCausaPraeterIntentionem := True
  causaPerAccidensRemovensProhibens := .perAccidens
  omneHomicidiumCasualeEstPeccatum := False
  homicidiumCasualeInReLicitaCumDiligentiaNonReatus := True
  homicidiumCasualeInReIllicitaVelNegligensReatus := True
  membrumEstParsTotiusCorporis := True
  licetMutilarePrivatoConsensuSanum := False
  licetMutilarePerPublicamPotestatemInPoenam := True
  licetPraescindereMembrumPutridumProSalute := True
  verberatioNonTollitIntegritatem := True
  punitioExigitSubiectionemPotestati := True
  speciesIurisPatris := .iusPaternum
  speciesIurisDomini := .iusDominativum
  licetPatriEtDominoVerberareCausaCorrectionis := True
  licetVerberareSinePotestate := False
  impedimentumMotusPerIncarcerationem := True
  incarceratioLicitaSolumSecundumOrdinemIustitiae := True
  licetIncarcerareExtraOrdinemIustitiae := False
  iniuriaInPluresRedundansGraviusPeccatum := True
  iniuriaInPersonamConiunctamAggravaturCeterisParibus := True
  circumstantiaDignitatisVelMagnitudinisPraeponderat := True
  dominiumHabeturInNaturamRerumExteriorum := False
  dominiumNaturaleInUsumRerumExteriorum := True
  possessioRerumExteriorumEstNaturalisHomini := True
  licitaEtNecessariaProprietasQuoadProcurandum := True
  ususRerumDebetEsseCommunisInNecessitate := True
  ususRerumDebetEssePropriusSineCommunicatione := False
  triaConcurruntAdRationemFurti := True
  furtumCircaRemPossessamNonPersonam := True
  furtumEstOccultaAcceptioReiAlienae := True
  acceptioInvoluntariaContraIustitiam := True
  involuntariumFurti := .perIgnorantiamOcculte
  involuntariumRapinae := .perViolentiamManifeste
  furtumEtRapinaDifferuntSpecie := True
  furtumEtRapinaIdemSpecie := False
  omneFurtumEstPeccatum := True
  furtumPotestEsseSinePeccato := False
  oppositioAdIustitiamEtFrausInFurto := True
  peccatumMortaleOpponiturCaritati := True
  furtumDestrueretSocietatemHumanam := True
  furtumEstPeccatumMortale := True
  speciesIurisProprietatis := .iusPositivum
  speciesIurisSubsidii := .iusNaturale
  iusHumanumNonDerogatIuriNaturali := True
  licitumAccipereInExtremaNecessitate := True
  necessitasExtremaHabetRationemFurti := False
  rapinaImportatViolentiamContraIustitiam := True
  privataCoactioViolentaEstRapinaIllicita := True
  coactioSecundumIustitiamNonEstRapina := True
  violentaAblatioPerPublicamContraIustitiamEstRapina := True
  rapinaGraviusPeccatumQuamFurtum := True
  furtumGraviusQuamRapina := False
  violentiaDirectiusOpponiturVoluntatiQuamIgnorantia := True
  rapinaInfertIgnominiamPersonaePraeterDamnum := True
  sententiaIudicisUtLexParticularisCoactiva := True
  iudiciumExigitSubiectionemOrdinariamVelDelegatam := True
  iudexPotestIudicareNonSubditum := False
  iudexIudicatUtPersonaPublica := True
  iudicandumSecundumAllegataEtProbata := True
  iudexSequaturScientiamPrivatamContraProbatam := False
  scientiaPrivataAdhibendaAdDiscutiendasProbationes := True
  iudexEstInterpresIustitiae := True
  iustitiaAdAlterumExigitDuasPartes := True
  condemnatioCriminalisExigitAccusatorem := True
  iudexPotestCondemnareNonAccusatum := False
  impedimentumExParteAccusatorisEtReipublicae := True
  iudexInferiorPotestRelaxarePoenam := False
  princepsSupremusPotestRelaxareCumConsensuEtSineDamno := True
  gradusSupremiIudicis := .iudexSupremusPrinceps
  numObiectiones := fun aid =>
    if aid = id_II_II_q64_a5 ∨ aid = id_II_II_q64_a7 then 5
    else if aid = id_II_II_q67_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q64_a5 then 5
    else if aid = id_II_II_q64_a7 ∨ aid = id_II_II_q67_a2 then 4
    else 3
  resolvit := witnessResolvit
  directeResponsus := fun aid obj => aid = id_II_II_q64_a7 ∧ obj = 2
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q64_a7

/--
@provenance st_id="II-II.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Lex"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q64_Q67_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0641_holds, defaultIP_0642_holds, defaultIP_0643_holds,
           defaultIP_0644_holds, defaultIP_0645_holds⟩, ?_, ?_, ?_, ?_⟩
  all_goals
    simp [RespondeoBodyQ64, RespondeoBodyQ65, RespondeoBodyQ66, RespondeoBodyQ67,
      clause_q64_a1, clause_q64_a2, clause_q64_a3, clause_q64_a4,
      clause_q64_a5, clause_q64_a6, clause_q64_a7, clause_q64_a8,
      clause_q65_a1, clause_q65_a2, clause_q65_a3, clause_q65_a4,
      clause_q66_a1, clause_q66_a2, clause_q66_a3, clause_q66_a4,
      clause_q66_a5, clause_q66_a6, clause_q66_a7, clause_q66_a8, clause_q66_a9,
      clause_q67_a1, clause_q67_a2, clause_q67_a3, clause_q67_a4,
      disputatio_q64_a1, disputatio_q64_a2, disputatio_q64_a3, disputatio_q64_a4,
      disputatio_q64_a5, disputatio_q64_a6, disputatio_q64_a7, disputatio_q64_a8,
      disputatio_q65_a1, disputatio_q65_a2, disputatio_q65_a3, disputatio_q65_a4,
      disputatio_q66_a1, disputatio_q66_a2, disputatio_q66_a3, disputatio_q66_a4,
      disputatio_q66_a5, disputatio_q66_a6, disputatio_q66_a7, disputatio_q66_a8, disputatio_q66_a9,
      disputatio_q67_a1, disputatio_q67_a2, disputatio_q67_a3, disputatio_q67_a4,
      canonicalWitness, estLexVera, witnessResolvit,
      id_II_II_q64_a1, id_II_II_q64_a2, id_II_II_q64_a3, id_II_II_q64_a4,
      id_II_II_q64_a5, id_II_II_q64_a6, id_II_II_q64_a7, id_II_II_q64_a8,
      id_II_II_q65_a1, id_II_II_q65_a2, id_II_II_q65_a3, id_II_II_q65_a4,
      id_II_II_q66_a1, id_II_II_q66_a2, id_II_II_q66_a3, id_II_II_q66_a4,
      id_II_II_q66_a5, id_II_II_q66_a6, id_II_II_q66_a7, id_II_II_q66_a8, id_II_II_q66_a9,
      id_II_II_q67_a1, id_II_II_q67_a2, id_II_II_q67_a3, id_II_II_q67_a4,
      ratio_OccisioPerComparationemAdBonum, ratio_VoluntariumPerAccidens,
      ratio_IudexSubiectum, ratio_PersonaPublica, ratio_PersonaPrivata]

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Persona", "PerSe", "PeccatumMortale"]
@english_summary "Non-vacuity check demonstrating representative counterfeit mutants (private intent to kill in self-defense, theft/robbery same species, judicial sentence by private knowledge) cleanly fail RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q64_Q67_DeIustitiaState,
      M.licetIntendereOccisionemInDefensionePrivata ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q64_Q67_DeIustitiaState,
      M.furtumEtRapinaIdemSpecie ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q64_Q67_DeIustitiaState,
      M.iudexSequaturScientiamPrivatamContraProbatam ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with licetIntendereOccisionemInDefensionePrivata := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with furtumEtRapinaIdemSpecie := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with iudexSequaturScientiamPrivatamContraProbatam := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q64_a7 _ hB).2.2.2.2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q66_a4 _ hB).2.2.2.2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q67_a2 _ hB).2.2.2.1 trivial

end FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia
