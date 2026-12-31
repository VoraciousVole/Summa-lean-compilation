import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q107_Q111_DeGubernatione

/-!
@provenance st_id="I.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "ActusPurus", "Virtus", "Ratio", "Habitus", "Habitualiter", "Gratia", "Beatitudo", "Motus", "Imperium", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "QuoadSe", "QuoadNos", "Conveniens", "Possibile"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 107-111 (I_Q107_Q111_DeGubernatione, 25 articles): Speech of the Angels (q. 107), Angelic Hierarchies and Orders (q. 108), Ordering of the Bad Angels (q. 109), Action of Angels on Bodies (q. 110), and Action of Angels on Man (q. 111). Imports Kernel interfaces and ImplicitPremisesI_Q107_Q111_DeGubernatione (IP-1071..IP-1075), explicitly encoding non-bijective Disputatio structures for I.q107.a2, I.q107.a5, and I.q108.a4, and preserving strict PhysicalCosmology invariance for flagged articles I.q109.a2 and I.q111.a4."
-/

namespace FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q107_Q111_DeGubernatione

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 25 articles in cluster `I_Q107_Q111_DeGubernatione`. -/
inductive ArticulusCluster where
  | I_q107_a1 | I_q107_a2 | I_q107_a3 | I_q107_a4 | I_q107_a5
  | I_q108_a1 | I_q108_a2 | I_q108_a3 | I_q108_a4 | I_q108_a5 | I_q108_a6 | I_q108_a7 | I_q108_a8
  | I_q109_a1 | I_q109_a2 | I_q109_a3 | I_q109_a4
  | I_q110_a1 | I_q110_a2 | I_q110_a3 | I_q110_a4
  | I_q111_a1 | I_q111_a2 | I_q111_a3 | I_q111_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q107_a1 => ⟨"I.q107.a1"⟩
  | .I_q107_a2 => ⟨"I.q107.a2"⟩
  | .I_q107_a3 => ⟨"I.q107.a3"⟩
  | .I_q107_a4 => ⟨"I.q107.a4"⟩
  | .I_q107_a5 => ⟨"I.q107.a5"⟩
  | .I_q108_a1 => ⟨"I.q108.a1"⟩
  | .I_q108_a2 => ⟨"I.q108.a2"⟩
  | .I_q108_a3 => ⟨"I.q108.a3"⟩
  | .I_q108_a4 => ⟨"I.q108.a4"⟩
  | .I_q108_a5 => ⟨"I.q108.a5"⟩
  | .I_q108_a6 => ⟨"I.q108.a6"⟩
  | .I_q108_a7 => ⟨"I.q108.a7"⟩
  | .I_q108_a8 => ⟨"I.q108.a8"⟩
  | .I_q109_a1 => ⟨"I.q109.a1"⟩
  | .I_q109_a2 => ⟨"I.q109.a2"⟩
  | .I_q109_a3 => ⟨"I.q109.a3"⟩
  | .I_q109_a4 => ⟨"I.q109.a4"⟩
  | .I_q110_a1 => ⟨"I.q110.a1"⟩
  | .I_q110_a2 => ⟨"I.q110.a2"⟩
  | .I_q110_a3 => ⟨"I.q110.a3"⟩
  | .I_q110_a4 => ⟨"I.q110.a4"⟩
  | .I_q111_a1 => ⟨"I.q111.a1"⟩
  | .I_q111_a2 => ⟨"I.q111.a2"⟩
  | .I_q111_a3 => ⟨"I.q111.a3"⟩
  | .I_q111_a4 => ⟨"I.q111.a4"⟩

/-- Dialectical node inside a Scholastic article (objection or *sed contra*). -/
inductive NodusDisputationis where
  | obj (idx : Nat)
  | sc  (idx : Nat)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the packet *Disputatio* map. -/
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

/-! ### Explicit Finite Indices for Non-Bijective Disputatio Articles (`I.q107.a2`, `I.q107.a5`, `I.q108.a4`) -/

/-- Three-objection index for non-bijective article `I.q107.a2`. -/
inductive Obj_I_q107_a2 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Single-reply index for non-bijective article `I.q107.a2` (`OBJ_1` and `OBJ_2` answered via `DirectResp`). -/
inductive Res_I_q107_a2 where
  | res1
  deriving DecidableEq, Repr

/-- Canonical non-surjective *Disputatio* map for `I.q107.a2` (`RES_1->OBJ_3`, `DirectResp: OBJ_1, OBJ_2`). -/
def disputatioTarget_I_q107_a2 : Res_I_q107_a2 → Obj_I_q107_a2
  | .res1 => .obj3

/-- Three-objection index for non-bijective many-to-many article `I.q107.a5`. -/
inductive Obj_I_q107_a5 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Two-reply index for non-bijective many-to-many article `I.q107.a5`. -/
inductive Res_I_q107_a5 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical many-to-many *Disputatio* relation for `I.q107.a5`:
`RES_1 -> {OBJ_1, OBJ_2}` and `RES_2 -> {OBJ_1, OBJ_2, OBJ_3}`. -/
def disputatioRel_I_q107_a5 : Res_I_q107_a5 → Obj_I_q107_a5 → Prop
  | .res1, .obj1 => True
  | .res1, .obj2 => True
  | .res1, .obj3 => False
  | .res2, .obj1 => True
  | .res2, .obj2 => True
  | .res2, .obj3 => True

/-- Three-objection index for non-bijective article `I.q108.a4`. -/
inductive Obj_I_q108_a4 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Empty reply index for non-bijective article `I.q108.a4` (`0 RES`; all 3 objections via `DirectResp`). -/
inductive Res_I_q108_a4 where
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `I.q108.a4` (`DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatioTarget_I_q108_a4 : Res_I_q108_a4 → Obj_I_q108_a4 :=
  fun r => nomatch r

/-- Exact packet-grounded *Disputatio* signature for all 25 articles in `I_Q107_Q111_DeGubernatione`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q107_a1 => ⟨.I_q107_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q107_a2 => ⟨.I_q107_a2, 3, 1, 1, false,
      [⟨1, .obj 3, .refutedPremise⟩], [.obj 1, .obj 2]⟩
  | .I_q107_a3 => ⟨.I_q107_a3, 2, 1, 2, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], []⟩
  | .I_q107_a4 => ⟨.I_q107_a4, 2, 1, 2, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], []⟩
  | .I_q107_a5 => ⟨.I_q107_a5, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨1, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], []⟩
  | .I_q108_a1 => ⟨.I_q108_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q108_a2 => ⟨.I_q108_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q108_a3 => ⟨.I_q108_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q108_a4 => ⟨.I_q108_a4, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_q108_a5 => ⟨.I_q108_a5, 6, 1, 6, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .distinguishedSecundumQuid⟩,
       ⟨6, .obj 6, .refutedPremise⟩], []⟩
  | .I_q108_a6 => ⟨.I_q108_a6, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q108_a7 => ⟨.I_q108_a7, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q108_a8 => ⟨.I_q108_a8, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q109_a1 => ⟨.I_q109_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q109_a2 => ⟨.I_q109_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q109_a3 => ⟨.I_q109_a3, 2, 1, 2, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], []⟩
  | .I_q109_a4 => ⟨.I_q109_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q110_a1 => ⟨.I_q110_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q110_a2 => ⟨.I_q110_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q110_a3 => ⟨.I_q110_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q110_a4 => ⟨.I_q110_a4, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q111_a1 => ⟨.I_q111_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q111_a2 => ⟨.I_q111_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q111_a3 => ⟨.I_q111_a3, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q111_a4 => ⟨.I_q111_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Threefold mode of presence of an intelligible object in the intellect (`I.q107.a1`). -/
inductive GradusIntelligibilis where
  | habitualiter
  | inActuConsideratum
  | adAliudRelatum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) separating illumination from speech alone (`I.q107.a2`). -/
inductive RespectusLocutionisAngeli where
  | illuminatioExPrimaVeritate
  | locutioTantumExVoluntateCreata
  deriving DecidableEq, Repr

/-- Twofold ordering of mental concept to another (`I.q107.a3`). -/
inductive ModusOrdinandiAdAlterum where
  | utCommunicansAlterius
  | utAccipiensAbAltero
  deriving DecidableEq, Repr

/-- Three angelic hierarchies distinguished by mode of knowing created types (`I.q108.a1`, `a. 6`). -/
inductive HierarchiaAngelica where
  | primaHierarchia
  | mediaHierarchia
  | infimaHierarchia
  deriving DecidableEq, Repr

/-- Nine canonical angelic orders (`I.q108.a5`–`a. 6`). -/
inductive OrdoAngelicus where
  | seraphim
  | cherubim
  | throni
  | dominationes
  | virtutes
  | potestates
  | principatus
  | archangeli
  | angeli
  deriving DecidableEq, Repr

/-- Threefold mode of attribute possession in coordinated things (`I.q108.a5`). -/
inductive ModusAttributionis where
  | perProprietatem
  | perExcessum
  | perParticipationem
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for equality of angels in one order (`I.q108.a3 ad 1`). -/
inductive RespectusAequalitatisOrdinis where
  | secundumCommunemSimilitudinem
  | secundumOmnesGradus
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for demonic participation in angelic orders (`I.q109.a1`). -/
inductive RespectusOrdinisDaemonum where
  | secundumGloriamConsummatae
  | secundumGratiamImperfectamPraeteritam
  | secundumNaturamIntegrum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for miracles (`I.q110.a4`). -/
inductive RespectusMiraculi where
  | simpliciterPraeterTotamNaturam
  | quoadNosIgnorataVirtute
  deriving DecidableEq, Repr

/-- Twofold manner of altering human senses (`I.q111.a4`). -/
inductive RespectusImmutationisSensus where
  | abExterioriSensibile
  | abInterioriSpiritusEtHumores
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemmas (`I.q107.a2`, `I.q107.a5`, `I.q108.a4`) -/

/-- Structural witnesses certifying that `I.q107.a2`, `I.q107.a5`, and `I.q108.a4` are strictly
non-bijective *Disputatio* articles. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_I_q107_a2 ∧
    (∀ f : Res_I_q107_a5 → Obj_I_q107_a5, ¬ Function.Surjective f) ∧
    (disputatioRel_I_q107_a5 .res1 .obj1 ∧
     disputatioRel_I_q107_a5 .res1 .obj2 ∧
     ¬ disputatioRel_I_q107_a5 .res1 .obj3 ∧
     disputatioRel_I_q107_a5 .res2 .obj1 ∧
     disputatioRel_I_q107_a5 .res2 .obj2 ∧
     disputatioRel_I_q107_a5 .res2 .obj3) ∧
    ¬ Function.Surjective disputatioTarget_I_q108_a4 ∧
    (disputatioOf .I_q107_a2).bijective = false ∧
    (disputatioOf .I_q107_a5).bijective = false ∧
    (disputatioOf .I_q108_a4).bijective = false ∧
    .obj 1 ∈ (disputatioOf .I_q107_a2).directResp ∧
    .obj 2 ∈ (disputatioOf .I_q107_a2).directResp ∧
    .obj 1 ∈ (disputatioOf .I_q108_a4).directResp ∧
    .obj 2 ∈ (disputatioOf .I_q108_a4).directResp ∧
    .obj 3 ∈ (disputatioOf .I_q108_a4).directResp := by
  refine ⟨?_, ?_, ⟨trivial, trivial, id, trivial, trivial, trivial⟩, ?_,
    rfl, rfl, rfl, by simp [disputatioOf], by simp [disputatioOf],
    by simp [disputatioOf], by simp [disputatioOf], by simp [disputatioOf]⟩
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj1
    cases r
    cases hr
  · intro f hSurj
    obtain ⟨r1, hr1⟩ := hSurj .obj1
    obtain ⟨r2, hr2⟩ := hSurj .obj2
    obtain ⟨r3, hr3⟩ := hSurj .obj3
    cases r1 <;> cases r2 <;> cases r3 <;>
      first
      | exact absurd (hr1.symm.trans hr2) (by decide)
      | exact absurd (hr1.symm.trans hr3) (by decide)
      | exact absurd (hr2.symm.trans hr3) (by decide)
  · intro hSurj
    obtain ⟨r, _⟩ := hSurj .obj1
    nomatch r

/-! ## Open Canonical State Record (`I_Q107_Q111_DeGubernationeState`) -/

/--
@provenance st_id="I.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "Virtus", "Ratio", "Habitus", "Habitualiter", "Gratia", "Beatitudo", "Motus", "Imperium"]
@english_summary "Open canonical state record for ST I, qq. 107-111 (25 articles). All substantive doctrinal assertions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q107_Q111_DeGubernationeState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-1071`..`IP-1075`)
  ip : ImplicitPremisesI_Q107_Q111_DeGubernatione

  -- Core Kernel backbones
  U              : Type
  onto           : OntologiaPrima U
  modalis        : OrdoModalis
  deus           : U
  angelusSup     : U
  angelusInf     : U
  daemon         : U
  homo           : U
  statusAngeli   : StatusViae
  statusDaemonis : StatusViae

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid` separations)
  locutioUtIlluminatioQual : QualifiedPred U RespectusLocutionisAngeli
  aequalitasOrdinisQual    : QualifiedPred U RespectusAequalitatisOrdinis
  miraculumQual            : QualifiedPred U RespectusMiraculi

  -- Many-to-many *Disputatio* interface (explicitly retaining non-bijective `I.q107.a2`, `I.q107.a5`, `I.q108.a4`)
  hasDisputatioEdge            : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode            : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts             : ArticulusCluster → Nat × Nat × Nat
  graph_I_q107_a2              : DisputatioSignature
  target_q107_a2               : Res_I_q107_a2 → Obj_I_q107_a2
  directResp_q107_a2_satisfies : Obj_I_q107_a2 → Prop
  graph_I_q107_a5              : DisputatioSignature
  rel_q107_a5                  : Res_I_q107_a5 → Obj_I_q107_a5 → Prop
  graph_I_q108_a4              : DisputatioSignature
  target_q108_a4               : Res_I_q108_a4 → Obj_I_q108_a4
  directResp_q108_a4_satisfies : Obj_I_q108_a4 → Prop

  -- Question 107: De locutionibus angelorum (`I.q107.a1`–`a5`)
  voluntasMovetIntellectum                 : Prop
  intelligibileInIntellectuTripliciter     : GradusIntelligibilis → Prop
  conceptusMentisInteriusVerbum            : Prop
  locutioAngeliOrdinatioConceptusAdAlterum : Prop
  locutioExteriorPerSignumSensibile        : Prop
  obstaculumCorporisInAngelis              : Prop
  unusAngelusLoquiturAlii                  : Prop
  excitatioPerVirtutemIntelligibilem       : Prop

  omnisIlluminatioEstLocutio               : Prop
  omnisLocutioEstIlluminatio               : Prop
  manifestatioAPrimaVeritateEstIlluminatio : Prop
  voluntasCreataEstRegulaVeritatis         : Prop
  voluntasDeiEstRegulaVeritatis            : Prop
  inferiorAngelusLoquiturSuperiori         : Prop
  inferiorAngelusIlluminatSuperiorem       : Prop

  ordinatioAdAlterumDup                    : ModusOrdinandiAdAlterum → Prop
  angelusLoquiturDeoUtCommunicans          : Prop
  angelusLoquiturDeoUtAccipiens            : Prop
  consultatioDivinaeVoluntatisDeAgendis    : Prop
  admiratioDivinaeExcellentiae             : Prop
  semperLaudatEtAdmiraturDeum              : Prop

  operatioAngeliAbstractaALocoEtTempore    : Prop
  phantasmataInAngelis                     : Prop
  distantiaLocalisImpeditLocutionemAngeli  : Prop
  clamorSeraphimEstVoxCorporea             : Prop
  clamorSeraphimSignificatMagnitudAffect  : Prop

  ordinatioVoluntariaAdUnumNonAdAlium      : Prop
  locutioAngeliOmnibusAngelisNota          : Prop
  unusPercipitLocutionemAbsqueAliis        : Prop
  illuminationesOmnibusCommunes            : Prop

  -- Question 108: De ordinatione angelorum secundum hierarchias et ordines (`I.q108.a1`–`a8`)
  hierarchiaEstSacerPrincipatus            : Prop
  unaHierarchiaTotiusCreaturaeExPrincipe   : Prop
  angeliEtHominesUnoModoIlluminantur       : Prop
  tresHierarchiaeExParteMultitudinis       : Prop
  modusCognoscendiRationes                : HierarchiaAngelica → Prop
  hierarchiaInDivinisPersonis              : Prop
  ordoNaturaeInDivinisPersonis             : Prop

  multitudoOrdinataRequiritDiversosOrdines : Prop
  ordinesDistinguunturSecundumOfficia      : Prop
  quaelibetHierarchiaHabetTresOrdines      : Prop
  donaCommuniaSedExcellentiusInSuperior    : Prop
  caelestesOrdinesSecundumPurgare          : Prop

  cognitioImperfectaDistinguitInUniversali : Prop
  pluresAngeliInUnoOrdineQuoadNos          : Prop
  quilibetAngelusPropriumOfficiumInSe      : Prop
  angeliInConfinioPropinquioresNatura      : Prop

  ordoGubernationisPerRespectumAdFinem     : Prop
  finisNaturalisCognitioEtAmorNaturalis    : Prop
  finisSupernaturalisVisioEssentiae        : Prop
  ordinesDistinguunturDispositivePerNat  : Prop
  ordinesDistinguunturCompletivePerGratiam : Prop
  gratiaAngelisSecundumCapacitatemNat      : Prop
  ordinesHominumDistinguunturPerNaturam    : Prop

  nominaOrdinumDesignantProprietates       : Prop
  modusAttributionisTriplex                : ModusAttributionis → Prop
  superiorOrdoASuperioriPerfectioneNom    : Prop
  perfectionesInferiorisPerExcessum        : Prop
  nominaNovemOrdinumProprieImposita        : OrdoAngelicus → Prop

  primaHierarchiaConsideratFinem           : Prop
  mediaHierarchiaDisponitDeAgendis         : Prop
  ultimaHierarchiaExequiturOpus            : Prop
  concordiaDionysiiEtGregoriiInRe          : Prop
  dilectioDeiPraeeminetCognitioniDei       : Prop

  distinctioGraduumExNaturaEtGloriaManet   : Prop
  executioOfficiorumAdFinemPerducCessabit  : Prop
  executioOfficiorumInFiniManet            : Prop
  illuminatioConservansPostIudicium        : Prop

  hominesAssumunturAdOrdinesSecundumNat    : Prop
  hominesAssumunturAdOrdinesPerGratiam     : Prop
  unaSocietasHominumEtAngelorumInGl        : Prop
  animaeMalorumConvertunturInDaemones      : Prop

  -- Question 109: De ordinatione malorum angelorum (`I.q109.a1`–`a4`)
  daemonesInOrdinibusStatus                : RespectusOrdinisDaemonum → Prop
  dataNaturaliaInDaemonibusIntegraManent   : Prop
  malumNonSineBonoSubiecto                 : Prop
  nominaSeraphimThroniDaemonibus           : Prop

  operatioSequiturNaturam                  : Prop
  praelatioNaturalisInDaemonibus           : Prop
  praelatioDaemonumExIustitiaPropria       : Prop
  praelatioDaemonumExIustitiaDeiOrdinantis : Prop
  concordiaDaemonumExCommuniNequitia       : Prop
  concordiaDaemonumExAmicitia              : Prop
  praeesseInMalisEstEsseMagisMiserum       : Prop

  illuminatioInDaemonibusProprie           : Prop
  daemonesLoquunturSibiPerLocutionem       : Prop
  perversitasDaemonumAbducitADeo           : Prop
  daemonesOmniaNaturaliaStatimCognoverunt  : Prop

  ordoPraelationisOriginaliterInDeo        : Prop
  boniAngeliPraelationemHabentSuperMalos   : Prop
  angelusInferiorNaturaPraeestDaemoniSup   : Prop
  negligentiaInBonisAngelis                : Prop
  divinaSapientiaPermittitMalaPropterBona  : Prop

  -- Question 110: De praesidentia angelorum super creaturam corporalem (`I.q110.a1`–`a4`)
  potestasParticularisGubernaturAbUniv     : Prop
  formaCorporalisDeterminataAdHicEtNunc    : Prop
  formaImmaterialisAbsolutaEtIntellig      : Prop
  corporaliaRegunturPerAngelos             : Prop
  immediataPraesidentiaSuperInferioraCorp  : Prop
  novemOrdinesSufficiuntPropterGenOfficia  : Prop

  materiaCorporalisObeditAngelisAdNutum    : Prop
  proprieFitCompositumNonForma             : Prop
  omneAgensAgitSibiSimile                  : Prop
  informatioMateriaeADeoVelCorporeo        : Prop
  informatioMateriaeImmediateAbAngelo      : Prop
  angelusTransmutatMovendoAgentiaCorp      : Prop

  naturaInferiorAttingiturASuperiori       : Prop
  motusLocalisPerfectiorOmnibusMotibus     : Prop
  mobileSecundumLocumPotentiaAdExtrinsecum : Prop
  corporaObediuntAngelisAdMotumLocalem     : Prop
  angelusCausatAliosMotusPerMotumLocalem   : Prop
  virtusAngeliContractaAdCorpus            : Prop

  miraculumPraeterTotamNaturamCreatam      : Prop
  solusDeusMiraculaSimpliciterFacit        : Prop
  angeliPropriaVirtuteMiraculaSimpliciter  : Prop
  daemonesFaciuntMiraculaQuoadNos          : Prop
  magiPerPactaPrivataNonPublicamIustitiam  : Prop

  -- Question 111: De actione angelorum in homines (`I.q111.a1`–`a4`)
  homoInferiorAngeloIlluminaturAbAngelo    : Prop
  intellectusHumanusConvertitAdPhantasmata : Prop
  angelusConfortatIntellectumHumanum       : Prop
  angelusProponitSubSimilitudinibusSensib  : Prop
  habitusFideiASoloDeo                     : Prop
  credibiliaProponunturEtiamPerAngelos     : Prop
  illuminatusSemperCognoscitAngelIllumin   : Prop

  solusDeusImmutatVoluntatemAbInteriori    : Prop
  angelusImmutatVoluntatemAbInteriori      : Prop
  solusDeusEfficaciterMovetAbExteriori     : Prop
  angelusMovetVoluntatemPerModumSuadentis  : Prop
  angelusMovetVoluntatemConcitandoPass     : Prop
  voluntasNecessitaturAbAngelo             : Prop
  voluntasSemperRemanetLibera              : Prop

  angelusBonusEtMalusMovetImaginationem    : Prop
  immutatioImaginationisPerMotumSpirituum  : Prop
  angelusImprimitFormamNulloModoSensam     : Prop
  commixtioSpiritusPerEffectumNonEssentiam : Prop
  angelusBonusEstCausaDeceptionis          : Prop

  angelusImmutatSensum                     : RespectusImmutationisSensus → Prop
  immutatioSensusAbExterioriSensibile      : Prop
  immutatioSensusAbInterioriSpiritus       : Prop
  angelusImmutatSensumPraeterTotamCreat    : Prop
  angelusImmutatSensumPraeterParticNaturam : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-1071`..`IP-1075`) are active. -/
def ImplicitPremisesActive (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.ip.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
  M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
  M.ip.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate ∧
  M.ip.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
  M.ip.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis

/-- Many-to-many *Disputatio* soundness across all 25 articles, explicitly encoding non-bijective
`I.q107.a2`, `I.q107.a5`, and `I.q108.a4`. -/
def DisputatioWellFormed (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- Non-bijective `I.q107.a2`: 3 OBJ, 1 SC, 1 RES (`RES_1->OBJ_3`), DirectResp: OBJ_1, OBJ_2
  M.graph_I_q107_a2 = disputatioOf .I_q107_a2 ∧
  M.target_q107_a2 = disputatioTarget_I_q107_a2 ∧
  M.directResp_q107_a2_satisfies .obj1 ∧
  M.directResp_q107_a2_satisfies .obj2 ∧
  -- Non-bijective `I.q107.a5`: 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_1,OBJ_2`; `RES_2->OBJ_1,OBJ_2,OBJ_3`)
  M.graph_I_q107_a5 = disputatioOf .I_q107_a5 ∧
  M.rel_q107_a5 = disputatioRel_I_q107_a5 ∧
  -- Non-bijective `I.q108.a4`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_q108_a4 = disputatioOf .I_q108_a4 ∧
  M.target_q108_a4 = disputatioTarget_I_q108_a4 ∧
  M.directResp_q108_a4_satisfies .obj1 ∧
  M.directResp_q108_a4_satisfies .obj2 ∧
  M.directResp_q108_a4_satisfies .obj3

/-- Core Thomistic doctrine for `I.q107.a1`. -/
def Core_I_q107_a1 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.onto.gradus M.angelusSup = GradusEntis.substantiaSeparataAngelus ∧
  M.onto.gradus M.angelusInf = GradusEntis.substantiaSeparataAngelus ∧
  M.voluntasMovetIntellectum ∧
  M.intelligibileInIntellectuTripliciter .habitualiter ∧
  M.intelligibileInIntellectuTripliciter .inActuConsideratum ∧
  M.intelligibileInIntellectuTripliciter .adAliudRelatum ∧
  M.conceptusMentisInteriusVerbum ∧
  M.locutioAngeliOrdinatioConceptusAdAlterum ∧
  M.locutioExteriorPerSignumSensibile ∧
  ¬ M.obstaculumCorporisInAngelis ∧
  M.unusAngelusLoquiturAlii ∧
  M.excitatioPerVirtutemIntelligibilem

/-- Core Thomistic doctrine for `I.q107.a2`. -/
def Core_I_q107_a2 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.omnisIlluminatioEstLocutio ∧
  ¬ M.omnisLocutioEstIlluminatio ∧
  ¬ M.locutioUtIlluminatioQual.simpliciter M.angelusInf ∧
  M.locutioUtIlluminatioQual.secundumQuid .locutioTantumExVoluntateCreata M.angelusInf ∧
  M.locutioUtIlluminatioQual.secundumQuid .illuminatioExPrimaVeritate M.angelusSup ∧
  M.manifestatioAPrimaVeritateEstIlluminatio ∧
  ¬ M.voluntasCreataEstRegulaVeritatis ∧
  M.voluntasDeiEstRegulaVeritatis ∧
  M.inferiorAngelusLoquiturSuperiori ∧
  ¬ M.inferiorAngelusIlluminatSuperiorem

/-- Core Thomistic doctrine for `I.q107.a3`. -/
def Core_I_q107_a3 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.ordinatioAdAlterumDup .utCommunicansAlterius ∧
  M.ordinatioAdAlterumDup .utAccipiensAbAltero ∧
  ¬ M.angelusLoquiturDeoUtCommunicans ∧
  M.angelusLoquiturDeoUtAccipiens ∧
  M.consultatioDivinaeVoluntatisDeAgendis ∧
  M.admiratioDivinaeExcellentiae ∧
  M.semperLaudatEtAdmiraturDeum

/-- Core Thomistic doctrine for `I.q107.a4`. -/
def Core_I_q107_a4 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.operatioAngeliAbstractaALocoEtTempore ∧
  ¬ M.phantasmataInAngelis ∧
  ¬ M.distantiaLocalisImpeditLocutionemAngeli ∧
  ¬ M.clamorSeraphimEstVoxCorporea ∧
  M.clamorSeraphimSignificatMagnitudAffect

/-- Core Thomistic doctrine for `I.q107.a5`. -/
def Core_I_q107_a5 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.ordinatioVoluntariaAdUnumNonAdAlium ∧
  ¬ M.locutioAngeliOmnibusAngelisNota ∧
  M.unusPercipitLocutionemAbsqueAliis ∧
  M.illuminationesOmnibusCommunes

/-- Conjunction of Question 107 doctrinal cores. -/
def CoreQ107_LocutioAngelorum (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  Core_I_q107_a1 M ∧ Core_I_q107_a2 M ∧ Core_I_q107_a3 M ∧ Core_I_q107_a4 M ∧ Core_I_q107_a5 M

/-- Core Thomistic doctrine for `I.q108.a1`. -/
def Core_I_q108_a1 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.hierarchiaEstSacerPrincipatus ∧
  M.unaHierarchiaTotiusCreaturaeExPrincipe ∧
  ¬ M.angeliEtHominesUnoModoIlluminantur ∧
  M.tresHierarchiaeExParteMultitudinis ∧
  M.modusCognoscendiRationes .primaHierarchia ∧
  M.modusCognoscendiRationes .mediaHierarchia ∧
  M.modusCognoscendiRationes .infimaHierarchia ∧
  ¬ M.hierarchiaInDivinisPersonis ∧
  M.ordoNaturaeInDivinisPersonis

/-- Core Thomistic doctrine for `I.q108.a2`. -/
def Core_I_q108_a2 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.multitudoOrdinataRequiritDiversosOrdines ∧
  M.ordinesDistinguunturSecundumOfficia ∧
  M.quaelibetHierarchiaHabetTresOrdines ∧
  M.donaCommuniaSedExcellentiusInSuperior ∧
  ¬ M.caelestesOrdinesSecundumPurgare

/-- Core Thomistic doctrine for `I.q108.a3`. -/
def Core_I_q108_a3 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.cognitioImperfectaDistinguitInUniversali ∧
  M.pluresAngeliInUnoOrdineQuoadNos ∧
  M.quilibetAngelusPropriumOfficiumInSe ∧
  ¬ M.aequalitasOrdinisQual.simpliciter M.angelusInf ∧
  ¬ M.aequalitasOrdinisQual.secundumQuid .secundumOmnesGradus M.angelusInf ∧
  M.aequalitasOrdinisQual.secundumQuid .secundumCommunemSimilitudinem M.angelusInf ∧
  M.angeliInConfinioPropinquioresNatura

/-- Core Thomistic doctrine for `I.q108.a4`. -/
def Core_I_q108_a4 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.ordoGubernationisPerRespectumAdFinem ∧
  M.finisNaturalisCognitioEtAmorNaturalis ∧
  M.finisSupernaturalisVisioEssentiae ∧
  M.ordinesDistinguunturDispositivePerNat ∧
  M.ordinesDistinguunturCompletivePerGratiam ∧
  M.gratiaAngelisSecundumCapacitatemNat ∧
  ¬ M.ordinesHominumDistinguunturPerNaturam

/-- Core Thomistic doctrine for `I.q108.a5`. -/
def Core_I_q108_a5 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.nominaOrdinumDesignantProprietates ∧
  M.modusAttributionisTriplex .perProprietatem ∧
  M.modusAttributionisTriplex .perExcessum ∧
  M.modusAttributionisTriplex .perParticipationem ∧
  M.superiorOrdoASuperioriPerfectioneNom ∧
  M.perfectionesInferiorisPerExcessum ∧
  M.nominaNovemOrdinumProprieImposita .seraphim ∧
  M.nominaNovemOrdinumProprieImposita .cherubim ∧
  M.nominaNovemOrdinumProprieImposita .throni ∧
  M.nominaNovemOrdinumProprieImposita .dominationes ∧
  M.nominaNovemOrdinumProprieImposita .virtutes ∧
  M.nominaNovemOrdinumProprieImposita .potestates ∧
  M.nominaNovemOrdinumProprieImposita .principatus ∧
  M.nominaNovemOrdinumProprieImposita .archangeli ∧
  M.nominaNovemOrdinumProprieImposita .angeli

/-- Core Thomistic doctrine for `I.q108.a6`. -/
def Core_I_q108_a6 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.primaHierarchiaConsideratFinem ∧
  M.mediaHierarchiaDisponitDeAgendis ∧
  M.ultimaHierarchiaExequiturOpus ∧
  M.concordiaDionysiiEtGregoriiInRe ∧
  M.dilectioDeiPraeeminetCognitioniDei

/-- Core Thomistic doctrine for `I.q108.a7`. -/
def Core_I_q108_a7 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.distinctioGraduumExNaturaEtGloriaManet ∧
  M.executioOfficiorumAdFinemPerducCessabit ∧
  M.executioOfficiorumInFiniManet ∧
  M.illuminatioConservansPostIudicium

/-- Core Thomistic doctrine for `I.q108.a8`. -/
def Core_I_q108_a8 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  ¬ M.hominesAssumunturAdOrdinesSecundumNat ∧
  M.hominesAssumunturAdOrdinesPerGratiam ∧
  M.modalis.possibile M.hominesAssumunturAdOrdinesPerGratiam ∧
  M.unaSocietasHominumEtAngelorumInGl ∧
  ¬ M.animaeMalorumConvertunturInDaemones

/-- Conjunction of Question 108 doctrinal cores. -/
def CoreQ108_HierarchiaeEtOrdines (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  Core_I_q108_a1 M ∧ Core_I_q108_a2 M ∧ Core_I_q108_a3 M ∧ Core_I_q108_a4 M ∧
  Core_I_q108_a5 M ∧ Core_I_q108_a6 M ∧ Core_I_q108_a7 M ∧ Core_I_q108_a8 M

/-- Core Thomistic doctrine for `I.q109.a1`. -/
def Core_I_q109_a1 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  ¬ M.daemonesInOrdinibusStatus .secundumGloriamConsummatae ∧
  M.daemonesInOrdinibusStatus .secundumGratiamImperfectamPraeteritam ∧
  M.daemonesInOrdinibusStatus .secundumNaturamIntegrum ∧
  M.dataNaturaliaInDaemonibusIntegraManent ∧
  M.malumNonSineBonoSubiecto ∧
  ¬ M.nominaSeraphimThroniDaemonibus

/-- Core Thomistic doctrine for `I.q109.a2`. -/
def Core_I_q109_a2 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.operatioSequiturNaturam ∧
  M.praelatioNaturalisInDaemonibus ∧
  ¬ M.praelatioDaemonumExIustitiaPropria ∧
  M.praelatioDaemonumExIustitiaDeiOrdinantis ∧
  M.concordiaDaemonumExCommuniNequitia ∧
  ¬ M.concordiaDaemonumExAmicitia ∧
  M.praeesseInMalisEstEsseMagisMiserum

/-- Core Thomistic doctrine for `I.q109.a3`. -/
def Core_I_q109_a3 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  ¬ M.illuminatioInDaemonibusProprie ∧
  M.daemonesLoquunturSibiPerLocutionem ∧
  M.perversitasDaemonumAbducitADeo ∧
  M.daemonesOmniaNaturaliaStatimCognoverunt

/-- Core Thomistic doctrine for `I.q109.a4`. -/
def Core_I_q109_a4 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.onto.gradus M.daemon = GradusEntis.substantiaSeparataAngelus ∧
  M.statusAngeli = StatusViae.comprehensorBeatus ∧
  M.statusDaemonis = StatusViae.damnatus ∧
  M.ordoPraelationisOriginaliterInDeo ∧
  M.boniAngeliPraelationemHabentSuperMalos ∧
  M.angelusInferiorNaturaPraeestDaemoniSup ∧
  ¬ M.negligentiaInBonisAngelis ∧
  M.divinaSapientiaPermittitMalaPropterBona

/-- Conjunction of Question 109 doctrinal cores. -/
def CoreQ109_OrdoDaemonum (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  Core_I_q109_a1 M ∧ Core_I_q109_a2 M ∧ Core_I_q109_a3 M ∧ Core_I_q109_a4 M

/-- Core Thomistic doctrine for `I.q110.a1`. -/
def Core_I_q110_a1 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.potestasParticularisGubernaturAbUniv ∧
  M.formaCorporalisDeterminataAdHicEtNunc ∧
  M.formaImmaterialisAbsolutaEtIntellig ∧
  M.corporaliaRegunturPerAngelos ∧
  M.immediataPraesidentiaSuperInferioraCorp ∧
  M.novemOrdinesSufficiuntPropterGenOfficia

/-- Core Thomistic doctrine for `I.q110.a2`. -/
def Core_I_q110_a2 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  ¬ M.materiaCorporalisObeditAngelisAdNutum ∧
  M.proprieFitCompositumNonForma ∧
  M.omneAgensAgitSibiSimile ∧
  M.informatioMateriaeADeoVelCorporeo ∧
  ¬ M.informatioMateriaeImmediateAbAngelo ∧
  M.angelusTransmutatMovendoAgentiaCorp

/-- Core Thomistic doctrine for `I.q110.a3`. -/
def Core_I_q110_a3 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.naturaInferiorAttingiturASuperiori ∧
  M.motusLocalisPerfectiorOmnibusMotibus ∧
  M.mobileSecundumLocumPotentiaAdExtrinsecum ∧
  M.corporaObediuntAngelisAdMotumLocalem ∧
  M.angelusCausatAliosMotusPerMotumLocalem ∧
  ¬ M.virtusAngeliContractaAdCorpus

/-- Core Thomistic doctrine for `I.q110.a4`. -/
def Core_I_q110_a4 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.miraculumPraeterTotamNaturamCreatam ∧
  M.miraculumQual.simpliciter M.deus ∧
  ¬ M.miraculumQual.simpliciter M.angelusSup ∧
  M.miraculumQual.secundumQuid .quoadNosIgnorataVirtute M.daemon ∧
  M.solusDeusMiraculaSimpliciterFacit ∧
  ¬ M.angeliPropriaVirtuteMiraculaSimpliciter ∧
  M.daemonesFaciuntMiraculaQuoadNos ∧
  M.magiPerPactaPrivataNonPublicamIustitiam

/-- Conjunction of Question 110 doctrinal cores. -/
def CoreQ110_ActioInCorpora (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  Core_I_q110_a1 M ∧ Core_I_q110_a2 M ∧ Core_I_q110_a3 M ∧ Core_I_q110_a4 M

/-- Core Thomistic doctrine for `I.q111.a1`. -/
def Core_I_q111_a1 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.onto.gradus M.homo = GradusEntis.substantiaCompositaRationalis ∧
  M.homoInferiorAngeloIlluminaturAbAngelo ∧
  M.intellectusHumanusConvertitAdPhantasmata ∧
  M.angelusConfortatIntellectumHumanum ∧
  M.angelusProponitSubSimilitudinibusSensib ∧
  M.habitusFideiASoloDeo ∧
  M.credibiliaProponunturEtiamPerAngelos ∧
  ¬ M.illuminatusSemperCognoscitAngelIllumin

/-- Core Thomistic doctrine for `I.q111.a2`. -/
def Core_I_q111_a2 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.solusDeusImmutatVoluntatemAbInteriori ∧
  ¬ M.angelusImmutatVoluntatemAbInteriori ∧
  M.solusDeusEfficaciterMovetAbExteriori ∧
  M.angelusMovetVoluntatemPerModumSuadentis ∧
  M.angelusMovetVoluntatemConcitandoPass ∧
  ¬ M.voluntasNecessitaturAbAngelo ∧
  M.voluntasSemperRemanetLibera

/-- Core Thomistic doctrine for `I.q111.a3`. -/
def Core_I_q111_a3 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.angelusBonusEtMalusMovetImaginationem ∧
  M.immutatioImaginationisPerMotumSpirituum ∧
  ¬ M.angelusImprimitFormamNulloModoSensam ∧
  M.commixtioSpiritusPerEffectumNonEssentiam ∧
  ¬ M.angelusBonusEstCausaDeceptionis

/-- Core Thomistic doctrine for `I.q111.a4` (Galenic humoral physiology gated behind `PhysicalCosmology`). -/
def Core_I_q111_a4 (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.angelusImmutatSensum .abExterioriSensibile ∧
  (∀ C : PhysicalCosmology, C.elementaQuattuorLocusNat →
    M.angelusImmutatSensum .abInterioriSpiritusEtHumores ∧
    M.immutatioSensusAbInterioriSpiritus) ∧
  M.immutatioSensusAbExterioriSensibile ∧
  ¬ M.angelusImmutatSensumPraeterTotamCreat ∧
  M.angelusImmutatSensumPraeterParticNaturam

/-- Conjunction of Question 111 doctrinal cores. -/
def CoreQ111_ActioInHomines (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  Core_I_q111_a1 M ∧ Core_I_q111_a2 M ∧ Core_I_q111_a3 M ∧ Core_I_q111_a4 M

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-1071`..`IP-1075`,
many-to-many *Disputatio* soundness (including non-bijective `I.q107.a2`, `I.q107.a5`, `I.q108.a4`),
and all core doctrinal propositions of `ST I, qq. 107-111`. -/
def RespondeoBody (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ107_LocutioAngelorum M ∧
  CoreQ108_HierarchiaeEtOrdines M ∧
  CoreQ109_OrdoDaemonum M ∧
  CoreQ110_ActioInCorpora M ∧
  CoreQ111_ActioInHomines M

/-! ## Adjudicated Article Theorems (`I.q107.a1` .. `I.q111.a4`, 25 Articles) -/

/--
@provenance st_id="I.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Habitus", "Habitualiter", "Imperium", "Ratio"]
@english_summary "One angel speaks to another by ordering his mental concept through his will so that it becomes known to the other (IP-1071). Unlike humans hindered by the wall of the body who need sensible signs, angels lack corporeal obstruction and arouse attention by an intelligible power."
-/
theorem thm_I_q107_a1 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.onto.gradus M.angelusSup = GradusEntis.substantiaSeparataAngelus ∧
    M.onto.gradus M.angelusInf = GradusEntis.substantiaSeparataAngelus ∧
    M.voluntasMovetIntellectum ∧
    M.intelligibileInIntellectuTripliciter .habitualiter ∧
    M.intelligibileInIntellectuTripliciter .inActuConsideratum ∧
    M.intelligibileInIntellectuTripliciter .adAliudRelatum ∧
    M.conceptusMentisInteriusVerbum ∧
    M.locutioAngeliOrdinatioConceptusAdAlterum ∧
    M.locutioExteriorPerSignumSensibile ∧
    ¬ M.obstaculumCorporisInAngelis ∧
    M.unusAngelusLoquiturAlii ∧
    M.excitatioPerVirtutemIntelligibilem ∧
    M.ip.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    M.hasDisputatioEdge .I_q107_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_q107_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q107_a1 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, hQ107, _, _, _, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ107
  obtain ⟨hGS, hGI, hVol, hHab, hAct, hRel, hVerb, hOrd, hExt, hNoObst, hLoq, hExc⟩ := hA1
  have hE1 := (hDisp.2.1 .I_q107_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  have hE2 := (hDisp.2.1 .I_q107_a1 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hE3 := (hDisp.2.1 .I_q107_a1 ⟨3, .obj 3, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hGS, hGI, hVol, hHab, hAct, hRel, hVerb, hOrd, hExt, hNoObst, hLoq, hExc,
    hIP.1, hE1, hE2, hE3⟩

/--
@provenance st_id="I.q107.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Imperium", "Ratio"]
@english_summary "Every angelic enlightenment is speech, but not every speech is enlightenment (IP-1071): manifesting truths depending on God the Primal Truth is both speech and enlightenment (descending only from superiors), whereas manifesting what depends on created will is speech alone (secundum quid), enabling inferior angels to speak to superiors without enlightening them. Explicit non-bijective Disputatio (1 RES: RES_1->OBJ_3, DirectResp: OBJ_1, OBJ_2)."
-/
theorem thm_I_q107_a2 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.omnisIlluminatioEstLocutio ∧
    ¬ M.omnisLocutioEstIlluminatio ∧
    ¬ M.locutioUtIlluminatioQual.simpliciter M.angelusInf ∧
    M.locutioUtIlluminatioQual.secundumQuid .locutioTantumExVoluntateCreata M.angelusInf ∧
    M.locutioUtIlluminatioQual.secundumQuid .illuminatioExPrimaVeritate M.angelusSup ∧
    M.manifestatioAPrimaVeritateEstIlluminatio ∧
    ¬ M.voluntasCreataEstRegulaVeritatis ∧
    M.voluntasDeiEstRegulaVeritatis ∧
    M.inferiorAngelusLoquiturSuperiori ∧
    ¬ M.inferiorAngelusIlluminatSuperiorem ∧
    M.ip.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    -- Explicit non-bijective Disputatio properties (`I.q107.a2`)
    M.graph_I_q107_a2.bijective = false ∧
    ¬ Function.Surjective M.target_q107_a2 ∧
    M.target_q107_a2 .res1 = .obj3 ∧
    M.hasDisputatioEdge .I_q107_a2 ⟨1, .obj 3, .refutedPremise⟩ ∧
    M.hasDirectRespNode .I_q107_a2 (.obj 1) ∧
    M.hasDirectRespNode .I_q107_a2 (.obj 2) ∧
    M.directResp_q107_a2_satisfies .obj1 ∧
    M.directResp_q107_a2_satisfies .obj2 := by
  obtain ⟨hIP, hDisp, hQ107, _, _, _, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ107
  obtain ⟨hIllLoc, hNotLocIll, hNotSimp, hSecInf, hSecSup, hPrim, hNotVolCr, hVolDei, hInfLoq, hNotInfIll⟩ := hA2
  have hDist := M.ip.bridge_ip_1071_locutio_vs_illuminatio hIP.1
    M.locutioUtIlluminatioQual M.angelusInf .locutioTantumExVoluntateCreata hNotSimp hSecInf
  obtain ⟨_, hEdge, hDirNode, hG2, hT2, hS2_1, hS2_2, _⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hBijFalse : M.graph_I_q107_a2.bijective = false := by
    rw [hG2]; exact hNonBij.2.2.2.2.1
  have hNotSurj : ¬ Function.Surjective M.target_q107_a2 := by
    simpa [hT2] using hNonBij.1
  have hRes1Obj3 : M.target_q107_a2 .res1 = .obj3 := by
    rw [hT2]; rfl
  have hE1 := (hEdge .I_q107_a2 ⟨1, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hN1 := (hDirNode .I_q107_a2 (.obj 1)).2 (by simp [disputatioOf])
  have hN2 := (hDirNode .I_q107_a2 (.obj 2)).2 (by simp [disputatioOf])
  exact ⟨hIllLoc, hNotLocIll, hDist.1, hDist.2, hSecSup, hPrim, hNotVolCr, hVolDei, hInfLoq, hNotInfIll,
    hIP.1, hBijFalse, hNotSurj, hRes1Obj3, hE1, hN1, hN2, hS2_1, hS2_2⟩

/--
@provenance st_id="I.q107.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Imperium"]
@english_summary "One thing is ordered to another either to communicate to it or to receive from it: an angel never speaks to God as instructing Him, since God is source of all truth and will, but speaks to God as receiving—consulting the Divine will on new works and ever admiring His incomprehensible excellence (IP-1071)."
-/
theorem thm_I_q107_a3 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.ordinatioAdAlterumDup .utCommunicansAlterius ∧
    M.ordinatioAdAlterumDup .utAccipiensAbAltero ∧
    ¬ M.angelusLoquiturDeoUtCommunicans ∧
    M.angelusLoquiturDeoUtAccipiens ∧
    M.consultatioDivinaeVoluntatisDeAgendis ∧
    M.admiratioDivinaeExcellentiae ∧
    M.semperLaudatEtAdmiraturDeum ∧
    M.ip.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    M.disputatioCounts .I_q107_a3 = (2, 1, 2) := by
  obtain ⟨hIP, hDisp, hQ107, _, _, _, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ107
  obtain ⟨hCom, hAcc, hNotCom, hIsAcc, hCons, hAdm, hSemp⟩ := hA3
  have hCnt := hDisp.1 .I_q107_a3
  exact ⟨hCom, hAcc, hNotCom, hIsAcc, hCons, hAdm, hSemp, hIP.1,
    by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q107.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerAccidens", "SubstantiaSeparataAngelus"]
@english_summary "Angelic speech is an intellectual operation wholly abstracted from place and time—having no phantasms that bind human intellection per accidens to here and now (IP-1071)—so local distance poses zero obstacle; the Seraphim's 'cry' signifies magnitude of truth or affection rather than bodily voice."
-/
theorem thm_I_q107_a4 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.operatioAngeliAbstractaALocoEtTempore ∧
    ¬ M.phantasmataInAngelis ∧
    ¬ M.distantiaLocalisImpeditLocutionemAngeli ∧
    ¬ M.clamorSeraphimEstVoxCorporea ∧
    M.clamorSeraphimSignificatMagnitudAffect ∧
    M.ip.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    M.hasDisputatioEdge .I_q107_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q107_a4 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ107, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, hA4, _⟩ := hQ107
  obtain ⟨hAbs, hNoPh, hNoDist, hNoClam, hMagn⟩ := hA4
  have hE1 := (hDisp.2.1 .I_q107_a4 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hE2 := (hDisp.2.1 .I_q107_a4 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hAbs, hNoPh, hNoDist, hNoClam, hMagn, hIP.1, hE1, hE2⟩

/--
@provenance st_id="I.q107.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Imperium", "Ratio"]
@english_summary "Not all angels know what one speaks to another: because an angel may voluntarily direct a concept to one angel and not to another (IP-1071), private angelic speech occurs without any spatial barrier, whereas enlightenments from the Primal Rule of Truth are common to all. Explicit non-bijective many-to-many Disputatio (2 RES addressing 3 OBJ: RES_1->{OBJ_1,OBJ_2}, RES_2->{OBJ_1,OBJ_2,OBJ_3})."
-/
theorem thm_I_q107_a5 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.ordinatioVoluntariaAdUnumNonAdAlium ∧
    ¬ M.locutioAngeliOmnibusAngelisNota ∧
    M.unusPercipitLocutionemAbsqueAliis ∧
    M.illuminationesOmnibusCommunes ∧
    M.ip.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    -- Explicit non-bijective many-to-many Disputatio properties (`I.q107.a5`)
    M.graph_I_q107_a5.bijective = false ∧
    (∀ f : Res_I_q107_a5 → Obj_I_q107_a5, ¬ Function.Surjective f) ∧
    M.rel_q107_a5 .res1 .obj1 ∧
    M.rel_q107_a5 .res1 .obj2 ∧
    ¬ M.rel_q107_a5 .res1 .obj3 ∧
    M.rel_q107_a5 .res2 .obj3 ∧
    M.hasDisputatioEdge .I_q107_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q107_a5 ⟨2, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ107, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, hA5⟩ := hQ107
  obtain ⟨hOrd, hNotAll, hUnus, hComm⟩ := hA5
  obtain ⟨_, hEdge, _, _, _, _, _, hG5, hR5, _⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hBijFalse : M.graph_I_q107_a5.bijective = false := by
    rw [hG5]; exact hNonBij.2.2.2.2.2.1
  have hRel11 : M.rel_q107_a5 .res1 .obj1 := by rw [hR5]; exact hNonBij.2.2.1.1
  have hRel12 : M.rel_q107_a5 .res1 .obj2 := by rw [hR5]; exact hNonBij.2.2.1.2.1
  have hNotRel13 : ¬ M.rel_q107_a5 .res1 .obj3 := by rw [hR5]; exact hNonBij.2.2.1.2.2.1
  have hRel23 : M.rel_q107_a5 .res2 .obj3 := by rw [hR5]; exact hNonBij.2.2.1.2.2.2.2.2
  have hE1 := (hEdge .I_q107_a5 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hE2 := (hEdge .I_q107_a5 ⟨2, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hOrd, hNotAll, hUnus, hComm, hIP.1, hBijFalse, hNonBij.2.1,
    hRel11, hRel12, hNotRel13, hRel23, hE1, hE2⟩

/--
@provenance st_id="I.q108.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "SubstantiaSeparataAngelus"]
@english_summary "Hierarchy is a sacred principality: all rational creatures form one hierarchy under one God as Prince, yet on the part of the subject multitude angels and men differ, and angels divide into three hierarchies according to three grades of universal illumination (in God, in universal created causes, in particular applications) (IP-1072); there is natural order, never hierarchical subordination, in the Divine Persons."
-/
theorem thm_I_q108_a1 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.hierarchiaEstSacerPrincipatus ∧
    M.unaHierarchiaTotiusCreaturaeExPrincipe ∧
    ¬ M.angeliEtHominesUnoModoIlluminantur ∧
    M.tresHierarchiaeExParteMultitudinis ∧
    M.modusCognoscendiRationes .primaHierarchia ∧
    M.modusCognoscendiRationes .mediaHierarchia ∧
    M.modusCognoscendiRationes .infimaHierarchia ∧
    ¬ M.hierarchiaInDivinisPersonis ∧
    M.ordoNaturaeInDivinisPersonis ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    M.hasDisputatioEdge .I_q108_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ108
  obtain ⟨hSac, hUna, hNotUno, hTres, hP, hM, hI, hNotDiv, hOrdoDiv⟩ := hA1
  have hE2 := (hDisp.2.1 .I_q108_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hSac, hUna, hNotUno, hTres, hP, hM, hI, hNotDiv, hOrdoDiv, hIP.2.1, hE2⟩

/--
@provenance st_id="I.q108.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Virtus"]
@english_summary "One hierarchy requires several orders: an ordered multitude demands diverse offices and actions reducible to summit, middle, and base, yielding three orders in each angelic hierarchy (IP-1072); even the lowest heavenly angel cleanses, enlightens, and perfects, so angelic orders are not distinguished like ecclesiastical orders by those three acts alone."
-/
theorem thm_I_q108_a2 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.multitudoOrdinataRequiritDiversosOrdines ∧
    M.ordinesDistinguunturSecundumOfficia ∧
    M.quaelibetHierarchiaHabetTresOrdines ∧
    M.donaCommuniaSedExcellentiusInSuperior ∧
    ¬ M.caelestesOrdinesSecundumPurgare ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    M.hasDisputatioEdge .I_q108_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ108
  obtain ⟨hMult, hOff, hTres, hDona, hNotPurg⟩ := hA2
  have hE1 := (hDisp.2.1 .I_q108_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hMult, hOff, hTres, hDona, hNotPurg, hIP.2.1, hE1⟩

/--
@provenance st_id="I.q108.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Natura", "Virtus"]
@english_summary "Because human cognition of angels is imperfect, we distinguish angelic offices only in general so that many angels are grouped in one order (IP-1072), though perfect knowledge would discern each angel's proper office; angels of one order are equal secundum quid in common similitude, not simpliciter."
-/
theorem thm_I_q108_a3 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.cognitioImperfectaDistinguitInUniversali ∧
    M.pluresAngeliInUnoOrdineQuoadNos ∧
    M.quilibetAngelusPropriumOfficiumInSe ∧
    ¬ M.aequalitasOrdinisQual.simpliciter M.angelusInf ∧
    ¬ M.aequalitasOrdinisQual.secundumQuid .secundumOmnesGradus M.angelusInf ∧
    M.aequalitasOrdinisQual.secundumQuid .secundumCommunemSimilitudinem M.angelusInf ∧
    M.angeliInConfinioPropinquioresNatura ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    M.hasDisputatioEdge .I_q108_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ108
  obtain ⟨hImp, hPl, hProp, hNotSimp, hNotOmn, hSecSim, hConf⟩ := hA3
  have hDist := distinguo_simpliciter_secundumQuid M.aequalitasOrdinisQual M.angelusInf
    .secundumCommunemSimilitudinem hNotSimp hSecSim
  have hE1 := (hDisp.2.1 .I_q108_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hImp, hPl, hProp, hDist.1, hNotOmn, hDist.2, hConf, hIP.2.1, hE1⟩

/--
@provenance st_id="I.q108.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Gratia", "Beatitudo"]
@english_summary "The order of government looks to the end: relative to their supernatural end of beatific vision and unchangeable fruition, angelic orders are distinguished dispositively by natural gifts and adequately/completively by grace (given to angels according to natural capacity, unlike men) (IP-1072). Explicit non-bijective Disputatio (0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3)."
-/
theorem thm_I_q108_a4 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.ordoGubernationisPerRespectumAdFinem ∧
    M.finisNaturalisCognitioEtAmorNaturalis ∧
    M.finisSupernaturalisVisioEssentiae ∧
    M.ordinesDistinguunturDispositivePerNat ∧
    M.ordinesDistinguunturCompletivePerGratiam ∧
    M.gratiaAngelisSecundumCapacitatemNat ∧
    ¬ M.ordinesHominumDistinguunturPerNaturam ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    -- Explicit non-bijective Disputatio properties (`I.q108.a4`: 0 RES, all 3 OBJ via DirectResp)
    M.graph_I_q108_a4.bijective = false ∧
    M.graph_I_q108_a4.numRes = 0 ∧
    ¬ Function.Surjective M.target_q108_a4 ∧
    M.hasDirectRespNode .I_q108_a4 (.obj 1) ∧
    M.hasDirectRespNode .I_q108_a4 (.obj 2) ∧
    M.hasDirectRespNode .I_q108_a4 (.obj 3) ∧
    M.directResp_q108_a4_satisfies .obj1 ∧
    M.directResp_q108_a4_satisfies .obj2 ∧
    M.directResp_q108_a4_satisfies .obj3 := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨_, _, _, hA4, _⟩ := hQ108
  obtain ⟨hOrd, hNat, hSup, hDispN, hCompG, hCap, hNotHom⟩ := hA4
  obtain ⟨_, _, hDirNode, _, _, _, _, _, _, hG8, hT8, hS8_1, hS8_2, hS8_3⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hBijFalse : M.graph_I_q108_a4.bijective = false := by
    rw [hG8]; exact hNonBij.2.2.2.2.2.2.1
  have hNumResZero : M.graph_I_q108_a4.numRes = 0 := by
    rw [hG8]; rfl
  have hNotSurj : ¬ Function.Surjective M.target_q108_a4 := by
    simpa [hT8] using hNonBij.2.2.2.1
  have hN1 := (hDirNode .I_q108_a4 (.obj 1)).2 (by simp [disputatioOf])
  have hN2 := (hDirNode .I_q108_a4 (.obj 2)).2 (by simp [disputatioOf])
  have hN3 := (hDirNode .I_q108_a4 (.obj 3)).2 (by simp [disputatioOf])
  exact ⟨hOrd, hNat, hSup, hDispN, hCompG, hCap, hNotHom, hIP.2.1,
    hBijFalse, hNumResZero, hNotSurj, hN1, hN2, hN3, hS8_1, hS8_2, hS8_3⟩

/--
@provenance st_id="I.q108.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Simpliciter"]
@english_summary "Each angelic order is properly named from the perfection adequate and proportionate to it (neither what it holds by excess nor by partial participation) (IP-1072): thus Seraphim, Cherubim, Thrones, Dominations, Virtues, Powers, Principalities, Archangels, and Angels accurately denote each order's proper spiritual perfection or external ministry."
-/
theorem thm_I_q108_a5 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.nominaOrdinumDesignantProprietates ∧
    M.modusAttributionisTriplex .perProprietatem ∧
    M.modusAttributionisTriplex .perExcessum ∧
    M.modusAttributionisTriplex .perParticipationem ∧
    M.superiorOrdoASuperioriPerfectioneNom ∧
    M.perfectionesInferiorisPerExcessum ∧
    M.nominaNovemOrdinumProprieImposita .seraphim ∧
    M.nominaNovemOrdinumProprieImposita .cherubim ∧
    M.nominaNovemOrdinumProprieImposita .throni ∧
    M.nominaNovemOrdinumProprieImposita .dominationes ∧
    M.nominaNovemOrdinumProprieImposita .virtutes ∧
    M.nominaNovemOrdinumProprieImposita .potestates ∧
    M.nominaNovemOrdinumProprieImposita .principatus ∧
    M.nominaNovemOrdinumProprieImposita .archangeli ∧
    M.nominaNovemOrdinumProprieImposita .angeli ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    M.disputatioCounts .I_q108_a5 = (6, 1, 6) := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, hA5, _⟩ := hQ108
  obtain ⟨hNom, hP, hE, hPa, hSup, hExc, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := hA5
  have hCnt := hDisp.1 .I_q108_a5
  exact ⟨hNom, hP, hE, hPa, hSup, hExc, h1, h2, h3, h4, h5, h6, h7, h8, h9,
    hIP.2.1, by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q108.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Virtus"]
@english_summary "The nine grades of angelic orders are fittingly assigned across three hierarchies—consideration of the end (Seraphim, Cherubim, Thrones), universal disposition (Dominations, Virtues, Powers), and execution (Principalities, Archangels, Angels)—and Dionysius and Gregory agree in reality despite differing verbally on Virtues and Principalities; love of God excels knowledge of God (IP-1072)."
-/
theorem thm_I_q108_a6 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.primaHierarchiaConsideratFinem ∧
    M.mediaHierarchiaDisponitDeAgendis ∧
    M.ultimaHierarchiaExequiturOpus ∧
    M.concordiaDionysiiEtGregoriiInRe ∧
    M.dilectioDeiPraeeminetCognitioniDei ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    M.disputatioCounts .I_q108_a6 = (4, 1, 4) := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, hA6, _⟩ := hQ108
  obtain ⟨hF, hD, hE, hConc, hDil⟩ := hA6
  have hCnt := hDisp.1 .I_q108_a6
  exact ⟨hF, hD, hE, hConc, hDil, hIP.2.1, by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q108.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Gratia", "Beatitudo"]
@english_summary "The distinction of angelic grades by nature and by glory will endure forever after the Day of Judgment (IP-1072); execution of offices aimed at leading others to their end ceases once the end is attained, while offices fitting triumph and knowledge-preserving illumination from superior angels remain."
-/
theorem thm_I_q108_a7 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.distinctioGraduumExNaturaEtGloriaManet ∧
    M.executioOfficiorumAdFinemPerducCessabit ∧
    M.executioOfficiorumInFiniManet ∧
    M.illuminatioConservansPostIudicium ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    M.hasDisputatioEdge .I_q108_a7 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q108_a7 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q108_a7 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, hA7, _⟩ := hQ108
  obtain ⟨hDist, hCess, hMan, hIll⟩ := hA7
  have hE1 := (hDisp.2.1 .I_q108_a7 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hE2 := (hDisp.2.1 .I_q108_a7 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hE3 := (hDisp.2.1 .I_q108_a7 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hDist, hCess, hMan, hIll, hIP.2.1, hE1, hE2, hE3⟩

/--
@provenance st_id="I.q108.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Gratia", "Beatitudo", "Possibile"]
@english_summary "While natural distinction remains forever, grace—which is the formal completing element of angelic order—enables redeemed men to merit glory equal to each angelic grade, forming one society of men and angels in beatitude (IP-1072, separating inVia from comprehensorBeatus); the opinion that wicked souls become demons is rejected."
-/
theorem thm_I_q108_a8 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.hominesAssumunturAdOrdinesSecundumNat ∧
    M.hominesAssumunturAdOrdinesPerGratiam ∧
    M.modalis.possibile M.hominesAssumunturAdOrdinesPerGratiam ∧
    M.unaSocietasHominumEtAngelorumInGl ∧
    ¬ M.animaeMalorumConvertunturInDaemones ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.ip.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    M.hasDisputatioEdge .I_q108_a8 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ108, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, hA8⟩ := hQ108
  obtain ⟨hNotNat, hGrat, hPoss, hUna, hNoDaem⟩ := hA8
  have hViaNeBeat := (M.ip.bridge_ip_1072_gratia_et_status_viae hIP.2.1).1
  have hE3 := (hDisp.2.1 .I_q108_a8 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hNotNat, hGrat, hPoss, hUna, hNoDaem, hViaNeBeat, hIP.2.1, hE3⟩

/--
@provenance st_id="I.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Gratia", "Beatitudo"]
@english_summary "Considering angelic orders by consummate glory, demons are not and never were in them; by imperfect grace, they were created in them and fell; by natural gifts (which remain unimpaired since evil presupposes a good subject), demons remain ordered in nature (IP-1073), though sin-incompatible titles like Seraphim, Thrones, and Dominations are withheld."
-/
theorem thm_I_q109_a1 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.daemonesInOrdinibusStatus .secundumGloriamConsummatae ∧
    M.daemonesInOrdinibusStatus .secundumGratiamImperfectamPraeteritam ∧
    M.daemonesInOrdinibusStatus .secundumNaturamIntegrum ∧
    M.dataNaturaliaInDaemonibusIntegraManent ∧
    M.malumNonSineBonoSubiecto ∧
    ¬ M.nominaSeraphimThroniDaemonibus ∧
    M.ip.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate ∧
    M.disputatioCounts .I_q109_a1 = (3, 1, 3) := by
  obtain ⟨hIP, hDisp, _, _, hQ109, _, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ109
  obtain ⟨hNotGl, hGrImp, hNatInt, hData, hMal, hNoNom⟩ := hA1
  have hCnt := hDisp.1 .I_q109_a1
  exact ⟨hNotGl, hGrImp, hNatInt, hData, hMal, hNoNom, hIP.2.2.1,
    by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Motus", "Iustitia"]
@english_summary "Because action follows nature, where natures are naturally subordinate, actions are subordinate (IP-1073): thus natural precedence exists among demons, founded not on their own justice or friendship but on God's ordering justice and their shared wickedness, making pre-eminence in evil greater misery (invariant under detached PhysicalCosmology)."
-/
theorem thm_I_q109_a2 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.operatioSequiturNaturam ∧
    M.praelatioNaturalisInDaemonibus ∧
    ¬ M.praelatioDaemonumExIustitiaPropria ∧
    M.praelatioDaemonumExIustitiaDeiOrdinantis ∧
    M.concordiaDaemonumExCommuniNequitia ∧
    ¬ M.concordiaDaemonumExAmicitia ∧
    M.praeesseInMalisEstEsseMagisMiserum ∧
    M.ip.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate ∧
    M.hasDisputatioEdge .I_q109_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q109_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ109, _, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ109
  obtain ⟨hOp, hPr, hNotIp, hIustD, hConc, hNoAm, hMis⟩ := hA2
  have hE1 := (hDisp.2.1 .I_q109_a2 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hE3 := (hDisp.2.1 .I_q109_a2 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hOp, hPr, hNotIp, hIustD, hConc, hNoAm, hMis, hIP.2.2.1, hE1, hE3⟩

/--
@provenance st_id="I.q109.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio"]
@english_summary "Properly speaking, enlightenment directs truth toward God; because demonic perversity leads away from the Divine order, demons cannot enlighten one another—though one demon can manifest its mental concept to another by way of speech, while all natural truths were already known from creation (IP-1073)."
-/
theorem thm_I_q109_a3 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.illuminatioInDaemonibusProprie ∧
    M.daemonesLoquunturSibiPerLocutionem ∧
    M.perversitasDaemonumAbducitADeo ∧
    M.daemonesOmniaNaturaliaStatimCognoverunt ∧
    M.ip.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate ∧
    M.disputatioCounts .I_q109_a3 = (2, 1, 2) := by
  obtain ⟨hIP, hDisp, _, _, hQ109, _, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ109
  obtain ⟨hNotIll, hLoq, hPerv, hNat⟩ := hA3
  have hCnt := hDisp.1 .I_q109_a3
  exact ⟨hNotIll, hLoq, hPerv, hNat, hIP.2.2.1, by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "SubstantiaSeparataAngelus", "Beatitudo"]
@english_summary "All precedence originates in God and is shared by perfection and nearness to Him (IP-1073): because holy angels enjoy beatitude (comprehensorBeatus) of which fallen demons (damnatus) are deprived, good angels—even those lower in natural grade—rule over the bad angels, permitting some evils only as Divine wisdom elicits good."
-/
theorem thm_I_q109_a4 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
    M.onto.gradus M.daemon = GradusEntis.substantiaSeparataAngelus ∧
    M.onto.gradus M.daemon ≠ GradusEntis.actusPurusDeus ∧
    M.statusAngeli = StatusViae.comprehensorBeatus ∧
    M.statusDaemonis = StatusViae.damnatus ∧
    M.statusAngeli ≠ M.statusDaemonis ∧
    M.ordoPraelationisOriginaliterInDeo ∧
    M.boniAngeliPraelationemHabentSuperMalos ∧
    M.angelusInferiorNaturaPraeestDaemoniSup ∧
    ¬ M.negligentiaInBonisAngelis ∧
    M.divinaSapientiaPermittitMalaPropterBona ∧
    M.ip.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate ∧
    M.hasDisputatioEdge .I_q109_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ109, _, _⟩ := hB
  obtain ⟨_, _, _, hA4⟩ := hQ109
  obtain ⟨hGDei, hGDaem, hStA, hStD, hOrdo, hBonPr, hInfPr, hNoNeg, hPerm⟩ := hA4
  have hBridge := M.ip.bridge_ip_1073_praelatio_et_gradus_entis hIP.2.2.1
  have hStNe : M.statusAngeli ≠ M.statusDaemonis := by
    rw [hStA, hStD]; exact hBridge.1
  have hDaemNeDei : M.onto.gradus M.daemon ≠ GradusEntis.actusPurusDeus :=
    (hBridge.2 M.onto M.daemon hGDaem).1
  have hE3 := (hDisp.2.1 .I_q109_a4 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hGDei, hGDaem, hDaemNeDei, hStA, hStD, hStNe, hOrdo, hBonPr, hInfPr,
    hNoNeg, hPerm, hIP.2.2.1, hE3⟩

/--
@provenance st_id="I.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Natura"]
@english_summary "Every particular power is governed by a universal power (IP-1074): because corporeal forms are individualized by matter to here and now whereas immaterial forms are absolute and intelligible, all corporeal creatures—inferior bodies as well as heavenly bodies—are immediately governed by angels within the general offices of the nine orders."
-/
theorem thm_I_q110_a1 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.potestasParticularisGubernaturAbUniv ∧
    M.formaCorporalisDeterminataAdHicEtNunc ∧
    M.formaImmaterialisAbsolutaEtIntellig ∧
    M.corporaliaRegunturPerAngelos ∧
    M.immediataPraesidentiaSuperInferioraCorp ∧
    M.novemOrdinesSufficiuntPropterGenOfficia ∧
    M.ip.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
    M.disputatioCounts .I_q110_a1 = (3, 1, 3) := by
  obtain ⟨hIP, hDisp, _, _, _, hQ110, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ110
  obtain ⟨hPot, hDet, hAbs, hReg, hImm, hNov⟩ := hA1
  have hCnt := hDisp.1 .I_q110_a1
  exact ⟨hPot, hDet, hAbs, hReg, hImm, hNov, hIP.2.2.2.1, by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "PerSe", "Virtus"]
@english_summary "Refuting Plato and Avicenna, what is properly generated is the composite rather than the form, and every agent makes its like (IP-1074): hence corporeal matter never obeys an angel's bare will (ad nutum); substantial informing proceeds immediately only from God or a corporeal agent, which angels move as higher causes."
-/
theorem thm_I_q110_a2 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.materiaCorporalisObeditAngelisAdNutum ∧
    M.proprieFitCompositumNonForma ∧
    M.omneAgensAgitSibiSimile ∧
    M.informatioMateriaeADeoVelCorporeo ∧
    ¬ M.informatioMateriaeImmediateAbAngelo ∧
    M.angelusTransmutatMovendoAgentiaCorp ∧
    M.ip.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
    M.hasDisputatioEdge .I_q110_a2 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ110, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ110
  obtain ⟨hNotNut, hComp, hSim, hInf, hNotAng, hMov⟩ := hA2
  have hE3 := (hDisp.2.1 .I_q110_a2 ⟨3, .obj 3, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hNotNut, hComp, hSim, hInf, hNotAng, hMov, hIP.2.2.2.1, hE3⟩

/--
@provenance st_id="I.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Natura", "Virtus"]
@english_summary "Divine wisdom joins the highest point of lower nature to the lowest point of higher nature (IP-1074): because local motion is the most perfect corporeal motion—involving potentiality only to extrinsic place—bodies obey angels immediately as to local motion (an angel's power not being tied to one body), by which angels apply corporeal agents to produce further changes."
-/
theorem thm_I_q110_a3 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.naturaInferiorAttingiturASuperiori ∧
    M.motusLocalisPerfectiorOmnibusMotibus ∧
    M.mobileSecundumLocumPotentiaAdExtrinsecum ∧
    M.corporaObediuntAngelisAdMotumLocalem ∧
    M.angelusCausatAliosMotusPerMotumLocalem ∧
    ¬ M.virtusAngeliContractaAdCorpus ∧
    M.ip.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
    M.disputatioCounts .I_q110_a3 = (3, 1, 3) := by
  obtain ⟨hIP, hDisp, _, _, _, hQ110, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ110
  obtain ⟨hAtt, hPerf, hExt, hObed, hCaus, hNotCont⟩ := hA3
  have hCnt := hDisp.1 .I_q110_a3
  exact ⟨hAtt, hPerf, hExt, hObed, hCaus, hNotCont, hIP.2.2.2.1,
    by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "PerSe", "PerAccidens"]
@english_summary "A miracle properly so called occurs outside the order of the whole created nature, which God alone can work (IP-1074). Whatever angels or demons do by their own power falls within created order—never miracles simpliciter—appearing miraculous only quoad nos due to hidden created powers (private pacts vs. public Divine justice)."
-/
theorem thm_I_q110_a4 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.miraculumPraeterTotamNaturamCreatam ∧
    M.miraculumQual.simpliciter M.deus ∧
    ¬ M.miraculumQual.simpliciter M.angelusSup ∧
    M.miraculumQual.secundumQuid .quoadNosIgnorataVirtute M.daemon ∧
    M.solusDeusMiraculaSimpliciterFacit ∧
    ¬ M.angeliPropriaVirtuteMiraculaSimpliciter ∧
    M.daemonesFaciuntMiraculaQuoadNos ∧
    M.magiPerPactaPrivataNonPublicamIustitiam ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
    M.hasDisputatioEdge .I_q110_a4 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ110, _⟩ := hB
  obtain ⟨_, _, _, hA4⟩ := hQ110
  obtain ⟨hPr, hDei, hNotAng, hDaem, hSol, hNotProp, hQNos, hMagi⟩ := hA4
  have hBr := M.ip.bridge_ip_1074_miraculum_quoad_nos_vs_simpliciter hIP.2.2.2.1
  have hCausal : CausalitasModus.perSe ≠ CausalitasModus.perAccidens :=
    hBr.2 .perSe rfl
  have hE2 := (hDisp.2.1 .I_q110_a4 ⟨2, .obj 2, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hPr, hDei, hNotAng, hDaem, hSol, hNotProp, hQNos, hMagi,
    hBr.1, hCausal, hIP.2.2.2.1, hE2⟩

/--
@provenance st_id="I.q111.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Habitus", "SubstantiaCompositaRationalis"]
@english_summary "Because lower intellects are subject to higher, angels enlighten men by strengthening the human intellect and proposing intelligible truth under sensible similitudes—since human nature understands by turning to phantasms (IP-1075). While the habit of faith comes from God alone, angels propose truths to be believed, though the enlightened person need not perceive the angelic principle."
-/
theorem thm_I_q111_a1 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.onto.gradus M.homo = GradusEntis.substantiaCompositaRationalis ∧
    M.homoInferiorAngeloIlluminaturAbAngelo ∧
    M.intellectusHumanusConvertitAdPhantasmata ∧
    M.angelusConfortatIntellectumHumanum ∧
    M.angelusProponitSubSimilitudinibusSensib ∧
    M.habitusFideiASoloDeo ∧
    M.credibiliaProponunturEtiamPerAngelos ∧
    ¬ M.illuminatusSemperCognoscitAngelIllumin ∧
    M.ip.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis ∧
    M.hasDisputatioEdge .I_q111_a1 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ111⟩ := hB
  obtain ⟨hA1, _⟩ := hQ111
  obtain ⟨hGH, hIll, hConv, hConf, hProp, hFid, hCred, hNotCog⟩ := hA1
  have hE3 := (hDisp.2.1 .I_q111_a1 ⟨3, .obj 3, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hGH, hIll, hConv, hConf, hProp, hFid, hCred, hNotCog, hIP.2.2.2.2, hE3⟩

/--
@provenance st_id="I.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Possibile"]
@english_summary "God alone can change man's will from within or move it efficaciously from without (IP-1075). An angel can move the will only externally—by intellectual persuasion of an apprehended good or by arousing sensitive passions—never necessitating choice, so the will always remains free to consent or resist."
-/
theorem thm_I_q111_a2 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.solusDeusImmutatVoluntatemAbInteriori ∧
    ¬ M.angelusImmutatVoluntatemAbInteriori ∧
    M.solusDeusEfficaciterMovetAbExteriori ∧
    M.angelusMovetVoluntatemPerModumSuadentis ∧
    M.angelusMovetVoluntatemConcitandoPass ∧
    ¬ M.voluntasNecessitaturAbAngelo ∧
    M.voluntasSemperRemanetLibera ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.ip.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis ∧
    M.disputatioCounts .I_q111_a2 = (3, 1, 3) := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ111⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ111
  obtain ⟨hIntD, hNotIntA, hEffD, hSuad, hPass, hNotNec, hLib⟩ := hA2
  have hGenNe := (M.ip.bridge_ip_1075_voluntas_libera_non_necessitata hIP.2.2.2.2).1
  have hCnt := hDisp.1 .I_q111_a2
  exact ⟨hIntD, hNotIntA, hEffD, hSuad, hPass, hNotNec, hLib, hGenNe,
    hIP.2.2.2.2, by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q111.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Natura", "Virtus"]
@english_summary "Both good and bad angels can move man's imagination by their natural power—not by impressing forms never received through the senses (such as colors in one born blind) nor by mingling essences, but through local movement of bodily spirits and humors (IP-1074, IP-1075); a good angel is never the cause of deception."
-/
theorem thm_I_q111_a3 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.angelusBonusEtMalusMovetImaginationem ∧
    M.immutatioImaginationisPerMotumSpirituum ∧
    ¬ M.angelusImprimitFormamNulloModoSensam ∧
    M.commixtioSpiritusPerEffectumNonEssentiam ∧
    ¬ M.angelusBonusEstCausaDeceptionis ∧
    M.ip.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
    M.ip.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis ∧
    M.hasDisputatioEdge .I_q111_a3 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ111⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ111
  obtain ⟨hMov, hMot, hNotImp, hComm, hNotDec⟩ := hA3
  have hE2 := (hDisp.2.1 .I_q111_a3 ⟨2, .obj 2, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hMov, hMot, hNotImp, hComm, hNotDec, hIP.2.2.2.1, hIP.2.2.2.2, hE2⟩

/--
@provenance st_id="I.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Motus"]
@english_summary "An angel by natural power can change human senses both from without (presenting a naturally or newly formed sensible object) and from within (moving bodily spirits and humors), acting outside a particular natural order while never outside the entire created order (IP-1075; core structure invariant under detached PhysicalCosmology)."
-/
theorem thm_I_q111_a4 (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    M.angelusImmutatSensum .abExterioriSensibile ∧
    (∀ C : PhysicalCosmology, C.elementaQuattuorLocusNat →
      M.angelusImmutatSensum .abInterioriSpiritusEtHumores ∧
      M.immutatioSensusAbInterioriSpiritus) ∧
    M.immutatioSensusAbExterioriSensibile ∧
    ¬ M.angelusImmutatSensumPraeterTotamCreat ∧
    M.angelusImmutatSensumPraeterParticNaturam ∧
    M.ip.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis ∧
    M.disputatioCounts .I_q111_a4 = (3, 1, 3) := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ111⟩ := hB
  obtain ⟨_, _, _, hA4⟩ := hQ111
  obtain ⟨hExt, hIntPhys, hAbExt, hNotTot, hPart⟩ := hA4
  have hCnt := hDisp.1 .I_q111_a4
  exact ⟨hExt, hIntPhys, hAbExt, hNotTot, hPart, hIP.2.2.2.2,
    by simpa [disputatioOf] using hCnt⟩

/-- Physics-invariance certification connecting `RespondeoBody` across `AristotelianPtolemaicCosmology`
and `ModernDetachedCosmology`: under `AristotelianPtolemaicCosmology` (`elementaQuattuorLocusNat`),
Galenic humoral sense-change follows from `RespondeoBody`, whereas under `ModernDetachedCosmology`,
`IP-PHYS-1071` fails while angelic illumination and non-coercion of the intellect and will remain
unconditionally invariant. -/
theorem respondeoBody_physics_invariant (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology →
      M.angelusImmutatSensum .abInterioriSpiritusEtHumores ∧
      M.immutatioSensusAbInterioriSpiritus) ∧
    (¬ @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology →
      M.homoInferiorAngeloIlluminaturAbAngelo ∧
      ¬ M.angelusImmutatVoluntatemAbInteriori ∧
      ¬ M.voluntasNecessitaturAbAngelo ∧
      M.voluntasSemperRemanetLibera) ∧
    (M.homoInferiorAngeloIlluminaturAbAngelo ∧
     ¬ M.angelusImmutatVoluntatemAbInteriori ∧
     ¬ M.voluntasNecessitaturAbAngelo ∧
     M.voluntasSemperRemanetLibera) ∧
    @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.ip_phys_1071_corpora_caelestia_et_humores_elementorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.ip_phys_1071_corpora_caelestia_et_humores_elementorum
      ModernDetachedCosmology detachedPhysIP := by
  have h111_1 := thm_I_q111_a1 M hB
  have h111_2 := thm_I_q111_a2 M hB
  have h111_4 := thm_I_q111_a4 M hB
  have hCore : M.homoInferiorAngeloIlluminaturAbAngelo ∧
      ¬ M.angelusImmutatVoluntatemAbInteriori ∧
      ¬ M.voluntasNecessitaturAbAngelo ∧
      M.voluntasSemperRemanetLibera :=
    ⟨h111_1.2.1, h111_2.2.1, h111_2.2.2.2.2.2.1, h111_2.2.2.2.2.2.2.1⟩
  exact ⟨h111_4.2.1 AristotelianPtolemaicCosmology, fun _ => hCore, hCore,
    ip_phys_1071_mutabilis.1, ip_phys_1071_mutabilis.2⟩

/-- Physics-invariance witness confirming that the core metaphysical and governance doctrines of
`ST I, qq. 107-111` (including flagged `I.q109.a2` and `I.q111.a4`) remain invariant whether
13th-century celestial/humoral hypotheses (`IP-PHYS-1071`) hold under `AristotelianPtolemaicCosmology`
or fail under `ModernDetachedCosmology`. -/
theorem thm_I_q107_q111_phys_invariant (M : I_Q107_Q111_DeGubernationeState) (hB : RespondeoBody M) :
    (M.unusAngelusLoquiturAlii ∧
     M.inferiorAngelusLoquiturSuperiori ∧
     M.ordinesDistinguunturCompletivePerGratiam ∧
     M.praelatioNaturalisInDaemonibus ∧
     M.boniAngeliPraelationemHabentSuperMalos ∧
     M.corporaliaRegunturPerAngelos ∧
     M.solusDeusMiraculaSimpliciterFacit ∧
     M.voluntasSemperRemanetLibera ∧
     M.angelusImmutatSensum .abExterioriSensibile) ∧
    @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.ip_phys_1071_corpora_caelestia_et_humores_elementorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.ip_phys_1071_corpora_caelestia_et_humores_elementorum
      ModernDetachedCosmology detachedPhysIP := by
  obtain ⟨_, _, hQ107, hQ108, hQ109, hQ110, hQ111⟩ := hB
  obtain ⟨h107_1, h107_2, _⟩ := hQ107
  obtain ⟨_, _, _, h108_4, _⟩ := hQ108
  obtain ⟨_, h109_2, _, h109_4⟩ := hQ109
  obtain ⟨h110_1, _, _, h110_4⟩ := hQ110
  obtain ⟨_, h111_2, _, h111_4⟩ := hQ111
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hUnus, _⟩ := h107_1
  obtain ⟨_, _, _, _, _, _, _, _, hInfLoq, _⟩ := h107_2
  obtain ⟨_, _, _, _, hCompG, _⟩ := h108_4
  obtain ⟨_, hPrael, _⟩ := h109_2
  obtain ⟨_, _, _, _, _, hBonMal, _⟩ := h109_4
  obtain ⟨_, _, _, hCorpReg, _⟩ := h110_1
  obtain ⟨_, _, _, _, hSolMir, _⟩ := h110_4
  obtain ⟨_, _, _, _, _, _, hVolLib⟩ := h111_2
  obtain ⟨hSensExt, _⟩ := h111_4
  exact ⟨⟨hUnus, hInfLoq, hCompG, hPrael, hBonMal, hCorpReg, hSolMir, hVolLib, hSensExt⟩,
    ip_phys_1071_mutabilis.1, ip_phys_1071_mutabilis.2⟩

end FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione
