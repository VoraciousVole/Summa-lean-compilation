import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q75_Q77

/-!
@cluster "III_Q75_Q77_TranssubstantiatioEtAccidentia"
@part "III"
@articles 16
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q75.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "CorpusChristiVerum", "SanguisChristi", "Substantia", "FormaSubstantialis", "MateriaPrima", "Accidens", "SineSubiecto", "AptitudoAdSubiectum", "InhaerentiaActualis", "DimensioQuantitativa", "SpeciesSacramentalis", "Conveniens", "Possibile", "Esse", "Ens", "Motus", "Natura", "Virtus", "Lex", "Sacramentum", "Determinatio", "SecundumSe", "PerSe", "PerAccidens"]
@english_summary "Adjudicated formalization of Summa Theologiae III, q. 75 (aa. 1-8) and q. 77 (aa. 1-8): Real Presence, total substantial conversion (Transsubstantiatio) without annihilation or persisting substantial form, instantaneity, linguistic propriety, non-bijective OBJ_3 absorption in III.q75.a5, and Eucharistic accidents sustained divinitus sine subiecto via AptitudoAdSubiectum and DimensioQuantitativa, together with their action, corruption, generation, nutrition, fraction, and wine admixture. Explicitly integrates ImplicitPremisesIII_Q75_Q77 (IP-401..IP-405) with zero hidden axioms and zero dependence on PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q75_Q77

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q75_Q77

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to a `Videtur quod` objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed across Scholastic `distinguo` operations
in ST III, qq. 75 and 77. -/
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

/-- Mode of presence attributed to Christ's body and blood (`III.q75.a1`). -/
inductive ModusPraesentiae where
  | secundumVeritatem
  | tantumUtInFigura
  | tantumUtInSigno
  | localiterDimensive
  | sacramentaliterPerModumSubstantiae
  deriving DecidableEq, Repr

/-- Threefold ground of instantaneous change (`III.q75.a7`, Respondeo). -/
inductive RatioInstantaneitatis where
  | exParteFormae
  | exParteSubiecti
  | exParteAgentisInfiniti
  deriving DecidableEq, Repr

/-- Linguistic framing modes for *"ex pane fit corpus Christi"* (`III.q75.a8`). -/
inductive ModusLocutionisConversionis where
  | convertiturInCorpusChristi
  | fitExPaneUtExTerminoAQuo
  | fitExPaneUtExMateria
  deriving DecidableEq, Repr

/-- Quantitative status after mingling another liquid with consecrated wine (`III.q77.a8`). -/
inductive StatusAdmixtionis where
  | manetSpeciesVini
  | corrumpiturSpeciesVini
  deriving DecidableEq, Repr

/-- A single directed edge in an article's many-to-many *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  objIndex  : Nat
  resIndex  : Option Nat
  modus     : ModusResolutionis
  deriving DecidableEq, Repr

/-- Static census entry summarizing an article's *Disputatio* shape. -/
structure CensusDisputationis where
  articulus       : ArticulusId
  numObiectiones  : Nat
  numSedContra    : Nat
  numResponsiones : Nat
  estBiectiva     : Bool
  deriving DecidableEq, Repr

/-- Canonical register tag shared across all 16 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 75 and 77`. -/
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

/-! ### Canonical Carrier State (`III_Q75_Q77State`) -/

/-- Canonical Adjudicated carrier state for cluster `III_Q75_Q77_TranssubstantiatioEtAccidentia`.

All cluster-specific doctrinal laws and dialectical soundness constraints are deliberately
placed in `RespondeoBody` (NOT baked into structure invariants), so that an Adversarial
Verifier can both instantiate `III_Q75_Q77State` directly over `Ω₀` AND flip individual
theses with `{ M₀ with ... }` to build counterfeit-satisfiable `OBJ-*` / `MUT-*` mutants
witnessing `Mutant M ∧ ¬ RespondeoBody M`. -/
structure III_Q75_Q77State where
  -- Explicit implicit-premise bundle (IP-401..IP-405)
  ip          : ImplicitPremisesIII_Q75_Q77
  -- Kernel metaphysical, modal, and sacramental anchors
  U           : Type
  ontologia   : OntologiaPrima U
  ordoModalis : OrdoModalis
  statusPanis : StatusConsecrationis U
  statusVini  : StatusConsecrationis U
  -- Designated Eucharistic entities
  corpusChristiVerum : U
  sanguisChristi     : U
  substantiaPanis    : U
  substantiaVini     : U
  formaPanis         : U
  formaVini          : U
  materiaPrimaPanis  : U
  dimensioPanis      : U
  dimensioVini       : U
  sacramentum        : U
  -- Concept-locked Lexicon witnesses
  esseSpeciei        : Esse U
  essentiaAccidentis : Essentia U
  naturaPanis        : Natura U
  ratioConversionis  : Ratio
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predPraesentia     : QualifiedPred U RespectusEucharisticus
  predAnnihilatio    : QualifiedPred U RespectusEucharisticus
  predInstantaneitas : QualifiedPred U RespectusEucharisticus
  predInhaerentia    : QualifiedPred U RespectusEucharisticus
  predSubiectumAcc   : QualifiedPred U RespectusEucharisticus
  predCorruptio      : QualifiedPred U RespectusEucharisticus
  predNutritio       : QualifiedPred U RespectusEucharisticus
  -- Domain classifiers
  speciesSacramentalis : U → Prop
  accidensAliud        : U → Prop
  corpusExtrinsecum    : U → Prop
  liquorAdmixtus       : U → Prop
  parsSpeciesDivisa    : U → Prop
  -- Core doctrinal predicates: Q75 (Real Presence & Transsubstantiatio)
  praesentiaModi               : U → ModusPraesentiae → Prop
  deprehenditurSensu           : U → Prop
  deprehenditurFide            : U → Prop
  conveniensLegiNovae          : Prop
  lexSacramenti                : U → Prop
  secundumSeVeritasSacramenti  : Prop
  substantiaRemanetPost        : U → Prop
  resolutioInMateriamPraexist  : U → Prop
  potestasDivinaInfinita       : Prop
  virtusOperansConversio       : U → Prop
  conversioTotalisSubstantiae  : U → U → Prop
  creatioExNihilo              : U → Prop
  mutatioFormalisNaturalis     : U → U → Prop
  perSeEstConversioEntis       : Prop
  accidentiaRemanentPost       : U → Prop
  formaSubstantialisRemanet    : U → Prop
  mutatioInstantanea           : Prop
  motusSuccessivus             : Prop
  ratioInstantaneitatis        : RatioInstantaneitatis → Prop
  locutioVeraDeConversione     : ModusLocutionisConversionis → Prop
  materiaExQuaInCorporeChristi : Prop
  -- Core doctrinal predicates: Q77 (Accidentia sine subiecto & operationes)
  sustentaturDivinitusSineSubiecto : U → Prop
  inhaeretInCorporeChristi         : U → Prop
  inhaeretInAereCircumstante       : U → Prop
  estDimensioQuantitativa          : U → Prop
  determinatioQuantitativa         : U → Prop
  subiectumProximusAliorumAcc      : U → U → Prop
  esseAccidentaliterConservatum    : U → Prop
  agitInCorpusExtrinsecum          : U → U → Prop
  potestCorrumpi                   : U → Prop
  motusExEsseInNonEsse             : U → Prop
  desinitPraesentiaSubSpecie       : U → Prop
  potestAliquidGenerariEx          : U → U → Prop
  corruptioUniusGeneratioAlterius  : U → U → Prop
  restitutioMateriaeDivinitus      : U → Prop
  potestNutrire                    : U → Prop
  estSubiectumFractionis           : U → Prop
  perAccidensDivisio               : U → Prop
  corpusChristiFrangitur           : Prop
  totusChristusSubParte            : U → Prop
  statusPostAdmixtionem            : U → StatusAdmixtionis → Prop
  praesentiaSanguinisPostAdmixt    : U → Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking `nexusResolvit` edges to refuted objections. -/
def DisputatioSound (M : III_Q75_Q77State) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic/Patristic implicit premises `IP-401..IP-405`. -/
def ImplicitPremisesActive (M : III_Q75_Q77State) : Prop :=
  M.ip.ip401_potentiaConversionisInstantaneae ∧
  M.ip.ip402_aptitudoNonInhaerentiaActualis ∧
  M.ip.ip403_dimensioPrimumSubiectumProximatum ∧
  M.ip.ip404_agereSequiturEsseActu ∧
  M.ip.ip405_cessatioEtRestitutioMateriae

/-- `III.q75.a1`: Real Presence of Christ's true body and blood (`secundum veritatem`). -/
def Body_III_q75_a1 (M : III_Q75_Q77State) : Prop :=
  M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.secundumVeritatem ∧
  M.praesentiaModi M.sanguisChristi ModusPraesentiae.secundumVeritatem ∧
  M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.sacramentaliterPerModumSubstantiae ∧
  ¬ M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.tantumUtInFigura ∧
  ¬ M.praesentiaModi M.sanguisChristi ModusPraesentiae.tantumUtInFigura ∧
  ¬ M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.tantumUtInSigno ∧
  ¬ M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.localiterDimensive ∧
  ¬ M.deprehenditurSensu M.corpusChristiVerum ∧
  M.deprehenditurFide M.corpusChristiVerum ∧
  M.ordoModalis.conveniens M.conveniensLegiNovae ∧
  M.lexSacramenti M.sacramentum ∧
  M.secundumSeVeritasSacramenti ∧
  M.predPraesentia.simpliciter M.corpusChristiVerum ∧
  M.respondeoHold id_III_q75_a1 ∧
  M.sedContraHold id_III_q75_a1 1 ∧
  M.nexusResolvit ⟨id_III_q75_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a1, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a1, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q75.a2`: Non-persistence of bread and wine substances after consecration. -/
def Body_III_q75_a2 (M : III_Q75_Q77State) : Prop :=
  M.statusPanis.substantiaPanisAnte ∧
  ¬ M.statusPanis.substantiaPanisPost ∧
  M.statusVini.substantiaPanisAnte ∧
  ¬ M.statusVini.substantiaPanisPost ∧
  M.statusPanis.corpusChristiVerumPost ∧
  M.statusVini.corpusChristiVerumPost ∧
  ¬ M.substantiaRemanetPost M.substantiaPanis ∧
  ¬ M.substantiaRemanetPost M.substantiaVini ∧
  M.ordoModalis.possibile
    (M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.secundumVeritatem ∧
     ¬ M.substantiaRemanetPost M.substantiaPanis) ∧
  M.respondeoHold id_III_q75_a2 ∧
  M.sedContraHold id_III_q75_a2 1 ∧
  M.nexusResolvit ⟨id_III_q75_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q75.a3`: Exclusion of annihilation and resolution into pre-existing matter. -/
def Body_III_q75_a3 (M : III_Q75_Q77State) : Prop :=
  ¬ M.statusPanis.annihilatioPanis ∧
  ¬ M.statusVini.annihilatioPanis ∧
  ¬ M.resolutioInMateriamPraexist M.substantiaPanis ∧
  ¬ M.resolutioInMateriamPraexist M.substantiaVini ∧
  ¬ M.ontologia.materiaPrima M.corpusChristiVerum ∧
  ¬ M.predAnnihilatio.simpliciter M.substantiaPanis ∧
  M.predAnnihilatio.secundumQuid RespectusEucharisticus.quoadSubstantiam M.substantiaPanis ∧
  M.predPraesentia.secundumQuid RespectusEucharisticus.quoadSubstantiam M.corpusChristiVerum ∧
  M.respondeoHold id_III_q75_a3 ∧
  M.sedContraHold id_III_q75_a3 1 ∧
  M.nexusResolvit ⟨id_III_q75_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a3, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q75.a4`: Total substantial conversion (`Transsubstantiatio`) by infinite divine power. -/
def Body_III_q75_a4 (M : III_Q75_Q77State) : Prop :=
  estTranssubstantiatioVera M.statusPanis ∧
  estTranssubstantiatioVera M.statusVini ∧
  M.potestasDivinaInfinita ∧
  M.virtusOperansConversio M.sacramentum ∧
  M.conversioTotalisSubstantiae M.substantiaPanis M.corpusChristiVerum ∧
  M.conversioTotalisSubstantiae M.substantiaVini M.sanguisChristi ∧
  ¬ M.creatioExNihilo M.corpusChristiVerum ∧
  ¬ M.mutatioFormalisNaturalis M.substantiaPanis M.corpusChristiVerum ∧
  M.perSeEstConversioEntis ∧
  M.ordoModalis.conveniens (M.conversioTotalisSubstantiae M.substantiaPanis M.corpusChristiVerum) ∧
  M.respondeoHold id_III_q75_a4 ∧
  M.sedContraHold id_III_q75_a4 1 ∧
  M.nexusResolvit ⟨id_III_q75_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q75.a5` [NON-BIJ]: All bread and wine accidents remain manifestly to sense;
`OBJ_3` is absorbed directly in `Respondeo` (3 explicit replies for 4 objections). -/
def Body_III_q75_a5 (M : III_Q75_Q77State) : Prop :=
  M.statusPanis.accidentiaPanisRemanent ∧
  M.statusVini.accidentiaPanisRemanent ∧
  M.accidentiaRemanentPost M.substantiaPanis ∧
  M.accidentiaRemanentPost M.substantiaVini ∧
  M.deprehenditurSensu M.dimensioPanis ∧
  M.deprehenditurSensu M.dimensioVini ∧
  M.predPraesentia.secundumQuid RespectusEucharisticus.quoadAccidentia M.dimensioPanis ∧
  M.ordoModalis.conveniens (M.accidentiaRemanentPost M.substantiaPanis) ∧
  (∀ a : M.U, M.speciesSacramentalis a →
    M.deprehenditurSensu a ∧
    M.ontologia.gradus a = GradusEntis.speciesSacramentalisSineSubiecto ∧
    ¬ M.ontologia.inhaerentiaActualis a) ∧
  M.respondeoHold id_III_q75_a5 ∧
  M.sedContraHold id_III_q75_a5 1 ∧
  M.nexusResolvit ⟨id_III_q75_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a5, 3, none,   ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a5, 4, some 3, ModusResolutionis.refutedPremise⟩ ∧
  (∀ j m, ¬ M.nexusResolvit ⟨id_III_q75_a5, 3, some j, m⟩)

/-- `III.q75.a6`: Neither substantial form nor prime matter of bread/wine remains. -/
def Body_III_q75_a6 (M : III_Q75_Q77State) : Prop :=
  M.ontologia.formaSubstantialis M.formaPanis ∧
  M.ontologia.formaSubstantialis M.formaVini ∧
  M.ontologia.materiaPrima M.materiaPrimaPanis ∧
  ¬ M.formaSubstantialisRemanet M.formaPanis ∧
  ¬ M.formaSubstantialisRemanet M.formaVini ∧
  ¬ M.substantiaRemanetPost M.materiaPrimaPanis ∧
  M.statusPanis.estConversioTotalis ∧
  M.respondeoHold id_III_q75_a6 ∧
  M.sedContraHold id_III_q75_a6 1 ∧
  M.nexusResolvit ⟨id_III_q75_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q75.a7`: Instantaneity of conversion from the threefold reason. -/
def Body_III_q75_a7 (M : III_Q75_Q77State) : Prop :=
  M.mutatioInstantanea ∧
  ¬ M.motusSuccessivus ∧
  M.ratioInstantaneitatis RatioInstantaneitatis.exParteFormae ∧
  M.ratioInstantaneitatis RatioInstantaneitatis.exParteSubiecti ∧
  M.ratioInstantaneitatis RatioInstantaneitatis.exParteAgentisInfiniti ∧
  M.predInstantaneitas.simpliciter M.sacramentum ∧
  M.predInstantaneitas.secundumQuid RespectusEucharisticus.quoadTerminumInstantaneum M.sacramentum ∧
  ¬ M.predInstantaneitas.secundumQuid RespectusEucharisticus.quoadPronuntiationemVerborum M.sacramentum ∧
  M.respondeoHold id_III_q75_a7 ∧
  M.sedContraHold id_III_q75_a7 1 ∧
  M.nexusResolvit ⟨id_III_q75_a7, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q75.a8`: Linguistic propriety of *"ex pane fit corpus Christi"*. -/
def Body_III_q75_a8 (M : III_Q75_Q77State) : Prop :=
  M.locutioVeraDeConversione ModusLocutionisConversionis.convertiturInCorpusChristi ∧
  M.locutioVeraDeConversione ModusLocutionisConversionis.fitExPaneUtExTerminoAQuo ∧
  ¬ M.locutioVeraDeConversione ModusLocutionisConversionis.fitExPaneUtExMateria ∧
  ¬ M.materiaExQuaInCorporeChristi ∧
  M.respondeoHold id_III_q75_a8 ∧
  M.sedContraHold id_III_q75_a8 1 ∧
  M.nexusResolvit ⟨id_III_q75_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a8, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q75_a8, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a1`: Accidents sustained *divinitus sine subiecto*, retaining `AptitudoAdSubiectum`. -/
def Body_III_q77_a1 (M : III_Q75_Q77State) : Prop :=
  M.ontologia.gradus M.dimensioPanis = GradusEntis.speciesSacramentalisSineSubiecto ∧
  M.ontologia.gradus M.dimensioVini = GradusEntis.speciesSacramentalisSineSubiecto ∧
  M.sustentaturDivinitusSineSubiecto M.dimensioPanis ∧
  M.sustentaturDivinitusSineSubiecto M.dimensioVini ∧
  ¬ M.inhaeretInCorporeChristi M.dimensioPanis ∧
  ¬ M.inhaeretInAereCircumstante M.dimensioPanis ∧
  ¬ M.inhaeretInCorporeChristi M.dimensioVini ∧
  ¬ M.inhaeretInAereCircumstante M.dimensioVini ∧
  ¬ M.predInhaerentia.simpliciter M.dimensioPanis ∧
  M.predInhaerentia.secundumQuid RespectusEucharisticus.quoadAptitudinem M.dimensioPanis ∧
  ¬ M.predInhaerentia.secundumQuid RespectusEucharisticus.quoadInhaerentiamActualem M.dimensioPanis ∧
  M.respondeoHold id_III_q77_a1 ∧
  M.sedContraHold id_III_q77_a1 1 ∧
  M.nexusResolvit ⟨id_III_q77_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a1, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a1, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a2`: `DimensioQuantitativa` as proximate subject of the other sacramental accidents. -/
def Body_III_q77_a2 (M : III_Q75_Q77State) : Prop :=
  M.statusPanis.dimensioQuantitativaSust ∧
  M.statusVini.dimensioQuantitativaSust ∧
  M.estDimensioQuantitativa M.dimensioPanis ∧
  M.estDimensioQuantitativa M.dimensioVini ∧
  M.determinatioQuantitativa M.dimensioPanis ∧
  M.determinatioQuantitativa M.dimensioVini ∧
  (∀ a : M.U, M.accidensAliud a → M.speciesSacramentalis a →
    M.subiectumProximusAliorumAcc M.dimensioPanis a ∨
    M.subiectumProximusAliorumAcc M.dimensioVini a) ∧
  ¬ M.predSubiectumAcc.simpliciter M.dimensioPanis ∧
  ¬ M.predSubiectumAcc.secundumQuid RespectusEucharisticus.quoadSubiectumPrimum M.dimensioPanis ∧
  M.predSubiectumAcc.secundumQuid RespectusEucharisticus.quoadDimensivamQuantitatem M.dimensioPanis ∧
  M.respondeoHold id_III_q77_a2 ∧
  M.sedContraHold id_III_q77_a2 1 ∧
  M.nexusResolvit ⟨id_III_q77_a2, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a2, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a2, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a3`: Conserved species retain active power to immute external bodies. -/
def Body_III_q77_a3 (M : III_Q75_Q77State) : Prop :=
  M.esseAccidentaliterConservatum M.dimensioPanis ∧
  M.esseAccidentaliterConservatum M.dimensioVini ∧
  (∃ e : M.U, M.corpusExtrinsecum e ∧ M.agitInCorpusExtrinsecum M.dimensioPanis e) ∧
  (∃ e : M.U, M.corpusExtrinsecum e ∧ M.agitInCorpusExtrinsecum M.dimensioVini e) ∧
  M.respondeoHold id_III_q77_a3 ∧
  M.sedContraHold id_III_q77_a3 1 ∧
  M.nexusResolvit ⟨id_III_q77_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a4`: Corruptibility of the sacramental species terminating presence beneath them,
while Christ's true body remains incorruptible. -/
def Body_III_q77_a4 (M : III_Q75_Q77State) : Prop :=
  M.potestCorrumpi M.dimensioPanis ∧
  M.potestCorrumpi M.dimensioVini ∧
  ¬ M.potestCorrumpi M.corpusChristiVerum ∧
  M.motusExEsseInNonEsse M.dimensioPanis ∧
  (M.potestCorrumpi M.dimensioPanis → M.desinitPraesentiaSubSpecie M.dimensioPanis) ∧
  (M.potestCorrumpi M.dimensioVini → M.desinitPraesentiaSubSpecie M.dimensioVini) ∧
  ¬ M.predCorruptio.simpliciter M.dimensioPanis ∧
  M.predCorruptio.secundumQuid RespectusEucharisticus.quoadCorruptibilitatemPerAccidens M.dimensioPanis ∧
  M.respondeoHold id_III_q77_a4 ∧
  M.sedContraHold id_III_q77_a4 1 ∧
  M.nexusResolvit ⟨id_III_q77_a4, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a5`: Generation upon corruption of species via divine restoration of underlying matter
(stated independently of `IP-PHYS-401` four-element/spontaneous-generation hypotheses). -/
def Body_III_q77_a5 (M : III_Q75_Q77State) : Prop :=
  (∃ g : M.U, M.potestAliquidGenerariEx M.dimensioPanis g ∧
              M.corruptioUniusGeneratioAlterius M.dimensioPanis g) ∧
  M.restitutioMateriaeDivinitus M.dimensioPanis ∧
  (∀ g : M.U, ¬ M.potestAliquidGenerariEx M.corpusChristiVerum g) ∧
  M.ordoModalis.possibile (∃ g : M.U, M.potestAliquidGenerariEx M.dimensioPanis g) ∧
  M.respondeoHold id_III_q77_a5 ∧
  M.sedContraHold id_III_q77_a5 1 ∧
  M.nexusResolvit ⟨id_III_q77_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a6`: Nutrition from corrupted species via divine restoration of matter, never from
Christ's true body. -/
def Body_III_q77_a6 (M : III_Q75_Q77State) : Prop :=
  M.potestNutrire M.dimensioPanis ∧
  M.potestNutrire M.dimensioVini ∧
  ¬ M.potestNutrire M.corpusChristiVerum ∧
  M.restitutioMateriaeDivinitus M.dimensioPanis ∧
  ¬ M.predNutritio.simpliciter M.dimensioPanis ∧
  M.predNutritio.secundumQuid RespectusEucharisticus.quoadNutrimentumPerRestitutionem M.dimensioPanis ∧
  M.respondeoHold id_III_q77_a6 ∧
  M.sedContraHold id_III_q77_a6 1 ∧
  M.nexusResolvit ⟨id_III_q77_a6, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a7`: Fraction (*fractio*) takes place in dimensive quantity alone; Christ remains
unbroken and whole under every divided part. -/
def Body_III_q77_a7 (M : III_Q75_Q77State) : Prop :=
  M.estSubiectumFractionis M.dimensioPanis ∧
  M.perAccidensDivisio M.dimensioPanis ∧
  ¬ M.corpusChristiFrangitur ∧
  (∀ p : M.U, M.parsSpeciesDivisa p → M.totusChristusSubParte p) ∧
  M.respondeoHold id_III_q77_a7 ∧
  M.sedContraHold id_III_q77_a7 1 ∧
  M.nexusResolvit ⟨id_III_q77_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q77.a8`: Liquid admixture with consecrated wine preserves presence iff the species of
wine endures. -/
def Body_III_q77_a8 (M : III_Q75_Q77State) : Prop :=
  (∃ l : M.U, M.liquorAdmixtus l) ∧
  (∀ l : M.U, ¬ (M.statusPostAdmixtionem l StatusAdmixtionis.manetSpeciesVini ∧
                 M.statusPostAdmixtionem l StatusAdmixtionis.corrumpiturSpeciesVini)) ∧
  (∀ l : M.U, M.liquorAdmixtus l →
    M.statusPostAdmixtionem l StatusAdmixtionis.manetSpeciesVini →
      M.praesentiaSanguinisPostAdmixt l) ∧
  (∀ l : M.U, M.liquorAdmixtus l →
    M.statusPostAdmixtionem l StatusAdmixtionis.corrumpiturSpeciesVini →
      ¬ M.praesentiaSanguinisPostAdmixt l) ∧
  M.respondeoHold id_III_q77_a8 ∧
  M.sedContraHold id_III_q77_a8 1 ∧
  M.nexusResolvit ⟨id_III_q77_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a8, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q77_a8, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine of all 16 articles
in `III_Q75_Q77_TranssubstantiatioEtAccidentia`, explicitly gated on `ImplicitPremisesActive`
(`IP-401..IP-405`) and `DisputatioSound`. Negating any individual doctrinal thesis, `IP` field,
or dialectical edge yields a satisfiable counterfeit mutant `Mutant M ∧ ¬ RespondeoBody M`. -/
def RespondeoBody (M : III_Q75_Q77State) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q75_a1 M ∧
  Body_III_q75_a2 M ∧
  Body_III_q75_a3 M ∧
  Body_III_q75_a4 M ∧
  Body_III_q75_a5 M ∧
  Body_III_q75_a6 M ∧
  Body_III_q75_a7 M ∧
  Body_III_q75_a8 M ∧
  Body_III_q77_a1 M ∧
  Body_III_q77_a2 M ∧
  Body_III_q77_a3 M ∧
  Body_III_q77_a4 M ∧
  Body_III_q77_a5 M ∧
  Body_III_q77_a6 M ∧
  Body_III_q77_a7 M ∧
  Body_III_q77_a8 M

/-! ### Sixteen Proved Article Theorems (`ST III, qq. 75 and 77`) -/

/--
@provenance st_id="III.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "SanguisChristi", "Sacramentum", "Conveniens", "Lex", "SecundumSe"]
@english_summary "Whether the body of Christ be in this sacrament in very truth, or merely as in a figure or sign. Proves true, real, and sacramental presence grasped by faith rather than sense, fittingly perfecting the New Law, with all four objections refuted."
-/
theorem thm_III_q75_a1 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.secundumVeritatem ∧
    M.praesentiaModi M.sanguisChristi ModusPraesentiae.secundumVeritatem ∧
    M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.sacramentaliterPerModumSubstantiae ∧
    ¬ M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.tantumUtInFigura ∧
    ¬ M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.tantumUtInSigno ∧
    ¬ M.deprehenditurSensu M.corpusChristiVerum ∧
    M.deprehenditurFide M.corpusChristiVerum ∧
    M.ordoModalis.possibile M.conveniensLegiNovae ∧
    M.lexSacramenti M.sacramentum ∧
    M.secundumSeVeritasSacramenti ∧
    M.sedContraHold id_III_q75_a1 1 ∧
    ¬ M.obiectioHold id_III_q75_a1 1 ∧
    ¬ M.obiectioHold id_III_q75_a1 2 ∧
    ¬ M.obiectioHold id_III_q75_a1 3 ∧
    ¬ M.obiectioHold id_III_q75_a1 4 := by
  have hS := hB.2.1.1
  have h := hB.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
         M.ordoModalis.conv_impl_poss _ h.2.2.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
         (hS id_III_q75_a1 1 1 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hS id_III_q75_a1 2 2 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hS id_III_q75_a1 3 3 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hS id_III_q75_a1 4 4 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "CorpusChristiVerum", "SanguisChristi", "Sacramentum", "Motus", "Possibile"]
@english_summary "Whether in this sacrament the substance of the bread and wine remains after the consecration. Proves bread and wine existed prior to consecration and cease to remain after, consistent with Real Presence, refuting all three objections."
-/
theorem thm_III_q75_a2 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.statusPanis.substantiaPanisAnte ∧
    ¬ M.statusPanis.substantiaPanisPost ∧
    M.statusVini.substantiaPanisAnte ∧
    ¬ M.statusVini.substantiaPanisPost ∧
    M.statusPanis.corpusChristiVerumPost ∧
    ¬ M.substantiaRemanetPost M.substantiaPanis ∧
    ¬ M.substantiaRemanetPost M.substantiaVini ∧
    M.ordoModalis.possibile
      (M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.secundumVeritatem ∧
       ¬ M.substantiaRemanetPost M.substantiaPanis) ∧
    M.sedContraHold id_III_q75_a2 1 ∧
    ¬ M.obiectioHold id_III_q75_a2 1 ∧
    ¬ M.obiectioHold id_III_q75_a2 2 ∧
    ¬ M.obiectioHold id_III_q75_a2 3 := by
  have hS := hB.2.1.1
  have h := hB.2.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1,
         h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.2.1,
         (hS id_III_q75_a2 1 1 h.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hS id_III_q75_a2 2 2 h.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hS id_III_q75_a2 3 3 h.2.2.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Ens", "Esse", "Motus", "Natura", "SecundumSe"]
@english_summary "Whether the substance of the bread or wine is annihilated after the consecration, or dissolved into its original matter. Denies both annihilation and resolution into pre-existing matter, applying the Scholastic distinguo on OBJ_2 (RES_2) and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q75_a3 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    ¬ M.statusPanis.annihilatioPanis ∧
    ¬ M.statusVini.annihilatioPanis ∧
    ¬ M.resolutioInMateriamPraexist M.substantiaPanis ∧
    ¬ M.resolutioInMateriamPraexist M.substantiaVini ∧
    ¬ M.ontologia.materiaPrima M.corpusChristiVerum ∧
    (¬ M.predAnnihilatio.simpliciter M.substantiaPanis ∧
     M.predAnnihilatio.secundumQuid RespectusEucharisticus.quoadSubstantiam M.substantiaPanis) ∧
    M.sedContraHold id_III_q75_a3 1 ∧
    ¬ M.obiectioHold id_III_q75_a3 1 ∧
    ¬ M.obiectioHold id_III_q75_a3 2 ∧
    ¬ M.obiectioHold id_III_q75_a3 3 := by
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1,
         distinguo_simpliciter_secundumQuid M.predAnnihilatio M.substantiaPanis
           RespectusEucharisticus.quoadSubstantiam h.2.2.2.2.2.1 h.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.1,
         (hR id_III_q75_a3 1 1 h.2.2.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q75_a3 2 2 h.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a3 3 3 h.2.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "Substantia", "CorpusChristiVerum", "SanguisChristi", "Virtus", "Possibile", "PerSe", "Ens"]
@english_summary "Whether bread can be converted into the body of Christ. Proves total substantial conversion (Transsubstantiatio) without annihilation for bread and wine via infinite divine power (IP-401), distinct from creation ex nihilo and natural formal change, refuting all three objections."
-/
theorem thm_III_q75_a4 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    estTranssubstantiatioVera M.statusPanis ∧
    estTranssubstantiatioVera M.statusVini ∧
    M.ip.ip401_potentiaConversionisInstantaneae ∧
    M.potestasDivinaInfinita ∧
    M.conversioTotalisSubstantiae M.substantiaPanis M.corpusChristiVerum ∧
    M.conversioTotalisSubstantiae M.substantiaVini M.sanguisChristi ∧
    ¬ M.creatioExNihilo M.corpusChristiVerum ∧
    ¬ M.mutatioFormalisNaturalis M.substantiaPanis M.corpusChristiVerum ∧
    M.perSeEstConversioEntis ∧
    M.ordoModalis.possibile (M.conversioTotalisSubstantiae M.substantiaPanis M.corpusChristiVerum) ∧
    M.sedContraHold id_III_q75_a4 1 ∧
    ¬ M.obiectioHold id_III_q75_a4 1 ∧
    ¬ M.obiectioHold id_III_q75_a4 2 ∧
    ¬ M.obiectioHold id_III_q75_a4 3 := by
  have hIP1 := hB.1.1
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.1
  exact ⟨h.1, h.2.1, hIP1, h.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
         M.ordoModalis.conv_impl_poss _ h.2.2.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.2.2.1,
         (hR id_III_q75_a4 1 1 h.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a4 2 2 h.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a4 3 3 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q75.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "SineSubiecto", "Substantia", "Conveniens", "Sacramentum"]
@english_summary "Whether the accidents of the bread and wine remain in this sacrament after the change. Proves sensory persistence of all bread and wine accidents and captures the non-bijective Disputatio (4 OBJ, 1 SC, 3 RES with RES_3 -> OBJ_4 and OBJ_3 absorbed directly in Respondeo)."
-/
theorem thm_III_q75_a5 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.statusPanis.accidentiaPanisRemanent ∧
    M.statusVini.accidentiaPanisRemanent ∧
    M.accidentiaRemanentPost M.substantiaPanis ∧
    M.accidentiaRemanentPost M.substantiaVini ∧
    M.deprehenditurSensu M.dimensioPanis ∧
    M.deprehenditurSensu M.dimensioVini ∧
    M.ordoModalis.possibile (M.accidentiaRemanentPost M.substantiaPanis) ∧
    (∀ a : M.U, M.speciesSacramentalis a →
      M.deprehenditurSensu a ∧
      M.ontologia.gradus a = GradusEntis.speciesSacramentalisSineSubiecto ∧
      ¬ M.ontologia.inhaerentiaActualis a) ∧
    M.respondeoHold id_III_q75_a5 ∧
    M.sedContraHold id_III_q75_a5 1 ∧
    M.nexusResolvit ⟨id_III_q75_a5, 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q75_a5, 3, some j, m⟩) ∧
    ¬ M.obiectioHold id_III_q75_a5 1 ∧
    ¬ M.obiectioHold id_III_q75_a5 2 ∧
    ¬ M.obiectioHold id_III_q75_a5 3 ∧
    ¬ M.obiectioHold id_III_q75_a5 4 := by
  have hR := hB.2.1.1
  have hA := hB.2.1.2.2
  rcases hB.2.2.2.2.2.2.1 with
    ⟨hPanR, hVinR, hAccPan, hAccVin, hSensPan, hSensVin, _hPred, hConv, hSpec,
     hResp, hSC, e1, e2, e3, e4, hNoAd3⟩
  exact ⟨hPanR, hVinR, hAccPan, hAccVin, hSensPan, hSensVin,
         M.ordoModalis.conv_impl_poss _ hConv, hSpec,
         hResp, hSC, e3, hNoAd3,
         (hR id_III_q75_a5 1 1 e1).2,
         (hR id_III_q75_a5 2 2 e2).2,
         (hA id_III_q75_a5 3 e3).2,
         (hR id_III_q75_a5 4 3 e4).2⟩

/--
@provenance st_id="III.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSubstantialis", "MateriaPrima", "Substantia", "CorpusChristiVerum", "Transsubstantiatio", "Esse"]
@english_summary "Whether the substantial form of the bread remains in this sacrament after the consecration. Proves neither substantial form nor prime matter remains because the whole substance is totally converted, refuting all three objections."
-/
theorem thm_III_q75_a6 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ontologia.formaSubstantialis M.formaPanis ∧
    M.ontologia.formaSubstantialis M.formaVini ∧
    M.ontologia.materiaPrima M.materiaPrimaPanis ∧
    ¬ M.formaSubstantialisRemanet M.formaPanis ∧
    ¬ M.formaSubstantialisRemanet M.formaVini ∧
    ¬ M.substantiaRemanetPost M.materiaPrimaPanis ∧
    M.statusPanis.estConversioTotalis ∧
    M.sedContraHold id_III_q75_a6 1 ∧
    ¬ M.obiectioHold id_III_q75_a6 1 ∧
    ¬ M.obiectioHold id_III_q75_a6 2 ∧
    ¬ M.obiectioHold id_III_q75_a6 3 := by
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
         (hR id_III_q75_a6 1 1 h.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a6 2 2 h.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a6 3 3 h.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q75.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Motus", "Virtus", "Substantia", "Determinatio", "SecundumSe"]
@english_summary "Whether this change is wrought instantaneously. Proves instantaneity on the threefold ground (form, subject, infinite divine agent under IP-401), distinguishing word pronunciation from instantaneous terminus in RES_1 -> OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q75_a7 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.mutatioInstantanea ∧
    ¬ M.motusSuccessivus ∧
    M.ip.ip401_potentiaConversionisInstantaneae ∧
    M.ratioInstantaneitatis RatioInstantaneitatis.exParteFormae ∧
    M.ratioInstantaneitatis RatioInstantaneitatis.exParteSubiecti ∧
    M.ratioInstantaneitatis RatioInstantaneitatis.exParteAgentisInfiniti ∧
    M.predInstantaneitas.simpliciter M.sacramentum ∧
    M.predInstantaneitas.secundumQuid RespectusEucharisticus.quoadTerminumInstantaneum M.sacramentum ∧
    ¬ M.predInstantaneitas.secundumQuid RespectusEucharisticus.quoadPronuntiationemVerborum M.sacramentum ∧
    M.sedContraHold id_III_q75_a7 1 ∧
    ¬ M.obiectioHold id_III_q75_a7 1 ∧
    ¬ M.obiectioHold id_III_q75_a7 2 ∧
    ¬ M.obiectioHold id_III_q75_a7 3 := by
  have hIP1 := hB.1.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  rcases hB.2.2.2.2.2.2.2.2.1 with
    ⟨hInst, hNotSucc, hRF, hRS, hRA, hSimp, hTerm, hNotPron, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hInst, hNotSucc, hIP1, hRF, hRS, hRA,
         hSimp, hTerm, hNotPron, hSC,
         (hD id_III_q75_a7 1 1 e1).2,
         (hR id_III_q75_a7 2 2 e2).2,
         (hR id_III_q75_a7 3 3 e3).2⟩

/--
@provenance st_id="III.q75.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "CorpusChristiVerum", "Ens", "Esse", "SecundumSe", "Conveniens"]
@english_summary "Whether this proposition is false: 'The body of Christ is made out of bread'. Approves terminus-a-quo and conversion predications while rejecting pre-existing material-cause predication, refuting all four objections."
-/
theorem thm_III_q75_a8 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.locutioVeraDeConversione ModusLocutionisConversionis.convertiturInCorpusChristi ∧
    M.locutioVeraDeConversione ModusLocutionisConversionis.fitExPaneUtExTerminoAQuo ∧
    ¬ M.locutioVeraDeConversione ModusLocutionisConversionis.fitExPaneUtExMateria ∧
    ¬ M.materiaExQuaInCorporeChristi ∧
    M.sedContraHold id_III_q75_a8 1 ∧
    ¬ M.obiectioHold id_III_q75_a8 1 ∧
    ¬ M.obiectioHold id_III_q75_a8 2 ∧
    ¬ M.obiectioHold id_III_q75_a8 3 ∧
    ¬ M.obiectioHold id_III_q75_a8 4 := by
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         (hR id_III_q75_a8 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a8 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a8 3 3 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q75_a8 4 4 h.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "SineSubiecto", "AptitudoAdSubiectum", "InhaerentiaActualis", "Esse", "Possibile", "Virtus"]
@english_summary "Whether the accidents remain in this sacrament without a subject. Proves via IP-402 and Kernel.species_retinet_aptitudinem that the bread and wine accidents are sustained divinitus sine subiecto—neither in Christ's body nor in the surrounding air—retaining AptitudoAdSubiectum without actual inherence, distinguishing OBJ_2 in RES_2 and refuting OBJ_1, OBJ_3, and OBJ_4."
-/
theorem thm_III_q77_a1 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip402_aptitudoNonInhaerentiaActualis ∧
    (M.ontologia.aptitudoAdSubiectum M.dimensioPanis ∧ ¬ M.ontologia.inhaerentiaActualis M.dimensioPanis) ∧
    (M.ontologia.aptitudoAdSubiectum M.dimensioVini ∧ ¬ M.ontologia.inhaerentiaActualis M.dimensioVini) ∧
    M.sustentaturDivinitusSineSubiecto M.dimensioPanis ∧
    M.sustentaturDivinitusSineSubiecto M.dimensioVini ∧
    ¬ M.inhaeretInCorporeChristi M.dimensioPanis ∧
    ¬ M.inhaeretInAereCircumstante M.dimensioPanis ∧
    (¬ M.predInhaerentia.simpliciter M.dimensioPanis ∧
     M.predInhaerentia.secundumQuid RespectusEucharisticus.quoadAptitudinem M.dimensioPanis) ∧
    ¬ M.predInhaerentia.secundumQuid RespectusEucharisticus.quoadInhaerentiamActualem M.dimensioPanis ∧
    M.sedContraHold id_III_q77_a1 1 ∧
    ¬ M.obiectioHold id_III_q77_a1 1 ∧
    ¬ M.obiectioHold id_III_q77_a1 2 ∧
    ¬ M.obiectioHold id_III_q77_a1 3 ∧
    ¬ M.obiectioHold id_III_q77_a1 4 := by
  have hIP2 := hB.1.2.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP2,
         species_retinet_aptitudinem M.ontologia M.dimensioPanis h.1,
         species_retinet_aptitudinem M.ontologia M.dimensioVini h.2.1,
         h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
         distinguo_simpliciter_secundumQuid M.predInhaerentia M.dimensioPanis
           RespectusEucharisticus.quoadAptitudinem h.2.2.2.2.2.2.2.2.1 h.2.2.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.1,
         (hR id_III_q77_a1 1 1 h.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q77_a1 2 2 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a1 3 3 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a1 4 4 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DimensioQuantitativa", "Accidens", "SineSubiecto", "Determinatio", "PerSe", "PerAccidens"]
@english_summary "Whether in this sacrament the dimensive quantity of the bread or wine is the subject of the other accidents. Proves via IP-403 that DimensioQuantitativa, sustained divinitus sine subiecto, is the proximate subject of all other remaining sacramental accidents, distinguishing OBJ_1 in RES_1 and refuting OBJ_2..4."
-/
theorem thm_III_q77_a2 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip403_dimensioPrimumSubiectumProximatum ∧
    M.statusPanis.dimensioQuantitativaSust ∧
    M.statusVini.dimensioQuantitativaSust ∧
    M.estDimensioQuantitativa M.dimensioPanis ∧
    M.estDimensioQuantitativa M.dimensioVini ∧
    (∀ a : M.U, M.accidensAliud a → M.speciesSacramentalis a →
      M.subiectumProximusAliorumAcc M.dimensioPanis a ∨
      M.subiectumProximusAliorumAcc M.dimensioVini a) ∧
    (¬ M.predSubiectumAcc.simpliciter M.dimensioPanis ∧
     M.predSubiectumAcc.secundumQuid RespectusEucharisticus.quoadDimensivamQuantitatem M.dimensioPanis) ∧
    ¬ M.predSubiectumAcc.secundumQuid RespectusEucharisticus.quoadSubiectumPrimum M.dimensioPanis ∧
    M.sedContraHold id_III_q77_a2 1 ∧
    ¬ M.obiectioHold id_III_q77_a2 1 ∧
    ¬ M.obiectioHold id_III_q77_a2 2 ∧
    ¬ M.obiectioHold id_III_q77_a2 3 ∧
    ¬ M.obiectioHold id_III_q77_a2 4 := by
  have hIP3 := hB.1.2.2.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP3, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.2.1,
         distinguo_simpliciter_secundumQuid M.predSubiectumAcc M.dimensioPanis
           RespectusEucharisticus.quoadDimensivamQuantitatem h.2.2.2.2.2.2.2.1 h.2.2.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.1,
         (hD id_III_q77_a2 1 1 h.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a2 2 2 h.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a2 3 3 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a2 4 4 h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Virtus", "Esse", "Ens", "PerSe"]
@english_summary "Whether the species remaining in this sacrament can change external objects. Proves via IP-404 (agere sequitur esse) that the conserved species retain active power to immute external bodies, refuting all three objections."
-/
theorem thm_III_q77_a3 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip404_agereSequiturEsseActu ∧
    M.esseAccidentaliterConservatum M.dimensioPanis ∧
    M.esseAccidentaliterConservatum M.dimensioVini ∧
    (∃ e : M.U, M.corpusExtrinsecum e ∧ M.agitInCorpusExtrinsecum M.dimensioPanis e) ∧
    (∃ e : M.U, M.corpusExtrinsecum e ∧ M.agitInCorpusExtrinsecum M.dimensioVini e) ∧
    M.sedContraHold id_III_q77_a3 1 ∧
    ¬ M.obiectioHold id_III_q77_a3 1 ∧
    ¬ M.obiectioHold id_III_q77_a3 2 ∧
    ¬ M.obiectioHold id_III_q77_a3 3 := by
  have hIP4 := hB.1.2.2.2.1
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP4, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         (hR id_III_q77_a3 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a3 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a3 3 3 h.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Motus", "Esse", "PerAccidens", "CorpusChristiVerum"]
@english_summary "Whether the sacramental species can be corrupted. Proves corruption (motus ex esse in non esse) terminates Christ's sacramental presence beneath the species (IP-405) while leaving Christ's true body incorruptible, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q77_a4 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip405_cessatioEtRestitutioMateriae ∧
    M.potestCorrumpi M.dimensioPanis ∧
    M.potestCorrumpi M.dimensioVini ∧
    ¬ M.potestCorrumpi M.corpusChristiVerum ∧
    M.desinitPraesentiaSubSpecie M.dimensioPanis ∧
    M.desinitPraesentiaSubSpecie M.dimensioVini ∧
    (¬ M.predCorruptio.simpliciter M.dimensioPanis ∧
     M.predCorruptio.secundumQuid RespectusEucharisticus.quoadCorruptibilitatemPerAccidens M.dimensioPanis) ∧
    M.sedContraHold id_III_q77_a4 1 ∧
    ¬ M.obiectioHold id_III_q77_a4 1 ∧
    ¬ M.obiectioHold id_III_q77_a4 2 ∧
    ¬ M.obiectioHold id_III_q77_a4 3 := by
  have hIP5 := hB.1.2.2.2.2
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP5, h.1, h.2.1, h.2.2.1, h.2.2.2.2.1 h.1, h.2.2.2.2.2.1 h.2.1,
         distinguo_simpliciter_secundumQuid M.predCorruptio M.dimensioPanis
           RespectusEucharisticus.quoadCorruptibilitatemPerAccidens h.2.2.2.2.2.2.1 h.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.1,
         (hD id_III_q77_a4 1 1 h.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a4 2 2 h.2.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a4 3 3 h.2.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Substantia", "DimensioQuantitativa", "Natura", "Virtus", "Possibile"]
@english_summary "Whether anything can be generated from the sacramental species. Proves generation upon corruption through divine restoration of underlying matter (IP-405), never from Christ's body, independently of PhysicalCosmology, refuting all three objections."
-/
theorem thm_III_q77_a5 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip405_cessatioEtRestitutioMateriae ∧
    (∃ g : M.U, M.potestAliquidGenerariEx M.dimensioPanis g ∧
                M.corruptioUniusGeneratioAlterius M.dimensioPanis g) ∧
    M.restitutioMateriaeDivinitus M.dimensioPanis ∧
    (∀ g : M.U, ¬ M.potestAliquidGenerariEx M.corpusChristiVerum g) ∧
    M.ordoModalis.possibile (∃ g : M.U, M.potestAliquidGenerariEx M.dimensioPanis g) ∧
    M.sedContraHold id_III_q77_a5 1 ∧
    ¬ M.obiectioHold id_III_q77_a5 1 ∧
    ¬ M.obiectioHold id_III_q77_a5 2 ∧
    ¬ M.obiectioHold id_III_q77_a5 3 := by
  have hIP5 := hB.1.2.2.2.2
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP5, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         (hR id_III_q77_a5 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a5 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a5 3 3 h.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Substantia", "Virtus", "Possibile", "PerAccidens"]
@english_summary "Whether the sacramental species can nourish. Proves nutrition via divine restoration of underlying matter (IP-405), never from Christ's true body, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q77_a6 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip405_cessatioEtRestitutioMateriae ∧
    M.potestNutrire M.dimensioPanis ∧
    M.potestNutrire M.dimensioVini ∧
    ¬ M.potestNutrire M.corpusChristiVerum ∧
    M.restitutioMateriaeDivinitus M.dimensioPanis ∧
    (¬ M.predNutritio.simpliciter M.dimensioPanis ∧
     M.predNutritio.secundumQuid RespectusEucharisticus.quoadNutrimentumPerRestitutionem M.dimensioPanis) ∧
    M.sedContraHold id_III_q77_a6 1 ∧
    ¬ M.obiectioHold id_III_q77_a6 1 ∧
    ¬ M.obiectioHold id_III_q77_a6 2 ∧
    ¬ M.obiectioHold id_III_q77_a6 3 := by
  have hIP5 := hB.1.2.2.2.2
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP5, h.1, h.2.1, h.2.2.1, h.2.2.2.1,
         distinguo_simpliciter_secundumQuid M.predNutritio M.dimensioPanis
           RespectusEucharisticus.quoadNutrimentumPerRestitutionem h.2.2.2.2.1 h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.1,
         (hD id_III_q77_a6 1 1 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a6 2 2 h.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a6 3 3 h.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DimensioQuantitativa", "Accidens", "CorpusChristiVerum", "PerAccidens", "SecundumSe"]
@english_summary "Whether the sacramental species are broken in this sacrament. Proves fraction occurs in dimensive quantity alone (IP-403) while Christ's true body remains unbroken and whole under every divided part, refuting all three objections."
-/
theorem thm_III_q77_a7 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip403_dimensioPrimumSubiectumProximatum ∧
    M.estSubiectumFractionis M.dimensioPanis ∧
    M.perAccidensDivisio M.dimensioPanis ∧
    ¬ M.corpusChristiFrangitur ∧
    (∀ p : M.U, M.parsSpeciesDivisa p → M.totusChristusSubParte p) ∧
    M.sedContraHold id_III_q77_a7 1 ∧
    ¬ M.obiectioHold id_III_q77_a7 1 ∧
    ¬ M.obiectioHold id_III_q77_a7 2 ∧
    ¬ M.obiectioHold id_III_q77_a7 3 := by
  have hIP3 := hB.1.2.2.1
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP3, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         (hR id_III_q77_a7 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a7 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a7 3 3 h.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "SanguisChristi", "Substantia", "Sacramentum", "Possibile"]
@english_summary "Whether any liquid can be mingled with the consecrated wine. Proves another liquid may be mingled: Christ's blood remains present if the wine species endures and ceases when excessive admixture destroys the species (IP-405), refuting all four objections."
-/
theorem thm_III_q77_a8 (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip405_cessatioEtRestitutioMateriae ∧
    (∃ l : M.U, M.liquorAdmixtus l) ∧
    (∀ l : M.U, M.liquorAdmixtus l →
      M.statusPostAdmixtionem l StatusAdmixtionis.manetSpeciesVini →
        M.praesentiaSanguinisPostAdmixt l) ∧
    (∀ l : M.U, M.liquorAdmixtus l →
      M.statusPostAdmixtionem l StatusAdmixtionis.corrumpiturSpeciesVini →
        ¬ M.praesentiaSanguinisPostAdmixt l) ∧
    M.sedContraHold id_III_q77_a8 1 ∧
    ¬ M.obiectioHold id_III_q77_a8 1 ∧
    ¬ M.obiectioHold id_III_q77_a8 2 ∧
    ¬ M.obiectioHold id_III_q77_a8 3 ∧
    ¬ M.obiectioHold id_III_q77_a8 4 := by
  have hIP5 := hB.1.2.2.2.2
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  exact ⟨hIP5, h.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         (hR id_III_q77_a8 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a8 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a8 3 3 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q77_a8 4 4 h.2.2.2.2.2.2.2.2.2).2⟩

/-! ### Landmark Many-to-Many *Disputatio* Resolution Theorems -/

/-- **Landmark Theorem 1 (`III.q75.a1–a4`)**: Real Presence and total `Transsubstantiatio`
without annihilation, uniting `a1`..`a4`, `IP-401`, and the resolution of all 13 objections
across `III.q75.a1–a4` (including `RES_2 -> OBJ_2` distinguished *secundum quid* in `a3`). -/
theorem landmark_disputatio_III_q75_a1_a4_transsubstantiatio
    (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    -- Doctrinal synthesis: Real Presence + non-remnant + no annihilation + total conversion
    M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.secundumVeritatem ∧
    M.praesentiaModi M.sanguisChristi ModusPraesentiae.secundumVeritatem ∧
    ¬ M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.tantumUtInFigura ∧
    ¬ M.substantiaRemanetPost M.substantiaPanis ∧
    ¬ M.substantiaRemanetPost M.substantiaVini ∧
    ¬ M.statusPanis.annihilatioPanis ∧
    ¬ M.statusVini.annihilatioPanis ∧
    ¬ M.resolutioInMateriamPraexist M.substantiaPanis ∧
    estTranssubstantiatioVera M.statusPanis ∧
    estTranssubstantiatioVera M.statusVini ∧
    M.ip.ip401_potentiaConversionisInstantaneae ∧
    -- Dialectical synthesis: all 13 objections resolved (a3.OBJ_2 via distinguo)
    (¬ M.obiectioHold id_III_q75_a1 1 ∧ ¬ M.obiectioHold id_III_q75_a1 2 ∧
     ¬ M.obiectioHold id_III_q75_a1 3 ∧ ¬ M.obiectioHold id_III_q75_a1 4) ∧
    (¬ M.obiectioHold id_III_q75_a2 1 ∧ ¬ M.obiectioHold id_III_q75_a2 2 ∧
     ¬ M.obiectioHold id_III_q75_a2 3) ∧
    (¬ M.obiectioHold id_III_q75_a3 1 ∧ ¬ M.obiectioHold id_III_q75_a3 2 ∧
     ¬ M.obiectioHold id_III_q75_a3 3) ∧
    (¬ M.obiectioHold id_III_q75_a4 1 ∧ ¬ M.obiectioHold id_III_q75_a4 2 ∧
     ¬ M.obiectioHold id_III_q75_a4 3) := by
  have h1 := thm_III_q75_a1 M hB
  have h2 := thm_III_q75_a2 M hB
  have h3 := thm_III_q75_a3 M hB
  have h4 := thm_III_q75_a4 M hB
  exact ⟨h1.1, h1.2.1, h1.2.2.2.1,
         h2.2.2.2.2.2.1, h2.2.2.2.2.2.2.1,
         h3.1, h3.2.1, h3.2.2.1,
         h4.1, h4.2.1, h4.2.2.1,
         ⟨h1.2.2.2.2.2.2.2.2.2.2.2.1,
          h1.2.2.2.2.2.2.2.2.2.2.2.2.1,
          h1.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
          h1.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩,
         ⟨h2.2.2.2.2.2.2.2.2.2.1,
          h2.2.2.2.2.2.2.2.2.2.2.1,
          h2.2.2.2.2.2.2.2.2.2.2.2⟩,
         ⟨h3.2.2.2.2.2.2.2.1,
          h3.2.2.2.2.2.2.2.2.1,
          h3.2.2.2.2.2.2.2.2.2⟩,
         ⟨h4.2.2.2.2.2.2.2.2.2.2.2.1,
          h4.2.2.2.2.2.2.2.2.2.2.2.2.1,
          h4.2.2.2.2.2.2.2.2.2.2.2.2.2⟩⟩

/-- **Landmark Theorem 2 (`III.q75.a5`, NON-BIJECTIVE)**: Accidents remain manifestly to sense
and the article's non-bijective *Disputatio* resolves `OBJ_1 -> RES_1`, `OBJ_2 -> RES_2`,
`OBJ_4 -> RES_3`, while `OBJ_3` is absorbed directly in the `Respondeo` with NO explicit reply. -/
theorem landmark_disputatio_III_q75_a5_OBJ3_absorpta
    (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.statusPanis.accidentiaPanisRemanent ∧
    M.statusVini.accidentiaPanisRemanent ∧
    M.deprehenditurSensu M.dimensioPanis ∧
    M.deprehenditurSensu M.dimensioVini ∧
    M.nexusResolvit ⟨id_III_q75_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q75_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q75_a5, 3, none,   ModusResolutionis.absorbedInRespondeo⟩ ∧
    M.nexusResolvit ⟨id_III_q75_a5, 4, some 3, ModusResolutionis.refutedPremise⟩ ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q75_a5, 3, some j, m⟩) ∧
    M.respondeoHold id_III_q75_a5 ∧
    M.responsioHold id_III_q75_a5 1 ∧
    M.responsioHold id_III_q75_a5 2 ∧
    M.responsioHold id_III_q75_a5 3 ∧
    ¬ M.obiectioHold id_III_q75_a5 1 ∧
    ¬ M.obiectioHold id_III_q75_a5 2 ∧
    ¬ M.obiectioHold id_III_q75_a5 3 ∧
    ¬ M.obiectioHold id_III_q75_a5 4 := by
  have hR := hB.2.1.1
  have h5 := thm_III_q75_a5 M hB
  rcases hB.2.2.2.2.2.2.1 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, e1, e2, e3, e4, _⟩
  exact ⟨h5.1, h5.2.1, h5.2.2.2.2.1, h5.2.2.2.2.2.1,
         e1, e2, e3, e4,
         h5.2.2.2.2.2.2.2.2.2.2.2.1,
         h5.2.2.2.2.2.2.2.2.1,
         (hR id_III_q75_a5 1 1 e1).1,
         (hR id_III_q75_a5 2 2 e2).1,
         (hR id_III_q75_a5 4 3 e4).1,
         h5.2.2.2.2.2.2.2.2.2.2.2.2.1,
         h5.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
         h5.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
         h5.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-- **Landmark Theorem 3 (`III.q77.a1–a2`)**: Eucharistic accidents are sustained *divinitus
sine subiecto* via `AptitudoAdSubiectum` (`IP-402`, `Kernel.species_retinet_aptitudinem`) and
ordered under `DimensioQuantitativa` as *subiectum proximum* (`IP-403`), resolving all 8 objections
across `III.q77.a1–a2` (including `a1.OBJ_2` and `a2.OBJ_1` distinguished *secundum quid*). -/
theorem landmark_disputatio_III_q77_a1_a2_accidentia_sine_subiecto
    (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip402_aptitudoNonInhaerentiaActualis ∧
    M.ip.ip403_dimensioPrimumSubiectumProximatum ∧
    (M.ontologia.aptitudoAdSubiectum M.dimensioPanis ∧ ¬ M.ontologia.inhaerentiaActualis M.dimensioPanis) ∧
    (M.ontologia.aptitudoAdSubiectum M.dimensioVini ∧ ¬ M.ontologia.inhaerentiaActualis M.dimensioVini) ∧
    M.sustentaturDivinitusSineSubiecto M.dimensioPanis ∧
    M.sustentaturDivinitusSineSubiecto M.dimensioVini ∧
    ¬ M.inhaeretInCorporeChristi M.dimensioPanis ∧
    ¬ M.inhaeretInAereCircumstante M.dimensioPanis ∧
    M.statusPanis.dimensioQuantitativaSust ∧
    M.statusVini.dimensioQuantitativaSust ∧
    (∀ a : M.U, M.accidensAliud a → M.speciesSacramentalis a →
      M.subiectumProximusAliorumAcc M.dimensioPanis a ∨
      M.subiectumProximusAliorumAcc M.dimensioVini a) ∧
    (¬ M.obiectioHold id_III_q77_a1 1 ∧ ¬ M.obiectioHold id_III_q77_a1 2 ∧
     ¬ M.obiectioHold id_III_q77_a1 3 ∧ ¬ M.obiectioHold id_III_q77_a1 4) ∧
    (¬ M.obiectioHold id_III_q77_a2 1 ∧ ¬ M.obiectioHold id_III_q77_a2 2 ∧
     ¬ M.obiectioHold id_III_q77_a2 3 ∧ ¬ M.obiectioHold id_III_q77_a2 4) := by
  have h1 := thm_III_q77_a1 M hB
  have h2 := thm_III_q77_a2 M hB
  exact ⟨h1.1, h2.1, h1.2.1, h1.2.2.1, h1.2.2.2.1, h1.2.2.2.2.1,
         h1.2.2.2.2.2.1, h1.2.2.2.2.2.2.1, h2.2.1, h2.2.2.1, h2.2.2.2.2.2.1,
         ⟨h1.2.2.2.2.2.2.2.2.2.2.1,
          h1.2.2.2.2.2.2.2.2.2.2.2.1,
          h1.2.2.2.2.2.2.2.2.2.2.2.2.1,
          h1.2.2.2.2.2.2.2.2.2.2.2.2.2⟩,
         ⟨h2.2.2.2.2.2.2.2.2.2.1,
          h2.2.2.2.2.2.2.2.2.2.2.1,
          h2.2.2.2.2.2.2.2.2.2.2.2.1,
          h2.2.2.2.2.2.2.2.2.2.2.2.2⟩⟩

/-- **Secondary Synthesis (`III.q77.a3–a8`)**: Operations, corruption, generation, nutrition,
fraction, and liquid admixture follow cohesively from `IP-403`, `IP-404`, and `IP-405` without
depending on medieval physical cosmology. -/
theorem disputatio_III_q77_a3_a8_operationes_et_terminus
    (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    M.ip.ip403_dimensioPrimumSubiectumProximatum ∧
    M.ip.ip404_agereSequiturEsseActu ∧
    M.ip.ip405_cessatioEtRestitutioMateriae ∧
    (∃ e : M.U, M.corpusExtrinsecum e ∧ M.agitInCorpusExtrinsecum M.dimensioPanis e) ∧
    M.desinitPraesentiaSubSpecie M.dimensioPanis ∧
    ¬ M.potestCorrumpi M.corpusChristiVerum ∧
    M.restitutioMateriaeDivinitus M.dimensioPanis ∧
    ¬ M.potestNutrire M.corpusChristiVerum ∧
    M.estSubiectumFractionis M.dimensioPanis ∧
    ¬ M.corpusChristiFrangitur ∧
    (∀ l : M.U, M.liquorAdmixtus l →
      M.statusPostAdmixtionem l StatusAdmixtionis.corrumpiturSpeciesVini →
        ¬ M.praesentiaSanguinisPostAdmixt l) := by
  have h3 := thm_III_q77_a3 M hB
  have h4 := thm_III_q77_a4 M hB
  have h5 := thm_III_q77_a5 M hB
  have h6 := thm_III_q77_a6 M hB
  have h7 := thm_III_q77_a7 M hB
  have h8 := thm_III_q77_a8 M hB
  exact ⟨h7.1, h3.1, h4.1, h3.2.2.2.1, h4.2.2.2.2.1, h4.2.2.2.1,
         h5.2.2.1, h6.2.2.2.1, h7.2.1, h7.2.2.2.1, h8.2.2.2.1⟩

/-- Full-cluster doctrinal synthesis combining all 16 article theorems via `RespondeoBody`. -/
theorem doctrina_III_Q75_Q77_completa (M : III_Q75_Q77State) (hB : RespondeoBody M) :
    estTranssubstantiatioVera M.statusPanis ∧
    estTranssubstantiatioVera M.statusVini ∧
    M.mutatioInstantanea ∧
    M.nexusResolvit ⟨id_III_q75_a5, 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (M.ontologia.aptitudoAdSubiectum M.dimensioPanis ∧ ¬ M.ontologia.inhaerentiaActualis M.dimensioPanis) ∧
    ¬ M.corpusChristiFrangitur ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q75_a4 M hB).1,
   (thm_III_q75_a4 M hB).2.1,
   (thm_III_q75_a7 M hB).1,
   (thm_III_q75_a5 M hB).2.2.2.2.2.2.2.2.2.2.1,
   (thm_III_q77_a1 M hB).2.1,
   (thm_III_q77_a7 M hB).2.2.2.1,
   hB.1⟩

/-- **Cosmology-Isolation Witness**: `defaultIP` holds completely without assuming any
`PhysicalCosmology` instance, whereas `IP-PHYS-401` discriminates between
`AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.ip401_potentiaConversionisInstantaneae ∧
     defaultIP.ip402_aptitudoNonInhaerentiaActualis ∧
     defaultIP.ip403_dimensioPrimumSubiectumProximatum ∧
     defaultIP.ip404_agereSequiturEsseActu ∧
     defaultIP.ip405_cessatioEtRestitutioMateriae) ∧
    ((@PhysicalCosmologyPremisesIII_Q75_Q77.ipPhys401_elementaCorruptioNutritioQuantitas
        AristotelianPtolemaicCosmology aristotelianPhysicalIP trivial trivial) ∧
     (∀ hElem hGen,
       ¬ @PhysicalCosmologyPremisesIII_Q75_Q77.ipPhys401_elementaCorruptioNutritioQuantitas
           ModernDetachedCosmology modernDetachedPhysicalIP hElem hGen)) :=
  ⟨defaultIP_independent_of_physical_cosmology, ipPhys401_cosmologia_discriminat⟩

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 16-article *Disputatio* census matching the packet (1 non-bijective: `III.q75.a5`). -/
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

/-- Kernel-checked census invariants: 16 articles, 1 non-bijective (`III.q75.a5`),
54 objections, 16 *sed contra*, 53 explicit replies. -/
theorem census_III_Q75_Q77_verificatus :
    censusCluster.length = 16 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 1 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 54 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 16 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 53 := by
  decide

end FormalSumma.Adjudicated.III_Q75_Q77
