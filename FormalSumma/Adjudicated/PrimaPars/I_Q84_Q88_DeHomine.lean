import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q84_Q88_DeHomine

/-!
@provenance st_id="I.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Quidditas", "Natura", "Substantia", "Accidens", "Ratio", "Virtus", "Habitus", "Participatio", "Motus", "Possibile", "Contingens", "ActusPurus", "MateriaPrima", "Simpliciter", "SecundumQuid", "SecundumSe", "QuoadNos", "PerSe", "PerAccidens", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Adjudicated specification and proof module for Summa Theologiae Prima Pars, qq. 84-88 (I_Q84_Q88_DeHomine, 27 articles on human intellectual cognition): how the embodied intellectual soul knows corporeal things below it via sense, abstraction, and conversio ad phantasmata (q. 84), the mode and order of human understanding, quo vs. quod intelligitur, composition/division, and per se quidditative infallibility (q. 85), knowledge of material singulars, the infinite, contingents, and futures (q. 86), act-mediated knowledge of the soul itself, its habits, its act, and the act of the will (q. 87), and the limits of knowing immaterial substances and God quoad nos in this life (q. 88). Explicitly isolates IP-0841..IP-0845 and models all five non-bijective Disputatio articles (I.q84.a5, I.q85.a6, I.q85.a7, I.q86.a1, I.q86.a3)."
-/

namespace FormalSumma.Adjudicated.I_Q84_Q88_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q84_Q88_DeHomine

/-! ## Auxiliary Structural & Many-to-Many Disputatio Types -/

/-- Canonical identifiers for all 27 articles in cluster `I_Q84_Q88_DeHomine`. -/
inductive ArticulusCluster where
  | I_q84_a1 | I_q84_a2 | I_q84_a3 | I_q84_a4 | I_q84_a5 | I_q84_a6 | I_q84_a7 | I_q84_a8
  | I_q85_a1 | I_q85_a2 | I_q85_a3 | I_q85_a4 | I_q85_a5 | I_q85_a6 | I_q85_a7 | I_q85_a8
  | I_q86_a1 | I_q86_a2 | I_q86_a3 | I_q86_a4
  | I_q87_a1 | I_q87_a2 | I_q87_a3 | I_q87_a4
  | I_q88_a1 | I_q88_a2 | I_q88_a3
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q84_a1 => ⟨"I.q84.a1"⟩
  | .I_q84_a2 => ⟨"I.q84.a2"⟩
  | .I_q84_a3 => ⟨"I.q84.a3"⟩
  | .I_q84_a4 => ⟨"I.q84.a4"⟩
  | .I_q84_a5 => ⟨"I.q84.a5"⟩
  | .I_q84_a6 => ⟨"I.q84.a6"⟩
  | .I_q84_a7 => ⟨"I.q84.a7"⟩
  | .I_q84_a8 => ⟨"I.q84.a8"⟩
  | .I_q85_a1 => ⟨"I.q85.a1"⟩
  | .I_q85_a2 => ⟨"I.q85.a2"⟩
  | .I_q85_a3 => ⟨"I.q85.a3"⟩
  | .I_q85_a4 => ⟨"I.q85.a4"⟩
  | .I_q85_a5 => ⟨"I.q85.a5"⟩
  | .I_q85_a6 => ⟨"I.q85.a6"⟩
  | .I_q85_a7 => ⟨"I.q85.a7"⟩
  | .I_q85_a8 => ⟨"I.q85.a8"⟩
  | .I_q86_a1 => ⟨"I.q86.a1"⟩
  | .I_q86_a2 => ⟨"I.q86.a2"⟩
  | .I_q86_a3 => ⟨"I.q86.a3"⟩
  | .I_q86_a4 => ⟨"I.q86.a4"⟩
  | .I_q87_a1 => ⟨"I.q87.a1"⟩
  | .I_q87_a2 => ⟨"I.q87.a2"⟩
  | .I_q87_a3 => ⟨"I.q87.a3"⟩
  | .I_q87_a4 => ⟨"I.q87.a4"⟩
  | .I_q88_a1 => ⟨"I.q88.a1"⟩
  | .I_q88_a2 => ⟨"I.q88.a2"⟩
  | .I_q88_a3 => ⟨"I.q88.a3"⟩

/-- Objection tags up to the maximum count in this block (5 in `I.q85.a1` and `I.q88.a1`). -/
inductive ObjTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quintum`) up to the maximum count in this block. -/
inductive ResTag where
  | res1 | res2 | res3 | res4 | res5
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive StatusDialecticus where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Two respects of knowing in the eternal reasons (`ST I, q. 84, a. 5`). -/
inductive RespectusRationumAeternarum where
  | utInObiectoCognito
  | utInPrincipioCognitionisParticipato
  deriving DecidableEq, Repr

/-- Two respects in which an intelligible species relates to understanding (`ST I, q. 85, a. 2`). -/
inductive RespectusSpecieiIntelligibilis where
  | primarioUtQuod
  | secundarioPerReflexionem
  deriving DecidableEq, Repr

/-- Two modes of simultaneous intellection (`ST I, q. 85, a. 4`). -/
inductive ModusMultiplicitatis where
  | perModumUnius
  | perModumPluriumUtDiversa
  deriving DecidableEq, Repr

/-- Two respects of priority between divisible and indivisible (`ST I, q. 85, a. 8`). -/
inductive RespectusIndivisibilis where
  | quoadNosSecundumContinuiDivisionem
  | secundumIndivisibileSpecieiEtTotius
  deriving DecidableEq, Repr

/-- Two ways the human intellect relates to material singulars (`ST I, q. 86, a. 1`). -/
inductive ModusCognitionisSingularis where
  | directeEtPrimario
  | indirectePerReflexionemAdPhantasmata
  deriving DecidableEq, Repr

/-- Two senses of knowing the infinite (`ST I, q. 86, a. 2`). -/
inductive ModusInfiniti where
  | inActu
  | inPotentiaSuccessive
  deriving DecidableEq, Repr

/-- Two respects of knowing contingent things (`ST I, q. 86, a. 3`). -/
inductive RespectusContingentium where
  | secundumRationesUniversales
  | utSuntContingentiaInSeipsis
  deriving DecidableEq, Repr

/-- Two respects of knowing future things (`ST I, q. 86, a. 4`). -/
inductive RespectusFuturorum where
  | inSeipsisUtPraesentia
  | inSuisCausisDeterminatisVelUtInPluribus
  deriving DecidableEq, Repr

/-- Two ways the soul's intellect knows itself (`ST I, q. 87, a. 1`). -/
inductive ModusCognitionisSui where
  | perEssentiamSuamImmediatam
  | perActumSuumParticulariEtUniversali
  deriving DecidableEq, Repr

/-! ## Non-Bijective Disputatio Maps (`I.q84.a5`, `I.q85.a6`, `I.q85.a7`, `I.q86.a1`, `I.q86.a3`) -/

/-- Pure relational predicate characterizing a bijective response-to-objection mapping. -/
def estBijectiva {ResIdx ObjIdx : Type} (rel : ResIdx → ObjIdx → Prop) : Prop :=
  (∀ o : ObjIdx, ∃ r : ResIdx, rel r o ∧ ∀ r' : ResIdx, rel r' o → r' = r) ∧
  (∀ r : ResIdx, ∃ o : ObjIdx, rel r o ∧ ∀ o' : ObjIdx, rel r o' → o' = o)

/-- Objection indices for non-bijective article `I.q84.a5` (3 objections). -/
inductive Obj_I_q84_a5 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Empty response index type for `I.q84.a5` (`0 RES`: all 3 objections resolved in `Respondeo`). -/
inductive Res_I_q84_a5 where
  deriving DecidableEq, Repr

/-- Empty reply-to-objection relation for `I.q84.a5` (`DirectResp:OBJ_1,OBJ_2,OBJ_3`). -/
def edge_I_q84_a5 (_ : Res_I_q84_a5) (_ : Obj_I_q84_a5) : Prop := False

/-- Non-bijectivity of `I.q84.a5`: `obj1` has no dedicated `Ad primum` reply node (`0 RES`). -/
theorem nonBijectiva_I_q84_a5 : ¬ estBijectiva edge_I_q84_a5 := by
  intro hBij
  obtain ⟨r, hRel, _⟩ := hBij.1 .obj1
  exact hRel

/-- Objection indices for non-bijective article `I.q85.a6` (3 objections). -/
inductive Obj_I_q85_a6 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Singleton response index type for `I.q85.a6` (`1 RES`: only `RES_1 -> OBJ_1`). -/
inductive Res_I_q85_a6 where
  | res1
  deriving DecidableEq, Repr

/-- Reply-to-objection relation for `I.q85.a6` (`RES_1 -> OBJ_1`; `OBJ_2, OBJ_3` resolved in `Respondeo`). -/
def edge_I_q85_a6 (r : Res_I_q85_a6) (o : Obj_I_q85_a6) : Prop :=
  r = .res1 ∧ o = .obj1

/-- Non-bijectivity of `I.q85.a6`: `obj2` has no dedicated reply node (`DirectResp:OBJ_2,OBJ_3`). -/
theorem nonBijectiva_I_q85_a6 : ¬ estBijectiva edge_I_q85_a6 := by
  intro hBij
  obtain ⟨r, hRel, _⟩ := hBij.1 .obj2
  exact Obj_I_q85_a6.noConfusion hRel.2

/-- Objection indices for non-bijective article `I.q85.a7` (3 objections). -/
inductive Obj_I_q85_a7 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Singleton response index type for `I.q85.a7` (`1 RES`: only `RES_1 -> OBJ_3`). -/
inductive Res_I_q85_a7 where
  | res1
  deriving DecidableEq, Repr

/-- Reply-to-objection relation for `I.q85.a7` (`RES_1 -> OBJ_3`; `OBJ_1, OBJ_2` resolved in `Respondeo`). -/
def edge_I_q85_a7 (r : Res_I_q85_a7) (o : Obj_I_q85_a7) : Prop :=
  r = .res1 ∧ o = .obj3

/-- Non-bijectivity of `I.q85.a7`: `obj1` has no dedicated reply node (`DirectResp:OBJ_1,OBJ_2`). -/
theorem nonBijectiva_I_q85_a7 : ¬ estBijectiva edge_I_q85_a7 := by
  intro hBij
  obtain ⟨r, hRel, _⟩ := hBij.1 .obj1
  exact Obj_I_q85_a7.noConfusion hRel.2

/-- Objection indices for non-bijective article `I.q86.a1` (4 objections). -/
inductive Obj_I_q86_a1 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Response indices for non-bijective article `I.q86.a1` (3 responses: `RES_1->OBJ_2`, `RES_2->OBJ_3`, `RES_3->OBJ_4`). -/
inductive Res_I_q86_a1 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Reply-to-objection relation for `I.q86.a1` (`DirectResp:OBJ_1`). -/
def edge_I_q86_a1 (r : Res_I_q86_a1) (o : Obj_I_q86_a1) : Prop :=
  (r = .res1 ∧ o = .obj2) ∨ (r = .res2 ∧ o = .obj3) ∨ (r = .res3 ∧ o = .obj4)

/-- Non-bijectivity of `I.q86.a1`: `obj1` has no dedicated reply node (`DirectResp:OBJ_1`). -/
theorem nonBijectiva_I_q86_a1 : ¬ estBijectiva edge_I_q86_a1 := by
  intro hBij
  obtain ⟨r, hRel, _⟩ := hBij.1 .obj1
  rcases hRel with ⟨_, hEq⟩ | ⟨_, hEq⟩ | ⟨_, hEq⟩ <;> exact Obj_I_q86_a1.noConfusion hEq

/-- Objection indices for non-bijective article `I.q86.a3` (2 objections). -/
inductive Obj_I_q86_a3 where
  | obj1 | obj2
  deriving DecidableEq, Repr

/-- Empty response index type for `I.q86.a3` (`0 RES`: all 2 objections resolved in `Respondeo`). -/
inductive Res_I_q86_a3 where
  deriving DecidableEq, Repr

/-- Empty reply-to-objection relation for `I.q86.a3` (`DirectResp:OBJ_1,OBJ_2`). -/
def edge_I_q86_a3 (_ : Res_I_q86_a3) (_ : Obj_I_q86_a3) : Prop := False

/-- Non-bijectivity of `I.q86.a3`: `obj1` has no dedicated `Ad primum` reply node (`0 RES`). -/
theorem nonBijectiva_I_q86_a3 : ¬ estBijectiva edge_I_q86_a3 := by
  intro hBij
  obtain ⟨r, hRel, _⟩ := hBij.1 .obj1
  exact hRel

/-- Pure data record describing the many-to-many *Disputatio* structure of one article. -/
structure DisputatioMeta where
  articulus      : ArticulusCluster
  objCount       : Nat
  scCount        : Nat
  resCount       : Nat
  bijective      : Bool
  directRespObjs : List ObjTag
  replyMappings  : List (ResTag × ObjTag × StatusDialecticus)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* mapping table for all 27 articles of `I_Q84_Q88_DeHomine`. -/
def disputatioOf : ArticulusCluster → DisputatioMeta
  | .I_q84_a1 => ⟨.I_q84_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q84_a2 => ⟨.I_q84_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q84_a3 => ⟨.I_q84_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q84_a4 => ⟨.I_q84_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q84_a5 => ⟨.I_q84_a5, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q84_a6 => ⟨.I_q84_a6, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q84_a7 => ⟨.I_q84_a7, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q84_a8 => ⟨.I_q84_a8, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise)]⟩
  | .I_q85_a1 => ⟨.I_q85_a1, 5, 1, 5, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .refutedPremise)]⟩
  | .I_q85_a2 => ⟨.I_q85_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q85_a3 => ⟨.I_q85_a3, 4, 1, 4, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid),
       (.res4, .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q85_a4 => ⟨.I_q85_a4, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q85_a5 => ⟨.I_q85_a5, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q85_a6 => ⟨.I_q85_a6, 3, 1, 1, false, [.obj2, .obj3],
      [(.res1, .obj1, .refutedPremise)]⟩
  | .I_q85_a7 => ⟨.I_q85_a7, 3, 1, 1, false, [.obj1, .obj2],
      [(.res1, .obj3, .refutedPremise)]⟩
  | .I_q85_a8 => ⟨.I_q85_a8, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q86_a1 => ⟨.I_q86_a1, 4, 1, 3, false, [.obj1],
      [(.res1, .obj2, .refutedPremise),
       (.res2, .obj3, .refutedPremise),
       (.res3, .obj4, .refutedPremise)]⟩
  | .I_q86_a2 => ⟨.I_q86_a2, 4, 1, 4, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q86_a3 => ⟨.I_q86_a3, 2, 1, 0, false, [.obj1, .obj2], []⟩
  | .I_q86_a4 => ⟨.I_q86_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q87_a1 => ⟨.I_q87_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q87_a2 => ⟨.I_q87_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q87_a3 => ⟨.I_q87_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q87_a4 => ⟨.I_q87_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q88_a1 => ⟨.I_q88_a1, 5, 1, 5, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .refutedPremise)]⟩
  | .I_q88_a2 => ⟨.I_q88_a2, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q88_a3 => ⟨.I_q88_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩

/-! ## Open Canonical State Record (`I_Q84_Q88_DeHomineState`) -/

/--
@provenance st_id="I.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Quidditas", "Natura", "Substantia", "Ratio", "Habitus", "CognitioMedium", "GradusEntis", "ActusPurus"]
@english_summary "Open canonical state record for ST I, qq. 84-88 (27 articles). Substantive Thomistic theses are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual Prop fields to construct counterfeit-satisfiable mutants."
-/
structure I_Q84_Q88_DeHomineState where
  -- Explicit isolated bridge assumptions (IP-0841..IP-0845)
  ip                                             : ImplicitPremisesI_Q84_Q88_DeHomine
  -- Kernel backbones and representatives
  U                                              : Type
  Species                                        : Type
  onto                                           : OntologiaPrima U
  modalis                                        : OrdoModalis
  deus                                           : U
  angelus                                        : U
  homo                                           : U
  animaIntellectiva                              : U
  resMaterialis                                  : U
  singularisMaterialis                           : U
  speciesIntelligibilis                          : Species
  futurumContingens                              : Prop
  -- Concept-locked media and epistemic status
  cognitioMediumHomo                             : CognitioMedium U Species
  -- Many-to-many Disputatio interface
  hasObjection                                   : ArticulusCluster → ObjTag → Prop
  hasSedContra                                   : ArticulusCluster → Prop
  hasReply                                       : ArticulusCluster → ResTag → Prop
  replyResolvesObjection                         : ArticulusCluster → ResTag → ObjTag → StatusDialecticus → Prop
  directRespondeoResolves                        : ArticulusCluster → ObjTag → Prop
  -- Question 84: De cognitione corporalium (aa. 1-8)
  cognitumInCognoscentePerModumCognoscentis      : Prop
  cognoscitCorporaPerIntellectum                 : U → Prop
  cognoscitCorporaImmaterialiterEtUniversaliter  : U → Prop
  cognoscitOmniaPerEssentiamSuam                 : U → Prop
  cognoscitCorporaPerSpecies                     : U → Prop
  intellectusInPotentiaTamquamTabulaRasa         : U → Prop
  speciesNaturaliterInnatae                      : U → Prop
  speciesEffluuntAFormisSeparatis                : U → Prop
  unioAnimaeEtCorporisFrustra                    : Prop
  videtInRationibusAeternis                      : QualifiedPred U RespectusRationumAeternarum
  participatioLuminisIncreati                    : U → Prop
  acquiritCognitionemASensu                      : U → Prop
  sensibileSolaEtSufficiensCausa                 : Prop
  intellectusAgensAbstrahitAPhantasmate          : U → Prop
  intelligitActuSineConversioneAdPhantasmata     : U → Prop
  obiectumProportionatumQuidditasInMateria       : U → Prop
  iudiciumImpediturPerOrganaSensitiva            : U → Prop
  -- Question 85: De modo et ordine intelligendi (aa. 1-8)
  abstrahitSpeciesAPhantasmate                   : U → Prop
  abstrahereSineFalsitate                        : Prop
  speciesUtQuodIntelligiturQual                  : QualifiedPred U RespectusSpecieiIntelligibilis
  speciesEstMediumQuoIntelligitur                : Prop
  negareMediumQuoDestruitScientiam               : Prop
  intelligitPriusMagisUniversaleQuoadNos         : U → Prop
  cognitioConfusaPraeceditDistinctam             : Prop
  intelligitMultaSimul                           : ModusMultiplicitatis → U → Prop
  intelligitComponendoEtDividendo                : U → Prop
  intelligitTotamEssentiamStatimInPrima          : U → Prop
  falsitasPerSeCircaQuodQuidEst                  : U → Prop
  errorIntellectusModus                          : CausalitasModus
  errorPerAccidensInCompositione                 : Prop
  unusMeliusIntelligitQuamAlius                  : Prop
  meliorDispositioIntellectusEtSensuum           : Prop
  meliorComplexioCorporis                        : Prop
  prioritasIndivisibilisQual                     : QualifiedPred U RespectusIndivisibilis
  -- Question 86: De cognitione singularium, infiniti, contingentium, futurorum (aa. 1-4)
  cognoscitSingulariaMaterialia                  : ModusCognitionisSingularis → U → Prop
  materiaIndividualisPrincipiumSingularis        : Prop
  cognoscitInfinita                              : ModusInfiniti → U → Prop
  cognoscitContingentia                          : RespectusContingentium → U → Prop
  scientiaContingentiumSecundumUniversalia       : Prop
  cognoscitFutura                                : RespectusFuturorum → U → Prop
  certitudoInCausisNecessariis                   : Prop
  coniecturaInCausisUtInPluribus                 : Prop
  -- Question 87: De cognitione sui, habituum, actus, voluntatis (aa. 1-4)
  cognoscitSeipsum                               : ModusCognitionisSui → U → Prop
  cognoscibileInquantumEstInActu                 : Prop
  cognoscitHabitusPerEssentiamDirecte            : U → Prop
  cognoscitHabitusPerActus                       : U → Prop
  cognoscitPropriumActum                         : U → Prop
  actusCognoscendiSecundariumPostObiectum        : Prop
  cognoscitActumVoluntatis                       : U → Prop
  intellectusEtVoluntasSeInvicemIncludunt        : Prop
  -- Question 88: De cognitione immaterialium et Dei (aa. 1-3)
  intelligitImmaterialiaInSeipsisInVia           : U → Prop
  disproportioPhantasmatumAdImmaterialia         : Prop
  cognoscitImmaterialiaQuidditativeExMaterial    : U → Prop
  cognoscitAnEstImmaterialiumExMaterial          : U → Prop
  deusPrimumCognitumQuoadNos                     : Prop
  quidditasMaterialisPrimumCognitumQuoadNos      : Prop

/-! ## Restrictive Components of `RespondeoBody` -/

/-- All five explicit Scholastic bridge premises (`IP-0841`..`IP-0845`) are active. -/
def ImplicitPremisesActive (M : I_Q84_Q88_DeHomineState) : Prop :=
  M.ip.IP_0841_proportio_obiecti_et_potentia_intellectus ∧
  M.ip.IP_0842_participatio_luminis_et_abstractio_speciei ∧
  M.ip.IP_0843_ordo_cognitionis_et_infallibilitas_quidditatis ∧
  M.ip.IP_0844_reflexio_ad_singularia_contingentia_et_seipsum ∧
  M.ip.IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum

/-- Exact *Disputatio* soundness across all 27 articles, explicitly certifying all five
non-bijective articles (`I.q84.a5`, `I.q85.a6`, `I.q85.a7`, `I.q86.a1`, `I.q86.a3`). -/
def DisputatioWellFormed (M : I_Q84_Q88_DeHomineState) : Prop :=
  (∀ a r o s, M.replyResolvesObjection a r o s → (r, o, s) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a r o s, (r, o, s) ∈ (disputatioOf a).replyMappings → M.replyResolvesObjection a r o s) ∧
  (∀ a, M.hasSedContra a) ∧
  -- I.q84.a5 [NON-BIJ]: 3 OBJ, 1 SC, 0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3
  (M.hasObjection .I_q84_a5 .obj1 ∧ M.hasObjection .I_q84_a5 .obj2 ∧ M.hasObjection .I_q84_a5 .obj3 ∧
   (∀ r, ¬ M.hasReply .I_q84_a5 r) ∧
   M.directRespondeoResolves .I_q84_a5 .obj1 ∧
   M.directRespondeoResolves .I_q84_a5 .obj2 ∧
   M.directRespondeoResolves .I_q84_a5 .obj3) ∧
  -- I.q85.a6 [NON-BIJ]: 3 OBJ, 1 SC, 1 RES [RES_1->OBJ_1], DirectResp:OBJ_2,OBJ_3
  (M.hasObjection .I_q85_a6 .obj1 ∧ M.hasObjection .I_q85_a6 .obj2 ∧ M.hasObjection .I_q85_a6 .obj3 ∧
   M.hasReply .I_q85_a6 .res1 ∧ ¬ M.hasReply .I_q85_a6 .res2 ∧ ¬ M.hasReply .I_q85_a6 .res3 ∧
   M.directRespondeoResolves .I_q85_a6 .obj2 ∧ M.directRespondeoResolves .I_q85_a6 .obj3) ∧
  -- I.q85.a7 [NON-BIJ]: 3 OBJ, 1 SC, 1 RES [RES_1->OBJ_3], DirectResp:OBJ_1,OBJ_2
  (M.hasObjection .I_q85_a7 .obj1 ∧ M.hasObjection .I_q85_a7 .obj2 ∧ M.hasObjection .I_q85_a7 .obj3 ∧
   M.hasReply .I_q85_a7 .res1 ∧ ¬ M.hasReply .I_q85_a7 .res2 ∧ ¬ M.hasReply .I_q85_a7 .res3 ∧
   M.directRespondeoResolves .I_q85_a7 .obj1 ∧ M.directRespondeoResolves .I_q85_a7 .obj2) ∧
  -- I.q86.a1 [NON-BIJ]: 4 OBJ, 1 SC, 3 RES [RES_1->OBJ_2, RES_2->OBJ_3, RES_3->OBJ_4], DirectResp:OBJ_1
  (M.hasObjection .I_q86_a1 .obj1 ∧ M.hasObjection .I_q86_a1 .obj2 ∧
   M.hasObjection .I_q86_a1 .obj3 ∧ M.hasObjection .I_q86_a1 .obj4 ∧
   M.hasReply .I_q86_a1 .res1 ∧ M.hasReply .I_q86_a1 .res2 ∧ M.hasReply .I_q86_a1 .res3 ∧
   ¬ M.hasReply .I_q86_a1 .res4 ∧ ¬ M.hasReply .I_q86_a1 .res5 ∧
   M.directRespondeoResolves .I_q86_a1 .obj1) ∧
  -- I.q86.a3 [NON-BIJ]: 2 OBJ, 1 SC, 0 RES, DirectResp:OBJ_1,OBJ_2
  (M.hasObjection .I_q86_a3 .obj1 ∧ M.hasObjection .I_q86_a3 .obj2 ∧
   (∀ r, ¬ M.hasReply .I_q86_a3 r) ∧
   M.directRespondeoResolves .I_q86_a3 .obj1 ∧ M.directRespondeoResolves .I_q86_a3 .obj2)

/-- Core Thomistic doctrine for Question 84 (`I.q84.a1`–`I.q84.a8`). -/
def CoreQ84_CognitioCorporalium (M : I_Q84_Q88_DeHomineState) : Prop :=
  -- a.1
  (M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
   M.onto.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
   M.onto.gradus M.homo = GradusEntis.substantiaCompositaRationalis ∧
   M.cognitumInCognoscentePerModumCognoscentis ∧
   M.cognoscitCorporaPerIntellectum M.animaIntellectiva ∧
   M.cognoscitCorporaImmaterialiterEtUniversaliter M.animaIntellectiva) ∧
  -- a.2
  (¬ M.onto.esseIdemCumEssentia M.homo ∧
   M.cognoscitOmniaPerEssentiamSuam M.deus ∧
   ¬ M.cognoscitOmniaPerEssentiamSuam M.animaIntellectiva ∧
   M.cognoscitCorporaPerSpecies M.animaIntellectiva) ∧
  -- a.3
  (M.intellectusInPotentiaTamquamTabulaRasa M.animaIntellectiva ∧
   ¬ M.speciesNaturaliterInnatae M.animaIntellectiva ∧
   M.speciesNaturaliterInnatae M.angelus) ∧
  -- a.4
  (¬ M.speciesEffluuntAFormisSeparatis M.animaIntellectiva ∧
   ¬ M.unioAnimaeEtCorporisFrustra) ∧
  -- a.5 [NON-BIJ]
  (M.cognitioMediumHomo.quodIntelligitur = M.resMaterialis ∧
   M.cognitioMediumHomo.quoIntelligitur = M.speciesIntelligibilis ∧
   ¬ M.videtInRationibusAeternis.simpliciter M.resMaterialis ∧
   ¬ M.videtInRationibusAeternis.secundumQuid .utInObiectoCognito M.resMaterialis ∧
   M.videtInRationibusAeternis.secundumQuid .utInPrincipioCognitionisParticipato M.resMaterialis ∧
   M.participatioLuminisIncreati M.animaIntellectiva) ∧
  -- a.6
  (M.acquiritCognitionemASensu M.animaIntellectiva ∧
   ¬ M.sensibileSolaEtSufficiensCausa ∧
   M.intellectusAgensAbstrahitAPhantasmate M.animaIntellectiva) ∧
  -- a.7
  (¬ M.intelligitActuSineConversioneAdPhantasmata M.animaIntellectiva ∧
   M.obiectumProportionatumQuidditasInMateria M.animaIntellectiva) ∧
  -- a.8
  (M.iudiciumImpediturPerOrganaSensitiva M.animaIntellectiva)

/-- Core Thomistic doctrine for Question 85 (`I.q85.a1`–`I.q85.a8`). -/
def CoreQ85_ModusIntelligendi (M : I_Q84_Q88_DeHomineState) : Prop :=
  -- a.1
  (M.abstrahitSpeciesAPhantasmate M.animaIntellectiva ∧
   M.abstrahereSineFalsitate) ∧
  -- a.2
  (¬ M.speciesUtQuodIntelligiturQual.simpliciter M.resMaterialis ∧
   ¬ M.speciesUtQuodIntelligiturQual.secundumQuid .primarioUtQuod M.resMaterialis ∧
   M.speciesUtQuodIntelligiturQual.secundumQuid .secundarioPerReflexionem M.resMaterialis ∧
   M.speciesEstMediumQuoIntelligitur ∧
   M.negareMediumQuoDestruitScientiam) ∧
  -- a.3
  (M.intelligitPriusMagisUniversaleQuoadNos M.animaIntellectiva ∧
   M.cognitioConfusaPraeceditDistinctam) ∧
  -- a.4
  (M.intelligitMultaSimul .perModumUnius M.animaIntellectiva ∧
   ¬ M.intelligitMultaSimul .perModumPluriumUtDiversa M.animaIntellectiva) ∧
  -- a.5
  (M.intelligitComponendoEtDividendo M.animaIntellectiva ∧
   ¬ M.intelligitTotamEssentiamStatimInPrima M.animaIntellectiva ∧
   M.intelligitTotamEssentiamStatimInPrima M.angelus) ∧
  -- a.6 [NON-BIJ]
  (¬ M.falsitasPerSeCircaQuodQuidEst M.animaIntellectiva ∧
   M.errorIntellectusModus = CausalitasModus.perAccidens ∧
   M.errorPerAccidensInCompositione) ∧
  -- a.7 [NON-BIJ]
  (M.unusMeliusIntelligitQuamAlius ∧
   M.meliorDispositioIntellectusEtSensuum ∧
   M.meliorComplexioCorporis) ∧
  -- a.8
  (¬ M.prioritasIndivisibilisQual.simpliciter M.animaIntellectiva ∧
   ¬ M.prioritasIndivisibilisQual.secundumQuid .quoadNosSecundumContinuiDivisionem M.animaIntellectiva ∧
   M.prioritasIndivisibilisQual.secundumQuid .secundumIndivisibileSpecieiEtTotius M.animaIntellectiva)

/-- Core Thomistic doctrine for Question 86 (`I.q86.a1`–`I.q86.a4`). -/
def CoreQ86_QuaeInMaterialibusCognoscit (M : I_Q84_Q88_DeHomineState) : Prop :=
  -- a.1 [NON-BIJ]
  (¬ M.cognoscitSingulariaMaterialia .directeEtPrimario M.animaIntellectiva ∧
   M.cognoscitSingulariaMaterialia .indirectePerReflexionemAdPhantasmata M.animaIntellectiva ∧
   M.materiaIndividualisPrincipiumSingularis) ∧
  -- a.2
  (¬ M.cognoscitInfinita .inActu M.animaIntellectiva ∧
   M.cognoscitInfinita .inPotentiaSuccessive M.animaIntellectiva) ∧
  -- a.3 [NON-BIJ]
  (M.cognoscitContingentia .secundumRationesUniversales M.animaIntellectiva ∧
   ¬ M.cognoscitContingentia .utSuntContingentiaInSeipsis M.animaIntellectiva ∧
   M.scientiaContingentiumSecundumUniversalia) ∧
  -- a.4
  (M.cognoscitFutura .inSeipsisUtPraesentia M.deus ∧
   ¬ M.cognoscitFutura .inSeipsisUtPraesentia M.animaIntellectiva ∧
   M.cognoscitFutura .inSuisCausisDeterminatisVelUtInPluribus M.animaIntellectiva ∧
   M.certitudoInCausisNecessariis ∧
   M.coniecturaInCausisUtInPluribus ∧
   M.modalis.necessariumExSuppositione M.futurumContingens ∧
   ¬ M.modalis.necessariumAbsolute M.futurumContingens)

/-- Core Thomistic doctrine for Question 87 (`I.q87.a1`–`I.q87.a4`). -/
def CoreQ87_CognitioSui (M : I_Q84_Q88_DeHomineState) : Prop :=
  -- a.1
  (¬ M.cognoscitSeipsum .perEssentiamSuamImmediatam M.animaIntellectiva ∧
   M.cognoscitSeipsum .perActumSuumParticulariEtUniversali M.animaIntellectiva ∧
   M.cognoscibileInquantumEstInActu) ∧
  -- a.2
  (¬ M.cognoscitHabitusPerEssentiamDirecte M.animaIntellectiva ∧
   M.cognoscitHabitusPerActus M.animaIntellectiva) ∧
  -- a.3
  (M.cognoscitPropriumActum M.animaIntellectiva ∧
   M.actusCognoscendiSecundariumPostObiectum) ∧
  -- a.4
  (M.cognoscitActumVoluntatis M.animaIntellectiva ∧
   M.intellectusEtVoluntasSeInvicemIncludunt)

/-- Core Thomistic doctrine for Question 88 (`I.q88.a1`–`I.q88.a3`). -/
def CoreQ88_CognitioImmaterialium (M : I_Q84_Q88_DeHomineState) : Prop :=
  -- a.1
  (¬ M.intelligitImmaterialiaInSeipsisInVia M.animaIntellectiva ∧
   M.disproportioPhantasmatumAdImmaterialia) ∧
  -- a.2
  (¬ M.cognoscitImmaterialiaQuidditativeExMaterial M.animaIntellectiva ∧
   M.cognoscitAnEstImmaterialiumExMaterial M.animaIntellectiva) ∧
  -- a.3
  (¬ M.deusPrimumCognitumQuoadNos ∧
   M.quidditasMaterialisPrimumCognitumQuoadNos)

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0841`..`IP-0845`,
non-bijective *Disputatio* soundness (`I.q84.a5`, `I.q85.a6`, `I.q85.a7`, `I.q86.a1`, `I.q86.a3`),
and all core doctrinal theses of `ST I, qq. 84-88`. -/
def RespondeoBody (M : I_Q84_Q88_DeHomineState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ84_CognitioCorporalium M ∧
  CoreQ85_ModusIntelligendi M ∧
  CoreQ86_QuaeInMaterialibusCognoscit M ∧
  CoreQ87_CognitioSui M ∧
  CoreQ88_CognitioImmaterialium M

/-! ## Adjudicated Article Theorems (`I.q84.a1` .. `I.q88.a3`, 27 Articles) -/

/--
@provenance st_id="I.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "GradusEntis", "ActusPurus", "Quidditas"]
@english_summary "The human soul knows corporeal things through the intellect, because what is known is in the knower according to the mode of the knower; thus the composite rational intellect knows material bodies immaterially, universally, and necessarily without sharing the bodily mode of the things known (IP-0841)."
-/
theorem thm_I_q84_a1 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.onto.gradus M.homo ≠ GradusEntis.actusPurusDeus ∧
    M.onto.gradus M.homo ≠ GradusEntis.substantiaSeparataAngelus ∧
    M.cognitumInCognoscentePerModumCognoscentis ∧
    M.cognoscitCorporaPerIntellectum M.animaIntellectiva ∧
    M.cognoscitCorporaImmaterialiterEtUniversaliter M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q84_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a1 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨⟨_, _, hHomo, hMod, hCorp, hImm⟩, _⟩ := hQ84
  have hSep := M.ip.bridge_IP_0841_gradus_intellectus hIP.1 M.onto M.homo hHomo
  have hr1 := hDisp.2.1 .I_q84_a1 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q84_a1 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q84_a1 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hSep.1, hSep.2, hMod, hCorp, hImm, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q84.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "ActusPurus", "Substantia"]
@english_summary "The human soul does not understand corporeal things through its own essence, but through intelligible species; only God (ActusPurus, whose essence is His esse) comprehends all things by His own infinite essence (IP-0841)."
-/
theorem thm_I_q84_a2 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.onto.esseIdemCumEssentia M.deus ∧
    ¬ M.onto.habetPotentiamPass M.deus ∧
    ¬ M.onto.esseIdemCumEssentia M.homo ∧
    M.cognoscitOmniaPerEssentiamSuam M.deus ∧
    ¬ M.cognoscitOmniaPerEssentiamSuam M.animaIntellectiva ∧
    M.cognoscitCorporaPerSpecies M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q84_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a2 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q84_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨⟨hDeus, _, _⟩, ⟨hHomoNonEsse, hGodOmn, hAnimaNonOmn, hSpec⟩, _⟩ := hQ84
  have hActus := actusPurus_excludit_compositionem M.onto M.deus hDeus
  have hr1 := hDisp.2.1 .I_q84_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q84_a2 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q84_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hActus.1, hActus.2.1, hHomoNonEsse, hGodOmn, hAnimaNonOmn, hSpec, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q84.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "MateriaPrima", "Possibile", "SecundumQuid"]
@english_summary "The human intellect does not possess innate intelligible species of all things, because unlike angels it stands in pure passive potency in the genus of intelligibles—like a blank tablet (tabula rasa) on which nothing is yet written (IP-0841)."
-/
theorem thm_I_q84_a3 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.intellectusInPotentiaTamquamTabulaRasa M.animaIntellectiva ∧
    ¬ M.speciesNaturaliterInnatae M.animaIntellectiva ∧
    M.speciesNaturaliterInnatae M.angelus ∧
    M.replyResolvesObjection .I_q84_a3 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q84_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q84_a3 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ84
  have hr1 := hDisp.2.1 .I_q84_a3 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q84_a3 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q84_a3 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA3.1, hA3.2.1, hA3.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q84.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Natura", "Substantia"]
@english_summary "Intelligible species do not flow into the human soul from separate immaterial forms (contra Plato and Avicenna), because if they did, the soul would not need bodily senses to understand and its natural union with the body would be in vain (IP-0841)."
-/
theorem thm_I_q84_a4 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.speciesEffluuntAFormisSeparatis M.animaIntellectiva ∧
    ¬ M.unioAnimaeEtCorporisFrustra ∧
    M.replyResolvesObjection .I_q84_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, hA4, _⟩ := hQ84
  have hr1 := hDisp.2.1 .I_q84_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q84_a4 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q84_a4 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA4.1, hA4.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q84.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Participatio", "Ratio", "Simpliciter", "SecundumQuid", "CognitioMedium"]
@english_summary "In this life the intellectual soul does not know material things in the eternal rationes as direct objects beheld simpliciter, but secundum quid as in the principle of knowledge by participation in the uncreated light impressed upon the active intellect (IP-0842). Explicitly certifies the non-bijective Disputatio (3 OBJ, 1 SC, 0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3)."
-/
theorem thm_I_q84_a5 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.videtInRationibusAeternis.simpliciter M.cognitioMediumHomo.quodIntelligitur ∧
    ¬ M.videtInRationibusAeternis.secundumQuid .utInObiectoCognito M.resMaterialis ∧
    M.videtInRationibusAeternis.secundumQuid .utInPrincipioCognitionisParticipato M.cognitioMediumHomo.quodIntelligitur ∧
    M.participatioLuminisIncreati M.animaIntellectiva ∧
    ¬ estBijectiva edge_I_q84_a5 ∧
    (∀ r, ¬ M.hasReply .I_q84_a5 r) ∧
    M.directRespondeoResolves .I_q84_a5 .obj1 ∧
    M.directRespondeoResolves .I_q84_a5 .obj2 ∧
    M.directRespondeoResolves .I_q84_a5 .obj3 := by
  obtain ⟨hIP, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, ⟨hEqQuod, _, hNonSimp, hNonObj, hSecPrinc, hPart⟩, _⟩ := hQ84
  have hNonSimp' : ¬ M.videtInRationibusAeternis.simpliciter M.cognitioMediumHomo.quodIntelligitur := by
    rw [hEqQuod]; exact hNonSimp
  have hSecPrinc' : M.videtInRationibusAeternis.secundumQuid .utInPrincipioCognitionisParticipato M.cognitioMediumHomo.quodIntelligitur := by
    rw [hEqQuod]; exact hSecPrinc
  have hBridge := M.ip.bridge_IP_0842_medium_et_distinguo hIP.2.1
    M.cognitioMediumHomo M.videtInRationibusAeternis .utInPrincipioCognitionisParticipato hNonSimp' hSecPrinc'
  obtain ⟨_, _, _, h84a5, _⟩ := hDisp
  exact ⟨hBridge.1, hNonObj, hBridge.2, hPart, nonBijectiva_I_q84_a5,
    h84a5.2.2.2.1, h84a5.2.2.2.2.1, h84a5.2.2.2.2.2.1, h84a5.2.2.2.2.2.2⟩

/--
@provenance st_id="I.q84.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "SecundumQuid"]
@english_summary "Intellectual knowledge is derived from sensible things not as its total and sufficient cause, but materially through phantasms upon which the active intellect acts by abstraction to produce actual intelligibility (IP-0841)."
-/
theorem thm_I_q84_a6 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.acquiritCognitionemASensu M.animaIntellectiva ∧
    ¬ M.sensibileSolaEtSufficiensCausa ∧
    M.intellectusAgensAbstrahitAPhantasmate M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q84_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a6 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q84_a6 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, hA6, _⟩ := hQ84
  have hr1 := hDisp.2.1 .I_q84_a6 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q84_a6 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q84_a6 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA6.1, hA6.2.1, hA6.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q84.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Quidditas", "Natura", "Virtus", "SecundumQuid"]
@english_summary "In the present state of union with the body, the intellect cannot actually understand even through habitual intelligible species without turning to phantasms (conversio ad phantasmata), because its proportionate object is the quiddity existing in corporeal matter (IP-0841)."
-/
theorem thm_I_q84_a7 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.intelligitActuSineConversioneAdPhantasmata M.animaIntellectiva ∧
    M.obiectumProportionatumQuidditasInMateria M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q84_a7 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q84_a7 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a7 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, hA7, _⟩ := hQ84
  have hr1 := hDisp.2.1 .I_q84_a7 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q84_a7 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q84_a7 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA7.1, hA7.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q84.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Natura", "Quidditas"]
@english_summary "The judgment of the intellect is hindered by suspension or injury of the sensitive powers, because in this life the intellect requires unimpeded phantasms both to acquire and to exercise actual cognition (IP-0841)."
-/
theorem thm_I_q84_a8 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.iudiciumImpediturPerOrganaSensitiva M.animaIntellectiva ∧
    ¬ M.intelligitActuSineConversioneAdPhantasmata M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q84_a8 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q84_a8 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, hQ84, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, hA7, hA8⟩ := hQ84
  have hr1 := hDisp.2.1 .I_q84_a8 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q84_a8 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA8, hA7.1, hr1, hr2⟩

/--
@provenance st_id="I.q85.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Quidditas", "Natura", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Our intellect understands corporeal things by abstracting intelligible species from phantasms—considering the specific nature apart from individual matter without falsehood, since abstraction by simple consideration does not assert separate existence (IP-0842)."
-/
theorem thm_I_q85_a1 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.abstrahitSpeciesAPhantasmate M.animaIntellectiva ∧
    M.abstrahereSineFalsitate ∧
    M.replyResolvesObjection .I_q85_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a1 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q85_a1 .res4 .obj4 .refutedPremise ∧
    M.replyResolvesObjection .I_q85_a1 .res5 .obj5 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ85, _, _, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ85
  have hr1 := hDisp.2.1 .I_q85_a1 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q85_a1 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q85_a1 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q85_a1 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  have hr5 := hDisp.2.1 .I_q85_a1 .res5 .obj5 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA1.1, hA1.2, hr1, hr2, hr3, hr4, hr5⟩

/--
@provenance st_id="I.q85.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuodIntelligitur", "QuoIntelligitur", "CognitioMedium", "Simpliciter", "SecundumQuid"]
@english_summary "The intelligible species abstracted from phantasms is related to our intellect primarily as the formal medium by which it understands (quo intelligitur), not as that which is understood (quod intelligitur), except secondarily by reflection; otherwise science would concern impressions rather than reality (IP-0842)."
-/
theorem thm_I_q85_a2 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.speciesUtQuodIntelligiturQual.simpliciter M.cognitioMediumHomo.quodIntelligitur ∧
    ¬ M.speciesUtQuodIntelligiturQual.secundumQuid .primarioUtQuod M.resMaterialis ∧
    M.speciesUtQuodIntelligiturQual.secundumQuid .secundarioPerReflexionem M.cognitioMediumHomo.quodIntelligitur ∧
    M.speciesEstMediumQuoIntelligitur ∧
    M.negareMediumQuoDestruitScientiam ∧
    M.replyResolvesObjection .I_q85_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a2 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ84, hQ85, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, ⟨hEqQuod, _⟩, _⟩ := hQ84
  obtain ⟨_, ⟨hNonSimp, hNonPrim, hSecRefl, hQuo, hReal⟩, _⟩ := hQ85
  have hNonSimp' : ¬ M.speciesUtQuodIntelligiturQual.simpliciter M.cognitioMediumHomo.quodIntelligitur := by
    rw [hEqQuod]; exact hNonSimp
  have hSecRefl' : M.speciesUtQuodIntelligiturQual.secundumQuid .secundarioPerReflexionem M.cognitioMediumHomo.quodIntelligitur := by
    rw [hEqQuod]; exact hSecRefl
  have hBridge := M.ip.bridge_IP_0842_medium_et_distinguo hIP.2.1
    M.cognitioMediumHomo M.speciesUtQuodIntelligiturQual .secundarioPerReflexionem hNonSimp' hSecRefl'
  have hr1 := hDisp.2.1 .I_q85_a2 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q85_a2 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q85_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hBridge.1, hNonPrim, hBridge.2, hQuo, hReal, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q85.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuoadNos", "Motus", "Possibile", "SecundumQuid"]
@english_summary "The more universal is naturally first in our intellectual cognition (quoad nos), because our intellect proceeds from potency to act, so confused and indistinct apprehension precedes distinct specific knowledge (IP-0843)."
-/
theorem thm_I_q85_a3 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.intelligitPriusMagisUniversaleQuoadNos M.animaIntellectiva ∧
    M.cognitioConfusaPraeceditDistinctam ∧
    M.replyResolvesObjection .I_q85_a3 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a3 .res3 .obj3 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a3 .res4 .obj4 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, hQ85, _, _, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ85
  have hr1 := hDisp.2.1 .I_q85_a3 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q85_a3 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q85_a3 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q85_a3 .res4 .obj4 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA3.1, hA3.2, hr1, hr2, hr3, hr4⟩

/--
@provenance st_id="I.q85.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Our intellect can understand many things simultaneously per modum unius insofar as they are united under one intelligible species or relation, but not per modum plurium as diverse under distinct species at the same instant (IP-0843)."
-/
theorem thm_I_q85_a4 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.intelligitMultaSimul .perModumUnius M.animaIntellectiva ∧
    ¬ M.intelligitMultaSimul .perModumPluriumUtDiversa M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q85_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q85_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q85_a4 .res3 .obj3 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a4 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ85, _, _, _⟩ := hB
  obtain ⟨_, _, _, hA4, _⟩ := hQ85
  have hr1 := hDisp.2.1 .I_q85_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q85_a4 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q85_a4 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q85_a4 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA4.1, hA4.2, hr1, hr2, hr3, hr4⟩

/--
@provenance st_id="I.q85.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Quidditas", "Motus", "SecundumQuid"]
@english_summary "Moving from potency to act, the human intellect does not immediately intuit all properties in the first apprehension of an essence (as angels do), but understands by composing and dividing concepts (IP-0843)."
-/
theorem thm_I_q85_a5 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.intelligitComponendoEtDividendo M.animaIntellectiva ∧
    ¬ M.intelligitTotamEssentiamStatimInPrima M.animaIntellectiva ∧
    M.intelligitTotamEssentiamStatimInPrima M.angelus ∧
    M.replyResolvesObjection .I_q85_a5 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q85_a5 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q85_a5 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, hQ85, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, hA5, _⟩ := hQ85
  have hr1 := hDisp.2.1 .I_q85_a5 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q85_a5 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q85_a5 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA5.1, hA5.2.1, hA5.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q85.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Quidditas", "PerSe", "PerAccidens", "Accidens"]
@english_summary "Regarding its proper object (the quiddity or quod quid est), the human intellect is infallible per se; falsity enters only per accidens in judgmental composition, division, or definition (IP-0843). Explicitly certifies the non-bijective Disputatio (3 OBJ, 1 SC, 1 RES [RES_1->OBJ_1], DirectResp:OBJ_2,OBJ_3)."
-/
theorem thm_I_q85_a6 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.falsitasPerSeCircaQuodQuidEst M.animaIntellectiva ∧
    M.errorIntellectusModus ≠ CausalitasModus.perSe ∧
    M.errorPerAccidensInCompositione ∧
    ¬ estBijectiva edge_I_q85_a6 ∧
    M.replyResolvesObjection .I_q85_a6 .res1 .obj1 .refutedPremise ∧
    M.directRespondeoResolves .I_q85_a6 .obj2 ∧
    M.directRespondeoResolves .I_q85_a6 .obj3 := by
  obtain ⟨hIP, hDisp, _, hQ85, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, ⟨hNoPerSe, hMod, hErrComp⟩, _⟩ := hQ85
  have hBridge := M.ip.bridge_IP_0843_infallibilitas_perSe hIP.2.2.1
    M.errorIntellectusModus M.errorPerAccidensInCompositione hMod hErrComp
  have hr1 := hDisp.2.1 .I_q85_a6 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  obtain ⟨_, _, _, _, h85a6, _⟩ := hDisp
  exact ⟨hNoPerSe, hBridge.1, hBridge.2, nonBijectiva_I_q85_a6, hr1,
    h85a6.2.2.2.2.2.2.1, h85a6.2.2.2.2.2.2.2⟩

/--
@provenance st_id="I.q85.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Quidditas"]
@english_summary "One person can understand the same thing better than another, not because of diversity in the object itself, but through greater perspicacity of the intellect and better-disposed interior sensitive powers grounded in a finer bodily complexion (IP-0843). Explicitly certifies the non-bijective Disputatio (3 OBJ, 1 SC, 1 RES [RES_1->OBJ_3], DirectResp:OBJ_1,OBJ_2)."
-/
theorem thm_I_q85_a7 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.unusMeliusIntelligitQuamAlius ∧
    M.meliorDispositioIntellectusEtSensuum ∧
    M.meliorComplexioCorporis ∧
    ¬ estBijectiva edge_I_q85_a7 ∧
    M.replyResolvesObjection .I_q85_a7 .res1 .obj3 .refutedPremise ∧
    M.directRespondeoResolves .I_q85_a7 .obj1 ∧
    M.directRespondeoResolves .I_q85_a7 .obj2 := by
  obtain ⟨_, hDisp, _, hQ85, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, hA7, _⟩ := hQ85
  have hr1 := hDisp.2.1 .I_q85_a7 .res1 .obj3 .refutedPremise (by simp [disputatioOf])
  obtain ⟨_, _, _, _, _, h85a7, _⟩ := hDisp
  exact ⟨hA7.1, hA7.2.1, hA7.2.2, nonBijectiva_I_q85_a7, hr1,
    h85a7.2.2.2.2.2.2.1, h85a7.2.2.2.2.2.2.2⟩

/--
@provenance st_id="I.q85.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuoadNos", "SecundumSe", "Simpliciter", "SecundumQuid"]
@english_summary "Because our intellect begins from sensible continua, the quantitatively divisible is known prior quoad nos to the point (which is a privation of division), whereas the indivisible in species and whole essence precedes parts in its own order (IP-0843)."
-/
theorem thm_I_q85_a8 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.prioritasIndivisibilisQual.simpliciter M.animaIntellectiva ∧
    ¬ M.prioritasIndivisibilisQual.secundumQuid .quoadNosSecundumContinuiDivisionem M.animaIntellectiva ∧
    M.prioritasIndivisibilisQual.secundumQuid .secundumIndivisibileSpecieiEtTotius M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q85_a8 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q85_a8 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q85_a8 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ85, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, hA8⟩ := hQ85
  have hDist := distinguo_simpliciter_secundumQuid M.prioritasIndivisibilisQual M.animaIntellectiva
    .secundumIndivisibileSpecieiEtTotius hA8.1 hA8.2.2
  have hr1 := hDisp.2.1 .I_q85_a8 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q85_a8 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q85_a8 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hDist.1, hA8.2.1, hDist.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q86.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaPrima", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Our intellect cannot know material singulars directly and primarily (since abstraction strips individuating matter), yet knows them indirectly per quandam reflexionem by turning back to the phantasms (IP-0844). Explicitly certifies the non-bijective Disputatio (4 OBJ, 1 SC, 3 RES [RES_1->OBJ_2, RES_2->OBJ_3, RES_3->OBJ_4], DirectResp:OBJ_1)."
-/
theorem thm_I_q86_a1 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.cognoscitSingulariaMaterialia .directeEtPrimario M.animaIntellectiva ∧
    M.cognoscitSingulariaMaterialia .indirectePerReflexionemAdPhantasmata M.animaIntellectiva ∧
    M.materiaIndividualisPrincipiumSingularis ∧
    ¬ estBijectiva edge_I_q86_a1 ∧
    M.replyResolvesObjection .I_q86_a1 .res1 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q86_a1 .res2 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q86_a1 .res3 .obj4 .refutedPremise ∧
    M.directRespondeoResolves .I_q86_a1 .obj1 := by
  obtain ⟨_, hDisp, _, _, hQ86, _, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ86
  have hr1 := hDisp.2.1 .I_q86_a1 .res1 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q86_a1 .res2 .obj3 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q86_a1 .res3 .obj4 .refutedPremise (by simp [disputatioOf])
  obtain ⟨_, _, _, _, _, _, h86a1, _⟩ := hDisp
  exact ⟨hA1.1, hA1.2.1, hA1.2.2, nonBijectiva_I_q86_a1, hr1, hr2, hr3, h86a1.2.2.2.2.2.2.2.2.2⟩

/--
@provenance st_id="I.q86.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Possibile", "SecundumQuid", "Virtus"]
@english_summary "Our finite intellect cannot know the infinite actually (neither all at once nor through infinitely many species), yet can know the infinite in potency insofar as after any finite step it can always understand another successively (IP-0844)."
-/
theorem thm_I_q86_a2 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.cognoscitInfinita .inActu M.animaIntellectiva ∧
    M.cognoscitInfinita .inPotentiaSuccessive M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q86_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q86_a2 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q86_a2 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q86_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ86, _, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ86
  have hr1 := hDisp.2.1 .I_q86_a2 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q86_a2 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q86_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q86_a2 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA2.1, hA2.2, hr1, hr2, hr3, hr4⟩

/--
@provenance st_id="I.q86.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Contingens", "Ratio", "NecessariumAbsolute", "NecessariumExSuppositione", "Possibile"]
@english_summary "Our intellect knows contingent things directly according to their universal and necessary rationes (on which sciences of corruptibles rest), but only indirectly as singular contingents via sense and phantasms (IP-0844). Explicitly certifies the non-bijective Disputatio (2 OBJ, 1 SC, 0 RES, DirectResp:OBJ_1,OBJ_2)."
-/
theorem thm_I_q86_a3 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.cognoscitContingentia .secundumRationesUniversales M.animaIntellectiva ∧
    ¬ M.cognoscitContingentia .utSuntContingentiaInSeipsis M.animaIntellectiva ∧
    M.scientiaContingentiumSecundumUniversalia ∧
    M.modalis.possibile M.futurumContingens ∧
    ¬ M.modalis.necessariumAbsolute M.futurumContingens ∧
    ¬ estBijectiva edge_I_q86_a3 ∧
    (∀ r, ¬ M.hasReply .I_q86_a3 r) ∧
    M.directRespondeoResolves .I_q86_a3 .obj1 ∧
    M.directRespondeoResolves .I_q86_a3 .obj2 := by
  obtain ⟨hIP, hDisp, _, _, hQ86, _, _⟩ := hB
  obtain ⟨_, _, hA3, _, _, _, _, _, hSupp, hNonAbs⟩ := hQ86
  have hMod := M.ip.bridge_IP_0844_contingentia_et_reflexio hIP.2.2.2.1
    M.modalis M.futurumContingens hSupp hNonAbs
  obtain ⟨_, _, _, _, _, _, _, h86a3⟩ := hDisp
  exact ⟨hA3.1, hA3.2.1, hA3.2.2, hMod.1, hMod.2, nonBijectiva_I_q86_a3,
    h86a3.2.2.1, h86a3.2.2.2.1, h86a3.2.2.2.2⟩

/--
@provenance st_id="I.q86.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Contingens", "NecessariumAbsolute", "NecessariumExSuppositione", "Possibile"]
@english_summary "Only God knows future contingents in themselves in eternity; the human intellect cannot know the future in itself, but knows future events in their causes—certainly in necessary causes and conjecturally in ut in pluribus causes, preserving contingency (IP-0844)."
-/
theorem thm_I_q86_a4 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.cognoscitFutura .inSeipsisUtPraesentia M.deus ∧
    ¬ M.cognoscitFutura .inSeipsisUtPraesentia M.animaIntellectiva ∧
    M.cognoscitFutura .inSuisCausisDeterminatisVelUtInPluribus M.animaIntellectiva ∧
    M.certitudoInCausisNecessariis ∧
    M.coniecturaInCausisUtInPluribus ∧
    M.modalis.possibile M.futurumContingens ∧
    ¬ M.modalis.necessariumAbsolute M.futurumContingens ∧
    M.replyResolvesObjection .I_q86_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q86_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q86_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ86, _, _⟩ := hB
  obtain ⟨_, _, _, hGodF, hAnimaNotF, hAnimaCaus, hCert, hConj, hSupp, hNonAbs⟩ := hQ86
  have hMod := M.ip.bridge_IP_0844_contingentia_et_reflexio hIP.2.2.2.1
    M.modalis M.futurumContingens hSupp hNonAbs
  have hr1 := hDisp.2.1 .I_q86_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q86_a4 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q86_a4 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hGodF, hAnimaNotF, hAnimaCaus, hCert, hConj, hMod.1, hMod.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Natura", "Possibile", "PerSe"]
@english_summary "Because anything is knowable insofar as it is in act and the human intellect is naturally in potency in the genus of intelligibles, the soul does not know itself directly through its bare essence, but mediately through its actual operation (IP-0844)."
-/
theorem thm_I_q87_a1 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.cognoscitSeipsum .perEssentiamSuamImmediatam M.animaIntellectiva ∧
    M.cognoscitSeipsum .perActumSuumParticulariEtUniversali M.animaIntellectiva ∧
    M.cognoscibileInquantumEstInActu ∧
    M.replyResolvesObjection .I_q87_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q87_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q87_a1 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ87, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ87
  have hr1 := hDisp.2.1 .I_q87_a1 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q87_a1 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q87_a1 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA1.1, hA1.2.1, hA1.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q87.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "Essentia", "Possibile"]
@english_summary "Our intellect does not know the habits of the soul directly through their bare essence, but through their acts—both by perceiving their actual exercise and by investigating their nature from their acts (IP-0844)."
-/
theorem thm_I_q87_a2 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.cognoscitHabitusPerEssentiamDirecte M.animaIntellectiva ∧
    M.cognoscitHabitusPerActus M.animaIntellectiva ∧
    M.cognoscibileInquantumEstInActu ∧
    M.replyResolvesObjection .I_q87_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q87_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q87_a2 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ87, _⟩ := hB
  obtain ⟨hA1, hA2, _⟩ := hQ87
  have hr1 := hDisp.2.1 .I_q87_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q87_a2 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q87_a2 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA2.1, hA2.2, hA1.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q87.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "SecundumQuid"]
@english_summary "Our intellect knows its own act, not first (for its first object is the nature of a material thing), but secondarily, since the act of understanding is in act and thereby intelligible in itself (IP-0844)."
-/
theorem thm_I_q87_a3 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.cognoscitPropriumActum M.animaIntellectiva ∧
    M.actusCognoscendiSecundariumPostObiectum ∧
    M.replyResolvesObjection .I_q87_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q87_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q87_a3 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ87, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ87
  have hr1 := hDisp.2.1 .I_q87_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q87_a3 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q87_a3 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA3.1, hA3.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q87.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Esse"]
@english_summary "The intellect understands the act of the will because intellect and will mutually include each other and the intelligible principle moving the will is already present in the intellect (IP-0844)."
-/
theorem thm_I_q87_a4 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    M.cognoscitActumVoluntatis M.animaIntellectiva ∧
    M.intellectusEtVoluntasSeInvicemIncludunt ∧
    M.replyResolvesObjection .I_q87_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q87_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q87_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ87, _⟩ := hB
  obtain ⟨_, _, _, hA4⟩ := hQ87
  have hr1 := hDisp.2.1 .I_q87_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q87_a4 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q87_a4 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA4.1, hA4.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Quidditas", "Natura", "SecundumQuid"]
@english_summary "In the present state of life (StatusViae.inVia), the human soul cannot understand separated immaterial substances in themselves, because its connatural knowledge depends on phantasms which are disproportionate to purely immaterial substances (IP-0845)."
-/
theorem thm_I_q88_a1 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.intelligitImmaterialiaInSeipsisInVia M.animaIntellectiva ∧
    M.disproportioPhantasmatumAdImmaterialia ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.replyResolvesObjection .I_q88_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q88_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a1 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a1 .res4 .obj4 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a1 .res5 .obj5 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ88⟩ := hB
  obtain ⟨hA1, _⟩ := hQ88
  have hBridge := M.ip.bridge_IP_0845_inVia_quoadNos hIP.2.2.2.2
  have hr1 := hDisp.2.1 .I_q88_a1 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q88_a1 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q88_a1 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q88_a1 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  have hr5 := hDisp.2.1 .I_q88_a1 .res5 .obj5 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA1.1, hA1.2, hBridge.1, hr1, hr2, hr3, hr4, hr5⟩

/--
@provenance st_id="I.q88.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Quidditas", "Ratio", "Esse"]
@english_summary "Our intellect cannot attain quidditative knowledge (quod quid est) of immaterial substances from knowledge of material things, because material things fall short of any univocal proportion to immaterial substances, though we can know that they exist (IP-0845)."
-/
theorem thm_I_q88_a2 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.cognoscitImmaterialiaQuidditativeExMaterial M.animaIntellectiva ∧
    M.cognoscitAnEstImmaterialiumExMaterial M.animaIntellectiva ∧
    M.replyResolvesObjection .I_q88_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a2 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ88⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ88
  have hr1 := hDisp.2.1 .I_q88_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q88_a2 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q88_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q88_a2 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA2.1, hA2.2, hr1, hr2, hr3, hr4⟩

/--
@provenance st_id="I.q88.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuoadNos", "SecundumSe", "Quidditas", "ActusPurus"]
@english_summary "Although God is first and supremely intelligible in Himself (quoad se), God is not the first object known by the human mind (quoad nos) in this life; rather, the quiddity of material things is first known by us, through which we rise to know God (IP-0845)."
-/
theorem thm_I_q88_a3 (M : I_Q84_Q88_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.deusPrimumCognitumQuoadNos ∧
    M.quidditasMaterialisPrimumCognitumQuoadNos ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    M.replyResolvesObjection .I_q88_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q88_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ88⟩ := hB
  obtain ⟨_, _, hA3⟩ := hQ88
  have hBridge := M.ip.bridge_IP_0845_inVia_quoadNos hIP.2.2.2.2
  have hr1 := hDisp.2.1 .I_q88_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q88_a3 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q88_a3 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA3.1, hA3.2, hBridge.2, hr1, hr2, hr3⟩

/-! ## Non-Vacuous Satisfiability Witness (`Ω₀` Smoke Check) -/

/-- Confirms `RespondeoBody` is non-vacuously satisfiable over a clean concrete state without custom axioms. -/
theorem respondeoBody_satisfiable : ∃ M : I_Q84_Q88_DeHomineState, RespondeoBody M := by
  let onto0 : OntologiaPrima Nat := {
    gradus := fun n =>
      if n = 0 then .actusPurusDeus
      else if n = 1 then .substantiaSeparataAngelus
      else .substantiaCompositaRationalis
    esseIdemCumEssentia := fun n => n = 0
    habetPotentiamPass := fun n => n ≠ 0
    materiaPrima := fun _ => False
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      by_cases h0 : x = 0
      · subst h0; exact ⟨rfl, fun h => h rfl, id⟩
      · by_cases h1 : x = 1 <;> simp [h0, h1] at hx
    accidens_aptitudo := by
      intro x hx
      by_cases h0 : x = 0
      · simp [h0] at hx
      · by_cases h1 : x = 1 <;> simp [h0, h1] at hx
    inhaerens_actualis := by
      intro x hx
      by_cases h0 : x = 0
      · simp [h0] at hx
      · by_cases h1 : x = 1 <;> simp [h0, h1] at hx
    species_sine_subiecto := by
      intro x hx
      by_cases h0 : x = 0
      · simp [h0] at hx
      · by_cases h1 : x = 1 <;> simp [h0, h1] at hx
  }
  let mod0 : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let M : I_Q84_Q88_DeHomineState := {
    ip := defaultIP
    U := Nat
    Species := Nat
    onto := onto0
    modalis := mod0
    deus := 0
    angelus := 1
    homo := 2
    animaIntellectiva := 3
    resMaterialis := 4
    singularisMaterialis := 5
    speciesIntelligibilis := 6
    futurumContingens := True
    cognitioMediumHomo := ⟨4, 6⟩
    hasObjection := fun _ _ => True
    hasSedContra := fun _ => True
    hasReply := fun a r =>
      match a with
      | .I_q84_a5 | .I_q86_a3 => False
      | .I_q85_a6 | .I_q85_a7 => r = .res1
      | .I_q86_a1 => r = .res1 ∨ r = .res2 ∨ r = .res3
      | _ => True
    replyResolvesObjection := fun a r o s => (r, o, s) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o =>
      (a = .I_q84_a5 ∧ (o = .obj1 ∨ o = .obj2 ∨ o = .obj3)) ∨
      (a = .I_q85_a6 ∧ (o = .obj2 ∨ o = .obj3)) ∨
      (a = .I_q85_a7 ∧ (o = .obj1 ∨ o = .obj2)) ∨
      (a = .I_q86_a1 ∧ o = .obj1) ∨
      (a = .I_q86_a3 ∧ (o = .obj1 ∨ o = .obj2))
    cognitumInCognoscentePerModumCognoscentis := True
    cognoscitCorporaPerIntellectum := fun _ => True
    cognoscitCorporaImmaterialiterEtUniversaliter := fun _ => True
    cognoscitOmniaPerEssentiamSuam := fun n => n = 0
    cognoscitCorporaPerSpecies := fun n => n ≠ 0
    intellectusInPotentiaTamquamTabulaRasa := fun n => n = 3
    speciesNaturaliterInnatae := fun n => n = 1
    speciesEffluuntAFormisSeparatis := fun _ => False
    unioAnimaeEtCorporisFrustra := False
    videtInRationibusAeternis := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .utInPrincipioCognitionisParticipato
    }
    participatioLuminisIncreati := fun _ => True
    acquiritCognitionemASensu := fun _ => True
    sensibileSolaEtSufficiensCausa := False
    intellectusAgensAbstrahitAPhantasmate := fun _ => True
    intelligitActuSineConversioneAdPhantasmata := fun _ => False
    obiectumProportionatumQuidditasInMateria := fun _ => True
    iudiciumImpediturPerOrganaSensitiva := fun _ => True
    abstrahitSpeciesAPhantasmate := fun _ => True
    abstrahereSineFalsitate := True
    speciesUtQuodIntelligiturQual := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .secundarioPerReflexionem
    }
    speciesEstMediumQuoIntelligitur := True
    negareMediumQuoDestruitScientiam := True
    intelligitPriusMagisUniversaleQuoadNos := fun _ => True
    cognitioConfusaPraeceditDistinctam := True
    intelligitMultaSimul := fun m _ => m = .perModumUnius
    intelligitComponendoEtDividendo := fun n => n = 3
    intelligitTotamEssentiamStatimInPrima := fun n => n = 1
    falsitasPerSeCircaQuodQuidEst := fun _ => False
    errorIntellectusModus := CausalitasModus.perAccidens
    errorPerAccidensInCompositione := True
    unusMeliusIntelligitQuamAlius := True
    meliorDispositioIntellectusEtSensuum := True
    meliorComplexioCorporis := True
    prioritasIndivisibilisQual := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .secundumIndivisibileSpecieiEtTotius
    }
    cognoscitSingulariaMaterialia := fun m _ => m = .indirectePerReflexionemAdPhantasmata
    materiaIndividualisPrincipiumSingularis := True
    cognoscitInfinita := fun m _ => m = .inPotentiaSuccessive
    cognoscitContingentia := fun r _ => r = .secundumRationesUniversales
    scientiaContingentiumSecundumUniversalia := True
    cognoscitFutura := fun r n =>
      (r = .inSeipsisUtPraesentia ∧ n = 0) ∨
      (r = .inSuisCausisDeterminatisVelUtInPluribus ∧ n ≠ 0)
    certitudoInCausisNecessariis := True
    coniecturaInCausisUtInPluribus := True
    cognoscitSeipsum := fun m _ => m = .perActumSuumParticulariEtUniversali
    cognoscibileInquantumEstInActu := True
    cognoscitHabitusPerEssentiamDirecte := fun _ => False
    cognoscitHabitusPerActus := fun _ => True
    cognoscitPropriumActum := fun _ => True
    actusCognoscendiSecundariumPostObiectum := True
    cognoscitActumVoluntatis := fun _ => True
    intellectusEtVoluntasSeInvicemIncludunt := True
    intelligitImmaterialiaInSeipsisInVia := fun _ => False
    disproportioPhantasmatumAdImmaterialia := True
    cognoscitImmaterialiaQuidditativeExMaterial := fun _ => False
    cognoscitAnEstImmaterialiumExMaterial := fun _ => True
    deusPrimumCognitumQuoadNos := False
    quidditasMaterialisPrimumCognitumQuoadNos := True
  }
  refine ⟨M, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_conjunction
  · -- DisputatioWellFormed
    refine ⟨fun _ _ _ _ h => h, fun _ _ _ _ h => h, fun _ => trivial,
      ⟨trivial, trivial, trivial, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, trivial, ?_, ?_, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, ?_, ?_, ?_⟩⟩
    all_goals first
      | (intro r hr; exact hr)
      | (dsimp [M]; done)
      | (dsimp [M]; decide)
      | (dsimp [M]; simp; done)
  · -- CoreQ84_CognitioCorporalium
    refine ⟨⟨rfl, rfl, rfl, trivial, trivial, trivial⟩,
      ⟨by decide, rfl, by decide, by decide⟩,
      ⟨rfl, by decide, rfl⟩,
      ⟨id, id⟩,
      ⟨rfl, rfl, id, by decide, rfl, trivial⟩,
      ⟨trivial, id, trivial⟩,
      ⟨id, trivial⟩,
      trivial⟩
  · -- CoreQ85_ModusIntelligendi
    refine ⟨⟨trivial, trivial⟩,
      ⟨id, by decide, rfl, trivial, trivial⟩,
      ⟨trivial, trivial⟩,
      ⟨rfl, by decide⟩,
      ⟨rfl, by decide, rfl⟩,
      ⟨id, rfl, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨id, by decide, rfl⟩⟩
  · -- CoreQ86_QuaeInMaterialibusCognoscit
    refine ⟨⟨by decide, rfl, trivial⟩,
      ⟨by decide, rfl⟩,
      ⟨rfl, by decide, trivial⟩,
      ⟨Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, by decide⟩, trivial, trivial, trivial, id⟩⟩
    intro h
    cases h with
    | inl h1 => exact absurd h1.2 (by decide)
    | inr h2 => exact absurd h2.1 (by decide)
  · -- CoreQ87_CognitioSui
    refine ⟨⟨by decide, rfl, trivial⟩,
      ⟨id, trivial⟩,
      ⟨trivial, trivial⟩,
      ⟨trivial, trivial⟩⟩
  · -- CoreQ88_CognitioImmaterialium
    refine ⟨⟨id, trivial⟩,
      ⟨id, trivial⟩,
      ⟨id, trivial⟩⟩

end FormalSumma.Adjudicated.I_Q84_Q88_DeHomine
