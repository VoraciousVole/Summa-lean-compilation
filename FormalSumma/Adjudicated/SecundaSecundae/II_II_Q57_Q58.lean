import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q57_Q58

/-!
@provenance st_id="II-II.q57.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaLegalis", "IustitiaParticularis", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "MediumRationis", "Imperium", "Essentia", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 57-58 (Ius et Iustitia), covering all 16 articles, explicit ImplicitPremises (IP-301..IP-305) integration without PhysicalCosmology leakage, and many-to-many Disputatio resolution theorems."
-/
namespace FormalSumma.Adjudicated.II_II_Q57_Q58

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q57_Q58

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold mode of generality for a virtue (`II-II.q58.a6`): predication vs. causal command. -/
inductive GenusGeneralitatis where
  | perPraedicationem
  | perVirtutemSiveImperium
  deriving DecidableEq, Repr

/-- Kinds of alterity (*ad alterum*) separating civic right from domestic/dominative and metaphorical senses (`II-II.q57.a4`, `II-II.q58.a2`). -/
inductive GenusAlteritatis where
  | alteritasSimpliciter
  | alteritasDomesticaPaterna
  | alteritasDominativa
  | alteritasMetaphoricaIntraSe
  deriving DecidableEq, Repr

/-- Operative powers evaluated as candidate subjects of justice (`II-II.q58.a4`, `II-II.q58.a9`). -/
inductive PotentiaSubiecti where
  | intellectus
  | voluntas
  | appetitusConcupiscibilis
  | appetitusIrascibilis
  deriving DecidableEq, Repr

/-- Primary division of justice (`II-II.q58.a5-a7`, `II-II.q58.a12`). -/
inductive SpeciesIustitiae where
  | iustitiaLegalisGeneralis
  | iustitiaParticularis
  deriving DecidableEq, Repr

/-- Matter classification distinguishing external operations from internal passions (`II-II.q58.a8-a11`). -/
inductive MateriaIustitiae where
  | operatioExterna
  | passioInterna
  deriving DecidableEq, Repr

/-- Canonical finite carrier of jurisprudential and virtue-theoretic referents in qq. 57-58. -/
inductive LocusIuris where
  | resIusta
  | lexScripta
  | iusNaturalePrimarium
  | iusPositivumCivile
  | iusGentiumInterGentes
  | iusPaternumDomesticum
  | iusDominativumHeri
  | iustitiaLegalis
  | iustitiaParticularis
  | virtusAliaMoralis
  | passioSensibilis
  | operatioExterna
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q57_a1  : ArticulusId := ⟨"II-II.q57.a1"⟩
def id_II_II_q57_a2  : ArticulusId := ⟨"II-II.q57.a2"⟩
def id_II_II_q57_a3  : ArticulusId := ⟨"II-II.q57.a3"⟩
def id_II_II_q57_a4  : ArticulusId := ⟨"II-II.q57.a4"⟩
def id_II_II_q58_a1  : ArticulusId := ⟨"II-II.q58.a1"⟩
def id_II_II_q58_a2  : ArticulusId := ⟨"II-II.q58.a2"⟩
def id_II_II_q58_a3  : ArticulusId := ⟨"II-II.q58.a3"⟩
def id_II_II_q58_a4  : ArticulusId := ⟨"II-II.q58.a4"⟩
def id_II_II_q58_a5  : ArticulusId := ⟨"II-II.q58.a5"⟩
def id_II_II_q58_a6  : ArticulusId := ⟨"II-II.q58.a6"⟩
def id_II_II_q58_a7  : ArticulusId := ⟨"II-II.q58.a7"⟩
def id_II_II_q58_a8  : ArticulusId := ⟨"II-II.q58.a8"⟩
def id_II_II_q58_a9  : ArticulusId := ⟨"II-II.q58.a9"⟩
def id_II_II_q58_a10 : ArticulusId := ⟨"II-II.q58.a10"⟩
def id_II_II_q58_a11 : ArticulusId := ⟨"II-II.q58.a11"⟩
def id_II_II_q58_a12 : ArticulusId := ⟨"II-II.q58.a12"⟩

def ratio_ExNaturaRei     : Ratio := ⟨"ex natura rei"⟩
def ratio_ExCondicto      : Ratio := ⟨"ex condicto"⟩
def ratio_Paterna         : Ratio := ⟨"paterna"⟩
def ratio_Dominativa      : Ratio := ⟨"dominativa"⟩
def ratio_SecundumHabitum : Ratio := ⟨"secundum habitum"⟩
def ratio_Metaphorice     : Ratio := ⟨"metaphorice intra se"⟩
def ratio_PerVirtutem     : Ratio := ⟨"per virtutem sive imperium"⟩
def ratio_PerEssentiam    : Ratio := ⟨"per essentiam sive praedicationem"⟩
def ratio_QuoadMateriam   : Ratio := ⟨"quoad materiam"⟩

/-! ### Canonical Domain State (`II_II_Q57_Q58State`) -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Iustitia", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "Imperium", "Essentia"]
@english_summary "Canonical record state for ST II-II qq. 57-58 unifying explicit ImplicitPremises (IP-301..IP-305), Kernel interfaces, doctrinal propositions for all 16 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q57_Q58State where
  -- Explicit unstated bridge premises (IP-301..IP-305; zero hidden axioms)
  ip                          : ImplicitPremisesII_II_Q57_Q58

  -- Kernel structural interfaces
  ordoModalis                 : OrdoModalis
  lexHumana                   : Lex LocusIuris
  relatioIurisLegis           : RelatioIurisEtLegis LocusIuris (Lex LocusIuris)
  distIusEtLex                : DistinctioReEtRatione LocusIuris
  distLegalisEtVirtute        : DistinctioReEtRatione LocusIuris
  qualIusSimpliciter          : QualifiedPred LocusIuris Ratio
  qualIustitiaAdAlterum       : QualifiedPred LocusIuris Ratio
  qualGeneraleVirtus          : QualifiedPred LocusIuris Ratio

  -- Core doctrinal state: Quaestio 57 (De Iure)
  iusEstObiectumIustitiae     : Prop
  iusEstIdemQuodLex           : Prop
  divisioIurisConveniens      : Prop
  iusNaturaleExNaturaRei      : Prop
  iusPositivumExCondicto      : Prop
  iusNaturaleEtPositivumDisiuncta : Prop
  iusGentiumRationeInterGentes : Prop
  iusGentiumCommunisAnimalibus : Prop
  iusGentiumExCondicto        : Prop
  iusPaternumEstAlterius      : Prop
  iusPaternumSimpliciter      : Prop
  iusDominativumEstAlterius   : Prop
  iusDominativumSimpliciter   : Prop
  modusAlteritatisLoci        : LocusIuris → GenusAlteritatis

  -- Core doctrinal state: Quaestio 58 (De Iustitia)
  definitioIustitiaeConveniens : Prop
  iustitiaEstHabitus          : Prop
  voluntasPerpetuaEtConstans  : Prop
  iustitiaSemperAdAlterum     : Prop
  iustitiaIntraSeProprie      : Prop
  iustitiaEstVirtusMoralis    : Prop
  bonumFacitActumEtHominem    : Prop
  genusActusIustitiae         : GenusActus
  subiectumIustitiae          : PotentiaSubiecti
  subiectumAliaeVirtutis      : PotentiaSubiecti
  iustitiaLegalisOrdinatAdBonumCommune : Prop
  iustitiaLegalisImperatAliasVirtutes  : Prop
  modusGeneralitatisLegalis   : GenusGeneralitatis
  iustitiaLegalisPerPraedicationem     : Prop
  iustitiaLegalisIdemEssentiaOmniVirtuti : Prop
  iustitiaParticularisExsistit : Prop
  iustitiaParticularisAdBonumSingulare : Prop
  materiaIustitiaeParticularis : MateriaIustitiae
  iustitiaCircaPassiones      : Prop
  iustitiaCircaOperationesExternas : Prop
  mediumIustitiae             : MediumVirtutis
  mediumAliarumVirtutum       : MediumVirtutis
  mediumReiEstEtiamMediumRationis : Prop
  actusPropriusReddereUnicuiqueSuum : Prop
  iustitiaLegalisPraecipuaInterMorales : Prop
  iustitiaParticularisPraecipuaSubiecto : Prop
  bonumCommuneExceditPrivatum : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Disputatio predicate asserting the exact `II-II.q57.a1` topology (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q57_a1 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q57_a1 = 3 ∧
  M.numSedContra id_II_II_q57_a1 = 1 ∧
  M.numResponsiones id_II_II_q57_a1 = 3 ∧
  M.resolvit id_II_II_q57_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q57_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q57_a1 3 3 .refutedPremise

/-- Disputatio predicate asserting the exact `II-II.q57.a2` topology (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q57_a2 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q57_a2 = 3 ∧
  M.numSedContra id_II_II_q57_a2 = 1 ∧
  M.numResponsiones id_II_II_q57_a2 = 3 ∧
  M.resolvit id_II_II_q57_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q57_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q57_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q57.a3` (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_1). -/
def disputatio_q57_a3 (M : II_II_Q57_Q58State) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q57_a3 ∧
  M.numObiectiones id_II_II_q57_a3 = 3 ∧
  M.numSedContra id_II_II_q57_a3 = 1 ∧
  M.numResponsiones id_II_II_q57_a3 = 2 ∧
  M.directeResponsus id_II_II_q57_a3 1 ∧
  M.resolvit id_II_II_q57_a3 1 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q57_a3 2 3 .refutedPremise

/-- Disputatio predicate for `II-II.q57.a4` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q57_a4 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q57_a4 = 3 ∧
  M.numSedContra id_II_II_q57_a4 = 1 ∧
  M.numResponsiones id_II_II_q57_a4 = 3 ∧
  M.resolvit id_II_II_q57_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q57_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q57_a4 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q58.a1` (6 OBJ, 0 SC, 6 RES). -/
def disputatio_q58_a1 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a1 = 6 ∧
  M.numSedContra id_II_II_q58_a1 = 0 ∧
  M.numResponsiones id_II_II_q58_a1 = 6 ∧
  M.resolvit id_II_II_q58_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q58_a1 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q58_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q58_a1 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q58_a1 6 6 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q58.a2` (4 OBJ, 1 SC, 3 RES, DirectResp OBJ_2). -/
def disputatio_q58_a2 (M : II_II_Q57_Q58State) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q58_a2 ∧
  M.numObiectiones id_II_II_q58_a2 = 4 ∧
  M.numSedContra id_II_II_q58_a2 = 1 ∧
  M.numResponsiones id_II_II_q58_a2 = 3 ∧
  M.directeResponsus id_II_II_q58_a2 2 ∧
  M.resolvit id_II_II_q58_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a2 2 3 .refutedPremise ∧
  M.resolvit id_II_II_q58_a2 3 4 .refutedPremise

/-- Disputatio predicate for `II-II.q58.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a3 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a3 = 3 ∧
  M.numSedContra id_II_II_q58_a3 = 1 ∧
  M.numResponsiones id_II_II_q58_a3 = 3 ∧
  M.resolvit id_II_II_q58_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q58_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q58.a4` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a4 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a4 = 3 ∧
  M.numSedContra id_II_II_q58_a4 = 1 ∧
  M.numResponsiones id_II_II_q58_a4 = 3 ∧
  M.resolvit id_II_II_q58_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q58_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q58.a5` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a5 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a5 = 3 ∧
  M.numSedContra id_II_II_q58_a5 = 1 ∧
  M.numResponsiones id_II_II_q58_a5 = 3 ∧
  M.resolvit id_II_II_q58_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q58_a5 3 3 .refutedPremise

/-- Non-bijective merged-reply Disputatio predicate for `II-II.q58.a6` (4 OBJ, 1 SC, 3 RES; RES_1 -> OBJ_1 & OBJ_2). -/
def disputatio_q58_a6 (M : II_II_Q57_Q58State) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q58_a6 ∧
  M.numObiectiones id_II_II_q58_a6 = 4 ∧
  M.numSedContra id_II_II_q58_a6 = 1 ∧
  M.numResponsiones id_II_II_q58_a6 = 3 ∧
  M.resolvit id_II_II_q58_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a6 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q58_a6 2 3 .refutedPremise ∧
  M.resolvit id_II_II_q58_a6 3 4 .refutedPremise

/-- Disputatio predicate for `II-II.q58.a7` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a7 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a7 = 3 ∧
  M.numSedContra id_II_II_q58_a7 = 1 ∧
  M.numResponsiones id_II_II_q58_a7 = 3 ∧
  M.resolvit id_II_II_q58_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q58_a7 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q58.a8` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a8 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a8 = 3 ∧
  M.numSedContra id_II_II_q58_a8 = 1 ∧
  M.numResponsiones id_II_II_q58_a8 = 3 ∧
  M.resolvit id_II_II_q58_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a8 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q58_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q58.a9` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a9 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a9 = 3 ∧
  M.numSedContra id_II_II_q58_a9 = 1 ∧
  M.numResponsiones id_II_II_q58_a9 = 3 ∧
  M.resolvit id_II_II_q58_a9 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a9 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q58_a9 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q58.a10` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a10 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a10 = 3 ∧
  M.numSedContra id_II_II_q58_a10 = 1 ∧
  M.numResponsiones id_II_II_q58_a10 = 3 ∧
  M.resolvit id_II_II_q58_a10 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a10 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q58_a10 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q58.a11` (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_2). -/
def disputatio_q58_a11 (M : II_II_Q57_Q58State) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q58_a11 ∧
  M.numObiectiones id_II_II_q58_a11 = 3 ∧
  M.numSedContra id_II_II_q58_a11 = 1 ∧
  M.numResponsiones id_II_II_q58_a11 = 2 ∧
  M.directeResponsus id_II_II_q58_a11 2 ∧
  M.resolvit id_II_II_q58_a11 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a11 2 3 .refutedPremise

/-- Disputatio predicate for `II-II.q58.a12` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q58_a12 (M : II_II_Q57_Q58State) : Prop :=
  M.numObiectiones id_II_II_q58_a12 = 3 ∧
  M.numSedContra id_II_II_q58_a12 = 1 ∧
  M.numResponsiones id_II_II_q58_a12 = 3 ∧
  M.resolvit id_II_II_q58_a12 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q58_a12 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q58_a12 3 3 .refutedPremise

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaLegalis", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "Imperium", "Essentia"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 57-58, explicitly integrating ImplicitPremises IP-301..IP-305 and all 16 Disputatio graphs so negating any thesis yields counterfeit-satisfiable OBJ-*/MUT-* mutants."
-/
def RespondeoBody (M : II_II_Q57_Q58State) : Prop :=
  -- Explicit ImplicitPremises bundle (IP-301..IP-305)
  M.ip.ip_301_ulpian_animal_nature_vs_human_reason ∧
  M.ip.ip_302_aristotelian_part_whole_polis ∧
  M.ip.ip_303_faculty_psychology_will_rectification ∧
  M.ip.ip_304_causal_vs_predicative_generality ∧
  M.ip.ip_305_objective_real_mean_commensuration ∧
  -- II-II.q57.a1: Ius = ipsa res iusta, distinct from Lex (aliqualis ratio iuris)
  M.relatioIurisLegis.ipsaResIusta .resIusta ∧
  M.relatioIurisLegis.estAlteritas .resIusta ∧
  ¬ M.relatioIurisLegis.ipsaResIusta .lexScripta ∧
  M.relatioIurisLegis.ratioIuris M.lexHumana .resIusta ∧
  estLexVera M.lexHumana ∧
  M.iusEstObiectumIustitiae ∧
  ¬ M.iusEstIdemQuodLex ∧
  ¬ M.distIusEtLex.idemRe .lexScripta .resIusta ∧
  M.distIusEtLex.differensRatione .lexScripta .resIusta ∧
  -- II-II.q57.a2: Fitting division into ius naturale and ius positivum
  M.ordoModalis.conveniens M.divisioIurisConveniens ∧
  M.divisioIurisConveniens ∧
  M.iusNaturaleExNaturaRei ∧
  M.iusPositivumExCondicto ∧
  M.iusNaturaleEtPositivumDisiuncta ∧
  M.relatioIurisLegis.species .iusNaturalePrimarium = .iusNaturale ∧
  M.relatioIurisLegis.species .iusPositivumCivile = .iusPositivum ∧
  -- II-II.q57.a3: Ius gentium distinct from strict ius naturale and from ius positivum
  M.relatioIurisLegis.species .iusGentiumInterGentes = .iusGentium ∧
  M.iusGentiumRationeInterGentes ∧
  ¬ M.iusGentiumCommunisAnimalibus ∧
  ¬ M.iusGentiumExCondicto ∧
  M.qualIusSimpliciter.simpliciter .iusNaturalePrimarium ∧
  ¬ M.qualIusSimpliciter.simpliciter .iusGentiumInterGentes ∧
  M.qualIusSimpliciter.secundumQuid ratio_ExNaturaRei .iusGentiumInterGentes ∧
  -- II-II.q57.a4: Ius paternum and ius dominativum as special (secundum quid) species
  M.relatioIurisLegis.species .iusPaternumDomesticum = .iusPaternum ∧
  M.relatioIurisLegis.species .iusDominativumHeri = .iusDominativum ∧
  M.iusPaternumEstAlterius ∧
  ¬ M.iusPaternumSimpliciter ∧
  M.iusDominativumEstAlterius ∧
  ¬ M.iusDominativumSimpliciter ∧
  M.modusAlteritatisLoci .resIusta = .alteritasSimpliciter ∧
  M.modusAlteritatisLoci .iusPaternumDomesticum = .alteritasDomesticaPaterna ∧
  M.modusAlteritatisLoci .iusDominativumHeri = .alteritasDominativa ∧
  M.qualIusSimpliciter.secundumQuid ratio_Paterna .iusPaternumDomesticum ∧
  M.qualIusSimpliciter.secundumQuid ratio_Dominativa .iusDominativumHeri ∧
  -- II-II.q58.a1: Fitting definition of justice (habitus; perpetua et constans voluntas)
  M.ordoModalis.conveniens M.definitioIustitiaeConveniens ∧
  M.definitioIustitiaeConveniens ∧
  M.iustitiaEstHabitus ∧
  M.voluntasPerpetuaEtConstans ∧
  M.qualGeneraleVirtus.secundumQuid ratio_SecundumHabitum .iustitiaParticularis ∧
  -- II-II.q58.a2: Justice always ad alterum simpliciter; intra-self only metaphorically
  M.iustitiaSemperAdAlterum ∧
  ¬ M.iustitiaIntraSeProprie ∧
  M.qualIustitiaAdAlterum.simpliciter .iustitiaParticularis ∧
  ¬ M.qualIustitiaAdAlterum.simpliciter .passioSensibilis ∧
  M.qualIustitiaAdAlterum.secundumQuid ratio_Metaphorice .passioSensibilis ∧
  M.modusAlteritatisLoci .passioSensibilis = .alteritasMetaphoricaIntraSe ∧
  -- II-II.q58.a3: Justice is a moral virtue making act and agent good
  M.iustitiaEstVirtusMoralis ∧
  M.bonumFacitActumEtHominem ∧
  M.genusActusIustitiae = .actusHumanus ∧
  -- II-II.q58.a4: Justice resides in the will (voluntas) as its subject
  M.subiectumIustitiae = .voluntas ∧
  -- II-II.q58.a5: Legal justice is a general virtue directing all moral virtues to common good
  M.iustitiaLegalisOrdinatAdBonumCommune ∧
  M.iustitiaLegalisImperatAliasVirtutes ∧
  -- II-II.q58.a6: General per virtutem/imperium, NOT per praedicationem / essence; idemRe act, differensRatione formal ratio
  M.modusGeneralitatisLegalis = .perVirtutemSiveImperium ∧
  ¬ M.iustitiaLegalisPerPraedicationem ∧
  ¬ M.iustitiaLegalisIdemEssentiaOmniVirtuti ∧
  M.qualGeneraleVirtus.secundumQuid ratio_PerVirtutem .iustitiaLegalis ∧
  ¬ M.qualGeneraleVirtus.secundumQuid ratio_PerEssentiam .iustitiaLegalis ∧
  M.distLegalisEtVirtute.idemRe .iustitiaLegalis .virtusAliaMoralis ∧
  M.distLegalisEtVirtute.differensRatione .iustitiaLegalis .virtusAliaMoralis ∧
  -- II-II.q58.a7: Particular justice exists distinct from general legal justice
  M.iustitiaParticularisExsistit ∧
  M.iustitiaParticularisAdBonumSingulare ∧
  -- II-II.q58.a8: Particular justice has special matter (external operations)
  M.materiaIustitiaeParticularis = .operatioExterna ∧
  M.qualGeneraleVirtus.secundumQuid ratio_QuoadMateriam .iustitiaParticularis ∧
  -- II-II.q58.a9: Justice is about external operations, not internal passions
  M.iustitiaCircaOperationesExternas ∧
  ¬ M.iustitiaCircaPassiones ∧
  -- II-II.q58.a10: Mean of justice is medium rei (also a rational mean per ad 1)
  M.mediumIustitiae = .mediumRei ∧
  M.mediumAliarumVirtutum = .mediumRationis ∧
  M.mediumReiEstEtiamMediumRationis ∧
  -- II-II.q58.a11: Proper act of justice is reddere unicuique quod suum est
  M.actusPropriusReddereUnicuiqueSuum ∧
  -- II-II.q58.a12: Justice stands foremost among all moral virtues
  M.iustitiaLegalisPraecipuaInterMorales ∧
  M.iustitiaParticularisPraecipuaSubiecto ∧
  M.bonumCommuneExceditPrivatum ∧
  M.subiectumAliaeVirtutis ≠ .voluntas ∧
  -- All 16 Disputatio topologies
  disputatio_q57_a1 M ∧
  disputatio_q57_a2 M ∧
  disputatio_q57_a3 M ∧
  disputatio_q57_a4 M ∧
  disputatio_q58_a1 M ∧
  disputatio_q58_a2 M ∧
  disputatio_q58_a3 M ∧
  disputatio_q58_a4 M ∧
  disputatio_q58_a5 M ∧
  disputatio_q58_a6 M ∧
  disputatio_q58_a7 M ∧
  disputatio_q58_a8 M ∧
  disputatio_q58_a9 M ∧
  disputatio_q58_a10 M ∧
  disputatio_q58_a11 M ∧
  disputatio_q58_a12 M

/-! ### Per-Article Adjudicated Theorems (All 16 Articles) -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Ratio", "Iustitia"]
@english_summary "Right (ius) is the just thing itself (ipsa res iusta), ordered to another as the object of justice, and is distinct in reality and ratio from law (lex), which is a true ordinance of reason serving as ratio iuris."
-/
theorem thm_II_II_q57_a1 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.relatioIurisLegis.ipsaResIusta .resIusta ∧
    M.relatioIurisLegis.estAlteritas .resIusta ∧
    ¬ M.relatioIurisLegis.ipsaResIusta .lexScripta ∧
    M.relatioIurisLegis.ratioIuris M.lexHumana .resIusta ∧
    estLexVera M.lexHumana ∧
    M.iusEstObiectumIustitiae ∧
    ¬ M.iusEstIdemQuodLex ∧
    ¬ M.distIusEtLex.idemRe .lexScripta .resIusta ∧
    M.distIusEtLex.differensRatione .lexScripta .resIusta := by
  rcases hB with ⟨_, _, _, _, _, h1, h2, h3, h4, h5, h6, h7, h8, h9, _⟩
  exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩

/--
@provenance st_id="II-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IusNaturale", "IusPositivum", "Natura", "Conveniens"]
@english_summary "Right is fittingly (conveniens) divided into natural right (ex natura rei) and positive right (ex condicto humano), which are distinct species within the Kernel SpeciesIuris taxonomy."
-/
theorem thm_II_II_q57_a2 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.divisioIurisConveniens ∧
    M.divisioIurisConveniens ∧
    M.iusNaturaleExNaturaRei ∧
    M.iusPositivumExCondicto ∧
    M.iusNaturaleEtPositivumDisiuncta ∧
    M.relatioIurisLegis.species .iusNaturalePrimarium = .iusNaturale ∧
    M.relatioIurisLegis.species .iusPositivumCivile = .iusPositivum ∧
    M.relatioIurisLegis.species .iusNaturalePrimarium ≠
      M.relatioIurisLegis.species .iusPositivumCivile := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hConv, hDiv, hNat, hPos, hDisj, hSpNat, hSpPos, _⟩
  refine ⟨hConv, hDiv, hNat, hPos, hDisj, hSpNat, hSpPos, ?_⟩
  rw [hSpNat, hSpPos]
  decide

/--
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusNaturale", "IusPositivum", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "The right of nations (ius gentium) differs from absolute natural right common to animals (IP-301) and from positive compact, standing as deduced by natural human reason (secundum quid related to natural right)."
-/
theorem thm_II_II_q57_a3 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.ip.ip_301_ulpian_animal_nature_vs_human_reason ∧
    M.relatioIurisLegis.species .iusGentiumInterGentes = .iusGentium ∧
    M.relatioIurisLegis.species .iusGentiumInterGentes ≠
      M.relatioIurisLegis.species .iusNaturalePrimarium ∧
    M.iusGentiumRationeInterGentes ∧
    ¬ M.iusGentiumCommunisAnimalibus ∧
    ¬ M.iusGentiumExCondicto ∧
    M.qualIusSimpliciter.simpliciter .iusNaturalePrimarium ∧
    ¬ M.qualIusSimpliciter.simpliciter .iusGentiumInterGentes ∧
    M.qualIusSimpliciter.secundumQuid ratio_ExNaturaRei .iusGentiumInterGentes := by
  rcases hB with ⟨hIP301, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSpNat, _, hSpG, hRat, hNotAnim, hNotCond, hSimpNat, hNotSimpG, hSecG, _⟩
  refine ⟨hIP301, hSpG, ?_, hRat, hNotAnim, hNotCond, hSimpNat, hNotSimpG, hSecG⟩
  rw [hSpG, hSpNat]
  decide

/--
@provenance st_id="II-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPaternum", "IusDominativum", "Ius", "Simpliciter", "SecundumQuid"]
@english_summary "Paternal right and right of dominion are distinguished as special (secundum quid) domestic species relative to civic right ad alterum simpliciter, without presupposing 13th-century PhysicalCosmology."
-/
theorem thm_II_II_q57_a4 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.relatioIurisLegis.species .iusPaternumDomesticum = .iusPaternum ∧
    M.relatioIurisLegis.species .iusDominativumHeri = .iusDominativum ∧
    M.iusPaternumEstAlterius ∧ ¬ M.iusPaternumSimpliciter ∧
    M.iusDominativumEstAlterius ∧ ¬ M.iusDominativumSimpliciter ∧
    M.modusAlteritatisLoci .resIusta = .alteritasSimpliciter ∧
    M.modusAlteritatisLoci .iusPaternumDomesticum = .alteritasDomesticaPaterna ∧
    M.modusAlteritatisLoci .iusDominativumHeri = .alteritasDominativa ∧
    M.qualIusSimpliciter.secundumQuid ratio_Paterna .iusPaternumDomesticum ∧
    M.qualIusSimpliciter.secundumQuid ratio_Dominativa .iusDominativumHeri := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSpP, hSpD, hPA, hPNS, hDA, hDNS, hMR, hMP, hMD, hQP, hQD, _⟩
  exact ⟨hSpP, hSpD, hPA, hPNS, hDA, hDNS, hMR, hMP, hMD, hQP, hQD⟩

/--
@provenance st_id="II-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Habitus", "Voluntas", "Conveniens", "SecundumQuid"]
@english_summary "Justice is fittingly defined as the perpetual and constant will to render to each his right, designating the habitus residing in the will inclined steadily toward its proper act."
-/
theorem thm_II_II_q58_a1 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.definitioIustitiaeConveniens ∧
    M.definitioIustitiaeConveniens ∧
    M.iustitiaEstHabitus ∧
    M.voluntasPerpetuaEtConstans ∧
    M.qualGeneraleVirtus.secundumQuid ratio_SecundumHabitum .iustitiaParticularis := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hConv, hDef, hHab, hVol, hSec, _⟩
  exact ⟨hConv, hDef, hHab, hVol, hSec⟩

/--
@provenance st_id="II-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "SecundumQuid", "Ius"]
@english_summary "Justice properly speaking is always towards another (ad alterum simpliciter); justice within a single person among soul powers is spoken of only metaphorically (secundum quid)."
-/
theorem thm_II_II_q58_a2 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.iustitiaSemperAdAlterum ∧
    ¬ M.iustitiaIntraSeProprie ∧
    M.qualIustitiaAdAlterum.simpliciter .iustitiaParticularis ∧
    ¬ M.qualIustitiaAdAlterum.simpliciter .passioSensibilis ∧
    M.qualIustitiaAdAlterum.secundumQuid ratio_Metaphorice .passioSensibilis ∧
    M.modusAlteritatisLoci .passioSensibilis = .alteritasMetaphoricaIntraSe := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAlt, hNotIntra, hSimp, hNotSimp, hMeta, hModMeta, _⟩
  exact ⟨hAlt, hNotIntra, hSimp, hNotSimp, hMeta, hModMeta⟩

/--
@provenance st_id="II-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "ActusHumanus", "Habitus"]
@english_summary "Justice is truly a moral virtue because it rectifies deliberate human acts (actusHumanus) according to reason and makes both the act and the human agent good."
-/
theorem thm_II_II_q58_a3 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.iustitiaEstVirtusMoralis ∧
    M.bonumFacitActumEtHominem ∧
    M.genusActusIustitiae = .actusHumanus ∧
    M.genusActusIustitiae ≠ .actusHominis := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hVirt, hBon, hAct, _⟩
  refine ⟨hVirt, hBon, hAct, ?_⟩
  rw [hAct]
  decide

/--
@provenance st_id="II-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntas", "Virtus"]
@english_summary "Justice resides strictly in the rational appetite (voluntas) as its subject, not in the intellect or sensitive appetites (IP-303)."
-/
theorem thm_II_II_q58_a4 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.ip.ip_303_faculty_psychology_will_rectification ∧
    M.subiectumIustitiae = .voluntas ∧
    M.subiectumIustitiae ≠ .intellectus ∧
    M.subiectumIustitiae ≠ .appetitusConcupiscibilis ∧
    M.subiectumIustitiae ≠ .appetitusIrascibilis := by
  rcases hB with ⟨_, _, hIP303, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSub, _⟩
  refine ⟨hIP303, hSub, ?_, ?_, ?_⟩ <;> (rw [hSub]; decide)

/--
@provenance st_id="II-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Imperium", "Virtus"]
@english_summary "Legal justice is a general virtue directing the acts of all other moral virtues toward the common good (bonum commune) by way of command (IP-302)."
-/
theorem thm_II_II_q58_a5 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.ip.ip_302_aristotelian_part_whole_polis ∧
    M.iustitiaLegalisOrdinatAdBonumCommune ∧
    M.iustitiaLegalisImperatAliasVirtutes := by
  rcases hB with ⟨_, hIP302, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hOrd, hImp, _⟩
  exact ⟨hIP302, hOrd, hImp⟩

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaLegalis", "Essentia", "Imperium", "IdemRe", "DifferensRatione"]
@english_summary "Legal justice is general per virtutem sive imperium rather than per praedicationem or essential identity with every virtue, while coinciding materially in commanded acts (idemRe) with distinct formal ratio (differensRatione, IP-304)."
-/
theorem thm_II_II_q58_a6 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.ip.ip_304_causal_vs_predicative_generality ∧
    M.modusGeneralitatisLegalis = .perVirtutemSiveImperium ∧
    M.modusGeneralitatisLegalis ≠ .perPraedicationem ∧
    ¬ M.iustitiaLegalisPerPraedicationem ∧
    ¬ M.iustitiaLegalisIdemEssentiaOmniVirtuti ∧
    M.qualGeneraleVirtus.secundumQuid ratio_PerVirtutem .iustitiaLegalis ∧
    ¬ M.qualGeneraleVirtus.secundumQuid ratio_PerEssentiam .iustitiaLegalis ∧
    M.distLegalisEtVirtute.idemRe .iustitiaLegalis .virtusAliaMoralis ∧
    M.distLegalisEtVirtute.differensRatione .iustitiaLegalis .virtusAliaMoralis := by
  rcases hB with ⟨_, _, _, hIP304, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hMod, hNotPred, hNotEss, hQV, hNotQE, hIdem, hDiff, _⟩
  refine ⟨hIP304, hMod, ?_, hNotPred, hNotEss, hQV, hNotQE, hIdem, hDiff⟩
  rw [hMod]
  decide

/--
@provenance st_id="II-II.q58.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaParticularis", "IustitiaLegalis", "BonumCommune"]
@english_summary "Besides general legal justice ordering man to the common good, there exists a distinct particular justice ordering man immediately to the good of another singular person."
-/
theorem thm_II_II_q58_a7 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.iustitiaParticularisExsistit ∧
    M.iustitiaParticularisAdBonumSingulare ∧
    M.iustitiaLegalisOrdinatAdBonumCommune ∧
    SpeciesIustitiae.iustitiaLegalisGeneralis ≠ SpeciesIustitiae.iustitiaParticularis := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hOrdC, _, _, _, _, _, _, _, _, hPartEx, hPartSing, _⟩
  refine ⟨hPartEx, hPartSing, hOrdC, ?_⟩
  decide

/--
@provenance st_id="II-II.q58.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Virtus", "SecundumQuid"]
@english_summary "Particular justice has a special proper matter, namely external operations and things whereby one person is coordinated to another."
-/
theorem thm_II_II_q58_a8 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.materiaIustitiaeParticularis = .operatioExterna ∧
    M.materiaIustitiaeParticularis ≠ .passioInterna ∧
    M.qualGeneraleVirtus.secundumQuid ratio_QuoadMateriam .iustitiaParticularis := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hMat, hQMat, _⟩
  refine ⟨hMat, ?_, hQMat⟩
  rw [hMat]
  decide

/--
@provenance st_id="II-II.q58.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntas", "Virtus"]
@english_summary "Justice is strictly about external operations directed toward another, not about internal passions of the sensitive appetite."
-/
theorem thm_II_II_q58_a9 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.iustitiaCircaOperationesExternas ∧
    ¬ M.iustitiaCircaPassiones ∧
    M.subiectumIustitiae = .voluntas := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSub, _, _, _, _, _, _, _, _, _, _, _, _, _, hOp, hNotPass, _⟩
  exact ⟨hOp, hNotPass, hSub⟩

/--
@provenance st_id="II-II.q58.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Iustitia", "Virtus"]
@english_summary "Unlike other moral virtues observing a rational mean relative to the agent, justice observes an objective real mean (medium rei, IP-305), which is simultaneously a rational mean per ST II-II, q. 58, a. 10, ad 1."
-/
theorem thm_II_II_q58_a10 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.ip.ip_305_objective_real_mean_commensuration ∧
    M.mediumIustitiae = .mediumRei ∧
    M.mediumAliarumVirtutum = .mediumRationis ∧
    M.mediumIustitiae ≠ M.mediumAliarumVirtutum ∧
    M.mediumReiEstEtiamMediumRationis := by
  rcases hB with ⟨_, _, _, _, hIP305, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hMedI, hMedA, hMedBoth, _⟩
  refine ⟨hIP305, hMedI, hMedA, ?_, hMedBoth⟩
  rw [hMedI, hMedA]
  decide

/--
@provenance st_id="II-II.q58.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "MediumRei"]
@english_summary "The proper act of justice is to render to each one what is his own (reddere unicuique quod suum est), proportioned according to the real mean."
-/
theorem thm_II_II_q58_a11 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.actusPropriusReddereUnicuiqueSuum ∧
    M.mediumIustitiae = .mediumRei ∧
    M.materiaIustitiaeParticularis = .operatioExterna := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hMat, _, _, _, hMedI, _, _, hAct, _⟩
  exact ⟨hAct, hMedI, hMat⟩

/--
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus", "Voluntas"]
@english_summary "Justice stands foremost among all moral virtues: legal justice by ordering to the common good, and particular justice by its nobler subject (the will) compared with virtues in lower appetites."
-/
theorem thm_II_II_q58_a12 (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.iustitiaLegalisPraecipuaInterMorales ∧
    M.iustitiaParticularisPraecipuaSubiecto ∧
    M.bonumCommuneExceditPrivatum ∧
    M.subiectumIustitiae = .voluntas ∧
    M.subiectumAliaeVirtutis ≠ M.subiectumIustitiae := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSub, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hLP, hPP, hBC, hOther, _⟩
  refine ⟨hLP, hPP, hBC, hSub, ?_⟩
  rw [hSub]
  exact hOther

/-! ### Landmark Many-to-Many *Disputatio* Resolution Theorems -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Ratio"]
@english_summary "Landmark Disputatio theorem for II-II.q57.a1 certifying Ius = ipsaResIusta distinct from Lex together with the exact 3 OBJ / 1 SC / 3 RES resolution map."
-/
theorem disputatio_II_II_q57_a1_ius_distinct_from_lex
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    (M.relatioIurisLegis.ipsaResIusta .resIusta ∧ ¬ M.iusEstIdemQuodLex ∧
      ¬ M.distIusEtLex.idemRe .lexScripta .resIusta ∧
      M.distIusEtLex.differensRatione .lexScripta .resIusta) ∧
    disputatio_q57_a1 M := by
  have h1 := thm_II_II_q57_a1 M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD1, _⟩
  exact ⟨⟨h1.1, h1.2.2.2.2.2.2.1, h1.2.2.2.2.2.2.2.1, h1.2.2.2.2.2.2.2.2⟩, hD1⟩

/--
@provenance st_id="II-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum"]
@english_summary "Landmark Disputatio theorem spanning II-II.q57.a2-a4 certifying the fivefold SpeciesIuris taxonomy and all three article resolution maps (including non-bijective q57.a3)."
-/
theorem disputatio_II_II_q57_a2_to_a4_species_iuris
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    (M.relatioIurisLegis.species .iusNaturalePrimarium = .iusNaturale ∧
     M.relatioIurisLegis.species .iusPositivumCivile = .iusPositivum ∧
     M.relatioIurisLegis.species .iusGentiumInterGentes = .iusGentium ∧
     M.relatioIurisLegis.species .iusPaternumDomesticum = .iusPaternum ∧
     M.relatioIurisLegis.species .iusDominativumHeri = .iusDominativum) ∧
    disputatio_q57_a2 M ∧ disputatio_q57_a3 M ∧ disputatio_q57_a4 M := by
  have ha2 := thm_II_II_q57_a2 M hB
  have ha3 := thm_II_II_q57_a3 M hB
  have ha4 := thm_II_II_q57_a4 M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD2, hD3, hD4, _⟩
  exact ⟨⟨ha2.2.2.2.2.2.1, ha2.2.2.2.2.2.2.1, ha3.2.1, ha4.1, ha4.2.1⟩, hD2, hD3, hD4⟩

/--
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusNaturale", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q57.a3 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_1, RES_1->OBJ_2 DISTINGUISHED_SECUNDUM_QUID, and RES_2->OBJ_3 REFUTED_PREMISE."
-/
theorem disputatio_II_II_q57_a3_non_bijective
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q57_a3 ∧
    M.numObiectiones id_II_II_q57_a3 = 3 ∧
    M.numResponsiones id_II_II_q57_a3 = 2 ∧
    M.numResponsiones id_II_II_q57_a3 < M.numObiectiones id_II_II_q57_a3 ∧
    M.directeResponsus id_II_II_q57_a3 1 ∧
    M.resolvit id_II_II_q57_a3 1 2 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q57_a3 2 3 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD3, _⟩
  rcases hD3 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q58.a2 certifying 4 OBJ, 1 SC, 3 RES, DirectRespondeo on OBJ_2, and explicit resolutions for OBJ_1, OBJ_3, and OBJ_4."
-/
theorem disputatio_II_II_q58_a2_non_bijective
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q58_a2 ∧
    M.numObiectiones id_II_II_q58_a2 = 4 ∧
    M.numResponsiones id_II_II_q58_a2 = 3 ∧
    M.numResponsiones id_II_II_q58_a2 < M.numObiectiones id_II_II_q58_a2 ∧
    M.directeResponsus id_II_II_q58_a2 2 ∧
    M.resolvit id_II_II_q58_a2 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q58_a2 2 3 .refutedPremise ∧
    M.resolvit id_II_II_q58_a2 3 4 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD2, _⟩
  rcases hD2 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2, hR3⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2, hR3⟩
  omega

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaLegalis", "Imperium", "Essentia", "IdemRe", "DifferensRatione"]
@english_summary "Landmark non-bijective merged-reply Disputatio theorem for II-II.q58.a6 certifying RES_1 jointly resolves both OBJ_1 and OBJ_2 (4 OBJ, 1 SC, 3 RES) while rejecting essential identity with all virtue."
-/
theorem disputatio_II_II_q58_a6_merged_reply
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q58_a6 ∧
    M.numObiectiones id_II_II_q58_a6 = 4 ∧
    M.numResponsiones id_II_II_q58_a6 = 3 ∧
    M.resolvit id_II_II_q58_a6 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q58_a6 1 2 .refutedPremise ∧
    M.resolvit id_II_II_q58_a6 2 3 .refutedPremise ∧
    M.resolvit id_II_II_q58_a6 3 4 .refutedPremise ∧
    M.modusGeneralitatisLegalis = .perVirtutemSiveImperium ∧
    ¬ M.iustitiaLegalisIdemEssentiaOmniVirtuti := by
  have ha6 := thm_II_II_q58_a6 M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD6, _⟩
  rcases hD6 with ⟨hNB, hObj, _, hRes, hR11, hR12, hR23, hR34⟩
  exact ⟨hNB, hObj, hRes, hR11, hR12, hR23, hR34, ha6.2.1, ha6.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaLegalis", "IustitiaParticularis", "BonumCommune", "Imperium"]
@english_summary "Landmark Disputatio theorem spanning II-II.q58.a5-a7 contrasting general legal justice (bonum commune via imperium) with distinct particular justice (singular other person), including the merged reply of q58.a6."
-/
theorem disputatio_II_II_q58_a5_to_a7_generalis_vs_particularis
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    (M.iustitiaLegalisOrdinatAdBonumCommune ∧
     M.modusGeneralitatisLegalis = .perVirtutemSiveImperium ∧
     ¬ M.iustitiaLegalisPerPraedicationem ∧
     M.iustitiaParticularisExsistit ∧
     M.iustitiaParticularisAdBonumSingulare) ∧
    disputatio_q58_a5 M ∧ disputatio_q58_a6 M ∧ disputatio_q58_a7 M := by
  have ha5 := thm_II_II_q58_a5 M hB
  have ha6 := thm_II_II_q58_a6 M hB
  have ha7 := thm_II_II_q58_a7 M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD5, hD6, hD7, _⟩
  exact ⟨⟨ha5.2.1, ha6.2.1, ha6.2.2.2.1, ha7.1, ha7.2.1⟩, hD5, hD6, hD7⟩

/--
@provenance st_id="II-II.q58.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Iustitia"]
@english_summary "Landmark Disputatio theorem for II-II.q58.a10 certifying justice observes the objective real mean (mediumRei) distinct from other moral virtues' rational mean while satisfying ad 1 (mediumReiEstEtiamMediumRationis), together with its 3 OBJ / 1 SC / 3 RES resolution map."
-/
theorem disputatio_II_II_q58_a10_medium_rei
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    (M.mediumIustitiae = .mediumRei ∧
     M.mediumAliarumVirtutum = .mediumRationis ∧
     M.mediumReiEstEtiamMediumRationis) ∧
    disputatio_q58_a10 M := by
  have ha10 := thm_II_II_q58_a10 M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD10, _⟩
  exact ⟨⟨ha10.2.1, ha10.2.2.1, ha10.2.2.2.2⟩, hD10⟩

/--
@provenance st_id="II-II.q58.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "MediumRei"]
@english_summary "Non-bijective Disputatio theorem for II-II.q58.a11 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_2, and the proper act reddere unicuique quod suum est."
-/
theorem disputatio_II_II_q58_a11_non_bijective
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q58_a11 ∧
    M.numObiectiones id_II_II_q58_a11 = 3 ∧
    M.numResponsiones id_II_II_q58_a11 = 2 ∧
    M.numResponsiones id_II_II_q58_a11 < M.numObiectiones id_II_II_q58_a11 ∧
    M.directeResponsus id_II_II_q58_a11 2 ∧
    M.resolvit id_II_II_q58_a11 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q58_a11 2 3 .refutedPremise ∧
    M.actusPropriusReddereUnicuiqueSuum := by
  have ha11 := thm_II_II_q58_a11 M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD11, _⟩
  rcases hD11 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2, ha11.1⟩
  omega

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "Iustitia", "IustitiaLegalis"]
@english_summary "Summary theorem certifying all 4 non-bijective Disputatio articles (q57.a3, q58.a2, q58.a6, q58.a11) plus the 0-SedContra structure of q58.a1."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q57_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q58_a2 ∧
    M.estArticulusNonBijectivus id_II_II_q58_a6 ∧
    M.estArticulusNonBijectivus id_II_II_q58_a11 ∧
    M.numSedContra id_II_II_q58_a1 = 0 ∧
    M.numObiectiones id_II_II_q58_a1 = 6 := by
  have h3 := disputatio_II_II_q57_a3_non_bijective M hB
  have h2 := disputatio_II_II_q58_a2_non_bijective M hB
  have h6 := disputatio_II_II_q58_a6_merged_reply M hB
  have h11 := disputatio_II_II_q58_a11_non_bijective M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD1, _⟩
  exact ⟨h3.1, h2.1, h6.1, h11.1, hD1.2.1, hD1.1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

private def canonicalWitness : II_II_Q57_Q58State where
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
  lexHumana := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .resIusta
  }
  relatioIurisLegis := {
    ipsaResIusta := fun x => x = .resIusta
    ratioIuris := fun l r => l.adBonumCommune ∧ r = .resIusta
    species := fun x =>
      match x with
      | .iusNaturalePrimarium  => .iusNaturale
      | .iusPositivumCivile    => .iusPositivum
      | .iusGentiumInterGentes => .iusGentium
      | .iusPaternumDomesticum => .iusPaternum
      | .iusDominativumHeri    => .iusDominativum
      | _                      => .iusNaturale
    estAlteritas := fun x => x = .resIusta
  }
  distIusEtLex := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distLegalisEtVirtute := {
    idemRe := fun a b =>
      (a = .iustitiaLegalis ∧ b = .virtusAliaMoralis) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  qualIusSimpliciter := {
    simpliciter := fun x => x = .iusNaturalePrimarium
    secundumQuid := fun r x =>
      (r = ratio_ExNaturaRei ∧ x = .iusGentiumInterGentes) ∨
      (r = ratio_Paterna ∧ x = .iusPaternumDomesticum) ∨
      (r = ratio_Dominativa ∧ x = .iusDominativumHeri)
  }
  qualIustitiaAdAlterum := {
    simpliciter := fun x => x = .iustitiaParticularis ∨ x = .iustitiaLegalis
    secundumQuid := fun r x => r = ratio_Metaphorice ∧ x = .passioSensibilis
  }
  qualGeneraleVirtus := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      (r = ratio_SecundumHabitum ∧ x = .iustitiaParticularis) ∨
      (r = ratio_QuoadMateriam ∧ x = .iustitiaParticularis) ∨
      (r = ratio_PerVirtutem ∧ x = .iustitiaLegalis)
  }
  iusEstObiectumIustitiae := True
  iusEstIdemQuodLex := False
  divisioIurisConveniens := True
  iusNaturaleExNaturaRei := True
  iusPositivumExCondicto := True
  iusNaturaleEtPositivumDisiuncta := True
  iusGentiumRationeInterGentes := True
  iusGentiumCommunisAnimalibus := False
  iusGentiumExCondicto := False
  iusPaternumEstAlterius := True
  iusPaternumSimpliciter := False
  iusDominativumEstAlterius := True
  iusDominativumSimpliciter := False
  modusAlteritatisLoci := fun x =>
    match x with
    | .resIusta              => .alteritasSimpliciter
    | .iusPaternumDomesticum => .alteritasDomesticaPaterna
    | .iusDominativumHeri    => .alteritasDominativa
    | .passioSensibilis      => .alteritasMetaphoricaIntraSe
    | _                      => .alteritasSimpliciter
  definitioIustitiaeConveniens := True
  iustitiaEstHabitus := True
  voluntasPerpetuaEtConstans := True
  iustitiaSemperAdAlterum := True
  iustitiaIntraSeProprie := False
  iustitiaEstVirtusMoralis := True
  bonumFacitActumEtHominem := True
  genusActusIustitiae := .actusHumanus
  subiectumIustitiae := .voluntas
  subiectumAliaeVirtutis := .appetitusConcupiscibilis
  iustitiaLegalisOrdinatAdBonumCommune := True
  iustitiaLegalisImperatAliasVirtutes := True
  modusGeneralitatisLegalis := .perVirtutemSiveImperium
  iustitiaLegalisPerPraedicationem := False
  iustitiaLegalisIdemEssentiaOmniVirtuti := False
  iustitiaParticularisExsistit := True
  iustitiaParticularisAdBonumSingulare := True
  materiaIustitiaeParticularis := .operatioExterna
  iustitiaCircaPassiones := False
  iustitiaCircaOperationesExternas := True
  mediumIustitiae := .mediumRei
  mediumAliarumVirtutum := .mediumRationis
  mediumReiEstEtiamMediumRationis := True
  actusPropriusReddereUnicuiqueSuum := True
  iustitiaLegalisPraecipuaInterMorales := True
  iustitiaParticularisPraecipuaSubiecto := True
  bonumCommuneExceditPrivatum := True
  numObiectiones := fun aid =>
    if aid = id_II_II_q58_a1 then 6
    else if aid = id_II_II_q58_a2 ∨ aid = id_II_II_q58_a6 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q58_a1 then 0 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q58_a1 then 6
    else if aid = id_II_II_q57_a3 ∨ aid = id_II_II_q58_a11 then 2
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q57_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q57_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q57_a3 ∧ ((res = 1 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q57_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q58_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨ (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q58_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q57_a3 ∧ obj = 1) ∨
    (aid = id_II_II_q58_a2 ∧ obj = 2) ∨
    (aid = id_II_II_q58_a11 ∧ obj = 2)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q57_a3 ∨ aid = id_II_II_q58_a2 ∨
    aid = id_II_II_q58_a6 ∨ aid = id_II_II_q58_a11

/--
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "BonumCommune", "MediumRei"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q57_Q58State, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨defaultIP_301_holds, defaultIP_302_holds, defaultIP_303_holds,
          defaultIP_304_holds, defaultIP_305_holds, ?_⟩
  simp [canonicalWitness, estLexVera,
        disputatio_q57_a1, disputatio_q57_a2, disputatio_q57_a3, disputatio_q57_a4,
        disputatio_q58_a1, disputatio_q58_a2, disputatio_q58_a3, disputatio_q58_a4,
        disputatio_q58_a5, disputatio_q58_a6, disputatio_q58_a7, disputatio_q58_a8,
        disputatio_q58_a9, disputatio_q58_a10, disputatio_q58_a11, disputatio_q58_a12,
        id_II_II_q57_a1, id_II_II_q57_a2, id_II_II_q57_a3, id_II_II_q57_a4,
        id_II_II_q58_a1, id_II_II_q58_a2, id_II_II_q58_a3, id_II_II_q58_a4,
        id_II_II_q58_a5, id_II_II_q58_a6, id_II_II_q58_a7, id_II_II_q58_a8,
        id_II_II_q58_a9, id_II_II_q58_a10, id_II_II_q58_a11, id_II_II_q58_a12,
        ratio_ExNaturaRei, ratio_Paterna, ratio_Dominativa,
        ratio_SecundumHabitum, ratio_Metaphorice, ratio_PerVirtutem,
        ratio_PerEssentiam, ratio_QuoadMateriam]

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Lex", "IustitiaLegalis", "MediumRei"]
@english_summary "Non-vacuity proof demonstrating representative mutant states (collapsing Ius into Lex, generality per praedicationem, or rational mean for justice) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q57_Q58State, M.iusEstIdemQuodLex ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q57_Q58State, M.iustitiaLegalisPerPraedicationem ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q57_Q58State, M.mediumIustitiae = .mediumRationis ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with iusEstIdemQuodLex := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with iustitiaLegalisPerPraedicationem := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with mediumIustitiae := .mediumRationis }, rfl, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q57_a1 _ hB).2.2.2.2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q58_a6 _ hB).2.2.2.1 trivial
  · intro hB
    have h := (thm_II_II_q58_a10 _ hB).2.1
    cases h

/--
@provenance st_id="II-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPaternum", "IusDominativum", "Iustitia"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-301) is refuted under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q57_Q58State, RespondeoBody M) ∧
    (∀ P : @PhysicalCosmologyPremisesII_II_Q57_Q58 ModernDetachedCosmology,
      ¬ @PhysicalCosmologyPremisesII_II_Q57_Q58.ip_phys_301_household_polis_material_substrate
          ModernDetachedCosmology P) :=
  ⟨respondeoBody_satisfiable, ip_phys_301_refuted_under_modern_cosmology⟩

end FormalSumma.Adjudicated.II_II_Q57_Q58
