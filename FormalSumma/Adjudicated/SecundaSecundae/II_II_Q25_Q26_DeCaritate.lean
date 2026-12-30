import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q25_Q26_DeCaritate

/-!
@provenance st_id="II-II.q25.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Ratio", "Natura", "Habitus", "Virtus", "BonumCommune", "StatusViae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Participatio", "IdemRe", "DifferensRatione", "Conveniens"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 25-26 (De Caritate: obiectum et ordo caritatis), covering all 25 articles, explicit ImplicitPremises (IP-0251..IP-0255) integration without PhysicalCosmology leakage, and many-to-many Disputatio resolution theorems."
-/
namespace FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q25_Q26_DeCaritate

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Distinction between friendship-love (*amor amicitiae*) and desire-love (*amor concupiscentiae*). -/
inductive ModusAmoris where
  | amorAmicitiae
  | amorConcupiscentiae
  deriving DecidableEq, Repr

/-- Dual measure of degrees in the order of charity (`II-II.q26.a7-a12`). -/
inductive MensuraCaritatis where
  | exParteObiecti
  | exParteDiligentis
  deriving DecidableEq, Repr

/-- Canonical finite carrier of charity-object and order referents across `II-II` qq. 25-26. -/
inductive LocusCaritatis where
  | deusIpse
  | habitusCaritatis
  | homoIpse
  | corpusProprium
  | proximusIustus
  | proximusPeccator
  | inimicus
  | angelusBeatus
  | daemonDamnatus
  | creaturaIrrationalis
  | culpaPeccati
  | pater
  | mater
  | filius
  | uxor
  | benefactor
  | beneficiatus
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q25_a1  : ArticulusId := ⟨"II-II.q25.a1"⟩
def id_II_II_q25_a2  : ArticulusId := ⟨"II-II.q25.a2"⟩
def id_II_II_q25_a3  : ArticulusId := ⟨"II-II.q25.a3"⟩
def id_II_II_q25_a4  : ArticulusId := ⟨"II-II.q25.a4"⟩
def id_II_II_q25_a5  : ArticulusId := ⟨"II-II.q25.a5"⟩
def id_II_II_q25_a6  : ArticulusId := ⟨"II-II.q25.a6"⟩
def id_II_II_q25_a7  : ArticulusId := ⟨"II-II.q25.a7"⟩
def id_II_II_q25_a8  : ArticulusId := ⟨"II-II.q25.a8"⟩
def id_II_II_q25_a9  : ArticulusId := ⟨"II-II.q25.a9"⟩
def id_II_II_q25_a10 : ArticulusId := ⟨"II-II.q25.a10"⟩
def id_II_II_q25_a11 : ArticulusId := ⟨"II-II.q25.a11"⟩
def id_II_II_q25_a12 : ArticulusId := ⟨"II-II.q25.a12"⟩

def id_II_II_q26_a1  : ArticulusId := ⟨"II-II.q26.a1"⟩
def id_II_II_q26_a2  : ArticulusId := ⟨"II-II.q26.a2"⟩
def id_II_II_q26_a3  : ArticulusId := ⟨"II-II.q26.a3"⟩
def id_II_II_q26_a4  : ArticulusId := ⟨"II-II.q26.a4"⟩
def id_II_II_q26_a5  : ArticulusId := ⟨"II-II.q26.a5"⟩
def id_II_II_q26_a6  : ArticulusId := ⟨"II-II.q26.a6"⟩
def id_II_II_q26_a7  : ArticulusId := ⟨"II-II.q26.a7"⟩
def id_II_II_q26_a8  : ArticulusId := ⟨"II-II.q26.a8"⟩
def id_II_II_q26_a9  : ArticulusId := ⟨"II-II.q26.a9"⟩
def id_II_II_q26_a10 : ArticulusId := ⟨"II-II.q26.a10"⟩
def id_II_II_q26_a11 : ArticulusId := ⟨"II-II.q26.a11"⟩
def id_II_II_q26_a12 : ArticulusId := ⟨"II-II.q26.a12"⟩
def id_II_II_q26_a13 : ArticulusId := ⟨"II-II.q26.a13"⟩

def ratio_PropterDeum                  : Ratio := ⟨"propter Deum"⟩
def ratio_ExConcupiscentia             : Ratio := ⟨"amore concupiscentiae"⟩
def ratio_SecundumNaturam              : Ratio := ⟨"secundum naturam"⟩
def ratio_SecundumSensibilemNaturam    : Ratio := ⟨"secundum hominem exteriorem"⟩
def ratio_InCommuniEtPraeparatione     : Ratio := ⟨"in communi et praeparatione animi"⟩
def ratio_SecundumAliamNecessitudinem  : Ratio := ⟨"in materia propria necessitudinis"⟩
def ratio_SecundumAffectumLaboris      : Ratio := ⟨"secundum affectum laboris"⟩
def ratio_SecundumConiunctionem        : Ratio := ⟨"secundum coniunctionem carnis"⟩

/-! ### Canonical Domain State (`II_II_Q25_Q26_DeCaritateState`) -/

/--
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Ratio", "Natura", "Habitus", "StatusViae"]
@english_summary "Open record state for ST II-II qq. 25-26 unifying explicit ImplicitPremises (IP-0251..IP-0255), Kernel interfaces, doctrinal propositions for all 25 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q25_Q26_DeCaritateState where
  -- Explicit unstated bridge premises (IP-0251..IP-0255; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q25_Q26_DeCaritate

  -- Kernel structural interfaces
  ordoModalis                : OrdoModalis
  distHabitusDeiEtProximi    : DistinctioReEtRatione LocusCaritatis
  distNaturaEtCulpa          : DistinctioReEtRatione LocusCaritatis
  qualCaritasIrrationalium   : QualifiedPred LocusCaritatis Ratio
  qualAmorSuiPeccatorum      : QualifiedPred LocusCaritatis Ratio
  qualPraecedentiaSanguinis  : QualifiedPred LocusCaritatis Ratio
  statusLoci                 : LocusCaritatis → StatusViae
  modusAmorisLoci            : LocusCaritatis → ModusAmoris
  causalitasPaterna          : CausalitasModus

  -- Core doctrinal state: Quaestio 25 (De Obiecto Caritatis)
  -- a1: God and neighbor
  caritasExtenditAdProximum              : Prop
  solusDeusSineProximoDiligendus         : Prop
  ratioDiligendiProximumEstDeus          : Prop
  unusHabitusCaritatisDeiEtProximi       : Prop
  -- a2: Loving charity out of charity
  caritasEstExCaritateDiligenda          : Prop
  caritasDiligiturAmoreAmicitiae         : Prop
  caritasDiligiturUtBonumQuoDiligimus    : Prop
  -- a3: Irrational creatures
  irrationalesDiligunturAmoreAmicitiae   : Prop
  irrationalesDiligunturAdHonoremDei     : Prop
  -- a4: Loving oneself out of charity
  homoDebetSeipsumDiligereExCaritate     : Prop
  unitasCumSeipsoPriorUnioneCumAltero    : Prop
  -- a5: Loving one's own body
  corpusPropriumSecundumNaturamDiligendum : Prop
  corruptioCulpaeInCorporeDiligenda       : Prop
  -- a6: Loving sinners
  peccatoresDiligendiSecundumNaturam     : Prop
  peccatoresDiligendiSecundumCulpam      : Prop
  -- a7: Whether sinners love themselves
  peccatoresSeipsosDiliguntSimpliciter   : Prop
  peccatoresSeipsosDiliguntSecundumQuid  : Prop
  -- a8: Loving enemies
  inimiciDiligendiInCommuniEtPraeparatione : Prop
  inimiciDiligendiInquantumInimici       : Prop
  -- a9: Signs and effects of love toward enemies
  signaCommuniaInimicisNonSubtrahenda    : Prop
  signaSpecialiaSemperNecessariaAdSalutem : Prop
  signaSpecialiaInNecessitateDebita      : Prop
  -- a10: Loving the angels
  angeliExCaritateDiligendi              : Prop
  angeliSociiBeatitudinis                : Prop
  -- a11: Loving the demons
  daemonesExCaritateDiligendi            : Prop
  obstinatioDaemonumExcluditBeatitudinem : Prop
  -- a12: Fourfold enumeration
  enumeratioQuattuorDiligendorumConveniens : Prop
  quattuorDiligendaSuntDeusIpseEtProximusEtCorpus : Prop

  -- Core doctrinal state: Quaestio 26 (De Ordine Caritatis)
  -- a1: Existence of order in charity
  estOrdoInCaritate                      : Prop
  ordoSecundumRelationemAdPrincipium     : Prop
  -- a2: God above neighbor
  deusDiligendusPlusQuamProximus         : Prop
  proximusPerParticipationemBeatitudinis : Prop
  -- a3: God above self
  deusDiligendusPlusQuamSeipsum          : Prop
  parsAmatTotumPlusQuamSeipsam           : Prop
  -- a4: Self above neighbor (spiritual good)
  seipsumPlusQuamProximumQuoadSpiritualia : Prop
  licetPeccareProProximo                 : Prop
  -- a5: Neighbor above one's own body
  proximusDiligendusPlusQuamCorpus       : Prop
  corpusDiligendumPlusQuamProximum       : Prop
  -- a6: One neighbor more than another
  unusProximusDiligendusPlusQuamAlter    : Prop
  omnesProximiAequaliterDiligendiAffectu : Prop
  -- a7: Better vs. more closely united
  melioriOptandumMaiusBonumExObiecto     : Prop
  coniunctusDiligiturIntensiusExDiligente : Prop
  meliorSemperIntensiusDiligitur         : Prop
  -- a8: Blood ties vs. other ties
  consanguineiSimpliciterMagisDiligendi  : Prop
  aliaeNecessitudinesInSuoGenere         : Prop
  -- a9: Children vs. father
  paterMagisDiligendusUtPrincipium       : Prop
  filiusDiligiturIntensiusUtOpusProprium : Prop
  -- a10: Mother vs. father
  paterPlusPerSeSecundumRationemPrincipii : Prop
  materPlusSecundumAffectumLaboris       : Prop
  -- a11: Wife vs. father and mother
  parentesMagisUtPrincipiumEtReverentia  : Prop
  uxorMagisSecundumConiunctionemIntensius : Prop
  -- a12: Benefactor vs. beneficiary
  benefactorMagisExDebitoGratitudinis    : Prop
  benefactorDiligitBeneficiatumIntensius : Prop
  -- a13: Order of charity in heaven
  ordoCaritatisManetInPatria             : Prop
  ordoCaritatisCessatInPatria            : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra         : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 25 Articles) -/

def disputatio_q25_a1 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a1 = 3 ∧
  M.numSedContra id_II_II_q25_a1 = 1 ∧
  M.numResponsiones id_II_II_q25_a1 = 3 ∧
  M.resolvit id_II_II_q25_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q25_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a1 3 3 .refutedPremise

def disputatio_q25_a2 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a2 = 3 ∧
  M.numSedContra id_II_II_q25_a2 = 1 ∧
  M.numResponsiones id_II_II_q25_a2 = 3 ∧
  M.resolvit id_II_II_q25_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a2 3 3 .refutedPremise

/-- Non-bijective many-to-many Disputatio predicate for `II-II.q25.a3` (`RES_3 -> OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q25_a3 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q25_a3 ∧
  M.numObiectiones id_II_II_q25_a3 = 3 ∧
  M.numSedContra id_II_II_q25_a3 = 1 ∧
  M.numResponsiones id_II_II_q25_a3 = 3 ∧
  M.resolvit id_II_II_q25_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a3 3 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a3 3 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q25.a4` (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_2). -/
def disputatio_q25_a4 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q25_a4 ∧
  M.numObiectiones id_II_II_q25_a4 = 3 ∧
  M.numSedContra id_II_II_q25_a4 = 1 ∧
  M.numResponsiones id_II_II_q25_a4 = 2 ∧
  M.directeResponsus id_II_II_q25_a4 2 ∧
  M.resolvit id_II_II_q25_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a4 2 3 .refutedPremise

def disputatio_q25_a5 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a5 = 3 ∧
  M.numSedContra id_II_II_q25_a5 = 1 ∧
  M.numResponsiones id_II_II_q25_a5 = 3 ∧
  M.resolvit id_II_II_q25_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a5 3 3 .refutedPremise

def disputatio_q25_a6 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a6 = 5 ∧
  M.numSedContra id_II_II_q25_a6 = 1 ∧
  M.numResponsiones id_II_II_q25_a6 = 5 ∧
  M.resolvit id_II_II_q25_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a6 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q25_a6 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q25_a6 5 5 .refutedPremise

def disputatio_q25_a7 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a7 = 3 ∧
  M.numSedContra id_II_II_q25_a7 = 1 ∧
  M.numResponsiones id_II_II_q25_a7 = 3 ∧
  M.resolvit id_II_II_q25_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a7 3 3 .refutedPremise

def disputatio_q25_a8 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a8 = 3 ∧
  M.numSedContra id_II_II_q25_a8 = 1 ∧
  M.numResponsiones id_II_II_q25_a8 = 3 ∧
  M.resolvit id_II_II_q25_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a8 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q25.a9` (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1, OBJ_2, OBJ_3). -/
def disputatio_q25_a9 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q25_a9 ∧
  M.numObiectiones id_II_II_q25_a9 = 3 ∧
  M.numSedContra id_II_II_q25_a9 = 1 ∧
  M.numResponsiones id_II_II_q25_a9 = 0 ∧
  M.directeResponsus id_II_II_q25_a9 1 ∧
  M.directeResponsus id_II_II_q25_a9 2 ∧
  M.directeResponsus id_II_II_q25_a9 3

def disputatio_q25_a10 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a10 = 3 ∧
  M.numSedContra id_II_II_q25_a10 = 1 ∧
  M.numResponsiones id_II_II_q25_a10 = 3 ∧
  M.resolvit id_II_II_q25_a10 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a10 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a10 3 3 .refutedPremise

def disputatio_q25_a11 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a11 = 3 ∧
  M.numSedContra id_II_II_q25_a11 = 1 ∧
  M.numResponsiones id_II_II_q25_a11 = 3 ∧
  M.resolvit id_II_II_q25_a11 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a11 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q25_a11 3 3 .refutedPremise

def disputatio_q25_a12 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q25_a12 = 3 ∧
  M.numSedContra id_II_II_q25_a12 = 1 ∧
  M.numResponsiones id_II_II_q25_a12 = 3 ∧
  M.resolvit id_II_II_q25_a12 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q25_a12 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q25_a12 3 3 .refutedPremise

def disputatio_q26_a1 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a1 = 3 ∧
  M.numSedContra id_II_II_q26_a1 = 1 ∧
  M.numResponsiones id_II_II_q26_a1 = 3 ∧
  M.resolvit id_II_II_q26_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a1 3 3 .refutedPremise

def disputatio_q26_a2 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a2 = 3 ∧
  M.numSedContra id_II_II_q26_a2 = 1 ∧
  M.numResponsiones id_II_II_q26_a2 = 3 ∧
  M.resolvit id_II_II_q26_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q26_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a2 3 3 .refutedPremise

def disputatio_q26_a3 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a3 = 3 ∧
  M.numSedContra id_II_II_q26_a3 = 1 ∧
  M.numResponsiones id_II_II_q26_a3 = 3 ∧
  M.resolvit id_II_II_q26_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a3 3 3 .distinguishedSecundumQuid

def disputatio_q26_a4 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a4 = 3 ∧
  M.numSedContra id_II_II_q26_a4 = 1 ∧
  M.numResponsiones id_II_II_q26_a4 = 3 ∧
  M.resolvit id_II_II_q26_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a4 3 3 .refutedPremise

def disputatio_q26_a5 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a5 = 3 ∧
  M.numSedContra id_II_II_q26_a5 = 1 ∧
  M.numResponsiones id_II_II_q26_a5 = 3 ∧
  M.resolvit id_II_II_q26_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a5 3 3 .refutedPremise

def disputatio_q26_a6 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a6 = 3 ∧
  M.numSedContra id_II_II_q26_a6 = 1 ∧
  M.numResponsiones id_II_II_q26_a6 = 3 ∧
  M.resolvit id_II_II_q26_a6 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q26_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a6 3 3 .refutedPremise

def disputatio_q26_a7 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a7 = 3 ∧
  M.numSedContra id_II_II_q26_a7 = 1 ∧
  M.numResponsiones id_II_II_q26_a7 = 3 ∧
  M.resolvit id_II_II_q26_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a7 3 3 .refutedPremise

def disputatio_q26_a8 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a8 = 3 ∧
  M.numSedContra id_II_II_q26_a8 = 1 ∧
  M.numResponsiones id_II_II_q26_a8 = 3 ∧
  M.resolvit id_II_II_q26_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a8 3 3 .distinguishedSecundumQuid

def disputatio_q26_a9 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a9 = 3 ∧
  M.numSedContra id_II_II_q26_a9 = 1 ∧
  M.numResponsiones id_II_II_q26_a9 = 3 ∧
  M.resolvit id_II_II_q26_a9 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a9 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a9 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q26.a10` (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_3). -/
def disputatio_q26_a10 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q26_a10 ∧
  M.numObiectiones id_II_II_q26_a10 = 3 ∧
  M.numSedContra id_II_II_q26_a10 = 1 ∧
  M.numResponsiones id_II_II_q26_a10 = 2 ∧
  M.directeResponsus id_II_II_q26_a10 3 ∧
  M.resolvit id_II_II_q26_a10 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a10 2 2 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q26.a11` (3 OBJ, 1 SC, 4 RES; `RES_1 -> OBJ_1..3`, `RES_4 -> SC_1` qualifiedSedContra). -/
def disputatio_q26_a11 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q26_a11 ∧
  M.numObiectiones id_II_II_q26_a11 = 3 ∧
  M.numSedContra id_II_II_q26_a11 = 1 ∧
  M.numResponsiones id_II_II_q26_a11 = 4 ∧
  M.resolvit id_II_II_q26_a11 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a11 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a11 1 3 .refutedPremise ∧
  M.resolvit id_II_II_q26_a11 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a11 3 3 .distinguishedSecundumQuid ∧
  M.resolvitSedContra id_II_II_q26_a11 4 1 .qualifiedSedContra

def disputatio_q26_a12 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a12 = 3 ∧
  M.numSedContra id_II_II_q26_a12 = 1 ∧
  M.numResponsiones id_II_II_q26_a12 = 3 ∧
  M.resolvit id_II_II_q26_a12 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a12 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a12 3 3 .refutedPremise

def disputatio_q26_a13 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q26_a13 = 3 ∧
  M.numSedContra id_II_II_q26_a13 = 1 ∧
  M.numResponsiones id_II_II_q26_a13 = 3 ∧
  M.resolvit id_II_II_q26_a13 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q26_a13 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q26_a13 3 3 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-0251..IP-0255 conjunction for `II_II_Q25_Q26_DeCaritate`. -/
def body_implicit_premises (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.ip.ip_0251_unitas_habitus_et_ratio_diligendi ∧
  M.ip.ip_0252_amicitia_beatitudinis_vs_concupiscentia ∧
  M.ip.ip_0253_prioritas_unitatis_et_duplicis_hominis ∧
  M.ip.ip_0254_ordo_ad_principium_et_pars_totum ∧
  M.ip.ip_0255_duplex_mensura_affectus_et_benefactoris

/-- Core doctrinal conjunction for `ST II-II, q. 25` (aa. 1-12). -/
def body_q25 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  -- q25.a1: God and neighbor loved by one habit under God as formal ratio
  (M.caritasExtenditAdProximum ∧
   ¬ M.solusDeusSineProximoDiligendus ∧
   M.ratioDiligendiProximumEstDeus ∧
   M.unusHabitusCaritatisDeiEtProximi ∧
   M.distHabitusDeiEtProximi.idemRe .deusIpse .proximusIustus ∧
   M.distHabitusDeiEtProximi.differensRatione .deusIpse .proximusIustus) ∧
  -- q25.a2: Charity loved out of charity as good / medium (amor concupiscentiae)
  (M.caritasEstExCaritateDiligenda ∧
   ¬ M.caritasDiligiturAmoreAmicitiae ∧
   M.caritasDiligiturUtBonumQuoDiligimus ∧
   M.modusAmorisLoci .habitusCaritatis = .amorConcupiscentiae) ∧
  -- q25.a3: Irrational creatures excluded from amor amicitiae; loved secundum quid
  (¬ M.irrationalesDiligunturAmoreAmicitiae ∧
   M.irrationalesDiligunturAdHonoremDei ∧
   M.modusAmorisLoci .creaturaIrrationalis = .amorConcupiscentiae ∧
   ¬ M.qualCaritasIrrationalium.simpliciter .creaturaIrrationalis ∧
   M.qualCaritasIrrationalium.secundumQuid ratio_ExConcupiscentia .creaturaIrrationalis) ∧
  -- q25.a4: Loving oneself out of charity grounded in priority of unitas over unio
  (M.homoDebetSeipsumDiligereExCaritate ∧
   M.unitasCumSeipsoPriorUnioneCumAltero ∧
   M.modusAmorisLoci .homoIpse = .amorAmicitiae) ∧
  -- q25.a5: Loving one's body according to nature, not corruption of guilt
  (M.corpusPropriumSecundumNaturamDiligendum ∧
   ¬ M.corruptioCulpaeInCorporeDiligenda ∧
   M.modusAmorisLoci .corpusProprium = .amorConcupiscentiae) ∧
  -- q25.a6: Loving sinners in their created nature while hating moral culpa
  (M.peccatoresDiligendiSecundumNaturam ∧
   ¬ M.peccatoresDiligendiSecundumCulpam ∧
   ¬ M.distNaturaEtCulpa.idemRe .proximusPeccator .culpaPeccati ∧
   M.distNaturaEtCulpa.differensRatione .proximusPeccator .culpaPeccati) ∧
  -- q25.a7: Sinners hate themselves simpliciter, love themselves secundum quid
  (¬ M.peccatoresSeipsosDiliguntSimpliciter ∧
   M.peccatoresSeipsosDiliguntSecundumQuid ∧
   ¬ M.qualAmorSuiPeccatorum.simpliciter .proximusPeccator ∧
   M.qualAmorSuiPeccatorum.secundumQuid ratio_SecundumSensibilemNaturam .proximusPeccator) ∧
  -- q25.a8: Loving enemies in general and readiness of mind, not as enemies
  (M.inimiciDiligendiInCommuniEtPraeparatione ∧
   ¬ M.inimiciDiligendiInquantumInimici ∧
   M.statusLoci .inimicus = .inVia) ∧
  -- q25.a9: Common vs. special signs of love toward enemies
  (M.signaCommuniaInimicisNonSubtrahenda ∧
   ¬ M.signaSpecialiaSemperNecessariaAdSalutem ∧
   M.signaSpecialiaInNecessitateDebita) ∧
  -- q25.a10: Loving blessed angels as fellows in beatitude
  (M.angeliExCaritateDiligendi ∧
   M.angeliSociiBeatitudinis ∧
   M.statusLoci .angelusBeatus = .comprehensorBeatus ∧
   M.modusAmorisLoci .angelusBeatus = .amorAmicitiae) ∧
  -- q25.a11: Obstinate demons excluded from charity
  (¬ M.daemonesExCaritateDiligendi ∧
   M.obstinatioDaemonumExcluditBeatitudinem ∧
   M.statusLoci .daemonDamnatus = .damnatus) ∧
  -- q25.a12: Fittingness of the fourfold enumeration
  (M.ordoModalis.conveniens M.enumeratioQuattuorDiligendorumConveniens ∧
   M.enumeratioQuattuorDiligendorumConveniens ∧
   M.quattuorDiligendaSuntDeusIpseEtProximusEtCorpus)

/-- Core doctrinal conjunction for `ST II-II, q. 26` (aa. 1-13). -/
def body_q26 (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  -- q26.a1: Order in charity relative to principle
  (M.estOrdoInCaritate ∧
   M.ordoSecundumRelationemAdPrincipium) ∧
  -- q26.a2: God loved above neighbor
  (M.deusDiligendusPlusQuamProximus ∧
   M.proximusPerParticipationemBeatitudinis) ∧
  -- q26.a3: God loved above oneself
  (M.deusDiligendusPlusQuamSeipsum ∧
   M.parsAmatTotumPlusQuamSeipsam) ∧
  -- q26.a4: Self loved above neighbor in spiritual goods
  (M.seipsumPlusQuamProximumQuoadSpiritualia ∧
   ¬ M.licetPeccareProProximo) ∧
  -- q26.a5: Neighbor loved above one's own body
  (M.proximusDiligendusPlusQuamCorpus ∧
   ¬ M.corpusDiligendumPlusQuamProximum) ∧
  -- q26.a6: One neighbor loved more than another in both effect and affection
  (M.unusProximusDiligendusPlusQuamAlter ∧
   ¬ M.omnesProximiAequaliterDiligendiAffectu) ∧
  -- q26.a7: Better (ex parte obiecti) vs. more closely united (ex parte diligentis)
  (M.melioriOptandumMaiusBonumExObiecto ∧
   M.coniunctusDiligiturIntensiusExDiligente ∧
   ¬ M.meliorSemperIntensiusDiligitur) ∧
  -- q26.a8: Blood ties simpliciter vs. other ties secundum quid
  (M.consanguineiSimpliciterMagisDiligendi ∧
   M.aliaeNecessitudinesInSuoGenere ∧
   M.qualPraecedentiaSanguinis.simpliciter .pater ∧
   M.qualPraecedentiaSanguinis.secundumQuid ratio_SecundumAliamNecessitudinem .proximusIustus) ∧
  -- q26.a9: Father honored as principle vs. child loved more intensely as work
  (M.paterMagisDiligendusUtPrincipium ∧
   M.filiusDiligiturIntensiusUtOpusProprium) ∧
  -- q26.a10: Father per se as principle vs. mother secundum quid in maternal affection
  (M.paterPlusPerSeSecundumRationemPrincipii ∧
   M.materPlusSecundumAffectumLaboris ∧
   M.causalitasPaterna = .perSe) ∧
  -- q26.a11: Parents in reverence/principle vs. wife in intensity of conjugal union
  (M.parentesMagisUtPrincipiumEtReverentia ∧
   M.uxorMagisSecundumConiunctionemIntensius) ∧
  -- q26.a12: Benefactor owed greater gratitude vs. benefactor loving recipient more intensely
  (M.benefactorMagisExDebitoGratitudinis ∧
   M.benefactorDiligitBeneficiatumIntensius) ∧
  -- q26.a13: Order of charity endures in heaven
  (M.ordoCaritatisManetInPatria ∧
   ¬ M.ordoCaritatisCessatInPatria)

/-- Conjunction of all 25 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  disputatio_q25_a1 M ∧ disputatio_q25_a2 M ∧ disputatio_q25_a3 M ∧
  disputatio_q25_a4 M ∧ disputatio_q25_a5 M ∧ disputatio_q25_a6 M ∧
  disputatio_q25_a7 M ∧ disputatio_q25_a8 M ∧ disputatio_q25_a9 M ∧
  disputatio_q25_a10 M ∧ disputatio_q25_a11 M ∧ disputatio_q25_a12 M ∧
  disputatio_q26_a1 M ∧ disputatio_q26_a2 M ∧ disputatio_q26_a3 M ∧
  disputatio_q26_a4 M ∧ disputatio_q26_a5 M ∧ disputatio_q26_a6 M ∧
  disputatio_q26_a7 M ∧ disputatio_q26_a8 M ∧ disputatio_q26_a9 M ∧
  disputatio_q26_a10 M ∧ disputatio_q26_a11 M ∧ disputatio_q26_a12 M ∧
  disputatio_q26_a13 M

/--
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "Beatitudo", "Ratio", "Natura", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 25-26, explicitly integrating ImplicitPremises IP-0251..IP-0255 and all 25 Disputatio graphs (including 5 non-bijective articles) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  body_implicit_premises M ∧
  body_q25 M ∧
  body_q26 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 25 Articles) -/

/--
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Habitus", "Ratio", "IdemRe", "DifferensRatione"]
@english_summary "Charity does not stop at God alone but extends to our neighbor through a single habitus whose formal ratio diligendi is God (IP-0251)."
-/
theorem thm_II_II_q25_a1 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0251_unitas_habitus_et_ratio_diligendi ∧
    M.caritasExtenditAdProximum ∧
    ¬ M.solusDeusSineProximoDiligendus ∧
    M.ratioDiligendiProximumEstDeus ∧
    M.unusHabitusCaritatisDeiEtProximi ∧
    M.distHabitusDeiEtProximi.idemRe .deusIpse .proximusIustus ∧
    M.distHabitusDeiEtProximi.differensRatione .deusIpse .proximusIustus := by
  exact ⟨hB.1.1, hB.2.1.1.1, hB.2.1.1.2.1, hB.2.1.1.2.2.1, hB.2.1.1.2.2.2.1,
         hB.2.1.1.2.2.2.2.1, hB.2.1.1.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q25.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AmorConcupiscentiae", "Amicitia", "Habitus"]
@english_summary "Charity itself ought to be loved out of charity, not with amor amicitiae (which belongs to persons), but with amor concupiscentiae as the spiritual good by which we love God and neighbor."
-/
theorem thm_II_II_q25_a2 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.caritasEstExCaritateDiligenda ∧
    ¬ M.caritasDiligiturAmoreAmicitiae ∧
    M.caritasDiligiturUtBonumQuoDiligimus ∧
    M.modusAmorisLoci .habitusCaritatis = .amorConcupiscentiae ∧
    M.modusAmorisLoci .habitusCaritatis ≠ .amorAmicitiae := by
  refine ⟨hB.2.1.2.1.1, hB.2.1.2.1.2.1, hB.2.1.2.1.2.2.1, hB.2.1.2.1.2.2.2, ?_⟩
  rw [hB.2.1.2.1.2.2.2]
  decide

/--
@provenance st_id="II-II.q25.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Irrational creatures cannot be loved with amor amicitiae because they lack fellowship in eternal beatitude (IP-0252), yet are loved secundum quid out of charity for God's honor and human utility."
-/
theorem thm_II_II_q25_a3 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0252_amicitia_beatitudinis_vs_concupiscentia ∧
    ¬ M.irrationalesDiligunturAmoreAmicitiae ∧
    M.irrationalesDiligunturAdHonoremDei ∧
    M.modusAmorisLoci .creaturaIrrationalis = .amorConcupiscentiae ∧
    ¬ M.qualCaritasIrrationalium.simpliciter .creaturaIrrationalis ∧
    M.qualCaritasIrrationalium.secundumQuid ratio_ExConcupiscentia .creaturaIrrationalis := by
  exact ⟨hB.1.2.1, hB.2.1.2.2.1.1, hB.2.1.2.2.1.2.1, hB.2.1.2.2.1.2.2.1,
         hB.2.1.2.2.1.2.2.2.1, hB.2.1.2.2.1.2.2.2.2⟩

/--
@provenance st_id="II-II.q25.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "Natura"]
@english_summary "A man ought to love himself out of charity because substantial unity with oneself is prior to and the root of friendship-union with another (IP-0253)."
-/
theorem thm_II_II_q25_a4 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0253_prioritas_unitatis_et_duplicis_hominis ∧
    M.homoDebetSeipsumDiligereExCaritate ∧
    M.unitasCumSeipsoPriorUnioneCumAltero ∧
    M.modusAmorisLoci .homoIpse = .amorAmicitiae := by
  exact ⟨hB.1.2.2.1, hB.2.1.2.2.2.1.1, hB.2.1.2.2.2.1.2.1, hB.2.1.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q25.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Natura", "AmorConcupiscentiae"]
@english_summary "A man ought to love his own body out of charity according to its God-given nature destined for glory, while hating the corruption of sin, independently of 13th-century PhysicalCosmology."
-/
theorem thm_II_II_q25_a5 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.corpusPropriumSecundumNaturamDiligendum ∧
    ¬ M.corruptioCulpaeInCorporeDiligenda ∧
    M.modusAmorisLoci .corpusProprium = .amorConcupiscentiae := by
  exact ⟨hB.2.1.2.2.2.2.1.1, hB.2.1.2.2.2.2.1.2.1, hB.2.1.2.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q25.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Natura", "DifferensRatione", "Beatitudo"]
@english_summary "Sinners are to be loved out of charity according to their created nature capable of beatitude while their moral culpa is hated (IP-0251)."
-/
theorem thm_II_II_q25_a6 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0251_unitas_habitus_et_ratio_diligendi ∧
    M.peccatoresDiligendiSecundumNaturam ∧
    ¬ M.peccatoresDiligendiSecundumCulpam ∧
    ¬ M.distNaturaEtCulpa.idemRe .proximusPeccator .culpaPeccati ∧
    M.distNaturaEtCulpa.differensRatione .proximusPeccator .culpaPeccati := by
  exact ⟨hB.1.1, hB.2.1.2.2.2.2.2.1.1, hB.2.1.2.2.2.2.2.1.2.1,
         hB.2.1.2.2.2.2.2.1.2.2.1, hB.2.1.2.2.2.2.2.1.2.2.2⟩

/--
@provenance st_id="II-II.q25.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Natura", "Ratio"]
@english_summary "Sinners do not love themselves simpliciter (for they harm their rational soul) but love themselves only secundum quid according to the sensitive exterior self (IP-0253)."
-/
theorem thm_II_II_q25_a7 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0253_prioritas_unitatis_et_duplicis_hominis ∧
    ¬ M.peccatoresSeipsosDiliguntSimpliciter ∧
    M.peccatoresSeipsosDiliguntSecundumQuid ∧
    ¬ M.qualAmorSuiPeccatorum.simpliciter .proximusPeccator ∧
    M.qualAmorSuiPeccatorum.secundumQuid ratio_SecundumSensibilemNaturam .proximusPeccator := by
  exact ⟨hB.1.2.2.1, hB.2.1.2.2.2.2.2.2.1.1, hB.2.1.2.2.2.2.2.2.1.2.1,
         hB.2.1.2.2.2.2.2.2.1.2.2.1, hB.2.1.2.2.2.2.2.2.1.2.2.2⟩

/--
@provenance st_id="II-II.q25.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "StatusViae", "Natura"]
@english_summary "Charity requires loving enemies in general and with readiness of mind (praeparatio animi) because they share human nature in via, while rejecting love of enmity itself."
-/
theorem thm_II_II_q25_a8 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.inimiciDiligendiInCommuniEtPraeparatione ∧
    ¬ M.inimiciDiligendiInquantumInimici ∧
    M.statusLoci .inimicus = .inVia ∧
    M.statusLoci .inimicus ≠ .damnatus := by
  refine ⟨hB.2.1.2.2.2.2.2.2.2.1.1, hB.2.1.2.2.2.2.2.2.2.1.2.1,
          hB.2.1.2.2.2.2.2.2.2.1.2.2, ?_⟩
  rw [hB.2.1.2.2.2.2.2.2.2.1.2.2]
  decide

/--
@provenance st_id="II-II.q25.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia"]
@english_summary "Common signs and benefits of charity must not be withheld from enemies, whereas special signs of friendship are required for salvation only in cases of necessity."
-/
theorem thm_II_II_q25_a9 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.signaCommuniaInimicisNonSubtrahenda ∧
    ¬ M.signaSpecialiaSemperNecessariaAdSalutem ∧
    M.signaSpecialiaInNecessitateDebita := by
  exact ⟨hB.2.1.2.2.2.2.2.2.2.2.1.1, hB.2.1.2.2.2.2.2.2.2.2.1.2.1,
         hB.2.1.2.2.2.2.2.2.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q25.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "Beatitudo", "StatusViae"]
@english_summary "We ought to love the good angels out of charity because they share with us in the fellowship of eternal beatitude (IP-0252)."
-/
theorem thm_II_II_q25_a10 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0252_amicitia_beatitudinis_vs_concupiscentia ∧
    M.angeliExCaritateDiligendi ∧
    M.angeliSociiBeatitudinis ∧
    M.statusLoci .angelusBeatus = .comprehensorBeatus ∧
    M.modusAmorisLoci .angelusBeatus = .amorAmicitiae := by
  exact ⟨hB.1.2.1, hB.2.1.2.2.2.2.2.2.2.2.2.1.1, hB.2.1.2.2.2.2.2.2.2.2.2.1.2.1,
         hB.2.1.2.2.2.2.2.2.2.2.2.1.2.2.1, hB.2.1.2.2.2.2.2.2.2.2.2.1.2.2.2⟩

/--
@provenance st_id="II-II.q25.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo", "StatusViae"]
@english_summary "We are not bound to love demons out of charity because their obstinate malice excludes them from the fellowship of beatitude (IP-0252)."
-/
theorem thm_II_II_q25_a11 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0252_amicitia_beatitudinis_vs_concupiscentia ∧
    ¬ M.daemonesExCaritateDiligendi ∧
    M.obstinatioDaemonumExcluditBeatitudinem ∧
    M.statusLoci .daemonDamnatus = .damnatus ∧
    M.statusLoci .daemonDamnatus ≠ M.statusLoci .inimicus := by
  refine ⟨hB.1.2.1, hB.2.1.2.2.2.2.2.2.2.2.2.2.1.1, hB.2.1.2.2.2.2.2.2.2.2.2.2.1.2.1,
          hB.2.1.2.2.2.2.2.2.2.2.2.2.1.2.2, ?_⟩
  rw [hB.2.1.2.2.2.2.2.2.2.2.2.2.1.2.2, hB.2.1.2.2.2.2.2.2.2.1.2.2]
  decide

/--
@provenance st_id="II-II.q25.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Conveniens", "Beatitudo"]
@english_summary "Augustine's fourfold enumeration (God, ourselves, our neighbor, and our own body) fittingly (conveniens) comprises all proper objects of charity."
-/
theorem thm_II_II_q25_a12 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.enumeratioQuattuorDiligendorumConveniens ∧
    M.enumeratioQuattuorDiligendorumConveniens ∧
    M.quattuorDiligendaSuntDeusIpseEtProximusEtCorpus := by
  exact ⟨hB.2.1.2.2.2.2.2.2.2.2.2.2.2.1, hB.2.1.2.2.2.2.2.2.2.2.2.2.2.2.1,
         hB.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q26.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo", "Participatio"]
@english_summary "There is a real order in charity because all charity-love is referred to God as the first principle of beatitude (IP-0254)."
-/
theorem thm_II_II_q26_a1 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0254_ordo_ad_principium_et_pars_totum ∧
    M.estOrdoInCaritate ∧
    M.ordoSecundumRelationemAdPrincipium := by
  exact ⟨hB.1.2.2.2.1, hB.2.2.1.1.1, hB.2.2.1.1.2⟩

/--
@provenance st_id="II-II.q26.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo", "Participatio"]
@english_summary "God ought to be loved more than our neighbor because God is the principal source of beatitude whereas our neighbor shares in it by participation (IP-0254)."
-/
theorem thm_II_II_q26_a2 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0254_ordo_ad_principium_et_pars_totum ∧
    M.deusDiligendusPlusQuamProximus ∧
    M.proximusPerParticipationemBeatitudinis := by
  exact ⟨hB.1.2.2.2.1, hB.2.2.1.2.1.1, hB.2.2.1.2.1.2⟩

/--
@provenance st_id="II-II.q26.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "BonumCommune", "Natura", "Beatitudo"]
@english_summary "Man is bound out of charity to love God more than himself because grace perfects nature, wherein the part naturally loves the whole and the universal common good more than itself (IP-0254)."
-/
theorem thm_II_II_q26_a3 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0254_ordo_ad_principium_et_pars_totum ∧
    M.deusDiligendusPlusQuamSeipsum ∧
    M.parsAmatTotumPlusQuamSeipsam := by
  exact ⟨hB.1.2.2.2.1, hB.2.2.1.2.2.1.1, hB.2.2.1.2.2.1.2⟩

/--
@provenance st_id="II-II.q26.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo"]
@english_summary "As regards spiritual goods and eternal beatitude, man ought to love himself more than his neighbor and may never commit sin for a neighbor's sake (IP-0253)."
-/
theorem thm_II_II_q26_a4 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0253_prioritas_unitatis_et_duplicis_hominis ∧
    M.seipsumPlusQuamProximumQuoadSpiritualia ∧
    ¬ M.licetPeccareProProximo := by
  exact ⟨hB.1.2.2.1, hB.2.2.1.2.2.2.1.1, hB.2.2.1.2.2.2.1.2⟩

/--
@provenance st_id="II-II.q26.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo", "Ratio"]
@english_summary "A man ought to love his neighbor (who directly shares fellowship in eternal beatitude) more than his own body."
-/
theorem thm_II_II_q26_a5 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.proximusDiligendusPlusQuamCorpus ∧
    ¬ M.corpusDiligendumPlusQuamProximum := by
  exact ⟨hB.2.2.1.2.2.2.2.1.1, hB.2.2.1.2.2.2.2.1.2⟩

/--
@provenance st_id="II-II.q26.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Natura", "Beatitudo"]
@english_summary "We ought to love one neighbor more than another not only in outward benefits but also in interior affection, since grace preserves graded natural and divine relations (IP-0254)."
-/
theorem thm_II_II_q26_a6 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0254_ordo_ad_principium_et_pars_totum ∧
    M.unusProximusDiligendusPlusQuamAlter ∧
    ¬ M.omnesProximiAequaliterDiligendiAffectu := by
  exact ⟨hB.1.2.2.2.1, hB.2.2.1.2.2.2.2.2.1.1, hB.2.2.1.2.2.2.2.2.1.2⟩

/--
@provenance st_id="II-II.q26.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo"]
@english_summary "By the dual measure of charity (IP-0255), we wish greater good ex parte obiecti to those who are better and nearer to God, while loving those more closely united to us more intensely ex parte diligentis."
-/
theorem thm_II_II_q26_a7 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0255_duplex_mensura_affectus_et_benefactoris ∧
    M.melioriOptandumMaiusBonumExObiecto ∧
    M.coniunctusDiligiturIntensiusExDiligente ∧
    ¬ M.meliorSemperIntensiusDiligitur ∧
    MensuraCaritatis.exParteObiecti ≠ MensuraCaritatis.exParteDiligentis := by
  refine ⟨hB.1.2.2.2.2, hB.2.2.1.2.2.2.2.2.2.1.1, hB.2.2.1.2.2.2.2.2.2.1.2.1,
          hB.2.2.1.2.2.2.2.2.2.1.2.2, ?_⟩
  decide

/--
@provenance st_id="II-II.q26.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Those connected by ties of blood are to be loved more simpliciter in matters of nature and sustenance, whereas other bonds take precedence secundum quid within their own proper sphere (IP-0255)."
-/
theorem thm_II_II_q26_a8 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0255_duplex_mensura_affectus_et_benefactoris ∧
    M.consanguineiSimpliciterMagisDiligendi ∧
    M.aliaeNecessitudinesInSuoGenere ∧
    M.qualPraecedentiaSanguinis.simpliciter .pater ∧
    M.qualPraecedentiaSanguinis.secundumQuid ratio_SecundumAliamNecessitudinem .proximusIustus := by
  exact ⟨hB.1.2.2.2.2, hB.2.2.1.2.2.2.2.2.2.2.1.1, hB.2.2.1.2.2.2.2.2.2.2.1.2.1,
         hB.2.2.1.2.2.2.2.2.2.2.1.2.2.1, hB.2.2.1.2.2.2.2.2.2.2.1.2.2.2⟩

/--
@provenance st_id="II-II.q26.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Natura"]
@english_summary "A father is to be loved more as principle and object of reverence, whereas parents love their children more intensely as their own work and part (IP-0253, IP-0255)."
-/
theorem thm_II_II_q26_a9 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0253_prioritas_unitatis_et_duplicis_hominis ∧
    M.ip.ip_0255_duplex_mensura_affectus_et_benefactoris ∧
    M.paterMagisDiligendusUtPrincipium ∧
    M.filiusDiligiturIntensiusUtOpusProprium := by
  exact ⟨hB.1.2.2.1, hB.1.2.2.2.2, hB.2.2.1.2.2.2.2.2.2.2.2.1.1,
         hB.2.2.1.2.2.2.2.2.2.2.2.1.2⟩

/--
@provenance st_id="II-II.q26.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Ratio"]
@english_summary "Per se according to the ratio of principle and governance a father is to be loved more, while per accidens in tender affection from maternal care a mother may be loved more intensely, without dependence on PhysicalCosmology."
-/
theorem thm_II_II_q26_a10 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0255_duplex_mensura_affectus_et_benefactoris ∧
    M.paterPlusPerSeSecundumRationemPrincipii ∧
    M.materPlusSecundumAffectumLaboris ∧
    M.causalitasPaterna = .perSe ∧
    M.causalitasPaterna ≠ .perAccidens := by
  refine ⟨hB.1.2.2.2.2, hB.2.2.1.2.2.2.2.2.2.2.2.2.1.1,
          hB.2.2.1.2.2.2.2.2.2.2.2.2.1.2.1, hB.2.2.1.2.2.2.2.2.2.2.2.2.1.2.2, ?_⟩
  rw [hB.2.2.1.2.2.2.2.2.2.2.2.2.1.2.2]
  decide

/--
@provenance st_id="II-II.q26.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Ratio"]
@english_summary "Parents are to be loved and revered more as principle of origin, while a wife is loved more intensely according to conjugal union (IP-0255)."
-/
theorem thm_II_II_q26_a11 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0255_duplex_mensura_affectus_et_benefactoris ∧
    M.parentesMagisUtPrincipiumEtReverentia ∧
    M.uxorMagisSecundumConiunctionemIntensius := by
  exact ⟨hB.1.2.2.2.2, hB.2.2.1.2.2.2.2.2.2.2.2.2.2.1.1,
         hB.2.2.1.2.2.2.2.2.2.2.2.2.2.1.2⟩

/--
@provenance st_id="II-II.q26.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Ratio"]
@english_summary "A recipient owes greater honor and gratitude to his benefactor, while the benefactor loves the recipient more intensely as the living effect of his own beneficence (IP-0255)."
-/
theorem thm_II_II_q26_a12 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0255_duplex_mensura_affectus_et_benefactoris ∧
    M.benefactorMagisExDebitoGratitudinis ∧
    M.benefactorDiligitBeneficiatumIntensius := by
  exact ⟨hB.1.2.2.2.2, hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.1.1,
         hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.1.2⟩

/--
@provenance st_id="II-II.q26.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo", "Natura"]
@english_summary "The order of charity endures in heaven (in patria) because glory perfects rather than abolishes ordered relations to God and neighbor (IP-0254)."
-/
theorem thm_II_II_q26_a13 (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0254_ordo_ad_principium_et_pars_totum ∧
    M.ordoCaritatisManetInPatria ∧
    ¬ M.ordoCaritatisCessatInPatria := by
  exact ⟨hB.1.2.2.2.1, hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.1,
         hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (All 5 Flagged Articles) -/

/--
@provenance st_id="II-II.q25.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AmorConcupiscentiae", "Beatitudo"]
@english_summary "Non-bijective many-to-many Disputatio theorem for II-II.q25.a3 certifying 3 OBJ, 1 SC, 3 RES where RES_3 simultaneously resolves OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q25_a3_non_bijective
    (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q25_a3 ∧
    M.numObiectiones id_II_II_q25_a3 = 3 ∧
    M.numResponsiones id_II_II_q25_a3 = 3 ∧
    M.resolvit id_II_II_q25_a3 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q25_a3 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q25_a3 3 1 .refutedPremise ∧
    M.resolvit id_II_II_q25_a3 3 2 .refutedPremise ∧
    M.resolvit id_II_II_q25_a3 3 3 .refutedPremise := by
  rcases hB.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hR1, hR2, hR31, hR32, hR33⟩
  exact ⟨hNB, hObj, hRes, hR1, hR2, hR31, hR32, hR33⟩

/--
@provenance st_id="II-II.q25.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q25.a4 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_2, RES_1->OBJ_1, and RES_2->OBJ_3."
-/
theorem disputatio_II_II_q25_a4_non_bijective
    (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q25_a4 ∧
    M.numObiectiones id_II_II_q25_a4 = 3 ∧
    M.numResponsiones id_II_II_q25_a4 = 2 ∧
    M.numResponsiones id_II_II_q25_a4 < M.numObiectiones id_II_II_q25_a4 ∧
    M.directeResponsus id_II_II_q25_a4 2 ∧
    M.resolvit id_II_II_q25_a4 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q25_a4 2 3 .refutedPremise := by
  rcases hB.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q25.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q25.a9 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q25_a9_non_bijective
    (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q25_a9 ∧
    M.numObiectiones id_II_II_q25_a9 = 3 ∧
    M.numResponsiones id_II_II_q25_a9 = 0 ∧
    M.directeResponsus id_II_II_q25_a9 1 ∧
    M.directeResponsus id_II_II_q25_a9 2 ∧
    M.directeResponsus id_II_II_q25_a9 3 := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q26.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "Ratio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q26.a10 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_3, RES_1->OBJ_1, and RES_2->OBJ_2."
-/
theorem disputatio_II_II_q26_a10_non_bijective
    (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q26_a10 ∧
    M.numObiectiones id_II_II_q26_a10 = 3 ∧
    M.numResponsiones id_II_II_q26_a10 = 2 ∧
    M.numResponsiones id_II_II_q26_a10 < M.numObiectiones id_II_II_q26_a10 ∧
    M.directeResponsus id_II_II_q26_a10 3 ∧
    M.resolvit id_II_II_q26_a10 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q26_a10 2 2 .refutedPremise := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q26.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q26.a11 certifying 3 OBJ, 1 SC, 4 RES, RES_1->OBJ_1..3, RES_2->OBJ_2, RES_3->OBJ_3 distinguishedSecundumQuid, and RES_4->SC_1 qualifiedSedContra."
-/
theorem disputatio_II_II_q26_a11_non_bijective
    (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q26_a11 ∧
    M.numObiectiones id_II_II_q26_a11 = 3 ∧
    M.numResponsiones id_II_II_q26_a11 = 4 ∧
    M.numObiectiones id_II_II_q26_a11 < M.numResponsiones id_II_II_q26_a11 ∧
    M.resolvit id_II_II_q26_a11 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q26_a11 1 2 .refutedPremise ∧
    M.resolvit id_II_II_q26_a11 1 3 .refutedPremise ∧
    M.resolvit id_II_II_q26_a11 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q26_a11 3 3 .distinguishedSecundumQuid ∧
    M.resolvitSedContra id_II_II_q26_a11 4 1 .qualifiedSedContra := by
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with
    ⟨hNB, hObj, _, hRes, hR11, hR12, hR13, hR22, hR33, hSC⟩
  refine ⟨hNB, hObj, hRes, ?_, hR11, hR12, hR13, hR22, hR33, hSC⟩
  omega

/--
@provenance st_id="II-II.q26.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "PerSe"]
@english_summary "Summary theorem certifying all 5 non-bijective Disputatio articles across II_II_Q25_Q26_DeCaritate (q25.a3, q25.a4, q25.a9, q26.a10, q26.a11)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q25_Q26_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q25_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q25_a4 ∧
    M.estArticulusNonBijectivus id_II_II_q25_a9 ∧
    M.estArticulusNonBijectivus id_II_II_q26_a10 ∧
    M.estArticulusNonBijectivus id_II_II_q26_a11 := by
  exact ⟨(disputatio_II_II_q25_a3_non_bijective M hB).1,
         (disputatio_II_II_q25_a4_non_bijective M hB).1,
         (disputatio_II_II_q25_a9_non_bijective M hB).1,
         (disputatio_II_II_q26_a10_non_bijective M hB).1,
         (disputatio_II_II_q26_a11_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

private def canonicalWitness : II_II_Q25_Q26_DeCaritateState where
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
  distHabitusDeiEtProximi := {
    idemRe := fun a b =>
      (a = .deusIpse ∧ b = .proximusIustus) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  distNaturaEtCulpa := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualCaritasIrrationalium := {
    simpliciter := fun x => x = .deusIpse ∨ x = .proximusIustus
    secundumQuid := fun r x =>
      r = ratio_ExConcupiscentia ∧ x = .creaturaIrrationalis
  }
  qualAmorSuiPeccatorum := {
    simpliciter := fun x => x = .proximusIustus
    secundumQuid := fun r x =>
      r = ratio_SecundumSensibilemNaturam ∧ x = .proximusPeccator
  }
  qualPraecedentiaSanguinis := {
    simpliciter := fun x => x = .pater ∨ x = .mater ∨ x = .filius
    secundumQuid := fun r x =>
      r = ratio_SecundumAliamNecessitudinem ∧ x = .proximusIustus
  }
  statusLoci := fun x =>
    match x with
    | .angelusBeatus => .comprehensorBeatus
    | .daemonDamnatus => .damnatus
    | _ => .inVia
  modusAmorisLoci := fun x =>
    match x with
    | .habitusCaritatis => .amorConcupiscentiae
    | .creaturaIrrationalis => .amorConcupiscentiae
    | .corpusProprium => .amorConcupiscentiae
    | _ => .amorAmicitiae
  causalitasPaterna := .perSe
  caritasExtenditAdProximum := True
  solusDeusSineProximoDiligendus := False
  ratioDiligendiProximumEstDeus := True
  unusHabitusCaritatisDeiEtProximi := True
  caritasEstExCaritateDiligenda := True
  caritasDiligiturAmoreAmicitiae := False
  caritasDiligiturUtBonumQuoDiligimus := True
  irrationalesDiligunturAmoreAmicitiae := False
  irrationalesDiligunturAdHonoremDei := True
  homoDebetSeipsumDiligereExCaritate := True
  unitasCumSeipsoPriorUnioneCumAltero := True
  corpusPropriumSecundumNaturamDiligendum := True
  corruptioCulpaeInCorporeDiligenda := False
  peccatoresDiligendiSecundumNaturam := True
  peccatoresDiligendiSecundumCulpam := False
  peccatoresSeipsosDiliguntSimpliciter := False
  peccatoresSeipsosDiliguntSecundumQuid := True
  inimiciDiligendiInCommuniEtPraeparatione := True
  inimiciDiligendiInquantumInimici := False
  signaCommuniaInimicisNonSubtrahenda := True
  signaSpecialiaSemperNecessariaAdSalutem := False
  signaSpecialiaInNecessitateDebita := True
  angeliExCaritateDiligendi := True
  angeliSociiBeatitudinis := True
  daemonesExCaritateDiligendi := False
  obstinatioDaemonumExcluditBeatitudinem := True
  enumeratioQuattuorDiligendorumConveniens := True
  quattuorDiligendaSuntDeusIpseEtProximusEtCorpus := True
  estOrdoInCaritate := True
  ordoSecundumRelationemAdPrincipium := True
  deusDiligendusPlusQuamProximus := True
  proximusPerParticipationemBeatitudinis := True
  deusDiligendusPlusQuamSeipsum := True
  parsAmatTotumPlusQuamSeipsam := True
  seipsumPlusQuamProximumQuoadSpiritualia := True
  licetPeccareProProximo := False
  proximusDiligendusPlusQuamCorpus := True
  corpusDiligendumPlusQuamProximum := False
  unusProximusDiligendusPlusQuamAlter := True
  omnesProximiAequaliterDiligendiAffectu := False
  melioriOptandumMaiusBonumExObiecto := True
  coniunctusDiligiturIntensiusExDiligente := True
  meliorSemperIntensiusDiligitur := False
  consanguineiSimpliciterMagisDiligendi := True
  aliaeNecessitudinesInSuoGenere := True
  paterMagisDiligendusUtPrincipium := True
  filiusDiligiturIntensiusUtOpusProprium := True
  paterPlusPerSeSecundumRationemPrincipii := True
  materPlusSecundumAffectumLaboris := True
  parentesMagisUtPrincipiumEtReverentia := True
  uxorMagisSecundumConiunctionemIntensius := True
  benefactorMagisExDebitoGratitudinis := True
  benefactorDiligitBeneficiatumIntensius := True
  ordoCaritatisManetInPatria := True
  ordoCaritatisCessatInPatria := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q25_a6 then 5 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q25_a6 then 5
    else if aid = id_II_II_q26_a11 then 4
    else if aid = id_II_II_q25_a4 ∨ aid = id_II_II_q26_a10 then 2
    else if aid = id_II_II_q25_a9 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q25_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a13 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  resolvitSedContra := fun aid res sc mode =>
    aid = id_II_II_q26_a11 ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q25_a4 ∧ obj = 2) ∨
    (aid = id_II_II_q25_a9 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q26_a10 ∧ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q25_a3 ∨ aid = id_II_II_q25_a4 ∨ aid = id_II_II_q25_a9 ∨
    aid = id_II_II_q26_a10 ∨ aid = id_II_II_q26_a11

/--
@provenance st_id="II-II.q26.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo", "Amicitia"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q25_Q26_DeCaritateState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0251_holds, defaultIP_0252_holds, defaultIP_0253_holds,
           defaultIP_0254_holds, defaultIP_0255_holds⟩, ?_⟩
  simp [body_q25, body_q26, body_disputatio, canonicalWitness,
        disputatio_q25_a1, disputatio_q25_a2, disputatio_q25_a3,
        disputatio_q25_a4, disputatio_q25_a5, disputatio_q25_a6,
        disputatio_q25_a7, disputatio_q25_a8, disputatio_q25_a9,
        disputatio_q25_a10, disputatio_q25_a11, disputatio_q25_a12,
        disputatio_q26_a1, disputatio_q26_a2, disputatio_q26_a3,
        disputatio_q26_a4, disputatio_q26_a5, disputatio_q26_a6,
        disputatio_q26_a7, disputatio_q26_a8, disputatio_q26_a9,
        disputatio_q26_a10, disputatio_q26_a11, disputatio_q26_a12,
        disputatio_q26_a13,
        id_II_II_q25_a1, id_II_II_q25_a2, id_II_II_q25_a3,
        id_II_II_q25_a4, id_II_II_q25_a5, id_II_II_q25_a6,
        id_II_II_q25_a7, id_II_II_q25_a8, id_II_II_q25_a9,
        id_II_II_q25_a10, id_II_II_q25_a11, id_II_II_q25_a12,
        id_II_II_q26_a1, id_II_II_q26_a2, id_II_II_q26_a3,
        id_II_II_q26_a4, id_II_II_q26_a5, id_II_II_q26_a6,
        id_II_II_q26_a7, id_II_II_q26_a8, id_II_II_q26_a9,
        id_II_II_q26_a10, id_II_II_q26_a11, id_II_II_q26_a12,
        id_II_II_q26_a13,
        ratio_ExConcupiscentia, ratio_SecundumSensibilemNaturam,
        ratio_SecundumAliamNecessitudinem]

/--
@provenance st_id="II-II.q25.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "Simpliciter"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (loving God alone without neighbor, loving demons out of charity, or denying the order of charity in heaven) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q25_Q26_DeCaritateState, M.solusDeusSineProximoDiligendus ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q25_Q26_DeCaritateState, M.daemonesExCaritateDiligendi ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q25_Q26_DeCaritateState, M.ordoCaritatisCessatInPatria ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with solusDeusSineProximoDiligendus := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with daemonesExCaritateDiligendi := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with ordoCaritatisCessatInPatria := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q25_a1 _ hB).2.2.1 trivial
  · intro hB
    exact (thm_II_II_q25_a11 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q26_a13 _ hB).2.2 trivial

/--
@provenance st_id="II-II.q26.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Natura", "PerSe"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0251) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q25_Q26_DeCaritateState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate.ip_phys_0251_incidental_biological_cosmological_framing
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0251_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate
