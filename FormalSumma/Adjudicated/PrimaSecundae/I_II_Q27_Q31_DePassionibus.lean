import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q27_Q31_DePassionibus

/-!
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "SecundumSe", "QuoadNos", "Ratio", "Ens", "Esse", "Substantia", "Accidens", "Natura", "Virtus", "Intentio", "Fruitio", "Possibile"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 27-31 (I_II_Q27_Q31_DePassionibus, 28 articles): Causes of Love (q. 27), Effects of Love (q. 28), Hatred (q. 29), Concupiscence (q. 30), and Delight/Pleasure (q. 31). Imports Kernel interfaces and ImplicitPremisesI_II_Q27_Q31_DePassionibus (IP-0271..IP-0275), explicitly models all 8 non-bijective Disputatio articles (I-II.q27.a3, I-II.q28.a5, I-II.q29.a1, I-II.q29.a3, I-II.q29.a4, I-II.q29.a5, I-II.q29.a6, I-II.q31.a7), and remains strictly invariant under 13th-century PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_II_Q27_Q31_DePassionibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q27_Q31_DePassionibus

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 28 articles in cluster `I_II_Q27_Q31_DePassionibus`. -/
inductive ArticulusCluster where
  | I_II_q27_a1 | I_II_q27_a2 | I_II_q27_a3 | I_II_q27_a4
  | I_II_q28_a1 | I_II_q28_a2 | I_II_q28_a3 | I_II_q28_a4 | I_II_q28_a5 | I_II_q28_a6
  | I_II_q29_a1 | I_II_q29_a2 | I_II_q29_a3 | I_II_q29_a4 | I_II_q29_a5 | I_II_q29_a6
  | I_II_q30_a1 | I_II_q30_a2 | I_II_q30_a3 | I_II_q30_a4
  | I_II_q31_a1 | I_II_q31_a2 | I_II_q31_a3 | I_II_q31_a4 | I_II_q31_a5 | I_II_q31_a6 | I_II_q31_a7 | I_II_q31_a8
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_II_q27_a1 => ⟨"I-II.q27.a1"⟩
  | .I_II_q27_a2 => ⟨"I-II.q27.a2"⟩
  | .I_II_q27_a3 => ⟨"I-II.q27.a3"⟩
  | .I_II_q27_a4 => ⟨"I-II.q27.a4"⟩
  | .I_II_q28_a1 => ⟨"I-II.q28.a1"⟩
  | .I_II_q28_a2 => ⟨"I-II.q28.a2"⟩
  | .I_II_q28_a3 => ⟨"I-II.q28.a3"⟩
  | .I_II_q28_a4 => ⟨"I-II.q28.a4"⟩
  | .I_II_q28_a5 => ⟨"I-II.q28.a5"⟩
  | .I_II_q28_a6 => ⟨"I-II.q28.a6"⟩
  | .I_II_q29_a1 => ⟨"I-II.q29.a1"⟩
  | .I_II_q29_a2 => ⟨"I-II.q29.a2"⟩
  | .I_II_q29_a3 => ⟨"I-II.q29.a3"⟩
  | .I_II_q29_a4 => ⟨"I-II.q29.a4"⟩
  | .I_II_q29_a5 => ⟨"I-II.q29.a5"⟩
  | .I_II_q29_a6 => ⟨"I-II.q29.a6"⟩
  | .I_II_q30_a1 => ⟨"I-II.q30.a1"⟩
  | .I_II_q30_a2 => ⟨"I-II.q30.a2"⟩
  | .I_II_q30_a3 => ⟨"I-II.q30.a3"⟩
  | .I_II_q30_a4 => ⟨"I-II.q30.a4"⟩
  | .I_II_q31_a1 => ⟨"I-II.q31.a1"⟩
  | .I_II_q31_a2 => ⟨"I-II.q31.a2"⟩
  | .I_II_q31_a3 => ⟨"I-II.q31.a3"⟩
  | .I_II_q31_a4 => ⟨"I-II.q31.a4"⟩
  | .I_II_q31_a5 => ⟨"I-II.q31.a5"⟩
  | .I_II_q31_a6 => ⟨"I-II.q31.a6"⟩
  | .I_II_q31_a7 => ⟨"I-II.q31.a7"⟩
  | .I_II_q31_a8 => ⟨"I-II.q31.a8"⟩

/-- Dialectical node inside a Scholastic article (objection or *sed contra*). -/
inductive NodusDisputationis where
  | obj (idx : Nat)
  | sc  (idx : Nat)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Directed edge from a numbered *ad* reply (`RES_k`) to a dialectical node. -/
structure ArcusResponsionis where
  resIdx  : Nat
  target  : NodusDisputationis
  relatio : GenusResponsionis
  deriving DecidableEq, Repr

/-- Pure structural summary of an article's many-to-many *Disputatio* map. -/
structure DisputatioSignature where
  articulus  : ArticulusCluster
  numObj     : Nat
  numSc      : Nat
  numRes     : Nat
  bijective  : Bool
  edges      : List ArcusResponsionis
  directResp : List NodusDisputationis
  deriving DecidableEq, Repr

/-! ### Explicit Finite Indices for All 8 Non-Bijective Disputatio Articles -/

/-- Four-objection index for non-bijective article `I-II.q27.a3`. -/
inductive Obj_I_II_q27_a3 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Three-reply index for non-bijective article `I-II.q27.a3` (`OBJ_1` answered via `DirectResp`). -/
inductive Res_I_II_q27_a3 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Canonical non-surjective reply map for `I-II.q27.a3` (`RES_1->OBJ_2`, `RES_2->OBJ_3`, `RES_3->OBJ_4`, `DirectResp: OBJ_1`). -/
def disputatioTarget_I_II_q27_a3 : Res_I_II_q27_a3 → Obj_I_II_q27_a3
  | .res1 => .obj2
  | .res2 => .obj3
  | .res3 => .obj4

/-- Three-objection index for non-bijective articles with 3 objections (`q28.a5`, `q29.a1`, `q29.a3..a6`, `q31.a7`). -/
inductive Obj3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Empty reply index for non-bijective articles `I-II.q28.a5` and `I-II.q31.a7` (`0 RES`; all 3 objections via `DirectResp`). -/
inductive Res0 where
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `I-II.q28.a5` and `I-II.q31.a7` (`DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatioTarget_Res0 : Res0 → Obj3 :=
  fun r => nomatch r

/-- Three-reply index for many-to-many non-bijective articles `I-II.q29.a1` and `I-II.q29.a6`. -/
inductive Res3 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Canonical many-to-many relation for `I-II.q29.a1`: `RES_1 -> {OBJ_1, OBJ_2, OBJ_3}`, `RES_2 -> {OBJ_2}`, `RES_3 -> {OBJ_3}`. -/
def disputatioRel_I_II_q29_a1 : Res3 → Obj3 → Prop
  | .res1, .obj1 => True
  | .res1, .obj2 => True
  | .res1, .obj3 => True
  | .res2, .obj1 => False
  | .res2, .obj2 => True
  | .res2, .obj3 => False
  | .res3, .obj1 => False
  | .res3, .obj2 => False
  | .res3, .obj3 => True

/-- Canonical many-to-many relation for `I-II.q29.a6`: `RES_1 -> {OBJ_1}`, `RES_2 -> {OBJ_1, OBJ_2, OBJ_3}`, `RES_3 -> {OBJ_3}`. -/
def disputatioRel_I_II_q29_a6 : Res3 → Obj3 → Prop
  | .res1, .obj1 => True
  | .res1, .obj2 => False
  | .res1, .obj3 => False
  | .res2, .obj1 => True
  | .res2, .obj2 => True
  | .res2, .obj3 => True
  | .res3, .obj1 => False
  | .res3, .obj2 => False
  | .res3, .obj3 => True

/-- Two-reply index for non-bijective articles `I-II.q29.a3`, `I-II.q29.a4`, and `I-II.q29.a5` (`OBJ_1` via `DirectResp`). -/
inductive Res2 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective reply map for `I-II.q29.a3`, `I-II.q29.a4`, `I-II.q29.a5` (`RES_1->OBJ_2`, `RES_2->OBJ_3`, `DirectResp: OBJ_1`). -/
def disputatioTarget_Res2 : Res2 → Obj3
  | .res1 => .obj2
  | .res2 => .obj3

/-- Exact packet-grounded *Disputatio* signature for all 28 articles in `I_II_Q27_Q31_DePassionibus`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_II_q27_a1 => ⟨.I_II_q27_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q27_a2 => ⟨.I_II_q27_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q27_a3 => ⟨.I_II_q27_a3, 4, 1, 3, false,
      [⟨1, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩,
       ⟨3, .obj 4, .refutedPremise⟩], [.obj 1]⟩
  | .I_II_q27_a4 => ⟨.I_II_q27_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q28_a1 => ⟨.I_II_q28_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q28_a2 => ⟨.I_II_q28_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q28_a3 => ⟨.I_II_q28_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q28_a4 => ⟨.I_II_q28_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q28_a5 => ⟨.I_II_q28_a5, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q28_a6 => ⟨.I_II_q28_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q29_a1 => ⟨.I_II_q29_a1, 3, 1, 3, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨1, .obj 2, .refutedPremise⟩,
       ⟨1, .obj 3, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q29_a2 => ⟨.I_II_q29_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q29_a3 => ⟨.I_II_q29_a3, 3, 1, 2, false,
      [⟨1, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 1]⟩
  | .I_II_q29_a4 => ⟨.I_II_q29_a4, 3, 1, 2, false,
      [⟨1, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 1]⟩
  | .I_II_q29_a5 => ⟨.I_II_q29_a5, 3, 1, 2, false,
      [⟨1, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 1]⟩
  | .I_II_q29_a6 => ⟨.I_II_q29_a6, 3, 1, 3, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q30_a1 => ⟨.I_II_q30_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q30_a2 => ⟨.I_II_q30_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q30_a3 => ⟨.I_II_q30_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q30_a4 => ⟨.I_II_q30_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q31_a1 => ⟨.I_II_q31_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q31_a2 => ⟨.I_II_q31_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q31_a3 => ⟨.I_II_q31_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q31_a4 => ⟨.I_II_q31_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q31_a5 => ⟨.I_II_q31_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q31_a6 => ⟨.I_II_q31_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q31_a7 => ⟨.I_II_q31_a7, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q31_a8 => ⟨.I_II_q31_a8, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Twofold species of love (`ST I-II, q. 27, a. 3; q. 28, aa. 1-4`). -/
inductive SpeciesAmoris where
  | amorAmicitiae
  | amorConcupiscentiae
  deriving DecidableEq, Repr

/-- Twofold mode of likeness causing love (`ST I-II, q. 27, a. 3`). -/
inductive ModusSimilitudinis where
  | actualisFormae
  | potentialisAdActum
  deriving DecidableEq, Repr

/-- Twofold union of lover and beloved (`ST I-II, q. 28, a. 1`). -/
inductive ModusUnionisAmoris where
  | unioRealis
  | unioAffectus
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for ecstasy of love (`ST I-II, q. 28, a. 3`). -/
inductive RespectusExtasis where
  | meditatioApprehensivaDispositive
  | extrinsecumBonumSibi
  deriving DecidableEq, Repr

/-- Four proximate formal effects of love (`ST I-II, q. 28, a. 5`). -/
inductive EffectusProximusAmoris where
  | liquefactio
  | fruitio
  | languor
  | fervor
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for strength of love vs. hatred (`ST I-II, q. 29, a. 3`). -/
inductive RespectusFortitudinisOdii where
  | magisSensibileQuoadNos
  | comparatumAdMaioremAmorem
  deriving DecidableEq, Repr

/-- Twofold mode of accidental self-hatred (`ST I-II, q. 29, a. 4`). -/
inductive ModusOdiiSuiPerAccidens where
  | bonumSecundumQuidMalumSimpliciter
  | aestimatioNaturaeSensitivaeProMente
  deriving DecidableEq, Repr

/-- Three ways a particular truth may be hated (`ST I-II, q. 29, a. 5`). -/
inductive ModusOdiiVeritatisParticularis where
  | causaliterInRebus
  | inCognitionePropriaImpediensPeccatum
  | inIntellectuAlteriusRedarguens
  deriving DecidableEq, Repr

/-- Twofold mode of concupiscence (`ST I-II, q. 30, a. 3`). -/
inductive ModusConcupiscentiae where
  | naturalis
  | nonNaturalisCupiditas
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for delight being in time (`ST I-II, q. 31, a. 2`). -/
inductive RespectusTemporisDelectationis where
  | perAccidensMutabileBonum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for greatness of spiritual vs. bodily pleasure (`ST I-II, q. 31, a. 5`). -/
inductive RespectusMagnitudinisDelectationis where
  | corporalisVehementiorQuoadNos
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for unnatural yet individually connatural pleasures (`ST I-II, q. 31, a. 7`). -/
inductive RespectusDelectationisNonNaturalis where
  | connaturalisHuicIndividuoExCorruptione
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemmas (All 8 `[NON-BIJ]` Articles) -/

/-- Structural witnesses certifying that all 8 `[NON-BIJ]` articles (`I-II.q27.a3`,
`I-II.q28.a5`, `I-II.q29.a1`, `I-II.q29.a3`, `I-II.q29.a4`, `I-II.q29.a5`, `I-II.q29.a6`,
and `I-II.q31.a7`) are strictly non-bijective *Disputatio* structures. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_I_II_q27_a3 ∧
    ¬ Function.Surjective disputatioTarget_Res0 ∧
    ¬ Function.Surjective disputatioTarget_Res2 ∧
    (disputatioRel_I_II_q29_a1 .res1 .obj1 ∧
     disputatioRel_I_II_q29_a1 .res1 .obj2 ∧
     disputatioRel_I_II_q29_a1 .res1 .obj3 ∧
     disputatioRel_I_II_q29_a1 .res2 .obj2 ∧
     disputatioRel_I_II_q29_a1 .res3 .obj3) ∧
    (disputatioRel_I_II_q29_a6 .res1 .obj1 ∧
     disputatioRel_I_II_q29_a6 .res2 .obj1 ∧
     disputatioRel_I_II_q29_a6 .res2 .obj2 ∧
     disputatioRel_I_II_q29_a6 .res2 .obj3 ∧
     disputatioRel_I_II_q29_a6 .res3 .obj3) ∧
    (disputatioOf .I_II_q27_a3).bijective = false ∧
    (disputatioOf .I_II_q28_a5).bijective = false ∧
    (disputatioOf .I_II_q29_a1).bijective = false ∧
    (disputatioOf .I_II_q29_a3).bijective = false ∧
    (disputatioOf .I_II_q29_a4).bijective = false ∧
    (disputatioOf .I_II_q29_a5).bijective = false ∧
    (disputatioOf .I_II_q29_a6).bijective = false ∧
    (disputatioOf .I_II_q31_a7).bijective = false := by
  refine ⟨?_, ?_, ?_,
    ⟨trivial, trivial, trivial, trivial, trivial⟩,
    ⟨trivial, trivial, trivial, trivial, trivial⟩,
    rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj1
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, _⟩ := hSurj .obj1
    nomatch r
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj1
    cases r <;> cases hr

/-! ## Open Canonical State Record (`I_II_Q27_Q31_DePassionibusState`) -/

/--
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Ratio", "Ens", "Esse", "Substantia", "Natura", "Virtus", "Fruitio"]
@english_summary "Open canonical state record for ST I-II, qq. 27-31 (28 articles). All doctrinal assertions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_II_Q27_Q31_DePassionibusState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0271`..`IP-0275`)
  ip : ImplicitPremisesI_II_Q27_Q31_DePassionibus

  -- Core Kernel backbones
  U                        : Type
  onto                     : OntologiaPrima U
  modalis                  : OrdoModalis
  deus                     : U
  distinctioBonumPulchrum  : DistinctioReEtRatione Ratio
  distinctioEnsVerumBonum  : DistinctioReEtRatione Ratio

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid` separations)
  extasisAmorisQual        : QualifiedPred SpeciesAmoris RespectusExtasis
  odiumFortiusAmoreQual    : QualifiedPred Unit RespectusFortitudinisOdii
  delectatioInTemporeQual  : QualifiedPred Unit RespectusTemporisDelectationis
  delectatioSpiritualisQual : QualifiedPred Unit RespectusMagnitudinisDelectationis
  delectatioNonNaturalisQual : QualifiedPred Unit RespectusDelectationisNonNaturalis

  -- Many-to-many *Disputatio* interface (explicitly retaining all 8 `[NON-BIJ]` articles)
  hasDisputatioEdge        : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode        : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts         : ArticulusCluster → Nat × Nat × Nat
  graph_I_II_q27_a3        : DisputatioSignature
  target_q27_a3            : Res_I_II_q27_a3 → Obj_I_II_q27_a3
  directResp_q27_a3        : Obj_I_II_q27_a3 → Prop
  graph_I_II_q28_a5        : DisputatioSignature
  target_q28_a5            : Res0 → Obj3
  directResp_q28_a5        : Obj3 → Prop
  graph_I_II_q29_a1        : DisputatioSignature
  rel_q29_a1               : Res3 → Obj3 → Prop
  graph_I_II_q29_a3        : DisputatioSignature
  target_q29_a3            : Res2 → Obj3
  directResp_q29_a3        : Obj3 → Prop
  graph_I_II_q29_a4        : DisputatioSignature
  target_q29_a4            : Res2 → Obj3
  directResp_q29_a4        : Obj3 → Prop
  graph_I_II_q29_a5        : DisputatioSignature
  target_q29_a5            : Res2 → Obj3
  directResp_q29_a5        : Obj3 → Prop
  graph_I_II_q29_a6        : DisputatioSignature
  rel_q29_a6               : Res3 → Obj3 → Prop
  graph_I_II_q31_a7        : DisputatioSignature
  target_q31_a7            : Res0 → Obj3
  directResp_q31_a7        : Obj3 → Prop

  -- Question 27: De causa amoris (`I-II.q27.a1`–`a4`)
  appetitusEstVisPassiva                       : Prop
  obiectumAmorisEstCausaMotus                  : Prop
  bonumEstPropriaCausaAmoris                   : Prop
  amorImportatConnaturalitatem                 : Prop
  pulchrumQuietaturInAspectu                   : Prop
  malumPerSeEstCausaAmoris                     : Prop

  bonumEstObiectumAppetitusUtApprehensum       : Prop
  cognitioEstCausaAmorisUtConditioObiecti      : Prop
  cognitioImperfectaSufficitAdAmorem           : Prop
  amorPraeceditOmnemCognitionem                : Prop

  similitudoProprieEstCausaAmoris              : Prop
  similitudoCausatAmorem                       : ModusSimilitudinis → SpeciesAmoris → Prop
  odiumInterSimilesPropterImpedimentumPerAccidens : Prop
  similitudoPerSeCausatOdium                   : Prop

  omnisAliaPassioPraesupponitAmorem            : Prop
  aliquaPassioParticCausatAmoremParticularem   : Prop
  aliquaAliaPassioEstCausaUniversalisAmoris    : Prop

  -- Question 28: De effectibus amoris (`I-II.q28.a1`–`a6`)
  unioAmantisEtAmatiDuplex                     : ModusUnionisAmoris → Prop
  unioRealisCausaturEffectiveAbAmore           : Prop
  unioAffectusEstFormaliterIpseAmor            : Prop
  apprehensioUnitatisPraeceditAmorem           : Prop

  mutuaInhaesioSecundumApprehensionem          : Prop
  mutuaInhaesioSecundumAppetitum               : Prop
  scrutatioIntimorumAmati                      : Prop
  redamatioMutuaInAmicitia                     : Prop
  mutuaInhaesioEstTantumSuperficialis          : Prop

  extasisEstExtraSePoni                        : Prop
  extasisApprehensivaDispositiveExAmore        : Prop
  extasisAppetitivaDirecteExAmore              : Prop

  zelusExIntensioneAmoris                      : Prop
  zelusConcupiscentiaeRepellitImpedimentum     : Prop
  zelusAmicitiaeProBonoAmiciEtDei              : Prop
  zelusSemperEstVitiumInvidiae                 : Prop

  amorBoniConvenientisPerficitAmantem          : Prop
  amorBoniNonConvenientisLaedit                : Prop
  amorLaeditMaterialiterPerExcessumOrgani      : Prop
  effectusProximusAmoris                       : EffectusProximusAmoris → Prop
  amorBoniConvenientisFormaliterLaedit         : Prop

  omneAgensAgitPropterFinem                    : Prop
  finisEstBonumDesideratumEtAmatum             : Prop
  omneAgensAgitExAliquoAmore                   : Prop
  aliquodAgensAgitSineOmniAmore                : Prop

  -- Question 29: De odio (`I-II.q29.a1`–`a6`)
  amorEstConsonantiaOdiumDissonantia           : Prop
  malumEstObiectumEtCausaOdii                  : Prop
  bonumSubRationeBoniEstObiectumOdii           : Prop

  repugnantiaExOppositioneAdConveniens         : Prop
  amorPriorEstOdio                             : Prop
  omneOdiumExAmoreCausatur                     : Prop
  odiumPraeceditOmnemAmorem                    : Prop

  effectusNonFortiorSuaCausa                   : Prop
  amorSimpliciterFortiorOdio                   : Prop
  recessusAMaloOrdinaturAdBonum                : Prop

  nemoPerSeOditSeipsum                         : Prop
  malumEstPraeterVoluntatem                    : Prop
  odiumSuiPerAccidens                          : ModusOdiiSuiPerAccidens → Prop
  homoMaximeEstMens                            : Prop

  bonumUtBonumOdioHaberiPotest                 : Prop
  ensEtVerumInUniversaliOdioHaberiPotest       : Prop
  veritasParticularisOdibilis                  : ModusOdiiVeritatisParticularis → Prop

  appetitusSensitivusAttingitIntentionemUniv   : Prop
  odiumSensitivumAttingitNaturamCommunem       : Prop
  odiumIntellectivumAttingitUtroqueModo        : Prop
  iraSemperAdSingulare                         : Prop

  -- Question 30: De concupiscentia (`I-II.q30.a1`–`a4`)
  concupiscentiaEstAppetitusDelectabilisSens   : Prop
  bonumSensibileEstBonumTotiusConiuncti        : Prop
  concupiscentiaProprieInAppetituSensitivo     : Prop
  concupiscentiaProprieEstInVoluntate          : Prop

  diversitasMaterialisFacitDiffNumero          : Prop
  diversitasActivaeVirtutisFacitDiffSpeciei    : Prop
  concupiscentiaEstPassioSpecialis             : Prop
  concupiscentiaNonDiffertSpecieAbAmoreEtDel   : Prop

  concupiscentiaDistinguitur                   : ModusConcupiscentiae → Prop
  concupiscentiaNaturalisCommunisAnimalibus    : Prop
  cupiditasNonNaturalisPropriaHominum          : Prop

  concupiscentiaNaturalisInfinitaInActu        : Prop
  concupiscentiaNaturalisInfinitaPerSuccession : Prop
  concupiscentiaNonNaturalisInfinita           : Prop
  concupiscentiaFinisInfinita                  : Prop
  concupiscentiaAdFinemFinita                  : Prop

  -- Question 31: De delectatione (`I-II.q31.a1`–`a8`)
  delectatioEstPassioAnimae                    : Prop
  delectatioEstMotusExApprehensioneSensitiva   : Prop
  delectatioConsistitInFactumEsse              : Prop
  delectatioEstGeneratioImperfecta             : Prop

  tempusEstNumerusSuccessivorum                : Prop
  delectatioInBonoIntransmutabiliExtraTempus   : Prop

  gaudiumEstSpeciesDelectationis               : Prop
  gaudiumConsequiturRationem                   : Prop
  brutaHabentGaudium                           : Prop
  delectatioEstInPlusQuamGaudium               : Prop

  gaudiumEstInAppetituIntellectivo             : Prop
  delectatioCorporalisInVoluntate              : Prop
  delectatioSensitivaCumTransmutationeCorp     : Prop
  delectatioIntellectivaSimplexMotusVoluntatis : Prop

  delectatioSpiritualisIntimiorPerfectiorFirm  : Prop
  delectatioActionisIntellectivaeMaiorSensib   : Prop

  delectatioVisusMaximaRationeCognitionis      : Prop
  delectatioTactusMaximaRationeUtilitatis      : Prop
  delectatioTactusSimpliciterMaiorInfraSens    : Prop
  delectatioVisusPotiorUtDeservitIntellectui   : Prop

  naturaInHomineSecundumRationemEtCorpus       : Prop
  corruptioCorporisVelAnimaeCausatConnat       : Prop

  delectatioProportionaturQuieti               : Prop
  duaeDelectationesContrariaeExContrTerminis   : Prop
  omnisDelectatioCaretContrario                : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0271`..`IP-0275`) are active. -/
def ImplicitPremisesActive (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.ip.ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris ∧
  M.ip.ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris ∧
  M.ip.ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium ∧
  M.ip.ip_0274_concupiscentia_coniuncti_et_infinitas_rationis ∧
  M.ip.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis

/-- Many-to-many *Disputatio* soundness across all 28 articles, explicitly encoding all 8
non-bijective articles (`I-II.q27.a3`, `I-II.q28.a5`, `I-II.q29.a1`, `I-II.q29.a3`,
`I-II.q29.a4`, `I-II.q29.a5`, `I-II.q29.a6`, `I-II.q31.a7`). -/
def DisputatioWellFormed (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- [NON-BIJ 1] `I-II.q27.a3`: 4 OBJ, 1 SC, 3 RES, DirectResp: OBJ_1
  M.graph_I_II_q27_a3 = disputatioOf .I_II_q27_a3 ∧
  M.target_q27_a3 = disputatioTarget_I_II_q27_a3 ∧
  M.directResp_q27_a3 .obj1 ∧
  -- [NON-BIJ 2] `I-II.q28.a5`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q28_a5 = disputatioOf .I_II_q28_a5 ∧
  M.target_q28_a5 = disputatioTarget_Res0 ∧
  M.directResp_q28_a5 .obj1 ∧ M.directResp_q28_a5 .obj2 ∧ M.directResp_q28_a5 .obj3 ∧
  -- [NON-BIJ 3] `I-II.q29.a1`: 3 OBJ, 1 SC, 3 RES (RES_1 -> OBJ_1, OBJ_2, OBJ_3)
  M.graph_I_II_q29_a1 = disputatioOf .I_II_q29_a1 ∧
  M.rel_q29_a1 = disputatioRel_I_II_q29_a1 ∧
  -- [NON-BIJ 4] `I-II.q29.a3`: 3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_1
  M.graph_I_II_q29_a3 = disputatioOf .I_II_q29_a3 ∧
  M.target_q29_a3 = disputatioTarget_Res2 ∧
  M.directResp_q29_a3 .obj1 ∧
  -- [NON-BIJ 5] `I-II.q29.a4`: 3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_1
  M.graph_I_II_q29_a4 = disputatioOf .I_II_q29_a4 ∧
  M.target_q29_a4 = disputatioTarget_Res2 ∧
  M.directResp_q29_a4 .obj1 ∧
  -- [NON-BIJ 6] `I-II.q29.a5`: 3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_1
  M.graph_I_II_q29_a5 = disputatioOf .I_II_q29_a5 ∧
  M.target_q29_a5 = disputatioTarget_Res2 ∧
  M.directResp_q29_a5 .obj1 ∧
  -- [NON-BIJ 7] `I-II.q29.a6`: 3 OBJ, 1 SC, 3 RES (RES_2 -> OBJ_1, OBJ_2, OBJ_3)
  M.graph_I_II_q29_a6 = disputatioOf .I_II_q29_a6 ∧
  M.rel_q29_a6 = disputatioRel_I_II_q29_a6 ∧
  -- [NON-BIJ 8] `I-II.q31.a7`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q31_a7 = disputatioOf .I_II_q31_a7 ∧
  M.target_q31_a7 = disputatioTarget_Res0 ∧
  M.directResp_q31_a7 .obj1 ∧ M.directResp_q31_a7 .obj2 ∧ M.directResp_q31_a7 .obj3

/-! ### Per-Article Core Doctrinal Theses (Questions 27–31) -/

/-- Doctrinal theses of `I-II.q27.a1`: Good is the proper cause of love; *bonum* and *pulchrum* are *idem re, differens ratione*. -/
def Thesis_I_II_q27_a1 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.appetitusEstVisPassiva ∧
  M.obiectumAmorisEstCausaMotus ∧
  M.bonumEstPropriaCausaAmoris ∧
  M.amorImportatConnaturalitatem ∧
  M.pulchrumQuietaturInAspectu ∧
  M.distinctioBonumPulchrum.idemRe ⟨"bonum"⟩ ⟨"pulchrum"⟩ ∧
  M.distinctioBonumPulchrum.differensRatione ⟨"bonum"⟩ ⟨"pulchrum"⟩ ∧
  ¬ M.malumPerSeEstCausaAmoris

/-- Doctrinal theses of `I-II.q27.a2`: Knowledge is a cause of love since good moves appetite only as apprehended. -/
def Thesis_I_II_q27_a2 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.bonumEstObiectumAppetitusUtApprehensum ∧
  M.cognitioEstCausaAmorisUtConditioObiecti ∧
  M.cognitioImperfectaSufficitAdAmorem ∧
  ¬ M.amorPraeceditOmnemCognitionem

/-- Doctrinal theses of `I-II.q27.a3`: Actual likeness causes *amor amicitiae*; potential likeness causes *amor concupiscentiae*. -/
def Thesis_I_II_q27_a3 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.similitudoProprieEstCausaAmoris ∧
  M.similitudoCausatAmorem .actualisFormae .amorAmicitiae ∧
  M.similitudoCausatAmorem .potentialisAdActum .amorConcupiscentiae ∧
  M.odiumInterSimilesPropterImpedimentumPerAccidens ∧
  ¬ M.similitudoPerSeCausatOdium

/-- Doctrinal theses of `I-II.q27.a4`: Every other passion presupposes love, though particular passions may cause particular loves. -/
def Thesis_I_II_q27_a4 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.omnisAliaPassioPraesupponitAmorem ∧
  M.aliquaPassioParticCausatAmoremParticularem ∧
  ¬ M.aliquaAliaPassioEstCausaUniversalisAmoris

/-- Doctrinal theses of `I-II.q28.a1`: Real union is caused effectively by love; affective union is formally love itself. -/
def Thesis_I_II_q28_a1 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.unioAmantisEtAmatiDuplex .unioRealis ∧
  M.unioAmantisEtAmatiDuplex .unioAffectus ∧
  M.unioRealisCausaturEffectiveAbAmore ∧
  M.unioAffectusEstFormaliterIpseAmor ∧
  M.apprehensioUnitatisPraeceditAmorem

/-- Doctrinal theses of `I-II.q28.a2`: Mutual indwelling occurs in both apprehensive and appetitive powers. -/
def Thesis_I_II_q28_a2 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.mutuaInhaesioSecundumApprehensionem ∧
  M.mutuaInhaesioSecundumAppetitum ∧
  M.scrutatioIntimorumAmati ∧
  M.redamatioMutuaInAmicitia ∧
  ¬ M.mutuaInhaesioEstTantumSuperficialis

/-- Doctrinal theses of `I-II.q28.a3`: Ecstasy is caused dispositively in apprehension, and directly in appetite (*simpliciter* in friendship, *secundum quid* in concupiscence). -/
def Thesis_I_II_q28_a3 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.extasisEstExtraSePoni ∧
  M.extasisApprehensivaDispositiveExAmore ∧
  M.extasisAppetitivaDirecteExAmore ∧
  M.extasisAmorisQual.simpliciter .amorAmicitiae ∧
  ¬ M.extasisAmorisQual.simpliciter .amorConcupiscentiae ∧
  M.extasisAmorisQual.secundumQuid .extrinsecumBonumSibi .amorConcupiscentiae

/-- Doctrinal theses of `I-II.q28.a4`: Zeal arises from intensity of love, taking distinct forms in concupiscence vs. friendship. -/
def Thesis_I_II_q28_a4 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.zelusExIntensioneAmoris ∧
  M.zelusConcupiscentiaeRepellitImpedimentum ∧
  M.zelusAmicitiaeProBonoAmiciEtDei ∧
  ¬ M.zelusSemperEstVitiumInvidiae

/-- Doctrinal theses of `I-II.q28.a5`: Love of fitting good formally perfects the lover and only wounds *per accidens* by bodily excess. -/
def Thesis_I_II_q28_a5 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.modalis.conveniens M.amorBoniConvenientisPerficitAmantem ∧
  M.amorBoniConvenientisPerficitAmantem ∧
  M.amorBoniNonConvenientisLaedit ∧
  M.amorLaeditMaterialiterPerExcessumOrgani ∧
  (∀ e : EffectusProximusAmoris, M.effectusProximusAmoris e) ∧
  ¬ M.amorBoniConvenientisFormaliterLaedit

/-- Doctrinal theses of `I-II.q28.a6`: Every agent acts for an end, which is the good loved; hence every action proceeds from love. -/
def Thesis_I_II_q28_a6 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.omneAgensAgitPropterFinem ∧
  M.finisEstBonumDesideratumEtAmatum ∧
  M.omneAgensAgitExAliquoAmore ∧
  ¬ M.aliquodAgensAgitSineOmniAmore

/-- Doctrinal theses of `I-II.q29.a1`: Evil as repugnant and destructive is the proper cause and object of hatred. -/
def Thesis_I_II_q29_a1 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.amorEstConsonantiaOdiumDissonantia ∧
  M.malumEstObiectumEtCausaOdii ∧
  ¬ M.bonumSubRationeBoniEstObiectumOdii

/-- Doctrinal theses of `I-II.q29.a2`: Every hatred is caused by love, because dissonance presupposes prior agreement. -/
def Thesis_I_II_q29_a2 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.repugnantiaExOppositioneAdConveniens ∧
  M.amorPriorEstOdio ∧
  M.omneOdiumExAmoreCausatur ∧
  ¬ M.odiumPraeceditOmnemAmorem

/-- Doctrinal theses of `I-II.q29.a3`: Love is *simpliciter* stronger than hatred, though hatred can feel stronger *quoad nos* or by unequal comparison. -/
def Thesis_I_II_q29_a3 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.effectusNonFortiorSuaCausa ∧
  M.amorSimpliciterFortiorOdio ∧
  M.recessusAMaloOrdinaturAdBonum ∧
  ¬ M.odiumFortiusAmoreQual.simpliciter () ∧
  M.odiumFortiusAmoreQual.secundumQuid .magisSensibileQuoadNos () ∧
  M.odiumFortiusAmoreQual.secundumQuid .comparatumAdMaioremAmorem ()

/-- Doctrinal theses of `I-II.q29.a4`: No one can hate himself *per se*, only *per accidens* by choosing apparent good or mistaking sense for *mens*. -/
def Thesis_I_II_q29_a4 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.nemoPerSeOditSeipsum ∧
  M.malumEstPraeterVoluntatem ∧
  M.homoMaximeEstMens ∧
  M.odiumSuiPerAccidens .bonumSecundumQuidMalumSimpliciter ∧
  M.odiumSuiPerAccidens .aestimatioNaturaeSensitivaeProMente

/-- Doctrinal theses of `I-II.q29.a5`: *Ens*, *verum*, and *bonum* are *idem re, differens ratione*; truth in general cannot be hated, only particular truth *per accidens*. -/
def Thesis_I_II_q29_a5 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.distinctioEnsVerumBonum.idemRe ⟨"ens"⟩ ⟨"bonum"⟩ ∧
  M.distinctioEnsVerumBonum.differensRatione ⟨"ens"⟩ ⟨"bonum"⟩ ∧
  M.distinctioEnsVerumBonum.idemRe ⟨"verum"⟩ ⟨"bonum"⟩ ∧
  M.distinctioEnsVerumBonum.differensRatione ⟨"verum"⟩ ⟨"bonum"⟩ ∧
  ¬ M.bonumUtBonumOdioHaberiPotest ∧
  ¬ M.ensEtVerumInUniversaliOdioHaberiPotest ∧
  (∀ w : ModusOdiiVeritatisParticularis, M.veritasParticularisOdibilis w)

/-- Doctrinal theses of `I-II.q29.a6`: Sensitive hatred attains common nature without universal abstraction; intellectual hatred attains both. -/
def Thesis_I_II_q29_a6 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  ¬ M.appetitusSensitivusAttingitIntentionemUniv ∧
  M.odiumSensitivumAttingitNaturamCommunem ∧
  M.odiumIntellectivumAttingitUtroqueModo ∧
  M.iraSemperAdSingulare

/-- Doctrinal theses of `I-II.q30.a1`: Concupiscence belongs properly to the concupiscible sensitive appetite of the composite. -/
def Thesis_I_II_q30_a1 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.concupiscentiaEstAppetitusDelectabilisSens ∧
  M.bonumSensibileEstBonumTotiusConiuncti ∧
  M.concupiscentiaProprieInAppetituSensitivo ∧
  ¬ M.concupiscentiaProprieEstInVoluntate

/-- Doctrinal theses of `I-II.q30.a2`: Concupiscence is a specific passion distinguished formally by the absence of the sensible good. -/
def Thesis_I_II_q30_a2 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.diversitasMaterialisFacitDiffNumero ∧
  M.diversitasActivaeVirtutisFacitDiffSpeciei ∧
  M.concupiscentiaEstPassioSpecialis ∧
  ¬ M.concupiscentiaNonDiffertSpecieAbAmoreEtDel

/-- Doctrinal theses of `I-II.q30.a3`: Some concupiscences are natural (common to animals) and others non-natural/rational (*cupiditas*, proper to humans). -/
def Thesis_I_II_q30_a3 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.concupiscentiaDistinguitur .naturalis ∧
  M.concupiscentiaDistinguitur .nonNaturalisCupiditas ∧
  M.concupiscentiaNaturalisCommunisAnimalibus ∧
  M.cupiditasNonNaturalisPropriaHominum

/-- Doctrinal theses of `I-II.q30.a4`: Natural concupiscence is finite in act (infinite only successively); non-natural concupiscence and desire of the end are infinite. -/
def Thesis_I_II_q30_a4 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  ¬ M.concupiscentiaNaturalisInfinitaInActu ∧
  M.concupiscentiaNaturalisInfinitaPerSuccession ∧
  M.concupiscentiaNonNaturalisInfinita ∧
  M.concupiscentiaFinisInfinita ∧
  M.concupiscentiaAdFinemFinita

/-- Doctrinal theses of `I-II.q31.a1`: Delight is a passion of the soul consisting in *factum esse* rather than imperfect becoming. -/
def Thesis_I_II_q31_a1 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.delectatioEstPassioAnimae ∧
  M.delectatioEstMotusExApprehensioneSensitiva ∧
  M.delectatioConsistitInFactumEsse ∧
  ¬ M.delectatioEstGeneratioImperfecta

/-- Doctrinal theses of `I-II.q31.a2`: Delight is not *per se* in time, only *per accidens* when the possessed good is mutable; immutable delight is wholly outside time. -/
def Thesis_I_II_q31_a2 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.tempusEstNumerusSuccessivorum ∧
  M.delectatioInBonoIntransmutabiliExtraTempus ∧
  ¬ M.delectatioInTemporeQual.simpliciter () ∧
  M.delectatioInTemporeQual.secundumQuid .perAccidensMutabileBonum ()

/-- Doctrinal theses of `I-II.q31.a3`: Joy (*gaudium*) is a species of delight following reason; delight extends wider than joy. -/
def Thesis_I_II_q31_a3 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.gaudiumEstSpeciesDelectationis ∧
  M.gaudiumConsequiturRationem ∧
  ¬ M.brutaHabentGaudium ∧
  M.delectatioEstInPlusQuamGaudium

/-- Doctrinal theses of `I-II.q31.a4`: Joy (intellectual delight) resides in the will as a simple movement without bodily transmutation. -/
def Thesis_I_II_q31_a4 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.gaudiumEstInAppetituIntellectivo ∧
  ¬ M.delectatioCorporalisInVoluntate ∧
  M.delectatioSensitivaCumTransmutationeCorp ∧
  M.delectatioIntellectivaSimplexMotusVoluntatis

/-- Doctrinal theses of `I-II.q31.a5`: Spiritual/intellectual pleasures are greater *simpliciter*; bodily pleasures are more vehement *quoad nos*. -/
def Thesis_I_II_q31_a5 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.delectatioSpiritualisIntimiorPerfectiorFirm ∧
  M.delectatioActionisIntellectivaeMaiorSensib ∧
  ¬ M.delectatioSpiritualisQual.simpliciter () ∧
  M.delectatioSpiritualisQual.secundumQuid .corporalisVehementiorQuoadNos ()

/-- Doctrinal theses of `I-II.q31.a6`: Touch affords greatest sensible pleasure by usefulness; sight by knowledge and as handmaid to intellect. -/
def Thesis_I_II_q31_a6 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.delectatioVisusMaximaRationeCognitionis ∧
  M.delectatioTactusMaximaRationeUtilitatis ∧
  M.delectatioTactusSimpliciterMaiorInfraSens ∧
  M.delectatioVisusPotiorUtDeservitIntellectui

/-- Doctrinal theses of `I-II.q31.a7`: Unnatural pleasures are against human nature *simpliciter* yet connatural *secundum quid* due to individual corruption. -/
def Thesis_I_II_q31_a7 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.naturaInHomineSecundumRationemEtCorpus ∧
  M.corruptioCorporisVelAnimaeCausatConnat ∧
  ¬ M.delectatioNonNaturalisQual.simpliciter () ∧
  M.delectatioNonNaturalisQual.secundumQuid .connaturalisHuicIndividuoExCorruptione ()

/-- Doctrinal theses of `I-II.q31.a8`: One pleasure is contrary to another when they rest in contrary termini. -/
def Thesis_I_II_q31_a8 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.delectatioProportionaturQuieti ∧
  M.duaeDelectationesContrariaeExContrTerminis ∧
  ¬ M.omnisDelectatioCaretContrario

/-- Core Thomistic theses of Question 27: *De causa amoris* (`I-II.q27.a1`–`a4`). -/
def CoreQ27_DeCausaAmoris (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  Thesis_I_II_q27_a1 M ∧
  Thesis_I_II_q27_a2 M ∧
  Thesis_I_II_q27_a3 M ∧
  Thesis_I_II_q27_a4 M

/-- Core Thomistic theses of Question 28: *De effectibus amoris* (`I-II.q28.a1`–`a6`). -/
def CoreQ28_DeEffectibusAmoris (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  Thesis_I_II_q28_a1 M ∧
  Thesis_I_II_q28_a2 M ∧
  Thesis_I_II_q28_a3 M ∧
  Thesis_I_II_q28_a4 M ∧
  Thesis_I_II_q28_a5 M ∧
  Thesis_I_II_q28_a6 M

/-- Core Thomistic theses of Question 29: *De odio* (`I-II.q29.a1`–`a6`). -/
def CoreQ29_DeOdio (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  Thesis_I_II_q29_a1 M ∧
  Thesis_I_II_q29_a2 M ∧
  Thesis_I_II_q29_a3 M ∧
  Thesis_I_II_q29_a4 M ∧
  Thesis_I_II_q29_a5 M ∧
  Thesis_I_II_q29_a6 M

/-- Core Thomistic theses of Question 30: *De concupiscentia* (`I-II.q30.a1`–`a4`). -/
def CoreQ30_DeConcupiscentia (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  Thesis_I_II_q30_a1 M ∧
  Thesis_I_II_q30_a2 M ∧
  Thesis_I_II_q30_a3 M ∧
  Thesis_I_II_q30_a4 M

/-- Core Thomistic theses of Question 31: *De delectatione* (`I-II.q31.a1`–`a8`). -/
def CoreQ31_DeDelectatione (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  Thesis_I_II_q31_a1 M ∧
  Thesis_I_II_q31_a2 M ∧
  Thesis_I_II_q31_a3 M ∧
  Thesis_I_II_q31_a4 M ∧
  Thesis_I_II_q31_a5 M ∧
  Thesis_I_II_q31_a6 M ∧
  Thesis_I_II_q31_a7 M ∧
  Thesis_I_II_q31_a8 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_II_Q27_Q31_DePassionibus`.
Conjoins the five active `ImplicitPremises` (`IP-0271`..`IP-0275`), full packet-faithful
*Disputatio* soundness (including all 8 non-bijective articles), and all core doctrinal
theses across all 28 articles of ST I-II, qq. 27–31, while keeping 13th-century
`PhysicalCosmology` modularly detached.
-/
def RespondeoBody (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ27_DeCausaAmoris M ∧
  CoreQ28_DeEffectibusAmoris M ∧
  CoreQ29_DeOdio M ∧
  CoreQ30_DeConcupiscentia M ∧
  CoreQ31_DeDelectatione M

/-! ## Question 27: De causa amoris (`I-II.q27.a1` – `I-II.q27.a4`) -/

/--
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Ratio", "PerSe", "PerAccidens"]
@english_summary "Because appetite is a passive faculty moved by its object (IP-0271), the good (what is connatural and proportionate) is the proper cause of love; pulchrum and bonum are identical in subject (idem re) and differ conceptually (differens ratione) via cognitive repose, while evil is never loved per se."
-/
theorem thm_I_II_q27_a1 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.appetitusEstVisPassiva ∧
    M.obiectumAmorisEstCausaMotus ∧
    M.bonumEstPropriaCausaAmoris ∧
    M.amorImportatConnaturalitatem ∧
    M.pulchrumQuietaturInAspectu ∧
    (M.distinctioBonumPulchrum.idemRe ⟨"bonum"⟩ ⟨"pulchrum"⟩ ∧
     M.distinctioBonumPulchrum.differensRatione ⟨"bonum"⟩ ⟨"pulchrum"⟩) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ¬ M.malumPerSeEstCausaAmoris ∧
    M.ip.ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris ∧
    M.hasDisputatioEdge .I_II_q27_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a1 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, hQ27, _, _, _, _⟩ := hB
  rcases hQ27.1 with ⟨hPass, hOb, hBon, hConn, hPul, hId, hDiff, hNoMal⟩
  have hBr := M.ip.bridge_ip_0271_pulchrum_et_similitudo hIP.1
  have hEdge := hDisp.2.1 .I_II_q27_a1
  exact ⟨hPass, hOb, hBon, hConn, hPul,
    hBr.1 M.distinctioBonumPulchrum ⟨"bonum"⟩ ⟨"pulchrum"⟩ hId hDiff,
    hBr.2, hNoMal, hIP.1,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q27.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Conveniens"]
@english_summary "Good moves the appetite only insofar as it is apprehended; therefore knowledge is a cause of love as condition of its object (IP-0271), and imperfect summary apprehension suffices to initiate love, refuting any love prior to all cognition."
-/
theorem thm_I_II_q27_a2 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.bonumEstObiectumAppetitusUtApprehensum ∧
    M.cognitioEstCausaAmorisUtConditioObiecti ∧
    M.cognitioImperfectaSufficitAdAmorem ∧
    ¬ M.amorPraeceditOmnemCognitionem ∧
    M.hasDisputatioEdge .I_II_q27_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ27, _, _, _, _⟩ := hB
  rcases hQ27.2.1 with ⟨hApp, hCog, hImp, hNoPrec⟩
  have hEdge := hDisp.2.1 .I_II_q27_a2
  exact ⟨hApp, hCog, hImp, hNoPrec,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q27.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Substantia", "PassioAnimae"]
@english_summary "Likeness causes amor amicitiae when two subjects share one form actually, and amor concupiscentiae when potency is likened to act (IP-0271); rivalry among likes arises per accidens when shared form hinders private gain. Non-bijective Disputatio: 4 OBJ, 3 RES (RES_1..3 -> OBJ_2..4), DirectResp: OBJ_1."
-/
theorem thm_I_II_q27_a3 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.similitudoProprieEstCausaAmoris ∧
    M.similitudoCausatAmorem .actualisFormae .amorAmicitiae ∧
    M.similitudoCausatAmorem .potentialisAdActum .amorConcupiscentiae ∧
    M.odiumInterSimilesPropterImpedimentumPerAccidens ∧
    ¬ M.similitudoPerSeCausatOdium ∧
    M.graph_I_II_q27_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q27_a3 ∧
    M.directResp_q27_a3 .obj1 ∧
    M.hasDirectRespNode .I_II_q27_a3 (.obj 1) ∧
    M.hasDisputatioEdge .I_II_q27_a3 ⟨1, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a3 ⟨2, .obj 3, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a3 ⟨3, .obj 4, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ27, _, _, _, _⟩ := hB
  rcases hQ27.2.2.1 with ⟨hSim, hAm, hCon, hPerAcc, hNoPerSe⟩
  rcases hDisp with ⟨_, hEdges, hDirect, hG27, hT27, hD27, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q27_a3 := by
    rw [hT27]
    exact disputatio_non_bijective_witnesses.1
  have hBij : M.graph_I_II_q27_a3.bijective = false := by
    rw [hG27]
    rfl
  exact ⟨hSim, hAm, hCon, hPerAcc, hNoPerSe, hBij, hNonSurj, hD27,
    (hDirect .I_II_q27_a3 (.obj 1)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q27_a3 ⟨1, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q27_a3 ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q27_a3 ⟨3, .obj 4, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q27.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens"]
@english_summary "Every other passion of the soul implies motion toward or rest in something and hence presupposes love (IP-0271); no other passion can universally cause all love, though particular passions may dispose toward particular loves."
-/
theorem thm_I_II_q27_a4 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.omnisAliaPassioPraesupponitAmorem ∧
    M.aliquaPassioParticCausatAmoremParticularem ∧
    ¬ M.aliquaAliaPassioEstCausaUniversalisAmoris ∧
    M.hasDisputatioEdge .I_II_q27_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q27_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ27, _, _, _, _⟩ := hB
  rcases hQ27.2.2.2 with ⟨hPres, hPart, hNoUniv⟩
  have hEdge := hDisp.2.1 .I_II_q27_a4
  exact ⟨hPres, hPart, hNoUniv,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 28: De effectibus amoris (`I-II.q28.a1` – `I-II.q28.a6`) -/

/--
@provenance st_id="I-II.q28.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens"]
@english_summary "Union of lover and beloved is twofold (IP-0272): affective union is formally love itself (alter ipse), whereas real union of presence is caused effectively by love, both presupposing an apprehension of oneness."
-/
theorem thm_I_II_q28_a1 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.unioAmantisEtAmatiDuplex .unioRealis ∧
    M.unioAmantisEtAmatiDuplex .unioAffectus ∧
    M.unioRealisCausaturEffectiveAbAmore ∧
    M.unioAffectusEstFormaliterIpseAmor ∧
    M.apprehensioUnitatisPraeceditAmorem ∧
    M.hasDisputatioEdge .I_II_q28_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ28, _, _, _⟩ := hB
  rcases hQ28.1 with ⟨hUR, hUA, hEff, hForm, hApp⟩
  have hEdge := hDisp.2.1 .I_II_q28_a1
  exact ⟨hUR, hUA, hEff, hForm, hApp,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q28.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Fruitio", "Conveniens"]
@english_summary "Mutual indwelling (mutua inhaesio) is an effect of love in both apprehensive and appetitive powers (IP-0272): the lover penetrates into the beloved's interiority and reciprocally exchanges affections in friendship."
-/
theorem thm_I_II_q28_a2 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.mutuaInhaesioSecundumApprehensionem ∧
    M.mutuaInhaesioSecundumAppetitum ∧
    M.scrutatioIntimorumAmati ∧
    M.redamatioMutuaInAmicitia ∧
    ¬ M.mutuaInhaesioEstTantumSuperficialis ∧
    M.hasDisputatioEdge .I_II_q28_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ28, _, _, _⟩ := hB
  rcases hQ28.2.1 with ⟨hApp, hAppt, hScr, hRed, hNoSup⟩
  have hEdge := hDisp.2.1 .I_II_q28_a2
  exact ⟨hApp, hAppt, hScr, hRed, hNoSup,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q28.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PassioAnimae", "Fruitio"]
@english_summary "Love causes cognitive ecstasy dispositively via intense meditation and appetitive ecstasy directly (IP-0272): amor amicitiae produces ecstasy simpliciter, whereas amor concupiscentiae does so not simpliciter but only secundum quid as seeking an extrinsic good for oneself."
-/
theorem thm_I_II_q28_a3 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.extasisEstExtraSePoni ∧
    M.extasisApprehensivaDispositiveExAmore ∧
    M.extasisAppetitivaDirecteExAmore ∧
    M.extasisAmorisQual.simpliciter .amorAmicitiae ∧
    (¬ M.extasisAmorisQual.simpliciter .amorConcupiscentiae ∧
     M.extasisAmorisQual.secundumQuid .extrinsecumBonumSibi .amorConcupiscentiae) ∧
    M.hasDisputatioEdge .I_II_q28_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a3 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ28, _, _, _⟩ := hB
  rcases hQ28.2.2.1 with ⟨hExt, hApp, hDir, hAmSimp, hConNoSimp, hConSec⟩
  have hBr := M.ip.bridge_ip_0272_extasis_et_conveniens hIP.2.1
  have hEdge := hDisp.2.1 .I_II_q28_a3
  exact ⟨hExt, hApp, hDir, hAmSimp,
    hBr.1 M.extasisAmorisQual .amorConcupiscentiae .extrinsecumBonumSibi hConNoSimp hConSec,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q28.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Virtus"]
@english_summary "Zeal arises from the intensity of love repelling whatever opposes the loved good (IP-0272): in concupiscence it excludes rivals to exclusive possession, while in friendship it defends the friend's good and God's honor."
-/
theorem thm_I_II_q28_a4 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.zelusExIntensioneAmoris ∧
    M.zelusConcupiscentiaeRepellitImpedimentum ∧
    M.zelusAmicitiaeProBonoAmiciEtDei ∧
    ¬ M.zelusSemperEstVitiumInvidiae ∧
    M.hasDisputatioEdge .I_II_q28_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ28, _, _, _⟩ := hB
  rcases hQ28.2.2.2.1 with ⟨hZel, hCon, hAm, hNoVit⟩
  have hEdge := hDisp.2.1 .I_II_q28_a4
  exact ⟨hZel, hCon, hAm, hNoVit,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q28.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Possibile", "PerAccidens", "Fruitio", "PassioAnimae"]
@english_summary "Formally, love of a fitting good (bonum conveniens) perfects rather than harms the lover (IP-0272), whereas unsuitable love deteriorates and excessive bodily change wounds materially per accidens; all four proximate effects (liquefactio, fruitio, languor, fervor) hold. Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q28_a5 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.modalis.possibile M.amorBoniConvenientisPerficitAmantem ∧
    M.amorBoniConvenientisPerficitAmantem ∧
    M.amorBoniNonConvenientisLaedit ∧
    M.amorLaeditMaterialiterPerExcessumOrgani ∧
    (∀ e : EffectusProximusAmoris, M.effectusProximusAmoris e) ∧
    ¬ M.amorBoniConvenientisFormaliterLaedit ∧
    M.graph_I_II_q28_a5.bijective = false ∧
    ¬ Function.Surjective M.target_q28_a5 ∧
    (M.directResp_q28_a5 .obj1 ∧ M.directResp_q28_a5 .obj2 ∧ M.directResp_q28_a5 .obj3) ∧
    (M.hasDirectRespNode .I_II_q28_a5 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q28_a5 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q28_a5 (.obj 3)) := by
  obtain ⟨hIP, hDisp, _, hQ28, _, _, _⟩ := hB
  rcases hQ28.2.2.2.2.1 with ⟨hConv, hPerf, hNonConv, hMat, hEff, hNoLaed⟩
  have hBr := M.ip.bridge_ip_0272_extasis_et_conveniens hIP.2.1
  rcases hDisp with ⟨_, _, hDirect, _, _, _, hG28, hT28, hD1, hD2, hD3, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q28_a5 := by
    rw [hT28]
    exact disputatio_non_bijective_witnesses.2.1
  have hBij : M.graph_I_II_q28_a5.bijective = false := by
    rw [hG28]
    rfl
  exact ⟨hBr.2 M.modalis M.amorBoniConvenientisPerficitAmantem hConv,
    hPerf, hNonConv, hMat, hEff, hNoLaed, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q28_a5 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q28_a5 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q28_a5 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q28.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "PassioAnimae", "Motus"]
@english_summary "Because every agent acts for an end and the end is a desired and loved good (IP-0272), every agent performs every action from love of some kind."
-/
theorem thm_I_II_q28_a6 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.omneAgensAgitPropterFinem ∧
    M.finisEstBonumDesideratumEtAmatum ∧
    M.omneAgensAgitExAliquoAmore ∧
    ¬ M.aliquodAgensAgitSineOmniAmore ∧
    M.hasDisputatioEdge .I_II_q28_a6 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a6 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q28_a6 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ28, _, _, _⟩ := hB
  rcases hQ28.2.2.2.2.2 with ⟨hFin, hBon, hExAm, hNoSine⟩
  have hEdge := hDisp.2.1 .I_II_q28_a6
  exact ⟨hFin, hBon, hExAm, hNoSine,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 29: De odio (`I-II.q29.a1` – `I-II.q29.a6`) -/

/--
@provenance st_id="I-II.q29.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Ratio", "PassioAnimae"]
@english_summary "As love is the harmony of appetite with apprehended suitability (good), hatred is dissonance from what is apprehended as repugnant and destructive (evil), making evil the proper cause and object of hatred (IP-0273). Non-bijective many-to-many Disputatio: RES_1 -> {OBJ_1, OBJ_2, OBJ_3}."
-/
theorem thm_I_II_q29_a1 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.amorEstConsonantiaOdiumDissonantia ∧
    M.malumEstObiectumEtCausaOdii ∧
    ¬ M.bonumSubRationeBoniEstObiectumOdii ∧
    M.graph_I_II_q29_a1.bijective = false ∧
    (M.rel_q29_a1 .res1 .obj1 ∧ M.rel_q29_a1 .res1 .obj2 ∧ M.rel_q29_a1 .res1 .obj3 ∧
     M.rel_q29_a1 .res2 .obj2 ∧ M.rel_q29_a1 .res3 .obj3) ∧
    M.hasDisputatioEdge .I_II_q29_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a1 ⟨1, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a1 ⟨1, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ29, _, _⟩ := hB
  rcases hQ29.1 with ⟨hCons, hMal, hNoBon⟩
  rcases hDisp with ⟨_, hEdges, _, _, _, _, _, _, _, _, _, hG29a1, hR29a1, _⟩
  have hBij : M.graph_I_II_q29_a1.bijective = false := by
    rw [hG29a1]
    rfl
  have hMany : M.rel_q29_a1 .res1 .obj1 ∧ M.rel_q29_a1 .res1 .obj2 ∧ M.rel_q29_a1 .res1 .obj3 ∧
      M.rel_q29_a1 .res2 .obj2 ∧ M.rel_q29_a1 .res3 .obj3 := by
    rw [hR29a1]
    exact disputatio_non_bijective_witnesses.2.2.2.1
  exact ⟨hCons, hMal, hNoBon, hBij, hMany,
    (hEdges .I_II_q29_a1 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q29_a1 ⟨1, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q29_a1 ⟨1, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q29.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "PassioAnimae"]
@english_summary "Because a thing is repugnant to another only as hindering or destroying what agrees with it (IP-0273), love is prior to hatred and every hatred is caused by love."
-/
theorem thm_I_II_q29_a2 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.repugnantiaExOppositioneAdConveniens ∧
    M.amorPriorEstOdio ∧
    M.omneOdiumExAmoreCausatur ∧
    ¬ M.odiumPraeceditOmnemAmorem ∧
    M.hasDisputatioEdge .I_II_q29_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ29, _, _⟩ := hB
  rcases hQ29.2.1 with ⟨hRep, hPrior, hCausa, hNoPrec⟩
  have hEdge := hDisp.2.1 .I_II_q29_a2
  exact ⟨hRep, hPrior, hCausa, hNoPrec,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q29.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "QuoadNos", "Motus"]
@english_summary "Love is simpliciter stronger than hatred because an effect cannot surpass its cause and motion toward the end exceeds turning from evil (IP-0273), though hatred can appear stronger quoad nos through keener sensory contrast or unequal comparison. Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1..2 -> OBJ_2..3), DirectResp: OBJ_1."
-/
theorem thm_I_II_q29_a3 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.effectusNonFortiorSuaCausa ∧
    M.amorSimpliciterFortiorOdio ∧
    M.recessusAMaloOrdinaturAdBonum ∧
    (¬ M.odiumFortiusAmoreQual.simpliciter () ∧
     M.odiumFortiusAmoreQual.secundumQuid .magisSensibileQuoadNos () ∧
     M.odiumFortiusAmoreQual.secundumQuid .comparatumAdMaioremAmorem ()) ∧
    M.graph_I_II_q29_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q29_a3 ∧
    M.directResp_q29_a3 .obj1 ∧
    M.hasDirectRespNode .I_II_q29_a3 (.obj 1) ∧
    M.hasDisputatioEdge .I_II_q29_a3 ⟨1, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a3 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ29, _, _⟩ := hB
  rcases hQ29.2.2.1 with ⟨hEff, hAmF, hRec, hNoSimp, hSec1, hSec2⟩
  have hBr := M.ip.bridge_ip_0273_ens_verum_bonum_et_odium hIP.2.2.1
  have hD1 := hBr.2 M.odiumFortiusAmoreQual () .magisSensibileQuoadNos hNoSimp hSec1
  rcases hDisp with ⟨_, hEdges, hDirect, _, _, _, _, _, _, _, _, _, _, hG29a3, hT29a3, hD29a3, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q29_a3 := by
    rw [hT29a3]
    exact disputatio_non_bijective_witnesses.2.2.1
  have hBij : M.graph_I_II_q29_a3.bijective = false := by
    rw [hG29a3]
    rfl
  exact ⟨hEff, hAmF, hRec, ⟨hD1.1, hD1.2, hSec2⟩, hBij, hNonSurj, hD29a3,
    (hDirect .I_II_q29_a3 (.obj 1)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q29_a3 ⟨1, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q29_a3 ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q29.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Properly (per se) no one can hate himself because evil is outside the scope of the will (IP-0273); self-hatred occurs only per accidens when willing a secundum quid good that is simpliciter evil or mistaking bodily nature for principal mens. Non-bijective Disputatio: 3 OBJ, 2 RES, DirectResp: OBJ_1."
-/
theorem thm_I_II_q29_a4 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.nemoPerSeOditSeipsum ∧
    M.malumEstPraeterVoluntatem ∧
    M.homoMaximeEstMens ∧
    M.odiumSuiPerAccidens .bonumSecundumQuidMalumSimpliciter ∧
    M.odiumSuiPerAccidens .aestimatioNaturaeSensitivaeProMente ∧
    M.graph_I_II_q29_a4.bijective = false ∧
    ¬ Function.Surjective M.target_q29_a4 ∧
    M.directResp_q29_a4 .obj1 ∧
    M.hasDirectRespNode .I_II_q29_a4 (.obj 1) ∧
    M.hasDisputatioEdge .I_II_q29_a4 ⟨1, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a4 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ29, _, _⟩ := hB
  rcases hQ29.2.2.2.1 with ⟨hNemo, hMal, hMens, hAcc1, hAcc2⟩
  rcases hDisp with ⟨_, hEdges, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, _, hG29a4, hT29a4, hD29a4, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q29_a4 := by
    rw [hT29a4]
    exact disputatio_non_bijective_witnesses.2.2.1
  have hBij : M.graph_I_II_q29_a4.bijective = false := by
    rw [hG29a4]
    rfl
  exact ⟨hNemo, hMal, hMens, hAcc1, hAcc2, hBij, hNonSurj, hD29a4,
    (hDirect .I_II_q29_a4 (.obj 1)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q29_a4 ⟨1, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q29_a4 ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q29.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Good, true, and being are idem re and differens ratione (IP-0273); neither good as such nor being/truth in general can be hated, though a particular truth may be hated per accidens when repugnant to an inordinate love. Non-bijective Disputatio: 3 OBJ, 2 RES, DirectResp: OBJ_1."
-/
theorem thm_I_II_q29_a5 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    (M.distinctioEnsVerumBonum.idemRe ⟨"ens"⟩ ⟨"bonum"⟩ ∧
     M.distinctioEnsVerumBonum.differensRatione ⟨"ens"⟩ ⟨"bonum"⟩) ∧
    (M.distinctioEnsVerumBonum.idemRe ⟨"verum"⟩ ⟨"bonum"⟩ ∧
     M.distinctioEnsVerumBonum.differensRatione ⟨"verum"⟩ ⟨"bonum"⟩) ∧
    ¬ M.bonumUtBonumOdioHaberiPotest ∧
    ¬ M.ensEtVerumInUniversaliOdioHaberiPotest ∧
    (∀ w : ModusOdiiVeritatisParticularis, M.veritasParticularisOdibilis w) ∧
    M.graph_I_II_q29_a5.bijective = false ∧
    ¬ Function.Surjective M.target_q29_a5 ∧
    M.directResp_q29_a5 .obj1 ∧
    M.hasDirectRespNode .I_II_q29_a5 (.obj 1) ∧
    M.hasDisputatioEdge .I_II_q29_a5 ⟨1, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a5 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ29, _, _⟩ := hB
  rcases hQ29.2.2.2.2.1 with ⟨hIdEB, hDiffEB, hIdVB, hDiffVB, hNoBon, hNoUniv, hPart⟩
  have hBr := M.ip.bridge_ip_0273_ens_verum_bonum_et_odium hIP.2.2.1
  rcases hDisp with ⟨_, hEdges, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hG29a5, hT29a5, hD29a5, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q29_a5 := by
    rw [hT29a5]
    exact disputatio_non_bijective_witnesses.2.2.1
  have hBij : M.graph_I_II_q29_a5.bijective = false := by
    rw [hG29a5]
    rfl
  exact ⟨hBr.1 M.distinctioEnsVerumBonum ⟨"ens"⟩ ⟨"bonum"⟩ hIdEB hDiffEB,
    hBr.1 M.distinctioEnsVerumBonum ⟨"verum"⟩ ⟨"bonum"⟩ hIdVB hDiffVB,
    hNoBon, hNoUniv, hPart, hBij, hNonSurj, hD29a5,
    (hDirect .I_II_q29_a5 (.obj 1)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q29_a5 ⟨1, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdges .I_II_q29_a5 ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q29.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Intentio", "PassioAnimae"]
@english_summary "Sensitive hatred cannot attain the abstract intention of universality, yet attains a hostile common nature (unlike anger, which targets singular acts), whereas intellectual hatred attains the universal in both ways (IP-0273). Non-bijective many-to-many Disputatio: RES_2 -> {OBJ_1, OBJ_2, OBJ_3}."
-/
theorem thm_I_II_q29_a6 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    ¬ M.appetitusSensitivusAttingitIntentionemUniv ∧
    M.odiumSensitivumAttingitNaturamCommunem ∧
    M.odiumIntellectivumAttingitUtroqueModo ∧
    M.iraSemperAdSingulare ∧
    M.graph_I_II_q29_a6.bijective = false ∧
    (M.rel_q29_a6 .res1 .obj1 ∧ M.rel_q29_a6 .res2 .obj1 ∧ M.rel_q29_a6 .res2 .obj2 ∧
     M.rel_q29_a6 .res2 .obj3 ∧ M.rel_q29_a6 .res3 .obj3) ∧
    M.hasDisputatioEdge .I_II_q29_a6 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a6 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q29_a6 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ29, _, _⟩ := hB
  rcases hQ29.2.2.2.2.2 with ⟨hNoInt, hComm, hIntel, hIra⟩
  rcases hDisp with ⟨_, hEdges, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hG29a6, hR29a6, _⟩
  have hBij : M.graph_I_II_q29_a6.bijective = false := by
    rw [hG29a6]
    rfl
  have hMany : M.rel_q29_a6 .res1 .obj1 ∧ M.rel_q29_a6 .res2 .obj1 ∧ M.rel_q29_a6 .res2 .obj2 ∧
      M.rel_q29_a6 .res2 .obj3 ∧ M.rel_q29_a6 .res3 .obj3 := by
    rw [hR29a6]
    exact disputatio_non_bijective_witnesses.2.2.2.2.1
  exact ⟨hNoInt, hComm, hIntel, hIra, hBij, hMany,
    (hEdges .I_II_q29_a6 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q29_a6 ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q29_a6 ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 30: De concupiscentia (`I-II.q30.a1` – `I-II.q30.a4`) -/

/--
@provenance st_id="I-II.q30.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Substantia", "Natura", "Ratio"]
@english_summary "Concupiscence is the craving for sensible pleasure belonging to the whole soul-body composite and thus resides properly in the concupiscible sensitive appetite rather than the will (IP-0274), preserving the non-univocal analogy of appetites and the composite-rational grade."
-/
theorem thm_I_II_q30_a1 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.concupiscentiaEstAppetitusDelectabilisSens ∧
    M.bonumSensibileEstBonumTotiusConiuncti ∧
    M.concupiscentiaProprieInAppetituSensitivo ∧
    ¬ M.concupiscentiaProprieEstInVoluntate ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    M.ip.ip_0274_concupiscentia_coniuncti_et_infinitas_rationis ∧
    M.hasDisputatioEdge .I_II_q30_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ30, _⟩ := hB
  rcases hQ30.1 with ⟨hApp, hConj, hSens, hNoVol⟩
  have hBr := M.ip.bridge_ip_0274_concupiscentia_et_analogia hIP.2.2.2.1
  have hEdge := hDisp.2.1 .I_II_q30_a1
  exact ⟨hApp, hConj, hSens, hNoVol, hBr.1, hBr.2, hIP.2.2.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q30.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Virtus"]
@english_summary "While material differences among pleasurable objects yield numerically distinct desires, formal diversity in motive power (absent vs. present sensible good) makes concupiscence a specific passion distinct from love and delight (IP-0274)."
-/
theorem thm_I_II_q30_a2 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.diversitasMaterialisFacitDiffNumero ∧
    M.diversitasActivaeVirtutisFacitDiffSpeciei ∧
    M.concupiscentiaEstPassioSpecialis ∧
    ¬ M.concupiscentiaNonDiffertSpecieAbAmoreEtDel ∧
    M.hasDisputatioEdge .I_II_q30_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a2 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ30, _⟩ := hB
  rcases hQ30.2.1 with ⟨hMat, hAct, hSpec, hNoSame⟩
  have hEdge := hDisp.2.1 .I_II_q30_a2
  exact ⟨hMat, hAct, hSpec, hNoSame,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q30.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Conveniens"]
@english_summary "Concupiscences divide into natural (directed to bodily necessities common to humans and beasts) and non-natural or cupidity (devised by human reason beyond natural necessity, IP-0274)."
-/
theorem thm_I_II_q30_a3 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.concupiscentiaDistinguitur .naturalis ∧
    M.concupiscentiaDistinguitur .nonNaturalisCupiditas ∧
    M.concupiscentiaNaturalisCommunisAnimalibus ∧
    M.cupiditasNonNaturalisPropriaHominum ∧
    M.hasDisputatioEdge .I_II_q30_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ30, _⟩ := hB
  rcases hQ30.2.2.1 with ⟨hNat, hCup, hComm, hProp⟩
  have hEdge := hDisp.2.1 .I_II_q30_a3
  exact ⟨hNat, hCup, hComm, hProp,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q30.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Natural concupiscence cannot be actually infinite, being only potentially infinite by succession, whereas non-natural cupidity following reason is altogether infinite; teleologically, desire for the end is infinite while desire for means is finite (IP-0274)."
-/
theorem thm_I_II_q30_a4 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    ¬ M.concupiscentiaNaturalisInfinitaInActu ∧
    M.concupiscentiaNaturalisInfinitaPerSuccession ∧
    M.concupiscentiaNonNaturalisInfinita ∧
    M.concupiscentiaFinisInfinita ∧
    M.concupiscentiaAdFinemFinita ∧
    M.hasDisputatioEdge .I_II_q30_a4 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a4 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q30_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ30, _⟩ := hB
  rcases hQ30.2.2.2 with ⟨hNoAct, hSucc, hNonNat, hFin, hAdFin⟩
  have hEdge := hDisp.2.1 .I_II_q30_a4
  exact ⟨hNoAct, hSucc, hNonNat, hFin, hAdFin,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 31: De delectatione (`I-II.q31.a1` – `I-II.q31.a8`) -/

/--
@provenance st_id="I-II.q31.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura", "Conveniens"]
@english_summary "Delight (delectatio) is a passion of the soul arising from sensible apprehension of a connatural good already attained, consisting in factum esse (actus perfecti) rather than imperfect generation (IP-0275)."
-/
theorem thm_I_II_q31_a1 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioEstPassioAnimae ∧
    M.delectatioEstMotusExApprehensioneSensitiva ∧
    M.delectatioConsistitInFactumEsse ∧
    ¬ M.delectatioEstGeneratioImperfecta ∧
    M.hasDisputatioEdge .I_II_q31_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.1 with ⟨hPas, hMot, hFact, hNoGen⟩
  have hEdge := hDisp.2.1 .I_II_q31_a1
  exact ⟨hPas, hMot, hFact, hNoGen,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q31.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Because time measures successive things, delight as actus perfecti is not per se in time (only per accidens when its object is mutable); delight in an immutable good (God, ActusPurus, IP-0275) is wholly outside time."
-/
theorem thm_I_II_q31_a2 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
    M.onto.esseIdemCumEssentia M.deus ∧
    ¬ M.onto.habetPotentiamPass M.deus ∧
    M.tempusEstNumerusSuccessivorum ∧
    M.delectatioInBonoIntransmutabiliExtraTempus ∧
    (¬ M.delectatioInTemporeQual.simpliciter () ∧
     M.delectatioInTemporeQual.secundumQuid .perAccidensMutabileBonum ()) ∧
    M.ip.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis ∧
    M.hasDisputatioEdge .I_II_q31_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a2 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.2.1 with ⟨hGD, hTemp, hExtra, hNoSimp, hSec⟩
  have hBr := M.ip.bridge_ip_0275_delectatio_et_actus_purus hIP.2.2.2.2
  have hGod := hBr.1 M.onto M.deus hGD
  have hEdge := hDisp.2.1 .I_II_q31_a2
  exact ⟨hGD, hGod.1, hGod.2.1, hTemp, hExtra,
    hBr.2 M.delectatioInTemporeQual () .perAccidensMutabileBonum hNoSimp hSec,
    hIP.2.2.2.2,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q31.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Natura", "PassioAnimae"]
@english_summary "Joy (gaudium) is a species of delight following reason and hence not ascribed to irrational animals, so delight (delectatio) extends more broadly than joy (IP-0275)."
-/
theorem thm_I_II_q31_a3 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.gaudiumEstSpeciesDelectationis ∧
    M.gaudiumConsequiturRationem ∧
    ¬ M.brutaHabentGaudium ∧
    M.delectatioEstInPlusQuamGaudium ∧
    M.hasDisputatioEdge .I_II_q31_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.2.2.1 with ⟨hSp, hRat, hNoBr, hPlus⟩
  have hEdge := hDisp.2.1 .I_II_q31_a3
  exact ⟨hSp, hRat, hNoBr, hPlus,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "PassioAnimae"]
@english_summary "Upon reason's apprehension, joy (intellectual delight) exists in the intellectual appetite (will) as a simple movement without bodily transmutation, whereas sensitive delight involves bodily change (IP-0275)."
-/
theorem thm_I_II_q31_a4 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.gaudiumEstInAppetituIntellectivo ∧
    ¬ M.delectatioCorporalisInVoluntate ∧
    M.delectatioSensitivaCumTransmutationeCorp ∧
    M.delectatioIntellectivaSimplexMotusVoluntatis ∧
    M.hasDisputatioEdge .I_II_q31_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.2.2.2.1 with ⟨hInVol, hNoCorp, hTrans, hSimp⟩
  have hEdge := hDisp.2.1 .I_II_q31_a4
  exact ⟨hInVol, hNoCorp, hTrans, hSimp,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q31.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "QuoadNos", "SecundumSe"]
@english_summary "Spiritual and intellectual pleasures are greater simpliciter than bodily pleasures in object, faculty, and intimate, simultaneous, incorruptible union (IP-0275), whereas bodily pleasures feel more vehement quoad nos as better known, accompanied by bodily change, and remedial against sorrow."
-/
theorem thm_I_II_q31_a5 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioSpiritualisIntimiorPerfectiorFirm ∧
    M.delectatioActionisIntellectivaeMaiorSensib ∧
    (¬ M.delectatioSpiritualisQual.simpliciter () ∧
     M.delectatioSpiritualisQual.secundumQuid .corporalisVehementiorQuoadNos ()) ∧
    M.hasDisputatioEdge .I_II_q31_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a5 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a5 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.2.2.2.2.1 with ⟨hInt, hAct, hNoSimp, hSec⟩
  have hBr := M.ip.bridge_ip_0275_delectatio_et_actus_purus hIP.2.2.2.2
  have hEdge := hDisp.2.1 .I_II_q31_a5
  exact ⟨hInt, hAct,
    hBr.2 M.delectatioSpiritualisQual () .corporalisVehementiorQuoadNos hNoSimp hSec,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q31.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Among the senses, sight affords greatest pleasure by way of knowledge and touch by way of usefulness to bodily preservation; within sensible pleasure simpliciter touch is greatest, though sight surpasses it insofar as serving intellect (IP-0275)."
-/
theorem thm_I_II_q31_a6 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioVisusMaximaRationeCognitionis ∧
    M.delectatioTactusMaximaRationeUtilitatis ∧
    M.delectatioTactusSimpliciterMaiorInfraSens ∧
    M.delectatioVisusPotiorUtDeservitIntellectui ∧
    M.hasDisputatioEdge .I_II_q31_a6 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a6 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a6 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.2.2.2.2.2.1 with ⟨hVis, hTac, hSimp, hPot⟩
  have hEdge := hDisp.2.1 .I_II_q31_a6
  exact ⟨hVis, hTac, hSimp, hPot,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q31.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Taking human nature rationally or animally, pleasures contrary to specific human nature are unnatural simpliciter yet become connatural secundum quid to a particular individual through bodily or psychic corruption (IP-0275). Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q31_a7 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.naturaInHomineSecundumRationemEtCorpus ∧
    M.corruptioCorporisVelAnimaeCausatConnat ∧
    (¬ M.delectatioNonNaturalisQual.simpliciter () ∧
     M.delectatioNonNaturalisQual.secundumQuid .connaturalisHuicIndividuoExCorruptione ()) ∧
    M.graph_I_II_q31_a7.bijective = false ∧
    ¬ Function.Surjective M.target_q31_a7 ∧
    (M.directResp_q31_a7 .obj1 ∧ M.directResp_q31_a7 .obj2 ∧ M.directResp_q31_a7 .obj3) ∧
    (M.hasDirectRespNode .I_II_q31_a7 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q31_a7 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q31_a7 (.obj 3)) := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.2.2.2.2.2.2.1 with ⟨hNat, hCorr, hNoSimp, hSec⟩
  have hBr := M.ip.bridge_ip_0275_delectatio_et_actus_purus hIP.2.2.2.2
  rcases hDisp with ⟨_, _, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hG31, hT31, hD1, hD2, hD3⟩
  have hNonSurj : ¬ Function.Surjective M.target_q31_a7 := by
    rw [hT31]
    exact disputatio_non_bijective_witnesses.2.1
  have hBij : M.graph_I_II_q31_a7.bijective = false := by
    rw [hG31]
    rfl
  exact ⟨hNat, hCorr,
    hBr.2 M.delectatioNonNaturalisQual () .connaturalisHuicIndividuoExCorruptione hNoSimp hSec,
    hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q31_a7 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q31_a7 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q31_a7 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q31.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "PassioAnimae"]
@english_summary "Because delight in the soul's affections corresponds to repose in natural bodies, one delight can be contrary to another insofar as they rest in contrary termini (IP-0275)."
-/
theorem thm_I_II_q31_a8 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioProportionaturQuieti ∧
    M.duaeDelectationesContrariaeExContrTerminis ∧
    ¬ M.omnisDelectatioCaretContrario ∧
    M.hasDisputatioEdge .I_II_q31_a8 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a8 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q31_a8 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ31⟩ := hB
  rcases hQ31.2.2.2.2.2.2.2 with ⟨hProp, hContr, hNoCare⟩
  have hEdge := hDisp.2.1 .I_II_q31_a8
  exact ⟨hProp, hContr, hNoCare,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Landmark Cluster & Physics-Invariance Theorems -/

/--
Aggregate certificate tying together all 28 article theorems and all 8 explicitly non-bijective
*Disputatio* resolutions across `I_II_Q27_Q31_DePassionibus`.
-/
theorem thm_cluster_all_28 (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.bonumEstPropriaCausaAmoris ∧
    M.cognitioEstCausaAmorisUtConditioObiecti ∧
    (M.similitudoCausatAmorem .actualisFormae .amorAmicitiae ∧
     M.graph_I_II_q27_a3.bijective = false) ∧
    M.omnisAliaPassioPraesupponitAmorem ∧
    M.unioAffectusEstFormaliterIpseAmor ∧
    M.mutuaInhaesioSecundumAppetitum ∧
    (M.extasisAmorisQual.simpliciter .amorAmicitiae ∧
     ¬ M.extasisAmorisQual.simpliciter .amorConcupiscentiae) ∧
    M.zelusExIntensioneAmoris ∧
    (M.amorBoniConvenientisPerficitAmantem ∧
     M.graph_I_II_q28_a5.bijective = false) ∧
    M.omneAgensAgitExAliquoAmore ∧
    (M.malumEstObiectumEtCausaOdii ∧
     M.graph_I_II_q29_a1.bijective = false) ∧
    M.omneOdiumExAmoreCausatur ∧
    (M.amorSimpliciterFortiorOdio ∧
     M.graph_I_II_q29_a3.bijective = false) ∧
    (M.nemoPerSeOditSeipsum ∧
     M.graph_I_II_q29_a4.bijective = false) ∧
    (¬ M.ensEtVerumInUniversaliOdioHaberiPotest ∧
     M.graph_I_II_q29_a5.bijective = false) ∧
    (M.odiumSensitivumAttingitNaturamCommunem ∧
     M.graph_I_II_q29_a6.bijective = false) ∧
    M.concupiscentiaProprieInAppetituSensitivo ∧
    M.concupiscentiaEstPassioSpecialis ∧
    M.cupiditasNonNaturalisPropriaHominum ∧
    (¬ M.concupiscentiaNaturalisInfinitaInActu ∧
     M.concupiscentiaNonNaturalisInfinita) ∧
    M.delectatioEstPassioAnimae ∧
    M.delectatioInBonoIntransmutabiliExtraTempus ∧
    M.gaudiumEstSpeciesDelectationis ∧
    M.gaudiumEstInAppetituIntellectivo ∧
    M.delectatioSpiritualisIntimiorPerfectiorFirm ∧
    M.delectatioTactusSimpliciterMaiorInfraSens ∧
    (M.corruptioCorporisVelAnimaeCausatConnat ∧
     M.graph_I_II_q31_a7.bijective = false) ∧
    M.duaeDelectationesContrariaeExContrTerminis :=
  ⟨(thm_I_II_q27_a1 M hB).2.2.1,
   (thm_I_II_q27_a2 M hB).2.1,
   ⟨(thm_I_II_q27_a3 M hB).2.1, (thm_I_II_q27_a3 M hB).2.2.2.2.2.1⟩,
   (thm_I_II_q27_a4 M hB).1,
   (thm_I_II_q28_a1 M hB).2.2.2.1,
   (thm_I_II_q28_a2 M hB).2.1,
   ⟨(thm_I_II_q28_a3 M hB).2.2.2.1, (thm_I_II_q28_a3 M hB).2.2.2.2.1.1⟩,
   (thm_I_II_q28_a4 M hB).1,
   ⟨(thm_I_II_q28_a5 M hB).2.1, (thm_I_II_q28_a5 M hB).2.2.2.2.2.2.1⟩,
   (thm_I_II_q28_a6 M hB).2.2.1,
   ⟨(thm_I_II_q29_a1 M hB).2.1, (thm_I_II_q29_a1 M hB).2.2.2.1⟩,
   (thm_I_II_q29_a2 M hB).2.2.1,
   ⟨(thm_I_II_q29_a3 M hB).2.1, (thm_I_II_q29_a3 M hB).2.2.2.2.1⟩,
   ⟨(thm_I_II_q29_a4 M hB).1, (thm_I_II_q29_a4 M hB).2.2.2.2.2.1⟩,
   ⟨(thm_I_II_q29_a5 M hB).2.2.2.1, (thm_I_II_q29_a5 M hB).2.2.2.2.2.1⟩,
   ⟨(thm_I_II_q29_a6 M hB).2.1, (thm_I_II_q29_a6 M hB).2.2.2.2.1⟩,
   (thm_I_II_q30_a1 M hB).2.2.1,
   (thm_I_II_q30_a2 M hB).2.2.1,
   (thm_I_II_q30_a3 M hB).2.2.2.1,
   ⟨(thm_I_II_q30_a4 M hB).1, (thm_I_II_q30_a4 M hB).2.2.1⟩,
   (thm_I_II_q31_a1 M hB).1,
   (thm_I_II_q31_a2 M hB).2.2.2.2.1,
   (thm_I_II_q31_a3 M hB).1,
   (thm_I_II_q31_a4 M hB).1,
   (thm_I_II_q31_a5 M hB).1,
   (thm_I_II_q31_a6 M hB).2.2.1,
   ⟨(thm_I_II_q31_a7 M hB).2.1, (thm_I_II_q31_a7 M hB).2.2.2.1⟩,
   (thm_I_II_q31_a8 M hB).2.1⟩

/--
Physics-invariance witness: core passion-psychology theorems across `I_II_Q27_Q31_DePassionibus`
remain valid even when 13th-century `PhysicalCosmology` is replaced by `ModernDetachedCosmology`.
-/
theorem passions_physics_invariant
    (Pphys : @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus ModernDetachedCosmology)
    (M : I_II_Q27_Q31_DePassionibusState) (hB : RespondeoBody M) :
    M.bonumEstPropriaCausaAmoris ∧
    M.amorSimpliciterFortiorOdio ∧
    M.delectatioSpiritualisIntimiorPerfectiorFirm ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus.ip_phys_0271_locus_naturalis_elementorum_et_complexio
        ModernDetachedCosmology Pphys := by
  refine ⟨(thm_I_II_q27_a1 M hB).2.2.1,
          (thm_I_II_q29_a3 M hB).2.1,
          (thm_I_II_q31_a5 M hB).1, ?_⟩
  intro h
  exact (@PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus.ip_phys_0271_iff_cosmologia
    ModernDetachedCosmology Pphys).mp h |>.1

end FormalSumma.Adjudicated.I_II_Q27_Q31_DePassionibus
