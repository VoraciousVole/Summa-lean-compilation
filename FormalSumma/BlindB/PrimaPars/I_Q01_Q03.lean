import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Esse", "Essentia", "QuoadSe", "QuoadNos", "PerSeNotum", "DemonstratioQuia", "ActusPurus", "Simpliciter", "SecundumQuid"]
@english_summary "BlindB independent signature-only specification for cluster I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas (ST Prima Pars, qq. 1-3, 21 articles). Pure structure fields, def Prop signatures, and abbrev aliases with zero tactic proofs."
-/

namespace FormalSumma.BlindB.I_Q01_Q03

open FormalSumma.Kernel

/-! ## Cluster Index and Disputatio Vocabulary -/

/-- Canonical index of all 21 articles in cluster `I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas`. -/
inductive ArticulusCluster where
  | I_q1_a1 | I_q1_a2 | I_q1_a3 | I_q1_a4 | I_q1_a5
  | I_q1_a6 | I_q1_a7 | I_q1_a8 | I_q1_a9 | I_q1_a10
  | I_q2_a1 | I_q2_a2 | I_q2_a3
  | I_q3_a1 | I_q3_a2 | I_q3_a3 | I_q3_a4 | I_q3_a5
  | I_q3_a6 | I_q3_a7 | I_q3_a8
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its canonical `ArticulusId` string. -/
def ArticulusCluster.toArticulusId : ArticulusCluster → ArticulusId
  | .I_q1_a1  => ⟨"I.q1.a1"⟩
  | .I_q1_a2  => ⟨"I.q1.a2"⟩
  | .I_q1_a3  => ⟨"I.q1.a3"⟩
  | .I_q1_a4  => ⟨"I.q1.a4"⟩
  | .I_q1_a5  => ⟨"I.q1.a5"⟩
  | .I_q1_a6  => ⟨"I.q1.a6"⟩
  | .I_q1_a7  => ⟨"I.q1.a7"⟩
  | .I_q1_a8  => ⟨"I.q1.a8"⟩
  | .I_q1_a9  => ⟨"I.q1.a9"⟩
  | .I_q1_a10 => ⟨"I.q1.a10"⟩
  | .I_q2_a1  => ⟨"I.q2.a1"⟩
  | .I_q2_a2  => ⟨"I.q2.a2"⟩
  | .I_q2_a3  => ⟨"I.q2.a3"⟩
  | .I_q3_a1  => ⟨"I.q3.a1"⟩
  | .I_q3_a2  => ⟨"I.q3.a2"⟩
  | .I_q3_a3  => ⟨"I.q3.a3"⟩
  | .I_q3_a4  => ⟨"I.q3.a4"⟩
  | .I_q3_a5  => ⟨"I.q3.a5"⟩
  | .I_q3_a6  => ⟨"I.q3.a6"⟩
  | .I_q3_a7  => ⟨"I.q3.a7"⟩
  | .I_q3_a8  => ⟨"I.q3.a8"⟩

/-- Resolution mode linking an objection to a reply or direct Respondeo determination. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Fourfold sense of Holy Scripture (`ST I, q. 1, a. 10`). -/
inductive SensusScripturae where
  | litteralis
  | allegoricus
  | moralis
  | anagogicus
  deriving DecidableEq, Repr

/-- Twofold Aristotelian demonstration: *propter quid* (a priori) vs. *quia* (a posteriori). -/
inductive GenusDemonstrationis where
  | propterQuid
  | quia
  deriving DecidableEq, Repr

/-- The Five Ways proving the existence of God (`ST I, q. 2, a. 3`). -/
inductive ViaQuinque where
  | exMotu
  | exRationeCausaeEfficientis
  | exPossibiliEtNecessario
  | exGradibus
  | exGubernationeRerum
  deriving DecidableEq, Repr

/-- Authority grades invoked in theological argumentation (`ST I, q. 1, a. 8, ad 2`). -/
inductive GenusAuctoritatis where
  | scripturaCanonica
  | doctoresEcclesiae
  | philosophi
  deriving DecidableEq, Repr

/-- Epistemic force of authority-based arguments in sacred doctrine (`ST I, q. 1, a. 8, ad 2`). -/
inductive GradusCertitudinisArgumenti where
  | proprieExNecessitate
  | proprieProbabiliter
  | extraneumProbabiliter
  deriving DecidableEq, Repr

/-- Modes of composition excluded from divine simplicity (`ST I, q. 3, aa. 1-8`). -/
inductive GenusCompositionis where
  | corporea
  | materiaEtForma
  | suppositumEtEssentia
  | essentiaEtEsse
  | genusEtDifferentia
  | subiectumEtAccidens
  | parsEtTotumInAliis
  deriving DecidableEq, Repr

/-- Structural disputatio cardinality profile matching the cluster packet. -/
structure DisputatioProfile where
  numObiectiones     : Nat
  numSedContra       : Nat
  numResponsiones    : Nat
  estNonBijectiva    : Bool
  adSecundumReparata : Bool
  deriving DecidableEq, Repr

/-- Exact disputatio profile table for all 21 articles of `I_Q01_Q03`. -/
def disputatioProfile : ArticulusCluster → DisputatioProfile
  | .I_q1_a1  => ⟨2, 1, 2, false, false⟩
  | .I_q1_a2  => ⟨2, 1, 2, false, false⟩
  | .I_q1_a3  => ⟨2, 1, 2, false, false⟩
  | .I_q1_a4  => ⟨2, 1, 0, true,  false⟩
  | .I_q1_a5  => ⟨2, 1, 2, false, false⟩
  | .I_q1_a6  => ⟨3, 1, 3, false, false⟩
  | .I_q1_a7  => ⟨2, 1, 2, false, false⟩
  | .I_q1_a8  => ⟨2, 1, 2, false, true⟩
  | .I_q1_a9  => ⟨3, 1, 3, false, false⟩
  | .I_q1_a10 => ⟨3, 1, 3, false, false⟩
  | .I_q2_a1  => ⟨3, 1, 3, false, false⟩
  | .I_q2_a2  => ⟨3, 1, 3, false, false⟩
  | .I_q2_a3  => ⟨2, 1, 2, false, false⟩
  | .I_q3_a1  => ⟨5, 1, 5, false, false⟩
  | .I_q3_a2  => ⟨3, 1, 3, false, false⟩
  | .I_q3_a3  => ⟨2, 1, 2, false, false⟩
  | .I_q3_a4  => ⟨2, 1, 2, false, false⟩
  | .I_q3_a5  => ⟨2, 1, 2, false, false⟩
  | .I_q3_a6  => ⟨2, 1, 2, false, false⟩
  | .I_q3_a7  => ⟨2, 1, 2, false, false⟩
  | .I_q3_a8  => ⟨3, 2, 3, false, false⟩

/-! ## Top-Level Cluster Specification Record -/

/--
Specification record for `ST I, qq. 1-3` (*De sacra doctrina*, *An Deus sit*, *De Dei simplicitate*).
All fields are pure signature components over an arbitrary universe `U : Type` and Kernel interfaces.
-/
structure SpecI_Q01_Q03 (U : Type) where
  /-- Core Prima Pars ontological interface. -/
  ontologia : OntologiaPrima U
  /-- Modal interface separating absolute necessity, suppositional necessity, and *conveniens*. -/
  modalitas : OrdoModalis
  /-- Designated referent for God (`ActusPurus`). -/
  deus : U
  /-- God occupies the grade of pure actuality (`GradusEntis.actusPurusDeus`). -/
  deus_est_actusPurus : ontologia.gradus deus = GradusEntis.actusPurusDeus

  -- Question 1: Sacra Doctrina
  Scientia                      : Type
  sacraDoctrina                 : SacraDoctrina Scientia
  philosophia                   : Scientia
  necessariaAdSalutem           : Prop
  finemExceditRationem          : Prop
  sacraDoctrina_estScientia     : Prop
  estUnaScientia                : Prop
  unitatisRatioFormalis         : Ratio
  ratioSpeculativa              : Ratio
  ratioPractica                 : Ratio
  speculativaEtPractica         : QualifiedPred Scientia Ratio
  nobilitasScientiae            : Scientia → Nat
  nobiliorAliisScientiis        : Scientia → Prop
  maximeSapientia               : Prop
  iudicatDeAliisScientiis       : Scientia → Prop
  subiectumScientiae            : U
  subRationeDei                 : U → Prop
  argumentaturExPrincipiis      : Prop
  probatPropriaPrincipia        : Prop
  auctoritasGradus              : GenusAuctoritatis → GradusCertitudinisArgumenti
  ratioAncillaturFidei          : Prop
  gratiaPerficitNaturam         : Prop
  utiturMetaphoris              : Prop
  metaphoraeConvenientes        : Prop
  sensusAuctorEstDeus           : SensusScripturae → Prop
  sensusLitteralisFundamentum   : SensusScripturae → Prop
  sensusSpiritualisFundatus     : SensusScripturae → Prop
  argumentumExSoloLitterali     : Prop
  nullaConfusioExPluriSensu     : Prop

  -- Question 2: De Existentia Dei
  perSeNotumStatus              : PerSeNotumStatus
  scimusQuidEstDeus             : Prop
  demonstratioPossibilis        : GenusDemonstrationis → Prop
  effectusDeiNotaQuoadNos       : Prop
  viaDemonstrat                 : ViaQuinque → U → Prop
  viaTerminatAdActumPurum       : ViaQuinque → Prop
  quinqueViaeOmnesConcludunt    : Prop
  deusExistit                   : Prop
  malumPermittiturPropterBonum  : Prop
  causaeSecundaeReducunturAdDeum : Prop

  -- Question 3: De Dei Simplicitate
  estCorpus                     : U → Prop
  habetQuantitatem              : U → Prop
  compositio                    : GenusCompositionis → U → Prop
  essentiaDei                   : Essentia U
  esseDei                       : Esse U
  quidditasDei                  : Quidditas U
  naturaDei                     : Natura U
  suppositumDei                 : Suppositum U
  distinctioEssentiaEsse        : DistinctioReEtRatione U
  essentiaEtSuppositumIdem      : U → Prop
  ratioInGenereReductione       : Ratio
  inGenereSubstantiae           : QualifiedPred U Ratio
  habetAccidens                 : U → Prop
  omninoSimplex                 : U → Prop
  intratInCompositionemAliorum  : U → Prop
  estFormaOmnium                : U → Prop
  estMateriaPrimaOmnium         : U → Prop
  estAnimaMundi                 : U → Prop
  esseCreaturarumParticipatum   : U → Prop
  modusAnalogiae                : AnalogiaEntis

  -- Many-to-Many Disputatio Relations and Dialectical Landmarks
  obiectioActiva                : ArticulusCluster → Nat → Prop
  sedContraActiva               : ArticulusCluster → Nat → Prop
  responsioActiva               : ArticulusCluster → Nat → Prop
  resolutioAdObiectionem        : ArticulusCluster → Nat → Nat → ModusResolutionis → Prop
  resolutioDirectaRespondeo     : ArticulusCluster → Nat → Prop
  landmark_q1a4_directRespondeo : Prop
  landmark_q1a8_adSecundumReparata : Prop

/-! ## Per-Article Pure Specification Signatures (21 Articles) -/

/--
@provenance st_id="I.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Beatitudo", "Simpliciter", "SecundumSe", "Conveniens"]
@english_summary "Besides philosophical sciences, sacred doctrine revealed by God is necessary for human salvation, as humanity is ordered to a supernatural end exceeding natural reason."
-/
def thesis_I_q1_a1 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.necessariaAdSalutem ∧
  S.finemExceditRationem ∧
  S.sacraDoctrina.revelatioDivina S.sacraDoctrina.scientiaSubalterna ∧
  S.modalitas.necessariumExSuppositione S.necessariaAdSalutem ∧
  S.obiectioActiva .I_q1_a1 1 ∧
  S.obiectioActiva .I_q1_a1 2 ∧
  S.sedContraActiva .I_q1_a1 1 ∧
  S.resolutioAdObiectionem .I_q1_a1 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a1 2 2 .refutedPremise

/--
@provenance st_id="I.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Subalternatio", "Simpliciter", "SecundumQuid"]
@english_summary "Sacred doctrine is a science by subalternation, proceeding from principles known in the higher science of God and the blessed through divine revelation."
-/
def thesis_I_q1_a2 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.sacraDoctrina_estScientia ∧
  S.sacraDoctrina.subalternatio ∧
  S.sacraDoctrina.revelatioDivina S.sacraDoctrina.scientiaSuperna ∧
  S.resolutioAdObiectionem .I_q1_a2 1 1 .distinguishedSecundumQuid ∧
  S.resolutioAdObiectionem .I_q1_a2 2 2 .refutedPremise

/--
@provenance st_id="I.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Habitus", "Ratio", "Simpliciter"]
@english_summary "Sacred doctrine is one single science, unified by its formal object (ratio formalis): all things considered insofar as they are divinely revealable."
-/
def thesis_I_q1_a3 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.estUnaScientia ∧
  S.sacraDoctrina_estScientia ∧
  (∀ x : U, S.subRationeDei x → S.sacraDoctrina.subalternatio) ∧
  S.unitatisRatioFormalis.nomen ≠ "" ∧
  S.resolutioAdObiectionem .I_q1_a3 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a3 2 2 .refutedPremise

/--
@provenance st_id="I.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Habitus", "Beatitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective disputatio landmark (0 explicit replies; direct Respondeo resolution of OBJ_1 and OBJ_2): sacred doctrine is one habit extending to both speculative and practical matters, yet more speculative than practical."
-/
def thesis_I_q1_a4 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.estUnaScientia ∧
  S.speculativaEtPractica.secundumQuid S.ratioSpeculativa S.sacraDoctrina.scientiaSubalterna ∧
  S.speculativaEtPractica.secundumQuid S.ratioPractica S.sacraDoctrina.scientiaSubalterna ∧
  ¬ S.speculativaEtPractica.simpliciter S.sacraDoctrina.scientiaSubalterna ∧
  S.obiectioActiva .I_q1_a4 1 ∧
  S.obiectioActiva .I_q1_a4 2 ∧
  S.sedContraActiva .I_q1_a4 1 ∧
  (∀ r : Nat, ¬ S.responsioActiva .I_q1_a4 r) ∧
  (∀ r o : Nat, ∀ m : ModusResolutionis, ¬ S.resolutioAdObiectionem .I_q1_a4 r o m) ∧
  S.resolutioDirectaRespondeo .I_q1_a4 1 ∧
  S.resolutioDirectaRespondeo .I_q1_a4 2 ∧
  S.landmark_q1a4_directRespondeo

/--
@provenance st_id="I.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Beatitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Sacred doctrine transcends all other speculative and practical sciences both in certitude (from divine light) and in dignity of subject matter and ultimate end."
-/
def thesis_I_q1_a5 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.nobiliorAliisScientiis S.sacraDoctrina.scientiaSubalterna ∧
  S.nobilitasScientiae S.philosophia < S.nobilitasScientiae S.sacraDoctrina.scientiaSubalterna ∧
  S.resolutioAdObiectionem .I_q1_a5 1 1 .distinguishedSecundumQuid ∧
  S.resolutioAdObiectionem .I_q1_a5 2 2 .refutedPremise

/--
@provenance st_id="I.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "SecundumQuid", "Habitus"]
@english_summary "Sacred doctrine is wisdom above all human wisdom simpliciter, because it considers the highest cause in the highest manner and judges the principles of all other sciences."
-/
def thesis_I_q1_a6 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.maximeSapientia ∧
  S.iudicatDeAliisScientiis S.philosophia ∧
  S.obiectioActiva .I_q1_a6 1 ∧
  S.obiectioActiva .I_q1_a6 2 ∧
  S.obiectioActiva .I_q1_a6 3 ∧
  S.resolutioAdObiectionem .I_q1_a6 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a6 2 2 .distinguishedSecundumQuid ∧
  S.resolutioAdObiectionem .I_q1_a6 3 3 .distinguishedSecundumQuid

/--
@provenance st_id="I.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ratio", "Ens", "Simpliciter"]
@english_summary "God is the proper subject (object) of sacred doctrine; all other realities are treated in this science insofar as they are ordered to God as beginning or end."
-/
def thesis_I_q1_a7 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.subiectumScientiae = S.deus ∧
  S.subRationeDei S.deus ∧
  S.resolutioAdObiectionem .I_q1_a7 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a7 2 2 .refutedPremise

/--
@provenance st_id="I.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Subalternatio", "Simpliciter", "SecundumQuid"]
@english_summary "Sacred doctrine is argumentative, not to establish its own revealed principles, but to deduce further truths from them; includes the repaired Ad secundum on the hierarchy of authorities and grace perfecting nature."
-/
def thesis_I_q1_a8 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.argumentaturExPrincipiis ∧
  ¬ S.probatPropriaPrincipia ∧
  S.auctoritasGradus .scripturaCanonica = .proprieExNecessitate ∧
  S.auctoritasGradus .doctoresEcclesiae = .proprieProbabiliter ∧
  S.auctoritasGradus .philosophi = .extraneumProbabiliter ∧
  S.ratioAncillaturFidei ∧
  S.gratiaPerficitNaturam ∧
  S.resolutioAdObiectionem .I_q1_a8 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a8 2 2 .refutedPremise ∧
  S.landmark_q1a8_adSecundumReparata

/--
@provenance st_id="I.q1.a8" locus="ad2" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ratio", "SecundumQuid"]
@english_summary "Repaired Ad secundum landmark for I.q1.a8: canonical Scripture yields proper and necessary arguments, Church Doctors proper yet probable arguments, and philosophers extrinsic probable arguments since grace does not destroy nature but perfects it."
-/
def landmark_I_q1_a8_ad2_reparata {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.responsioActiva .I_q1_a8 2 ∧
  S.resolutioAdObiectionem .I_q1_a8 2 2 .refutedPremise ∧
  S.auctoritasGradus .scripturaCanonica = .proprieExNecessitate ∧
  S.auctoritasGradus .doctoresEcclesiae = .proprieProbabiliter ∧
  S.auctoritasGradus .philosophi = .extraneumProbabiliter ∧
  S.gratiaPerficitNaturam ∧
  S.landmark_q1a8_adSecundumReparata

/--
@provenance st_id="I.q1.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Conveniens", "SensusLitteralis", "QuoadNos"]
@english_summary "It is fitting (conveniens) for Holy Scripture to convey divine and spiritual truths through corporeal metaphors, adapting revelation to the mode of human cognition."
-/
def thesis_I_q1_a9 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.utiturMetaphoris ∧
  S.metaphoraeConvenientes ∧
  S.modalitas.conveniens S.utiturMetaphoris ∧
  S.resolutioAdObiectionem .I_q1_a9 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a9 2 2 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a9 3 3 .refutedPremise

/--
@provenance st_id="I.q1.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SensusLitteralis", "SensusSpiritualis", "Lex", "LexVetus"]
@english_summary "God as author of Scripture signifies not only by words (sensus litteralis) but also by the signified realities (sensus spiritualis: allegorical, moral, anagogical), without equivocation since all spiritual senses rest upon the literal sense."
-/
def thesis_I_q1_a10 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  (∀ s : SensusScripturae, S.sensusAuctorEstDeus s) ∧
  S.sensusLitteralisFundamentum .litteralis ∧
  S.sensusSpiritualisFundatus .allegoricus ∧
  S.sensusSpiritualisFundatus .moralis ∧
  S.sensusSpiritualisFundatus .anagogicus ∧
  S.nullaConfusioExPluriSensu ∧
  S.argumentumExSoloLitterali ∧
  S.resolutioAdObiectionem .I_q1_a10 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q1_a10 2 2 .distinguishedSecundumQuid ∧
  S.resolutioAdObiectionem .I_q1_a10 3 3 .refutedPremise

/--
@provenance st_id="I.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSeNotum", "QuoadSe", "QuoadNos", "Esse", "Essentia"]
@english_summary "Self-evidence landmark (quoad se vs. quoad nos): the proposition 'God exists' is self-evident in itself (quoad se) because predicate and subject are identical, yet not self-evident to us (quoad nos) because we do not know God's essence."
-/
def thesis_I_q2_a1 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.perSeNotumStatus.quoadSe ∧
  ¬ S.perSeNotumStatus.quoadNos ∧
  ¬ S.scimusQuidEstDeus ∧
  S.resolutioAdObiectionem .I_q2_a1 1 1 .distinguishedSecundumQuid ∧
  S.resolutioAdObiectionem .I_q2_a1 2 2 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q2_a1 3 3 .distinguishedSecundumQuid

/--
@provenance st_id="I.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DemonstratioQuia", "QuoadNos", "CausaEfficiens", "Esse"]
@english_summary "The existence of God is demonstrable not propter quid (from the divine essence as prior cause), but quia (a posteriori from effects more known quoad nos)."
-/
def thesis_I_q2_a2 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.demonstratioPossibilis .propterQuid ∧
  S.demonstratioPossibilis .quia ∧
  S.effectusDeiNotaQuoadNos ∧
  S.resolutioAdObiectionem .I_q2_a2 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q2_a2 2 2 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q2_a2 3 3 .refutedPremise

/--
@provenance st_id="I.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "CausaEfficiens", "Possibile", "ActusPurus", "Esse"]
@english_summary "Five Ways landmark: God's existence is proved via motion, efficient causality, possibility and necessity, grades of perfection, and governance of things, all converging upon ActusPurus."
-/
def thesis_I_q2_a3 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.deusExistit ∧
  S.quinqueViaeOmnesConcludunt ∧
  (∀ v : ViaQuinque, S.viaDemonstrat v S.deus ∧ S.viaTerminatAdActumPurum v) ∧
  S.ontologia.gradus S.deus = GradusEntis.actusPurusDeus ∧
  S.malumPermittiturPropterBonum ∧
  S.causaeSecundaeReducunturAdDeum ∧
  S.resolutioAdObiectionem .I_q2_a3 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q2_a3 2 2 .distinguishedSecundumQuid

/--
@provenance st_id="I.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Simpliciter", "Motus", "Ens"]
@english_summary "God is absolutely not a body: no body moves without being moved, contains pure actuality without potentiality, or achieves the nobility of the first being."
-/
def thesis_I_q3_a1 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.estCorpus S.deus ∧
  ¬ S.habetQuantitatem S.deus ∧
  ¬ S.compositio .corporea S.deus ∧
  S.resolutioAdObiectionem .I_q3_a1 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a1 2 2 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a1 3 3 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a1 4 4 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a1 5 5 .refutedPremise

/--
@provenance st_id="I.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaPrima", "FormaSubstantialis", "ActusPurus", "Essentia"]
@english_summary "God is not composed of matter and form: matter is in potentiality, whereas God is pure act without passive potency."
-/
def thesis_I_q3_a2 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.ontologia.materiaPrima S.deus ∧
  ¬ S.ontologia.habetPotentiamPass S.deus ∧
  ¬ S.compositio .materiaEtForma S.deus ∧
  S.resolutioAdObiectionem .I_q3_a2 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a2 2 2 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a2 3 3 .distinguishedSecundumQuid

/--
@provenance st_id="I.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Quidditas", "Natura", "Suppositum", "ActusPurus"]
@english_summary "God is identical with His own essence, quiddity, or nature; there is no composition of suppositum and essence because God is not composed of matter and form."
-/
def thesis_I_q3_a3 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.essentiaEtSuppositumIdem S.deus ∧
  S.essentiaDei.forma = S.deus ∧
  S.quidditasDei.definitio = S.deus ∧
  S.naturaDei.principium = S.deus ∧
  S.suppositumDei.subiectum = S.deus ∧
  ¬ S.compositio .suppositumEtEssentia S.deus ∧
  S.resolutioAdObiectionem .I_q3_a3 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a3 2 2 .refutedPremise

/--
@provenance st_id="I.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "ActusPurus", "IdemRe", "Simpliciter"]
@english_summary "Esse = Essentia landmark: in God alone essence and act of being (esse) are identical, whereas in every creature esse is distinct from essence and received by participation."
-/
def thesis_I_q3_a4 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.ontologia.esseIdemCumEssentia S.deus ∧
  S.esseDei.actus = S.essentiaDei.forma ∧
  S.esseDei.actus = S.deus ∧
  S.distinctioEssentiaEsse.idemRe S.essentiaDei.forma S.esseDei.actus ∧
  ¬ S.compositio .essentiaEtEsse S.deus ∧
  (∀ x : U, S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus → S.esseCreaturarumParticipatum x) ∧
  S.resolutioAdObiectionem .I_q3_a4 1 1 .distinguishedSecundumQuid ∧
  S.resolutioAdObiectionem .I_q3_a4 2 2 .distinguishedSecundumQuid

/--
@provenance st_id="I.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "AnalogiaEntis", "Simpliciter", "SecundumQuid"]
@english_summary "God is not contained in any genus simpliciter (neither as species nor by reduction as principle in the same univocal order), because His essence is His esse and being is not a genus."
-/
def thesis_I_q3_a5 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.inGenereSubstantiae.simpliciter S.deus ∧
  ¬ S.compositio .genusEtDifferentia S.deus ∧
  S.modusAnalogiae ≠ AnalogiaEntis.univocum ∧
  S.resolutioAdObiectionem .I_q3_a5 1 1 .distinguishedSecundumQuid ∧
  S.resolutioAdObiectionem .I_q3_a5 2 2 .refutedPremise

/--
@provenance st_id="I.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "Substantia", "ActusPurus", "PerAccidens"]
@english_summary "There are no accidents in God: a subject stands to its accident as potentiality to actuality, and subsistent esse receives no extraneous perfection."
-/
def thesis_I_q3_a6 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.habetAccidens S.deus ∧
  ¬ S.compositio .subiectumEtAccidens S.deus ∧
  ¬ S.ontologia.habetPotentiamPass S.deus ∧
  S.resolutioAdObiectionem .I_q3_a6 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a6 2 2 .refutedPremise

/--
@provenance st_id="I.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "ActusPurus", "Esse", "Essentia", "Accidens"]
@english_summary "God is altogether simple, free from every mode of physical, metaphysical, and logical composition established across aa. 1-6."
-/
def thesis_I_q3_a7 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.omninoSimplex S.deus ∧
  ¬ S.compositio .corporea S.deus ∧
  ¬ S.compositio .materiaEtForma S.deus ∧
  ¬ S.compositio .suppositumEtEssentia S.deus ∧
  ¬ S.compositio .essentiaEtEsse S.deus ∧
  ¬ S.compositio .genusEtDifferentia S.deus ∧
  ¬ S.compositio .subiectumEtAccidens S.deus ∧
  S.resolutioAdObiectionem .I_q3_a7 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a7 2 2 .refutedPremise

/--
@provenance st_id="I.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaEfficiens", "MateriaPrima", "FormaSubstantialis", "Esse", "PerSe"]
@english_summary "God does not enter into the composition of other things: He is neither the world-soul, nor the formal being of all things, nor prime matter, though He is the efficient source of participated being."
-/
def thesis_I_q3_a8 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.intratInCompositionemAliorum S.deus ∧
  ¬ S.estAnimaMundi S.deus ∧
  ¬ S.estFormaOmnium S.deus ∧
  ¬ S.estMateriaPrimaOmnium S.deus ∧
  ¬ S.compositio .parsEtTotumInAliis S.deus ∧
  S.sedContraActiva .I_q3_a8 1 ∧
  S.sedContraActiva .I_q3_a8 2 ∧
  S.resolutioAdObiectionem .I_q3_a8 1 1 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a8 2 2 .refutedPremise ∧
  S.resolutioAdObiectionem .I_q3_a8 3 3 .distinguishedSecundumQuid

/-! ## Landmark Aliases and Full Cluster Specification Bundle -/

/-- Dialectical landmark alias: `I.q1.a4` (0 replies, direct Respondeo resolution of `OBJ_1`, `OBJ_2`). -/
abbrev nonBijective_I_q1_a4 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  thesis_I_q1_a4 S

/-- Dialectical landmark alias: `I.q1.a8` (repaired `Ad secundum`). -/
abbrev repairedAdSecundum_I_q1_a8 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  landmark_I_q1_a8_ad2_reparata S

/-- Dialectical landmark alias: `I.q2.a1` (`quoadSe` vs. `quoadNos`). -/
abbrev quoadSeVsQuoadNos_I_q2_a1 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  thesis_I_q2_a1 S

/-- Dialectical landmark alias: `I.q2.a3` (Five Ways converging to `ActusPurus`). -/
abbrev quinqueViaeAdActumPurum_I_q2_a3 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  thesis_I_q2_a3 S

/-- Dialectical landmark alias: `I.q3.a4` (`Esse = Essentia` in God). -/
abbrev esseIdemCumEssentia_I_q3_a4 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  thesis_I_q3_a4 S

/-- Pure conjunctive specification of all 21 articles in `I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas`. -/
def specCluster_I_Q01_Q03 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  thesis_I_q1_a1 S ∧
  thesis_I_q1_a2 S ∧
  thesis_I_q1_a3 S ∧
  thesis_I_q1_a4 S ∧
  thesis_I_q1_a5 S ∧
  thesis_I_q1_a6 S ∧
  thesis_I_q1_a7 S ∧
  thesis_I_q1_a8 S ∧
  thesis_I_q1_a9 S ∧
  thesis_I_q1_a10 S ∧
  thesis_I_q2_a1 S ∧
  thesis_I_q2_a2 S ∧
  thesis_I_q2_a3 S ∧
  thesis_I_q3_a1 S ∧
  thesis_I_q3_a2 S ∧
  thesis_I_q3_a3 S ∧
  thesis_I_q3_a4 S ∧
  thesis_I_q3_a5 S ∧
  thesis_I_q3_a6 S ∧
  thesis_I_q3_a7 S ∧
  thesis_I_q3_a8 S

end FormalSumma.BlindB.I_Q01_Q03
