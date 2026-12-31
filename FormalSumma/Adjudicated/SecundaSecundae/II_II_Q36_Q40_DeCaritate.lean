import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q36_Q40_DeCaritate

/-!
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale", "PeccatumVeniale", "Vitium", "Discordia", "Concordia", "Contentio", "InanisGloria", "Schisma", "Infidelitas", "CharacterSacramentalis", "Excommunicatio", "BellumIustum", "AuctoritasPrincipis", "BonumCommune", "Intentio", "Insidiae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Consilium", "Lex", "Ius"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 36-40 (De Caritate: vices opposed to charity — envy, discord, contention, schism, and war), covering all 16 articles, explicit ImplicitPremises (IP-0361..IP-0365) integration without PhysicalCosmology dependence, and many-to-many Disputatio resolution theorems including all 4 non-bijective articles."
-/
namespace FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q36_Q40_DeCaritate

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Kinds of sorrow regarding another's good (`II-II.q36.a1-a2`): envy vs. fear, nemesis, and zeal. -/
inductive SpeciesTristitiaeDeAlienoBono where
  | invidia
  | timorNocumenti
  | nemesis
  | zelusVirtutis
  deriving DecidableEq, Repr

/-- Twofold spiritual power (`II-II.q39.a3`): indelible sacramental order vs. revocable jurisdiction. -/
inductive PotestasSpiritualis where
  | potestasOrdinisSacramentalis
  | potestasIurisdictionis
  deriving DecidableEq, Repr

/-- Canonical locus carrier for sins and powers across `ST II-II, qq. 36-40`. -/
inductive LocusVitiisCaritatis where
  | invidiaUtTristitia
  | discordiaVoluntatis
  | contentioVerborum
  | schismaContraUnitatem
  | infidelitasContraFidem
  | bellumIustumPublicum
  | militiaClericalis
  | insidiaeOccultatio
  | mendaciumVelFraus
  deriving DecidableEq, Repr

/-- Canonical five daughters of envy (*filiae invidiae*, `II-II.q36.a4`). -/
inductive FiliaInvidiae where
  | susurratio
  | detractio
  | exsultatioInAdversis
  | afflictioInProsperis
  | odium
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q36_a1 : ArticulusId := ⟨"II-II.q36.a1"⟩
def id_II_II_q36_a2 : ArticulusId := ⟨"II-II.q36.a2"⟩
def id_II_II_q36_a3 : ArticulusId := ⟨"II-II.q36.a3"⟩
def id_II_II_q36_a4 : ArticulusId := ⟨"II-II.q36.a4"⟩

def id_II_II_q37_a1 : ArticulusId := ⟨"II-II.q37.a1"⟩
def id_II_II_q37_a2 : ArticulusId := ⟨"II-II.q37.a2"⟩

def id_II_II_q38_a1 : ArticulusId := ⟨"II-II.q38.a1"⟩
def id_II_II_q38_a2 : ArticulusId := ⟨"II-II.q38.a2"⟩

def id_II_II_q39_a1 : ArticulusId := ⟨"II-II.q39.a1"⟩
def id_II_II_q39_a2 : ArticulusId := ⟨"II-II.q39.a2"⟩
def id_II_II_q39_a3 : ArticulusId := ⟨"II-II.q39.a3"⟩
def id_II_II_q39_a4 : ArticulusId := ⟨"II-II.q39.a4"⟩

def id_II_II_q40_a1 : ArticulusId := ⟨"II-II.q40.a1"⟩
def id_II_II_q40_a2 : ArticulusId := ⟨"II-II.q40.a2"⟩
def id_II_II_q40_a3 : ArticulusId := ⟨"II-II.q40.a3"⟩
def id_II_II_q40_a4 : ArticulusId := ⟨"II-II.q40.a4"⟩

def ratio_ExImperfectioneActus       : Ratio := ⟨"per accidens ex imperfectione actus"⟩
def ratio_ExCircumstantiaContemptus  : Ratio := ⟨"secundum quid ex contemptu vel scandalo"⟩
def ratio_ExNecessitateSalutis       : Ratio := ⟨"in casu necessitatis ad salutem communem"⟩
def ratio_SecundumOccultationem      : Ratio := ⟨"per occultationem propositi absque mendacio"⟩

/-! ### Canonical Domain State (`II_II_Q36_Q40_DeCaritateState`) -/

/--
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale", "Discordia", "Contentio", "Schisma", "BellumIustum", "BonumCommune"]
@english_summary "Open record state for ST II-II qq. 36-40 unifying explicit ImplicitPremises (IP-0361..IP-0365), Kernel interfaces, doctrinal propositions for all 16 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q36_Q40_DeCaritateState where
  -- Explicit unstated bridge premises (IP-0361..IP-0365; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q36_Q40_DeCaritate

  -- Kernel structural interfaces
  ordoModalis                  : OrdoModalis
  distDiscordiaEtOpinio        : DistinctioReEtRatione LocusVitiisCaritatis
  qualGravitasSchismatis       : QualifiedPred LocusVitiisCaritatis Ratio
  qualBellumInFestis           : QualifiedPred LocusVitiisCaritatis Ratio
  qualInvidiaMortalis          : QualifiedPred LocusVitiisCaritatis Ratio
  lexBelliIusti                : Lex LocusVitiisCaritatis
  actusMoralis                 : GenusActus
  causalitasInvidiae           : CausalitasModus
  ordoSacramentalisSchismatici : OrdoSacramentalis
  causalitasCharacteris        : ModusCausalitatisSacramentalis

  -- Core doctrinal state: Quaestio 36 (De Invidia)
  -- a1: Envy as sorrow over another's good as lessening one's own glory
  invidiaEstTristitiaDeAlienoBono         : Prop
  invidiaEstimatBonumAlienumUtMalumProprium : Prop
  invidiaEstIdemQuodZelusVelNemesis       : Prop
  -- a2: Envy as sin opposed to charity
  invidiaEstPeccatum                      : Prop
  tristitiaExTimoreNocumentiEstInvidia    : Prop
  invidiaOpponiturCaritatiGaudereDeBono   : Prop
  -- a3: Envy as mortal sin ex genere suo
  invidiaExGenereEstPeccatumMortale       : Prop
  invidiaEstSemperPeccatumVenialeTantum   : Prop
  invidiaPotestEsseVenialisExImperfectione : Prop
  -- a4: Envy as capital vice with five daughters
  invidiaEstVitiumCapitale                : Prop
  invidiaNonHabetFilias                   : Prop
  quinqueFiliaeInvidiaeOrdinatae          : FiliaInvidiae → Prop

  -- Core doctrinal state: Quaestio 37 (De Discordia)
  -- a1: Discord as sin opposed to concord
  discordiaEstPeccatum                    : Prop
  discordiaOpponiturConcordiaeVoluntatum  : Prop
  dissensioInOpinionePerAccidensEstDiscordia : Prop
  -- a2: Discord as daughter of vainglory
  discordiaEstFiliaInanisGloria           : Prop
  humilitasFovetConcordiam                : Prop
  discordiaOriturExSolaCaritate           : Prop

  -- Core doctrinal state: Quaestio 38 (De Contentione)
  -- a1: Contention as mortal sin
  contentioEstContrarietasVerborum        : Prop
  contentioContraVeritatemEstMortale      : Prop
  modestaDefensioVeritatisEstPeccatum     : Prop
  -- a2: Contention as daughter of vainglory
  contentioEstFiliaInanisGloria           : Prop
  contentioInanisGloriaePropria           : Prop
  contentioEstFiliaTemperantiae           : Prop

  -- Core doctrinal state: Quaestio 39 (De Schismate)
  -- a1: Schism as special sin
  schismaEstSpecialePeccatum              : Prop
  schismaScinditUnitatemEcclesiae         : Prop
  schismaEstIdemSpecieQuodInfidelitas     : Prop
  -- a2: Gravity of schism vs. unbelief
  infidelitasEstPerSeGraviorSchismate     : Prop
  schismaEstPerSeGraviusInfidelitate      : Prop
  -- a3: Spiritual power of schismatics (sacramental order vs. jurisdiction)
  schismaticiRetinentCharacteremOrdinis   : Prop
  schismaticiAmittuntPotestatemIurisdictionis : Prop
  schismaticiLiciteUtunturPotestateOrdinis : Prop
  -- a4: Punishment of schismatics with excommunication
  schismaticiConveniensPuniunturExcommunicatione : Prop
  excommunicatioRespondetScissioniUnitatis : Prop
  excommunicatioSchismaticorumEstIniqua   : Prop

  -- Core doctrinal state: Quaestio 40 (De Bello)
  -- a1: Lawfulness of war under three conditions
  aliquodBellumEstLiciteIustum            : Prop
  omneBellumEstSemperPeccatum             : Prop
  requiriturAuctoritasPrincipis           : Prop
  requiriturCausaIusta                    : Prop
  requiriturIntentioRectaAdPacem          : Prop
  -- a2: Unlawfulness of fighting for clerics and bishops
  clericisEtEpiscopisEstIllicitumBellare  : Prop
  clericisEstLiciteBellarePropriaManu     : Prop
  clericiPossuntSpiritualiterConsulere    : Prop
  -- a3: Lawfulness of ambushes (concealment vs. falsehood)
  insidiaePerOccultationemSuntLicitae     : Prop
  mendaciumVelFallereFidemEstLicitum      : Prop
  -- a4: Lawfulness of fighting on holy days under necessity
  bellumInFestisLicitumExNecessitate      : Prop
  bellumInFestisLicitumSineNecessitate    : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 16 Articles) -/

def disputatio_q36_a1 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q36_a1 = 4 ∧
  M.numSedContra id_II_II_q36_a1 = 1 ∧
  M.numResponsiones id_II_II_q36_a1 = 4 ∧
  M.resolvit id_II_II_q36_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q36_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q36_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q36_a1 4 4 .refutedPremise

def disputatio_q36_a2 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q36_a2 = 4 ∧
  M.numSedContra id_II_II_q36_a2 = 1 ∧
  M.numResponsiones id_II_II_q36_a2 = 4 ∧
  M.resolvit id_II_II_q36_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q36_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q36_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q36_a2 4 4 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q36.a3` (3 OBJ, 1 SC, 2 RES; `RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`, `DirectResp: OBJ_2`). -/
def disputatio_q36_a3 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q36_a3 ∧
  M.numObiectiones id_II_II_q36_a3 = 3 ∧
  M.numSedContra id_II_II_q36_a3 = 1 ∧
  M.numResponsiones id_II_II_q36_a3 = 2 ∧
  M.directeResponsus id_II_II_q36_a3 2 ∧
  M.resolvit id_II_II_q36_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q36_a3 2 3 .refutedPremise

def disputatio_q36_a4 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q36_a4 = 3 ∧
  M.numSedContra id_II_II_q36_a4 = 1 ∧
  M.numResponsiones id_II_II_q36_a4 = 3 ∧
  M.resolvit id_II_II_q36_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q36_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q36_a4 3 3 .distinguishedSecundumQuid

def disputatio_q37_a1 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q37_a1 = 3 ∧
  M.numSedContra id_II_II_q37_a1 = 1 ∧
  M.numResponsiones id_II_II_q37_a1 = 3 ∧
  M.resolvit id_II_II_q37_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q37_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q37_a1 3 3 .distinguishedSecundumQuid

def disputatio_q37_a2 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q37_a2 = 3 ∧
  M.numSedContra id_II_II_q37_a2 = 1 ∧
  M.numResponsiones id_II_II_q37_a2 = 3 ∧
  M.resolvit id_II_II_q37_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q37_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q37_a2 3 3 .distinguishedSecundumQuid

def disputatio_q38_a1 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q38_a1 = 4 ∧
  M.numSedContra id_II_II_q38_a1 = 1 ∧
  M.numResponsiones id_II_II_q38_a1 = 4 ∧
  M.resolvit id_II_II_q38_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q38_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q38_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q38_a1 4 4 .refutedPremise

def disputatio_q38_a2 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q38_a2 = 3 ∧
  M.numSedContra id_II_II_q38_a2 = 1 ∧
  M.numResponsiones id_II_II_q38_a2 = 3 ∧
  M.resolvit id_II_II_q38_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q38_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q38_a2 3 3 .distinguishedSecundumQuid

def disputatio_q39_a1 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q39_a1 = 3 ∧
  M.numSedContra id_II_II_q39_a1 = 1 ∧
  M.numResponsiones id_II_II_q39_a1 = 3 ∧
  M.resolvit id_II_II_q39_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q39_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q39_a1 3 3 .distinguishedSecundumQuid

def disputatio_q39_a2 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q39_a2 = 3 ∧
  M.numSedContra id_II_II_q39_a2 = 1 ∧
  M.numResponsiones id_II_II_q39_a2 = 3 ∧
  M.resolvit id_II_II_q39_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q39_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q39_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q39.a3` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q39_a3 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q39_a3 ∧
  M.numObiectiones id_II_II_q39_a3 = 3 ∧
  M.numSedContra id_II_II_q39_a3 = 1 ∧
  M.numResponsiones id_II_II_q39_a3 = 0 ∧
  M.directeResponsus id_II_II_q39_a3 1 ∧
  M.directeResponsus id_II_II_q39_a3 2 ∧
  M.directeResponsus id_II_II_q39_a3 3

def disputatio_q39_a4 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q39_a4 = 3 ∧
  M.numSedContra id_II_II_q39_a4 = 1 ∧
  M.numResponsiones id_II_II_q39_a4 = 3 ∧
  M.resolvit id_II_II_q39_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q39_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q39_a4 3 3 .refutedPremise

def disputatio_q40_a1 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q40_a1 = 4 ∧
  M.numSedContra id_II_II_q40_a1 = 1 ∧
  M.numResponsiones id_II_II_q40_a1 = 4 ∧
  M.resolvit id_II_II_q40_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q40_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q40_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q40_a1 4 4 .refutedPremise

def disputatio_q40_a2 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q40_a2 = 4 ∧
  M.numSedContra id_II_II_q40_a2 = 1 ∧
  M.numResponsiones id_II_II_q40_a2 = 4 ∧
  M.resolvit id_II_II_q40_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q40_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q40_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q40_a2 4 4 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q40.a3` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q40_a3 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q40_a3 ∧
  M.numObiectiones id_II_II_q40_a3 = 3 ∧
  M.numSedContra id_II_II_q40_a3 = 1 ∧
  M.numResponsiones id_II_II_q40_a3 = 0 ∧
  M.directeResponsus id_II_II_q40_a3 1 ∧
  M.directeResponsus id_II_II_q40_a3 2 ∧
  M.directeResponsus id_II_II_q40_a3 3

/-- Non-bijective Disputatio predicate for `II-II.q40.a4` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q40_a4 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q40_a4 ∧
  M.numObiectiones id_II_II_q40_a4 = 3 ∧
  M.numSedContra id_II_II_q40_a4 = 1 ∧
  M.numResponsiones id_II_II_q40_a4 = 0 ∧
  M.directeResponsus id_II_II_q40_a4 1 ∧
  M.directeResponsus id_II_II_q40_a4 2 ∧
  M.directeResponsus id_II_II_q40_a4 3

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-0361..IP-0365 conjunction for `II_II_Q36_Q40_DeCaritate`. -/
def body_implicit_premises (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.ip.ip_0361_obiectum_invidiae_et_vitium_capitale ∧
  M.ip.ip_0362_specification_concordiae_et_contentionis ∧
  M.ip.ip_0363_unitas_ecclesiae_et_ordo_gravitatis ∧
  M.ip.ip_0364_potestas_ordinis_iurisdictionis_et_poena ∧
  M.ip.ip_0365_auctoritas_belli_iusti_et_officia

/-- Core doctrinal conjunction for `ST II-II, q. 36` (aa. 1-4: De Invidia). -/
def body_q36 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  -- q36.a1: Envy is sorrow over another's good apprehended as lessening one's own glory
  (M.invidiaEstTristitiaDeAlienoBono ∧
   M.invidiaEstimatBonumAlienumUtMalumProprium ∧
   ¬ M.invidiaEstIdemQuodZelusVelNemesis) ∧
  -- q36.a2: Envy is a sin directly opposed to charity
  (M.invidiaEstPeccatum ∧
   ¬ M.tristitiaExTimoreNocumentiEstInvidia ∧
   M.invidiaOpponiturCaritatiGaudereDeBono) ∧
  -- q36.a3: Envy is ex genere suo a mortal sin; venial only per accidens by imperfection of act
  (M.invidiaExGenereEstPeccatumMortale ∧
   ¬ M.invidiaEstSemperPeccatumVenialeTantum ∧
   M.invidiaPotestEsseVenialisExImperfectione ∧
   M.causalitasInvidiae = .perSe ∧
   M.actusMoralis = .actusHumanus ∧
   M.qualInvidiaMortalis.simpliciter .invidiaUtTristitia ∧
   M.qualInvidiaMortalis.secundumQuid ratio_ExImperfectioneActus .invidiaUtTristitia) ∧
  -- q36.a4: Envy is a capital vice generating five daughters
  (M.invidiaEstVitiumCapitale ∧
   ¬ M.invidiaNonHabetFilias ∧
   M.quinqueFiliaeInvidiaeOrdinatae .susurratio ∧
   M.quinqueFiliaeInvidiaeOrdinatae .detractio ∧
   M.quinqueFiliaeInvidiaeOrdinatae .exsultatioInAdversis ∧
   M.quinqueFiliaeInvidiaeOrdinatae .afflictioInProsperis ∧
   M.quinqueFiliaeInvidiaeOrdinatae .odium)

/-- Core doctrinal conjunction for `ST II-II, qq. 37-38` (De Discordia et Contentione). -/
def body_q37_q38 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  -- q37.a1: Discord is a sin opposed to concord of wills (distinct from accidental opinion difference)
  (M.discordiaEstPeccatum ∧
   M.discordiaOpponiturConcordiaeVoluntatum ∧
   ¬ M.dissensioInOpinionePerAccidensEstDiscordia ∧
   ¬ M.distDiscordiaEtOpinio.idemRe .discordiaVoluntatis .contentioVerborum ∧
   M.distDiscordiaEtOpinio.differensRatione .discordiaVoluntatis .contentioVerborum) ∧
  -- q37.a2: Discord is a daughter of vainglory; humility fosters concord
  (M.discordiaEstFiliaInanisGloria ∧
   M.humilitasFovetConcordiam ∧
   ¬ M.discordiaOriturExSolaCaritate) ∧
  -- q38.a1: Contention is contrariety of speech; mortal when opposing truth or charity
  (M.contentioEstContrarietasVerborum ∧
   M.contentioContraVeritatemEstMortale ∧
   ¬ M.modestaDefensioVeritatisEstPeccatum) ∧
  -- q38.a2: Contention is a daughter of vainglory
  (M.contentioEstFiliaInanisGloria ∧
   M.contentioInanisGloriaePropria ∧
   ¬ M.contentioEstFiliaTemperantiae)

/-- Core doctrinal conjunction for `ST II-II, q. 39` (aa. 1-4: De Schismate). -/
def body_q39 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  -- q39.a1: Schism is a special sin severing ecclesiastical unity
  (M.schismaEstSpecialePeccatum ∧
   M.schismaScinditUnitatemEcclesiae ∧
   ¬ M.schismaEstIdemSpecieQuodInfidelitas) ∧
  -- q39.a2: Unbelief is per se graver than schism; schism only secundum quid
  (M.infidelitasEstPerSeGraviorSchismate ∧
   ¬ M.schismaEstPerSeGraviusInfidelitate ∧
   ¬ M.qualGravitasSchismatis.simpliciter .schismaContraUnitatem ∧
   M.qualGravitasSchismatis.secundumQuid ratio_ExCircumstantiaContemptus .schismaContraUnitatem) ∧
  -- q39.a3: Schismatics retain indelible order character (used illicitly) and lose jurisdiction
  (M.schismaticiRetinentCharacteremOrdinis ∧
   M.schismaticiAmittuntPotestatemIurisdictionis ∧
   ¬ M.schismaticiLiciteUtunturPotestateOrdinis ∧
   M.ordoSacramentalisSchismatici = .presbyter ∧
   M.causalitasCharacteris = .causaInstrumentalis) ∧
  -- q39.a4: Schismatics are fittingly punished with excommunication
  (M.ordoModalis.conveniens M.schismaticiConveniensPuniunturExcommunicatione ∧
   M.schismaticiConveniensPuniunturExcommunicatione ∧
   M.excommunicatioRespondetScissioniUnitatis ∧
   ¬ M.excommunicatioSchismaticorumEstIniqua)

/-- Core doctrinal conjunction for `ST II-II, q. 40` (aa. 1-4: De Bello). -/
def body_q40 (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  -- q40.a1: Just war requires legitimate public authority, just cause, and right intention
  (M.aliquodBellumEstLiciteIustum ∧
   ¬ M.omneBellumEstSemperPeccatum ∧
   M.requiriturAuctoritasPrincipis ∧
   M.requiriturCausaIusta ∧
   M.requiriturIntentioRectaAdPacem ∧
   estLexVera M.lexBelliIusti ∧
   M.lexBelliIusti.praecipit .bellumIustumPublicum) ∧
  -- q40.a2: Clerics and bishops may not fight personally, though they may counsel spiritually
  (M.clericisEtEpiscopisEstIllicitumBellare ∧
   ¬ M.clericisEstLiciteBellarePropriaManu ∧
   M.clericiPossuntSpiritualiterConsulere) ∧
  -- q40.a3: Ambushes by prudent concealment are lawful; falsehood and breaking faith are unlawful
  (M.insidiaePerOccultationemSuntLicitae ∧
   ¬ M.mendaciumVelFallereFidemEstLicitum ∧
   M.ordoModalis.possibile M.insidiaePerOccultationemSuntLicitae) ∧
  -- q40.a4: Fighting on holy days is lawful only under necessity for common salvation
  (M.bellumInFestisLicitumExNecessitate ∧
   ¬ M.bellumInFestisLicitumSineNecessitate ∧
   ¬ M.qualBellumInFestis.simpliciter .bellumIustumPublicum ∧
   M.qualBellumInFestis.secundumQuid ratio_ExNecessitateSalutis .bellumIustumPublicum ∧
   M.ordoModalis.necessariumExSuppositione M.bellumInFestisLicitumExNecessitate)

/-- Conjunction of all 16 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  disputatio_q36_a1 M ∧ disputatio_q36_a2 M ∧ disputatio_q36_a3 M ∧ disputatio_q36_a4 M ∧
  disputatio_q37_a1 M ∧ disputatio_q37_a2 M ∧
  disputatio_q38_a1 M ∧ disputatio_q38_a2 M ∧
  disputatio_q39_a1 M ∧ disputatio_q39_a2 M ∧ disputatio_q39_a3 M ∧ disputatio_q39_a4 M ∧
  disputatio_q40_a1 M ∧ disputatio_q40_a2 M ∧ disputatio_q40_a3 M ∧ disputatio_q40_a4 M

/--
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Discordia", "Contentio", "Schisma", "BellumIustum", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 36-40, explicitly integrating ImplicitPremises IP-0361..IP-0365 and all 16 Disputatio graphs (including 4 non-bijective articles) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  body_implicit_premises M ∧
  body_q36 M ∧
  body_q37_q38 M ∧
  body_q39 M ∧
  body_q40 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 16 Articles) -/

/--
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia"]
@english_summary "Envy is a kind of sorrow over another's good insofar as it is apprehended as a diminution of one's own glory or excellence (IP-0361), distinct from nemesis and zeal."
-/
theorem thm_II_II_q36_a1 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0361_obiectum_invidiae_et_vitium_capitale ∧
    M.invidiaEstTristitiaDeAlienoBono ∧
    M.invidiaEstimatBonumAlienumUtMalumProprium ∧
    ¬ M.invidiaEstIdemQuodZelusVelNemesis ∧
    SpeciesTristitiaeDeAlienoBono.invidia ≠ SpeciesTristitiaeDeAlienoBono.zelusVirtutis := by
  refine ⟨hB.1.1, hB.2.1.1.1, hB.2.1.1.2.1, hB.2.1.1.2.2, ?_⟩
  decide

/--
@provenance st_id="II-II.q36.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale"]
@english_summary "Envy is a sin because grieving over a neighbor's good as lessening one's own glory directly opposes charity's rejoicing in the neighbor's good (IP-0361)."
-/
theorem thm_II_II_q36_a2 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0361_obiectum_invidiae_et_vitium_capitale ∧
    M.invidiaEstPeccatum ∧
    ¬ M.tristitiaExTimoreNocumentiEstInvidia ∧
    M.invidiaOpponiturCaritatiGaudereDeBono := by
  exact ⟨hB.1.1, hB.2.1.2.1.1, hB.2.1.2.1.2.1, hB.2.1.2.1.2.2⟩

/--
@provenance st_id="II-II.q36.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Envy is ex genere suo a mortal sin because it directly opposes charity, becoming venial only per accidens from imperfection of the act (IP-0361)."
-/
theorem thm_II_II_q36_a3 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0361_obiectum_invidiae_et_vitium_capitale ∧
    M.invidiaExGenereEstPeccatumMortale ∧
    ¬ M.invidiaEstSemperPeccatumVenialeTantum ∧
    M.invidiaPotestEsseVenialisExImperfectione ∧
    M.causalitasInvidiae = .perSe ∧
    M.actusMoralis = .actusHumanus ∧
    M.qualInvidiaMortalis.simpliciter .invidiaUtTristitia ∧
    M.qualInvidiaMortalis.secundumQuid ratio_ExImperfectioneActus .invidiaUtTristitia ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  refine ⟨hB.1.1, hB.2.1.2.2.1.1, hB.2.1.2.2.1.2.1, hB.2.1.2.2.1.2.2.1,
          hB.2.1.2.2.1.2.2.2.1, hB.2.1.2.2.1.2.2.2.2.1,
          hB.2.1.2.2.1.2.2.2.2.2.1, hB.2.1.2.2.1.2.2.2.2.2.2, ?_⟩
  exact (M.ip.bridge_ip_0361_causalitas_et_actus hB.1.1).1

/--
@provenance st_id="II-II.q36.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Vitium", "Tristitia"]
@english_summary "Envy is a capital vice giving rise to five ordered daughters: tale-bearing (susurratio), detraction (detractio), exultation in adversity, affliction in prosperity, and hatred (IP-0361)."
-/
theorem thm_II_II_q36_a4 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0361_obiectum_invidiae_et_vitium_capitale ∧
    M.invidiaEstVitiumCapitale ∧
    ¬ M.invidiaNonHabetFilias ∧
    M.quinqueFiliaeInvidiaeOrdinatae .susurratio ∧
    M.quinqueFiliaeInvidiaeOrdinatae .detractio ∧
    M.quinqueFiliaeInvidiaeOrdinatae .exsultatioInAdversis ∧
    M.quinqueFiliaeInvidiaeOrdinatae .afflictioInProsperis ∧
    M.quinqueFiliaeInvidiaeOrdinatae .odium := by
  exact ⟨hB.1.1, hB.2.1.2.2.2.1, hB.2.1.2.2.2.2.1,
         hB.2.1.2.2.2.2.2.1, hB.2.1.2.2.2.2.2.2.1,
         hB.2.1.2.2.2.2.2.2.2.1, hB.2.1.2.2.2.2.2.2.2.2.1,
         hB.2.1.2.2.2.2.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Discordia", "Concordia", "PerAccidens", "DifferensRatione"]
@english_summary "Discord is a sin opposed to the union of wills in divine and neighborly good (concordia), distinct from accidental disagreement in speculative opinion (IP-0362)."
-/
theorem thm_II_II_q37_a1 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0362_specification_concordiae_et_contentionis ∧
    M.discordiaEstPeccatum ∧
    M.discordiaOpponiturConcordiaeVoluntatum ∧
    ¬ M.dissensioInOpinionePerAccidensEstDiscordia ∧
    ¬ M.distDiscordiaEtOpinio.idemRe .discordiaVoluntatis .contentioVerborum ∧
    M.distDiscordiaEtOpinio.differensRatione .discordiaVoluntatis .contentioVerborum := by
  exact ⟨hB.1.2.1, hB.2.2.1.1.1, hB.2.2.1.1.2.1, hB.2.2.1.1.2.2.1,
         hB.2.2.1.1.2.2.2.1, hB.2.2.1.1.2.2.2.2⟩

/--
@provenance st_id="II-II.q37.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Discordia", "Concordia", "InanisGloria"]
@english_summary "Discord is a daughter of vainglory because seeking empty preeminence makes each person cling obstinately to his own will rather than yielding in humility (IP-0362)."
-/
theorem thm_II_II_q37_a2 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0362_specification_concordiae_et_contentionis ∧
    M.discordiaEstFiliaInanisGloria ∧
    M.humilitasFovetConcordiam ∧
    ¬ M.discordiaOriturExSolaCaritate := by
  exact ⟨hB.1.2.1, hB.2.2.1.2.1.1, hB.2.2.1.2.1.2.1, hB.2.2.1.2.1.2.2⟩

/--
@provenance st_id="II-II.q38.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Contentio", "PeccatumMortale", "Intentio"]
@english_summary "Contention is contrariety of speech and is a mortal sin when it inordinately impugns truth or charity, whereas modest defense of truth is blameless (IP-0362)."
-/
theorem thm_II_II_q38_a1 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0362_specification_concordiae_et_contentionis ∧
    M.contentioEstContrarietasVerborum ∧
    M.contentioContraVeritatemEstMortale ∧
    ¬ M.modestaDefensioVeritatisEstPeccatum := by
  exact ⟨hB.1.2.1, hB.2.2.1.2.2.1.1, hB.2.2.1.2.2.1.2.1, hB.2.2.1.2.2.1.2.2⟩

/--
@provenance st_id="II-II.q38.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Contentio", "InanisGloria", "Discordia"]
@english_summary "Contention, like discord, is a daughter of vainglory insofar as pride in speech moves a person to oppose his neighbor out of desire for empty glory (IP-0362)."
-/
theorem thm_II_II_q38_a2 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0362_specification_concordiae_et_contentionis ∧
    M.contentioEstFiliaInanisGloria ∧
    M.contentioInanisGloriaePropria ∧
    ¬ M.contentioEstFiliaTemperantiae := by
  exact ⟨hB.1.2.1, hB.2.2.1.2.2.2.1, hB.2.2.1.2.2.2.2.1, hB.2.2.1.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q39.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Schisma", "Infidelitas", "PeccatumMortale"]
@english_summary "Schism is a special sin because it directly intends to sever the ecclesiastical unity of charity under one spiritual Head, distinct in species from unbelief (IP-0363)."
-/
theorem thm_II_II_q39_a1 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0363_unitas_ecclesiae_et_ordo_gravitatis ∧
    M.schismaEstSpecialePeccatum ∧
    M.schismaScinditUnitatemEcclesiae ∧
    ¬ M.schismaEstIdemSpecieQuodInfidelitas := by
  exact ⟨hB.1.2.2.1, hB.2.2.2.1.1.1, hB.2.2.2.1.1.2.1, hB.2.2.2.1.1.2.2⟩

/--
@provenance st_id="II-II.q39.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Schisma", "Infidelitas", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Unbelief is per se and simpliciter graver than schism because it turns directly away from God as First Truth, while schism can be graver only secundum quid by circumstance (IP-0363)."
-/
theorem thm_II_II_q39_a2 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0363_unitas_ecclesiae_et_ordo_gravitatis ∧
    M.infidelitasEstPerSeGraviorSchismate ∧
    ¬ M.schismaEstPerSeGraviusInfidelitate ∧
    ¬ M.qualGravitasSchismatis.simpliciter .schismaContraUnitatem ∧
    M.qualGravitasSchismatis.secundumQuid ratio_ExCircumstantiaContemptus .schismaContraUnitatem := by
  refine ⟨hB.1.2.2.1, hB.2.2.2.1.2.1.1, hB.2.2.2.1.2.1.2.1, ?_⟩
  exact M.ip.bridge_ip_0363_gravitas_simpliciter_secundum_quid hB.1.2.2.1
    M.qualGravitasSchismatis .schismaContraUnitatem ratio_ExCircumstantiaContemptus
    hB.2.2.2.1.2.1.2.2.1 hB.2.2.2.1.2.1.2.2.2

/--
@provenance st_id="II-II.q39.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Schisma", "CharacterSacramentalis"]
@english_summary "Schismatics retain the indelible sacramental power of order (though using it illicitly) while losing the revocable power of jurisdiction upon severing Church unity (IP-0364)."
-/
theorem thm_II_II_q39_a3 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0364_potestas_ordinis_iurisdictionis_et_poena ∧
    M.schismaticiRetinentCharacteremOrdinis ∧
    M.schismaticiAmittuntPotestatemIurisdictionis ∧
    ¬ M.schismaticiLiciteUtunturPotestateOrdinis ∧
    M.ordoSacramentalisSchismatici = .presbyter ∧
    M.causalitasCharacteris = .causaInstrumentalis ∧
    (PotestasSpiritualis.potestasOrdinisSacramentalis ≠ PotestasSpiritualis.potestasIurisdictionis) := by
  refine ⟨hB.1.2.2.2.1, hB.2.2.2.1.2.2.1.1, hB.2.2.2.1.2.2.1.2.1,
          hB.2.2.2.1.2.2.1.2.2.1, hB.2.2.2.1.2.2.1.2.2.2.1,
          hB.2.2.2.1.2.2.1.2.2.2.2, ?_⟩
  decide

/--
@provenance st_id="II-II.q39.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Schisma", "Excommunicatio", "Conveniens"]
@english_summary "Schismatics are fittingly (conveniens) punished with excommunication by retributive proportion because they voluntarily cut themselves off from Church unity (IP-0364)."
-/
theorem thm_II_II_q39_a4 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0364_potestas_ordinis_iurisdictionis_et_poena ∧
    M.ordoModalis.conveniens M.schismaticiConveniensPuniunturExcommunicatione ∧
    M.ordoModalis.possibile M.schismaticiConveniensPuniunturExcommunicatione ∧
    M.schismaticiConveniensPuniunturExcommunicatione ∧
    M.excommunicatioRespondetScissioniUnitatis ∧
    ¬ M.excommunicatioSchismaticorumEstIniqua := by
  refine ⟨hB.1.2.2.2.1, hB.2.2.2.1.2.2.2.1,
          M.ordoModalis.conv_impl_poss _ hB.2.2.2.1.2.2.2.1,
          hB.2.2.2.1.2.2.2.2.1, hB.2.2.2.1.2.2.2.2.2.1,
          hB.2.2.2.1.2.2.2.2.2.2⟩

/--
@provenance st_id="II-II.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BellumIustum", "AuctoritasPrincipis", "BonumCommune", "Intentio", "Lex"]
@english_summary "Not all war is sinful: a just war requires legitimate public authority (estLexVera caring for the common good), a just cause, and a right intention directed toward peace (IP-0365)."
-/
theorem thm_II_II_q40_a1 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0365_auctoritas_belli_iusti_et_officia ∧
    M.aliquodBellumEstLiciteIustum ∧
    ¬ M.omneBellumEstSemperPeccatum ∧
    M.requiriturAuctoritasPrincipis ∧
    M.requiriturCausaIusta ∧
    M.requiriturIntentioRectaAdPacem ∧
    M.lexBelliIusti.aCuraCommunitatis ∧
    M.lexBelliIusti.adBonumCommune ∧
    M.lexBelliIusti.praecipit .bellumIustumPublicum := by
  rcases hB.2.2.2.2.1 with ⟨⟨h1, h2, h3, h4, h5, h6, h7⟩, _⟩
  have hLex := (M.ip.bridge_ip_0365_lex_et_modalitas_belli hB.1.2.2.2.2).1
    M.lexBelliIusti h6
  exact ⟨hB.1.2.2.2.2, h1, h2, h3, h4, h5, hLex.1, hLex.2, h7⟩

/--
@provenance st_id="II-II.q40.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BellumIustum", "Consilium", "BonumCommune"]
@english_summary "Clerics and bishops may not engage in military fighting with bloodshed because it is incompatible with sacred ministry, though they may offer spiritual counsel in a just war (IP-0365)."
-/
theorem thm_II_II_q40_a2 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0365_auctoritas_belli_iusti_et_officia ∧
    M.clericisEtEpiscopisEstIllicitumBellare ∧
    ¬ M.clericisEstLiciteBellarePropriaManu ∧
    M.clericiPossuntSpiritualiterConsulere := by
  rcases hB.2.2.2.2.1 with ⟨_, ⟨h1, h2, h3⟩, _⟩
  exact ⟨hB.1.2.2.2.2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q40.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Insidiae", "BellumIustum"]
@english_summary "Non-bijective Disputatio theorem for II-II.q40.a3: ambushes in a just war are lawful insofar as one prudently conceals plans from the enemy, whereas active falsehood or breaking sworn faith remains unlawful (IP-0365)."
-/
theorem thm_II_II_q40_a3 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0365_auctoritas_belli_iusti_et_officia ∧
    M.insidiaePerOccultationemSuntLicitae ∧
    ¬ M.mendaciumVelFallereFidemEstLicitum ∧
    M.ordoModalis.possibile M.insidiaePerOccultationemSuntLicitae := by
  rcases hB.2.2.2.2.1 with ⟨_, _, ⟨h1, h2, h3⟩, _⟩
  exact ⟨hB.1.2.2.2.2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BellumIustum", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Fighting on holy days is unlawful simpliciter but lawful secundum quid under necessity for the preservation of life and the common good (IP-0365)."
-/
theorem thm_II_II_q40_a4 (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0365_auctoritas_belli_iusti_et_officia ∧
    M.bellumInFestisLicitumExNecessitate ∧
    ¬ M.bellumInFestisLicitumSineNecessitate ∧
    ¬ M.qualBellumInFestis.simpliciter .bellumIustumPublicum ∧
    M.qualBellumInFestis.secundumQuid ratio_ExNecessitateSalutis .bellumIustumPublicum ∧
    M.ordoModalis.possibile M.bellumInFestisLicitumExNecessitate := by
  rcases hB.2.2.2.2.1 with ⟨_, _, _, ⟨h1, h2, h3, h4, h5⟩⟩
  refine ⟨hB.1.2.2.2.2, h1, h2, h3, h4, ?_⟩
  exact (M.ip.bridge_ip_0365_lex_et_modalitas_belli hB.1.2.2.2.2).2
    M.ordoModalis M.bellumInFestisLicitumExNecessitate h5

/-! ### Non-Bijective *Disputatio* Landmark Theorems (All 4 Flagged Articles) -/

/--
@provenance st_id="II-II.q36.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "PeccatumMortale"]
@english_summary "Non-bijective Disputatio theorem for II-II.q36.a3 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_2, RES_1->OBJ_1, and RES_2->OBJ_3."
-/
theorem disputatio_II_II_q36_a3_non_bijective
    (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q36_a3 ∧
    M.numObiectiones id_II_II_q36_a3 = 3 ∧
    M.numResponsiones id_II_II_q36_a3 = 2 ∧
    M.numResponsiones id_II_II_q36_a3 < M.numObiectiones id_II_II_q36_a3 ∧
    M.directeResponsus id_II_II_q36_a3 2 ∧
    M.resolvit id_II_II_q36_a3 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q36_a3 2 3 .refutedPremise := by
  rcases hB.2.2.2.2.2 with ⟨_, _, ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩, _⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q39.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Schisma", "CharacterSacramentalis"]
@english_summary "Non-bijective Disputatio theorem for II-II.q39.a3 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q39_a3_non_bijective
    (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q39_a3 ∧
    M.numObiectiones id_II_II_q39_a3 = 3 ∧
    M.numResponsiones id_II_II_q39_a3 = 0 ∧
    M.directeResponsus id_II_II_q39_a3 1 ∧
    M.directeResponsus id_II_II_q39_a3 2 ∧
    M.directeResponsus id_II_II_q39_a3 3 := by
  rcases hB.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩, _⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q40.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Insidiae", "BellumIustum"]
@english_summary "Non-bijective Disputatio theorem for II-II.q40.a3 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q40_a3_non_bijective
    (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q40_a3 ∧
    M.numObiectiones id_II_II_q40_a3 = 3 ∧
    M.numResponsiones id_II_II_q40_a3 = 0 ∧
    M.directeResponsus id_II_II_q40_a3 1 ∧
    M.directeResponsus id_II_II_q40_a3 2 ∧
    M.directeResponsus id_II_II_q40_a3 3 := by
  rcases hB.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩, _⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BellumIustum", "BonumCommune"]
@english_summary "Non-bijective Disputatio theorem for II-II.q40.a4 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q40_a4_non_bijective
    (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q40_a4 ∧
    M.numObiectiones id_II_II_q40_a4 = 3 ∧
    M.numResponsiones id_II_II_q40_a4 = 0 ∧
    M.directeResponsus id_II_II_q40_a4 1 ∧
    M.directeResponsus id_II_II_q40_a4 2 ∧
    M.directeResponsus id_II_II_q40_a4 3 := by
  rcases hB.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Schisma", "Insidiae", "BellumIustum"]
@english_summary "Summary theorem certifying all 4 non-bijective Disputatio articles across II_II_Q36_Q40_DeCaritate (q36.a3, q39.a3, q40.a3, q40.a4)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q36_Q40_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q36_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q39_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q40_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q40_a4 := by
  exact ⟨(disputatio_II_II_q36_a3_non_bijective M hB).1,
         (disputatio_II_II_q39_a3_non_bijective M hB).1,
         (disputatio_II_II_q40_a3_non_bijective M hB).1,
         (disputatio_II_II_q40_a4_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical Ω₀ witness satisfying `RespondeoBody` for Verifier instantiation and mutant flipping. -/
private def canonicalWitness : II_II_Q36_Q40_DeCaritateState where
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
  distDiscordiaEtOpinio := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualGravitasSchismatis := {
    simpliciter := fun x => x = .infidelitasContraFidem
    secundumQuid := fun r x =>
      r = ratio_ExCircumstantiaContemptus ∧ x = .schismaContraUnitatem
  }
  qualBellumInFestis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ExNecessitateSalutis ∧ x = .bellumIustumPublicum
  }
  qualInvidiaMortalis := {
    simpliciter := fun x => x = .invidiaUtTristitia
    secundumQuid := fun r x =>
      r = ratio_ExImperfectioneActus ∧ x = .invidiaUtTristitia
  }
  lexBelliIusti := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .bellumIustumPublicum
  }
  actusMoralis := .actusHumanus
  causalitasInvidiae := .perSe
  ordoSacramentalisSchismatici := .presbyter
  causalitasCharacteris := .causaInstrumentalis
  invidiaEstTristitiaDeAlienoBono := True
  invidiaEstimatBonumAlienumUtMalumProprium := True
  invidiaEstIdemQuodZelusVelNemesis := False
  invidiaEstPeccatum := True
  tristitiaExTimoreNocumentiEstInvidia := False
  invidiaOpponiturCaritatiGaudereDeBono := True
  invidiaExGenereEstPeccatumMortale := True
  invidiaEstSemperPeccatumVenialeTantum := False
  invidiaPotestEsseVenialisExImperfectione := True
  invidiaEstVitiumCapitale := True
  invidiaNonHabetFilias := False
  quinqueFiliaeInvidiaeOrdinatae := fun _ => True
  discordiaEstPeccatum := True
  discordiaOpponiturConcordiaeVoluntatum := True
  dissensioInOpinionePerAccidensEstDiscordia := False
  discordiaEstFiliaInanisGloria := True
  humilitasFovetConcordiam := True
  discordiaOriturExSolaCaritate := False
  contentioEstContrarietasVerborum := True
  contentioContraVeritatemEstMortale := True
  modestaDefensioVeritatisEstPeccatum := False
  contentioEstFiliaInanisGloria := True
  contentioInanisGloriaePropria := True
  contentioEstFiliaTemperantiae := False
  schismaEstSpecialePeccatum := True
  schismaScinditUnitatemEcclesiae := True
  schismaEstIdemSpecieQuodInfidelitas := False
  infidelitasEstPerSeGraviorSchismate := True
  schismaEstPerSeGraviusInfidelitate := False
  schismaticiRetinentCharacteremOrdinis := True
  schismaticiAmittuntPotestatemIurisdictionis := True
  schismaticiLiciteUtunturPotestateOrdinis := False
  schismaticiConveniensPuniunturExcommunicatione := True
  excommunicatioRespondetScissioniUnitatis := True
  excommunicatioSchismaticorumEstIniqua := False
  aliquodBellumEstLiciteIustum := True
  omneBellumEstSemperPeccatum := False
  requiriturAuctoritasPrincipis := True
  requiriturCausaIusta := True
  requiriturIntentioRectaAdPacem := True
  clericisEtEpiscopisEstIllicitumBellare := True
  clericisEstLiciteBellarePropriaManu := False
  clericiPossuntSpiritualiterConsulere := True
  insidiaePerOccultationemSuntLicitae := True
  mendaciumVelFallereFidemEstLicitum := False
  bellumInFestisLicitumExNecessitate := True
  bellumInFestisLicitumSineNecessitate := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q36_a1 ∨ aid = id_II_II_q36_a2 ∨ aid = id_II_II_q38_a1 ∨
       aid = id_II_II_q40_a1 ∨ aid = id_II_II_q40_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q36_a1 ∨ aid = id_II_II_q36_a2 ∨ aid = id_II_II_q38_a1 ∨
       aid = id_II_II_q40_a1 ∨ aid = id_II_II_q40_a2 then 4
    else if aid = id_II_II_q36_a3 then 2
    else if aid = id_II_II_q39_a3 ∨ aid = id_II_II_q40_a3 ∨ aid = id_II_II_q40_a4 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q36_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q37_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q37_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q38_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q38_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q39_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q39_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q39_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q40_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q40_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q36_a3 ∧ obj = 2) ∨
    (aid = id_II_II_q39_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q40_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q40_a4 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q36_a3 ∨ aid = id_II_II_q39_a3 ∨ aid = id_II_II_q40_a3 ∨ aid = id_II_II_q40_a4

/--
@provenance st_id="II-II.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Schisma", "BellumIustum"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q36_Q40_DeCaritateState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0361_holds, defaultIP_0362_holds, defaultIP_0363_holds,
           defaultIP_0364_holds, defaultIP_0365_holds⟩, ?_⟩
  simp [body_q36, body_q37_q38, body_q39, body_q40, body_disputatio, canonicalWitness,
        estLexVera,
        disputatio_q36_a1, disputatio_q36_a2, disputatio_q36_a3, disputatio_q36_a4,
        disputatio_q37_a1, disputatio_q37_a2,
        disputatio_q38_a1, disputatio_q38_a2,
        disputatio_q39_a1, disputatio_q39_a2, disputatio_q39_a3, disputatio_q39_a4,
        disputatio_q40_a1, disputatio_q40_a2, disputatio_q40_a3, disputatio_q40_a4,
        id_II_II_q36_a1, id_II_II_q36_a2, id_II_II_q36_a3, id_II_II_q36_a4,
        id_II_II_q37_a1, id_II_II_q37_a2,
        id_II_II_q38_a1, id_II_II_q38_a2,
        id_II_II_q39_a1, id_II_II_q39_a2, id_II_II_q39_a3, id_II_II_q39_a4,
        id_II_II_q40_a1, id_II_II_q40_a2, id_II_II_q40_a3, id_II_II_q40_a4,
        ratio_ExImperfectioneActus, ratio_ExCircumstantiaContemptus,
        ratio_ExNecessitateSalutis]

/--
@provenance st_id="II-II.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Schisma", "BellumIustum"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (claiming envy is always venial, schism is graver per se than unbelief, or all war is always sinful) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q36_Q40_DeCaritateState, M.invidiaEstSemperPeccatumVenialeTantum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q36_Q40_DeCaritateState, M.schismaEstPerSeGraviusInfidelitate ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q36_Q40_DeCaritateState, M.omneBellumEstSemperPeccatum ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with invidiaEstSemperPeccatumVenialeTantum := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with schismaEstPerSeGraviusInfidelitate := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with omneBellumEstSemperPeccatum := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q36_a3 _ hB).2.2.1 trivial
  · intro hB
    exact (thm_II_II_q39_a2 _ hB).2.2.1 trivial
  · intro hB
    exact (thm_II_II_q40_a1 _ hB).2.2.1 trivial

/--
@provenance st_id="II-II.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BellumIustum", "BonumCommune"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0361) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q36_Q40_DeCaritateState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q36_Q40_DeCaritate.ip_phys_0361_analogiae_physicae_caritatis_et_belli
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0361_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate
