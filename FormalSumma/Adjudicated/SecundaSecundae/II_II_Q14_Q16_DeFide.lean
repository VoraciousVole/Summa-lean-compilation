import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.ImplicitPremises.II_II_Q14_Q16_DeFide

/-!
@provenance st_id="II-II.q14.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "PeccatumMortale", "Gratia", "StatusViae", "InVia", "Simpliciter", "SecundumQuid", "ActusHumanus", "ActusHominis", "QuodIntelligitur", "QuoIntelligitur", "PerSe", "PerAccidens", "Lex", "LexVetus", "LexNova", "Determinatio", "ConclusioExPrincipiis", "Conveniens", "Possibile", "Ratio", "Intentio"]
@english_summary "Adjudicated formalization for ST II-II qq. 14-16 (De peccato in Spiritum Sanctum, De caecitate mentis et hebetudine sensus, De praeceptis fidei, scientiae et intellectus), covering all 9 articles, explicit ImplicitPremises (IP-0141..IP-0145) integration without PhysicalCosmology leakage, and the non-bijective Disputatio graph of II-II.q15.a2."
-/
namespace FormalSumma.Adjudicated.II_II_Q14_Q16_DeFide

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q14_Q16_DeFide

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Sixfold species of sin against the Holy Ghost (`II-II.q14.a2`). -/
inductive SpeciesPeccatiInSpiritumSanctum where
  | desperatio
  | praesumptio
  | impugnatioVeritatisAgnitae
  | invidentiaFraternaeGratiae
  | impoenitentia
  | obstinatio
  deriving DecidableEq, Repr

/-- Tripartite principle of mental or intellectual sight (`II-II.q15.a1`). -/
inductive PrincipiumVisionisMentis where
  | lumenRationisNaturalis
  | lumenGratiaeHabitualis
  | attentioVoluntariaMentis
  deriving DecidableEq, Repr

/-- Canonical finite carrier of doctrinal referents across ST II-II, qq. 14-16. -/
inductive LocusDeFide where
  | essentiaDivina
  | blasphemiaVerboInSpiritum
  | impoenitentiaFinalis
  | malitiaExHabitu
  | malitiaExContemptuDonorum
  | caecitasMentisCulpa
  | caecitasMentisPoena
  | impedimentumOrganicumAmentiae
  | hebetudoSensus
  | essentiaObiecti
  | mediumSigniEtEffectus
  | luxuria
  | gula
  | fidesPraeambulaSubiectionis
  | articuliFideiSubordinati
  | praeceptumDocendiEtDiscendi
  | praeceptumMeditandi
  | signumMemorialeSensibile
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q14_a1 : ArticulusId := ⟨"II-II.q14.a1"⟩
def id_II_II_q14_a2 : ArticulusId := ⟨"II-II.q14.a2"⟩
def id_II_II_q14_a3 : ArticulusId := ⟨"II-II.q14.a3"⟩
def id_II_II_q14_a4 : ArticulusId := ⟨"II-II.q14.a4"⟩
def id_II_II_q15_a1 : ArticulusId := ⟨"II-II.q15.a1"⟩
def id_II_II_q15_a2 : ArticulusId := ⟨"II-II.q15.a2"⟩
def id_II_II_q15_a3 : ArticulusId := ⟨"II-II.q15.a3"⟩
def id_II_II_q16_a1 : ArticulusId := ⟨"II-II.q16.a1"⟩
def id_II_II_q16_a2 : ArticulusId := ⟨"II-II.q16.a2"⟩

def ratio_ExHabitu              : Ratio := ⟨"ex habitu acquisito"⟩
def ratio_ExContemptu           : Ratio := ⟨"ex contemptu donorum Spiritus Sancti"⟩
def ratio_QuoadPoenam           : Ratio := ⟨"quoad poenam sine excusatione"⟩
def ratio_SecundumNaturamMorbi  : Ratio := ⟨"secundum naturam morbi"⟩
def ratio_ExParteMedici         : Ratio := ⟨"ex parte medici divinae misericordiae"⟩
def ratio_SecundumCulpa         : Ratio := ⟨"secundum aversionem voluntariam"⟩
def ratio_SecundumPoena         : Ratio := ⟨"secundum subtractionem gratiae"⟩
def ratio_ExDefectuOrganico     : Ratio := ⟨"secundum impedimentum organicum"⟩

/-! ### Canonical Domain State (`II_II_Q14_Q16_DeFideState`) -/

/--
@provenance st_id="II-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "StatusViae", "ActusHumanus", "QuodIntelligitur", "QuoIntelligitur", "Lex", "Conveniens"]
@english_summary "Open, clean record state for ST II-II qq. 14-16 unifying explicit ImplicitPremises (IP-0141..IP-0145), Kernel interfaces, Prop-encoded doctrinal theses for all 9 articles, and the many-to-many Disputatio topology (including non-bijective II-II.q15.a2). Intentionally free of PhysicalCosmology."
-/
structure II_II_Q14_Q16_DeFideState where
  -- Explicit unstated bridge premises (IP-0141..IP-0145; zero hidden axioms)
  ip                          : ImplicitPremisesII_II_Q14_Q16_DeFide

  -- Kernel structural interfaces
  ordoModalis                 : OrdoModalis
  systemaTrinitarium          : SystemaTrinitarium LocusDeFide
  qualMalitia                 : QualifiedPred LocusDeFide Ratio
  qualIrremissibile           : QualifiedPred LocusDeFide Ratio
  qualCulpaVisionis           : QualifiedPred LocusDeFide Ratio
  distBlasphemiaEtMalitia     : DistinctioReEtRatione LocusDeFide
  cognitioHebetudo            : CognitioMedium LocusDeFide LocusDeFide
  lexVetus                    : Lex LocusDeFide
  lexNova                     : Lex LocusDeFide

  -- Quaestio 14, Article 1: Sin against the Holy Ghost vs. sin through certain malice
  blasphemiaTripliciterAccipitur           : Prop
  bonitasAppropriaturSpirituiSancto        : Prop
  peccatumExMalitiaOpponiturBonitati       : Prop
  malitiaExHabituEstGeneralePeccatum       : Prop
  malitiaExContemptuEstPeccatumInSpiritum  : Prop

  -- Quaestio 14, Article 2: Six species of sin against the Holy Ghost
  sexSpeciesConvenienterAssignantur        : Prop
  desperatioEtPraesumptioCircaIudicium     : Prop
  impugnatioVeritatisEtInvidentiaCircaDona : Prop
  impoenitentiaEtObstinatioCircaPeccatum   : Prop
  speciesCompletae                         : SpeciesPeccatiInSpiritumSanctum → Prop

  -- Quaestio 14, Article 3: Irremissibility of the sin against the Holy Ghost
  impoenitentiaFinalisIrremissibilisSimpliciter   : Prop
  blasphemiaIrremissibilisQuoadPoenam             : Prop
  malitiaExContemptuIrremissibilisSecundumMorbum  : Prop
  divinaMisericordiaPotestSanareExParteMedici     : Prop
  statusViaePeccatorisInVia                       : StatusViae

  -- Quaestio 14, Article 4: Whether one can sin first of all against the Holy Ghost
  malitiaExHabituPraesupponitActusPraecedentes : Prop
  malitiaExContemptuPossibilisAPrincipio       : Prop
  contemptusAPrincipioVixAcciditInPerfectis    : Prop

  -- Quaestio 15, Article 1: Blindness of mind as a sin
  caecitasMentisEstPrivatioPrincipiiVisionis : Prop
  lumenRationisNaturalisNunquamTollitur      : Prop
  subtractioGratiaeEstPoenaNonCulpa          : Prop
  aversioVoluntariaMentisEstCulpa            : Prop
  impedimentumOrganicumNonEstCulpa           : Prop
  genusActusAversionisMentis                 : GenusActus
  genusActusAmentiaeOrganicae                : GenusActus

  -- Quaestio 15, Article 2 [NON-BIJ]: Dulness of sense distinct from blindness of mind
  hebetudoSensusOpponiturAcuitatiPenetrandi  : Prop
  caecitasMentisPrivatTotaliterVisum         : Prop
  hebetudoSensusDistinctaACaecitateMentis    : Prop
  utraqueOpponiturDonoIntellectus            : Prop

  -- Quaestio 15, Article 3: Blindness of mind and dulness of sense from carnal sins
  perfectioIntellectusExigitAbstractionem    : Prop
  delectatioTactusFixatIntentionem           : Prop
  luxuriaCausatPraecipueCaecitatemMentis     : Prop
  gulaCausatPraecipueHebetudinemSensus       : Prop
  abstinentiaEtCastitasDisponuntAdSapientiam : Prop
  modusCausalitatisDelectationisCircaMentem  : CausalitasModus

  -- Quaestio 16, Article 1: Precepts of faith in the Old Law
  lexPraesupponitSubiectionemRecipientis     : Prop
  primaSubiectioDeoEstPerFidem               : Prop
  fidesPraeambulaSupponiturAntePraecepta     : Prop
  articuliSubordinatiFideiPraecipiuntur      : Prop
  lexVetusTradiditPraeceptaFideiImplicite    : Prop

  -- Quaestio 16, Article 2: Precepts of knowledge and understanding in the Old Law
  praeceptaScientiaeConvenienterTradita      : Prop
  acceptioScientiaePerDoctrinamEtDisciplinam : Prop
  ususScientiaePerMeditationem               : Prop
  conservatioScientiaePerSignaSensibilia     : Prop
  modusDerivationisSignorumMemorialium       : DerivatioLegis

  -- Many-to-many Disputatio resolution topology
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Doctrinal and *Disputatio* Predicates -/

/-- Core doctrinal conjunction for `II-II.q14.a1`. -/
def doctrina_q14_a1 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.blasphemiaTripliciterAccipitur ∧
  M.bonitasAppropriaturSpirituiSancto ∧
  M.peccatumExMalitiaOpponiturBonitati ∧
  M.malitiaExHabituEstGeneralePeccatum ∧
  M.malitiaExContemptuEstPeccatumInSpiritum ∧
  M.qualMalitia.simpliciter .malitiaExContemptuDonorum ∧
  ¬ M.qualMalitia.simpliciter .malitiaExHabitu ∧
  M.qualMalitia.secundumQuid ratio_ExHabitu .malitiaExHabitu ∧
  M.distBlasphemiaEtMalitia.differensRatione .blasphemiaVerboInSpiritum .malitiaExContemptuDonorum

/-- Core doctrinal conjunction for `II-II.q14.a2`. -/
def doctrina_q14_a2 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.ordoModalis.conveniens M.sexSpeciesConvenienterAssignantur ∧
  M.sexSpeciesConvenienterAssignantur ∧
  M.desperatioEtPraesumptioCircaIudicium ∧
  M.impugnatioVeritatisEtInvidentiaCircaDona ∧
  M.impoenitentiaEtObstinatioCircaPeccatum ∧
  M.speciesCompletae .desperatio ∧
  M.speciesCompletae .praesumptio ∧
  M.speciesCompletae .impugnatioVeritatisAgnitae ∧
  M.speciesCompletae .invidentiaFraternaeGratiae ∧
  M.speciesCompletae .impoenitentia ∧
  M.speciesCompletae .obstinatio

/-- Core doctrinal conjunction for `II-II.q14.a3`. -/
def doctrina_q14_a3 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.impoenitentiaFinalisIrremissibilisSimpliciter ∧
  M.blasphemiaIrremissibilisQuoadPoenam ∧
  M.malitiaExContemptuIrremissibilisSecundumMorbum ∧
  M.divinaMisericordiaPotestSanareExParteMedici ∧
  M.statusViaePeccatorisInVia = .inVia ∧
  M.qualIrremissibile.simpliciter .impoenitentiaFinalis ∧
  ¬ M.qualIrremissibile.simpliciter .malitiaExContemptuDonorum ∧
  M.qualIrremissibile.secundumQuid ratio_SecundumNaturamMorbi .malitiaExContemptuDonorum ∧
  M.qualIrremissibile.secundumQuid ratio_QuoadPoenam .blasphemiaVerboInSpiritum ∧
  ¬ M.qualIrremissibile.secundumQuid ratio_ExParteMedici .malitiaExContemptuDonorum

/-- Core doctrinal conjunction for `II-II.q14.a4`. -/
def doctrina_q14_a4 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.malitiaExHabituPraesupponitActusPraecedentes ∧
  M.ordoModalis.conveniens M.malitiaExContemptuPossibilisAPrincipio ∧
  M.malitiaExContemptuPossibilisAPrincipio ∧
  M.contemptusAPrincipioVixAcciditInPerfectis

/-- Core doctrinal conjunction for `II-II.q15.a1`. -/
def doctrina_q15_a1 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.caecitasMentisEstPrivatioPrincipiiVisionis ∧
  M.lumenRationisNaturalisNunquamTollitur ∧
  M.subtractioGratiaeEstPoenaNonCulpa ∧
  M.aversioVoluntariaMentisEstCulpa ∧
  M.impedimentumOrganicumNonEstCulpa ∧
  M.genusActusAversionisMentis = .actusHumanus ∧
  M.genusActusAmentiaeOrganicae = .actusHominis ∧
  M.qualCulpaVisionis.simpliciter .caecitasMentisCulpa ∧
  ¬ M.qualCulpaVisionis.simpliciter .caecitasMentisPoena ∧
  M.qualCulpaVisionis.secundumQuid ratio_SecundumPoena .caecitasMentisPoena ∧
  ¬ M.qualCulpaVisionis.simpliciter .impedimentumOrganicumAmentiae ∧
  M.qualCulpaVisionis.secundumQuid ratio_ExDefectuOrganico .impedimentumOrganicumAmentiae

/-- Core doctrinal conjunction for `II-II.q15.a2`. -/
def doctrina_q15_a2 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.hebetudoSensusOpponiturAcuitatiPenetrandi ∧
  M.caecitasMentisPrivatTotaliterVisum ∧
  M.hebetudoSensusDistinctaACaecitateMentis ∧
  M.utraqueOpponiturDonoIntellectus ∧
  M.cognitioHebetudo.quodIntelligitur = .essentiaObiecti ∧
  M.cognitioHebetudo.quoIntelligitur = .mediumSigniEtEffectus

/-- Core doctrinal conjunction for `II-II.q15.a3`. -/
def doctrina_q15_a3 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.perfectioIntellectusExigitAbstractionem ∧
  M.delectatioTactusFixatIntentionem ∧
  M.luxuriaCausatPraecipueCaecitatemMentis ∧
  M.gulaCausatPraecipueHebetudinemSensus ∧
  M.abstinentiaEtCastitasDisponuntAdSapientiam ∧
  M.modusCausalitatisDelectationisCircaMentem = .perSe

/-- Core doctrinal conjunction for `II-II.q16.a1`. -/
def doctrina_q16_a1 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.lexPraesupponitSubiectionemRecipientis ∧
  M.primaSubiectioDeoEstPerFidem ∧
  M.fidesPraeambulaSupponiturAntePraecepta ∧
  M.articuliSubordinatiFideiPraecipiuntur ∧
  M.lexVetusTradiditPraeceptaFideiImplicite ∧
  estLexVera M.lexVetus ∧
  estLexVera M.lexNova ∧
  M.lexVetus.praecipit .articuliFideiSubordinati ∧
  ¬ M.lexVetus.praecipit .fidesPraeambulaSubiectionis

/-- Core doctrinal conjunction for `II-II.q16.a2`. -/
def doctrina_q16_a2 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.ordoModalis.conveniens M.praeceptaScientiaeConvenienterTradita ∧
  M.praeceptaScientiaeConvenienterTradita ∧
  M.acceptioScientiaePerDoctrinamEtDisciplinam ∧
  M.ususScientiaePerMeditationem ∧
  M.conservatioScientiaePerSignaSensibilia ∧
  M.modusDerivationisSignorumMemorialium = .determinatio ∧
  M.lexVetus.praecipit .praeceptumDocendiEtDiscendi ∧
  M.lexVetus.praecipit .praeceptumMeditandi ∧
  M.lexVetus.praecipit .signumMemorialeSensibile

/-- Disputatio predicate for `II-II.q14.a1` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q14_a1 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q14_a1 = 3 ∧
  M.numSedContra id_II_II_q14_a1 = 1 ∧
  M.numResponsiones id_II_II_q14_a1 = 3 ∧
  M.resolvit id_II_II_q14_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q14_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q14_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q14.a2` (4 OBJ, 1 SC, 4 RES). -/
def disputatio_q14_a2 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q14_a2 = 4 ∧
  M.numSedContra id_II_II_q14_a2 = 1 ∧
  M.numResponsiones id_II_II_q14_a2 = 4 ∧
  M.resolvit id_II_II_q14_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q14_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q14_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q14_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q14.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q14_a3 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q14_a3 = 3 ∧
  M.numSedContra id_II_II_q14_a3 = 1 ∧
  M.numResponsiones id_II_II_q14_a3 = 3 ∧
  M.resolvit id_II_II_q14_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q14_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q14_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q14.a4` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q14_a4 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q14_a4 = 3 ∧
  M.numSedContra id_II_II_q14_a4 = 1 ∧
  M.numResponsiones id_II_II_q14_a4 = 3 ∧
  M.resolvit id_II_II_q14_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q14_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q14_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q15.a1` (3 OBJ, 1 SC, 3 RES; RES_3 -> OBJ_3 DISTINGUISHED_SECUNDUM_QUID). -/
def disputatio_q15_a1 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q15_a1 = 3 ∧
  M.numSedContra id_II_II_q15_a1 = 1 ∧
  M.numResponsiones id_II_II_q15_a1 = 3 ∧
  M.resolvit id_II_II_q15_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q15_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q15_a1 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q15.a2` (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1, OBJ_2, OBJ_3). -/
def disputatio_q15_a2 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q15_a2 ∧
  M.numObiectiones id_II_II_q15_a2 = 3 ∧
  M.numSedContra id_II_II_q15_a2 = 1 ∧
  M.numResponsiones id_II_II_q15_a2 = 0 ∧
  M.directeResponsus id_II_II_q15_a2 1 ∧
  M.directeResponsus id_II_II_q15_a2 2 ∧
  M.directeResponsus id_II_II_q15_a2 3

/-- Disputatio predicate for `II-II.q15.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q15_a3 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q15_a3 = 3 ∧
  M.numSedContra id_II_II_q15_a3 = 1 ∧
  M.numResponsiones id_II_II_q15_a3 = 3 ∧
  M.resolvit id_II_II_q15_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q15_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q15_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q16.a1` (5 OBJ, 1 SC, 5 RES). -/
def disputatio_q16_a1 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q16_a1 = 5 ∧
  M.numSedContra id_II_II_q16_a1 = 1 ∧
  M.numResponsiones id_II_II_q16_a1 = 5 ∧
  M.resolvit id_II_II_q16_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q16_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q16_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q16_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q16_a1 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q16.a2` (4 OBJ, 1 SC, 4 RES). -/
def disputatio_q16_a2 (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numObiectiones id_II_II_q16_a2 = 4 ∧
  M.numSedContra id_II_II_q16_a2 = 1 ∧
  M.numResponsiones id_II_II_q16_a2 = 4 ∧
  M.resolvit id_II_II_q16_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q16_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q16_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q16_a2 4 4 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/--
@provenance st_id="II-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "StatusViae", "ActusHumanus", "Lex", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 14-16, explicitly integrating ImplicitPremises IP-0141..IP-0145 and all 9 Disputatio topologies (including non-bijective II-II.q15.a2) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q14_Q16_DeFideState) : Prop :=
  allNonPhysicalIP M.ip ∧
  doctrina_q14_a1 M ∧
  doctrina_q14_a2 M ∧
  doctrina_q14_a3 M ∧
  doctrina_q14_a4 M ∧
  doctrina_q15_a1 M ∧
  doctrina_q15_a2 M ∧
  doctrina_q15_a3 M ∧
  doctrina_q16_a1 M ∧
  doctrina_q16_a2 M ∧
  disputatio_q14_a1 M ∧
  disputatio_q14_a2 M ∧
  disputatio_q14_a3 M ∧
  disputatio_q14_a4 M ∧
  disputatio_q15_a1 M ∧
  disputatio_q15_a2 M ∧
  disputatio_q15_a3 M ∧
  disputatio_q16_a1 M ∧
  disputatio_q16_a2 M

/-! ### Per-Article Adjudicated Theorems (All 9 Articles) -/

/--
@provenance st_id="II-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "The sin against the Holy Ghost is spoken of in three senses; as sinning ex certa malitia it opposes divine Goodness appropriated to the Holy Spirit (preserving shared EssentiaDivina with personal distinction per IP-0141), while habitual malice is distinguished secundum quid from contemptuous rejection of the Spirit's preventive gifts simpliciter."
-/
theorem thm_II_II_q14_a1 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu ∧
    M.blasphemiaTripliciterAccipitur ∧
    M.bonitasAppropriaturSpirituiSancto ∧
    M.peccatumExMalitiaOpponiturBonitati ∧
    M.malitiaExHabituEstGeneralePeccatum ∧
    M.malitiaExContemptuEstPeccatumInSpiritum ∧
    M.qualMalitia.simpliciter .malitiaExContemptuDonorum ∧
    ¬ M.qualMalitia.simpliciter .malitiaExHabitu ∧
    M.qualMalitia.secundumQuid ratio_ExHabitu .malitiaExHabitu ∧
    M.distBlasphemiaEtMalitia.differensRatione .blasphemiaVerboInSpiritum .malitiaExContemptuDonorum ∧
    (M.systemaTrinitarium.essentiaPersonae .spiritusSanctus = M.systemaTrinitarium.essentiaUnica ∧
     M.systemaTrinitarium.relatioConstitutiva .spiritusSanctus ≠
       M.systemaTrinitarium.relatioConstitutiva .pater) := by
  have hIP1 := hB.1.1
  have hDoc := hB.2.1
  have hBridge := (M.ip.bridge_ip_0141_trinitas_et_malitia hIP1).1
    M.systemaTrinitarium .spiritusSanctus .pater (fun h => PersonaDivina.noConfusion h)
  have hDist := (M.ip.bridge_ip_0141_trinitas_et_malitia hIP1).2
    M.qualMalitia .malitiaExHabitu ratio_ExHabitu hDoc.2.2.2.2.2.2.1 hDoc.2.2.2.2.2.2.2.1
  exact ⟨hIP1, hDoc.1, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hDoc.2.2.2.2.1,
    hDoc.2.2.2.2.2.1, hDist.1, hDist.2, hDoc.2.2.2.2.2.2.2.2, hBridge⟩

/--
@provenance st_id="II-II.q14.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Possibile", "Habitus", "PeccatumMortale"]
@english_summary "Six species of sin against the Holy Ghost are fittingly (conveniens, hence possibile) assigned by removal or contempt of divine judgment (despair, presumption), divine gifts (resisting known truth, envy of a brother's grace), and consideration of sin itself (impenitence, obstinacy)."
-/
theorem thm_II_II_q14_a2 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu ∧
    M.ordoModalis.conveniens M.sexSpeciesConvenienterAssignantur ∧
    M.ordoModalis.possibile M.sexSpeciesConvenienterAssignantur ∧
    M.sexSpeciesConvenienterAssignantur ∧
    M.desperatioEtPraesumptioCircaIudicium ∧
    M.impugnatioVeritatisEtInvidentiaCircaDona ∧
    M.impoenitentiaEtObstinatioCircaPeccatum ∧
    (∀ s : SpeciesPeccatiInSpiritumSanctum, M.speciesCompletae s) := by
  have hIP1 := hB.1.1
  have hDoc := hB.2.2.1
  have hPoss := M.ordoModalis.conv_impl_poss M.sexSpeciesConvenienterAssignantur hDoc.1
  refine ⟨hIP1, hDoc.1, hPoss, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hDoc.2.2.2.2.1, ?_⟩
  intro s
  cases s with
  | desperatio => exact hDoc.2.2.2.2.2.1
  | praesumptio => exact hDoc.2.2.2.2.2.2.1
  | impugnatioVeritatisAgnitae => exact hDoc.2.2.2.2.2.2.2.1
  | invidentiaFraternaeGratiae => exact hDoc.2.2.2.2.2.2.2.2.1
  | impoenitentia => exact hDoc.2.2.2.2.2.2.2.2.2.1
  | obstinatio => exact hDoc.2.2.2.2.2.2.2.2.2.2

/--
@provenance st_id="II-II.q14.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "Simpliciter", "SecundumQuid", "Gratia"]
@english_summary "The sin against the Holy Ghost is irremissible simpliciter only as final impenitence until the end of earthly status viae (distinct from final damnation per IP-0142); as contemptuous malice it is incurable secundum naturam morbi by destroying dispositive means to pardon, yet not ex parte medici."
-/
theorem thm_II_II_q14_a3 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus ∧
    M.impoenitentiaFinalisIrremissibilisSimpliciter ∧
    M.blasphemiaIrremissibilisQuoadPoenam ∧
    M.malitiaExContemptuIrremissibilisSecundumMorbum ∧
    M.divinaMisericordiaPotestSanareExParteMedici ∧
    M.statusViaePeccatorisInVia = .inVia ∧
    M.statusViaePeccatorisInVia ≠ .damnatus ∧
    M.qualIrremissibile.simpliciter .impoenitentiaFinalis ∧
    ¬ M.qualIrremissibile.simpliciter .malitiaExContemptuDonorum ∧
    M.qualIrremissibile.secundumQuid ratio_SecundumNaturamMorbi .malitiaExContemptuDonorum ∧
    M.qualIrremissibile.secundumQuid ratio_QuoadPoenam .blasphemiaVerboInSpiritum ∧
    ¬ M.qualIrremissibile.secundumQuid ratio_ExParteMedici .malitiaExContemptuDonorum := by
  have hIP2 := hB.1.2.1
  have hDoc := hB.2.2.2.1
  have hNotDamn := (M.ip.bridge_ip_0142_irremissibilitas_et_modalitas hIP2).1
  refine ⟨hIP2, hDoc.1, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hDoc.2.2.2.2.1, ?_,
    hDoc.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.2.2.1,
    hDoc.2.2.2.2.2.2.2.2.2⟩
  rw [hDoc.2.2.2.2.1]
  exact hNotDamn

/--
@provenance st_id="II-II.q14.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Conveniens", "Possibile"]
@english_summary "While malice arising from an acquired vicious habit presupposes prior repeated sinful acts, contemptuous rejection of the Holy Spirit's preventive gifts is possible (via bridge_ip_0142) even in a first sinful act, though scarcely ever in the morally perfected."
-/
theorem thm_II_II_q14_a4 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus ∧
    M.malitiaExHabituPraesupponitActusPraecedentes ∧
    M.ordoModalis.conveniens M.malitiaExContemptuPossibilisAPrincipio ∧
    M.ordoModalis.possibile M.malitiaExContemptuPossibilisAPrincipio ∧
    M.malitiaExContemptuPossibilisAPrincipio ∧
    M.contemptusAPrincipioVixAcciditInPerfectis := by
  have hIP2 := hB.1.2.1
  have hDoc := hB.2.2.2.2.1
  have hPoss := (M.ip.bridge_ip_0142_irremissibilitas_et_modalitas hIP2).2
    M.ordoModalis M.malitiaExContemptuPossibilisAPrincipio hDoc.2.1
  exact ⟨hIP2, hDoc.1, hDoc.2.1, hPoss, hDoc.2.2.1, hDoc.2.2.2⟩

/--
@provenance st_id="II-II.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Gratia", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Blindness of mind is culpable sin (actusHumanus) insofar as a person voluntarily averts intellectual attention from spiritual truth, whereas withdrawal of habitual grace is poena and organic impairment of lower powers is non-culpable actusHominis (IP-0143)."
-/
theorem thm_II_II_q15_a1 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0143_triplex_principium_visionis_mentis_et_hebetudo ∧
    M.caecitasMentisEstPrivatioPrincipiiVisionis ∧
    M.lumenRationisNaturalisNunquamTollitur ∧
    M.subtractioGratiaeEstPoenaNonCulpa ∧
    M.aversioVoluntariaMentisEstCulpa ∧
    M.impedimentumOrganicumNonEstCulpa ∧
    M.genusActusAversionisMentis = .actusHumanus ∧
    M.genusActusAmentiaeOrganicae = .actusHominis ∧
    M.genusActusAversionisMentis ≠ M.genusActusAmentiaeOrganicae ∧
    M.qualCulpaVisionis.simpliciter .caecitasMentisCulpa ∧
    ¬ M.qualCulpaVisionis.simpliciter .caecitasMentisPoena ∧
    M.qualCulpaVisionis.secundumQuid ratio_SecundumPoena .caecitasMentisPoena ∧
    ¬ M.qualCulpaVisionis.simpliciter .impedimentumOrganicumAmentiae ∧
    M.qualCulpaVisionis.secundumQuid ratio_ExDefectuOrganico .impedimentumOrganicumAmentiae := by
  have hIP3 := hB.1.2.2.1
  have hDoc := hB.2.2.2.2.2.1
  have hNe := (M.ip.bridge_ip_0143_visio_et_cognitio hIP3).1
  refine ⟨hIP3, hDoc.1, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hDoc.2.2.2.2.1,
    hDoc.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.1, ?_,
    hDoc.2.2.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.2.2.2.1,
    hDoc.2.2.2.2.2.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.2.2.2.2.2⟩
  rw [hDoc.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.1]
  exact hNe

/--
@provenance st_id="II-II.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["QuodIntelligitur", "QuoIntelligitur", "Ratio"]
@english_summary "Dulness of sense is a sin distinct from blindness of mind: both oppose the Gift of Understanding, yet blindness wholly deprives spiritual sight whereas dulness is voluntary obtuseness in penetrating through properties and effects (quoIntelligitur) to essences (quodIntelligitur), resolving all three objections directly inside the respondeo (non-bijective)."
-/
theorem thm_II_II_q15_a2 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0143_triplex_principium_visionis_mentis_et_hebetudo ∧
    M.hebetudoSensusOpponiturAcuitatiPenetrandi ∧
    M.caecitasMentisPrivatTotaliterVisum ∧
    M.hebetudoSensusDistinctaACaecitateMentis ∧
    M.utraqueOpponiturDonoIntellectus ∧
    (M.cognitioHebetudo.quodIntelligitur = .essentiaObiecti ∧
     M.cognitioHebetudo.quoIntelligitur = .mediumSigniEtEffectus) ∧
    disputatio_q15_a2 M := by
  have hIP3 := hB.1.2.2.1
  have hDoc := hB.2.2.2.2.2.2.1
  have hBridge := (M.ip.bridge_ip_0143_visio_et_cognitio hIP3).2
    M.cognitioHebetudo (fun x => x = .essentiaObiecti) (fun y => y = .mediumSigniEtEffectus)
    hDoc.2.2.2.2.1 hDoc.2.2.2.2.2
  have hDisp := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP3, hDoc.1, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hBridge, hDisp⟩

/--
@provenance st_id="II-II.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "PerSe", "PerAccidens", "Vitium"]
@english_summary "Because human intellectual perfection requires abstraction from sensible phantasms while vehement tactile pleasures rivet cognitive intentio to corporeal things (perSe vs. perAccidens per IP-0144), lust primarily produces blindness of mind and gluttony produces dulness of sense."
-/
theorem thm_II_II_q15_a3 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0144_abstractio_a_phantasmatibus_et_fixatio_delectationis ∧
    M.perfectioIntellectusExigitAbstractionem ∧
    M.delectatioTactusFixatIntentionem ∧
    M.luxuriaCausatPraecipueCaecitatemMentis ∧
    M.gulaCausatPraecipueHebetudinemSensus ∧
    M.abstinentiaEtCastitasDisponuntAdSapientiam ∧
    M.modusCausalitatisDelectationisCircaMentem = .perSe ∧
    M.modusCausalitatisDelectationisCircaMentem ≠ .perAccidens := by
  have hIP4 := hB.1.2.2.2.1
  have hDoc := hB.2.2.2.2.2.2.2.1
  have hNe := (M.ip.bridge_ip_0144_abstractio_et_causalitas hIP4).1
  refine ⟨hIP4, hDoc.1, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hDoc.2.2.2.2.1, hDoc.2.2.2.2.2, ?_⟩
  rw [hDoc.2.2.2.2.2]
  exact hNe

/--
@provenance st_id="II-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexVetus", "LexNova", "Ratio"]
@english_summary "Every true law presupposes the subject's prior submission to the lawgiver; foundational faith in God is presupposed as primary subjection before legal precepts, while subordinate articles of faith are commanded veiledly in the Old Law and explicitly in the New Law (IP-0145)."
-/
theorem thm_II_II_q16_a1 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia ∧
    M.lexPraesupponitSubiectionemRecipientis ∧
    M.primaSubiectioDeoEstPerFidem ∧
    M.fidesPraeambulaSupponiturAntePraecepta ∧
    M.articuliSubordinatiFideiPraecipiuntur ∧
    M.lexVetusTradiditPraeceptaFideiImplicite ∧
    (M.lexVetus.aCuraCommunitatis ∧ M.lexVetus.estOrdinatioRationis ∧ M.lexVetus.promulgatio) ∧
    (M.lexNova.aCuraCommunitatis ∧ M.lexNova.estOrdinatioRationis ∧ M.lexNova.promulgatio) ∧
    M.lexVetus.praecipit .articuliFideiSubordinati ∧
    ¬ M.lexVetus.praecipit .fidesPraeambulaSubiectionis := by
  have hIP5 := hB.1.2.2.2.2
  have hDoc := hB.2.2.2.2.2.2.2.2.1
  have hLegVetus := (M.ip.bridge_ip_0145_lex_et_paedagogia hIP5).1 M.lexVetus hDoc.2.2.2.2.2.1
  have hLegNova := (M.ip.bridge_ip_0145_lex_et_paedagogia hIP5).1 M.lexNova hDoc.2.2.2.2.2.2.1
  exact ⟨hIP5, hDoc.1, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hDoc.2.2.2.2.1,
    hLegVetus,
    hLegNova,
    hDoc.2.2.2.2.2.2.2.1,
    hDoc.2.2.2.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexVetus", "Determinatio", "ConclusioExPrincipiis", "Conveniens", "Possibile"]
@english_summary "Precepts pertaining to the gifts of knowledge and understanding were fittingly (conveniens, hence possibile) set down in the Old Law to order reception (teaching and learning), use (meditation), and preservation (sensible memorial signs as pedagogical determinatio distinct from deductive conclusions)."
-/
theorem thm_II_II_q16_a2 (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia ∧
    M.ordoModalis.conveniens M.praeceptaScientiaeConvenienterTradita ∧
    M.ordoModalis.possibile M.praeceptaScientiaeConvenienterTradita ∧
    M.praeceptaScientiaeConvenienterTradita ∧
    M.acceptioScientiaePerDoctrinamEtDisciplinam ∧
    M.ususScientiaePerMeditationem ∧
    M.conservatioScientiaePerSignaSensibilia ∧
    M.modusDerivationisSignorumMemorialium = .determinatio ∧
    M.modusDerivationisSignorumMemorialium ≠ .conclusioExPrincipiis ∧
    M.lexVetus.praecipit .praeceptumDocendiEtDiscendi ∧
    M.lexVetus.praecipit .praeceptumMeditandi ∧
    M.lexVetus.praecipit .signumMemorialeSensibile := by
  have hIP5 := hB.1.2.2.2.2
  have hDoc := hB.2.2.2.2.2.2.2.2.2.1
  have hPoss := M.ordoModalis.conv_impl_poss M.praeceptaScientiaeConvenienterTradita hDoc.1
  have hNe := (M.ip.bridge_ip_0145_lex_et_paedagogia hIP5).2
  refine ⟨hIP5, hDoc.1, hPoss, hDoc.2.1, hDoc.2.2.1, hDoc.2.2.2.1, hDoc.2.2.2.2.1,
    hDoc.2.2.2.2.2.1, ?_, hDoc.2.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.2.1, hDoc.2.2.2.2.2.2.2.2⟩
  rw [hDoc.2.2.2.2.2.1]
  exact hNe.symm

/-! ### Explicit Non-Bijective *Disputatio* Verification Theorem (`II-II.q15.a2`) -/

/--
@provenance st_id="II-II.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Non-bijective Disputatio theorem for II-II.q15.a2 certifying 3 OBJ, 1 SC, 0 RES (numResponsiones < numObiectiones), and DirectRespondeo resolution for OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q15_a2_non_bijective
    (M : II_II_Q14_Q16_DeFideState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q15_a2 ∧
    M.numObiectiones id_II_II_q15_a2 = 3 ∧
    M.numSedContra id_II_II_q15_a2 = 1 ∧
    M.numResponsiones id_II_II_q15_a2 = 0 ∧
    M.numResponsiones id_II_II_q15_a2 < M.numObiectiones id_II_II_q15_a2 ∧
    M.directeResponsus id_II_II_q15_a2 1 ∧
    M.directeResponsus id_II_II_q15_a2 2 ∧
    M.directeResponsus id_II_II_q15_a2 3 := by
  have hDisp := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  rcases hDisp with ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

end FormalSumma.Adjudicated.II_II_Q14_Q16_DeFide
