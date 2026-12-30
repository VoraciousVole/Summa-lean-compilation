import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.ImplicitPremises.I_Q27_Q31_DeDeoTrino

/-!
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "RelatioRealis", "RelatioSubsistens", "RelatioOppositionis", "Paternitas", "Filiatio", "EssentiaDivina", "PersonaDivina", "Persona", "Hypostasis", "Suppositum", "Substantia", "Natura", "Ratio", "Esse", "Essentia", "Quidditas", "Accidens", "PerSe", "Simpliciter", "Conveniens", "Ens"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 27-31 (De Deo Trino, 21 articles): divine processions, real relations, personhood, plurality and numeral terms, and Trinity with Trinitarian predication. Reconciles BlindA and BlindB specifications over FormalSumma.Kernel and explicit ImplicitPremisesI_Q27_Q31_DeDeoTrino (IP-0271..IP-0301)."
-/

namespace FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q27_Q31_DeDeoTrino

/-! ## Auxiliary Domain Vocabulary & Disputatio Types -/

/-- Canonical identifiers for all 21 articles in cluster `I_Q27_Q31_DeDeoTrino`. -/
inductive ArticulusCluster where
  | I_q27_a1 | I_q27_a2 | I_q27_a3 | I_q27_a4 | I_q27_a5
  | I_q28_a1 | I_q28_a2 | I_q28_a3 | I_q28_a4
  | I_q29_a1 | I_q29_a2 | I_q29_a3 | I_q29_a4
  | I_q30_a1 | I_q30_a2 | I_q30_a3 | I_q30_a4
  | I_q31_a1 | I_q31_a2 | I_q31_a3 | I_q31_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q27_a1 => ⟨"I.q27.a1"⟩
  | .I_q27_a2 => ⟨"I.q27.a2"⟩
  | .I_q27_a3 => ⟨"I.q27.a3"⟩
  | .I_q27_a4 => ⟨"I.q27.a4"⟩
  | .I_q27_a5 => ⟨"I.q27.a5"⟩
  | .I_q28_a1 => ⟨"I.q28.a1"⟩
  | .I_q28_a2 => ⟨"I.q28.a2"⟩
  | .I_q28_a3 => ⟨"I.q28.a3"⟩
  | .I_q28_a4 => ⟨"I.q28.a4"⟩
  | .I_q29_a1 => ⟨"I.q29.a1"⟩
  | .I_q29_a2 => ⟨"I.q29.a2"⟩
  | .I_q29_a3 => ⟨"I.q29.a3"⟩
  | .I_q29_a4 => ⟨"I.q29.a4"⟩
  | .I_q30_a1 => ⟨"I.q30.a1"⟩
  | .I_q30_a2 => ⟨"I.q30.a2"⟩
  | .I_q30_a3 => ⟨"I.q30.a3"⟩
  | .I_q30_a4 => ⟨"I.q30.a4"⟩
  | .I_q31_a1 => ⟨"I.q31.a1"⟩
  | .I_q31_a2 => ⟨"I.q31.a2"⟩
  | .I_q31_a3 => ⟨"I.q31.a3"⟩
  | .I_q31_a4 => ⟨"I.q31.a4"⟩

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

/-- Immanent operations of an immaterial intellectual nature (`ST I, q. 27, aa. 3, 5`). -/
inductive ActioImmanens where
  | intelligere
  | velle
  deriving DecidableEq, Repr

/-- Canonical correspondence between the two divine processions and the two immanent acts. -/
def actioDeProcessione : ProcessioDivina → ActioImmanens
  | .generatioVerbi => .intelligere
  | .spiratioAmoris => .velle

/-- Mode in which a divine procession terminates (`ST I, q. 27, aa. 2, 4`). -/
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

/-- Whether a real relation in God is personally constitutive through relative opposition (`ST I, q. 28, a. 4`; `q. 30, a. 2`). -/
def estRelatioPersonalis : RelatioRealis → Bool
  | .paternitas      => true
  | .filiatio        => true
  | .spiratioPassiva => true
  | .spiratioActiva  => false

/-- Metaphysical terms compared with `persona` in `ST I, q. 29, a. 2`. -/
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

/-- Numeral terms predicated in divinis (`ST I, q. 30, a. 3`). -/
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

/-- Syntactic reading of the exclusive diction `solus` (`ST I, q. 31, aa. 3-4`). -/
inductive SensusExclusivae where
  | categorematicus
  | syncategorematicus
  deriving DecidableEq, Repr

/-- Kind of divine term or predicate in Trinitarian exclusive propositions (`ST I, q. 31, aa. 3-4`). -/
inductive GenusTermini where
  | essentialis
  | personalis
  | notionalis
  deriving DecidableEq, Repr

/-- Respectus distinguishing valid vs. invalid exclusive predication (`ST I, q. 31, aa. 3-4`). -/
inductive RespectusExclusivae where
  | excluditCreaturas
  | excluditAliasPersonas
  | excluditAliumAPersona
  | denotatSolitudinem
  deriving DecidableEq, Repr

/-- Dialectical node inside a Scholastic article (objection or sed contra). -/
inductive NodusDisputationis where
  | obj (idx : Nat)
  | sc (idx : Nat)
  deriving DecidableEq, Repr

/-- Dialectical relation of a numbered response (`RES_k -> OBJ_j | SC_j`). -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Directed edge from a numbered `ad` response to an objection or sed contra. -/
structure ArcusResponsionis where
  resIdx  : Nat
  target  : NodusDisputationis
  relatio : GenusResponsionis
  deriving DecidableEq, Repr

/-- Structural summary of an article's many-to-many Disputatio map. -/
structure DisputatioSignature where
  articulus  : ArticulusCluster
  numObj     : Nat
  numSc      : Nat
  numRes     : Nat
  bijective  : Bool
  edges      : List ArcusResponsionis
  directResp : List NodusDisputationis
  deriving DecidableEq, Repr

/-- Exact packet-grounded Disputatio signature for every one of the 21 articles. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q27_a1 => ⟨.I_q27_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q27_a2 => ⟨.I_q27_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q27_a3 => ⟨.I_q27_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q27_a4 => ⟨.I_q27_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q27_a5 => ⟨.I_q27_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q28_a1 => ⟨.I_q28_a1, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q28_a2 => ⟨.I_q28_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q28_a3 => ⟨.I_q28_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q28_a4 => ⟨.I_q28_a4, 4, 1, 5, false,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .sc 1,  .qualifiedSedContra⟩], []⟩
  | .I_q29_a1 => ⟨.I_q29_a1, 5, 0, 5, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .refutedPremise⟩], []⟩
  | .I_q29_a2 => ⟨.I_q29_a2, 3, 2, 5, false,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .sc 1,  .qualifiedSedContra⟩,
       ⟨5, .sc 1,  .qualifiedSedContra⟩], []⟩
  | .I_q29_a3 => ⟨.I_q29_a3, 4, 1, 4, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .distinguishedSecundumQuid⟩], []⟩
  | .I_q29_a4 => ⟨.I_q29_a4, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q30_a1 => ⟨.I_q30_a1, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .distinguishedSecundumQuid⟩], []⟩
  | .I_q30_a2 => ⟨.I_q30_a2, 5, 1, 5, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .refutedPremise⟩], []⟩
  | .I_q30_a3 => ⟨.I_q30_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q30_a4 => ⟨.I_q30_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q31_a1 => ⟨.I_q31_a1, 5, 1, 5, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .refutedPremise⟩], []⟩
  | .I_q31_a2 => ⟨.I_q31_a2, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q31_a3 => ⟨.I_q31_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩, ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q31_a4 => ⟨.I_q31_a4, 4, 1, 3, false,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 3, .refutedPremise⟩,
       ⟨3, .obj 4, .distinguishedSecundumQuid⟩], [.obj 2]⟩

/-- Explicit non-bijective Disputatio signature for `I.q28.a4`. -/
def disputatio_I_q28_a4 : DisputatioSignature := disputatioOf .I_q28_a4

/-- Explicit non-bijective Disputatio signature for `I.q29.a2`. -/
def disputatio_I_q29_a2 : DisputatioSignature := disputatioOf .I_q29_a2

/-- Explicit non-bijective Disputatio signature for `I.q31.a4`. -/
def disputatio_I_q31_a4 : DisputatioSignature := disputatioOf .I_q31_a4

/-! ## Open Canonical State Record (`I_Q27_Q31_DeDeoTrinoState`) -/

/--
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "RelatioRealis", "PersonaDivina", "EssentiaDivina", "Hypostasis", "Suppositum", "Substantia", "Natura", "Ratio", "Esse", "Quidditas", "Accidens", "PerSe", "Simpliciter", "Conveniens"]
@english_summary "Open canonical state record for ST I, qq. 27-31 (21 articles). All substantive doctrinal propositions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q27_Q31_DeDeoTrinoState where
  -- Explicit isolated bridge assumptions (`IP-0271`..`IP-0301`)
  ip : ImplicitPremisesI_Q27_Q31_DeDeoTrino

  -- Core Kernel integrations
  U                  : Type
  ontologia          : OntologiaPrima U
  modalitas          : OrdoModalis
  trinitas           : SystemaTrinitarium (Essentia U)
  esseDivinum        : Esse U
  quidditasDivina    : Quidditas U
  naturaDivina       : Natura U
  suppositumPersonae : PersonaDivina → Suppositum U
  distEssentiaRel    : DistinctioReEtRatione U
  distMetaTermini    : DistinctioReEtRatione TerminusPersonalisMeta

  -- Reified Trinitarian objects in `U`
  essentiaObj        : U
  relatioObj         : RelatioRealis → U
  personaObj         : PersonaDivina → U
  estAccidensInhaer  : U → Prop
  estSubsistensPerSe : U → Prop
  estIncommunicabile : U → Prop
  estNaturaeRationis : U → Prop
  ratioNomen         : U → Ratio

  -- Many-to-many Disputatio interface (explicitly retaining non-bijective articles)
  hasDisputatioEdge  : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode  : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts   : ArticulusCluster → Nat × Nat × Nat
  graph_I_q28_a4     : DisputatioSignature
  graph_I_q29_a2     : DisputatioSignature
  graph_I_q31_a4     : DisputatioSignature

  -- Question 27: Divine Processions (a.1-a.5)
  processioValida        : ProcessioDivina → ModusProcessionis → Prop
  processioExActione     : ProcessioDivina → ActioImmanens → Prop
  processioModusTermini  : ProcessioDivina → ModusTermini → Prop
  estGeneratio           : ProcessioDivina → Prop
  estSpiratio            : ProcessioDivina → Prop
  estNomenProcessionis   : ProcessioDivina → Prop
  inEademNaturaProc      : ProcessioDivina → Prop

  -- Question 28: Real Relations (a.1-a.4)
  relatioRealisInDeo        : RelatioRealis → Prop
  relatioRationisInCreato   : RelatioRealis → Prop
  relatioAdExtraCreaturae   : U → Prop
  relatioFundamentum        : RelatioRealis → FundamentumRelationis → Prop
  relatioExProcessione      : RelatioRealis → ProcessioDivina → Prop
  relatioIdemReInterSe      : RelatioRealis → RelatioRealis → Prop
  relatioDistinctaRealiter  : RelatioRealis → RelatioRealis → Prop
  relatioConstituitPersonam : RelatioRealis → Prop
  numerusRelationum         : Nat

  -- Question 29: Personhood & Subsistent Relation (a.1-a.4)
  estPersonaDefinita      : U → Prop
  estSubstantiaIndividua  : U → Prop
  estPersonaInDivinis     : PersonaDivina → Prop
  estMaximePerfectum      : U → Prop
  secundumDiscursum       : U → Prop
  modusPraedPersonaDeus   : AnalogiaEntis
  personaSignificat       : ModusSignificandi → TerminusPersonalisMeta → Prop
  personaSignificatRel    : ModusSignificandi → Prop
  significatUtSuppositum  : TerminusPersonalisMeta → Prop
  significatUtFormam      : TerminusPersonalisMeta → Prop
  distinguunturInCreatis  : TerminusPersonalisMeta → TerminusPersonalisMeta → Prop

  -- Question 30: Plurality, Three Persons, Numerals & Commonality (a.1-a.4)
  numPersonarumExacteTres  : Prop
  numerusPersonarum        : Nat
  distinctaPersona         : PersonaDivina → PersonaDivina → Prop
  numeralePonitRealiter    : TerminusNumeralis → Prop
  numeraleEstAccidensQuant : TerminusNumeralis → Prop
  terminiNumeralesNegatio  : Prop
  communitasPersonae       : ModusCommunitatis → Prop

  -- Question 31: Trinity, Otherness & Exclusive Dictions (a.1-a.4)
  estTrinitasInDeo        : Prop
  alietasInterPersonas    : PersonaDivina → PersonaDivina → AlietasModus → Prop
  exclusivaEssentia       : QualifiedPred (GenusTermini × SensusExclusivae) RespectusExclusivae
  exclusivaPersona        : QualifiedPred (GenusTermini × SensusExclusivae) RespectusExclusivae
  exclusivaPersonaliter   : SensusExclusivae → GenusTermini → RespectusExclusivae → Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated bridge premises (`IP-0271`..`IP-0301`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.ip.IP_0271_exhaustio_actionum_immanentium ∧
  M.ip.IP_0272_criterium_similitudinis_generationis ∧
  M.ip.IP_0281_relatio_realis_et_oppositio ∧
  M.ip.IP_0291_definitio_boethii_et_via_eminentiae ∧
  M.ip.IP_0301_multitudo_transcendentalis_et_grammatica

/-- Many-to-many Disputatio soundness across all 21 articles, explicitly encoding the three non-bijective graphs. -/
def DisputatioWellFormed (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- Non-bijective article 1: `I.q28.a4` (4 OBJ, 1 SC, 5 RES; `RES_5 -> SC_1: QUALIFIED_SED_CONTRA`)
  M.graph_I_q28_a4 = disputatio_I_q28_a4 ∧
  -- Non-bijective article 2: `I.q29.a2` (3 OBJ, 2 SC, 5 RES; `RES_4, RES_5 -> SC_1: QUALIFIED_SED_CONTRA`)
  M.graph_I_q29_a2 = disputatio_I_q29_a2 ∧
  -- Non-bijective article 3: `I.q31.a4` (4 OBJ, 1 SC, 3 RES; `DirectResp: OBJ_2`)
  M.graph_I_q31_a4 = disputatio_I_q31_a4

/-- Core Thomistic doctrine for Question 27 (*De processionibus divinis*, `I.q27.a1`-`a5`). -/
def CoreQ27_Processiones (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  -- a.1: Immanent procession in God, no transient outward procession
  (∃ p : ProcessioDivina, M.processioValida p .adIntraImmanens) ∧
  (∀ p : ProcessioDivina, ¬ M.processioValida p .adExtraTransiens) ∧
  (∀ p : ProcessioDivina, M.estNomenProcessionis p) ∧
  -- a.2: Procession of the Word is properly generation by likeness in one nature
  M.estGeneratio .generatioVerbi ∧
  M.processioValida .generatioVerbi .adIntraImmanens ∧
  M.processioModusTermini .generatioVerbi .similitudoNaturae ∧
  M.processioExActione .generatioVerbi .intelligere ∧
  M.inEademNaturaProc .generatioVerbi ∧
  -- a.3: Second immanent procession (Love) according to will
  M.processioValida .spiratioAmoris .adIntraImmanens ∧
  M.processioExActione .spiratioAmoris .velle ∧
  M.estSpiratio .spiratioAmoris ∧
  -- a.4: Procession of Love is not generation (inclination, not formal likeness)
  (∀ p : ProcessioDivina, M.estGeneratio p → M.processioModusTermini p .similitudoNaturae) ∧
  M.processioModusTermini .spiratioAmoris .inclinatioAmoris ∧
  ¬ M.processioModusTermini .spiratioAmoris .similitudoNaturae ∧
  -- a.5: Strictly two processions following the two immanent actions
  (∀ p : ProcessioDivina, ∃ a : ActioImmanens, M.processioExActione p a) ∧
  (∀ p : ProcessioDivina, M.processioExActione p .intelligere → p = .generatioVerbi) ∧
  (∀ p : ProcessioDivina, M.processioExActione p .velle → p = .spiratioAmoris)

/-- Core Thomistic doctrine for Question 28 (*De relationibus divinis*, `I.q28.a1`-`a4`). -/
def CoreQ28_Relationes (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  -- Ontological anchor: divine essence is pure act
  M.ontologia.gradus M.essentiaObj = GradusEntis.actusPurusDeus ∧
  -- a.1: Real relations in God from immanent processions (not merely rational or ad extra)
  (∀ r : RelatioRealis, M.relatioRealisInDeo r) ∧
  (∀ r : RelatioRealis, ∃ p : ProcessioDivina, M.relatioExProcessione r p) ∧
  (∀ r : RelatioRealis, ¬ M.relatioRationisInCreato r) ∧
  (∀ r : RelatioRealis, ¬ M.relatioAdExtraCreaturae (M.relatioObj r)) ∧
  -- a.2: Relation is really identical with divine essence, distinct ratione, non-accidental
  (∀ r : RelatioRealis,
    M.distEssentiaRel.idemRe (M.relatioObj r) M.essentiaObj ∧
    M.distEssentiaRel.differensRatione (M.relatioObj r) M.essentiaObj ∧
    ¬ M.estAccidensInhaer (M.relatioObj r) ∧
    M.estSubsistensPerSe (M.relatioObj r)) ∧
  -- a.3: Real distinction solely by relative opposition of origin
  (∀ r1 r2 : RelatioRealis,
    relatioOppositionis r1 r2 = true →
      M.relatioDistinctaRealiter r1 r2 ∧
      ¬ M.relatioIdemReInterSe r1 r2 ∧
      ¬ M.distEssentiaRel.idemRe (M.relatioObj r1) (M.relatioObj r2)) ∧
  -- a.4: Exactly four real relations founded on action/passion (not quantity)
  M.numerusRelationum = 4 ∧
  (∀ r : RelatioRealis,
    M.relatioFundamentum r .actioEtPassio ∧ ¬ M.relatioFundamentum r .quantitas) ∧
  M.relatioExProcessione .paternitas .generatioVerbi ∧
  M.relatioExProcessione .filiatio .generatioVerbi ∧
  M.relatioExProcessione .spiratioActiva .spiratioAmoris ∧
  M.relatioExProcessione .spiratioPassiva .spiratioAmoris

/-- Core Thomistic doctrine for Question 29 (*De personis divinis*, `I.q29.a1`-`a4`). -/
def CoreQ29_Personae (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  -- a.1: Boethian definition of person
  (∀ x : M.U, M.estPersonaDefinita x ↔
    (M.estSubstantiaIndividua x ∧
     M.estSubsistensPerSe x ∧
     M.estIncommunicabile x ∧
     M.estNaturaeRationis x ∧
     ¬ M.estAccidensInhaer x)) ∧
  -- a.2: Comparison of persona, hypostasis, subsistentia, essentia
  (∀ t1 t2 : TerminusPersonalisMeta,
    M.distMetaTermini.idemRe t1 t2 ∧
    (t1 ≠ t2 → M.distMetaTermini.differensRatione t1 t2)) ∧
  M.significatUtSuppositum .persona ∧
  M.significatUtFormam .essentia ∧
  M.distinguunturInCreatis .essentia .hypostasis ∧
  M.distinguunturInCreatis .subsistentia .persona ∧
  -- a.3: Person predicated analogically by eminence and fittingly of God (no discursive reasoning)
  (∀ p : PersonaDivina,
    M.estPersonaInDivinis p ∧
    M.estMaximePerfectum (M.personaObj p) ∧
    ¬ M.secundumDiscursum (M.personaObj p)) ∧
  (M.modusPraedPersonaDeus = AnalogiaEntis.analogiaAttributionis ∨
   M.modusPraedPersonaDeus = AnalogiaEntis.analogiaProportionalitatis) ∧
  M.modalitas.conveniens (∀ p : PersonaDivina, M.estPersonaInDivinis p) ∧
  -- a.4: Persona signifies subsistent relation (in recto relation/hypostasis, in obliquo essence)
  M.personaSignificatRel .inRecto ∧
  M.personaSignificat .inRecto .hypostasis ∧
  M.personaSignificat .inObliquo .essentia ∧
  (∀ p : PersonaDivina,
    M.estSubsistensPerSe (M.relatioObj (M.trinitas.relatioConstitutiva p)) ∧
    M.distEssentiaRel.idemRe (M.personaObj p) M.essentiaObj)

/-- Core Thomistic doctrine for Question 30 (*De pluralitate personarum in divinis*, `I.q30.a1`-`a4`). -/
def CoreQ30_Pluralitas (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  -- a.1: Several distinct persons sharing the one divine essence
  (∃ p q : PersonaDivina, p ≠ q ∧ M.distinctaPersona p q) ∧
  (∀ p q : PersonaDivina, p ≠ q → M.distinctaPersona p q) ∧
  -- a.2: Strictly three persons constituted by the three personally opposed relations
  M.numPersonarumExacteTres ∧
  M.numerusPersonarum = 3 ∧
  M.relatioConstituitPersonam .paternitas ∧
  M.relatioConstituitPersonam .filiatio ∧
  M.relatioConstituitPersonam .spiratioPassiva ∧
  ¬ M.relatioConstituitPersonam .spiratioActiva ∧
  (∀ p : PersonaDivina, estRelatioPersonalis (M.trinitas.relatioConstitutiva p) = true) ∧
  -- a.3: Numeral terms signify real transcendental multitude (not quantitative accidents) + negation
  M.numeralePonitRealiter .unumEssentiale ∧
  M.numeralePonitRealiter .tresPersonae ∧
  M.numeralePonitRealiter .trinitas ∧
  (∀ n : TerminusNumeralis, ¬ M.numeraleEstAccidensQuant n) ∧
  M.terminiNumeralesNegatio ∧
  -- a.4: Term `persona` is common by ratio (vague individual), not res/genus/logical intention
  M.communitasPersonae .communisRationeVaga ∧
  ¬ M.communitasPersonae .communisRe ∧
  ¬ M.communitasPersonae .genusVelSpecies ∧
  ¬ M.communitasPersonae .intentioLogica

/-- Core Thomistic doctrine for Question 31 (*De pertinentibus ad unitatem vel pluralitatem in divinis*, `I.q31.a1`-`a4`). -/
def CoreQ31_TrinitasEtPraedicatio (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  -- a.1: Trinity signifies determinate threefold number of distinct persons in one essence
  M.estTrinitasInDeo ∧
  -- a.2: Son is alius (suppositum) from Father, not aliud (essentia)
  M.alietasInterPersonas .filius .pater .aliusSuppositum ∧
  ¬ M.alietasInterPersonas .filius .pater .aliudEssentia ∧
  -- a.3: Exclusive `solus` with essential term
  ¬ M.exclusivaEssentia.simpliciter (.essentialis, .categorematicus) ∧
  ¬ M.exclusivaEssentia.secundumQuid .denotatSolitudinem (.essentialis, .categorematicus) ∧
  ¬ M.exclusivaEssentia.simpliciter (.essentialis, .syncategorematicus) ∧
  M.exclusivaEssentia.secundumQuid .excluditCreaturas (.essentialis, .syncategorematicus) ∧
  ¬ M.exclusivaEssentia.secundumQuid .excluditAliasPersonas (.essentialis, .syncategorematicus) ∧
  -- a.4: Exclusive `solus` with personal term
  ¬ M.exclusivaPersona.simpliciter (.personalis, .syncategorematicus) ∧
  M.exclusivaPersona.secundumQuid .excluditAliumAPersona (.personalis, .syncategorematicus) ∧
  ¬ M.exclusivaPersonaliter .categorematicus .personalis .denotatSolitudinem ∧
  ¬ M.exclusivaPersonaliter .syncategorematicus .essentialis .excluditAliasPersonas ∧
  M.exclusivaPersonaliter .syncategorematicus .notionalis .excluditAliumAPersona

/-- Full restrictive Respondeo body for `I_Q27_Q31_DeDeoTrino` (never `True`). -/
def RespondeoBody (M : I_Q27_Q31_DeDeoTrinoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ27_Processiones M ∧
  CoreQ28_Relationes M ∧
  CoreQ29_Personae M ∧
  CoreQ30_Pluralitas M ∧
  CoreQ31_TrinitasEtPraedicatio M

/-! ## Twenty-One Adjudicated Article Theorems (`I.q27.a1` - `I.q31.a4`) -/

/--
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "EssentiaDivina", "Ratio", "Simpliciter"]
@english_summary "There is real procession in God, understood not as outward transient motion into a diverse created nature, but as immanent intelligible procession remaining within the divine essence; Disputatio records 3 OBJ, 1 SC, 3 RES."
-/
theorem thm_I_q27_a1 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∃ p : ProcessioDivina, M.processioValida p .adIntraImmanens) ∧
    (∀ p : ProcessioDivina, ¬ M.processioValida p .adExtraTransiens) ∧
    (∀ p : ProcessioDivina, M.estNomenProcessionis p) ∧
    M.disputatioCounts .I_q27_a1 = (3, 1, 3) := by
  rcases hB with ⟨_, hDisp, hQ27, _, _, _, _⟩
  exact ⟨hQ27.1, hQ27.2.1, hQ27.2.2.1, hDisp.1 .I_q27_a1⟩

/--
@provenance st_id="I.q27.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["GeneratioDivina", "ProcessioDivina", "Natura", "EssentiaDivina", "Simpliciter"]
@english_summary "The immanent procession of the Word in God is properly called generation because it proceeds by way of intellectual likeness within the single numerically identical divine nature; RES_1 distinguishes OBJ_1 secundum quid."
-/
theorem thm_I_q27_a2 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.estGeneratio .generatioVerbi ∧
    M.processioValida .generatioVerbi .adIntraImmanens ∧
    M.processioModusTermini .generatioVerbi .similitudoNaturae ∧
    M.processioExActione .generatioVerbi .intelligere ∧
    M.inEademNaturaProc .generatioVerbi ∧
    (∀ p : PersonaDivina, M.trinitas.essentiaPersonae p = M.trinitas.essentiaUnica) ∧
    M.hasDisputatioEdge .I_q27_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  rcases hB with ⟨_, hDisp, hQ27, _, _, _, _⟩
  refine ⟨hQ27.2.2.2.1, hQ27.2.2.2.2.1, hQ27.2.2.2.2.2.1, hQ27.2.2.2.2.2.2.1,
          hQ27.2.2.2.2.2.2.2.1, fun p => M.trinitas.idemReCumEssentia p, ?_⟩
  exact (hDisp.2.1 .I_q27_a2 _).mpr (by decide)

/--
@provenance st_id="I.q27.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "Spiratio", "Ratio", "Natura"]
@english_summary "Besides the generation of the Word (intellect), there is another distinct immanent procession in God—the procession of Love (spiration) according to the operation of the will."
-/
theorem thm_I_q27_a3 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.processioValida .spiratioAmoris .adIntraImmanens ∧
    M.processioExActione .spiratioAmoris .velle ∧
    M.estSpiratio .spiratioAmoris ∧
    ProcessioDivina.spiratioAmoris ≠ ProcessioDivina.generatioVerbi ∧
    actioDeProcessione .generatioVerbi ≠ actioDeProcessione .spiratioAmoris := by
  rcases hB with ⟨_, _, hQ27, _, _, _, _⟩
  refine ⟨hQ27.2.2.2.2.2.2.2.2.1, hQ27.2.2.2.2.2.2.2.2.2.1, hQ27.2.2.2.2.2.2.2.2.2.2.1, ?_, ?_⟩
  · decide
  · decide

/--
@provenance st_id="I.q27.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["GeneratioDivina", "Spiratio", "ProcessioDivina", "Simpliciter"]
@english_summary "The procession of Love in God is not generation: applying IP-0272 (formal-likeness criterion), because spiration proceeds by inclination toward the beloved rather than by formal likeness of nature, generation is excluded."
-/
theorem thm_I_q27_a4 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    ¬ M.estGeneratio .spiratioAmoris ∧
    M.estSpiratio .spiratioAmoris ∧
    M.processioModusTermini .spiratioAmoris .inclinatioAmoris ∧
    ¬ M.processioModusTermini .spiratioAmoris .similitudoNaturae := by
  rcases hB with ⟨hIP, _, hQ27, _, _, _, _⟩
  have hNotGen : ¬ M.estGeneratio .spiratioAmoris :=
    M.ip.bridge_IP_0272_generatio_similitudo
      hIP.2.1
      M.estGeneratio
      (fun p => M.processioModusTermini p .similitudoNaturae)
      hQ27.2.2.2.2.2.2.2.2.2.2.2.1
      .spiratioAmoris
      hQ27.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hNotGen, hQ27.2.2.2.2.2.2.2.2.2.2.1, hQ27.2.2.2.2.2.2.2.2.2.2.2.2.1,
         hQ27.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q27.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "Natura", "Ratio"]
@english_summary "There are no more than two processions in God: applying IP-0271 (exhaustion of immanent operations), since understanding and willing exhaust intellectual immanent action, every divine procession is either generation of the Word or spiration of Love."
-/
theorem thm_I_q27_a5 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ p : ProcessioDivina, p = .generatioVerbi ∨ p = .spiratioAmoris) ∧
    (∀ a : ActioImmanens, a = .intelligere ∨ a = .velle) ∧
    (∀ p : ProcessioDivina,
      (M.processioExActione p .intelligere → p = .generatioVerbi) ∧
      (M.processioExActione p .velle → p = .spiratioAmoris)) := by
  rcases hB with ⟨hIP, _, hQ27, _, _, _, _⟩
  have hActExh : ∀ a : ActioImmanens, a = .intelligere ∨ a = .velle := by
    intro a; cases a with
    | intelligere => exact Or.inl rfl
    | velle       => exact Or.inr rfl
  have hProcExh : ∀ p : ProcessioDivina, p = .generatioVerbi ∨ p = .spiratioAmoris :=
    M.ip.bridge_IP_0271_duae_processiones
      hIP.1
      ProcessioDivina ActioImmanens
      .generatioVerbi .spiratioAmoris
      .intelligere .velle
      M.processioExActione
      hActExh
      hQ27.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      hQ27.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      hQ27.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  exact ⟨hProcExh, hActExh, fun p =>
    ⟨hQ27.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 p, hQ27.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 p⟩⟩

/--
@provenance st_id="I.q28.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "ProcessioDivina", "EssentiaDivina", "Ratio"]
@english_summary "There are real relations in God arising from the immanent processions within the single divine nature, not merely relations of reason such as obtain toward creatures; RES_2 distinguishes OBJ_2 secundum quid."
-/
theorem thm_I_q28_a1 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ r : RelatioRealis, M.relatioRealisInDeo r) ∧
    (∀ r : RelatioRealis, ∃ p : ProcessioDivina, M.relatioExProcessione r p) ∧
    (∀ r : RelatioRealis, ¬ M.relatioRationisInCreato r) ∧
    (∀ r : RelatioRealis, ¬ M.relatioAdExtraCreaturae (M.relatioObj r)) ∧
    M.hasDisputatioEdge .I_q28_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ := by
  rcases hB with ⟨_, hDisp, _, hQ28, _, _, _⟩
  refine ⟨hQ28.2.1, hQ28.2.2.1, hQ28.2.2.2.1, hQ28.2.2.2.2.1, ?_⟩
  exact (hDisp.2.1 .I_q28_a1 _).mpr (by decide)

/--
@provenance st_id="I.q28.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "EssentiaDivina", "Accidens", "Ratio", "Esse", "PerSe"]
@english_summary "A real relation in God is really identical with the divine essence (contra Gilbert de la Porree), differs conceptually (ratione), is not an inhering accident, and subsists per se; pure-act simplicity follows via IP-0281 and actusPurus_excludit_compositionem."
-/
theorem thm_I_q28_a2 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ r : RelatioRealis,
      M.distEssentiaRel.idemRe (M.relatioObj r) M.essentiaObj ∧
      M.distEssentiaRel.differensRatione (M.relatioObj r) M.essentiaObj ∧
      ¬ M.estAccidensInhaer (M.relatioObj r) ∧
      M.estSubsistensPerSe (M.relatioObj r)) ∧
    (M.ontologia.esseIdemCumEssentia M.essentiaObj ∧
     ¬ M.ontologia.habetPotentiamPass M.essentiaObj ∧
     ¬ M.ontologia.materiaPrima M.essentiaObj) := by
  rcases hB with ⟨hIP, _, _, hQ28, _, _, _⟩
  have hPure :
      M.ontologia.esseIdemCumEssentia M.essentiaObj ∧
      ¬ M.ontologia.habetPotentiamPass M.essentiaObj ∧
      ¬ M.ontologia.materiaPrima M.essentiaObj :=
    M.ip.bridge_IP_0281_actusPurus hIP.2.2.1 M.ontologia M.essentiaObj hQ28.1
  exact ⟨hQ28.2.2.2.2.2.1, hPure⟩

/--
@provenance st_id="I.q28.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "RelatioOppositionis", "Paternitas", "Filiatio", "Spiratio"]
@english_summary "Real relations in God are really distinguished from one another solely by relative opposition of origin, including paternity vs. filiation and active vs. passive spiration."
-/
theorem thm_I_q28_a3 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ r1 r2 : RelatioRealis,
      relatioOppositionis r1 r2 = true →
        M.relatioDistinctaRealiter r1 r2 ∧
        ¬ M.relatioIdemReInterSe r1 r2 ∧
        ¬ M.distEssentiaRel.idemRe (M.relatioObj r1) (M.relatioObj r2)) ∧
    (M.relatioDistinctaRealiter .paternitas .filiatio ∧
     ¬ M.relatioIdemReInterSe .paternitas .filiatio) ∧
    (M.relatioDistinctaRealiter .spiratioActiva .spiratioPassiva ∧
     ¬ M.relatioIdemReInterSe .spiratioActiva .spiratioPassiva) := by
  rcases hB with ⟨_, _, _, hQ28, _, _, _⟩
  have hOpp := hQ28.2.2.2.2.2.2.1
  have hPatFil := hOpp .paternitas .filiatio filiatio_opponitur_paternitati
  have hSpir := hOpp .spiratioActiva .spiratioPassiva rfl
  exact ⟨hOpp, ⟨hPatFil.1, hPatFil.2.1⟩, ⟨hSpir.1, hSpir.2.1⟩⟩

/--
@provenance st_id="I.q28.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "Paternitas", "Filiatio", "Spiratio", "ProcessioDivina"]
@english_summary "There are strictly four real relations in God (paternity, filiation, active spiration, passive spiration) founded on action/passion rather than quantity; only three are personally constitutive. Non-bijective Disputatio: 4 OBJ, 1 SC, 5 RES with RES_5 qualifying SC_1."
-/
theorem thm_I_q28_a4 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.numerusRelationum = 4 ∧
    (∀ r : RelatioRealis,
      r = .paternitas ∨ r = .filiatio ∨ r = .spiratioActiva ∨ r = .spiratioPassiva) ∧
    (∀ r : RelatioRealis,
      M.relatioFundamentum r .actioEtPassio ∧ ¬ M.relatioFundamentum r .quantitas) ∧
    estRelatioPersonalis .paternitas = true ∧
    estRelatioPersonalis .filiatio = true ∧
    estRelatioPersonalis .spiratioPassiva = true ∧
    estRelatioPersonalis .spiratioActiva = false ∧
    M.graph_I_q28_a4.numObj = 4 ∧
    M.graph_I_q28_a4.numSc = 1 ∧
    M.graph_I_q28_a4.numRes = 5 ∧
    M.graph_I_q28_a4.bijective = false ∧
    M.graph_I_q28_a4.numRes ≠ M.graph_I_q28_a4.numObj ∧
    M.hasDisputatioEdge .I_q28_a4 ⟨5, .sc 1, .qualifiedSedContra⟩ := by
  rcases hB with ⟨_, hDisp, _, hQ28, _, _, _⟩
  have hG : M.graph_I_q28_a4 = disputatio_I_q28_a4 := hDisp.2.2.2.1
  have hExh : ∀ r : RelatioRealis,
      r = .paternitas ∨ r = .filiatio ∨ r = .spiratioActiva ∨ r = .spiratioPassiva := by
    intro r; cases r with
    | paternitas      => exact Or.inl rfl
    | filiatio        => exact Or.inr (Or.inl rfl)
    | spiratioActiva  => exact Or.inr (Or.inr (Or.inl rfl))
    | spiratioPassiva => exact Or.inr (Or.inr (Or.inr rfl))
  refine ⟨hQ28.2.2.2.2.2.2.2.1, hExh, hQ28.2.2.2.2.2.2.2.2.1,
          rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; decide
  · exact (hDisp.2.1 .I_q28_a4 _).mpr (by decide)

/--
@provenance st_id="I.q29.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "Substantia", "Natura", "Ratio", "Suppositum", "PerSe"]
@english_summary "Boethius's definition of person holds: an individual substance of a rational nature, i.e., an incommunicable, per-se subsisting non-accidental subject of an intellectual nature; Disputatio records 5 OBJ, 0 SC, 5 RES."
-/
theorem thm_I_q29_a1 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.estPersonaDefinita x ↔
      (M.estSubstantiaIndividua x ∧
       M.estSubsistensPerSe x ∧
       M.estIncommunicabile x ∧
       M.estNaturaeRationis x ∧
       ¬ M.estAccidensInhaer x)) ∧
    M.disputatioCounts .I_q29_a1 = (5, 0, 5) := by
  rcases hB with ⟨_, hDisp, _, _, hQ29, _, _⟩
  exact ⟨hQ29.1, hDisp.1 .I_q29_a1⟩

/--
@provenance st_id="I.q29.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "Hypostasis", "Essentia", "Substantia", "Suppositum", "Quidditas", "Ratio"]
@english_summary "Persona, hypostasis, subsistentia, and essentia are really identical in God while differing conceptually (persona signifying as suppositum and essentia as form), and are distinguished in creatures. Non-bijective Disputatio: 3 OBJ, 2 SC, 5 RES with both RES_4 and RES_5 qualifying SC_1 and no response targeting SC_2."
-/
theorem thm_I_q29_a2 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ t1 t2 : TerminusPersonalisMeta,
      M.distMetaTermini.idemRe t1 t2 ∧
      (t1 ≠ t2 → M.distMetaTermini.differensRatione t1 t2)) ∧
    M.significatUtSuppositum .persona ∧
    M.significatUtFormam .essentia ∧
    M.distinguunturInCreatis .essentia .hypostasis ∧
    M.distinguunturInCreatis .subsistentia .persona ∧
    M.graph_I_q29_a2.numObj = 3 ∧
    M.graph_I_q29_a2.numSc = 2 ∧
    M.graph_I_q29_a2.numRes = 5 ∧
    M.graph_I_q29_a2.bijective = false ∧
    M.graph_I_q29_a2.numRes ≠ M.graph_I_q29_a2.numObj ∧
    M.hasDisputatioEdge .I_q29_a2 ⟨4, .sc 1, .qualifiedSedContra⟩ ∧
    M.hasDisputatioEdge .I_q29_a2 ⟨5, .sc 1, .qualifiedSedContra⟩ ∧
    (∀ e : ArcusResponsionis, M.hasDisputatioEdge .I_q29_a2 e → e.target ≠ .sc 2) := by
  rcases hB with ⟨_, hDisp, _, _, hQ29, _, _⟩
  have hG : M.graph_I_q29_a2 = disputatio_I_q29_a2 := hDisp.2.2.2.2.1
  refine ⟨hQ29.2.1, hQ29.2.2.1, hQ29.2.2.2.1, hQ29.2.2.2.2.1, hQ29.2.2.2.2.2.1,
          ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; decide
  · exact (hDisp.2.1 .I_q29_a2 _).mpr (by decide)
  · exact (hDisp.2.1 .I_q29_a2 _).mpr (by decide)
  · intro e he
    have hMem : e ∈ (disputatioOf .I_q29_a2).edges := (hDisp.2.1 .I_q29_a2 e).mp he
    simp [disputatioOf] at hMem
    rcases hMem with rfl | rfl | rfl | rfl | rfl <;> decide

/--
@provenance st_id="I.q29.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "PersonaDivina", "Natura", "Conveniens", "Ratio", "Simpliciter"]
@english_summary "Because 'person' signifies what is most perfect in all nature, it is fittingly predicated of God analogically by eminence (without discursive reasoning), neither univocally nor equivocally; IP-0291 yields modal possibility from convenientia."
-/
theorem thm_I_q29_a3 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ p : PersonaDivina,
      M.estPersonaInDivinis p ∧
      M.estMaximePerfectum (M.personaObj p) ∧
      ¬ M.secundumDiscursum (M.personaObj p)) ∧
    M.modalitas.conveniens (∀ p : PersonaDivina, M.estPersonaInDivinis p) ∧
    M.modalitas.possibile (∀ p : PersonaDivina, M.estPersonaInDivinis p) ∧
    M.modusPraedPersonaDeus ≠ AnalogiaEntis.univocum ∧
    M.modusPraedPersonaDeus ≠ AnalogiaEntis.aequivocum ∧
    M.hasDisputatioEdge .I_q29_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_q29_a3 ⟨4, .obj 4, .distinguishedSecundumQuid⟩ := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ29, _, _⟩
  have hModAna :=
    M.ip.bridge_IP_0291_analogia_et_conveniens
      hIP.2.2.2.1
      M.modalitas
      (∀ p : PersonaDivina, M.estPersonaInDivinis p)
      M.modusPraedPersonaDeus
      hQ29.2.2.2.2.2.2.2.2.1
      hQ29.2.2.2.2.2.2.2.1
  exact ⟨hQ29.2.2.2.2.2.2.1, hQ29.2.2.2.2.2.2.2.2.1, hModAna.1, hModAna.2.1, hModAna.2.2,
         (hDisp.2.1 .I_q29_a3 _).mpr (by decide),
         (hDisp.2.1 .I_q29_a3 _).mpr (by decide)⟩

/--
@provenance st_id="I.q29.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "RelatioSubsistens", "EssentiaDivina", "Hypostasis", "Substantia"]
@english_summary "In God, 'person' signifies a subsistent relation: directly (in recto) relation in the mode of hypostasis/substance, and indirectly (in obliquo) the divine essence really identical with each person."
-/
theorem thm_I_q29_a4 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.personaSignificatRel .inRecto ∧
    M.personaSignificat .inRecto .hypostasis ∧
    M.personaSignificat .inObliquo .essentia ∧
    (∀ p : PersonaDivina,
      M.estSubsistensPerSe (M.relatioObj (M.trinitas.relatioConstitutiva p)) ∧
      M.distEssentiaRel.idemRe (M.personaObj p) M.essentiaObj) := by
  rcases hB with ⟨_, _, _, _, hQ29, _, _⟩
  exact ⟨hQ29.2.2.2.2.2.2.2.2.2.1, hQ29.2.2.2.2.2.2.2.2.2.2.1,
         hQ29.2.2.2.2.2.2.2.2.2.2.2.1, hQ29.2.2.2.2.2.2.2.2.2.2.2.2⟩

/--
@provenance st_id="I.q30.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "RelatioOppositionis", "EssentiaDivina", "Suppositum"]
@english_summary "There are several distinct persons in God: applying IP-0281 to the Trinitarian kernel, any two distinct persons possess distinct constitutive relations while sharing the one numerically identical divine essence."
-/
theorem thm_I_q30_a1 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∃ p q : PersonaDivina, p ≠ q ∧ M.distinctaPersona p q) ∧
    (∀ p q : PersonaDivina, p ≠ q →
      M.distinctaPersona p q ∧
      M.trinitas.relatioConstitutiva p ≠ M.trinitas.relatioConstitutiva q ∧
      M.trinitas.essentiaPersonae p = M.trinitas.essentiaPersonae q) ∧
    M.hasDisputatioEdge .I_q30_a1 ⟨4, .obj 4, .distinguishedSecundumQuid⟩ := by
  rcases hB with ⟨hIP, hDisp, _, _, _, hQ30, _⟩
  refine ⟨hQ30.1, ?_, (hDisp.2.1 .I_q30_a1 _).mpr (by decide)⟩
  intro p q hpq
  have hRelEss := M.ip.bridge_IP_0281_oppositio hIP.2.2.1 M.trinitas p q hpq
  exact ⟨hQ30.2.1 p q hpq, hRelEss.1, hRelEss.2⟩

/--
@provenance st_id="I.q30.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "Paternitas", "Filiatio", "Spiratio", "RelatioOppositionis"]
@english_summary "There are strictly three Divine Persons (Father, Son, Holy Spirit) constituted by the three mutually opposed personal relations (paternity, filiation, passive spiration), while active spiration is not personally constitutive."
-/
theorem thm_I_q30_a2 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.numPersonarumExacteTres ∧
    M.numerusPersonarum = 3 ∧
    M.relatioConstituitPersonam .paternitas ∧
    M.relatioConstituitPersonam .filiatio ∧
    M.relatioConstituitPersonam .spiratioPassiva ∧
    ¬ M.relatioConstituitPersonam .spiratioActiva ∧
    (∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus) ∧
    (∀ p : PersonaDivina, estRelatioPersonalis (M.trinitas.relatioConstitutiva p) = true) := by
  rcases hB with ⟨_, _, _, _, _, hQ30, _⟩
  have hExh : ∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus := by
    intro p; cases p with
    | pater           => exact Or.inl rfl
    | filius          => exact Or.inr (Or.inl rfl)
    | spiritusSanctus => exact Or.inr (Or.inr rfl)
  exact ⟨hQ30.2.2.1, hQ30.2.2.2.1, hQ30.2.2.2.2.1, hQ30.2.2.2.2.2.1,
         hQ30.2.2.2.2.2.2.1, hQ30.2.2.2.2.2.2.2.1, hExh, hQ30.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q30.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Accidens", "Ratio", "Simpliciter"]
@english_summary "Numeral terms in God denote real transcendental multitude (essential unity and personal trinity) rather than discrete quantitative accidents, while also signifying negations of division or confusion."
-/
theorem thm_I_q30_a3 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.numeralePonitRealiter .unumEssentiale ∧
    M.numeralePonitRealiter .tresPersonae ∧
    M.numeralePonitRealiter .trinitas ∧
    (∀ n : TerminusNumeralis, ¬ M.numeraleEstAccidensQuant n) ∧
    M.terminiNumeralesNegatio := by
  rcases hB with ⟨_, _, _, _, _, hQ30, _⟩
  exact ⟨hQ30.2.2.2.2.2.2.2.2.2.1, hQ30.2.2.2.2.2.2.2.2.2.2.1,
         hQ30.2.2.2.2.2.2.2.2.2.2.2.1, hQ30.2.2.2.2.2.2.2.2.2.2.2.2.1,
         hQ30.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q30.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Persona", "PersonaDivina", "EssentiaDivina", "Ratio", "Suppositum"]
@english_summary "The term 'person' is common to the three Divine Persons by a community of ratio (as a vague individual), not by community of res (essence), nor as a genus, species, or mere logical intention."
-/
theorem thm_I_q30_a4 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.communitasPersonae .communisRationeVaga ∧
    ¬ M.communitasPersonae .communisRe ∧
    ¬ M.communitasPersonae .genusVelSpecies ∧
    ¬ M.communitasPersonae .intentioLogica := by
  rcases hB with ⟨_, _, _, _, _, hQ30, _⟩
  exact hQ30.2.2.2.2.2.2.2.2.2.2.2.2.2.2

/--
@provenance st_id="I.q31.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Ratio", "Simpliciter"]
@english_summary "There is Trinity in God: the name Trinitas signifies the determinate threefold number of mutually distinct Divine Persons sharing the single undivided divine essence."
-/
theorem thm_I_q31_a1 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.estTrinitasInDeo ∧
    M.numPersonarumExacteTres ∧
    M.numerusPersonarum = 3 ∧
    M.numeralePonitRealiter .trinitas ∧
    M.distinctaPersona .pater .filius ∧
    M.distinctaPersona .pater .spiritusSanctus ∧
    M.distinctaPersona .filius .spiritusSanctus ∧
    (∀ p : PersonaDivina, M.trinitas.essentiaPersonae p = M.trinitas.essentiaUnica) := by
  rcases hB with ⟨_, _, _, _, _, hQ30, hQ31⟩
  refine ⟨hQ31.1, hQ30.2.2.1, hQ30.2.2.2.1, hQ30.2.2.2.2.2.2.2.2.2.2.2.1,
          hQ30.2.1 .pater .filius (by decide),
          hQ30.2.1 .pater .spiritusSanctus (by decide),
          hQ30.2.1 .filius .spiritusSanctus (by decide),
          fun p => M.trinitas.idemReCumEssentia p⟩

/--
@provenance st_id="I.q31.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Suppositum", "EssentiaDivina", "Simpliciter", "Paternitas", "Filiatio"]
@english_summary "The Son is alius (another person/suppositum) than the Father, but not aliud (another essence or thing), preserving the numerical identity of the divine essence across both persons."
-/
theorem thm_I_q31_a2 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.alietasInterPersonas .filius .pater .aliusSuppositum ∧
    ¬ M.alietasInterPersonas .filius .pater .aliudEssentia ∧
    M.trinitas.essentiaPersonae .filius = M.trinitas.essentiaPersonae .pater := by
  rcases hB with ⟨hIP, _, _, _, _, _, hQ31⟩
  have hSameEss : M.trinitas.essentiaPersonae .filius = M.trinitas.essentiaPersonae .pater :=
    (M.ip.bridge_IP_0281_oppositio hIP.2.2.1 M.trinitas .filius .pater (by decide)).2
  exact ⟨hQ31.2.1, hQ31.2.2.1, hSameEss⟩

/--
@provenance st_id="I.q31.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Simpliciter", "Ratio"]
@english_summary "The exclusive word 'alone' (solus) cannot be added categorematically (denoting solitude) to an essential term, nor syncategorematically to exclude other persons, yet by IP-0301 distinguo it may be added syncategorematically secundum quid to exclude creatures."
-/
theorem thm_I_q31_a3 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    ¬ M.exclusivaEssentia.simpliciter (.essentialis, .categorematicus) ∧
    ¬ M.exclusivaEssentia.secundumQuid .denotatSolitudinem (.essentialis, .categorematicus) ∧
    (¬ M.exclusivaEssentia.simpliciter (.essentialis, .syncategorematicus) ∧
     M.exclusivaEssentia.secundumQuid .excluditCreaturas (.essentialis, .syncategorematicus)) ∧
    ¬ M.exclusivaEssentia.secundumQuid .excluditAliasPersonas (.essentialis, .syncategorematicus) := by
  rcases hB with ⟨hIP, _, _, _, _, _, hQ31⟩
  have hDist :=
    M.ip.bridge_IP_0301_distinguo_exclusiva
      hIP.2.2.2.2
      M.exclusivaEssentia
      (.essentialis, .syncategorematicus)
      .excluditCreaturas
      hQ31.2.2.2.2.2.1
      hQ31.2.2.2.2.2.2.1
  exact ⟨hQ31.2.2.2.1, hQ31.2.2.2.2.1, hDist, hQ31.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Simpliciter", "Paternitas", "Ratio"]
@english_summary "Joining 'alone' to a personal term is false simpliciter (and categorematically, and syncategorematically with an essential predicate), yet by IP-0301 distinguo is permitted secundum quid with a notional predicate excluding another from that person. Non-bijective Disputatio: 4 OBJ, 1 SC, 3 RES with OBJ_2 answered directly in Respondeo and RES_3 distinguishing OBJ_4 secundum quid."
-/
theorem thm_I_q31_a4 (M : I_Q27_Q31_DeDeoTrinoState) (hB : RespondeoBody M) :
    (¬ M.exclusivaPersona.simpliciter (.personalis, .syncategorematicus) ∧
     M.exclusivaPersona.secundumQuid .excluditAliumAPersona (.personalis, .syncategorematicus)) ∧
    ¬ M.exclusivaPersonaliter .categorematicus .personalis .denotatSolitudinem ∧
    ¬ M.exclusivaPersonaliter .syncategorematicus .essentialis .excluditAliasPersonas ∧
    M.exclusivaPersonaliter .syncategorematicus .notionalis .excluditAliumAPersona ∧
    M.graph_I_q31_a4.numObj = 4 ∧
    M.graph_I_q31_a4.numSc = 1 ∧
    M.graph_I_q31_a4.numRes = 3 ∧
    M.graph_I_q31_a4.bijective = false ∧
    M.graph_I_q31_a4.numRes ≠ M.graph_I_q31_a4.numObj ∧
    M.hasDirectRespNode .I_q31_a4 (.obj 2) ∧
    M.hasDisputatioEdge .I_q31_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q31_a4 ⟨2, .obj 3, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q31_a4 ⟨3, .obj 4, .distinguishedSecundumQuid⟩ := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, hQ31⟩
  have hG : M.graph_I_q31_a4 = disputatio_I_q31_a4 := hDisp.2.2.2.2.2
  have hDist :=
    M.ip.bridge_IP_0301_distinguo_exclusiva
      hIP.2.2.2.2
      M.exclusivaPersona
      (.personalis, .syncategorematicus)
      .excluditAliumAPersona
      hQ31.2.2.2.2.2.2.2.2.1
      hQ31.2.2.2.2.2.2.2.2.2.1
  refine ⟨hDist, hQ31.2.2.2.2.2.2.2.2.2.2.1, hQ31.2.2.2.2.2.2.2.2.2.2.2.1,
          hQ31.2.2.2.2.2.2.2.2.2.2.2.2, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; decide
  · exact (hDisp.2.2.1 .I_q31_a4 (.obj 2)).mpr (by decide)
  · exact (hDisp.2.1 .I_q31_a4 _).mpr (by decide)
  · exact (hDisp.2.1 .I_q31_a4 _).mpr (by decide)
  · exact (hDisp.2.1 .I_q31_a4 _).mpr (by decide)

end FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino
