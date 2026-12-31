import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q42_Q46_DePassionibus

/-!
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Natura", "Virtus", "Habitus", "CausaEfficiens", "Iustitia", "Persona", "Conveniens", "Possibile", "IdemRe", "DifferensRatione", "QuoadNos"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 42-46 (I_II_Q42_Q46_DePassionibus, 24 articles): Object of Fear (q. 42), Cause of Fear (q. 43), Effects of Fear (q. 44), Daring (q. 45), and Anger (q. 46). Imports Kernel interfaces and ImplicitPremisesI_II_Q42_Q46_DePassionibus (IP-0421..IP-0425), explicitly models all 6 non-bijective Disputatio articles (I-II.q42.a1, I-II.q42.a4, I-II.q44.a2, I-II.q44.a3, I-II.q44.a4, I-II.q46.a2), and remains invariant under 13th-century PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_II_Q42_Q46_DePassionibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q42_Q46_DePassionibus

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 24 articles in cluster `I_II_Q42_Q46_DePassionibus`. -/
inductive ArticulusCluster where
  | I_II_q42_a1 | I_II_q42_a2 | I_II_q42_a3 | I_II_q42_a4 | I_II_q42_a5 | I_II_q42_a6
  | I_II_q43_a1 | I_II_q43_a2
  | I_II_q44_a1 | I_II_q44_a2 | I_II_q44_a3 | I_II_q44_a4
  | I_II_q45_a1 | I_II_q45_a2 | I_II_q45_a3 | I_II_q45_a4
  | I_II_q46_a1 | I_II_q46_a2 | I_II_q46_a3 | I_II_q46_a4 | I_II_q46_a5 | I_II_q46_a6 | I_II_q46_a7 | I_II_q46_a8
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_II_q42_a1 => ⟨"I-II.q42.a1"⟩
  | .I_II_q42_a2 => ⟨"I-II.q42.a2"⟩
  | .I_II_q42_a3 => ⟨"I-II.q42.a3"⟩
  | .I_II_q42_a4 => ⟨"I-II.q42.a4"⟩
  | .I_II_q42_a5 => ⟨"I-II.q42.a5"⟩
  | .I_II_q42_a6 => ⟨"I-II.q42.a6"⟩
  | .I_II_q43_a1 => ⟨"I-II.q43.a1"⟩
  | .I_II_q43_a2 => ⟨"I-II.q43.a2"⟩
  | .I_II_q44_a1 => ⟨"I-II.q44.a1"⟩
  | .I_II_q44_a2 => ⟨"I-II.q44.a2"⟩
  | .I_II_q44_a3 => ⟨"I-II.q44.a3"⟩
  | .I_II_q44_a4 => ⟨"I-II.q44.a4"⟩
  | .I_II_q45_a1 => ⟨"I-II.q45.a1"⟩
  | .I_II_q45_a2 => ⟨"I-II.q45.a2"⟩
  | .I_II_q45_a3 => ⟨"I-II.q45.a3"⟩
  | .I_II_q45_a4 => ⟨"I-II.q45.a4"⟩
  | .I_II_q46_a1 => ⟨"I-II.q46.a1"⟩
  | .I_II_q46_a2 => ⟨"I-II.q46.a2"⟩
  | .I_II_q46_a3 => ⟨"I-II.q46.a3"⟩
  | .I_II_q46_a4 => ⟨"I-II.q46.a4"⟩
  | .I_II_q46_a5 => ⟨"I-II.q46.a5"⟩
  | .I_II_q46_a6 => ⟨"I-II.q46.a6"⟩
  | .I_II_q46_a7 => ⟨"I-II.q46.a7"⟩
  | .I_II_q46_a8 => ⟨"I-II.q46.a8"⟩

/-- Dialectical node inside a Scholastic article (objection or *sed contra*). -/
inductive NodusDisputationis where
  | obj (idx : Nat)
  | sc  (idx : Nat)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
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

/-- Three-objection index for non-bijective articles with 3 objections (`q42.a1`, `q44.a2..a4`, `q46.a2`). -/
inductive Obj3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Two-objection index for non-bijective article `I-II.q42.a4` (`2 OBJ, 2 SC, 3 RES`). -/
inductive Obj2 where
  | obj1 | obj2
  deriving DecidableEq, Repr

/-- Empty reply index for non-bijective articles `I-II.q42.a1` and `I-II.q46.a2` (`0 RES`; all 3 objections via `DirectResp`). -/
inductive Res0 where
  deriving DecidableEq, Repr

/-- Two-reply index for non-bijective articles `I-II.q44.a2`, `I-II.q44.a3`, and `I-II.q44.a4`. -/
inductive Res2 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Three-reply index for non-bijective article `I-II.q42.a4` (`RES_1->OBJ_1`, `RES_2->OBJ_2`, `RES_3->SC_1`). -/
inductive Res3 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `I-II.q42.a1` and `I-II.q46.a2` (`DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatioTarget_Res0 : Res0 → Obj3 :=
  fun r => nomatch r

/-- Canonical non-surjective reply map for `I-II.q44.a2` and `I-II.q44.a4` (`RES_1->OBJ_2`, `RES_2->OBJ_3`, `DirectResp: OBJ_1`). -/
def disputatioTarget_Res2_skip1 : Res2 → Obj3
  | .res1 => .obj2
  | .res2 => .obj3

/-- Canonical non-surjective reply map for `I-II.q44.a3` (`RES_1->OBJ_1`, `RES_2->OBJ_3`, `DirectResp: OBJ_2`). -/
def disputatioTarget_Res2_skip2 : Res2 → Obj3
  | .res1 => .obj1
  | .res2 => .obj3

/-- Canonical cross-node reply map for `I-II.q42.a4` (`RES_1->OBJ_1`, `RES_2->OBJ_2`, `RES_3->SC_1`). -/
def disputatioTarget_I_II_q42_a4 : Res3 → NodusDisputationis
  | .res1 => .obj 1
  | .res2 => .obj 2
  | .res3 => .sc 1

/-- Exact packet-grounded *Disputatio* signature for all 24 articles in `I_II_Q42_Q46_DePassionibus`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_II_q42_a1 => ⟨.I_II_q42_a1, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q42_a2 => ⟨.I_II_q42_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q42_a3 => ⟨.I_II_q42_a3, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_II_q42_a4 => ⟨.I_II_q42_a4, 2, 2, 3, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .sc 1, .qualifiedSedContra⟩], []⟩
  | .I_II_q42_a5 => ⟨.I_II_q42_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q42_a6 => ⟨.I_II_q42_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q43_a1 => ⟨.I_II_q43_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q43_a2 => ⟨.I_II_q43_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q44_a1 => ⟨.I_II_q44_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q44_a2 => ⟨.I_II_q44_a2, 3, 1, 2, false,
      [⟨1, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 1]⟩
  | .I_II_q44_a3 => ⟨.I_II_q44_a3, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 2]⟩
  | .I_II_q44_a4 => ⟨.I_II_q44_a4, 3, 1, 2, false,
      [⟨1, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 1]⟩
  | .I_II_q45_a1 => ⟨.I_II_q45_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q45_a2 => ⟨.I_II_q45_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q45_a3 => ⟨.I_II_q45_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q45_a4 => ⟨.I_II_q45_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q46_a1 => ⟨.I_II_q46_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q46_a2 => ⟨.I_II_q46_a2, 3, 2, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q46_a3 => ⟨.I_II_q46_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q46_a4 => ⟨.I_II_q46_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q46_a5 => ⟨.I_II_q46_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q46_a6 => ⟨.I_II_q46_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q46_a7 => ⟨.I_II_q46_a7, 3, 0, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q46_a8 => ⟨.I_II_q46_a8, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Ways in which good relates to fear (`ST I-II, q. 42, a. 1`). -/
inductive RespectusBoniInTimore where
  | utPrivatioBoniAmati
  | utCausaPotensNocere
  deriving DecidableEq, Repr

/-- Ways in which evil of sin (*malum culpae*) is feared (`ST I-II, q. 42, a. 3`). -/
inductive RespectusMaliCulpae where
  | exCausaExtrinsecaInclinante
  deriving DecidableEq, Repr

/-- Respect under which fear itself can be feared (`ST I-II, q. 42, a. 4`). -/
inductive RespectusTimorisTimendi where
  | exCausaExtrinsecaUtPassio
  deriving DecidableEq, Repr

/-- Qualification respects for fear making one *consiliativus* (`ST I-II, q. 44, a. 2`). -/
inductive RespectusConsiliiTimoris where
  | sollicitudoQuaerendiConsilium
  deriving DecidableEq, Repr

/-- Qualification respects for fear hindering exterior action (`ST I-II, q. 44, a. 4`). -/
inductive RespectusOperationisTimoris where
  | defectusInstrumentiCorporalis
  | perturbatioRationisExExcessu
  deriving DecidableEq, Repr

/-- Qualification respects for anger being a general passion (`ST I-II, q. 46, a. 1`). -/
inductive RespectusGeneralitatisIrae where
  | perConcursumCausarum
  deriving DecidableEq, Repr

/-- Qualification respects for anger being more natural than desire (`ST I-II, q. 46, a. 5`). -/
inductive RespectusNaturalitatisIrae where
  | secundumNaturamSpecificamRationalem
  | secundumComplexionemIndividualem
  deriving DecidableEq, Repr

/-- Three species of anger assigned by Damascene and Gregory of Nyssa (`ST I-II, q. 46, a. 8`). -/
inductive SpeciesIrae where
  | felCholos
  | maniaMenis
  | furorKotos
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemmas (All 6 `[NON-BIJ]` Articles) -/

/-- Structural witnesses certifying that all 6 `[NON-BIJ]` articles (`I-II.q42.a1`,
`I-II.q42.a4`, `I-II.q44.a2`, `I-II.q44.a3`, `I-II.q44.a4`, and `I-II.q46.a2`) are strictly
non-bijective *Disputatio* structures. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_Res0 ∧
    ¬ Function.Surjective disputatioTarget_Res2_skip1 ∧
    ¬ Function.Surjective disputatioTarget_Res2_skip2 ∧
    disputatioTarget_I_II_q42_a4 .res3 = .sc 1 ∧
    (disputatioOf .I_II_q42_a1).bijective = false ∧
    (disputatioOf .I_II_q42_a4).bijective = false ∧
    (disputatioOf .I_II_q44_a2).bijective = false ∧
    (disputatioOf .I_II_q44_a3).bijective = false ∧
    (disputatioOf .I_II_q44_a4).bijective = false ∧
    (disputatioOf .I_II_q46_a2).bijective = false := by
  refine ⟨?_, ?_, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · intro hSurj
    obtain ⟨r, _⟩ := hSurj .obj1
    nomatch r
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj1
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj2
    cases r <;> cases hr

/-! ## Open Canonical State Record (`I_II_Q42_Q46_DePassionibusState`) -/

/--
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Natura", "Iustitia"]
@english_summary "Open canonical state record for ST I-II, qq. 42-46 (24 articles). All doctrinal assertions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_II_Q42_Q46_DePassionibusState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0421`..`IP-0425`)
  ip : ImplicitPremisesI_II_Q42_Q46_DePassionibus

  -- Core Kernel backbones
  ResJustice                   : Type
  LexType                      : Type
  relatioIurisIrae             : RelatioIurisEtLegis ResJustice LexType
  resVindictae                 : ResJustice
  distinctioMalumEtPrivatio    : DistinctioReEtRatione Ratio

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid` separations)
  timorObiectumBonumQual       : QualifiedPred Unit RespectusBoniInTimore
  timorMalumCulpaeQual         : QualifiedPred Unit RespectusMaliCulpae
  timorTimorisQual             : QualifiedPred Unit RespectusTimorisTimendi
  timorConsiliativusQual       : QualifiedPred Unit RespectusConsiliiTimoris
  timorImpeditOpusQual         : QualifiedPred Unit RespectusOperationisTimoris
  iraPassioGeneralisQual       : QualifiedPred Unit RespectusGeneralitatisIrae
  iraNaturaliorConcupiscentiaQual : QualifiedPred Unit RespectusNaturalitatisIrae

  -- Many-to-many *Disputatio* interface (explicitly retaining all 6 `[NON-BIJ]` articles)
  hasDisputatioEdge            : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode            : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts             : ArticulusCluster → Nat × Nat × Nat
  graph_I_II_q42_a1            : DisputatioSignature
  target_q42_a1                : Res0 → Obj3
  directResp_q42_a1            : Obj3 → Prop
  graph_I_II_q42_a4            : DisputatioSignature
  target_q42_a4                : Res3 → NodusDisputationis
  graph_I_II_q44_a2            : DisputatioSignature
  target_q44_a2                : Res2 → Obj3
  directResp_q44_a2            : Obj3 → Prop
  graph_I_II_q44_a3            : DisputatioSignature
  target_q44_a3                : Res2 → Obj3
  directResp_q44_a3            : Obj3 → Prop
  graph_I_II_q44_a4            : DisputatioSignature
  target_q44_a4                : Res2 → Obj3
  directResp_q44_a4            : Obj3 → Prop
  graph_I_II_q46_a2            : DisputatioSignature
  target_q46_a2                : Res0 → Obj3
  directResp_q46_a2            : Obj3 → Prop

  -- Question 42: De obiecto timoris (`I-II.q42.a1`–`a6`)
  timorEstFugaAppetitus        : Prop
  timorPerSeRespicitMalum      : Prop
  bonumSubHabitudineAdMalumTimetur : Prop
  bonumPerSeUtBonumEstObiectumTimoris : Prop

  malumNaturaeEstMalumCorruptivum : Prop
  timorExPhantasiaFuturiMali   : Prop
  malumNaturaeTimeturUtPropinquumCumSpeEvasionis : Prop
  malumRemotumVelInevitabileTimetur : Prop

  obiectumTimorisExCausaExtrinseca : Prop
  voluntasEstPropriaCausaCulpae : Prop
  malumCulpaeProprieTimetur    : Prop

  timorPartimExExtrinsecoPartimSubVoluntate : Prop
  timorUtPassioImminensTimetur : Prop
  timorSubiectusRationiTimetur : Prop

  repentinaApparentMaiora      : Prop
  praemeditatioDiminuitMagnitudinemMali : Prop
  repentinaAuferuntRemedia     : Prop
  repentinaMinuuntTimorem      : Prop

  diuturnitasAugetMalum        : Prop
  irremeabiliaApparentPerpetua : Prop
  irremeabiliaMagisTimentur    : Prop
  irremeabiliaMinuuntTimorem   : Prop

  -- Question 43: De causa timoris (`I-II.q43.a1`–`a2`)
  obiectumPassionisEstUtForma  : Prop
  causaObiectiEstCausaPassionis : Prop
  amorEstCausaTimorisMaterialisDispositive : Prop
  timorPraeceditOmnemAmorem    : Prop

  defectusPotentiaePerSeCausaMaterialisTimoris : Prop
  defectusTimorisCumMensura    : Prop
  virtusEtRoburPerSeCausaEfficiensTimoris : Prop
  defectusAgentisPerAccidensCausaTimoris : Prop
  defectusAgentisPerSeCausaTimoris : Prop

  -- Question 44: De effectibus timoris (`I-II.q44.a1`–`a4`)
  motusAppetitivusFormaleTransmutatioMateriale : Prop
  timorCausatContractionemAppetitus : Prop
  contractioCorporalisProportionaturAppetitivae : Prop
  timorCausatDilatationem      : Prop

  passioMagnificatVelMinuitApparens : Prop
  passioImpeditBeneConsiliari  : Prop

  contractioFrigidatExteriora  : Prop
  tremorExDefectuVirtutisMotivis : Prop
  timorStabilitMembraExteriora : Prop

  animaPrimumMovensMembraInstrumenta : Prop
  timorModeratusAdiuvatSollicitudine : Prop
  timorSemperAdiuvatSineImpedimento : Prop

  -- Question 45: De audacia (`I-II.q45.a1`–`a4`)
  contrariaMaximeDistant       : Prop
  timorRefugitVictusAudaciaAggrediturVincens : Prop
  audaciaEstContrariaTimori    : Prop
  audaciaNonOpponiturTimori    : Prop

  motusPerAccidensSequiturMotumPerSe : Prop
  audaciaSequiturSpem          : Prop
  desperatioSequiturTimorem    : Prop
  audaciaPerSePraeceditSpem    : Prop

  causaAudaciaeExcitandoSpemVelTollendoTimorem : Prop
  existimatioPossibilitatisVictoriaeCausatAudaciam : Prop
  defectusSineSpeCausatAudaciam : Prop

  apprehensioSensitivaInstantaneaNonCollativa : Prop
  ratioDiscutitDifficultates   : Prop
  audacesPromptioresInPrincipioQuamInPericulo : Prop
  fortesPerseverantPropterBonumVirtutis : Prop
  audacesPerseverantMagisQuamFortes : Prop

  -- Question 46: De ira (`I-II.q46.a1`–`a8`)
  iraEstPassioSpecialisPerPraedicationem : Prop
  iraNonEstCausaAliarumPassionum : Prop
  iraRequiritTristitiamDesideriumEtSpemVindictae : Prop

  apprehensioComplexaFundatIram : Prop
  iraRespicitVindictamUtBonum  : Prop
  iraRespicitNocentemUtMalum   : Prop
  iraSemperRespicitDuoObiecta  : Prop
  iraRespicitTantumUnumObiectum : Prop

  irascibilisRespicitBonumEtMalumArduum : Prop
  obiectaIraeHabentArduitatem  : Prop
  iraEstInIrascibili           : Prop
  iraEstInConcupiscibili       : Prop

  vindictaImportatCollationemPoenaeAdNocumentum : Prop
  collatioEstActusRationis     : Prop
  iraRequiritActumRationis     : Prop
  iraFitSineOmniActuRationis   : Prop

  concupiscentiaNaturaliorExObiectoEtGenereAnimali : Prop
  iraNaturaliorExSpecieRationali : Prop
  iraNaturaliorExComplexioneIndividuali : Prop
  concupiscentiaNaturaliorSecundumRationemSpecificam : Prop

  iraEtOdiumIdemObiectumMateriale : Prop
  iraAppetitMalumSubRationeIustiVindicativi : Prop
  odiumAppetitMalumUtMalumSimpliciter : Prop
  odiumEstGraviusIra           : Prop
  iraEstGraviorOdio            : Prop

  vindictaEstActusIustitiaeNocumentumIniustitiae : Prop
  iraSolumAdIllosAdQuosEstIustitiaVelIniustitia : Prop
  iraEstAdIndifferentesSineOmniRationeIuris : Prop

  speciesIraeSecundumAugmentumAssignantur : Prop
  speciesIraeTres : SpeciesIrae → Prop
  speciesIraeSuntTantumDuae    : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0421`..`IP-0425`) are active. -/
def ImplicitPremisesActive (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.ip.ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas ∧
  M.ip.ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris ∧
  M.ip.ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta ∧
  M.ip.ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva ∧
  M.ip.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia

/-- Many-to-many *Disputatio* soundness across all 24 articles, explicitly encoding all 6
non-bijective articles (`I-II.q42.a1`, `I-II.q42.a4`, `I-II.q44.a2`, `I-II.q44.a3`,
`I-II.q44.a4`, `I-II.q46.a2`). -/
def DisputatioWellFormed (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- [NON-BIJ 1] `I-II.q42.a1`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q42_a1 = disputatioOf .I_II_q42_a1 ∧
  M.target_q42_a1 = disputatioTarget_Res0 ∧
  M.directResp_q42_a1 .obj1 ∧ M.directResp_q42_a1 .obj2 ∧ M.directResp_q42_a1 .obj3 ∧
  -- [NON-BIJ 2] `I-II.q42.a4`: 2 OBJ, 2 SC, 3 RES (RES_1->OBJ_1, RES_2->OBJ_2, RES_3->SC_1)
  M.graph_I_II_q42_a4 = disputatioOf .I_II_q42_a4 ∧
  M.target_q42_a4 = disputatioTarget_I_II_q42_a4 ∧
  -- [NON-BIJ 3] `I-II.q44.a2`: 3 OBJ, 1 SC, 2 RES (RES_1->OBJ_2, RES_2->OBJ_3), DirectResp: OBJ_1
  M.graph_I_II_q44_a2 = disputatioOf .I_II_q44_a2 ∧
  M.target_q44_a2 = disputatioTarget_Res2_skip1 ∧
  M.directResp_q44_a2 .obj1 ∧
  -- [NON-BIJ 4] `I-II.q44.a3`: 3 OBJ, 1 SC, 2 RES (RES_1->OBJ_1, RES_2->OBJ_3), DirectResp: OBJ_2
  M.graph_I_II_q44_a3 = disputatioOf .I_II_q44_a3 ∧
  M.target_q44_a3 = disputatioTarget_Res2_skip2 ∧
  M.directResp_q44_a3 .obj2 ∧
  -- [NON-BIJ 5] `I-II.q44.a4`: 3 OBJ, 1 SC, 2 RES (RES_1->OBJ_2, RES_2->OBJ_3), DirectResp: OBJ_1
  M.graph_I_II_q44_a4 = disputatioOf .I_II_q44_a4 ∧
  M.target_q44_a4 = disputatioTarget_Res2_skip1 ∧
  M.directResp_q44_a4 .obj1 ∧
  -- [NON-BIJ 6] `I-II.q46.a2`: 3 OBJ, 2 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q46_a2 = disputatioOf .I_II_q46_a2 ∧
  M.target_q46_a2 = disputatioTarget_Res0 ∧
  M.directResp_q46_a2 .obj1 ∧ M.directResp_q46_a2 .obj2 ∧ M.directResp_q46_a2 .obj3

/-! ### Per-Article Core Doctrinal Theses (Questions 42–46) -/

/-- Doctrinal theses of `I-II.q42.a1`: Fear is appetitive avoidance regarding evil *per se*, and good only *secundum quid* in relation to evil. -/
def Thesis_I_II_q42_a1 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.timorEstFugaAppetitus ∧
  M.timorPerSeRespicitMalum ∧
  M.bonumSubHabitudineAdMalumTimetur ∧
  M.distinctioMalumEtPrivatio.idemRe ⟨"malum"⟩ ⟨"privatioBoni"⟩ ∧
  M.distinctioMalumEtPrivatio.differensRatione ⟨"malum"⟩ ⟨"privatioBoni"⟩ ∧
  ¬ M.timorObiectumBonumQual.simpliciter () ∧
  M.timorObiectumBonumQual.secundumQuid .utPrivatioBoniAmati () ∧
  M.timorObiectumBonumQual.secundumQuid .utCausaPotensNocere () ∧
  ¬ M.bonumPerSeUtBonumEstObiectumTimoris

/-- Doctrinal theses of `I-II.q42.a2`: Corruptive evil of nature is feared when apprehended as future, near, and with some hope of escape. -/
def Thesis_I_II_q42_a2 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.malumNaturaeEstMalumCorruptivum ∧
  M.timorExPhantasiaFuturiMali ∧
  M.malumNaturaeTimeturUtPropinquumCumSpeEvasionis ∧
  ¬ M.malumRemotumVelInevitabileTimetur

/-- Doctrinal theses of `I-II.q42.a3`: Evil of sin is not feared *per se* (being from our own will), only *secundum quid* from an extrinsic inclining cause. -/
def Thesis_I_II_q42_a3 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.obiectumTimorisExCausaExtrinseca ∧
  M.voluntasEstPropriaCausaCulpae ∧
  ¬ M.timorMalumCulpaeQual.simpliciter () ∧
  M.timorMalumCulpaeQual.secundumQuid .exCausaExtrinsecaInclinante () ∧
  ¬ M.malumCulpaeProprieTimetur

/-- Doctrinal theses of `I-II.q42.a4`: Fear itself can be feared *secundum quid* as a passion threatened by an extrinsic evil, not insofar as subject to reason's will. -/
def Thesis_I_II_q42_a4 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.timorPartimExExtrinsecoPartimSubVoluntate ∧
  M.timorUtPassioImminensTimetur ∧
  ¬ M.timorTimorisQual.simpliciter () ∧
  M.timorTimorisQual.secundumQuid .exCausaExtrinsecaUtPassio () ∧
  ¬ M.timorSubiectusRationiTimetur

/-- Doctrinal theses of `I-II.q42.a5`: Sudden things are feared more because they magnify the evil (lacking premeditation) and strip away remedies. -/
def Thesis_I_II_q42_a5 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.repentinaApparentMaiora ∧
  M.praemeditatioDiminuitMagnitudinemMali ∧
  M.repentinaAuferuntRemedia ∧
  ¬ M.repentinaMinuuntTimorem

/-- Doctrinal theses of `I-II.q42.a6`: Irremediable evils are feared more because duration multiplies evil and irremediability simulates perpetuity. -/
def Thesis_I_II_q42_a6 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.diuturnitasAugetMalum ∧
  M.irremeabiliaApparentPerpetua ∧
  M.irremeabiliaMagisTimentur ∧
  ¬ M.irremeabiliaMinuuntTimorem

/-- Doctrinal theses of `I-II.q43.a1`: Love causes fear as material disposition, since losing a loved good constitutes the feared evil. -/
def Thesis_I_II_q43_a1 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.obiectumPassionisEstUtForma ∧
  M.causaObiectiEstCausaPassionis ∧
  M.amorEstCausaTimorisMaterialisDispositive ∧
  ¬ M.timorPraeceditOmnemAmorem

/-- Doctrinal theses of `I-II.q43.a2`: Measured defect in the subject is *per se* material cause of fear, whereas power/strength in the feared agent is *per se* efficient cause. -/
def Thesis_I_II_q43_a2 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.defectusPotentiaePerSeCausaMaterialisTimoris ∧
  M.defectusTimorisCumMensura ∧
  M.virtusEtRoburPerSeCausaEfficiensTimoris ∧
  M.defectusAgentisPerAccidensCausaTimoris ∧
  ¬ M.defectusAgentisPerSeCausaTimoris

/-- Doctrinal theses of `I-II.q44.a1`: Fear causes appetitive contraction from weakness of power, inducing proportionate inward bodily contraction. -/
def Thesis_I_II_q44_a1 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.motusAppetitivusFormaleTransmutatioMateriale ∧
  M.timorCausatContractionemAppetitus ∧
  M.contractioCorporalisProportionaturAppetitivae ∧
  ¬ M.timorCausatDilatationem

/-- Doctrinal theses of `I-II.q44.a2`: Fear makes men anxious to seek counsel (*secundum quid*), while as passion it hinders right judgment in giving good counsel (*simpliciter*). -/
def Thesis_I_II_q44_a2 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.passioMagnificatVelMinuitApparens ∧
  M.passioImpeditBeneConsiliari ∧
  ¬ M.timorConsiliativusQual.simpliciter () ∧
  M.timorConsiliativusQual.secundumQuid .sollicitudoQuaerendiConsilium ()

/-- Doctrinal theses of `I-II.q44.a3`: Fear's failure of motive control and trembling are unconditional, while the 13th-century Galenic cooling mechanism (`contractioFrigidatExteriora`) is gated on `PhysicalCosmology.elementaQuattuorLocusNat` (`IP-PHYS-0421`). -/
def Thesis_I_II_q44_a3 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  (∀ C : PhysicalCosmology, C.elementaQuattuorLocusNat → M.contractioFrigidatExteriora) ∧
  M.tremorExDefectuVirtutisMotivis ∧
  ¬ M.timorStabilitMembraExteriora

/-- Doctrinal theses of `I-II.q44.a4`: Fear hinders exterior action on the part of bodily instruments (cooling), while moderate fear aids the soul via solicitude unless excess perturbs reason. -/
def Thesis_I_II_q44_a4 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.animaPrimumMovensMembraInstrumenta ∧
  M.timorModeratusAdiuvatSollicitudine ∧
  ¬ M.timorImpeditOpusQual.simpliciter () ∧
  M.timorImpeditOpusQual.secundumQuid .defectusInstrumentiCorporalis () ∧
  M.timorImpeditOpusQual.secundumQuid .perturbatioRationisExExcessu () ∧
  ¬ M.timorSemperAdiuvatSineImpedimento

/-- Doctrinal theses of `I-II.q45.a1`: Daring is directly contrary to fear as maximally distant (attacking danger for victory vs. fleeing danger overcome). -/
def Thesis_I_II_q45_a1 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.contrariaMaximeDistant ∧
  M.timorRefugitVictusAudaciaAggrediturVincens ∧
  M.audaciaEstContrariaTimori ∧
  ¬ M.audaciaNonOpponiturTimori

/-- Doctrinal theses of `I-II.q45.a2`: Daring (*per accidens* pursuit of fearful evil) ensues from hope (*per se* pursuit of good), just as despair ensues from fear. -/
def Thesis_I_II_q45_a2 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.motusPerAccidensSequiturMotumPerSe ∧
  M.audaciaSequiturSpem ∧
  M.desperatioSequiturTimorem ∧
  ¬ M.audaciaPerSePraeceditSpem

/-- Doctrinal theses of `I-II.q45.a3`: Whatever raises hope of victory or removes causes of fear causes daring; defect without hope cannot cause daring. -/
def Thesis_I_II_q45_a3 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.causaAudaciaeExcitandoSpemVelTollendoTimorem ∧
  M.existimatioPossibilitatisVictoriaeCausatAudaciam ∧
  ¬ M.defectusSineSpeCausatAudaciam

/-- Doctrinal theses of `I-II.q45.a4`: Sensitive daring acts instantaneously without discursive inquiry and flags when unforeseen difficulty appears, whereas rational fortitude deliberates and endures for *bonum virtutis*. -/
def Thesis_I_II_q45_a4 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.apprehensioSensitivaInstantaneaNonCollativa ∧
  M.ratioDiscutitDifficultates ∧
  M.audacesPromptioresInPrincipioQuamInPericulo ∧
  M.fortesPerseverantPropterBonumVirtutis ∧
  ¬ M.audacesPerseverantMagisQuamFortes

/-- Doctrinal theses of `I-II.q46.a1`: Anger is a special passion by predication, yet general *secundum quid* by concurrence of causes (grief, desire, and hope of revenge). -/
def Thesis_I_II_q46_a1 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.iraEstPassioSpecialisPerPraedicationem ∧
  M.iraNonEstCausaAliarumPassionum ∧
  M.iraRequiritTristitiamDesideriumEtSpemVindictae ∧
  ¬ M.iraPassioGeneralisQual.simpliciter () ∧
  M.iraPassioGeneralisQual.secundumQuid .perConcursumCausarum ()

/-- Doctrinal theses of `I-II.q46.a2`: Following complex apprehension, anger always regards two objects: vengeance *sub ratione boni* and the injurious person *sub ratione mali*. -/
def Thesis_I_II_q46_a2 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.apprehensioComplexaFundatIram ∧
  M.iraRespicitVindictamUtBonum ∧
  M.iraRespicitNocentemUtMalum ∧
  M.iraSemperRespicitDuoObiecta ∧
  ¬ M.iraRespicitTantumUnumObiectum

/-- Doctrinal theses of `I-II.q46.a3`: Because both objects of anger require arduousness, anger resides in the irascible, not the concupiscible, faculty. -/
def Thesis_I_II_q46_a3 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.irascibilisRespicitBonumEtMalumArduum ∧
  M.obiectaIraeHabentArduitatem ∧
  M.iraEstInIrascibili ∧
  ¬ M.iraEstInConcupiscibili

/-- Doctrinal theses of `I-II.q46.a4`: Desire for vengeance implies comparing punishment to injury, which is an act of reason; hence anger requires an act of reason. -/
def Thesis_I_II_q46_a4 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.vindictaImportatCollationemPoenaeAdNocumentum ∧
  M.collatioEstActusRationis ∧
  M.iraRequiritActumRationis ∧
  ¬ M.iraFitSineOmniActuRationis

/-- Doctrinal theses of `I-II.q46.a5`: Desire is more natural as to object and generic animal nature; anger is more natural *secundum quid* as to rational specific nature and individual disposition. -/
def Thesis_I_II_q46_a5 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.concupiscentiaNaturaliorExObiectoEtGenereAnimali ∧
  M.iraNaturaliorExSpecieRationali ∧
  M.iraNaturaliorExComplexioneIndividuali ∧
  ¬ M.iraNaturaliorConcupiscentiaQual.simpliciter () ∧
  M.iraNaturaliorConcupiscentiaQual.secundumQuid .secundumNaturamSpecificamRationalem () ∧
  M.iraNaturaliorConcupiscentiaQual.secundumQuid .secundumComplexionemIndividualem () ∧
  ¬ M.concupiscentiaNaturaliorSecundumRationemSpecificam

/-- Doctrinal theses of `I-II.q46.a6`: Hatred is graver than anger because hatred wills evil *simpliciter*, whereas anger wills evil *sub ratione iusti vindicativi*. -/
def Thesis_I_II_q46_a6 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.iraEtOdiumIdemObiectumMateriale ∧
  M.iraAppetitMalumSubRationeIustiVindicativi ∧
  M.odiumAppetitMalumUtMalumSimpliciter ∧
  M.odiumEstGraviusIra ∧
  ¬ M.iraEstGraviorOdio

/-- Doctrinal theses of `I-II.q46.a7`: Because vengeance pertains to justice and injury to injustice, anger is directed only toward those to whom there is an alterity relation of justice or injustice. -/
def Thesis_I_II_q46_a7 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.relatioIurisIrae.ipsaResIusta M.resVindictae ∧
  M.relatioIurisIrae.estAlteritas M.resVindictae ∧
  M.vindictaEstActusIustitiaeNocumentumIniustitiae ∧
  M.iraSolumAdIllosAdQuosEstIustitiaVelIniustitia ∧
  ¬ M.iraEstAdIndifferentesSineOmniRationeIuris

/-- Doctrinal theses of `I-II.q46.a8`: Damascene and Gregory of Nyssa assign three species of anger (*fel*/*cholos*, *mania*/*menis*, *furor*/*kotos*) by onset, retained grief, and unrelenting vengeance. -/
def Thesis_I_II_q46_a8 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.speciesIraeSecundumAugmentumAssignantur ∧
  (∀ s : SpeciesIrae, M.speciesIraeTres s) ∧
  ¬ M.speciesIraeSuntTantumDuae

/-- Core Thomistic theses of Question 42: *De obiecto timoris* (`I-II.q42.a1`–`a6`). -/
def CoreQ42_DeObiectoTimoris (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  Thesis_I_II_q42_a1 M ∧
  Thesis_I_II_q42_a2 M ∧
  Thesis_I_II_q42_a3 M ∧
  Thesis_I_II_q42_a4 M ∧
  Thesis_I_II_q42_a5 M ∧
  Thesis_I_II_q42_a6 M

/-- Core Thomistic theses of Question 43: *De causa timoris* (`I-II.q43.a1`–`a2`). -/
def CoreQ43_DeCausaTimoris (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  Thesis_I_II_q43_a1 M ∧
  Thesis_I_II_q43_a2 M

/-- Core Thomistic theses of Question 44: *De effectibus timoris* (`I-II.q44.a1`–`a4`). -/
def CoreQ44_DeEffectibusTimoris (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  Thesis_I_II_q44_a1 M ∧
  Thesis_I_II_q44_a2 M ∧
  Thesis_I_II_q44_a3 M ∧
  Thesis_I_II_q44_a4 M

/-- Core Thomistic theses of Question 45: *De audacia* (`I-II.q45.a1`–`a4`). -/
def CoreQ45_DeAudacia (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  Thesis_I_II_q45_a1 M ∧
  Thesis_I_II_q45_a2 M ∧
  Thesis_I_II_q45_a3 M ∧
  Thesis_I_II_q45_a4 M

/-- Core Thomistic theses of Question 46: *De ira* (`I-II.q46.a1`–`a8`). -/
def CoreQ46_DeIra (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  Thesis_I_II_q46_a1 M ∧
  Thesis_I_II_q46_a2 M ∧
  Thesis_I_II_q46_a3 M ∧
  Thesis_I_II_q46_a4 M ∧
  Thesis_I_II_q46_a5 M ∧
  Thesis_I_II_q46_a6 M ∧
  Thesis_I_II_q46_a7 M ∧
  Thesis_I_II_q46_a8 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_II_Q42_Q46_DePassionibus`.
Conjoins the five active `ImplicitPremises` (`IP-0421`..`IP-0425`), full packet-faithful
*Disputatio* soundness (including all 6 non-bijective articles), and all core doctrinal
theses across all 24 articles of ST I-II, qq. 42–46, while keeping 13th-century
`PhysicalCosmology` modularly detached.
-/
def RespondeoBody (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ42_DeObiectoTimoris M ∧
  CoreQ43_DeCausaTimoris M ∧
  CoreQ44_DeEffectibusTimoris M ∧
  CoreQ45_DeAudacia M ∧
  CoreQ46_DeIra M

/-! ## Question 42: De obiecto timoris (`I-II.q42.a1` – `I-II.q42.a6`) -/

/--
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Fear implies appetitive avoidance and therefore regards evil primo et per se (IP-0421), attaining good only secundum quid insofar as evil is the privation of a loved good or a good power can inflict harm. Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q42_a1 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.timorEstFugaAppetitus ∧
    M.timorPerSeRespicitMalum ∧
    M.bonumSubHabitudineAdMalumTimetur ∧
    (M.distinctioMalumEtPrivatio.idemRe ⟨"malum"⟩ ⟨"privatioBoni"⟩ ∧
     M.distinctioMalumEtPrivatio.differensRatione ⟨"malum"⟩ ⟨"privatioBoni"⟩) ∧
    (¬ M.timorObiectumBonumQual.simpliciter () ∧
     M.timorObiectumBonumQual.secundumQuid .utPrivatioBoniAmati ()) ∧
    M.timorObiectumBonumQual.secundumQuid .utCausaPotensNocere () ∧
    ¬ M.bonumPerSeUtBonumEstObiectumTimoris ∧
    M.ip.ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas ∧
    M.graph_I_II_q42_a1.bijective = false ∧
    ¬ Function.Surjective M.target_q42_a1 ∧
    (M.directResp_q42_a1 .obj1 ∧ M.directResp_q42_a1 .obj2 ∧ M.directResp_q42_a1 .obj3) ∧
    (M.hasDirectRespNode .I_II_q42_a1 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q42_a1 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q42_a1 (.obj 3)) := by
  obtain ⟨hIP, hDisp, hQ42, _, _, _, _⟩ := hB
  rcases hQ42.1 with ⟨hFuga, hPerSe, hHab, hId, hDiff, hNoSimp, hSec1, hSec2, hNoBon⟩
  have hBr := M.ip.bridge_ip_0421_obiectum_timoris hIP.1
  rcases hDisp with ⟨_, _, hDirect, hG42a1, hT42a1, hD1, hD2, hD3, _⟩
  have hBij : M.graph_I_II_q42_a1.bijective = false := by
    rw [hG42a1]
    rfl
  have hNonSurj : ¬ Function.Surjective M.target_q42_a1 := by
    rw [hT42a1]
    exact disputatio_non_bijective_witnesses.1
  exact ⟨hFuga, hPerSe, hHab, ⟨hId, hDiff⟩,
    hBr.1 M.timorObiectumBonumQual () .utPrivatioBoniAmati hNoSimp hSec1,
    hSec2, hNoBon, hIP.1, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q42_a1 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q42_a1 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q42_a1 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q42.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Possibile", "PassioAnimae"]
@english_summary "Corruptive evil of nature is an object of fear insofar as it is apprehended through phantasia as a future evil near at hand with some hope of escape (IP-0421); evils perceived as utterly remote or inevitable are not feared."
-/
theorem thm_I_II_q42_a2 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.malumNaturaeEstMalumCorruptivum ∧
    M.timorExPhantasiaFuturiMali ∧
    M.malumNaturaeTimeturUtPropinquumCumSpeEvasionis ∧
    ¬ M.malumRemotumVelInevitabileTimetur ∧
    M.hasDisputatioEdge .I_II_q42_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ42, _, _, _, _⟩ := hB
  rcases hQ42.2.1 with ⟨hCorr, hPhan, hProp, hNoRem⟩
  have hEdge := hDisp.2.1 .I_II_q42_a2
  exact ⟨hCorr, hPhan, hProp, hNoRem,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q42.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "CausaEfficiens"]
@english_summary "Because fear arises from an extrinsic cause while the human will is the proper cause of sin, the evil of sin is not feared simpliciter in its voluntary nature (IP-0421), only secundum quid insofar as an extrinsic cause strongly inclines one to sin."
-/
theorem thm_I_II_q42_a3 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.obiectumTimorisExCausaExtrinseca ∧
    M.voluntasEstPropriaCausaCulpae ∧
    (¬ M.timorMalumCulpaeQual.simpliciter () ∧
     M.timorMalumCulpaeQual.secundumQuid .exCausaExtrinsecaInclinante ()) ∧
    ¬ M.malumCulpaeProprieTimetur ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.hasDisputatioEdge .I_II_q42_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a3 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a3 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a3 ⟨4, .obj 4, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ42, _, _, _, _⟩ := hB
  rcases hQ42.2.2.1 with ⟨hExt, hVol, hNoSimp, hSec, hNoProp⟩
  have hBr := M.ip.bridge_ip_0421_obiectum_timoris hIP.1
  have hEdge := hDisp.2.1 .I_II_q42_a3
  exact ⟨hExt, hVol,
    hBr.1 M.timorMalumCulpaeQual () .exCausaExtrinsecaInclinante hNoSimp hSec,
    hNoProp, hBr.2,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨4, .obj 4, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q42.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Fear itself is feared secundum quid insofar as it is a passion caused by an imminent extrinsic evil, not simpliciter insofar as the lower appetite obeys reason and can be driven away (IP-0421). Non-bijective Disputatio: 2 OBJ, 2 SC, 3 RES (RES_3->SC_1 qualifiedSedContra)."
-/
theorem thm_I_II_q42_a4 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.timorPartimExExtrinsecoPartimSubVoluntate ∧
    M.timorUtPassioImminensTimetur ∧
    (¬ M.timorTimorisQual.simpliciter () ∧
     M.timorTimorisQual.secundumQuid .exCausaExtrinsecaUtPassio ()) ∧
    ¬ M.timorSubiectusRationiTimetur ∧
    M.graph_I_II_q42_a4.bijective = false ∧
    M.target_q42_a4 .res3 = .sc 1 ∧
    M.hasDisputatioEdge .I_II_q42_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a4 ⟨3, .sc 1, .qualifiedSedContra⟩ := by
  obtain ⟨hIP, hDisp, hQ42, _, _, _, _⟩ := hB
  rcases hQ42.2.2.2.1 with ⟨hPart, hPass, hNoSimp, hSec, hNoSub⟩
  have hBr := M.ip.bridge_ip_0421_obiectum_timoris hIP.1
  rcases hDisp with ⟨_, hEdgeAll, _, _, _, _, _, _, hG42a4, hT42a4, _⟩
  have hBij : M.graph_I_II_q42_a4.bijective = false := by
    rw [hG42a4]
    rfl
  have hSC : M.target_q42_a4 .res3 = .sc 1 := by
    rw [hT42a4]
    rfl
  have hEdge := hEdgeAll .I_II_q42_a4
  exact ⟨hPart, hPass,
    hBr.1 M.timorTimorisQual () .exCausaExtrinsecaUtPassio hNoSimp hSec,
    hNoSub, hBij, hSC,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .sc 1, .qualifiedSedContra⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q42.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio"]
@english_summary "Sudden and unwonted evils are especially feared because lack of premeditation makes the evil appear greater and surprise deprives the subject of protective remedies (IP-0421)."
-/
theorem thm_I_II_q42_a5 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.repentinaApparentMaiora ∧
    M.praemeditatioDiminuitMagnitudinemMali ∧
    M.repentinaAuferuntRemedia ∧
    ¬ M.repentinaMinuuntTimorem ∧
    M.hasDisputatioEdge .I_II_q42_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a5 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a5 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, hQ42, _, _, _, _⟩ := hB
  rcases hQ42.2.2.2.2.1 with ⟨hMaj, hPraem, hRem, hNoMin⟩
  have hEdge := hDisp.2.1 .I_II_q42_a5
  exact ⟨hMaj, hPraem, hRem, hNoMin,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q42.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter"]
@english_summary "Evils without easy remedy are feared most because temporal duration scales the magnitude of evil and irremediable harms are apprehended as enduring or perpetual (IP-0421)."
-/
theorem thm_I_II_q42_a6 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.diuturnitasAugetMalum ∧
    M.irremeabiliaApparentPerpetua ∧
    M.irremeabiliaMagisTimentur ∧
    ¬ M.irremeabiliaMinuuntTimorem ∧
    M.hasDisputatioEdge .I_II_q42_a6 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a6 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q42_a6 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, hQ42, _, _, _, _⟩ := hB
  rcases hQ42.2.2.2.2.2 with ⟨hDiut, hPerp, hMag, hNoMin⟩
  have hEdge := hDisp.2.1 .I_II_q42_a6
  exact ⟨hDiut, hPerp, hMag, hNoMin,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/-! ## Question 43: De causa timoris (`I-II.q43.a1` – `I-II.q43.a2`) -/

/--
@provenance st_id="I-II.q43.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "CausaEfficiens", "IdemRe", "DifferensRatione"]
@english_summary "Because objects specify passions as forms specify things, love is a cause of fear by way of material disposition (IP-0422), rendering the privation of the beloved good an evil to be feared."
-/
theorem thm_I_II_q43_a1 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.obiectumPassionisEstUtForma ∧
    M.causaObiectiEstCausaPassionis ∧
    M.amorEstCausaTimorisMaterialisDispositive ∧
    ¬ M.timorPraeceditOmnemAmorem ∧
    M.ip.ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris ∧
    M.hasDisputatioEdge .I_II_q43_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q43_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q43_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ43, _, _, _⟩ := hB
  rcases hQ43.1 with ⟨hForm, hCaus, hAmor, hNoPrec⟩
  have hEdge := hDisp.2.1 .I_II_q43_a1
  exact ⟨hForm, hCaus, hAmor, hNoPrec, hIP.2.1,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q43.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "CausaEfficiens", "Virtus"]
@english_summary "On the part of the fearing subject, measured defect of power is per se the material cause of fear (IP-0422); on the part of the feared agent, power and strength are per se the efficient cause, while defect (e.g., injustice) moves only per accidens."
-/
theorem thm_I_II_q43_a2 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.defectusPotentiaePerSeCausaMaterialisTimoris ∧
    M.defectusTimorisCumMensura ∧
    M.virtusEtRoburPerSeCausaEfficiensTimoris ∧
    M.defectusAgentisPerAccidensCausaTimoris ∧
    ¬ M.defectusAgentisPerSeCausaTimoris ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (M.distinctioMalumEtPrivatio.idemRe ⟨"malum"⟩ ⟨"privatioBoni"⟩ ∧
     M.distinctioMalumEtPrivatio.differensRatione ⟨"malum"⟩ ⟨"privatioBoni"⟩) ∧
    M.hasDisputatioEdge .I_II_q43_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q43_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q43_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ42, hQ43, _, _, _⟩ := hB
  rcases hQ43.2 with ⟨hDefMat, hMens, hVirt, hDefAcc, hNoDefPerSe⟩
  rcases hQ42.1 with ⟨_, _, _, hId, hDiff, _⟩
  have hBr := M.ip.bridge_ip_0422_causa_timoris hIP.2.1
  have hEdge := hDisp.2.1 .I_II_q43_a2
  exact ⟨hDefMat, hMens, hVirt, hDefAcc, hNoDefPerSe, hBr.1,
    hBr.2 M.distinctioMalumEtPrivatio ⟨"malum"⟩ ⟨"privatioBoni"⟩ hId hDiff,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 44: De effectibus timoris (`I-II.q44.a1` – `I-II.q44.a4`) -/

/--
@provenance st_id="I-II.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura"]
@english_summary "Because bodily transmutation is proportionate as material element to the soul's appetitive movement as formal element (IP-0423), fear's appetitive contraction from powerlessness induces inward bodily contraction."
-/
theorem thm_I_II_q44_a1 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.motusAppetitivusFormaleTransmutatioMateriale ∧
    M.timorCausatContractionemAppetitus ∧
    M.contractioCorporalisProportionaturAppetitivae ∧
    ¬ M.timorCausatDilatationem ∧
    M.ip.ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta ∧
    M.hasDisputatioEdge .I_II_q44_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q44_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q44_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ44, _, _⟩ := hB
  rcases hQ44.1 with ⟨hForm, hContr, hProp, hNoDil⟩
  have hEdge := hDisp.2.1 .I_II_q44_a1
  exact ⟨hForm, hContr, hProp, hNoDil, hIP.2.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q44.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Fear makes men anxious to seek counsel (secundum quid via solicitude in great matters), yet hinders right judgment in giving good counsel (simpliciter) because passion distorts apprehended magnitudes (IP-0423). Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1->OBJ_2, RES_2->OBJ_3), DirectResp: OBJ_1."
-/
theorem thm_I_II_q44_a2 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.passioMagnificatVelMinuitApparens ∧
    M.passioImpeditBeneConsiliari ∧
    (¬ M.timorConsiliativusQual.simpliciter () ∧
     M.timorConsiliativusQual.secundumQuid .sollicitudoQuaerendiConsilium ()) ∧
    M.graph_I_II_q44_a2.bijective = false ∧
    ¬ Function.Surjective M.target_q44_a2 ∧
    M.directResp_q44_a2 .obj1 ∧
    M.hasDirectRespNode .I_II_q44_a2 (.obj 1) ∧
    M.hasDisputatioEdge .I_II_q44_a2 ⟨1, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q44_a2 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ44, _, _⟩ := hB
  rcases hQ44.2.1 with ⟨hMag, hImp, hNoSimp, hSec⟩
  have hBr := M.ip.bridge_ip_0423_effectus_timoris hIP.2.2.1
  rcases hDisp with ⟨_, hEdgeAll, hDirect, _, _, _, _, _, _, _, hG44a2, hT44a2, hD44a2, _⟩
  have hBij : M.graph_I_II_q44_a2.bijective = false := by
    rw [hG44a2]
    rfl
  have hNonSurj : ¬ Function.Surjective M.target_q44_a2 := by
    rw [hT44a2]
    exact disputatio_non_bijective_witnesses.2.1
  have hEdge := hEdgeAll .I_II_q44_a2
  exact ⟨hMag, hImp,
    hBr.1 M.timorConsiliativusQual () .sollicitudoQuaerendiConsilium hNoSimp hSec,
    hBij, hNonSurj, hD44a2,
    (hDirect .I_II_q44_a2 (.obj 1)).mpr (by simp [disputatioOf]),
    (hEdge ⟨1, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q44.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Natura", "ActusHumanus", "ActusHominis"]
@english_summary "Inward contraction in fear cools outer bodily members, causing failure of motive control and involuntary trembling (IP-0423). Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1->OBJ_1, RES_2->OBJ_3), DirectResp: OBJ_2."
-/
theorem thm_I_II_q44_a3 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    (∀ C : PhysicalCosmology, C.elementaQuattuorLocusNat → M.contractioFrigidatExteriora) ∧
    M.tremorExDefectuVirtutisMotivis ∧
    ¬ M.timorStabilitMembraExteriora ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.graph_I_II_q44_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q44_a3 ∧
    M.directResp_q44_a3 .obj2 ∧
    M.hasDirectRespNode .I_II_q44_a3 (.obj 2) ∧
    M.hasDisputatioEdge .I_II_q44_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q44_a3 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ44, _, _⟩ := hB
  rcases hQ44.2.2.1 with ⟨hFrig, hTrem, hNoStab⟩
  have hBr := M.ip.bridge_ip_0423_effectus_timoris hIP.2.2.1
  rcases hDisp with ⟨_, hEdgeAll, hDirect, _, _, _, _, _, _, _, _, _, _, hG44a3, hT44a3, hD44a3, _⟩
  have hBij : M.graph_I_II_q44_a3.bijective = false := by
    rw [hG44a3]
    rfl
  have hNonSurj : ¬ Function.Surjective M.target_q44_a3 := by
    rw [hT44a3]
    exact disputatio_non_bijective_witnesses.2.2.1
  have hEdge := hEdgeAll .I_II_q44_a3
  exact ⟨hFrig, hTrem, hNoStab, hBr.2, hBij, hNonSurj, hD44a3,
    (hDirect .I_II_q44_a3 (.obj 2)).mpr (by simp [disputatioOf]),
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q44.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Because the soul moves exterior acts as principal mover through bodily instruments, fear inherently hinders execution via bodily cooling and in excess via disturbing reason, whereas moderate fear aids the soul's action through solicitude (IP-0423). Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1->OBJ_2, RES_2->OBJ_3), DirectResp: OBJ_1."
-/
theorem thm_I_II_q44_a4 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.animaPrimumMovensMembraInstrumenta ∧
    M.timorModeratusAdiuvatSollicitudine ∧
    (¬ M.timorImpeditOpusQual.simpliciter () ∧
     M.timorImpeditOpusQual.secundumQuid .defectusInstrumentiCorporalis ()) ∧
    M.timorImpeditOpusQual.secundumQuid .perturbatioRationisExExcessu () ∧
    ¬ M.timorSemperAdiuvatSineImpedimento ∧
    M.graph_I_II_q44_a4.bijective = false ∧
    ¬ Function.Surjective M.target_q44_a4 ∧
    M.directResp_q44_a4 .obj1 ∧
    M.hasDirectRespNode .I_II_q44_a4 (.obj 1) ∧
    M.hasDisputatioEdge .I_II_q44_a4 ⟨1, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q44_a4 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ44, _, _⟩ := hB
  rcases hQ44.2.2.2 with ⟨hAnim, hMod, hNoSimp, hSec1, hSec2, hNoSemp⟩
  have hBr := M.ip.bridge_ip_0423_effectus_timoris hIP.2.2.1
  rcases hDisp with ⟨_, hEdgeAll, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, _, hG44a4, hT44a4, hD44a4, _⟩
  have hBij : M.graph_I_II_q44_a4.bijective = false := by
    rw [hG44a4]
    rfl
  have hNonSurj : ¬ Function.Surjective M.target_q44_a4 := by
    rw [hT44a4]
    exact disputatio_non_bijective_witnesses.2.1
  have hEdge := hEdgeAll .I_II_q44_a4
  exact ⟨hAnim, hMod,
    hBr.1 M.timorImpeditOpusQual () .defectusInstrumentiCorporalis hNoSimp hSec1,
    hSec2, hNoSemp, hBij, hNonSurj, hD44a4,
    (hDirect .I_II_q44_a4 (.obj 1)).mpr (by simp [disputatioOf]),
    (hEdge ⟨1, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 45: De audacia (`I-II.q45.a1` – `I-II.q45.a4`) -/

/--
@provenance st_id="I-II.q45.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus"]
@english_summary "Because contraries are maximally distant, daring is directly contrary to fear: fear flees threatening harm as victorious over the subject, whereas daring attacks imminent danger for victory over it (IP-0424)."
-/
theorem thm_I_II_q45_a1 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.contrariaMaximeDistant ∧
    M.timorRefugitVictusAudaciaAggrediturVincens ∧
    M.audaciaEstContrariaTimori ∧
    ¬ M.audaciaNonOpponiturTimori ∧
    M.ip.ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva ∧
    M.hasDisputatioEdge .I_II_q45_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ45, _⟩ := hB
  rcases hQ45.1 with ⟨hDist, hRef, hContr, hNoOpp⟩
  have hEdge := hDisp.2.1 .I_II_q45_a1
  exact ⟨hDist, hRef, hContr, hNoOpp, hIP.2.2.2.1,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Motus"]
@english_summary "Because appetitive movements per accidens follow movements per se (IP-0424), daring (pursuing fearful evil for victory) ensues from hope (pursuing arduous good), just as despair ensues from fear."
-/
theorem thm_I_II_q45_a2 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.motusPerAccidensSequiturMotumPerSe ∧
    M.audaciaSequiturSpem ∧
    M.desperatioSequiturTimorem ∧
    ¬ M.audaciaPerSePraeceditSpem ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.hasDisputatioEdge .I_II_q45_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a2 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ45, _⟩ := hB
  rcases hQ45.2.1 with ⟨hSeq, hAud, hDesp, hNoPrec⟩
  have hBr := M.ip.bridge_ip_0424_audacia_et_fortitudo hIP.2.2.2.1
  have hEdge := hDisp.2.1 .I_II_q45_a2
  exact ⟨hSeq, hAud, hDesp, hNoPrec, hBr.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q45.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Possibile", "PassioAnimae"]
@english_summary "Daring is caused by whatever arouses hope of possible victory (through one's own resources, allies, or divine aid) or banishes causes of fear (IP-0424); mere defect without hope cannot cause daring."
-/
theorem thm_I_II_q45_a3 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.causaAudaciaeExcitandoSpemVelTollendoTimorem ∧
    M.existimatioPossibilitatisVictoriaeCausatAudaciam ∧
    ¬ M.defectusSineSpeCausatAudaciam ∧
    M.hasDisputatioEdge .I_II_q45_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a3 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a3 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ45, _⟩ := hB
  rcases hQ45.2.2.1 with ⟨hCaus, hEx, hNoDef⟩
  have hEdge := hDisp.2.1 .I_II_q45_a3
  exact ⟨hCaus, hEx, hNoDef,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Virtus", "PassioAnimae"]
@english_summary "Because sensitive apprehension judges instantaneously without discursive comparison, the merely daring are more eager at first and give way when actual danger exceeds expectation, whereas rational fortitude deliberates beforehand and endures for bonum virtutis (IP-0424)."
-/
theorem thm_I_II_q45_a4 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.apprehensioSensitivaInstantaneaNonCollativa ∧
    M.ratioDiscutitDifficultates ∧
    M.audacesPromptioresInPrincipioQuamInPericulo ∧
    M.fortesPerseverantPropterBonumVirtutis ∧
    ¬ M.audacesPerseverantMagisQuamFortes ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    M.hasDisputatioEdge .I_II_q45_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a4 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q45_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ45, _⟩ := hB
  rcases hQ45.2.2.2 with ⟨hInst, hRat, hProm, hFort, hNoPers⟩
  have hBr := M.ip.bridge_ip_0424_audacia_et_fortitudo hIP.2.2.2.1
  have hEdge := hDisp.2.1 .I_II_q45_a4
  exact ⟨hInst, hRat, hProm, hFort, hNoPers, hBr.2,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 46: De ira (`I-II.q46.a1` – `I-II.q46.a8`) -/

/--
@provenance st_id="I-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid"]
@english_summary "Anger is a special passion simpliciter by predication and is not a general cause of other passions, yet is general secundum quid by concurrence of causes (inflicted sorrow together with desire and hope of possible revenge, IP-0425)."
-/
theorem thm_I_II_q46_a1 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.iraEstPassioSpecialisPerPraedicationem ∧
    M.iraNonEstCausaAliarumPassionum ∧
    M.iraRequiritTristitiamDesideriumEtSpemVindictae ∧
    (¬ M.iraPassioGeneralisQual.simpliciter () ∧
     M.iraPassioGeneralisQual.secundumQuid .perConcursumCausarum ()) ∧
    M.ip.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia ∧
    M.hasDisputatioEdge .I_II_q46_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.1 with ⟨hSpec, hNoCaus, hReq, hNoSimp, hSec⟩
  have hBr := M.ip.bridge_ip_0425_ira_et_iustitia hIP.2.2.2.2
  have hEdge := hDisp.2.1 .I_II_q46_a1
  exact ⟨hSpec, hNoCaus, hReq,
    hBr.2.2 M.iraPassioGeneralisQual () .perConcursumCausarum hNoSimp hSec,
    hIP.2.2.2.2,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio"]
@english_summary "Following complex apprehension, anger always tends to two objects: vengeance sought under the aspect of good and the injurious person regarded under the aspect of evil (IP-0425). Non-bijective Disputatio: 3 OBJ, 2 SC, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q46_a2 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.apprehensioComplexaFundatIram ∧
    M.iraRespicitVindictamUtBonum ∧
    M.iraRespicitNocentemUtMalum ∧
    M.iraSemperRespicitDuoObiecta ∧
    ¬ M.iraRespicitTantumUnumObiectum ∧
    M.graph_I_II_q46_a2.bijective = false ∧
    ¬ Function.Surjective M.target_q46_a2 ∧
    (M.directResp_q46_a2 .obj1 ∧ M.directResp_q46_a2 .obj2 ∧ M.directResp_q46_a2 .obj3) ∧
    (M.hasDirectRespNode .I_II_q46_a2 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q46_a2 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q46_a2 (.obj 3)) := by
  obtain ⟨_, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.2.1 with ⟨hComp, hVind, hNoc, hDuo, hNoUnum⟩
  rcases hDisp with ⟨_, _, hDirect, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hG46a2, hT46a2, hD1, hD2, hD3⟩
  have hBij : M.graph_I_II_q46_a2.bijective = false := by
    rw [hG46a2]
    rfl
  have hNonSurj : ¬ Function.Surjective M.target_q46_a2 := by
    rw [hT46a2]
    exact disputatio_non_bijective_witnesses.1
  exact ⟨hComp, hVind, hNoc, hDuo, hNoUnum, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q46_a2 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q46_a2 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q46_a2 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus"]
@english_summary "Because both the vengeance sought and the injurious person attacked by anger involve elevation and arduousness, anger resides in the irascible faculty rather than the concupiscible (IP-0425)."
-/
theorem thm_I_II_q46_a3 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.irascibilisRespicitBonumEtMalumArduum ∧
    M.obiectaIraeHabentArduitatem ∧
    M.iraEstInIrascibili ∧
    ¬ M.iraEstInConcupiscibili ∧
    M.hasDisputatioEdge .I_II_q46_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.2.2.1 with ⟨hIrasc, hArd, hInIr, hNoConc⟩
  have hEdge := hDisp.2.1 .I_II_q46_a3
  exact ⟨hIrasc, hArd, hInIr, hNoConc,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q46.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "PassioAnimae"]
@english_summary "Because vengeance implies comparing the punishment to be inflicted with the injury received, and comparing and inferring are acts of reason, anger requires an act of reason (IP-0425)."
-/
theorem thm_I_II_q46_a4 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.vindictaImportatCollationemPoenaeAdNocumentum ∧
    M.collatioEstActusRationis ∧
    M.iraRequiritActumRationis ∧
    ¬ M.iraFitSineOmniActuRationis ∧
    M.hasDisputatioEdge .I_II_q46_a4 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.2.2.2.1 with ⟨hVind, hColl, hReq, hNoSine⟩
  have hEdge := hDisp.2.1 .I_II_q46_a4
  exact ⟨hVind, hColl, hReq, hNoSine,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q46.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Desire is more natural as to its object and generic animal nature, whereas anger is more natural secundum quid as to man's specific rational nature and individual disposition (IP-0425); core psychological comparison holds invariantly without 13th-century humoral physics."
-/
theorem thm_I_II_q46_a5 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.concupiscentiaNaturaliorExObiectoEtGenereAnimali ∧
    M.iraNaturaliorExSpecieRationali ∧
    M.iraNaturaliorExComplexioneIndividuali ∧
    (¬ M.iraNaturaliorConcupiscentiaQual.simpliciter () ∧
     M.iraNaturaliorConcupiscentiaQual.secundumQuid .secundumNaturamSpecificamRationalem ()) ∧
    M.iraNaturaliorConcupiscentiaQual.secundumQuid .secundumComplexionemIndividualem () ∧
    ¬ M.concupiscentiaNaturaliorSecundumRationemSpecificam ∧
    M.hasDisputatioEdge .I_II_q46_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a5 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a5 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.2.2.2.2.1 with ⟨hConcNat, hIraSpec, hIraComp, hNoSimp, hSec1, hSec2, hNoConcSpec⟩
  have hBr := M.ip.bridge_ip_0425_ira_et_iustitia hIP.2.2.2.2
  have hEdge := hDisp.2.1 .I_II_q46_a5
  exact ⟨hConcNat, hIraSpec, hIraComp,
    hBr.2.2 M.iraNaturaliorConcupiscentiaQual () .secundumNaturamSpecificamRationalem hNoSimp hSec1,
    hSec2, hNoConcSpec,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q46.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "Ratio"]
@english_summary "Hatred is graver than anger: both share the same material object (evil to another), yet hatred wills evil as evil simpliciter, whereas anger wills evil sub ratione iusti vindicativi, failing only in obeying reason's precept (IP-0425)."
-/
theorem thm_I_II_q46_a6 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.iraEtOdiumIdemObiectumMateriale ∧
    M.iraAppetitMalumSubRationeIustiVindicativi ∧
    M.odiumAppetitMalumUtMalumSimpliciter ∧
    M.odiumEstGraviusIra ∧
    ¬ M.iraEstGraviorOdio ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    M.hasDisputatioEdge .I_II_q46_a6 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a6 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a6 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.2.2.2.2.2.1 with ⟨hMat, hSubIust, hUtMal, hGrav, hNoGrav⟩
  have hBr := M.ip.bridge_ip_0425_ira_et_iustitia hIP.2.2.2.2
  have hEdge := hDisp.2.1 .I_II_q46_a6
  exact ⟨hMat, hSubIust, hUtMal, hGrav, hNoGrav, hBr.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q46.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "MediumRationis"]
@english_summary "Because vengeance sought in anger is an act of justice and injury suffered is an act of injustice, anger is directed only toward those to whom there is an alterity relation of justice or injustice (IP-0425)."
-/
theorem thm_I_II_q46_a7 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    (M.relatioIurisIrae.ipsaResIusta M.resVindictae ∧
     M.relatioIurisIrae.estAlteritas M.resVindictae) ∧
    M.vindictaEstActusIustitiaeNocumentumIniustitiae ∧
    M.iraSolumAdIllosAdQuosEstIustitiaVelIniustitia ∧
    ¬ M.iraEstAdIndifferentesSineOmniRationeIuris ∧
    M.hasDisputatioEdge .I_II_q46_a7 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a7 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a7 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.2.2.2.2.2.2.1 with ⟨hIust, hAlt, hVind, hSolum, hNoInd⟩
  have hBr := M.ip.bridge_ip_0425_ira_et_iustitia hIP.2.2.2.2
  have hEdge := hDisp.2.1 .I_II_q46_a7
  exact ⟨hBr.1 M.relatioIurisIrae M.resVindictae hIust hAlt,
    hVind, hSolum, hNoInd,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q46.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus"]
@english_summary "Damascene and Gregory of Nyssa suitably assign three species of anger (fel/cholos, mania/menis, furor/kotos) according to what gives increase to anger: quickness of onset, lingering grief in memory, and unrelenting desire for vengeance (IP-0425)."
-/
theorem thm_I_II_q46_a8 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.speciesIraeSecundumAugmentumAssignantur ∧
    M.speciesIraeTres .felCholos ∧
    M.speciesIraeTres .maniaMenis ∧
    M.speciesIraeTres .furorKotos ∧
    ¬ M.speciesIraeSuntTantumDuae ∧
    M.hasDisputatioEdge .I_II_q46_a8 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a8 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q46_a8 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ46⟩ := hB
  rcases hQ46.2.2.2.2.2.2.2 with ⟨hAug, hTres, hNoDuae⟩
  have hEdge := hDisp.2.1 .I_II_q46_a8
  exact ⟨hAug, hTres .felCholos, hTres .maniaMenis, hTres .furorKotos, hNoDuae,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Landmark Cluster & Physics-Invariance Theorems -/

/--
Aggregate certificate tying together all 24 article theorems and all 6 explicitly non-bijective
*Disputatio* resolutions across `I_II_Q42_Q46_DePassionibus`.
-/
theorem thm_cluster_all_24 (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    (M.timorPerSeRespicitMalum ∧ M.graph_I_II_q42_a1.bijective = false) ∧
    M.malumNaturaeTimeturUtPropinquumCumSpeEvasionis ∧
    ¬ M.malumCulpaeProprieTimetur ∧
    (M.timorUtPassioImminensTimetur ∧ M.graph_I_II_q42_a4.bijective = false) ∧
    M.repentinaApparentMaiora ∧
    M.irremeabiliaMagisTimentur ∧
    M.amorEstCausaTimorisMaterialisDispositive ∧
    M.virtusEtRoburPerSeCausaEfficiensTimoris ∧
    M.timorCausatContractionemAppetitus ∧
    (M.passioImpeditBeneConsiliari ∧ M.graph_I_II_q44_a2.bijective = false) ∧
    (M.tremorExDefectuVirtutisMotivis ∧ M.graph_I_II_q44_a3.bijective = false) ∧
    (M.timorModeratusAdiuvatSollicitudine ∧ M.graph_I_II_q44_a4.bijective = false) ∧
    M.audaciaEstContrariaTimori ∧
    M.audaciaSequiturSpem ∧
    M.existimatioPossibilitatisVictoriaeCausatAudaciam ∧
    M.fortesPerseverantPropterBonumVirtutis ∧
    M.iraEstPassioSpecialisPerPraedicationem ∧
    (M.iraSemperRespicitDuoObiecta ∧ M.graph_I_II_q46_a2.bijective = false) ∧
    M.iraEstInIrascibili ∧
    M.iraRequiritActumRationis ∧
    M.iraNaturaliorExSpecieRationali ∧
    M.odiumEstGraviusIra ∧
    M.iraSolumAdIllosAdQuosEstIustitiaVelIniustitia ∧
    M.speciesIraeSecundumAugmentumAssignantur :=
  ⟨⟨(thm_I_II_q42_a1 M hB).2.1, (thm_I_II_q42_a1 M hB).2.2.2.2.2.2.2.2.1⟩,
   (thm_I_II_q42_a2 M hB).2.2.1,
   (thm_I_II_q42_a3 M hB).2.2.2.1,
   ⟨(thm_I_II_q42_a4 M hB).2.1, (thm_I_II_q42_a4 M hB).2.2.2.2.1⟩,
   (thm_I_II_q42_a5 M hB).1,
   (thm_I_II_q42_a6 M hB).2.2.1,
   (thm_I_II_q43_a1 M hB).2.2.1,
   (thm_I_II_q43_a2 M hB).2.2.1,
   (thm_I_II_q44_a1 M hB).2.1,
   ⟨(thm_I_II_q44_a2 M hB).2.1, (thm_I_II_q44_a2 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q44_a3 M hB).2.1, (thm_I_II_q44_a3 M hB).2.2.2.2.1⟩,
   ⟨(thm_I_II_q44_a4 M hB).2.1, (thm_I_II_q44_a4 M hB).2.2.2.2.2.1⟩,
   (thm_I_II_q45_a1 M hB).2.2.1,
   (thm_I_II_q45_a2 M hB).2.1,
   (thm_I_II_q45_a3 M hB).2.1,
   (thm_I_II_q45_a4 M hB).2.2.2.1,
   (thm_I_II_q46_a1 M hB).1,
   ⟨(thm_I_II_q46_a2 M hB).2.2.2.1, (thm_I_II_q46_a2 M hB).2.2.2.2.2.1⟩,
   (thm_I_II_q46_a3 M hB).2.2.1,
   (thm_I_II_q46_a4 M hB).2.2.1,
   (thm_I_II_q46_a5 M hB).2.1,
   (thm_I_II_q46_a6 M hB).2.2.2.1,
   (thm_I_II_q46_a7 M hB).2.2.1,
   (thm_I_II_q46_a8 M hB).1⟩

/--
Physics-invariance witness: core passion-psychology theorems across `I_II_Q42_Q46_DePassionibus`
(including `I-II.q46.a5`) remain valid even when 13th-century `PhysicalCosmology` is replaced by
`ModernDetachedCosmology`.
-/
theorem passions_physics_invariant
    (Pphys : @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus ModernDetachedCosmology)
    (M : I_II_Q42_Q46_DePassionibusState) (hB : RespondeoBody M) :
    M.timorPerSeRespicitMalum ∧
    M.iraNaturaliorExSpecieRationali ∧
    M.odiumEstGraviusIra ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus.ip_phys_0421_complexio_cholerica_et_calor_cordis
        ModernDetachedCosmology Pphys := by
  refine ⟨(thm_I_II_q42_a1 M hB).2.1,
          (thm_I_II_q46_a5 M hB).2.1,
          (thm_I_II_q46_a6 M hB).2.2.2.1, ?_⟩
  intro h
  exact (@PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus.ip_phys_0421_iff_cosmologia
    ModernDetachedCosmology Pphys).mp h |>.1

end FormalSumma.Adjudicated.I_II_Q42_Q46_DePassionibus
