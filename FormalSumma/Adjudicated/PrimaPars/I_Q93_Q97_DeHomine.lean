import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q93_Q97_DeHomine

/-!
@provenance st_id="I.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Vestigium", "Mens", "Natura", "Ratio", "Esse", "Gratia", "Virtus", "Beatitudo", "Dominium", "BonumCommune", "Simpliciter", "SecundumQuid", "Conveniens", "CorpusCaeleste"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae, Prima Pars, qq. 93-97 (I_Q93_Q97_DeHomine, 25 articles): the image and likeness of God in man (q. 93), the intellect of the first man in the state of innocence (q. 94), grace, passions, virtues, and merit in innocence (q. 95), natural mastership over creatures and non-servile political governance among men (q. 96), and preternatural immortality, passibility secundum quid, animal need for food, and the tree of life (q. 97). Imports Kernel interfaces and explicit ImplicitPremisesI_Q93_Q97_DeHomine (IP-0931..IP-0971), encodes all 8 non-bijective Disputatio topologies (I.q93.a4, I.q93.a5, I.q94.a2, I.q96.a2, I.q96.a4, I.q97.a1, I.q97.a2, I.q97.a4), and preserves strict invariance against PhysicalCosmology (IP-PHYS-0931 in flagged article I.q97.a1)."
-/

namespace FormalSumma.Adjudicated.I_Q93_Q97_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q93_Q97_DeHomine

/-! ## Auxiliary Structural & Many-to-Many Disputatio Types -/

/-- Canonical identifiers for all 25 articles in cluster `I_Q93_Q97_DeHomine`. -/
inductive ArticulusCluster where
  | I_q93_a1 | I_q93_a2 | I_q93_a3 | I_q93_a4 | I_q93_a5 | I_q93_a6 | I_q93_a7 | I_q93_a8 | I_q93_a9
  | I_q94_a1 | I_q94_a2 | I_q94_a3 | I_q94_a4
  | I_q95_a1 | I_q95_a2 | I_q95_a3 | I_q95_a4
  | I_q96_a1 | I_q96_a2 | I_q96_a3 | I_q96_a4
  | I_q97_a1 | I_q97_a2 | I_q97_a3 | I_q97_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance tag. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q93_a1 => ⟨"I.q93.a1"⟩
  | .I_q93_a2 => ⟨"I.q93.a2"⟩
  | .I_q93_a3 => ⟨"I.q93.a3"⟩
  | .I_q93_a4 => ⟨"I.q93.a4"⟩
  | .I_q93_a5 => ⟨"I.q93.a5"⟩
  | .I_q93_a6 => ⟨"I.q93.a6"⟩
  | .I_q93_a7 => ⟨"I.q93.a7"⟩
  | .I_q93_a8 => ⟨"I.q93.a8"⟩
  | .I_q93_a9 => ⟨"I.q93.a9"⟩
  | .I_q94_a1 => ⟨"I.q94.a1"⟩
  | .I_q94_a2 => ⟨"I.q94.a2"⟩
  | .I_q94_a3 => ⟨"I.q94.a3"⟩
  | .I_q94_a4 => ⟨"I.q94.a4"⟩
  | .I_q95_a1 => ⟨"I.q95.a1"⟩
  | .I_q95_a2 => ⟨"I.q95.a2"⟩
  | .I_q95_a3 => ⟨"I.q95.a3"⟩
  | .I_q95_a4 => ⟨"I.q95.a4"⟩
  | .I_q96_a1 => ⟨"I.q96.a1"⟩
  | .I_q96_a2 => ⟨"I.q96.a2"⟩
  | .I_q96_a3 => ⟨"I.q96.a3"⟩
  | .I_q96_a4 => ⟨"I.q96.a4"⟩
  | .I_q97_a1 => ⟨"I.q97.a1"⟩
  | .I_q97_a2 => ⟨"I.q97.a2"⟩
  | .I_q97_a3 => ⟨"I.q97.a3"⟩
  | .I_q97_a4 => ⟨"I.q97.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q95.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Sed contra tags (up to 2 in `I.q97.a4`). -/
inductive SedContraTag where
  | sc1 | sc2
  deriving DecidableEq, Repr

/-- Unified disputatio target node accommodating objections and `Sed contra` authorities. -/
inductive DisputatioTarget where
  | obj (tag : ObjectionTag)
  | sc  (tag : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeo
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

/-- Exact packet-grounded *Disputatio* signature for all 25 articles in `I_Q93_Q97_DeHomine`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q93_a1 => ⟨.I_q93_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q93_a2 => ⟨.I_q93_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q93_a3 => ⟨.I_q93_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  -- Non-bijective: 3 OBJ, 1 SC, 2 RES; RES_2 resolves both OBJ_2 and OBJ_3
  | .I_q93_a4 => ⟨.I_q93_a4, 3, 1, 2, false, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res2, .obj .obj3, .refutedPremise)]⟩
  -- Non-bijective: 4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2
  | .I_q93_a5 => ⟨.I_q93_a5, 4, 1, 2, false, [.obj1, .obj2],
      [(.res1, .obj .obj3, .refutedPremise),
       (.res2, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q93_a6 => ⟨.I_q93_a6, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q93_a7 => ⟨.I_q93_a7, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q93_a8 => ⟨.I_q93_a8, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q93_a9 => ⟨.I_q93_a9, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q94_a1 => ⟨.I_q94_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  -- Non-bijective: 3 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1
  | .I_q94_a2 => ⟨.I_q94_a2, 3, 1, 2, false, [.obj1],
      [(.res1, .obj .obj2, .refutedPremise),
       (.res2, .obj .obj3, .refutedPremise)]⟩
  | .I_q94_a3 => ⟨.I_q94_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q94_a4 => ⟨.I_q94_a4, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q95_a1 => ⟨.I_q95_a1, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩
  | .I_q95_a2 => ⟨.I_q95_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q95_a3 => ⟨.I_q95_a3, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .distinguishedSecundumQuid),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q95_a4 => ⟨.I_q95_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q96_a1 => ⟨.I_q96_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  -- Non-bijective: 3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  | .I_q96_a2 => ⟨.I_q96_a2, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q96_a3 => ⟨.I_q96_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  -- Non-bijective: 3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  | .I_q96_a4 => ⟨.I_q96_a4, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  -- Non-bijective: 4 OBJ, 1 SC, 3 RES; DirectResp: OBJ_2
  | .I_q97_a1 => ⟨.I_q97_a1, 4, 1, 3, false, [.obj2],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj3, .refutedPremise),
       (.res3, .obj .obj4, .refutedPremise)]⟩
  -- Non-bijective: 4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2
  | .I_q97_a2 => ⟨.I_q97_a2, 4, 1, 2, false, [.obj1, .obj2],
      [(.res1, .obj .obj3, .refutedPremise),
       (.res2, .obj .obj4, .refutedPremise)]⟩
  | .I_q97_a3 => ⟨.I_q97_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  -- Non-bijective: 3 OBJ, 2 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  | .I_q97_a4 => ⟨.I_q97_a4, 3, 2, 0, false, [.obj1, .obj2, .obj3], []⟩

/-- Exact list of the eight non-bijective *Disputatio* articles in `I_Q93_Q97_DeHomine`. -/
def nonBijectiveArticles : List ArticulusCluster :=
  [.I_q93_a4, .I_q93_a5, .I_q94_a2, .I_q96_a2, .I_q96_a4, .I_q97_a1, .I_q97_a2, .I_q97_a4]

/-! ## Domain-Specific Classifications (QQ. 93–97) -/

/-- Three grades of creaturely likeness to God (`I.q93.a2`, `a6`): existence, life, and understanding. -/
inductive GradusSimilitudinisImago where
  | secundumEsse
  | secundumVivere
  | secundumIntelligere
  deriving DecidableEq, Repr

/-- Respects comparing angels and men as to the image of God (`I.q93.a3`). -/
inductive RespectusImaginisComparatio where
  | naturaIntellectualisPrincipaliter
  | accidentaliterCorporalia
  deriving DecidableEq, Repr

/-- Threefold image of God in man (`I.q93.a4`): creation (natural aptitude), re-creation (grace), likeness (glory). -/
inductive GradusImaginisInHomine where
  | creationisAptitudoNaturalis
  | recreationisGratia
  | similitudinisGloria
  deriving DecidableEq, Repr

/-- Twofold relation of *similitudo* to *imago* (`I.q93.a9`): general preamble vs. subsequent virtuous perfection. -/
inductive RespectusSimilitudinis where
  | praeambulaCommunior
  | subsequensPerfectioVirtutis
  deriving DecidableEq, Repr

/-- Modes of knowing God (`I.q94.a1`): through His Essence, through intelligible effects, or through sensible things. -/
inductive ModusCognitionisDei where
  | perEssentiam
  | perEffectusIntelligibiles
  | perSensibilia
  deriving DecidableEq, Repr

/-- Dionysian threefold movement of the human soul (`I.q94.a2`). -/
inductive GradusMotusAnimae where
  | exExterioribusAdSeipsam
  | adSuperioraAngelica
  | adSummumBonumDeum
  deriving DecidableEq, Repr

/-- Twofold sense of deception examined in `I.q94.a4`. -/
inductive ModusDeceptionis where
  | opinioSineAssensu
  | assensusFalso
  deriving DecidableEq, Repr

/-- Passions of the sensual appetite examined in `I.q95.a2`. -/
inductive PassioAnimae where
  | amor
  | gaudium
  | desiderium
  | spes
  | timor
  | dolor
  deriving DecidableEq, Repr

/-- Classification of virtues in the state of innocence (`I.q95.a3`). -/
inductive SpeciesVirtutisStatus where
  | sineImperfectione
  | cumImperfectioneCompatibili
  | cumImperfectioneIncompatibili
  deriving DecidableEq, Repr

/-- Threefold measure of merit degree (`I.q95.a4`). -/
inductive MensuraMeriti where
  | exRadiceCaritatis
  | exQuantitateOperisAbsoluta
  | exQuantitateOperisProportionali
  deriving DecidableEq, Repr

/-- Four grades contained in man as microcosm (`I.q96.a2`). -/
inductive PotentiaHominisAdDominium where
  | ratio
  | viresSensitivae
  | viresNaturales
  | corpusIpsum
  deriving DecidableEq, Repr

/-- Modes of mastership (`I.q96.a2`, `a4`): commanding, using, directing free persons, vs. servile subjection. -/
inductive ModusDominii where
  | imperando
  | utendo
  | dirigendoLiberumAdBonumCommune
  | dominiumServileAdUtilitatemPropriam
  deriving DecidableEq, Repr

/-- Four respects of human inequality in the state of innocence (`I.q96.a3`). -/
inductive DimensionesInaequalitatis where
  | sexus
  | aetas
  | iustitiaEtScientia
  | corpus
  deriving DecidableEq, Repr

/-- Threefold mode of incorruptibility (`I.q97.a1`). -/
inductive ModusIncorruptibilitatis where
  | exParteMateriae
  | exParteFormaeGloria
  | exParteCausaeEfficientis
  deriving DecidableEq, Repr

/-- Two senses of passion (`I.q97.a2`): destructive alteration (*proprie*) vs. perfecting reception (*communiter*). -/
inductive SensusPassionis where
  | passioProprieTransmutans
  | passioCommuniterPerficiens
  deriving DecidableEq, Repr

/-- Contrast of human bodily life (`I.q97.a3`): animal life of innocence vs. spiritual life after resurrection. -/
inductive StatusVitaeHumanae where
  | vitaAnimalisInnocentiae
  | vitaSpiritualisResurrectionis
  deriving DecidableEq, Repr

/-! ## Canonical Carrier State (`I_Q93_Q97_DeHomineState`) -/

/--
@provenance st_id="I.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Vestigium", "Mens", "Gratia", "Virtus", "Dominium", "BonumCommune"]
@english_summary "Open canonical state record for ST I, qq. 93-97 (25 articles, De Homine). All substantive Thomistic claims and Disputatio soundness conditions are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ cleanly and flip individual Prop fields to build counterfeit-satisfiable mutants."
-/
structure I_Q93_Q97_DeHomineState where
  -- Explicit isolated bridge assumptions (IP-0931..IP-0971)
  ip                                          : ImplicitPremisesI_Q93_Q97_DeHomine
  -- Core Kernel backbones
  U                                           : Type
  ontologia                                   : OntologiaPrima U
  E                                           : Type
  trinitas                                    : SystemaTrinitarium E
  ordoModalis                                 : OrdoModalis
  Actus                                       : Type
  lexGovernance                               : Lex Actus
  deus                                        : U
  angelus                                     : U
  homoInnocentia                              : U
  homoIustus                                  : U
  homoBeatus                                  : U
  homoPeccator                                : U
  creaturaIrrationalis                        : U
  -- Many-to-many Disputatio interface
  hasObjection                                : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                : ArticulusCluster → SedContraTag → Prop
  hasReply                                    : ArticulusCluster → ReplyTag → Prop
  replyResolvesTarget                         : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                     : ArticulusCluster → ObjectionTag → Prop
  -- Question 93: Image of God in Man (aa. 1-9)
  estImagoDei                                 : U → Prop
  estVestigiumDei                             : U → Prop
  estSimilitudoDei                            : U → Prop
  exemplarInfinitumExceditCopy                : Prop
  imagoAdditOriginemExAlio                    : Prop
  imagoPerfectaExigitAequalitatem             : Prop
  imagoInHomineEstAequalis                    : Prop
  imagoInHomineImperfectaAdDeum               : Prop
  imagoRequiratSimilitudinemSpeciei           : Prop
  similitudoInSolisGenericisSufficit          : Prop
  gradusSimilitudinisCreaturae                : U → GradusSimilitudinisImago
  imagoDeiProprieInCreaturaIntellectuali      : U → Prop
  imagoDeiInIrrationali                       : Prop
  imagoDeiAngelusVsHomoQual                   : QualifiedPred U RespectusImaginisComparatio
  angelusMagisAdImaginemSimpliciter           : Prop
  homoMagisAdImaginemAccidentaliter           : Prop
  habetGradumImaginis                         : U → GradusImaginisInHomine → Prop
  omnisHomoHabetAptitudinemNaturalem          : Prop
  imagoEstSecundumNaturamDivinam              : U → Prop
  imagoEstSecundumTrinitatemPersonarum        : U → Prop
  distinctioPersonarumSecundumOriginem        : Prop
  imagoInHomineSecundumMentemTantum           : U → Prop
  vestigiumInPartibusInferioribus             : U → Prop
  imagoPrimoEtPrincipaliterInActibus          : U → Prop
  imagoSecundarioInPotentiisEtHabitibus       : U → Prop
  verbumCordisExNotitia                       : U → Prop
  amorProcedensExVerbo                        : U → Prop
  obiectumDiversificatSpeciemVerbiEtAmoris    : Prop
  imagoAttingitDeumUtObiectum                 : U → Prop
  imagoInConversioneAdSeTantumSineDeo         : Prop
  similitudoDistinguiturAbImagine             : Prop
  similitudoQual                              : QualifiedPred U RespectusSimilitudinis
  -- Question 94: Intellect of the First Man (aa. 1-4)
  viditDeumPerEssentiamInStatuOrdinario       : U → Prop
  visioEssentiaeImmutabiliterFigitInBono      : Prop
  modusCognitionisDei                         : U → ModusCognitionisDei
  cognovitDeumClariusQuamNosNunc              : U → Prop
  impediturASensibilibus                      : U → Prop
  viditAngelosPerEssentiam                    : U → Prop
  animaConiunctaIntelligitPerPhantasmata      : U → Prop
  gradusMotusContemplationis                  : GradusMotusAnimae → Prop
  perfectumPraeceditImperfectumInNatura       : Prop
  primusHomoInstitutusUtPrincipiumAliorum     : Prop
  habuitScientiamOmniumNaturalium             : U → Prop
  habuitScientiamSupernaturalemNecessariam    : U → Prop
  habuitScientiamCogitationumEtContingentium  : U → Prop
  potuitDecipiQual                            : QualifiedPred U ModusDeceptionis
  falsumEstMalumIntellectus                   : Prop
  intellectusCircaPropriumObiectumSemperVerus : Prop
  -- Question 95: Grace, Passions, Virtues, Merit (aa. 1-4)
  creatusInGratia                             : U → Prop
  rectitudoPrimiStatusTriumSubiectionum       : Prop
  ratioSubiectaDeoCausaInferiorum             : Prop
  subiectioInferiorumExNaturaTantum           : Prop
  habuitPassionemAnimae                       : U → PassioAnimae → Prop
  passionesSequebanturIudiciumRationis        : U → Prop
  passionesPraeveniebantRationem              : U → Prop
  habuitVirtutemInHabitu                      : U → SpeciesVirtutisStatus → Prop
  habuitVirtutemInActu                        : U → SpeciesVirtutisStatus → Prop
  virtutesInnocentiaeQual                     : QualifiedPred U SpeciesVirtutisStatus
  operaInnocentiaeMagisMeritoria              : MensuraMeriti → Prop
  gratiaInnocentiaeCopiosiorSineObstaculo     : Prop
  -- Question 96: Mastership and Equality in Innocence (aa. 1-4)
  dominabaturAnimalibusOmnibus                : U → Prop
  imperfectumOrdinaturAdPerfectum             : Prop
  prudentiaUniversalisHominisVsParticipata    : Prop
  dominabaturAngelis                          : U → Prop
  dominiumSuperCreaturasModus                 : U → PotentiaHominisAdDominium → ModusDominii → Prop
  homoContinetQuodammodoOmnia                 : Prop
  inaequalitasInInnocentia                    : DimensionesInaequalitatis → Prop
  omnesFuissentAequalesSimpliciter            : Prop
  liberEstCausaSuiServusAdAlium               : Prop
  analogiaDominii                             : AnalogiaEntis
  dominiumServileInInnocentia                 : Prop
  dominiumDirectivumAdBonumCommune            : Prop
  homoEstNaturaliterAnimalSociale             : Prop
  -- Question 97: Preservation of the Individual (aa. 1-4)
  incorruptibilitasInInnocentiaModus          : ModusIncorruptibilitatis → Prop
  immortalisExGratiaAnimamConservante         : U → Prop
  corpusHominisExSeDissolubile                : Prop
  passibilisInInnocentia                      : SensusPassionis → Prop
  impassibilisQual                            : QualifiedPred U SensusPassionis
  statusVitaeInInnocentia                     : StatusVitaeHumanae
  indigebatCibisInInnocentia                  : U → Prop
  indigebitCibisPostResurrectionem            : Prop
  animaOperaturPerVegetativamInInnocentia     : U → Prop
  lignumVitaeCausabatImmortalitatemQual       : QualifiedPred U ModusIncorruptibilitatis
  lignumVitaePraeservabatADefectioneHumidi    : Prop
  virtusLigniVitaeFinitaAdTempusDeterminatum  : Prop

/-! ## Explicit Bridge, Disputatio, and Doctrinal Clauses -/

/-- Activates all five isolated bridge assumptions (`IP-0931`..`IP-0971`). -/
def ImplicitPremisesActive (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.ip.ip_0931_imago_mentis_et_repraesentatio_trinitatis ∧
  M.ip.ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata ∧
  M.ip.ip_0951_rectitudo_gratiae_passiones_et_virtutes ∧
  M.ip.ip_0961_ordo_dominii_naturalis_et_bonum_commune ∧
  M.ip.ip_0971_incorruptibilitas_efficientis_et_vita_animalis

/-- Packet-faithful soundness of all 8 non-bijective *Disputatio* topologies in `I_Q93_Q97_DeHomine`. -/
def NonBijectiveDisputatioWellFormed (M : I_Q93_Q97_DeHomineState) : Prop :=
  -- I.q93.a4: 3 OBJ, 1 SC, 2 RES; RES_2 resolves both OBJ_2 and OBJ_3
  (M.hasObjection .I_q93_a4 .obj1 ∧ M.hasObjection .I_q93_a4 .obj2 ∧ M.hasObjection .I_q93_a4 .obj3 ∧
   ¬ M.hasObjection .I_q93_a4 .obj4 ∧
   M.hasSedContra .I_q93_a4 .sc1 ∧ ¬ M.hasSedContra .I_q93_a4 .sc2 ∧
   M.hasReply .I_q93_a4 .res1 ∧ M.hasReply .I_q93_a4 .res2 ∧ ¬ M.hasReply .I_q93_a4 .res3 ∧
   M.replyResolvesTarget .I_q93_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q93_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q93_a4 .res2 (.obj .obj3) .refutedPremise ∧
   (disputatioOf .I_q93_a4).bijective = false) ∧
  -- I.q93.a5: 4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2
  (M.hasObjection .I_q93_a5 .obj1 ∧ M.hasObjection .I_q93_a5 .obj2 ∧
   M.hasObjection .I_q93_a5 .obj3 ∧ M.hasObjection .I_q93_a5 .obj4 ∧
   ¬ M.hasObjection .I_q93_a5 .obj5 ∧
   M.hasSedContra .I_q93_a5 .sc1 ∧ ¬ M.hasSedContra .I_q93_a5 .sc2 ∧
   M.hasReply .I_q93_a5 .res1 ∧ M.hasReply .I_q93_a5 .res2 ∧ ¬ M.hasReply .I_q93_a5 .res3 ∧
   M.replyResolvesTarget .I_q93_a5 .res1 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q93_a5 .res2 (.obj .obj4) .distinguishedSecundumQuid ∧
   M.directRespondeoResolves .I_q93_a5 .obj1 ∧
   M.directRespondeoResolves .I_q93_a5 .obj2 ∧
   (disputatioOf .I_q93_a5).bijective = false) ∧
  -- I.q94.a2: 3 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1
  (M.hasObjection .I_q94_a2 .obj1 ∧ M.hasObjection .I_q94_a2 .obj2 ∧ M.hasObjection .I_q94_a2 .obj3 ∧
   ¬ M.hasObjection .I_q94_a2 .obj4 ∧
   M.hasSedContra .I_q94_a2 .sc1 ∧ ¬ M.hasSedContra .I_q94_a2 .sc2 ∧
   M.hasReply .I_q94_a2 .res1 ∧ M.hasReply .I_q94_a2 .res2 ∧ ¬ M.hasReply .I_q94_a2 .res3 ∧
   M.replyResolvesTarget .I_q94_a2 .res1 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q94_a2 .res2 (.obj .obj3) .refutedPremise ∧
   M.directRespondeoResolves .I_q94_a2 .obj1 ∧
   (disputatioOf .I_q94_a2).bijective = false) ∧
  -- I.q96.a2: 3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  (M.hasObjection .I_q96_a2 .obj1 ∧ M.hasObjection .I_q96_a2 .obj2 ∧ M.hasObjection .I_q96_a2 .obj3 ∧
   ¬ M.hasObjection .I_q96_a2 .obj4 ∧
   M.hasSedContra .I_q96_a2 .sc1 ∧ ¬ M.hasSedContra .I_q96_a2 .sc2 ∧
   (∀ r, ¬ M.hasReply .I_q96_a2 r) ∧
   M.directRespondeoResolves .I_q96_a2 .obj1 ∧
   M.directRespondeoResolves .I_q96_a2 .obj2 ∧
   M.directRespondeoResolves .I_q96_a2 .obj3 ∧
   (disputatioOf .I_q96_a2).bijective = false) ∧
  -- I.q96.a4: 3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  (M.hasObjection .I_q96_a4 .obj1 ∧ M.hasObjection .I_q96_a4 .obj2 ∧ M.hasObjection .I_q96_a4 .obj3 ∧
   ¬ M.hasObjection .I_q96_a4 .obj4 ∧
   M.hasSedContra .I_q96_a4 .sc1 ∧ ¬ M.hasSedContra .I_q96_a4 .sc2 ∧
   (∀ r, ¬ M.hasReply .I_q96_a4 r) ∧
   M.directRespondeoResolves .I_q96_a4 .obj1 ∧
   M.directRespondeoResolves .I_q96_a4 .obj2 ∧
   M.directRespondeoResolves .I_q96_a4 .obj3 ∧
   (disputatioOf .I_q96_a4).bijective = false) ∧
  -- I.q97.a1: 4 OBJ, 1 SC, 3 RES; DirectResp: OBJ_2
  (M.hasObjection .I_q97_a1 .obj1 ∧ M.hasObjection .I_q97_a1 .obj2 ∧
   M.hasObjection .I_q97_a1 .obj3 ∧ M.hasObjection .I_q97_a1 .obj4 ∧
   ¬ M.hasObjection .I_q97_a1 .obj5 ∧
   M.hasSedContra .I_q97_a1 .sc1 ∧ ¬ M.hasSedContra .I_q97_a1 .sc2 ∧
   M.hasReply .I_q97_a1 .res1 ∧ M.hasReply .I_q97_a1 .res2 ∧ M.hasReply .I_q97_a1 .res3 ∧
   ¬ M.hasReply .I_q97_a1 .res4 ∧
   M.replyResolvesTarget .I_q97_a1 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q97_a1 .res2 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q97_a1 .res3 (.obj .obj4) .refutedPremise ∧
   M.directRespondeoResolves .I_q97_a1 .obj2 ∧
   (disputatioOf .I_q97_a1).bijective = false) ∧
  -- I.q97.a2: 4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2
  (M.hasObjection .I_q97_a2 .obj1 ∧ M.hasObjection .I_q97_a2 .obj2 ∧
   M.hasObjection .I_q97_a2 .obj3 ∧ M.hasObjection .I_q97_a2 .obj4 ∧
   ¬ M.hasObjection .I_q97_a2 .obj5 ∧
   M.hasSedContra .I_q97_a2 .sc1 ∧ ¬ M.hasSedContra .I_q97_a2 .sc2 ∧
   M.hasReply .I_q97_a2 .res1 ∧ M.hasReply .I_q97_a2 .res2 ∧ ¬ M.hasReply .I_q97_a2 .res3 ∧
   M.replyResolvesTarget .I_q97_a2 .res1 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q97_a2 .res2 (.obj .obj4) .refutedPremise ∧
   M.directRespondeoResolves .I_q97_a2 .obj1 ∧
   M.directRespondeoResolves .I_q97_a2 .obj2 ∧
   (disputatioOf .I_q97_a2).bijective = false) ∧
  -- I.q97.a4: 3 OBJ, 2 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  (M.hasObjection .I_q97_a4 .obj1 ∧ M.hasObjection .I_q97_a4 .obj2 ∧ M.hasObjection .I_q97_a4 .obj3 ∧
   ¬ M.hasObjection .I_q97_a4 .obj4 ∧
   M.hasSedContra .I_q97_a4 .sc1 ∧ M.hasSedContra .I_q97_a4 .sc2 ∧
   (∀ r, ¬ M.hasReply .I_q97_a4 r) ∧
   M.directRespondeoResolves .I_q97_a4 .obj1 ∧
   M.directRespondeoResolves .I_q97_a4 .obj2 ∧
   M.directRespondeoResolves .I_q97_a4 .obj3 ∧
   (disputatioOf .I_q97_a4).bijective = false)

/-- Full packet-faithful *Disputatio* soundness across all 25 articles (8 non-bijective + 17 bijective). -/
def DisputatioWellFormed (M : I_Q93_Q97_DeHomineState) : Prop :=
  NonBijectiveDisputatioWellFormed M ∧
  (∀ a r t m, (r, t, m) ∈ (disputatioOf a).replyMappings →
    M.replyResolvesTarget a r t m) ∧
  (∀ a o, o ∈ (disputatioOf a).directRespObjs →
    M.directRespondeoResolves a o) ∧
  (∀ a, a ∈ nonBijectiveArticles ↔ (disputatioOf a).bijective = false)

/-- `I.q93.a1`: The image of God is in man imperfectly (by imitation, without equality to the infinite exemplar). -/
def Prop_I_q93_a1 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.ontologia.gradus M.homoInnocentia = GradusEntis.substantiaCompositaRationalis ∧
  M.estImagoDei M.homoInnocentia ∧
  M.estSimilitudoDei M.homoInnocentia ∧
  M.imagoAdditOriginemExAlio ∧
  M.imagoPerfectaExigitAequalitatem ∧
  M.exemplarInfinitumExceditCopy ∧
  ¬ M.imagoInHomineEstAequalis ∧
  M.imagoInHomineImperfectaAdDeum

/-- `I.q93.a2`: Only intellectual creatures (angels and men) are properly to the image of God; irrational creatures lack specific likeness. -/
def Prop_I_q93_a2 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.ontologia.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
  M.ontologia.gradus M.creaturaIrrationalis = GradusEntis.substantiaCorporeaBruta ∧
  M.imagoRequiratSimilitudinemSpeciei ∧
  ¬ M.similitudoInSolisGenericisSufficit ∧
  M.gradusSimilitudinisCreaturae M.creaturaIrrationalis = .secundumEsse ∧
  M.gradusSimilitudinisCreaturae M.homoInnocentia = .secundumIntelligere ∧
  M.imagoDeiProprieInCreaturaIntellectuali M.angelus ∧
  M.imagoDeiProprieInCreaturaIntellectuali M.homoInnocentia ∧
  ¬ M.imagoDeiProprieInCreaturaIntellectuali M.creaturaIrrationalis ∧
  ¬ M.imagoDeiInIrrationali

/-- `I.q93.a3`: Angels are *simpliciter* more to the image of God than man (by superior intellectual nature), though man excels *secundum quid* in accidental similitudes. -/
def Prop_I_q93_a3 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.angelusMagisAdImaginemSimpliciter ∧
  M.homoMagisAdImaginemAccidentaliter ∧
  M.imagoDeiAngelusVsHomoQual.simpliciter M.angelus ∧
  ¬ M.imagoDeiAngelusVsHomoQual.simpliciter M.homoInnocentia ∧
  M.imagoDeiAngelusVsHomoQual.secundumQuid .naturaIntellectualisPrincipaliter M.angelus ∧
  M.imagoDeiAngelusVsHomoQual.secundumQuid .accidentaliterCorporalia M.homoInnocentia

/-- `I.q93.a4`: The image of God is found in every man by natural aptitude (image of creation), and further in the just (grace) and blessed (glory). -/
def Prop_I_q93_a4 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.omnisHomoHabetAptitudinemNaturalem ∧
  M.habetGradumImaginis M.homoPeccator .creationisAptitudoNaturalis ∧
  ¬ M.habetGradumImaginis M.homoPeccator .recreationisGratia ∧
  ¬ M.habetGradumImaginis M.homoPeccator .similitudinisGloria ∧
  M.habetGradumImaginis M.homoIustus .creationisAptitudoNaturalis ∧
  M.habetGradumImaginis M.homoIustus .recreationisGratia ∧
  ¬ M.habetGradumImaginis M.homoIustus .similitudinisGloria ∧
  M.habetGradumImaginis M.homoBeatus .creationisAptitudoNaturalis ∧
  M.habetGradumImaginis M.homoBeatus .recreationisGratia ∧
  M.habetGradumImaginis M.homoBeatus .similitudinisGloria

/-- `I.q93.a5`: The image of God is in man both according to the Divine Nature and according to the Trinity of Persons. -/
def Prop_I_q93_a5 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.distinctioPersonarumSecundumOriginem ∧
  M.imagoEstSecundumNaturamDivinam M.homoInnocentia ∧
  M.imagoEstSecundumTrinitatemPersonarum M.homoInnocentia

/-- `I.q93.a6`: The image of God is in man as regards the mind only; in the lower parts and body there is only a trace (*vestigium*). -/
def Prop_I_q93_a6 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.imagoInHomineSecundumMentemTantum M.homoInnocentia ∧
  M.vestigiumInPartibusInferioribus M.homoInnocentia ∧
  M.estVestigiumDei M.creaturaIrrationalis ∧
  ¬ M.estImagoDei M.creaturaIrrationalis

/-- `I.q93.a7`: The image of the Trinity is principally in the soul's actual acts (word and love), and secondarily in its habits and powers. -/
def Prop_I_q93_a7 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.imagoPrimoEtPrincipaliterInActibus M.homoInnocentia ∧
  M.imagoSecundarioInPotentiisEtHabitibus M.homoInnocentia ∧
  M.verbumCordisExNotitia M.homoInnocentia ∧
  M.amorProcedensExVerbo M.homoInnocentia

/-- `I.q93.a8`: The image of the Trinity is in the soul insofar as it turns to God (directly or indirectly) as its object. -/
def Prop_I_q93_a8 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.obiectumDiversificatSpeciemVerbiEtAmoris ∧
  M.imagoAttingitDeumUtObiectum M.homoInnocentia ∧
  ¬ M.imagoInConversioneAdSeTantumSineDeo

/-- `I.q93.a9`: Likeness is distinguished from image both as a more general preamble and as the subsequent virtuous perfection of the image. -/
def Prop_I_q93_a9 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.similitudoDistinguiturAbImagine ∧
  M.similitudoQual.secundumQuid .praeambulaCommunior M.homoInnocentia ∧
  M.similitudoQual.secundumQuid .subsequensPerfectioVirtutis M.homoInnocentia

/-- `I.q94.a1`: In his ordinary state the first man did not see God through His Essence (otherwise he could not have sinned), yet knew God more clearly than we now do through intelligible effects. -/
def Prop_I_q94_a1 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.visioEssentiaeImmutabiliterFigitInBono ∧
  ¬ M.viditDeumPerEssentiamInStatuOrdinario M.homoInnocentia ∧
  M.modusCognitionisDei M.homoInnocentia = .perEffectusIntelligibiles ∧
  M.cognovitDeumClariusQuamNosNunc M.homoInnocentia ∧
  ¬ M.impediturASensibilibus M.homoInnocentia

/-- `I.q94.a2`: Adam in innocence did not see angels through their essence, since the united human soul understands connaturally by turning to phantasms. -/
def Prop_I_q94_a2 (M : I_Q93_Q97_DeHomineState) : Prop :=
  ¬ M.viditAngelosPerEssentiam M.homoInnocentia ∧
  M.animaConiunctaIntelligitPerPhantasmata M.homoInnocentia ∧
  M.gradusMotusContemplationis .exExterioribusAdSeipsam ∧
  M.gradusMotusContemplationis .adSuperioraAngelica ∧
  M.gradusMotusContemplationis .adSummumBonumDeum

/-- `I.q94.a3`: The first man knew all natural truths and necessary supernatural truths for governance, though not secret thoughts, future contingents, or useless singular facts. -/
def Prop_I_q94_a3 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.perfectumPraeceditImperfectumInNatura ∧
  M.primusHomoInstitutusUtPrincipiumAliorum ∧
  M.habuitScientiamOmniumNaturalium M.homoInnocentia ∧
  M.habuitScientiamSupernaturalemNecessariam M.homoInnocentia ∧
  ¬ M.habuitScientiamCogitationumEtContingentium M.homoInnocentia

/-- `I.q94.a4`: While innocence remained, man's intellect could not be deceived (neither by firm assent nor by false surmise), falsehood being the evil of the intellect. -/
def Prop_I_q94_a4 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.falsumEstMalumIntellectus ∧
  M.intellectusCircaPropriumObiectumSemperVerus ∧
  ¬ M.potuitDecipiQual.simpliciter M.homoInnocentia ∧
  ¬ M.potuitDecipiQual.secundumQuid .opinioSineAssensu M.homoInnocentia ∧
  ¬ M.potuitDecipiQual.secundumQuid .assensusFalso M.homoInnocentia

/-- `I.q95.a1`: The first man was created in grace, since the threefold rectitude of innocence had reason's supernatural subjection to God as its cause. -/
def Prop_I_q95_a1 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.creatusInGratia M.homoInnocentia ∧
  M.rectitudoPrimiStatusTriumSubiectionum ∧
  M.ratioSubiectaDeoCausaInferiorum ∧
  ¬ M.subiectioInferiorumExNaturaTantum

/-- `I.q95.a2`: Passions existed in the first man's soul only with respect to good (love, joy, desire, hope—never fear or sorrow) and always consequent upon reason's judgment. -/
def Prop_I_q95_a2 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.habuitPassionemAnimae M.homoInnocentia .amor ∧
  M.habuitPassionemAnimae M.homoInnocentia .gaudium ∧
  M.habuitPassionemAnimae M.homoInnocentia .desiderium ∧
  M.habuitPassionemAnimae M.homoInnocentia .spes ∧
  ¬ M.habuitPassionemAnimae M.homoInnocentia .timor ∧
  ¬ M.habuitPassionemAnimae M.homoInnocentia .dolor ∧
  M.passionesSequebanturIudiciumRationis M.homoInnocentia ∧
  ¬ M.passionesPraeveniebantRationem M.homoInnocentia

/-- `I.q95.a3`: Adam possessed all virtues in habit, and all in act except those whose acts presuppose sin or misery (like penance and mercy), which existed conditionally in habit. -/
def Prop_I_q95_a3 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.habuitVirtutemInHabitu M.homoInnocentia .sineImperfectione ∧
  M.habuitVirtutemInHabitu M.homoInnocentia .cumImperfectioneCompatibili ∧
  M.habuitVirtutemInHabitu M.homoInnocentia .cumImperfectioneIncompatibili ∧
  M.habuitVirtutemInActu M.homoInnocentia .sineImperfectione ∧
  M.habuitVirtutemInActu M.homoInnocentia .cumImperfectioneCompatibili ∧
  ¬ M.habuitVirtutemInActu M.homoInnocentia .cumImperfectioneIncompatibili ∧
  ¬ M.virtutesInnocentiaeQual.simpliciter M.homoInnocentia ∧
  M.virtutesInnocentiaeQual.secundumQuid .cumImperfectioneIncompatibili M.homoInnocentia

/-- `I.q95.a4`: The first man's actions were more meritorious in root (copious grace) and absolute degree, though less in proportional difficulty than ours after sin. -/
def Prop_I_q95_a4 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.gratiaInnocentiaeCopiosiorSineObstaculo ∧
  M.operaInnocentiaeMagisMeritoria .exRadiceCaritatis ∧
  M.operaInnocentiaeMagisMeritoria .exQuantitateOperisAbsoluta ∧
  ¬ M.operaInnocentiaeMagisMeritoria .exQuantitateOperisProportionali

/-- `I.q96.a1`: In innocence man had natural mastership over all animals by natural order, divine providence, and universal vs. participated prudence. -/
def Prop_I_q96_a1 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.imperfectumOrdinaturAdPerfectum ∧
  M.prudentiaUniversalisHominisVsParticipata ∧
  M.dominabaturAnimalibusOmnibus M.homoInnocentia

/-- `I.q96.a2`: Man had mastership over sub-rational creatures (commanding animals, using plants and inanimate bodies), but not over angels. -/
def Prop_I_q96_a2 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.homoContinetQuodammodoOmnia ∧
  ¬ M.dominabaturAngelis M.homoInnocentia ∧
  M.dominiumSuperCreaturasModus M.homoInnocentia .viresSensitivae .imperando ∧
  M.dominiumSuperCreaturasModus M.homoInnocentia .viresNaturales .utendo ∧
  M.dominiumSuperCreaturasModus M.homoInnocentia .corpusIpsum .utendo ∧
  ¬ M.dominiumSuperCreaturasModus M.homoInnocentia .viresNaturales .imperando

/-- `I.q96.a3`: Even in the state of innocence there would have been inequality of sex, age, justice and knowledge (via free will), and bodily disposition, without defect or fault. -/
def Prop_I_q96_a3 (M : I_Q93_Q97_DeHomineState) : Prop :=
  ¬ M.omnesFuissentAequalesSimpliciter ∧
  M.inaequalitasInInnocentia .sexus ∧
  M.inaequalitasInInnocentia .aetas ∧
  M.inaequalitasInInnocentia .iustitiaEtScientia ∧
  M.inaequalitasInInnocentia .corpus

/-- `I.q96.a4`: Distinguishing equivocal/analogical senses of *dominium*, servile subjection is excluded from innocence, while directive governance of free persons for the common good would have obtained. -/
def Prop_I_q96_a4 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.analogiaDominii ≠ AnalogiaEntis.univocum ∧
  M.liberEstCausaSuiServusAdAlium ∧
  M.homoEstNaturaliterAnimalSociale ∧
  estLexVera M.lexGovernance ∧
  ¬ M.dominiumServileInInnocentia ∧
  M.dominiumDirectivumAdBonumCommune

/-- `I.q97.a1`: In innocence man was immortal *ex parte causae efficientis* (by supernatural grace enabling the soul to preserve an intrinsically dissoluble body), neither naturally nor gloriously incorruptible. -/
def Prop_I_q97_a1 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.corpusHominisExSeDissolubile ∧
  M.immortalisExGratiaAnimamConservante M.homoInnocentia ∧
  M.incorruptibilitasInInnocentiaModus .exParteCausaeEfficientis ∧
  ¬ M.incorruptibilitasInInnocentiaModus .exParteMateriae ∧
  ¬ M.incorruptibilitasInInnocentiaModus .exParteFormaeGloria

/-- `I.q97.a2`: In innocence man was impassible against harmful alteration (*passio proprie*) yet passible to perfecting reception (*passio communiter*, as sensation and sleep). -/
def Prop_I_q97_a2 (M : I_Q93_Q97_DeHomineState) : Prop :=
  ¬ M.passibilisInInnocentia .passioProprieTransmutans ∧
  M.passibilisInInnocentia .passioCommuniterPerficiens ∧
  M.impassibilisQual.secundumQuid .passioProprieTransmutans M.homoInnocentia ∧
  ¬ M.impassibilisQual.secundumQuid .passioCommuniterPerficiens M.homoInnocentia

/-- `I.q97.a3`: Because man lived an animal life in innocence (soul animating the body via vegetative operations), he needed food, unlike the spiritual body after the resurrection. -/
def Prop_I_q97_a3 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.statusVitaeInInnocentia = .vitaAnimalisInnocentiae ∧
  M.animaOperaturPerVegetativamInInnocentia M.homoInnocentia ∧
  M.indigebatCibisInInnocentia M.homoInnocentia ∧
  ¬ M.indigebitCibisPostResurrectionem

/-- `I.q97.a4`: The tree of life caused immortality *secundum quid* (warding off old-age weakness from extraneous nutriment for a finite time), not *simpliciter* or intrinsically. -/
def Prop_I_q97_a4 (M : I_Q93_Q97_DeHomineState) : Prop :=
  M.lignumVitaePraeservabatADefectioneHumidi ∧
  M.virtusLigniVitaeFinitaAdTempusDeterminatum ∧
  ¬ M.lignumVitaeCausabatImmortalitatemQual.simpliciter M.homoInnocentia ∧
  M.lignumVitaeCausabatImmortalitatemQual.secundumQuid .exParteCausaeEfficientis M.homoInnocentia

/-- Core Thomistic theses of Question 93 (*De imagine Dei in homine*, `I.q93.a1`–`I.q93.a9`). -/
def CoreQ93_DeImagineDei (M : I_Q93_Q97_DeHomineState) : Prop :=
  Prop_I_q93_a1 M ∧ Prop_I_q93_a2 M ∧ Prop_I_q93_a3 M ∧
  Prop_I_q93_a4 M ∧ Prop_I_q93_a5 M ∧ Prop_I_q93_a6 M ∧
  Prop_I_q93_a7 M ∧ Prop_I_q93_a8 M ∧ Prop_I_q93_a9 M

/-- Core Thomistic theses of Question 94 (*De intellectu primi hominis*, `I.q94.a1`–`I.q94.a4`). -/
def CoreQ94_DeIntellectuPrimiHominis (M : I_Q93_Q97_DeHomineState) : Prop :=
  Prop_I_q94_a1 M ∧ Prop_I_q94_a2 M ∧ Prop_I_q94_a3 M ∧ Prop_I_q94_a4 M

/-- Core Thomistic theses of Question 95 (*De gratia, passionibus, virtutibus, et merito*, `I.q95.a1`–`I.q95.a4`). -/
def CoreQ95_DeGratiaEtVirtutibus (M : I_Q93_Q97_DeHomineState) : Prop :=
  Prop_I_q95_a1 M ∧ Prop_I_q95_a2 M ∧ Prop_I_q95_a3 M ∧ Prop_I_q95_a4 M

/-- Core Thomistic theses of Question 96 (*De dominio et aequalitate in innocentia*, `I.q96.a1`–`I.q96.a4`). -/
def CoreQ96_DeDominioInInnocentia (M : I_Q93_Q97_DeHomineState) : Prop :=
  Prop_I_q96_a1 M ∧ Prop_I_q96_a2 M ∧ Prop_I_q96_a3 M ∧ Prop_I_q96_a4 M

/-- Core Thomistic theses of Question 97 (*De conservatione individui in innocentia*, `I.q97.a1`–`I.q97.a4`). -/
def CoreQ97_DeConservationeIndividui (M : I_Q93_Q97_DeHomineState) : Prop :=
  Prop_I_q97_a1 M ∧ Prop_I_q97_a2 M ∧ Prop_I_q97_a3 M ∧ Prop_I_q97_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q93_Q97_DeHomine`.
Conjoins all five explicit `ImplicitPremises` (`IP-0931`..`IP-0971`), full packet-faithful
*Disputatio* soundness (including all 8 non-bijective articles), and all 25 core doctrinal
propositions of ST I, qq. 93–97, without presupposing 13th-century `PhysicalCosmology`.
-/
def RespondeoBody (M : I_Q93_Q97_DeHomineState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ93_DeImagineDei M ∧
  CoreQ94_DeIntellectuPrimiHominis M ∧
  CoreQ95_DeGratiaEtVirtutibus M ∧
  CoreQ96_DeDominioInInnocentia M ∧
  CoreQ97_DeConservationeIndividui M

/-! ## Per-Article Proved Theorems (25 Articles) -/

/--
@provenance st_id="I.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Exemplar", "Natura"]
@english_summary "Because an image adds origin by imitation to likeness without requiring equality (and an infinite exemplar exceeds every finite copy), the image of God is truly in man as an imperfect likeness."
-/
theorem thm_I_q93_a1 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.estImagoDei M.homoInnocentia ∧
    M.estSimilitudoDei M.homoInnocentia ∧
    M.imagoAdditOriginemExAlio ∧
    M.imagoPerfectaExigitAequalitatem ∧
    M.exemplarInfinitumExceditCopy ∧
    ¬ M.imagoInHomineEstAequalis ∧
    M.imagoInHomineImperfectaAdDeum ∧
    M.replyResolvesTarget .I_q93_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, ⟨hA1, _⟩, _, _, _, _⟩ := hB
  obtain ⟨_, _, hIm, hSim, hOrig, hPerfEq, hEx, hNotEq, hImp⟩ := hA1
  have hR1 := hDisp.2.1 .I_q93_a1 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR2 := hDisp.2.1 .I_q93_a1 .res2 (.obj .obj2) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q93_a1 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hIm, hSim, hOrig, hPerfEq, hEx, hNotEq, hImp, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q93.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Species", "Ratio"]
@english_summary "Because an image requires specific likeness following the ultimate difference (intellection), intellectual creatures alone are properly made to God's image, whereas irrational creatures lack it."
-/
theorem thm_I_q93_a2 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.imagoRequiratSimilitudinemSpeciei ∧
    ¬ M.similitudoInSolisGenericisSufficit ∧
    M.gradusSimilitudinisCreaturae M.creaturaIrrationalis = .secundumEsse ∧
    M.gradusSimilitudinisCreaturae M.homoInnocentia = .secundumIntelligere ∧
    M.imagoDeiProprieInCreaturaIntellectuali M.angelus ∧
    M.imagoDeiProprieInCreaturaIntellectuali M.homoInnocentia ∧
    ¬ M.imagoDeiProprieInCreaturaIntellectuali M.creaturaIrrationalis ∧
    ¬ M.imagoDeiInIrrationali ∧
    M.replyResolvesTarget .I_q93_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q93_a2 .res2 (.obj .obj2) .refutedPremise := by
  obtain ⟨_, hDisp, ⟨_, hA2, _⟩, _, _, _, _⟩ := hB
  obtain ⟨_, _, hSpec, hNoGen, hIrr, hHom, hIntA, hIntH, hNoIntIrr, hNoIrr⟩ := hA2
  have hR1 := hDisp.2.1 .I_q93_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid (by simp [disputatioOf])
  have hR2 := hDisp.2.1 .I_q93_a2 .res2 (.obj .obj2) .refutedPremise (by simp [disputatioOf])
  exact ⟨hSpec, hNoGen, hIrr, hHom, hIntA, hIntH, hNoIntIrr, hNoIrr, hR1, hR2⟩

/--
@provenance st_id="I.q93.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Angels are simpliciter more to the image of God than man because their intellectual nature is superior (while ontological grades remain distinct via IP-0931), though man imitates God more in secondary accidental respects."
-/
theorem thm_I_q93_a3 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.angelusMagisAdImaginemSimpliciter ∧
    M.homoMagisAdImaginemAccidentaliter ∧
    M.imagoDeiAngelusVsHomoQual.simpliciter M.angelus ∧
    ¬ M.imagoDeiAngelusVsHomoQual.simpliciter M.homoInnocentia ∧
    M.imagoDeiAngelusVsHomoQual.secundumQuid .accidentaliterCorporalia M.homoInnocentia ∧
    M.ontologia.gradus M.angelus ≠ M.ontologia.gradus M.homoInnocentia ∧
    M.ontologia.gradus M.homoInnocentia ≠ M.ontologia.gradus M.creaturaIrrationalis ∧
    M.replyResolvesTarget .I_q93_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, ⟨hA1, hA2, hA3, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hAMag, hHMag, hSimpA, hNotSimpH, _, hSecH⟩ := hA3
  have hGrades := (M.ip.bridge_IP_0931_gradus_et_trinitas hIP.1).1
    M.ontologia M.angelus M.homoInnocentia M.creaturaIrrationalis
    hA2.1 hA1.2.1 hA2.2.1
  have hR1 := hDisp.2.1 .I_q93_a3 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q93_a3 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hAMag, hHMag, hSimpA, hNotSimpH, hSecH, hGrades.1, hGrades.2, hR1, hR3⟩

/--
@provenance st_id="I.q93.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Mens", "Gratia", "Beatitudo"]
@english_summary "The image of God exists in every man by natural aptitude of the mind (creation), in the just by grace (re-creation), and in the blessed by glory (likeness). Non-bijective Disputatio: 3 OBJ, 2 RES with RES_2 resolving both OBJ_2 and OBJ_3."
-/
theorem thm_I_q93_a4 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.omnisHomoHabetAptitudinemNaturalem ∧
    M.habetGradumImaginis M.homoPeccator .creationisAptitudoNaturalis ∧
    ¬ M.habetGradumImaginis M.homoPeccator .recreationisGratia ∧
    M.habetGradumImaginis M.homoIustus .recreationisGratia ∧
    M.habetGradumImaginis M.homoBeatus .similitudinisGloria ∧
    ¬ M.hasReply .I_q93_a4 .res3 ∧
    M.replyResolvesTarget .I_q93_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a4 .res2 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, ⟨_, _, _, hA4, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hApt, hPecC, hNoPecG, _, _, hIusG, _, _, _, hBeaGl⟩ := hA4
  have hD := hDisp.1.1
  exact ⟨hApt, hPecC, hNoPecG, hIusG, hBeaGl,
    hD.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q93.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Essentia", "PersonaDivina", "RelatioOppositionis"]
@english_summary "Because the Divine Persons are distinguished by relations of origin fitting the Divine Nature (IP-0931), the image of God in man reflects both the Divine Nature and the Trinity of Persons. Non-bijective Disputatio: 4 OBJ, 2 RES, DirectResp: OBJ_1, OBJ_2."
-/
theorem thm_I_q93_a5 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.distinctioPersonarumSecundumOriginem ∧
    M.imagoEstSecundumNaturamDivinam M.homoInnocentia ∧
    M.imagoEstSecundumTrinitatemPersonarum M.homoInnocentia ∧
    (∀ p q : PersonaDivina, p ≠ q → M.trinitas.relatioConstitutiva p ≠ M.trinitas.relatioConstitutiva q) ∧
    M.directRespondeoResolves .I_q93_a5 .obj1 ∧
    M.directRespondeoResolves .I_q93_a5 .obj2 ∧
    M.replyResolvesTarget .I_q93_a5 .res1 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a5 .res2 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, ⟨_, _, _, _, hA5, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hOrig, hNat, hTrin⟩ := hA5
  have hRel := (M.ip.bridge_IP_0931_gradus_et_trinitas hIP.1).2 M.trinitas
  have hR1 := hDisp.2.1 .I_q93_a5 .res1 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  have hR2 := hDisp.2.1 .I_q93_a5 .res2 (.obj .obj4) .distinguishedSecundumQuid (by simp [disputatioOf])
  have hD1 := hDisp.2.2.1 .I_q93_a5 .obj1 (by simp [disputatioOf])
  have hD2 := hDisp.2.2.1 .I_q93_a5 .obj2 (by simp [disputatioOf])
  exact ⟨hOrig, hNat, hTrin, hRel, hD1, hD2, hR1, hR2⟩

/--
@provenance st_id="I.q93.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Vestigium", "Mens", "Ratio"]
@english_summary "In man the image of God resides according to the mind only (where word and love imitate the Trinity specifically), whereas in lower parts and irrational creatures only a vestige (trace) is found."
-/
theorem thm_I_q93_a6 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.imagoInHomineSecundumMentemTantum M.homoInnocentia ∧
    M.vestigiumInPartibusInferioribus M.homoInnocentia ∧
    M.estVestigiumDei M.creaturaIrrationalis ∧
    ¬ M.estImagoDei M.creaturaIrrationalis ∧
    M.replyResolvesTarget .I_q93_a6 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a6 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, ⟨_, _, _, _, _, hA6, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hMens, hVest, hIrrV, hNoIrrI⟩ := hA6
  have hR1 := hDisp.2.1 .I_q93_a6 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q93_a6 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hMens, hVest, hIrrV, hNoIrrI, hR1, hR3⟩

/--
@provenance st_id="I.q93.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Habitus", "Mens", "Verbum"]
@english_summary "Because the internal word requires actual thought and love proceeds from it, the image of the Trinity resides first and chiefly in the soul's acts, and secondarily in its powers and habits."
-/
theorem thm_I_q93_a7 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.imagoPrimoEtPrincipaliterInActibus M.homoInnocentia ∧
    M.imagoSecundarioInPotentiisEtHabitibus M.homoInnocentia ∧
    M.verbumCordisExNotitia M.homoInnocentia ∧
    M.amorProcedensExVerbo M.homoInnocentia ∧
    M.replyResolvesTarget .I_q93_a7 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q93_a7 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, ⟨_, _, _, _, _, _, hA7, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hAct, hPot, hVerb, hAmor⟩ := hA7
  have hR3 := hDisp.2.1 .I_q93_a7 .res3 (.obj .obj3) .distinguishedSecundumQuid (by simp [disputatioOf])
  have hR4 := hDisp.2.1 .I_q93_a7 .res4 (.obj .obj4) .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hAct, hPot, hVerb, hAmor, hR3, hR4⟩

/--
@provenance st_id="I.q93.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Ratio", "Mens"]
@english_summary "Because objects diversify the species of word and love, the image of the Divine Trinity is in the soul insofar as it turns directly or indirectly to God as its object."
-/
theorem thm_I_q93_a8 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.obiectumDiversificatSpeciemVerbiEtAmoris ∧
    M.imagoAttingitDeumUtObiectum M.homoInnocentia ∧
    ¬ M.imagoInConversioneAdSeTantumSineDeo ∧
    M.replyResolvesTarget .I_q93_a8 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a8 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, ⟨_, _, _, _, _, _, _, hA8, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hDiv, hDeum, hNoSelf⟩ := hA8
  have hR1 := hDisp.2.1 .I_q93_a8 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q93_a8 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hDiv, hDeum, hNoSelf, hR1, hR3⟩

/--
@provenance st_id="I.q93.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Virtus", "SecundumQuid"]
@english_summary "Likeness is properly distinguished from image in two ways: as a broader preamble extending beyond intellectual properties, and as the subsequent moral perfection of the image through love of virtue."
-/
theorem thm_I_q93_a9 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.similitudoDistinguiturAbImagine ∧
    M.similitudoQual.secundumQuid .praeambulaCommunior M.homoInnocentia ∧
    M.similitudoQual.secundumQuid .subsequensPerfectioVirtutis M.homoInnocentia ∧
    M.replyResolvesTarget .I_q93_a9 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q93_a9 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, ⟨_, _, _, _, _, _, _, _, hA9⟩, _, _, _, _⟩ := hB
  obtain ⟨hDist, hPre, hSub⟩ := hA9
  have hR1 := hDisp.2.1 .I_q93_a9 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR4 := hDisp.2.1 .I_q93_a9 .res4 (.obj .obj4) .refutedPremise (by simp [disputatioOf])
  exact ⟨hDist, hPre, hSub, hR1, hR4⟩

/--
@provenance st_id="I.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Beatitudo", "StatusViae"]
@english_summary "Because seeing the Divine Essence fixes the will immutably in beatitude (contradicting Adam's fall), the first man did not see God through His Essence ordinarily (remaining inVia per IP-0941), yet knew Him more clearly than we do through intelligible effects."
-/
theorem thm_I_q94_a1 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.visioEssentiaeImmutabiliterFigitInBono ∧
    ¬ M.viditDeumPerEssentiamInStatuOrdinario M.homoInnocentia ∧
    M.modusCognitionisDei M.homoInnocentia = .perEffectusIntelligibiles ∧
    M.cognovitDeumClariusQuamNosNunc M.homoInnocentia ∧
    ¬ M.impediturASensibilibus M.homoInnocentia ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.replyResolvesTarget .I_q94_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, ⟨hA1, _⟩, _, _, _⟩ := hB
  obtain ⟨hFig, hNoEss, hMod, hClar, hNoImp⟩ := hA1
  have hStat := M.ip.bridge_IP_0941_status_et_medium hIP.2.1
  have hR3 := hDisp.2.1 .I_q94_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hFig, hNoEss, hMod, hClar, hNoImp, hStat.1, hR3⟩

/--
@provenance st_id="I.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparata", "AnimaSeparata", "Natura"]
@english_summary "Because the united human soul in innocence governed the body and understood connaturally by turning to phantasms, Adam could not see separated angelic essences directly. Non-bijective Disputatio: 3 OBJ, 2 RES, DirectResp: OBJ_1."
-/
theorem thm_I_q94_a2 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.viditAngelosPerEssentiam M.homoInnocentia ∧
    M.animaConiunctaIntelligitPerPhantasmata M.homoInnocentia ∧
    StatusViae.inVia ≠ StatusViae.animaSeparataBeata ∧
    M.directRespondeoResolves .I_q94_a2 .obj1 ∧
    M.replyResolvesTarget .I_q94_a2 .res1 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q94_a2 .res2 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, ⟨_, hA2, _⟩, _, _, _⟩ := hB
  obtain ⟨hNoAng, hPhant, _⟩ := hA2
  have hStat := M.ip.bridge_IP_0941_status_et_medium hIP.2.1
  have hD := hDisp.1.2.2.1
  exact ⟨hNoAng, hPhant, hStat.2,
    hD.2.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q94.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio"]
@english_summary "Because act precedes potency in the natural order and Adam was instituted as principle of generation, instruction, and governance, he knew all natural truths and necessary supernatural truths, though not secret thoughts or future contingents."
-/
theorem thm_I_q94_a3 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.perfectumPraeceditImperfectumInNatura ∧
    M.primusHomoInstitutusUtPrincipiumAliorum ∧
    M.habuitScientiamOmniumNaturalium M.homoInnocentia ∧
    M.habuitScientiamSupernaturalemNecessariam M.homoInnocentia ∧
    ¬ M.habuitScientiamCogitationumEtContingentium M.homoInnocentia ∧
    M.replyResolvesTarget .I_q94_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q94_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, ⟨_, _, hA3, _⟩, _, _, _⟩ := hB
  obtain ⟨hPerf, hPrin, hNat, hSup, hNoCont⟩ := hA3
  have hR1 := hDisp.2.1 .I_q94_a3 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q94_a3 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hPerf, hPrin, hNat, hSup, hNoCont, hR1, hR3⟩

/--
@provenance st_id="I.q94.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Because falsehood is the evil of the intellect and no evil could exist while innocence remained (with lower powers subject to reason), Adam could not be deceived either by firm assent or by slight false surmise."
-/
theorem thm_I_q94_a4 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.falsumEstMalumIntellectus ∧
    M.intellectusCircaPropriumObiectumSemperVerus ∧
    ¬ M.potuitDecipiQual.simpliciter M.homoInnocentia ∧
    ¬ M.potuitDecipiQual.secundumQuid .opinioSineAssensu M.homoInnocentia ∧
    ¬ M.potuitDecipiQual.secundumQuid .assensusFalso M.homoInnocentia ∧
    M.replyResolvesTarget .I_q94_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q94_a4 .res5 (.obj .obj5) .refutedPremise := by
  obtain ⟨_, hDisp, _, ⟨_, _, _, hA4⟩, _, _, _⟩ := hB
  obtain ⟨hFals, hVer, hNoSimp, hNoOp, hNoAss⟩ := hA4
  have hR1 := hDisp.2.1 .I_q94_a4 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR5 := hDisp.2.1 .I_q94_a4 .res5 (.obj .obj5) .refutedPremise (by simp [disputatioOf])
  exact ⟨hFals, hVer, hNoSimp, hNoOp, hNoAss, hR1, hR5⟩

/--
@provenance st_id="I.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Ratio", "Natura"]
@english_summary "Because the primitive rectitude subjecting the body to the soul and lower powers to reason was supernatural and caused by reason's subjection to God, the first man was created in grace."
-/
theorem thm_I_q95_a1 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.creatusInGratia M.homoInnocentia ∧
    M.rectitudoPrimiStatusTriumSubiectionum ∧
    M.ratioSubiectaDeoCausaInferiorum ∧
    ¬ M.subiectioInferiorumExNaturaTantum ∧
    M.replyResolvesTarget .I_q95_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q95_a1 .res6 (.obj .obj6) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, ⟨hA1, _⟩, _, _⟩ := hB
  obtain ⟨hGrat, hRect, hCaus, hNoNat⟩ := hA1
  have hR1 := hDisp.2.1 .I_q95_a1 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR6 := hDisp.2.1 .I_q95_a1 .res6 (.obj .obj6) .refutedPremise (by simp [disputatioOf])
  exact ⟨hGrat, hRect, hCaus, hNoNat, hR1, hR6⟩

/--
@provenance st_id="I.q95.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Passio", "Virtus"]
@english_summary "In the state of innocence the first man experienced passions ordered to present or future good (love, joy, desire, hope) without fear or sorrow, and always consequent upon reason's judgment."
-/
theorem thm_I_q95_a2 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.habuitPassionemAnimae M.homoInnocentia .amor ∧
    M.habuitPassionemAnimae M.homoInnocentia .gaudium ∧
    ¬ M.habuitPassionemAnimae M.homoInnocentia .timor ∧
    ¬ M.habuitPassionemAnimae M.homoInnocentia .dolor ∧
    M.passionesSequebanturIudiciumRationis M.homoInnocentia ∧
    ¬ M.passionesPraeveniebantRationem M.homoInnocentia ∧
    M.replyResolvesTarget .I_q95_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, ⟨_, hA2, _⟩, _, _⟩ := hB
  obtain ⟨hAm, hGau, _, _, hNoTim, hNoDol, hSeq, hNoPraev⟩ := hA2
  have hR3 := hDisp.2.1 .I_q95_a2 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hAm, hGau, hNoTim, hNoDol, hSeq, hNoPraev, hR3⟩

/--
@provenance st_id="I.q95.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "Adam possessed all virtues as habits and in act when compatible with sinlessness (including faith and hope), whereas virtues whose act implies sin or misery (such as penance and mercy) existed only in habit (IP-0951)."
-/
theorem thm_I_q95_a3 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.habuitVirtutemInHabitu M.homoInnocentia .cumImperfectioneIncompatibili ∧
    M.habuitVirtutemInActu M.homoInnocentia .sineImperfectione ∧
    M.habuitVirtutemInActu M.homoInnocentia .cumImperfectioneCompatibili ∧
    ¬ M.habuitVirtutemInActu M.homoInnocentia .cumImperfectioneIncompatibili ∧
    (¬ M.virtutesInnocentiaeQual.simpliciter M.homoInnocentia ∧
     M.virtutesInnocentiaeQual.secundumQuid .cumImperfectioneIncompatibili M.homoInnocentia) ∧
    M.replyResolvesTarget .I_q95_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q95_a3 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, ⟨_, _, hA3, _⟩, _, _⟩ := hB
  obtain ⟨_, _, hHabInc, hActS, hActC, hNoActInc, hNoSimp, hSecInc⟩ := hA3
  have hDist := (M.ip.bridge_IP_0951_virtutes_distinguo hIP.2.2.1).1
    M.virtutesInnocentiaeQual M.homoInnocentia .cumImperfectioneIncompatibili hNoSimp hSecInc
  have hR1 := hDisp.2.1 .I_q95_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid (by simp [disputatioOf])
  have hR4 := hDisp.2.1 .I_q95_a3 .res4 (.obj .obj4) .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hHabInc, hActS, hActC, hNoActInc, hDist, hR1, hR4⟩

/--
@provenance st_id="I.q95.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "ActusHumanus"]
@english_summary "In innocence man's deliberate acts (distinct from acts of man via IP-0951) were more meritorious in their root of copious grace and absolute magnitude, though less in proportional difficulty than after sin."
-/
theorem thm_I_q95_a4 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.gratiaInnocentiaeCopiosiorSineObstaculo ∧
    M.operaInnocentiaeMagisMeritoria .exRadiceCaritatis ∧
    M.operaInnocentiaeMagisMeritoria .exQuantitateOperisAbsoluta ∧
    ¬ M.operaInnocentiaeMagisMeritoria .exQuantitateOperisProportionali ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.replyResolvesTarget .I_q95_a4 .res2 (.obj .obj2) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, ⟨_, _, _, hA4⟩, _, _⟩ := hB
  obtain ⟨hCop, hRad, hAbs, hNoProp⟩ := hA4
  have hAct := (M.ip.bridge_IP_0951_virtutes_distinguo hIP.2.2.1).2
  have hR2 := hDisp.2.1 .I_q95_a4 .res2 (.obj .obj2) .refutedPremise (by simp [disputatioOf])
  exact ⟨hCop, hRad, hAbs, hNoProp, hAct, hR2⟩

/--
@provenance st_id="I.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Dominium", "Natura", "ImagoDei"]
@english_summary "By the order of nature, Divine Providence, and universal vs. participated prudence, man in the state of innocence held natural mastership over all animals."
-/
theorem thm_I_q96_a1 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.imperfectumOrdinaturAdPerfectum ∧
    M.prudentiaUniversalisHominisVsParticipata ∧
    M.dominabaturAnimalibusOmnibus M.homoInnocentia ∧
    M.replyResolvesTarget .I_q96_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q96_a1 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, ⟨hA1, _⟩, _⟩ := hB
  obtain ⟨hOrd, hPrud, hDom⟩ := hA1
  have hR1 := hDisp.2.1 .I_q96_a1 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR4 := hDisp.2.1 .I_q96_a1 .res4 (.obj .obj4) .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hOrd, hPrud, hDom, hR1, hR4⟩

/--
@provenance st_id="I.q96.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Dominium", "Ratio", "Natura"]
@english_summary "Containing lower grades of being, man ruled animals by commanding and plants and inanimate bodies by using them without hindrance, while having no mastership over angels. Non-bijective Disputatio: 3 OBJ, 0 RES, OBJ_1..OBJ_3 answered directly in Respondeo."
-/
theorem thm_I_q96_a2 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.homoContinetQuodammodoOmnia ∧
    ¬ M.dominabaturAngelis M.homoInnocentia ∧
    M.dominiumSuperCreaturasModus M.homoInnocentia .viresSensitivae .imperando ∧
    M.dominiumSuperCreaturasModus M.homoInnocentia .viresNaturales .utendo ∧
    M.dominiumSuperCreaturasModus M.homoInnocentia .corpusIpsum .utendo ∧
    ¬ M.dominiumSuperCreaturasModus M.homoInnocentia .viresNaturales .imperando ∧
    (∀ r, ¬ M.hasReply .I_q96_a2 r) ∧
    M.directRespondeoResolves .I_q96_a2 .obj1 ∧
    M.directRespondeoResolves .I_q96_a2 .obj2 ∧
    M.directRespondeoResolves .I_q96_a2 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, ⟨_, hA2, _⟩, _⟩ := hB
  obtain ⟨hCont, hNoAng, hSens, hNat, hCorp, hNoImp⟩ := hA2
  have hD := hDisp.1.2.2.2.1
  exact ⟨hCont, hNoAng, hSens, hNat, hCorp, hNoImp,
    hD.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q96.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Iustitia", "Simpliciter"]
@english_summary "In the state of innocence men would not have been simply equal, for diversity of sex, age, free-will progress in justice and knowledge, and bodily constitution would exist without defect or sin."
-/
theorem thm_I_q96_a3 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.omnesFuissentAequalesSimpliciter ∧
    M.inaequalitasInInnocentia .sexus ∧
    M.inaequalitasInInnocentia .aetas ∧
    M.inaequalitasInInnocentia .iustitiaEtScientia ∧
    M.inaequalitasInInnocentia .corpus ∧
    M.replyResolvesTarget .I_q96_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q96_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, ⟨_, _, hA3, _⟩, _⟩ := hB
  obtain ⟨hNoEq, hSex, hAet, hIust, hCorp⟩ := hA3
  have hR1 := hDisp.2.1 .I_q96_a3 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q96_a3 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hNoEq, hSex, hAet, hIust, hCorp, hR1, hR3⟩

/--
@provenance st_id="I.q96.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Dominium", "BonumCommune", "OrdinatioRationis", "AnalogiaEntis"]
@english_summary "Servile mastership for private utility is penal and excluded from innocence, whereas directive governance of free persons by rational law ordered to BonumCommune (IP-0961) would have existed. Non-bijective Disputatio: 3 OBJ, 0 RES, OBJ_1..OBJ_3 answered directly in Respondeo."
-/
theorem thm_I_q96_a4 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.analogiaDominii ≠ AnalogiaEntis.univocum ∧
    M.liberEstCausaSuiServusAdAlium ∧
    M.homoEstNaturaliterAnimalSociale ∧
    ¬ M.dominiumServileInInnocentia ∧
    M.dominiumDirectivumAdBonumCommune ∧
    (M.lexGovernance.adBonumCommune ∧ M.lexGovernance.estOrdinatioRationis) ∧
    (∀ r, ¬ M.hasReply .I_q96_a4 r) ∧
    M.directRespondeoResolves .I_q96_a4 .obj1 ∧
    M.directRespondeoResolves .I_q96_a4 .obj2 ∧
    M.directRespondeoResolves .I_q96_a4 .obj3 := by
  obtain ⟨hIP, hDisp, _, _, _, ⟨_, _, _, hA4⟩, _⟩ := hB
  obtain ⟨hNonUniv, hLib, hSoc, hLex, hNoServ, hDir⟩ := hA4
  have hLaw := (M.ip.bridge_IP_0961_dominium_et_lex hIP.2.2.2.1).2 M.lexGovernance hLex
  have hD := hDisp.1.2.2.2.2.1
  exact ⟨hNonUniv, hLib, hSoc, hNoServ, hDir, hLaw,
    hD.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q97.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "CausalitasModus", "Conveniens", "NecessariumAbsolute"]
@english_summary "In innocence man was immortal ex parte causae efficientis (via supernatural grace enabling the soul to preserve an intrinsically dissoluble body), distinct from material or glorious incorruptibility and invariant under PhysicalCosmology (IP-0971). Non-bijective Disputatio: 4 OBJ, 3 RES, DirectResp: OBJ_2."
-/
theorem thm_I_q97_a1 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.corpusHominisExSeDissolubile ∧
    M.immortalisExGratiaAnimamConservante M.homoInnocentia ∧
    M.incorruptibilitasInInnocentiaModus .exParteCausaeEfficientis ∧
    ¬ M.incorruptibilitasInInnocentiaModus .exParteMateriae ∧
    ¬ M.incorruptibilitasInInnocentiaModus .exParteFormaeGloria ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.directRespondeoResolves .I_q97_a1 .obj2 ∧
    M.replyResolvesTarget .I_q97_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q97_a1 .res2 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q97_a1 .res3 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, _, ⟨hA1, _⟩⟩ := hB
  obtain ⟨hDiss, hImm, hEff, hNoMat, hNoGl⟩ := hA1
  have hCaus := (M.ip.bridge_IP_0971_immortalitas_et_modalitas hIP.2.2.2.2).1
  have hD := hDisp.1.2.2.2.2.2.1
  exact ⟨hDiss, hImm, hEff, hNoMat, hNoGl, hCaus,
    hD.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q97.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Passio", "Natura", "SecundumQuid"]
@english_summary "In innocence man was impassible against harmful alteration (passio proprie) yet passible to perfecting natural reception such as sensation and sleep (passio communiter). Non-bijective Disputatio: 4 OBJ, 2 RES, DirectResp: OBJ_1, OBJ_2."
-/
theorem thm_I_q97_a2 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.passibilisInInnocentia .passioProprieTransmutans ∧
    M.passibilisInInnocentia .passioCommuniterPerficiens ∧
    M.impassibilisQual.secundumQuid .passioProprieTransmutans M.homoInnocentia ∧
    ¬ M.impassibilisQual.secundumQuid .passioCommuniterPerficiens M.homoInnocentia ∧
    M.directRespondeoResolves .I_q97_a2 .obj1 ∧
    M.directRespondeoResolves .I_q97_a2 .obj2 ∧
    M.replyResolvesTarget .I_q97_a2 .res1 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q97_a2 .res2 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, ⟨_, hA2, _⟩⟩ := hB
  obtain ⟨hNoProp, hComm, hSecProp, hNoSecComm⟩ := hA2
  have hD := hDisp.1.2.2.2.2.2.2.1
  exact ⟨hNoProp, hComm, hSecProp, hNoSecComm,
    hD.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q97.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Gratia"]
@english_summary "Because in the state of innocence the rational soul communicated animal life to the body via vegetative powers, man had need of food, unlike the spiritual body after the resurrection."
-/
theorem thm_I_q97_a3 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.statusVitaeInInnocentia = .vitaAnimalisInnocentiae ∧
    M.animaOperaturPerVegetativamInInnocentia M.homoInnocentia ∧
    M.indigebatCibisInInnocentia M.homoInnocentia ∧
    ¬ M.indigebitCibisPostResurrectionem ∧
    M.replyResolvesTarget .I_q97_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q97_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, ⟨_, _, hA3, _⟩⟩ := hB
  obtain ⟨hVit, hVeg, hFood, hNoRes⟩ := hA3
  have hR1 := hDisp.2.1 .I_q97_a3 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q97_a3 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hVit, hVeg, hFood, hNoRes, hR1, hR3⟩

/--
@provenance st_id="I.q97.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Virtus", "Conveniens"]
@english_summary "The tree of life caused immortality secundum quid (by strengthening species-force against dilution from extraneous nutriment for a definite finite time), not simpliciter. Non-bijective Disputatio: 3 OBJ, 2 SC, 0 RES, DirectResp: OBJ_1..OBJ_3."
-/
theorem thm_I_q97_a4 (M : I_Q93_Q97_DeHomineState) (hB : RespondeoBody M) :
    M.lignumVitaePraeservabatADefectioneHumidi ∧
    M.virtusLigniVitaeFinitaAdTempusDeterminatum ∧
    ¬ M.lignumVitaeCausabatImmortalitatemQual.simpliciter M.homoInnocentia ∧
    M.lignumVitaeCausabatImmortalitatemQual.secundumQuid .exParteCausaeEfficientis M.homoInnocentia ∧
    M.hasSedContra .I_q97_a4 .sc1 ∧
    M.hasSedContra .I_q97_a4 .sc2 ∧
    (∀ r, ¬ M.hasReply .I_q97_a4 r) ∧
    M.directRespondeoResolves .I_q97_a4 .obj1 ∧
    M.directRespondeoResolves .I_q97_a4 .obj2 ∧
    M.directRespondeoResolves .I_q97_a4 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, _, ⟨_, _, _, hA4⟩⟩ := hB
  obtain ⟨hPraes, hFin, hNoSimp, hSec⟩ := hA4
  have hD := hDisp.1.2.2.2.2.2.2.2
  exact ⟨hPraes, hFin, hNoSimp, hSec,
    hD.2.2.2.2.1, hD.2.2.2.2.2.1, hD.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.2.1⟩

/-! ## Non-Vacuity / Consistency Witness & Physics-Invariance -/

/-- Minimal multi-grade entity carrier verifying constructive consistency of `RespondeoBody`. -/
inductive WitnessEntitas where
  | deusW
  | angelusW
  | homoInnocentiaW
  | homoIustusW
  | homoBeatusW
  | homoPeccatorW
  | brutaW
  deriving DecidableEq, Repr

/-- `RespondeoBody` is constructively satisfiable over a multi-grade carrier with `defaultIP`. -/
theorem respondeoBody_satisfiable :
    ∃ M : I_Q93_Q97_DeHomineState, RespondeoBody M := by
  let ont : OntologiaPrima WitnessEntitas := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | .angelusW => .substantiaSeparataAngelus
      | .homoInnocentiaW => .substantiaCompositaRationalis
      | .homoIustusW => .substantiaCompositaRationalis
      | .homoBeatusW => .substantiaCompositaRationalis
      | .homoPeccatorW => .substantiaCompositaRationalis
      | .brutaW => .substantiaCorporeaBruta
    esseIdemCumEssentia := fun x => x = .deusW
    habetPotentiamPass := fun x => x ≠ .deusW
    materiaPrima := fun x => x ≠ .deusW ∧ x ≠ .angelusW
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := fun x hx => by
      cases x with
      | deusW => exact ⟨rfl, (fun h => h rfl), (fun h => h.1 rfl)⟩
      | angelusW => cases hx
      | homoInnocentiaW => cases hx
      | homoIustusW => cases hx
      | homoBeatusW => cases hx
      | homoPeccatorW => cases hx
      | brutaW => cases hx
    accidens_aptitudo := fun x hx => by
      cases x <;> cases hx <;> contradiction
    inhaerens_actualis := fun x hx => by
      cases x <;> cases hx
    species_sine_subiecto := fun x hx => by
      cases x <;> cases hx
  }
  let trin : SystemaTrinitarium Unit := {
    essentiaUnica := ()
    essentiaPersonae := fun _ => ()
    idemReCumEssentia := fun _ => rfl
    relatioConstitutiva := fun
      | .pater => .paternitas
      | .filius => .filiatio
      | .spiritusSanctus => .spiratioPassiva
    distinctioOppositione := fun p q hpq => by
      cases p <;> cases q <;> simp_all
  }
  let ord : OrdoModalis := {
    necessariumAbsolute := fun p => p
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let lexGov : Lex Unit := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun _ => True
  }
  let M : I_Q93_Q97_DeHomineState := {
    ip := defaultIP
    U := WitnessEntitas
    ontologia := ont
    E := Unit
    trinitas := trin
    ordoModalis := ord
    Actus := Unit
    lexGovernance := lexGov
    deus := .deusW
    angelus := .angelusW
    homoInnocentia := .homoInnocentiaW
    homoIustus := .homoIustusW
    homoBeatus := .homoBeatusW
    homoPeccator := .homoPeccatorW
    creaturaIrrationalis := .brutaW
    hasObjection := fun a o =>
      match a, o with
      | .I_q93_a4, .obj1 => True | .I_q93_a4, .obj2 => True | .I_q93_a4, .obj3 => True | .I_q93_a4, _ => False
      | .I_q93_a5, .obj1 => True | .I_q93_a5, .obj2 => True | .I_q93_a5, .obj3 => True | .I_q93_a5, .obj4 => True | .I_q93_a5, _ => False
      | .I_q94_a2, .obj1 => True | .I_q94_a2, .obj2 => True | .I_q94_a2, .obj3 => True | .I_q94_a2, _ => False
      | .I_q96_a2, .obj1 => True | .I_q96_a2, .obj2 => True | .I_q96_a2, .obj3 => True | .I_q96_a2, _ => False
      | .I_q96_a4, .obj1 => True | .I_q96_a4, .obj2 => True | .I_q96_a4, .obj3 => True | .I_q96_a4, _ => False
      | .I_q97_a1, .obj1 => True | .I_q97_a1, .obj2 => True | .I_q97_a1, .obj3 => True | .I_q97_a1, .obj4 => True | .I_q97_a1, _ => False
      | .I_q97_a2, .obj1 => True | .I_q97_a2, .obj2 => True | .I_q97_a2, .obj3 => True | .I_q97_a2, .obj4 => True | .I_q97_a2, _ => False
      | .I_q97_a4, .obj1 => True | .I_q97_a4, .obj2 => True | .I_q97_a4, .obj3 => True | .I_q97_a4, _ => False
      | _, _ => True
    hasSedContra := fun a s =>
      match a, s with
      | .I_q97_a4, _ => True
      | _, .sc1 => True
      | _, .sc2 => False
    hasReply := fun a r =>
      match a, r with
      | .I_q93_a4, .res1 => True | .I_q93_a4, .res2 => True | .I_q93_a4, _ => False
      | .I_q93_a5, .res1 => True | .I_q93_a5, .res2 => True | .I_q93_a5, _ => False
      | .I_q94_a2, .res1 => True | .I_q94_a2, .res2 => True | .I_q94_a2, _ => False
      | .I_q96_a2, _ => False
      | .I_q96_a4, _ => False
      | .I_q97_a1, .res1 => True | .I_q97_a1, .res2 => True | .I_q97_a1, .res3 => True | .I_q97_a1, _ => False
      | .I_q97_a2, .res1 => True | .I_q97_a2, .res2 => True | .I_q97_a2, _ => False
      | .I_q97_a4, _ => False
      | _, _ => True
    replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    estImagoDei := fun x => x ≠ .brutaW
    estVestigiumDei := fun _ => True
    estSimilitudoDei := fun _ => True
    exemplarInfinitumExceditCopy := True
    imagoAdditOriginemExAlio := True
    imagoPerfectaExigitAequalitatem := True
    imagoInHomineEstAequalis := False
    imagoInHomineImperfectaAdDeum := True
    imagoRequiratSimilitudinemSpeciei := True
    similitudoInSolisGenericisSufficit := False
    gradusSimilitudinisCreaturae := fun
      | .brutaW => .secundumEsse
      | _ => .secundumIntelligere
    imagoDeiProprieInCreaturaIntellectuali := fun x => x ≠ .brutaW
    imagoDeiInIrrationali := False
    imagoDeiAngelusVsHomoQual := ⟨fun x => x = .angelusW,
      fun r x => (r = .naturaIntellectualisPrincipaliter ∧ x = .angelusW) ∨
                 (r = .accidentaliterCorporalia ∧ x = .homoInnocentiaW)⟩
    angelusMagisAdImaginemSimpliciter := True
    homoMagisAdImaginemAccidentaliter := True
    habetGradumImaginis := fun x g =>
      match x, g with
      | .homoPeccatorW, .creationisAptitudoNaturalis => True
      | .homoPeccatorW, _ => False
      | .homoIustusW, .creationisAptitudoNaturalis => True
      | .homoIustusW, .recreationisGratia => True
      | .homoIustusW, .similitudinisGloria => False
      | .homoBeatusW, _ => True
      | _, _ => True
    omnisHomoHabetAptitudinemNaturalem := True
    imagoEstSecundumNaturamDivinam := fun x => x ≠ .brutaW
    imagoEstSecundumTrinitatemPersonarum := fun x => x ≠ .brutaW
    distinctioPersonarumSecundumOriginem := True
    imagoInHomineSecundumMentemTantum := fun x => x = .homoInnocentiaW
    vestigiumInPartibusInferioribus := fun x => x = .homoInnocentiaW
    imagoPrimoEtPrincipaliterInActibus := fun x => x = .homoInnocentiaW
    imagoSecundarioInPotentiisEtHabitibus := fun x => x = .homoInnocentiaW
    verbumCordisExNotitia := fun x => x = .homoInnocentiaW
    amorProcedensExVerbo := fun x => x = .homoInnocentiaW
    obiectumDiversificatSpeciemVerbiEtAmoris := True
    imagoAttingitDeumUtObiectum := fun x => x = .homoInnocentiaW
    imagoInConversioneAdSeTantumSineDeo := False
    similitudoDistinguiturAbImagine := True
    similitudoQual := ⟨fun _ => True, fun _ x => x = .homoInnocentiaW⟩
    viditDeumPerEssentiamInStatuOrdinario := fun _ => False
    visioEssentiaeImmutabiliterFigitInBono := True
    modusCognitionisDei := fun _ => .perEffectusIntelligibiles
    cognovitDeumClariusQuamNosNunc := fun x => x = .homoInnocentiaW
    impediturASensibilibus := fun _ => False
    viditAngelosPerEssentiam := fun _ => False
    animaConiunctaIntelligitPerPhantasmata := fun x => x = .homoInnocentiaW
    gradusMotusContemplationis := fun _ => True
    perfectumPraeceditImperfectumInNatura := True
    primusHomoInstitutusUtPrincipiumAliorum := True
    habuitScientiamOmniumNaturalium := fun x => x = .homoInnocentiaW
    habuitScientiamSupernaturalemNecessariam := fun x => x = .homoInnocentiaW
    habuitScientiamCogitationumEtContingentium := fun _ => False
    potuitDecipiQual := ⟨fun _ => False, fun _ _ => False⟩
    falsumEstMalumIntellectus := True
    intellectusCircaPropriumObiectumSemperVerus := True
    creatusInGratia := fun x => x = .homoInnocentiaW
    rectitudoPrimiStatusTriumSubiectionum := True
    ratioSubiectaDeoCausaInferiorum := True
    subiectioInferiorumExNaturaTantum := False
    habuitPassionemAnimae := fun x p =>
      x = .homoInnocentiaW ∧ (p = .amor ∨ p = .gaudium ∨ p = .desiderium ∨ p = .spes)
    passionesSequebanturIudiciumRationis := fun x => x = .homoInnocentiaW
    passionesPraeveniebantRationem := fun _ => False
    habuitVirtutemInHabitu := fun x _ => x = .homoInnocentiaW
    habuitVirtutemInActu := fun x s =>
      x = .homoInnocentiaW ∧ s ≠ .cumImperfectioneIncompatibili
    virtutesInnocentiaeQual := ⟨fun _ => False,
      fun r x => r = .cumImperfectioneIncompatibili ∧ x = .homoInnocentiaW⟩
    operaInnocentiaeMagisMeritoria := fun m => m ≠ .exQuantitateOperisProportionali
    gratiaInnocentiaeCopiosiorSineObstaculo := True
    dominabaturAnimalibusOmnibus := fun x => x = .homoInnocentiaW
    imperfectumOrdinaturAdPerfectum := True
    prudentiaUniversalisHominisVsParticipata := True
    dominabaturAngelis := fun _ => False
    dominiumSuperCreaturasModus := fun x p m =>
      x = .homoInnocentiaW ∧
      ((p = .viresSensitivae ∧ m = .imperando) ∨
       (p = .viresNaturales ∧ m = .utendo) ∨
       (p = .corpusIpsum ∧ m = .utendo))
    homoContinetQuodammodoOmnia := True
    inaequalitasInInnocentia := fun _ => True
    omnesFuissentAequalesSimpliciter := False
    liberEstCausaSuiServusAdAlium := True
    analogiaDominii := .aequivocum
    dominiumServileInInnocentia := False
    dominiumDirectivumAdBonumCommune := True
    homoEstNaturaliterAnimalSociale := True
    incorruptibilitasInInnocentiaModus := fun m => m = .exParteCausaeEfficientis
    immortalisExGratiaAnimamConservante := fun x => x = .homoInnocentiaW
    corpusHominisExSeDissolubile := True
    passibilisInInnocentia := fun s => s = .passioCommuniterPerficiens
    impassibilisQual := ⟨fun _ => False,
      fun r x => r = .passioProprieTransmutans ∧ x = .homoInnocentiaW⟩
    statusVitaeInInnocentia := .vitaAnimalisInnocentiae
    indigebatCibisInInnocentia := fun x => x = .homoInnocentiaW
    indigebitCibisPostResurrectionem := False
    animaOperaturPerVegetativamInInnocentia := fun x => x = .homoInnocentiaW
    lignumVitaeCausabatImmortalitatemQual := ⟨fun _ => False,
      fun r x => r = .exParteCausaeEfficientis ∧ x = .homoInnocentiaW⟩
    lignumVitaePraeservabatADefectioneHumidi := True
    virtusLigniVitaeFinitaAdTempusDeterminatum := True
  }
  refine ⟨M, defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, fun _ _ _ _ h => h, fun _ _ h => h, ?_⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, id, trivial, id, trivial, trivial, trivial, id,
        by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, trivial, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · intro a
      cases a <;> decide
  · -- CoreQ93_DeImagineDei
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, (fun h => by cases h), trivial, trivial, trivial, trivial, id, trivial⟩
    · exact ⟨rfl, rfl, trivial, id, rfl, rfl, (fun h => by cases h), (fun h => by cases h),
        (fun h => h rfl), id⟩
    · exact ⟨trivial, trivial, rfl, (fun h => by cases h), Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩
    · exact ⟨trivial, trivial, id, id, trivial, trivial, id, trivial, trivial, trivial⟩
    · exact ⟨trivial, (fun h => by cases h), (fun h => by cases h)⟩
    · exact ⟨rfl, rfl, trivial, (fun h => h rfl)⟩
    · exact ⟨rfl, rfl, rfl, rfl⟩
    · exact ⟨trivial, rfl, id⟩
    · exact ⟨trivial, rfl, rfl⟩
  · -- CoreQ94_DeIntellectuPrimiHominis
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, id, rfl, rfl, id⟩
    · exact ⟨id, rfl, trivial, trivial, trivial⟩
    · exact ⟨trivial, trivial, rfl, rfl, id⟩
    · exact ⟨trivial, trivial, id, id, id⟩
  · -- CoreQ95_DeGratiaEtVirtutibus
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, trivial, trivial, id⟩
    · exact ⟨⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩,
        ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩, ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩,
        (fun h => by rcases h.2 with h1 | h1 | h1 | h1 <;> cases h1),
        (fun h => by rcases h.2 with h1 | h1 | h1 | h1 <;> cases h1), rfl, id⟩
    · exact ⟨rfl, rfl, rfl, ⟨rfl, by decide⟩, ⟨rfl, by decide⟩, (fun h => h.2 rfl),
        id, ⟨rfl, rfl⟩⟩
    · exact ⟨trivial, by decide, by decide, (fun h => h rfl)⟩
  · -- CoreQ96_DeDominioInInnocentia
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, trivial, rfl⟩
    · exact ⟨trivial, id, ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩, ⟨rfl, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩,
        ⟨rfl, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩,
        (fun h => by rcases h.2 with ⟨h1, _⟩ | ⟨_, h1⟩ | ⟨h1, _⟩ <;> cases h1)⟩
    · exact ⟨id, trivial, trivial, trivial, trivial⟩
    · exact ⟨by decide, trivial, trivial, ⟨trivial, trivial, trivial, trivial⟩, id, trivial⟩
  · -- CoreQ97_DeConservationeIndividui
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, rfl, rfl, (fun h => by cases h), (fun h => by cases h)⟩
    · exact ⟨(fun h => by cases h), rfl, ⟨rfl, rfl⟩, (fun h => by cases h.1)⟩
    · exact ⟨rfl, rfl, rfl, id⟩
    · exact ⟨trivial, trivial, id, ⟨rfl, rfl⟩⟩

/-- Metaphysical independence: `RespondeoBody` (and flagged `thm_I_q97_a1`) remain satisfiable even when `IP-PHYS-0931` fails under `ModernDetachedCosmology`. -/
theorem respondeoBody_independent_of_physical_cosmology :
    (∃ M : I_Q93_Q97_DeHomineState, RespondeoBody M ∧
      M.immortalisExGratiaAnimamConservante M.homoInnocentia ∧
      M.incorruptibilitasInInnocentiaModus .exParteCausaeEfficientis ∧
      ¬ M.incorruptibilitasInInnocentiaModus .exParteMateriae) ∧
    ¬ @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine.ip_phys_0931_corpus_caeleste_incorruptibile_et_generatio
      ModernDetachedCosmology detachedPhysIP := by
  rcases respondeoBody_satisfiable with ⟨M, hB⟩
  have h97 := thm_I_q97_a1 M hB
  exact ⟨⟨M, hB, h97.2.1, h97.2.2.1, h97.2.2.2.1⟩,
    deHomine_ip_independent_of_physical_cosmology.2⟩

end FormalSumma.Adjudicated.I_Q93_Q97_DeHomine
