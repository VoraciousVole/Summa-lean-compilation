import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity

/-!
@provenance st_id="I.q27.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "RelatioRealis", "Paternitas", "Filiatio", "EssentiaDivina", "PersonaDivina", "Hypostasis", "Suppositum", "Substantia", "Natura", "Ratio", "Esse", "Quidditas", "Accidens", "PerSe", "Conveniens", "Simpliciter", "Ens"]
@english_summary "BlindA pure specification for Summa Theologiae I, qq. 27–31 (De Deo Trino): divine processions, real relations, personhood, plurality and Trinity, and Trinitarian predication."
-/
namespace FormalSumma.BlindA.I_Q27_Q31_DeDeoTrino

open FormalSumma.Kernel

/-! ## Domain Vocabulary for `I_Q27_Q31_DeDeoTrino` -/

/-- Immanent divine processions (`ST I, q. 27`). -/
inductive ProcessioDivina where
  | generatioVerbi
  | spiratioAmoris
  deriving DecidableEq, Repr

/-- Directionality of procession: transient external (`adExtraTransiens`) vs. immanent (`adIntraImmanens`). -/
inductive ModusProcessionis where
  | adExtraTransiens
  | adIntraImmanens
  deriving DecidableEq, Repr

/-- Immanent operations of an immaterial intellectual nature (`ST I, q. 27, a. 5`). -/
inductive ActioImmanens where
  | intelligere
  | velle
  deriving DecidableEq, Repr

/-- Way in which a divine procession terminates (`ST I, q. 27, aa. 2, 4`). -/
inductive ModusTermini where
  | similitudoNaturae
  | inclinatioAmoris
  deriving DecidableEq, Repr

/-- Aristotelian foundations of relation (`Metaph. V`, `ST I, q. 28, a. 4`). -/
inductive FundamentumRelationis where
  | quantitas
  | actioEtPassio
  | unitasEtPluralitas
  deriving DecidableEq, Repr

/-- Conceptual senses linked to Boethian personhood (`ST I, q. 29, a. 2`). -/
inductive TerminusPersonalisMeta where
  | essentia
  | subsistentia
  | hypostasis
  | persona
  deriving DecidableEq, Repr

/-- Direct vs. oblique mode of signification (`ST I, q. 29, a. 4`). -/
inductive ModusSignificandi where
  | inRecto
  | inObliquo
  deriving DecidableEq, Repr

/-- Kind of commonality attributed to `persona` (`ST I, q. 30, a. 4`). -/
inductive ModusCommunitatis where
  | communisRe
  | communisRationeVaga
  | genusVelSpecies
  | intentioLogica
  deriving DecidableEq, Repr

/-- Function of numeral terms predicated in divinis (`ST I, q. 30, a. 3`). -/
inductive TerminusNumeralis where
  | unumEssentiale
  | tresPersonae
  | trinitas
  | quantitasDiscreta
  deriving DecidableEq, Repr

/-- Gendered otherness in Trinitarian predication (`ST I, q. 31, a. 2`). -/
inductive AlietasModus where
  | aliusSuppositum
  | aliudEssentia
  deriving DecidableEq, Repr

/-- Syntactic reading of the exclusive diction `solus` (`ST I, q. 31, a. 3`). -/
inductive SensusExclusivae where
  | categorematicus
  | syncategorematicus
  deriving DecidableEq, Repr

/-- Kind of divine term to which `solus` may be adjoined (`ST I, q. 31, aa. 3–4`). -/
inductive GenusTermini where
  | essentialis
  | personalis
  deriving DecidableEq, Repr

/-- Respectus distinguishing valid vs. invalid exclusive predication (`ST I, q. 31, aa. 3–4`). -/
inductive RespectusExclusivae where
  | excluditCreaturas
  | excluditAliasPersonas
  | excluditAliumAPersona
  | denotatSolitudinem
  deriving DecidableEq, Repr

/-! ## Explicit Non-Bijective Disputatio Graph Structures (`I.q28.a4`, `I.q29.a2`, `I.q31.a4`) -/

/-- Dialectical node inside a Scholastic article. -/
inductive NodusDisputationis where
  | obj (idx : Nat)
  | sc (idx : Nat)
  deriving DecidableEq, Repr

/-- Dialectical relation of a response edge (`RES_k -> OBJ_j | SC_j`). -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Single directed edge from a numbered `ad` response to an objection or sed contra. -/
structure ArcusResponsionis where
  resIdx  : Nat
  target  : NodusDisputationis
  relatio : GenusResponsionis
  deriving DecidableEq, Repr

/-- Structural summary of an article's many-to-many Disputatio map. -/
structure DisputatioGraph where
  stId       : ArticulusId
  numObj     : Nat
  numSc      : Nat
  numRes     : Nat
  edges      : List ArcusResponsionis
  directResp : List NodusDisputationis
  deriving DecidableEq, Repr

/-- Explicit non-bijective Disputatio graph for `I.q28.a4` (4 OBJ, 1 SC, 5 RES). -/
def disputatio_I_q28_a4 : DisputatioGraph := {
  stId := { stId := "I.q28.a4" }
  numObj := 4
  numSc := 1
  numRes := 5
  edges := [
    { resIdx := 1, target := .obj 1, relatio := .refutedPremise },
    { resIdx := 2, target := .obj 2, relatio := .refutedPremise },
    { resIdx := 3, target := .obj 3, relatio := .refutedPremise },
    { resIdx := 4, target := .obj 4, relatio := .refutedPremise },
    { resIdx := 5, target := .sc 1,  relatio := .qualifiedSedContra }
  ]
  directResp := []
}

/-- Explicit non-bijective Disputatio graph for `I.q29.a2` (3 OBJ, 2 SC, 5 RES; `RES_4, RES_5 -> SC_1`). -/
def disputatio_I_q29_a2 : DisputatioGraph := {
  stId := { stId := "I.q29.a2" }
  numObj := 3
  numSc := 2
  numRes := 5
  edges := [
    { resIdx := 1, target := .obj 1, relatio := .refutedPremise },
    { resIdx := 2, target := .obj 2, relatio := .refutedPremise },
    { resIdx := 3, target := .obj 3, relatio := .refutedPremise },
    { resIdx := 4, target := .sc 1,  relatio := .qualifiedSedContra },
    { resIdx := 5, target := .sc 1,  relatio := .qualifiedSedContra }
  ]
  directResp := []
}

/-- Explicit non-bijective Disputatio graph for `I.q31.a4` (4 OBJ, 1 SC, 3 RES; `DirectResp: OBJ_2`). -/
def disputatio_I_q31_a4 : DisputatioGraph := {
  stId := { stId := "I.q31.a4" }
  numObj := 4
  numSc := 1
  numRes := 3
  edges := [
    { resIdx := 1, target := .obj 1, relatio := .refutedPremise },
    { resIdx := 2, target := .obj 3, relatio := .refutedPremise },
    { resIdx := 3, target := .obj 4, relatio := .distinguishedSecundumQuid }
  ]
  directResp := [.obj 2]
}

/-! ## Master Specification Structure -/

/--
Unified specification signature for `ST I, qq. 27–31` (*De Deo Trino*),
parameterized by an arbitrary universe `U` of entities/notions and reusing
`FormalSumma.Kernel` types (`OntologiaPrima`, `SystemaTrinitarium`,
`DistinctioReEtRatione`, `QualifiedPred`, `OrdoModalis`).
-/
structure SpecI_Q27_Q31_DeDeoTrino (U : Type) where
  -- Kernel integrations
  ontologia          : OntologiaPrima U
  modalitas          : OrdoModalis
  trinitas           : SystemaTrinitarium (Essentia U)
  esseDivinum        : Esse U
  quidditasDivina    : Quidditas U
  naturaDivina       : Natura U
  suppositumPersonae : PersonaDivina → Suppositum U
  distEssentiaRel    : DistinctioReEtRatione U
  distMetaTermini    : DistinctioReEtRatione TerminusPersonalisMeta

  -- Reification of key Trinitarian items in `U`
  essentiaObj        : U
  relatioObj         : RelatioRealis → U
  estAccidensInhaer  : U → Prop
  estSubsistensPerSe : U → Prop
  estIncommunicabile : U → Prop
  estNaturaeRationis : U → Prop
  ratioNomen         : U → Ratio

  -- Processions (`I.q27`)
  processioValida        : ProcessioDivina → ModusProcessionis → Prop
  processioExActione     : ProcessioDivina → ActioImmanens → Prop
  processioModusTermini  : ProcessioDivina → ModusTermini → Prop
  estGeneratio           : ProcessioDivina → Prop
  estSpiratio            : ProcessioDivina → Prop
  estNomenProcessionis   : ProcessioDivina → Prop

  -- Relations (`I.q28`)
  relatioRealisInDeo       : RelatioRealis → Prop
  relatioRationisInCreato  : RelatioRealis → Prop
  relatioAdExtraCreaturae  : U → Prop
  relatioFundamentum       : RelatioRealis → FundamentumRelationis → Prop
  relatioExProcessione     : RelatioRealis → ProcessioDivina → Prop
  relatioIdemReInterSe     : RelatioRealis → RelatioRealis → Prop
  relatioDistinctaRealiter : RelatioRealis → RelatioRealis → Prop
  relatioConstituitPersonam : RelatioRealis → Prop

  -- Personhood & Boethian definition (`I.q29`)
  estPersonaDefinita      : U → Prop
  estSubstantiaIndividua  : U → Prop
  estPersonaInDivinis     : PersonaDivina → Prop
  modusPraedPersonaDeus   : AnalogiaEntis
  personaSignificat       : ModusSignificandi → TerminusPersonalisMeta → Prop
  personaSignificatRel    : ModusSignificandi → Prop
  distinguunturInCreatis  : TerminusPersonalisMeta → TerminusPersonalisMeta → Prop

  -- Plurality, numeral terms & community of `persona` (`I.q30`)
  numPersonarumExacteTres : Prop
  distinctaPersona        : PersonaDivina → PersonaDivina → Prop
  numeralePonitRealiter   : TerminusNumeralis → Prop
  numeraleEstAccidensQuant : TerminusNumeralis → Prop
  communitasPersonae      : ModusCommunitatis → Prop

  -- Trinity, otherness & exclusive dictions (`I.q31`)
  estTrinitasInDeo        : Prop
  alietasInterPersonas    : PersonaDivina → PersonaDivina → AlietasModus → Prop
  exclusivaValida         : QualifiedPred (GenusTermini × SensusExclusivae) RespectusExclusivae
  exclusivaPersonaliter   : SensusExclusivae → RespectusExclusivae → Prop

  -- Non-bijective Disputatio graphs attached to the specification
  graph_I_q28_a4 : DisputatioGraph
  graph_I_q29_a2 : DisputatioGraph
  graph_I_q31_a4 : DisputatioGraph

  -- Basic structural coherence tying the universe to the Trinitarian kernel
  cohaerentiaEssentiae :
    ∀ p : PersonaDivina, trinitas.essentiaPersonae p = trinitas.essentiaUnica
  cohaerentiaOntologica :
    ontologia.gradus essentiaObj = GradusEntis.actusPurusDeus
  cohaerentiaEssentiaIdem :
    ontologia.esseIdemCumEssentia essentiaObj
  cohaerentiaGraph_q28_a4 : graph_I_q28_a4 = disputatio_I_q28_a4
  cohaerentiaGraph_q29_a2 : graph_I_q29_a2 = disputatio_I_q29_a2
  cohaerentiaGraph_q31_a4 : graph_I_q31_a4 = disputatio_I_q31_a4
  cohaerentiaConveniens   : ∀ p : Prop, modalitas.conveniens p → modalitas.possibile p

/-! ## Twenty-One Article Theses (`I.q27.a1` – `I.q31.a4`) -/

/--
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "EssentiaDivina", "ActioImmanens", "Simpliciter"]
@english_summary "There is real procession in God, not outward/transient procession into a diverse created nature, but immanent intellectual procession remaining within the divine essence."
-/
def thesis_I_q27_a1 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∃ p : ProcessioDivina, S.processioValida p .adIntraImmanens) ∧
  (∀ p : ProcessioDivina, ¬ S.processioValida p .adExtraTransiens) ∧
  (∀ p : ProcessioDivina, S.estNomenProcessionis p)

/--
@provenance st_id="I.q27.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["GeneratioDivina", "ProcessioDivina", "Natura", "EssentiaDivina", "Simpliciter"]
@english_summary "The immanent procession of the Word in God is properly called generation because it proceeds by way of likeness in the same single divine nature."
-/
def thesis_I_q27_a2 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.estGeneratio .generatioVerbi ∧
  S.processioValida .generatioVerbi .adIntraImmanens ∧
  S.processioModusTermini .generatioVerbi .similitudoNaturae ∧
  S.processioExActione .generatioVerbi .intelligere ∧
  (∀ p : PersonaDivina, S.trinitas.essentiaPersonae p = S.trinitas.essentiaUnica)

/--
@provenance st_id="I.q27.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "Spiratio", "ActioImmanens", "Ratio"]
@english_summary "Besides the generation of the Word (intellect), there is another immanent procession in God, namely the procession of Love according to the operation of the will."
-/
def thesis_I_q27_a3 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.processioValida .spiratioAmoris .adIntraImmanens ∧
  S.processioExActione .spiratioAmoris .velle ∧
  ProcessioDivina.spiratioAmoris ≠ ProcessioDivina.generatioVerbi ∧
  S.estSpiratio .spiratioAmoris

/--
@provenance st_id="I.q27.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["GeneratioDivina", "Spiratio", "ProcessioDivina", "Simpliciter"]
@english_summary "The procession of Love in God is not generation, because the will proceeds by inclination/impulse toward the beloved rather than by assimilation into a likeness of nature."
-/
def thesis_I_q27_a4 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  ¬ S.estGeneratio .spiratioAmoris ∧
  S.estSpiratio .spiratioAmoris ∧
  S.processioModusTermini .spiratioAmoris .inclinatioAmoris ∧
  ¬ S.processioModusTermini .spiratioAmoris .similitudoNaturae

/--
@provenance st_id="I.q27.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "Natura"]
@english_summary "There are no more than two processions in God because in an immaterial intellectual nature the only immanent operations are understanding and willing."
-/
def thesis_I_q27_a5 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∀ p : ProcessioDivina, p = .generatioVerbi ∨ p = .spiratioAmoris) ∧
  (∀ a : ActioImmanens, a = .intelligere ∨ a = .velle) ∧
  (∀ p : ProcessioDivina,
    (S.processioExActione p .intelligere → p = .generatioVerbi) ∧
    (S.processioExActione p .velle → p = .spiratioAmoris))

/--
@provenance st_id="I.q28.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "ProcessioDivina", "EssentiaDivina", "Ratio"]
@english_summary "There are real relations in God arising from the immanent processions within the single divine nature, not merely relations of reason such as pertain to God's relation to creatures."
-/
def thesis_I_q28_a1 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∀ r : RelatioRealis, S.relatioRealisInDeo r) ∧
  (∀ r : RelatioRealis, ∃ p : ProcessioDivina, S.relatioExProcessione r p) ∧
  (∀ r : RelatioRealis, ¬ S.relatioRationisInCreato r) ∧
  (∀ r : RelatioRealis, ¬ S.relatioAdExtraCreaturae (S.relatioObj r))

/--
@provenance st_id="I.q28.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "EssentiaDivina", "Accidens", "Ratio", "Esse"]
@english_summary "A real relation in God is really identical with the divine essence (not an extrinsic accident as Gilbert de la Porrée held), yet differs from the essence conceptually (ratione)."
-/
def thesis_I_q28_a2 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  ∀ r : RelatioRealis,
    S.distEssentiaRel.idemRe (S.relatioObj r) S.essentiaObj ∧
    S.distEssentiaRel.differensRatione (S.relatioObj r) S.essentiaObj ∧
    ¬ S.estAccidensInhaer (S.relatioObj r) ∧
    S.estSubsistensPerSe (S.relatioObj r)

/--
@provenance st_id="I.q28.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "RelatioOppositionis", "Paternitas", "Filiatio", "Spiratio"]
@english_summary "Real relations in God are really distinguished from one another solely by relative opposition of origin."
-/
def thesis_I_q28_a3 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∀ r1 r2 : RelatioRealis,
    relatioOppositionis r1 r2 = true →
      S.relatioDistinctaRealiter r1 r2 ∧ ¬ S.relatioIdemReInterSe r1 r2) ∧
  (S.relatioDistinctaRealiter .paternitas .filiatio) ∧
  (S.relatioDistinctaRealiter .spiratioActiva .spiratioPassiva)

/--
@provenance st_id="I.q28.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "Paternitas", "Filiatio", "Spiratio", "ProcessioDivina"]
@english_summary "There are strictly four real relations in God — paternity, filiation, active spiration, and passive spiration (procession) — founded on the two immanent processions rather than quantity. Non-bijective Disputatio: 4 OBJ, 1 SC, 5 RES with RES_5 qualifying SC_1."
-/
def thesis_I_q28_a4 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∀ r : RelatioRealis,
    r = .paternitas ∨ r = .filiatio ∨ r = .spiratioActiva ∨ r = .spiratioPassiva) ∧
  (∀ r : RelatioRealis,
    S.relatioFundamentum r .actioEtPassio ∧ ¬ S.relatioFundamentum r .quantitas) ∧
  S.relatioExProcessione .paternitas .generatioVerbi ∧
  S.relatioExProcessione .filiatio .generatioVerbi ∧
  S.relatioExProcessione .spiratioActiva .spiratioAmoris ∧
  S.relatioExProcessione .spiratioPassiva .spiratioAmoris ∧
  -- Non-bijective Disputatio encoding (`4 OBJ, 1 SC, 5 RES; RES_5 -> SC_1: QUALIFIED_SED_CONTRA`)
  S.graph_I_q28_a4.numObj = 4 ∧
  S.graph_I_q28_a4.numSc = 1 ∧
  S.graph_I_q28_a4.numRes = 5 ∧
  S.graph_I_q28_a4.numRes ≠ S.graph_I_q28_a4.numObj ∧
  ({ resIdx := 5, target := .sc 1, relatio := .qualifiedSedContra } ∈ S.graph_I_q28_a4.edges)

/--
@provenance st_id="I.q29.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "Substantia", "Natura", "Ratio", "Suppositum", "PerSe"]
@english_summary "Boethius's definition of person is fitting: an individual substance of a rational nature, i.e., an incommunicable, per-se subsisting subject of an intellectual nature."
-/
def thesis_I_q29_a1 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  ∀ x : U, S.estPersonaDefinita x ↔
    (S.estSubstantiaIndividua x ∧
     S.estSubsistensPerSe x ∧
     S.estIncommunicabile x ∧
     S.estNaturaeRationis x ∧
     ¬ S.estAccidensInhaer x)

/--
@provenance st_id="I.q29.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "Hypostasis", "Essentia", "Substantia", "Suppositum", "Ratio"]
@english_summary "Essence, subsistence, hypostasis, and person differ in ratio (and are distinguished in creatures), yet are really identical in God. Non-bijective Disputatio: 3 OBJ, 2 SC, 5 RES with both RES_4 and RES_5 qualifying SC_1."
-/
def thesis_I_q29_a2 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∀ t1 t2 : TerminusPersonalisMeta,
    S.distMetaTermini.idemRe t1 t2 ∧
    (t1 ≠ t2 → S.distMetaTermini.differensRatione t1 t2)) ∧
  S.distinguunturInCreatis .essentia .hypostasis ∧
  S.distinguunturInCreatis .subsistentia .persona ∧
  -- Non-bijective Disputatio encoding (`3 OBJ, 2 SC, 5 RES; RES_4, RES_5 -> SC_1`)
  S.graph_I_q29_a2.numObj = 3 ∧
  S.graph_I_q29_a2.numSc = 2 ∧
  S.graph_I_q29_a2.numRes = 5 ∧
  S.graph_I_q29_a2.numRes ≠ S.graph_I_q29_a2.numObj ∧
  ({ resIdx := 4, target := .sc 1, relatio := .qualifiedSedContra } ∈ S.graph_I_q29_a2.edges) ∧
  ({ resIdx := 5, target := .sc 1, relatio := .qualifiedSedContra } ∈ S.graph_I_q29_a2.edges) ∧
  (∀ e ∈ S.graph_I_q29_a2.edges, e.target ≠ NodusDisputationis.sc 2)

/--
@provenance st_id="I.q29.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "PersonaDivina", "Natura", "Conveniens", "Ratio"]
@english_summary "The name 'person' signifies what is most perfect in all nature and is therefore fittingly predicated of God analogically (by eminence), not univocally or merely equivocally."
-/
def thesis_I_q29_a3 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∀ p : PersonaDivina, S.estPersonaInDivinis p) ∧
  S.modusPraedPersonaDeus ≠ AnalogiaEntis.univocum ∧
  S.modusPraedPersonaDeus ≠ AnalogiaEntis.aequivocum ∧
  S.modalitas.conveniens (∀ p : PersonaDivina, S.estPersonaInDivinis p)

/--
@provenance st_id="I.q29.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "EssentiaDivina", "Substantia", "Ratio"]
@english_summary "In God, 'person' signifies relation directly (in recto) as subsisting in the mode of substance/hypostasis, and signifies the divine essence indirectly (in obliquo)."
-/
def thesis_I_q29_a4 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.personaSignificatRel .inRecto ∧
  S.personaSignificat .inRecto .hypostasis ∧
  S.personaSignificat .inObliquo .essentia ∧
  (∀ p : PersonaDivina, S.estSubsistensPerSe (S.relatioObj (S.trinitas.relatioConstitutiva p)))

/--
@provenance st_id="I.q30.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "RelatioOppositionis", "EssentiaDivina"]
@english_summary "There are several (plural) divine persons in God because there are multiple real, mutually opposed subsistent relations sharing the one divine essence."
-/
def thesis_I_q30_a1 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  (∃ p q : PersonaDivina, p ≠ q ∧ S.distinctaPersona p q) ∧
  (∀ p q : PersonaDivina, p ≠ q →
    S.trinitas.relatioConstitutiva p ≠ S.trinitas.relatioConstitutiva q ∧
    S.trinitas.essentiaPersonae p = S.trinitas.essentiaPersonae q)

/--
@provenance st_id="I.q30.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "Paternitas", "Filiatio", "Spiratio"]
@english_summary "There are strictly three persons in God because only paternity, filiation, and passive spiration are opposed personal properties, whereas active spiration is common to Father and Son."
-/
def thesis_I_q30_a2 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.numPersonarumExacteTres ∧
  S.relatioConstituitPersonam .paternitas ∧
  S.relatioConstituitPersonam .filiatio ∧
  S.relatioConstituitPersonam .spiratioPassiva ∧
  ¬ S.relatioConstituitPersonam .spiratioActiva ∧
  (∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus)

/--
@provenance st_id="I.q30.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Accidens", "Simpliciter", "Ratio"]
@english_summary "Numeral terms in God denote something real (unity of essence or transcendental plurality of persons) rather than quantitative discrete accidents."
-/
def thesis_I_q30_a3 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.numeralePonitRealiter .unumEssentiale ∧
  S.numeralePonitRealiter .tresPersonae ∧
  S.numeralePonitRealiter .trinitas ∧
  (∀ n : TerminusNumeralis, ¬ S.numeraleEstAccidensQuant n)

/--
@provenance st_id="I.q30.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "PersonaDivina", "EssentiaDivina", "Ratio", "Suppositum"]
@english_summary "The term 'person' is common to the three divine persons by a community of ratio (as a vague individual), not by community of res (essence), nor as a genus, species, or mere logical intention."
-/
def thesis_I_q30_a4 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.communitasPersonae .communisRationeVaga ∧
  ¬ S.communitasPersonae .communisRe ∧
  ¬ S.communitasPersonae .genusVelSpecies ∧
  ¬ S.communitasPersonae .intentioLogica

/--
@provenance st_id="I.q31.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Ratio", "Simpliciter"]
@english_summary "There is Trinity in God: the name Trinitas signifies the determinate threefold number of distinct divine persons in the single undivided divine essence."
-/
def thesis_I_q31_a1 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.estTrinitasInDeo ∧
  S.numPersonarumExacteTres ∧
  S.numeralePonitRealiter .trinitas ∧
  S.distinctaPersona .pater .filius ∧
  S.distinctaPersona .pater .spiritusSanctus ∧
  S.distinctaPersona .filius .spiritusSanctus

/--
@provenance st_id="I.q31.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Suppositum", "EssentiaDivina", "Simpliciter"]
@english_summary "The Son is alius (another person/suppositum) from the Father, but not aliud (another essence or thing), preserving numerical identity of the divine essence."
-/
def thesis_I_q31_a2 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  S.alietasInterPersonas .filius .pater .aliusSuppositum ∧
  ¬ S.alietasInterPersonas .filius .pater .aliudEssentia ∧
  S.trinitas.essentiaPersonae .filius = S.trinitas.essentiaPersonae .pater

/--
@provenance st_id="I.q31.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Simpliciter", "Ratio"]
@english_summary "The exclusive word 'alone' (solus) cannot be added categorematically (denoting solitude) to an essential term, nor syncategorematically to exclude other persons, yet may exclude creatures."
-/
def thesis_I_q31_a3 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  ¬ S.exclusivaValida.simpliciter (.essentialis, .categorematicus) ∧
  ¬ S.exclusivaValida.secundumQuid .denotatSolitudinem (.essentialis, .categorematicus) ∧
  S.exclusivaValida.secundumQuid .excluditCreaturas (.essentialis, .syncategorematicus) ∧
  ¬ S.exclusivaValida.secundumQuid .excluditAliasPersonas (.essentialis, .syncategorematicus)

/--
@provenance st_id="I.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Simpliciter", "Paternitas", "Ratio"]
@english_summary "Joining 'alone' to a personal term ('the Father alone is God') is false simpliciter if it excludes Son or Spirit from the divine essence, and requires secundum quid distinction when qualifying personal paternity. Non-bijective Disputatio: 4 OBJ, 1 SC, 3 RES with OBJ_2 answered directly in Respondeo."
-/
def thesis_I_q31_a4 {U : Type} (S : SpecI_Q27_Q31_DeDeoTrino U) : Prop :=
  ¬ S.exclusivaValida.simpliciter (.personalis, .syncategorematicus) ∧
  ¬ S.exclusivaPersonaliter .syncategorematicus .excluditAliasPersonas ∧
  S.exclusivaPersonaliter .syncategorematicus .excluditAliumAPersona ∧
  -- Non-bijective Disputatio encoding (`4 OBJ, 1 SC, 3 RES; DirectResp: OBJ_2`)
  S.graph_I_q31_a4.numObj = 4 ∧
  S.graph_I_q31_a4.numSc = 1 ∧
  S.graph_I_q31_a4.numRes = 3 ∧
  S.graph_I_q31_a4.numRes ≠ S.graph_I_q31_a4.numObj ∧
  (NodusDisputationis.obj 2 ∈ S.graph_I_q31_a4.directResp) ∧
  ({ resIdx := 1, target := .obj 1, relatio := .refutedPremise } ∈ S.graph_I_q31_a4.edges) ∧
  ({ resIdx := 2, target := .obj 3, relatio := .refutedPremise } ∈ S.graph_I_q31_a4.edges) ∧
  ({ resIdx := 3, target := .obj 4, relatio := .distinguishedSecundumQuid } ∈ S.graph_I_q31_a4.edges)

end FormalSumma.BlindA.I_Q27_Q31_DeDeoTrino
