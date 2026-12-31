import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q78_Q82_DeIustitia

/-!
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "MediumRationis", "Usura", "Mutuum", "Transgressio", "Omissio", "Virtus", "Religio", "Sanctitas", "Devotio", "VirtusTheologica", "UltimusFinis", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated formalization for ST II-II qq. 78-82 (De peccato usurae, De partibus quasi integralibus et potentialibus iustitiae, De religione, De devotione; 21 articles), integrating explicit ImplicitPremises (IP-0781..IP-0785), Kernel distinctions and modalities without PhysicalCosmology leakage, and exact many-to-many Disputatio topologies including non-bijective II-II.q79.a3 and II-II.q81.a1."
-/
namespace FormalSumma.Adjudicated.II_II_Q78_Q82_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q78_Q82_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Consumptible vs. non-consumptible distinction for lent goods (`II-II.q78.a1`, `q78.a3`). -/
inductive GenusReiMutuatae where
  | resConsumptibilisUsu
  | resNonConsumptibilisUsu
  deriving DecidableEq, Repr

/-- Permissibility modes of consideration for money lent (`II-II.q78.a2`). -/
inductive GenusRecompensationisMutui where
  | pretiumPecuniaMensurabileExPacto
  | donumGratuitumSineObligatione
  | benevolentiaNonMensurabilisPecunia
  deriving DecidableEq, Repr

/-- Mode of opposition to virtue separating transgression from omission (`II-II.q79.a4`). -/
inductive ModusOppositionisAdVirtutem where
  | contrarietasActuiVirtutis
  | negatioActusVirtutis
  deriving DecidableEq, Repr

/-- Eight annexed potential parts of justice enumerated in `II-II.q80.a1`. -/
inductive VirtusAnnexaIustitiae where
  | religio
  | pietas
  | observantia
  | veritas
  | gratia
  | vindicatio
  | liberalitas
  | affabilitas
  deriving DecidableEq, Repr

/-- Twofold defect by which annexed virtues fall short of principal justice (`II-II.q80.a1`). -/
inductive CausaDefectusAnnexaeIustitiae where
  | defectusAequalitatis
  | defectusDebitiLegalisNecessariumHonestati
  | defectusDebitiLegalisAdMaioremHonestatem
  deriving DecidableEq, Repr

/-- Modes of acts of religion: principal interior vs. secondary exterior signs (`II-II.q81.a7`). -/
inductive GenusActusReligionis where
  | actusInteriorPrincipalis
  | actusExteriorSecundariusSignum
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q78_a1 : ArticulusId := ⟨"II-II.q78.a1"⟩
def id_II_II_q78_a2 : ArticulusId := ⟨"II-II.q78.a2"⟩
def id_II_II_q78_a3 : ArticulusId := ⟨"II-II.q78.a3"⟩
def id_II_II_q78_a4 : ArticulusId := ⟨"II-II.q78.a4"⟩
def id_II_II_q79_a1 : ArticulusId := ⟨"II-II.q79.a1"⟩
def id_II_II_q79_a2 : ArticulusId := ⟨"II-II.q79.a2"⟩
def id_II_II_q79_a3 : ArticulusId := ⟨"II-II.q79.a3"⟩
def id_II_II_q79_a4 : ArticulusId := ⟨"II-II.q79.a4"⟩
def id_II_II_q80_a1 : ArticulusId := ⟨"II-II.q80.a1"⟩
def id_II_II_q81_a1 : ArticulusId := ⟨"II-II.q81.a1"⟩
def id_II_II_q81_a2 : ArticulusId := ⟨"II-II.q81.a2"⟩
def id_II_II_q81_a3 : ArticulusId := ⟨"II-II.q81.a3"⟩
def id_II_II_q81_a4 : ArticulusId := ⟨"II-II.q81.a4"⟩
def id_II_II_q81_a5 : ArticulusId := ⟨"II-II.q81.a5"⟩
def id_II_II_q81_a6 : ArticulusId := ⟨"II-II.q81.a6"⟩
def id_II_II_q81_a7 : ArticulusId := ⟨"II-II.q81.a7"⟩
def id_II_II_q81_a8 : ArticulusId := ⟨"II-II.q81.a8"⟩
def id_II_II_q82_a1 : ArticulusId := ⟨"II-II.q82.a1"⟩
def id_II_II_q82_a2 : ArticulusId := ⟨"II-II.q82.a2"⟩
def id_II_II_q82_a3 : ArticulusId := ⟨"II-II.q82.a3"⟩
def id_II_II_q82_a4 : ArticulusId := ⟨"II-II.q82.a4"⟩

def ratio_MutuumSubUsura           : Ratio := ⟨"mutuum sub usura"⟩
def ratio_TransgressioVsOmissio    : Ratio := ⟨"transgressio gravior omissione"⟩
def ratio_OmissioParticularis      : Ratio := ⟨"aliqua omissio particularis"⟩
def ratio_CasusGraviorParticularis : Ratio := ⟨"casus particularis cum maiori defectu"⟩
def ratio_Religio                  : Ratio := ⟨"religio"⟩
def ratio_Sanctitas                : Ratio := ⟨"sanctitas"⟩
def ratio_PraeceptumNegativum      : Ratio := ⟨"praeceptum negativum contra iniuriam"⟩

/-- Distinct subject carrier for comparative gravity of transgression vs. omission (`II-II.q79.a4`). -/
inductive SubiectumComparisonisPeccati where
  | transgressioVsOmissio
  | omissioParticularis
  deriving DecidableEq, Repr

/-! ### Canonical Domain State (`II_II_Q78_Q82_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Usura", "Mutuum", "Transgressio", "Omissio", "Religio", "Sanctitas", "Devotio", "Virtus"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 78-82 unifying explicit ImplicitPremises (IP-0781..IP-0785), Kernel interfaces, doctrinal propositions for all 21 articles, and the many-to-many Disputatio resolution graph (including non-bijective II-II.q79.a3 and II-II.q81.a1). Individual Prop fields can be flipped for counterfeit-satisfiable mutant verification."
-/
structure II_II_Q78_Q82_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0781..IP-0785; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q78_Q82_DeIustitia

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  lexPraecepti              : Lex Ratio
  qualMutuumSubUsura        : QualifiedPred Ratio CausalitasModus
  qualGraviorTransgressio   : QualifiedPred SubiectumComparisonisPeccati Ratio
  distReligioEtSanctitas    : DistinctioReEtRatione Ratio

  -- Quaestio 78 (De peccato usurae, aa. 1-4)
  usuraEstSecundumSeIniusta                  : Prop
  ususConsumptibiliumEstIpsorumConsumptio    : Prop
  ususPecuniaePrincipalisEstInCommutatione   : Prop
  ususEtDominiumConsumptibiliumSeparabilia   : Prop
  mediumUsuraeViolatMediumRei                : Prop
  mediumIustitiaeInUsura                     : MediumVirtutis
  genusReiPecuniae                           : GenusReiMutuatae
  genusReiDomus                              : GenusReiMutuatae
  teneturRestituereUsuram                    : Prop

  recompensatioMensurabilisExPactoIllicita   : Prop
  donumGratuitumSineObligationeLicitum       : Prop
  recompensatioBenevolentiaeLicita           : Prop
  licetExigerePretiumPecuniaeExPacto         : Prop
  recompensatioMutuiLicita                   : GenusRecompensationisMutui → Prop
  compensatioDamniEmergentisLicita           : Prop
  pactumDeLucroCessanteLicitum               : Prop

  teneturRestituereSortemUsurariam           : Prop
  lucrumExPecuniaEstFructusIndustriae        : Prop
  teneturRestituereLucrumIndustriaeDePecunia : Prop
  teneturRestituereFructusReiNonConsumptibilis : Prop

  inducereAdUsuramLicitum                    : Prop
  utiMalitiaUsurariiAdBonumFinemLicitum      : Prop
  mutuumSubUsuraLicitumSimpliciter           : Prop
  mutuumSubUsuraLicitumPerAccidens          : Prop
  causalitasCooperatioMutuumSubUsura         : CausalitasModus

  -- Quaestio 79 (De partibus quasi integralibus iustitiae, aa. 1-4)
  declinareEtFacereSuntPartesQuasiIntegrales : Prop
  facereBonumConstituitAequalitatem          : Prop
  declinareAMaloConservatAequalitatem        : Prop
  declinareEtFacereSuntPartesSubiectivae     : Prop

  transgressioEstContraPraeceptumNegativum   : Prop
  transgressioFormaliterEstSpecialePeccatum  : Prop
  transgressioMaterialiterCommunisPeccatis   : Prop
  transgressioOpponiturPraeceptoAffirmativo  : Prop

  omissioEstPraetermissioBoniDebiti          : Prop
  omissioEstSpecialePeccatumOppositumIustitiae : Prop
  omissioDistinctaATransgressione            : Prop
  omissioRequiratActumEssentialem            : Prop
  omissioSemperPeccatumSineVoluntate         : Prop

  modusOppositionisTransgressionis           : ModusOppositionisAdVirtutem
  modusOppositionisOmissionis                : ModusOppositionisAdVirtutem
  transgressioSimpliciterGraviorOmissione    : Prop
  omissioSimpliciterGraviorTransgressione    : Prop
  aliquaOmissioGraviorAliquaTransgressione   : Prop

  -- Quaestio 80 (De partibus potentialibus iustitiae, a. 1)
  virtutesAnnexaeConveniuntAdAlterum         : Prop
  virtutesAnnexaeDeficiuntAPerfectaIustitia  : Prop
  enumeratioTulliiConveniens                 : Prop
  causaDefectusAnnexae                       : VirtusAnnexaIustitiae → CausaDefectusAnnexaeIustitiae
  religioPietasObservantiaDeficiuntAequalitate : Prop
  veritasGratiaVindicatioDeficiuntDebitoLegali : Prop
  virtutesAnnexaeAequanturPerfectaeIustitiae : Prop

  -- Quaestio 81 (De religione, aa. 1-8)
  religioProprieOrdinatAdSolumDeum           : Prop
  actusAliarumVirtutumImperanturAReligione   : Prop
  religioElicitActusAdCreaturamUtFinem       : Prop

  religioEstVirtus                           : Prop
  reddereDeoDebitumHonoremHabetRationemBoni  : Prop
  religioEstPassioSineHabituVirtutis         : Prop

  religioEstUnaVirtus                        : Prop
  ratioObiectiReligionisEstUnica             : Prop
  diversitasActuumMultiplicatReligionem      : Prop

  religioEstSpecialisVirtusDistincta         : Prop
  singularisExcellentiaDeiExigitSpecialemHonorem : Prop
  religioEstVirtusGeneralisPerPraedicationem : Prop

  religioEstVirtusMoralis                    : Prop
  religioEstVirtusTheologica                 : Prop
  deusEstFinisReligionisNonObiectumMateriale : Prop
  obiectumReligionisEstCultusDei             : Prop
  religioObservatMediumSecundumFacultatem    : Prop

  religioPraeeminetInterVirtutesMorales      : Prop
  religioPropinquiusAcceditAdDeum            : Prop
  religioEstInferiorAliisVirtutibusMoralibus : Prop

  religioHabetActusInterioresPrincipales     : Prop
  religioHabetActusExterioresSecundarios     : Prop
  mensHumanaIndigetSensibiliumManuductione   : Prop
  actusExterioresSuntPrincipalesInReligione  : Prop
  ordoActusReligionis                        : GenusActusReligionis → Prop

  religioEtSanctitasSuntIdemRe               : Prop
  religioEtSanctitasDifferuntRatione         : Prop
  religioEtSanctitasDifferuntEssentialiter   : Prop

  -- Quaestio 82 (De devotione, aa. 1-4)
  devotioEstSpecialisActusVoluntatis         : Prop
  devotioEstPromptaVoluntasAdServitiumDei    : Prop
  genusActusDevotionis                       : GenusActus
  devotioEstPassioSineVoluntate              : Prop

  devotioEstActusReligionis                  : Prop
  eiusdemVirtutisEstVelleEtPrompteVelle      : Prop
  devotioPertinetAdCaritatemNonReligionem    : Prop

  deusEstCausaExtrinsecaPrincipalisDevotionis : Prop
  meditatioEstCausaIntrinsecaDevotionis      : Prop
  duplexConsideratioExcitatDevotionem        : Prop
  meditatioSolaSineDeoSufficitAdDevotionem   : Prop

  gaudiumSpiritualeEstEffectusPrincipalisPerSe : Prop
  tristitiaSecundumDeumEstEffectusPerAccidens : Prop
  modusEffectusGaudiiDevotionis              : CausalitasModus
  modusEffectusTristitiaeDevotionis          : CausalitasModus
  tristitiaEstEffectusPrincipalisPerSe       : Prop

  -- Many-to-many Disputatio resolution topology (2 non-bijective articles: q79.a3, q81.a1)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (All 21 Articles) -/

/-- Bijective Disputatio predicate for `II-II.q78.a1` (7 OBJ, 1 SC, 7 RES). -/
def disputatio_q78_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q78_a1 ∧
  M.numObiectiones id_II_II_q78_a1 = 7 ∧
  M.numSedContra id_II_II_q78_a1 = 1 ∧
  M.numResponsiones id_II_II_q78_a1 = 7 ∧
  M.resolvit id_II_II_q78_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q78_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q78_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q78_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q78_a1 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q78_a1 6 6 .refutedPremise ∧
  M.resolvit id_II_II_q78_a1 7 7 .distinguishedSecundumQuid

/-- Bijective Disputatio predicate for `II-II.q78.a2` (7 OBJ, 1 SC, 7 RES). -/
def disputatio_q78_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q78_a2 ∧
  M.numObiectiones id_II_II_q78_a2 = 7 ∧
  M.numSedContra id_II_II_q78_a2 = 1 ∧
  M.numResponsiones id_II_II_q78_a2 = 7 ∧
  M.resolvit id_II_II_q78_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q78_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q78_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q78_a2 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q78_a2 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q78_a2 6 6 .refutedPremise ∧
  M.resolvit id_II_II_q78_a2 7 7 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q78.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q78_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q78_a3 ∧
  M.numObiectiones id_II_II_q78_a3 = 3 ∧
  M.numSedContra id_II_II_q78_a3 = 1 ∧
  M.numResponsiones id_II_II_q78_a3 = 3 ∧
  M.resolvit id_II_II_q78_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q78_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q78_a3 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q78.a4` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q78_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q78_a4 ∧
  M.numObiectiones id_II_II_q78_a4 = 3 ∧
  M.numSedContra id_II_II_q78_a4 = 1 ∧
  M.numResponsiones id_II_II_q78_a4 = 3 ∧
  M.resolvit id_II_II_q78_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q78_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q78_a4 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q79.a1` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q79_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q79_a1 ∧
  M.numObiectiones id_II_II_q79_a1 = 3 ∧
  M.numSedContra id_II_II_q79_a1 = 1 ∧
  M.numResponsiones id_II_II_q79_a1 = 3 ∧
  M.resolvit id_II_II_q79_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q79_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q79_a1 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q79.a2` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q79_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q79_a2 ∧
  M.numObiectiones id_II_II_q79_a2 = 3 ∧
  M.numSedContra id_II_II_q79_a2 = 1 ∧
  M.numResponsiones id_II_II_q79_a2 = 3 ∧
  M.resolvit id_II_II_q79_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q79_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q79_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q79.a3` (4 OBJ, 1 SC, 4 RES; DirectResp OBJ_1, RES_1->OBJ_2, RES_2->OBJ_2, RES_3->OBJ_3, RES_4->OBJ_4). -/
def disputatio_q79_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q79_a3 ∧
  M.numObiectiones id_II_II_q79_a3 = 4 ∧
  M.numSedContra id_II_II_q79_a3 = 1 ∧
  M.numResponsiones id_II_II_q79_a3 = 4 ∧
  M.directeResponsus id_II_II_q79_a3 1 ∧
  M.resolvit id_II_II_q79_a3 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q79_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q79_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q79_a3 4 4 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q79.a4` (4 OBJ, 1 SC, 4 RES). -/
def disputatio_q79_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q79_a4 ∧
  M.numObiectiones id_II_II_q79_a4 = 4 ∧
  M.numSedContra id_II_II_q79_a4 = 1 ∧
  M.numResponsiones id_II_II_q79_a4 = 4 ∧
  M.resolvit id_II_II_q79_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q79_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q79_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q79_a4 4 4 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q80.a1` (5 OBJ, 0 SC, 5 RES). -/
def disputatio_q80_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q80_a1 ∧
  M.numObiectiones id_II_II_q80_a1 = 5 ∧
  M.numSedContra id_II_II_q80_a1 = 0 ∧
  M.numResponsiones id_II_II_q80_a1 = 5 ∧
  M.resolvit id_II_II_q80_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q80_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q80_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q80_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q80_a1 5 5 .refutedPremise

/-- Non-bijective many-to-many Disputatio predicate for `II-II.q81.a1` (5 OBJ, 1 SC, 5 RES; RES_5 jointly targets OBJ_1..OBJ_5). -/
def disputatio_q81_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q81_a1 ∧
  M.numObiectiones id_II_II_q81_a1 = 5 ∧
  M.numSedContra id_II_II_q81_a1 = 1 ∧
  M.numResponsiones id_II_II_q81_a1 = 5 ∧
  M.resolvit id_II_II_q81_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q81_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q81_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q81_a1 5 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a1 5 2 .refutedPremise ∧
  M.resolvit id_II_II_q81_a1 5 3 .refutedPremise ∧
  M.resolvit id_II_II_q81_a1 5 4 .refutedPremise ∧
  M.resolvit id_II_II_q81_a1 5 5 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q81.a2` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q81_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a2 ∧
  M.numObiectiones id_II_II_q81_a2 = 3 ∧
  M.numSedContra id_II_II_q81_a2 = 1 ∧
  M.numResponsiones id_II_II_q81_a2 = 3 ∧
  M.resolvit id_II_II_q81_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q81_a2 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q81.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q81_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a3 ∧
  M.numObiectiones id_II_II_q81_a3 = 3 ∧
  M.numSedContra id_II_II_q81_a3 = 1 ∧
  M.numResponsiones id_II_II_q81_a3 = 3 ∧
  M.resolvit id_II_II_q81_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q81_a3 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q81.a4` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q81_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a4 ∧
  M.numObiectiones id_II_II_q81_a4 = 3 ∧
  M.numSedContra id_II_II_q81_a4 = 1 ∧
  M.numResponsiones id_II_II_q81_a4 = 3 ∧
  M.resolvit id_II_II_q81_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q81_a4 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q81.a5` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q81_a5 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a5 ∧
  M.numObiectiones id_II_II_q81_a5 = 3 ∧
  M.numSedContra id_II_II_q81_a5 = 1 ∧
  M.numResponsiones id_II_II_q81_a5 = 3 ∧
  M.resolvit id_II_II_q81_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q81_a5 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q81.a6` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q81_a6 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a6 ∧
  M.numObiectiones id_II_II_q81_a6 = 3 ∧
  M.numSedContra id_II_II_q81_a6 = 1 ∧
  M.numResponsiones id_II_II_q81_a6 = 3 ∧
  M.resolvit id_II_II_q81_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q81_a6 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q81.a7` (3 OBJ, 1 SC, 3 RES; all distinguished secundum quid). -/
def disputatio_q81_a7 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a7 ∧
  M.numObiectiones id_II_II_q81_a7 = 3 ∧
  M.numSedContra id_II_II_q81_a7 = 1 ∧
  M.numResponsiones id_II_II_q81_a7 = 3 ∧
  M.resolvit id_II_II_q81_a7 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q81_a7 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q81_a7 3 3 .distinguishedSecundumQuid

/-- Bijective Disputatio predicate for `II-II.q81.a8` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q81_a8 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a8 ∧
  M.numObiectiones id_II_II_q81_a8 = 3 ∧
  M.numSedContra id_II_II_q81_a8 = 1 ∧
  M.numResponsiones id_II_II_q81_a8 = 3 ∧
  M.resolvit id_II_II_q81_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q81_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q81_a8 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q82.a1` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q82_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q82_a1 ∧
  M.numObiectiones id_II_II_q82_a1 = 3 ∧
  M.numSedContra id_II_II_q82_a1 = 1 ∧
  M.numResponsiones id_II_II_q82_a1 = 3 ∧
  M.resolvit id_II_II_q82_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q82_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q82_a1 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q82.a2` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q82_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q82_a2 ∧
  M.numObiectiones id_II_II_q82_a2 = 3 ∧
  M.numSedContra id_II_II_q82_a2 = 1 ∧
  M.numResponsiones id_II_II_q82_a2 = 3 ∧
  M.resolvit id_II_II_q82_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q82_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q82_a2 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q82.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q82_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q82_a3 ∧
  M.numObiectiones id_II_II_q82_a3 = 3 ∧
  M.numSedContra id_II_II_q82_a3 = 1 ∧
  M.numResponsiones id_II_II_q82_a3 = 3 ∧
  M.resolvit id_II_II_q82_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q82_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q82_a3 3 3 .refutedPremise

/-- Bijective Disputatio predicate for `II-II.q82.a4` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q82_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q82_a4 ∧
  M.numObiectiones id_II_II_q82_a4 = 3 ∧
  M.numSedContra id_II_II_q82_a4 = 1 ∧
  M.numResponsiones id_II_II_q82_a4 = 3 ∧
  M.resolvit id_II_II_q82_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q82_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q82_a4 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-0781..IP-0785`). -/
def implicitPremisesBundle (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.ip.ip_0781_consumptibilium_usus_et_pecuniae_teleologia ∧
  M.ip.ip_0782_partes_integrales_omissio_et_cooperatio ∧
  M.ip.ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti ∧
  M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
  M.ip.ip_0785_mediatio_sensibilis_et_devotio_voluntatis

/-- `II-II.q78.a1` clause: usury is unjust *secundum se* because money's principal use is consumption in exchange. -/
def clause_q78_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.usuraEstSecundumSeIniusta ∧
  M.ususConsumptibiliumEstIpsorumConsumptio ∧
  M.ususPecuniaePrincipalisEstInCommutatione ∧
  ¬ M.ususEtDominiumConsumptibiliumSeparabilia ∧
  M.mediumUsuraeViolatMediumRei ∧
  M.mediumIustitiaeInUsura = .mediumRei ∧
  M.genusReiPecuniae = .resConsumptibilisUsu ∧
  M.genusReiDomus = .resNonConsumptibilisUsu ∧
  M.teneturRestituereUsuram ∧
  disputatio_q78_a1 M

/-- `II-II.q78.a2` clause: exacting any money-measurable consideration by pact is usurious; gratuitous gifts, benevolence, and compensation for actual emergent loss remain lawful, whereas selling probable foregone gain not yet possessed is unlawful (`ad 1`). -/
def clause_q78_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.recompensatioMensurabilisExPactoIllicita ∧
  M.donumGratuitumSineObligationeLicitum ∧
  M.recompensatioBenevolentiaeLicita ∧
  ¬ M.licetExigerePretiumPecuniaeExPacto ∧
  ¬ M.recompensatioMutuiLicita .pretiumPecuniaMensurabileExPacto ∧
  M.recompensatioMutuiLicita .donumGratuitumSineObligatione ∧
  M.recompensatioMutuiLicita .benevolentiaNonMensurabilisPecunia ∧
  M.compensatioDamniEmergentisLicita ∧
  ¬ M.pactumDeLucroCessanteLicitum ∧
  disputatio_q78_a2 M

/-- `II-II.q78.a3` clause: usurious principal must be restored, not profits gained by human industry from consumptible money. -/
def clause_q78_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.teneturRestituereSortemUsurariam ∧
  M.lucrumExPecuniaEstFructusIndustriae ∧
  ¬ M.teneturRestituereLucrumIndustriaeDePecunia ∧
  M.teneturRestituereFructusReiNonConsumptibilis ∧
  disputatio_q78_a3 M

/-- `II-II.q78.a4` clause: inducing usury is never lawful; borrowing at usury from a ready usurer is lawful *secundum quid* / *per accidens* for a good end. -/
def clause_q78_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.inducereAdUsuramLicitum ∧
  M.utiMalitiaUsurariiAdBonumFinemLicitum ∧
  ¬ M.mutuumSubUsuraLicitumSimpliciter ∧
  M.mutuumSubUsuraLicitumPerAccidens ∧
  M.causalitasCooperatioMutuumSubUsura = .perAccidens ∧
  ¬ M.qualMutuumSubUsura.simpliciter ratio_MutuumSubUsura ∧
  M.qualMutuumSubUsura.secundumQuid .perAccidens ratio_MutuumSubUsura ∧
  disputatio_q78_a4 M

/-- `II-II.q79.a1` clause: declining from evil and doing good are quasi-integral parts of justice. -/
def clause_q79_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.declinareEtFacereSuntPartesQuasiIntegrales ∧
  M.facereBonumConstituitAequalitatem ∧
  M.declinareAMaloConservatAequalitatem ∧
  ¬ M.declinareEtFacereSuntPartesSubiectivae ∧
  disputatio_q79_a1 M

/-- `II-II.q79.a2` clause: transgression formally considered against a negative precept is a special sin. -/
def clause_q79_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  estLexVera M.lexPraecepti ∧
  M.lexPraecepti.praecipit ratio_PraeceptumNegativum ∧
  M.transgressioEstContraPraeceptumNegativum ∧
  M.transgressioFormaliterEstSpecialePeccatum ∧
  M.transgressioMaterialiterCommunisPeccatis ∧
  ¬ M.transgressioOpponiturPraeceptoAffirmativo ∧
  disputatio_q79_a2 M

/-- `II-II.q79.a3` clause: omission of a due good is a special sin opposed to justice and distinct from transgression (non-bijective Disputatio). -/
def clause_q79_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.omissioEstPraetermissioBoniDebiti ∧
  M.omissioEstSpecialePeccatumOppositumIustitiae ∧
  M.omissioDistinctaATransgressione ∧
  ¬ M.omissioRequiratActumEssentialem ∧
  ¬ M.omissioSemperPeccatumSineVoluntate ∧
  disputatio_q79_a3 M

/-- `II-II.q79.a4` clause: transgression by contrariety is *simpliciter* graver than omission by negation. -/
def clause_q79_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.modusOppositionisTransgressionis = .contrarietasActuiVirtutis ∧
  M.modusOppositionisOmissionis = .negatioActusVirtutis ∧
  M.transgressioSimpliciterGraviorOmissione ∧
  ¬ M.omissioSimpliciterGraviorTransgressione ∧
  M.aliquaOmissioGraviorAliquaTransgressione ∧
  M.qualGraviorTransgressio.simpliciter .transgressioVsOmissio ∧
  ¬ M.qualGraviorTransgressio.simpliciter .omissioParticularis ∧
  M.qualGraviorTransgressio.secundumQuid ratio_CasusGraviorParticularis .omissioParticularis ∧
  disputatio_q79_a4 M

/-- `II-II.q80.a1` clause: annexed virtues agree *ad alterum* while falling short by equality or legal debt. -/
def clause_q80_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.virtutesAnnexaeConveniuntAdAlterum ∧
  M.virtutesAnnexaeDeficiuntAPerfectaIustitia ∧
  M.ordoModalis.conveniens M.enumeratioTulliiConveniens ∧
  M.enumeratioTulliiConveniens ∧
  M.causaDefectusAnnexae .religio = .defectusAequalitatis ∧
  M.causaDefectusAnnexae .pietas = .defectusAequalitatis ∧
  M.causaDefectusAnnexae .observantia = .defectusAequalitatis ∧
  M.causaDefectusAnnexae .veritas = .defectusDebitiLegalisNecessariumHonestati ∧
  M.causaDefectusAnnexae .gratia = .defectusDebitiLegalisNecessariumHonestati ∧
  M.causaDefectusAnnexae .vindicatio = .defectusDebitiLegalisNecessariumHonestati ∧
  M.causaDefectusAnnexae .liberalitas = .defectusDebitiLegalisAdMaioremHonestatem ∧
  M.causaDefectusAnnexae .affabilitas = .defectusDebitiLegalisAdMaioremHonestatem ∧
  M.religioPietasObservantiaDeficiuntAequalitate ∧
  M.veritasGratiaVindicatioDeficiuntDebitoLegali ∧
  ¬ M.virtutesAnnexaeAequanturPerfectaeIustitiae ∧
  disputatio_q80_a1 M

/-- `II-II.q81.a1` clause: religion properly directs man to God alone (non-bijective Disputatio). -/
def clause_q81_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioProprieOrdinatAdSolumDeum ∧
  M.actusAliarumVirtutumImperanturAReligione ∧
  ¬ M.religioElicitActusAdCreaturamUtFinem ∧
  disputatio_q81_a1 M

/-- `II-II.q81.a2` clause: religion is a virtue because rendering due honor to God has the aspect of good. -/
def clause_q81_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioEstVirtus ∧
  M.reddereDeoDebitumHonoremHabetRationemBoni ∧
  ¬ M.religioEstPassioSineHabituVirtutis ∧
  disputatio_q81_a2 M

/-- `II-II.q81.a3` clause: religion is one virtue under the single formal aspect of God as first principle of creation and government. -/
def clause_q81_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioEstUnaVirtus ∧
  M.ratioObiectiReligionisEstUnica ∧
  ¬ M.diversitasActuumMultiplicatReligionem ∧
  disputatio_q81_a3 M

/-- `II-II.q81.a4` clause: religion is a special virtue distinct from all others by God's singular excellence. -/
def clause_q81_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioEstSpecialisVirtusDistincta ∧
  M.singularisExcellentiaDeiExigitSpecialemHonorem ∧
  ¬ M.religioEstVirtusGeneralisPerPraedicationem ∧
  disputatio_q81_a4 M

/-- `II-II.q81.a5` clause: religion is a moral virtue, not a theological virtue, because its immediate object is worship ordered to God as end. -/
def clause_q81_a5 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioEstVirtusMoralis ∧
  ¬ M.religioEstVirtusTheologica ∧
  M.deusEstFinisReligionisNonObiectumMateriale ∧
  M.obiectumReligionisEstCultusDei ∧
  M.religioObservatMediumSecundumFacultatem ∧
  disputatio_q81_a5 M

/-- `II-II.q81.a6` clause: religion excels all other moral virtues by ordering directly to God's honor. -/
def clause_q81_a6 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioPraeeminetInterVirtutesMorales ∧
  M.religioPropinquiusAcceditAdDeum ∧
  ¬ M.religioEstInferiorAliisVirtutibusMoralibus ∧
  disputatio_q81_a6 M

/-- `II-II.q81.a7` clause: religion has principal interior acts and secondary exterior acts guiding the embodied mind through sensible signs. -/
def clause_q81_a7 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioHabetActusInterioresPrincipales ∧
  M.religioHabetActusExterioresSecundarios ∧
  M.mensHumanaIndigetSensibiliumManuductione ∧
  ¬ M.actusExterioresSuntPrincipalesInReligione ∧
  M.ordoActusReligionis .actusInteriorPrincipalis ∧
  M.ordoActusReligionis .actusExteriorSecundariusSignum ∧
  disputatio_q81_a7 M

/-- `II-II.q81.a8` clause: religion and sanctity are *idem re* and differ only *ratione*. -/
def clause_q81_a8 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioEtSanctitasSuntIdemRe ∧
  M.religioEtSanctitasDifferuntRatione ∧
  ¬ M.religioEtSanctitasDifferuntEssentialiter ∧
  M.distReligioEtSanctitas.idemRe ratio_Religio ratio_Sanctitas ∧
  M.distReligioEtSanctitas.differensRatione ratio_Religio ratio_Sanctitas ∧
  disputatio_q81_a8 M

/-- `II-II.q82.a1` clause: devotion is a special act of the will surrendering oneself readily to God's service. -/
def clause_q82_a1 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.devotioEstSpecialisActusVoluntatis ∧
  M.devotioEstPromptaVoluntasAdServitiumDei ∧
  M.genusActusDevotionis = .actusHumanus ∧
  ¬ M.devotioEstPassioSineVoluntate ∧
  disputatio_q82_a1 M

/-- `II-II.q82.a2` clause: devotion is an act of the virtue of religion. -/
def clause_q82_a2 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.devotioEstActusReligionis ∧
  M.eiusdemVirtutisEstVelleEtPrompteVelle ∧
  ¬ M.devotioPertinetAdCaritatemNonReligionem ∧
  disputatio_q82_a2 M

/-- `II-II.q82.a3` clause: God is the extrinsic chief cause of devotion, and meditation/contemplation is its intrinsic cause. -/
def clause_q82_a3 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.deusEstCausaExtrinsecaPrincipalisDevotionis ∧
  M.meditatioEstCausaIntrinsecaDevotionis ∧
  M.duplexConsideratioExcitatDevotionem ∧
  ¬ M.meditatioSolaSineDeoSufficitAdDevotionem ∧
  disputatio_q82_a3 M

/-- `II-II.q82.a4` clause: spiritual joy is the direct *per se* effect of devotion, whereas godly sorrow is secondary *per accidens*. -/
def clause_q82_a4 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.gaudiumSpiritualeEstEffectusPrincipalisPerSe ∧
  M.tristitiaSecundumDeumEstEffectusPerAccidens ∧
  M.modusEffectusGaudiiDevotionis = .perSe ∧
  M.modusEffectusTristitiaeDevotionis = .perAccidens ∧
  ¬ M.tristitiaEstEffectusPrincipalisPerSe ∧
  disputatio_q82_a4 M

/-- Question 78 sub-conjunction (`II-II.q78.a1` – `II-II.q78.a4`). -/
def RespondeoBodyQ78 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  clause_q78_a1 M ∧ clause_q78_a2 M ∧ clause_q78_a3 M ∧ clause_q78_a4 M

/-- Question 79 sub-conjunction (`II-II.q79.a1` – `II-II.q79.a4`). -/
def RespondeoBodyQ79 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  clause_q79_a1 M ∧ clause_q79_a2 M ∧ clause_q79_a3 M ∧ clause_q79_a4 M

/-- Question 80 sub-conjunction (`II-II.q80.a1`). -/
def RespondeoBodyQ80 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  clause_q80_a1 M

/-- Question 81 sub-conjunction (`II-II.q81.a1` – `II-II.q81.a8`). -/
def RespondeoBodyQ81 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  clause_q81_a1 M ∧ clause_q81_a2 M ∧ clause_q81_a3 M ∧ clause_q81_a4 M ∧
  clause_q81_a5 M ∧ clause_q81_a6 M ∧ clause_q81_a7 M ∧ clause_q81_a8 M

/-- Question 82 sub-conjunction (`II-II.q82.a1` – `II-II.q82.a4`). -/
def RespondeoBodyQ82 (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  clause_q82_a1 M ∧ clause_q82_a2 M ∧ clause_q82_a3 M ∧ clause_q82_a4 M

/--
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Usura", "Transgressio", "Omissio", "Religio", "Sanctitas", "Devotio"]
@english_summary "Restrictive conjunction encoding Aquinas's core doctrinal theses across all 21 articles of ST II-II qq. 78-82 together with explicit ImplicitPremises (IP-0781..IP-0785) and full Disputatio soundness (including non-bijective II-II.q79.a3 and II-II.q81.a1). Negating any single conjunct yields a counterfeit-satisfiable mutant."
-/
def RespondeoBody (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  implicitPremisesBundle M ∧
  RespondeoBodyQ78 M ∧
  RespondeoBodyQ79 M ∧
  RespondeoBodyQ80 M ∧
  RespondeoBodyQ81 M ∧
  RespondeoBodyQ82 M

/-! ### Per-Article Adjudicated Theorems (All 21 Articles) -/

/--
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usura", "Mutuum", "Iustitia", "MediumRei", "SecundumSe"]
@english_summary "To take usury for money lent is unjust secundum se because money's principal use is its consumption in exchange, so use and ownership cannot be sold separately without violating justice's medium rei (IP-0781)."
-/
theorem thm_II_II_q78_a1 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0781_consumptibilium_usus_et_pecuniae_teleologia ∧
    M.usuraEstSecundumSeIniusta ∧
    M.ususConsumptibiliumEstIpsorumConsumptio ∧
    M.ususPecuniaePrincipalisEstInCommutatione ∧
    ¬ M.ususEtDominiumConsumptibiliumSeparabilia ∧
    M.mediumUsuraeViolatMediumRei ∧
    M.mediumIustitiaeInUsura = .mediumRei ∧
    M.mediumIustitiaeInUsura ≠ .mediumRationis ∧
    M.genusReiPecuniae ≠ M.genusReiDomus ∧
    M.teneturRestituereUsuram ∧
    disputatio_q78_a1 M := by
  rcases hB with ⟨⟨hIP, _⟩, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hIniust, hCons, hComm, hNonSep, hViolat, hMed, hPec, hDom, hRest, hDisp⟩
  refine ⟨hIP, hIniust, hCons, hComm, hNonSep, hViolat, hMed, ?_, ?_, hRest, hDisp⟩
  · rw [hMed]; decide
  · rw [hPec, hDom]; decide

/--
@provenance st_id="II-II.q78.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usura", "Mutuum", "Iustitia"]
@english_summary "It is unlawful by tacit or express agreement to exact any consideration whose value can be measured by money for a loan, though gratuitous gifts without obligation, non-pecuniary benevolence, and compensation for actual emergent loss remain lawful; contracting to sell unpossessed probable foregone gain (lucrum cessans) is unlawful (ad 1, IP-0781)."
-/
theorem thm_II_II_q78_a2 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0781_consumptibilium_usus_et_pecuniae_teleologia ∧
    M.recompensatioMensurabilisExPactoIllicita ∧
    M.donumGratuitumSineObligationeLicitum ∧
    M.recompensatioBenevolentiaeLicita ∧
    ¬ M.licetExigerePretiumPecuniaeExPacto ∧
    ¬ M.recompensatioMutuiLicita .pretiumPecuniaMensurabileExPacto ∧
    M.recompensatioMutuiLicita .donumGratuitumSineObligatione ∧
    M.recompensatioMutuiLicita .benevolentiaNonMensurabilisPecunia ∧
    M.compensatioDamniEmergentisLicita ∧
    ¬ M.pactumDeLucroCessanteLicitum ∧
    disputatio_q78_a2 M := by
  rcases hB with ⟨⟨hIP, _⟩, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hIll, hGrat, hBen, hNonEx, hNonP, hLicG, hLicB, hDamnum, hNonLucrum, hDisp⟩
  exact ⟨hIP, hIll, hGrat, hBen, hNonEx, hNonP, hLicG, hLicB, hDamnum, hNonLucrum, hDisp⟩

/--
@provenance st_id="II-II.q78.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usura", "Mutuum", "Iustitia"]
@english_summary "A usurer must restore the extorted consumptible principal (and fruits of extorted non-consumptibles like land or houses), but is not bound to restore profits acquired by his own industry with usurious money (IP-0781)."
-/
theorem thm_II_II_q78_a3 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0781_consumptibilium_usus_et_pecuniae_teleologia ∧
    M.teneturRestituereSortemUsurariam ∧
    M.lucrumExPecuniaEstFructusIndustriae ∧
    ¬ M.teneturRestituereLucrumIndustriaeDePecunia ∧
    M.teneturRestituereFructusReiNonConsumptibilis ∧
    disputatio_q78_a3 M := by
  rcases hB with ⟨⟨hIP, _⟩, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hSors, hInd, hNonLuc, hFruct, hDisp⟩
  exact ⟨hIP, hSors, hInd, hNonLuc, hFruct, hDisp⟩

/--
@provenance st_id="II-II.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mutuum", "Usura", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "It is never lawful to induce a lender to commit usury, yet borrowing under usury from an already willing professional usurer for a good end is lawful secundum quid / per accidens (IP-0782)."
-/
theorem thm_II_II_q78_a4 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0782_partes_integrales_omissio_et_cooperatio ∧
    ¬ M.inducereAdUsuramLicitum ∧
    M.utiMalitiaUsurariiAdBonumFinemLicitum ∧
    ¬ M.mutuumSubUsuraLicitumSimpliciter ∧
    M.mutuumSubUsuraLicitumPerAccidens ∧
    M.causalitasCooperatioMutuumSubUsura = .perAccidens ∧
    M.causalitasCooperatioMutuumSubUsura ≠ .perSe ∧
    ¬ M.qualMutuumSubUsura.simpliciter ratio_MutuumSubUsura ∧
    M.qualMutuumSubUsura.secundumQuid .perAccidens ratio_MutuumSubUsura ∧
    disputatio_q78_a4 M := by
  rcases hB with ⟨⟨_, hIP, _⟩, ⟨_, _, _, hA4⟩, _⟩
  rcases hA4 with ⟨hNonInd, hUti, hNonSimp, hPerAcc, hCaus, hQNon, hQSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualMutuumSubUsura ratio_MutuumSubUsura .perAccidens hQNon hQSec
  refine ⟨hIP, hNonInd, hUti, hNonSimp, hPerAcc, hCaus, ?_, hDist.1, hDist.2, hDisp⟩
  rw [hCaus]; decide

/--
@provenance st_id="II-II.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Esse", "Ratio"]
@english_summary "Declining from evil and doing good under the aspect of what is due are quasi-integral parts of justice—doing good establishes equality and declining from evil preserves it (IP-0782)."
-/
theorem thm_II_II_q79_a1 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0782_partes_integrales_omissio_et_cooperatio ∧
    M.declinareEtFacereSuntPartesQuasiIntegrales ∧
    M.facereBonumConstituitAequalitatem ∧
    M.declinareAMaloConservatAequalitatem ∧
    ¬ M.declinareEtFacereSuntPartesSubiectivae ∧
    disputatio_q79_a1 M := by
  rcases hB with ⟨⟨_, hIP, _⟩, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hQI, hFac, hDec, hNonSub, hDisp⟩
  exact ⟨hIP, hQI, hFac, hDec, hNonSub, hDisp⟩

/--
@provenance st_id="II-II.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Transgressio", "Lex", "Ratio", "Esse"]
@english_summary "Transgression is properly acting against a negative precept; while materially common to mortal sins, formally under the aspect of contempt for a negative precept it is a special sin distinct from omission (IP-0782)."
-/
theorem thm_II_II_q79_a2 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0782_partes_integrales_omissio_et_cooperatio ∧
    estLexVera M.lexPraecepti ∧
    M.lexPraecepti.praecipit ratio_PraeceptumNegativum ∧
    M.transgressioEstContraPraeceptumNegativum ∧
    M.transgressioFormaliterEstSpecialePeccatum ∧
    M.transgressioMaterialiterCommunisPeccatis ∧
    ¬ M.transgressioOpponiturPraeceptoAffirmativo ∧
    disputatio_q79_a2 M := by
  rcases hB with ⟨⟨_, hIP, _⟩, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hLex, hPraec, hNeg, hForm, hMat, hNonAff, hDisp⟩
  exact ⟨hIP, hLex, hPraec, hNeg, hForm, hMat, hNonAff, hDisp⟩

/--
@provenance st_id="II-II.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Omissio", "Transgressio", "Iustitia", "Virtus"]
@english_summary "Omission is the voluntary non-fulfilment of a due good (sub ratione debiti) and is therefore a special sin opposed to justice and distinct from transgression, with non-bijective Disputatio structure (DirectResp OBJ_1) (IP-0782)."
-/
theorem thm_II_II_q79_a3 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0782_partes_integrales_omissio_et_cooperatio ∧
    M.omissioEstPraetermissioBoniDebiti ∧
    M.omissioEstSpecialePeccatumOppositumIustitiae ∧
    M.omissioDistinctaATransgressione ∧
    ¬ M.omissioRequiratActumEssentialem ∧
    ¬ M.omissioSemperPeccatumSineVoluntate ∧
    M.estArticulusNonBijectivus id_II_II_q79_a3 ∧
    M.directeResponsus id_II_II_q79_a3 1 ∧
    disputatio_q79_a3 M := by
  rcases hB with ⟨⟨_, hIP, _⟩, _, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hPraet, hSpec, hDist, hNonAct, hNonInv, hDisp⟩
  exact ⟨hIP, hPraet, hSpec, hDist, hNonAct, hNonInv, hDisp.1, hDisp.2.2.2.2.1, hDisp⟩

/--
@provenance st_id="II-II.q79.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Transgressio", "Omissio", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Transgression is simpliciter graver than omission because contrariety removes further from virtue than simple negation, although secundum quid a particular omission may exceed a particular transgression (IP-0782)."
-/
theorem thm_II_II_q79_a4 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0782_partes_integrales_omissio_et_cooperatio ∧
    M.modusOppositionisTransgressionis = .contrarietasActuiVirtutis ∧
    M.modusOppositionisOmissionis = .negatioActusVirtutis ∧
    M.modusOppositionisTransgressionis ≠ M.modusOppositionisOmissionis ∧
    M.transgressioSimpliciterGraviorOmissione ∧
    ¬ M.omissioSimpliciterGraviorTransgressione ∧
    M.aliquaOmissioGraviorAliquaTransgressione ∧
    M.qualGraviorTransgressio.simpliciter .transgressioVsOmissio ∧
    ¬ M.qualGraviorTransgressio.simpliciter .omissioParticularis ∧
    M.qualGraviorTransgressio.secundumQuid ratio_CasusGraviorParticularis .omissioParticularis ∧
    disputatio_q79_a4 M := by
  rcases hB with ⟨⟨_, hIP, _⟩, _, ⟨_, _, _, hA4⟩, _⟩
  rcases hA4 with ⟨hModT, hModO, hTSimp, hNonOSimp, hAliq, hQSimp, hQNon, hQSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualGraviorTransgressio .omissioParticularis ratio_CasusGraviorParticularis hQNon hQSec
  refine ⟨hIP, hModT, hModO, ?_, hTSimp, hNonOSimp, hAliq, hQSimp, hDist.1, hDist.2, hDisp⟩
  rw [hModT, hModO]; decide

/--
@provenance st_id="II-II.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Religio", "Gratia", "Conveniens"]
@english_summary "Virtues annexed to justice agree in being directed ad alterum while falling short of perfect justice either by defect of equality (religio, pietas, observantia) or by defect of legal debt (veritas, gratia, vindicatio, liberalitas, affabilitas) (IP-0783)."
-/
theorem thm_II_II_q80_a1 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti ∧
    M.virtutesAnnexaeConveniuntAdAlterum ∧
    M.virtutesAnnexaeDeficiuntAPerfectaIustitia ∧
    M.ordoModalis.conveniens M.enumeratioTulliiConveniens ∧
    M.causaDefectusAnnexae .religio = .defectusAequalitatis ∧
    M.causaDefectusAnnexae .veritas = .defectusDebitiLegalisNecessariumHonestati ∧
    M.causaDefectusAnnexae .liberalitas = .defectusDebitiLegalisAdMaioremHonestatem ∧
    M.religioPietasObservantiaDeficiuntAequalitate ∧
    M.veritasGratiaVindicatioDeficiuntDebitoLegali ∧
    ¬ M.virtutesAnnexaeAequanturPerfectaeIustitiae ∧
    M.numSedContra id_II_II_q80_a1 = 0 ∧
    disputatio_q80_a1 M := by
  rcases hB with ⟨⟨_, _, hIP, _⟩, _, _, hA1, _⟩
  rcases hA1 with ⟨hConv, hDef, hModC, _, hRel, _, _, hVer, _, _, hLib, _, hRPO, hVGV, hNonEq, hDisp⟩
  exact ⟨hIP, hConv, hDef, hModC, hRel, hVer, hLib, hRPO, hVGV, hNonEq, hDisp.2.2.1, hDisp⟩

/--
@provenance st_id="II-II.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "UltimusFinis", "Electio", "Ratio"]
@english_summary "Religion properly denotes a relation to God alone as unfailing principle and last end, commanding acts of other virtues toward neighbor while eliciting worship solely for God, with non-bijective many-to-many Disputatio (RES_5 -> OBJ_1..5) (IP-0784)."
-/
theorem thm_II_II_q81_a1 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    M.religioProprieOrdinatAdSolumDeum ∧
    M.actusAliarumVirtutumImperanturAReligione ∧
    ¬ M.religioElicitActusAdCreaturamUtFinem ∧
    M.estArticulusNonBijectivus id_II_II_q81_a1 ∧
    M.resolvit id_II_II_q81_a1 5 1 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 5 5 .refutedPremise ∧
    disputatio_q81_a1 M := by
  rcases hB with ⟨⟨_, _, _, hIP, _⟩, _, _, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hSol, hImp, hNonCr, hDisp⟩
  exact ⟨hIP, hSol, hImp, hNonCr, hDisp.1, hDisp.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2, hDisp⟩

/--
@provenance st_id="II-II.q81.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "Virtus", "Iustitia"]
@english_summary "Religion is a virtue because rendering due honor to God places man in fitting order and proportion to God, which belongs to the essence of good and virtue (IP-0784)."
-/
theorem thm_II_II_q81_a2 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    M.religioEstVirtus ∧
    M.reddereDeoDebitumHonoremHabetRationemBoni ∧
    ¬ M.religioEstPassioSineHabituVirtutis ∧
    disputatio_q81_a2 M := by
  rcases hB with ⟨⟨_, _, _, hIP, _⟩, _, _, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hV, hBon, hNonP, hDisp⟩
  exact ⟨hIP, hV, hBon, hNonP, hDisp⟩

/--
@provenance st_id="II-II.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "Virtus", "Habitus", "Ratio"]
@english_summary "Religion is one single virtue because habits are specified by the formal aspect of their object, and religion shows reverence to one God under one aspect as first principle of creation and governance (IP-0784)."
-/
theorem thm_II_II_q81_a3 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    M.religioEstUnaVirtus ∧
    M.ratioObiectiReligionisEstUnica ∧
    ¬ M.diversitasActuumMultiplicatReligionem ∧
    disputatio_q81_a3 M := by
  rcases hB with ⟨⟨_, _, _, hIP, _⟩, _, _, _, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hUna, hRat, hNonM, hDisp⟩
  exact ⟨hIP, hUna, hRat, hNonM, hDisp⟩

/--
@provenance st_id="II-II.q81.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "Virtus", "Ratio"]
@english_summary "Religion is a special virtue distinct from all other virtues because God's infinite singular excellence demands a special kind of honor and worship (IP-0784)."
-/
theorem thm_II_II_q81_a4 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    M.religioEstSpecialisVirtusDistincta ∧
    M.singularisExcellentiaDeiExigitSpecialemHonorem ∧
    ¬ M.religioEstVirtusGeneralisPerPraedicationem ∧
    disputatio_q81_a4 M := by
  rcases hB with ⟨⟨_, _, _, hIP, _⟩, _, _, _, ⟨_, _, _, hA4, _⟩, _⟩
  rcases hA4 with ⟨hSpec, hExc, hNonGen, hDisp⟩
  exact ⟨hIP, hSpec, hExc, hNonGen, hDisp⟩

/--
@provenance st_id="II-II.q81.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "VirtusTheologica", "Virtus", "UltimusFinis"]
@english_summary "Religion is a moral virtue rather than a theological virtue, because its immediate matter and object is due divine worship (cultus Dei), whereas God Himself is its end rather than its immediate object (IP-0784)."
-/
theorem thm_II_II_q81_a5 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    M.religioEstVirtusMoralis ∧
    ¬ M.religioEstVirtusTheologica ∧
    M.deusEstFinisReligionisNonObiectumMateriale ∧
    M.obiectumReligionisEstCultusDei ∧
    M.religioObservatMediumSecundumFacultatem ∧
    disputatio_q81_a5 M := by
  rcases hB with ⟨⟨_, _, _, hIP, _⟩, _, _, _, ⟨_, _, _, _, hA5, _⟩, _⟩
  rcases hA5 with ⟨hMor, hNonTh, hFin, hOb, hMed, hDisp⟩
  exact ⟨hIP, hMor, hNonTh, hFin, hOb, hMed, hDisp⟩

/--
@provenance st_id="II-II.q81.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "Virtus", "UltimusFinis"]
@english_summary "Religion excels and should be preferred to all other moral virtues because its actions are directly and immediately ordered to the honor of God, the ultimate end (IP-0784)."
-/
theorem thm_II_II_q81_a6 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    M.religioPraeeminetInterVirtutesMorales ∧
    M.religioPropinquiusAcceditAdDeum ∧
    ¬ M.religioEstInferiorAliisVirtutibusMoralibus ∧
    disputatio_q81_a6 M := by
  rcases hB with ⟨⟨_, _, _, hIP, _⟩, _, _, _, ⟨_, _, _, _, _, hA6, _⟩, _⟩
  rcases hA6 with ⟨hPrae, hProp, hNonInf, hDisp⟩
  exact ⟨hIP, hPrae, hProp, hNonInf, hDisp⟩

/--
@provenance st_id="II-II.q81.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "PerSe", "Ratio"]
@english_summary "Religion has principal interior acts and secondary exterior corporeal acts ordered to interior worship as signs, because the embodied human mind needs sensible guidance to be united to God (IP-0785)."
-/
theorem thm_II_II_q81_a7 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0785_mediatio_sensibilis_et_devotio_voluntatis ∧
    M.religioHabetActusInterioresPrincipales ∧
    M.religioHabetActusExterioresSecundarios ∧
    M.mensHumanaIndigetSensibiliumManuductione ∧
    ¬ M.actusExterioresSuntPrincipalesInReligione ∧
    M.ordoActusReligionis .actusInteriorPrincipalis ∧
    M.ordoActusReligionis .actusExteriorSecundariusSignum ∧
    disputatio_q81_a7 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP⟩, _, _, _, ⟨_, _, _, _, _, _, hA7, _⟩, _⟩
  rcases hA7 with ⟨hInt, hExt, hSens, hNonExtP, hOrdI, hOrdE, hDisp⟩
  exact ⟨hIP, hInt, hExt, hSens, hNonExtP, hOrdI, hOrdE, hDisp⟩

/--
@provenance st_id="II-II.q81.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "Sanctitas", "IdemRe", "DifferensRatione"]
@english_summary "Religion and sanctity are identical in reality (idem re) and differ only conceptually (differens ratione): religion directly offers divine worship, whereas sanctity refers purity and all virtuous acts to God (IP-0784)."
-/
theorem thm_II_II_q81_a8 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione ∧
    M.religioEtSanctitasSuntIdemRe ∧
    M.religioEtSanctitasDifferuntRatione ∧
    ¬ M.religioEtSanctitasDifferuntEssentialiter ∧
    M.distReligioEtSanctitas.idemRe ratio_Religio ratio_Sanctitas ∧
    M.distReligioEtSanctitas.differensRatione ratio_Religio ratio_Sanctitas ∧
    disputatio_q81_a8 M := by
  rcases hB with ⟨⟨_, _, _, hIP, _⟩, _, _, _, ⟨_, _, _, _, _, _, _, hA8⟩, _⟩
  rcases hA8 with ⟨hId, hDiff, hNonEss, hDR, hDD, hDisp⟩
  exact ⟨hIP, hId, hDiff, hNonEss, hDR, hDD, hDisp⟩

/--
@provenance st_id="II-II.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Devotio", "ActusHumanus", "Virtus"]
@english_summary "Devotion is a special deliberate act of the human will (actusHumanus), namely the prompt will to surrender oneself readily to everything pertaining to the service of God (IP-0785)."
-/
theorem thm_II_II_q82_a1 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0785_mediatio_sensibilis_et_devotio_voluntatis ∧
    M.devotioEstSpecialisActusVoluntatis ∧
    M.devotioEstPromptaVoluntasAdServitiumDei ∧
    M.genusActusDevotionis = .actusHumanus ∧
    M.genusActusDevotionis ≠ .actusHominis ∧
    ¬ M.devotioEstPassioSineVoluntate ∧
    disputatio_q82_a1 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP⟩, _, _, _, _, ⟨hA1, _⟩⟩
  rcases hA1 with ⟨hSpec, hProm, hGen, hNonPas, hDisp⟩
  refine ⟨hIP, hSpec, hProm, hGen, ?_, hNonPas, hDisp⟩
  rw [hGen]; decide

/--
@provenance st_id="II-II.q82.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Devotio", "Religio", "Virtus"]
@english_summary "Devotion is an elicited act of religion because it belongs to the same virtue both to will something and to have a ready will toward the same object (divine worship and service) (IP-0785)."
-/
theorem thm_II_II_q82_a2 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0785_mediatio_sensibilis_et_devotio_voluntatis ∧
    M.devotioEstActusReligionis ∧
    M.eiusdemVirtutisEstVelleEtPrompteVelle ∧
    ¬ M.devotioPertinetAdCaritatemNonReligionem ∧
    disputatio_q82_a2 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP⟩, _, _, _, _, ⟨_, hA2, _⟩⟩
  rcases hA2 with ⟨hAct, hEius, hNonCar, hDisp⟩
  exact ⟨hIP, hAct, hEius, hNonCar, hDisp⟩

/--
@provenance st_id="II-II.q82.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Devotio", "Ratio"]
@english_summary "God is the extrinsic and chief cause of devotion, while meditation or contemplation (on God's goodness and on human shortcomings) is the intrinsic cause on our part exciting the will's devotion (IP-0785)."
-/
theorem thm_II_II_q82_a3 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0785_mediatio_sensibilis_et_devotio_voluntatis ∧
    M.deusEstCausaExtrinsecaPrincipalisDevotionis ∧
    M.meditatioEstCausaIntrinsecaDevotionis ∧
    M.duplexConsideratioExcitatDevotionem ∧
    ¬ M.meditatioSolaSineDeoSufficitAdDevotionem ∧
    disputatio_q82_a3 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP⟩, _, _, _, _, ⟨_, _, hA3, _⟩⟩
  rcases hA3 with ⟨hDeus, hMed, hDup, hNonSol, hDisp⟩
  exact ⟨hIP, hDeus, hMed, hDup, hNonSol, hDisp⟩

/--
@provenance st_id="II-II.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Devotio", "PerSe", "PerAccidens"]
@english_summary "The direct per se and principal effect of devotion is spiritual joy of mind from contemplating God's goodness, whereas sorrow over one's own failings or absence of full vision is secondary and per accidens (IP-0785)."
-/
theorem thm_II_II_q82_a4 (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0785_mediatio_sensibilis_et_devotio_voluntatis ∧
    M.gaudiumSpiritualeEstEffectusPrincipalisPerSe ∧
    M.tristitiaSecundumDeumEstEffectusPerAccidens ∧
    M.modusEffectusGaudiiDevotionis = .perSe ∧
    M.modusEffectusTristitiaeDevotionis = .perAccidens ∧
    M.modusEffectusGaudiiDevotionis ≠ M.modusEffectusTristitiaeDevotionis ∧
    ¬ M.tristitiaEstEffectusPrincipalisPerSe ∧
    disputatio_q82_a4 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP⟩, _, _, _, _, ⟨_, _, _, hA4⟩⟩
  rcases hA4 with ⟨hGaud, hTrist, hMG, hMT, hNonTr, hDisp⟩
  refine ⟨hIP, hGaud, hTrist, hMG, hMT, ?_, hNonTr, hDisp⟩
  rw [hMG, hMT]; decide

/-! ### Explicit Non-Bijective Disputatio Landmarks -/

/--
@provenance st_id="II-II.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Omissio", "Transgressio", "Iustitia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q79.a3 certifying 4 OBJ, 1 SC, 4 RES, DirectRespondeo on OBJ_1, and RES_1 & RES_2 jointly targeting OBJ_2."
-/
theorem disputatio_II_II_q79_a3_non_bijective
    (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q79_a3 ∧
    M.numObiectiones id_II_II_q79_a3 = 4 ∧
    M.numSedContra id_II_II_q79_a3 = 1 ∧
    M.numResponsiones id_II_II_q79_a3 = 4 ∧
    M.directeResponsus id_II_II_q79_a3 1 ∧
    M.resolvit id_II_II_q79_a3 1 2 .refutedPremise ∧
    M.resolvit id_II_II_q79_a3 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q79_a3 3 3 .refutedPremise ∧
    M.resolvit id_II_II_q79_a3 4 4 .refutedPremise :=
  (thm_II_II_q79_a3 M hB).2.2.2.2.2.2.2.2

/--
@provenance st_id="II-II.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Religio", "UltimusFinis"]
@english_summary "Non-bijective many-to-many Disputatio theorem for II-II.q81.a1 certifying 5 OBJ, 1 SC, 5 RES, and RES_5 jointly resolving all five objections OBJ_1..OBJ_5."
-/
theorem disputatio_II_II_q81_a1_non_bijective
    (M : II_II_Q78_Q82_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q81_a1 ∧
    M.numObiectiones id_II_II_q81_a1 = 5 ∧
    M.numSedContra id_II_II_q81_a1 = 1 ∧
    M.numResponsiones id_II_II_q81_a1 = 5 ∧
    M.resolvit id_II_II_q81_a1 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 2 2 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q81_a1 3 3 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 4 4 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 5 1 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 5 2 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 5 3 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 5 4 .refutedPremise ∧
    M.resolvit id_II_II_q81_a1 5 5 .refutedPremise :=
  (thm_II_II_q81_a1 M hB).2.2.2.2.2.2.2

/-! ### Constructive Consistency & Non-Vacuity Witnesses -/

private def canonicalWitness : II_II_Q78_Q82_DeIustitiaState where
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
  lexPraecepti := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun r => r = ratio_PraeceptumNegativum
  }
  qualMutuumSubUsura := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_MutuumSubUsura
  }
  qualGraviorTransgressio := {
    simpliciter := fun s => s = .transgressioVsOmissio
    secundumQuid := fun c s => c = ratio_CasusGraviorParticularis ∧ s = .omissioParticularis
  }
  distReligioEtSanctitas := {
    idemRe := fun a b =>
      (a = ratio_Religio ∧ b = ratio_Sanctitas) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  usuraEstSecundumSeIniusta := True
  ususConsumptibiliumEstIpsorumConsumptio := True
  ususPecuniaePrincipalisEstInCommutatione := True
  ususEtDominiumConsumptibiliumSeparabilia := False
  mediumUsuraeViolatMediumRei := True
  mediumIustitiaeInUsura := .mediumRei
  genusReiPecuniae := .resConsumptibilisUsu
  genusReiDomus := .resNonConsumptibilisUsu
  teneturRestituereUsuram := True
  recompensatioMensurabilisExPactoIllicita := True
  donumGratuitumSineObligationeLicitum := True
  recompensatioBenevolentiaeLicita := True
  licetExigerePretiumPecuniaeExPacto := False
  recompensatioMutuiLicita := fun m =>
    match m with
    | .pretiumPecuniaMensurabileExPacto => False
    | .donumGratuitumSineObligatione    => True
    | .benevolentiaNonMensurabilisPecunia => True
  compensatioDamniEmergentisLicita := True
  pactumDeLucroCessanteLicitum := False
  teneturRestituereSortemUsurariam := True
  lucrumExPecuniaEstFructusIndustriae := True
  teneturRestituereLucrumIndustriaeDePecunia := False
  teneturRestituereFructusReiNonConsumptibilis := True
  inducereAdUsuramLicitum := False
  utiMalitiaUsurariiAdBonumFinemLicitum := True
  mutuumSubUsuraLicitumSimpliciter := False
  mutuumSubUsuraLicitumPerAccidens := True
  causalitasCooperatioMutuumSubUsura := .perAccidens
  declinareEtFacereSuntPartesQuasiIntegrales := True
  facereBonumConstituitAequalitatem := True
  declinareAMaloConservatAequalitatem := True
  declinareEtFacereSuntPartesSubiectivae := False
  transgressioEstContraPraeceptumNegativum := True
  transgressioFormaliterEstSpecialePeccatum := True
  transgressioMaterialiterCommunisPeccatis := True
  transgressioOpponiturPraeceptoAffirmativo := False
  omissioEstPraetermissioBoniDebiti := True
  omissioEstSpecialePeccatumOppositumIustitiae := True
  omissioDistinctaATransgressione := True
  omissioRequiratActumEssentialem := False
  omissioSemperPeccatumSineVoluntate := False
  modusOppositionisTransgressionis := .contrarietasActuiVirtutis
  modusOppositionisOmissionis := .negatioActusVirtutis
  transgressioSimpliciterGraviorOmissione := True
  omissioSimpliciterGraviorTransgressione := False
  aliquaOmissioGraviorAliquaTransgressione := True
  virtutesAnnexaeConveniuntAdAlterum := True
  virtutesAnnexaeDeficiuntAPerfectaIustitia := True
  enumeratioTulliiConveniens := True
  causaDefectusAnnexae := fun v =>
    match v with
    | .religio     => .defectusAequalitatis
    | .pietas      => .defectusAequalitatis
    | .observantia => .defectusAequalitatis
    | .veritas     => .defectusDebitiLegalisNecessariumHonestati
    | .gratia      => .defectusDebitiLegalisNecessariumHonestati
    | .vindicatio  => .defectusDebitiLegalisNecessariumHonestati
    | .liberalitas => .defectusDebitiLegalisAdMaioremHonestatem
    | .affabilitas => .defectusDebitiLegalisAdMaioremHonestatem
  religioPietasObservantiaDeficiuntAequalitate := True
  veritasGratiaVindicatioDeficiuntDebitoLegali := True
  virtutesAnnexaeAequanturPerfectaeIustitiae := False
  religioProprieOrdinatAdSolumDeum := True
  actusAliarumVirtutumImperanturAReligione := True
  religioElicitActusAdCreaturamUtFinem := False
  religioEstVirtus := True
  reddereDeoDebitumHonoremHabetRationemBoni := True
  religioEstPassioSineHabituVirtutis := False
  religioEstUnaVirtus := True
  ratioObiectiReligionisEstUnica := True
  diversitasActuumMultiplicatReligionem := False
  religioEstSpecialisVirtusDistincta := True
  singularisExcellentiaDeiExigitSpecialemHonorem := True
  religioEstVirtusGeneralisPerPraedicationem := False
  religioEstVirtusMoralis := True
  religioEstVirtusTheologica := False
  deusEstFinisReligionisNonObiectumMateriale := True
  obiectumReligionisEstCultusDei := True
  religioObservatMediumSecundumFacultatem := True
  religioPraeeminetInterVirtutesMorales := True
  religioPropinquiusAcceditAdDeum := True
  religioEstInferiorAliisVirtutibusMoralibus := False
  religioHabetActusInterioresPrincipales := True
  religioHabetActusExterioresSecundarios := True
  mensHumanaIndigetSensibiliumManuductione := True
  actusExterioresSuntPrincipalesInReligione := False
  ordoActusReligionis := fun _ => True
  religioEtSanctitasSuntIdemRe := True
  religioEtSanctitasDifferuntRatione := True
  religioEtSanctitasDifferuntEssentialiter := False
  devotioEstSpecialisActusVoluntatis := True
  devotioEstPromptaVoluntasAdServitiumDei := True
  genusActusDevotionis := .actusHumanus
  devotioEstPassioSineVoluntate := False
  devotioEstActusReligionis := True
  eiusdemVirtutisEstVelleEtPrompteVelle := True
  devotioPertinetAdCaritatemNonReligionem := False
  deusEstCausaExtrinsecaPrincipalisDevotionis := True
  meditatioEstCausaIntrinsecaDevotionis := True
  duplexConsideratioExcitatDevotionem := True
  meditatioSolaSineDeoSufficitAdDevotionem := False
  gaudiumSpiritualeEstEffectusPrincipalisPerSe := True
  tristitiaSecundumDeumEstEffectusPerAccidens := True
  modusEffectusGaudiiDevotionis := .perSe
  modusEffectusTristitiaeDevotionis := .perAccidens
  tristitiaEstEffectusPrincipalisPerSe := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q78_a1 ∨ aid = id_II_II_q78_a2 then 7
    else if aid = id_II_II_q80_a1 ∨ aid = id_II_II_q81_a1 then 5
    else if aid = id_II_II_q79_a3 ∨ aid = id_II_II_q79_a4 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q80_a1 then 0 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q78_a1 ∨ aid = id_II_II_q78_a2 then 7
    else if aid = id_II_II_q80_a1 ∨ aid = id_II_II_q81_a1 then 5
    else if aid = id_II_II_q79_a3 ∨ aid = id_II_II_q79_a4 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q78_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
       (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
       (res = 7 ∧ obj = 7 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q78_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
       (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
       (res = 7 ∧ obj = 7 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q78_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q78_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a3 ∧
      ((res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q79_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q80_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4 ∨ res = 5) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3 ∨ obj = 4 ∨ obj = 5) ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q81_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a5 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a6 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a7 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .distinguishedSecundumQuid) ∨
    (aid = id_II_II_q81_a8 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise)
  directeResponsus := fun aid obj => aid = id_II_II_q79_a3 ∧ obj = 1
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q79_a3 ∨ aid = id_II_II_q81_a1

/--
@provenance st_id="II-II.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Usura", "Religio", "Devotio"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q78_Q82_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0781_holds, defaultIP_0782_holds, defaultIP_0783_holds,
           defaultIP_0784_holds, defaultIP_0785_holds⟩, ?_⟩
  simp [RespondeoBodyQ78, RespondeoBodyQ79, RespondeoBodyQ80, RespondeoBodyQ81, RespondeoBodyQ82,
        clause_q78_a1, clause_q78_a2, clause_q78_a3, clause_q78_a4,
        clause_q79_a1, clause_q79_a2, clause_q79_a3, clause_q79_a4,
        clause_q80_a1,
        clause_q81_a1, clause_q81_a2, clause_q81_a3, clause_q81_a4,
        clause_q81_a5, clause_q81_a6, clause_q81_a7, clause_q81_a8,
        clause_q82_a1, clause_q82_a2, clause_q82_a3, clause_q82_a4,
        disputatio_q78_a1, disputatio_q78_a2, disputatio_q78_a3, disputatio_q78_a4,
        disputatio_q79_a1, disputatio_q79_a2, disputatio_q79_a3, disputatio_q79_a4,
        disputatio_q80_a1,
        disputatio_q81_a1, disputatio_q81_a2, disputatio_q81_a3, disputatio_q81_a4,
        disputatio_q81_a5, disputatio_q81_a6, disputatio_q81_a7, disputatio_q81_a8,
        disputatio_q82_a1, disputatio_q82_a2, disputatio_q82_a3, disputatio_q82_a4,
        estLexVera, canonicalWitness,
        id_II_II_q78_a1, id_II_II_q78_a2, id_II_II_q78_a3, id_II_II_q78_a4,
        id_II_II_q79_a1, id_II_II_q79_a2, id_II_II_q79_a3, id_II_II_q79_a4,
        id_II_II_q80_a1,
        id_II_II_q81_a1, id_II_II_q81_a2, id_II_II_q81_a3, id_II_II_q81_a4,
        id_II_II_q81_a5, id_II_II_q81_a6, id_II_II_q81_a7, id_II_II_q81_a8,
        id_II_II_q82_a1, id_II_II_q82_a2, id_II_II_q82_a3, id_II_II_q82_a4,
        ratio_MutuumSubUsura,
        ratio_CasusGraviorParticularis, ratio_Religio, ratio_Sanctitas,
        ratio_PraeceptumNegativum]

/--
@provenance st_id="II-II.q81.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usura", "Omissio", "Religio", "VirtusTheologica"]
@english_summary "Non-vacuity proof demonstrating representative mutant states (separable use of money, omission graver than transgression simpliciter, religion as theological virtue) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q78_Q82_DeIustitiaState, M.ususEtDominiumConsumptibiliumSeparabilia ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q78_Q82_DeIustitiaState, M.omissioSimpliciterGraviorTransgressione ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q78_Q82_DeIustitiaState, M.religioEstVirtusTheologica ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with ususEtDominiumConsumptibiliumSeparabilia := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with omissioSimpliciterGraviorTransgressione := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with religioEstVirtusTheologica := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q78_a1 _ hB).2.2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q79_a4 _ hB).2.2.2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q81_a5 _ hB).2.2.1 trivial

end FormalSumma.Adjudicated.II_II_Q78_Q82_DeIustitia
