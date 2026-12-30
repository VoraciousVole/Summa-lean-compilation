import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Trinity

/-!
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "Paternitas", "Filiatio", "RelatioRealis", "EssentiaDivina", "PersonaDivina", "Substantia", "Hypostasis", "Suppositum", "PerSe", "Simpliciter", "Conveniens", "Ratio", "Natura", "Essentia", "Esse", "Quidditas", "Accidens", "Ens"]
@english_summary "BlindB pure specification-only formalization of ST I, qq. 27–31 (De Deo Trino: Processions, Relations, Persons, Plurality, Unity/Trinity)."
-/

namespace FormalSumma.BlindB.I_Q27_Q31_DeDeoTrino

open FormalSumma.Kernel

/-! ### Domain Types for Trinitarian Grammar, Processions, and Disputatio Mapping -/

/-- Outward transient procession vs. inward immanent procession (`ST I, q. 27, a. 1`). -/
inductive GenusProcessionis where
  | transiens
  | immanens
  deriving DecidableEq, Repr

/-- The two immanent operations of an intellectual nature (`ST I, q. 27, aa. 3, 5`). -/
inductive ActusImmanens where
  | intelligere
  | velle
  deriving DecidableEq, Repr

/-- The two divine processions (`ST I, q. 27, aa. 2, 4, 5`). -/
inductive ModusProcessionis where
  | generatioVerbi
  | spiratioAmoris
  deriving DecidableEq, Repr

/-- Correspondence between the two divine processions and the two immanent acts. -/
def actusDeProcessione : ModusProcessionis → ActusImmanens
  | .generatioVerbi => .intelligere
  | .spiratioAmoris => .velle

/-- Whether a real relation is personally constitutive through relative opposition (`ST I, q. 28, a. 4`; `q. 30, a. 2`). -/
def estRelatioPersonalis : RelatioRealis → Bool
  | .paternitas => true
  | .filiatio => true
  | .spiratioPassiva => true
  | .spiratioActiva => false

/-- Terms compared in `ST I, q. 29, a. 2`: person, hypostasis, subsistence, and essence. -/
inductive TerminusMetaphysicus where
  | persona
  | hypostasis
  | subsistentia
  | essentia
  deriving DecidableEq, Repr

/-- Grammatical polarity of terms in Trinitarian predication (`ST I, q. 31, aa. 2–4`). -/
inductive GenusTermini where
  | essentiale
  | personale
  | notionale
  deriving DecidableEq, Repr

/-- Categorematic vs. syncategorematic sense of an exclusive diction (`ST I, q. 31, aa. 3–4`). -/
inductive SensusDictioExclusiva where
  | categorematicus
  | syncategorematicus
  deriving DecidableEq, Repr

/-- Disputatio link status for non-bijective `OBJ`/`SC`/`RES` correspondence. -/
inductive StatusDisputationis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directResp
  deriving DecidableEq, Repr

/-- Disputatio node identifier (objection, sed contra, or reply). -/
inductive NodusDisputatio where
  | obj (n : Nat)
  | sc (n : Nat)
  | res (n : Nat)
  deriving DecidableEq, Repr

/-- Explicit many-to-many link from a reply (`res`) to a target node (`obj` or `sc`). -/
structure VinculumDisputatio where
  resNum : Nat
  target : NodusDisputatio
  status : StatusDisputationis
  deriving DecidableEq, Repr

/-- Formal representation of an article's Disputatio mapping, capturing non-bijective cases. -/
structure DisputatioMap where
  numObj        : Nat
  numSc         : Nat
  numRes        : Nat
  links         : List VinculumDisputatio
  directRespObj : List Nat
  deriving DecidableEq, Repr

/-- Non-bijective Disputatio map for `I.q28.a4`: 4 OBJ, 1 SC, 5 RES (`RES_5 -> SC_1: QUALIFIED_SED_CONTRA`). -/
def disputatio_I_q28_a4 : DisputatioMap :=
  { numObj := 4
    numSc := 1
    numRes := 5
    links :=
      [ { resNum := 1, target := .obj 1, status := .refutedPremise }
      , { resNum := 2, target := .obj 2, status := .refutedPremise }
      , { resNum := 3, target := .obj 3, status := .refutedPremise }
      , { resNum := 4, target := .obj 4, status := .refutedPremise }
      , { resNum := 5, target := .sc 1,  status := .qualifiedSedContra } ]
    directRespObj := [] }

/-- Non-bijective Disputatio map for `I.q29.a2`: 3 OBJ, 2 SC, 5 RES (`RES_4, RES_5 -> SC_1: QUALIFIED_SED_CONTRA`). -/
def disputatio_I_q29_a2 : DisputatioMap :=
  { numObj := 3
    numSc := 2
    numRes := 5
    links :=
      [ { resNum := 1, target := .obj 1, status := .refutedPremise }
      , { resNum := 2, target := .obj 2, status := .refutedPremise }
      , { resNum := 3, target := .obj 3, status := .refutedPremise }
      , { resNum := 4, target := .sc 1,  status := .qualifiedSedContra }
      , { resNum := 5, target := .sc 1,  status := .qualifiedSedContra } ]
    directRespObj := [] }

/-- Non-bijective Disputatio map for `I.q31.a4`: 4 OBJ, 1 SC, 3 RES (`DirectResp: OBJ_2`; `RES_3 -> OBJ_4: DISTINGUISHED_SECUNDUM_QUID`). -/
def disputatio_I_q31_a4 : DisputatioMap :=
  { numObj := 4
    numSc := 1
    numRes := 3
    links :=
      [ { resNum := 1, target := .obj 1, status := .refutedPremise }
      , { resNum := 2, target := .obj 3, status := .refutedPremise }
      , { resNum := 3, target := .obj 4, status := .distinguishedSecundumQuid } ]
    directRespObj := [2] }

/-! ### Specification Record for `I_Q27_Q31_DeDeoTrino` -/

/-- Specification interface modeling Aquinas's doctrine in `ST I, qq. 27–31`. -/
structure SpecI_Q27_Q31_DeDeoTrino (U : Type) where
  ontologia : OntologiaPrima U
  systema   : SystemaTrinitarium U
  distReRat : DistinctioReEtRatione U

  /-- Representative elements of the universe for relations, persons, and metaphysical terms. -/
  processioEl   : ModusProcessionis → U
  relatioEl     : RelatioRealis → U
  personaEl     : PersonaDivina → U
  terminusEl    : TerminusMetaphysicus → U
  actusOperatio : ActusImmanens → U

  /-- Question 27: Processions (`immanens` vs. `transiens`, `generatio` vs. `spiratio`). -/
  processioInDivinis       : ModusProcessionis → Prop
  genusProcessionis        : ModusProcessionis → GenusProcessionis
  secundumSimilitudinem    : ModusProcessionis → Prop
  secundumInclinationem    : ModusProcessionis → Prop
  estGeneratio             : ModusProcessionis → Prop
  inEademNatura            : ModusProcessionis → Prop
  modusActus               : ModusProcessionis → ActusImmanens
  processioExActuImmanente : U → Prop

  /-- Question 28: Real relations, real identity with essence, opposition, and number four. -/
  estRelatioRealis         : RelatioRealis → Prop
  estRelatioRationisTantum : RelatioRealis → Prop
  estAccidensInhaerens     : RelatioRealis → Prop
  oppositioRel             : RelatioRealis → RelatioRealis → Prop
  fundataInOrigine         : RelatioRealis → Prop
  exProcessione            : RelatioRealis → ModusProcessionis
  numerusRelationum        : Nat

  /-- Question 29: Definition of person, comparison with hypostasis/subsistentia/essentia, predication of God, subsistent relation. -/
  estSubstantiaIndividua   : U → Prop
  estNaturaeRationalis     : U → Prop
  estPersona               : U → Prop
  estSuppositumPerSe       : U → Prop
  estSubsistensInAlio      : U → Prop
  significatUtFormam       : U → Prop
  significatUtSuppositum   : U → Prop
  convenitDeo              : U → Prop
  estMaximePerfectum       : U → Prop
  secundumDiscursum        : U → Prop
  significatInRecto        : PersonaDivina → RelatioRealis → Prop
  significatInObliquo      : PersonaDivina → U → Prop

  /-- Question 30: Plurality, trinity of persons, numeral terms, and commonality of `persona`. -/
  numerusPersonarum        : Nat
  terminiNumeralesRealis   : Prop
  terminiNumeralesAccidens : Prop
  terminiNumeralesNegatio  : Prop
  estCommunitasRationis    : U → Prop
  estCommunitasRei         : U → Prop

  /-- Question 31: Trinity, `alius` vs. `aliud`, exclusive diction `solus` with essential and personal terms. -/
  trinitasDeterminata      : Prop
  aliusPersona             : PersonaDivina → PersonaDivina → Prop
  aliudEssentia            : PersonaDivina → PersonaDivina → Prop
  dictioExclusivaEssentia  : SensusDictioExclusiva → Prop
  dictioExclusivaPersona   : SensusDictioExclusiva → GenusTermini → Prop

  /-- Disputatio structures explicitly retained for non-bijective articles. -/
  disp_q28_a4 : DisputatioMap
  disp_q29_a2 : DisputatioMap
  disp_q31_a4 : DisputatioMap

  /-- Structural constraints encoding the Respondeo doctrines of `ST I, qq. 27–31`. -/
  q27_a1_immanens :
    ∀ m : ModusProcessionis,
      processioInDivinis m ∧
      genusProcessionis m = GenusProcessionis.immanens ∧
      genusProcessionis m ≠ GenusProcessionis.transiens

  q27_a2_generatio_verbi :
    estGeneratio ModusProcessionis.generatioVerbi ∧
    secundumSimilitudinem ModusProcessionis.generatioVerbi ∧
    inEademNatura ModusProcessionis.generatioVerbi ∧
    genusProcessionis ModusProcessionis.generatioVerbi = GenusProcessionis.immanens

  q27_a3_alia_processio :
    processioInDivinis ModusProcessionis.spiratioAmoris ∧
    modusActus ModusProcessionis.generatioVerbi = ActusImmanens.intelligere ∧
    modusActus ModusProcessionis.spiratioAmoris = ActusImmanens.velle ∧
    ModusProcessionis.generatioVerbi ≠ ModusProcessionis.spiratioAmoris

  q27_a4_spiratio_non_generatio :
    ¬ estGeneratio ModusProcessionis.spiratioAmoris ∧
    secundumInclinationem ModusProcessionis.spiratioAmoris ∧
    ¬ secundumSimilitudinem ModusProcessionis.spiratioAmoris

  q27_a5_duae_tantum_processiones :
    ∀ m : ModusProcessionis,
      m = ModusProcessionis.generatioVerbi ∨ m = ModusProcessionis.spiratioAmoris

  q28_a1_relationes_reales :
    ∀ r : RelatioRealis,
      estRelatioRealis r ∧ ¬ estRelatioRationisTantum r ∧ fundataInOrigine r

  q28_a2_idem_re_cum_essentia :
    ∀ r : RelatioRealis,
      distReRat.idemRe (relatioEl r) systema.essentiaUnica ∧
      distReRat.differensRatione (relatioEl r) systema.essentiaUnica ∧
      ¬ estAccidensInhaerens r ∧
      ontologia.gradus systema.essentiaUnica = GradusEntis.actusPurusDeus

  q28_a3_distinctio_realis_oppositione :
    ∀ r₁ r₂ : RelatioRealis,
      relatioOppositionis r₁ r₂ = true →
        oppositioRel r₁ r₂ ∧ ¬ distReRat.idemRe (relatioEl r₁) (relatioEl r₂)

  q28_a4_quattuor_relationes :
    numerusRelationum = 4 ∧
    (∀ r : RelatioRealis,
      r = .paternitas ∨ r = .filiatio ∨ r = .spiratioActiva ∨ r = .spiratioPassiva) ∧
    estRelatioPersonalis .paternitas = true ∧
    estRelatioPersonalis .filiatio = true ∧
    estRelatioPersonalis .spiratioPassiva = true ∧
    estRelatioPersonalis .spiratioActiva = false ∧
    disp_q28_a4 = disputatio_I_q28_a4

  q29_a1_definitio_personae :
    ∀ x : U, estPersona x ↔ (estSubstantiaIndividua x ∧ estNaturaeRationalis x ∧ estSuppositumPerSe x ∧ ¬ estSubsistensInAlio x)

  q29_a2_comparatio_terminorum :
    distReRat.idemRe (terminusEl .persona) (terminusEl .hypostasis) ∧
    distReRat.idemRe (terminusEl .hypostasis) (terminusEl .subsistentia) ∧
    distReRat.differensRatione (terminusEl .persona) (terminusEl .essentia) ∧
    significatUtSuppositum (terminusEl .persona) ∧
    significatUtFormam (terminusEl .essentia) ∧
    disp_q29_a2 = disputatio_I_q29_a2

  q29_a3_persona_de_deo :
    ∀ p : PersonaDivina,
      estMaximePerfectum (personaEl p) ∧
      estPersona (personaEl p) ∧
      convenitDeo (personaEl p) ∧
      ¬ secundumDiscursum (personaEl p)

  q29_a4_relatio_subsistens :
    ∀ p : PersonaDivina,
      significatInRecto p (systema.relatioConstitutiva p) ∧
      significatInObliquo p systema.essentiaUnica ∧
      distReRat.idemRe (personaEl p) systema.essentiaUnica

  q30_a1_plures_personae :
    ∃ p q : PersonaDivina,
      p ≠ q ∧
      systema.relatioConstitutiva p ≠ systema.relatioConstitutiva q ∧
      ¬ distReRat.idemRe (personaEl p) (personaEl q)

  q30_a2_tres_personae_tantum :
    numerusPersonarum = 3 ∧
    (∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus) ∧
    (∀ p : PersonaDivina, estRelatioPersonalis (systema.relatioConstitutiva p) = true)

  q30_a3_termini_numerales :
    terminiNumeralesRealis ∧ ¬ terminiNumeralesAccidens ∧ terminiNumeralesNegatio

  q30_a4_communitas_personae :
    estCommunitasRationis (terminusEl .persona) ∧ ¬ estCommunitasRei (terminusEl .persona)

  q31_a1_trinitas_in_divinis :
    trinitasDeterminata ∧
    numerusPersonarum = 3 ∧
    (∀ p : PersonaDivina, systema.essentiaPersonae p = systema.essentiaUnica)

  q31_a2_alius_non_aliud :
    aliusPersona .filius .pater ∧
    ¬ aliudEssentia .filius .pater ∧
    systema.essentiaPersonae .filius = systema.essentiaPersonae .pater

  q31_a3_exclusiva_essentiali :
    ¬ dictioExclusivaEssentia .categorematicus ∧
    dictioExclusivaEssentia .syncategorematicus

  q31_a4_exclusiva_personali :
    ¬ dictioExclusivaPersona .categorematicus .personale ∧
    ¬ dictioExclusivaPersona .syncategorematicus .essentiale ∧
    dictioExclusivaPersona .syncategorematicus .notionale ∧
    disp_q31_a4 = disputatio_I_q31_a4

/-! ### Article-Level Thesis Signatures (`ST I, qq. 27–31`, 21 Articles) -/

/--
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "Ratio", "Natura", "EssentiaDivina"]
@english_summary "There is genuine procession in God, understood not as outward transient motion or production of a creature, but as immanent intelligible emanation remaining within the divine nature."
-/
def thesis_I_q27_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.processioInDivinis .generatioVerbi ∧
    S.genusProcessionis .generatioVerbi = .immanens ∧
    S.genusProcessionis .generatioVerbi ≠ .transiens

/--
@provenance st_id="I.q27.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["GeneratioDivina", "Ratio", "Natura", "EssentiaDivina", "Simpliciter"]
@english_summary "The immanent procession of the Word in God is properly called generation because it proceeds by way of likeness into the same divine nature without material imperfection."
-/
def thesis_I_q27_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.estGeneratio .generatioVerbi ∧
    S.secundumSimilitudinem .generatioVerbi ∧
    S.inEademNatura .generatioVerbi ∧
    S.genusProcessionis .generatioVerbi = .immanens

/--
@provenance st_id="I.q27.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "Spiratio", "Ratio", "Natura"]
@english_summary "Besides the generation of the Word according to the intellect, there is another immanent procession in God, namely the procession of Love according to the will."
-/
def thesis_I_q27_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.processioInDivinis .spiratioAmoris ∧
    S.modusActus .generatioVerbi = .intelligere ∧
    S.modusActus .spiratioAmoris = .velle ∧
    S.modusActus .generatioVerbi ≠ S.modusActus .spiratioAmoris

/--
@provenance st_id="I.q27.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Spiratio", "GeneratioDivina", "Ratio", "Natura"]
@english_summary "The procession of Love in God is not generation: the will proceeds by way of inclination or impulse toward the beloved, not by formal assimilation of likeness."
-/
def thesis_I_q27_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    ¬ S.estGeneratio .spiratioAmoris ∧
    S.secundumInclinationem .spiratioAmoris ∧
    ¬ S.secundumSimilitudinem .spiratioAmoris

/--
@provenance st_id="I.q27.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "Natura", "Ratio"]
@english_summary "There are no more than two processions in God, because divine processions follow only immanent actions, and an intellectual nature possesses strictly two: understanding and willing."
-/
def thesis_I_q27_a5 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U) (m : ModusProcessionis),
    S.processioInDivinis m ∧
    (m = .generatioVerbi ∨ m = .spiratioAmoris) ∧
    (S.modusActus m = .intelligere ∨ S.modusActus m = .velle)

/--
@provenance st_id="I.q28.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "ProcessioDivina", "Natura", "Ratio"]
@english_summary "Real relations exist in God, not merely conceptual relations, because the divine processions establish real mutual order of origin within one identical nature."
-/
def thesis_I_q28_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U) (r : RelatioRealis),
    S.estRelatioRealis r ∧ ¬ S.estRelatioRationisTantum r ∧ S.fundataInOrigine r

/--
@provenance st_id="I.q28.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "EssentiaDivina", "Accidens", "Esse", "Essentia", "Ratio"]
@english_summary "Real relation in God is really identical with the divine essence, not an externally affixed accident (contra Gilbert de la Porree); relation and essence differ only conceptually in mode of signifying."
-/
def thesis_I_q28_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U) (r : RelatioRealis),
    S.distReRat.idemRe (S.relatioEl r) S.systema.essentiaUnica ∧
    S.distReRat.differensRatione (S.relatioEl r) S.systema.essentiaUnica ∧
    ¬ S.estAccidensInhaerens r ∧
    S.ontologia.gradus S.systema.essentiaUnica = .actusPurusDeus

/--
@provenance st_id="I.q28.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "RelatioOppositionis", "EssentiaDivina", "Paternitas", "Filiatio"]
@english_summary "The real relations in God are really distinguished from one another by relative opposition of origin, without compromising divine simplicity."
-/
def thesis_I_q28_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U) (r₁ r₂ : RelatioRealis),
    relatioOppositionis r₁ r₂ = true →
      S.oppositioRel r₁ r₂ ∧ ¬ S.distReRat.idemRe (S.relatioEl r₁) (S.relatioEl r₂)

/--
@provenance st_id="I.q28.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Paternitas", "Filiatio", "Spiratio", "RelatioRealis", "RelatioOppositionis"]
@english_summary "There are strictly four real relations in God—paternity, filiation, active spiration, and passive spiration (procession)—corresponding to the two processions; non-bijective Disputatio (4 OBJ, 1 SC, 5 RES, with RES_5 qualifying SC_1 that active spiration is not personally constitutive)."
-/
def thesis_I_q28_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.numerusRelationum = 4 ∧
    (∀ r : RelatioRealis, r = .paternitas ∨ r = .filiatio ∨ r = .spiratioActiva ∨ r = .spiratioPassiva) ∧
    estRelatioPersonalis .paternitas = true ∧
    estRelatioPersonalis .filiatio = true ∧
    estRelatioPersonalis .spiratioPassiva = true ∧
    estRelatioPersonalis .spiratioActiva = false ∧
    S.disp_q28_a4 = disputatio_I_q28_a4 ∧
    S.disp_q28_a4.numRes = 5 ∧
    S.disp_q28_a4.numObj = 4

/--
@provenance st_id="I.q29.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "Substantia", "Natura", "Suppositum", "PerSe", "Ratio"]
@english_summary "Person is defined (with Boethius) as an individual substance of a rational nature, i.e., a supposit subsisting per se rather than inhering in another."
-/
def thesis_I_q29_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U) (x : U),
    S.estPersona x ↔
      (S.estSubstantiaIndividua x ∧ S.estNaturaeRationalis x ∧ S.estSuppositumPerSe x ∧ ¬ S.estSubsistensInAlio x)

/--
@provenance st_id="I.q29.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "Hypostasis", "Substantia", "Essentia", "Suppositum", "Quidditas"]
@english_summary "Person, hypostasis, and subsistence signify the same subsisting individual subject (idem re) distinguished conceptually from essence (which signifies form/nature); non-bijective Disputatio (3 OBJ, 2 SC, 5 RES, with RES_4 and RES_5 both qualifying SC_1)."
-/
def thesis_I_q29_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.distReRat.idemRe (S.terminusEl .persona) (S.terminusEl .hypostasis) ∧
    S.distReRat.idemRe (S.terminusEl .hypostasis) (S.terminusEl .subsistentia) ∧
    S.distReRat.differensRatione (S.terminusEl .persona) (S.terminusEl .essentia) ∧
    S.significatUtSuppositum (S.terminusEl .persona) ∧
    S.significatUtFormam (S.terminusEl .essentia) ∧
    S.disp_q29_a2 = disputatio_I_q29_a2 ∧
    S.disp_q29_a2.numSc = 2 ∧
    S.disp_q29_a2.numRes = 5

/--
@provenance st_id="I.q29.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "PersonaDivina", "PerSe", "Ratio", "Simpliciter", "Conveniens"]
@english_summary "Because 'person' signifies what is most perfect in all nature—a subsistent individual of an intellectual nature—it is properly predicated of God, excluding discursive reasoning."
-/
def thesis_I_q29_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U) (p : PersonaDivina),
    S.estMaximePerfectum (S.personaEl p) ∧
    S.estPersona (S.personaEl p) ∧
    S.convenitDeo (S.personaEl p) ∧
    ¬ S.secundumDiscursum (S.personaEl p)

/--
@provenance st_id="I.q29.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioSubsistens", "EssentiaDivina", "Hypostasis", "Suppositum"]
@english_summary "In God, 'person' signifies a subsistent relation: directly (in recto) a relation of origin in the mode of substance, and indirectly (in obliquo) the divine essence really identical with it."
-/
def thesis_I_q29_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U) (p : PersonaDivina),
    S.significatInRecto p (S.systema.relatioConstitutiva p) ∧
    S.significatInObliquo p S.systema.essentiaUnica ∧
    S.distReRat.idemRe (S.personaEl p) S.systema.essentiaUnica

/--
@provenance st_id="I.q30.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "RelatioOppositionis", "Suppositum"]
@english_summary "Because there are real relations in God distinct by relative opposition and divine person signifies a subsistent relation, there are really several distinct Persons in God."
-/
def thesis_I_q30_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    ∃ p q : PersonaDivina,
      p ≠ q ∧
      S.systema.relatioConstitutiva p ≠ S.systema.relatioConstitutiva q ∧
      ¬ S.distReRat.idemRe (S.personaEl p) (S.personaEl q)

/--
@provenance st_id="I.q30.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Paternitas", "Filiatio", "Spiratio", "RelatioOppositionis"]
@english_summary "There are strictly three Divine Persons—Father, Son, and Holy Spirit—corresponding to the three mutually opposed personal relations (paternity, filiation, passive spiration)."
-/
def thesis_I_q30_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.numerusPersonarum = 3 ∧
    (∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus) ∧
    (∀ p : PersonaDivina, estRelatioPersonalis (S.systema.relatioConstitutiva p) = true)

/--
@provenance st_id="I.q30.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Ratio", "Accidens", "EssentiaDivina", "PersonaDivina", "Ens"]
@english_summary "Numeral terms in God denote something real—namely real distinction of Persons and undivided unity of essence—without adding any real accidental quantity, while also signifying negations of division or confusion."
-/
def thesis_I_q30_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.terminiNumeralesRealis ∧ ¬ S.terminiNumeralesAccidens ∧ S.terminiNumeralesNegatio

/--
@provenance st_id="I.q30.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "PersonaDivina", "EssentiaDivina", "Ratio", "Suppositum"]
@english_summary "The term 'person' is common to the three Divine Persons conceptually (communitas rationis), not as one numerically common thing or essence (communitas rei)."
-/
def thesis_I_q30_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.estCommunitasRationis (S.terminusEl .persona) ∧ ¬ S.estCommunitasRei (S.terminusEl .persona)

/--
@provenance st_id="I.q31.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Paternitas", "Filiatio", "Spiratio"]
@english_summary "Trinity in God signifies the determinate number of three subsistent Persons sharing one numerically identical divine essence."
-/
def thesis_I_q31_a1 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.trinitasDeterminata ∧
    S.numerusPersonarum = 3 ∧
    (∀ p : PersonaDivina, S.systema.essentiaPersonae p = S.systema.essentiaUnica)

/--
@provenance st_id="I.q31.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Suppositum", "Natura", "Paternitas", "Filiatio"]
@english_summary "The Son is rightly called 'other' in the masculine (alius, another Person/supposit) than the Father, but not 'another thing' in the neuter (aliud, another essence/nature)."
-/
def thesis_I_q31_a2 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    S.aliusPersona .filius .pater ∧
    ¬ S.aliudEssentia .filius .pater ∧
    S.systema.essentiaPersonae .filius = S.systema.essentiaPersonae .pater

/--
@provenance st_id="I.q31.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Ratio", "Simpliciter"]
@english_summary "The exclusive word 'alone' (solus) cannot be added categorematically to an essential term (which would posit solitude), but may be added syncategorematically to exclude creatures from the divine essence without excluding the other Persons."
-/
def thesis_I_q31_a3 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    ¬ S.dictioExclusivaEssentia .categorematicus ∧
    S.dictioExclusivaEssentia .syncategorematicus

/--
@provenance st_id="I.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Paternitas", "Ratio", "Simpliciter"]
@english_summary "An exclusive diction joined to a personal term is false categorematically and false syncategorematically with an essential predicate (e.g., 'the Father alone is God'), yet true syncategorematically with a notional predicate (e.g., 'the Father alone is Father'); non-bijective Disputatio (4 OBJ, 1 SC, 3 RES, with DirectResp for OBJ_2 and RES_3 distinguishing OBJ_4 secundum quid)."
-/
def thesis_I_q31_a4 : Prop :=
  ∀ (U : Type) (S : SpecI_Q27_Q31_DeDeoTrino U),
    ¬ S.dictioExclusivaPersona .categorematicus .personale ∧
    ¬ S.dictioExclusivaPersona .syncategorematicus .essentiale ∧
    S.dictioExclusivaPersona .syncategorematicus .notionale ∧
    S.disp_q31_a4 = disputatio_I_q31_a4 ∧
    S.disp_q31_a4.directRespObj = [2] ∧
    S.disp_q31_a4.numObj = 4 ∧
    S.disp_q31_a4.numRes = 3

end FormalSumma.BlindB.I_Q27_Q31_DeDeoTrino
