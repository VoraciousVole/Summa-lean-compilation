import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q32_Q36_DePassionibus

/-!
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "QuoadNos", "Ratio", "IdemRe", "DifferensRatione", "AnalogiaEntis", "Ens", "Esse", "Natura", "Habitus", "Accidens", "UltimusFinis", "Fruitio", "Virtus", "Vitium", "Iustitia", "ActusHumanus", "ActusHominis", "MediumRationis"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 32-36 (I_II_Q32_Q36_DePassionibus, 28 articles): Causes of Pleasure (q. 32), Effects of Pleasure (q. 33), Goodness and Malice of Pleasures (q. 34), Pain and Sorrow in Itself (q. 35), and Causes of Sorrow (q. 36). Imports Kernel interfaces and ImplicitPremisesI_II_Q32_Q36_DePassionibus (IP-0321..IP-0325), explicitly models the non-bijective Disputatio article (I-II.q35.a4), and remains strictly invariant under 13th-century PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_II_Q32_Q36_DePassionibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q32_Q36_DePassionibus

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 28 articles in cluster `I_II_Q32_Q36_DePassionibus`. -/
inductive ArticulusCluster where
  | I_II_q32_a1 | I_II_q32_a2 | I_II_q32_a3 | I_II_q32_a4
  | I_II_q32_a5 | I_II_q32_a6 | I_II_q32_a7 | I_II_q32_a8
  | I_II_q33_a1 | I_II_q33_a2 | I_II_q33_a3 | I_II_q33_a4
  | I_II_q34_a1 | I_II_q34_a2 | I_II_q34_a3 | I_II_q34_a4
  | I_II_q35_a1 | I_II_q35_a2 | I_II_q35_a3 | I_II_q35_a4
  | I_II_q35_a5 | I_II_q35_a6 | I_II_q35_a7 | I_II_q35_a8
  | I_II_q36_a1 | I_II_q36_a2 | I_II_q36_a3 | I_II_q36_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_II_q32_a1 => ⟨"I-II.q32.a1"⟩
  | .I_II_q32_a2 => ⟨"I-II.q32.a2"⟩
  | .I_II_q32_a3 => ⟨"I-II.q32.a3"⟩
  | .I_II_q32_a4 => ⟨"I-II.q32.a4"⟩
  | .I_II_q32_a5 => ⟨"I-II.q32.a5"⟩
  | .I_II_q32_a6 => ⟨"I-II.q32.a6"⟩
  | .I_II_q32_a7 => ⟨"I-II.q32.a7"⟩
  | .I_II_q32_a8 => ⟨"I-II.q32.a8"⟩
  | .I_II_q33_a1 => ⟨"I-II.q33.a1"⟩
  | .I_II_q33_a2 => ⟨"I-II.q33.a2"⟩
  | .I_II_q33_a3 => ⟨"I-II.q33.a3"⟩
  | .I_II_q33_a4 => ⟨"I-II.q33.a4"⟩
  | .I_II_q34_a1 => ⟨"I-II.q34.a1"⟩
  | .I_II_q34_a2 => ⟨"I-II.q34.a2"⟩
  | .I_II_q34_a3 => ⟨"I-II.q34.a3"⟩
  | .I_II_q34_a4 => ⟨"I-II.q34.a4"⟩
  | .I_II_q35_a1 => ⟨"I-II.q35.a1"⟩
  | .I_II_q35_a2 => ⟨"I-II.q35.a2"⟩
  | .I_II_q35_a3 => ⟨"I-II.q35.a3"⟩
  | .I_II_q35_a4 => ⟨"I-II.q35.a4"⟩
  | .I_II_q35_a5 => ⟨"I-II.q35.a5"⟩
  | .I_II_q35_a6 => ⟨"I-II.q35.a6"⟩
  | .I_II_q35_a7 => ⟨"I-II.q35.a7"⟩
  | .I_II_q35_a8 => ⟨"I-II.q35.a8"⟩
  | .I_II_q36_a1 => ⟨"I-II.q36.a1"⟩
  | .I_II_q36_a2 => ⟨"I-II.q36.a2"⟩
  | .I_II_q36_a3 => ⟨"I-II.q36.a3"⟩
  | .I_II_q36_a4 => ⟨"I-II.q36.a4"⟩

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

/-! ### Explicit Finite Indices for Non-Bijective Disputatio Article (`I-II.q35.a4`) -/

/-- Three-objection index for non-bijective article `I-II.q35.a4`. -/
inductive Obj3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Two-reply index for non-bijective article `I-II.q35.a4` (`OBJ_3` answered via `DirectResp`). -/
inductive Res2 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective reply map for `I-II.q35.a4` (`RES_1->OBJ_1`, `RES_2->OBJ_2`, `DirectResp: OBJ_3`). -/
def disputatioTarget_I_II_q35_a4 : Res2 → Obj3
  | .res1 => .obj1
  | .res2 => .obj2

/-- Exact packet-grounded *Disputatio* signature for all 28 articles in `I_II_Q32_Q36_DePassionibus`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_II_q32_a1 => ⟨.I_II_q32_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q32_a2 => ⟨.I_II_q32_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q32_a3 => ⟨.I_II_q32_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q32_a4 => ⟨.I_II_q32_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q32_a5 => ⟨.I_II_q32_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q32_a6 => ⟨.I_II_q32_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q32_a7 => ⟨.I_II_q32_a7, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q32_a8 => ⟨.I_II_q32_a8, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q33_a1 => ⟨.I_II_q33_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q33_a2 => ⟨.I_II_q33_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q33_a3 => ⟨.I_II_q33_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q33_a4 => ⟨.I_II_q33_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q34_a1 => ⟨.I_II_q34_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q34_a2 => ⟨.I_II_q34_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q34_a3 => ⟨.I_II_q34_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q34_a4 => ⟨.I_II_q34_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q35_a1 => ⟨.I_II_q35_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q35_a2 => ⟨.I_II_q35_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q35_a3 => ⟨.I_II_q35_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q35_a4 => ⟨.I_II_q35_a4, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], [.obj 3]⟩
  | .I_II_q35_a5 => ⟨.I_II_q35_a5, 5, 1, 5, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩,
       ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q35_a6 => ⟨.I_II_q35_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q35_a7 => ⟨.I_II_q35_a7, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q35_a8 => ⟨.I_II_q35_a8, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q36_a1 => ⟨.I_II_q36_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q36_a2 => ⟨.I_II_q36_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q36_a3 => ⟨.I_II_q36_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q36_a4 => ⟨.I_II_q36_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Modes of presence in hope and memory vs. actual attainment (`ST I-II, q. 32, a. 3`). -/
inductive ModusPraesentiae where
  | praesentiaRealisActualis
  | spesSecundumFacultatem
  | memoriaSecundumApprehensionem
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for intentional presence of absent goods (`ST I-II, q. 32, a. 3`). -/
inductive RespectusPraesentiae where
  | secundumApprehensionemSimilitudinis
  | secundumFacultatemConsequendi
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for moral goodness of every pleasure (`ST I-II, q. 34, a. 2`). -/
inductive RespectusBonitatisDelectationis where
  | bonumSensibileVelApparensQuoadHunc
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for shunning sorrow more than seeking pleasure (`ST I-II, q. 35, a. 6`). -/
inductive RespectusFugaeTristitiae where
  | perAccidensQuoadNosPropterMaiusBonum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for outward pain vs. interior sorrow (`ST I-II, q. 35, a. 7`). -/
inductive RespectusDolorisExterioris where
  | vehementiorQuoadNosPropterSensum
  deriving DecidableEq, Repr

/-- Damascene's four analogical species of sorrow (`ST I-II, q. 35, a. 8`). -/
inductive SpeciesTristitiae where
  | misericordia
  | invidia
  | anxietas
  | acedia
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemma (`I-II.q35.a4`) -/

/-- Structural witness certifying that `[NON-BIJ]` article `I-II.q35.a4`
(`3 OBJ, 1 SC, 2 RES | DirectResp: OBJ_3`) is strictly non-bijective. -/
theorem disputatio_non_bijective_q35_a4 :
    ¬ Function.Surjective disputatioTarget_I_II_q35_a4 ∧
    (disputatioOf .I_II_q35_a4).bijective = false := by
  refine ⟨?_, rfl⟩
  intro hSurj
  obtain ⟨r, hr⟩ := hSurj .obj3
  cases r <;> cases hr

/-! ## Open Canonical State Record (`I_II_Q32_Q36_DePassionibusState`) -/

/--
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Ratio", "IdemRe", "DifferensRatione", "AnalogiaEntis", "Esse", "Natura", "Fruitio", "Virtus"]
@english_summary "Open canonical state record for ST I-II, qq. 32-36 (28 articles). All doctrinal assertions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_II_Q32_Q36_DePassionibusState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0321`..`IP-0325`)
  ip : ImplicitPremisesI_II_Q32_Q36_DePassionibus

  -- Core Kernel backbones
  U                        : Type
  onto                     : OntologiaPrima U
  modalis                  : OrdoModalis
  deus                     : U
  distinctioCausalis       : DistinctioReEtRatione Ratio
  distinctioMalumAmissio   : DistinctioReEtRatione Ratio

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid` separations)
  praesentiaAbsensQual     : QualifiedPred ModusPraesentiae RespectusPraesentiae
  omnisDelectatioBonaQual  : QualifiedPred Unit RespectusBonitatisDelectationis
  tristitiaMagisFugQual    : QualifiedPred Unit RespectusFugaeTristitiae
  dolorExteriorMaiorQual   : QualifiedPred Unit RespectusDolorisExterioris

  -- Many-to-many *Disputatio* interface (explicitly retaining `[NON-BIJ]` article `I-II.q35.a4`)
  hasDisputatioEdge        : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode        : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts         : ArticulusCluster → Nat × Nat × Nat
  graph_I_II_q35_a4        : DisputatioSignature
  target_q35_a4            : Res2 → Obj3
  directResp_q35_a4        : Obj3 → Prop

  -- Question 32: De causis delectationis (`I-II.q32.a1`–`a8`)
  delectatioRequiritConiunctionemEtCognitionem : Prop
  operatioEstPropriaCausaDelectationis          : Prop
  possessioDelectatPerUsumOperationis           : Prop
  operatioSolaSineObiectoSufficit               : Prop

  motusEstCausaDelectationisPerAccidens         : Prop
  mutabilitasNaturaeFacitMotumDelectabilem      : Prop
  delectatioDivinaSineMotuEtMutatione           : Prop
  motusPerSeEstEssentiaDelectationis            : Prop

  praesentiaRealisMaximeDelectat                : Prop
  spesDelectatPlusQuamMemoria                   : Prop
  spesEtMemoriaNulloModoDelectant               : Prop

  tristitiaCausatDelectationemPerAccidens       : Prop
  tristitiaMemorataCommendatCarereMalo          : Prop
  tristitiaPerSeCausatDelectationem             : Prop

  actionesAliorumDelectantTripliciter           : Prop
  amicusAlterIpsePerAmorem                      : Prop
  actionesAliorumNumquamDelectant               : Prop

  benefacereAlteriDelectatTripliciter           : Prop
  benefacereExAbundantiaEtBonaSpe               : Prop
  benefacerePerSeEstTriste                      : Prop

  similitudoEstUnitasEtCausaAmoris              : Prop
  similitudoPerSeCausatDelectationem            : Prop
  similitudoLaeditPerAccidensExExcessuVelRival  : Prop
  similitudoPerSeCausatTristitiam               : Prop

  admiratioEstDesideriumSciendi                 : Prop
  admiratioDelectatPropterSpemCognitionis       : Prop
  ignorantiaUtSicEstDelectabilis                : Prop

  -- Question 33: De effectibus delectationis (`I-II.q33.a1`–`a4`)
  dilatatioDiciturMetaphoriceInAnima            : Prop
  dilatatioSecundumApprehensionemEtAffectum     : Prop
  delectatioNumquamDilatatCorEtAnimum           : Prop

  delectatioSpiritualisCausatSitimSineFastidio  : Prop
  delectatioCorporalisSuccessivaCausatFastidium : Prop
  omnisDelectatioStatimFastidiumParit           : Prop

  delectatioIntellectualisAdiuvatRationem       : Prop
  delectatioCorporalisImpeditRationemTripliciter : Prop
  ligatioRationisExTransmutationePhantasmatum   : Prop
  delectatioCorporalisNumquamImpeditRationem    : Prop

  delectatioPerficitOperationemUtFinisSuperv    : Prop
  delectatioAdiuvatAgentemPerDiligentiam        : Prop
  delectatioImpeditOmnemOperationem             : Prop

  -- Question 34: De bonitate et malitia delectationum (`I-II.q34.a1`–`a4`)
  malumMoralisEstPrivatioDebitiOrdineRationis   : Prop
  quaelibetDelectatioSecundumRationemEstBona    : Prop
  ligatioNonCulpabilisInConiugioExPeccatoOrig   : Prop
  omnisDelectatioSimpliciterEstMala             : Prop

  delectatioBonaMoraliterExConformitateRationi  : Prop
  bonumDelectabileNonAequivaletBonoSimpliciter  : Prop
  omnisDelectatioEstMoraliterBona               : Prop

  delectatioIntellectualisEstActusPerfecti      : Prop
  fruitioDeiEstOptimumInRebusHumanis            : Prop
  nullaDelectatioEstOptimumHumanum              : Prop

  delectatioVoluntatisRationalisEstMensuraMoris : Prop
  virtuosusEstMensuraInHumanis                  : Prop
  delectatioAppetitusSensitiviEstMensuraMoris   : Prop

  -- Question 35: De dolore seu tristitia secundum se (`I-II.q35.a1`–`a8`)
  dolorEstPassioAnimaeInAppetitu                : Prop
  dolorRequiritConiunctionemEtPerceptionemMali  : Prop
  dolorEstTantumPassioCorporisSineAnima         : Prop

  tristitiaEstSpeciesDolorisExApprehensioneInt  : Prop
  omnisTristitiaEstDolor                        : Prop
  omnisDolorEstTristitia                        : Prop

  passionesSpecificanturExProsequutioneEtFuga   : Prop
  tristitiaEtDelectatioDeEodemContrariae        : Prop
  tristitiaNumquamContrariaturDelectationi      : Prop

  tristitiaEtDelectatioDeContrariisHabentAffin  : Prop
  tristitiaEtDelectatioDeDisparatisNonContrPerSe : Prop
  omnisTristitiaOmniDelectationiContrariatur    : Prop

  rationesContrariorumInMenteNonSuntContrariae  : Prop
  contemplatioCaretTristitiaContrariaPerSe      : Prop
  tristitiaAcciditContemplationiPerFatigationem : Prop
  contemplatioHabetTristitiamContrariamPerSe    : Prop

  bonumPerSeMagisAppetendumQuamMalumFugiendum   : Prop
  tristitiaPerSeMagisFugiendaQuamDelectAppet    : Prop

  dolorInteriorSimpliciterMaiorExteriori        : Prop
  dolorInteriorRepugnatDirecteAppetitusRadici   : Prop
  dolorExteriorSimpliciterMaiorInteriori        : Prop

  quattuorSpeciesTristitiaePerAnalogiamAdExtran : Prop
  misericordiaInvidiaAnxietasAcedia             : SpeciesTristitiae → Prop
  speciesTristitiaePraedicanturUnivoce          : Prop

  -- Question 36: De causis tristitiae seu doloris (`I-II.q36.a1`–`a4`)
  malumEstPrivatioBoniInRe                      : Prop
  malumConiunctumEstPropriaCausaDolorisUtTerm   : Prop
  bonumAmissumSeHabetUtPrincipiumPerAmorem      : Prop
  bonumAmissumEstFormaliterMagisObiectumQuamMal : Prop

  concupiscentiaImpeditaCausatTristitiamUtPrinc : Prop
  amorEstUniversalisRadixDolorisImpeditoDesid   : Prop
  concupiscentiaNulloModoCausatTristitiam       : Prop

  unumConvertiturCumBonoEtEnte                  : Prop
  appetitusUnitatisCausatTristitiamExDivisione  : Prop
  appetitusUnitatisNumquamCausatDolorem         : Prop

  potestasMaiorIrresistibilisCausatDolorem      : Prop
  potestasMaiorExigitInclinatAppetitusContrariam : Prop
  cessanteRenisuCessatViolentiaEtTristitia      : Prop
  potestasIrresistibilisCausatDoloremSineRenisu : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0321`..`IP-0325`) are active. -/
def ImplicitPremisesActive (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.ip.ip_0321_operatio_praesentia_et_mutabilitas_delectationis ∧
  M.ip.ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua ∧
  M.ip.ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum ∧
  M.ip.ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae ∧
  M.ip.ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens

/-- Many-to-many *Disputatio* soundness across all 28 articles, explicitly encoding
non-bijective article `I-II.q35.a4`. -/
def DisputatioWellFormed (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- [NON-BIJ] `I-II.q35.a4`: 3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_3
  M.graph_I_II_q35_a4 = disputatioOf .I_II_q35_a4 ∧
  M.target_q35_a4 = disputatioTarget_I_II_q35_a4 ∧
  M.directResp_q35_a4 .obj3

/-! ### Per-Article Core Doctrinal Theses (Questions 32–36) -/

/-- Doctrinal theses of `I-II.q32.a1`: Operation is the proper cause of pleasure, joining subject and apprehended good. -/
def Thesis_I_II_q32_a1 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.delectatioRequiritConiunctionemEtCognitionem ∧
  M.operatioEstPropriaCausaDelectationis ∧
  M.possessioDelectatPerUsumOperationis ∧
  ¬ M.operatioSolaSineObiectoSufficit

/-- Doctrinal theses of `I-II.q32.a2`: Movement causes pleasure *per accidens* for mutable natures; immutable *ActusPurus* delights without motion. -/
def Thesis_I_II_q32_a2 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.motusEstCausaDelectationisPerAccidens ∧
  M.mutabilitasNaturaeFacitMotumDelectabilem ∧
  M.delectatioDivinaSineMotuEtMutatione ∧
  ¬ M.motusPerSeEstEssentiaDelectationis

/-- Doctrinal theses of `I-II.q32.a3`: Actual presence delights most; hope and memory delight *secundum quid* though absent *simpliciter*, with hope surpassing memory. -/
def Thesis_I_II_q32_a3 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.praesentiaRealisMaximeDelectat ∧
  M.spesDelectatPlusQuamMemoria ∧
  ¬ M.praesentiaAbsensQual.simpliciter .spesSecundumFacultatem ∧
  M.praesentiaAbsensQual.secundumQuid .secundumFacultatemConsequendi .spesSecundumFacultatem ∧
  ¬ M.praesentiaAbsensQual.simpliciter .memoriaSecundumApprehensionem ∧
  M.praesentiaAbsensQual.secundumQuid .secundumApprehensionemSimilitudinis .memoriaSecundumApprehensionem ∧
  ¬ M.spesEtMemoriaNulloModoDelectant

/-- Doctrinal theses of `I-II.q32.a4`: Sadness causes pleasure *per accidens* by recalling the beloved or accentuating deliverance from evil. -/
def Thesis_I_II_q32_a4 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.tristitiaCausatDelectationemPerAccidens ∧
  M.tristitiaMemorataCommendatCarereMalo ∧
  ¬ M.tristitiaPerSeCausatDelectationem

/-- Doctrinal theses of `I-II.q32.a5`: Actions of others please us by benefit, self-esteem, or love viewing a friend as *alter ipse*. -/
def Thesis_I_II_q32_a5 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.actionesAliorumDelectantTripliciter ∧
  M.amicusAlterIpsePerAmorem ∧
  ¬ M.actionesAliorumNumquamDelectant

/-- Doctrinal theses of `I-II.q32.a6`: Doing good to another pleases by shared good, hoped return, or exercise of generous abundance. -/
def Thesis_I_II_q32_a6 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.benefacereAlteriDelectatTripliciter ∧
  M.benefacereExAbundantiaEtBonaSpe ∧
  ¬ M.benefacerePerSeEstTriste

/-- Doctrinal theses of `I-II.q32.a7`: Likeness *per se* causes pleasure via unity and love, displeasing only *per accidens* through excess or rivalry. -/
def Thesis_I_II_q32_a7 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.similitudoEstUnitasEtCausaAmoris ∧
  M.similitudoPerSeCausatDelectationem ∧
  M.similitudoLaeditPerAccidensExExcessuVelRival ∧
  ¬ M.similitudoPerSeCausatTristitiam

/-- Doctrinal theses of `I-II.q32.a8`: Wonder is desire to know and pleases through hope of discovering the unknown cause. -/
def Thesis_I_II_q32_a8 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.admiratioEstDesideriumSciendi ∧
  M.admiratioDelectatPropterSpemCognitionis ∧
  ¬ M.ignorantiaUtSicEstDelectabilis

/-- Doctrinal theses of `I-II.q33.a1`: Pleasure metaphorically expands both apprehension and affection toward the beloved good. -/
def Thesis_I_II_q33_a1 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.dilatatioDiciturMetaphoriceInAnima ∧
  M.dilatatioSecundumApprehensionemEtAffectum ∧
  ¬ M.delectatioNumquamDilatatCorEtAnimum

/-- Doctrinal theses of `I-II.q33.a2`: Spiritual pleasure causes thirst without *fastidium*; successive bodily pleasure generates distaste upon satiety. -/
def Thesis_I_II_q33_a2 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.delectatioSpiritualisCausatSitimSineFastidio ∧
  M.delectatioCorporalisSuccessivaCausatFastidium ∧
  ¬ M.omnisDelectatioStatimFastidiumParit

/-- Doctrinal theses of `I-II.q33.a3`: Intellectual pleasure aids reason; bodily pleasure hinders it by distraction, moral contrariety, and *ligatio* of phantasms. -/
def Thesis_I_II_q33_a3 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.delectatioIntellectualisAdiuvatRationem ∧
  M.delectatioCorporalisImpeditRationemTripliciter ∧
  M.ligatioRationisExTransmutationePhantasmatum ∧
  ¬ M.delectatioCorporalisNumquamImpeditRationem

/-- Doctrinal theses of `I-II.q33.a4`: Pleasure perfects operation as supervening end and via agent diligence (*idem re, differens ratione*). -/
def Thesis_I_II_q33_a4 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.delectatioPerficitOperationemUtFinisSuperv ∧
  M.delectatioAdiuvatAgentemPerDiligentiam ∧
  M.distinctioCausalis.idemRe ⟨"causaEfficiens"⟩ ⟨"causaFinalis"⟩ ∧
  M.distinctioCausalis.differensRatione ⟨"causaEfficiens"⟩ ⟨"causaFinalis"⟩ ∧
  ¬ M.delectatioImpeditOmnemOperationem

/-- Doctrinal theses of `I-II.q34.a1`: Not every pleasure is evil; pleasure aligned with reason is good, and non-culpable conjugal *ligatio* stems from original sin. -/
def Thesis_I_II_q34_a1 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.malumMoralisEstPrivatioDebitiOrdineRationis ∧
  M.quaelibetDelectatioSecundumRationemEstBona ∧
  M.ligatioNonCulpabilisInConiugioExPeccatoOrig ∧
  ¬ M.omnisDelectatioSimpliciterEstMala

/-- Doctrinal theses of `I-II.q34.a2`: Not every pleasure is morally good *simpliciter*, even though all pleasure is good *secundum quid* (*quoad hunc*). -/
def Thesis_I_II_q34_a2 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.delectatioBonaMoraliterExConformitateRationi ∧
  M.bonumDelectabileNonAequivaletBonoSimpliciter ∧
  ¬ M.omnisDelectatioEstMoraliterBona ∧
  ¬ M.omnisDelectatioBonaQual.simpliciter () ∧
  M.omnisDelectatioBonaQual.secundumQuid .bonumSensibileVelApparensQuoadHunc ()

/-- Doctrinal theses of `I-II.q34.a3`: Intellectual delight is *actus perfecti*, and *fruitio Dei* is the *optimum* among human goods. -/
def Thesis_I_II_q34_a3 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.delectatioIntellectualisEstActusPerfecti ∧
  M.fruitioDeiEstOptimumInRebusHumanis ∧
  ¬ M.nullaDelectatioEstOptimumHumanum

/-- Doctrinal theses of `I-II.q34.a4`: Pleasure of the rational will (virtuous person), not sensitive appetite, is the measure of moral goodness or evil. -/
def Thesis_I_II_q34_a4 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.delectatioVoluntatisRationalisEstMensuraMoris ∧
  M.virtuosusEstMensuraInHumanis ∧
  ¬ M.delectatioAppetitusSensitiviEstMensuraMoris

/-- Doctrinal theses of `I-II.q35.a1`: Pain is formally a passion of the soul's appetite requiring perceived conjunction with evil. -/
def Thesis_I_II_q35_a1 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.dolorEstPassioAnimaeInAppetitu ∧
  M.dolorRequiritConiunctionemEtPerceptionemMali ∧
  ¬ M.dolorEstTantumPassioCorporisSineAnima

/-- Doctrinal theses of `I-II.q35.a2`: Sorrow (*tristitia*) is the species of pain arising from interior apprehension; all sorrow is pain, not conversely. -/
def Thesis_I_II_q35_a2 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.tristitiaEstSpeciesDolorisExApprehensioneInt ∧
  M.omnisTristitiaEstDolor ∧
  ¬ M.omnisDolorEstTristitia

/-- Doctrinal theses of `I-II.q35.a3`: Passions are specified relationally by pursuit and flight; sorrow and pleasure on the same object are contrary. -/
def Thesis_I_II_q35_a3 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.passionesSpecificanturExProsequutioneEtFuga ∧
  M.tristitiaEtDelectatioDeEodemContrariae ∧
  ¬ M.tristitiaNumquamContrariaturDelectationi

/-- Doctrinal theses of `I-II.q35.a4`: Not all sorrow is contrary to all pleasure; contraries share affinity and disparate passions do not clash *per se*. -/
def Thesis_I_II_q35_a4 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.tristitiaEtDelectatioDeContrariisHabentAffin ∧
  M.tristitiaEtDelectatioDeDisparatisNonContrPerSe ∧
  ¬ M.omnisTristitiaOmniDelectationiContrariatur

/-- Doctrinal theses of `I-II.q35.a5`: Contemplation has no *per se* contrary sorrow (*rationes contrariorum in mente non sunt contrariae*), only *per accidens* fatigue. -/
def Thesis_I_II_q35_a5 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.rationesContrariorumInMenteNonSuntContrariae ∧
  M.contemplatioCaretTristitiaContrariaPerSe ∧
  M.tristitiaAcciditContemplationiPerFatigationem ∧
  ¬ M.contemplatioHabetTristitiamContrariamPerSe

/-- Doctrinal theses of `I-II.q35.a6`: *Per se*, pleasure is more to be sought than sorrow shunned, though sorrow is shunned more *per accidens* (*quoad nos*). -/
def Thesis_I_II_q35_a6 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.bonumPerSeMagisAppetendumQuamMalumFugiendum ∧
  ¬ M.tristitiaPerSeMagisFugiendaQuamDelectAppet ∧
  ¬ M.tristitiaMagisFugQual.simpliciter () ∧
  M.tristitiaMagisFugQual.secundumQuid .perAccidensQuoadNosPropterMaiusBonum ()

/-- Doctrinal theses of `I-II.q35.a7`: Interior sorrow is *simpliciter* greater than outward pain, which feels sharper *quoad nos* via sensory immediacy. -/
def Thesis_I_II_q35_a7 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.dolorInteriorSimpliciterMaiorExteriori ∧
  M.dolorInteriorRepugnatDirecteAppetitusRadici ∧
  ¬ M.dolorExteriorSimpliciterMaiorInteriori ∧
  ¬ M.dolorExteriorMaiorQual.simpliciter () ∧
  M.dolorExteriorMaiorQual.secundumQuid .vehementiorQuoadNosPropterSensum ()

/-- Doctrinal theses of `I-II.q35.a8`: Damascene's four species (*misericordia*, *invidia*, *anxietas*, *acedia*) extend sorrow analogically to *extranea*. -/
def Thesis_I_II_q35_a8 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.quattuorSpeciesTristitiaePerAnalogiamAdExtran ∧
  (∀ s : SpeciesTristitiae, M.misericordiaInvidiaAnxietasAcedia s) ∧
  ¬ M.speciesTristitiaePraedicanturUnivoce

/-- Doctrinal theses of `I-II.q36.a1`: *In re* evil is privation, yet *ex parte apprehensionis* (*ens rationis*) *malum coniunctum* is sorrow's formal object/terminus. -/
def Thesis_I_II_q36_a1 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.malumEstPrivatioBoniInRe ∧
  M.malumConiunctumEstPropriaCausaDolorisUtTerm ∧
  M.bonumAmissumSeHabetUtPrincipiumPerAmorem ∧
  M.distinctioMalumAmissio.idemRe ⟨"bonumAmissum"⟩ ⟨"malumConiunctum"⟩ ∧
  M.distinctioMalumAmissio.differensRatione ⟨"bonumAmissum"⟩ ⟨"malumConiunctum"⟩ ∧
  ¬ M.bonumAmissumEstFormaliterMagisObiectumQuamMal

/-- Doctrinal theses of `I-II.q36.a2`: Impeded desire (*concupiscentia*) and love act as *principium motus* causing sorrow. -/
def Thesis_I_II_q36_a2 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.concupiscentiaImpeditaCausatTristitiamUtPrinc ∧
  M.amorEstUniversalisRadixDolorisImpeditoDesid ∧
  ¬ M.concupiscentiaNulloModoCausatTristitiam

/-- Doctrinal theses of `I-II.q36.a3`: Because *unum* is convertible with *bonum*, the craving for due unity causes sorrow upon division. -/
def Thesis_I_II_q36_a3 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.unumConvertiturCumBonoEtEnte ∧
  M.appetitusUnitatisCausatTristitiamExDivisione ∧
  ¬ M.appetitusUnitatisNumquamCausatDolorem

/-- Doctrinal theses of `I-II.q36.a4`: Irresistible external power causes sorrow precisely while forcing an evil against a remaining contrary inclination. -/
def Thesis_I_II_q36_a4 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.modalis.conveniens M.cessanteRenisuCessatViolentiaEtTristitia ∧
  M.potestasMaiorIrresistibilisCausatDolorem ∧
  M.potestasMaiorExigitInclinatAppetitusContrariam ∧
  M.cessanteRenisuCessatViolentiaEtTristitia ∧
  ¬ M.potestasIrresistibilisCausatDoloremSineRenisu

/-- Core Thomistic theses of Question 32: *De causis delectationis* (`I-II.q32.a1`–`a8`). -/
def CoreQ32_DeCausisDelectationis (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  Thesis_I_II_q32_a1 M ∧
  Thesis_I_II_q32_a2 M ∧
  Thesis_I_II_q32_a3 M ∧
  Thesis_I_II_q32_a4 M ∧
  Thesis_I_II_q32_a5 M ∧
  Thesis_I_II_q32_a6 M ∧
  Thesis_I_II_q32_a7 M ∧
  Thesis_I_II_q32_a8 M

/-- Core Thomistic theses of Question 33: *De effectibus delectationis* (`I-II.q33.a1`–`a4`). -/
def CoreQ33_DeEffectibusDelectationis (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  Thesis_I_II_q33_a1 M ∧
  Thesis_I_II_q33_a2 M ∧
  Thesis_I_II_q33_a3 M ∧
  Thesis_I_II_q33_a4 M

/-- Core Thomistic theses of Question 34: *De bonitate et malitia delectationum* (`I-II.q34.a1`–`a4`). -/
def CoreQ34_DeBonitateEtMalitiaDelectationum (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  Thesis_I_II_q34_a1 M ∧
  Thesis_I_II_q34_a2 M ∧
  Thesis_I_II_q34_a3 M ∧
  Thesis_I_II_q34_a4 M

/-- Core Thomistic theses of Question 35: *De dolore seu tristitia secundum se* (`I-II.q35.a1`–`a8`). -/
def CoreQ35_DeDoloreEtTristitia (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  Thesis_I_II_q35_a1 M ∧
  Thesis_I_II_q35_a2 M ∧
  Thesis_I_II_q35_a3 M ∧
  Thesis_I_II_q35_a4 M ∧
  Thesis_I_II_q35_a5 M ∧
  Thesis_I_II_q35_a6 M ∧
  Thesis_I_II_q35_a7 M ∧
  Thesis_I_II_q35_a8 M

/-- Core Thomistic theses of Question 36: *De causis tristitiae seu doloris* (`I-II.q36.a1`–`a4`). -/
def CoreQ36_DeCausisTristitiae (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  Thesis_I_II_q36_a1 M ∧
  Thesis_I_II_q36_a2 M ∧
  Thesis_I_II_q36_a3 M ∧
  Thesis_I_II_q36_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_II_Q32_Q36_DePassionibus`.
Conjoins the five active `ImplicitPremises` (`IP-0321`..`IP-0325`), full packet-faithful
*Disputatio* soundness (including non-bijective article `I-II.q35.a4`), and all core doctrinal
theses across all 28 articles of ST I-II, qq. 32–36, while keeping 13th-century
`PhysicalCosmology` modularly detached.
-/
def RespondeoBody (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ32_DeCausisDelectationis M ∧
  CoreQ33_DeEffectibusDelectationis M ∧
  CoreQ34_DeBonitateEtMalitiaDelectationum M ∧
  CoreQ35_DeDoloreEtTristitia M ∧
  CoreQ36_DeCausisTristitiae M

/-! ## Question 32: De causis delectationis (`I-II.q32.a1` – `I-II.q32.a8`) -/

/--
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Conveniens", "Ratio"]
@english_summary "Pleasure requires both attainment of a fitting good and cognition of that attainment, each of which is an operation (IP-0321); hence operation (including the use of possessions) is the proper cause of pleasure, while operation without its fitting object does not suffice."
-/
theorem thm_I_II_q32_a1 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioRequiritConiunctionemEtCognitionem ∧
    M.operatioEstPropriaCausaDelectationis ∧
    M.possessioDelectatPerUsumOperationis ∧
    ¬ M.operatioSolaSineObiectoSufficit ∧
    M.ip.ip_0321_operatio_praesentia_et_mutabilitas_delectationis ∧
    M.hasDisputatioEdge .I_II_q32_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.1 with ⟨hReq, hOp, hPos, hNoSol⟩
  have hEdge := hDisp.2.1 .I_II_q32_a1
  exact ⟨hReq, hOp, hPos, hNoSol, hIP.1,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q32.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "PerAccidens", "Natura", "Esse"]
@english_summary "Movement causes pleasure per accidens only in mutable natures that cannot possess their good all at once (IP-0321); for immutable ActusPurus (God), whose essence is His being without passive potency or prime matter, there is delight without motion."
-/
theorem thm_I_II_q32_a2 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    (M.onto.esseIdemCumEssentia M.deus ∧
     ¬ M.onto.habetPotentiamPass M.deus ∧
     ¬ M.onto.materiaPrima M.deus) ∧
    M.motusEstCausaDelectationisPerAccidens ∧
    M.mutabilitasNaturaeFacitMotumDelectabilem ∧
    M.delectatioDivinaSineMotuEtMutatione ∧
    ¬ M.motusPerSeEstEssentiaDelectationis ∧
    M.hasDisputatioEdge .I_II_q32_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.1 with ⟨hDeus, hMot, hMut, hDiv, hNoPerSe⟩
  have hBr := M.ip.bridge_ip_0321_praesentia_et_immutabilitas hIP.1
  have hEdge := hDisp.2.1 .I_II_q32_a2
  exact ⟨hBr.2 M.onto M.deus hDeus, hMot, hMut, hDiv, hNoPerSe,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q32.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PassioAnimae"]
@english_summary "Actual real presence delights most, while hope and memory concern goods absent simpliciter yet present secundum quid by cognitive likeness or faculty of attainment (IP-0321); hence hope causes greater pleasure than memory."
-/
theorem thm_I_II_q32_a3 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.praesentiaRealisMaximeDelectat ∧
    M.spesDelectatPlusQuamMemoria ∧
    (¬ M.praesentiaAbsensQual.simpliciter .spesSecundumFacultatem ∧
     M.praesentiaAbsensQual.secundumQuid .secundumFacultatemConsequendi .spesSecundumFacultatem) ∧
    (¬ M.praesentiaAbsensQual.simpliciter .memoriaSecundumApprehensionem ∧
     M.praesentiaAbsensQual.secundumQuid .secundumApprehensionemSimilitudinis .memoriaSecundumApprehensionem) ∧
    ¬ M.spesEtMemoriaNulloModoDelectant ∧
    M.hasDisputatioEdge .I_II_q32_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.1 with ⟨hReal, hSpMem, hSNo, hSSec, hMNo, hMSec, hNoNull⟩
  have hBr := M.ip.bridge_ip_0321_praesentia_et_immutabilitas hIP.1
  have hEdge := hDisp.2.1 .I_II_q32_a3
  exact ⟨hReal, hSpMem,
    hBr.1 M.praesentiaAbsensQual .spesSecundumFacultatem .secundumFacultatemConsequendi hSNo hSSec,
    hBr.1 M.praesentiaAbsensQual .memoriaSecundumApprehensionem .secundumApprehensionemSimilitudinis hMNo hMSec,
    hNoNull,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q32.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerAccidens", "PerSe", "PassioAnimae"]
@english_summary "Sadness causes pleasure per accidens (never per se) either when actual sorrow recalls the beloved good or when remembered sorrow heightens present deliverance from evil (IP-0321)."
-/
theorem thm_I_II_q32_a4 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.tristitiaCausatDelectationemPerAccidens ∧
    M.tristitiaMemorataCommendatCarereMalo ∧
    ¬ M.tristitiaPerSeCausatDelectationem ∧
    M.hasDisputatioEdge .I_II_q32_a4 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a4 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.2.1 with ⟨hPerAcc, hMem, hNoPerSe⟩
  have hEdge := hDisp.2.1 .I_II_q32_a4
  exact ⟨hPerAcc, hMem, hNoPerSe,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q32.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Conveniens"]
@english_summary "The actions of others cause us pleasure in three ways: insofar as we obtain a good from them, perceive our own good through them, or regard a friend as alter ipse through love (IP-0321)."
-/
theorem thm_I_II_q32_a5 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.actionesAliorumDelectantTripliciter ∧
    M.amicusAlterIpsePerAmorem ∧
    ¬ M.actionesAliorumNumquamDelectant ∧
    M.hasDisputatioEdge .I_II_q32_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a5 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a5 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.2.2.1 with ⟨hTrip, hAlter, hNoNumq⟩
  have hEdge := hDisp.2.1 .I_II_q32_a5
  exact ⟨hTrip, hAlter, hNoNumq,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q32.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerAccidens", "SecundumQuid"]
@english_summary "Doing good to another causes pleasure by loving union with the recipient's good, hope of return, and exercise of one's own generous abundance (IP-0321), failing only per accidens from reluctance or stinginess."
-/
theorem thm_I_II_q32_a6 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.benefacereAlteriDelectatTripliciter ∧
    M.benefacereExAbundantiaEtBonaSpe ∧
    ¬ M.benefacerePerSeEstTriste ∧
    M.hasDisputatioEdge .I_II_q32_a6 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a6 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a6 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.2.2.2.1 with ⟨hTrip, hAbund, hNoTr⟩
  have hEdge := hDisp.2.1 .I_II_q32_a6
  exact ⟨hTrip, hAbund, hNoTr,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q32.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Conveniens"]
@english_summary "Because likeness is a kind of unity and love delights in unity, likeness per se causes pleasure and produces distaste or rivalry only per accidens through organic excess or competition for private gain (IP-0321)."
-/
theorem thm_I_II_q32_a7 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.similitudoEstUnitasEtCausaAmoris ∧
    M.similitudoPerSeCausatDelectationem ∧
    M.similitudoLaeditPerAccidensExExcessuVelRival ∧
    ¬ M.similitudoPerSeCausatTristitiam ∧
    M.hasDisputatioEdge .I_II_q32_a7 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a7 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a7 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.2.2.2.2.1 with ⟨hUnit, hPerSe, hPerAcc, hNoTr⟩
  have hEdge := hDisp.2.1 .I_II_q32_a7
  exact ⟨hUnit, hPerSe, hPerAcc, hNoTr,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q32.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "PassioAnimae"]
@english_summary "Wonder is a desire for knowledge of an unknown cause and pleases insofar as it carries the hope of attaining that knowledge through rational comparison (IP-0321), whereas ignorance itself is not pleasant."
-/
theorem thm_I_II_q32_a8 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.admiratioEstDesideriumSciendi ∧
    M.admiratioDelectatPropterSpemCognitionis ∧
    ¬ M.ignorantiaUtSicEstDelectabilis ∧
    M.hasDisputatioEdge .I_II_q32_a8 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a8 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q32_a8 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.2.2.2.2.2 with ⟨hDes, hSp, hNoIgn⟩
  have hEdge := hDisp.2.1 .I_II_q32_a8
  exact ⟨hDes, hSp, hNoIgn,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 33: De effectibus delectationis (`I-II.q33.a1` – `I-II.q33.a4`) -/

/--
@provenance st_id="I-II.q33.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio"]
@english_summary "Expansion (dilatatio) is attributed metaphorically to the soul's apprehension and affection under pleasure as the mind ranges over the beloved good and the appetite opens to embrace it (IP-0322)."
-/
theorem thm_I_II_q33_a1 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.dilatatioDiciturMetaphoriceInAnima ∧
    M.dilatatioSecundumApprehensionemEtAffectum ∧
    ¬ M.delectatioNumquamDilatatCorEtAnimum ∧
    M.ip.ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua ∧
    M.hasDisputatioEdge .I_II_q33_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.1 with ⟨hMet, hApp, hNoNumq⟩
  have hEdge := hDisp.2.1 .I_II_q33_a1
  exact ⟨hMet, hApp, hNoNumq, hIP.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q33.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SecundumSe", "PerAccidens", "Natura"]
@english_summary "Spiritual pleasures perfect nature without distaste and intensify thirst for fuller possession secundum se, whereas successive bodily pleasures eventually induce satiation and fastidium (IP-0322)."
-/
theorem thm_I_II_q33_a2 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioSpiritualisCausatSitimSineFastidio ∧
    M.delectatioCorporalisSuccessivaCausatFastidium ∧
    ¬ M.omnisDelectatioStatimFastidiumParit ∧
    M.hasDisputatioEdge .I_II_q33_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a2 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a2 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.2.1 with ⟨hSp, hCorp, hNoFast⟩
  have hEdge := hDisp.2.1 .I_II_q33_a2
  exact ⟨hSp, hCorp, hNoFast,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q33.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Natura", "Virtus"]
@english_summary "Appropriate intellectual pleasure assists reason, whereas bodily pleasure hinders reason triply: by distracting finite attention, opposing practical prudence, and imposing bodily ligatio on the phantasms required by the embodied human composite (distinct from separated angelic intellect; IP-0322)."
-/
theorem thm_I_II_q33_a3 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioIntellectualisAdiuvatRationem ∧
    M.delectatioCorporalisImpeditRationemTripliciter ∧
    M.ligatioRationisExTransmutationePhantasmatum ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus ∧
    ¬ M.delectatioCorporalisNumquamImpeditRationem ∧
    M.hasDisputatioEdge .I_II_q33_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.2.2.1 with ⟨hInt, hImp, hLig, hNoNumq⟩
  have hBr := M.ip.bridge_ip_0322_causalitas_et_phantasmata hIP.2.1
  have hEdge := hDisp.2.1 .I_II_q33_a3
  exact ⟨hInt, hImp, hLig, hBr.2, hNoNumq,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q33.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Pleasure perfects operation doubly: formally as a supervening end and indirectly as efficient booster of agent diligence, instantiating reciprocal causality (idem re, differens ratione; IP-0322)."
-/
theorem thm_I_II_q33_a4 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioPerficitOperationemUtFinisSuperv ∧
    M.delectatioAdiuvatAgentemPerDiligentiam ∧
    (M.distinctioCausalis.idemRe ⟨"causaEfficiens"⟩ ⟨"causaFinalis"⟩ ∧
     M.distinctioCausalis.differensRatione ⟨"causaEfficiens"⟩ ⟨"causaFinalis"⟩) ∧
    ¬ M.delectatioImpeditOmnemOperationem ∧
    M.hasDisputatioEdge .I_II_q33_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q33_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.2.2.2 with ⟨hFin, hDil, hId, hDiff, hNoImp⟩
  have hBr := M.ip.bridge_ip_0322_causalitas_et_phantasmata hIP.2.1
  have hEdge := hDisp.2.1 .I_II_q33_a4
  exact ⟨hFin, hDil,
    hBr.1 M.distinctioCausalis ⟨"causaEfficiens"⟩ ⟨"causaFinalis"⟩ hId hDiff,
    hNoImp,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 34: De bonitate et malitia delectationum (`I-II.q34.a1` – `I-II.q34.a4`) -/

/--
@provenance st_id="I-II.q34.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "ActusHumanus", "ActusHominis", "Vitium"]
@english_summary "Rejecting blanket condemnation of pleasure (IP-0323), pleasure aligned with right reason is morally good; non-culpable organic ligatio in lawful acts traces to original sin as actus hominis rather than voluntary moral evil (actus humanus)."
-/
theorem thm_I_II_q34_a1 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.malumMoralisEstPrivatioDebitiOrdineRationis ∧
    M.quaelibetDelectatioSecundumRationemEstBona ∧
    M.ligatioNonCulpabilisInConiugioExPeccatoOrig ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ¬ M.omnisDelectatioSimpliciterEstMala ∧
    M.ip.ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum ∧
    M.hasDisputatioEdge .I_II_q34_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ34, _, _⟩ := hB
  rcases hQ34.1 with ⟨hPriv, hSecRat, hConiug, hNoMal⟩
  have hBr := M.ip.bridge_ip_0323_actus_humanus_et_bonum_simpliciter hIP.2.2.1
  have hEdge := hDisp.2.1 .I_II_q34_a1
  exact ⟨hPriv, hSecRat, hConiug, hBr.1.1, hNoMal, hIP.2.2.1,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q34.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio", "QuoadNos"]
@english_summary "Rejecting Epicurean collapse of bonum delectabile into bonum simpliciter (IP-0323), not every pleasure is morally good simpliciter, though every pleasure rests in some apparent or sensible good secundum quid (quoad hunc)."
-/
theorem thm_I_II_q34_a2 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioBonaMoraliterExConformitateRationi ∧
    M.bonumDelectabileNonAequivaletBonoSimpliciter ∧
    ¬ M.omnisDelectatioEstMoraliterBona ∧
    (¬ M.omnisDelectatioBonaQual.simpliciter () ∧
     M.omnisDelectatioBonaQual.secundumQuid .bonumSensibileVelApparensQuoadHunc ()) ∧
    M.hasDisputatioEdge .I_II_q34_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a2 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ34, _, _⟩ := hB
  rcases hQ34.2.1 with ⟨hConf, hNonAeq, hNoBona, hNoSimp, hSec⟩
  have hBr := M.ip.bridge_ip_0323_actus_humanus_et_bonum_simpliciter hIP.2.2.1
  have hEdge := hDisp.2.1 .I_II_q34_a2
  exact ⟨hConf, hNonAeq, hNoBona,
    hBr.2 M.omnisDelectatioBonaQual () .bonumSensibileVelApparensQuoadHunc hNoSimp hSec,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q34.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Motus"]
@english_summary "Rejecting Plato's reduction of pleasure to motion or generation, intellectual delight is actus perfecti, and fruitio Dei (delight in the ultimate end) is the supreme good among human goods (IP-0323)."
-/
theorem thm_I_II_q34_a3 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioIntellectualisEstActusPerfecti ∧
    M.fruitioDeiEstOptimumInRebusHumanis ∧
    ¬ M.nullaDelectatioEstOptimumHumanum ∧
    M.hasDisputatioEdge .I_II_q34_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a3 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ34, _, _⟩ := hB
  rcases hQ34.2.2.1 with ⟨hAct, hFruit, hNoNull⟩
  have hEdge := hDisp.2.1 .I_II_q34_a3
  exact ⟨hAct, hFruit, hNoNull,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q34.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "MediumRationis", "Ratio"]
@english_summary "Because moral goodness depends chiefly on the will's rational end and virtuous habit (medium rationis, distinct from medium rei), pleasure of the rational will—not of the sensitive appetite—is the measure of moral good or evil (IP-0323)."
-/
theorem thm_I_II_q34_a4 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioVoluntatisRationalisEstMensuraMoris ∧
    M.virtuosusEstMensuraInHumanis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    ¬ M.delectatioAppetitusSensitiviEstMensuraMoris ∧
    M.hasDisputatioEdge .I_II_q34_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q34_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ34, _, _⟩ := hB
  rcases hQ34.2.2.2 with ⟨hVol, hVirt, hNoSens⟩
  have hBr := M.ip.bridge_ip_0323_actus_humanus_et_bonum_simpliciter hIP.2.2.1
  have hEdge := hDisp.2.1 .I_II_q34_a4
  exact ⟨hVol, hVirt, hBr.1.2, hNoSens,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 35: De dolore seu tristitia secundum se (`I-II.q35.a1` – `I-II.q35.a8`) -/

/--
@provenance st_id="I-II.q35.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus"]
@english_summary "Pain (dolor) is formally a passion of the soul in the appetitive power requiring both conjunction with evil and cognitive perception of that conjunction (IP-0324), rather than a purely bodily passion without the soul."
-/
theorem thm_I_II_q35_a1 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.dolorEstPassioAnimaeInAppetitu ∧
    M.dolorRequiritConiunctionemEtPerceptionemMali ∧
    ¬ M.dolorEstTantumPassioCorporisSineAnima ∧
    M.ip.ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae ∧
    M.hasDisputatioEdge .I_II_q35_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.1 with ⟨hPass, hReq, hNoCorp⟩
  have hEdge := hDisp.2.1 .I_II_q35_a1
  exact ⟨hPass, hReq, hNoCorp, hIP.2.2.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q35.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio"]
@english_summary "Sorrow (tristitia) is specifically the species of pain caused by interior apprehension (imagination or intellect); hence every sorrow is pain, whereas outward bodily pain from touch is not sorrow (IP-0324)."
-/
theorem thm_I_II_q35_a2 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.tristitiaEstSpeciesDolorisExApprehensioneInt ∧
    M.omnisTristitiaEstDolor ∧
    ¬ M.omnisDolorEstTristitia ∧
    M.hasDisputatioEdge .I_II_q35_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2.1 with ⟨hSpec, hOmn, hNoOmn⟩
  have hEdge := hDisp.2.1 .I_II_q35_a2
  exact ⟨hSpec, hOmn, hNoOmn,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q35.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "SecundumQuid", "Conveniens"]
@english_summary "Passions are specified relationally by pursuit (prosecutio) vs. flight (fuga) of extrinsic objects (IP-0324); therefore sorrow/pain at a present evil is contrary to pleasure in the opposed good."
-/
theorem thm_I_II_q35_a3 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.passionesSpecificanturExProsequutioneEtFuga ∧
    M.tristitiaEtDelectatioDeEodemContrariae ∧
    ¬ M.tristitiaNumquamContrariaturDelectationi ∧
    M.hasDisputatioEdge .I_II_q35_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a3 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a3 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2.2.1 with ⟨hSpec, hEod, hNoNumq⟩
  have hEdge := hDisp.2.1 .I_II_q35_a3
  exact ⟨hSpec, hEod, hNoNumq,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q35.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Conveniens"]
@english_summary "Not all sorrow is contrary to all pleasure: sorrow and pleasure on contrary objects share affinity, and those on disparate objects are not per se contrary (IP-0324). Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1->OBJ_1, RES_2->OBJ_2), DirectResp: OBJ_3."
-/
theorem thm_I_II_q35_a4 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.tristitiaEtDelectatioDeContrariisHabentAffin ∧
    M.tristitiaEtDelectatioDeDisparatisNonContrPerSe ∧
    ¬ M.omnisTristitiaOmniDelectationiContrariatur ∧
    M.graph_I_II_q35_a4.bijective = false ∧
    ¬ Function.Surjective M.target_q35_a4 ∧
    M.directResp_q35_a4 .obj3 ∧
    M.hasDirectRespNode .I_II_q35_a4 (.obj 3) ∧
    M.hasDisputatioEdge .I_II_q35_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a4 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2.2.2.1 with ⟨hAff, hDispNon, hNoOmn⟩
  rcases hDisp with ⟨_, hEdges, hDirect, hG35, hT35, hD35⟩
  have hNonSurj : ¬ Function.Surjective M.target_q35_a4 := by
    rw [hT35]
    exact disputatio_non_bijective_q35_a4.1
  have hBij : M.graph_I_II_q35_a4.bijective = false := by
    rw [hG35]
    rfl
  exact ⟨hAff, hDispNon, hNoOmn, hBij, hNonSurj, hD35,
    (hDirect .I_II_q35_a4 (.obj 3)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q35_a4 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q35_a4 ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q35.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Ratio"]
@english_summary "Because rationes contrariorum in mente non sunt contrariae, intellectual contemplation admits no per se contrary sorrow, encountering fatigue or hindrance only per accidens from organic bodily powers (IP-0324)."
-/
theorem thm_I_II_q35_a5 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.rationesContrariorumInMenteNonSuntContrariae ∧
    M.contemplatioCaretTristitiaContrariaPerSe ∧
    M.tristitiaAcciditContemplationiPerFatigationem ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ¬ M.contemplatioHabetTristitiamContrariamPerSe ∧
    M.hasDisputatioEdge .I_II_q35_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a5 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a5 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a5 ⟨4, .obj 4, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a5 ⟨5, .obj 5, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2.2.2.2.1 with ⟨hRat, hCaret, hFat, hNoPerSe⟩
  have hBr := M.ip.bridge_ip_0324_analogia_et_causalitas_doloris hIP.2.2.2.1
  have hEdge := hDisp.2.1 .I_II_q35_a5
  exact ⟨hRat, hCaret, hFat, hBr.2, hNoPerSe,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨4, .obj 4, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨5, .obj 5, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q35.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "QuoadNos"]
@english_summary "Per se and simpliciter, pleasure is more to be sought than sorrow is to be shunned because good exceeds privative evil; sorrow is shunned more keenly only per accidens and quoad nos when protecting a greater foundational good (IP-0324)."
-/
theorem thm_I_II_q35_a6 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.bonumPerSeMagisAppetendumQuamMalumFugiendum ∧
    ¬ M.tristitiaPerSeMagisFugiendaQuamDelectAppet ∧
    ¬ M.tristitiaMagisFugQual.simpliciter () ∧
    M.tristitiaMagisFugQual.secundumQuid .perAccidensQuoadNosPropterMaiusBonum () ∧
    M.hasDisputatioEdge .I_II_q35_a6 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a6 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a6 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2.2.2.2.2.1 with ⟨hBon, hNoPerSe, hNoSimp, hSec⟩
  have hEdge := hDisp.2.1 .I_II_q35_a6
  exact ⟨hBon, hNoPerSe, hNoSimp, hSec,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q35.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "QuoadNos"]
@english_summary "Interior sorrow is simpliciter greater than outward bodily pain because it directly opposes the appetite's root and involves higher apprehension (IP-0324); outward pain feels sharper only quoad nos through sensory immediacy."
-/
theorem thm_I_II_q35_a7 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.dolorInteriorSimpliciterMaiorExteriori ∧
    M.dolorInteriorRepugnatDirecteAppetitusRadici ∧
    ¬ M.dolorExteriorSimpliciterMaiorInteriori ∧
    ¬ M.dolorExteriorMaiorQual.simpliciter () ∧
    M.dolorExteriorMaiorQual.secundumQuid .vehementiorQuoadNosPropterSensum () ∧
    M.hasDisputatioEdge .I_II_q35_a7 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a7 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a7 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2.2.2.2.2.2.1 with ⟨hInt, hRad, hNoExt, hNoSimp, hSec⟩
  have hEdge := hDisp.2.1 .I_II_q35_a7
  exact ⟨hInt, hRad, hNoExt, hNoSimp, hSec,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q35.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "PassioAnimae"]
@english_summary "John Damascene's four species of sorrow (misericordia, invidia, anxietas, acedia) extend sorrow analogically (per analogiam attributionis, never univocally) to extrinsic objects and paralyzing effects (IP-0324)."
-/
theorem thm_I_II_q35_a8 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.quattuorSpeciesTristitiaePerAnalogiamAdExtran ∧
    (∀ s : SpeciesTristitiae, M.misericordiaInvidiaAnxietasAcedia s) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    ¬ M.speciesTristitiaePraedicanturUnivoce ∧
    M.hasDisputatioEdge .I_II_q35_a8 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a8 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q35_a8 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2.2.2.2.2.2.2 with ⟨hAnal, hSp, hNoUniv⟩
  have hBr := M.ip.bridge_ip_0324_analogia_et_causalitas_doloris hIP.2.2.2.1
  have hEdge := hDisp.2.1 .I_II_q35_a8
  exact ⟨hAnal, hSp, hBr.1, hNoUniv,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 36: De causis tristitiae seu doloris (`I-II.q36.a1` – `I-II.q36.a4`) -/

/--
@provenance st_id="I-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Ens", "Ratio"]
@english_summary "Although loss of good and presence of evil coincide ontologically (idem re) since evil is privation, in cognitive apprehension privation acquires the intentional status of an ens rationis (differens ratione), making conjoined evil the proper formal terminus of sorrow (IP-0325)."
-/
theorem thm_I_II_q36_a1 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.malumEstPrivatioBoniInRe ∧
    M.malumConiunctumEstPropriaCausaDolorisUtTerm ∧
    M.bonumAmissumSeHabetUtPrincipiumPerAmorem ∧
    (M.distinctioMalumAmissio.idemRe ⟨"bonumAmissum"⟩ ⟨"malumConiunctum"⟩ ∧
     M.distinctioMalumAmissio.differensRatione ⟨"bonumAmissum"⟩ ⟨"malumConiunctum"⟩) ∧
    ¬ M.bonumAmissumEstFormaliterMagisObiectumQuamMal ∧
    M.ip.ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens ∧
    M.hasDisputatioEdge .I_II_q36_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.1 with ⟨hPriv, hMal, hBon, hId, hDiff, hNoFor⟩
  have hBr := M.ip.bridge_ip_0325_ens_rationis_et_conveniens hIP.2.2.2.2
  have hEdge := hDisp.2.1 .I_II_q36_a1
  exact ⟨hPriv, hMal, hBon,
    hBr.1 M.distinctioMalumAmissio ⟨"bonumAmissum"⟩ ⟨"malumConiunctum"⟩ hId hDiff,
    hNoFor, hIP.2.2.2.2,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q36.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus"]
@english_summary "Desire (concupiscentia) and more universally love act as principium motus causing sorrow whenever delay or frustration prevents attainment of the desired good (IP-0325)."
-/
theorem thm_I_II_q36_a2 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.concupiscentiaImpeditaCausatTristitiamUtPrinc ∧
    M.amorEstUniversalisRadixDolorisImpeditoDesid ∧
    ¬ M.concupiscentiaNulloModoCausatTristitiam ∧
    M.hasDisputatioEdge .I_II_q36_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.2.1 with ⟨hConc, hAmor, hNoNull⟩
  have hEdge := hDisp.2.1 .I_II_q36_a2
  exact ⟨hConc, hAmor, hNoNull,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q36.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Natura", "Conveniens"]
@english_summary "Because unity (unum) is convertible with goodness and being, the natural craving for due unity causes sorrow when division or separation threatens constitutive perfection (IP-0325)."
-/
theorem thm_I_II_q36_a3 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.unumConvertiturCumBonoEtEnte ∧
    M.appetitusUnitatisCausatTristitiamExDivisione ∧
    ¬ M.appetitusUnitatisNumquamCausatDolorem ∧
    M.hasDisputatioEdge .I_II_q36_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.2.2.1 with ⟨hUnum, hApp, hNoNumq⟩
  have hEdge := hDisp.2.1 .I_II_q36_a3
  exact ⟨hUnum, hApp, hNoNumq,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q36.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "PassioAnimae", "Natura"]
@english_summary "An irresistible external power causes sorrow precisely while imposing a conjoined evil against a remaining contrary inclination of the appetite (IP-0325); when resistance ceases, violence and sorrow cease (possibile per OrdoModalis)."
-/
theorem thm_I_II_q36_a4 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.modalis.possibile M.cessanteRenisuCessatViolentiaEtTristitia ∧
    M.potestasMaiorIrresistibilisCausatDolorem ∧
    M.potestasMaiorExigitInclinatAppetitusContrariam ∧
    M.cessanteRenisuCessatViolentiaEtTristitia ∧
    ¬ M.potestasIrresistibilisCausatDoloremSineRenisu ∧
    M.hasDisputatioEdge .I_II_q36_a4 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a4 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q36_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.2.2.2 with ⟨hConv, hPot, hInc, hCess, hNoSine⟩
  have hBr := M.ip.bridge_ip_0325_ens_rationis_et_conveniens hIP.2.2.2.2
  have hEdge := hDisp.2.1 .I_II_q36_a4
  exact ⟨hBr.2 M.modalis M.cessanteRenisuCessatViolentiaEtTristitia hConv,
    hPot, hInc, hCess, hNoSine,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Landmark Cluster & Physics-Invariance Theorems -/

/--
Aggregate certificate tying together all 28 article theorems and the explicitly non-bijective
*Disputatio* resolution (`I-II.q35.a4`) across `I_II_Q32_Q36_DePassionibus`.
-/
theorem thm_cluster_all_28 (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.operatioEstPropriaCausaDelectationis ∧
    M.delectatioDivinaSineMotuEtMutatione ∧
    M.spesDelectatPlusQuamMemoria ∧
    M.tristitiaCausatDelectationemPerAccidens ∧
    M.amicusAlterIpsePerAmorem ∧
    M.benefacereAlteriDelectatTripliciter ∧
    M.similitudoPerSeCausatDelectationem ∧
    M.admiratioDelectatPropterSpemCognitionis ∧
    M.dilatatioSecundumApprehensionemEtAffectum ∧
    M.delectatioSpiritualisCausatSitimSineFastidio ∧
    M.ligatioRationisExTransmutationePhantasmatum ∧
    M.delectatioPerficitOperationemUtFinisSuperv ∧
    ¬ M.omnisDelectatioSimpliciterEstMala ∧
    ¬ M.omnisDelectatioEstMoraliterBona ∧
    M.fruitioDeiEstOptimumInRebusHumanis ∧
    M.delectatioVoluntatisRationalisEstMensuraMoris ∧
    M.dolorEstPassioAnimaeInAppetitu ∧
    M.tristitiaEstSpeciesDolorisExApprehensioneInt ∧
    M.tristitiaEtDelectatioDeEodemContrariae ∧
    (¬ M.omnisTristitiaOmniDelectationiContrariatur ∧
     M.graph_I_II_q35_a4.bijective = false) ∧
    M.contemplatioCaretTristitiaContrariaPerSe ∧
    M.bonumPerSeMagisAppetendumQuamMalumFugiendum ∧
    M.dolorInteriorSimpliciterMaiorExteriori ∧
    M.quattuorSpeciesTristitiaePerAnalogiamAdExtran ∧
    M.malumConiunctumEstPropriaCausaDolorisUtTerm ∧
    M.concupiscentiaImpeditaCausatTristitiamUtPrinc ∧
    M.appetitusUnitatisCausatTristitiamExDivisione ∧
    M.potestasMaiorIrresistibilisCausatDolorem :=
  ⟨(thm_I_II_q32_a1 M hB).2.1,
   (thm_I_II_q32_a2 M hB).2.2.2.1,
   (thm_I_II_q32_a3 M hB).2.1,
   (thm_I_II_q32_a4 M hB).1,
   (thm_I_II_q32_a5 M hB).2.1,
   (thm_I_II_q32_a6 M hB).1,
   (thm_I_II_q32_a7 M hB).2.1,
   (thm_I_II_q32_a8 M hB).2.1,
   (thm_I_II_q33_a1 M hB).2.1,
   (thm_I_II_q33_a2 M hB).1,
   (thm_I_II_q33_a3 M hB).2.2.1,
   (thm_I_II_q33_a4 M hB).1,
   (thm_I_II_q34_a1 M hB).2.2.2.2.1,
   (thm_I_II_q34_a2 M hB).2.2.1,
   (thm_I_II_q34_a3 M hB).2.1,
   (thm_I_II_q34_a4 M hB).1,
   (thm_I_II_q35_a1 M hB).1,
   (thm_I_II_q35_a2 M hB).1,
   (thm_I_II_q35_a3 M hB).2.1,
   ⟨(thm_I_II_q35_a4 M hB).2.2.1, (thm_I_II_q35_a4 M hB).2.2.2.1⟩,
   (thm_I_II_q35_a5 M hB).2.1,
   (thm_I_II_q35_a6 M hB).1,
   (thm_I_II_q35_a7 M hB).1,
   (thm_I_II_q35_a8 M hB).1,
   (thm_I_II_q36_a1 M hB).2.1,
   (thm_I_II_q36_a2 M hB).1,
   (thm_I_II_q36_a3 M hB).2.1,
   (thm_I_II_q36_a4 M hB).2.1⟩

/--
Physics-invariance witness: core pleasure-and-sorrow theorems across `I_II_Q32_Q36_DePassionibus`
remain valid even when 13th-century `PhysicalCosmology` is replaced by `ModernDetachedCosmology`.
-/
theorem passions_physics_invariant
    (Pphys : @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus ModernDetachedCosmology)
    (M : I_II_Q32_Q36_DePassionibusState) (hB : RespondeoBody M) :
    M.operatioEstPropriaCausaDelectationis ∧
    M.fruitioDeiEstOptimumInRebusHumanis ∧
    M.dolorInteriorSimpliciterMaiorExteriori ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus.ip_phys_0321_locus_naturalis_motus_et_complexio
        ModernDetachedCosmology Pphys := by
  refine ⟨(thm_I_II_q32_a1 M hB).2.1,
          (thm_I_II_q34_a3 M hB).2.1,
          (thm_I_II_q35_a7 M hB).1, ?_⟩
  intro h
  exact (@PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus.ip_phys_0321_iff_cosmologia
    ModernDetachedCosmology Pphys).mp h |>.1

end FormalSumma.Adjudicated.I_II_Q32_Q36_DePassionibus
