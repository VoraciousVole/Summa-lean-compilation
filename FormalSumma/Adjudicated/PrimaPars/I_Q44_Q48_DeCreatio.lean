import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q44_Q48_DeCreatio

/-!
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Substantia", "Accidens", "PerAccidens", "Essentia", "CausaExemplaris", "Determinatio", "Natura", "Motus", "Simpliciter", "SecundumQuid", "Ratio", "MateriaPrima"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 44-48 (I_Q44_Q48_DeCreatio, 24 articles): creation and universal causality, production ex nihilo and Trinitarian vestigium, temporal beginning and non-bijective/physics-isolated I.q46.a1, multitude/inequality/unity of the world, and the privative ontology of evil. Reconciles BlindA and BlindB over FormalSumma.Kernel and ImplicitPremisesI_Q44_Q48_DeCreatio (IP-0441..IP-0445, IP-PHYS-0441)."
-/

namespace FormalSumma.Adjudicated.I_Q44_Q48_DeCreatio

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q44_Q48_DeCreatio

/-! ## Auxiliary Domain Vocabulary & Disputatio Types -/

/-- Canonical identifiers for all 24 articles in cluster `I_Q44_Q48_DeCreatio`. -/
inductive ArticulusCluster where
  | I_q44_a1 | I_q44_a2 | I_q44_a3 | I_q44_a4
  | I_q45_a1 | I_q45_a2 | I_q45_a3 | I_q45_a4
  | I_q45_a5 | I_q45_a6 | I_q45_a7 | I_q45_a8
  | I_q46_a1 | I_q46_a2 | I_q46_a3
  | I_q47_a1 | I_q47_a2 | I_q47_a3
  | I_q48_a1 | I_q48_a2 | I_q48_a3 | I_q48_a4
  | I_q48_a5 | I_q48_a6
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q44_a1 => ⟨"I.q44.a1"⟩
  | .I_q44_a2 => ⟨"I.q44.a2"⟩
  | .I_q44_a3 => ⟨"I.q44.a3"⟩
  | .I_q44_a4 => ⟨"I.q44.a4"⟩
  | .I_q45_a1 => ⟨"I.q45.a1"⟩
  | .I_q45_a2 => ⟨"I.q45.a2"⟩
  | .I_q45_a3 => ⟨"I.q45.a3"⟩
  | .I_q45_a4 => ⟨"I.q45.a4"⟩
  | .I_q45_a5 => ⟨"I.q45.a5"⟩
  | .I_q45_a6 => ⟨"I.q45.a6"⟩
  | .I_q45_a7 => ⟨"I.q45.a7"⟩
  | .I_q45_a8 => ⟨"I.q45.a8"⟩
  | .I_q46_a1 => ⟨"I.q46.a1"⟩
  | .I_q46_a2 => ⟨"I.q46.a2"⟩
  | .I_q46_a3 => ⟨"I.q46.a3"⟩
  | .I_q47_a1 => ⟨"I.q47.a1"⟩
  | .I_q47_a2 => ⟨"I.q47.a2"⟩
  | .I_q47_a3 => ⟨"I.q47.a3"⟩
  | .I_q48_a1 => ⟨"I.q48.a1"⟩
  | .I_q48_a2 => ⟨"I.q48.a2"⟩
  | .I_q48_a3 => ⟨"I.q48.a3"⟩
  | .I_q48_a4 => ⟨"I.q48.a4"⟩
  | .I_q48_a5 => ⟨"I.q48.a5"⟩
  | .I_q48_a6 => ⟨"I.q48.a6"⟩

/-- Dialectical node inside a Scholastic article (objection or sed contra). -/
inductive NodusDisputationis where
  | obj (idx : Nat)
  | sc (idx : Nat)
  deriving DecidableEq, Repr

/-- Dialectical mode of a numbered response (`RES_k -> OBJ_j | SC_j`). -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Directed edge from a numbered `ad` response to an objection node. -/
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

/-- Explicit ten-objection index for non-bijective article `I.q46.a1`. -/
inductive Obj_I_q46_a1 where
  | obj1 | obj2 | obj3 | obj4 | obj5
  | obj6 | obj7 | obj8 | obj9 | obj10
  deriving DecidableEq, Repr

/-- Explicit ten-reply index for non-bijective article `I.q46.a1`. -/
inductive Res_I_q46_a1 where
  | res1 | res2 | res3 | res4 | res5
  | res6 | res7 | res8 | res9 | res10
  deriving DecidableEq, Repr

/-- Canonical non-bijective Disputatio map for `I.q46.a1`:
    both `res1` and `res10` map to `obj1`, while `obj10` is answered directly in the respondeo. -/
def disputatioTarget_I_q46_a1 : Res_I_q46_a1 → Obj_I_q46_a1
  | .res1  => .obj1
  | .res2  => .obj2
  | .res3  => .obj3
  | .res4  => .obj4
  | .res5  => .obj5
  | .res6  => .obj6
  | .res7  => .obj7
  | .res8  => .obj8
  | .res9  => .obj9
  | .res10 => .obj1

/-- Canonical dialectical mode for each reply in `I.q46.a1`. -/
def disputatioModus_I_q46_a1 : Res_I_q46_a1 → GenusResponsionis
  | .res1  => .distinguishedSecundumQuid
  | .res2  => .distinguishedSecundumQuid
  | .res3  => .refutedPremise
  | .res4  => .refutedPremise
  | .res5  => .refutedPremise
  | .res6  => .refutedPremise
  | .res7  => .refutedPremise
  | .res8  => .refutedPremise
  | .res9  => .refutedPremise
  | .res10 => .refutedPremise

/-- Direct respondeo target for `I.q46.a1` (`DirectResp:OBJ_10`). -/
def directResp_I_q46_a1 : Obj_I_q46_a1 := .obj10

/-- Exact packet-grounded Disputatio signature for all 24 articles of `I_Q44_Q48_DeCreatio`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q44_a1 => ⟨.I_q44_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q44_a2 => ⟨.I_q44_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q44_a3 => ⟨.I_q44_a3, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .distinguishedSecundumQuid⟩], []⟩
  | .I_q44_a4 => ⟨.I_q44_a4, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q45_a1 => ⟨.I_q45_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q45_a2 => ⟨.I_q45_a2, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q45_a3 => ⟨.I_q45_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q45_a4 => ⟨.I_q45_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q45_a5 => ⟨.I_q45_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q45_a6 => ⟨.I_q45_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q45_a7 => ⟨.I_q45_a7, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q45_a8 => ⟨.I_q45_a8, 4, 1, 4, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q46_a1 => ⟨.I_q46_a1, 10, 1, 10, false,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .refutedPremise⟩, ⟨6, .obj 6, .refutedPremise⟩,
       ⟨7, .obj 7, .refutedPremise⟩, ⟨8, .obj 8, .refutedPremise⟩,
       ⟨9, .obj 9, .refutedPremise⟩, ⟨10, .obj 1, .refutedPremise⟩], [.obj 10]⟩
  | .I_q46_a2 => ⟨.I_q46_a2, 8, 1, 8, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .refutedPremise⟩, ⟨6, .obj 6, .refutedPremise⟩,
       ⟨7, .obj 7, .distinguishedSecundumQuid⟩, ⟨8, .obj 8, .distinguishedSecundumQuid⟩], []⟩
  | .I_q46_a3 => ⟨.I_q46_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q47_a1 => ⟨.I_q47_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q47_a2 => ⟨.I_q47_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q47_a3 => ⟨.I_q47_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q48_a1 => ⟨.I_q48_a1, 5, 1, 5, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .distinguishedSecundumQuid⟩,
       ⟨5, .obj 5, .distinguishedSecundumQuid⟩], []⟩
  | .I_q48_a2 => ⟨.I_q48_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q48_a3 => ⟨.I_q48_a3, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q48_a4 => ⟨.I_q48_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q48_a5 => ⟨.I_q48_a5, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩, ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q48_a6 => ⟨.I_q48_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩, ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩

/-- Explicit non-bijective Disputatio signature for `I.q46.a1`. -/
def disputatio_I_q46_a1 : DisputatioSignature := disputatioOf .I_q46_a1

/-- Threefold respectus for the creaturely *vestigium Trinitatis* (`I.q45.a7`). -/
inductive VestigiumAspectus where
  | substantiaCreata
  | speciesVelForma
  | ordoAdFinem
  deriving DecidableEq, Repr

/-- Modes of causal agency distinguished in `I.q45.a8`. -/
inductive ModusFactionis where
  | creatioExNihilo
  | opusNaturae
  | opusArtisVelVoluntatis
  deriving DecidableEq, Repr

/-- Threefold concordant sense of *in principio* in Gen 1:1 (`I.q46.a3`). -/
inductive SensusPrincipii where
  | inFilio
  | inPrincipioTemporis
  | anteOmniaCreaturas
  deriving DecidableEq, Repr

/-- Modes of good affected by evil (`I.q48.a4`). -/
inductive GenusBoni where
  | bonumOppositumPrivatum
  | bonumNaturaeSubiectum
  | aptitudoAdBonum
  deriving DecidableEq, Repr

/-- Twofold division of evil in rational/voluntary creatures (`I.q48.a5`). -/
inductive SpeciesMali where
  | culpa
  | poena
  deriving DecidableEq, Repr

/-- Respectus tags for qualified predications of evil (`I.q48.a6`). -/
inductive RespectusMali where
  | simpliciterTotale
  | secundumPartem
  | quoadBonumCreatum
  deriving DecidableEq, Repr

/-! ## Open Canonical State Record (`I_Q44_Q48_DeCreatioState`) -/

/--
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Substantia", "Accidens", "PerAccidens", "Essentia", "CausaExemplaris", "Determinatio", "Natura", "Motus", "Simpliciter", "SecundumQuid", "Ratio", "MateriaPrima"]
@english_summary "Open canonical state record for ST I, qq. 44-48 (24 articles). All substantive doctrinal propositions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q44_Q48_DeCreatioState where
  /-- Explicit isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-0441..IP-0445`). -/
  ip : ImplicitPremisesI_Q44_Q48_DeCreatio

  -- Core Kernel integrations
  U                 : Type
  ontologia         : OntologiaPrima U
  modalitas         : OrdoModalis
  trinitas          : SystemaTrinitarium U
  distEssentiaIdea  : DistinctioReEtRatione U
  analogiaCreatio   : AnalogiaEntis
  deus              : U
  esseDei           : Esse U
  essentiaDei       : Essentia U
  naturaDei         : Natura U

  -- Many-to-many Disputatio interface (explicitly retaining non-bijective `I.q46.a1`)
  hasDisputatioEdge           : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode           : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts            : ArticulusCluster → Nat × Nat × Nat
  graph_I_q46_a1              : DisputatioSignature
  target_q46_a1               : Res_I_q46_a1 → Obj_I_q46_a1
  modus_q46_a1                : Res_I_q46_a1 → GenusResponsionis
  directResp_q46_a1_satisfies : Obj_I_q46_a1 → Prop
  resRebuttal_q46_a1          : Res_I_q46_a1 → Prop
  sc_q46_a1                   : Prop
  res_q46_a1                  : Prop

  -- Question 44: Universal Causation, Matter, Exemplar & Final Cause (aa.1-4)
  estEns                : U → Prop
  essePerEssentiam      : U → Prop
  essePerParticip       : U → Prop
  causaEfficiens        : U → U → CausalitasModus → Prop
  causaUniversalisEntis : U → Prop
  estCreatum            : U → Prop
  causaExemplaris       : U → U → Prop
  ideaDivina            : Ratio → U
  bonitas               : U → Prop
  agitPropterFinem      : U → Prop
  intenditAcquirendum   : U → Prop
  intenditCommunicare   : U → Prop
  causaFinalis          : U → U → Prop

  -- Question 45: Creation ex nihilo, Relation, Subsistence, Trinity & Secondary Causes (aa.1-8)
  estCreatio              : U → U → Prop
  creareExNihilo          : U → U → Prop
  emanatioTotiusEntis     : U → U → Prop
  praesupponitSubiectum   : U → U → Prop
  potestCreare            : U → Prop
  estMotus                : U → Prop
  estMutatio              : U → Prop
  relatioRealisInCreatura : U → U → Prop
  relatioRationisInDeo    : U → U → Prop
  creariProprie           : U → Prop
  concreari               : U → Prop
  estSubsistens           : U → Prop
  potentiaInfinita        : U → Prop
  creareInstrumentale     : U → Prop
  creatioTotiTrinitati    : Prop
  creatioPerPersonam      : PersonaDivina → U → Prop
  propriumPersonae        : PersonaDivina → Prop
  repraesentatVestigium   : U → VestigiumAspectus → PersonaDivina → Prop
  habetImaginem           : U → Prop
  modusFactionis          : U → ModusFactionis
  admisceturCreatio       : U → Prop
  educitFormamExMateria   : U → Prop

  -- Question 46: Eternity, Temporal Beginning & In Principio (aa.1-3)
  estAeternum             : U → Prop
  semperFuit              : U → Prop
  mundusIncepit           : Prop
  articulusFidei          : Prop → Prop
  demonstrabileNecessarium : Prop → Prop
  demonstrabileImpossibile : Prop → Prop
  inPrincipio             : SensusPrincipii → U → Prop
  creatioInInstanti       : U → Prop
  tempusConcreatum        : U → Prop
  praeceditTempore        : U → U → Prop

  -- Question 47: Multitude, Distinction, Inequality & Unity of the World (aa.1-3)
  multitudoEtDistinctio   : U → U → Prop
  inaequalitasFormalis    : U → U → Prop
  exIntentioneDivina      : Prop → Prop
  exCasu                  : Prop → Prop
  adPerfectionemUniversi  : Prop → Prop
  gradusPerfectionis      : U → Nat
  estMundus               : U → Prop
  unusMundusDeFacto       : Prop
  ordinaturAdUnumFinem    : U → Prop
  ordoAdUnum              : U → U → Prop

  -- Question 48: Privative Ontology of Evil, Subject, Corruption, Culpa & Poena (aa.1-6)
  estMalum                : U → Prop
  estBonum                : U → Prop
  estNaturaPositiva       : U → Prop
  negatioPura             : U → Prop
  estPrivatioBoniDebiti   : U → U → Prop
  inveniturInRebus        : U → Prop
  deusPermittitPropterBonum : U → Prop
  estInSePerSe            : U → Prop
  subiectumMali           : U → U → Prop
  estInPotentiaAdBonum    : U → Prop
  corrumpitBonum          : U → U → GenusBoni → Prop
  estCreaturaRationalis   : U → Prop
  speciesMali             : U → SpeciesMali → Prop
  qualificatioMali        : QualifiedPred U RespectusMali
  opponiturBonoIncreato   : U → Prop
  opponiturBonoCreato     : U → Prop
  ratioMaliMaior          : U → U → Prop
  ratioMali               : U → Nat

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated bridge premises (`IP-0441`..`IP-0445`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q44_Q48_DeCreatioState) : Prop :=
  M.ip.ip_0441_participation_implies_per_se_causation ∧
  M.ip.ip_0442_exemplar_finality_and_divine_ideas ∧
  M.ip.ip_0443_non_motion_and_infinite_power_of_creation ∧
  M.ip.ip_0444_temporal_limit_and_unity_of_order ∧
  M.ip.ip_0445_privative_evil_and_subject_persistence

/-- Many-to-many Disputatio soundness across all 24 articles, explicitly encoding non-bijective `I.q46.a1`. -/
def DisputatioWellFormed (M : I_Q44_Q48_DeCreatioState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- Non-bijective article `I.q46.a1`: 10 OBJ, 1 SC, 10 RES; `RES_10 -> OBJ_1`, `DirectResp: OBJ_10`
  M.graph_I_q46_a1 = disputatio_I_q46_a1 ∧
  M.target_q46_a1 = disputatioTarget_I_q46_a1 ∧
  M.modus_q46_a1 = disputatioModus_I_q46_a1 ∧
  M.directResp_q46_a1_satisfies directResp_I_q46_a1 ∧
  (M.sc_q46_a1 → M.res_q46_a1) ∧
  (∀ r : Res_I_q46_a1, M.resRebuttal_q46_a1 r → M.target_q46_a1 r ≠ directResp_I_q46_a1)

/-- Core Thomistic doctrine for Question 44 (*De causa omnium entium*, `I.q44.a1`-`a4`). -/
def CoreQ44_Causatio (M : I_Q44_Q48_DeCreatioState) : Prop :=
  -- Ontological anchor: God is pure act
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  -- a.1: Every being besides God exists by participation and is efficiently caused per se by God
  M.essePerEssentiam M.deus ∧
  (∀ x : M.U, M.estEns x → x ≠ M.deus →
    M.essePerParticip x ∧ ¬ M.essePerEssentiam x ∧ M.causaEfficiens M.deus x CausalitasModus.perSe) ∧
  -- a.2: Primary matter is created by God (not an uncreated co-equal principle)
  M.causaUniversalisEntis M.deus ∧
  (∀ m : M.U, M.ontologia.materiaPrima m →
    M.estEns m ∧
    M.estCreatum m ∧
    M.causaEfficiens M.deus m CausalitasModus.perSe ∧
    ¬ M.essePerEssentiam m) ∧
  -- a.3: God is first exemplar cause; divine ideas are idem re, differens ratione
  (∀ x : M.U, M.estEns x → x ≠ M.deus → M.causaExemplaris M.deus x) ∧
  (∀ r : Ratio, M.distEssentiaIdea.idemRe (M.ideaDivina r) M.deus) ∧
  (∀ r₁ r₂ : Ratio, r₁ ≠ r₂ →
    M.distEssentiaIdea.differensRatione (M.ideaDivina r₁) (M.ideaDivina r₂)) ∧
  (¬ ∃ e : M.U, e ≠ M.deus ∧ ¬ M.estCreatum e ∧
    (∀ x : M.U, M.estCreatum x → M.causaExemplaris e x)) ∧
  -- a.4: Every agent acts for an end; God acts solely to communicate His goodness
  (∀ a : M.U, M.estEns a → M.agitPropterFinem a) ∧
  M.bonitas M.deus ∧
  ¬ M.intenditAcquirendum M.deus ∧
  M.intenditCommunicare M.deus ∧
  (∀ x : M.U, M.estEns x → M.causaFinalis M.deus x)

/-- Core Thomistic doctrine for Question 45 (*De modo emanationis rerum*, `I.q45.a1`-`a8`). -/
def CoreQ45_Creatio (M : I_Q44_Q48_DeCreatioState) : Prop :=
  -- a.1: Creation is emanation of all being from nothing (no pre-existing subject)
  (∀ x : M.U, M.estCreatio M.deus x ↔
    (M.creareExNihilo M.deus x ∧ M.emanatioTotiusEntis M.deus x ∧
      ∀ s : M.U, ¬ M.praesupponitSubiectum x s)) ∧
  -- a.2: God can create; every being besides God is created; creation is not motion/change
  M.potestCreare M.deus ∧
  M.modalitas.possibile (∃ x : M.U, M.estCreatio M.deus x) ∧
  (∀ x : M.U, M.estEns x → x ≠ M.deus → M.estCreatio M.deus x ∧ M.estCreatum x) ∧
  (∀ x : M.U, M.estCreatio M.deus x → ¬ M.estMotus x ∧ ¬ M.estMutatio x) ∧
  -- a.3: Creation is a real relation in the creature and relatio rationis in God
  (∀ x : M.U, M.estCreatio M.deus x →
    M.relatioRealisInCreatura x M.deus ∧
    M.relatioRationisInDeo M.deus x ∧
    ¬ M.estMotus x ∧ ¬ M.estMutatio x) ∧
  -- a.4: Properly created belongs to subsisting beings; matter, forms, accidents are concreated
  (∀ x : M.U, M.creariProprie x → M.estSubsistens x) ∧
  (∀ x : M.U,
    (M.ontologia.materiaPrima x ∨
     M.ontologia.formaSubstantialis x ∨
     M.ontologia.gradus x = GradusEntis.accidensInhaerens) →
    ¬ M.creariProprie x ∧ M.concreari x) ∧
  -- a.5: Creating belongs to God alone (infinite power; excludes creaturely instrumental creation)
  M.potentiaInfinita M.deus ∧
  M.analogiaCreatio = AnalogiaEntis.analogiaAttributionis ∧
  (∀ x : M.U, x ≠ M.deus →
    ¬ M.potestCreare x ∧ ¬ M.potentiaInfinita x ∧ ¬ M.creareInstrumentale x) ∧
  -- a.6: Creating is common to the entire Trinity via the single divine essence
  M.creatioTotiTrinitati ∧
  (∀ p : PersonaDivina, ¬ M.propriumPersonae p) ∧
  (∀ x : M.U, M.estCreatio M.deus x → ∀ p : PersonaDivina, M.creatioPerPersonam p x) ∧
  -- a.7: Every creature bears a vestigium Trinitatis; only rational creatures bear imago
  (∀ x : M.U, M.estCreatum x →
    M.repraesentatVestigium x .substantiaCreata .pater ∧
    M.repraesentatVestigium x .speciesVelForma .filius ∧
    M.repraesentatVestigium x .ordoAdFinem .spiritusSanctus) ∧
  (∀ x : M.U, M.habetImaginem x → M.estCreaturaRationalis x) ∧
  -- a.8: Creation is not mingled with works of nature or art/will
  (∀ x : M.U, M.modusFactionis x = .creatioExNihilo →
    ¬ M.estMotus x ∧ ∀ s : M.U, ¬ M.praesupponitSubiectum x s) ∧
  (∀ x : M.U,
    (M.modusFactionis x = .opusNaturae ∨ M.modusFactionis x = .opusArtisVelVoluntatis) →
    ¬ M.admisceturCreatio x ∧
    M.educitFormamExMateria x ∧
    M.modusFactionis x ≠ .creatioExNihilo)

/-- Core Thomistic doctrine for Question 46 (*De principio durationis*, `I.q46.a1`-`a3`).
    Physics-invariant core separating strict eternity from creaturely duration and keeping
    medieval `PhysicalCosmology` assumptions isolated (`IP-PHYS-0441`). -/
def CoreQ46_Duratio (M : I_Q44_Q48_DeCreatioState) : Prop :=
  -- a.1: Nothing except God is strictly eternal; eternity of world not absolutely necessary or impossible
  M.estAeternum M.deus ∧
  (∀ x : M.U, M.estCreatum x → ¬ M.estAeternum x) ∧
  ¬ M.modalitas.necessariumAbsolute (∀ x : M.U, M.estCreatum x → M.semperFuit x) ∧
  ¬ M.demonstrabileImpossibile (∃ x : M.U, M.estCreatum x ∧ M.semperFuit x) ∧
  (∀ C : PhysicalCosmology,
    (C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium) →
    ¬ M.demonstrabileNecessarium (∀ x : M.U, M.estCreatum x → M.semperFuit x)) ∧
  -- a.2: That the world began is an article of faith alone, not strictly demonstrable
  M.articulusFidei M.mundusIncepit ∧
  ¬ M.demonstrabileNecessarium M.mundusIncepit ∧
  ¬ M.demonstrabileImpossibile M.mundusIncepit ∧
  ¬ M.modalitas.necessariumAbsolute M.mundusIncepit ∧
  -- a.3: Creation in the beginning of time, concreated instantaneously (threefold sense of in principio)
  (∀ x : M.U, M.estCreatum x →
    M.inPrincipio .inFilio x ∧
    M.inPrincipio .inPrincipioTemporis x ∧
    M.inPrincipio .anteOmniaCreaturas x ∧
    M.creatioInInstanti x ∧
    M.tempusConcreatum x ∧
    ¬ M.estMotus x ∧
    ∀ t : M.U, M.tempusConcreatum t → ¬ M.praeceditTempore t x)

/-- Core Thomistic doctrine for Question 47 (*De distinctione rerum*, `I.q47.a1`-`a3`). -/
def CoreQ47_Distinctio (M : I_Q44_Q48_DeCreatioState) : Prop :=
  -- a.1: Multitude and distinction proceed per se from divine intention, not chance
  (∀ x y : M.U, M.estCreatum x → M.estCreatum y →
    M.multitudoEtDistinctio x y →
      M.causaEfficiens M.deus x CausalitasModus.perSe ∧
      M.causaEfficiens M.deus y CausalitasModus.perSe ∧
      M.exIntentioneDivina (M.multitudoEtDistinctio x y) ∧
      ¬ M.exCasu (M.multitudoEtDistinctio x y) ∧
      M.adPerfectionemUniversi (M.multitudoEtDistinctio x y)) ∧
  -- a.2: Formal inequality comes per se from God for the perfection of the universe
  (∀ x y : M.U, M.estCreatum x → M.estCreatum y →
    M.inaequalitasFormalis x y →
      M.causaEfficiens M.deus x CausalitasModus.perSe ∧
      M.causaEfficiens M.deus y CausalitasModus.perSe ∧
      M.exIntentioneDivina (M.inaequalitasFormalis x y) ∧
      M.adPerfectionemUniversi (M.inaequalitasFormalis x y) ∧
      M.gradusPerfectionis x ≠ M.gradusPerfectionis y) ∧
  -- a.3: Only one world ordered to God as ultimate final end
  M.unusMundusDeFacto ∧
  (∀ m : M.U, M.estMundus m → M.ordinaturAdUnumFinem m ∧ M.causaFinalis M.deus m) ∧
  (∀ m₁ m₂ : M.U, M.estMundus m₁ → M.estMundus m₂ → m₁ = m₂) ∧
  (∀ x y : M.U, M.estCreatum x → M.estCreatum y → M.ordoAdUnum x y)

/-- Core Thomistic doctrine for Question 48 (*De malo*, `I.q48.a1`-`a6`). -/
def CoreQ48_Malum (M : I_Q44_Q48_DeCreatioState) : Prop :=
  -- a.1: Evil is privation of a due good (neither a positive nature nor a pure negation)
  (∀ e : M.U, M.estMalum e ↔
    (¬ M.estNaturaPositiva e ∧
     ¬ M.negatioPura e ∧
     ∃ b : M.U, M.estBonum b ∧ M.estPrivatioBoniDebiti e b)) ∧
  -- a.2: Evil is really found in things and permitted by God for a greater good
  (∃ e : M.U, M.estMalum e ∧ M.inveniturInRebus e ∧ ¬ M.estNaturaPositiva e) ∧
  M.adPerfectionemUniversi (∃ e : M.U, M.estMalum e ∧ M.inveniturInRebus e) ∧
  (∀ e : M.U, M.estMalum e → M.deusPermittitPropterBonum e) ∧
  -- a.3: Good is the subject of evil; evil cannot subsist per se
  (∀ e : M.U, M.estMalum e →
    ¬ M.estInSePerSe e ∧
    ∃ s : M.U, M.subiectumMali e s ∧ M.estBonum s ∧ M.estInPotentiaAdBonum s) ∧
  (∀ e s : M.U, M.estMalum e → M.subiectumMali e s → M.estBonum s) ∧
  -- a.4: Evil corrupts the opposed good but cannot wholly consume the good of its subject
  (∀ e s : M.U, M.estMalum e → M.subiectumMali e s →
    M.estBonum s ∧
    M.corrumpitBonum e s .bonumOppositumPrivatum ∧
    ¬ M.corrumpitBonum e s .bonumNaturaeSubiectum ∧
    ¬ (∀ g : GenusBoni, M.corrumpitBonum e s g)) ∧
  -- a.5: In rational creatures, evil divides exclusively and exhaustively into culpa and poena
  (∀ e s : M.U, M.estMalum e → M.subiectumMali e s → M.estCreaturaRationalis s →
    (M.speciesMali e .culpa ∨ M.speciesMali e .poena) ∧
    ¬ (M.speciesMali e .culpa ∧ M.speciesMali e .poena)) ∧
  -- a.6: Culpa has more of the ratio of evil than poena (simpliciter vs secundum quid)
  (∀ c p : M.U, M.estMalum c → M.estMalum p →
    M.speciesMali c .culpa → M.speciesMali p .poena →
      M.opponiturBonoIncreato c ∧
      M.opponiturBonoCreato p ∧
      M.qualificatioMali.simpliciter c ∧
      ¬ M.qualificatioMali.simpliciter p ∧
      M.qualificatioMali.secundumQuid .secundumPartem p ∧
      M.ratioMaliMaior c p ∧
      M.ratioMali c > M.ratioMali p)

/-- Restrictive `RespondeoBody` conjoining all five isolated bridge premises, non-bijective
    Disputatio soundness across all 24 articles, and core Thomistic doctrine for qq. 44-48. -/
def RespondeoBody (M : I_Q44_Q48_DeCreatioState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ44_Causatio M ∧
  CoreQ45_Creatio M ∧
  CoreQ46_Duratio M ∧
  CoreQ47_Distinctio M ∧
  CoreQ48_Malum M

/-! ## Structural Non-Bijectivity Lemma for `I.q46.a1` -/

/-- The canonical Disputatio reply-to-objection map of `I.q46.a1` is neither injective
    (`res1` and `res10` both target `obj1`) nor surjective (`obj10` is answered directly
    in the *respondeo* rather than by a numbered reply). -/
theorem disputatio_I_q46_a1_non_bijective :
    ¬ Function.Injective disputatioTarget_I_q46_a1 ∧
    ¬ Function.Surjective disputatioTarget_I_q46_a1 ∧
    (disputatio_I_q46_a1).bijective = false ∧
    .obj 10 ∈ (disputatio_I_q46_a1).directResp := by
  refine ⟨?_, ?_, rfl, by simp [disputatio_I_q46_a1, disputatioOf]⟩
  · intro hInj
    have hEq : disputatioTarget_I_q46_a1 .res1 = disputatioTarget_I_q46_a1 .res10 := rfl
    cases hInj hEq
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj directResp_I_q46_a1
    cases r <;> cases hr

/-! ## Question 44: Universal Causation, Matter, Exemplar & Final Cause (`aa. 1-4`) -/

/--
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Essentia", "ActusPurus", "CausaEfficiens"]
@english_summary "Every being in any way existing besides God exists by participation and is efficiently caused per se by God (IP-0441 bridge to OntologiaPrima: ActusPurus is esse per essentiam and excludes passive potency and prime matter)."
-/
theorem thm_I_q44_a1 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.essePerEssentiam M.deus ∧
    (M.ontologia.esseIdemCumEssentia M.deus ∧
     ¬ M.ontologia.habetPotentiamPass M.deus ∧
     ¬ M.ontologia.materiaPrima M.deus) ∧
    (∀ x : M.U, M.estEns x → x ≠ M.deus →
      M.essePerParticip x ∧
      ¬ M.essePerEssentiam x ∧
      M.causaEfficiens M.deus x CausalitasModus.perSe) := by
  rcases hB with ⟨hIP, _, hQ44, _, _, _, _⟩
  rcases hQ44 with ⟨hGrad, hEsseEss, hPart, _, _, _, _, _, _, _, _, _, _, _⟩
  have hActus := M.ip.bridge_IP_0441_actusPurus_vs_materiaPrima hIP.1 M.ontologia M.deus hGrad
  exact ⟨hEsseEss, hActus, hPart⟩

/--
@provenance st_id="I.q44.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaPrima", "Ens", "Esse", "PerSe", "CausaEfficiens"]
@english_summary "Primary matter is created by God as the universal cause of all being, not an uncreated co-equal principle; it is distinct from ActusPurus and possesses neither esse per essentiam nor uncreated independence."
-/
theorem thm_I_q44_a2 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.causaUniversalisEntis M.deus ∧
    ¬ M.ontologia.materiaPrima M.deus ∧
    (∀ m : M.U, M.ontologia.materiaPrima m →
      M.estEns m ∧
      M.estCreatum m ∧
      M.causaEfficiens M.deus m CausalitasModus.perSe ∧
      ¬ M.essePerEssentiam m ∧
      m ≠ M.deus) ∧
    ¬ (∃ m : M.U, M.ontologia.materiaPrima m ∧
        ¬ M.causaEfficiens M.deus m CausalitasModus.perSe) := by
  rcases hB with ⟨hIP, _, hQ44, _, _, _, _⟩
  rcases hQ44 with ⟨hGrad, _, _, hUniv, hMat, _, _, _, _, _, _, _, _, _⟩
  have hDeusNotMat : ¬ M.ontologia.materiaPrima M.deus :=
    (M.ip.bridge_IP_0441_actusPurus_vs_materiaPrima hIP.1 M.ontologia M.deus hGrad).2.2
  refine ⟨hUniv, hDeusNotMat, ?_, ?_⟩
  · intro m hm
    rcases hMat m hm with ⟨hEns, hCr, hEff, hNotEss⟩
    exact ⟨hEns, hCr, hEff, hNotEss, fun hEq => hDeusNotMat (hEq ▸ hm)⟩
  · rintro ⟨m, hm, hNotEff⟩
    exact hNotEff (hMat m hm).2.2.1

/--
@provenance st_id="I.q44.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaExemplaris", "Essentia", "IdemRe", "DifferensRatione", "Ratio"]
@english_summary "God is the first exemplar cause of all created things; the divine ideas are really identical with the divine essence and distinct only conceptually (idem re, differens ratione), excluding uncreated co-exemplars besides God."
-/
theorem thm_I_q44_a3 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.estEns x → x ≠ M.deus → M.causaExemplaris M.deus x) ∧
    (∀ r : Ratio, M.distEssentiaIdea.idemRe (M.ideaDivina r) M.deus) ∧
    (∀ r₁ r₂ : Ratio, r₁ ≠ r₂ →
      M.distEssentiaIdea.differensRatione (M.ideaDivina r₁) (M.ideaDivina r₂)) ∧
    ¬ (∃ e : M.U, e ≠ M.deus ∧ ¬ M.estCreatum e ∧
        (∀ x : M.U, M.estCreatum x → M.causaExemplaris e x)) ∧
    (∀ (D : DistinctioReEtRatione Ratio) (rIdea rEss : Ratio),
      D.idemRe rIdea rEss → D.differensRatione rIdea rEss →
      D.idemRe rIdea rEss ∧ D.differensRatione rIdea rEss) := by
  rcases hB with ⟨hIP, _, hQ44, _, _, _, _⟩
  rcases hQ44 with ⟨_, _, _, _, _, hEx, hId, hDiff, hNoOther, _, _, _, _, _⟩
  have hBridge := (M.ip.bridge_IP_0442_exemplar_and_trinity hIP.2.1).1
  exact ⟨hEx, hId, hDiff, hNoOther, hBridge⟩

/--
@provenance st_id="I.q44.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaFinalis", "PerSe", "Natura", "ActusPurus", "Determinatio"]
@english_summary "Every agent acts for an end; God acts solely to communicate His goodness rather than to acquire perfection, making Him the ultimate final cause of all beings."
-/
theorem thm_I_q44_a4 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∀ a : M.U, M.estEns a → M.agitPropterFinem a) ∧
    M.bonitas M.deus ∧
    ¬ M.intenditAcquirendum M.deus ∧
    M.intenditCommunicare M.deus ∧
    (∀ x : M.U, M.estEns x → M.causaFinalis M.deus x) := by
  rcases hB with ⟨_, _, hQ44, _, _, _, _⟩
  rcases hQ44 with ⟨_, _, _, _, _, _, _, _, _, hEnd, hBon, hNoAcq, hComm, hFin⟩
  exact ⟨hEnd, hBon, hNoAcq, hComm, hFin⟩

/-! ## Question 45: Creation *ex nihilo*, Relation, Subsistence, Trinity & Secondary Causes (`aa. 1-8`) -/

/--
@provenance st_id="I.q45.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "MateriaPrima", "PerSe"]
@english_summary "To create is to produce the entire being of a thing from nothing (ex nihilo) as emanation of all being from the universal cause, presupposing no pre-existing subject."
-/
theorem thm_I_q45_a1 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.causaUniversalisEntis M.deus ∧
    (∀ x : M.U, M.estCreatio M.deus x ↔
      (M.creareExNihilo M.deus x ∧ M.emanatioTotiusEntis M.deus x ∧
        ∀ s : M.U, ¬ M.praesupponitSubiectum x s)) := by
  rcases hB with ⟨_, _, hQ44, hQ45, _, _, _⟩
  exact ⟨hQ44.2.2.2.1, hQ45.1⟩

/--
@provenance st_id="I.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Motus", "Simpliciter", "SecundumQuid"]
@english_summary "God can create something from nothing; creation is possible, every being besides God is created by Him, and creation is neither a motion nor a change."
-/
theorem thm_I_q45_a2 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.potestCreare M.deus ∧
    M.modalitas.possibile (∃ x : M.U, M.estCreatio M.deus x) ∧
    (∀ x : M.U, M.estEns x → x ≠ M.deus →
      M.estCreatio M.deus x ∧ M.estCreatum x ∧ ¬ M.estMotus x ∧ ¬ M.estMutatio x) := by
  rcases hB with ⟨_, _, _, hQ45, _, _, _⟩
  rcases hQ45 with ⟨_, hPot, hPoss, hAll, hNoMot, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  refine ⟨hPot, hPoss, ?_⟩
  intro x hEns hNe
  have ⟨hCr, hCt⟩ := hAll x hEns hNe
  have ⟨hNM, hNMut⟩ := hNoMot x hCr
  exact ⟨hCr, hCt, hNM, hNMut⟩

/--
@provenance st_id="I.q45.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Esse", "Ratio", "Accidens", "SecundumQuid"]
@english_summary "Passively taken, creation places in the creature only a real relation of dependence for its esse upon God, while actively in God it involves a conceptual relation (relatio rationis); it is not a motion or change."
-/
theorem thm_I_q45_a3 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.estCreatio M.deus x →
      M.relatioRealisInCreatura x M.deus ∧
      M.relatioRationisInDeo M.deus x ∧
      ¬ M.estMotus x ∧
      ¬ M.estMutatio x) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  rcases hB with ⟨hIP, _, _, hQ45, _, _, _⟩
  have hMode := (M.ip.bridge_IP_0443_causality_mode hIP.2.2.1).1
  exact ⟨hQ45.2.2.2.2.2.1, hMode⟩

/--
@provenance st_id="I.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Accidens", "MateriaPrima", "PerSe", "Esse"]
@english_summary "Properly speaking, to be created belongs only to composite and subsisting things that have esse per se; prime matter, substantial forms, and inherent accidents are concreated rather than properly created."
-/
theorem thm_I_q45_a4 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.creariProprie x → M.estSubsistens x) ∧
    (∀ m : M.U, M.ontologia.materiaPrima m → ¬ M.creariProprie m ∧ M.concreari m) ∧
    (∀ f : M.U, M.ontologia.formaSubstantialis f → ¬ M.creariProprie f ∧ M.concreari f) ∧
    (∀ a : M.U, M.ontologia.gradus a = GradusEntis.accidensInhaerens →
      ¬ M.creariProprie a ∧ M.concreari a ∧ M.ontologia.aptitudoAdSubiectum a) := by
  rcases hB with ⟨_, _, _, hQ45, _, _, _⟩
  have hSub := hQ45.2.2.2.2.2.2.1
  have hCon := hQ45.2.2.2.2.2.2.2.1
  refine ⟨hSub, ?_, ?_, ?_⟩
  · intro m hm; exact hCon m (Or.inl hm)
  · intro f hf; exact hCon f (Or.inr (Or.inl hf))
  · intro a ha
    have ⟨hNC, hCo⟩ := hCon a (Or.inr (Or.inr ha))
    exact ⟨hNC, hCo, M.ontologia.accidens_aptitudo a (Or.inl ha)⟩

/--
@provenance st_id="I.q45.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "It belongs to God alone to create: producing esse simpliciter requires infinite power and analogical causal primacy, excluding any creaturely creation whether principal or instrumental."
-/
theorem thm_I_q45_a5 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.potestCreare M.deus ∧
    M.potentiaInfinita M.deus ∧
    M.analogiaCreatio ≠ AnalogiaEntis.univocum ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ x : M.U, x ≠ M.deus →
      ¬ M.potestCreare x ∧ ¬ M.potentiaInfinita x ∧ ¬ M.creareInstrumentale x) := by
  rcases hB with ⟨hIP, _, _, hQ45, _, _, _⟩
  have ⟨hCausalNe, hAnalNe⟩ := M.ip.bridge_IP_0443_causality_mode hIP.2.2.1
  rcases hQ45 with ⟨_, hPot, _, _, _, _, _, _, hInf, hAnal, hAlone, _, _, _, _, _, _, _⟩
  exact ⟨hPot, hInf, hAnal ▸ hAnalNe, hCausalNe, hAlone⟩

/--
@provenance st_id="I.q45.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "PersonaDivina", "Esse", "Ratio"]
@english_summary "To create is common to the entire Trinity by reason of the single divine essence and is not proper to any single Divine Person."
-/
theorem thm_I_q45_a6 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.creatioTotiTrinitati ∧
    (∀ p : PersonaDivina, ¬ M.propriumPersonae p) ∧
    (∀ x : M.U, M.estCreatio M.deus x → ∀ p : PersonaDivina, M.creatioPerPersonam p x) ∧
    (∀ p q : PersonaDivina, M.trinitas.essentiaPersonae p = M.trinitas.essentiaPersonae q) := by
  rcases hB with ⟨hIP, _, _, hQ45, _, _, _⟩
  have hEssEq := (M.ip.bridge_IP_0442_exemplar_and_trinity hIP.2.1).2 M.trinitas
  rcases hQ45 with ⟨_, _, _, _, _, _, _, _, _, _, _, hTot, hNoProp, hPerPers, _, _, _, _⟩
  exact ⟨hTot, hNoProp, hPerPers, hEssEq⟩

/--
@provenance st_id="I.q45.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Ratio", "Determinatio"]
@english_summary "Every creature necessarily bears a threefold vestigium Trinitatis (substance representing the Father, form/species the Son, order to end the Holy Spirit), whereas only rational creatures bear the imago."
-/
theorem thm_I_q45_a7 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.estCreatum x →
      M.repraesentatVestigium x .substantiaCreata .pater ∧
      M.repraesentatVestigium x .speciesVelForma .filius ∧
      M.repraesentatVestigium x .ordoAdFinem .spiritusSanctus) ∧
    (∀ x : M.U, M.habetImaginem x → M.estCreaturaRationalis x) := by
  rcases hB with ⟨_, _, _, hQ45, _, _, _⟩
  exact ⟨hQ45.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, hQ45.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q45.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "MateriaPrima", "Motus", "PerSe", "PerAccidens"]
@english_summary "Creation is not mingled with the works of nature or of art and will, since natural and voluntary agents presuppose a subject and educe forms from the potency of matter rather than producing esse ex nihilo."
-/
theorem thm_I_q45_a8 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.modusFactionis x = .creatioExNihilo →
      ¬ M.estMotus x ∧ ∀ s : M.U, ¬ M.praesupponitSubiectum x s) ∧
    (∀ x : M.U,
      (M.modusFactionis x = .opusNaturae ∨ M.modusFactionis x = .opusArtisVelVoluntatis) →
      ¬ M.admisceturCreatio x ∧
      M.educitFormamExMateria x ∧
      M.modusFactionis x ≠ .creatioExNihilo) := by
  rcases hB with ⟨_, _, _, hQ45, _, _, _⟩
  exact ⟨hQ45.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, hQ45.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-! ## Question 46: Eternity, Temporal Beginning & Non-Bijective `I.q46.a1` (`aa. 1-3`) -/

/--
@provenance st_id="I.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Motus", "Simpliciter", "SecundumQuid", "Natura", "Ratio"]
@english_summary "Nothing besides God is strictly eternal, and the perpetual duration of creatures is neither absolutely necessary nor demonstratively impossible. Encodes the explicit non-bijective 10-OBJ/10-RES Disputatio graph (RES_10 -> OBJ_1, DirectResp:OBJ_10) and remains invariant under any swappable PhysicalCosmology (IP-PHYS-0441)."
-/
theorem thm_I_q46_a1 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M)
    (C : PhysicalCosmology) :
    -- Core physics-invariant metaphysical thesis
    M.estAeternum M.deus ∧
    (∀ x : M.U, M.estCreatum x → ¬ M.estAeternum x) ∧
    ¬ M.modalitas.necessariumAbsolute (∀ x : M.U, M.estCreatum x → M.semperFuit x) ∧
    ¬ M.demonstrabileImpossibile (∃ x : M.U, M.estCreatum x ∧ M.semperFuit x) ∧
    -- Swappable PhysicalCosmology isolation (IP-PHYS-0441)
    ((C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium) →
      ¬ M.demonstrabileNecessarium (∀ x : M.U, M.estCreatum x → M.semperFuit x)) ∧
    -- Explicit non-bijective Disputatio properties
    ¬ Function.Injective M.target_q46_a1 ∧
    ¬ Function.Surjective M.target_q46_a1 ∧
    M.target_q46_a1 .res1 = .obj1 ∧
    M.modus_q46_a1 .res1 = .distinguishedSecundumQuid ∧
    M.target_q46_a1 .res10 = .obj1 ∧
    M.modus_q46_a1 .res10 = .refutedPremise ∧
    M.directResp_q46_a1_satisfies directResp_I_q46_a1 ∧
    (M.sc_q46_a1 → M.res_q46_a1) ∧
    (∀ r : Res_I_q46_a1, M.resRebuttal_q46_a1 r → M.target_q46_a1 r ≠ directResp_I_q46_a1) ∧
    M.graph_I_q46_a1 = disputatio_I_q46_a1 := by
  rcases hB with ⟨_, hDisp, _, _, hQ46, _, _⟩
  rcases hDisp with ⟨_, _, _, hGraph, hTgt, hMod, hDir, hSC, hReb⟩
  rcases hQ46 with ⟨hAetD, hNoAetC, hNotNec, hNotImp, hCosm, _, _, _, _, _⟩
  have hNonBij := disputatio_I_q46_a1_non_bijective
  refine ⟨hAetD, hNoAetC, hNotNec, hNotImp, hCosm C, ?_, ?_, ?_, ?_, ?_, ?_, hDir, hSC, hReb, hGraph⟩
  · simpa [hTgt] using hNonBij.1
  · simpa [hTgt] using hNonBij.2.1
  · rw [hTgt]; rfl
  · rw [hMod]; rfl
  · rw [hTgt]; rfl
  · rw [hMod]; rfl

/--
@provenance st_id="I.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "That the world began to be is an article of faith held by revelation alone, neither demonstrably necessary nor demonstrably impossible, and fittingness does not collapse into absolute necessity (IP-0444)."
-/
theorem thm_I_q46_a2 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.articulusFidei M.mundusIncepit ∧
    ¬ M.demonstrabileNecessarium M.mundusIncepit ∧
    ¬ M.demonstrabileImpossibile M.mundusIncepit ∧
    ¬ M.modalitas.necessariumAbsolute M.mundusIncepit ∧
    (∃ (Om : OrdoModalis) (p : Prop), Om.conveniens p ∧ ¬ Om.necessariumAbsolute p) := by
  rcases hB with ⟨hIP, _, _, _, hQ46, _, _⟩
  have hModal := M.ip.bridge_IP_0444_modal_separation hIP.2.2.2.1
  rcases hQ46 with ⟨_, _, _, _, _, hFid, hNotNec, hNotImp, hNotAbs, _⟩
  exact ⟨hFid, hNotNec, hNotImp, hNotAbs, hModal⟩

/--
@provenance st_id="I.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Esse", "Ratio", "Determinatio"]
@english_summary "The creation of things took place instantaneously in the beginning of time (concreated with creatures, not preceding them), harmonizing the threefold Patristic sense of in principio."
-/
theorem thm_I_q46_a3 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    ∀ x : M.U, M.estCreatum x →
      M.inPrincipio .inFilio x ∧
      M.inPrincipio .inPrincipioTemporis x ∧
      M.inPrincipio .anteOmniaCreaturas x ∧
      M.creatioInInstanti x ∧
      M.tempusConcreatum x ∧
      ¬ M.estMotus x ∧
      ∀ t : M.U, M.tempusConcreatum t → ¬ M.praeceditTempore t x := by
  rcases hB with ⟨_, _, _, _, hQ46, _, _⟩
  exact hQ46.2.2.2.2.2.2.2.2.2

/-! ## Question 47: Multitude, Distinction, Inequality & Unity of the World (`aa. 1-3`) -/

/--
@provenance st_id="I.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "CausaEfficiens", "Determinatio"]
@english_summary "The multitude and distinction of things proceed per se from God's wisdom and intention for the perfection of the universe, not from chance."
-/
theorem thm_I_q47_a1 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    ∀ x y : M.U, M.estCreatum x → M.estCreatum y →
      M.multitudoEtDistinctio x y →
        M.causaEfficiens M.deus x CausalitasModus.perSe ∧
        M.causaEfficiens M.deus y CausalitasModus.perSe ∧
        M.exIntentioneDivina (M.multitudoEtDistinctio x y) ∧
        ¬ M.exCasu (M.multitudoEtDistinctio x y) ∧
        M.adPerfectionemUniversi (M.multitudoEtDistinctio x y) := by
  rcases hB with ⟨_, _, _, _, _, hQ47, _⟩
  exact hQ47.1

/--
@provenance st_id="I.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Natura", "PerSe", "Determinatio"]
@english_summary "The formal inequality and hierarchy of grades of perfection among creatures proceed per se from divine wisdom for the completeness and perfection of the universe."
-/
theorem thm_I_q47_a2 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    ∀ x y : M.U, M.estCreatum x → M.estCreatum y →
      M.inaequalitasFormalis x y →
        M.causaEfficiens M.deus x CausalitasModus.perSe ∧
        M.causaEfficiens M.deus y CausalitasModus.perSe ∧
        M.exIntentioneDivina (M.inaequalitasFormalis x y) ∧
        M.adPerfectionemUniversi (M.inaequalitasFormalis x y) ∧
        M.gradusPerfectionis x ≠ M.gradusPerfectionis y := by
  rcases hB with ⟨_, _, _, _, _, hQ47, _⟩
  exact hQ47.2.1

/--
@provenance st_id="I.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Ratio", "Determinatio", "Natura"]
@english_summary "There is only one world de facto, manifested by the unity of mutual order directing all creatures to God as one ultimate final end."
-/
theorem thm_I_q47_a3 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    M.unusMundusDeFacto ∧
    (∀ m : M.U, M.estMundus m → M.ordinaturAdUnumFinem m ∧ M.causaFinalis M.deus m) ∧
    (∀ m₁ m₂ : M.U, M.estMundus m₁ → M.estMundus m₂ → m₁ = m₂) ∧
    (∀ x y : M.U, M.estCreatum x → M.estCreatum y → M.ordoAdUnum x y) := by
  rcases hB with ⟨_, _, _, _, _, hQ47, _⟩
  exact hQ47.2.2

/-! ## Question 48: Privative Ontology of Evil, Subject, Corruption, *Culpa* & *Poena* (`aa. 1-6`) -/

/--
@provenance st_id="I.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "Essentia", "Accidens", "Ratio"]
@english_summary "Evil is neither a positive nature nor a pure negation, but the privation of a due good in a subject."
-/
theorem thm_I_q48_a1 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    ∀ e : M.U, M.estMalum e ↔
      (¬ M.estNaturaPositiva e ∧
       ¬ M.negatioPura e ∧
       ∃ b : M.U, M.estBonum b ∧ M.estPrivatioBoniDebiti e b) := by
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  exact hQ48.1

/--
@provenance st_id="I.q48.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "PerAccidens", "Ratio"]
@english_summary "Evil is found in things—not as a positive essence, but as a privation fitting a universe containing defectible goods—and is permitted by God only for a greater good."
-/
theorem thm_I_q48_a2 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∃ e : M.U, M.estMalum e ∧ M.inveniturInRebus e ∧ ¬ M.estNaturaPositiva e) ∧
    M.adPerfectionemUniversi (∃ e : M.U, M.estMalum e ∧ M.inveniturInRebus e) ∧
    (∀ e : M.U, M.estMalum e → M.deusPermittitPropterBonum e) := by
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  exact ⟨hQ48.2.1, hQ48.2.2.1, hQ48.2.2.2.1⟩

/--
@provenance st_id="I.q48.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Accidens", "Ens", "PerSe"]
@english_summary "Good is the subject of evil: evil cannot subsist per se in itself, and exists only in a good subject that remains in potency to a due perfection."
-/
theorem thm_I_q48_a3 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    (∀ e : M.U, M.estMalum e →
      ¬ M.estInSePerSe e ∧
      ∃ s : M.U, M.subiectumMali e s ∧ M.estBonum s ∧ M.estInPotentiaAdBonum s) ∧
    (∀ e s : M.U, M.estMalum e → M.subiectumMali e s → M.estBonum s) := by
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  exact ⟨hQ48.2.2.2.2.1, hQ48.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q48.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Simpliciter", "SecundumQuid"]
@english_summary "Evil cannot wholly corrupt good: although it removes the opposed good, the good of nature serving as its subject must endure while evil remains."
-/
theorem thm_I_q48_a4 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    ∀ e s : M.U, M.estMalum e → M.subiectumMali e s →
      M.estBonum s ∧
      M.corrumpitBonum e s .bonumOppositumPrivatum ∧
      ¬ M.corrumpitBonum e s .bonumNaturaeSubiectum ∧
      ¬ (∀ g : GenusBoni, M.corrumpitBonum e s g) := by
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  exact hQ48.2.2.2.2.2.2.1

/--
@provenance st_id="I.q48.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Determinatio", "Natura", "Accidens"]
@english_summary "In voluntary and rational creatures, evil is adequately and exclusively divided into fault (culpa) and pain/penalty (poena)."
-/
theorem thm_I_q48_a5 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    ∀ e s : M.U, M.estMalum e → M.subiectumMali e s → M.estCreaturaRationalis s →
      (M.speciesMali e .culpa ∨ M.speciesMali e .poena) ∧
      ¬ (M.speciesMali e .culpa ∧ M.speciesMali e .poena) := by
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  exact hQ48.2.2.2.2.2.2.2.1

/--
@provenance st_id="I.q48.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio", "Essentia"]
@english_summary "Fault (culpa) has more of the ratio of evil than pain (poena): fault opposes the uncreated good and is evil simpliciter, whereas pain opposes a created good and is evil secundum quid (IP-0445 Scholastic distinguo)."
-/
theorem thm_I_q48_a6 (M : I_Q44_Q48_DeCreatioState) (hB : RespondeoBody M) :
    ∀ c p : M.U, M.estMalum c → M.estMalum p →
      M.speciesMali c .culpa → M.speciesMali p .poena →
        M.opponiturBonoIncreato c ∧
        M.opponiturBonoCreato p ∧
        M.qualificatioMali.simpliciter c ∧
        (¬ M.qualificatioMali.simpliciter p ∧
         M.qualificatioMali.secundumQuid .secundumPartem p) ∧
        M.ratioMaliMaior c p ∧
        M.ratioMali c > M.ratioMali p := by
  rcases hB with ⟨hIP, _, _, _, _, _, hQ48⟩
  intro c p hc hp hCulpa hPoena
  rcases hQ48.2.2.2.2.2.2.2.2 c p hc hp hCulpa hPoena with
    ⟨hOppInc, hOppCr, hSimpC, hNotSimpP, hSecP, hMaj, hGt⟩
  have hDist := M.ip.bridge_IP_0445_culpa_poena_distinguo
    hIP.2.2.2.2 M.qualificatioMali p .secundumPartem hNotSimpP hSecP
  exact ⟨hOppInc, hOppCr, hSimpC, hDist, hMaj, hGt⟩

end FormalSumma.Adjudicated.I_Q44_Q48_DeCreatio
