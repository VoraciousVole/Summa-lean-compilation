import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q37_Q41_DePassionibus

/-!
@provenance st_id="I-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "SecundumSe", "Ratio", "Essentia", "Esse", "Natura", "Intentio", "Voluntarium", "Possibile", "Accidens", "IdemRe", "DifferensRatione", "GradusEntis", "AnalogiaEntis", "GenusActus"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 37-41 (I_II_Q37_Q41_DePassionibus, 25 articles): Effects of Sorrow/Pain (q. 37), Remedies of Sorrow/Pain (q. 38), Goodness and Malice of Sorrow (q. 39), Hope and Despair (q. 40), and Fear in Itself (q. 41). Imports Kernel interfaces and ImplicitPremisesI_II_Q37_Q41_DePassionibus (IP-0371..IP-0375), explicitly models all 6 non-bijective Disputatio articles (I-II.q37.a3, I-II.q38.a3, I-II.q39.a1, I-II.q40.a6, I-II.q40.a7, I-II.q41.a3), and remains strictly invariant under 13th-century PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_II_Q37_Q41_DePassionibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q37_Q41_DePassionibus

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 25 articles in cluster `I_II_Q37_Q41_DePassionibus`. -/
inductive ArticulusCluster where
  | I_II_q37_a1 | I_II_q37_a2 | I_II_q37_a3 | I_II_q37_a4
  | I_II_q38_a1 | I_II_q38_a2 | I_II_q38_a3 | I_II_q38_a4 | I_II_q38_a5
  | I_II_q39_a1 | I_II_q39_a2 | I_II_q39_a3 | I_II_q39_a4
  | I_II_q40_a1 | I_II_q40_a2 | I_II_q40_a3 | I_II_q40_a4 | I_II_q40_a5 | I_II_q40_a6 | I_II_q40_a7 | I_II_q40_a8
  | I_II_q41_a1 | I_II_q41_a2 | I_II_q41_a3 | I_II_q41_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_II_q37_a1 => ⟨"I-II.q37.a1"⟩
  | .I_II_q37_a2 => ⟨"I-II.q37.a2"⟩
  | .I_II_q37_a3 => ⟨"I-II.q37.a3"⟩
  | .I_II_q37_a4 => ⟨"I-II.q37.a4"⟩
  | .I_II_q38_a1 => ⟨"I-II.q38.a1"⟩
  | .I_II_q38_a2 => ⟨"I-II.q38.a2"⟩
  | .I_II_q38_a3 => ⟨"I-II.q38.a3"⟩
  | .I_II_q38_a4 => ⟨"I-II.q38.a4"⟩
  | .I_II_q38_a5 => ⟨"I-II.q38.a5"⟩
  | .I_II_q39_a1 => ⟨"I-II.q39.a1"⟩
  | .I_II_q39_a2 => ⟨"I-II.q39.a2"⟩
  | .I_II_q39_a3 => ⟨"I-II.q39.a3"⟩
  | .I_II_q39_a4 => ⟨"I-II.q39.a4"⟩
  | .I_II_q40_a1 => ⟨"I-II.q40.a1"⟩
  | .I_II_q40_a2 => ⟨"I-II.q40.a2"⟩
  | .I_II_q40_a3 => ⟨"I-II.q40.a3"⟩
  | .I_II_q40_a4 => ⟨"I-II.q40.a4"⟩
  | .I_II_q40_a5 => ⟨"I-II.q40.a5"⟩
  | .I_II_q40_a6 => ⟨"I-II.q40.a6"⟩
  | .I_II_q40_a7 => ⟨"I-II.q40.a7"⟩
  | .I_II_q40_a8 => ⟨"I-II.q40.a8"⟩
  | .I_II_q41_a1 => ⟨"I-II.q41.a1"⟩
  | .I_II_q41_a2 => ⟨"I-II.q41.a2"⟩
  | .I_II_q41_a3 => ⟨"I-II.q41.a3"⟩
  | .I_II_q41_a4 => ⟨"I-II.q41.a4"⟩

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

/-! ### Explicit Finite Indices for All 6 Non-Bijective Disputatio Articles -/

/-- Three-objection index for non-bijective articles (`I-II.q37.a3`, `q38.a3`, `q39.a1`, `q40.a6`, `q40.a7`, `q41.a3`). -/
inductive Obj3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Empty reply index for non-bijective articles `I-II.q37.a3`, `I-II.q40.a7`, and `I-II.q41.a3` (`0 RES`; all 3 objections via `DirectResp`). -/
inductive Res0 where
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `I-II.q37.a3`, `I-II.q40.a7`, and `I-II.q41.a3` (`DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatioTarget_Res0 : Res0 → Obj3 :=
  fun r => nomatch r

/-- Single-reply index for non-bijective article `I-II.q39.a1` (`RES_1 -> OBJ_1`, `DirectResp: OBJ_2, OBJ_3`). -/
inductive Res1 where
  | res1
  deriving DecidableEq, Repr

/-- Canonical non-surjective reply map for `I-II.q39.a1` (`RES_1 -> OBJ_1`, `DirectResp: OBJ_2, OBJ_3`). -/
def disputatioTarget_I_II_q39_a1 : Res1 → Obj3
  | .res1 => .obj1

/-- Two-reply index for non-bijective articles `I-II.q38.a3` and `I-II.q40.a6`. -/
inductive Res2 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective reply map for `I-II.q38.a3` (`RES_1 -> OBJ_1`, `RES_2 -> OBJ_2`, `DirectResp: OBJ_3`). -/
def disputatioTarget_I_II_q38_a3 : Res2 → Obj3
  | .res1 => .obj1
  | .res2 => .obj2

/-- Canonical non-surjective reply map for `I-II.q40.a6` (`RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`, `DirectResp: OBJ_2`). -/
def disputatioTarget_I_II_q40_a6 : Res2 → Obj3
  | .res1 => .obj1
  | .res2 => .obj3

/-- Exact packet-grounded *Disputatio* signature for all 25 articles in `I_II_Q37_Q41_DePassionibus`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_II_q37_a1 => ⟨.I_II_q37_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q37_a2 => ⟨.I_II_q37_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q37_a3 => ⟨.I_II_q37_a3, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q37_a4 => ⟨.I_II_q37_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q38_a1 => ⟨.I_II_q38_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q38_a2 => ⟨.I_II_q38_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q38_a3 => ⟨.I_II_q38_a3, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], [.obj 3]⟩
  | .I_II_q38_a4 => ⟨.I_II_q38_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q38_a5 => ⟨.I_II_q38_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q39_a1 => ⟨.I_II_q39_a1, 3, 1, 1, false,
      [⟨1, .obj 1, .refutedPremise⟩], [.obj 2, .obj 3]⟩
  | .I_II_q39_a2 => ⟨.I_II_q39_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q39_a3 => ⟨.I_II_q39_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q39_a4 => ⟨.I_II_q39_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q40_a1 => ⟨.I_II_q40_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q40_a2 => ⟨.I_II_q40_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q40_a3 => ⟨.I_II_q40_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q40_a4 => ⟨.I_II_q40_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q40_a5 => ⟨.I_II_q40_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q40_a6 => ⟨.I_II_q40_a6, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 2]⟩
  | .I_II_q40_a7 => ⟨.I_II_q40_a7, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q40_a8 => ⟨.I_II_q40_a8, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q41_a1 => ⟨.I_II_q41_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q41_a2 => ⟨.I_II_q41_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q41_a3 => ⟨.I_II_q41_a3, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q41_a4 => ⟨.I_II_q41_a4, 5, 1, 5, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .refutedPremise⟩], []⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Qualification respects (`secundumQuid`) for whether pain deprives one of the power to learn (`ST I-II, q. 37, a. 1`). -/
inductive RespectusAddiscendi where
  | dolorSensibilisIntensusDistractione
  | tristitiaModerataPerAccidensAdiuvans
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for whether sorrow weakens activity (`ST I-II, q. 37, a. 3`). -/
inductive RespectusOperationisSubDolore where
  | operatioAlienaImpedita
  | operatioRepellensTristitiamIntensa
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for whether all sorrow is evil (`ST I-II, q. 39, a. 1`). -/
inductive RespectusMalitiaeTristitiae where
  | bonumExSuppositioneMaliPraesentis
  deriving DecidableEq, Repr

/-- Four formal conditions of the object of hope (`ST I-II, q. 40, a. 1`). -/
inductive ConditioObiectiSpei where
  | bonum
  | futurum
  | arduum
  | possibileAdipisci
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for natural fear (`ST I-II, q. 41, a. 3`). -/
inductive RespectusTimorisNaturalis where
  | inclinatioNaturaePerApprehensionem
  deriving DecidableEq, Repr

/-- Six Damascenian species of fear (`ST I-II, q. 41, a. 4`). -/
inductive SpeciesTimoris where
  | segnities
  | erubescentia
  | verecundia
  | admiratio
  | stupor
  | agonia
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemmas (All 6 `[NON-BIJ]` Articles) -/

/-- Structural witnesses certifying that all 6 `[NON-BIJ]` articles (`I-II.q37.a3`,
`I-II.q38.a3`, `I-II.q39.a1`, `I-II.q40.a6`, `I-II.q40.a7`, and `I-II.q41.a3`)
are strictly non-bijective *Disputatio* structures. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_Res0 ∧
    ¬ Function.Surjective disputatioTarget_I_II_q38_a3 ∧
    ¬ Function.Surjective disputatioTarget_I_II_q39_a1 ∧
    ¬ Function.Surjective disputatioTarget_I_II_q40_a6 ∧
    (disputatioOf .I_II_q37_a3).bijective = false ∧
    (disputatioOf .I_II_q38_a3).bijective = false ∧
    (disputatioOf .I_II_q39_a1).bijective = false ∧
    (disputatioOf .I_II_q40_a6).bijective = false ∧
    (disputatioOf .I_II_q40_a7).bijective = false ∧
    (disputatioOf .I_II_q41_a3).bijective = false := by
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · intro hSurj
    obtain ⟨r, _⟩ := hSurj .obj1
    nomatch r
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj3
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj2
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj2
    cases r <;> cases hr

/-! ## Open Canonical State Record (`I_II_Q37_Q41_DePassionibusState`) -/

/--
@provenance st_id="I-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Ratio", "Essentia", "Intentio", "Natura", "Possibile", "Voluntarium"]
@english_summary "Open canonical state record for ST I-II, qq. 37-41 (25 articles). All doctrinal assertions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_II_Q37_Q41_DePassionibusState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0371`..`IP-0375`)
  ip : ImplicitPremisesI_II_Q37_Q41_DePassionibus

  -- Core Kernel backbones
  modalis                      : OrdoModalis
  distinctioContemplatioEtRes  : DistinctioReEtRatione Ratio

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid` separations)
  dolorAufertAddiscendiQual    : QualifiedPred Unit RespectusAddiscendi
  dolorDebilitatOperQual       : QualifiedPred Unit RespectusOperationisSubDolore
  tristitiaEstMalumQual        : QualifiedPred Unit RespectusMalitiaeTristitiae
  timorNaturalisQual           : QualifiedPred Unit RespectusTimorisNaturalis

  -- Many-to-many *Disputatio* interface (explicitly retaining all 6 `[NON-BIJ]` articles)
  hasDisputatioEdge            : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode            : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts             : ArticulusCluster → Nat × Nat × Nat
  graph_I_II_q37_a3            : DisputatioSignature
  target_q37_a3                : Res0 → Obj3
  directResp_q37_a3            : Obj3 → Prop
  graph_I_II_q38_a3            : DisputatioSignature
  target_q38_a3                : Res2 → Obj3
  directResp_q38_a3            : Obj3 → Prop
  graph_I_II_q39_a1            : DisputatioSignature
  target_q39_a1                : Res1 → Obj3
  directResp_q39_a1            : Obj3 → Prop
  graph_I_II_q40_a6            : DisputatioSignature
  target_q40_a6                : Res2 → Obj3
  directResp_q40_a6            : Obj3 → Prop
  graph_I_II_q40_a7            : DisputatioSignature
  target_q40_a7                : Res0 → Obj3
  directResp_q40_a7            : Obj3 → Prop
  graph_I_II_q41_a3            : DisputatioSignature
  target_q41_a3                : Res0 → Obj3
  directResp_q41_a3            : Obj3 → Prop

  -- Question 37: De effectibus doloris seu tristitiae (`I-II.q37.a1`–`a4`)
  potentiaeRadicanturInUnaEssentia     : Prop
  intentioAnimaeMaximaAdUnum           : Prop
  dolorSensibilisImpeditAddiscerePerSe : Prop
  dolorSemperDestruitHabitumScientiae  : Prop

  effectusPassionumMetaphorice         : Prop
  aggravatioAnimiEffectusTristitiae    : Prop
  aggravatioCoinciditCumConstrictione  : Prop
  tristitiaDilatatAnimumPerSe          : Prop

  tristitiaConsumensImpeditOper        : Prop
  tristitiaAdRepellendumIntenditOper   : Prop
  dolorDebilitatOmnemOperationem       : Prop

  transmutatioCorporalisConformatur    : Prop
  passionesProsecutionisSecundumSpec   : Prop
  passionesFugaeContrariaeVitae        : Prop
  tristitiaMaximeNocetCorpori          : Prop
  gaudiumNocetCorporiPlusQuamTristitia : Prop

  -- Question 38: De remediis doloris seu tristitiae (`I-II.q38.a1`–`a5`)
  delectatioQuiesInConvenienti         : Prop
  tristitiaFatigatioExRepugnanti       : Prop
  omnisDelectatioMitigatTristitiam     : Prop
  solaDelectatioContrariaSpecieMitigat : Prop

  fletusDispergitIntentionemAdExt      : Prop
  operatioConveniensDispositioniDel    : Prop
  fletusNaturaliterMitigatTristitiam   : Prop
  fletusSemperAugetTristitiam          : Prop

  onusTristitiaeQuasiCompartitum       : Prop
  perceptioAmorisAmiciEstDelectabilis  : Prop
  compassioAmiciMitigatTristitiam      : Prop
  compassioAmiciAugetDoloremSimplic    : Prop

  contemplatioVeritatisMaximaDelect    : Prop
  redundantiaABSuperioribusAdInferiora : Prop
  contemplatioMitigatDolorem           : Prop
  contemplatioNihilMitigatDoloremCorp  : Prop

  reductioNaturaeAdDebitumStatum       : Prop
  somnusEtBalneaCausantDelectationem   : Prop
  somnusEtBalneaMitigantTristitiam     : Prop
  somnusEtBalneaNulloModoMitigant      : Prop

  -- Question 39: De bonitate et malitia tristitiae seu doloris (`I-II.q39.a1`–`a4`)
  tristitiaImpeditQuietemInBono        : Prop
  tristitiaBonaExSuppositioneMali      : Prop
  insensibilitasAdMalumEstPeior        : Prop
  omnisTristitiaEstMalumInConcreto     : Prop

  tristitiaRegulataRationeEtRectaVol   : Prop
  tristitiaPotestEsseBonumHonestum     : Prop
  tristitiaNumquamEstBonumHonestum     : Prop

  duplexMotusAppetitusExMaloPraesenti  : Prop
  tristitiaDuplicatMotivumFugae        : Prop
  tristitiaPotestEsseBonumUtile        : Prop
  tristitiaSemperEstInutilis            : Prop

  malumCulpaeMaiusQuamMalumPoenae      : Prop
  tristitiaDePeccatoSupponitRectamVol  : Prop
  dolorCorporisEstSummumMalum          : Prop

  -- Question 40: De spe et desperatione (`I-II.q40.a1`–`a8`)
  speciesPassionisExObiecto            : Prop
  obiectumSpeiHabetConditionem         : ConditioObiectiSpei → Prop
  spesDiffertSpecieADesiderio          : Prop
  spesEstIdemQuodDesiderium            : Prop

  spesImportatExtensionemAppetitus     : Prop
  spesEstInAppetituIrascibili          : Prop
  spesEstInViApprehensiva              : Prop

  brutaHabentSpemExInstinctuNaturali   : Prop
  instinctusBrutorumExIntellectuDivino : Prop
  brutaHabentSpemExDeliberationeRat    : Prop

  contrarietasDuplexAccessusEtObiecti  : Prop
  desperatioContrariaSpeiPerRecessum   : Prop
  timorContrariusSpeiExParteObiecti    : Prop
  possibileSpeiEstPossibilitasPotentiae : Prop
  desperatioNonContrariaturSpei        : Prop

  experientiaAugetPotentiamEtAestim    : Prop
  experientiaCausatSpem                : Prop
  inexperientiaCausatSpemPerAccidens   : Prop
  experientiaNumquamCausatSpem         : Prop

  iuvenesEtEbriosiAbundantSpe          : Prop
  inexperientiaEtVigorRemoventDiffic   : Prop
  iuvenesSemperDesperant               : Prop

  amorBoniSperatiPraeceditSpem         : Prop
  spesCausatAmoremAdiutoris            : Prop
  spesNulloModoCausatAmorem            : Prop

  spesPerSeConfertAdOperationem        : Prop
  spesIntenditOperationemArduoEtDelect : Prop
  spesImpeditPerAccidensExSecuritate   : Prop
  spesPerSeImpeditOperationem          : Prop

  -- Question 41: De timore secundum se (`I-II.q41.a1`–`a4`)
  timorEstPassioAnimae                 : Prop
  timorEstInAppetituIrascibili         : Prop
  timorFitPerPraesentiamApprehensionis : Prop
  timorNonEstPassioAnimae              : Prop

  timorEstSpecialisPassio              : Prop
  obiectumTimorisMalumFutDifficile     : Prop
  timorEstIdemQuodGenericaFuga         : Prop

  timorNaturalisExDesiderioEssendi     : Prop
  inanimataHabentTimorem               : Prop

  speciesTimorisConvenientes           : Prop
  speciesTimorisExObiecto              : SpeciesTimoris → Prop
  admiratioStimulatInquisitionem       : Prop
  stuporImpeditInquisitionem           : Prop
  speciesTimorisInconvenientes         : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0371`..`IP-0375`) are active. -/
def ImplicitPremisesActive (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.ip.ip_0371_essentia_una_intentio_et_transmutatio_corporalis ∧
  M.ip.ip_0372_remedium_delectationis_dispersio_et_redundantia ∧
  M.ip.ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae ∧
  M.ip.ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris ∧
  M.ip.ip_0375_timor_praesentia_apprehensionis_naturalis_et_species

/-- Many-to-many *Disputatio* soundness across all 25 articles, explicitly encoding all 6
non-bijective articles (`I-II.q37.a3`, `I-II.q38.a3`, `I-II.q39.a1`, `I-II.q40.a6`,
`I-II.q40.a7`, `I-II.q41.a3`). -/
def DisputatioWellFormed (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- [NON-BIJ 1] `I-II.q37.a3`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q37_a3 = disputatioOf .I_II_q37_a3 ∧
  M.target_q37_a3 = disputatioTarget_Res0 ∧
  M.directResp_q37_a3 .obj1 ∧ M.directResp_q37_a3 .obj2 ∧ M.directResp_q37_a3 .obj3 ∧
  -- [NON-BIJ 2] `I-II.q38.a3`: 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_1`, `RES_2->OBJ_2`), DirectResp: OBJ_3
  M.graph_I_II_q38_a3 = disputatioOf .I_II_q38_a3 ∧
  M.target_q38_a3 = disputatioTarget_I_II_q38_a3 ∧
  M.directResp_q38_a3 .obj3 ∧
  -- [NON-BIJ 3] `I-II.q39.a1`: 3 OBJ, 1 SC, 1 RES (`RES_1->OBJ_1`), DirectResp: OBJ_2, OBJ_3
  M.graph_I_II_q39_a1 = disputatioOf .I_II_q39_a1 ∧
  M.target_q39_a1 = disputatioTarget_I_II_q39_a1 ∧
  M.directResp_q39_a1 .obj2 ∧ M.directResp_q39_a1 .obj3 ∧
  -- [NON-BIJ 4] `I-II.q40.a6`: 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_1`, `RES_2->OBJ_3`), DirectResp: OBJ_2
  M.graph_I_II_q40_a6 = disputatioOf .I_II_q40_a6 ∧
  M.target_q40_a6 = disputatioTarget_I_II_q40_a6 ∧
  M.directResp_q40_a6 .obj2 ∧
  -- [NON-BIJ 5] `I-II.q40.a7`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q40_a7 = disputatioOf .I_II_q40_a7 ∧
  M.target_q40_a7 = disputatioTarget_Res0 ∧
  M.directResp_q40_a7 .obj1 ∧ M.directResp_q40_a7 .obj2 ∧ M.directResp_q40_a7 .obj3 ∧
  -- [NON-BIJ 6] `I-II.q41.a3`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q41_a3 = disputatioOf .I_II_q41_a3 ∧
  M.target_q41_a3 = disputatioTarget_Res0 ∧
  M.directResp_q41_a3 .obj1 ∧ M.directResp_q41_a3 .obj2 ∧ M.directResp_q41_a3 .obj3

/-! ### Per-Article Core Doctrinal Theses (Questions 37–41) -/

/-- Doctrinal theses of `I-II.q37.a1`: Intense sensible pain *per se* hinders learning via unity of soul essence/intention, without destroying the habit *simpliciter*. -/
def Thesis_I_II_q37_a1 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.potentiaeRadicanturInUnaEssentia ∧
  M.intentioAnimaeMaximaAdUnum ∧
  M.dolorSensibilisImpeditAddiscerePerSe ∧
  ¬ M.dolorAufertAddiscendiQual.simpliciter () ∧
  M.dolorAufertAddiscendiQual.secundumQuid .dolorSensibilisIntensusDistractione () ∧
  M.dolorAufertAddiscendiQual.secundumQuid .tristitiaModerataPerAccidensAdiuvans () ∧
  ¬ M.dolorSemperDestruitHabitumScientiae

/-- Doctrinal theses of `I-II.q37.a2`: Sorrow burdens/depresses the soul metaphorically (`aggravatio`), coinciding in appetite with contraction. -/
def Thesis_I_II_q37_a2 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.effectusPassionumMetaphorice ∧
  M.aggravatioAnimiEffectusTristitiae ∧
  M.aggravatioCoinciditCumConstrictione ∧
  ¬ M.tristitiaDilatatAnimumPerSe

/-- Doctrinal theses of `I-II.q37.a3`: Sorrow weakens unrelated operations when consuming, yet intensifies action aimed at repelling sorrow. -/
def Thesis_I_II_q37_a3 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.tristitiaConsumensImpeditOper ∧
  M.tristitiaAdRepellendumIntenditOper ∧
  ¬ M.dolorDebilitatOperQual.simpliciter () ∧
  M.dolorDebilitatOperQual.secundumQuid .operatioAlienaImpedita () ∧
  M.dolorDebilitatOperQual.secundumQuid .operatioRepellensTristitiamIntensa () ∧
  ¬ M.dolorDebilitatOmnemOperationem

/-- Doctrinal theses of `I-II.q37.a4`: Sorrow harms the body more than any other passion, opposing vital motion *secundum speciem* over a present evil. -/
def Thesis_I_II_q37_a4 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.transmutatioCorporalisConformatur ∧
  M.passionesProsecutionisSecundumSpec ∧
  M.passionesFugaeContrariaeVitae ∧
  M.tristitiaMaximeNocetCorpori ∧
  ¬ M.gaudiumNocetCorporiPlusQuamTristitia

/-- Doctrinal theses of `I-II.q38.a1`: Every pleasure is generically contrary to sorrow as appetitive repose vs. weariness, and thus assuages it. -/
def Thesis_I_II_q38_a1 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.delectatioQuiesInConvenienti ∧
  M.tristitiaFatigatioExRepugnanti ∧
  M.modalis.conveniens M.omnisDelectatioMitigatTristitiam ∧
  M.omnisDelectatioMitigatTristitiam ∧
  ¬ M.solaDelectatioContrariaSpecieMitigat

/-- Doctrinal theses of `I-II.q38.a2`: Tears and groans naturally assuage sorrow by dispersing *intentio* outward and fitting the sufferer's disposition. -/
def Thesis_I_II_q38_a2 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.fletusDispergitIntentionemAdExt ∧
  M.operatioConveniensDispositioniDel ∧
  M.fletusNaturaliterMitigatTristitiam ∧
  ¬ M.fletusSemperAugetTristitiam

/-- Doctrinal theses of `I-II.q38.a3`: Sympathy of friends assuages sorrow via imagined burden-sharing and chiefly the pleasure of being loved. -/
def Thesis_I_II_q38_a3 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.onusTristitiaeQuasiCompartitum ∧
  M.perceptioAmorisAmiciEstDelectabilis ∧
  M.compassioAmiciMitigatTristitiam ∧
  ¬ M.compassioAmiciAugetDoloremSimplic

/-- Doctrinal theses of `I-II.q38.a4`: Contemplation of truth yields supreme pleasure and assuages even bodily pain by *redundantia*. -/
def Thesis_I_II_q38_a4 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.contemplatioVeritatisMaximaDelect ∧
  M.redundantiaABSuperioribusAdInferiora ∧
  M.contemplatioMitigatDolorem ∧
  M.distinctioContemplatioEtRes.idemRe ⟨"contemplatio"⟩ ⟨"res_dolorosa"⟩ ∧
  M.distinctioContemplatioEtRes.differensRatione ⟨"contemplatio"⟩ ⟨"res_dolorosa"⟩ ∧
  ¬ M.contemplatioNihilMitigatDoloremCorp

/-- Doctrinal theses of `I-II.q38.a5`: Sleep and baths restore normal vital disposition and thereby generate assuaging pleasure. -/
def Thesis_I_II_q38_a5 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.reductioNaturaeAdDebitumStatum ∧
  M.somnusEtBalneaCausantDelectationem ∧
  M.somnusEtBalneaMitigantTristitiam ∧
  ¬ M.somnusEtBalneaNulloModoMitigant

/-- Doctrinal theses of `I-II.q39.a1`: Sorrow is evil *simpliciter*, yet good *ex suppositione* of a present evil to be detested. -/
def Thesis_I_II_q39_a1 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.tristitiaImpeditQuietemInBono ∧
  M.modalis.necessariumExSuppositione M.tristitiaBonaExSuppositioneMali ∧
  M.tristitiaBonaExSuppositioneMali ∧
  M.insensibilitasAdMalumEstPeior ∧
  M.tristitiaEstMalumQual.simpliciter () ∧
  M.tristitiaEstMalumQual.secundumQuid .bonumExSuppositioneMaliPraesentis () ∧
  ¬ M.omnisTristitiaEstMalumInConcreto

/-- Doctrinal theses of `I-II.q39.a2`: Sorrow regulated by right reason and a right will is a virtuous good (*bonum honestum*). -/
def Thesis_I_II_q39_a2 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.tristitiaRegulataRationeEtRectaVol ∧
  M.tristitiaPotestEsseBonumHonestum ∧
  ¬ M.tristitiaNumquamEstBonumHonestum

/-- Doctrinal theses of `I-II.q39.a3`: Sorrow over what ought to be avoided is a useful good (*bonum utile*) by doubling the motive of flight. -/
def Thesis_I_II_q39_a3 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.duplexMotusAppetitusExMaloPraesenti ∧
  M.tristitiaDuplicatMotivumFugae ∧
  M.tristitiaPotestEsseBonumUtile ∧
  ¬ M.tristitiaSemperEstInutilis

/-- Doctrinal theses of `I-II.q39.a4`: Bodily pain is not the greatest evil, because *malum culpae* harms the superior soul and destroys right will. -/
def Thesis_I_II_q39_a4 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.malumCulpaeMaiusQuamMalumPoenae ∧
  M.tristitiaDePeccatoSupponitRectamVol ∧
  ¬ M.dolorCorporisEstSummumMalum

/-- Doctrinal theses of `I-II.q40.a1`: Hope differs in species from desire by targeting a future good that is arduous and possible to attain. -/
def Thesis_I_II_q40_a1 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.speciesPassionisExObiecto ∧
  (∀ c : ConditioObiectiSpei, M.obiectumSpeiHabetConditionem c) ∧
  M.spesDiffertSpecieADesiderio ∧
  ¬ M.spesEstIdemQuodDesiderium

/-- Doctrinal theses of `I-II.q40.a2`: Hope resides in the appetitive power—specifically the irascible appetite—rather than the apprehensive power. -/
def Thesis_I_II_q40_a2 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.spesImportatExtensionemAppetitus ∧
  M.spesEstInAppetituIrascibili ∧
  ¬ M.spesEstInViApprehensiva

/-- Doctrinal theses of `I-II.q40.a3`: Brute animals have hope and despair via natural instinct ordered by the Separate Divine Intellect. -/
def Thesis_I_II_q40_a3 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.brutaHabentSpemExInstinctuNaturali ∧
  M.instinctusBrutorumExIntellectuDivino ∧
  ¬ M.brutaHabentSpemExDeliberationeRat

/-- Doctrinal theses of `I-II.q40.a4`: Despair is directly contrary to hope by *recessus* vs. *accessus* (while fear is contrary by object). -/
def Thesis_I_II_q40_a4 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.contrarietasDuplexAccessusEtObiecti ∧
  M.desperatioContrariaSpeiPerRecessum ∧
  M.timorContrariusSpeiExParteObiecti ∧
  M.modalis.necessariumAbsolute M.possibileSpeiEstPossibilitasPotentiae ∧
  M.possibileSpeiEstPossibilitasPotentiae ∧
  ¬ M.desperatioNonContrariaturSpei

/-- Doctrinal theses of `I-II.q40.a5`: Experience causes hope by empowering habit and shaping estimation of possibility (while inexperience can do so *per accidens*). -/
def Thesis_I_II_q40_a5 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.experientiaAugetPotentiamEtAestim ∧
  M.experientiaCausatSpem ∧
  M.inexperientiaCausatSpemPerAccidens ∧
  ¬ M.experientiaNumquamCausatSpem

/-- Doctrinal theses of `I-II.q40.a6`: Youth and drunkenness abound in hope by removing awareness of difficulty and boosting vigor. -/
def Thesis_I_II_q40_a6 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.iuvenesEtEbriosiAbundantSpe ∧
  M.inexperientiaEtVigorRemoventDiffic ∧
  ¬ M.iuvenesSemperDesperant

/-- Doctrinal theses of `I-II.q40.a7`: Hope presupposes love of the hoped-for good yet causes love of the helper who makes it possible. -/
def Thesis_I_II_q40_a7 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.amorBoniSperatiPraeceditSpem ∧
  M.spesCausatAmoremAdiutoris ∧
  ¬ M.spesNulloModoCausatAmorem

/-- Doctrinal theses of `I-II.q40.a8`: Hope *per se* helps and intensifies action via arduousness and pleasure, hindering only *per accidens* through excess security. -/
def Thesis_I_II_q40_a8 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.spesPerSeConfertAdOperationem ∧
  M.spesIntenditOperationemArduoEtDelect ∧
  M.spesImpeditPerAccidensExSecuritate ∧
  ¬ M.spesPerSeImpeditOperationem

/-- Doctrinal theses of `I-II.q41.a1`: Fear is genuinely a passion of the soul in the irascible sensitive appetite triggered by *animae praesentia*. -/
def Thesis_I_II_q41_a1 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.timorEstPassioAnimae ∧
  M.timorEstInAppetituIrascibili ∧
  M.timorFitPerPraesentiamApprehensionis ∧
  ¬ M.timorNonEstPassioAnimae

/-- Doctrinal theses of `I-II.q41.a2`: Fear is a special passion specified by a future evil that is arduous and hard to resist. -/
def Thesis_I_II_q41_a2 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.timorEstSpecialisPassio ∧
  M.obiectumTimorisMalumFutDifficile ∧
  ¬ M.timorEstIdemQuodGenericaFuga

/-- Doctrinal theses of `I-II.q41.a3`: Fear is natural *secundum quid* via natural inclination to preserve *esse* acting through apprehension, not in inanimate beings. -/
def Thesis_I_II_q41_a3 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.timorNaturalisExDesiderioEssendi ∧
  ¬ M.timorNaturalisQual.simpliciter () ∧
  M.timorNaturalisQual.secundumQuid .inclinatioNaturaePerApprehensionem () ∧
  ¬ M.inanimataHabentTimorem

/-- Doctrinal theses of `I-II.q41.a4`: Damascene's six species of fear are suitably assigned from the object, separating inquiry-prompting *admiratio* from paralyzing *stupor*. -/
def Thesis_I_II_q41_a4 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.speciesTimorisConvenientes ∧
  (∀ s : SpeciesTimoris, M.speciesTimorisExObiecto s) ∧
  M.admiratioStimulatInquisitionem ∧
  M.stuporImpeditInquisitionem ∧
  ¬ M.speciesTimorisInconvenientes

/-- Core Thomistic theses of Question 37: *De effectibus doloris seu tristitiae* (`I-II.q37.a1`–`a4`). -/
def CoreQ37_DeEffectibusDoloris (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  Thesis_I_II_q37_a1 M ∧
  Thesis_I_II_q37_a2 M ∧
  Thesis_I_II_q37_a3 M ∧
  Thesis_I_II_q37_a4 M

/-- Core Thomistic theses of Question 38: *De remediis doloris seu tristitiae* (`I-II.q38.a1`–`a5`). -/
def CoreQ38_DeRemediisDoloris (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  Thesis_I_II_q38_a1 M ∧
  Thesis_I_II_q38_a2 M ∧
  Thesis_I_II_q38_a3 M ∧
  Thesis_I_II_q38_a4 M ∧
  Thesis_I_II_q38_a5 M

/-- Core Thomistic theses of Question 39: *De bonitate et malitia tristitiae* (`I-II.q39.a1`–`a4`). -/
def CoreQ39_DeBonitateEtMalitiaTristitiae (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  Thesis_I_II_q39_a1 M ∧
  Thesis_I_II_q39_a2 M ∧
  Thesis_I_II_q39_a3 M ∧
  Thesis_I_II_q39_a4 M

/-- Core Thomistic theses of Question 40: *De spe et desperatione* (`I-II.q40.a1`–`a8`). -/
def CoreQ40_DeSpeEtDesperatione (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  Thesis_I_II_q40_a1 M ∧
  Thesis_I_II_q40_a2 M ∧
  Thesis_I_II_q40_a3 M ∧
  Thesis_I_II_q40_a4 M ∧
  Thesis_I_II_q40_a5 M ∧
  Thesis_I_II_q40_a6 M ∧
  Thesis_I_II_q40_a7 M ∧
  Thesis_I_II_q40_a8 M

/-- Core Thomistic theses of Question 41: *De timore secundum se* (`I-II.q41.a1`–`a4`). -/
def CoreQ41_DeTimore (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  Thesis_I_II_q41_a1 M ∧
  Thesis_I_II_q41_a2 M ∧
  Thesis_I_II_q41_a3 M ∧
  Thesis_I_II_q41_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_II_Q37_Q41_DePassionibus`.
Conjoins the five active `ImplicitPremises` (`IP-0371`..`IP-0375`), full packet-faithful
*Disputatio* soundness (including all 6 non-bijective articles), and all core doctrinal
theses across all 25 articles of ST I-II, qq. 37–41, while keeping 13th-century
`PhysicalCosmology` modularly detached.
-/
def RespondeoBody (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ37_DeEffectibusDoloris M ∧
  CoreQ38_DeRemediisDoloris M ∧
  CoreQ39_DeBonitateEtMalitiaTristitiae M ∧
  CoreQ40_DeSpeEtDesperatione M ∧
  CoreQ41_DeTimore M

/-! ## Question 37: De effectibus doloris seu tristitiae (`I-II.q37.a1` – `I-II.q37.a4`) -/

/--
@provenance st_id="I-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Essentia", "Intentio", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Because all soul powers are rooted in one essence allowing one primary intentio (IP-0371), intense sensible pain per se hinders learning, though pain does not simpliciter destroy the habit of science and moderate sorrow per accidens can aid discipline."
-/
theorem thm_I_II_q37_a1 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.potentiaeRadicanturInUnaEssentia ∧
    M.intentioAnimaeMaximaAdUnum ∧
    M.dolorSensibilisImpeditAddiscerePerSe ∧
    (¬ M.dolorAufertAddiscendiQual.simpliciter () ∧
     M.dolorAufertAddiscendiQual.secundumQuid .dolorSensibilisIntensusDistractione ()) ∧
    (¬ M.dolorAufertAddiscendiQual.simpliciter () ∧
     M.dolorAufertAddiscendiQual.secundumQuid .tristitiaModerataPerAccidensAdiuvans ()) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ¬ M.dolorSemperDestruitHabitumScientiae ∧
    M.ip.ip_0371_essentia_una_intentio_et_transmutatio_corporalis ∧
    M.hasDisputatioEdge .I_II_q37_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q37_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q37_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ37, _, _, _, _⟩ := hB
  rcases hQ37.1 with ⟨hRad, hInt, hImp, hNoSimp, hSec1, hSec2, hNoDest⟩
  have hBr := M.ip.bridge_ip_0371_intentio_et_transmutatio hIP.1
  have hEdge := hDisp.2.1 .I_II_q37_a1
  exact ⟨hRad, hInt, hImp,
    hBr.2 M.dolorAufertAddiscendiQual () .dolorSensibilisIntensusDistractione hNoSimp hSec1,
    hBr.2 M.dolorAufertAddiscendiQual () .tristitiaModerataPerAccidensAdiuvans hNoSimp hSec2,
    hBr.1, hNoDest, hIP.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q37.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio"]
@english_summary "Passion effects are named metaphorically from corporeal weights (IP-0371): sorrow burdens the soul (aggravatio animi) by hindering free appetitive expansion toward outward things, coinciding with contraction."
-/
theorem thm_I_II_q37_a2 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.effectusPassionumMetaphorice ∧
    M.aggravatioAnimiEffectusTristitiae ∧
    M.aggravatioCoinciditCumConstrictione ∧
    ¬ M.tristitiaDilatatAnimumPerSe ∧
    M.hasDisputatioEdge .I_II_q37_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q37_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q37_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ37, _, _, _, _⟩ := hB
  rcases hQ37.2.1 with ⟨hMet, hAgg, hCon, hNoDil⟩
  have hEdge := hDisp.2.1 .I_II_q37_a2
  exact ⟨hMet, hAgg, hCon, hNoDil,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q37.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Sorrow does not weaken all activity simpliciter (IP-0371): while consuming sorrow impedes extraneous operations, non-consuming sorrow intensifies actions aimed at expelling sorrow. Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q37_a3 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.tristitiaConsumensImpeditOper ∧
    M.tristitiaAdRepellendumIntenditOper ∧
    (¬ M.dolorDebilitatOperQual.simpliciter () ∧
     M.dolorDebilitatOperQual.secundumQuid .operatioAlienaImpedita ()) ∧
    (¬ M.dolorDebilitatOperQual.simpliciter () ∧
     M.dolorDebilitatOperQual.secundumQuid .operatioRepellensTristitiamIntensa ()) ∧
    ¬ M.dolorDebilitatOmnemOperationem ∧
    M.graph_I_II_q37_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q37_a3 ∧
    (M.directResp_q37_a3 .obj1 ∧ M.directResp_q37_a3 .obj2 ∧ M.directResp_q37_a3 .obj3) ∧
    (M.hasDirectRespNode .I_II_q37_a3 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q37_a3 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q37_a3 (.obj 3)) := by
  obtain ⟨hIP, hDisp, hQ37, _, _, _, _⟩ := hB
  rcases hQ37.2.2.1 with ⟨hCons, hRep, hNoSimp, hSec1, hSec2, hNoDeb⟩
  have hBr := M.ip.bridge_ip_0371_intentio_et_transmutatio hIP.1
  rcases hDisp with ⟨_, _, hDirect, hG37, hT37, hD1, hD2, hD3, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q37_a3 := by
    rw [hT37]
    exact disputatio_non_bijective_witnesses.1
  have hBij : M.graph_I_II_q37_a3.bijective = false := by
    rw [hG37]
    rfl
  exact ⟨hCons, hRep,
    hBr.2 M.dolorDebilitatOperQual () .operatioAlienaImpedita hNoSimp hSec1,
    hBr.2 M.dolorDebilitatOperQual () .operatioRepellensTristitiamIntensa hNoSimp hSec2,
    hNoDeb, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q37_a3 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q37_a3 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q37_a3 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q37.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe"]
@english_summary "Because bodily transmutation conforms to appetitive motion (IP-0371), pursuit passions harmonize with vital motion specifically and harm only by excess, whereas sorrow over a present evil opposes vital motion secundum speciem and is most harmful to the body."
-/
theorem thm_I_II_q37_a4 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.transmutatioCorporalisConformatur ∧
    M.passionesProsecutionisSecundumSpec ∧
    M.passionesFugaeContrariaeVitae ∧
    M.tristitiaMaximeNocetCorpori ∧
    ¬ M.gaudiumNocetCorporiPlusQuamTristitia ∧
    M.hasDisputatioEdge .I_II_q37_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q37_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q37_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ37, _, _, _, _⟩ := hB
  rcases hQ37.2.2.2 with ⟨hTrans, hPros, hFug, hMax, hNoGaud⟩
  have hEdge := hDisp.2.1 .I_II_q37_a4
  exact ⟨hTrans, hPros, hFug, hMax, hNoGaud,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 38: De remediis doloris seu tristitiae (`I-II.q38.a1` – `I-II.q38.a5`) -/

/--
@provenance st_id="I-II.q38.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Possibile", "PassioAnimae"]
@english_summary "Because pleasure is appetitive repose in a fitting good while sorrow is weariness from what is repugnant (IP-0372), every pleasure is generically contrary to every sorrow and assuages it."
-/
theorem thm_I_II_q38_a1 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioQuiesInConvenienti ∧
    M.tristitiaFatigatioExRepugnanti ∧
    M.modalis.possibile M.omnisDelectatioMitigatTristitiam ∧
    M.omnisDelectatioMitigatTristitiam ∧
    ¬ M.solaDelectatioContrariaSpecieMitigat ∧
    M.ip.ip_0372_remedium_delectationis_dispersio_et_redundantia ∧
    M.hasDisputatioEdge .I_II_q38_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ38, _, _, _⟩ := hB
  rcases hQ38.1 with ⟨hQuies, hFat, hConv, hMit, hNoSola⟩
  have hBr := M.ip.bridge_ip_0372_delectatio_et_redundantia hIP.2.1
  have hEdge := hDisp.2.1 .I_II_q38_a1
  exact ⟨hQuies, hFat, hBr.2 M.modalis M.omnisDelectatioMitigatTristitiam hConv,
    hMit, hNoSola, hIP.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q38.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Conveniens", "PassioAnimae"]
@english_summary "Tears and groans naturally assuage sorrow (IP-0372) both by dispersing enclosed intentio outward and because any operation suited to one's actual disposition is pleasurable."
-/
theorem thm_I_II_q38_a2 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.fletusDispergitIntentionemAdExt ∧
    M.operatioConveniensDispositioniDel ∧
    M.fletusNaturaliterMitigatTristitiam ∧
    ¬ M.fletusSemperAugetTristitiam ∧
    M.hasDisputatioEdge .I_II_q38_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a2 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ38, _, _, _⟩ := hB
  rcases hQ38.2.1 with ⟨hDispInt, hOpConv, hMit, hNoAug⟩
  have hEdge := hDisp.2.1 .I_II_q38_a2
  exact ⟨hDispInt, hOpConv, hMit, hNoAug,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q38.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "SecundumSe", "Ratio"]
@english_summary "The sympathy of friends assuages sorrow (IP-0372) through imagined shared burden-bearing and chiefly through the pleasure of perceiving oneself loved. Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1->OBJ_1, RES_2->OBJ_2), DirectResp: OBJ_3."
-/
theorem thm_I_II_q38_a3 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.onusTristitiaeQuasiCompartitum ∧
    M.perceptioAmorisAmiciEstDelectabilis ∧
    M.compassioAmiciMitigatTristitiam ∧
    ¬ M.compassioAmiciAugetDoloremSimplic ∧
    M.graph_I_II_q38_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q38_a3 ∧
    M.directResp_q38_a3 .obj3 ∧
    M.hasDirectRespNode .I_II_q38_a3 (.obj 3) ∧
    M.hasDisputatioEdge .I_II_q38_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a3 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ38, _, _, _⟩ := hB
  rcases hQ38.2.2.1 with ⟨hOnus, hPerc, hMit, hNoAug⟩
  rcases hDisp with ⟨_, hEdges, hDirect, _, _, _, _, _, hG38, hT38, hD38, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q38_a3 := by
    rw [hT38]
    exact disputatio_non_bijective_witnesses.2.1
  have hBij : M.graph_I_II_q38_a3.bijective = false := by
    rw [hG38]
    rfl
  exact ⟨hOnus, hPerc, hMit, hNoAug, hBij, hNonSurj, hD38,
    (hDirect .I_II_q38_a3 (.obj 3)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q38_a3 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q38_a3 ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q38.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Ratio", "PassioAnimae"]
@english_summary "Contemplation of truth yields the greatest pleasure and overflows (redundantia) from higher powers to sensitive appetite, assuaging even bodily pain (IP-0372), while distinguishing pleasure ex parte speculationis from sorrow ex parte rei."
-/
theorem thm_I_II_q38_a4 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.contemplatioVeritatisMaximaDelect ∧
    M.redundantiaABSuperioribusAdInferiora ∧
    M.contemplatioMitigatDolorem ∧
    (M.distinctioContemplatioEtRes.idemRe ⟨"contemplatio"⟩ ⟨"res_dolorosa"⟩ ∧
     M.distinctioContemplatioEtRes.differensRatione ⟨"contemplatio"⟩ ⟨"res_dolorosa"⟩) ∧
    ¬ M.contemplatioNihilMitigatDoloremCorp ∧
    M.hasDisputatioEdge .I_II_q38_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ38, _, _, _⟩ := hB
  rcases hQ38.2.2.2.1 with ⟨hMax, hRed, hMit, hId, hDiff, hNoMit⟩
  have hBr := M.ip.bridge_ip_0372_delectatio_et_redundantia hIP.2.1
  have hEdge := hDisp.2.1 .I_II_q38_a4
  exact ⟨hMax, hRed, hMit,
    hBr.1 M.distinctioContemplatioEtRes ⟨"contemplatio"⟩ ⟨"res_dolorosa"⟩ hId hDiff,
    hNoMit,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q38.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "PassioAnimae", "Conveniens"]
@english_summary "Because sorrow is specifically repugnant to vital bodily motion, remedies like sleep and baths restore bodily nature to its normal vital state and generate felt pleasure that assuages sorrow (IP-0372)."
-/
theorem thm_I_II_q38_a5 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.reductioNaturaeAdDebitumStatum ∧
    M.somnusEtBalneaCausantDelectationem ∧
    M.somnusEtBalneaMitigantTristitiam ∧
    ¬ M.somnusEtBalneaNulloModoMitigant ∧
    M.hasDisputatioEdge .I_II_q38_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a5 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q38_a5 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ38, _, _, _⟩ := hB
  rcases hQ38.2.2.2.2 with ⟨hRed, hCaus, hMit, hNoMit⟩
  have hEdge := hDisp.2.1 .I_II_q38_a5
  exact ⟨hRed, hCaus, hMit, hNoMit,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 39: De bonitate et malitia tristitiae seu doloris (`I-II.q39.a1` – `I-II.q39.a4`) -/

/--
@provenance st_id="I-II.q39.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumSe", "SecundumQuid", "Possibile"]
@english_summary "Considered simpliciter and secundum se, every sorrow is an evil impeding rest in good (IP-0373); yet ex suppositione of a present evil, sorrow is good, whereas insensibility is worse. Non-bijective Disputatio: 3 OBJ, 1 RES (RES_1->OBJ_1), DirectResp: OBJ_2, OBJ_3."
-/
theorem thm_I_II_q39_a1 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.tristitiaImpeditQuietemInBono ∧
    M.modalis.possibile M.tristitiaBonaExSuppositioneMali ∧
    M.tristitiaBonaExSuppositioneMali ∧
    M.insensibilitasAdMalumEstPeior ∧
    (M.tristitiaEstMalumQual.simpliciter () ∧
     M.tristitiaEstMalumQual.secundumQuid .bonumExSuppositioneMaliPraesentis ()) ∧
    ¬ M.omnisTristitiaEstMalumInConcreto ∧
    M.ip.ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae ∧
    M.graph_I_II_q39_a1.bijective = false ∧
    ¬ Function.Surjective M.target_q39_a1 ∧
    (M.directResp_q39_a1 .obj2 ∧ M.directResp_q39_a1 .obj3) ∧
    (M.hasDirectRespNode .I_II_q39_a1 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q39_a1 (.obj 3)) ∧
    M.hasDisputatioEdge .I_II_q39_a1 ⟨1, .obj 1, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.1 with ⟨hImp, hSupp, hBona, hInsens, hSimp, hSec, hNoConc⟩
  have hBr := M.ip.bridge_ip_0373_suppositio_et_culpa hIP.2.2.1
  rcases hDisp with ⟨_, hEdges, hDirect, _, _, _, _, _, _, _, _, hG39, hT39, hD2, hD3, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q39_a1 := by
    rw [hT39]
    exact disputatio_non_bijective_witnesses.2.2.1
  have hBij : M.graph_I_II_q39_a1.bijective = false := by
    rw [hG39]
    rfl
  exact ⟨hImp, hBr.1 M.modalis M.tristitiaBonaExSuppositioneMali hSupp,
    hBona, hInsens, ⟨hSimp, hSec⟩, hNoConc, hIP.2.2.1, hBij, hNonSurj, ⟨hD2, hD3⟩,
    ⟨(hDirect .I_II_q39_a1 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q39_a1 (.obj 3)).mpr (by simp [disputatioOf])⟩,
    (hEdges .I_II_q39_a1 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q39.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "PassioAnimae"]
@english_summary "Insofar as sorrow is good on supposition of a detestable evil, it can be a virtuous good (bonum honestum) when regulated by reason and a right will (IP-0373), distinguishing deliberate moral order (actusHumanus) from mere indeliberate movement."
-/
theorem thm_I_II_q39_a2 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.tristitiaRegulataRationeEtRectaVol ∧
    M.tristitiaPotestEsseBonumHonestum ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ¬ M.tristitiaNumquamEstBonumHonestum ∧
    M.hasDisputatioEdge .I_II_q39_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q39_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q39_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.1 with ⟨hReg, hHon, hNoHon⟩
  have hBr := M.ip.bridge_ip_0373_suppositio_et_culpa hIP.2.2.1
  have hEdge := hDisp.2.1 .I_II_q39_a2
  exact ⟨hReg, hHon, hBr.2, hNoHon,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q39.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio"]
@english_summary "From a present evil ensues a twofold appetitive movement: sorrow over what ought to be avoided is a useful good (bonum utile) because it doubles the motive of flight (IP-0373)."
-/
theorem thm_I_II_q39_a3 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.duplexMotusAppetitusExMaloPraesenti ∧
    M.tristitiaDuplicatMotivumFugae ∧
    M.tristitiaPotestEsseBonumUtile ∧
    ¬ M.tristitiaSemperEstInutilis ∧
    M.hasDisputatioEdge .I_II_q39_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q39_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q39_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.1 with ⟨hDup, hMot, hUtil, hNoUtil⟩
  have hEdge := hDisp.2.1 .I_II_q39_a3
  exact ⟨hDup, hMot, hUtil, hNoUtil,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q39.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "Voluntarium"]
@english_summary "Neither bodily pain nor any sorrow can be humanity's greatest evil (IP-0373), because malum culpae harms the superior soul and destroys the true judgment and right order of will still present in sorrow."
-/
theorem thm_I_II_q39_a4 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.malumCulpaeMaiusQuamMalumPoenae ∧
    M.tristitiaDePeccatoSupponitRectamVol ∧
    ¬ M.dolorCorporisEstSummumMalum ∧
    M.hasDisputatioEdge .I_II_q39_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q39_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q39_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.2 with ⟨hCulpa, hRect, hNoSum⟩
  have hEdge := hDisp.2.1 .I_II_q39_a4
  exact ⟨hCulpa, hRect, hNoSum,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 40: De spe et desperatione (`I-II.q40.a1` – `I-II.q40.a8`) -/

/--
@provenance st_id="I-II.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Possibile", "Ratio"]
@english_summary "Because passion species derive from their objects (IP-0374), hope differs specifically from desire/cupidity by targeting a good that is future, arduous, and possible to attain."
-/
theorem thm_I_II_q40_a1 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.speciesPassionisExObiecto ∧
    (∀ c : ConditioObiectiSpei, M.obiectumSpeiHabetConditionem c) ∧
    M.spesDiffertSpecieADesiderio ∧
    ¬ M.spesEstIdemQuodDesiderium ∧
    M.ip.ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris ∧
    M.hasDisputatioEdge .I_II_q40_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a1 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.1 with ⟨hSpec, hCond, hDiff, hNoId⟩
  have hEdge := hDisp.2.1 .I_II_q40_a1
  exact ⟨hSpec, hCond, hDiff, hNoId, hIP.2.2.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q40.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus"]
@english_summary "Because hope denotes an appetitive stretching out (extensio) toward an arduous good (IP-0374), it resides in the appetitive power—specifically the irascible appetite—not in the apprehensive faculty."
-/
theorem thm_I_II_q40_a2 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.spesImportatExtensionemAppetitus ∧
    M.spesEstInAppetituIrascibili ∧
    ¬ M.spesEstInViApprehensiva ∧
    M.hasDisputatioEdge .I_II_q40_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.1 with ⟨hExt, hIrasc, hNoApp⟩
  have hEdge := hDisp.2.1 .I_II_q40_a2
  exact ⟨hExt, hIrasc, hNoApp,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q40.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "PassioAnimae", "Motus"]
@english_summary "Brute animals (distinct in GradusEntis from rational composites) possess hope and despair via natural instinct ordered by the Separate Divine Intellect (IP-0374), not via rational deliberation."
-/
theorem thm_I_II_q40_a3 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.brutaHabentSpemExInstinctuNaturali ∧
    M.instinctusBrutorumExIntellectuDivino ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    ¬ M.brutaHabentSpemExDeliberationeRat ∧
    M.hasDisputatioEdge .I_II_q40_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.1 with ⟨hBrut, hDiv, hNoDel⟩
  have hBr := M.ip.bridge_ip_0374_spes_possibile_et_gradus hIP.2.2.2.1
  have hEdge := hDisp.2.1 .I_II_q40_a3
  exact ⟨hBrut, hDiv, hBr.1, hNoDel,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Possibile", "PassioAnimae", "Motus"]
@english_summary "Despair is contrary to hope by accessus vs. recessus from the same arduous future good judged impossible in potency-ordered possibility (IP-0374), while fear is contrary to hope by object."
-/
theorem thm_I_II_q40_a4 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.contrarietasDuplexAccessusEtObiecti ∧
    M.desperatioContrariaSpeiPerRecessum ∧
    M.timorContrariusSpeiExParteObiecti ∧
    M.modalis.possibile M.possibileSpeiEstPossibilitasPotentiae ∧
    M.possibileSpeiEstPossibilitasPotentiae ∧
    ¬ M.desperatioNonContrariaturSpei ∧
    M.hasDisputatioEdge .I_II_q40_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a4 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.2.1 with ⟨hDup, hDesp, hTim, hAbs, hPot, hNoDesp⟩
  have hBr := M.ip.bridge_ip_0374_spes_possibile_et_gradus hIP.2.2.2.1
  have hEdge := hDisp.2.1 .I_II_q40_a4
  exact ⟨hDup, hDesp, hTim, hBr.2 M.modalis M.possibileSpeiEstPossibilitasPotentiae hAbs,
    hPot, hNoDesp,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q40.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Possibile", "PerAccidens", "PassioAnimae"]
@english_summary "Experience causes hope both by empowering operative habit and by shaping estimation of possibility (IP-0374), whereas inexperience can cause hope per accidens by hiding difficulty."
-/
theorem thm_I_II_q40_a5 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.experientiaAugetPotentiamEtAestim ∧
    M.experientiaCausatSpem ∧
    M.inexperientiaCausatSpemPerAccidens ∧
    ¬ M.experientiaNumquamCausatSpem ∧
    M.hasDisputatioEdge .I_II_q40_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a5 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a5 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.2.2.1 with ⟨hAug, hCaus, hInexp, hNoCaus⟩
  have hEdge := hDisp.2.1 .I_II_q40_a5
  exact ⟨hAug, hCaus, hInexp, hNoCaus,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q40.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Possibile"]
@english_summary "Hope abounds in the young and in drunkards because inexperience and heightened vigor remove awareness of difficulty (IP-0374). Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1->OBJ_1, RES_2->OBJ_3), DirectResp: OBJ_2."
-/
theorem thm_I_II_q40_a6 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.iuvenesEtEbriosiAbundantSpe ∧
    M.inexperientiaEtVigorRemoventDiffic ∧
    ¬ M.iuvenesSemperDesperant ∧
    M.graph_I_II_q40_a6.bijective = false ∧
    ¬ Function.Surjective M.target_q40_a6 ∧
    M.directResp_q40_a6 .obj2 ∧
    M.hasDirectRespNode .I_II_q40_a6 (.obj 2) ∧
    M.hasDisputatioEdge .I_II_q40_a6 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a6 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.2.2.2.1 with ⟨hAbund, hInexp, hNoDesp⟩
  rcases hDisp with ⟨_, hEdges, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, hG40a6, hT40a6, hD40a6, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q40_a6 := by
    rw [hT40a6]
    exact disputatio_non_bijective_witnesses.2.2.2.1
  have hBij : M.graph_I_II_q40_a6.bijective = false := by
    rw [hG40a6]
    rfl
  exact ⟨hAbund, hInexp, hNoDesp, hBij, hNonSurj, hD40a6,
    (hDirect .I_II_q40_a6 (.obj 2)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q40_a6 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q40_a6 ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q40.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Possibile"]
@english_summary "Hope presupposes love of the hoped-for good yet causes love of the helper who makes the good possible (IP-0374). Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q40_a7 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.amorBoniSperatiPraeceditSpem ∧
    M.spesCausatAmoremAdiutoris ∧
    ¬ M.spesNulloModoCausatAmorem ∧
    M.graph_I_II_q40_a7.bijective = false ∧
    ¬ Function.Surjective M.target_q40_a7 ∧
    (M.directResp_q40_a7 .obj1 ∧ M.directResp_q40_a7 .obj2 ∧ M.directResp_q40_a7 .obj3) ∧
    (M.hasDirectRespNode .I_II_q40_a7 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q40_a7 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q40_a7 (.obj 3)) := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.2.2.2.2.1 with ⟨hPrec, hCaus, hNoCaus⟩
  rcases hDisp with ⟨_, _, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hG40a7, hT40a7, hD1, hD2, hD3, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q40_a7 := by
    rw [hT40a7]
    exact disputatio_non_bijective_witnesses.1
  have hBij : M.graph_I_II_q40_a7.bijective = false := by
    rw [hG40a7]
    rfl
  exact ⟨hPrec, hCaus, hNoCaus, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q40_a7 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q40_a7 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q40_a7 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q40.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "PassioAnimae"]
@english_summary "Hope per se helps and intensifies action through arduousness and pleasure of expectation (IP-0374), hindering only per accidens when excessive security induces negligence."
-/
theorem thm_I_II_q40_a8 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.spesPerSeConfertAdOperationem ∧
    M.spesIntenditOperationemArduoEtDelect ∧
    M.spesImpeditPerAccidensExSecuritate ∧
    ¬ M.spesPerSeImpeditOperationem ∧
    M.hasDisputatioEdge .I_II_q40_a8 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a8 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q40_a8 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.2.2.2.2.2 with ⟨hConf, hInt, hImp, hNoImp⟩
  have hEdge := hDisp.2.1 .I_II_q40_a8
  exact ⟨hConf, hInt, hImp, hNoImp,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 41: De timore secundum se (`I-II.q41.a1` – `I-II.q41.a4`) -/

/--
@provenance st_id="I-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Motus"]
@english_summary "After sorrow, fear chiefly verifies the ratio of passion as a sensitive-irascible movement with bodily contraction triggered by animae praesentia of a future evil in apprehension (IP-0375)."
-/
theorem thm_I_II_q41_a1 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.timorEstPassioAnimae ∧
    M.timorEstInAppetituIrascibili ∧
    M.timorFitPerPraesentiamApprehensionis ∧
    ¬ M.timorNonEstPassioAnimae ∧
    M.ip.ip_0375_timor_praesentia_apprehensionis_naturalis_et_species ∧
    M.hasDisputatioEdge .I_II_q41_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.1 with ⟨hPass, hIrasc, hPraes, hNoPass⟩
  have hEdge := hDisp.2.1 .I_II_q41_a1
  exact ⟨hPass, hIrasc, hPraes, hNoPass, hIP.2.2.2.2,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q41.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio"]
@english_summary "Because passions derive their species from their objects (IP-0375), fear is a special passion specified by an imminent future evil that surpasses resistance."
-/
theorem thm_I_II_q41_a2 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.timorEstSpecialisPassio ∧
    M.obiectumTimorisMalumFutDifficile ∧
    ¬ M.timorEstIdemQuodGenericaFuga ∧
    M.hasDisputatioEdge .I_II_q41_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a2 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.1 with ⟨hSpec, hOb, hNoGen⟩
  have hEdge := hDisp.2.1 .I_II_q41_a2
  exact ⟨hSpec, hOb, hNoGen,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q41.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "Simpliciter", "SecundumQuid", "Natura", "Esse", "Motus"]
@english_summary "Fear is natural secundum quid (analogia attributionis) insofar as nature's desire for esse inclines against corruptive evil through apprehension (IP-0375), whereas inanimate beings lack fear. Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q41_a3 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.timorNaturalisExDesiderioEssendi ∧
    (¬ M.timorNaturalisQual.simpliciter () ∧
     M.timorNaturalisQual.secundumQuid .inclinatioNaturaePerApprehensionem ()) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    ¬ M.inanimataHabentTimorem ∧
    M.graph_I_II_q41_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q41_a3 ∧
    (M.directResp_q41_a3 .obj1 ∧ M.directResp_q41_a3 .obj2 ∧ M.directResp_q41_a3 .obj3) ∧
    (M.hasDirectRespNode .I_II_q41_a3 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q41_a3 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q41_a3 (.obj 3)) := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.2.1 with ⟨hDes, hNoSimp, hSec, hNoInan⟩
  have hBr := M.ip.bridge_ip_0375_timor_analogia_et_distinguo hIP.2.2.2.2
  rcases hDisp with ⟨_, _, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hG41, hT41, hD1, hD2, hD3⟩
  have hNonSurj : ¬ Function.Surjective M.target_q41_a3 := by
    rw [hT41]
    exact disputatio_non_bijective_witnesses.1
  have hBij : M.graph_I_II_q41_a3.bijective = false := by
    rw [hG41]
    rfl
  exact ⟨hDes,
    hBr.2 M.timorNaturalisQual () .inclinatioNaturaePerApprehensionem hNoSimp hSec,
    hBr.1, hNoInan, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q41_a3 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q41_a3 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q41_a3 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q41.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio"]
@english_summary "Damascene's six species of fear (segnities, erubescentia, verecundia, admiratio, stupor, agonia) divide irresistible future evil across one's own deeds and external evils (IP-0375), separating inquiry-stimulating admiratio from paralyzing stupor."
-/
theorem thm_I_II_q41_a4 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.speciesTimorisConvenientes ∧
    (∀ s : SpeciesTimoris, M.speciesTimorisExObiecto s) ∧
    M.admiratioStimulatInquisitionem ∧
    M.stuporImpeditInquisitionem ∧
    ¬ M.speciesTimorisInconvenientes ∧
    M.hasDisputatioEdge .I_II_q41_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a4 ⟨3, .obj 3, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a4 ⟨4, .obj 4, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q41_a4 ⟨5, .obj 5, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.2.2 with ⟨hConv, hSpec, hAdm, hStup, hNoInc⟩
  have hEdge := hDisp.2.1 .I_II_q41_a4
  exact ⟨hConv, hSpec, hAdm, hStup, hNoInc,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨4, .obj 4, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨5, .obj 5, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Landmark Cluster & Physics-Invariance Theorems -/

/--
Aggregate certificate tying together all 25 article theorems and all 6 explicitly non-bijective
*Disputatio* resolutions across `I_II_Q37_Q41_DePassionibus`.
-/
theorem thm_cluster_all_25 (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.dolorSensibilisImpeditAddiscerePerSe ∧
    M.aggravatioAnimiEffectusTristitiae ∧
    (M.tristitiaAdRepellendumIntenditOper ∧ M.graph_I_II_q37_a3.bijective = false) ∧
    M.tristitiaMaximeNocetCorpori ∧
    M.omnisDelectatioMitigatTristitiam ∧
    M.fletusNaturaliterMitigatTristitiam ∧
    (M.compassioAmiciMitigatTristitiam ∧ M.graph_I_II_q38_a3.bijective = false) ∧
    M.contemplatioMitigatDolorem ∧
    M.somnusEtBalneaMitigantTristitiam ∧
    (M.tristitiaBonaExSuppositioneMali ∧ M.graph_I_II_q39_a1.bijective = false) ∧
    M.tristitiaPotestEsseBonumHonestum ∧
    M.tristitiaPotestEsseBonumUtile ∧
    ¬ M.dolorCorporisEstSummumMalum ∧
    M.spesDiffertSpecieADesiderio ∧
    M.spesEstInAppetituIrascibili ∧
    M.brutaHabentSpemExInstinctuNaturali ∧
    M.desperatioContrariaSpeiPerRecessum ∧
    M.experientiaCausatSpem ∧
    (M.iuvenesEtEbriosiAbundantSpe ∧ M.graph_I_II_q40_a6.bijective = false) ∧
    (M.spesCausatAmoremAdiutoris ∧ M.graph_I_II_q40_a7.bijective = false) ∧
    M.spesPerSeConfertAdOperationem ∧
    M.timorEstPassioAnimae ∧
    M.timorEstSpecialisPassio ∧
    (M.timorNaturalisExDesiderioEssendi ∧ M.graph_I_II_q41_a3.bijective = false) ∧
    M.speciesTimorisConvenientes :=
  ⟨(thm_I_II_q37_a1 M hB).2.2.1,
   (thm_I_II_q37_a2 M hB).2.1,
   ⟨(thm_I_II_q37_a3 M hB).2.1, (thm_I_II_q37_a3 M hB).2.2.2.2.2.1⟩,
   (thm_I_II_q37_a4 M hB).2.2.2.1,
   (thm_I_II_q38_a1 M hB).2.2.2.1,
   (thm_I_II_q38_a2 M hB).2.2.1,
   ⟨(thm_I_II_q38_a3 M hB).2.2.1, (thm_I_II_q38_a3 M hB).2.2.2.2.1⟩,
   (thm_I_II_q38_a4 M hB).2.2.1,
   (thm_I_II_q38_a5 M hB).2.2.1,
   ⟨(thm_I_II_q39_a1 M hB).2.2.1, (thm_I_II_q39_a1 M hB).2.2.2.2.2.2.2.1⟩,
   (thm_I_II_q39_a2 M hB).2.1,
   (thm_I_II_q39_a3 M hB).2.2.1,
   (thm_I_II_q39_a4 M hB).2.2.1,
   (thm_I_II_q40_a1 M hB).2.2.1,
   (thm_I_II_q40_a2 M hB).2.1,
   (thm_I_II_q40_a3 M hB).1,
   (thm_I_II_q40_a4 M hB).2.1,
   (thm_I_II_q40_a5 M hB).2.1,
   ⟨(thm_I_II_q40_a6 M hB).1, (thm_I_II_q40_a6 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q40_a7 M hB).2.1, (thm_I_II_q40_a7 M hB).2.2.2.1⟩,
   (thm_I_II_q40_a8 M hB).1,
   (thm_I_II_q41_a1 M hB).1,
   (thm_I_II_q41_a2 M hB).1,
   ⟨(thm_I_II_q41_a3 M hB).1, (thm_I_II_q41_a3 M hB).2.2.2.2.1⟩,
   (thm_I_II_q41_a4 M hB).1⟩

/--
Physics-invariance witness: core passion-psychology theorems across `I_II_Q37_Q41_DePassionibus`
remain valid even when 13th-century `PhysicalCosmology` is replaced by `ModernDetachedCosmology`.
-/
theorem passions_physics_invariant
    (Pphys : @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus ModernDetachedCosmology)
    (M : I_II_Q37_Q41_DePassionibusState) (hB : RespondeoBody M) :
    M.dolorSensibilisImpeditAddiscerePerSe ∧
    M.tristitiaPotestEsseBonumHonestum ∧
    M.spesEstInAppetituIrascibili ∧
    M.timorEstSpecialisPassio ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus.ip_phys_0371_locus_naturalis_et_spiritus_cordis
        ModernDetachedCosmology Pphys := by
  refine ⟨(thm_I_II_q37_a1 M hB).2.2.1,
          (thm_I_II_q39_a2 M hB).2.1,
          (thm_I_II_q40_a2 M hB).2.1,
          (thm_I_II_q41_a2 M hB).1, ?_⟩
  intro h
  exact (@PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus.ip_phys_0371_iff_cosmologia
    ModernDetachedCosmology Pphys).mp h

end FormalSumma.Adjudicated.I_II_Q37_Q41_DePassionibus
