import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments

/-!
@cluster "III_Q75_Q77_TranssubstantiatioEtAccidentia"
@part "III"
@articles 16
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@english_summary "Signature-only BlindA specification of Summa Theologiae III, q. 75 (aa. 1-8) and q. 77 (aa. 1-8): Real Presence, total substantial conversion (Transsubstantiatio) without annihilation or remnant substantial form, instantaneity, linguistic propriety, and Eucharistic accidents sustained divinitus sine subiecto via AptitudoAdSubiectum and DimensioQuantitativa, together with their action, corruption, generation, nutrition, fraction, and liquid admixture."
-/

namespace FormalSumma.BlindA.III_Q75_Q77

open FormalSumma.Kernel

/-! ### Dialectical and Domain Support Types -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to a `Videtur quod` objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Respectus tags for qualified (`secundumQuid`) distinctions occurring in `III.q75` and `III.q77`. -/
inductive RespectusEucharisticus where
  | quoadSubstantiam
  | quoadAccidentia
  | quoadAptitudinem
  | quoadInhaerentiamActualem
  | quoadPronuntiationemVerborum
  | quoadTerminumInstantaneum
  | quoadSubiectumPrimum
  | quoadDimensivamQuantitatem
  | quoadCorruptibilitatemPerAccidens
  | quoadNutrimentumPerRestitutionem
  deriving DecidableEq, Repr

/-- Distinction of linguistic framing modes for `ex pane fit corpus Christi` (`III.q75.a8`). -/
inductive ModusLocutionisConversionis where
  | convertiturInCorpusChristi
  | fitExPaneUtExMateria
  | fitExPaneUtExTerminoAQuo
  deriving DecidableEq, Repr

/-- Structural descriptor for a single objection-to-reply edge in a many-to-many `Disputatio`. -/
structure NexusDisputationis where
  articulus  : ArticulusId
  objIndex   : Nat
  resIndex   : Option Nat
  modus      : ModusResolutionis
  deriving DecidableEq, Repr

/-- Structural census of an article's scholastic `Disputatio` architecture. -/
structure CensusDisputationis where
  articulus       : ArticulusId
  numObiectiones  : Nat
  numSedContra    : Nat
  numResponsiones : Nat
  estBiectiva     : Bool
  deriving DecidableEq, Repr

/-- Canonical register and authorship marker shared across all 16 articles. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Domain interface for Eucharistic conversion, ontological status of species, and dialectical mappings. -/
structure SpecIII_Q75_Q77 (U : Type) where
  -- Kernel anchors
  ontologia          : OntologiaPrima U
  ordoModalis        : OrdoModalis
  statusPanis        : StatusConsecrationis U
  statusVini         : StatusConsecrationis U

  -- Canonical Eucharistic entities / sorts
  corpusChristiVerum : U
  sanguisChristi     : U
  substantiaPanis    : U
  substantiaVini     : U
  formaPanis         : U
  formaVini          : U
  dimensioPanis      : U
  dimensioVini       : U
  sacramentum        : U

  -- Qualified predicates for Scholastic `distinguo` operations
  predPraesentia     : QualifiedPred U RespectusEucharisticus
  predInhaerentia    : QualifiedPred U RespectusEucharisticus
  predInstantaneitas : QualifiedPred U RespectusEucharisticus
  predSubiectumAcc   : QualifiedPred U RespectusEucharisticus
  predCorruptio      : QualifiedPred U RespectusEucharisticus
  predNutritio       : QualifiedPred U RespectusEucharisticus

  -- Core doctrinal predicates (Q75: Real Presence & Transsubstantiatio)
  praesensInVeritate           : U → Prop
  praesensTantumUtInFigura     : U → Prop
  deprehenditurSensu           : U → Prop
  deprehenditurFide            : U → Prop
  conveniensLegiNovae          : Prop
  substantiaRemanetPost        : U → Prop
  resolutioInMateriamPraexist  : U → Prop
  potestasDivinaInfinita       : Prop
  virtusOperansConversio       : U → Prop
  conversioTotalisSubstantiae  : U → U → Prop
  creatioExNihilo              : U → Prop
  mutatioFormalisNaturalis     : U → U → Prop
  accidentiaRemanentPost       : U → Prop
  formaSubstantialisRemanet    : U → Prop
  mutatioInstantanea           : Prop
  motusSuccessivus             : Prop
  locutioVeraDeConversione     : ModusLocutionisConversionis → Prop
  materiaExQuaInCorporeChristi : Prop
  secundumSeVeritasSacramenti  : Prop
  perSeEstConversioEntis       : Prop
  perAccidensDivisio           : U → Prop

  -- Core doctrinal predicates (Q77: Accidentia sine subiecto & operationes)
  sustentaturDivinitusSineSubiecto : U → Prop
  subiectumProximusAliorumAcc      : U → U → Prop
  estAccidensAliud                 : U → Prop
  estDimensioQuantitativa          : U → Prop
  estSpeciesSacramentalis          : U → Prop
  determinatioQuantitativa         : U → Prop
  inhaeretInCorporeChristi         : U → Prop
  inhaeretInAereCircumstante       : U → Prop
  esseAccidentaliterConservatum    : U → Prop
  agitInCorpusExtrinsecum          : U → U → Prop
  estCorpusExtrinsecum             : U → Prop
  potestCorrumpi                   : U → Prop
  motusExEsseInNonEsse             : U → Prop
  desinitPraesentiaSubSpecie       : U → Prop
  potestAliquidGenerariEx          : U → U → Prop
  corruptioUniusGeneratioAlterius  : U → U → Prop
  restitutioMateriaeDivinitus      : U → Prop
  potestNutrire                    : U → Prop
  estSubjectumFractionis           : U → Prop
  corpusChristiFrangitur           : Prop
  corpusChristiIntegrumInPartibus  : Prop
  liquorAdmixtus                   : U → Prop
  conservatSpeciemVini             : U → Prop
  admixtioDestruitSpeciem          : U → Prop
  praesentiaSanguinisPostAdmixt    : U → Prop

  -- Concept-locked semantic witnesses (Lexicon bindings)
  esseSpeciei         : Esse U
  essentiaAccidentis  : Essentia U
  naturaPanis         : Natura U
  ratioConversionis   : Ratio
  lexSacramenti       : U → Prop

  -- Dialectical (many-to-many) objection and resolution predicates
  obiectioHold        : ArticulusId → Nat → Prop
  sedContraHold       : ArticulusId → Nat → Prop
  respondeoHold       : ArticulusId → Prop
  responsioHold       : ArticulusId → Nat → Prop
  nexusResolvit       : NexusDisputationis → Prop

  -- Structural link: `nexusResolvit` accurately encodes the article's resolution status
  disputatio_refutatio_sound :
    ∀ a i j,
      nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
        responsioHold a j ∧ ¬ obiectioHold a i
  disputatio_distinguo_sound :
    ∀ a i j,
      nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
        responsioHold a j ∧ ¬ obiectioHold a i
  disputatio_directa_respondeo_sound :
    ∀ a i,
      nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
        respondeoHold a ∧ ¬ obiectioHold a i

/-! ### Helper Abbreviations for `ArticulusId` -/

abbrev id_III_q75_a1 : ArticulusId := ⟨"III.q75.a1"⟩
abbrev id_III_q75_a2 : ArticulusId := ⟨"III.q75.a2"⟩
abbrev id_III_q75_a3 : ArticulusId := ⟨"III.q75.a3"⟩
abbrev id_III_q75_a4 : ArticulusId := ⟨"III.q75.a4"⟩
abbrev id_III_q75_a5 : ArticulusId := ⟨"III.q75.a5"⟩
abbrev id_III_q75_a6 : ArticulusId := ⟨"III.q75.a6"⟩
abbrev id_III_q75_a7 : ArticulusId := ⟨"III.q75.a7"⟩
abbrev id_III_q75_a8 : ArticulusId := ⟨"III.q75.a8"⟩
abbrev id_III_q77_a1 : ArticulusId := ⟨"III.q77.a1"⟩
abbrev id_III_q77_a2 : ArticulusId := ⟨"III.q77.a2"⟩
abbrev id_III_q77_a3 : ArticulusId := ⟨"III.q77.a3"⟩
abbrev id_III_q77_a4 : ArticulusId := ⟨"III.q77.a4"⟩
abbrev id_III_q77_a5 : ArticulusId := ⟨"III.q77.a5"⟩
abbrev id_III_q77_a6 : ArticulusId := ⟨"III.q77.a6"⟩
abbrev id_III_q77_a7 : ArticulusId := ⟨"III.q77.a7"⟩
abbrev id_III_q77_a8 : ArticulusId := ⟨"III.q77.a8"⟩

/-! ### Quaestio 75: De conversione panis et vini in corpus et sanguinem Christi -/

/-!
@provenance st_id="III.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "SanguisChristi", "Sacramentum", "Conveniens", "Lex", "SecundumSe"]
@english_summary "Whether the body of Christ is in this sacrament in very truth, or merely as in a figure or sign. Christ's true body and blood are really present, grasped by faith rather than sense, fittingly perfecting the New Law. Disputatio: 4 OBJ, 1 SC, 4 RES (RES_1..4 -> OBJ_1..4 REFUTED_PREMISE)."
-/
def thesis_III_q75_a1 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.praesensInVeritate S.corpusChristiVerum ∧
  S.praesensInVeritate S.sanguisChristi ∧
  ¬ S.praesensTantumUtInFigura S.corpusChristiVerum ∧
  ¬ S.praesensTantumUtInFigura S.sanguisChristi ∧
  ¬ S.deprehenditurSensu S.corpusChristiVerum ∧
  S.deprehenditurFide S.corpusChristiVerum ∧
  S.ordoModalis.conveniens S.conveniensLegiNovae ∧
  S.lexSacramenti S.sacramentum ∧
  S.secundumSeVeritasSacramenti ∧
  S.predPraesentia.simpliciter S.corpusChristiVerum ∧
  S.respondeoHold id_III_q75_a1 ∧
  S.sedContraHold id_III_q75_a1 1 ∧
  S.nexusResolvit ⟨id_III_q75_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a1, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a1, 4, some 4, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "CorpusChristiVerum", "SanguisChristi", "Sacramentum", "Motus", "Possibile"]
@english_summary "Whether in this sacrament the substance of the bread and wine remains after the consecration. It cannot remain, for Real Presence excludes co-existence of the prior bread and wine substances. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1..3 -> OBJ_1..3 REFUTED_PREMISE)."
-/
def thesis_III_q75_a2 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.statusPanis.substantiaPanisAnte ∧
  ¬ S.statusPanis.substantiaPanisPost ∧
  S.statusVini.substantiaPanisAnte ∧
  ¬ S.statusVini.substantiaPanisPost ∧
  ¬ S.substantiaRemanetPost S.substantiaPanis ∧
  ¬ S.substantiaRemanetPost S.substantiaVini ∧
  S.ordoModalis.possibile (S.praesensInVeritate S.corpusChristiVerum ∧ ¬ S.substantiaRemanetPost S.substantiaPanis) ∧
  S.respondeoHold id_III_q75_a2 ∧
  S.sedContraHold id_III_q75_a2 1 ∧
  S.nexusResolvit ⟨id_III_q75_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Ens", "Esse", "Motus", "Natura", "SecundumSe"]
@english_summary "Whether the substance of the bread or wine is annihilated after the consecration, or dissolved into its original matter. It is neither annihilated nor resolved into pre-existing matter, but converted. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1 -> OBJ_1 REFUTED_PREMISE; RES_2 -> OBJ_2 DISTINGUISHED_SECUNDUM_QUID; RES_3 -> OBJ_3 REFUTED_PREMISE)."
-/
def thesis_III_q75_a3 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  ¬ S.statusPanis.annihilatioPanis ∧
  ¬ S.statusVini.annihilatioPanis ∧
  ¬ S.resolutioInMateriamPraexist S.substantiaPanis ∧
  ¬ S.resolutioInMateriamPraexist S.substantiaVini ∧
  ¬ S.ontologia.materiaPrima S.corpusChristiVerum ∧
  S.predPraesentia.secundumQuid RespectusEucharisticus.quoadSubstantiam S.corpusChristiVerum ∧
  S.respondeoHold id_III_q75_a3 ∧
  S.sedContraHold id_III_q75_a3 1 ∧
  S.nexusResolvit ⟨id_III_q75_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a3, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "Substantia", "CorpusChristiVerum", "SanguisChristi", "Virtus", "Possibile", "PerSe", "Ens"]
@english_summary "Whether bread can be converted into the body of Christ. By infinite divine power, the whole substance of bread is totally converted into Christ's true body without annihilation (Transsubstantiatio), distinct from natural formal change and creation ex nihilo. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1..3 -> OBJ_1..3 REFUTED_PREMISE)."
-/
def thesis_III_q75_a4 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  estTranssubstantiatioVera S.statusPanis ∧
  estTranssubstantiatioVera S.statusVini ∧
  S.potestasDivinaInfinita ∧
  S.virtusOperansConversio S.sacramentum ∧
  S.conversioTotalisSubstantiae S.substantiaPanis S.corpusChristiVerum ∧
  S.conversioTotalisSubstantiae S.substantiaVini S.sanguisChristi ∧
  ¬ S.creatioExNihilo S.corpusChristiVerum ∧
  ¬ S.mutatioFormalisNaturalis S.substantiaPanis S.corpusChristiVerum ∧
  S.perSeEstConversioEntis ∧
  S.ordoModalis.possibile (S.conversioTotalisSubstantiae S.substantiaPanis S.corpusChristiVerum) ∧
  S.respondeoHold id_III_q75_a4 ∧
  S.sedContraHold id_III_q75_a4 1 ∧
  S.nexusResolvit ⟨id_III_q75_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q75.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "SineSubiecto", "Substantia", "Conveniens", "Sacramentum"]
@english_summary "Whether the accidents of the bread and wine remain in this sacrament after the change. All accidents manifestly remain to sense after consecration by divine providence. Non-bijective Disputatio: 4 OBJ, 1 SC, 3 RES (RES_1 -> OBJ_1 REFUTED_PREMISE; RES_2 -> OBJ_2 REFUTED_PREMISE; RES_3 -> OBJ_4 REFUTED_PREMISE; OBJ_3 absorbed directly in Respondeo)."
-/
def thesis_III_q75_a5 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.statusPanis.accidentiaPanisRemanent ∧
  S.statusVini.accidentiaPanisRemanent ∧
  S.accidentiaRemanentPost S.substantiaPanis ∧
  S.accidentiaRemanentPost S.substantiaVini ∧
  S.deprehenditurSensu S.dimensioPanis ∧
  S.deprehenditurSensu S.dimensioVini ∧
  S.predPraesentia.secundumQuid RespectusEucharisticus.quoadAccidentia S.dimensioPanis ∧
  S.ordoModalis.conveniens (S.accidentiaRemanentPost S.substantiaPanis) ∧
  S.respondeoHold id_III_q75_a5 ∧
  S.sedContraHold id_III_q75_a5 1 ∧
  -- Non-bijective dialectical map: 4 objections, 3 explicit replies, OBJ_3 absorbed in Respondeo
  S.nexusResolvit ⟨id_III_q75_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a5, 3, none,   ModusResolutionis.absorbedInRespondeo⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a5, 4, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSubstantialis", "Substantia", "CorpusChristiVerum", "Transsubstantiatio", "Esse"]
@english_summary "Whether the substantial form of the bread remains in this sacrament after the consecration. It does not remain, since the whole substance—matter and substantial form alike—is converted. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1..3 -> OBJ_1..3 REFUTED_PREMISE)."
-/
def thesis_III_q75_a6 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.ontologia.formaSubstantialis S.formaPanis ∧
  S.ontologia.formaSubstantialis S.formaVini ∧
  ¬ S.formaSubstantialisRemanet S.formaPanis ∧
  ¬ S.formaSubstantialisRemanet S.formaVini ∧
  estTranssubstantiatioVera S.statusPanis ∧
  S.respondeoHold id_III_q75_a6 ∧
  S.sedContraHold id_III_q75_a6 1 ∧
  S.nexusResolvit ⟨id_III_q75_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q75.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Motus", "Virtus", "Substantia", "Determinatio", "SecundumSe"]
@english_summary "Whether this change is wrought instantaneously. Transsubstantiatio occurs in an instant rather than successively, for a threefold reason concerning the form/terminus, the whole substance lacking contrary dispositions, and the infinite divine agent. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1 -> OBJ_1 DISTINGUISHED_SECUNDUM_QUID; RES_2..3 -> OBJ_2..3 REFUTED_PREMISE)."
-/
def thesis_III_q75_a7 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.mutatioInstantanea ∧
  ¬ S.motusSuccessivus ∧
  S.potestasDivinaInfinita ∧
  S.predInstantaneitas.simpliciter S.sacramentum ∧
  S.predInstantaneitas.secundumQuid RespectusEucharisticus.quoadTerminumInstantaneum S.sacramentum ∧
  ¬ S.predInstantaneitas.secundumQuid RespectusEucharisticus.quoadPronuntiationemVerborum S.sacramentum ∧
  S.respondeoHold id_III_q75_a7 ∧
  S.sedContraHold id_III_q75_a7 1 ∧
  S.nexusResolvit ⟨id_III_q75_a7, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q75.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "CorpusChristiVerum", "Ens", "Esse", "SecundumSe", "Conveniens"]
@english_summary "Whether this proposition is false: 'The body of Christ is made out of bread'. Distinguishes proper expressions of total conversion from locutions implying pre-existing material causality in Christ's body. Disputatio: 4 OBJ, 1 SC, 4 RES (RES_1..4 -> OBJ_1..4 REFUTED_PREMISE)."
-/
def thesis_III_q75_a8 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.locutioVeraDeConversione ModusLocutionisConversionis.convertiturInCorpusChristi ∧
  S.locutioVeraDeConversione ModusLocutionisConversionis.fitExPaneUtExTerminoAQuo ∧
  ¬ S.locutioVeraDeConversione ModusLocutionisConversionis.fitExPaneUtExMateria ∧
  ¬ S.materiaExQuaInCorporeChristi ∧
  S.respondeoHold id_III_q75_a8 ∧
  S.sedContraHold id_III_q75_a8 1 ∧
  S.nexusResolvit ⟨id_III_q75_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a8, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q75_a8, 4, some 4, ModusResolutionis.refutedPremise⟩

/-! ### Quaestio 77: De accidentibus quae remanent in hoc sacramento -/

/-!
@provenance st_id="III.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "SineSubiecto", "AptitudoAdSubiectum", "InhaerentiaActualis", "Esse", "Possibile", "Virtus"]
@english_summary "Whether the accidents remain in this sacrament without a subject. Sustained divinitus sine subiecto—neither in Christ's body nor in the surrounding air—while retaining their essential AptitudoAdSubiectum without actual inherence (III.q77.a1 ad 2). Disputatio: 4 OBJ, 1 SC, 4 RES (RES_1 -> OBJ_1 REFUTED_PREMISE; RES_2 -> OBJ_2 DISTINGUISHED_SECUNDUM_QUID; RES_3..4 -> OBJ_3..4 REFUTED_PREMISE)."
-/
def thesis_III_q77_a1 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.ontologia.gradus S.dimensioPanis = GradusEntis.speciesSacramentalisSineSubiecto ∧
  S.ontologia.gradus S.dimensioVini = GradusEntis.speciesSacramentalisSineSubiecto ∧
  S.ontologia.aptitudoAdSubiectum S.dimensioPanis ∧
  ¬ S.ontologia.inhaerentiaActualis S.dimensioPanis ∧
  S.ontologia.aptitudoAdSubiectum S.dimensioVini ∧
  ¬ S.ontologia.inhaerentiaActualis S.dimensioVini ∧
  S.sustentaturDivinitusSineSubiecto S.dimensioPanis ∧
  S.sustentaturDivinitusSineSubiecto S.dimensioVini ∧
  ¬ S.inhaeretInCorporeChristi S.dimensioPanis ∧
  ¬ S.inhaeretInAereCircumstante S.dimensioPanis ∧
  S.predInhaerentia.secundumQuid RespectusEucharisticus.quoadAptitudinem S.dimensioPanis ∧
  ¬ S.predInhaerentia.secundumQuid RespectusEucharisticus.quoadInhaerentiamActualem S.dimensioPanis ∧
  S.respondeoHold id_III_q77_a1 ∧
  S.sedContraHold id_III_q77_a1 1 ∧
  S.nexusResolvit ⟨id_III_q77_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a1, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a1, 4, some 4, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DimensioQuantitativa", "Accidens", "SineSubiecto", "Determinatio", "PerSe", "PerAccidens"]
@english_summary "Whether in this sacrament the dimensive quantity of the bread or wine is the subject of the other accidents. Yes: sustained divinitus sine subiecto, dimensive quantity serves as the proximate subject of all remaining accidents. Disputatio: 4 OBJ, 1 SC, 4 RES (RES_1 -> OBJ_1 DISTINGUISHED_SECUNDUM_QUID; RES_2..4 -> OBJ_2..4 REFUTED_PREMISE)."
-/
def thesis_III_q77_a2 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.statusPanis.dimensioQuantitativaSust ∧
  S.statusVini.dimensioQuantitativaSust ∧
  S.estDimensioQuantitativa S.dimensioPanis ∧
  S.estDimensioQuantitativa S.dimensioVini ∧
  S.determinatioQuantitativa S.dimensioPanis ∧
  (∀ a : U, S.estAccidensAliud a → S.estSpeciesSacramentalis a →
    (S.subiectumProximusAliorumAcc S.dimensioPanis a ∨ S.subiectumProximusAliorumAcc S.dimensioVini a)) ∧
  ¬ S.predSubiectumAcc.secundumQuid RespectusEucharisticus.quoadSubiectumPrimum S.dimensioPanis ∧
  S.predSubiectumAcc.secundumQuid RespectusEucharisticus.quoadDimensivamQuantitatem S.dimensioPanis ∧
  S.respondeoHold id_III_q77_a2 ∧
  S.sedContraHold id_III_q77_a2 1 ∧
  S.nexusResolvit ⟨id_III_q77_a2, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a2, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a2, 4, some 4, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Virtus", "Esse", "Ens", "PerSe"]
@english_summary "Whether the species remaining in this sacrament can change external objects. Because everything acts insofar as it is in act, the conserved species retain active power to immute external bodies. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1..3 -> OBJ_1..3 REFUTED_PREMISE)."
-/
def thesis_III_q77_a3 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.esseAccidentaliterConservatum S.dimensioPanis ∧
  S.esseAccidentaliterConservatum S.dimensioVini ∧
  (∃ e : U, S.estCorpusExtrinsecum e ∧ S.agitInCorpusExtrinsecum S.dimensioPanis e) ∧
  (∃ e : U, S.estCorpusExtrinsecum e ∧ S.agitInCorpusExtrinsecum S.dimensioVini e) ∧
  S.respondeoHold id_III_q77_a3 ∧
  S.sedContraHold id_III_q77_a3 1 ∧
  S.nexusResolvit ⟨id_III_q77_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Motus", "Esse", "PerAccidens", "CorpusChristiVerum"]
@english_summary "Whether the sacramental species can be corrupted. As corruption is movement from being into non-being, the species can be corrupted per se or per accidens, upon which Christ's sacramental presence ceases beneath them. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1 -> OBJ_1 DISTINGUISHED_SECUNDUM_QUID; RES_2..3 -> OBJ_2..3 REFUTED_PREMISE)."
-/
def thesis_III_q77_a4 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.potestCorrumpi S.dimensioPanis ∧
  S.potestCorrumpi S.dimensioVini ∧
  S.motusExEsseInNonEsse S.dimensioPanis ∧
  (S.potestCorrumpi S.dimensioPanis → S.desinitPraesentiaSubSpecie S.dimensioPanis) ∧
  S.predCorruptio.secundumQuid RespectusEucharisticus.quoadCorruptibilitatemPerAccidens S.dimensioPanis ∧
  S.respondeoHold id_III_q77_a4 ∧
  S.sedContraHold id_III_q77_a4 1 ∧
  S.nexusResolvit ⟨id_III_q77_a4, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Substantia", "DimensioQuantitativa", "Natura", "Virtus", "Possibile"]
@english_summary "Whether anything can be generated from the sacramental species. Since the corruption of one thing is the generation of another, something substantial can be generated when the species corrupt, by divine restoration of underlying matter commensurate with dimensive quantity. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1..3 -> OBJ_1..3 REFUTED_PREMISE)."
-/
def thesis_III_q77_a5 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  (∃ g : U, S.potestAliquidGenerariEx S.dimensioPanis g ∧ S.corruptioUniusGeneratioAlterius S.dimensioPanis g) ∧
  S.restitutioMateriaeDivinitus S.dimensioPanis ∧
  S.ordoModalis.possibile (∃ g : U, S.potestAliquidGenerariEx S.dimensioPanis g) ∧
  S.respondeoHold id_III_q77_a5 ∧
  S.sedContraHold id_III_q77_a5 1 ∧
  S.nexusResolvit ⟨id_III_q77_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Substantia", "Virtus", "Possibile", "PerAccidens"]
@english_summary "Whether the sacramental species can nourish. Following directly from the possibility of generation upon corruption (a. 5), the species can nourish through divine provision of underlying matter converted into the recipient's substance. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1 -> OBJ_1 DISTINGUISHED_SECUNDUM_QUID; RES_2..3 -> OBJ_2..3 REFUTED_PREMISE)."
-/
def thesis_III_q77_a6 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.potestNutrire S.dimensioPanis ∧
  S.potestNutrire S.dimensioVini ∧
  S.restitutioMateriaeDivinitus S.dimensioPanis ∧
  S.predNutritio.secundumQuid RespectusEucharisticus.quoadNutrimentumPerRestitutionem S.dimensioPanis ∧
  S.respondeoHold id_III_q77_a6 ∧
  S.sedContraHold id_III_q77_a6 1 ∧
  S.nexusResolvit ⟨id_III_q77_a6, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DimensioQuantitativa", "Accidens", "CorpusChristiVerum", "PerAccidens", "SecundumSe"]
@english_summary "Whether the sacramental species are broken in this sacrament. Fraction truly takes place in the dimensive quantity of the species as its subject, while Christ's true body remains unbroken and whole in every part. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1..3 -> OBJ_1..3 REFUTED_PREMISE)."
-/
def thesis_III_q77_a7 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.estSubjectumFractionis S.dimensioPanis ∧
  S.perAccidensDivisio S.dimensioPanis ∧
  ¬ S.corpusChristiFrangitur ∧
  S.corpusChristiIntegrumInPartibus ∧
  S.respondeoHold id_III_q77_a7 ∧
  S.sedContraHold id_III_q77_a7 1 ∧
  S.nexusResolvit ⟨id_III_q77_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-!
@provenance st_id="III.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "SanguisChristi", "Substantia", "Sacramentum", "Possibile"]
@english_summary "Whether any liquid can be mingled with the consecrated wine. Another liquid may be mingled; if the species of wine remains preserved the sacramental presence endures, whereas excessive admixture corrupting the species terminates that presence. Disputatio: 4 OBJ, 1 SC, 4 RES (RES_1..4 -> OBJ_1..4 REFUTED_PREMISE)."
-/
def thesis_III_q77_a8 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  (∃ l : U, S.liquorAdmixtus l) ∧
  (∀ l : U, S.liquorAdmixtus l → S.conservatSpeciemVini l → S.praesentiaSanguinisPostAdmixt l) ∧
  (∀ l : U, S.liquorAdmixtus l → S.admixtioDestruitSpeciem l → ¬ S.praesentiaSanguinisPostAdmixt l) ∧
  S.respondeoHold id_III_q77_a8 ∧
  S.sedContraHold id_III_q77_a8 1 ∧
  S.nexusResolvit ⟨id_III_q77_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a8, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  S.nexusResolvit ⟨id_III_q77_a8, 4, some 4, ModusResolutionis.refutedPremise⟩

/-! ### Full-Cluster Conjunction & Disputatio Census -/

/-- Conjunction of all 16 article specifications for cluster `III_Q75_Q77_TranssubstantiatioEtAccidentia`. -/
def SpecIII_Q75_Q77_Completa {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  thesis_III_q75_a1 S ∧
  thesis_III_q75_a2 S ∧
  thesis_III_q75_a3 S ∧
  thesis_III_q75_a4 S ∧
  thesis_III_q75_a5 S ∧
  thesis_III_q75_a6 S ∧
  thesis_III_q75_a7 S ∧
  thesis_III_q75_a8 S ∧
  thesis_III_q77_a1 S ∧
  thesis_III_q77_a2 S ∧
  thesis_III_q77_a3 S ∧
  thesis_III_q77_a4 S ∧
  thesis_III_q77_a5 S ∧
  thesis_III_q77_a6 S ∧
  thesis_III_q77_a7 S ∧
  thesis_III_q77_a8 S

/-- Static census mirroring the packet's 16-article many-to-many `Disputatio` structure (1 non-bijective: `III.q75.a5`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q75_a1, 4, 1, 4, true⟩
  , ⟨id_III_q75_a2, 3, 1, 3, true⟩
  , ⟨id_III_q75_a3, 3, 1, 3, true⟩
  , ⟨id_III_q75_a4, 3, 1, 3, true⟩
  , ⟨id_III_q75_a5, 4, 1, 3, false⟩
  , ⟨id_III_q75_a6, 3, 1, 3, true⟩
  , ⟨id_III_q75_a7, 3, 1, 3, true⟩
  , ⟨id_III_q75_a8, 4, 1, 4, true⟩
  , ⟨id_III_q77_a1, 4, 1, 4, true⟩
  , ⟨id_III_q77_a2, 4, 1, 4, true⟩
  , ⟨id_III_q77_a3, 3, 1, 3, true⟩
  , ⟨id_III_q77_a4, 3, 1, 3, true⟩
  , ⟨id_III_q77_a5, 3, 1, 3, true⟩
  , ⟨id_III_q77_a6, 3, 1, 3, true⟩
  , ⟨id_III_q77_a7, 3, 1, 3, true⟩
  , ⟨id_III_q77_a8, 4, 1, 4, true⟩
  ]

end FormalSumma.BlindA.III_Q75_Q77
