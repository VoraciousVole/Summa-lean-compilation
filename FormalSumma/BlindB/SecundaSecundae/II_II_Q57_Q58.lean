import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="II-II.q57.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "RatioIuris", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaGeneralis", "IustitiaLegalis", "IustitiaParticularis", "BonumCommune", "Habitus", "Virtus", "MediumRei", "MediumRationis", "Voluntas", "OperatioExterior", "Imperium"]
@english_summary "BlindB signature-first specification for ST II-II qq. 57-58 (16 articles) on Right (Ius) and Justice (Iustitia): pure Prop signatures and many-to-many Disputatio predicates without proof terms."
-/
namespace FormalSumma.BlindB.II_II_Q57_Q58

open FormalSumma.Kernel

/-! ## Auxiliary Concept-Locked Enumerations -/

/-- Classification of Scholastic reply modes matching the corpus Disputatio map. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Two senses of generality (`II-II.q58.a6`): predication vs. causal virtue. -/
inductive ModusGeneralitatis where
  | perPraedicationem
  | perVirtutem
  deriving DecidableEq, Repr

/-- Soul powers considered as candidate subjects of justice (`II-II.q58.a4`). -/
inductive PotentiaSubiecti where
  | intellectus
  | voluntas
  | appetitusIrascibilis
  | appetitusConcupiscibilis
  deriving DecidableEq, Repr

/-- Modes of otherness (*alteritas*) grounding right and justice (`II-II.q57.a4`, `II-II.q58.a2`). -/
inductive ModusAlteritatis where
  | alteritasSimpliciter
  | alteritasPaterna
  | alteritasDominativa
  | alteritasMetaphorica
  deriving DecidableEq, Repr

/-- Species of justice (`II-II.q58.a5-a7`). -/
inductive GenusIustitiae where
  | generalisLegalis
  | particularis
  deriving DecidableEq, Repr

/-- Structural metadata summarizing the many-to-many Disputatio shape of an article. -/
structure DisputatioMeta where
  stId         : ArticulusId
  regestum     : RegestumLogicum
  objCount     : Nat
  scCount      : Nat
  resCount     : Nat
  nonBijective : Bool
  deriving DecidableEq, Repr

/-! ## Canonical Article Identifiers and Disputatio Metadata -/

def id_II_II_q57_a1 : ArticulusId := ⟨"II-II.q57.a1"⟩
def id_II_II_q57_a2 : ArticulusId := ⟨"II-II.q57.a2"⟩
def id_II_II_q57_a3 : ArticulusId := ⟨"II-II.q57.a3"⟩
def id_II_II_q57_a4 : ArticulusId := ⟨"II-II.q57.a4"⟩
def id_II_II_q58_a1 : ArticulusId := ⟨"II-II.q58.a1"⟩
def id_II_II_q58_a2 : ArticulusId := ⟨"II-II.q58.a2"⟩
def id_II_II_q58_a3 : ArticulusId := ⟨"II-II.q58.a3"⟩
def id_II_II_q58_a4 : ArticulusId := ⟨"II-II.q58.a4"⟩
def id_II_II_q58_a5 : ArticulusId := ⟨"II-II.q58.a5"⟩
def id_II_II_q58_a6 : ArticulusId := ⟨"II-II.q58.a6"⟩
def id_II_II_q58_a7 : ArticulusId := ⟨"II-II.q58.a7"⟩
def id_II_II_q58_a8 : ArticulusId := ⟨"II-II.q58.a8"⟩
def id_II_II_q58_a9 : ArticulusId := ⟨"II-II.q58.a9"⟩
def id_II_II_q58_a10 : ArticulusId := ⟨"II-II.q58.a10"⟩
def id_II_II_q58_a11 : ArticulusId := ⟨"II-II.q58.a11"⟩
def id_II_II_q58_a12 : ArticulusId := ⟨"II-II.q58.a12"⟩

def meta_II_II_q57_a1 : DisputatioMeta := ⟨id_II_II_q57_a1, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q57_a2 : DisputatioMeta := ⟨id_II_II_q57_a2, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q57_a3 : DisputatioMeta := ⟨id_II_II_q57_a3, .S3_ACTION_LAW_VIRTUE, 3, 1, 2, true⟩
def meta_II_II_q57_a4 : DisputatioMeta := ⟨id_II_II_q57_a4, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a1 : DisputatioMeta := ⟨id_II_II_q58_a1, .S3_ACTION_LAW_VIRTUE, 6, 0, 6, false⟩
def meta_II_II_q58_a2 : DisputatioMeta := ⟨id_II_II_q58_a2, .S3_ACTION_LAW_VIRTUE, 4, 1, 3, true⟩
def meta_II_II_q58_a3 : DisputatioMeta := ⟨id_II_II_q58_a3, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a4 : DisputatioMeta := ⟨id_II_II_q58_a4, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a5 : DisputatioMeta := ⟨id_II_II_q58_a5, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a6 : DisputatioMeta := ⟨id_II_II_q58_a6, .S3_ACTION_LAW_VIRTUE, 4, 1, 3, true⟩
def meta_II_II_q58_a7 : DisputatioMeta := ⟨id_II_II_q58_a7, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a8 : DisputatioMeta := ⟨id_II_II_q58_a8, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a9 : DisputatioMeta := ⟨id_II_II_q58_a9, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a10 : DisputatioMeta := ⟨id_II_II_q58_a10, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩
def meta_II_II_q58_a11 : DisputatioMeta := ⟨id_II_II_q58_a11, .S3_ACTION_LAW_VIRTUE, 3, 1, 2, true⟩
def meta_II_II_q58_a12 : DisputatioMeta := ⟨id_II_II_q58_a12, .S3_ACTION_LAW_VIRTUE, 3, 1, 3, false⟩

/-! ## Top-Level Domain Specification Record -/

/--
Specification record for `ST II-II, qq. 57-58` (`Ius` and `Iustitia`) over a carrier type `U`.
Reuses kernel types `RelatioIurisEtLegis`, `Lex`, `SpeciesIuris`, `MediumVirtutis`,
`QualifiedPred`, `DistinctioReEtRatione`, `OrdoModalis`, and `DerivatioLegis`.
Contains only signatures and pure `Prop` predicates, with no proof obligations discharged.
-/
structure SpecII_II_Q57_Q58 (U : Type) where
  -- Kernel-integrated interfaces
  relatioIurisLegis           : RelatioIurisEtLegis U (Lex U)
  ordoModalis                 : OrdoModalis
  distinctioVirtutum          : DistinctioReEtRatione U
  qualificatioIustitiae       : QualifiedPred U Ratio
  lexDerivatio                : U → DerivatioLegis

  -- Fundamental predicates on Right (Ius), Law (Lex), and Justice (Iustitia)
  estIus                      : U → Prop
  estLex                      : U → Prop
  estIpsaResIusta             : U → Prop
  estRatioIuris               : U → U → Prop
  estObiectumIustitiae        : U → Prop
  estActusIustitiae           : U → Prop
  estIustitia                 : U → Prop
  estIustitiaGeneralis        : U → Prop
  estIustitiaParticularis     : U → Prop
  genusIustitiae              : U → GenusIustitiae

  -- Ontology of moral action, habit, virtue, and goods
  estPersona                  : U → Prop
  estHabitus                  : U → Prop
  estVirtus                   : U → Prop
  estVirtusMoralis            : U → Prop
  estBonumCommune             : U → Prop
  estBonumSingulare           : U → Prop
  estOperatioExterior         : U → Prop
  estResExterior              : U → Prop
  estPassioInterna            : U → Prop
  estCommunicatioPersonarum   : U → Prop
  estVoluntas                 : U → Prop
  estPerpetuaEtConstans       : U → Prop
  estActusHumanus             : U → Prop
  genusActus                  : U → GenusActus
  redditActumEtHominemBonum   : U → Prop

  -- Commensuration, species of Ius, and alteritas
  estAdaequatioAdAlterum      : U → Prop
  estAequalitas               : U → U → Prop
  estCommensuratioExNaturaRei : U → Prop
  estCommensuratioExCondicto  : U → Prop
  estNaturalisRationisRatio   : U → Prop
  estCommunisAnimalibus       : U → Prop
  estIusSimpliciter           : U → Prop
  speciesIuris                : U → SpeciesIuris
  modusAlteritatis            : U → U → ModusAlteritatis
  estPaterFilii               : U → U → Prop
  estDominusServi             : U → U → Prop
  estAliquidEius              : U → U → Prop
  estDistinctaPersona         : U → U → Prop

  -- Justice as virtue, subject, generality, matter, mean, act, and preeminence
  subiectumVirtutis           : U → PotentiaSubiecti
  ordinatAdAlterum            : U → Prop
  ordinatAdBonum              : U → U → Prop
  imperatActumVirtutis        : U → U → Prop
  estGeneralisModus           : U → ModusGeneralitatis → Prop
  estIdemEssentiaCumVirtute   : U → U → Prop
  estMateriaPropria           : U → U → Prop
  estCircaPassiones           : U → Prop
  estCircaOperationes         : U → Prop
  mediumVirtutis              : U → MediumVirtutis
  estMediumRei                : U → Prop
  estMediumRationis           : U → Prop
  reddereUnicuiqueSuum        : U → U → U → Prop
  praecellitVirtutemMoralem   : U → U → Prop
  ratioVirtutis               : U → Ratio

  -- Many-to-many Disputatio tracking predicates
  obiectioPresent             : ArticulusId → Nat → Prop
  sedContraPresent            : ArticulusId → Nat → Prop
  respondeoPresent            : ArticulusId → Nat → Prop
  resResolvesObj              : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directRespondeoResolves     : ArticulusId → Nat → Prop

/-! ## Helper Disputatio Signatures -/

abbrev resMap {U : Type} (S : SpecII_II_Q57_Q58 U)
    (aid : ArticulusId) (resIdx objIdx : Nat) (m : ModusResolutionis) : Prop :=
  S.respondeoPresent aid resIdx ∧ S.obiectioPresent aid objIdx ∧ S.resResolvesObj aid resIdx objIdx m

abbrev directMap {U : Type} (S : SpecII_II_Q57_Q58 U)
    (aid : ArticulusId) (objIdx : Nat) : Prop :=
  S.obiectioPresent aid objIdx ∧ S.directRespondeoResolves aid objIdx

/-! ## Per-Article Bilingual Docstrings and Pure-Prop Thesis Signatures -/

/-!
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Iustitia", "Lex", "RatioIuris", "AdaequatioAdAlterum"]
@english_summary "Whether right (ius) is the object of justice: ius is the just thing itself (ipsa res iusta) adjusted to another by equality, distinct from law (lex) which is aliqualis ratio iuris."
-/
def thesis_II_II_q57_a1 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ x, S.estIus x ↔ S.estIpsaResIusta x) ∧
  (∀ x, S.estIpsaResIusta x ↔ S.relatioIurisLegis.ipsaResIusta x) ∧
  (∀ x, S.estIus x → S.estObiectumIustitiae x ∧ S.estAdaequatioAdAlterum x) ∧
  (∀ x, S.estLex x → ¬ (∀ y, S.estIus y ↔ S.estRatioIuris x y)) ∧
  (∃ l : Lex U, ∃ r, S.relatioIurisLegis.ratioIuris l r ∧ S.relatioIurisLegis.ipsaResIusta r ∧ estLexVera l) ∧
  (∀ l r, S.estLex l → S.estIus r → S.estRatioIuris l r → l ≠ r) ∧
  resMap S id_II_II_q57_a1 1 1 .refutedPremise ∧
  resMap S id_II_II_q57_a1 2 2 .refutedPremise ∧
  resMap S id_II_II_q57_a1 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "Natura", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Whether right is fittingly divided into natural right and positive right: an action is adjusted to another either by the very nature of the thing (ius naturale) or by agreement or common consent (ius positivum)."
-/
def thesis_II_II_q57_a2 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ x, S.estIus x →
    (S.speciesIuris x = .iusNaturale ↔ S.estCommensuratioExNaturaRei x) ∧
    (S.speciesIuris x = .iusPositivum ↔ S.estCommensuratioExCondicto x)) ∧
  (∀ x, S.estIus x → S.relatioIurisLegis.species x = S.speciesIuris x) ∧
  (S.ordoModalis.conveniens
    (∀ x, S.estIus x → S.speciesIuris x = .iusNaturale ∨ S.speciesIuris x = .iusPositivum ∨
      S.speciesIuris x = .iusGentium ∨ S.speciesIuris x = .iusPaternum ∨
      S.speciesIuris x = .iusDominativum)) ∧
  (∀ x, S.estCommensuratioExNaturaRei x → ¬ S.estCommensuratioExCondicto x) ∧
  resMap S id_II_II_q57_a2 1 1 .distinguishedSecundumQuid ∧
  resMap S id_II_II_q57_a2 2 2 .refutedPremise ∧
  resMap S id_II_II_q57_a2 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusNaturale", "Ratio", "Natura", "Simpliciter"]
@english_summary "Whether the right of nations is the same as the natural right: ius naturale strictly considers a thing absolutely as common to animals, whereas ius gentium considers it in its consequences as dictated by natural human reason."
-/
def thesis_II_II_q57_a3 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ x, S.speciesIuris x = .iusNaturale → S.estCommensuratioExNaturaRei x) ∧
  (∀ x, S.speciesIuris x = .iusGentium →
    S.estNaturalisRationisRatio x ∧ ¬ S.estCommunisAnimalibus x ∧ ¬ S.estCommensuratioExCondicto x) ∧
  (∃ x, S.speciesIuris x = .iusGentium ∧ S.speciesIuris x ≠ .iusNaturale) ∧
  directMap S id_II_II_q57_a3 1 ∧
  resMap S id_II_II_q57_a3 1 2 .distinguishedSecundumQuid ∧
  resMap S id_II_II_q57_a3 2 3 .refutedPremise

/-!
@provenance st_id="II-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPaternum", "IusDominativum", "Ius", "Simpliciter", "SecundumQuid"]
@english_summary "Whether paternal right and right of dominion are distinguished as special species: right simpliciter requires another simply distinct, whereas son and slave belong to father and master as something of theirs."
-/
def thesis_II_II_q57_a4 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ a b, S.estPaterFilii a b →
    S.estAliquidEius b a ∧ S.modusAlteritatis a b = .alteritasPaterna) ∧
  (∀ a b, S.estDominusServi a b →
    S.estAliquidEius b a ∧ S.modusAlteritatis a b = .alteritasDominativa) ∧
  (∀ r, S.speciesIuris r = .iusPaternum → ¬ S.estIusSimpliciter r) ∧
  (∀ r, S.speciesIuris r = .iusDominativum → ¬ S.estIusSimpliciter r) ∧
  (∀ a b, S.modusAlteritatis a b = .alteritasSimpliciter →
    S.estDistinctaPersona a b ∧ ¬ S.estAliquidEius b a) ∧
  resMap S id_II_II_q57_a4 1 1 .refutedPremise ∧
  resMap S id_II_II_q57_a4 2 2 .refutedPremise ∧
  resMap S id_II_II_q57_a4 3 3 .distinguishedSecundumQuid

/-!
@provenance st_id="II-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Habitus", "Virtus", "Conveniens"]
@english_summary "Whether justice is fittingly defined as the perpetual and steadfast (constans) will to render to each one his right: properly understood, will designates the habit in the will inclined steadily to its proper act."
-/
def thesis_II_II_q58_a1 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j →
    S.estHabitus j ∧
    S.subiectumVirtutis j = .voluntas ∧
    S.estPerpetuaEtConstans j ∧
    (∀ a b r, S.estPersona a → S.estPersona b → S.estIus r → S.reddereUnicuiqueSuum a b r →
      S.estActusIustitiae r)) ∧
  (∀ j r, S.estIustitia j → S.qualificatioIustitiae.simpliciter j ∨
    S.qualificatioIustitiae.secundumQuid r j) ∧
  (∀ k, ¬ S.sedContraPresent id_II_II_q58_a1 k) ∧
  resMap S id_II_II_q58_a1 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a1 2 2 .refutedPremise ∧
  resMap S id_II_II_q58_a1 3 3 .distinguishedSecundumQuid ∧
  resMap S id_II_II_q58_a1 4 4 .refutedPremise ∧
  resMap S id_II_II_q58_a1 5 5 .refutedPremise ∧
  resMap S id_II_II_q58_a1 6 6 .refutedPremise

/-!
@provenance st_id="II-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Simpliciter", "SecundumQuid"]
@english_summary "Whether justice is always towards another: because justice implies equality, justice properly speaking requires distinct persons (ad alterum); toward oneself it is said only metaphorically."
-/
def thesis_II_II_q58_a2 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j → S.ordinatAdAlterum j) ∧
  (∀ a b, S.estAequalitas a b → S.modusAlteritatis a b ≠ .alteritasMetaphorica →
    S.estDistinctaPersona a b) ∧
  (∀ a, S.modusAlteritatis a a = .alteritasMetaphorica) ∧
  resMap S id_II_II_q58_a2 1 1 .refutedPremise ∧
  directMap S id_II_II_q58_a2 2 ∧
  resMap S id_II_II_q58_a2 2 3 .refutedPremise ∧
  resMap S id_II_II_q58_a2 3 4 .refutedPremise

/-!
@provenance st_id="II-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Habitus", "SecundumSe", "Ratio"]
@english_summary "Whether justice is a virtue: a human virtue renders a human act and man himself good, and justice achieves this by rectifying the will's act according to reason."
-/
def thesis_II_II_q58_a3 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j →
    S.estHabitus j ∧ S.estVirtus j ∧ S.estVirtusMoralis j ∧ S.redditActumEtHominemBonum j) ∧
  (∀ j, S.estIustitia j → S.genusActus j = .actusHumanus → S.estActusHumanus j) ∧
  resMap S id_II_II_q58_a3 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a3 2 2 .distinguishedSecundumQuid ∧
  resMap S id_II_II_q58_a3 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Ratio", "Intentio"]
@english_summary "Whether justice is in the will as its subject: justice directs external operations toward another, which belongs not to intellect or sensitive appetite, but to the rational appetite (voluntas)."
-/
def thesis_II_II_q58_a4 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j → S.subiectumVirtutis j = .voluntas) ∧
  (∀ j, S.estIustitia j →
    S.subiectumVirtutis j ≠ .intellectus ∧
    S.subiectumVirtutis j ≠ .appetitusIrascibilis ∧
    S.subiectumVirtutis j ≠ .appetitusConcupiscibilis) ∧
  resMap S id_II_II_q58_a4 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a4 2 2 .refutedPremise ∧
  resMap S id_II_II_q58_a4 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus", "Imperium"]
@english_summary "Whether justice is a general virtue: legal justice directs the acts of all virtues to the common good, and is therefore a general virtue by command (imperium)."
-/
def thesis_II_II_q58_a5 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitiaGeneralis j →
    S.estIustitia j ∧
    S.genusIustitiae j = .generalisLegalis ∧
    (∃ b, S.estBonumCommune b ∧ S.ordinatAdBonum j b) ∧
    (∀ v, S.estVirtusMoralis v → S.imperatActumVirtutis j v)) ∧
  resMap S id_II_II_q58_a5 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a5 2 2 .refutedPremise ∧
  resMap S id_II_II_q58_a5 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "Essentia", "Virtus", "BonumCommune"]
@english_summary "Whether justice as a general virtue is essentially the same as all virtue: it is general not by predication (univocal essence) but by causal virtue (imperium toward the common good), hence essentially distinct from other virtues though coextensive in commanded acts."
-/
def thesis_II_II_q58_a6 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitiaGeneralis j →
    S.estGeneralisModus j .perVirtutem ∧ ¬ S.estGeneralisModus j .perPraedicationem) ∧
  (∀ j v, S.estIustitiaGeneralis j → S.estVirtusMoralis v →
    S.distinctioVirtutum.differensRatione j v ∧
    (S.ratioVirtutis j ≠ S.ratioVirtutis v → ¬ S.estIdemEssentiaCumVirtute j v)) ∧
  (∃ j v, S.estIustitiaGeneralis j ∧ S.estVirtusMoralis v ∧
    S.distinctioVirtutum.idemRe j v ∧ S.distinctioVirtutum.differensRatione j v) ∧
  resMap S id_II_II_q58_a6 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a6 1 2 .refutedPremise ∧
  resMap S id_II_II_q58_a6 2 3 .refutedPremise ∧
  resMap S id_II_II_q58_a6 3 4 .refutedPremise

/-!
@provenance st_id="II-II.q58.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus"]
@english_summary "Whether there is a particular besides a general justice: since legal justice orders to the common good, a distinct particular justice is needed to direct man immediately to the good of another singular person."
-/
def thesis_II_II_q58_a7 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∃ j, S.estIustitiaParticularis j) ∧
  (∀ j, S.estIustitiaParticularis j →
    S.estIustitia j ∧
    S.genusIustitiae j = .particularis ∧
    ¬ S.estIustitiaGeneralis j ∧
    (∃ b, S.estBonumSingulare b ∧ S.ordinatAdBonum j b)) ∧
  (∀ jg jp, S.estIustitiaGeneralis jg → S.estIustitiaParticularis jp → jg ≠ jp) ∧
  resMap S id_II_II_q58_a7 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a7 2 2 .refutedPremise ∧
  resMap S id_II_II_q58_a7 3 3 .distinguishedSecundumQuid

/-!
@provenance st_id="II-II.q58.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Ratio", "SecundumSe"]
@english_summary "Whether particular justice has a special matter: particular justice is specifically concerned with external actions and external things whereby one person communicates with another."
-/
def thesis_II_II_q58_a8 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitiaParticularis j →
    ∃ m, S.estMateriaPropria j m ∧
      (S.estOperatioExterior m ∨ S.estResExterior m) ∧
      S.estCommunicatioPersonarum m) ∧
  resMap S id_II_II_q58_a8 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a8 2 2 .distinguishedSecundumQuid ∧
  resMap S id_II_II_q58_a8 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q58.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Motus", "Ratio"]
@english_summary "Whether justice is about the passions: justice is not about internal passions (unlike virtues in the sensitive appetite), but strictly about external operations and things directed toward another."
-/
def thesis_II_II_q58_a9 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j → S.estCircaOperationes j ∧ ¬ S.estCircaPassiones j) ∧
  (∀ m, S.estPassioInterna m → ∀ j, S.estIustitiaParticularis j → ¬ S.estMateriaPropria j m) ∧
  resMap S id_II_II_q58_a9 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a9 2 2 .distinguishedSecundumQuid ∧
  resMap S id_II_II_q58_a9 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q58.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "Iustitia", "Virtus", "Ratio", "Ius"]
@english_summary "Whether the mean of justice is the real mean (medium rei): whereas other moral virtues observe only a rational mean (medium rationis), justice observes an objective real mean determined by equality of thing to thing, which is simultaneously a medium rationis."
-/
def thesis_II_II_q58_a10 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j, S.estIustitia j →
    S.mediumVirtutis j = .mediumRei ∧ S.estMediumRei j ∧ S.estMediumRationis j) ∧
  (∃ v, S.estVirtusMoralis v ∧ ¬ S.estIustitia v ∧
    S.mediumVirtutis v = .mediumRationis ∧ ¬ S.estMediumRei v ∧ S.estMediumRationis v) ∧
  resMap S id_II_II_q58_a10 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a10 2 2 .distinguishedSecundumQuid ∧
  resMap S id_II_II_q58_a10 3 3 .refutedPremise

/-!
@provenance st_id="II-II.q58.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "MediumRei", "Virtus"]
@english_summary "Whether the act of justice is to render to each one his own: because justice deals with external operations insofar as they establish equality according to what is due, its proper act is reddere unicuique quod suum est."
-/
def thesis_II_II_q58_a11 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ r, S.estActusIustitiae r ↔ ∃ a b, S.estPersona a ∧ S.estPersona b ∧ S.reddereUnicuiqueSuum a b r) ∧
  (∀ j, S.estIustitia j → ∃ a b r, S.reddereUnicuiqueSuum a b r ∧ S.estOperatioExterior r) ∧
  resMap S id_II_II_q58_a11 1 1 .refutedPremise ∧
  directMap S id_II_II_q58_a11 2 ∧
  resMap S id_II_II_q58_a11 2 3 .refutedPremise

/-!
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus", "Simpliciter"]
@english_summary "Whether justice stands foremost among all moral virtues: legal justice excels all moral virtues by its ordination to the common good, and particular justice excels the remaining moral virtues both by its subject (the will) and by its object (the good of another)."
-/
def thesis_II_II_q58_a12 {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  (∀ j v, S.estIustitiaGeneralis j → S.estVirtusMoralis v → j ≠ v →
    S.praecellitVirtutemMoralem j v) ∧
  (∀ j v, S.estIustitiaParticularis j → S.estVirtusMoralis v → ¬ S.estIustitia v →
    S.subiectumVirtutis j = .voluntas ∧ S.praecellitVirtutemMoralem j v) ∧
  resMap S id_II_II_q58_a12 1 1 .refutedPremise ∧
  resMap S id_II_II_q58_a12 2 2 .refutedPremise ∧
  resMap S id_II_II_q58_a12 3 3 .refutedPremise

/-! ## Cluster-Level Conjunctions -/

/-- Complete conjunction of all 16 article thesis signatures for `II_II_Q57_Q58_IusEtIustitia`. -/
abbrev AllTheses {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  thesis_II_II_q57_a1 S ∧ thesis_II_II_q57_a2 S ∧ thesis_II_II_q57_a3 S ∧ thesis_II_II_q57_a4 S ∧
  thesis_II_II_q58_a1 S ∧ thesis_II_II_q58_a2 S ∧ thesis_II_II_q58_a3 S ∧ thesis_II_II_q58_a4 S ∧
  thesis_II_II_q58_a5 S ∧ thesis_II_II_q58_a6 S ∧ thesis_II_II_q58_a7 S ∧ thesis_II_II_q58_a8 S ∧
  thesis_II_II_q58_a9 S ∧ thesis_II_II_q58_a10 S ∧ thesis_II_II_q58_a11 S ∧ thesis_II_II_q58_a12 S

/-- Summary of the 4 non-bijective Disputatio structures in `II_II_Q57_Q58_IusEtIustitia`. -/
abbrev NonBijectiveLandmarks {U : Type} (S : SpecII_II_Q57_Q58 U) : Prop :=
  directMap S id_II_II_q57_a3 1 ∧
  directMap S id_II_II_q58_a2 2 ∧
  (resMap S id_II_II_q58_a6 1 1 .refutedPremise ∧ resMap S id_II_II_q58_a6 1 2 .refutedPremise) ∧
  directMap S id_II_II_q58_a11 2

end FormalSumma.BlindB.II_II_Q57_Q58
