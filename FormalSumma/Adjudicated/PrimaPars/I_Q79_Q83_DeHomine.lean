import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine

/-!
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Consilium", "Beatitudo", "Simpliciter", "SecundumQuid", "ActusPurus", "Essentia", "Esse", "Imperium", "Voluntarium"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 79-83 (I_Q79_Q83_DeHomine, 27 articles): The Intellectual Powers (q. 79), The Appetitive Powers in General (q. 80), The Power of Sensuality (q. 81), The Will (q. 82), and Free-Will (q. 83). Imports Kernel interfaces and explicit ImplicitPremisesI_Q79_Q83_DeHomine (IP-0791..IP-0795), with explicit non-bijective Disputatio representation for I.q82.a5 and strict PhysicalCosmology invariance for flagged article I.q81.a3."
-/

namespace FormalSumma.Adjudicated.I_Q79_Q83_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 27 articles in cluster `I_Q79_Q83_DeHomine`. -/
inductive ArticulusCluster where
  | I_q79_a1 | I_q79_a2 | I_q79_a3 | I_q79_a4 | I_q79_a5 | I_q79_a6 | I_q79_a7
  | I_q79_a8 | I_q79_a9 | I_q79_a10 | I_q79_a11 | I_q79_a12 | I_q79_a13
  | I_q80_a1 | I_q80_a2
  | I_q81_a1 | I_q81_a2 | I_q81_a3
  | I_q82_a1 | I_q82_a2 | I_q82_a3 | I_q82_a4 | I_q82_a5
  | I_q83_a1 | I_q83_a2 | I_q83_a3 | I_q83_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q79_a1  => ⟨"I.q79.a1"⟩
  | .I_q79_a2  => ⟨"I.q79.a2"⟩
  | .I_q79_a3  => ⟨"I.q79.a3"⟩
  | .I_q79_a4  => ⟨"I.q79.a4"⟩
  | .I_q79_a5  => ⟨"I.q79.a5"⟩
  | .I_q79_a6  => ⟨"I.q79.a6"⟩
  | .I_q79_a7  => ⟨"I.q79.a7"⟩
  | .I_q79_a8  => ⟨"I.q79.a8"⟩
  | .I_q79_a9  => ⟨"I.q79.a9"⟩
  | .I_q79_a10 => ⟨"I.q79.a10"⟩
  | .I_q79_a11 => ⟨"I.q79.a11"⟩
  | .I_q79_a12 => ⟨"I.q79.a12"⟩
  | .I_q79_a13 => ⟨"I.q79.a13"⟩
  | .I_q80_a1  => ⟨"I.q80.a1"⟩
  | .I_q80_a2  => ⟨"I.q80.a2"⟩
  | .I_q81_a1  => ⟨"I.q81.a1"⟩
  | .I_q81_a2  => ⟨"I.q81.a2"⟩
  | .I_q81_a3  => ⟨"I.q81.a3"⟩
  | .I_q82_a1  => ⟨"I.q82.a1"⟩
  | .I_q82_a2  => ⟨"I.q82.a2"⟩
  | .I_q82_a3  => ⟨"I.q82.a3"⟩
  | .I_q82_a4  => ⟨"I.q82.a4"⟩
  | .I_q82_a5  => ⟨"I.q82.a5"⟩
  | .I_q83_a1  => ⟨"I.q83.a1"⟩
  | .I_q83_a2  => ⟨"I.q83.a2"⟩
  | .I_q83_a3  => ⟨"I.q83.a3"⟩
  | .I_q83_a4  => ⟨"I.q83.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (5 in `I.q79.a4` and `I.q83.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- 1-based ordinal index of an `ObjectionTag`. -/
def ObjectionTag.toNat : ObjectionTag → Nat
  | .obj1 => 1
  | .obj2 => 2
  | .obj3 => 3
  | .obj4 => 4
  | .obj5 => 5

/-- Reply tags (`Ad primum` .. `Ad quintum`) up to the maximum reply count in this cluster (5 in `I.q79.a4` and `I.q83.a1`). -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `ReplyTag`. -/
def ReplyTag.toNat : ReplyTag → Nat
  | .res1 => 1
  | .res2 => 2
  | .res3 => 3
  | .res4 => 4
  | .res5 => 5

/-- Sed contra tag (`SC_1` across all 27 articles). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `SedContraTag`. -/
def SedContraTag.toNat : SedContraTag → Nat
  | .sc1 => 1

/-- Target of a reply node in the many-to-many *Disputatio* graph (`OBJ_*` or `SC_*`). -/
inductive DisputatioTarget where
  | obj : ObjectionTag → DisputatioTarget
  | sc  : SedContraTag → DisputatioTarget
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Ontological status of a mental item within the psychology of `ST I, qq. 79-83`. -/
inductive StatusInAnima where
  | essentiaAnimae
  | potentia
  | habitusNaturalis
  | actus
  deriving DecidableEq, Repr

/-- Faculties, habits, and acts examined across `ST I, qq. 79-83`. -/
inductive FaciesPotentiae where
  | intellectusPossibilis
  | intellectusAgens
  | memoriaIntellectiva
  | ratio
  | ratioSuperior
  | ratioInferior
  | intelligentia
  | intellectusSpeculativus
  | intellectusPracticus
  | synderesis
  | conscientia
  | appetitusAnimalis
  | appetitusSensitivus
  | sensualitas
  | concupiscibilis
  | irascibilis
  | voluntas
  | liberumArbitrium
  deriving DecidableEq, Repr

/-- Respects distinguishing corruptive passivity from perfective reception (`I.q79.a2`). -/
inductive RespectusPassivitatis where
  | cumAbiectioneAlterationis
  | receptioPerfectivaSineCorruptione
  deriving DecidableEq, Repr

/-- Respects distinguishing God's separated universal illumination from participated soul-power (`I.q79.a4`). -/
inductive RespectusIntellectusAgentis where
  | causaUniversalisSeparataDeus
  | virtusParticipataInAnima
  deriving DecidableEq, Repr

/-- Respects distinguishing particular pastness in sensitive memory from intellectual retention (`I.q79.a6`). -/
inductive RespectusMemoriae where
  | subRationePraeteritiParticulari
  | conservatioSpecierumIntelligibilium
  deriving DecidableEq, Repr

/-- Respects capturing sensitive appetite obedience and proper resistance (`I.q81.a3`). -/
inductive RespectusObedientiae where
  | resistentiaPropria
  deriving DecidableEq, Repr

/-- Respects comparing intellect and will in eminence (`I.q82.a3`). -/
inductive RespectusEminentiae where
  | secundumSeEtObiectumUniversale
  | comparatioAdObiectumSuperiusUtDeus
  | comparatioAdObiectumInferius
  deriving DecidableEq, Repr

/-- Respects distinguishing proper division vs. metaphorical attribution in the will (`I.q82.a5`). -/
inductive RespectusDivisionisVoluntatis where
  | metaphoriceDictum
  deriving DecidableEq, Repr

/-- Mode of rule exerted by reason over bodily organs vs. sensitive appetites (`I.q81.a3`). -/
inductive ModusImperii where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Kind of necessity considered for the will (`I.q82.a1`-`a2`). -/
inductive GenusNecessitatisVoluntatis where
  | coactionis
  | naturalisFinis
  | exSuppositioneFinis
  deriving DecidableEq, Repr

/-- Causal priority mode between intellect and will (`I.q82.a4`). -/
inductive ModusCausalitatisMotus where
  | perModumFinisEtSpecificationis
  | perModumAgentisEtExercitii
  deriving DecidableEq, Repr

/-- Mode of judgment governing movement (`I.q83.a1`). -/
inductive ModoIudicii where
  | sineIudicioNatura
  | iudiciumNaturaleInstinctus
  | iudiciumRationisCollativum
  deriving DecidableEq, Repr

/-- Structural *Disputatio* profile for an article in `I_Q79_Q83_DeHomine`. -/
structure DisputatioSpec where
  articulus       : ArticulusCluster
  objectionCount  : Nat
  sedContraCount  : Nat
  replyCount      : Nat
  isBijective     : Bool
  directRespObjs  : List ObjectionTag
  replyMappings   : List (ReplyTag × DisputatioTarget × ResolutionMode)

/-- Packet-faithful *Disputatio* graph for all 27 articles, recording the non-bijective
    structure of `I.q82.a5` (`3 OBJ, 1 SC, 2 RES | DirectResp:OBJ_3`). -/
def disputatioOf : ArticulusCluster → DisputatioSpec
  | .I_q79_a1 => ⟨.I_q79_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q79_a2 => ⟨.I_q79_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q79_a3 => ⟨.I_q79_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q79_a4 => ⟨.I_q79_a4, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .distinguishedSecundumQuid),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q79_a5 => ⟨.I_q79_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q79_a6 => ⟨.I_q79_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q79_a7 => ⟨.I_q79_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q79_a8 => ⟨.I_q79_a8, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q79_a9 => ⟨.I_q79_a9, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q79_a10 => ⟨.I_q79_a10, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q79_a11 => ⟨.I_q79_a11, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q79_a12 => ⟨.I_q79_a12, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q79_a13 => ⟨.I_q79_a13, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q80_a1 => ⟨.I_q80_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q80_a2 => ⟨.I_q80_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q81_a1 => ⟨.I_q81_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q81_a2 => ⟨.I_q81_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q81_a3 => ⟨.I_q81_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q82_a1 => ⟨.I_q82_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q82_a2 => ⟨.I_q82_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q82_a3 => ⟨.I_q82_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q82_a4 => ⟨.I_q82_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q82_a5 => ⟨.I_q82_a5, 3, 1, 2, false, [.obj3],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q83_a1 => ⟨.I_q83_a1, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q83_a2 => ⟨.I_q83_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q83_a3 => ⟨.I_q83_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q83_a4 => ⟨.I_q83_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q79_Q83_DeHomineState`) -/

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Simpliciter", "SecundumQuid"]
@english_summary "Open canonical state record for ST I, qq. 79-83 (27 articles). Substantive doctrinal assertions are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_Q79_Q83_DeHomineState where
  -- Explicit isolated bridge assumptions (`IP-0791`..`IP-0795`)
  ip                                          : ImplicitPremisesI_Q79_Q83_DeHomine
  -- Core Kernel backbones
  U                                           : Type
  ontologia                                   : OntologiaPrima U
  ordoModalis                                 : OrdoModalis
  distinctioFacierum                          : DistinctioReEtRatione FaciesPotentiae
  deus                                        : U
  animaHumana                                 : U
  animaHumanaAltera                           : U
  animalBrutum                                : U
  intellectusAgensProprius                    : U → U
  statusInAnima                               : FaciesPotentiae → StatusInAnima
  estPotentiaDistincta                        : FaciesPotentiae → FaciesPotentiae → Prop
  ratioPotentiae                              : FaciesPotentiae → Ratio
  passivitasIntellectus                       : QualifiedPred U RespectusPassivitatis
  intellectusAgensIntrinsicus                 : QualifiedPred U RespectusIntellectusAgentis
  memoriaInIntellectu                         : QualifiedPred U RespectusMemoriae
  obedientiaSensitivaRationi                  : QualifiedPred FaciesPotentiae RespectusObedientiae
  eminentiaVoluntatisSupraIntellect           : QualifiedPred U RespectusEminentiae
  divisioIrascConcInVoluntate                 : QualifiedPred U RespectusDivisionisVoluntatis
  imperiumRationis                            : FaciesPotentiae → ModusImperii
  necessitasVoluntatis                        : GenusNecessitatisVoluntatis → Prop
  movetPotentiam                              : FaciesPotentiae → FaciesPotentiae → ModusCausalitatisMotus → Prop
  modusIudiciiHominis                         : ModoIudicii
  modusIudiciiAnimalis                        : ModoIudicii
  genusActusElectionis                        : GenusActus
  -- Many-to-many *Disputatio* interface
  hasObjection                                : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                : ArticulusCluster → SedContraTag → Prop
  hasReply                                    : ArticulusCluster → ReplyTag → Prop
  replyResolves                               : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                     : ArticulusCluster → ObjectionTag → Prop
  -- Question 79: De potentiis intellectivis (aa. 1-13)
  inDeoIntellectusEstEssentia                 : Prop
  inAnimaIntellectusEstEssentia               : Prop
  intellectusPossibilisInPotentiaAdIntellig   : Prop
  resMaterialesInPotentiaIntelligibiles       : Prop
  habetIntellectumAgentem                     : Prop
  abstractioExPhantasmatibus                  : Prop
  intellectusAgensUnusOmnium                  : Prop
  memoriaInIntellectuConservatSpecies         : Prop
  memoriaIntellectivaApprehenditPraeteritum   : Prop
  speculativusOrdinaturAdVerum                : Prop
  practicusOrdinaturAdOpus                    : Prop
  synderesisPrincipiaPracticaNaturalia        : Prop
  conscientiaApplicatScientiamAdActum         : Prop
  -- Question 80: De potentiis appetitivis in communi (aa. 1-2)
  appetitusElicitusSequiturApprehensionem     : Prop
  appetitusTenditInRemInSe                    : Prop
  appetitusEstPotentiaCognitiva               : Prop
  bonumSensibileObiectumAppetitusSensitivi    : Prop
  bonumUniversaleObiectumVoluntatis           : Prop
  -- Question 81: De sensualitate (aa. 1-3)
  sensualitasAppetitivaTantum                 : Prop
  sensualitasEstPotentiaCognitiva             : Prop
  bonumSensibileObiectumConcupiscibilis       : Prop
  bonumArduumObiectumIrascibilis              : Prop
  obedientiaCorporalisExigeOrganum            : PhysicalCosmology → Prop
  -- Question 82: De voluntate (aa. 1-5)
  voluntasVultFinemUltimumExNecessitate       : Prop
  necessitasFinisExSuppositione               : Prop
  voluntasVultOmniaExNecessitate              : Prop
  bonumParticulareSineConnexioneNecessaria    : Prop
  bonumParticulareNecessitateAbsoluta         : Prop
  -- Question 83: De libero arbitrio (aa. 1-4)
  homoHabetLiberumArbitrium                   : Prop
  animalBrutumHabetLiberumArbitrium           : Prop
  liberumArbitriumEssentialiterAppetitivum    : Prop
  liberumArbitriumEstCognitivum               : Prop
  liberumArbitriumPraesupponitConsilium       : Prop
  electioActusPropriusLiberiArbitrii          : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0791`..`IP-0795`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.ip.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva ∧
  M.ip.ip_0792_abstractio_hylomorphica_et_lumen_participatum ∧
  M.ip.ip_0793_individuatio_potentiarum_per_obiectum_formale ∧
  M.ip.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis ∧
  M.ip.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii

/-- Many-to-many *Disputatio* well-formedness matching the packet across all 27 articles,
    including explicit non-bijective resolution for `I.q82.a5` (`3 OBJ, 1 SC, 2 RES | DirectResp:OBJ_3`). -/
def DisputatioWellFormed (M : I_Q79_Q83_DeHomineState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolves a r t m ↔ (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a o, M.directRespondeoResolves a o ↔ o ∈ (disputatioOf a).directRespObjs) ∧
  (∀ a o, M.hasObjection a o ↔ o.toNat ≤ (disputatioOf a).objectionCount) ∧
  (∀ a r, M.hasReply a r ↔ r.toNat ≤ (disputatioOf a).replyCount) ∧
  (∀ a s, M.hasSedContra a s ↔ s.toNat ≤ (disputatioOf a).sedContraCount) ∧
  -- Explicit non-bijective Disputatio structure for I.q82.a5
  (M.hasObjection .I_q82_a5 .obj1 ∧
   M.hasObjection .I_q82_a5 .obj2 ∧
   M.hasObjection .I_q82_a5 .obj3 ∧
   M.hasSedContra .I_q82_a5 .sc1 ∧
   M.hasReply .I_q82_a5 .res1 ∧
   M.hasReply .I_q82_a5 .res2 ∧
   ¬ M.hasReply .I_q82_a5 .res3 ∧
   M.replyResolves .I_q82_a5 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q82_a5 .res2 (.obj .obj2) .refutedPremise ∧
   M.directRespondeoResolves .I_q82_a5 .obj3 ∧
   ¬ M.directRespondeoResolves .I_q82_a5 .obj1 ∧
   ¬ M.directRespondeoResolves .I_q82_a5 .obj2 ∧
   (∀ r m, ¬ M.replyResolves .I_q82_a5 r (.obj .obj3) m))

/-- Question 79 core doctrinal bundle (*De potentiis intellectivis*, aa. 1-13). -/
def CoreQ79_DePotentiisIntellectivis (M : I_Q79_Q83_DeHomineState) : Prop :=
  -- a.1: intellect = essence only in God (actus purus), distinct power in human soul
  (M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
   M.ontologia.gradus M.animaHumana = GradusEntis.substantiaCompositaRationalis ∧
   M.ontologia.gradus M.animaHumanaAltera = GradusEntis.substantiaCompositaRationalis ∧
   M.ontologia.gradus M.animalBrutum = GradusEntis.substantiaCorporeaBruta ∧
   M.animaHumana ≠ M.animaHumanaAltera ∧
   M.inDeoIntellectusEstEssentia ∧
   ¬ M.inAnimaIntellectusEstEssentia ∧
   M.statusInAnima .intellectusPossibilis = .potentia) ∧
  -- a.2: intellect passive only secundum quid (perfective reception), not simpliciter
  (¬ M.passivitasIntellectus.simpliciter M.deus ∧
   ¬ M.passivitasIntellectus.simpliciter M.animaHumana ∧
   ¬ M.passivitasIntellectus.secundumQuid .cumAbiectioneAlterationis M.animaHumana ∧
   M.passivitasIntellectus.secundumQuid .receptioPerfectivaSineCorruptione M.animaHumana ∧
   M.intellectusPossibilisInPotentiaAdIntellig) ∧
  -- a.3: active intellect abstracts actually intelligible species from phantasms
  (M.resMaterialesInPotentiaIntelligibiles ∧
   M.habetIntellectumAgentem ∧
   M.abstractioExPhantasmatibus) ∧
  -- a.4: active intellect is a participated power intrinsic to the soul
  (M.intellectusAgensIntrinsicus.secundumQuid .causaUniversalisSeparataDeus M.deus ∧
   M.intellectusAgensIntrinsicus.secundumQuid .virtusParticipataInAnima M.animaHumana ∧
   M.statusInAnima .intellectusAgens = .potentia) ∧
  -- a.5: active intellect is not numerically one in all humans (anti-monopsychism)
  (¬ M.intellectusAgensUnusOmnium ∧
   M.intellectusAgensProprius M.animaHumana ≠ M.intellectusAgensProprius M.animaHumanaAltera) ∧
  -- a.6: memory in intellect conserves intelligible species, not particular pastness simpliciter
  (M.memoriaInIntellectuConservatSpecies ∧
   ¬ M.memoriaIntellectivaApprehenditPraeteritum ∧
   ¬ M.memoriaInIntellectu.secundumQuid .subRationePraeteritiParticulari M.animaHumana ∧
   M.memoriaInIntellectu.secundumQuid .conservatioSpecierumIntelligibilium M.animaHumana) ∧
  -- a.7: intellectual memory is idem re with possible intellect
  (M.distinctioFacierum.idemRe .memoriaIntellectiva .intellectusPossibilis ∧
   M.distinctioFacierum.differensRatione .memoriaIntellectiva .intellectusPossibilis ∧
   ¬ M.estPotentiaDistincta .memoriaIntellectiva .intellectusPossibilis) ∧
  -- a.8: ratio and intellectus are idem re, differens ratione
  (M.distinctioFacierum.idemRe .ratio .intellectusPossibilis ∧
   M.distinctioFacierum.differensRatione .ratio .intellectusPossibilis ∧
   ¬ M.estPotentiaDistincta .ratio .intellectusPossibilis ∧
   M.ratioPotentiae .ratio ≠ M.ratioPotentiae .intellectusPossibilis) ∧
  -- a.9: ratio superior and ratio inferior are idem re, differens ratione
  (M.distinctioFacierum.idemRe .ratioSuperior .ratioInferior ∧
   M.distinctioFacierum.differensRatione .ratioSuperior .ratioInferior ∧
   ¬ M.estPotentiaDistincta .ratioSuperior .ratioInferior ∧
   M.ratioPotentiae .ratioSuperior ≠ M.ratioPotentiae .ratioInferior) ∧
  -- a.10: intelligentia denotes the act of the intellect, not a distinct power
  (M.statusInAnima .intelligentia = .actus ∧
   M.statusInAnima .intelligentia ≠ .potentia ∧
   ¬ M.estPotentiaDistincta .intelligentia .intellectusPossibilis) ∧
  -- a.11: speculative and practical intellects are idem re, differens ratione
  (M.speculativusOrdinaturAdVerum ∧
   M.practicusOrdinaturAdOpus ∧
   M.distinctioFacierum.idemRe .intellectusSpeculativus .intellectusPracticus ∧
   M.distinctioFacierum.differensRatione .intellectusSpeculativus .intellectusPracticus ∧
   ¬ M.estPotentiaDistincta .intellectusSpeculativus .intellectusPracticus ∧
   M.ratioPotentiae .intellectusSpeculativus ≠ M.ratioPotentiae .intellectusPracticus) ∧
  -- a.12: synderesis is a natural habit, not a power
  (M.statusInAnima .synderesis = .habitusNaturalis ∧
   M.statusInAnima .synderesis ≠ .potentia ∧
   M.synderesisPrincipiaPracticaNaturalia) ∧
  -- a.13: conscientia is an act, neither power nor habit
  (M.statusInAnima .conscientia = .actus ∧
   M.statusInAnima .conscientia ≠ .potentia ∧
   M.statusInAnima .conscientia ≠ .habitusNaturalis ∧
   M.conscientiaApplicatScientiamAdActum)

/-- Question 80 core doctrinal bundle (*De potentiis appetitivis in communi*, aa. 1-2). -/
def CoreQ80_DePotentiisAppetitivis (M : I_Q79_Q83_DeHomineState) : Prop :=
  -- a.1: elicited appetite is a special non-cognitive power following apprehension
  (M.statusInAnima .appetitusAnimalis = .potentia ∧
   M.appetitusElicitusSequiturApprehensionem ∧
   M.appetitusTenditInRemInSe ∧
   ¬ M.appetitusEstPotentiaCognitiva) ∧
  -- a.2: sensitive and intellectual appetites are really distinct powers by formal object
  (¬ M.distinctioFacierum.idemRe .appetitusSensitivus .voluntas ∧
   M.distinctioFacierum.differensRatione .appetitusSensitivus .voluntas ∧
   M.estPotentiaDistincta .appetitusSensitivus .voluntas ∧
   M.bonumSensibileObiectumAppetitusSensitivi ∧
   M.bonumUniversaleObiectumVoluntatis)

/-- Question 81 core doctrinal bundle (*De sensualitate*, aa. 1-3, incl. physics-invariant `I.q81.a3`). -/
def CoreQ81_DeSensualitate (M : I_Q79_Q83_DeHomineState) : Prop :=
  -- a.1: sensuality is purely appetitive and idem re with sensitive appetite
  (M.sensualitasAppetitivaTantum ∧
   ¬ M.sensualitasEstPotentiaCognitiva ∧
   M.statusInAnima .sensualitas = .potentia ∧
   M.distinctioFacierum.idemRe .sensualitas .appetitusSensitivus) ∧
  -- a.2: concupiscible and irascible are really distinct sensitive appetitive powers
  (¬ M.distinctioFacierum.idemRe .concupiscibilis .irascibilis ∧
   M.distinctioFacierum.differensRatione .concupiscibilis .irascibilis ∧
   M.estPotentiaDistincta .concupiscibilis .irascibilis ∧
   M.statusInAnima .concupiscibilis = .potentia ∧
   M.statusInAnima .irascibilis = .potentia ∧
   M.bonumSensibileObiectumConcupiscibilis ∧
   M.bonumArduumObiectumIrascibilis) ∧
  -- a.3 [PHYS]: sensitive appetites obey reason by politic & royal (non-despotic) rule
  (M.obedientiaSensitivaRationi.simpliciter .concupiscibilis ∧
   M.obedientiaSensitivaRationi.simpliciter .irascibilis ∧
   M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .concupiscibilis ∧
   M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .irascibilis ∧
   M.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
   M.imperiumRationis .irascibilis = .politicusEtRegalis ∧
   M.imperiumRationis .concupiscibilis ≠ .despoticus ∧
   M.imperiumRationis .irascibilis ≠ .despoticus ∧
   (∀ C : PhysicalCosmology, M.obedientiaCorporalisExigeOrganum C →
     M.imperiumRationis .irascibilis = .politicusEtRegalis))

/-- Question 82 core doctrinal bundle (*De voluntate*, aa. 1-5, incl. non-bijective `I.q82.a5`). -/
def CoreQ82_DeVoluntate (M : I_Q79_Q83_DeHomineState) : Prop :=
  -- a.1: will excludes coercion, adheres by natural necessity to the ultimate end
  (¬ M.necessitasVoluntatis .coactionis ∧
   M.necessitasVoluntatis .naturalisFinis ∧
   M.voluntasVultFinemUltimumExNecessitate ∧
   M.ordoModalis.necessariumExSuppositione M.necessitasFinisExSuppositione) ∧
  -- a.2: will does not necessarily desire particular goods lacking necessary connection to beatitude
  (¬ M.voluntasVultOmniaExNecessitate ∧
   M.bonumParticulareSineConnexioneNecessaria ∧
   ¬ M.ordoModalis.necessariumAbsolute M.bonumParticulareNecessitateAbsoluta) ∧
  -- a.3: intellect higher simpliciter; will higher secundum quid regarding objects nobler than the soul
  (¬ M.eminentiaVoluntatisSupraIntellect.simpliciter M.animaHumana ∧
   ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .secundumSeEtObiectumUniversale M.animaHumana ∧
   ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumInferius M.animaHumana ∧
   M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumSuperiusUtDeus M.animaHumana) ∧
  -- a.4: reciprocal final (specification) and efficient (exercise) causality
  (M.movetPotentiam .intellectusPossibilis .voluntas .perModumFinisEtSpecificationis ∧
   M.movetPotentiam .voluntas .intellectusPossibilis .perModumAgentisEtExercitii) ∧
  -- a.5 [NON-BIJ]: no irascible/concupiscible division in will simpliciter (metaphorical secundum quid only)
  (¬ M.divisioIrascConcInVoluntate.simpliciter M.animaHumana ∧
   M.divisioIrascConcInVoluntate.secundumQuid .metaphoriceDictum M.animaHumana)

/-- Question 83 core doctrinal bundle (*De libero arbitrio*, aa. 1-4). -/
def CoreQ83_DeLiberoArbitrio (M : I_Q79_Q83_DeHomineState) : Prop :=
  -- a.1: man has free-will via collative rational judgment, unlike brute animals
  (M.homoHabetLiberumArbitrium ∧
   M.modusIudiciiHominis = .iudiciumRationisCollativum ∧
   M.genusActusElectionis = GenusActus.actusHumanus ∧
   ¬ M.animalBrutumHabetLiberumArbitrium ∧
   M.modusIudiciiAnimalis = .iudiciumNaturaleInstinctus) ∧
  -- a.2: free-will is a power, not a habit or act
  (M.statusInAnima .liberumArbitrium = .potentia ∧
   M.statusInAnima .liberumArbitrium ≠ .habitusNaturalis ∧
   M.statusInAnima .liberumArbitrium ≠ .actus) ∧
  -- a.3: free-will is essentially appetitive (choice), presupposing rational counsel
  (M.liberumArbitriumEssentialiterAppetitivum ∧
   ¬ M.liberumArbitriumEstCognitivum ∧
   M.liberumArbitriumPraesupponitConsilium ∧
   M.electioActusPropriusLiberiArbitrii) ∧
  -- a.4: free-will and will are idem re, differens ratione
  (M.distinctioFacierum.idemRe .liberumArbitrium .voluntas ∧
   M.distinctioFacierum.differensRatione .liberumArbitrium .voluntas ∧
   ¬ M.estPotentiaDistincta .liberumArbitrium .voluntas ∧
   M.ratioPotentiae .liberumArbitrium ≠ M.ratioPotentiae .voluntas)

/-- Restrictive `RespondeoBody` conjoining explicit implicit premises, packet-faithful
    *Disputatio* soundness (including non-bijective `I.q82.a5`), and all 27 doctrinal theses. -/
def RespondeoBody (M : I_Q79_Q83_DeHomineState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ79_DePotentiisIntellectivis M ∧
  CoreQ80_DePotentiisAppetitivis M ∧
  CoreQ81_DeSensualitate M ∧
  CoreQ82_DeVoluntate M ∧
  CoreQ83_DeLiberoArbitrio M

/-! ## Adjudicated Theorems: Question 79 (`I.q79.a1` .. `I.q79.a13`) -/

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "Potentia", "Essentia", "Esse", "ActusPurus"]
@english_summary "In God alone (pure act) is intellect identical with essence and devoid of passive potency; in every created human soul, the intellect is a power distinct from the soul's essence."
-/
theorem thm_I_q79_a1 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    (M.ontologia.esseIdemCumEssentia M.deus ∧
     ¬ M.ontologia.habetPotentiamPass M.deus ∧
     ¬ M.ontologia.materiaPrima M.deus) ∧
    M.inDeoIntellectusEstEssentia ∧
    ¬ M.inAnimaIntellectusEstEssentia ∧
    M.statusInAnima .intellectusPossibilis = .potentia ∧
    M.ip.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva := by
  rcases hB with ⟨hIP, _, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hDeus, _, _, _, _, hInDeo, hNotAnima, hPot⟩
  exact ⟨actusPurus_excludit_compositionem M.ontologia M.deus hDeus,
    hInDeo, hNotAnima, hPot, hIP.1⟩

/--
@provenance st_id="I.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaPassiva", "Simpliciter", "SecundumQuid"]
@english_summary "Neither God nor the human intellect is passive simpliciter; the human possible intellect is passive only secundum quid by way of perfective reception without corruptive alteration."
-/
theorem thm_I_q79_a2 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.passivitasIntellectus.simpliciter M.deus ∧
    ¬ M.passivitasIntellectus.simpliciter M.animaHumana ∧
    ¬ M.passivitasIntellectus.secundumQuid .cumAbiectioneAlterationis M.animaHumana ∧
    M.passivitasIntellectus.secundumQuid .receptioPerfectivaSineCorruptione M.animaHumana ∧
    M.intellectusPossibilisInPotentiaAdIntellig := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  rcases hQ79.2.1 with ⟨hGod, hSimp, hCor, hPerf, hPot⟩
  have hDist := distinguo_simpliciter_secundumQuid M.passivitasIntellectus M.animaHumana
    .receptioPerfectivaSineCorruptione hSimp hPerf
  exact ⟨hGod, hDist.1, hCor, hDist.2, hPot⟩

/--
@provenance st_id="I.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "PotentiaActiva", "Phantasma", "SpeciesIntelligibilis"]
@english_summary "Because material things are only potentially intelligible, the human soul requires an active intellect to abstract actually intelligible species from phantasms."
-/
theorem thm_I_q79_a3 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.resMaterialesInPotentiaIntelligibiles ∧
    M.habetIntellectumAgentem ∧
    M.abstractioExPhantasmatibus ∧
    M.ip.ip_0792_abstractio_hylomorphica_et_lumen_participatum := by
  rcases hB with ⟨hIP, _, hQ79, _, _, _, _⟩
  rcases hQ79.2.2.1 with ⟨hMat, hAg, hAbs⟩
  exact ⟨hMat, hAg, hAbs, hIP.2.1⟩

/--
@provenance st_id="I.q79.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "Potentia", "SecundumQuid", "ActusPurus"]
@english_summary "Beyond God as the universal separated illuminating cause, the active intellect is an intrinsic power of the human soul participating in divine light."
-/
theorem thm_I_q79_a4 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.intellectusAgensIntrinsicus.secundumQuid .causaUniversalisSeparataDeus M.deus ∧
    M.intellectusAgensIntrinsicus.secundumQuid .virtusParticipataInAnima M.animaHumana ∧
    M.statusInAnima .intellectusAgens = .potentia := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.1

/--
@provenance st_id="I.q79.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "Natura", "Substantia", "PotentiaActiva"]
@english_summary "Rejecting Averroistic monopsychism, the active intellect is not numerically one in all men, but is multiplied according to the multiplication of human souls."
-/
theorem thm_I_q79_a5 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.animaHumana ≠ M.animaHumanaAltera ∧
    ¬ M.intellectusAgensUnusOmnium ∧
    M.intellectusAgensProprius M.animaHumana ≠ M.intellectusAgensProprius M.animaHumanaAltera := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact ⟨hQ79.1.2.2.2.2.1, hQ79.2.2.2.2.1.1, hQ79.2.2.2.2.1.2⟩

/--
@provenance st_id="I.q79.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Memoria", "Intellectus", "SpeciesIntelligibilis", "SecundumQuid"]
@english_summary "Memory belongs to the intellect as the conservation of intelligible species, not as apprehending particular pastness in time, which belongs properly to sense."
-/
theorem thm_I_q79_a6 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.memoriaInIntellectuConservatSpecies ∧
    ¬ M.memoriaIntellectivaApprehenditPraeteritum ∧
    ¬ M.memoriaInIntellectu.secundumQuid .subRationePraeteritiParticulari M.animaHumana ∧
    M.memoriaInIntellectu.secundumQuid .conservatioSpecierumIntelligibilium M.animaHumana := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.2.2.1

/--
@provenance st_id="I.q79.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MemoriaIntellectiva", "IntellectusPossibilis", "IdemRe", "DifferensRatione"]
@english_summary "Intellectual memory is not a power really distinct from the possible intellect, because receiving and retaining intelligible species belong to one and the same power."
-/
theorem thm_I_q79_a7 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .memoriaIntellectiva .intellectusPossibilis ∧
    M.distinctioFacierum.differensRatione .memoriaIntellectiva .intellectusPossibilis ∧
    ¬ M.estPotentiaDistincta .memoriaIntellectiva .intellectusPossibilis ∧
    M.ip.ip_0793_individuatio_potentiarum_per_obiectum_formale := by
  rcases hB with ⟨hIP, _, hQ79, _, _, _, _⟩
  rcases hQ79.2.2.2.2.2.2.1 with ⟨hId, hDiff, hNot⟩
  exact ⟨hId, hDiff, hNot, hIP.2.2.1⟩

/--
@provenance st_id="I.q79.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Intellectus", "Motus", "IdemRe", "DifferensRatione"]
@english_summary "Reason and intellect are the same real power in man, differing conceptually as discursive movement differs from simple intellectual apprehension."
-/
theorem thm_I_q79_a8 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .ratio .intellectusPossibilis ∧
    M.distinctioFacierum.differensRatione .ratio .intellectusPossibilis ∧
    ¬ M.estPotentiaDistincta .ratio .intellectusPossibilis ∧
    M.ratioPotentiae .ratio ≠ M.ratioPotentiae .intellectusPossibilis := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.2.2.2.2.1

/--
@provenance st_id="I.q79.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["RatioSuperior", "RatioInferior", "IdemRe", "DifferensRatione", "Habitus"]
@english_summary "Higher reason (directed to eternal things) and lower reason (directed to temporal things) are one real power, differing conceptually by diverse offices and habits."
-/
theorem thm_I_q79_a9 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .ratioSuperior .ratioInferior ∧
    M.distinctioFacierum.differensRatione .ratioSuperior .ratioInferior ∧
    ¬ M.estPotentiaDistincta .ratioSuperior .ratioInferior ∧
    M.ratioPotentiae .ratioSuperior ≠ M.ratioPotentiae .ratioInferior := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I.q79.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intelligentia", "Intellectus", "Actus", "Potentia"]
@english_summary "Intelligence is not a power distinct from the intellect, since properly it signifies the act of the intellect itself."
-/
theorem thm_I_q79_a10 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.statusInAnima .intelligentia = .actus ∧
    M.statusInAnima .intelligentia ≠ .potentia ∧
    ¬ M.estPotentiaDistincta .intelligentia .intellectusPossibilis := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I.q79.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusSpeculativus", "IntellectusPracticus", "IdemRe", "DifferensRatione"]
@english_summary "Speculative and practical intellects are not distinct powers, because ordering truth to contemplation or action is accidental to the intellect's formal object."
-/
theorem thm_I_q79_a11 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.speculativusOrdinaturAdVerum ∧
    M.practicusOrdinaturAdOpus ∧
    M.distinctioFacierum.idemRe .intellectusSpeculativus .intellectusPracticus ∧
    M.distinctioFacierum.differensRatione .intellectusSpeculativus .intellectusPracticus ∧
    ¬ M.estPotentiaDistincta .intellectusSpeculativus .intellectusPracticus ∧
    M.ratioPotentiae .intellectusSpeculativus ≠ M.ratioPotentiae .intellectusPracticus := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I.q79.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Synderesis", "Habitus", "Potentia", "Natura"]
@english_summary "Synderesis is not a special power of the soul, but a natural habit of first practical principles."
-/
theorem thm_I_q79_a12 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.statusInAnima .synderesis = .habitusNaturalis ∧
    M.statusInAnima .synderesis ≠ .potentia ∧
    M.synderesisPrincipiaPracticaNaturalia := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I.q79.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conscientia", "Actus", "Habitus", "Potentia"]
@english_summary "Conscience is neither a power nor a habit, but an act applying knowledge to a particular human deed."
-/
theorem thm_I_q79_a13 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.statusInAnima .conscientia = .actus ∧
    M.statusInAnima .conscientia ≠ .potentia ∧
    M.statusInAnima .conscientia ≠ .habitusNaturalis ∧
    M.conscientiaApplicatScientiamAdActum := by
  rcases hB with ⟨_, _, hQ79, _, _, _, _⟩
  exact hQ79.2.2.2.2.2.2.2.2.2.2.2.2

/-! ## Adjudicated Theorems: Question 80 (`I.q80.a1` .. `I.q80.a2`) -/

/--
@provenance st_id="I.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Appetitus", "Potentia", "Natura", "Forma"]
@english_summary "Elicited appetite is a special non-cognitive power of the soul following apprehended form and tending outward to the object in itself."
-/
theorem thm_I_q80_a1 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.statusInAnima .appetitusAnimalis = .potentia ∧
    M.appetitusElicitusSequiturApprehensionem ∧
    M.appetitusTenditInRemInSe ∧
    ¬ M.appetitusEstPotentiaCognitiva ∧
    M.ip.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis := by
  rcases hB with ⟨hIP, _, _, hQ80, _, _, _⟩
  rcases hQ80.1 with ⟨hP, hS, hT, hNC⟩
  exact ⟨hP, hS, hT, hNC, hIP.2.2.2.1⟩

/--
@provenance st_id="I.q80.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AppetitusSensitivus", "Voluntas", "Potentia", "Ratio"]
@english_summary "Sensitive appetite and intellectual appetite (will) are really distinct powers because their formal objects differ: particular sensible good versus universal intelligible good."
-/
theorem thm_I_q80_a2 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.distinctioFacierum.idemRe .appetitusSensitivus .voluntas ∧
    M.distinctioFacierum.differensRatione .appetitusSensitivus .voluntas ∧
    M.estPotentiaDistincta .appetitusSensitivus .voluntas ∧
    M.bonumSensibileObiectumAppetitusSensitivi ∧
    M.bonumUniversaleObiectumVoluntatis := by
  rcases hB with ⟨_, _, _, hQ80, _, _, _⟩
  exact hQ80.2

/-! ## Adjudicated Theorems: Question 81 (`I.q81.a1` .. `I.q81.a3`) -/

/--
@provenance st_id="I.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Sensualitas", "AppetitusSensitivus", "Potentia"]
@english_summary "Sensuality denotes solely the sensitive appetitive power, not sensitive cognition, and is really identical with the sensitive appetite."
-/
theorem thm_I_q81_a1 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.sensualitasAppetitivaTantum ∧
    ¬ M.sensualitasEstPotentiaCognitiva ∧
    M.statusInAnima .sensualitas = .potentia ∧
    M.distinctioFacierum.idemRe .sensualitas .appetitusSensitivus := by
  rcases hB with ⟨_, _, _, _, hQ81, _, _⟩
  exact hQ81.1

/--
@provenance st_id="I.q81.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Concupiscibilis", "Irascibilis", "AppetitusSensitivus", "Potentia"]
@english_summary "The sensitive appetite divides into concupiscible and irascible as genuinely distinct powers ordered respectively to simple sensible good and arduous sensible good."
-/
theorem thm_I_q81_a2 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.distinctioFacierum.idemRe .concupiscibilis .irascibilis ∧
    M.distinctioFacierum.differensRatione .concupiscibilis .irascibilis ∧
    M.estPotentiaDistincta .concupiscibilis .irascibilis ∧
    M.statusInAnima .concupiscibilis = .potentia ∧
    M.statusInAnima .irascibilis = .potentia ∧
    M.bonumSensibileObiectumConcupiscibilis ∧
    M.bonumArduumObiectumIrascibilis := by
  rcases hB with ⟨_, _, _, _, hQ81, _, _⟩
  exact hQ81.2.1

/--
@provenance st_id="I.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Irascibilis", "Concupiscibilis", "Ratio", "Imperium", "Simpliciter", "SecundumQuid"]
@english_summary "The irascible and concupiscible appetites obey reason by a politic and royal (not despotic) rule, acknowledging proper resistance secundum quid and remaining invariant across PhysicalCosmology instantiations."
-/
theorem thm_I_q81_a3 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.obedientiaSensitivaRationi.simpliciter .concupiscibilis ∧
    M.obedientiaSensitivaRationi.simpliciter .irascibilis ∧
    M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .concupiscibilis ∧
    M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .irascibilis ∧
    M.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
    M.imperiumRationis .irascibilis = .politicusEtRegalis ∧
    M.imperiumRationis .concupiscibilis ≠ .despoticus ∧
    M.imperiumRationis .irascibilis ≠ .despoticus ∧
    (∀ C : PhysicalCosmology, M.obedientiaCorporalisExigeOrganum C →
      M.imperiumRationis .irascibilis = .politicusEtRegalis) := by
  rcases hB with ⟨_, _, _, _, hQ81, _, _⟩
  exact hQ81.2.2

/-- Explicit physics-invariance corollary for flagged article `I.q81.a3` under both
    `AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`. -/
theorem thm_I_q81_a3_phys_invariant (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
    M.imperiumRationis .irascibilis = .politicusEtRegalis ∧
    (M.obedientiaCorporalisExigeOrganum AristotelianPtolemaicCosmology →
      M.imperiumRationis .irascibilis = .politicusEtRegalis) ∧
    (M.obedientiaCorporalisExigeOrganum ModernDetachedCosmology →
      M.imperiumRationis .irascibilis = .politicusEtRegalis) := by
  have h := thm_I_q81_a3 M hB
  exact ⟨h.2.2.2.2.1, h.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2 AristotelianPtolemaicCosmology,
    h.2.2.2.2.2.2.2.2 ModernDetachedCosmology⟩

/-! ## Adjudicated Theorems: Question 82 (`I.q82.a1` .. `I.q82.a5`) -/

/--
@provenance st_id="I.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Beatitudo", "NecessariumExSuppositione", "Voluntarium"]
@english_summary "The will excludes necessity of coercion, yet adheres by natural necessity (and suppositional possibility via OrdoModalis) to the ultimate end."
-/
theorem thm_I_q82_a1 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.necessitasVoluntatis .coactionis ∧
    M.necessitasVoluntatis .naturalisFinis ∧
    M.voluntasVultFinemUltimumExNecessitate ∧
    M.ordoModalis.necessariumExSuppositione M.necessitasFinisExSuppositione ∧
    M.ordoModalis.possibile M.necessitasFinisExSuppositione := by
  rcases hB with ⟨_, _, _, _, _, hQ82, _⟩
  rcases hQ82.1 with ⟨hNC, hNat, hUlt, hSupp⟩
  exact ⟨hNC, hNat, hUlt, hSupp, M.ordoModalis.supp_impl_poss M.necessitasFinisExSuppositione hSupp⟩

/--
@provenance st_id="I.q82.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Beatitudo", "NecessariumAbsolute", "SecundumQuid"]
@english_summary "The will does not desire of necessity whatever it desires; particular finite goods lacking a necessary connection to beatitude do not necessitate the will."
-/
theorem thm_I_q82_a2 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.voluntasVultOmniaExNecessitate ∧
    M.bonumParticulareSineConnexioneNecessaria ∧
    ¬ M.ordoModalis.necessariumAbsolute M.bonumParticulareNecessitateAbsoluta := by
  rcases hB with ⟨_, _, _, _, _, hQ82, _⟩
  exact hQ82.2.1

/--
@provenance st_id="I.q82.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Simpliciter", "SecundumQuid"]
@english_summary "Considered simpliciter and regarding things lower than the soul, the intellect is higher than the will; considered secundum quid regarding objects nobler than the soul (such as God), the will is higher."
-/
theorem thm_I_q82_a3 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.eminentiaVoluntatisSupraIntellect.simpliciter M.animaHumana ∧
    ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .secundumSeEtObiectumUniversale M.animaHumana ∧
    ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumInferius M.animaHumana ∧
    M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumSuperiusUtDeus M.animaHumana := by
  rcases hB with ⟨_, _, _, _, _, hQ82, _⟩
  rcases hQ82.2.2.1 with ⟨hSimp, hSecUniv, hInf, hSup⟩
  have hDist := distinguo_simpliciter_secundumQuid M.eminentiaVoluntatisSupraIntellect
    M.animaHumana .comparatioAdObiectumSuperiusUtDeus hSimp hSup
  exact ⟨hDist.1, hSecUniv, hInf, hDist.2⟩

/--
@provenance st_id="I.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Motus", "PerSe"]
@english_summary "The intellect moves the will per modum finis (quoad specificationem obiecti), while the will moves the intellect per modum agentis (quoad exercitium actus)."
-/
theorem thm_I_q82_a4 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.movetPotentiam .intellectusPossibilis .voluntas .perModumFinisEtSpecificationis ∧
    M.movetPotentiam .voluntas .intellectusPossibilis .perModumAgentisEtExercitii ∧
    M.ip.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii := by
  rcases hB with ⟨hIP, _, _, _, _, hQ82, _⟩
  rcases hQ82.2.2.2.1 with ⟨hFin, hAg⟩
  exact ⟨hFin, hAg, hIP.2.2.2.2⟩

/--
@provenance st_id="I.q82.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Irascibilis", "Concupiscibilis", "Simpliciter", "SecundumQuid"]
@english_summary "Irascible and concupiscible parts are not distinguished in the will simpliciter (only metaphorically secundum quid); explicitly certifies the non-bijective 3 OBJ / 1 SC / 2 RES + DirectResp:OBJ_3 Disputatio structure."
-/
theorem thm_I_q82_a5 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.divisioIrascConcInVoluntate.simpliciter M.animaHumana ∧
    M.divisioIrascConcInVoluntate.secundumQuid .metaphoriceDictum M.animaHumana ∧
    M.hasObjection .I_q82_a5 .obj1 ∧
    M.hasObjection .I_q82_a5 .obj2 ∧
    M.hasObjection .I_q82_a5 .obj3 ∧
    M.hasSedContra .I_q82_a5 .sc1 ∧
    M.hasReply .I_q82_a5 .res1 ∧
    M.hasReply .I_q82_a5 .res2 ∧
    ¬ M.hasReply .I_q82_a5 .res3 ∧
    M.replyResolves .I_q82_a5 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q82_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.directRespondeoResolves .I_q82_a5 .obj3 ∧
    (∃ o : ObjectionTag, M.hasObjection .I_q82_a5 o ∧
      ∀ r m, ¬ M.replyResolves .I_q82_a5 r (.obj o) m) ∧
    (∀ o : ObjectionTag, M.hasObjection .I_q82_a5 o →
      (∃ r m, M.hasReply .I_q82_a5 r ∧ M.replyResolves .I_q82_a5 r (.obj o) m) ∨
      M.directRespondeoResolves .I_q82_a5 o) := by
  rcases hB with ⟨_, hDisp, _, _, _, hQ82, _⟩
  rcases hQ82.2.2.2.2 with ⟨hNoDiv, hMeta⟩
  rcases hDisp with ⟨hAll, _, _, _, _, _, hQ82A5⟩
  rcases hQ82A5 with ⟨hO1, hO2, hO3, hS1, hR1, hR2, hNoR3, hM1, hM2, hD3, _, _, hNoM3⟩
  have hDist := distinguo_simpliciter_secundumQuid M.divisioIrascConcInVoluntate
    M.animaHumana .metaphoriceDictum hNoDiv hMeta
  exact ⟨hDist.1, hDist.2, hO1, hO2, hO3, hS1, hR1, hR2, hNoR3, hM1, hM2, hD3,
    ⟨.obj3, hO3, hNoM3⟩, hAll .I_q82_a5⟩

/-! ## Adjudicated Theorems: Question 83 (`I.q83.a1` .. `I.q83.a4`) -/

/--
@provenance st_id="I.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Ratio", "Consilium", "Electio", "Voluntarium"]
@english_summary "Man possesses free-will because he acts from collative rational judgment over contingent alternatives (actus humanus), unlike brute animals moved by natural instinct."
-/
theorem thm_I_q83_a1 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.homoHabetLiberumArbitrium ∧
    M.modusIudiciiHominis = .iudiciumRationisCollativum ∧
    M.genusActusElectionis = GenusActus.actusHumanus ∧
    ¬ M.animalBrutumHabetLiberumArbitrium ∧
    M.modusIudiciiAnimalis = .iudiciumNaturaleInstinctus := by
  rcases hB with ⟨_, _, _, _, _, _, hQ83⟩
  exact hQ83.1

/--
@provenance st_id="I.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Potentia", "Habitus", "Actus"]
@english_summary "Free-will is a power of the soul, not a natural habit nor merely an act."
-/
theorem thm_I_q83_a2 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.statusInAnima .liberumArbitrium = .potentia ∧
    M.statusInAnima .liberumArbitrium ≠ .habitusNaturalis ∧
    M.statusInAnima .liberumArbitrium ≠ .actus := by
  rcases hB with ⟨_, _, _, _, _, _, hQ83⟩
  exact hQ83.2.1

/--
@provenance st_id="I.q83.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Appetitus", "Electio", "Consilium"]
@english_summary "Free-will is essentially an appetitive power whose proper act is choice (electio), while presupposing rational counsel (consilium)."
-/
theorem thm_I_q83_a3 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.liberumArbitriumEssentialiterAppetitivum ∧
    ¬ M.liberumArbitriumEstCognitivum ∧
    M.liberumArbitriumPraesupponitConsilium ∧
    M.electioActusPropriusLiberiArbitrii := by
  rcases hB with ⟨_, _, _, _, _, _, hQ83⟩
  exact hQ83.2.2.1

/--
@provenance st_id="I.q83.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Voluntas", "Potentia", "Ratio", "Electio"]
@english_summary "Free-will and will are one and the same real power, differing conceptually as choosing means differs from simply willing the end."
-/
theorem thm_I_q83_a4 (M : I_Q79_Q83_DeHomineState) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .liberumArbitrium .voluntas ∧
    M.distinctioFacierum.differensRatione .liberumArbitrium .voluntas ∧
    ¬ M.estPotentiaDistincta .liberumArbitrium .voluntas ∧
    M.ratioPotentiae .liberumArbitrium ≠ M.ratioPotentiae .voluntas := by
  rcases hB with ⟨_, _, _, _, _, _, hQ83⟩
  exact hQ83.2.2.2

/-! ## Consistency & Physics-Invariance Certification (`Ω₀`) -/

/-- Canonical carrier universe `Ω₀` certifying joint satisfiability of `RespondeoBody`. -/
private inductive Carrier where
  | deus
  | anima1
  | anima2
  | brutum
  deriving DecidableEq, Repr

/-- Non-vacuousness witness: `RespondeoBody` is jointly satisfiable over a four-element
    Kernel-backed universe with `defaultIP` and packet-faithful *Disputatio* graph. -/
theorem respondeoBody_consistent :
    ∃ M : I_Q79_Q83_DeHomineState, RespondeoBody M := by
  let onto : OntologiaPrima Carrier := {
    gradus := fun c => match c with
      | .deus   => GradusEntis.actusPurusDeus
      | .anima1 => GradusEntis.substantiaCompositaRationalis
      | .anima2 => GradusEntis.substantiaCompositaRationalis
      | .brutum => GradusEntis.substantiaCorporeaBruta
    esseIdemCumEssentia := fun c => c = .deus
    habetPotentiamPass  := fun c => c ≠ .deus
    materiaPrima        := fun c => c = .brutum
    formaSubstantialis  := fun c => c ≠ .brutum
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      cases x <;> simp at hx ⊢
    accidens_aptitudo := by
      intro x hx
      cases x <;> cases hx <;> contradiction
    inhaerens_actualis := by
      intro x hx
      cases x <;> contradiction
    species_sine_subiecto := by
      intro x hx
      cases x <;> contradiction
  }
  let om : OrdoModalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  let distFac : DistinctioReEtRatione FaciesPotentiae := {
    idemRe := fun a b =>
      a = b ∨
      (a = .memoriaIntellectiva ∧ b = .intellectusPossibilis) ∨
      (a = .intellectusPossibilis ∧ b = .memoriaIntellectiva) ∨
      (a = .ratio ∧ b = .intellectusPossibilis) ∨
      (a = .intellectusPossibilis ∧ b = .ratio) ∨
      (a = .ratioSuperior ∧ b = .ratioInferior) ∨
      (a = .ratioInferior ∧ b = .ratioSuperior) ∨
      (a = .intellectusSpeculativus ∧ b = .intellectusPracticus) ∨
      (a = .intellectusPracticus ∧ b = .intellectusSpeculativus) ∨
      (a = .sensualitas ∧ b = .appetitusSensitivus) ∨
      (a = .appetitusSensitivus ∧ b = .sensualitas) ∨
      (a = .liberumArbitrium ∧ b = .voluntas) ∨
      (a = .voluntas ∧ b = .liberumArbitrium)
    differensRatione := fun a b => a ≠ b
  }
  let M : I_Q79_Q83_DeHomineState := {
    ip := defaultIP
    U := Carrier
    ontologia := onto
    ordoModalis := om
    distinctioFacierum := distFac
    deus := .deus
    animaHumana := .anima1
    animaHumanaAltera := .anima2
    animalBrutum := .brutum
    intellectusAgensProprius := fun c => c
    statusInAnima := fun f => match f with
      | .intelligentia => .actus
      | .conscientia   => .actus
      | .synderesis    => .habitusNaturalis
      | _              => .potentia
    estPotentiaDistincta := fun a b =>
      (a = .appetitusSensitivus ∧ b = .voluntas) ∨
      (a = .concupiscibilis ∧ b = .irascibilis)
    ratioPotentiae := fun f => match f with
      | .intellectusPossibilis   => ⟨"ratioIntelligendi"⟩
      | .ratio                   => ⟨"ratioDiscurrendi"⟩
      | .ratioSuperior           => ⟨"ratioAeternorum"⟩
      | .ratioInferior           => ⟨"ratioTemporalium"⟩
      | .intellectusSpeculativus => ⟨"ratioVeri"⟩
      | .intellectusPracticus    => ⟨"ratioOperis"⟩
      | .liberumArbitrium        => ⟨"ratioElectionis"⟩
      | _                        => ⟨"ratioVoluntatis"⟩
    passivitasIntellectus := {
      simpliciter  := fun _ => False
      secundumQuid := fun r c => r = .receptioPerfectivaSineCorruptione ∧ c ≠ .deus
    }
    intellectusAgensIntrinsicus := {
      simpliciter  := fun _ => False
      secundumQuid := fun r c =>
        (r = .causaUniversalisSeparataDeus ∧ c = .deus) ∨
        (r = .virtusParticipataInAnima ∧ (c = .anima1 ∨ c = .anima2))
    }
    memoriaInIntellectu := {
      simpliciter  := fun _ => False
      secundumQuid := fun r c => r = .conservatioSpecierumIntelligibilium ∧ c = .anima1
    }
    obedientiaSensitivaRationi := {
      simpliciter  := fun f => f = .concupiscibilis ∨ f = .irascibilis
      secundumQuid := fun r f => r = .resistentiaPropria ∧ (f = .concupiscibilis ∨ f = .irascibilis)
    }
    eminentiaVoluntatisSupraIntellect := {
      simpliciter  := fun _ => False
      secundumQuid := fun r c => r = .comparatioAdObiectumSuperiusUtDeus ∧ c = .anima1
    }
    divisioIrascConcInVoluntate := {
      simpliciter  := fun _ => False
      secundumQuid := fun r c => r = .metaphoriceDictum ∧ c = .anima1
    }
    imperiumRationis := fun _ => .politicusEtRegalis
    necessitasVoluntatis := fun g => g = .naturalisFinis
    movetPotentiam := fun a b m =>
      (a = .intellectusPossibilis ∧ b = .voluntas ∧ m = .perModumFinisEtSpecificationis) ∨
      (a = .voluntas ∧ b = .intellectusPossibilis ∧ m = .perModumAgentisEtExercitii)
    modusIudiciiHominis := .iudiciumRationisCollativum
    modusIudiciiAnimalis := .iudiciumNaturaleInstinctus
    genusActusElectionis := GenusActus.actusHumanus
    hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
    hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
    hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
    replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    inDeoIntellectusEstEssentia := True
    inAnimaIntellectusEstEssentia := False
    intellectusPossibilisInPotentiaAdIntellig := True
    resMaterialesInPotentiaIntelligibiles := True
    habetIntellectumAgentem := True
    abstractioExPhantasmatibus := True
    intellectusAgensUnusOmnium := False
    memoriaInIntellectuConservatSpecies := True
    memoriaIntellectivaApprehenditPraeteritum := False
    speculativusOrdinaturAdVerum := True
    practicusOrdinaturAdOpus := True
    synderesisPrincipiaPracticaNaturalia := True
    conscientiaApplicatScientiamAdActum := True
    appetitusElicitusSequiturApprehensionem := True
    appetitusTenditInRemInSe := True
    appetitusEstPotentiaCognitiva := False
    bonumSensibileObiectumAppetitusSensitivi := True
    bonumUniversaleObiectumVoluntatis := True
    sensualitasAppetitivaTantum := True
    sensualitasEstPotentiaCognitiva := False
    bonumSensibileObiectumConcupiscibilis := True
    bonumArduumObiectumIrascibilis := True
    obedientiaCorporalisExigeOrganum := fun C =>
      C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium ∧ C.elementaQuattuorLocusNat
    voluntasVultFinemUltimumExNecessitate := True
    necessitasFinisExSuppositione := True
    voluntasVultOmniaExNecessitate := False
    bonumParticulareSineConnexioneNecessaria := True
    bonumParticulareNecessitateAbsoluta := False
    homoHabetLiberumArbitrium := True
    animalBrutumHabetLiberumArbitrium := False
    liberumArbitriumEssentialiterAppetitivum := True
    liberumArbitriumEstCognitivum := False
    liberumArbitriumPraesupponitConsilium := True
    electioActusPropriusLiberiArbitrii := True
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, (fun _ _ _ _ => Iff.rfl), (fun _ _ => Iff.rfl),
      (fun _ _ => Iff.rfl), (fun _ _ => Iff.rfl), (fun _ _ => Iff.rfl), ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf, ObjectionTag.toNat] at hO <;>
        first
        | exact Or.inr (by decide)
        | exact Or.inl ⟨.res1, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res5, .refutedPremise, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide,
        by intro r m; simp [M, disputatioOf]⟩
  · -- CoreQ79_DePotentiisIntellectivis
    refine ⟨⟨rfl, rfl, rfl, rfl, (by decide), trivial, id, rfl⟩,
      ⟨id, id, (by simp [M]), (by simp [M]), trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨(by simp [M]), (by simp [M]), rfl⟩,
      ⟨id, (by decide)⟩,
      ⟨trivial, id, (by simp [M]), (by simp [M])⟩,
      ⟨(by simp [M, distFac]), (by decide), (by simp [M])⟩,
      ⟨(by simp [M, distFac]), (by decide), (by simp [M]), (by decide)⟩,
      ⟨(by simp [M, distFac]), (by decide), (by simp [M]), (by decide)⟩,
      ⟨rfl, (by decide), (by simp [M])⟩,
      ⟨trivial, trivial, (by simp [M, distFac]), (by decide), (by simp [M]), (by decide)⟩,
      ⟨rfl, (by decide), trivial⟩,
      ⟨rfl, (by decide), (by decide), trivial⟩⟩
  · -- CoreQ80_DePotentiisAppetitivis
    exact ⟨⟨rfl, trivial, trivial, id⟩,
      ⟨(by simp [M, distFac]), (by decide), (by simp [M]), trivial, trivial⟩⟩
  · -- CoreQ81_DeSensualitate
    exact ⟨⟨trivial, id, rfl, (by simp [M, distFac])⟩,
      ⟨(by simp [M, distFac]), (by decide), (by simp [M]), rfl, rfl, trivial, trivial⟩,
      ⟨(by simp [M]), (by simp [M]), (by simp [M]), (by simp [M]),
        rfl, rfl, (by decide), (by decide), (fun _ _ => rfl)⟩⟩
  · -- CoreQ82_DeVoluntate
    exact ⟨⟨(by simp [M]), rfl, trivial, trivial⟩,
      ⟨id, trivial, id⟩,
      ⟨id, (by simp [M]), (by simp [M]), (by simp [M])⟩,
      ⟨(by simp [M]), (by simp [M])⟩,
      ⟨id, (by simp [M])⟩⟩
  · -- CoreQ83_DeLiberoArbitrio
    exact ⟨⟨trivial, rfl, rfl, id, rfl⟩,
      ⟨rfl, (by decide), (by decide)⟩,
      ⟨trivial, id, trivial, trivial⟩,
      ⟨(by simp [M, distFac]), (by decide), (by simp [M]), (by decide)⟩⟩

/-- Metaphysical independence: `RespondeoBody` (and flagged `thm_I_q81_a3`) remain satisfiable even when `IP-PHYS-0791` fails under `ModernDetachedCosmology`. -/
theorem respondeoBody_independent_of_phys_cosmology :
    (∃ M : I_Q79_Q83_DeHomineState, RespondeoBody M ∧
      M.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
      M.imperiumRationis .irascibilis = .politicusEtRegalis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine.ip_phys_0791_organa_corporalia_et_complexio_elementalis
      ModernDetachedCosmology detachedPhysIP := by
  rcases respondeoBody_consistent with ⟨M, hB⟩
  have h := thm_I_q81_a3 M hB
  exact ⟨⟨M, hB, h.2.2.2.2.1, h.2.2.2.2.2.1⟩,
    core_ip_independent_of_phys_cosmology.2⟩

end FormalSumma.Adjudicated.I_Q79_Q83_DeHomine
