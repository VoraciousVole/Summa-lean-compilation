import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q79_Q81_DeEucharistia

/-!
@cluster "III_Q79_Q81_DeEucharistia"
@part "III"
@articles 24
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q79.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Virtus", "Concomitantia", "PeccatumMortale", "PeccatumVeniale", "Conscientia", "SanguisChristi", "CorpusChristiVerum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CausaPrincipalis", "CausaInstrumentalis", "Conveniens", "SecundumSe", "PerSe", "PerAccidens", "Ius", "Consensus", "ActusHumanus", "Circumstantia", "Accidens", "Substantia", "Ratio", "Natura", "Esse"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 79-81 (24 articles): the effects of the Eucharist (q. 79: grace, glory, mortal sin, venial sin, punishment, preservation, benefit to others, hindrance by venial sin), the modes and conditions of reception (q. 80: sacramental vs. spiritual eating, angels and animals, sinners and sacrilege, gravity of unworthy reception, occult vs. notorious refusal, nocturnal pollution, Eucharistic fast, lack of reason, daily reception, abstention, reception under one species by concomitance), and Christ's own use of the sacrament (q. 81: self-communion, Judas, impassible mode, and the triduum mortis). Integrates ImplicitPremisesIII_Q79_Q81_DeEucharistia (IP-0791..IP-0811) with zero hidden axioms and zero dependence on PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q79_Q81_DeEucharistia

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to a `Videtur quod` objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects used across Scholastic `distinguo` operations
in ST III, qq. 79-81. -/
inductive RespectusEucharisticus where
  | quoadCausamInstrumentalem
  | quoadNutrimentumSpiritualiterVivorum
  | quoadRemissionemPerAccidens
  | quoadFervoremActualemDevotionis
  | quoadManducationemSacramentalemTantum
  | quoadManducationemPerfectamCumEffectu
  | quoadRemotionemPerPoenitentiamPraecedentem
  | quoadIrreverentiamInterSacramenta
  | quoadDeterminatioPositivaEcclesiae
  | quoadImpedimentumExIndevotioneVelMedicina
  | quoadSumptionemNonCibalem
  | quoadFervoremEtReverentiamQuotidianam
  | quoadExemplarEtDelectationemSpiritualem
  deriving DecidableEq, Repr

/-- Dual aspect of the Eucharist (`sacramentum` vs. `sacrificium`). -/
inductive AspectusEucharistiae where
  | utSacramentum
  | utSacrificium
  deriving DecidableEq, Repr

/-- Mode of eating Christ's body (`III.q80.a1`–`a3`). -/
inductive ModusManducandi where
  | sacramentaliter
  | spiritualiter
  deriving DecidableEq, Repr

/-- Forum distinction for ecclesiastical refusal of communion (`III.q80.a6`). -/
inductive ForumPeccatoris where
  | peccatorOccultus
  | peccatorNotorius
  deriving DecidableEq, Repr

/-- Mode of Christ's body in the Last Supper and *triduum mortis* (`III.q81.a3`–`a4`). -/
inductive ModusCorporisChristi where
  | perModumSubstantiae
  | perModumQuantitatis
  deriving DecidableEq, Repr

/-- Directed edge in an article's many-to-many *Disputatio* resolution graph. -/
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

/-- Canonical register tag shared across all 24 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 79-81` (24 articles). -/
abbrev id_III_q79_a1  : ArticulusId := ⟨"III.q79.a1"⟩
abbrev id_III_q79_a2  : ArticulusId := ⟨"III.q79.a2"⟩
abbrev id_III_q79_a3  : ArticulusId := ⟨"III.q79.a3"⟩
abbrev id_III_q79_a4  : ArticulusId := ⟨"III.q79.a4"⟩
abbrev id_III_q79_a5  : ArticulusId := ⟨"III.q79.a5"⟩
abbrev id_III_q79_a6  : ArticulusId := ⟨"III.q79.a6"⟩
abbrev id_III_q79_a7  : ArticulusId := ⟨"III.q79.a7"⟩
abbrev id_III_q79_a8  : ArticulusId := ⟨"III.q79.a8"⟩
abbrev id_III_q80_a1  : ArticulusId := ⟨"III.q80.a1"⟩
abbrev id_III_q80_a2  : ArticulusId := ⟨"III.q80.a2"⟩
abbrev id_III_q80_a3  : ArticulusId := ⟨"III.q80.a3"⟩
abbrev id_III_q80_a4  : ArticulusId := ⟨"III.q80.a4"⟩
abbrev id_III_q80_a5  : ArticulusId := ⟨"III.q80.a5"⟩
abbrev id_III_q80_a6  : ArticulusId := ⟨"III.q80.a6"⟩
abbrev id_III_q80_a7  : ArticulusId := ⟨"III.q80.a7"⟩
abbrev id_III_q80_a8  : ArticulusId := ⟨"III.q80.a8"⟩
abbrev id_III_q80_a9  : ArticulusId := ⟨"III.q80.a9"⟩
abbrev id_III_q80_a10 : ArticulusId := ⟨"III.q80.a10"⟩
abbrev id_III_q80_a11 : ArticulusId := ⟨"III.q80.a11"⟩
abbrev id_III_q80_a12 : ArticulusId := ⟨"III.q80.a12"⟩
abbrev id_III_q81_a1  : ArticulusId := ⟨"III.q81.a1"⟩
abbrev id_III_q81_a2  : ArticulusId := ⟨"III.q81.a2"⟩
abbrev id_III_q81_a3  : ArticulusId := ⟨"III.q81.a3"⟩
abbrev id_III_q81_a4  : ArticulusId := ⟨"III.q81.a4"⟩

/-! ### Canonical Carrier State (`III_Q79_Q81_DeEucharistiaState`) -/

/--
@provenance st_id="III.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Virtus", "Concomitantia", "PeccatumMortale", "PeccatumVeniale", "Conscientia", "SanguisChristi"]
@english_summary "Open canonical state record for ST III, qq. 79-81 (24 articles). All substantive doctrinal propositions, implicit bridge premises, and Disputatio soundness constraints reside in RespondeoBody so a separate Verifier can instantiate Ω₀ and negate individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q79_Q81_DeEucharistiaState where
  -- Explicit implicit-premise bundle (`IP-0791`..`IP-0811`)
  ip          : ImplicitPremisesIII_Q79_Q81_DeEucharistia
  -- Kernel metaphysical, modal, and sacramental anchors
  U           : Type
  ontologia   : OntologiaPrima U
  ordoModalis : OrdoModalis
  statusPanis : StatusConsecrationis U
  statusVini  : StatusConsecrationis U
  -- Designated subjects & sacramental entities
  eucharistia         : U
  corpusChristiVerum  : U
  sanguisChristi      : U
  speciesPanis        : U
  speciesVini         : U
  homoViator          : U
  angelus             : U
  animalIrrationale   : U
  peccator            : U
  iustus              : U
  -- Concept-locked Lexicon witnesses
  esseGratiae         : Esse U
  naturaHumana        : Natura U
  ratioSacramenti     : Ratio
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predCollatioGratiae      : QualifiedPred U RespectusEucharisticus
  predNutrimentumVivorum   : QualifiedPred U RespectusEucharisticus
  predImpedimentumVenialis : QualifiedPred U RespectusEucharisticus
  predManducatioSoliBoni   : QualifiedPred U RespectusEucharisticus
  predManducatioSacr       : QualifiedPred U RespectusEucharisticus
  predPeccatorPoena        : QualifiedPred U RespectusEucharisticus
  predGravitasSacrilegii   : QualifiedPred U RespectusEucharisticus
  predIeiunium             : QualifiedPred U RespectusEucharisticus
  predSumptioQuotidiana    : QualifiedPred U RespectusEucharisticus
  predChristusSumens       : QualifiedPred U RespectusEucharisticus
  -- Q79: Effects of the Eucharist (aa. 1-8)
  confertGratiam                       : U → Prop
  passioChristiOperaturUt              : ModusCausalitatisSacramentalis → Prop
  perModumNutrimentiSpiritualis        : Prop
  adeptioGloriaEstEffectus             : U → Prop
  ordinatInStatum                      : StatusViae → Prop
  introducitStatimInGloriam            : Prop
  remittitPeccatumMortalePerSe         : Prop
  remittitPeccatumMortalePerAccidens   : Prop
  conscientiaPeccatiMortalisImpedit    : Prop
  remittitPeccatumVeniale              : Prop
  resSacramentiEstCaritas              : Prop
  fervorCaritatisExstinguitVeniale     : Prop
  remittitSemperTotamPoenam            : Prop
  sufficiensExSeAdTotamPoenam          : Prop
  remissioPoenaeSecundumDevotionem     : Prop
  praeservatAPeccatisFuturis           : Prop
  repellitDaemones                     : Prop
  tollitLiberumArbitriumDefectibile    : Prop
  habetAspectum                        : AspectusEucharistiae → Prop
  prodestAliisQuamSumentibus           : AspectusEucharistiae → Prop
  impeditEffectumSimpliciter           : Prop
  impeditFervoremActualemSecundumQuid  : Prop
  -- Q80: Reception & Use of the Eucharist (aa. 1-12)
  manducatChristum                     : U → ModusManducandi → Prop
  distinguiturManducatioDuplex         : Prop
  soliHominiConvenitManducareSpirit    : Prop
  peccatorManducansSacramentaliter     : Prop
  corpusChristiReceditAPeccatore       : Prop
  peccatorManducansPeccatGraviter      : Prop
  conscientiaPeccatiMortalisSacrilegium : Prop
  estGravissimumOmniumSimpliciter      : Prop
  graviorInficitIrreverentiaInterSacr  : Prop
  denegandumPeccatoriInForo            : ForumPeccatoris → Prop
  pollutioNocturnaImpeditExSe          : Prop
  pollutioImpeditExConsensusVelPerturb : Prop
  ieiuniumRequisitumExStatutoEcclesiae : Prop
  ieiuniumEstDeNecessitateDivina       : Prop
  dispensatioInNecessitateMortis       : Prop
  exhibendumNumquamHabentibusRationem  : Prop
  exhibendumHabentibusPriusDevotionem  : Prop
  licitumEstQuotidieSumere             : Prop
  licitumOmninoAbstinere               : Prop
  abstinereAdTempusExHumilitateLicitum : Prop
  sacerdosDebetSubUtraqueSpecieSumere  : Prop
  licitumPopuloSumereCorpusSineSang    : Prop
  praesentiaTotiusChristiPerConcomit   : Prop
  -- Q81: Christ's Use of the Eucharist (aa. 1-4)
  christusSumpsitCorpusEtSanguinemSuum : Prop
  christusSumpsitPropterAugmentumGrat  : Prop
  christusSumpsitUtExemplarEtDelectat  : Prop
  christusDeditCorpusSuumIudae         : Prop
  exemplumNonDenegandiOccultis         : Prop
  corpusChristiEratPassibileSecundumSe : Prop
  corpusDatumModo                      : ModusCorporisChristi → Prop
  datumImpassibiliter                  : Prop
  subSpecieInTriduoInStatuMortis       : Prop
  divinitasRemansissetUnitaInTriduo    : Prop
  animaChristiPerConcomitInTriduo      : Prop
  sanguisSubPanePerConcomitInTriduo    : Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking `nexusResolvit` edges to resolved objections. -/
def DisputatioSound (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic implicit premises
`IP-0791..IP-0811`. -/
def ImplicitPremisesActive (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.ip.ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale ∧
  M.ip.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
  M.ip.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
  M.ip.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
  M.ip.ip_0811_christus_sumens_modus_substantiae_et_triduum

/-- `III.q79.a1`: Grace is bestowed through the Eucharist as instrumental cause of Christ's
Passion and by mode of spiritual nourishment. -/
def Body_III_q79_a1 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.confertGratiam M.eucharistia ∧
  M.passioChristiOperaturUt ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  M.perModumNutrimentiSpiritualis ∧
  M.ordoModalis.conveniens (M.confertGratiam M.eucharistia) ∧
  ¬ M.predCollatioGratiae.simpliciter M.eucharistia ∧
  M.predCollatioGratiae.secundumQuid RespectusEucharisticus.quoadCausamInstrumentalem M.eucharistia ∧
  ¬ M.predNutrimentumVivorum.simpliciter M.eucharistia ∧
  M.predNutrimentumVivorum.secundumQuid RespectusEucharisticus.quoadNutrimentumSpiritualiterVivorum M.eucharistia ∧
  M.respondeoHold id_III_q79_a1 ∧
  M.sedContraHold id_III_q79_a1 1 ∧
  M.nexusResolvit ⟨id_III_q79_a1, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q79.a2`: Attaining glory is an effect of the Eucharist as pledge and viaticum in via. -/
def Body_III_q79_a2 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.adeptioGloriaEstEffectus M.eucharistia ∧
  M.ordinatInStatum StatusViae.comprehensorBeatus ∧
  ¬ M.introducitStatimInGloriam ∧
  M.ordoModalis.conveniens (M.adeptioGloriaEstEffectus M.eucharistia) ∧
  M.respondeoHold id_III_q79_a2 ∧
  M.sedContraHold id_III_q79_a2 1 ∧
  M.nexusResolvit ⟨id_III_q79_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q79.a3`: Forgiveness of mortal sin is not the per se effect for one conscious of
mortal sin, though it may occur per accidens when approached in good faith. -/
def Body_III_q79_a3 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.remittitPeccatumMortalePerSe ∧
  M.remittitPeccatumMortalePerAccidens ∧
  M.conscientiaPeccatiMortalisImpedit ∧
  M.respondeoHold id_III_q79_a3 ∧
  M.sedContraHold id_III_q79_a3 1 ∧
  M.nexusResolvit ⟨id_III_q79_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q79.a4`: Venial sins are forgiven through this sacrament by the actual fervor of charity. -/
def Body_III_q79_a4 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.remittitPeccatumVeniale ∧
  M.resSacramentiEstCaritas ∧
  M.fervorCaritatisExstinguitVeniale ∧
  M.respondeoHold id_III_q79_a4 ∧
  M.sedContraHold id_III_q79_a4 1 ∧
  M.nexusResolvit ⟨id_III_q79_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q79.a5`: The entire punishment due to sin is not always remitted, being applied according
to the measure of devotion. -/
def Body_III_q79_a5 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.remittitSemperTotamPoenam ∧
  M.sufficiensExSeAdTotamPoenam ∧
  M.remissioPoenaeSecundumDevotionem ∧
  M.respondeoHold id_III_q79_a5 ∧
  M.sedContraHold id_III_q79_a5 1 ∧
  M.nexusResolvit ⟨id_III_q79_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q79.a6`: Man is preserved from future sins by strengthening charity and repelling demons. -/
def Body_III_q79_a6 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.praeservatAPeccatisFuturis ∧
  M.repellitDaemones ∧
  ¬ M.tollitLiberumArbitriumDefectibile ∧
  M.respondeoHold id_III_q79_a6 ∧
  M.sedContraHold id_III_q79_a6 1 ∧
  M.nexusResolvit ⟨id_III_q79_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q79.a7`: The Eucharist benefits others besides the recipients as a sacrifice, not as a sacrament. -/
def Body_III_q79_a7 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.habetAspectum AspectusEucharistiae.utSacramentum ∧
  M.habetAspectum AspectusEucharistiae.utSacrificium ∧
  ¬ M.prodestAliisQuamSumentibus AspectusEucharistiae.utSacramentum ∧
  M.prodestAliisQuamSumentibus AspectusEucharistiae.utSacrificium ∧
  M.respondeoHold id_III_q79_a7 ∧
  M.sedContraHold id_III_q79_a7 1 ∧
  M.nexusResolvit ⟨id_III_q79_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q79.a8`: Habitual venial sin does not hinder the effect simpliciter, though actual venial
distraction hinders actual fervor secundum quid. -/
def Body_III_q79_a8 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.impeditEffectumSimpliciter ∧
  M.impeditFervoremActualemSecundumQuid ∧
  ¬ M.predImpedimentumVenialis.simpliciter M.eucharistia ∧
  M.predImpedimentumVenialis.secundumQuid RespectusEucharisticus.quoadFervoremActualemDevotionis M.eucharistia ∧
  M.respondeoHold id_III_q79_a8 ∧
  M.sedContraHold id_III_q79_a8 1 ∧
  M.nexusResolvit ⟨id_III_q79_a8, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q79_a8, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a1`: Two modes of eating Christ's body are distinguished: sacramental and spiritual. -/
def Body_III_q80_a1 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.distinguiturManducatioDuplex ∧
  M.manducatChristum M.homoViator ModusManducandi.sacramentaliter ∧
  M.manducatChristum M.homoViator ModusManducandi.spiritualiter ∧
  ¬ M.predManducatioSacr.simpliciter M.peccator ∧
  M.predManducatioSacr.secundumQuid RespectusEucharisticus.quoadManducationemSacramentalemTantum M.peccator ∧
  M.respondeoHold id_III_q80_a1 ∧
  M.sedContraHold id_III_q80_a1 1 ∧
  M.nexusResolvit ⟨id_III_q80_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a1, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q80.a2`: Spiritual eating does not belong to man alone (angels also eat spiritually,
whereas brute animals eat neither spiritually nor sacramentally). -/
def Body_III_q80_a2 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.soliHominiConvenitManducareSpirit ∧
  M.manducatChristum M.angelus ModusManducandi.spiritualiter ∧
  ¬ M.manducatChristum M.angelus ModusManducandi.sacramentaliter ∧
  ¬ M.manducatChristum M.animalIrrationale ModusManducandi.sacramentaliter ∧
  ¬ M.manducatChristum M.animalIrrationale ModusManducandi.spiritualiter ∧
  M.respondeoHold id_III_q80_a2 ∧
  M.sedContraHold id_III_q80_a2 1 ∧
  M.nexusResolvit ⟨id_III_q80_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a3`: Sinners also eat Christ's body sacramentally, though without the spiritual fruit. -/
def Body_III_q80_a3 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.peccatorManducansSacramentaliter ∧
  M.manducatChristum M.peccator ModusManducandi.sacramentaliter ∧
  ¬ M.manducatChristum M.peccator ModusManducandi.spiritualiter ∧
  ¬ M.corpusChristiReceditAPeccatore ∧
  ¬ M.predManducatioSoliBoni.simpliciter M.iustus ∧
  M.predManducatioSoliBoni.secundumQuid RespectusEucharisticus.quoadManducationemPerfectamCumEffectu M.iustus ∧
  M.respondeoHold id_III_q80_a3 ∧
  M.sedContraHold id_III_q80_a3 1 ∧
  M.nexusResolvit ⟨id_III_q80_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a3, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q80.a4`: The sinner conscious of mortal sin commits sacrilege in receiving sacramentally. -/
def Body_III_q80_a4 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.peccatorManducansPeccatGraviter ∧
  M.conscientiaPeccatiMortalisSacrilegium ∧
  ¬ M.predPeccatorPoena.simpliciter M.peccator ∧
  M.predPeccatorPoena.secundumQuid RespectusEucharisticus.quoadRemotionemPerPoenitentiamPraecedentem M.peccator ∧
  M.respondeoHold id_III_q80_a4 ∧
  M.sedContraHold id_III_q80_a4 1 ∧
  M.nexusResolvit ⟨id_III_q80_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a4, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a4, 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a4, 5, some 5, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q80.a5`: Unworthy reception is not the gravest of all sins simpliciter, though most grave
among sins of irreverence against the sacraments secundum quid. -/
def Body_III_q80_a5 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.estGravissimumOmniumSimpliciter ∧
  M.graviorInficitIrreverentiaInterSacr ∧
  ¬ M.predGravitasSacrilegii.simpliciter M.peccator ∧
  M.predGravitasSacrilegii.secundumQuid RespectusEucharisticus.quoadIrreverentiamInterSacramenta M.peccator ∧
  M.respondeoHold id_III_q80_a5 ∧
  M.sedContraHold id_III_q80_a5 1 ∧
  M.nexusResolvit ⟨id_III_q80_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a5, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a6`: The priest must deny communion to notorious sinners in the public forum,
not publicly to occult sinners. -/
def Body_III_q80_a6 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.denegandumPeccatoriInForo ForumPeccatoris.peccatorNotorius ∧
  ¬ M.denegandumPeccatoriInForo ForumPeccatoris.peccatorOccultus ∧
  M.respondeoHold id_III_q80_a6 ∧
  M.sedContraHold id_III_q80_a6 1 ∧
  M.nexusResolvit ⟨id_III_q80_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a7`: Nocturnal seminal loss does not impede ex se as bodily uncleanness, but only
insofar as prior deliberate consent (`actusHumanus`) or present mental perturbation intervenes. -/
def Body_III_q80_a7 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.pollutioNocturnaImpeditExSe ∧
  M.pollutioImpeditExConsensusVelPerturb ∧
  M.respondeoHold id_III_q80_a7 ∧
  M.sedContraHold id_III_q80_a7 1 ∧
  M.nexusResolvit ⟨id_III_q80_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a7, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a7, 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a7, 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a8`: Fasting before communion is required by positive ecclesiastical determination,
not divine necessity for validity, admitting dispensation and non-cibal exceptions. -/
def Body_III_q80_a8 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.ieiuniumRequisitumExStatutoEcclesiae ∧
  ¬ M.ieiuniumEstDeNecessitateDivina ∧
  M.dispensatioInNecessitateMortis ∧
  ¬ M.predIeiunium.simpliciter M.homoViator ∧
  M.predIeiunium.secundumQuid RespectusEucharisticus.quoadDeterminatioPositivaEcclesiae M.homoViator ∧
  M.predIeiunium.secundumQuid RespectusEucharisticus.quoadImpedimentumExIndevotioneVelMedicina M.homoViator ∧
  M.predIeiunium.secundumQuid RespectusEucharisticus.quoadSumptionemNonCibalem M.homoViator ∧
  M.respondeoHold id_III_q80_a8 ∧
  M.sedContraHold id_III_q80_a8 1 ∧
  M.nexusResolvit ⟨id_III_q80_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a8, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a8, 4, some 4, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a8, 5, some 5, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a8, 6, some 6, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q80.a9`: Those who never had the use of reason should not receive the Eucharist, unlike
those who previously had devotion and rational faith. -/
def Body_III_q80_a9 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.exhibendumNumquamHabentibusRationem ∧
  M.exhibendumHabentibusPriusDevotionem ∧
  M.respondeoHold id_III_q80_a9 ∧
  M.sedContraHold id_III_q80_a9 1 ∧
  M.nexusResolvit ⟨id_III_q80_a9, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a9, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a9, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a10`: Daily reception is lawful when accompanied by devotion and reverence. -/
def Body_III_q80_a10 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.licitumEstQuotidieSumere ∧
  ¬ M.predSumptioQuotidiana.simpliciter M.homoViator ∧
  M.predSumptioQuotidiana.secundumQuid RespectusEucharisticus.quoadFervoremEtReverentiamQuotidianam M.homoViator ∧
  M.respondeoHold id_III_q80_a10 ∧
  M.sedContraHold id_III_q80_a10 1 ∧
  M.nexusResolvit ⟨id_III_q80_a10, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a10, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a10, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a10, 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a10, 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a11`: It is not lawful to abstain altogether from communion, though temporary
abstention out of humility may be lawful. -/
def Body_III_q80_a11 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.licitumOmninoAbstinere ∧
  M.abstinereAdTempusExHumilitateLicitum ∧
  M.respondeoHold id_III_q80_a11 ∧
  M.sedContraHold id_III_q80_a11 1 ∧
  M.nexusResolvit ⟨id_III_q80_a11, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a11, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a11, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q80.a12`: While the celebrating priest must receive both species for integral sacrifice,
lay recipients lawfully receive the body alone since whole Christ is present by concomitance. -/
def Body_III_q80_a12 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.sacerdosDebetSubUtraqueSpecieSumere ∧
  M.licitumPopuloSumereCorpusSineSang ∧
  M.praesentiaTotiusChristiPerConcomit ∧
  estTranssubstantiatioVera M.statusPanis ∧
  estTranssubstantiatioVera M.statusVini ∧
  M.respondeoHold id_III_q80_a12 ∧
  M.sedContraHold id_III_q80_a12 1 ∧
  M.nexusResolvit ⟨id_III_q80_a12, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a12, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q80_a12, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q81.a1`: Christ truly received His own body and blood as exemplar and spiritual delight,
not for an increase of grace. -/
def Body_III_q81_a1 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.christusSumpsitCorpusEtSanguinemSuum ∧
  ¬ M.christusSumpsitPropterAugmentumGrat ∧
  M.christusSumpsitUtExemplarEtDelectat ∧
  ¬ M.predChristusSumens.simpliciter M.corpusChristiVerum ∧
  M.predChristusSumens.secundumQuid RespectusEucharisticus.quoadExemplarEtDelectationemSpiritualem M.corpusChristiVerum ∧
  M.respondeoHold id_III_q81_a1 ∧
  M.sedContraHold id_III_q81_a1 1 ∧
  M.nexusResolvit ⟨id_III_q81_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a1, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q81.a2`: Christ gave His body to Judas because his sin was occult and unmanifested. -/
def Body_III_q81_a2 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.christusDeditCorpusSuumIudae ∧
  M.exemplumNonDenegandiOccultis ∧
  M.respondeoHold id_III_q81_a2 ∧
  M.sedContraHold id_III_q81_a2 1 ∧
  M.nexusResolvit ⟨id_III_q81_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q81.a3`: Christ gave His passible body impassibly (*per modum substantiae*, not
*per modum quantitatis*). -/
def Body_III_q81_a3 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.corpusChristiEratPassibileSecundumSe ∧
  M.datumImpassibiliter ∧
  M.corpusDatumModo ModusCorporisChristi.perModumSubstantiae ∧
  ¬ M.corpusDatumModo ModusCorporisChristi.perModumQuantitatis ∧
  M.ontologia.gradus M.speciesPanis = GradusEntis.speciesSacramentalisSineSubiecto ∧
  M.respondeoHold id_III_q81_a3 ∧
  M.sedContraHold id_III_q81_a3 1 ∧
  M.nexusResolvit ⟨id_III_q81_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q81.a4`: During the *triduum mortis*, Christ's dead body would have stood under the host
hypostatically united to the Word, without soul or blood by concomitance. -/
def Body_III_q81_a4 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.subSpecieInTriduoInStatuMortis ∧
  M.divinitasRemansissetUnitaInTriduo ∧
  ¬ M.animaChristiPerConcomitInTriduo ∧
  ¬ M.sanguisSubPanePerConcomitInTriduo ∧
  M.respondeoHold id_III_q81_a4 ∧
  M.sedContraHold id_III_q81_a4 1 ∧
  M.nexusResolvit ⟨id_III_q81_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q81_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Conjunction of Question 79 article bodies (`III.q79.a1`–`a8`). -/
def Body_III_Q79 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  Body_III_q79_a1 M ∧ Body_III_q79_a2 M ∧ Body_III_q79_a3 M ∧ Body_III_q79_a4 M ∧
  Body_III_q79_a5 M ∧ Body_III_q79_a6 M ∧ Body_III_q79_a7 M ∧ Body_III_q79_a8 M

/-- Conjunction of Question 80 article bodies (`III.q80.a1`–`a12`). -/
def Body_III_Q80 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  Body_III_q80_a1 M ∧ Body_III_q80_a2 M ∧ Body_III_q80_a3 M ∧ Body_III_q80_a4 M ∧
  Body_III_q80_a5 M ∧ Body_III_q80_a6 M ∧ Body_III_q80_a7 M ∧ Body_III_q80_a8 M ∧
  Body_III_q80_a9 M ∧ Body_III_q80_a10 M ∧ Body_III_q80_a11 M ∧ Body_III_q80_a12 M

/-- Conjunction of Question 81 article bodies (`III.q81.a1`–`a4`). -/
def Body_III_Q81 (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  Body_III_q81_a1 M ∧ Body_III_q81_a2 M ∧ Body_III_q81_a3 M ∧ Body_III_q81_a4 M

/-- Full restrictive doctrinal body for cluster `III_Q79_Q81_DeEucharistia` across all 24 articles,
combining `ImplicitPremisesActive`, `DisputatioSound`, and `Body_III_Q79`..`Body_III_Q81`. -/
def RespondeoBody (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_Q79 M ∧
  Body_III_Q80 M ∧
  Body_III_Q81 M

/-! ### Twenty-Four Proved Article Theorems (`ST III, qq. 79-81`) -/

/--
@provenance st_id="III.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "CausaPrincipalis", "CausaInstrumentalis", "Conveniens"]
@english_summary "Whether grace is bestowed through this sacrament. Proves the Eucharist confers grace instrumentally from Christ's Passion by mode of spiritual nourishment (IP-0791), distinguishing OBJ_1 and OBJ_2 secundum quid and refuting OBJ_3."
-/
theorem thm_III_q79_a1 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale ∧
    ModusCausalitatisSacramentalis.causaPrincipalis ≠ ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    M.confertGratiam M.eucharistia ∧
    M.passioChristiOperaturUt ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    M.perModumNutrimentiSpiritualis ∧
    M.ordoModalis.possibile (M.confertGratiam M.eucharistia) ∧
    (¬ M.predCollatioGratiae.simpliciter M.eucharistia ∧
     M.predCollatioGratiae.secundumQuid RespectusEucharisticus.quoadCausamInstrumentalem M.eucharistia) ∧
    (¬ M.predNutrimentumVivorum.simpliciter M.eucharistia ∧
     M.predNutrimentumVivorum.secundumQuid RespectusEucharisticus.quoadNutrimentumSpiritualiterVivorum M.eucharistia) ∧
    M.sedContraHold id_III_q79_a1 1 ∧
    ¬ M.obiectioHold id_III_q79_a1 1 ∧
    ¬ M.obiectioHold id_III_q79_a1 2 ∧
    ¬ M.obiectioHold id_III_q79_a1 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ79 with ⟨hA1, _⟩
  rcases hA1 with ⟨hc1, hc2, hc3, hc4, hc5, hc6, hc7, hc8, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0791_causalitas_et_gloria hIP1
  exact ⟨hIP1, hBr.1, hc1, hc2, hc3, hBr.2.2 M.ordoModalis _ hc4,
         distinguo_simpliciter_secundumQuid M.predCollatioGratiae M.eucharistia
           RespectusEucharisticus.quoadCausamInstrumentalem hc5 hc6,
         distinguo_simpliciter_secundumQuid M.predNutrimentumVivorum M.eucharistia
           RespectusEucharisticus.quoadNutrimentumSpiritualiterVivorum hc7 hc8,
         hSC,
         (hD id_III_q79_a1 1 1 e1).2,
         (hD id_III_q79_a1 2 2 e2).2,
         (hR id_III_q79_a1 3 3 e3).2⟩

/--
@provenance st_id="III.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Conveniens", "Virtus"]
@english_summary "Whether the attaining of glory is an effect of this sacrament. Proves the Eucharist orders the wayfarer in via toward beatitude (comprehensorBeatus) as pledge without immediately introducing into glory (IP-0791), refuting all three objections."
-/
theorem thm_III_q79_a2 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.adeptioGloriaEstEffectus M.eucharistia ∧
    M.ordinatInStatum StatusViae.comprehensorBeatus ∧
    ¬ M.introducitStatimInGloriam ∧
    M.ordoModalis.possibile (M.adeptioGloriaEstEffectus M.eucharistia) ∧
    M.sedContraHold id_III_q79_a2 1 ∧
    ¬ M.obiectioHold id_III_q79_a2 1 ∧
    ¬ M.obiectioHold id_III_q79_a2 2 ∧
    ¬ M.obiectioHold id_III_q79_a2 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ79 with ⟨_, hA2, _⟩
  rcases hA2 with ⟨hc1, hc2, hc3, hc4, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0791_causalitas_et_gloria hIP1
  exact ⟨hIP1, hBr.2.1, hc1, hc2, hc3, M.ordoModalis.conv_impl_poss _ hc4, hSC,
         (hR id_III_q79_a2 1 1 e1).2,
         (hR id_III_q79_a2 2 2 e2).2,
         (hR id_III_q79_a2 3 3 e3).2⟩

/--
@provenance st_id="III.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Conscientia", "PerSe", "PerAccidens", "Gratia"]
@english_summary "Whether the forgiveness of mortal sin is an effect of this sacrament. Proves that as spiritual food it does not remit mortal sin per se for those conscious of mortal sin, yet remits it per accidens when approached devoutly in good faith (IP-0792), refuting all three objections."
-/
theorem thm_III_q79_a3 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ¬ M.remittitPeccatumMortalePerSe ∧
    M.remittitPeccatumMortalePerAccidens ∧
    M.conscientiaPeccatiMortalisImpedit ∧
    M.sedContraHold id_III_q79_a3 1 ∧
    ¬ M.obiectioHold id_III_q79_a3 1 ∧
    ¬ M.obiectioHold id_III_q79_a3 2 ∧
    ¬ M.obiectioHold id_III_q79_a3 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ79 with ⟨_, _, hA3, _⟩
  rcases hA3 with ⟨hc1, hc2, hc3, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0792_simpliciter_et_per_se hIP2
  exact ⟨hIP2, hBr.2, hc1, hc2, hc3, hSC,
         (hR id_III_q79_a3 1 1 e1).2,
         (hR id_III_q79_a3 2 2 e2).2,
         (hR id_III_q79_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q79.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumVeniale", "Gratia", "Sacramentum", "Virtus"]
@english_summary "Whether venial sins are forgiven through this sacrament. Proves venial sins are remitted through the fervor of charity aroused by this sacrament (IP-0792), refuting all three objections."
-/
theorem thm_III_q79_a4 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
    M.remittitPeccatumVeniale ∧
    M.resSacramentiEstCaritas ∧
    M.fervorCaritatisExstinguitVeniale ∧
    M.sedContraHold id_III_q79_a4 1 ∧
    ¬ M.obiectioHold id_III_q79_a4 1 ∧
    ¬ M.obiectioHold id_III_q79_a4 2 ∧
    ¬ M.obiectioHold id_III_q79_a4 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ79 with ⟨_, _, _, hA4, _⟩
  rcases hA4 with ⟨hc1, hc2, hc3, _, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hc1, hc2, hc3, hSC,
         (hR id_III_q79_a4 1 1 e1).2,
         (hR id_III_q79_a4 2 2 e2).2,
         (hR id_III_q79_a4 3 3 e3).2⟩

/--
@provenance st_id="III.q79.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "SecundumSe", "PerSe"]
@english_summary "Whether the entire punishment due to sin is forgiven through this sacrament. Proves that while sufficient ex se, total punishment is not always remitted, being applied according to the recipient's devotion (IP-0792), refuting all three objections."
-/
theorem thm_III_q79_a5 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
    ¬ M.remittitSemperTotamPoenam ∧
    M.sufficiensExSeAdTotamPoenam ∧
    M.remissioPoenaeSecundumDevotionem ∧
    M.sedContraHold id_III_q79_a5 1 ∧
    ¬ M.obiectioHold id_III_q79_a5 1 ∧
    ¬ M.obiectioHold id_III_q79_a5 2 ∧
    ¬ M.obiectioHold id_III_q79_a5 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ79 with ⟨_, _, _, _, hA5, _⟩
  rcases hA5 with ⟨hc1, hc2, hc3, _, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hc1, hc2, hc3, hSC,
         (hR id_III_q79_a5 1 1 e1).2,
         (hR id_III_q79_a5 2 2 e2).2,
         (hR id_III_q79_a5 3 3 e3).2⟩

/--
@provenance st_id="III.q79.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "Virtus", "Sacramentum", "PeccatumMortale"]
@english_summary "Whether man is preserved by this sacrament from future sins. Proves preservation through strengthened charity and repelling of demons without removing free will's defectibility in via (IP-0792), refuting all three objections."
-/
theorem thm_III_q79_a6 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
    M.praeservatAPeccatisFuturis ∧
    M.repellitDaemones ∧
    ¬ M.tollitLiberumArbitriumDefectibile ∧
    M.sedContraHold id_III_q79_a6 1 ∧
    ¬ M.obiectioHold id_III_q79_a6 1 ∧
    ¬ M.obiectioHold id_III_q79_a6 2 ∧
    ¬ M.obiectioHold id_III_q79_a6 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ79 with ⟨_, _, _, _, _, hA6, _⟩
  rcases hA6 with ⟨hc1, hc2, hc3, _, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hc1, hc2, hc3, hSC,
         (hR id_III_q79_a6 1 1 e1).2,
         (hR id_III_q79_a6 2 2 e2).2,
         (hR id_III_q79_a6 3 3 e3).2⟩

/--
@provenance st_id="III.q79.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PerSe", "Virtus", "Gratia"]
@english_summary "Whether this sacrament benefits others besides the recipients. Proves that as a sacrifice it benefits others besides the recipients, whereas as a sacrament it benefits only the recipient (IP-0792), refuting all three objections."
-/
theorem thm_III_q79_a7 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
    M.habetAspectum AspectusEucharistiae.utSacramentum ∧
    M.habetAspectum AspectusEucharistiae.utSacrificium ∧
    ¬ M.prodestAliisQuamSumentibus AspectusEucharistiae.utSacramentum ∧
    M.prodestAliisQuamSumentibus AspectusEucharistiae.utSacrificium ∧
    M.sedContraHold id_III_q79_a7 1 ∧
    ¬ M.obiectioHold id_III_q79_a7 1 ∧
    ¬ M.obiectioHold id_III_q79_a7 2 ∧
    ¬ M.obiectioHold id_III_q79_a7 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ79 with ⟨_, _, _, _, _, _, hA7, _⟩
  rcases hA7 with ⟨hc1, hc2, hc3, hc4, _, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hc1, hc2, hc3, hc4, hSC,
         (hR id_III_q79_a7 1 1 e1).2,
         (hR id_III_q79_a7 2 2 e2).2,
         (hR id_III_q79_a7 3 3 e3).2⟩

/--
@provenance st_id="III.q79.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumVeniale", "SecundumSe", "Sacramentum", "Gratia"]
@english_summary "Whether the effect of this sacrament is hindered by venial sin. Proves habitual venial sin does not hinder the effect simpliciter while actual distraction hinders actual fervor secundum quid (IP-0792), distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q79_a8 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
    ¬ M.impeditEffectumSimpliciter ∧
    M.impeditFervoremActualemSecundumQuid ∧
    (¬ M.predImpedimentumVenialis.simpliciter M.eucharistia ∧
     M.predImpedimentumVenialis.secundumQuid RespectusEucharisticus.quoadFervoremActualemDevotionis M.eucharistia) ∧
    M.sedContraHold id_III_q79_a8 1 ∧
    ¬ M.obiectioHold id_III_q79_a8 1 ∧
    ¬ M.obiectioHold id_III_q79_a8 2 ∧
    ¬ M.obiectioHold id_III_q79_a8 3 := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ79 with ⟨_, _, _, _, _, _, _, hA8⟩
  rcases hA8 with ⟨hc1, hc2, hc3, hc4, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0792_simpliciter_et_per_se hIP2
  exact ⟨hIP2, hc1, hc2,
         hBr.1 M.predImpedimentumVenialis M.eucharistia
           RespectusEucharisticus.quoadFervoremActualemDevotionis hc3 hc4,
         hSC,
         (hD id_III_q79_a8 1 1 e1).2,
         (hR id_III_q79_a8 2 2 e2).2,
         (hR id_III_q79_a8 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SacramentumTantum", "ResTantum", "CorpusChristiVerum", "Ratio"]
@english_summary "Whether there are two ways of eating Christ's body. Proves the distinction between sacramental and spiritual eating via DistinctioReEtRatione (IP-0801), refuting OBJ_1 and OBJ_2 and distinguishing OBJ_3 secundum quid."
-/
theorem thm_III_q80_a1 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
    (∃ D : DistinctioReEtRatione RegestumLogicum,
      D.idemRe .S4_SACRAMENTAL .S4_SACRAMENTAL ∧
      D.differensRatione .S4_SACRAMENTAL .S3_ACTION_LAW_VIRTUE) ∧
    M.distinguiturManducatioDuplex ∧
    M.manducatChristum M.homoViator ModusManducandi.sacramentaliter ∧
    M.manducatChristum M.homoViator ModusManducandi.spiritualiter ∧
    (¬ M.predManducatioSacr.simpliciter M.peccator ∧
     M.predManducatioSacr.secundumQuid RespectusEucharisticus.quoadManducationemSacramentalemTantum M.peccator) ∧
    M.sedContraHold id_III_q80_a1 1 ∧
    ¬ M.obiectioHold id_III_q80_a1 1 ∧
    ¬ M.obiectioHold id_III_q80_a1 2 ∧
    ¬ M.obiectioHold id_III_q80_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ80 with ⟨hA1, _⟩
  rcases hA1 with ⟨hc1, hc2, hc3, hc4, hc5, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0801_manducatio_et_ius hIP3
  exact ⟨hIP3, hBr.1, hc1, hc2, hc3,
         distinguo_simpliciter_secundumQuid M.predManducatioSacr M.peccator
           RespectusEucharisticus.quoadManducationemSacramentalemTantum hc4 hc5,
         hSC,
         (hR id_III_q80_a1 1 1 e1).2,
         (hR id_III_q80_a1 2 2 e2).2,
         (hD id_III_q80_a1 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Natura", "CorpusChristiVerum"]
@english_summary "Whether it belongs to man alone to eat this sacrament spiritually. Proves angels eat Christ spiritually without sacramental veils while irrational animals eat neither spiritually nor sacramentally (IP-0801), refuting all three objections."
-/
theorem thm_III_q80_a2 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
    ¬ M.soliHominiConvenitManducareSpirit ∧
    M.manducatChristum M.angelus ModusManducandi.spiritualiter ∧
    ¬ M.manducatChristum M.angelus ModusManducandi.sacramentaliter ∧
    ¬ M.manducatChristum M.animalIrrationale ModusManducandi.sacramentaliter ∧
    ¬ M.manducatChristum M.animalIrrationale ModusManducandi.spiritualiter ∧
    M.sedContraHold id_III_q80_a2 1 ∧
    ¬ M.obiectioHold id_III_q80_a2 1 ∧
    ¬ M.obiectioHold id_III_q80_a2 2 ∧
    ¬ M.obiectioHold id_III_q80_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ80 with ⟨_, hA2, _⟩
  rcases hA2 with ⟨hc1, hc2, hc3, hc4, hc5, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hc1, hc2, hc3, hc4, hc5, hSC,
         (hR id_III_q80_a2 1 1 e1).2,
         (hR id_III_q80_a2 2 2 e2).2,
         (hR id_III_q80_a2 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["ResEtSacramentum", "ResTantum", "CorpusChristiVerum", "PeccatumMortale"]
@english_summary "Whether the just man alone may eat Christ sacramentally. Proves sinners also receive Christ's true body sacramentally without departing of Christ's presence, while lacking spiritual eating (IP-0801), refuting OBJ_1 and OBJ_2 and distinguishing OBJ_3."
-/
theorem thm_III_q80_a3 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
    M.peccatorManducansSacramentaliter ∧
    M.manducatChristum M.peccator ModusManducandi.sacramentaliter ∧
    ¬ M.manducatChristum M.peccator ModusManducandi.spiritualiter ∧
    ¬ M.corpusChristiReceditAPeccatore ∧
    (¬ M.predManducatioSoliBoni.simpliciter M.iustus ∧
     M.predManducatioSoliBoni.secundumQuid RespectusEucharisticus.quoadManducationemPerfectamCumEffectu M.iustus) ∧
    M.sedContraHold id_III_q80_a3 1 ∧
    ¬ M.obiectioHold id_III_q80_a3 1 ∧
    ¬ M.obiectioHold id_III_q80_a3 2 ∧
    ¬ M.obiectioHold id_III_q80_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ80 with ⟨_, _, hA3, _⟩
  rcases hA3 with ⟨hc1, hc2, hc3, hc4, hc5, hc6, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hc1, hc2, hc3, hc4,
         distinguo_simpliciter_secundumQuid M.predManducatioSoliBoni M.iustus
           RespectusEucharisticus.quoadManducationemPerfectamCumEffectu hc5 hc6,
         hSC,
         (hR id_III_q80_a3 1 1 e1).2,
         (hR id_III_q80_a3 2 2 e2).2,
         (hD id_III_q80_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Conscientia", "Sacramentum", "CorpusChristiVerum"]
@english_summary "Whether the sinner sins in receiving Christ's body sacramentally. Proves conscious mortal sin makes reception a grave sacrilege (IP-0801), refuting OBJ_1..4 and distinguishing OBJ_5 secundum quid (prior contrition)."
-/
theorem thm_III_q80_a4 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
    M.peccatorManducansPeccatGraviter ∧
    M.conscientiaPeccatiMortalisSacrilegium ∧
    (¬ M.predPeccatorPoena.simpliciter M.peccator ∧
     M.predPeccatorPoena.secundumQuid RespectusEucharisticus.quoadRemotionemPerPoenitentiamPraecedentem M.peccator) ∧
    M.sedContraHold id_III_q80_a4 1 ∧
    ¬ M.obiectioHold id_III_q80_a4 1 ∧
    ¬ M.obiectioHold id_III_q80_a4 2 ∧
    ¬ M.obiectioHold id_III_q80_a4 3 ∧
    ¬ M.obiectioHold id_III_q80_a4 4 ∧
    ¬ M.obiectioHold id_III_q80_a4 5 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ80 with ⟨_, _, _, hA4, _⟩
  rcases hA4 with ⟨hc1, hc2, hc3, hc4, _, hSC, e1, e2, e3, e4, e5⟩
  exact ⟨hIP3, hc1, hc2,
         distinguo_simpliciter_secundumQuid M.predPeccatorPoena M.peccator
           RespectusEucharisticus.quoadRemotionemPerPoenitentiamPraecedentem hc3 hc4,
         hSC,
         (hR id_III_q80_a4 1 1 e1).2,
         (hR id_III_q80_a4 2 2 e2).2,
         (hR id_III_q80_a4 3 3 e3).2,
         (hR id_III_q80_a4 4 4 e4).2,
         (hD id_III_q80_a4 5 5 e5).2⟩

/--
@provenance st_id="III.q80.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Conscientia", "SecundumSe", "Circumstantia"]
@english_summary "Whether approaching with consciousness of sin is the gravest of all sins. Proves it is not the gravest simpliciter, yet is gravest secundum quid among sins of sacramental irreverence (IP-0801), distinguishing OBJ_2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q80_a5 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
    ¬ M.estGravissimumOmniumSimpliciter ∧
    M.graviorInficitIrreverentiaInterSacr ∧
    (¬ M.predGravitasSacrilegii.simpliciter M.peccator ∧
     M.predGravitasSacrilegii.secundumQuid RespectusEucharisticus.quoadIrreverentiamInterSacramenta M.peccator) ∧
    M.sedContraHold id_III_q80_a5 1 ∧
    ¬ M.obiectioHold id_III_q80_a5 1 ∧
    ¬ M.obiectioHold id_III_q80_a5 2 ∧
    ¬ M.obiectioHold id_III_q80_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ80 with ⟨_, _, _, _, hA5, _⟩
  rcases hA5 with ⟨hc1, hc2, hc3, hc4, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hc1, hc2,
         distinguo_simpliciter_secundumQuid M.predGravitasSacrilegii M.peccator
           RespectusEucharisticus.quoadIrreverentiamInterSacramenta hc3 hc4,
         hSC,
         (hR id_III_q80_a5 1 1 e1).2,
         (hD id_III_q80_a5 2 2 e2).2,
         (hR id_III_q80_a5 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ius", "Conscientia", "PeccatumMortale", "Sacramentum"]
@english_summary "Whether the priest ought to deny Christ's body to a sinner seeking it. Proves public notorious sinners must be refused while occult sinners must not be publicly denied by judicial right (IP-0801), refuting all three objections."
-/
theorem thm_III_q80_a6 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    M.denegandumPeccatoriInForo ForumPeccatoris.peccatorNotorius ∧
    ¬ M.denegandumPeccatoriInForo ForumPeccatoris.peccatorOccultus ∧
    M.sedContraHold id_III_q80_a6 1 ∧
    ¬ M.obiectioHold id_III_q80_a6 1 ∧
    ¬ M.obiectioHold id_III_q80_a6 2 ∧
    ¬ M.obiectioHold id_III_q80_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ80 with ⟨_, _, _, _, _, hA6, _⟩
  rcases hA6 with ⟨hc1, hc2, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0801_manducatio_et_ius hIP3
  exact ⟨hIP3, hBr.2, hc1, hc2, hSC,
         (hR id_III_q80_a6 1 1 e1).2,
         (hR id_III_q80_a6 2 2 e2).2,
         (hR id_III_q80_a6 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["ActusHumanus", "Consensus", "Conscientia", "Sacramentum"]
@english_summary "Whether nocturnal seminal loss hinders reception. Proves it does not impede ex se as bodily uncleanness, but only insofar as prior deliberate actusHumanus consent or mental perturbation intervenes (IP-0802), refuting all five objections."
-/
theorem thm_III_q80_a7 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ¬ M.pollutioNocturnaImpeditExSe ∧
    M.pollutioImpeditExConsensusVelPerturb ∧
    M.sedContraHold id_III_q80_a7 1 ∧
    ¬ M.obiectioHold id_III_q80_a7 1 ∧
    ¬ M.obiectioHold id_III_q80_a7 2 ∧
    ¬ M.obiectioHold id_III_q80_a7 3 ∧
    ¬ M.obiectioHold id_III_q80_a7 4 ∧
    ¬ M.obiectioHold id_III_q80_a7 5 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ80 with ⟨_, _, _, _, _, _, hA7, _⟩
  rcases hA7 with ⟨hc1, hc2, _, hSC, e1, e2, e3, e4, e5⟩
  have hBr := M.ip.bridge_ip_0802_determinatio_et_consecratio hIP4
  exact ⟨hIP4, hBr.2.1, hc1, hc2, hSC,
         (hR id_III_q80_a7 1 1 e1).2,
         (hR id_III_q80_a7 2 2 e2).2,
         (hR id_III_q80_a7 3 3 e3).2,
         (hR id_III_q80_a7 4 4 e4).2,
         (hR id_III_q80_a7 5 5 e5).2⟩

/--
@provenance st_id="III.q80.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ius", "Sacramentum", "Circumstantia", "Conveniens"]
@english_summary "Whether food or drink taken beforehand hinders reception. Proves the Eucharistic fast binds by ecclesiastical determinatio (IP-0802) rather than divine necessity, admitting dispensation and non-cibal exceptions, refuting OBJ_1..3 and distinguishing OBJ_4..6."
-/
theorem thm_III_q80_a8 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    M.ieiuniumRequisitumExStatutoEcclesiae ∧
    ¬ M.ieiuniumEstDeNecessitateDivina ∧
    M.dispensatioInNecessitateMortis ∧
    (¬ M.predIeiunium.simpliciter M.homoViator ∧
     M.predIeiunium.secundumQuid RespectusEucharisticus.quoadDeterminatioPositivaEcclesiae M.homoViator) ∧
    M.predIeiunium.secundumQuid RespectusEucharisticus.quoadImpedimentumExIndevotioneVelMedicina M.homoViator ∧
    M.predIeiunium.secundumQuid RespectusEucharisticus.quoadSumptionemNonCibalem M.homoViator ∧
    M.sedContraHold id_III_q80_a8 1 ∧
    ¬ M.obiectioHold id_III_q80_a8 1 ∧
    ¬ M.obiectioHold id_III_q80_a8 2 ∧
    ¬ M.obiectioHold id_III_q80_a8 3 ∧
    ¬ M.obiectioHold id_III_q80_a8 4 ∧
    ¬ M.obiectioHold id_III_q80_a8 5 ∧
    ¬ M.obiectioHold id_III_q80_a8 6 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ80 with ⟨_, _, _, _, _, _, _, hA8, _⟩
  rcases hA8 with ⟨hc1, hc2, hc3, hc4, hc5, hc6, hc7, _, hSC, e1, e2, e3, e4, e5, e6⟩
  have hBr := M.ip.bridge_ip_0802_determinatio_et_consecratio hIP4
  exact ⟨hIP4, hBr.1, hc1, hc2, hc3,
         distinguo_simpliciter_secundumQuid M.predIeiunium M.homoViator
           RespectusEucharisticus.quoadDeterminatioPositivaEcclesiae hc4 hc5,
         hc6, hc7, hSC,
         (hR id_III_q80_a8 1 1 e1).2,
         (hR id_III_q80_a8 2 2 e2).2,
         (hR id_III_q80_a8 3 3 e3).2,
         (hD id_III_q80_a8 4 4 e4).2,
         (hD id_III_q80_a8 5 5 e5).2,
         (hD id_III_q80_a8 6 6 e6).2⟩

/--
@provenance st_id="III.q80.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["ActusHumanus", "Sacramentum", "Ratio", "Natura"]
@english_summary "Whether those without the use of reason ought to receive this sacrament. Proves it must not be given to those who never had reason, while those with prior devotion may receive in danger of death (IP-0802), refuting all three objections."
-/
theorem thm_III_q80_a9 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
    ¬ M.exhibendumNumquamHabentibusRationem ∧
    M.exhibendumHabentibusPriusDevotionem ∧
    M.sedContraHold id_III_q80_a9 1 ∧
    ¬ M.obiectioHold id_III_q80_a9 1 ∧
    ¬ M.obiectioHold id_III_q80_a9 2 ∧
    ¬ M.obiectioHold id_III_q80_a9 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ80 with ⟨_, _, _, _, _, _, _, _, hA9, _⟩
  rcases hA9 with ⟨hc1, hc2, _, hSC, e1, e2, e3⟩
  exact ⟨hIP4, hc1, hc2, hSC,
         (hR id_III_q80_a9 1 1 e1).2,
         (hR id_III_q80_a9 2 2 e2).2,
         (hR id_III_q80_a9 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Conveniens", "Conscientia"]
@english_summary "Whether it is lawful to receive this sacrament daily. Proves daily communion is lawful when devotion and reverence are preserved (IP-0802), distinguishing OBJ_3 secundum quid and refuting OBJ_1, 2, 4, 5."
-/
theorem thm_III_q80_a10 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
    M.licitumEstQuotidieSumere ∧
    (¬ M.predSumptioQuotidiana.simpliciter M.homoViator ∧
     M.predSumptioQuotidiana.secundumQuid RespectusEucharisticus.quoadFervoremEtReverentiamQuotidianam M.homoViator) ∧
    M.sedContraHold id_III_q80_a10 1 ∧
    ¬ M.obiectioHold id_III_q80_a10 1 ∧
    ¬ M.obiectioHold id_III_q80_a10 2 ∧
    ¬ M.obiectioHold id_III_q80_a10 3 ∧
    ¬ M.obiectioHold id_III_q80_a10 4 ∧
    ¬ M.obiectioHold id_III_q80_a10 5 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ80 with ⟨_, _, _, _, _, _, _, _, _, hA10, _⟩
  rcases hA10 with ⟨hc1, hc2, hc3, _, hSC, e1, e2, e3, e4, e5⟩
  exact ⟨hIP4, hc1,
         distinguo_simpliciter_secundumQuid M.predSumptioQuotidiana M.homoViator
           RespectusEucharisticus.quoadFervoremEtReverentiamQuotidianam hc2 hc3,
         hSC,
         (hR id_III_q80_a10 1 1 e1).2,
         (hR id_III_q80_a10 2 2 e2).2,
         (hD id_III_q80_a10 3 3 e3).2,
         (hR id_III_q80_a10 4 4 e4).2,
         (hR id_III_q80_a10 5 5 e5).2⟩

/--
@provenance st_id="III.q80.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Ius", "Gratia", "Conveniens"]
@english_summary "Whether it is lawful to abstain altogether from communion. Proves permanent abstention is unlawful while temporary abstention out of humility may be fitting (IP-0802), refuting all three objections."
-/
theorem thm_III_q80_a11 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
    ¬ M.licitumOmninoAbstinere ∧
    M.abstinereAdTempusExHumilitateLicitum ∧
    M.sedContraHold id_III_q80_a11 1 ∧
    ¬ M.obiectioHold id_III_q80_a11 1 ∧
    ¬ M.obiectioHold id_III_q80_a11 2 ∧
    ¬ M.obiectioHold id_III_q80_a11 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ80 with ⟨_, _, _, _, _, _, _, _, _, _, hA11, _⟩
  rcases hA11 with ⟨hc1, hc2, _, hSC, e1, e2, e3⟩
  exact ⟨hIP4, hc1, hc2, hSC,
         (hR id_III_q80_a11 1 1 e1).2,
         (hR id_III_q80_a11 2 2 e2).2,
         (hR id_III_q80_a11 3 3 e3).2⟩

/--
@provenance st_id="III.q80.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Concomitantia", "CorpusChristiVerum", "SanguisChristi", "Sacramentum"]
@english_summary "Whether it is lawful to receive the body of Christ without the blood. Proves the celebrating priest must receive both species for integrity while lay recipients lawfully receive the host alone because whole Christ is present by real concomitance (IP-0802), refuting all three objections."
-/
theorem thm_III_q80_a12 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
    M.sacerdosDebetSubUtraqueSpecieSumere ∧
    M.licitumPopuloSumereCorpusSineSang ∧
    M.praesentiaTotiusChristiPerConcomit ∧
    (M.statusPanis.corpusChristiVerumPost ∧ M.statusPanis.estConversioTotalis) ∧
    (M.statusVini.corpusChristiVerumPost ∧ M.statusVini.estConversioTotalis) ∧
    M.sedContraHold id_III_q80_a12 1 ∧
    ¬ M.obiectioHold id_III_q80_a12 1 ∧
    ¬ M.obiectioHold id_III_q80_a12 2 ∧
    ¬ M.obiectioHold id_III_q80_a12 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ80 with ⟨_, _, _, _, _, _, _, _, _, _, _, hA12⟩
  rcases hA12 with ⟨hc1, hc2, hc3, hSP, hSV, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0802_determinatio_et_consecratio hIP4
  exact ⟨hIP4, hc1, hc2, hc3, hBr.2.2 M.statusPanis hSP, hBr.2.2 M.statusVini hSV, hSC,
         (hR id_III_q80_a12 1 1 e1).2,
         (hR id_III_q80_a12 2 2 e2).2,
         (hR id_III_q80_a12 3 3 e3).2⟩

/--
@provenance st_id="III.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "SanguisChristi", "Gratia", "Sacramentum"]
@english_summary "Whether Christ received His own body and blood. Proves Christ truly received His own body and blood as exemplar and spiritual delight, not for an increase of grace (IP-0811), refuting OBJ_1 and OBJ_2 and distinguishing OBJ_3."
-/
theorem thm_III_q81_a1 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0811_christus_sumens_modus_substantiae_et_triduum ∧
    M.christusSumpsitCorpusEtSanguinemSuum ∧
    ¬ M.christusSumpsitPropterAugmentumGrat ∧
    M.christusSumpsitUtExemplarEtDelectat ∧
    (¬ M.predChristusSumens.simpliciter M.corpusChristiVerum ∧
     M.predChristusSumens.secundumQuid RespectusEucharisticus.quoadExemplarEtDelectationemSpiritualem M.corpusChristiVerum) ∧
    M.sedContraHold id_III_q81_a1 1 ∧
    ¬ M.obiectioHold id_III_q81_a1 1 ∧
    ¬ M.obiectioHold id_III_q81_a1 2 ∧
    ¬ M.obiectioHold id_III_q81_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ81⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ81 with ⟨hA1, _⟩
  rcases hA1 with ⟨hc1, hc2, hc3, hc4, hc5, _, hSC, e1, e2, e3⟩
  exact ⟨hIP5, hc1, hc2, hc3,
         distinguo_simpliciter_secundumQuid M.predChristusSumens M.corpusChristiVerum
           RespectusEucharisticus.quoadExemplarEtDelectationemSpiritualem hc4 hc5,
         hSC,
         (hR id_III_q81_a1 1 1 e1).2,
         (hR id_III_q81_a1 2 2 e2).2,
         (hD id_III_q81_a1 3 3 e3).2⟩

/--
@provenance st_id="III.q81.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "Ius", "Conscientia", "Sacramentum"]
@english_summary "Whether Christ gave His body to Judas. Proves Christ gave His body to Judas as an occult sinner not yet publicly condemned, leaving an example for ministers (IP-0811), refuting all three objections."
-/
theorem thm_III_q81_a2 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0811_christus_sumens_modus_substantiae_et_triduum ∧
    M.christusDeditCorpusSuumIudae ∧
    M.exemplumNonDenegandiOccultis ∧
    M.sedContraHold id_III_q81_a2 1 ∧
    ¬ M.obiectioHold id_III_q81_a2 1 ∧
    ¬ M.obiectioHold id_III_q81_a2 2 ∧
    ¬ M.obiectioHold id_III_q81_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ81⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ81 with ⟨_, hA2, _⟩
  rcases hA2 with ⟨hc1, hc2, _, hSC, e1, e2, e3⟩
  exact ⟨hIP5, hc1, hc2, hSC,
         (hR id_III_q81_a2 1 1 e1).2,
         (hR id_III_q81_a2 2 2 e2).2,
         (hR id_III_q81_a2 3 3 e3).2⟩

/--
@provenance st_id="III.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "Substantia", "Accidens", "Concomitantia"]
@english_summary "Whether Christ received and gave His impassible body. Proves Christ gave His passible body impassibly per modum substantiae rather than per modum quantitatis, with accidents sustained sine subiecto (IP-0811), refuting all three objections."
-/
theorem thm_III_q81_a3 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0811_christus_sumens_modus_substantiae_et_triduum ∧
    M.corpusChristiEratPassibileSecundumSe ∧
    M.datumImpassibiliter ∧
    M.corpusDatumModo ModusCorporisChristi.perModumSubstantiae ∧
    ¬ M.corpusDatumModo ModusCorporisChristi.perModumQuantitatis ∧
    (M.ontologia.aptitudoAdSubiectum M.speciesPanis ∧ ¬ M.ontologia.inhaerentiaActualis M.speciesPanis) ∧
    M.sedContraHold id_III_q81_a3 1 ∧
    ¬ M.obiectioHold id_III_q81_a3 1 ∧
    ¬ M.obiectioHold id_III_q81_a3 2 ∧
    ¬ M.obiectioHold id_III_q81_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ81⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ81 with ⟨_, _, hA3, _⟩
  rcases hA3 with ⟨hc1, hc2, hc3, hc4, hGr, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0811_modus_et_modalitas hIP5
  exact ⟨hIP5, hc1, hc2, hc3, hc4, hBr.1 M.ontologia M.speciesPanis hGr, hSC,
         (hR id_III_q81_a3 1 1 e1).2,
         (hR id_III_q81_a3 2 2 e2).2,
         (hR id_III_q81_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q81.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Concomitantia", "CorpusChristiVerum", "SanguisChristi", "Substantia"]
@english_summary "Whether Christ would have died in the sacrament if reserved or consecrated during the triduum mortis. Proves Christ's dead body hypostatically united to the Word would have stood under the host without soul or blood by concomitance (IP-0811), refuting all three objections."
-/
theorem thm_III_q81_a4 (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0811_christus_sumens_modus_substantiae_et_triduum ∧
    M.subSpecieInTriduoInStatuMortis ∧
    M.divinitasRemansissetUnitaInTriduo ∧
    ¬ M.animaChristiPerConcomitInTriduo ∧
    ¬ M.sanguisSubPanePerConcomitInTriduo ∧
    (∃ (OM : OrdoModalis) (p : Prop), OM.conveniens p ∧ ¬ OM.necessariumAbsolute p) ∧
    M.sedContraHold id_III_q81_a4 1 ∧
    ¬ M.obiectioHold id_III_q81_a4 1 ∧
    ¬ M.obiectioHold id_III_q81_a4 2 ∧
    ¬ M.obiectioHold id_III_q81_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ81⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hR, _⟩
  rcases hQ81 with ⟨_, _, _, hA4⟩
  rcases hA4 with ⟨hc1, hc2, hc3, hc4, _, hSC, e1, e2, e3⟩
  have hBr := M.ip.bridge_ip_0811_modus_et_modalitas hIP5
  exact ⟨hIP5, hc1, hc2, hc3, hc4, hBr.2, hSC,
         (hR id_III_q81_a4 1 1 e1).2,
         (hR id_III_q81_a4 2 2 e2).2,
         (hR id_III_q81_a4 3 3 e3).2⟩

/-! ### Cluster Synthesis & Cosmology-Isolation Theorems -/

/-- Full-cluster doctrinal synthesis uniting all 24 article theorems across `ST III, qq. 79-81`. -/
theorem doctrina_III_Q79_Q81_completa (M : III_Q79_Q81_DeEucharistiaState) (hB : RespondeoBody M) :
    M.confertGratiam M.eucharistia ∧
    M.adeptioGloriaEstEffectus M.eucharistia ∧
    ¬ M.remittitPeccatumMortalePerSe ∧
    M.remittitPeccatumVeniale ∧
    M.prodestAliisQuamSumentibus AspectusEucharistiae.utSacrificium ∧
    M.distinguiturManducatioDuplex ∧
    M.peccatorManducansSacramentaliter ∧
    M.peccatorManducansPeccatGraviter ∧
    M.licitumPopuloSumereCorpusSineSang ∧
    M.praesentiaTotiusChristiPerConcomit ∧
    M.christusSumpsitCorpusEtSanguinemSuum ∧
    M.christusDeditCorpusSuumIudae ∧
    M.corpusDatumModo ModusCorporisChristi.perModumSubstantiae ∧
    ImplicitPremisesActive M := by
  have h79_1 := thm_III_q79_a1 M hB
  have h79_2 := thm_III_q79_a2 M hB
  have h79_3 := thm_III_q79_a3 M hB
  have h79_4 := thm_III_q79_a4 M hB
  have h79_7 := thm_III_q79_a7 M hB
  have h80_1 := thm_III_q80_a1 M hB
  have h80_3 := thm_III_q80_a3 M hB
  have h80_4 := thm_III_q80_a4 M hB
  have h80_12 := thm_III_q80_a12 M hB
  have h81_1 := thm_III_q81_a1 M hB
  have h81_2 := thm_III_q81_a2 M hB
  have h81_3 := thm_III_q81_a3 M hB
  exact ⟨h79_1.2.2.1, h79_2.2.2.1, h79_3.2.2.1, h79_4.2.1, h79_7.2.2.2.2.1,
         h80_1.2.2.1, h80_3.2.1, h80_4.2.1, h80_12.2.2.1, h80_12.2.2.2.1,
         h81_1.2.1, h81_2.2.1, h81_3.2.2.2.1, hB.1⟩

/-- **Physics-Invariance Witness**: Core Eucharistic premises (`IP-0791`..`IP-0811`) remain
fully satisfied without `PhysicalCosmology`, while `IP-PHYS-0791` holds under
`AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia.ip_phys_0791_nutritio_elementa_et_species_corporeae
      ModernDetachedCosmology detachedPhysIP :=
  core_ip_independent_of_phys_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 24-article *Disputatio* census matching the packet (0 non-bijective articles). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q79_a1,  3, 1, 3, true⟩
  , ⟨id_III_q79_a2,  3, 1, 3, true⟩
  , ⟨id_III_q79_a3,  3, 1, 3, true⟩
  , ⟨id_III_q79_a4,  3, 1, 3, true⟩
  , ⟨id_III_q79_a5,  3, 1, 3, true⟩
  , ⟨id_III_q79_a6,  3, 1, 3, true⟩
  , ⟨id_III_q79_a7,  3, 1, 3, true⟩
  , ⟨id_III_q79_a8,  3, 1, 3, true⟩
  , ⟨id_III_q80_a1,  3, 1, 3, true⟩
  , ⟨id_III_q80_a2,  3, 1, 3, true⟩
  , ⟨id_III_q80_a3,  3, 1, 3, true⟩
  , ⟨id_III_q80_a4,  5, 1, 5, true⟩
  , ⟨id_III_q80_a5,  3, 1, 3, true⟩
  , ⟨id_III_q80_a6,  3, 1, 3, true⟩
  , ⟨id_III_q80_a7,  5, 1, 5, true⟩
  , ⟨id_III_q80_a8,  6, 1, 6, true⟩
  , ⟨id_III_q80_a9,  3, 1, 3, true⟩
  , ⟨id_III_q80_a10, 5, 1, 5, true⟩
  , ⟨id_III_q80_a11, 3, 1, 3, true⟩
  , ⟨id_III_q80_a12, 3, 1, 3, true⟩
  , ⟨id_III_q81_a1,  3, 1, 3, true⟩
  , ⟨id_III_q81_a2,  3, 1, 3, true⟩
  , ⟨id_III_q81_a3,  3, 1, 3, true⟩
  , ⟨id_III_q81_a4,  3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 24 articles, 0 non-bijective, 81 objections,
24 *sed contra*, 81 explicit replies. -/
theorem census_III_Q79_Q81_verificatus :
    censusCluster.length = 24 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 0 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 81 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 24 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 81 := by
  decide

end FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia
