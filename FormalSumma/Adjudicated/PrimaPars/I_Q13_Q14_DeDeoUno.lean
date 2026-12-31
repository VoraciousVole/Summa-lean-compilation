import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.I_Q13_Q14_DeDeoUno

/-!
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Ens", "Esse", "MateriaPrima", "Simpliciter", "PerSe", "Essentia", "Conveniens", "RelatioRealis", "Natura", "SecundumSe", "Suppositum", "Substantia", "ActusPurus", "Virtus", "QuodIntelligitur", "PotentiaActiva", "Motus", "Contingens", "SecundumQuid"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 13-14 (28 articles): De Nominibus Dei and De Scientia Dei. Reconciles BlindA and BlindB specifications, encodes all five non-bijective Disputatio structures (I.q13.a4, I.q13.a10, I.q14.a4, I.q14.a15, I.q14.a16), and explicitly engages ImplicitPremisesI_Q13_Q14_DeDeoUno (IP-0131..IP-0142)."
-/

namespace FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q13_Q14_DeDeoUno

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 28 articles in cluster `I_Q13_Q14_DeDeoUno`. -/
inductive ArticulusCluster where
  | I_q13_a1 | I_q13_a2 | I_q13_a3 | I_q13_a4 | I_q13_a5 | I_q13_a6
  | I_q13_a7 | I_q13_a8 | I_q13_a9 | I_q13_a10 | I_q13_a11 | I_q13_a12
  | I_q14_a1 | I_q14_a2 | I_q14_a3 | I_q14_a4 | I_q14_a5 | I_q14_a6
  | I_q14_a7 | I_q14_a8 | I_q14_a9 | I_q14_a10 | I_q14_a11 | I_q14_a12
  | I_q14_a13 | I_q14_a14 | I_q14_a15 | I_q14_a16
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q13_a1  => ⟨"I.q13.a1"⟩
  | .I_q13_a2  => ⟨"I.q13.a2"⟩
  | .I_q13_a3  => ⟨"I.q13.a3"⟩
  | .I_q13_a4  => ⟨"I.q13.a4"⟩
  | .I_q13_a5  => ⟨"I.q13.a5"⟩
  | .I_q13_a6  => ⟨"I.q13.a6"⟩
  | .I_q13_a7  => ⟨"I.q13.a7"⟩
  | .I_q13_a8  => ⟨"I.q13.a8"⟩
  | .I_q13_a9  => ⟨"I.q13.a9"⟩
  | .I_q13_a10 => ⟨"I.q13.a10"⟩
  | .I_q13_a11 => ⟨"I.q13.a11"⟩
  | .I_q13_a12 => ⟨"I.q13.a12"⟩
  | .I_q14_a1  => ⟨"I.q14.a1"⟩
  | .I_q14_a2  => ⟨"I.q14.a2"⟩
  | .I_q14_a3  => ⟨"I.q14.a3"⟩
  | .I_q14_a4  => ⟨"I.q14.a4"⟩
  | .I_q14_a5  => ⟨"I.q14.a5"⟩
  | .I_q14_a6  => ⟨"I.q14.a6"⟩
  | .I_q14_a7  => ⟨"I.q14.a7"⟩
  | .I_q14_a8  => ⟨"I.q14.a8"⟩
  | .I_q14_a9  => ⟨"I.q14.a9"⟩
  | .I_q14_a10 => ⟨"I.q14.a10"⟩
  | .I_q14_a11 => ⟨"I.q14.a11"⟩
  | .I_q14_a12 => ⟨"I.q14.a12"⟩
  | .I_q14_a13 => ⟨"I.q14.a13"⟩
  | .I_q14_a14 => ⟨"I.q14.a14"⟩
  | .I_q14_a15 => ⟨"I.q14.a15"⟩
  | .I_q14_a16 => ⟨"I.q14.a16"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q13.a7`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Sed contra tags (`I.q13.a5` and `I.q13.a10` carry two `Sed contra` entries). -/
inductive SedContraTag where
  | sc1 | sc2
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster (6 in `I.q13.a7`). -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Targets of a reply, covering both objections and qualified `Sed contra` entries (`I.q13.a10`, `I.q14.a16`). -/
inductive DisputatioTarget where
  | obj (o : ObjectionTag)
  | sc  (s : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster disputatio map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Qualification aspects (`respectus`) reconciled across ST I, qq. 13-14. -/
inductive RespectusI_Q13_Q14 where
  | quoadSe
  | quoadNos
  | resSignificata
  | modusSignificandi
  | impositioNominis
  | ratio
  | similitudo
  | opinio
  | ordoAdOpus
  | resScita
  | secundumActumSciendi
  | tempus
  deriving DecidableEq, Repr

/-- Modes of predication of divine names (`I.q13.a2`, `I.q13.a3`). -/
inductive ModusNominisDei where
  | negativus
  | relativus
  | substantivus
  | proprius
  | metaphoricus
  deriving DecidableEq, Repr

/-- Threefold mode of applying the name `Deus` (`I.q13.a10`). -/
inductive AcceptioNominisDeus where
  | perNaturam
  | perParticipationem
  | secundumOpinionem
  deriving DecidableEq, Repr

/-- Temporal and modal status of objects known by God (`I.q14.a9`). -/
inductive StatusTemporalis where
  | praeteritum
  | praesens
  | futurum
  | merePossibile
  deriving DecidableEq, Repr

/-- Tripartite division of divine knowledge (`I.q14.a16`). -/
inductive GenusScientiae where
  | speculativa
  | practicaActualis
  | practicaVirtualis
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many *Disputatio* structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for all 28 articles in `I_Q13_Q14_DeDeoUno`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q13_a1 => ⟨.I_q13_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q13_a2 => ⟨.I_q13_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q13_a3 => ⟨.I_q13_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q13_a4 => ⟨.I_q13_a4, 3, 1, 2, false, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res1, .obj .obj2, .refutedPremise),
       (.res1, .obj .obj3, .refutedPremise),
       (.res2, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q13_a5 => ⟨.I_q13_a5, 3, 2, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q13_a6 => ⟨.I_q13_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q13_a7 => ⟨.I_q13_a7, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩
  | .I_q13_a8 => ⟨.I_q13_a8, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q13_a9 => ⟨.I_q13_a9, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q13_a10 => ⟨.I_q13_a10, 3, 2, 3, false, [.obj2, .obj3],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .sc .sc1, .qualifiedSedContra),
       (.res3, .sc .sc2, .qualifiedSedContra)]⟩
  | .I_q13_a11 => ⟨.I_q13_a11, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q13_a12 => ⟨.I_q13_a12, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q14_a1 => ⟨.I_q14_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q14_a2 => ⟨.I_q14_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q14_a3 => ⟨.I_q14_a3, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q14_a4 => ⟨.I_q14_a4, 3, 1, 2, false, [.obj3],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q14_a5 => ⟨.I_q14_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q14_a6 => ⟨.I_q14_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q14_a7 => ⟨.I_q14_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q14_a8 => ⟨.I_q14_a8, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q14_a9 => ⟨.I_q14_a9, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q14_a10 => ⟨.I_q14_a10, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q14_a11 => ⟨.I_q14_a11, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q14_a12 => ⟨.I_q14_a12, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q14_a13 => ⟨.I_q14_a13, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q14_a14 => ⟨.I_q14_a14, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q14_a15 => ⟨.I_q14_a15, 3, 1, 3, false, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .concededSecundumQuid)]⟩
  | .I_q14_a16 => ⟨.I_q14_a16, 2, 1, 3, false, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .sc .sc1, .qualifiedSedContra)]⟩

/-! ## Canonical Open Carrier State (`I_Q13_Q14_DeDeoUnoState`) -/

/--
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Ens", "Esse", "Essentia", "Natura", "Suppositum", "Substantia", "ActusPurus", "RelatioRealis", "QuodIntelligitur", "PotentiaActiva", "Contingens"]
@english_summary "Open canonical state record for ST I, qq. 13-14 (28 articles). Defers all substantive Thomistic claims to RespondeoBody so adversarial verifiers can instantiate Ω₀ and flip individual fields to construct counterfeit-satisfiable mutants."
-/
structure I_Q13_Q14_DeDeoUnoState where
  -- Explicit isolated bridge assumptions (IP-0131..IP-0142)
  ip                            : ImplicitPremisesI_Q13_Q14_DeDeoUno
  -- Core Kernel backbones
  U                             : Type
  ontologia                     : OntologiaPrima U
  ordoModalis                   : OrdoModalis
  deus                          : U
  -- Semantic / logical carriers
  Nomen                         : Type
  Conceptus                     : Type
  Enuntiabile                   : Type
  Tempus                        : Type
  -- Concept-locked divine anchors
  essentiaDei                   : Essentia U
  esseDei                       : Esse U
  naturaDivina                  : Natura U
  suppositumDei                 : Suppositum U
  distinctioDeus                : DistinctioReEtRatione Conceptus
  nomenDeus                     : Nomen
  nomenQuiEst                   : Nomen
  -- Many-to-many Disputatio interface (supports Objection and SedContra targets + directRespondeo)
  hasObjection                  : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                  : ArticulusCluster → SedContraTag → Prop
  hasReply                      : ArticulusCluster → ReplyTag → Prop
  replyResolvesTarget           : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves       : ArticulusCluster → ObjectionTag → Prop
  -- Question 13: De Nominibus Dei (a.1-a.12)
  nominabilisANobis             : QualifiedPred U RespectusI_Q13_Q14
  nomenNominat                  : Nomen → U → Prop
  nominatExCreaturis            : Nomen → U → Prop
  comprehenditEssentiam         : Nomen → U → Prop
  resSignificata                : Nomen → U → Prop
  estPerfectioPura              : Nomen → Prop
  significatSubstantialiter     : Nomen → U → Prop
  estTantumCausale              : Nomen → Prop
  estTantumNegativum            : Nomen → Prop
  repraesentatAdaequate         : Nomen → U → Prop
  modusSignificandi             : Nomen → ModusNominisDei → Prop
  includitImperfectionem        : Nomen → Prop
  praedicaturProprie            : QualifiedPred (Nomen × U) RespectusI_Q13_Q14
  diciturProprie                : Nomen → U → Prop
  diciturMetaphorice            : Nomen → U → Prop
  conceptusNominis              : Nomen → Conceptus
  ratioNominis                  : Nomen → Ratio
  synonyma                      : Nomen → Nomen → Prop
  estCreatura                   : U → Prop
  analogiaNominis               : Nomen → AnalogiaEntis
  ordoAdUnum                    : Nomen → U → U → Prop
  praedicaturPerPriusDe         : RespectusI_Q13_Q14 → Nomen → U → Prop
  implicatRelationemCreatura    : Nomen → U → Prop
  diciturExTempore              : Nomen → Tempus → Prop
  relatioRealisIn               : U → U → Prop
  relatioRationisIn             : U → U → Prop
  mutaturIn                     : U → Tempus → Prop
  imponiturAbOperatione         : Nomen → Prop
  significatNaturam             : Nomen → Natura U → Prop
  naturaEstIncommunicabilis     : Natura U → Prop
  communicabile                 : QualifiedPred Nomen RespectusI_Q13_Q14
  ratioDeusInclusaIn            : AcceptioNominisDeus → Prop
  analogiaAcceptioDeus          : AcceptioNominisDeus → AnalogiaEntis
  significatIpsumEsse           : Nomen → Prop
  determinatModumEssendi        : Nomen → Prop
  universaleIndeterminatum      : Nomen → Prop
  consignificatPraesens         : Nomen → Prop
  maximePropriumNomenDei        : Nomen → Prop
  propositioAffirmativa         : Enuntiabile → Prop
  estDeDeo                      : Enuntiabile → Prop
  subiectumSupponit             : Enuntiabile → Suppositum U → Prop
  praedicatumEnuntiabilis       : Enuntiabile → Nomen → Prop
  veraDeDeo                     : Enuntiabile → Prop
  compositioInIntellectu        : Enuntiabile → Prop
  compositioInRe                : Enuntiabile → Prop
  -- Question 14: De Scientia Dei (a.1-a.16)
  immaterialis                  : U → Prop
  scientiaStatus                : QualifiedPred U RespectusI_Q13_Q14
  inGraduPerfectissimo          : U → Prop
  intelligit                    : U → U → Prop
  intellectus                   : U → Conceptus
  cognitioMediumDei             : CognitioMedium U Conceptus
  virtusCognoscitivaInfinita    : U → Prop
  virtusCognoscendiAdaequat     : U → U → Prop
  comprehendit                  : U → U → Prop
  intelligereUtEns              : U → U
  estActusImmanens              : U → Prop
  intelligereEstSubstantia      : U → Prop
  potentiaActiva                : U → U → Prop
  ratioPropriaIn                : U → U → Prop
  cognitioPropria               : U → U → Prop
  scientiaDiscursiva            : U → Prop
  perMotumSuccessivum           : U → Prop
  cognoscitSimulInUno           : U → Prop
  voluntasConiuncta             : U → Prop
  causaRerumPerScientiam        : U → U → Prop
  statusTemporalis              : U → StatusTemporalis
  existitInActu                 : U → Prop
  possibileInPotentiaDei        : U → Prop
  scientiaVisionis              : U → U → Prop
  scientiaSimplicisIntell       : U → U → Prop
  scientiaApprobationis         : U → U → Prop
  estMalum                      : U → Prop
  estPrivatioBoni               : U → Prop
  habetPropriamRationemInDeo    : U → Prop
  bonumOppositum                : U → U → Prop
  scitPerOppositum              : U → U → Prop
  estSingulare                  : U → Prop
  scitSingulariter              : U → U → Prop
  estInfinitumMultitudine       : U → Prop
  scitInfinita                  : U → Prop
  futurumContingens             : U → Prop
  praesensInAeternitate         : U → U → Prop
  scitInfallibiliter            : U → U → Prop
  eventus                       : U → Prop
  contingens                    : Prop → Prop
  scitEnuntiabile               : U → Enuntiabile → Prop
  componendoEtDividendo         : U → Prop
  scientiaVariabilis            : QualifiedPred U RespectusI_Q13_Q14
  resScitaMutabilis             : U → Tempus → Prop
  scientiaSpeculativa           : QualifiedPred U RespectusI_Q13_Q14
  scientiaPractica              : QualifiedPred U RespectusI_Q13_Q14
  habetScientiamGenus           : U → U → GenusScientiae → Prop
  estFaciendumABeo              : U → U → Prop
  potestFieriABeo               : U → U → Prop
  numquamFiet                   : U → Prop

/-! ## Explicit Implicit Premises & Disputatio Soundness Predicates -/

/-- All five explicit bridge premises (`IP-0131`..`IP-0142`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.ip.IP_0131_sicut_cognoscimus_ita_nominamus ∧
  M.ip.IP_0132_omne_agens_agit_sibi_simile_et_analogia ∧
  M.ip.IP_0133_relatio_realis_vs_rationis_asymmetrica ∧
  M.ip.IP_0141_immaterialitas_radix_cognitionis ∧
  M.ip.IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis

/-- Structural soundness and exact packet fidelity for all 28 articles' *Disputatio* maps,
    explicitly highlighting the 5 non-bijective articles (`I.q13.a4`, `I.q13.a10`, `I.q14.a4`,
    `I.q14.a15`, `I.q14.a16`). -/
def DisputatioGlobal (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolvesTarget a r t m → (r, t, m) ∈ (disputatioOf a).replyMappings)

def Disp_I_q13_a1 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a1 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q13_a2 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a2 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q13_a3 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q13_a3 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a3 .res3 (.obj .obj3) .refutedPremise

/-- Non-bijective *Disputatio* for `I.q13.a4`: 3 OBJ, 1 SC, 2 RES (`RES_1` jointly refutes `OBJ_1..3`; `RES_2` distinguishes `OBJ_3`). -/
def Disp_I_q13_a4 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (disputatioOf .I_q13_a4).bijective = false ∧
  M.hasObjection .I_q13_a4 .obj1 ∧
  M.hasObjection .I_q13_a4 .obj2 ∧
  M.hasObjection .I_q13_a4 .obj3 ∧
  M.hasSedContra .I_q13_a4 .sc1 ∧
  M.hasReply .I_q13_a4 .res1 ∧
  M.hasReply .I_q13_a4 .res2 ∧
  ¬ M.hasReply .I_q13_a4 .res3 ∧
  M.replyResolvesTarget .I_q13_a4 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a4 .res1 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a4 .res1 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a4 .res2 (.obj .obj3) .distinguishedSecundumQuid

def Disp_I_q13_a5 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.hasSedContra .I_q13_a5 .sc1 ∧
  M.hasSedContra .I_q13_a5 .sc2 ∧
  M.replyResolvesTarget .I_q13_a5 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a5 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a5 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q13_a6 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a6 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a6 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a6 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q13_a7 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a7 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a7 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a7 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a7 .res4 (.obj .obj4) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a7 .res5 (.obj .obj5) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a7 .res6 (.obj .obj6) .refutedPremise

def Disp_I_q13_a8 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a8 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a8 .res2 (.obj .obj2) .refutedPremise

def Disp_I_q13_a9 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a9 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a9 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a9 .res3 (.obj .obj3) .distinguishedSecundumQuid

/-- Non-bijective *Disputatio* for `I.q13.a10`: `RES_1 -> OBJ_1`, `RES_2 -> SC_1`, `RES_3 -> SC_2`, and `OBJ_2, OBJ_3` answered directly in *Respondeo*. -/
def Disp_I_q13_a10 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (disputatioOf .I_q13_a10).bijective = false ∧
  M.hasObjection .I_q13_a10 .obj1 ∧
  M.hasObjection .I_q13_a10 .obj2 ∧
  M.hasObjection .I_q13_a10 .obj3 ∧
  M.hasSedContra .I_q13_a10 .sc1 ∧
  M.hasSedContra .I_q13_a10 .sc2 ∧
  M.replyResolvesTarget .I_q13_a10 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q13_a10 .res2 (.sc .sc1) .qualifiedSedContra ∧
  M.replyResolvesTarget .I_q13_a10 .res3 (.sc .sc2) .qualifiedSedContra ∧
  (M.directRespondeoResolves .I_q13_a10 .obj2 ∧ M.directRespondeoResolves .I_q13_a10 .obj3) ∧
  (∀ r m, ¬ M.replyResolvesTarget .I_q13_a10 r (.obj .obj2) m)

def Disp_I_q13_a11 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a11 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a11 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q13_a11 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q13_a12 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q13_a12 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a12 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q13_a12 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q14_a1 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_I_q14_a2 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_I_q14_a3 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a3 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a3 .res2 (.obj .obj2) .refutedPremise

/-- Non-bijective *Disputatio* for `I.q14.a4`: 3 OBJ, 1 SC, 2 RES (`OBJ_3` answered directly in *Respondeo*). -/
def Disp_I_q14_a4 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (disputatioOf .I_q14_a4).bijective = false ∧
  M.hasObjection .I_q14_a4 .obj1 ∧
  M.hasObjection .I_q14_a4 .obj2 ∧
  M.hasObjection .I_q14_a4 .obj3 ∧
  M.hasSedContra .I_q14_a4 .sc1 ∧
  M.hasReply .I_q14_a4 .res1 ∧
  M.hasReply .I_q14_a4 .res2 ∧
  ¬ M.hasReply .I_q14_a4 .res3 ∧
  M.replyResolvesTarget .I_q14_a4 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a4 .res2 (.obj .obj2) .refutedPremise ∧
  M.directRespondeoResolves .I_q14_a4 .obj3 ∧
  (∀ r m, ¬ M.replyResolvesTarget .I_q14_a4 r (.obj .obj3) m)

def Disp_I_q14_a5 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a5 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a5 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a5 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_I_q14_a6 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a6 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a6 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q14_a7 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a7 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a7 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a7 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q14_a8 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a8 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a8 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a8 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q14_a9 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a9 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a9 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a9 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q14_a10 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a10 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a10 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a10 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a10 .res4 (.obj .obj4) .distinguishedSecundumQuid

def Disp_I_q14_a11 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a11 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a11 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a11 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q14_a12 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a12 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a12 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a12 .res3 (.obj .obj3) .refutedPremise

def Disp_I_q14_a13 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a13 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a13 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a13 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_I_q14_a14 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.replyResolvesTarget .I_q14_a14 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a14 .res2 (.obj .obj2) .refutedPremise

/-- Non-bijective *Disputatio* for `I.q14.a15`: `RES_3` concedes `OBJ_3` *secundum quid*. -/
def Disp_I_q14_a15 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (disputatioOf .I_q14_a15).bijective = false ∧
  M.hasObjection .I_q14_a15 .obj1 ∧
  M.hasObjection .I_q14_a15 .obj2 ∧
  M.hasObjection .I_q14_a15 .obj3 ∧
  M.hasSedContra .I_q14_a15 .sc1 ∧
  M.replyResolvesTarget .I_q14_a15 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a15 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a15 .res3 (.obj .obj3) .concededSecundumQuid

/-- Non-bijective *Disputatio* for `I.q14.a16`: 2 OBJ, 1 SC, 3 RES (`RES_3` qualifies `SC_1`). -/
def Disp_I_q14_a16 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (disputatioOf .I_q14_a16).bijective = false ∧
  M.hasObjection .I_q14_a16 .obj1 ∧
  M.hasObjection .I_q14_a16 .obj2 ∧
  M.hasSedContra .I_q14_a16 .sc1 ∧
  M.hasReply .I_q14_a16 .res1 ∧
  M.hasReply .I_q14_a16 .res2 ∧
  M.hasReply .I_q14_a16 .res3 ∧
  M.replyResolvesTarget .I_q14_a16 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q14_a16 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q14_a16 .res3 (.sc .sc1) .qualifiedSedContra

def DisputatioWellFormed (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  DisputatioGlobal M ∧
  Disp_I_q13_a1 M ∧ Disp_I_q13_a2 M ∧ Disp_I_q13_a3 M ∧ Disp_I_q13_a4 M ∧
  Disp_I_q13_a5 M ∧ Disp_I_q13_a6 M ∧ Disp_I_q13_a7 M ∧ Disp_I_q13_a8 M ∧
  Disp_I_q13_a9 M ∧ Disp_I_q13_a10 M ∧ Disp_I_q13_a11 M ∧ Disp_I_q13_a12 M ∧
  Disp_I_q14_a1 M ∧ Disp_I_q14_a2 M ∧ Disp_I_q14_a3 M ∧ Disp_I_q14_a4 M ∧
  Disp_I_q14_a5 M ∧ Disp_I_q14_a6 M ∧ Disp_I_q14_a7 M ∧ Disp_I_q14_a8 M ∧
  Disp_I_q14_a9 M ∧ Disp_I_q14_a10 M ∧ Disp_I_q14_a11 M ∧ Disp_I_q14_a12 M ∧
  Disp_I_q14_a13 M ∧ Disp_I_q14_a14 M ∧ Disp_I_q14_a15 M ∧ Disp_I_q14_a16 M

/-! ## Per-Article Doctrinal Core Clauses (Reconciling BlindA & BlindB) -/

def Core_I_q13_a1 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ¬ M.nominabilisANobis.simpliciter M.deus ∧
  M.nominabilisANobis.secundumQuid .quoadNos M.deus ∧
  (∃ n : M.Nomen, M.nomenNominat n M.deus ∧ M.nominatExCreaturis n M.deus) ∧
  (∀ n : M.Nomen, M.nomenNominat n M.deus → ¬ M.comprehenditEssentiam n M.deus)

def Core_I_q13_a2 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (∃ n : M.Nomen,
    M.estPerfectioPura n ∧
    M.modusSignificandi n .substantivus ∧
    M.significatSubstantialiter n M.deus ∧
    M.resSignificata n M.deus ∧
    ¬ M.estTantumCausale n ∧
    ¬ M.estTantumNegativum n ∧
    ¬ M.repraesentatAdaequate n M.deus) ∧
  (∀ n : M.Nomen,
    (M.modusSignificandi n .negativus ∨ M.modusSignificandi n .relativus) →
    ¬ M.significatSubstantialiter n M.deus)

def Core_I_q13_a3 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (∃ n : M.Nomen,
    M.estPerfectioPura n ∧
    ¬ M.includitImperfectionem n ∧
    M.diciturProprie n M.deus ∧
    M.modusSignificandi n .proprius ∧
    M.praedicaturProprie.secundumQuid .resSignificata (n, M.deus) ∧
    ¬ M.praedicaturProprie.secundumQuid .modusSignificandi (n, M.deus) ∧
    ¬ M.diciturMetaphorice n M.deus) ∧
  (∀ n : M.Nomen,
    M.includitImperfectionem n →
    M.diciturMetaphorice n M.deus ∧ ¬ M.diciturProprie n M.deus)

def Core_I_q13_a4 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∃ n₁ n₂ : M.Nomen,
    M.significatSubstantialiter n₁ M.deus ∧
    M.significatSubstantialiter n₂ M.deus ∧
    M.distinctioDeus.idemRe (M.conceptusNominis n₁) (M.conceptusNominis n₂) ∧
    M.distinctioDeus.differensRatione (M.conceptusNominis n₁) (M.conceptusNominis n₂) ∧
    M.ratioNominis n₁ ≠ M.ratioNominis n₂ ∧
    ¬ M.synonyma n₁ n₂

def Core_I_q13_a5 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (∀ (n : M.Nomen) (c : M.U),
    M.estPerfectioPura n →
    M.estCreatura c →
    (M.analogiaNominis n = .analogiaAttributionis ∨
     M.analogiaNominis n = .analogiaProportionalitatis)) ∧
  (∃ (n : M.Nomen) (c : M.U),
    M.estPerfectioPura n ∧
    M.estCreatura c ∧
    M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus ∧
    M.analogiaNominis n = .analogiaAttributionis ∧
    M.ordoAdUnum n c M.deus)

def Core_I_q13_a6 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (∀ (n : M.Nomen) (c : M.U),
    M.estPerfectioPura n →
    M.estCreatura c →
    ¬ M.diciturMetaphorice n M.deus →
    M.praedicaturPerPriusDe .resSignificata n M.deus ∧
    M.praedicaturPerPriusDe .impositioNominis n c) ∧
  (∃ (m : M.Nomen) (c : M.U),
    M.estCreatura c ∧
    M.diciturMetaphorice m M.deus ∧
    M.praedicaturPerPriusDe .resSignificata m c)

def Core_I_q13_a7 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∃ (n : M.Nomen) (c : M.U) (t : M.Tempus),
    M.estCreatura c ∧
    M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus ∧
    M.implicatRelationemCreatura n c ∧
    M.diciturExTempore n t ∧
    M.relatioRealisIn c M.deus ∧
    M.relatioRationisIn M.deus c ∧
    ¬ M.relatioRealisIn M.deus c ∧
    ¬ M.mutaturIn M.deus t

def Core_I_q13_a8 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.imponiturAbOperatione M.nomenDeus ∧
  M.significatNaturam M.nomenDeus M.naturaDivina ∧
  M.significatSubstantialiter M.nomenDeus M.deus

def Core_I_q13_a9 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.naturaEstIncommunicabilis M.naturaDivina ∧
  ¬ M.communicabile.simpliciter M.nomenDeus ∧
  M.communicabile.secundumQuid .similitudo M.nomenDeus ∧
  M.communicabile.secundumQuid .opinio M.nomenDeus

def Core_I_q13_a10 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.ratioDeusInclusaIn .perNaturam ∧
  M.ratioDeusInclusaIn .perParticipationem ∧
  M.ratioDeusInclusaIn .secundumOpinionem ∧
  (∀ a : AcceptioNominisDeus,
    M.analogiaAcceptioDeus a = .analogiaAttributionis ∨
    M.analogiaAcceptioDeus a = .analogiaProportionalitatis) ∧
  M.analogiaAcceptioDeus .perParticipationem = .analogiaAttributionis ∧
  M.analogiaAcceptioDeus .secundumOpinionem = .analogiaAttributionis

def Core_I_q13_a11 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.esseDei.actus = M.essentiaDei.forma ∧
  M.significatIpsumEsse M.nomenQuiEst ∧
  M.universaleIndeterminatum M.nomenQuiEst ∧
  ¬ M.determinatModumEssendi M.nomenQuiEst ∧
  M.consignificatPraesens M.nomenQuiEst ∧
  M.maximePropriumNomenDei M.nomenQuiEst

def Core_I_q13_a12 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∃ (e : M.Enuntiabile) (p : M.Nomen),
    M.propositioAffirmativa e ∧
    M.estDeDeo e ∧
    M.subiectumSupponit e M.suppositumDei ∧
    M.suppositumDei.subiectum = M.deus ∧
    M.praedicatumEnuntiabilis e p ∧
    M.significatSubstantialiter p M.deus ∧
    M.veraDeDeo e ∧
    M.compositioInIntellectu e ∧
    ¬ M.compositioInRe e

def Core_I_q14_a1 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.immaterialis M.deus ∧
  M.scientiaStatus.simpliciter M.deus ∧
  M.inGraduPerfectissimo M.deus

def Core_I_q14_a2 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.intelligit M.deus M.deus ∧
  M.cognitioMediumDei.quodIntelligitur = M.deus ∧
  M.distinctioDeus.idemRe (M.intellectus M.deus) M.cognitioMediumDei.quoIntelligitur

def Core_I_q14_a3 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.virtusCognoscitivaInfinita M.deus ∧
  M.virtusCognoscendiAdaequat M.deus M.deus ∧
  M.comprehendit M.deus M.deus

def Core_I_q14_a4 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.estActusImmanens (M.intelligereUtEns M.deus) ∧
  M.intelligereEstSubstantia M.deus ∧
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.cognitioMediumDei.quodIntelligitur = M.deus

def Core_I_q14_a5 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ x : M.U,
    M.estCreatura x →
    M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    M.potentiaActiva M.deus x ∧ M.intelligit M.deus x

def Core_I_q14_a6 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ x : M.U,
    M.estCreatura x →
    M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    M.ratioPropriaIn x M.deus ∧ M.cognitioPropria M.deus x

def Core_I_q14_a7 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ¬ M.scientiaDiscursiva M.deus ∧
  ¬ M.perMotumSuccessivum M.deus ∧
  M.cognoscitSimulInUno M.deus

def Core_I_q14_a8 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.voluntasConiuncta M.deus ∧
  (∀ x : M.U,
    M.estCreatura x →
    M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    M.causaRerumPerScientiam M.deus x)

def Core_I_q14_a9 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (∀ x : M.U,
    ¬ M.existitInActu x →
    M.possibileInPotentiaDei x →
    (M.scientiaVisionis M.deus x ∨ M.scientiaSimplicisIntell M.deus x) ∧
    M.intelligit M.deus x) ∧
  (∀ x : M.U,
    (M.statusTemporalis x = .praeteritum ∨
     M.statusTemporalis x = .praesens ∨
     M.statusTemporalis x = .futurum →
      M.scientiaVisionis M.deus x) ∧
    (M.statusTemporalis x = .merePossibile →
      M.scientiaSimplicisIntell M.deus x ∧ ¬ M.scientiaVisionis M.deus x))

def Core_I_q14_a10 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ m : M.U,
    M.estMalum m →
    M.estPrivatioBoni m ∧
    ¬ M.habetPropriamRationemInDeo m ∧
    (∃ b : M.U,
      M.bonumOppositum b m ∧
      M.intelligit M.deus b ∧
      M.scitPerOppositum M.deus m ∧
      ¬ M.scientiaApprobationis M.deus m)

def Core_I_q14_a11 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ s : M.U,
    M.estSingulare s →
    M.causaRerumPerScientiam M.deus s ∧
    M.scitSingulariter M.deus s ∧
    M.cognitioPropria M.deus s

def Core_I_q14_a12 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.scitInfinita M.deus ∧
  ¬ M.perMotumSuccessivum M.deus ∧
  (∀ x : M.U, M.estInfinitumMultitudine x → M.scientiaSimplicisIntell M.deus x)

def Core_I_q14_a13 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ x : M.U,
    M.futurumContingens x →
    M.praesensInAeternitate x M.deus ∧
    M.scitInfallibiliter M.deus x ∧
    M.intelligit M.deus x ∧
    M.ordoModalis.necessariumExSuppositione (M.eventus x) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.eventus x) ∧
    M.contingens (M.eventus x)

def Core_I_q14_a14 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  (∀ e : M.Enuntiabile, M.scitEnuntiabile M.deus e) ∧
  ¬ M.componendoEtDividendo M.deus

def Core_I_q14_a15 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ¬ M.scientiaVariabilis.simpliciter M.deus ∧
  ¬ M.scientiaVariabilis.secundumQuid .secundumActumSciendi M.deus ∧
  M.scientiaVariabilis.secundumQuid .resScita M.deus ∧
  (∃ (x : M.U) (t : M.Tempus), M.resScitaMutabilis x t)

def Core_I_q14_a16 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.scientiaSpeculativa.simpliciter M.deus ∧
  ¬ M.scientiaPractica.simpliciter M.deus ∧
  M.scientiaPractica.secundumQuid .ordoAdOpus M.deus ∧
  (M.habetScientiamGenus M.deus M.deus .speculativa ∧
   ¬ M.habetScientiamGenus M.deus M.deus .practicaActualis ∧
   ¬ M.habetScientiamGenus M.deus M.deus .practicaVirtualis) ∧
  (∀ x : M.U, M.estFaciendumABeo M.deus x →
    M.habetScientiamGenus M.deus x .speculativa ∧
    M.habetScientiamGenus M.deus x .practicaActualis) ∧
  (∀ x : M.U, M.potestFieriABeo M.deus x → M.numquamFiet x →
    M.habetScientiamGenus M.deus x .speculativa ∧
    M.habetScientiamGenus M.deus x .practicaVirtualis ∧
    ¬ M.habetScientiamGenus M.deus x .practicaActualis)

/-- Core Thomistic theses of Question 13: *De Nominibus Dei* (`I.q13.a1`–`I.q13.a12`). -/
def CoreQ13_DeNominibusDei (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  Core_I_q13_a1 M ∧ Core_I_q13_a2 M ∧ Core_I_q13_a3 M ∧ Core_I_q13_a4 M ∧
  Core_I_q13_a5 M ∧ Core_I_q13_a6 M ∧ Core_I_q13_a7 M ∧ Core_I_q13_a8 M ∧
  Core_I_q13_a9 M ∧ Core_I_q13_a10 M ∧ Core_I_q13_a11 M ∧ Core_I_q13_a12 M

/-- Core Thomistic theses of Question 14: *De Scientia Dei* (`I.q14.a1`–`I.q14.a16`). -/
def CoreQ14_DeScientiaDei (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  Core_I_q14_a1 M ∧ Core_I_q14_a2 M ∧ Core_I_q14_a3 M ∧ Core_I_q14_a4 M ∧
  Core_I_q14_a5 M ∧ Core_I_q14_a6 M ∧ Core_I_q14_a7 M ∧ Core_I_q14_a8 M ∧
  Core_I_q14_a9 M ∧ Core_I_q14_a10 M ∧ Core_I_q14_a11 M ∧ Core_I_q14_a12 M ∧
  Core_I_q14_a13 M ∧ Core_I_q14_a14 M ∧ Core_I_q14_a15 M ∧ Core_I_q14_a16 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q13_Q14_DeDeoUno`.
Conjoins the active `ImplicitPremises` (`IP-0131`..`IP-0142`), full packet-faithful many-to-many
*Disputatio* structure (explicitly marking all five non-bijective articles), and all 28 doctrinal
core clauses of ST I, qq. 13–14.
-/
def RespondeoBody (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ13_DeNominibusDei M ∧
  CoreQ14_DeScientiaDei M

/-! ## Per-Article Proved Theorems (28 Articles) -/

/-! ### Question 13: De Nominibus Dei (`I.q13.a1`–`I.q13.a12`) -/

/--
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Nomen", "Essentia", "QuoadNos", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "God is not nameable by us according to His essence simpliciter, yet is truly nameable secundum quid from created effects, without any human name comprehending His essence."
-/
theorem thm_I_q13_a1 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.nominabilisANobis.simpliciter M.deus ∧
    M.nominabilisANobis.secundumQuid .quoadNos M.deus ∧
    (∃ n : M.Nomen, M.nomenNominat n M.deus ∧ M.nominatExCreaturis n M.deus) ∧
    (∀ n : M.Nomen, M.nomenNominat n M.deus → ¬ M.comprehenditEssentiam n M.deus) ∧
    Disp_I_q13_a1 M := by
  obtain ⟨_, hDisp, hQ13, _⟩ := hB
  rcases hQ13.1 with ⟨hNS, hSQ, hEx, hNoComp⟩
  have hDist := distinguo_simpliciter_secundumQuid M.nominabilisANobis M.deus .quoadNos hNS hSQ
  exact ⟨hDist.1, hDist.2, hEx, hNoComp, hDisp.2.1⟩

/--
@provenance st_id="I.q13.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Nomen", "ModusSignificandi", "ResSignificata", "Simpliciter"]
@english_summary "Absolute pure perfection names signify God substantially (neither merely causally nor merely negatively, yet inadequately), whereas negative and relative names do not signify the divine substance directly."
-/
theorem thm_I_q13_a2 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q13_a2 M ∧ Disp_I_q13_a2 M := by
  obtain ⟨_, hDisp, hQ13, _⟩ := hB
  exact ⟨hQ13.2.1, hDisp.2.2.1⟩

/--
@provenance st_id="I.q13.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ResSignificata", "ModusSignificandi", "SecundumQuid", "Ratio"]
@english_summary "Names of pure perfection are predicated of God properly as to res significata (though not as to creaturely modus significandi); names including imperfection are predicated metaphorically and not properly."
-/
theorem thm_I_q13_a3 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q13_a3 M ∧ Disp_I_q13_a3 M := by
  obtain ⟨_, hDisp, hQ13, _⟩ := hB
  exact ⟨hQ13.2.2.1, hDisp.2.2.2.1⟩

/--
@provenance st_id="I.q13.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Essentia", "Substantia", "Simpliciter", "SecundumQuid"]
@english_summary "Multiple divine names are not synonymous: mediated by IP-0131, they signify the same simple reality (idem re) under distinct intellectual conceptions (differens ratione). Non-bijective Disputatio: RES_1 refutes OBJ_1..3; RES_2 distinguishes OBJ_3."
-/
theorem thm_I_q13_a4 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    (∃ n₁ n₂ : M.Nomen,
      M.significatSubstantialiter n₁ M.deus ∧
      M.significatSubstantialiter n₂ M.deus ∧
      M.distinctioDeus.idemRe (M.conceptusNominis n₁) (M.conceptusNominis n₂) ∧
      M.distinctioDeus.differensRatione (M.conceptusNominis n₁) (M.conceptusNominis n₂) ∧
      M.ratioNominis n₁ ≠ M.ratioNominis n₂ ∧
      ¬ M.synonyma n₁ n₂) ∧
    (disputatioOf .I_q13_a4).bijective = false ∧
    Disp_I_q13_a4 M := by
  obtain ⟨hIP, hDisp, hQ13, _⟩ := hB
  obtain ⟨n₁, n₂, hS1, hS2, hIdem, hDiff, hRatNe, hNotSyn⟩ := hQ13.2.2.2.1
  have hDist := M.ip.bridge_IP_0131_distinctio_rationis hIP.1 M.distinctioDeus
    (M.conceptusNominis n₁) (M.conceptusNominis n₂) hIdem hDiff
  exact ⟨⟨n₁, n₂, hS1, hS2, hDist.1, hDist.2, hRatNe, hNotSyn⟩, hDisp.2.2.2.2.1.1, hDisp.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Ratio", "Esse", "Essentia", "ActusPurus"]
@english_summary "Names predicated of God and creatures apply neither univocally nor purely equivocally (via IP-0132), but analogically according to order or proportion to God as pure act."
-/
theorem thm_I_q13_a5 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ (n : M.Nomen) (c : M.U),
      M.estPerfectioPura n →
      M.estCreatura c →
      M.analogiaNominis n ≠ AnalogiaEntis.univocum ∧
      M.analogiaNominis n ≠ AnalogiaEntis.aequivocum) ∧
    Core_I_q13_a5 M ∧
    Disp_I_q13_a5 M := by
  obtain ⟨hIP, hDisp, hQ13, _⟩ := hB
  have hUnivEquiv : ∀ (n : M.Nomen) (c : M.U),
      M.estPerfectioPura n → M.estCreatura c →
      M.analogiaNominis n ≠ AnalogiaEntis.univocum ∧
      M.analogiaNominis n ≠ AnalogiaEntis.aequivocum := fun n c hPerf hCr =>
    M.ip.bridge_IP_0132_analogia hIP.2.1 (M.analogiaNominis n) (hQ13.2.2.2.2.1.1 n c hPerf hCr)
  exact ⟨hUnivEquiv, hQ13.2.2.2.2.1, hDisp.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "QuoadNos", "QuoadSe", "Conveniens"]
@english_summary "Pure perfection names are predicated primarily of God as to res significata and primarily of creatures as to imposition of the name; metaphorical names are predicated primarily of creatures even as to res significata."
-/
theorem thm_I_q13_a6 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q13_a6 M ∧ Disp_I_q13_a6 M := by
  obtain ⟨_, hDisp, hQ13, _⟩ := hB
  exact ⟨hQ13.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["RelatioRealis", "ActusPurus", "Motus", "SecundumQuid"]
@english_summary "Temporal relational names are predicated of God ex tempore without any mutation in God: mediated by IP-0133, the relation is real in the creature and a relation of reason only in God."
-/
theorem thm_I_q13_a7 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ip.IP_0133_relatio_realis_vs_rationis_asymmetrica ∧
    Core_I_q13_a7 M ∧
    Disp_I_q13_a7 M := by
  obtain ⟨hIP, hDisp, hQ13, _⟩ := hB
  exact ⟨hIP.2.2.1, hQ13.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Substantia", "Ratio"]
@english_summary "The name 'Deus' is imposed from God's universal operation, yet is imposed to signify the divine nature itself and is predicated substantially."
-/
theorem thm_I_q13_a8 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q13_a8 M ∧ Disp_I_q13_a8 M := by
  obtain ⟨_, hDisp, hQ13, _⟩ := hB
  exact ⟨hQ13.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Simpliciter", "SecundumQuid"]
@english_summary "The name 'Deus' is incommunicable simpliciter because the divine nature is singular and subsistent, yet communicable secundum quid by likeness (participation) and according to opinion."
-/
theorem thm_I_q13_a9 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    M.naturaEstIncommunicabilis M.naturaDivina ∧
    ¬ M.communicabile.simpliciter M.nomenDeus ∧
    M.communicabile.secundumQuid .similitudo M.nomenDeus ∧
    M.communicabile.secundumQuid .opinio M.nomenDeus ∧
    Disp_I_q13_a9 M := by
  obtain ⟨_, hDisp, hQ13, _⟩ := hB
  rcases hQ13.2.2.2.2.2.2.2.2.1 with ⟨hIncomm, hNS, hSim, hOp⟩
  have hD := distinguo_simpliciter_secundumQuid M.communicabile M.nomenDeus .similitudo hNS hSim
  exact ⟨hIncomm, hD.1, hD.2, hOp, hDisp.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Natura", "Ratio", "SecundumQuid"]
@english_summary "Applied by nature, by participation, and according to opinion, 'Deus' is predicated analogically (neither univocally nor purely equivocally via IP-0132). Non-bijective Disputatio: RES_1 distinguishes OBJ_1, RES_2 qualifies SC_1, RES_3 qualifies SC_2, and OBJ_2, OBJ_3 are answered directly in respondeo."
-/
theorem thm_I_q13_a10 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ a : AcceptioNominisDeus,
      M.analogiaAcceptioDeus a ≠ AnalogiaEntis.univocum ∧
      M.analogiaAcceptioDeus a ≠ AnalogiaEntis.aequivocum) ∧
    Core_I_q13_a10 M ∧
    (disputatioOf .I_q13_a10).bijective = false ∧
    Disp_I_q13_a10 M := by
  obtain ⟨hIP, hDisp, hQ13, _⟩ := hB
  have hAna : ∀ a : AcceptioNominisDeus,
      M.analogiaAcceptioDeus a ≠ AnalogiaEntis.univocum ∧
      M.analogiaAcceptioDeus a ≠ AnalogiaEntis.aequivocum := fun a =>
    M.ip.bridge_IP_0132_analogia hIP.2.1 (M.analogiaAcceptioDeus a)
      (hQ13.2.2.2.2.2.2.2.2.2.1.2.2.2.1 a)
  exact ⟨hAna, hQ13.2.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.1.1,
    hDisp.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "ActusPurus", "Ens"]
@english_summary "'HE WHO IS' (Qui est) is the most proper name of God because it signifies ipsum esse (identical with God's essence via IP-0141), is indeterminate and universal, and consignifies the present tense."
-/
theorem thm_I_q13_a11 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ontologia.esseIdemCumEssentia M.deus ∧
    Core_I_q13_a11 M ∧
    Disp_I_q13_a11 M := by
  obtain ⟨hIP, hDisp, hQ13, hQ14⟩ := hB
  have hAP := M.ip.bridge_IP_0141_actusPurus_cognitio hIP.2.2.2.1 M.ontologia M.deus
    M.cognitioMediumDei hQ13.2.2.2.2.2.2.2.2.2.2.1.1 hQ14.2.1.2.1
  exact ⟨hAP.1, hQ13.2.2.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q13.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Substantia", "Simpliciter", "Ratio"]
@english_summary "True affirmative propositions can be formed about God: composition belongs to the intellect's mode of apprehending while the signified divine reality remains wholly simple."
-/
theorem thm_I_q13_a12 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q13_a12 M ∧ Disp_I_q13_a12 M := by
  obtain ⟨_, hDisp, hQ13, _⟩ := hB
  exact ⟨hQ13.2.2.2.2.2.2.2.2.2.2.2, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Question 14: De Scientia Dei (`I.q14.a1`–`I.q14.a16`) -/

/--
@provenance st_id="I.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "MateriaPrima", "Simpliciter", "SecundumSe"]
@english_summary "Knowledge exists in God most perfectly because immateriality is the root of cognition (via IP-0141) and God as pure act is wholly free from prime matter and passive potency."
-/
theorem thm_I_q14_a1 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    ¬ M.ontologia.materiaPrima M.deus ∧
    Core_I_q14_a1 M ∧
    Disp_I_q14_a1 M := by
  obtain ⟨hIP, hDisp, _, hQ14⟩ := hB
  have hAP := M.ip.bridge_IP_0141_actusPurus_cognitio hIP.2.2.2.1 M.ontologia M.deus
    M.cognitioMediumDei hQ14.1.1 hQ14.2.1.2.1
  exact ⟨hAP.1, hAP.2.1, hAP.2.2.1, hQ14.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuodIntelligitur", "Essentia", "PerSe", "ActusPurus"]
@english_summary "God understands Himself through Himself: mediated by IP-0141, His object understood (quod intelligitur) is Himself and His intellect is really identical with His intelligible medium (quo intelligitur)."
-/
theorem thm_I_q14_a2 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a2 M ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    Disp_I_q14_a2 M := by
  obtain ⟨hIP, hDisp, _, hQ14⟩ := hB
  have hAP := M.ip.bridge_IP_0141_actusPurus_cognitio hIP.2.2.2.1 M.ontologia M.deus
    M.cognitioMediumDei hQ14.1.1 hQ14.2.1.2.1
  exact ⟨hQ14.2.1, hAP.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Essentia", "Simpliciter"]
@english_summary "God comprehends Himself perfectly because His infinite cognitive power is wholly commensurate with the infinite knowability of His essence."
-/
theorem thm_I_q14_a3 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a3 M ∧ Disp_I_q14_a3 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Esse", "Essentia", "ActusPurus", "PerSe"]
@english_summary "God's act of understanding is His very substance, essence, and esse (via IP-0141). Non-bijective Disputatio: RES_1 refutes OBJ_1, RES_2 refutes OBJ_2, and OBJ_3 is answered directly in respondeo."
-/
theorem thm_I_q14_a4 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    Core_I_q14_a4 M ∧
    (disputatioOf .I_q14_a4).bijective = false ∧
    Disp_I_q14_a4 M := by
  obtain ⟨hIP, hDisp, _, hQ14⟩ := hB
  have hAP := M.ip.bridge_IP_0141_actusPurus_cognitio hIP.2.2.2.1 M.ontologia M.deus
    M.cognitioMediumDei hQ14.2.2.2.1.2.2.1 hQ14.2.2.2.1.2.2.2
  exact ⟨hAP.1, hAP.2.1, hQ14.2.2.2.1,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1.1,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaActiva", "PerSe", "Virtus"]
@english_summary "God knows things other than Himself because knowing His essence perfectly entails knowing His active power and every creaturely effect to which it extends."
-/
theorem thm_I_q14_a5 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a5 M ∧ Disp_I_q14_a5 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Essentia", "SecundumSe"]
@english_summary "God knows things other than Himself by proper and distinct knowledge, since each creature's perfection pre-exists according to its proper ratio in the divine essence."
-/
theorem thm_I_q14_a6 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a6 M ∧ Disp_I_q14_a6 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "ActusPurus", "Simpliciter"]
@english_summary "God's knowledge is not discursive: He sees all things simultaneously in one simple act through His own essence, without successive movement of reason."
-/
theorem thm_I_q14_a7 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a7 M ∧ Disp_I_q14_a7 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaActiva", "PerSe", "Ens"]
@english_summary "God's knowledge is the cause of things insofar as His will is conjoined to it (scientia approbationis)."
-/
theorem thm_I_q14_a8 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a8 M ∧ Disp_I_q14_a8 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PotentiaActiva"]
@english_summary "God knows things not currently in act: past, present, and future actuals by scientia visionis, and purely possible things by scientia simplicis intelligentiae."
-/
theorem thm_I_q14_a9 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a9 M ∧ Disp_I_q14_a9 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Ens", "PerSe"]
@english_summary "God knows evil things not through a proper positive ratio of evil (since evil is a privation), but through the opposite good, without causing evil by scientia approbationis."
-/
theorem thm_I_q14_a10 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a10 M ∧ Disp_I_q14_a10 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaPrima", "Essentia", "PerSe"]
@english_summary "God knows singular material things directly and properly because His causal knowledge extends to both form and individuating matter."
-/
theorem thm_I_q14_a11 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a11 M ∧ Disp_I_q14_a11 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Motus", "Essentia"]
@english_summary "God knows infinite things (including infinitely many possible creatures) simultaneously in His infinite essence, without successive traversal."
-/
theorem thm_I_q14_a12 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a12 M ∧ Disp_I_q14_a12 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Contingens", "Simpliciter", "SecundumQuid", "SecundumSe"]
@english_summary "God knows future contingent things infallibly as present in His eternity: mediated by IP-0142, divine foreknowledge implies only suppositional necessity, leaving possibility and contingency intact without collapsing into absolute necessity."
-/
theorem thm_I_q14_a13 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x : M.U,
      M.futurumContingens x →
      M.praesensInAeternitate x M.deus ∧
      M.scitInfallibiliter M.deus x ∧
      M.intelligit M.deus x ∧
      M.ordoModalis.possibile (M.eventus x) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.eventus x) ∧
      M.contingens (M.eventus x)) ∧
    Disp_I_q14_a13 M := by
  obtain ⟨hIP, hDisp, _, hQ14⟩ := hB
  have hMod : ∀ x : M.U,
      M.futurumContingens x →
      M.praesensInAeternitate x M.deus ∧
      M.scitInfallibiliter M.deus x ∧
      M.intelligit M.deus x ∧
      M.ordoModalis.possibile (M.eventus x) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.eventus x) ∧
      M.contingens (M.eventus x) := fun x hx => by
    rcases hQ14.2.2.2.2.2.2.2.2.2.2.2.2.1 x hx with ⟨hPr, hInf, hInt, hSupp, hNonAbs, hCont⟩
    have hMP := M.ip.bridge_IP_0142_modalis hIP.2.2.2.2 M.ordoModalis (M.eventus x) hSupp hNonAbs
    exact ⟨hPr, hInf, hInt, hMP.1, hMP.2, hCont⟩
  exact ⟨hMod, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumSe", "Ratio"]
@english_summary "God knows all enunciable propositions, yet not by composing and dividing in His own intellect, but through His single simple act of understanding."
-/
theorem thm_I_q14_a14 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a14 M ∧ Disp_I_q14_a14 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Substantia", "RelatioRealis"]
@english_summary "God's knowledge is invariable simpliciter (and with respect to the act of knowing), while variability is conceded secundum quid only with respect to mutable things known (mediated by IP-0133). Non-bijective Disputatio: RES_3 concedes OBJ_3 secundum quid."
-/
theorem thm_I_q14_a15 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.scientiaVariabilis.simpliciter M.deus ∧
    M.scientiaVariabilis.secundumQuid .resScita M.deus ∧
    ¬ M.scientiaVariabilis.secundumQuid .secundumActumSciendi M.deus ∧
    (∃ (x : M.U) (t : M.Tempus), M.resScitaMutabilis x t) ∧
    (disputatioOf .I_q14_a15).bijective = false ∧
    Disp_I_q14_a15 M := by
  obtain ⟨hIP, hDisp, _, hQ14⟩ := hB
  rcases hQ14.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNS, hNotAct, hSQ, hMut⟩
  have hAsym := M.ip.bridge_IP_0133_relatio_asymmetrica hIP.2.2.1
    M.scientiaVariabilis M.deus .resScita hNS hSQ
  exact ⟨hAsym.1, hAsym.2, hNotAct, hMut,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1.1,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q14.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "SecundumSe", "Virtus"]
@english_summary "God has purely speculative knowledge of Himself, speculative and actually practical knowledge of things He makes, and speculative plus virtually practical knowledge of unmade possibles. Non-bijective Disputatio: RES_1 refutes OBJ_1, RES_2 distinguishes OBJ_2, RES_3 qualifies SC_1."
-/
theorem thm_I_q14_a16 (M : I_Q13_Q14_DeDeoUnoState) (hB : RespondeoBody M) :
    Core_I_q14_a16 M ∧
    (disputatioOf .I_q14_a16).bijective = false ∧
    Disp_I_q14_a16 M := by
  obtain ⟨_, hDisp, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

end FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno
