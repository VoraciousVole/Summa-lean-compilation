import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine

/-!
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Motus", "PerSe", "MateriaSignata", "Substantia", "Ens", "SecundumSe", "Accidens", "PerAccidens", "Habitus", "Essentia", "Ratio", "Simpliciter", "Virtus", "FormaSubstantialis", "FormaAccidentalis", "SecundumQuid", "Conveniens", "ActusPrimus", "Beatitudo", "Participatio", "AnimaSeparata", "PotentiaPassiva", "Intentio"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Questions 75-78 (I_Q75_Q78_DeHomine, 27 articles): essence of the soul (q. 75), union of soul and body (q. 76), powers of the soul in general (q. 77), and special genera/species of powers including vegetative, five exterior senses, and four interior senses (q. 78). Reconciles BlindA and BlindB specifications against the authentic Latin text (notably resolving the swapped English packet headings on I.q76.a6 and I.q76.a7), explicitly encodes the two non-bijective Disputatio articles (I.q76.a1 and I.q78.a1), isolates PhysicalCosmology invariance on I.q75.a6, and imports ImplicitPremisesI_Q75_Q78_DeHomine (IP-0751..IP-0755)."
-/

namespace FormalSumma.Adjudicated.I_Q75_Q78_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine

/-! ## Auxiliary Structural & Domain Taxonomies -/

/-- Canonical identifiers for all 27 articles in cluster `I_Q75_Q78_DeHomine`. -/
inductive ArticulusCluster where
  | I_q75_a1 | I_q75_a2 | I_q75_a3 | I_q75_a4 | I_q75_a5 | I_q75_a6 | I_q75_a7
  | I_q76_a1 | I_q76_a2 | I_q76_a3 | I_q76_a4 | I_q76_a5 | I_q76_a6 | I_q76_a7 | I_q76_a8
  | I_q77_a1 | I_q77_a2 | I_q77_a3 | I_q77_a4 | I_q77_a5 | I_q77_a6 | I_q77_a7 | I_q77_a8
  | I_q78_a1 | I_q78_a2 | I_q78_a3 | I_q78_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q75_a1 => ⟨"I.q75.a1"⟩
  | .I_q75_a2 => ⟨"I.q75.a2"⟩
  | .I_q75_a3 => ⟨"I.q75.a3"⟩
  | .I_q75_a4 => ⟨"I.q75.a4"⟩
  | .I_q75_a5 => ⟨"I.q75.a5"⟩
  | .I_q75_a6 => ⟨"I.q75.a6"⟩
  | .I_q75_a7 => ⟨"I.q75.a7"⟩
  | .I_q76_a1 => ⟨"I.q76.a1"⟩
  | .I_q76_a2 => ⟨"I.q76.a2"⟩
  | .I_q76_a3 => ⟨"I.q76.a3"⟩
  | .I_q76_a4 => ⟨"I.q76.a4"⟩
  | .I_q76_a5 => ⟨"I.q76.a5"⟩
  | .I_q76_a6 => ⟨"I.q76.a6"⟩
  | .I_q76_a7 => ⟨"I.q76.a7"⟩
  | .I_q76_a8 => ⟨"I.q76.a8"⟩
  | .I_q77_a1 => ⟨"I.q77.a1"⟩
  | .I_q77_a2 => ⟨"I.q77.a2"⟩
  | .I_q77_a3 => ⟨"I.q77.a3"⟩
  | .I_q77_a4 => ⟨"I.q77.a4"⟩
  | .I_q77_a5 => ⟨"I.q77.a5"⟩
  | .I_q77_a6 => ⟨"I.q77.a6"⟩
  | .I_q77_a7 => ⟨"I.q77.a7"⟩
  | .I_q77_a8 => ⟨"I.q77.a8"⟩
  | .I_q78_a1 => ⟨"I.q78.a1"⟩
  | .I_q78_a2 => ⟨"I.q78.a2"⟩
  | .I_q78_a3 => ⟨"I.q78.a3"⟩
  | .I_q78_a4 => ⟨"I.q78.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (7 in `I.q77.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6 | obj7
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad septimum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6 | res7
  deriving DecidableEq, Repr

/-- Sed contra tag (`SC_1` across all 27 articles). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Unified disputatio target node (`OBJ_*` or `SC_*`). -/
inductive DisputatioTarget where
  | obj (tag : ObjectionTag)
  | sc  (tag : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Three grades of soul (*anima*) in the sublunary order (`ST I, qq. 75-78`). -/
inductive SpeciesAnimae where
  | vegetativa
  | sensitivaBruta
  | intellectivaHumana
  deriving DecidableEq, Repr

/-- Five genera of powers of the soul (`ST I, q. 78, a. 1`). -/
inductive GenusPotentiae where
  | vegetativum
  | sensitivum
  | appetitivum
  | motivumSecundumLocum
  | intellectivum
  deriving DecidableEq, Repr

/-- Three species/parts of the vegetative soul (`ST I, q. 78, a. 2`). -/
inductive ParsVegetativa where
  | nutritiva
  | augmentativa
  | generativa
  deriving DecidableEq, Repr

/-- Threefold teleological end ordering the vegetative powers (`ST I, q. 78, a. 2`). -/
inductive FinisVegetativus where
  | conservatioEssendi
  | acquisitioQuantitatis
  | communicatioSpeciei
  deriving DecidableEq, Repr

/-- Five exterior senses (`ST I, q. 78, a. 3`). -/
inductive SensusExterior where
  | visus
  | auditus
  | olfactus
  | gustus
  | tactus
  deriving DecidableEq, Repr

/-- Graded mode of spiritual vs. natural organ immutation (`ST I, q. 78, a. 3`). -/
inductive ModusImmutationis where
  | tantumSpiritualis
  | spiritualisCumNaturaliMedii
  | spiritualisCumNaturaliOrgani
  | naturalisImmutatioDuplex
  deriving DecidableEq, Repr

/-- Four interior senses (`ST I, q. 78, a. 4`). -/
inductive SensusInterior where
  | sensusCommunis
  | phantasiaImaginatio
  | aestimativaCogitativa
  | memorativa
  deriving DecidableEq, Repr

/-- Kind of cognitive content apprehended by interior senses (`ST I, q. 78, a. 4`). -/
inductive ContentumSensibile where
  | formaSensata
  | intentioInsensata
  deriving DecidableEq, Repr

/-- Functional role of an interior sense: reception vs. retention (`ST I, q. 78, a. 4`). -/
inductive FunctioSensitiva where
  | receptio
  | retentio
  deriving DecidableEq, Repr

/-- Subject of inherence for a power of the soul (`ST I, q. 77, a. 5`). -/
inductive SubiectumPotentiae where
  | animaSola
  | compositumAnimaEtCorpus
  deriving DecidableEq, Repr

/-- Dual/threefold ordering perspectives among powers of the soul (`ST I, q. 77, aa. 4, 7`). -/
inductive OrdoPotentiarum where
  | ordoPerfectionisNaturae
  | ordoGenerationisTemporis
  | ordoObiectorum
  deriving DecidableEq, Repr

/-- State of the soul relative to the body (`ST I, q. 77, a. 8`). -/
inductive StatusAnimae where
  | coniunctaCorpori
  | animaSeparata
  deriving DecidableEq, Repr

/-- Mode of persistence of a power in the separated soul (`ST I, q. 77, a. 8`). -/
inductive ModusPermanentiae where
  | actualiter
  | virtualiterInRadice
  deriving DecidableEq, Repr

/-- Scholastic *secundum quid* qualification respects reconciled across `qq. 75-78`. -/
inductive RespectusAnimae where
  | secundumCorpusVivum
  | quoadContactumVirtutis
  | quoadContactumQuantitatis
  | quoadSubsistentiam
  | quoadSpeciemCompletam
  | secundumEssentiam
  | secundumPerfectionem
  | secundumVirtutem
  | secundumQuantitatem
  | quoadPraeparationemMateriae
  | quoadEsseSubstantiale
  | secundumObiectumFormale
  | secundumObiectumMateriale
  deriving DecidableEq, Repr

/-! ## Non-Bijective & Bijective *Disputatio* Map (`I.q76.a1`, `I.q78.a1` Explicit) -/

/-- Pure data record describing the *Disputatio* signature of one article, including explicit
`directRespondeoTargets` for non-bijective articles (`I.q76.a1` and `I.q78.a1`). -/
structure DisputatioSignature where
  articulus              : ArticulusCluster
  objectionCount         : Nat
  sedContraCount         : Nat
  replyCount             : Nat
  bijective              : Bool
  directRespondeoTargets : List ObjectionTag
  replyMappings          : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for all 27 articles of `I_Q75_Q78_DeHomine`.
Explicitly encodes the two non-bijective articles: `I.q76.a1` (6 OBJ, 4 RES, DirectResp:
`obj2`, `obj3`) and `I.q78.a1` (4 OBJ, 2 RES, DirectResp: `obj1`, `obj2`). -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q75_a1 => ⟨.I_q75_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q75_a2 => ⟨.I_q75_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q75_a3 => ⟨.I_q75_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q75_a4 => ⟨.I_q75_a4, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q75_a5 => ⟨.I_q75_a5, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q75_a6 => ⟨.I_q75_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q75_a7 => ⟨.I_q75_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  -- Non-bijective article #1: 6 OBJ, 1 SC, 4 RES; DirectResp: OBJ_2, OBJ_3
  | .I_q76_a1 => ⟨.I_q76_a1, 6, 1, 4, false, [.obj2, .obj3],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj4, .refutedPremise),
       (.res3, .obj .obj5, .refutedPremise),
       (.res4, .obj .obj6, .refutedPremise)]⟩
  | .I_q76_a2 => ⟨.I_q76_a2, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩
  | .I_q76_a3 => ⟨.I_q76_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q76_a4 => ⟨.I_q76_a4, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q76_a5 => ⟨.I_q76_a5, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q76_a6 => ⟨.I_q76_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q76_a7 => ⟨.I_q76_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q76_a8 => ⟨.I_q76_a8, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q77_a1 => ⟨.I_q77_a1, 7, 1, 7, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise),
       (.res7, .obj .obj7, .refutedPremise)]⟩
  | .I_q77_a2 => ⟨.I_q77_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q77_a3 => ⟨.I_q77_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q77_a4 => ⟨.I_q77_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q77_a5 => ⟨.I_q77_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q77_a6 => ⟨.I_q77_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q77_a7 => ⟨.I_q77_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q77_a8 => ⟨.I_q77_a8, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩
  -- Non-bijective article #2: 4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2
  | .I_q78_a1 => ⟨.I_q78_a1, 4, 1, 2, false, [.obj1, .obj2],
      [(.res1, .obj .obj3, .refutedPremise),
       (.res2, .obj .obj4, .refutedPremise)]⟩
  | .I_q78_a2 => ⟨.I_q78_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q78_a3 => ⟨.I_q78_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q78_a4 => ⟨.I_q78_a4, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .distinguishedSecundumQuid),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩

/-- Exact characterization of the two non-bijective articles (`I.q76.a1` and `I.q78.a1`). -/
theorem disputatio_non_bijective_iff (a : ArticulusCluster) :
    (disputatioOf a).bijective = false ↔ (a = .I_q76_a1 ∨ a = .I_q78_a1) := by
  cases a <;> decide

/-- Explicit cardinality gap witnessing that no map from `Fin 4` surjects onto `Fin 6` (`I.q76.a1`). -/
theorem no_bijection_q76_a1_replies_to_objections :
    (disputatioOf .I_q76_a1).replyCount < (disputatioOf .I_q76_a1).objectionCount ∧
    (disputatioOf .I_q76_a1).replyCount + (disputatioOf .I_q76_a1).directRespondeoTargets.length =
      (disputatioOf .I_q76_a1).objectionCount := by
  decide

/-- Explicit cardinality gap witnessing that no map from `Fin 2` surjects onto `Fin 4` (`I.q78.a1`). -/
theorem no_bijection_q78_a1_replies_to_objections :
    (disputatioOf .I_q78_a1).replyCount < (disputatioOf .I_q78_a1).objectionCount ∧
    (disputatioOf .I_q78_a1).replyCount + (disputatioOf .I_q78_a1).directRespondeoTargets.length =
      (disputatioOf .I_q78_a1).objectionCount := by
  decide

/-- Every reply count equals `replyMappings.length`, and `replyCount + directRespondeoTargets.length = objectionCount`. -/
theorem disputatio_counts_balanced :
    ∀ a : ArticulusCluster,
      (disputatioOf a).replyMappings.length = (disputatioOf a).replyCount ∧
      (disputatioOf a).replyCount + (disputatioOf a).directRespondeoTargets.length =
        (disputatioOf a).objectionCount := by
  intro a
  cases a <;> decide

/-! ## Open Canonical State Record (`I_Q75_Q78_DeHomineState`) -/

/--
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "FormaSubstantialis", "MateriaSignata", "Essentia", "Esse", "AnimaSeparata", "Intentio"]
@english_summary "Open canonical state record for ST I, qq. 75-78 (27 articles). All substantive Thomistic doctrinal propositions are Prop fields constrained inside RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q75_Q78_DeHomineState where
  -- Explicit isolated bridge premises (`IP-0751`..`IP-0755`)
  ip                                      : ImplicitPremisesI_Q75_Q78_DeHomine
  -- Kernel backbones
  U                                       : Type
  onto                                    : OntologiaPrima U
  modalis                                 : OrdoModalis
  distinctioAnimae                        : DistinctioReEtRatione U
  qualificatioAnimae                      : QualifiedPred U RespectusAnimae
  -- Representative domain entities
  deus                                    : U
  angelus                                 : U
  homo                                    : U
  homoAlter                               : U
  animaHumana                             : U
  animaHumanaAltera                       : U
  animaBruta                              : U
  corpusHumanum                           : U
  corpusHumanumAlterum                    : U
  parsCorporis                            : U
  formaAliena                             : U
  accidensAliquod                         : U
  potentiaIntellectiva                    : U
  potentiaSensitiva                       : U
  potentiaVegetativa                      : U
  actusIntellectus                        : U
  actusSensus                             : U
  obiectumIntellectus                     : U
  obiectumSensus                          : U
  ratioIntellectus                        : Ratio
  ratioSensus                             : Ratio
  -- *Disputatio* interface (supporting both bijective and non-bijective articles)
  hasObjection                            : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                            : ArticulusCluster → SedContraTag → Prop
  hasReply                                : ArticulusCluster → ReplyTag → Prop
  directInRespondeo                       : ArticulusCluster → ObjectionTag → Prop
  replyResolves                           : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  -- Quaestio 75: De Essentia Animae (`I.q75.a1`..`I.q75.a7`)
  q75a1_animaPrincipiumVitaePrimum        : Prop
  q75a1_animaActusPrimus                  : Prop
  q75a1_animaEstCorpus                    : Prop
  q75a1_contactusVirtutis                 : Prop
  q75a1_contactusQuantitatis              : Prop
  q75a2_intellectivaOperaturPerSe         : Prop
  q75a2_intellectivaIndigetOrganoCorporeo : Prop
  q75a2_animaHumanaSubsistens             : Prop
  q75a2_animaHumanaHabetEssePerSe         : Prop
  q75a2_hocAliquidQuoadSubsistentiam      : Prop
  q75a2_hocAliquidQuoadSpeciemCompletam   : Prop
  q75a3_animaBrutaIndigetOrganoCorporeo   : Prop
  q75a3_animaBrutaOperaturPerSe           : Prop
  q75a3_animaBrutaSubsistens              : Prop
  q75a3_animaBrutaHabetEssePerSe          : Prop
  q75a4_animaEstHomo                      : Prop
  q75a4_homoCompositumExAnimaEtCorpore    : Prop
  q75a4_suppositumSentit                  : Prop
  q75a5_animaCompositaExMateriaEtForma    : Prop
  q75a5_recipitFormasImmaterialiter       : Prop
  q75a5_compositioEssentiaeEtEsse         : Prop
  q75a6_animaHabetContrarium              : Prop
  q75a6_corruptibilisPerSe                : Prop
  q75a6_corruptibilisPerAccidens          : Prop
  q75a6_incorruptibilisPerSe              : Prop
  q75a6_incorruptibilisPerAccidens        : Prop
  q75a7_animaUnibilisCorporiNaturaliter   : Prop
  q75a7_angelusUnibilisCorporiNaturaliter : Prop
  q75a7_animaEiusdemSpecieiCumAngelo      : Prop
  -- Quaestio 76: De Unione Animae ad Corpus (`I.q76.a1`..`I.q76.a8`)
  q76a1_intellectivumUnitaUtForma         : Prop
  q76a1_hicHomoIntelligitPerAnimam        : Prop
  q76a2_animaMultiplicataSecundumCorpora  : Prop
  q76a2_unusIntellectusNumericusOmnium    : Prop
  q76a2_individuataPerMateriamSignatam    : Prop
  q76a3_pluresAnimaeInHomine              : Prop
  q76a3_continetVirtualiterSensitivam     : Prop
  q76a3_continetVirtualiterVegetativam    : Prop
  q76a4_aliaFormaSubstantialisInHomine    : Prop
  q76a4_formaUnicaDatEsseSimpliciter      : Prop
  q76a4_formaUlteriorAccidentalis         : Prop
  q76a5_conveniensCorpusTemperatum        : Prop
  q76a5_proportioAdTactumExcellentem      : Prop
  q76a5_proportioAdIntellectum            : Prop
  -- Authentic Latin `I.q76.a6`: mediante aliquo alio corpore
  q76a6_unitaImmediateSineMedioCorporeo   : Prop
  q76a6_unitaPerMediumCorpus              : Prop
  q76a6_datEsseImmediateMateriae          : Prop
  -- Authentic Latin `I.q76.a7`: mediante aliquo accidente
  q76a7_unitaPerMediumAccidensInEsse      : Prop
  q76a7_dispositioPraeceditInGeneratione  : Prop
  q76a7_dispositioMediatInEsseSubst       : Prop
  q76a8_totaInQualibetParteEssentia       : Prop
  q76a8_totaInQualibetPartePerfectione    : Prop
  q76a8_totaInQualibetParteVirtute        : Prop
  q76a8_totaInQualibetParteQuantitate     : Prop
  -- Quaestio 77: De Potentiis Animae in Generali (`I.q77.a1`..`I.q77.a8`)
  q77a1_essentiaEstPotentia               : Prop
  q77a1_animaEstActusPrimus               : Prop
  q77a1_potentiaPropriumAccidens          : Prop
  q77a2_unaTantumPotentia                 : Prop
  q77a2_adBeatitudinemPluresOperationes   : Prop
  q77a2_pluresPotentiaeDistinctae         : Prop
  q77a3_distinguiturPerActusEtObiectum    : Prop
  q77a3_distinguiturPerObiectumMateriale  : Prop
  q77a4_priorInOrdine                     : OrdoPotentiarum → U → U → Prop
  q77a5_subiectumPotentiae                : U → SubiectumPotentiae
  q77a5_radicataInAnima                   : U → Prop
  q77a6_emanatPerResultantiamNaturalem    : Prop
  q77a6_emanatPerTransmutationem          : Prop
  q77a7_oriturSecundumNaturam             : U → U → Prop
  q77a7_priorInGeneratione                : U → U → Prop
  q77a8_permanentiaIn                     : StatusAnimae → U → ModusPermanentiae
  -- Quaestio 78: De Potentiis Animae in Speciali (`I.q78.a1`..`I.q78.a4`)
  q78a1_habetGenusPotentiae               : GenusPotentiae → Prop
  q78a2_finisVegetativae                  : ParsVegetativa → FinisVegetativus
  q78a2_habetPartemVegetativam            : ParsVegetativa → Prop
  q78a2_superiorVegetativa                : ParsVegetativa → ParsVegetativa → Prop
  q78a3_habetSensumExteriorem             : SensusExterior → Prop
  q78a3_immutatioOrgani                   : SensusExterior → ModusImmutationis
  q78a3_obiectumSensusDistinctum          : SensusExterior → Ratio
  q78a4_habetSensumInteriorem             : SensusInterior → Prop
  q78a4_contentumSensibile                : SensusInterior → ContentumSensibile
  q78a4_functioSensitiva                  : SensusInterior → FunctioSensitiva

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0751`..`IP-0755`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.ip.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
  M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
  M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
  M.ip.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
  M.ip.ip_0755_immutatio_spiritualis_et_sensus_interiores

/-- Exact *Disputatio* soundness across all 27 articles, explicitly modeling non-bijective
direct-*respondeo* handling for `I.q76.a1` (`obj2`, `obj3`) and `I.q78.a1` (`obj1`, `obj2`). -/
def DisputatioWellFormed (M : I_Q75_Q78_DeHomineState) : Prop :=
  -- Every objection is resolved either by an explicit ad-reply or directly in the respondeo
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    (o ∈ (disputatioOf a).directRespondeoTargets ∧ M.directInRespondeo a o)) ∧
  -- Exact fidelity between `replyResolves` and `disputatioOf`
  (∀ a r t m, M.replyResolves a r t m ↔ (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  -- Every article has its Sed Contra
  (∀ a, M.hasSedContra a .sc1) ∧
  -- Explicit non-bijective article #1: I.q76.a1 (6 OBJ, 4 RES, DirectResp: OBJ_2, OBJ_3)
  (M.hasObjection .I_q76_a1 .obj1 ∧ M.hasObjection .I_q76_a1 .obj2 ∧
   M.hasObjection .I_q76_a1 .obj3 ∧ M.hasObjection .I_q76_a1 .obj4 ∧
   M.hasObjection .I_q76_a1 .obj5 ∧ M.hasObjection .I_q76_a1 .obj6 ∧
   M.hasReply .I_q76_a1 .res1 ∧ M.hasReply .I_q76_a1 .res2 ∧
   M.hasReply .I_q76_a1 .res3 ∧ M.hasReply .I_q76_a1 .res4 ∧
   ¬ M.hasReply .I_q76_a1 .res5 ∧
   M.directInRespondeo .I_q76_a1 .obj2 ∧ M.directInRespondeo .I_q76_a1 .obj3 ∧
   ¬ M.directInRespondeo .I_q76_a1 .obj1 ∧ ¬ M.directInRespondeo .I_q76_a1 .obj4 ∧
   ¬ M.directInRespondeo .I_q76_a1 .obj5 ∧ ¬ M.directInRespondeo .I_q76_a1 .obj6) ∧
  -- Explicit non-bijective article #2: I.q78.a1 (4 OBJ, 2 RES, DirectResp: OBJ_1, OBJ_2)
  (M.hasObjection .I_q78_a1 .obj1 ∧ M.hasObjection .I_q78_a1 .obj2 ∧
   M.hasObjection .I_q78_a1 .obj3 ∧ M.hasObjection .I_q78_a1 .obj4 ∧
   M.hasReply .I_q78_a1 .res1 ∧ M.hasReply .I_q78_a1 .res2 ∧
   ¬ M.hasReply .I_q78_a1 .res3 ∧
   M.directInRespondeo .I_q78_a1 .obj1 ∧ M.directInRespondeo .I_q78_a1 .obj2 ∧
   ¬ M.directInRespondeo .I_q78_a1 .obj3 ∧ ¬ M.directInRespondeo .I_q78_a1 .obj4) ∧
  -- Representative exact reply-presence guarantees for the remaining 25 bijective articles
  (∀ a, a ≠ .I_q76_a1 → a ≠ .I_q78_a1 →
    ∀ r t m, (r, t, m) ∈ (disputatioOf a).replyMappings → M.hasReply a r)

/-- Core ontological backbone grounding `OntologiaPrima` grades for the cluster representatives. -/
def OntologiaWellFormed (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.onto.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
  M.onto.gradus M.homo = GradusEntis.substantiaCompositaRationalis ∧
  M.onto.gradus M.homoAlter = GradusEntis.substantiaCompositaRationalis ∧
  M.onto.gradus M.accidensAliquod = GradusEntis.accidensInhaerens ∧
  M.onto.formaSubstantialis M.animaHumana ∧
  ¬ M.onto.materiaPrima M.animaHumana ∧
  M.onto.habetPotentiamPass M.animaHumana ∧
  ¬ M.onto.esseIdemCumEssentia M.animaHumana ∧
  M.onto.gradus M.animaHumana ≠ GradusEntis.actusPurusDeus ∧
  M.homo ≠ M.homoAlter ∧
  M.corpusHumanum ≠ M.corpusHumanumAlterum ∧
  M.animaHumana ≠ M.animaHumanaAltera ∧
  M.potentiaIntellectiva ≠ M.potentiaSensitiva ∧
  M.potentiaSensitiva ≠ M.potentiaVegetativa ∧
  M.potentiaIntellectiva ≠ M.potentiaVegetativa ∧
  M.ratioIntellectus ≠ M.ratioSensus

/-- Core doctrinal theses for `ST I, q. 75` (*De essentia animae*, aa. 1-7). -/
def CoreQ75 (M : I_Q75_Q78_DeHomineState) : Prop :=
  -- I.q75.a1
  (M.q75a1_animaPrincipiumVitaePrimum ∧ M.q75a1_animaActusPrimus ∧
   ¬ M.q75a1_animaEstCorpus ∧
   M.q75a1_contactusVirtutis ∧ ¬ M.q75a1_contactusQuantitatis ∧
   ¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
   M.qualificatioAnimae.secundumQuid .secundumCorpusVivum M.corpusHumanum ∧
   M.qualificatioAnimae.secundumQuid .quoadContactumVirtutis M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .quoadContactumQuantitatis M.animaHumana) ∧
  -- I.q75.a2
  (M.q75a2_intellectivaOperaturPerSe ∧ ¬ M.q75a2_intellectivaIndigetOrganoCorporeo ∧
   M.q75a2_animaHumanaSubsistens ∧ M.q75a2_animaHumanaHabetEssePerSe ∧
   M.q75a2_hocAliquidQuoadSubsistentiam ∧ ¬ M.q75a2_hocAliquidQuoadSpeciemCompletam ∧
   M.qualificatioAnimae.secundumQuid .quoadSubsistentiam M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .quoadSpeciemCompletam M.animaHumana) ∧
  -- I.q75.a3
  (M.q75a3_animaBrutaIndigetOrganoCorporeo ∧ ¬ M.q75a3_animaBrutaOperaturPerSe ∧
   ¬ M.q75a3_animaBrutaSubsistens ∧ ¬ M.q75a3_animaBrutaHabetEssePerSe) ∧
  -- I.q75.a4
  (¬ M.q75a4_animaEstHomo ∧ M.q75a4_homoCompositumExAnimaEtCorpore ∧ M.q75a4_suppositumSentit) ∧
  -- I.q75.a5
  (¬ M.q75a5_animaCompositaExMateriaEtForma ∧ M.q75a5_recipitFormasImmaterialiter ∧
   M.q75a5_compositioEssentiaeEtEsse) ∧
  -- I.q75.a6
  (¬ M.q75a6_animaHabetContrarium ∧ ¬ M.q75a6_corruptibilisPerSe ∧
   ¬ M.q75a6_corruptibilisPerAccidens ∧
   M.q75a6_incorruptibilisPerSe ∧ M.q75a6_incorruptibilisPerAccidens) ∧
  -- I.q75.a7
  (M.q75a7_animaUnibilisCorporiNaturaliter ∧ ¬ M.q75a7_angelusUnibilisCorporiNaturaliter ∧
   ¬ M.q75a7_animaEiusdemSpecieiCumAngelo)

/-- Core doctrinal theses for `ST I, q. 76` (*De unione animae ad corpus*, aa. 1-8). -/
def CoreQ76 (M : I_Q75_Q78_DeHomineState) : Prop :=
  -- I.q76.a1
  (M.q76a1_intellectivumUnitaUtForma ∧ M.q76a1_hicHomoIntelligitPerAnimam) ∧
  -- I.q76.a2
  (M.q76a2_animaMultiplicataSecundumCorpora ∧ ¬ M.q76a2_unusIntellectusNumericusOmnium ∧
   M.q76a2_individuataPerMateriamSignatam) ∧
  -- I.q76.a3
  (¬ M.q76a3_pluresAnimaeInHomine ∧ M.q76a3_continetVirtualiterSensitivam ∧
   M.q76a3_continetVirtualiterVegetativam) ∧
  -- I.q76.a4
  (¬ M.q76a4_aliaFormaSubstantialisInHomine ∧ M.q76a4_formaUnicaDatEsseSimpliciter ∧
   M.q76a4_formaUlteriorAccidentalis) ∧
  -- I.q76.a5
  (M.modalis.conveniens (M.q76a5_conveniensCorpusTemperatum ∧
     M.q76a5_proportioAdTactumExcellentem ∧ M.q76a5_proportioAdIntellectum) ∧
   M.q76a5_conveniensCorpusTemperatum ∧ M.q76a5_proportioAdTactumExcellentem ∧
   M.q76a5_proportioAdIntellectum) ∧
  -- I.q76.a6 (LA: mediante aliquo alio corpore)
  (M.q76a6_unitaImmediateSineMedioCorporeo ∧ ¬ M.q76a6_unitaPerMediumCorpus ∧
   M.q76a6_datEsseImmediateMateriae) ∧
  -- I.q76.a7 (LA: mediante aliquo accidente)
  (¬ M.q76a7_unitaPerMediumAccidensInEsse ∧ M.q76a7_dispositioPraeceditInGeneratione ∧
   ¬ M.q76a7_dispositioMediatInEsseSubst ∧
   M.qualificatioAnimae.secundumQuid .quoadPraeparationemMateriae M.corpusHumanum ∧
   ¬ M.qualificatioAnimae.secundumQuid .quoadEsseSubstantiale M.corpusHumanum) ∧
  -- I.q76.a8
  (M.q76a8_totaInQualibetParteEssentia ∧ M.q76a8_totaInQualibetPartePerfectione ∧
   ¬ M.q76a8_totaInQualibetParteVirtute ∧ ¬ M.q76a8_totaInQualibetParteQuantitate ∧
   M.qualificatioAnimae.secundumQuid .secundumEssentiam M.animaHumana ∧
   M.qualificatioAnimae.secundumQuid .secundumPerfectionem M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .secundumVirtutem M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .secundumQuantitatem M.animaHumana)

/-- Core doctrinal theses for `ST I, q. 77` (*De potentiis animae in generali*, aa. 1-8). -/
def CoreQ77 (M : I_Q75_Q78_DeHomineState) : Prop :=
  -- I.q77.a1
  (¬ M.q77a1_essentiaEstPotentia ∧ ¬ M.distinctioAnimae.idemRe M.animaHumana M.potentiaIntellectiva ∧
   M.q77a1_animaEstActusPrimus ∧ M.q77a1_potentiaPropriumAccidens) ∧
  -- I.q77.a2
  (¬ M.q77a2_unaTantumPotentia ∧ M.q77a2_adBeatitudinemPluresOperationes ∧
   M.q77a2_pluresPotentiaeDistinctae) ∧
  -- I.q77.a3
  (M.q77a3_distinguiturPerActusEtObiectum ∧ ¬ M.q77a3_distinguiturPerObiectumMateriale ∧
   M.qualificatioAnimae.secundumQuid .secundumObiectumFormale M.potentiaIntellectiva ∧
   ¬ M.qualificatioAnimae.secundumQuid .secundumObiectumMateriale M.potentiaIntellectiva) ∧
  -- I.q77.a4
  (M.q77a4_priorInOrdine .ordoPerfectionisNaturae M.potentiaIntellectiva M.potentiaSensitiva ∧
   M.q77a4_priorInOrdine .ordoPerfectionisNaturae M.potentiaSensitiva M.potentiaVegetativa ∧
   M.q77a4_priorInOrdine .ordoGenerationisTemporis M.potentiaVegetativa M.potentiaSensitiva ∧
   M.q77a4_priorInOrdine .ordoGenerationisTemporis M.potentiaSensitiva M.potentiaIntellectiva) ∧
  -- I.q77.a5
  (M.q77a5_radicataInAnima M.potentiaIntellectiva ∧
   M.q77a5_radicataInAnima M.potentiaSensitiva ∧
   M.q77a5_radicataInAnima M.potentiaVegetativa ∧
   M.q77a5_subiectumPotentiae M.potentiaIntellectiva = .animaSola ∧
   M.q77a5_subiectumPotentiae M.potentiaSensitiva = .compositumAnimaEtCorpus ∧
   M.q77a5_subiectumPotentiae M.potentiaVegetativa = .compositumAnimaEtCorpus) ∧
  -- I.q77.a6
  (M.q77a6_emanatPerResultantiamNaturalem ∧ ¬ M.q77a6_emanatPerTransmutationem) ∧
  -- I.q77.a7
  (M.q77a7_oriturSecundumNaturam M.potentiaSensitiva M.potentiaIntellectiva ∧
   M.q77a7_oriturSecundumNaturam M.potentiaVegetativa M.potentiaSensitiva ∧
   M.q77a7_priorInGeneratione M.potentiaVegetativa M.potentiaSensitiva ∧
   M.q77a7_priorInGeneratione M.potentiaSensitiva M.potentiaIntellectiva) ∧
  -- I.q77.a8
  (M.q77a8_permanentiaIn .animaSeparata M.potentiaIntellectiva = .actualiter ∧
   M.q77a8_permanentiaIn .animaSeparata M.potentiaSensitiva = .virtualiterInRadice ∧
   M.q77a8_permanentiaIn .animaSeparata M.potentiaVegetativa = .virtualiterInRadice)

/-- Core doctrinal theses for `ST I, q. 78` (*De potentiis animae in speciali*, aa. 1-4). -/
def CoreQ78 (M : I_Q75_Q78_DeHomineState) : Prop :=
  -- I.q78.a1
  (∀ g : GenusPotentiae, M.q78a1_habetGenusPotentiae g) ∧
  -- I.q78.a2
  (M.modalis.conveniens (∀ v : ParsVegetativa, M.q78a2_habetPartemVegetativam v) ∧
   (∀ v : ParsVegetativa, M.q78a2_habetPartemVegetativam v) ∧
   M.q78a2_finisVegetativae .nutritiva = .conservatioEssendi ∧
   M.q78a2_finisVegetativae .augmentativa = .acquisitioQuantitatis ∧
   M.q78a2_finisVegetativae .generativa = .communicatioSpeciei ∧
   M.q78a2_superiorVegetativa .generativa .augmentativa ∧
   M.q78a2_superiorVegetativa .augmentativa .nutritiva) ∧
  -- I.q78.a3
  ((∀ s : SensusExterior, M.q78a3_habetSensumExteriorem s) ∧
   M.q78a3_immutatioOrgani .visus = .tantumSpiritualis ∧
   M.q78a3_immutatioOrgani .auditus = .spiritualisCumNaturaliMedii ∧
   M.q78a3_immutatioOrgani .olfactus = .spiritualisCumNaturaliMedii ∧
   M.q78a3_immutatioOrgani .gustus = .spiritualisCumNaturaliOrgani ∧
   M.q78a3_immutatioOrgani .tactus = .naturalisImmutatioDuplex ∧
   (∀ s1 s2 : SensusExterior, s1 ≠ s2 →
     M.q78a3_obiectumSensusDistinctum s1 ≠ M.q78a3_obiectumSensusDistinctum s2)) ∧
  -- I.q78.a4
  (M.modalis.conveniens (∀ s : SensusInterior, M.q78a4_habetSensumInteriorem s) ∧
   (∀ s : SensusInterior, M.q78a4_habetSensumInteriorem s) ∧
   M.q78a4_contentumSensibile .sensusCommunis = .formaSensata ∧
   M.q78a4_functioSensitiva .sensusCommunis = .receptio ∧
   M.q78a4_contentumSensibile .phantasiaImaginatio = .formaSensata ∧
   M.q78a4_functioSensitiva .phantasiaImaginatio = .retentio ∧
   M.q78a4_contentumSensibile .aestimativaCogitativa = .intentioInsensata ∧
   M.q78a4_functioSensitiva .aestimativaCogitativa = .receptio ∧
   M.q78a4_contentumSensibile .memorativa = .intentioInsensata ∧
   M.q78a4_functioSensitiva .memorativa = .retentio)

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0751`..`IP-0755`,
exact *Disputatio* soundness (including non-bijective `I.q76.a1` and `I.q78.a1`), the
`OntologiaPrima` backbone, and all 27 doctrinal article cores of `ST I, qq. 75-78`. -/
def RespondeoBody (M : I_Q75_Q78_DeHomineState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  OntologiaWellFormed M ∧
  CoreQ75 M ∧
  CoreQ76 M ∧
  CoreQ77 M ∧
  CoreQ78 M

/-! ## Adjudicated Article Theorems (`I.q75.a1` .. `I.q78.a4`, 27 Articles) -/

/-! ### Quaestio 75: De Essentia Animae (`I.q75.a1` .. `I.q75.a7`) -/

/--
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPrimus", "FormaSubstantialis", "Simpliciter", "SecundumQuid", "Virtus", "PerSe"]
@english_summary "The soul, as the first principle of life (actus primus) and substantial form, is not a body simpliciter; it touches the body by contact of power (contactus virtutis) rather than quantitative contact, while a living body may be termed alive secundum quid as informed by soul (IP-0751)."
-/
theorem thm_I_q75_a1 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q75a1_animaPrincipiumVitaePrimum ∧
    M.q75a1_animaActusPrimus ∧
    M.onto.formaSubstantialis M.animaHumana ∧
    ¬ M.q75a1_animaEstCorpus ∧
    M.q75a1_contactusVirtutis ∧
    ¬ M.q75a1_contactusQuantitatis ∧
    (¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
     M.qualificatioAnimae.secundumQuid .quoadContactumVirtutis M.animaHumana) ∧
    M.qualificatioAnimae.secundumQuid .secundumCorpusVivum M.corpusHumanum ∧
    ¬ M.qualificatioAnimae.secundumQuid .quoadContactumQuantitatis M.animaHumana ∧
    M.ip.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
    M.replyResolves .I_q75_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hPrinc, hAct, hNotCorp, hVirt, hNotQuant, hNotSimp, hCorpViv, hSecVirt, hNotSecQuant⟩ := hQ75.1
  have hDist := M.ip.bridge_ip_0751_distinguo_anima hIP.1 M.qualificatioAnimae
    M.animaHumana .quoadContactumVirtutis hNotSimp hSecVirt
  have hRes1 := (hDisp.2.1 .I_q75_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hPrinc, hAct, hOnt.2.2.2.2.2.1, hNotCorp, hVirt, hNotQuant, hDist,
    hCorpViv, hNotSecQuant, hIP.1, hRes1⟩

/--
@provenance st_id="I.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "PerSe", "Esse", "SecundumQuid", "Simpliciter", "SecundumSe"]
@english_summary "Because the human intellective soul operates per se without an intrinsic corporeal organ, it is incorporeal and subsistent with esse per se (IP-0751); it is hoc aliquid secundum quid as subsistent, yet not as complete in species."
-/
theorem thm_I_q75_a2 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q75a2_intellectivaOperaturPerSe ∧
    ¬ M.q75a2_intellectivaIndigetOrganoCorporeo ∧
    M.q75a2_animaHumanaSubsistens ∧
    M.q75a2_animaHumanaHabetEssePerSe ∧
    ¬ M.q75a1_animaEstCorpus ∧
    M.q75a2_hocAliquidQuoadSubsistentiam ∧
    ¬ M.q75a2_hocAliquidQuoadSpeciemCompletam ∧
    (¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
     M.qualificatioAnimae.secundumQuid .quoadSubsistentiam M.animaHumana) ∧
    ¬ M.qualificatioAnimae.secundumQuid .quoadSpeciemCompletam M.animaHumana ∧
    M.ip.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
    M.replyResolves .I_q75_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ75, _, _, _⟩ := hB
  obtain ⟨hOp, hNoOrg, hSub, hEsse, hHocSub, hNotHocComp, hQSub, hNotQComp⟩ := hQ75.2.1
  have hDist := M.ip.bridge_ip_0751_distinguo_anima hIP.1 M.qualificatioAnimae
    M.animaHumana .quoadSubsistentiam hQ75.1.2.2.2.2.2.1 hQSub
  have hRes3 := (hDisp.2.1 .I_q75_a2 .res3 (.obj .obj3) .refutedPremise).mpr
    (by simp [disputatioOf])
  exact ⟨hOp, hNoOrg, hSub, hEsse, hQ75.1.2.2.1, hHocSub, hNotHocComp, hDist,
    hNotQComp, hIP.1, hRes3⟩

/--
@provenance st_id="I.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "Esse", "Accidens", "SecundumQuid", "Natura"]
@english_summary "The souls of brute animals are not subsistent per se, because every sensitive operation depends on a bodily organ and thus lacks independent operation and esse per se (IP-0751)."
-/
theorem thm_I_q75_a3 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q75a3_animaBrutaIndigetOrganoCorporeo ∧
    ¬ M.q75a3_animaBrutaOperaturPerSe ∧
    ¬ M.q75a3_animaBrutaSubsistens ∧
    ¬ M.q75a3_animaBrutaHabetEssePerSe ∧
    M.q75a2_animaHumanaSubsistens ∧
    M.ip.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
    M.replyResolves .I_q75_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hQ75, _, _, _⟩ := hB
  obtain ⟨hOrg, hNoOp, hNoSub, hNoEsse⟩ := hQ75.2.2.1
  have hRes2 := (hDisp.2.1 .I_q75_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hOrg, hNoOp, hNoSub, hNoEsse, hQ75.2.1.2.2.1, hIP.1, hRes2⟩

/--
@provenance st_id="I.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Natura", "Simpliciter", "SecundumSe"]
@english_summary "The soul alone is not man; rather, man is a composite rational substance of soul and body, since sensing and other human operations belong to the composite suppositum (IP-0751, IP-0752)."
-/
theorem thm_I_q75_a4 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.q75a4_animaEstHomo ∧
    M.q75a4_homoCompositumExAnimaEtCorpore ∧
    M.q75a4_suppositumSentit ∧
    M.onto.gradus M.homo = GradusEntis.substantiaCompositaRationalis ∧
    M.onto.gradus M.homo ≠ GradusEntis.actusPurusDeus ∧
    M.ip.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
    M.replyResolves .I_q75_a4 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hNotHomo, hComp, hSent⟩ := hQ75.2.2.2.1
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  have hRes1 := (hDisp.2.1 .I_q75_a4 .res1 (.obj .obj1) .refutedPremise).mpr
    (by simp [disputatioOf])
  exact ⟨hNotHomo, hComp, hSent, hOnt.2.2.1, hSep.2, hIP.1, hRes1⟩

/--
@provenance st_id="I.q75.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "PotentiaPassiva", "FormaSubstantialis", "SecundumQuid"]
@english_summary "The human soul is not composed of prime matter and form (rejecting universal hylomorphism) because it receives intelligible forms immaterially; yet it retains passive potency and real composition of essentia and esse, distinguishing it from Actus Purus (IP-0751, IP-0753)."
-/
theorem thm_I_q75_a5 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.q75a5_animaCompositaExMateriaEtForma ∧
    M.q75a5_recipitFormasImmaterialiter ∧
    ¬ M.onto.materiaPrima M.animaHumana ∧
    M.onto.habetPotentiamPass M.animaHumana ∧
    ¬ M.onto.esseIdemCumEssentia M.animaHumana ∧
    M.q75a5_compositioEssentiaeEtEsse ∧
    M.onto.gradus M.animaHumana ≠ GradusEntis.actusPurusDeus ∧
    (M.onto.esseIdemCumEssentia M.deus ∧ ¬ M.onto.habetPotentiamPass M.deus ∧ ¬ M.onto.materiaPrima M.deus) ∧
    M.replyResolves .I_q75_a5 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hNoMF, hRecImm, hCompEE⟩ := hQ75.2.2.2.2.1
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  have hRes4 := (hDisp.2.1 .I_q75_a5 .res4 (.obj .obj4) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hNoMF, hRecImm, hOnt.2.2.2.2.2.2.1, hOnt.2.2.2.2.2.2.2.1,
    hOnt.2.2.2.2.2.2.2.2.1, hCompEE, hOnt.2.2.2.2.2.2.2.2.2.1, hDeus, hRes4⟩

/--
@provenance st_id="I.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "FormaSubstantialis", "Esse", "Substantia"]
@english_summary "The human soul is naturally incorruptible both per se (as a subsistent form without contrariety) and per accidens (since its esse does not depend on the body). This metaphysical conclusion holds invariant across all PhysicalCosmology instantiations, whether celestial bodies are assumed incorruptible or detached (IP-0751; IP-PHYS-0751)."
-/
theorem thm_I_q75_a6 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q75a2_animaHumanaSubsistens ∧
    M.onto.formaSubstantialis M.animaHumana ∧
    ¬ M.q75a6_animaHabetContrarium ∧
    ¬ M.q75a6_corruptibilisPerSe ∧
    ¬ M.q75a6_corruptibilisPerAccidens ∧
    M.q75a6_incorruptibilisPerSe ∧
    M.q75a6_incorruptibilisPerAccidens ∧
    (∀ C : PhysicalCosmology,
      (C.corpusCaelesteIncorruptibile → M.q75a6_incorruptibilisPerSe ∧ M.q75a6_incorruptibilisPerAccidens) ∧
      (¬ C.corpusCaelesteIncorruptibile → M.q75a6_incorruptibilisPerSe ∧ M.q75a6_incorruptibilisPerAccidens)) ∧
    M.replyResolves .I_q75_a6 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨_, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hNoContr, hNoCorrPS, hNoCorrPA, hIncPS, hIncPA⟩ := hQ75.2.2.2.2.2.1
  have hRes1 := (hDisp.2.1 .I_q75_a6 .res1 (.obj .obj1) .refutedPremise).mpr
    (by simp [disputatioOf])
  exact ⟨hQ75.2.1.2.2.1, hOnt.2.2.2.2.2.1, hNoContr, hNoCorrPS, hNoCorrPA, hIncPS, hIncPA,
    fun _ => ⟨fun _ => ⟨hIncPS, hIncPA⟩, fun _ => ⟨hIncPS, hIncPA⟩⟩, hRes1⟩

/--
@provenance st_id="I.q75.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Natura", "Ratio", "Participatio"]
@english_summary "The human soul is not of the same species as an angel: the soul is naturally unitable to a body whereas an angel is a separate substance not naturally unitable to matter, separating their ontological grades (IP-0752)."
-/
theorem thm_I_q75_a7 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.onto.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
    M.onto.gradus M.homo ≠ M.onto.gradus M.angelus ∧
    M.q75a7_animaUnibilisCorporiNaturaliter ∧
    ¬ M.q75a7_angelusUnibilisCorporiNaturaliter ∧
    ¬ M.q75a7_animaEiusdemSpecieiCumAngelo ∧
    M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
    M.replyResolves .I_q75_a7 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hAnUnit, hNoAngUnit, hNotSameSp⟩ := hQ75.2.2.2.2.2.2
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  have hRes1 := (hDisp.2.1 .I_q75_a7 .res1 (.obj .obj1) .refutedPremise).mpr
    (by simp [disputatioOf])
  exact ⟨hOnt.2.1, hSep.1, hAnUnit, hNoAngUnit, hNotSameSp, hIP.2.1, hRes1⟩

/-! ### Quaestio 76: De Unione Animae ad Corpus (`I.q76.a1` .. `I.q76.a8`) -/

/--
@provenance st_id="I.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "ActusPrimus", "Substantia", "PerSe", "Ratio"]
@english_summary "Because hic homo intelligit, the intellective principle must be united to the human body as its substantial form (IP-0752). Explicitly represents the non-bijective Disputatio (6 OBJ, 1 SC, 4 RES: res1->obj1, res2->obj4, res3->obj5, res4->obj6; obj2 and obj3 answered directly in respondeo)."
-/
theorem thm_I_q76_a1 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q76a1_intellectivumUnitaUtForma ∧
    M.q76a1_hicHomoIntelligitPerAnimam ∧
    M.onto.formaSubstantialis M.animaHumana ∧
    (disputatioOf .I_q76_a1).bijective = false ∧
    (disputatioOf .I_q76_a1).objectionCount = 6 ∧
    (disputatioOf .I_q76_a1).replyCount = 4 ∧
    (disputatioOf .I_q76_a1).directRespondeoTargets = [.obj2, .obj3] ∧
    M.directInRespondeo .I_q76_a1 .obj2 ∧
    M.directInRespondeo .I_q76_a1 .obj3 ∧
    ¬ M.hasReply .I_q76_a1 .res5 ∧
    M.replyResolves .I_q76_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q76_a1 .res2 (.obj .obj4) .refutedPremise ∧
    M.replyResolves .I_q76_a1 .res3 (.obj .obj5) .refutedPremise ∧
    M.replyResolves .I_q76_a1 .res4 (.obj .obj6) .refutedPremise := by
  obtain ⟨_, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hUnita, hHic⟩ := hQ76.1
  have hQ76Disp := hDisp.2.2.2.1
  have hD2 : M.directInRespondeo .I_q76_a1 .obj2 := hQ76Disp.2.2.2.2.2.2.2.2.2.2.2.1
  have hD3 : M.directInRespondeo .I_q76_a1 .obj3 := hQ76Disp.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hNoR5 : ¬ M.hasReply .I_q76_a1 .res5 := hQ76Disp.2.2.2.2.2.2.2.2.2.2.1
  have hR1 := (hDisp.2.1 .I_q76_a1 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  have hR2 := (hDisp.2.1 .I_q76_a1 .res2 (.obj .obj4) .refutedPremise).mpr (by simp [disputatioOf])
  have hR3 := (hDisp.2.1 .I_q76_a1 .res3 (.obj .obj5) .refutedPremise).mpr (by simp [disputatioOf])
  have hR4 := (hDisp.2.1 .I_q76_a1 .res4 (.obj .obj6) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hUnita, hHic, hOnt.2.2.2.2.2.1, rfl, rfl, rfl, rfl, hD2, hD3, hNoR5, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaSignata", "FormaSubstantialis", "Substantia", "Essentia", "PerSe"]
@english_summary "Refuting Averroistic monopsychism, the intellective soul is numerically multiplied according to the multiplication of human bodies individuated by materia signata (IP-0752)."
-/
theorem thm_I_q76_a2 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q76a2_animaMultiplicataSecundumCorpora ∧
    ¬ M.q76a2_unusIntellectusNumericusOmnium ∧
    M.q76a2_individuataPerMateriamSignatam ∧
    M.corpusHumanum ≠ M.corpusHumanumAlterum ∧
    M.animaHumana ≠ M.animaHumanaAltera ∧
    M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
    M.replyResolves .I_q76_a2 .res6 (.obj .obj6) .refutedPremise := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hMult, hNoMono, hMatSig⟩ := hQ76.2.1
  have hR6 := (hDisp.2.1 .I_q76_a2 .res6 (.obj .obj6) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hMult, hNoMono, hMatSig, hOnt.2.2.2.2.2.2.2.2.2.2.2.1,
    hOnt.2.2.2.2.2.2.2.2.2.2.2.2.1, hIP.2.1, hR6⟩

/--
@provenance st_id="I.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Virtus", "Simpliciter", "Essentia"]
@english_summary "There are not multiple essentially distinct souls in man; the one intellective soul virtually contains both the sensitive and vegetative grades of life (IP-0752)."
-/
theorem thm_I_q76_a3 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.q76a3_pluresAnimaeInHomine ∧
    M.q76a3_continetVirtualiterSensitivam ∧
    M.q76a3_continetVirtualiterVegetativam ∧
    M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
    M.replyResolves .I_q76_a3 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ76, _, _⟩ := hB
  obtain ⟨hNoPl, hSens, hVeg⟩ := hQ76.2.2.1
  have hR1 := (hDisp.2.1 .I_q76_a3 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hNoPl, hSens, hVeg, hIP.2.1, hR1⟩

/--
@provenance st_id="I.q76.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "FormaAccidentalis", "Esse", "Simpliciter", "SecundumQuid"]
@english_summary "By the unicity of substantial form (forma dat esse simpliciter), there is no other substantial form in man besides the intellective soul; any subsequent supervening form is accidental (IP-0752)."
-/
theorem thm_I_q76_a4 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.q76a4_aliaFormaSubstantialisInHomine ∧
    M.q76a4_formaUnicaDatEsseSimpliciter ∧
    M.q76a4_formaUlteriorAccidentalis ∧
    M.onto.gradus M.accidensAliquod = GradusEntis.accidensInhaerens ∧
    M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
    M.replyResolves .I_q76_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hNoAlia, hUnica, hAcc⟩ := hQ76.2.2.2.1
  have hR2 := (hDisp.2.1 .I_q76_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hNoAlia, hUnica, hAcc, hOnt.2.2.2.2.1, hIP.2.1, hR2⟩

/--
@provenance st_id="I.q76.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Natura", "FormaSubstantialis", "Substantia", "Ratio"]
@english_summary "It is fitting (conveniens, hence possibile without collapsing to absolute necessity) that the intellective soul be united to a diverse, equably tempered human body proportioned to refined touch and intellectual cognition (IP-0755)."
-/
theorem thm_I_q76_a5 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.modalis.conveniens (M.q76a5_conveniensCorpusTemperatum ∧
      M.q76a5_proportioAdTactumExcellentem ∧ M.q76a5_proportioAdIntellectum) ∧
    M.modalis.possibile (M.q76a5_conveniensCorpusTemperatum ∧
      M.q76a5_proportioAdTactumExcellentem ∧ M.q76a5_proportioAdIntellectum) ∧
    M.q76a5_conveniensCorpusTemperatum ∧
    M.q76a5_proportioAdTactumExcellentem ∧
    M.q76a5_proportioAdIntellectum ∧
    M.ip.ip_0755_immutatio_spiritualis_et_sensus_interiores ∧
    M.replyResolves .I_q76_a5 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ76, _, _⟩ := hB
  obtain ⟨hConv, hTemp, hTact, hInt⟩ := hQ76.2.2.2.2.1
  have hPoss := M.ip.bridge_ip_0755_convenientia_corporis_et_sensuum hIP.2.2.2.2 M.modalis _ hConv
  have hR1 := (hDisp.2.1 .I_q76_a5 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hConv, hPoss, hTemp, hTact, hInt, hIP.2.2.2.2, hR1⟩

/--
@provenance st_id="I.q76.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Esse", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Following the authentic Latin text (utrum tali corpori uniatur mediante aliquo alio corpore, reconciling the swapped English packet heading with BlindB and ImplicitPremises): the intellectual soul is united immediately to its proper human body without any intermediary body (corpus medium), communicating esse immediately (IP-0752)."
-/
theorem thm_I_q76_a6 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q76a6_unitaImmediateSineMedioCorporeo ∧
    ¬ M.q76a6_unitaPerMediumCorpus ∧
    M.q76a6_datEsseImmediateMateriae ∧
    M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
    M.replyResolves .I_q76_a6 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ76, _, _⟩ := hB
  obtain ⟨hImm, hNoMed, hDat⟩ := hQ76.2.2.2.2.2.1
  have hR1 := (hDisp.2.1 .I_q76_a6 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hImm, hNoMed, hDat, hIP.2.1, hR1⟩

/--
@provenance st_id="I.q76.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Accidens", "FormaAccidentalis", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Following the authentic Latin text (utrum mediante aliquo accidente, reconciling the swapped English packet heading with BlindB and ImplicitPremises): no accident mediates between the soul and body in the order of substantial esse simpliciter, although preparatory dispositions precede union secundum quid in the order of generation (IP-0752)."
-/
theorem thm_I_q76_a7 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.q76a7_unitaPerMediumAccidensInEsse ∧
    M.q76a7_dispositioPraeceditInGeneratione ∧
    ¬ M.q76a7_dispositioMediatInEsseSubst ∧
    M.qualificatioAnimae.secundumQuid .quoadPraeparationemMateriae M.corpusHumanum ∧
    ¬ M.qualificatioAnimae.secundumQuid .quoadEsseSubstantiale M.corpusHumanum ∧
    M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
    M.replyResolves .I_q76_a7 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, hQ76, _, _⟩ := hB
  obtain ⟨hNoAcc, hPraec, hNoMedSubst, hQPrep, hNotQSubst⟩ := hQ76.2.2.2.2.2.2.1
  have hR3 := (hDisp.2.1 .I_q76_a7 .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hNoAcc, hPraec, hNoMedSubst, hQPrep, hNotQSubst, hIP.2.1, hR3⟩

/--
@provenance st_id="I.q76.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Virtus", "Simpliciter", "SecundumQuid", "FormaSubstantialis"]
@english_summary "As an indivisible substantial form, the soul is whole in every part of the body secundum totalitatem essentiae et perfectionis, yet not whole in every part secundum totalitatem virtutis (operative power) or quantitatis (dimensive quantity) (IP-0753)."
-/
theorem thm_I_q76_a8 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q76a8_totaInQualibetParteEssentia ∧
    M.q76a8_totaInQualibetPartePerfectione ∧
    ¬ M.q76a8_totaInQualibetParteVirtute ∧
    ¬ M.q76a8_totaInQualibetParteQuantitate ∧
    M.qualificatioAnimae.secundumQuid .secundumEssentiam M.animaHumana ∧
    M.qualificatioAnimae.secundumQuid .secundumPerfectionem M.animaHumana ∧
    ¬ M.qualificatioAnimae.secundumQuid .secundumVirtutem M.animaHumana ∧
    ¬ M.qualificatioAnimae.secundumQuid .secundumQuantitatem M.animaHumana ∧
    M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    M.replyResolves .I_q76_a8 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ76, _, _⟩ := hB
  obtain ⟨hEss, hPerf, hNoVirt, hNoQuant, hQEss, hQPerf, hNoQVirt, hNoQQuant⟩ := hQ76.2.2.2.2.2.2.2
  have hR1 := (hDisp.2.1 .I_q76_a8 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hEss, hPerf, hNoVirt, hNoQuant, hQEss, hQPerf, hNoQVirt, hNoQQuant, hIP.2.2.1, hR1⟩

/-! ### Quaestio 77: De Potentiis Animae in Generali (`I.q77.a1` .. `I.q77.a8`) -/

/--
@provenance st_id="I.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "ActusPrimus", "Accidens", "PotentiaPassiva", "Substantia"]
@english_summary "Only in Actus Purus are essence, esse, and operative power identical; in every created soul (actus primus in potency to actus secundus), the soul's essence is not identical with its powers, which are proper accidents (IP-0753)."
-/
theorem thm_I_q77_a1 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.q77a1_essentiaEstPotentia ∧
    ¬ M.distinctioAnimae.idemRe M.animaHumana M.potentiaIntellectiva ∧
    M.q77a1_animaEstActusPrimus ∧
    M.q77a1_potentiaPropriumAccidens ∧
    (M.onto.esseIdemCumEssentia M.deus ∧ ¬ M.onto.habetPotentiamPass M.deus ∧ ¬ M.onto.materiaPrima M.deus) ∧
    ¬ M.onto.esseIdemCumEssentia M.animaHumana ∧
    M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    M.replyResolves .I_q77_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  obtain ⟨hNoId, hNoIdRe, hActPr, hPropAcc⟩ := hQ77.1
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  have hR2 := (hDisp.2.1 .I_q77_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hNoId, hNoIdRe, hActPr, hPropAcc, hDeus, hOnt.2.2.2.2.2.2.2.2.1, hIP.2.2.1, hR2⟩

/--
@provenance st_id="I.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Virtus", "Participatio", "Ratio"]
@english_summary "There are multiple distinct powers in the human soul, because man attains ultimate perfection (beatitudo) through many diverse operations rather than a single act (IP-0753)."
-/
theorem thm_I_q77_a2 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.q77a2_unaTantumPotentia ∧
    M.q77a2_adBeatitudinemPluresOperationes ∧
    M.q77a2_pluresPotentiaeDistinctae ∧
    M.potentiaIntellectiva ≠ M.potentiaSensitiva ∧
    M.potentiaSensitiva ≠ M.potentiaVegetativa ∧
    M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    M.replyResolves .I_q77_a2 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  obtain ⟨hNoUna, hBeat, hPlur⟩ := hQ77.2.1
  have hR1 := (hDisp.2.1 .I_q77_a2 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hNoUna, hBeat, hPlur, hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, hIP.2.2.1, hR1⟩

/--
@provenance st_id="I.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "Virtus", "PerSe", "PerAccidens"]
@english_summary "Powers of the soul are specified by their acts and the formal ratio of their proper objects (per se specification, distinct from per accidens material object differences) (IP-0754)."
-/
theorem thm_I_q77_a3 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q77a3_distinguiturPerActusEtObiectum ∧
    ¬ M.q77a3_distinguiturPerObiectumMateriale ∧
    M.qualificatioAnimae.secundumQuid .secundumObiectumFormale M.potentiaIntellectiva ∧
    ¬ M.qualificatioAnimae.secundumQuid .secundumObiectumMateriale M.potentiaIntellectiva ∧
    M.ratioIntellectus ≠ M.ratioSensus ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
    M.replyResolves .I_q77_a3 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  obtain ⟨hActOb, hNoMat, hQForm, hNoQMat⟩ := hQ77.2.2.1
  have hCaus := M.ip.bridge_ip_0754_causalitas_specificationis hIP.2.2.2.1
  have hR4 := (hDisp.2.1 .I_q77_a3 .res4 (.obj .obj4) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hActOb, hNoMat, hQForm, hNoQMat, hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2,
    hCaus, hIP.2.2.2.1, hR4⟩

/--
@provenance st_id="I.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Motus", "Ratio", "Virtus", "SecundumSe"]
@english_summary "Among the powers of the soul there is a dual order: in the ordo perfectionis naturae, intellect precedes sense precedes vegetative; in the ordo generationis temporis, the order is inverted (IP-0754)."
-/
theorem thm_I_q77_a4 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q77a4_priorInOrdine .ordoPerfectionisNaturae M.potentiaIntellectiva M.potentiaSensitiva ∧
    M.q77a4_priorInOrdine .ordoPerfectionisNaturae M.potentiaSensitiva M.potentiaVegetativa ∧
    M.q77a4_priorInOrdine .ordoGenerationisTemporis M.potentiaVegetativa M.potentiaSensitiva ∧
    M.q77a4_priorInOrdine .ordoGenerationisTemporis M.potentiaSensitiva M.potentiaIntellectiva ∧
    M.ip.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
    M.replyResolves .I_q77_a4 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hPIS, hPSV, hGVS, hGSI⟩ := hQ77.2.2.2.1
  have hR1 := (hDisp.2.1 .I_q77_a4 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hPIS, hPSV, hGVS, hGSI, hIP.2.2.2.1, hR1⟩

/--
@provenance st_id="I.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "PerSe", "Accidens", "SecundumQuid"]
@english_summary "All powers are rooted in the soul as principle, yet not all have the soul alone as subject: organless intellective powers reside in anima sola, whereas sensitive and vegetative powers reside in the soul-body composite (IP-0753)."
-/
theorem thm_I_q77_a5 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q77a5_radicataInAnima M.potentiaIntellectiva ∧
    M.q77a5_radicataInAnima M.potentiaSensitiva ∧
    M.q77a5_radicataInAnima M.potentiaVegetativa ∧
    M.q77a5_subiectumPotentiae M.potentiaIntellectiva = .animaSola ∧
    M.q77a5_subiectumPotentiae M.potentiaSensitiva = .compositumAnimaEtCorpus ∧
    M.q77a5_subiectumPotentiae M.potentiaVegetativa = .compositumAnimaEtCorpus ∧
    M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    M.replyResolves .I_q77_a5 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hRadI, hRadS, hRadV, hSubI, hSubS, hSubV⟩ := hQ77.2.2.2.2.1
  have hR3 := (hDisp.2.1 .I_q77_a5 .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hRadI, hRadS, hRadV, hSubI, hSubS, hSubV, hIP.2.2.1, hR3⟩

/--
@provenance st_id="I.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Accidens", "Natura", "PerSe", "Substantia"]
@english_summary "All powers of the soul flow from its essence by natural resultance as proper accidents, not by physical transmutation (IP-0753)."
-/
theorem thm_I_q77_a6 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q77a1_potentiaPropriumAccidens ∧
    M.q77a6_emanatPerResultantiamNaturalem ∧
    ¬ M.q77a6_emanatPerTransmutationem ∧
    M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    M.replyResolves .I_q77_a6 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hRes, hNoTrans⟩ := hQ77.2.2.2.2.2.1
  have hR1 := (hDisp.2.1 .I_q77_a6 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hQ77.1.2.2.2, hRes, hNoTrans, hIP.2.2.1, hR1⟩

/--
@provenance st_id="I.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "PerSe", "SecundumQuid", "Motus"]
@english_summary "One power arises from another according to the order of natural perfection (higher powers are principles for lower), whereas in the order of temporal generation the lower powers precede the higher secundum quid (IP-0754)."
-/
theorem thm_I_q77_a7 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q77a7_oriturSecundumNaturam M.potentiaSensitiva M.potentiaIntellectiva ∧
    M.q77a7_oriturSecundumNaturam M.potentiaVegetativa M.potentiaSensitiva ∧
    M.q77a7_priorInGeneratione M.potentiaVegetativa M.potentiaSensitiva ∧
    M.q77a7_priorInGeneratione M.potentiaSensitiva M.potentiaIntellectiva ∧
    M.ip.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
    M.replyResolves .I_q77_a7 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hOSI, hOVS, hGVS, hGSI⟩ := hQ77.2.2.2.2.2.2.1
  have hR2 := (hDisp.2.1 .I_q77_a7 .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hOSI, hOVS, hGVS, hGSI, hIP.2.2.2.1, hR2⟩

/--
@provenance st_id="I.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Virtus", "Essentia", "PerSe", "SecundumQuid"]
@english_summary "In the separated soul (anima separata), powers residing in anima sola (intellect) remain actualiter, while sensitive and vegetative powers belonging to the composite remain only virtualiter in radice (IP-0753)."
-/
theorem thm_I_q77_a8 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.q77a8_permanentiaIn .animaSeparata M.potentiaIntellectiva = .actualiter ∧
    M.q77a8_permanentiaIn .animaSeparata M.potentiaSensitiva = .virtualiterInRadice ∧
    M.q77a8_permanentiaIn .animaSeparata M.potentiaVegetativa = .virtualiterInRadice ∧
    M.q77a5_subiectumPotentiae M.potentiaIntellectiva = .animaSola ∧
    M.q77a5_subiectumPotentiae M.potentiaSensitiva = .compositumAnimaEtCorpus ∧
    M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    M.replyResolves .I_q77_a8 .res6 (.obj .obj6) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hPermI, hPermS, hPermV⟩ := hQ77.2.2.2.2.2.2.2
  have hR6 := (hDisp.2.1 .I_q77_a8 .res6 (.obj .obj6) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hPermI, hPermS, hPermV, hQ77.2.2.2.2.1.2.2.2.1, hQ77.2.2.2.2.1.2.2.2.2.1,
    hIP.2.2.1, hR6⟩

/-! ### Quaestio 78: De Potentiis Animae in Speciali (`I.q78.a1` .. `I.q78.a4`) -/

/--
@provenance st_id="I.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "Virtus", "Ratio", "Motus", "Intentio"]
@english_summary "There are five genera of powers in the soul (vegetative, sensitive, appetitive, locomotive, intellective), distinguished by universality of object and operation (IP-0754). Explicitly represents the non-bijective Disputatio (4 OBJ, 1 SC, 2 RES: res1->obj3, res2->obj4; obj1 and obj2 answered directly in respondeo)."
-/
theorem thm_I_q78_a1 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    (∀ g : GenusPotentiae, M.q78a1_habetGenusPotentiae g) ∧
    (disputatioOf .I_q78_a1).bijective = false ∧
    (disputatioOf .I_q78_a1).objectionCount = 4 ∧
    (disputatioOf .I_q78_a1).replyCount = 2 ∧
    (disputatioOf .I_q78_a1).directRespondeoTargets = [.obj1, .obj2] ∧
    M.directInRespondeo .I_q78_a1 .obj1 ∧
    M.directInRespondeo .I_q78_a1 .obj2 ∧
    ¬ M.hasReply .I_q78_a1 .res3 ∧
    M.replyResolves .I_q78_a1 .res1 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q78_a1 .res2 (.obj .obj4) .refutedPremise ∧
    M.ip.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ78⟩ := hB
  have hQ78Disp := hDisp.2.2.2.2.1
  have hD1 : M.directInRespondeo .I_q78_a1 .obj1 := hQ78Disp.2.2.2.2.2.2.2.1
  have hD2 : M.directInRespondeo .I_q78_a1 .obj2 := hQ78Disp.2.2.2.2.2.2.2.2.1
  have hNoR3 : ¬ M.hasReply .I_q78_a1 .res3 := hQ78Disp.2.2.2.2.2.2.1
  have hR1 := (hDisp.2.1 .I_q78_a1 .res1 (.obj .obj3) .refutedPremise).mpr (by simp [disputatioOf])
  have hR2 := (hDisp.2.1 .I_q78_a1 .res2 (.obj .obj4) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hQ78.1, rfl, rfl, rfl, rfl, hD1, hD2, hNoR3, hR1, hR2, hIP.2.2.2.1⟩

/--
@provenance st_id="I.q78.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Virtus", "Motus", "Ratio", "Conveniens"]
@english_summary "The vegetative soul is fittingly (conveniens, hence possibile) divided into three ordered powers: nutritive (preserving existence), augmentative (attaining due quantity), and generative (communicating species) (IP-0754)."
-/
theorem thm_I_q78_a2 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.modalis.conveniens (∀ v : ParsVegetativa, M.q78a2_habetPartemVegetativam v) ∧
    M.modalis.possibile (∀ v : ParsVegetativa, M.q78a2_habetPartemVegetativam v) ∧
    (∀ v : ParsVegetativa, M.q78a2_habetPartemVegetativam v) ∧
    M.q78a2_finisVegetativae .nutritiva = .conservatioEssendi ∧
    M.q78a2_finisVegetativae .augmentativa = .acquisitioQuantitatis ∧
    M.q78a2_finisVegetativae .generativa = .communicatioSpeciei ∧
    M.q78a2_superiorVegetativa .generativa .augmentativa ∧
    M.q78a2_superiorVegetativa .augmentativa .nutritiva ∧
    M.ip.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
    M.replyResolves .I_q78_a2 .res1 (.obj .obj1) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ78⟩ := hB
  obtain ⟨hConv, hAll, hFN, hFA, hFG, hSGA, hSAN⟩ := hQ78.2.1
  have hPoss := M.ip.bridge_ip_0755_convenientia_corporis_et_sensuum hIP.2.2.2.2 M.modalis _ hConv
  have hR1 := (hDisp.2.1 .I_q78_a2 .res1 (.obj .obj1) .refutedPremise).mpr (by simp [disputatioOf])
  exact ⟨hConv, hPoss, hAll, hFN, hFA, hFG, hSGA, hSAN, hIP.2.2.2.1, hR1⟩

/--
@provenance st_id="I.q78.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intentio", "Ratio", "Motus", "SecundumQuid", "Virtus"]
@english_summary "The five exterior senses (sight, hearing, smell, taste, touch) are properly distinguished by the graded hierarchy of spiritual versus natural organ/medium immutation and by distinct proper sensible objects (IP-0755)."
-/
theorem thm_I_q78_a3 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    (∀ s : SensusExterior, M.q78a3_habetSensumExteriorem s) ∧
    M.q78a3_immutatioOrgani .visus = .tantumSpiritualis ∧
    M.q78a3_immutatioOrgani .auditus = .spiritualisCumNaturaliMedii ∧
    M.q78a3_immutatioOrgani .olfactus = .spiritualisCumNaturaliMedii ∧
    M.q78a3_immutatioOrgani .gustus = .spiritualisCumNaturaliOrgani ∧
    M.q78a3_immutatioOrgani .tactus = .naturalisImmutatioDuplex ∧
    (∀ s1 s2 : SensusExterior, s1 ≠ s2 →
      M.q78a3_obiectumSensusDistinctum s1 ≠ M.q78a3_obiectumSensusDistinctum s2) ∧
    M.ip.ip_0755_immutatio_spiritualis_et_sensus_interiores ∧
    M.replyResolves .I_q78_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ78⟩ := hB
  obtain ⟨hAll, hVis, hAud, hOlf, hGus, hTac, hInj⟩ := hQ78.2.2.1
  have hR2 := (hDisp.2.1 .I_q78_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hAll, hVis, hAud, hOlf, hGus, hTac, hInj, hIP.2.2.2.2, hR2⟩

/--
@provenance st_id="I.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intentio", "Virtus", "Habitus", "Ratio", "SecundumQuid", "Conveniens"]
@english_summary "The four interior senses are suitably (conveniens, hence possibile) distinguished by the 2x2 matrix crossing forma sensata vs. intentio insensata with receptio vs. retentio: sensus communis, phantasia/imaginatio, aestimativa/cogitativa, and memorativa (IP-0755)."
-/
theorem thm_I_q78_a4 (M : I_Q75_Q78_DeHomineState) (hB : RespondeoBody M) :
    M.modalis.conveniens (∀ s : SensusInterior, M.q78a4_habetSensumInteriorem s) ∧
    M.modalis.possibile (∀ s : SensusInterior, M.q78a4_habetSensumInteriorem s) ∧
    (∀ s : SensusInterior, M.q78a4_habetSensumInteriorem s) ∧
    (M.q78a4_contentumSensibile .sensusCommunis = .formaSensata ∧
     M.q78a4_functioSensitiva .sensusCommunis = .receptio) ∧
    (M.q78a4_contentumSensibile .phantasiaImaginatio = .formaSensata ∧
     M.q78a4_functioSensitiva .phantasiaImaginatio = .retentio) ∧
    (M.q78a4_contentumSensibile .aestimativaCogitativa = .intentioInsensata ∧
     M.q78a4_functioSensitiva .aestimativaCogitativa = .receptio) ∧
    (M.q78a4_contentumSensibile .memorativa = .intentioInsensata ∧
     M.q78a4_functioSensitiva .memorativa = .retentio) ∧
    M.ip.ip_0755_immutatio_spiritualis_et_sensus_interiores ∧
    M.replyResolves .I_q78_a4 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ78⟩ := hB
  obtain ⟨hConv, hAll, hSCC, hSCF, hPhC, hPhF, hAeC, hAeF, hMeC, hMeF⟩ := hQ78.2.2.2
  have hPoss := M.ip.bridge_ip_0755_convenientia_corporis_et_sensuum hIP.2.2.2.2 M.modalis _ hConv
  have hR4 := (hDisp.2.1 .I_q78_a4 .res4 (.obj .obj4) .distinguishedSecundumQuid).mpr
    (by simp [disputatioOf])
  exact ⟨hConv, hPoss, hAll, ⟨hSCC, hSCF⟩, ⟨hPhC, hPhF⟩, ⟨hAeC, hAeF⟩, ⟨hMeC, hMeF⟩,
    hIP.2.2.2.2, hR4⟩

end FormalSumma.Adjudicated.I_Q75_Q78_DeHomine
