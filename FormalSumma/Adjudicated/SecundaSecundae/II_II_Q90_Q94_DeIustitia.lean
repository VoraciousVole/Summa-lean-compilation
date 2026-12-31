import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia

/-!
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Iuramentum", "Laus", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "ActusHumanus", "ActusHominis", "Lex", "MediumRei", "MediumRationis", "GradusEntis", "ActusPurus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "AnalogiaEntis", "Conveniens", "Virtus", "Vitium", "Motus", "Natura"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 90-94 (De Iustitia / religio vices and acts: adjuration, divine praise and sacred song, superstition and its species, pernicious or superfluous worship of the true God, and idolatry), covering all 13 articles, explicit ImplicitPremises (IP-0901..IP-0905) integration without PhysicalCosmology dependence, and many-to-many Disputatio resolution theorems including both non-bijective articles (II-II.q90.a3 and II-II.q94.a2)."
-/
namespace FormalSumma.Adjudicated.II_II_Q90_Q94_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Twofold mode of adjuration (`II-II.q90.a1-a3`): deprecation vs. compulsion. -/
inductive ModusAdiurandi where
  | perModumDeprecationis
  | perModumCompulsionis
  deriving DecidableEq, Repr

/-- Four principal species of superstition distinguished by object and end (`II-II.q92.a2`). -/
inductive SpeciesSuperstitionis where
  | indebitusCultusVeriDei
  | idololatria
  | divinatio
  | observantiaeVanae
  deriving DecidableEq, Repr

/-- Canonical locus carrier across `ST II-II, qq. 90-94`. -/
inductive LocusCultusEtSuperstitionis where
  | adiuratioHominisSubditi
  | adiuratioDaemonumPerCompulsionem
  | adiuratioCreaturaeIrrationalis
  | lausVocalisEtCordis
  | cantusSacredInLaude
  | excessusProportionisInCultu
  | falsitasSignificationisFacti
  | latriaSoliDeoDebita
  | idololatriaUtGravisPeccatum
  | causaDispositivaHumana
  deriving DecidableEq, Repr

/-- Threefold dispositive cause of idolatry on the part of man (`II-II.q94.a4`). -/
inductive CausaDispositivaIdololatriae where
  | affectioInordinataErgaHomines
  | naturalisDelectatioInImaginibus
  | ignorantiaVeriCreatoris
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q90_a1 : ArticulusId := ⟨"II-II.q90.a1"⟩
def id_II_II_q90_a2 : ArticulusId := ⟨"II-II.q90.a2"⟩
def id_II_II_q90_a3 : ArticulusId := ⟨"II-II.q90.a3"⟩

def id_II_II_q91_a1 : ArticulusId := ⟨"II-II.q91.a1"⟩
def id_II_II_q91_a2 : ArticulusId := ⟨"II-II.q91.a2"⟩

def id_II_II_q92_a1 : ArticulusId := ⟨"II-II.q92.a1"⟩
def id_II_II_q92_a2 : ArticulusId := ⟨"II-II.q92.a2"⟩

def id_II_II_q93_a1 : ArticulusId := ⟨"II-II.q93.a1"⟩
def id_II_II_q93_a2 : ArticulusId := ⟨"II-II.q93.a2"⟩

def id_II_II_q94_a1 : ArticulusId := ⟨"II-II.q94.a1"⟩
def id_II_II_q94_a2 : ArticulusId := ⟨"II-II.q94.a2"⟩
def id_II_II_q94_a3 : ArticulusId := ⟨"II-II.q94.a3"⟩
def id_II_II_q94_a4 : ArticulusId := ⟨"II-II.q94.a4"⟩

def ratio_RelataAdMoventem         : Ratio := ⟨"secundum quod refertur ad moventem"⟩
def ratio_SecundumEffectusDei      : Ratio := ⟨"secundum effectus ad nostrum bonum ordinatos"⟩
def ratio_ExQuantitateProportionis : Ratio := ⟨"secundum quantitatem proportionis ad finem"⟩
def ratio_ExPartePeccantis         : Ratio := ⟨"secundum quid ex parte peccantis scientis"⟩

/-! ### Canonical Domain State (`II_II_Q90_Q94_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Laus", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "Lex"]
@english_summary "Open record state for ST II-II qq. 90-94 unifying explicit ImplicitPremises (IP-0901..IP-0905), Kernel interfaces, doctrinal propositions for all 13 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q90_Q94_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0901..IP-0905; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.ImplicitPremisesII_II_Q90_Q94_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                  : OrdoModalis
  actusAdiurantis              : GenusActus
  qualAdiuratioIrrationalis    : QualifiedPred LocusCultusEtSuperstitionis Ratio
  distEssentiaEtEffectusDei    : DistinctioReEtRatione LocusCultusEtSuperstitionis
  statusLaudisDei              : PerSeNotumStatus
  mediumReligionis             : MediumVirtutis
  causalitasSuperstitionis     : CausalitasModus
  qualExcessusCultus           : QualifiedPred LocusCultusEtSuperstitionis Ratio
  lexCultusDivini              : Lex LocusCultusEtSuperstitionis
  derivatioLegisCultus         : DerivatioLegis
  gradusSoliDeoDebitus         : GradusEntis
  analogiaLatriaeUtActus       : AnalogiaEntis
  analogiaLatriaeUtVirtus      : AnalogiaEntis
  qualGravitasIdololatriae     : QualifiedPred LocusCultusEtSuperstitionis Ratio

  -- Core doctrinal state: Quaestio 90 (De Adiuratione)
  -- a1: Lawfulness of adjuring a man (by deprecation vs. compulsion of subjects)
  adiuratioHominisPerDeprecationemLicita     : Prop
  adiuratioSubditiPerNecessitatemLicita      : Prop
  adiuratioNonSubditiPerNecessitatemIllicita : Prop
  omnisAdiuratioHominisIllicita              : Prop
  -- a2: Lawfulness of adjuring demons (compulsion by divine power vs. forbidden deprecation)
  adiuratioDaemonumPerCompulsionemLicita     : Prop
  adiuratioDaemonumPerDeprecationemIllicita  : Prop
  adiuratioDaemonumPerDeprecationemLicita    : Prop
  -- a3: Lawfulness of adjuring irrational creatures (vain in se; lawful referred to mover)
  adiuratioIrrationalisInSeVana              : Prop
  adiuratioIrrationalisAdMoventemLicita      : Prop
  adiuratioIrrationalisInSeEfficax           : Prop

  -- Core doctrinal state: Quaestio 91 (De Laude Dei)
  -- a1: Praising God with the lips (propter utilitatem laudantium, not to inform God)
  lausVocalisPropterUtilitatemLaudantium     : Prop
  lausCordisExcitaturPerLaudemOris           : Prop
  lausOrisInformatDeumIgnorantem             : Prop
  -- a2: Praising God with song (conveniens to move affections, not strictly necessary)
  cantusInLaudeDeiEstConveniens              : Prop
  cantusDisponitAffectumAdDevotionem         : Prop
  cantusEstNecessariusAbsoluteProOmnibus     : Prop

  -- Core doctrinal state: Quaestio 92 (De Superstitione)
  -- a1: Superstition as a vice contrary to religion by excess of proportion
  superstitioEstVitiumReligioniContrarium    : Prop
  superstitioExceditSecundumProportionem     : Prop
  superstitioEstVitiumPerDefectumTantum      : Prop
  -- a2: Multiple species of superstition distinguished by object and end
  superstitioHabetPluresSpecies              : Prop
  speciesSuperstitionisDistinctae            : SpeciesSuperstitionis → Prop
  superstitioEstSpeciesUnicaIndivisibilis    : Prop

  -- Core doctrinal state: Quaestio 93 (De Superstitione Indebiti Cultus Veri Dei)
  -- a1: Pernicious falsehood in the worship of the true God (ex parte rei / colentis)
  cultusDeiVeriPotestHaberePerniciosum       : Prop
  observatioFigurarumVeterumNuncFalsa        : Prop
  cultusDeiVeriNumquamPotestEsseFalsus       : Prop
  -- a2: Superfluity/excess in the worship of God (proportionate to end and rule, not absolute)
  excessusAbsolutusInCultuDeiImpossibilis    : Prop
  superfluumSecundumRegulamEtFinemPossibile  : Prop
  superfluumAbsolutumInCultuDeiEstPossibile  : Prop

  -- Core doctrinal state: Quaestio 94 (De Idololatria)
  -- a1: Idolatry as a species of superstition exhibiting latria to a creature
  idololatriaEstSpeciesSuperstitionis        : Prop
  latriaUtActusUnivocaUtVirtusAequivoca      : Prop
  idololatriaEstActusVeracisReligionis       : Prop
  -- a2: Idolatry as grave sin (incommunicable latria; refutes Platonists and external conformists)
  idololatriaEstPeccatum                     : Prop
  latriaSoliDeoIncreatoEstIncommunicabilis   : Prop
  simulatioExternaIdololatriaeEstInnocens    : Prop
  -- a3: Idolatry as the gravest of sins ex parte ipsius peccati
  idololatriaExPartePeccatiEstGravissima     : Prop
  exPartePeccantisAliudPotestEsseGravius    : Prop
  idololatriaEstSemperLevePeccatumVeniale    : Prop
  -- a4: Twofold cause of idolatry (dispositive in man, completive in demons)
  causaDispositivaIdololatriaeExParteHominis : Prop
  causaCompletivaExParteDaemonum             : Prop
  triplexCausaDispositivaHumana              : CausaDispositivaIdololatriae → Prop
  causaIdololatriaeNullaExParteHominis      : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 13 Articles) -/

def disputatio_q90_a1 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q90_a1 = 3 ∧
  M.numSedContra id_II_II_q90_a1 = 1 ∧
  M.numResponsiones id_II_II_q90_a1 = 3 ∧
  M.resolvit id_II_II_q90_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q90_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q90_a1 3 3 .distinguishedSecundumQuid

def disputatio_q90_a2 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q90_a2 = 3 ∧
  M.numSedContra id_II_II_q90_a2 = 1 ∧
  M.numResponsiones id_II_II_q90_a2 = 3 ∧
  M.resolvit id_II_II_q90_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q90_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q90_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q90.a3` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q90_a3 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q90_a3 ∧
  M.numObiectiones id_II_II_q90_a3 = 3 ∧
  M.numSedContra id_II_II_q90_a3 = 1 ∧
  M.numResponsiones id_II_II_q90_a3 = 0 ∧
  M.directeResponsus id_II_II_q90_a3 1 ∧
  M.directeResponsus id_II_II_q90_a3 2 ∧
  M.directeResponsus id_II_II_q90_a3 3

def disputatio_q91_a1 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q91_a1 = 3 ∧
  M.numSedContra id_II_II_q91_a1 = 1 ∧
  M.numResponsiones id_II_II_q91_a1 = 3 ∧
  M.resolvit id_II_II_q91_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q91_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q91_a1 3 3 .refutedPremise

def disputatio_q91_a2 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q91_a2 = 5 ∧
  M.numSedContra id_II_II_q91_a2 = 1 ∧
  M.numResponsiones id_II_II_q91_a2 = 5 ∧
  M.resolvit id_II_II_q91_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q91_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q91_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q91_a2 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q91_a2 5 5 .refutedPremise

def disputatio_q92_a1 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q92_a1 = 3 ∧
  M.numSedContra id_II_II_q92_a1 = 1 ∧
  M.numResponsiones id_II_II_q92_a1 = 3 ∧
  M.resolvit id_II_II_q92_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q92_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q92_a1 3 3 .refutedPremise

def disputatio_q92_a2 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q92_a2 = 3 ∧
  M.numSedContra id_II_II_q92_a2 = 1 ∧
  M.numResponsiones id_II_II_q92_a2 = 3 ∧
  M.resolvit id_II_II_q92_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q92_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q92_a2 3 3 .refutedPremise

def disputatio_q93_a1 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q93_a1 = 3 ∧
  M.numSedContra id_II_II_q93_a1 = 1 ∧
  M.numResponsiones id_II_II_q93_a1 = 3 ∧
  M.resolvit id_II_II_q93_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q93_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q93_a1 3 3 .refutedPremise

def disputatio_q93_a2 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q93_a2 = 3 ∧
  M.numSedContra id_II_II_q93_a2 = 1 ∧
  M.numResponsiones id_II_II_q93_a2 = 3 ∧
  M.resolvit id_II_II_q93_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q93_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q93_a2 3 3 .refutedPremise

def disputatio_q94_a1 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q94_a1 = 4 ∧
  M.numSedContra id_II_II_q94_a1 = 1 ∧
  M.numResponsiones id_II_II_q94_a1 = 4 ∧
  M.resolvit id_II_II_q94_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q94_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q94_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q94_a1 4 4 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q94.a2` (3 OBJ, 1 SC, 2 RES; `RES_1 -> OBJ_1`, `RES_2 -> OBJ_2, OBJ_3`). -/
def disputatio_q94_a2 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q94_a2 ∧
  M.numObiectiones id_II_II_q94_a2 = 3 ∧
  M.numSedContra id_II_II_q94_a2 = 1 ∧
  M.numResponsiones id_II_II_q94_a2 = 2 ∧
  M.resolvit id_II_II_q94_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q94_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q94_a2 2 3 .refutedPremise

def disputatio_q94_a3 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q94_a3 = 5 ∧
  M.numSedContra id_II_II_q94_a3 = 1 ∧
  M.numResponsiones id_II_II_q94_a3 = 5 ∧
  M.resolvit id_II_II_q94_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q94_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q94_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q94_a3 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q94_a3 5 5 .refutedPremise

def disputatio_q94_a4 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q94_a4 = 3 ∧
  M.numSedContra id_II_II_q94_a4 = 1 ∧
  M.numResponsiones id_II_II_q94_a4 = 3 ∧
  M.resolvit id_II_II_q94_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q94_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q94_a4 3 3 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-0901..IP-0905 conjunction for `II_II_Q90_Q94_DeIustitia`. -/
def body_implicit_premises (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.ip.ip_0901_dominium_actuum_et_causalitas_moventis ∧
  M.ip.ip_0902_finalitas_signorum_et_asymmetria_laudis ∧
  M.ip.ip_0903_excessus_proportionis_et_specificationes_superstitionis ∧
  M.ip.ip_0904_veritas_significationis_facti_et_regula_cultus ∧
  M.ip.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae

/-- Core doctrinal conjunction for `ST II-II, q. 90` (aa. 1-3: De Adiuratione). -/
def body_q90 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  -- q90.a1: Adjuring a man
  (M.adiuratioHominisPerDeprecationemLicita ∧
   M.adiuratioSubditiPerNecessitatemLicita ∧
   M.adiuratioNonSubditiPerNecessitatemIllicita ∧
   ¬ M.omnisAdiuratioHominisIllicita ∧
   M.actusAdiurantis = .actusHumanus) ∧
  -- q90.a2: Adjuring demons
  (M.adiuratioDaemonumPerCompulsionemLicita ∧
   M.adiuratioDaemonumPerDeprecationemIllicita ∧
   ¬ M.adiuratioDaemonumPerDeprecationemLicita) ∧
  -- q90.a3: Adjuring irrational creatures
  (M.adiuratioIrrationalisInSeVana ∧
   M.adiuratioIrrationalisAdMoventemLicita ∧
   ¬ M.adiuratioIrrationalisInSeEfficax ∧
   ¬ M.qualAdiuratioIrrationalis.simpliciter .adiuratioCreaturaeIrrationalis ∧
   M.qualAdiuratioIrrationalis.secundumQuid ratio_RelataAdMoventem .adiuratioCreaturaeIrrationalis)

/-- Core doctrinal conjunction for `ST II-II, q. 91` (aa. 1-2: De Laude Dei). -/
def body_q91 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  -- q91.a1: Vocal praise
  (M.lausVocalisPropterUtilitatemLaudantium ∧
   M.lausCordisExcitaturPerLaudemOris ∧
   ¬ M.lausOrisInformatDeumIgnorantem ∧
   M.distEssentiaEtEffectusDei.idemRe .lausVocalisEtCordis .lausVocalisEtCordis ∧
   M.distEssentiaEtEffectusDei.differensRatione .lausVocalisEtCordis .cantusSacredInLaude ∧
   M.statusLaudisDei.quoadSe ∧
   ¬ M.statusLaudisDei.quoadNos) ∧
  -- q91.a2: Sacred song
  (M.cantusInLaudeDeiEstConveniens ∧
   M.cantusDisponitAffectumAdDevotionem ∧
   ¬ M.cantusEstNecessariusAbsoluteProOmnibus ∧
   M.ordoModalis.conveniens M.cantusInLaudeDeiEstConveniens ∧
   ¬ M.ordoModalis.necessariumAbsolute M.cantusInLaudeDeiEstConveniens)

/-- Core doctrinal conjunction for `ST II-II, q. 92` (aa. 1-2: De Superstitione). -/
def body_q92 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  -- q92.a1: Superstition as vice contrary to religion by excess of proportion
  (M.superstitioEstVitiumReligioniContrarium ∧
   M.superstitioExceditSecundumProportionem ∧
   ¬ M.superstitioEstVitiumPerDefectumTantum ∧
   M.mediumReligionis = .mediumRationis ∧
   M.causalitasSuperstitionis = .perSe) ∧
  -- q92.a2: Multiple species of superstition
  (M.superstitioHabetPluresSpecies ∧
   ¬ M.superstitioEstSpeciesUnicaIndivisibilis ∧
   M.speciesSuperstitionisDistinctae .indebitusCultusVeriDei ∧
   M.speciesSuperstitionisDistinctae .idololatria ∧
   M.speciesSuperstitionisDistinctae .divinatio ∧
   M.speciesSuperstitionisDistinctae .observantiaeVanae)

/-- Core doctrinal conjunction for `ST II-II, q. 93` (aa. 1-2: De Indebito Cultu Veri Dei). -/
def body_q93 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  -- q93.a1: Pernicious falsehood in worship of the true God
  (M.cultusDeiVeriPotestHaberePerniciosum ∧
   M.observatioFigurarumVeterumNuncFalsa ∧
   ¬ M.cultusDeiVeriNumquamPotestEsseFalsus) ∧
  -- q93.a2: Superfluity/excess in worship of God
  (M.excessusAbsolutusInCultuDeiImpossibilis ∧
   M.superfluumSecundumRegulamEtFinemPossibile ∧
   ¬ M.superfluumAbsolutumInCultuDeiEstPossibile ∧
   ¬ M.qualExcessusCultus.simpliciter .excessusProportionisInCultu ∧
   M.qualExcessusCultus.secundumQuid ratio_ExQuantitateProportionis .excessusProportionisInCultu ∧
   estLexVera M.lexCultusDivini ∧
   M.lexCultusDivini.praecipit .lausVocalisEtCordis ∧
   M.derivatioLegisCultus = .determinatio)

/-- Core doctrinal conjunction for `ST II-II, q. 94` (aa. 1-4: De Idololatria). -/
def body_q94 (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  -- q94.a1: Idolatry as species of superstition
  (M.idololatriaEstSpeciesSuperstitionis ∧
   M.latriaUtActusUnivocaUtVirtusAequivoca ∧
   ¬ M.idololatriaEstActusVeracisReligionis ∧
   M.analogiaLatriaeUtActus = .univocum ∧
   M.analogiaLatriaeUtVirtus = .aequivocum) ∧
  -- q94.a2: Idolatry as sin
  (M.idololatriaEstPeccatum ∧
   M.latriaSoliDeoIncreatoEstIncommunicabilis ∧
   ¬ M.simulatioExternaIdololatriaeEstInnocens ∧
   M.gradusSoliDeoDebitus = .actusPurusDeus) ∧
  -- q94.a3: Idolatry as gravest sin ex parte peccati
  (M.idololatriaExPartePeccatiEstGravissima ∧
   M.exPartePeccantisAliudPotestEsseGravius ∧
   ¬ M.idololatriaEstSemperLevePeccatumVeniale ∧
   M.qualGravitasIdololatriae.simpliciter .idololatriaUtGravisPeccatum ∧
   M.qualGravitasIdololatriae.secundumQuid ratio_ExPartePeccantis .idololatriaUtGravisPeccatum) ∧
  -- q94.a4: Twofold cause of idolatry
  (M.causaDispositivaIdololatriaeExParteHominis ∧
   M.causaCompletivaExParteDaemonum ∧
   ¬ M.causaIdololatriaeNullaExParteHominis ∧
   M.triplexCausaDispositivaHumana .affectioInordinataErgaHomines ∧
   M.triplexCausaDispositivaHumana .naturalisDelectatioInImaginibus ∧
   M.triplexCausaDispositivaHumana .ignorantiaVeriCreatoris)

/-- Conjunction of all 13 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  disputatio_q90_a1 M ∧ disputatio_q90_a2 M ∧ disputatio_q90_a3 M ∧
  disputatio_q91_a1 M ∧ disputatio_q91_a2 M ∧
  disputatio_q92_a1 M ∧ disputatio_q92_a2 M ∧
  disputatio_q93_a1 M ∧ disputatio_q93_a2 M ∧
  disputatio_q94_a1 M ∧ disputatio_q94_a2 M ∧ disputatio_q94_a3 M ∧ disputatio_q94_a4 M

/--
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Laus", "Superstitio", "CultusDivinus", "Idololatria", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 90-94, explicitly integrating ImplicitPremises IP-0901..IP-0905 and all 13 Disputatio graphs (including both non-bijective articles II-II.q90.a3 and II-II.q94.a2) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  body_implicit_premises M ∧
  body_q90 M ∧
  body_q91 M ∧
  body_q92 M ∧
  body_q93 M ∧
  body_q94 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 13 Articles) -/

/--
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Iuramentum", "ActusHumanus", "ActusHominis"]
@english_summary "It is lawful to adjure a man per modum deprecationis (appealing through reverence for God's name) and to bind a subject per modum necessitatis, whereas compelling a non-subject is unlawful usurpation (IP-0901)."
-/
theorem thm_II_II_q90_a1 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0901_dominium_actuum_et_causalitas_moventis ∧
    M.adiuratioHominisPerDeprecationemLicita ∧
    M.adiuratioSubditiPerNecessitatemLicita ∧
    M.adiuratioNonSubditiPerNecessitatemIllicita ∧
    ¬ M.omnisAdiuratioHominisIllicita ∧
    M.actusAdiurantis = .actusHumanus ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (ModusAdiurandi.perModumDeprecationis ≠ ModusAdiurandi.perModumCompulsionis) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  refine ⟨hip1, h1, h2, h3, h4, h5, (M.ip.bridge_ip_0901_dominium_et_distinguo hip1).1, ?_⟩
  decide

/--
@provenance st_id="II-II.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Simpliciter", "SecundumQuid"]
@english_summary "It is lawful to adjure demons per modum compulsionis by divine power to repulse harm, whereas adjuring demons per modum deprecationis is unlawful as savoring of fellowship with them (IP-0901)."
-/
theorem thm_II_II_q90_a2 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0901_dominium_actuum_et_causalitas_moventis ∧
    M.adiuratioDaemonumPerCompulsionemLicita ∧
    M.adiuratioDaemonumPerDeprecationemIllicita ∧
    ¬ M.adiuratioDaemonumPerDeprecationemLicita := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3⟩

/--
@provenance st_id="II-II.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Motus", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Non-bijective Disputatio theorem for II-II.q90.a3: adjuring an irrational creature in se is vain and unlawful (simpliciter), whereas referring the adjuration to its rational or divine mover (secundum quid) is lawful (IP-0901)."
-/
theorem thm_II_II_q90_a3 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0901_dominium_actuum_et_causalitas_moventis ∧
    M.adiuratioIrrationalisInSeVana ∧
    M.adiuratioIrrationalisAdMoventemLicita ∧
    ¬ M.adiuratioIrrationalisInSeEfficax ∧
    ¬ M.qualAdiuratioIrrationalis.simpliciter .adiuratioCreaturaeIrrationalis ∧
    M.qualAdiuratioIrrationalis.secundumQuid ratio_RelataAdMoventem .adiuratioCreaturaeIrrationalis ∧
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter (Ratio.mk "adiuratioCreaturaeIrrationalisInSe") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "adiuratioCreaturaeIrrationalisInSe")) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, ⟨h1, h2, h3, h4, h5⟩⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, h5, (M.ip.bridge_ip_0901_dominium_et_distinguo hip1).2⟩

/--
@provenance st_id="II-II.q91.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Laus", "IdemRe", "DifferensRatione", "QuoadSe", "QuoadNos"]
@english_summary "God should be praised with the lips not to inform Him (since He inspects the heart), but propter utilitatem laudantium to kindle interior devotion and edify others, praising His effects though His essence transcends praise (IP-0902)."
-/
theorem thm_II_II_q91_a1 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0902_finalitas_signorum_et_asymmetria_laudis ∧
    M.lausVocalisPropterUtilitatemLaudantium ∧
    M.lausCordisExcitaturPerLaudemOris ∧
    ¬ M.lausOrisInformatDeumIgnorantem ∧
    M.distEssentiaEtEffectusDei.idemRe .lausVocalisEtCordis .lausVocalisEtCordis ∧
    M.distEssentiaEtEffectusDei.differensRatione .lausVocalisEtCordis .cantusSacredInLaude ∧
    M.statusLaudisDei.quoadSe ∧
    ¬ M.statusLaudisDei.quoadNos := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨⟨h1, h2, h3, h4, h5, h6, h7⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4, h5, h6, h7⟩

/--
@provenance st_id="II-II.q91.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Laus", "Cantus", "Conveniens"]
@english_summary "Sacred song is fittingly (conveniens) employed in divine praises to dispose human affections toward devotion, without being absolutely necessary for every person or superior to preaching (IP-0902)."
-/
theorem thm_II_II_q91_a2 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0902_finalitas_signorum_et_asymmetria_laudis ∧
    M.cantusInLaudeDeiEstConveniens ∧
    M.cantusDisponitAffectumAdDevotionem ∧
    ¬ M.cantusEstNecessariusAbsoluteProOmnibus ∧
    M.ordoModalis.conveniens M.cantusInLaudeDeiEstConveniens ∧
    M.ordoModalis.possibile M.cantusInLaudeDeiEstConveniens ∧
    ¬ M.ordoModalis.necessariumAbsolute M.cantusInLaudeDeiEstConveniens := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, ⟨h1, h2, h3, h4, h5⟩⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4, M.ordoModalis.conv_impl_poss _ h4, h5⟩

/--
@provenance st_id="II-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superstitio", "Virtus", "Vitium", "MediumRei", "MediumRationis", "PerSe", "PerAccidens"]
@english_summary "Superstition is a vice contrary to the moral virtue of religion by excess, not in absolute quantity, but according to proportion by offering worship to whom it ought not or in a manner it ought not (IP-0903)."
-/
theorem thm_II_II_q92_a1 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0903_excessus_proportionis_et_specificationes_superstitionis ∧
    M.superstitioEstVitiumReligioniContrarium ∧
    M.superstitioExceditSecundumProportionem ∧
    ¬ M.superstitioEstVitiumPerDefectumTantum ∧
    M.mediumReligionis = .mediumRationis ∧
    M.causalitasSuperstitionis = .perSe ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_0903_medium_et_excessus hip3
  exact ⟨hip3, h1, h2, h3, h4, h5, hBridge.1, hBridge.2.1⟩

/--
@provenance st_id="II-II.q92.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superstitio", "CultusDivinus", "Idololatria", "Vitium"]
@english_summary "Superstition has multiple species distinguished by diverse objects and ends: undue worship of the true God, idolatry, divination, and vain observances (IP-0903)."
-/
theorem thm_II_II_q92_a2 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0903_excessus_proportionis_et_specificationes_superstitionis ∧
    M.superstitioHabetPluresSpecies ∧
    ¬ M.superstitioEstSpeciesUnicaIndivisibilis ∧
    M.speciesSuperstitionisDistinctae .indebitusCultusVeriDei ∧
    M.speciesSuperstitionisDistinctae .idololatria ∧
    M.speciesSuperstitionisDistinctae .divinatio ∧
    M.speciesSuperstitionisDistinctae .observantiaeVanae := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, ⟨h1, h2, h3, h4, h5, h6⟩⟩, _⟩
  exact ⟨hip3, h1, h2, h3, h4, h5, h6⟩

/--
@provenance st_id="II-II.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CultusDivinus", "Superstitio", "Vitium"]
@english_summary "There can be pernicious falsehood in the outward worship of the true God, either ex parte rei significatae (as in observing ceased Old-Law figures) or ex parte colentis acting against ecclesial institution (IP-0904)."
-/
theorem thm_II_II_q93_a1 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0904_veritas_significationis_facti_et_regula_cultus ∧
    M.cultusDeiVeriPotestHaberePerniciosum ∧
    M.observatioFigurarumVeterumNuncFalsa ∧
    ¬ M.cultusDeiVeriNumquamPotestEsseFalsus := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q93.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CultusDivinus", "Lex", "Simpliciter", "SecundumQuid"]
@english_summary "In divine worship there can be no excess according to absolute quantity, but excess according to proportion occurs when practices exceed the threefold end of worship or violate divine and ecclesial law (IP-0904)."
-/
theorem thm_II_II_q93_a2 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0904_veritas_significationis_facti_et_regula_cultus ∧
    M.excessusAbsolutusInCultuDeiImpossibilis ∧
    M.superfluumSecundumRegulamEtFinemPossibile ∧
    ¬ M.superfluumAbsolutumInCultuDeiEstPossibile ∧
    ¬ M.qualExcessusCultus.simpliciter .excessusProportionisInCultu ∧
    M.qualExcessusCultus.secundumQuid ratio_ExQuantitateProportionis .excessusProportionisInCultu ∧
    M.lexCultusDivini.estOrdinatioRationis ∧
    M.lexCultusDivini.adBonumCommune ∧
    M.lexCultusDivini.aCuraCommunitatis ∧
    M.lexCultusDivini.promulgatio ∧
    M.lexCultusDivini.praecipit .lausVocalisEtCordis ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, ⟨h1, h2, h3, h4, h5, h6, h7, _⟩⟩, _⟩
  have hBridge := M.ip.bridge_ip_0904_lex_cultus_et_veritas hip4
  have hLex := hBridge.1 M.lexCultusDivini h6
  exact ⟨hip4, h1, h2, h3, h4, h5, hLex.1, hLex.2.1, hLex.2.2.1, hLex.2.2.2, h7, hBridge.2⟩

/--
@provenance st_id="II-II.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Latria", "Superstitio", "AnalogiaEntis"]
@english_summary "Idolatry is rightly reckoned a species of superstition because it gives divine worship (latria) to a creature; latria as an external act is univocal, while as the virtue of religion it is equivocal (IP-0905)."
-/
theorem thm_II_II_q94_a1 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae ∧
    M.idololatriaEstSpeciesSuperstitionis ∧
    M.latriaUtActusUnivocaUtVirtusAequivoca ∧
    ¬ M.idololatriaEstActusVeracisReligionis ∧
    M.analogiaLatriaeUtActus = .univocum ∧
    M.analogiaLatriaeUtVirtus = .aequivocum ∧
    (AnalogiaEntis.univocum ≠ AnalogiaEntis.aequivocum) := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_0905_latria_gradus_et_analogia hip5
  exact ⟨hip5, h1, h2, h3, h4, h5, hBridge.2.1⟩

/--
@provenance st_id="II-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Latria", "GradusEntis", "ActusPurus"]
@english_summary "Non-bijective Disputatio theorem for II-II.q94.a2: idolatry is always a grave sin—both when joined to false Platonist belief and in outward simulation—because latria belongs incommunicably to ActusPurus alone (IP-0905)."
-/
theorem thm_II_II_q94_a2 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae ∧
    M.idololatriaEstPeccatum ∧
    M.latriaSoliDeoIncreatoEstIncommunicabilis ∧
    ¬ M.simulatioExternaIdololatriaeEstInnocens ∧
    M.gradusSoliDeoDebitus = .actusPurusDeus ∧
    (GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaSeparataAngelus ∧
     GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
     GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCorporeaBruta) := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, ⟨h1, h2, h3, h4⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_0905_latria_gradus_et_analogia hip5
  exact ⟨hip5, h1, h2, h3, h4, hBridge.1⟩

/--
@provenance st_id="II-II.q94.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Simpliciter", "SecundumQuid"]
@english_summary "Ex parte ipsius peccati (simpliciter), idolatry is the gravest of sins as royal treason introducing another god into the world, though ex parte peccantis (secundum quid) a sin of greater malice or knowledge can be graver (IP-0905)."
-/
theorem thm_II_II_q94_a3 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae ∧
    M.idololatriaExPartePeccatiEstGravissima ∧
    M.exPartePeccantisAliudPotestEsseGravius ∧
    ¬ M.idololatriaEstSemperLevePeccatumVeniale ∧
    M.qualGravitasIdololatriae.simpliciter .idololatriaUtGravisPeccatum ∧
    M.qualGravitasIdololatriae.secundumQuid ratio_ExPartePeccantis .idololatriaUtGravisPeccatum := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q94.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Vitium", "Natura"]
@english_summary "Idolatry had a twofold cause: a dispositive cause on the part of man (inordinate affection, natural delight in images, and ignorance of the Creator) and a completive cause on the part of demons (IP-0905)."
-/
theorem thm_II_II_q94_a4 (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0905_singularitas_latriae_gravitas_et_causa_idololatriae ∧
    M.causaDispositivaIdololatriaeExParteHominis ∧
    M.causaCompletivaExParteDaemonum ∧
    ¬ M.causaIdololatriaeNullaExParteHominis ∧
    M.triplexCausaDispositivaHumana .affectioInordinataErgaHomines ∧
    M.triplexCausaDispositivaHumana .naturalisDelectatioInImaginibus ∧
    M.triplexCausaDispositivaHumana .ignorantiaVeriCreatoris := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6⟩⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, h5, h6⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (Both Flagged Articles) -/

/--
@provenance st_id="II-II.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Motus"]
@english_summary "Non-bijective Disputatio theorem for II-II.q90.a3 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q90_a3_non_bijective
    (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q90_a3 ∧
    M.numObiectiones id_II_II_q90_a3 = 3 ∧
    M.numSedContra id_II_II_q90_a3 = 1 ∧
    M.numResponsiones id_II_II_q90_a3 = 0 ∧
    M.numResponsiones id_II_II_q90_a3 < M.numObiectiones id_II_II_q90_a3 ∧
    M.directeResponsus id_II_II_q90_a3 1 ∧
    M.directeResponsus id_II_II_q90_a3 2 ∧
    M.directeResponsus id_II_II_q90_a3 3 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Latria"]
@english_summary "Non-bijective Disputatio theorem for II-II.q94.a2 certifying 3 OBJ, 1 SC, 2 RES with many-to-one mapping RES_1 -> OBJ_1 and RES_2 -> OBJ_2, OBJ_3."
-/
theorem disputatio_II_II_q94_a2_non_bijective
    (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q94_a2 ∧
    M.numObiectiones id_II_II_q94_a2 = 3 ∧
    M.numSedContra id_II_II_q94_a2 = 1 ∧
    M.numResponsiones id_II_II_q94_a2 = 2 ∧
    M.numResponsiones id_II_II_q94_a2 < M.numObiectiones id_II_II_q94_a2 ∧
    M.resolvit id_II_II_q94_a2 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q94_a2 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q94_a2 2 3 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, hSC, hRes, hR1, hR2, hR3⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hR1, hR2, hR3⟩
  omega

/--
@provenance st_id="II-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Idololatria"]
@english_summary "Summary theorem certifying both non-bijective Disputatio articles across II_II_Q90_Q94_DeIustitia (II-II.q90.a3 and II-II.q94.a2)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q90_Q94_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q90_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q94_a2 :=
  ⟨(disputatio_II_II_q90_a3_non_bijective M hB).1,
   (disputatio_II_II_q94_a2_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical Ω₀ witness satisfying `RespondeoBody` for Verifier instantiation and mutant flipping. -/
private def canonicalWitness : II_II_Q90_Q94_DeIustitiaState where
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
  actusAdiurantis := .actusHumanus
  qualAdiuratioIrrationalis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_RelataAdMoventem ∧ x = .adiuratioCreaturaeIrrationalis
  }
  distEssentiaEtEffectusDei := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  statusLaudisDei := {
    quoadSe := True
    quoadNos := False
  }
  mediumReligionis := .mediumRationis
  causalitasSuperstitionis := .perSe
  qualExcessusCultus := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ExQuantitateProportionis ∧ x = .excessusProportionisInCultu
  }
  lexCultusDivini := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .lausVocalisEtCordis
  }
  derivatioLegisCultus := .determinatio
  gradusSoliDeoDebitus := .actusPurusDeus
  analogiaLatriaeUtActus := .univocum
  analogiaLatriaeUtVirtus := .aequivocum
  qualGravitasIdololatriae := {
    simpliciter := fun x => x = .idololatriaUtGravisPeccatum
    secundumQuid := fun r x =>
      r = ratio_ExPartePeccantis ∧ x = .idololatriaUtGravisPeccatum
  }
  adiuratioHominisPerDeprecationemLicita := True
  adiuratioSubditiPerNecessitatemLicita := True
  adiuratioNonSubditiPerNecessitatemIllicita := True
  omnisAdiuratioHominisIllicita := False
  adiuratioDaemonumPerCompulsionemLicita := True
  adiuratioDaemonumPerDeprecationemIllicita := True
  adiuratioDaemonumPerDeprecationemLicita := False
  adiuratioIrrationalisInSeVana := True
  adiuratioIrrationalisAdMoventemLicita := True
  adiuratioIrrationalisInSeEfficax := False
  lausVocalisPropterUtilitatemLaudantium := True
  lausCordisExcitaturPerLaudemOris := True
  lausOrisInformatDeumIgnorantem := False
  cantusInLaudeDeiEstConveniens := True
  cantusDisponitAffectumAdDevotionem := True
  cantusEstNecessariusAbsoluteProOmnibus := False
  superstitioEstVitiumReligioniContrarium := True
  superstitioExceditSecundumProportionem := True
  superstitioEstVitiumPerDefectumTantum := False
  superstitioHabetPluresSpecies := True
  speciesSuperstitionisDistinctae := fun _ => True
  superstitioEstSpeciesUnicaIndivisibilis := False
  cultusDeiVeriPotestHaberePerniciosum := True
  observatioFigurarumVeterumNuncFalsa := True
  cultusDeiVeriNumquamPotestEsseFalsus := False
  excessusAbsolutusInCultuDeiImpossibilis := True
  superfluumSecundumRegulamEtFinemPossibile := True
  superfluumAbsolutumInCultuDeiEstPossibile := False
  idololatriaEstSpeciesSuperstitionis := True
  latriaUtActusUnivocaUtVirtusAequivoca := True
  idololatriaEstActusVeracisReligionis := False
  idololatriaEstPeccatum := True
  latriaSoliDeoIncreatoEstIncommunicabilis := True
  simulatioExternaIdololatriaeEstInnocens := False
  idololatriaExPartePeccatiEstGravissima := True
  exPartePeccantisAliudPotestEsseGravius := True
  idololatriaEstSemperLevePeccatumVeniale := False
  causaDispositivaIdololatriaeExParteHominis := True
  causaCompletivaExParteDaemonum := True
  triplexCausaDispositivaHumana := fun _ => True
  causaIdololatriaeNullaExParteHominis := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q91_a2 ∨ aid = id_II_II_q94_a3 then 5
    else if aid = id_II_II_q94_a1 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q91_a2 ∨ aid = id_II_II_q94_a3 then 5
    else if aid = id_II_II_q94_a1 then 4
    else if aid = id_II_II_q90_a3 then 0
    else if aid = id_II_II_q94_a2 then 2
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q90_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q90_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q91_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q91_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q92_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q92_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q93_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q93_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    aid = id_II_II_q90_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q90_a3 ∨ aid = id_II_II_q94_a2

/--
@provenance st_id="II-II.q94.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Laus", "Superstitio", "CultusDivinus", "Idololatria"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q90_Q94_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0901_holds, defaultIP_0902_holds, defaultIP_0903_holds,
           defaultIP_0904_holds, defaultIP_0905_holds⟩, ?_⟩
  simp [body_q90, body_q91, body_q92, body_q93, body_q94, body_disputatio,
        canonicalWitness, estLexVera,
        disputatio_q90_a1, disputatio_q90_a2, disputatio_q90_a3,
        disputatio_q91_a1, disputatio_q91_a2,
        disputatio_q92_a1, disputatio_q92_a2,
        disputatio_q93_a1, disputatio_q93_a2,
        disputatio_q94_a1, disputatio_q94_a2, disputatio_q94_a3, disputatio_q94_a4,
        id_II_II_q90_a1, id_II_II_q90_a2, id_II_II_q90_a3,
        id_II_II_q91_a1, id_II_II_q91_a2,
        id_II_II_q92_a1, id_II_II_q92_a2,
        id_II_II_q93_a1, id_II_II_q93_a2,
        id_II_II_q94_a1, id_II_II_q94_a2, id_II_II_q94_a3, id_II_II_q94_a4,
        ratio_RelataAdMoventem, ratio_ExQuantitateProportionis, ratio_ExPartePeccantis]

/--
@provenance st_id="II-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Superstitio", "Idololatria"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (claiming demonic deprecation is lawful, absolute excess in worship is possible, or outward idolatrous simulation is innocent) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q90_Q94_DeIustitiaState, M.adiuratioDaemonumPerDeprecationemLicita ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q90_Q94_DeIustitiaState, M.superfluumAbsolutumInCultuDeiEstPossibile ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q90_Q94_DeIustitiaState, M.simulatioExternaIdololatriaeEstInnocens ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with adiuratioDaemonumPerDeprecationemLicita := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with superfluumAbsolutumInCultuDeiEstPossibile := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with simulatioExternaIdololatriaeEstInnocens := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q90_a2 _ hB).2.2.2 trivial
  · intro hB
    exact (thm_II_II_q93_a2 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q94_a2 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Latria"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0901) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q90_Q94_DeIustitiaState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q90_Q94_DeIustitia.ip_phys_0901_cosmologia_elementorum_et_orbium
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0901_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q90_Q94_DeIustitia
