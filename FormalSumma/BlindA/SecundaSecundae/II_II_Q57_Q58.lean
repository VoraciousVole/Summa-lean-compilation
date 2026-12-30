import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="II-II.q57.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "Habitus", "Virtus", "Voluntas", "BonumCommune", "IustitiaLegalis", "Essentia", "Imperium", "MediumRei", "Simpliciter", "SecundumSe", "Conveniens", "Ratio", "Intentio", "Natura", "Esse", "Motus", "QuoadNos"]
@english_summary "Signature-only BlindA specification for Summa Theologiae II-II qq. 57-58 (Ius et Iustitia), covering all 16 articles, core Thomistic distinctions, and many-to-many Disputatio resolution maps."
-/
namespace FormalSumma.BlindA.II_II_Q57_Q58

open FormalSumma.Kernel

/-! ### Dialectical and Domain Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold mode of generality for a virtue (`II-II.q58.a6`): predication vs. power/command. -/
inductive GenusGeneralitatis where
  | perPraedicationem
  | perVirtutemSiveImperium
  deriving DecidableEq, Repr

/-- Kinds of alterity (*ad alterum*) distinguishing justice simpliciter from domestic/dominative and metaphorical senses (`II-II.q57.a4`, `II-II.q58.a2`). -/
inductive GenusAlteritatis where
  | alteritasSimpliciter
  | alteritasDomesticaPaterna
  | alteritasDominativa
  | alteritasMetaphoricaIntraSe
  deriving DecidableEq, Repr

/-- Operative powers relevant to locating justice in the rational appetite (`II-II.q58.a4`, `II-II.q58.a9`). -/
inductive GenusPotentiae where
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

/-- Canonical article identifiers for cluster `II_II_Q57_Q58_IusEtIustitia`. -/
abbrev id_II_II_q57_a1  : ArticulusId := ⟨"II-II.q57.a1"⟩
abbrev id_II_II_q57_a2  : ArticulusId := ⟨"II-II.q57.a2"⟩
abbrev id_II_II_q57_a3  : ArticulusId := ⟨"II-II.q57.a3"⟩
abbrev id_II_II_q57_a4  : ArticulusId := ⟨"II-II.q57.a4"⟩
abbrev id_II_II_q58_a1  : ArticulusId := ⟨"II-II.q58.a1"⟩
abbrev id_II_II_q58_a2  : ArticulusId := ⟨"II-II.q58.a2"⟩
abbrev id_II_II_q58_a3  : ArticulusId := ⟨"II-II.q58.a3"⟩
abbrev id_II_II_q58_a4  : ArticulusId := ⟨"II-II.q58.a4"⟩
abbrev id_II_II_q58_a5  : ArticulusId := ⟨"II-II.q58.a5"⟩
abbrev id_II_II_q58_a6  : ArticulusId := ⟨"II-II.q58.a6"⟩
abbrev id_II_II_q58_a7  : ArticulusId := ⟨"II-II.q58.a7"⟩
abbrev id_II_II_q58_a8  : ArticulusId := ⟨"II-II.q58.a8"⟩
abbrev id_II_II_q58_a9  : ArticulusId := ⟨"II-II.q58.a9"⟩
abbrev id_II_II_q58_a10 : ArticulusId := ⟨"II-II.q58.a10"⟩
abbrev id_II_II_q58_a11 : ArticulusId := ⟨"II-II.q58.a11"⟩
abbrev id_II_II_q58_a12 : ArticulusId := ⟨"II-II.q58.a12"⟩

/-- Canonical `Ratio` tokens anchoring key Scholastic distinctions in qq. 57-58. -/
abbrev ratio_SecundumSe       : Ratio := ⟨"secundum se"⟩
abbrev ratio_QuoadNos         : Ratio := ⟨"quoad nos"⟩
abbrev ratio_ExNaturaRei      : Ratio := ⟨"ex natura rei"⟩
abbrev ratio_ExCondicto       : Ratio := ⟨"ex condicto"⟩
abbrev ratio_PerVirtutem      : Ratio := ⟨"per virtutem sive imperium"⟩
abbrev ratio_PerEssentiam     : Ratio := ⟨"per essentiam sive praedicationem"⟩
abbrev ratio_Metaphorice      : Ratio := ⟨"metaphorice intra se"⟩
abbrev ratio_Paterna          : Ratio := ⟨"paterna"⟩
abbrev ratio_Dominativa       : Ratio := ⟨"dominativa"⟩
abbrev ratio_SecundumHabitum  : Ratio := ⟨"secundum habitum"⟩
abbrev ratio_QuoadMateriam    : Ratio := ⟨"quoad materiam"⟩

/-! ### Top-Level Specification Structure -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Iustitia", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "Imperium", "Essentia"]
@english_summary "Core signature-only specification record for ST II-II qq. 57-58 over an abstract universe U, unifying the ontology of right (Ius), the taxonomy of its species, the definition and taxonomy of justice (Iustitia), and the many-to-many Disputatio resolution map."
-/
structure SpecII_II_Q57_Q58 (U : Type) where
  -- Kernel bridges
  relatioIurisLegis        : RelatioIurisEtLegis U U
  ordoModalis              : OrdoModalis
  lexModel                 : U → Lex U
  distIusEtLex             : DistinctioReEtRatione U
  distLegalisEtOmniVirtute : DistinctioReEtRatione U
  qualIusSimpliciter       : QualifiedPred U Ratio
  qualIustitiaAdAlterum    : QualifiedPred U Ratio
  qualGeneraleVirtus       : QualifiedPred U Ratio

  -- Core predicates on Ius (q. 57)
  estIus                   : U → Prop
  estLex                   : U → Prop
  estObiectumIustitiae     : U → Prop
  commensuratioAdAlterum   : U → U → Prop
  modusAlteritatis         : U → GenusAlteritatis
  divisioIurisConveniens   : Prop
  exNaturaReiAbsoluta      : U → Prop
  exCondictoHumano         : U → Prop
  constitutumRationeInterGentes : U → Prop
  estIusNaturalePrimarium  : U → Prop
  estIusGentiumProprium    : U → Prop
  estIusPositivumProprium  : U → Prop
  estIusPaternumProprium   : U → Prop
  estIusDominativumProprium : U → Prop
  estAliusSimpliciter      : U → Prop
  estAliquidAlterius       : U → Prop

  -- Core predicates on Iustitia (q. 58)
  estVirtus                 : U → Prop
  estVirtusMoralis          : U → Prop
  estHabitus                : U → Prop
  estIustitia               : U → Prop
  estBonumCommune           : U → Prop
  bonumIndividuum           : U → Prop
  voluntasPerpetuaConstans  : U → Prop
  redditCuiqueSuumIus       : U → U → Prop
  definitioIustitiaeConveniens : Prop
  subiectumVirtutis         : U → GenusPotentiae
  bonumFacitActumEtHominem  : U → Prop
  speciesIustitiae          : U → SpeciesIustitiae
  ordinatAdBonumCommune     : U → Prop
  ordinatAdBonumAlteriusSingularis : U → Prop
  imperatAliasVirtutes      : U → U → Prop
  estGeneraleModo           : U → GenusGeneralitatis → Prop
  estOmnisVirtusInEssentia  : U → Prop
  estIdemCumAliisSubiecto   : U → U → Prop
  materiaPropria            : U → MateriaIustitiae → Prop
  estOperatioExterna        : U → Prop
  estPassioInterna          : U → Prop
  mediumVirtutis            : U → MediumVirtutis
  actusPropriusIustitiae    : U → U → Prop
  praecipuaInterMorales     : U → Prop
  exceditBonumIndividuum    : U → U → Prop
  digniorPotentia           : GenusPotentiae → GenusPotentiae → Prop

  -- Dialectical Disputatio map (many-to-many objection/response graph)
  numObiectiones           : ArticulusId → Nat
  numSedContra             : ArticulusId → Nat
  numResponsiones          : ArticulusId → Nat
  resolvit                 : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus         : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article Specifications: Quaestio 57 (*De Iure*) -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Ratio", "Iustitia", "Simpliciter"]
@english_summary "Whether right is the object of justice? Right (ius) is the just thing itself (ipsa res iusta), ordered to another by equality and distinct from law (lex), which is a certain ratio of right. Disputatio: 3 OBJ, 1 SC, 3 RES (all REFUTED_PREMISE)."
-/
def thesis_II_II_q57_a1 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ r, S.estIus r ↔ (S.relatioIurisLegis.ipsaResIusta r ∧ S.relatioIurisLegis.estAlteritas r)) ∧
  (∀ r, S.estIus r → S.estObiectumIustitiae r) ∧
  (∀ l r, S.estLex l → S.estIus r →
    S.relatioIurisLegis.ratioIuris l r ∧ ¬ S.distIusEtLex.idemRe l r ∧ S.distIusEtLex.differensRatione l r) ∧
  (∀ l, S.estLex l → estLexVera (S.lexModel l)) ∧
  (∃ r, S.estIus r ∧ ¬ S.estLex r) ∧
  -- Disputatio signature (bijective: 3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q57_a1 = 3 ∧
  S.numSedContra id_II_II_q57_a1 = 1 ∧
  S.numResponsiones id_II_II_q57_a1 = 3 ∧
  S.resolvit id_II_II_q57_a1 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q57_a1 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q57_a1 3 3 .refutedPremise

/--
@provenance st_id="II-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IusNaturale", "IusPositivum", "Natura", "Conveniens", "Ratio"]
@english_summary "Whether right is fittingly divided into natural right and positive right? Yes: right is adjusted to another either from the nature of the thing (ius naturale) or by human agreement/compact (ius positivum). Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1 DISTINGUISHED_SECUNDUM_QUID; RES_2, RES_3 REFUTED_PREMISE)."
-/
def thesis_II_II_q57_a2 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  S.ordoModalis.conveniens S.divisioIurisConveniens ∧
  (∀ r, S.estIus r →
    (S.exNaturaReiAbsoluta r ∧ S.relatioIurisLegis.species r = .iusNaturale) ∨
    (S.exCondictoHumano r ∧ S.relatioIurisLegis.species r = .iusPositivum) ∨
    S.relatioIurisLegis.species r = .iusGentium ∨
    S.relatioIurisLegis.species r = .iusPaternum ∨
    S.relatioIurisLegis.species r = .iusDominativum) ∧
  (∀ r, S.estIusNaturalePrimarium r ↔
    (S.estIus r ∧ S.exNaturaReiAbsoluta r ∧ S.relatioIurisLegis.species r = .iusNaturale)) ∧
  (∀ r, S.estIusPositivumProprium r ↔
    (S.estIus r ∧ S.exCondictoHumano r ∧ S.relatioIurisLegis.species r = .iusPositivum)) ∧
  (∀ r, ¬ (S.estIusNaturalePrimarium r ∧ S.estIusPositivumProprium r)) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q57_a2 = 3 ∧
  S.numSedContra id_II_II_q57_a2 = 1 ∧
  S.numResponsiones id_II_II_q57_a2 = 3 ∧
  S.resolvit id_II_II_q57_a2 1 1 .distinguishedSecundumQuid ∧
  S.resolvit id_II_II_q57_a2 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q57_a2 3 3 .refutedPremise

/--
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusNaturale", "Natura", "Ratio", "Simpliciter", "SecundumSe"]
@english_summary "Whether the right of nations is the same as the natural right? Strictly speaking, natural right follows a thing's absolute nature whereas ius gentium follows what natural reason establishes among all nations in view of consequence/utility; hence ius gentium is distinct from absolute natural right while related to it secundum quid. NON-BIJECTIVE Disputatio: 3 OBJ, 1 SC, 2 RES (RES_1->OBJ_2 DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_3 REFUTED_PREMISE; DirectResp OBJ_1)."
-/
def thesis_II_II_q57_a3 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ r, S.estIusGentiumProprium r ↔
    (S.estIus r ∧ S.constitutumRationeInterGentes r ∧ S.relatioIurisLegis.species r = .iusGentium)) ∧
  (∀ r, S.estIusGentiumProprium r → ¬ S.exNaturaReiAbsoluta r) ∧
  (∀ r, S.estIusGentiumProprium r →
    ¬ S.qualIusSimpliciter.simpliciter r ∧ S.qualIusSimpliciter.secundumQuid ratio_ExNaturaRei r) ∧
  (∀ r, S.estIusNaturalePrimarium r → S.qualIusSimpliciter.simpliciter r) ∧
  -- Non-bijective Disputatio signature (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_1)
  S.estArticulusNonBijectivus id_II_II_q57_a3 ∧
  S.numObiectiones id_II_II_q57_a3 = 3 ∧
  S.numSedContra id_II_II_q57_a3 = 1 ∧
  S.numResponsiones id_II_II_q57_a3 = 2 ∧
  S.directeResponsus id_II_II_q57_a3 1 ∧
  S.resolvit id_II_II_q57_a3 1 2 .distinguishedSecundumQuid ∧
  S.resolvit id_II_II_q57_a3 2 3 .refutedPremise

/--
@provenance st_id="II-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Whether paternal right and right of dominion should be distinguished as special species? Yes: because right requires commensuration with another, a son or servant belongs in some way to the father or master, yielding ius paternum and ius dominativum as distinct special (secundum quid) species compared with civic right ad alterum simpliciter. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_1, RES_2 REFUTED_PREMISE; RES_3 DISTINGUISHED_SECUNDUM_QUID)."
-/
def thesis_II_II_q57_a4 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ r, S.estIusPaternumProprium r ↔
    (S.estIus r ∧ S.relatioIurisLegis.species r = .iusPaternum ∧
     S.modusAlteritatis r = .alteritasDomesticaPaterna ∧ S.estAliquidAlterius r)) ∧
  (∀ r, S.estIusDominativumProprium r ↔
    (S.estIus r ∧ S.relatioIurisLegis.species r = .iusDominativum ∧
     S.modusAlteritatis r = .alteritasDominativa ∧ S.estAliquidAlterius r)) ∧
  (∀ r, S.estIusPaternumProprium r →
    ¬ S.estAliusSimpliciter r ∧ S.qualIusSimpliciter.secundumQuid ratio_Paterna r) ∧
  (∀ r, S.estIusDominativumProprium r →
    ¬ S.estAliusSimpliciter r ∧ S.qualIusSimpliciter.secundumQuid ratio_Dominativa r) ∧
  (∀ r, S.estAliusSimpliciter r → S.modusAlteritatis r = .alteritasSimpliciter) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q57_a4 = 3 ∧
  S.numSedContra id_II_II_q57_a4 = 1 ∧
  S.numResponsiones id_II_II_q57_a4 = 3 ∧
  S.resolvit id_II_II_q57_a4 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q57_a4 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q57_a4 3 3 .distinguishedSecundumQuid

/-! ### Per-Article Specifications: Quaestio 58 (*De Iustitia*) -/

/--
@provenance st_id="II-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Habitus", "Virtus", "Ius", "Conveniens", "Intentio", "SecundumSe"]
@english_summary "Whether justice is fittingly defined as the perpetual and constans (steadfast) will to render to each one his right? Yes, if understood aright: justice is a habitus (named from the will/act) whereby one renders to each his due with steadfast and perpetual will. Disputatio: 6 OBJ, 0 SC, 6 RES (RES_3 DISTINGUISHED_SECUNDUM_QUID; others REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a1 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  S.ordoModalis.conveniens S.definitioIustitiaeConveniens ∧
  (∀ j, S.estIustitia j →
    S.estHabitus j ∧ S.voluntasPerpetuaConstans j ∧ (∃ x, S.estIus x ∧ S.redditCuiqueSuumIus j x)) ∧
  (∀ j, S.estIustitia j → S.qualGeneraleVirtus.secundumQuid ratio_SecundumHabitum j) ∧
  -- Disputatio signature (6 OBJ, 0 SC, 6 RES)
  S.numObiectiones id_II_II_q58_a1 = 6 ∧
  S.numSedContra id_II_II_q58_a1 = 0 ∧
  S.numResponsiones id_II_II_q58_a1 = 6 ∧
  S.resolvit id_II_II_q58_a1 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a1 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q58_a1 3 3 .distinguishedSecundumQuid ∧
  S.resolvit id_II_II_q58_a1 4 4 .refutedPremise ∧
  S.resolvit id_II_II_q58_a1 5 5 .refutedPremise ∧
  S.resolvit id_II_II_q58_a1 6 6 .refutedPremise

/--
@provenance st_id="II-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Simpliciter", "Ratio"]
@english_summary "Whether justice is always towards another? Yes: since justice implies equality, it essentially requires alterity (ad alterum); justice within a single person among the parts of the soul is spoken of only metaphorically (secundum quid). NON-BIJECTIVE Disputatio: 4 OBJ, 1 SC, 3 RES (RES_1->OBJ_1, RES_2->OBJ_3, RES_3->OBJ_4 REFUTED_PREMISE; DirectResp OBJ_2)."
-/
def thesis_II_II_q58_a2 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j →
    S.qualIustitiaAdAlterum.simpliciter j ∧
    (∃ r, S.commensuratioAdAlterum j r ∧ S.modusAlteritatis r = .alteritasSimpliciter)) ∧
  (∀ j, S.modusAlteritatis j = .alteritasMetaphoricaIntraSe →
    ¬ S.qualIustitiaAdAlterum.simpliciter j ∧
    S.qualIustitiaAdAlterum.secundumQuid ratio_Metaphorice j) ∧
  -- Non-bijective Disputatio signature (4 OBJ, 1 SC, 3 RES, DirectResp OBJ_2)
  S.estArticulusNonBijectivus id_II_II_q58_a2 ∧
  S.numObiectiones id_II_II_q58_a2 = 4 ∧
  S.numSedContra id_II_II_q58_a2 = 1 ∧
  S.numResponsiones id_II_II_q58_a2 = 3 ∧
  S.directeResponsus id_II_II_q58_a2 2 ∧
  S.resolvit id_II_II_q58_a2 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a2 2 3 .refutedPremise ∧
  S.resolvit id_II_II_q58_a2 3 4 .refutedPremise

/--
@provenance st_id="II-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Habitus", "BonumCommune", "Ratio"]
@english_summary "Whether justice is a virtue? Yes: a human virtue renders a human act and man himself good; justice does this by rectifying human acts according to rational equality toward another, so it is truly a moral virtue. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_2 DISTINGUISHED_SECUNDUM_QUID; RES_1, RES_3 REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a3 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j → S.bonumFacitActumEtHominem j) ∧
  (∀ j, S.bonumFacitActumEtHominem j → S.estVirtus j) ∧
  (∀ j, S.estIustitia j → S.estVirtus j ∧ S.estVirtusMoralis j) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a3 = 3 ∧
  S.numSedContra id_II_II_q58_a3 = 1 ∧
  S.numResponsiones id_II_II_q58_a3 = 3 ∧
  S.resolvit id_II_II_q58_a3 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a3 2 2 .distinguishedSecundumQuid ∧
  S.resolvit id_II_II_q58_a3 3 3 .refutedPremise

/--
@provenance st_id="II-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Intentio", "Motus", "Ratio"]
@english_summary "Whether justice is in the will as its subject? Yes: the subject of a virtue is the power whose act that virtue aims at rectifying; since justice directs man's operations toward others, its subject is the rational appetite (voluntas), not the intellect or sensitive passions. Disputatio: 3 OBJ, 1 SC, 3 RES (all REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a4 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j → S.subiectumVirtutis j = .voluntas) ∧
  (∀ j, S.estIustitia j →
    S.subiectumVirtutis j ≠ .intellectus ∧
    S.subiectumVirtutis j ≠ .appetitusConcupiscibilis ∧
    S.subiectumVirtutis j ≠ .appetitusIrascibilis) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a4 = 3 ∧
  S.numSedContra id_II_II_q58_a4 = 1 ∧
  S.numResponsiones id_II_II_q58_a4 = 3 ∧
  S.resolvit id_II_II_q58_a4 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a4 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q58_a4 3 3 .refutedPremise

/--
@provenance st_id="II-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus", "Imperium"]
@english_summary "Whether justice is a general virtue? Yes: because every individual in a community stands as part to whole, legal justice (iustitia legalis) directs the acts of all other virtues to the common good (bonum commune), making justice a general virtue. Disputatio: 3 OBJ, 1 SC, 3 RES (all REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a5 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∃ j, S.estIustitia j ∧ S.speciesIustitiae j = .iustitiaLegalisGeneralis) ∧
  (∀ j, S.estIustitia j ∧ S.speciesIustitiae j = .iustitiaLegalisGeneralis →
    S.ordinatAdBonumCommune j ∧
    S.estGeneraleModo j .perVirtutemSiveImperium ∧
    (∀ v, S.estVirtusMoralis v → S.imperatAliasVirtutes j v)) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a5 = 3 ∧
  S.numSedContra id_II_II_q58_a5 = 1 ∧
  S.numResponsiones id_II_II_q58_a5 = 3 ∧
  S.resolvit id_II_II_q58_a5 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a5 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q58_a5 3 3 .refutedPremise

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaLegalis", "Essentia", "Imperium", "Virtus", "BonumCommune", "Ratio"]
@english_summary "Whether justice, as a general virtue, is essentially the same as all virtue? No: general predication (per praedicationem/essentiam) differs from generality by power/causality (per virtutem sive imperium). Legal justice is general by ordering all virtues to the common good, yet remains essentially distinct from them. NON-BIJECTIVE MERGED REPLY Disputatio: 4 OBJ, 1 SC, 3 RES (RES_1->OBJ_1,OBJ_2 REFUTED_PREMISE; RES_2->OBJ_3 REFUTED_PREMISE; RES_3->OBJ_4 REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a6 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j ∧ S.speciesIustitiae j = .iustitiaLegalisGeneralis →
    S.estGeneraleModo j .perVirtutemSiveImperium ∧
    ¬ S.estGeneraleModo j .perPraedicationem ∧
    ¬ S.estOmnisVirtusInEssentia j ∧
    S.qualGeneraleVirtus.secundumQuid ratio_PerVirtutem j ∧
    ¬ S.qualGeneraleVirtus.secundumQuid ratio_PerEssentiam j) ∧
  (∀ j v, S.estIustitia j ∧ S.speciesIustitiae j = .iustitiaLegalisGeneralis ∧
    S.estVirtusMoralis v ∧ v ≠ j →
    ¬ S.distLegalisEtOmniVirtute.idemRe j v ∧
    S.distLegalisEtOmniVirtute.differensRatione j v) ∧
  -- Non-bijective MERGED REPLY Disputatio signature (4 OBJ, 1 SC, 3 RES; RES_1 addresses BOTH OBJ_1 and OBJ_2)
  S.estArticulusNonBijectivus id_II_II_q58_a6 ∧
  S.numObiectiones id_II_II_q58_a6 = 4 ∧
  S.numSedContra id_II_II_q58_a6 = 1 ∧
  S.numResponsiones id_II_II_q58_a6 = 3 ∧
  S.resolvit id_II_II_q58_a6 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a6 1 2 .refutedPremise ∧
  S.resolvit id_II_II_q58_a6 2 3 .refutedPremise ∧
  S.resolvit id_II_II_q58_a6 3 4 .refutedPremise

/--
@provenance st_id="II-II.q58.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus", "Essentia"]
@english_summary "Whether there is a particular besides a general justice? Yes: since legal justice is not essentially the same as every virtue, besides general justice directed immediately to the common good there is a particular justice directing man immediately to another individual person. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_3 DISTINGUISHED_SECUNDUM_QUID; RES_1, RES_2 REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a7 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∃ jp, S.estIustitia jp ∧ S.speciesIustitiae jp = .iustitiaParticularis ∧
    S.ordinatAdBonumAlteriusSingularis jp) ∧
  (∃ jg jp, S.estIustitia jg ∧ S.estIustitia jp ∧
    S.speciesIustitiae jg = .iustitiaLegalisGeneralis ∧
    S.speciesIustitiae jp = .iustitiaParticularis ∧
    jg ≠ jp) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a7 = 3 ∧
  S.numSedContra id_II_II_q58_a7 = 1 ∧
  S.numResponsiones id_II_II_q58_a7 = 3 ∧
  S.resolvit id_II_II_q58_a7 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a7 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q58_a7 3 3 .distinguishedSecundumQuid

/--
@provenance st_id="II-II.q58.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Ratio", "SecundumSe"]
@english_summary "Whether particular justice has a special matter? Yes: whatever can be rectified by reason is matter of moral virtue, and particular justice has external operations and things insofar as one person is coordinated to another by them as its proper matter. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_2 DISTINGUISHED_SECUNDUM_QUID; RES_1, RES_3 REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a8 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ jp, S.estIustitia jp ∧ S.speciesIustitiae jp = .iustitiaParticularis →
    S.materiaPropria jp .operatioExterna ∧
    ¬ S.materiaPropria jp .passioInterna ∧
    S.qualGeneraleVirtus.secundumQuid ratio_QuoadMateriam jp) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a8 = 3 ∧
  S.numSedContra id_II_II_q58_a8 = 1 ∧
  S.numResponsiones id_II_II_q58_a8 = 3 ∧
  S.resolvit id_II_II_q58_a8 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a8 2 2 .distinguishedSecundumQuid ∧
  S.resolvit id_II_II_q58_a8 3 3 .refutedPremise

/--
@provenance st_id="II-II.q58.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Motus", "Intentio", "Ratio", "Virtus"]
@english_summary "Whether justice is about the passions? No: justice is in the will and concerns external operations directed toward another, not internal passions of the sensitive appetite. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_2 DISTINGUISHED_SECUNDUM_QUID; RES_1, RES_3 REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a9 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j →
    S.subiectumVirtutis j = .voluntas ∧
    S.materiaPropria j .operatioExterna ∧
    ¬ S.materiaPropria j .passioInterna) ∧
  (∀ x, S.estPassioInterna x → ¬ S.estOperatioExterna x) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a9 = 3 ∧
  S.numSedContra id_II_II_q58_a9 = 1 ∧
  S.numResponsiones id_II_II_q58_a9 = 3 ∧
  S.resolvit id_II_II_q58_a9 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a9 2 2 .distinguishedSecundumQuid ∧
  S.resolvit id_II_II_q58_a9 3 3 .refutedPremise

/--
@provenance st_id="II-II.q58.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Ratio", "Virtus", "QuoadNos"]
@english_summary "Whether the mean of justice is the real mean? Yes: unlike moral virtues about passions that observe a mean of reason relative to the agent, justice observes an objective real mean (medium rei) measured in the external thing or operation itself. Disputatio: 3 OBJ, 1 SC, 3 RES (RES_2 DISTINGUISHED_SECUNDUM_QUID; RES_1, RES_3 REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a10 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j →
    S.mediumVirtutis j = .mediumRei ∧ S.mediumVirtutis j ≠ .mediumRationis) ∧
  (∀ v, S.estVirtusMoralis v ∧ ¬ S.estIustitia v →
    S.mediumVirtutis v = .mediumRationis) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a10 = 3 ∧
  S.numSedContra id_II_II_q58_a10 = 1 ∧
  S.numResponsiones id_II_II_q58_a10 = 3 ∧
  S.resolvit id_II_II_q58_a10 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a10 2 2 .distinguishedSecundumQuid ∧
  S.resolvit id_II_II_q58_a10 3 3 .refutedPremise

/--
@provenance st_id="II-II.q58.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "MediumRei", "Ratio"]
@english_summary "Whether the act of justice is to render to each one his own? Yes: since the matter of justice is an external operation insofar as it or the thing used is proportioned to another, its proper act is to render to each one what is his own (reddere unicuique quod suum est). NON-BIJECTIVE Disputatio: 3 OBJ, 1 SC, 2 RES (RES_1->OBJ_1, RES_2->OBJ_3 REFUTED_PREMISE; DirectResp OBJ_2)."
-/
def thesis_II_II_q58_a11 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j x, S.estIustitia j →
    (S.actusPropriusIustitiae j x ↔ (S.estIus x ∧ S.redditCuiqueSuumIus j x))) ∧
  -- Non-bijective Disputatio signature (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_2)
  S.estArticulusNonBijectivus id_II_II_q58_a11 ∧
  S.numObiectiones id_II_II_q58_a11 = 3 ∧
  S.numSedContra id_II_II_q58_a11 = 1 ∧
  S.numResponsiones id_II_II_q58_a11 = 2 ∧
  S.directeResponsus id_II_II_q58_a11 2 ∧
  S.resolvit id_II_II_q58_a11 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a11 2 3 .refutedPremise

/--
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus", "Esse"]
@english_summary "Whether justice stands foremost among all moral virtues? Yes: legal justice stands foremost because the common good transcends the individual good, and particular justice also surpasses the other moral virtues both by its nobler subject (the will) and because it directs man in relation to others. Disputatio: 3 OBJ, 1 SC, 3 RES (all REFUTED_PREMISE)."
-/
def thesis_II_II_q58_a12 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j ∧ S.speciesIustitiae j = .iustitiaLegalisGeneralis →
    S.praecipuaInterMorales j ∧
    (∀ b, S.bonumIndividuum b → S.ordinatAdBonumCommune j → S.exceditBonumIndividuum j b)) ∧
  (∀ jp v, S.estIustitia jp ∧ S.speciesIustitiae jp = .iustitiaParticularis ∧
    S.estVirtusMoralis v ∧ ¬ S.estIustitia v →
    S.praecipuaInterMorales jp ∧ S.digniorPotentia (S.subiectumVirtutis jp) (S.subiectumVirtutis v)) ∧
  -- Disputatio signature (3 OBJ, 1 SC, 3 RES)
  S.numObiectiones id_II_II_q58_a12 = 3 ∧
  S.numSedContra id_II_II_q58_a12 = 1 ∧
  S.numResponsiones id_II_II_q58_a12 = 3 ∧
  S.resolvit id_II_II_q58_a12 1 1 .refutedPremise ∧
  S.resolvit id_II_II_q58_a12 2 2 .refutedPremise ∧
  S.resolvit id_II_II_q58_a12 3 3 .refutedPremise

/-! ### Complete Cluster Specification -/

/--
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "IusNaturale", "IusPositivum", "IusGentium", "IustitiaLegalis", "MediumRei", "BonumCommune"]
@english_summary "Full conjunction of all 16 article specifications for cluster II_II_Q57_Q58_IusEtIustitia."
-/
def spec_II_II_Q57_Q58 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  thesis_II_II_q57_a1 S ∧
  thesis_II_II_q57_a2 S ∧
  thesis_II_II_q57_a3 S ∧
  thesis_II_II_q57_a4 S ∧
  thesis_II_II_q58_a1 S ∧
  thesis_II_II_q58_a2 S ∧
  thesis_II_II_q58_a3 S ∧
  thesis_II_II_q58_a4 S ∧
  thesis_II_II_q58_a5 S ∧
  thesis_II_II_q58_a6 S ∧
  thesis_II_II_q58_a7 S ∧
  thesis_II_II_q58_a8 S ∧
  thesis_II_II_q58_a9 S ∧
  thesis_II_II_q58_a10 S ∧
  thesis_II_II_q58_a11 S ∧
  thesis_II_II_q58_a12 S

end FormalSumma.BlindA.II_II_Q57_Q58
