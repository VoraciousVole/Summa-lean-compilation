import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q49_Q53_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Qualitas", "Natura", "Motus", "Conveniens", "Determinatio", "Ratio", "PerSe", "PerAccidens", "Substantia", "Accidens", "Ens", "Esse", "ActusPurus", "MateriaPrima", "FormaSubstantialis", "PotentiaPassiva", "Habitualiter", "Simpliciter", "SecundumQuid", "SecundumSe", "Possibile", "Beatitudo", "Virtus", "IdemRe", "DifferensRatione", "AnalogiaEntis"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 49-53 (I_II_Q49_Q53_DeHabitibusEtVirtutibus, 20 articles): Essence of Habit (q. 49), Subject of Habit (q. 50), Cause of Habit (q. 51), Increase of Habit (q. 52), and Corruption/Diminution of Habit (q. 53). Imports Kernel interfaces and ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus (IP-0491..IP-0495), explicitly models all 4 non-bijective Disputatio articles (I-II.q49.a2, I-II.q51.a3, I-II.q51.a4, I-II.q52.a3), and remains strictly invariant under 13th-century PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q49_Q53_DeHabitibusEtVirtutibus

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 20 articles in cluster `I_II_Q49_Q53_DeHabitibusEtVirtutibus`. -/
inductive ArticulusCluster where
  | I_II_q49_a1 | I_II_q49_a2 | I_II_q49_a3 | I_II_q49_a4
  | I_II_q50_a1 | I_II_q50_a2 | I_II_q50_a3 | I_II_q50_a4 | I_II_q50_a5 | I_II_q50_a6
  | I_II_q51_a1 | I_II_q51_a2 | I_II_q51_a3 | I_II_q51_a4
  | I_II_q52_a1 | I_II_q52_a2 | I_II_q52_a3
  | I_II_q53_a1 | I_II_q53_a2 | I_II_q53_a3
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_II_q49_a1 => ⟨"I-II.q49.a1"⟩
  | .I_II_q49_a2 => ⟨"I-II.q49.a2"⟩
  | .I_II_q49_a3 => ⟨"I-II.q49.a3"⟩
  | .I_II_q49_a4 => ⟨"I-II.q49.a4"⟩
  | .I_II_q50_a1 => ⟨"I-II.q50.a1"⟩
  | .I_II_q50_a2 => ⟨"I-II.q50.a2"⟩
  | .I_II_q50_a3 => ⟨"I-II.q50.a3"⟩
  | .I_II_q50_a4 => ⟨"I-II.q50.a4"⟩
  | .I_II_q50_a5 => ⟨"I-II.q50.a5"⟩
  | .I_II_q50_a6 => ⟨"I-II.q50.a6"⟩
  | .I_II_q51_a1 => ⟨"I-II.q51.a1"⟩
  | .I_II_q51_a2 => ⟨"I-II.q51.a2"⟩
  | .I_II_q51_a3 => ⟨"I-II.q51.a3"⟩
  | .I_II_q51_a4 => ⟨"I-II.q51.a4"⟩
  | .I_II_q52_a1 => ⟨"I-II.q52.a1"⟩
  | .I_II_q52_a2 => ⟨"I-II.q52.a2"⟩
  | .I_II_q52_a3 => ⟨"I-II.q52.a3"⟩
  | .I_II_q53_a1 => ⟨"I-II.q53.a1"⟩
  | .I_II_q53_a2 => ⟨"I-II.q53.a2"⟩
  | .I_II_q53_a3 => ⟨"I-II.q53.a3"⟩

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

/-! ### Explicit Finite Indices for All 4 Non-Bijective Disputatio Articles -/

/-- Three-objection index for non-bijective articles (`q49.a2`, `q51.a3`, `q51.a4`, `q52.a3`). -/
inductive Obj3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Two-reply index for non-bijective article `I-II.q49.a2` (`OBJ_2` answered via `DirectResp`). -/
inductive Res2 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective reply map for `I-II.q49.a2` (`RES_1->OBJ_1`, `RES_2->OBJ_3`, `DirectResp: OBJ_2`). -/
def disputatioTarget_I_II_q49_a2 : Res2 → Obj3
  | .res1 => .obj1
  | .res2 => .obj3

/-- Empty reply index for non-bijective articles `I-II.q51.a3` and `I-II.q52.a3` (`0 RES`; all 3 objections via `DirectResp`). -/
inductive Res0 where
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `I-II.q51.a3` and `I-II.q52.a3` (`DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatioTarget_Res0 : Res0 → Obj3 :=
  fun r => nomatch r

/-- Three-reply index for many-to-many non-bijective article `I-II.q51.a4`. -/
inductive Res3 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Canonical many-to-many relation for `I-II.q51.a4`: `RES_1 -> {OBJ_1, OBJ_2, OBJ_3}`, `RES_2 -> {OBJ_2}`, `RES_3 -> {OBJ_3}`. -/
def disputatioRel_I_II_q51_a4 : Res3 → Obj3 → Prop
  | .res1, .obj1 => True
  | .res1, .obj2 => True
  | .res1, .obj3 => True
  | .res2, .obj1 => False
  | .res2, .obj2 => True
  | .res2, .obj3 => False
  | .res3, .obj1 => False
  | .res3, .obj2 => False
  | .res3, .obj3 => True

/-- Exact packet-grounded *Disputatio* signature for all 20 articles in `I_II_Q49_Q53_DeHabitibusEtVirtutibus`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_II_q49_a1 => ⟨.I_II_q49_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q49_a2 => ⟨.I_II_q49_a2, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 3, .distinguishedSecundumQuid⟩], [.obj 2]⟩
  | .I_II_q49_a3 => ⟨.I_II_q49_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q49_a4 => ⟨.I_II_q49_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q50_a1 => ⟨.I_II_q50_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q50_a2 => ⟨.I_II_q50_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q50_a3 => ⟨.I_II_q50_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q50_a4 => ⟨.I_II_q50_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q50_a5 => ⟨.I_II_q50_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q50_a6 => ⟨.I_II_q50_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q51_a1 => ⟨.I_II_q51_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q51_a2 => ⟨.I_II_q51_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q51_a3 => ⟨.I_II_q51_a3, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q51_a4 => ⟨.I_II_q51_a4, 3, 1, 3, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨1, .obj 2, .refutedPremise⟩,
       ⟨1, .obj 3, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q52_a1 => ⟨.I_II_q52_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q52_a2 => ⟨.I_II_q52_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_II_q52_a3 => ⟨.I_II_q52_a3, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_II_q53_a1 => ⟨.I_II_q53_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q53_a2 => ⟨.I_II_q53_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_II_q53_a3 => ⟨.I_II_q53_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Threefold sense of *habere* and *habitus* distinguished in `ST I-II, q. 49, a. 1`. -/
inductive SensusHabitus where
  | postPraedicamentumCommune
  | praedicamentumHabitusVestitus
  | qualitasSeHabendiBeneVelMale
  deriving DecidableEq, Repr

/-- Four Aristotelian species of quality distinguished by determination mode (`ST I-II, q. 49, a. 2`). -/
inductive SpeciesQualitatis where
  | primaHabitusEtDispositioAdNaturam
  | secundaEtTertiaAdActionemEtPassionem
  | quartaAdQuantitatem
  deriving DecidableEq, Repr

/-- Three necessary conditions for a subject to require habit (`ST I-II, q. 49, a. 4`). -/
inductive ConditioNecessitatisHabitus where
  | subiectumUtPotentiaAdActum
  | potentiaAdMultaDeterminabilis
  | concursusPlurimorumVariabilium
  deriving DecidableEq, Repr

/-- Candidate modes of bodily habit (`ST I-II, q. 50, a. 1`). -/
inductive ModusHabitusCorporis where
  | dispositioAdOperationem
  | dispositioAdFormamAnimam
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for bodily habits (`ST I-II, q. 50, a. 1`). -/
inductive RespectusHabitusCorporis where
  | secundarioUtInstrumentumAnimae
  | imperfecteQuiaCausaeMutabiles
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for habit in the soul's essence (`ST I-II, q. 50, a. 2`). -/
inductive RespectusEssentiaeAnimae where
  | perParticipationemNaturaeDivinaeGratia
  deriving DecidableEq, Repr

/-- Dual consideration of sensitive powers (`ST I-II, q. 50, a. 3`). -/
inductive ModusPotentiaeSensitivae where
  | exInstinctuNaturae
  | exImperioRationis
  deriving DecidableEq, Repr

/-- Natural origin modes for human habits (`ST I-II, q. 51, a. 1`). -/
inductive OrigoNaturalisHabitus where
  | totaliterANaturaInHomine
  | partimANaturaSpecieiIntellectiva
  | partimANaturaIndividuiComplexione
  deriving DecidableEq, Repr

/-- Twofold reason for divine infusion of habits (`ST I-II, q. 51, a. 4`). -/
inductive ModusInfusionisDivinae where
  | ordinatiAdFinemSupernaturalemBeatitudinis
  | acquirebilesSineSecundisCausisAdManifestationem
  deriving DecidableEq, Repr

/-- Two aspects of habit increase (`ST I-II, q. 52, aa. 1–2`). -/
inductive ModusAugmentiHabitus where
  | secundumFormamInSe
  | secundumParticipationemSubiecti
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for increase of habit by addition (`ST I-II, q. 52, a. 2`). -/
inductive RespectusAdditionis where
  | extensioAdPluraObiecta
  deriving DecidableEq, Repr

/-- Twofold mode of habit corruption (`ST I-II, q. 53, a. 1`). -/
inductive ModusCorruptionisHabitus where
  | perSePerContrarium
  | perAccidensPerSubiectum
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemmas (All 4 `[NON-BIJ]` Articles) -/

/-- Structural witnesses certifying that all 4 `[NON-BIJ]` articles (`I-II.q49.a2`,
`I-II.q51.a3`, `I-II.q51.a4`, and `I-II.q52.a3`) are strictly non-bijective *Disputatio* structures. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_I_II_q49_a2 ∧
    ¬ Function.Surjective disputatioTarget_Res0 ∧
    (disputatioRel_I_II_q51_a4 .res1 .obj1 ∧
     disputatioRel_I_II_q51_a4 .res1 .obj2 ∧
     disputatioRel_I_II_q51_a4 .res1 .obj3 ∧
     disputatioRel_I_II_q51_a4 .res2 .obj2 ∧
     disputatioRel_I_II_q51_a4 .res3 .obj3) ∧
    (disputatioOf .I_II_q49_a2).bijective = false ∧
    (disputatioOf .I_II_q51_a3).bijective = false ∧
    (disputatioOf .I_II_q51_a4).bijective = false ∧
    (disputatioOf .I_II_q52_a3).bijective = false := by
  refine ⟨?_, ?_, ⟨trivial, trivial, trivial, trivial, trivial⟩, rfl, rfl, rfl, rfl⟩
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj2
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, _⟩ := hSurj .obj1
    nomatch r

/-! ## Open Canonical State Record (`I_II_Q49_Q53_DeHabitibusEtVirtutibusState`) -/

/--
@provenance st_id="I-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Qualitas", "Natura", "PotentiaPassiva", "ActusPurus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Beatitudo", "Virtus"]
@english_summary "Open canonical state record for ST I-II, qq. 49-53 (20 articles). All doctrinal assertions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_II_Q49_Q53_DeHabitibusEtVirtutibusState where
  -- Explicit isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0491`..`IP-0495`)
  ip : ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus

  -- Core Kernel backbones
  U                                  : Type
  onto                               : OntologiaPrima U
  modalis                            : OrdoModalis
  deus                               : U
  habitusExemplar                    : U
  distinctioHabitusInSeEtParticipatio : DistinctioReEtRatione Ratio

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid` separations)
  habitusInCorporeQual               : QualifiedPred ModusHabitusCorporis RespectusHabitusCorporis
  habitusInEssentiaAnimaeQual        : QualifiedPred Unit RespectusEssentiaeAnimae
  augmentumPerAdditionemQual         : QualifiedPred ModusAugmentiHabitus RespectusAdditionis

  -- Many-to-many *Disputatio* interface (explicitly retaining all 4 `[NON-BIJ]` articles)
  hasDisputatioEdge                  : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode                  : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts                   : ArticulusCluster → Nat × Nat × Nat
  graph_I_II_q49_a2                  : DisputatioSignature
  target_q49_a2                      : Res2 → Obj3
  directResp_q49_a2                  : Obj3 → Prop
  graph_I_II_q51_a3                  : DisputatioSignature
  target_q51_a3                      : Res0 → Obj3
  directResp_q51_a3                  : Obj3 → Prop
  graph_I_II_q51_a4                  : DisputatioSignature
  rel_q51_a4                         : Res3 → Obj3 → Prop
  graph_I_II_q52_a3                  : DisputatioSignature
  target_q52_a3                      : Res0 → Obj3
  directResp_q52_a3                  : Obj3 → Prop

  -- Question 49: De habitibus in generali (`I-II.q49.a1`–`a4`)
  habitusDerivaturAbHabendo          : SensusHabitus → Prop
  habitusMoralisEstQualitas          : Prop
  habitusTantumPraedicamentumVestitus : Prop

  qualitasImplicatModumSubstantiae   : Prop
  distinctioSpeciesQualitatis        : SpeciesQualitatis → Prop
  habitusEtDispositioInPrimaSpecie   : Prop
  habitusDiffertADispDifficileMobile : Prop
  habitusConveniensNaturaeBonus      : Prop
  habitusNonConveniensNaturaeMalus   : Prop

  habitusImportatOrdinemAdActum      : Prop
  naturaOrdinaturAdOperationem       : Prop
  habitusInPotentiaPrincipaliterAdAct : Prop
  habitusCarensOmniOrdineAdActum     : Prop

  conditioNecessitatisHabitus        : ConditioNecessitatisHabitus → Prop
  necessariumEstAliquibusHabereHab   : Prop
  habitusInActuPuroDeo               : Prop

  -- Question 50: De subiecto habituum (`I-II.q50.a1`–`a6`)
  nullusHabitusOpPrincipaliterInCorp : Prop
  habitusFormaeUtSanitasImperfecti   : Prop
  alexanderNegavitHabitusInCorpore   : Prop

  habitusOperativusInPotentiisAnimae : Prop
  gratiaUtHabitusInEssentiaAnimae    : Prop
  habitusHumanusNatInEssentiaAnimae  : Prop

  habitusInPotentiaSensitiva         : ModusPotentiaeSensitivae → Prop
  brutaHabentHabitusProprieDictos    : Prop

  intellectusPossibilisUnicusAverr   : Prop
  habitusScientiaeInIntellectuPoss   : Prop
  intelligereEstPropriusActusIntell  : Prop

  voluntasPotentiaRationalisAdMulta  : Prop
  habitusEstQuoQuisUtiturCumVoluerit : Prop
  habitusInVoluntate                 : Prop

  angeliCarensPotentiaMateriali      : Prop
  angeliHabentPotentiamIntellectivam : Prop
  habitusOperativiInAngelis          : Prop
  habitusAdEsseNaturaleInAngelis     : Prop

  -- Question 51: De causa habituum quantum ad generationem (`I-II.q51.a1`–`a4`)
  origoNaturalisHabitus              : OrigoNaturalisHabitus → Prop
  intellectusPrincipiorumInchoative  : Prop
  seminaVirtutumNaturaliaInAppetitu  : Prop

  agensMereActivumAcquiritHabitum    : Prop
  habitusExActibusInMoventeMoto      : Prop
  multiplicitasActuumCausatHabitum   : Prop

  activumDebetTotaliterVincerePass   : Prop
  virtusMoralisGeneraturUnoActu      : Prop
  scientiaPotestGenerariUnoActuInt   : Prop
  opinioEtMemoriaGeneranturUnoActu   : Prop

  habitusInfusiADeo                  : ModusInfusionisDivinae → Prop
  habitusAdBeatitudinemExceduntNat   : Prop
  deusPotestProducereSineSecCausis   : Prop

  -- Question 52: De augmento habituum (`I-II.q52.a1`–`a3`)
  augmentumTransferturAnalogice      : Prop
  formaSubstantialisEtIndivRecMagMin : Prop
  habitusAugentur                    : ModusAugmentiHabitus → Prop

  augmentumPerAdditionemFormae       : Prop
  augmentumPerProfundioremPartic     : Prop

  similesActusSimilesHabitusCausant  : Prop
  quilibetActusAugetHabitum          : Prop
  actusProportionatusAugetAutDisp    : Prop
  actusRemissiorDisponitAdDiminut    : Prop

  -- Question 53: De corruptione et diminutione habituum (`I-II.q53.a1`–`a3`)
  corruptioHabitusModi               : ModusCorruptionisHabitus → Prop
  habitusCorporalesCorrumpUtroque    : Prop
  habitusScientiaeCorruptioPerFalsam : Prop
  habitusAppetitiviPerIudiciumContr  : Prop
  habitusPrimorumPrincipIncorrupt    : Prop

  habitusDiminuiturUtAugetur         : Prop
  diminutioEstViaAdCorruptionem      : Prop
  habitusPrimorumPrincipDiminuitur   : Prop

  cessatioAbActuCorrumpitPerSe       : Prop
  cessatioAbActuPerAccidensRemovens  : Prop
  cessatioExponitPassionesEtPhantasm : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0491`..`IP-0495`) are active. -/
def ImplicitPremisesActive (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  allNonPhysicalIP M.ip

/-- Many-to-many *Disputatio* soundness across all 20 articles, explicitly encoding all 4
non-bijective articles (`I-II.q49.a2`, `I-II.q51.a3`, `I-II.q51.a4`, `I-II.q52.a3`). -/
def DisputatioWellFormed (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- [NON-BIJ 1] `I-II.q49.a2`: 3 OBJ, 1 SC, 2 RES (RES_1->OBJ_1, RES_2->OBJ_3), DirectResp: OBJ_2
  M.graph_I_II_q49_a2 = disputatioOf .I_II_q49_a2 ∧
  M.target_q49_a2 = disputatioTarget_I_II_q49_a2 ∧
  M.directResp_q49_a2 .obj2 ∧
  -- [NON-BIJ 2] `I-II.q51.a3`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q51_a3 = disputatioOf .I_II_q51_a3 ∧
  M.target_q51_a3 = disputatioTarget_Res0 ∧
  M.directResp_q51_a3 .obj1 ∧ M.directResp_q51_a3 .obj2 ∧ M.directResp_q51_a3 .obj3 ∧
  -- [NON-BIJ 3] `I-II.q51.a4`: 3 OBJ, 1 SC, 3 RES (RES_1 -> OBJ_1, OBJ_2, OBJ_3)
  M.graph_I_II_q51_a4 = disputatioOf .I_II_q51_a4 ∧
  M.rel_q51_a4 = disputatioRel_I_II_q51_a4 ∧
  -- [NON-BIJ 4] `I-II.q52.a3`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_II_q52_a3 = disputatioOf .I_II_q52_a3 ∧
  M.target_q52_a3 = disputatioTarget_Res0 ∧
  M.directResp_q52_a3 .obj1 ∧ M.directResp_q52_a3 .obj2 ∧ M.directResp_q52_a3 .obj3

/-! ### Per-Article Core Doctrinal Theses (Questions 49–53) -/

/-- Doctrinal theses of `I-II.q49.a1`: *Habitus* as disposition *bene vel male* belongs to quality (distinct from clothing predicament). -/
def Thesis_I_II_q49_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  (∀ s : SensusHabitus, M.habitusDerivaturAbHabendo s) ∧
  M.onto.gradus M.habitusExemplar = GradusEntis.accidensInhaerens ∧
  M.habitusMoralisEstQualitas ∧
  ¬ M.habitusTantumPraedicamentumVestitus

/-- Doctrinal theses of `I-II.q49.a2`: Habit and disposition constitute the first species of quality as *modus ad naturam*. -/
def Thesis_I_II_q49_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.qualitasImplicatModumSubstantiae ∧
  (∀ sp : SpeciesQualitatis, M.distinctioSpeciesQualitatis sp) ∧
  M.habitusEtDispositioInPrimaSpecie ∧
  M.habitusDiffertADispDifficileMobile ∧
  M.habitusConveniensNaturaeBonus ∧
  M.habitusNonConveniensNaturaeMalus

/-- Doctrinal theses of `I-II.q49.a3`: Every habit implies order to act, and habits in powers imply it principally. -/
def Thesis_I_II_q49_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.habitusImportatOrdinemAdActum ∧
  M.naturaOrdinaturAdOperationem ∧
  M.habitusInPotentiaPrincipaliterAdAct ∧
  ¬ M.habitusCarensOmniOrdineAdActum

/-- Doctrinal theses of `I-II.q49.a4`: Three conditions make habits necessary for finite rational potencies, excluding `ActusPurus`. -/
def Thesis_I_II_q49_a4 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  (∀ c : ConditioNecessitatisHabitus, M.conditioNecessitatisHabitus c) ∧
  M.necessariumEstAliquibusHabereHab ∧
  ¬ M.habitusInActuPuroDeo

/-- Doctrinal theses of `I-II.q50.a1`: No operative habit is principally in the body; bodily dispositions to form are imperfect habits. -/
def Thesis_I_II_q50_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.nullusHabitusOpPrincipaliterInCorp ∧
  M.habitusFormaeUtSanitasImperfecti ∧
  ¬ M.alexanderNegavitHabitusInCorpore ∧
  ¬ M.habitusInCorporeQual.simpliciter .dispositioAdOperationem ∧
  M.habitusInCorporeQual.secundumQuid .secundarioUtInstrumentumAnimae .dispositioAdOperationem ∧
  ¬ M.habitusInCorporeQual.simpliciter .dispositioAdFormamAnimam ∧
  M.habitusInCorporeQual.secundumQuid .imperfecteQuiaCausaeMutabiles .dispositioAdFormamAnimam

/-- Doctrinal theses of `I-II.q50.a2`: Operative habits reside in the soul's powers; only *gratia* resides in the soul's essence *secundum quid*. -/
def Thesis_I_II_q50_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.habitusOperativusInPotentiisAnimae ∧
  M.gratiaUtHabitusInEssentiaAnimae ∧
  ¬ M.habitusHumanusNatInEssentiaAnimae ∧
  ¬ M.habitusInEssentiaAnimaeQual.simpliciter () ∧
  M.habitusInEssentiaAnimaeQual.secundumQuid .perParticipationemNaturaeDivinaeGratia ()

/-- Doctrinal theses of `I-II.q50.a3`: Sensitive powers admit habits insofar as they obey reason, not from natural instinct. -/
def Thesis_I_II_q50_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.habitusInPotentiaSensitiva .exInstinctuNaturae ∧
  M.habitusInPotentiaSensitiva .exImperioRationis ∧
  ¬ M.brutaHabentHabitusProprieDictos

/-- Doctrinal theses of `I-II.q50.a4`: Against Averroism, the individual *intellectus possibilis* is the proper subject of intellectual habits. -/
def Thesis_I_II_q50_a4 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.intellectusPossibilisUnicusAverr ∧
  M.habitusScientiaeInIntellectuPoss ∧
  M.intelligereEstPropriusActusIntell

/-- Doctrinal theses of `I-II.q50.a5`: Because the will is variously directed to act and moves all powers, habits reside in the will. -/
def Thesis_I_II_q50_a5 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.voluntasPotentiaRationalisAdMulta ∧
  M.habitusEstQuoQuisUtiturCumVoluerit ∧
  M.habitusInVoluntate

/-- Doctrinal theses of `I-II.q50.a6`: Angels lack material potency yet possess immaterial operative habits insofar as in potency to `ActusPurus`. -/
def Thesis_I_II_q50_a6 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.angeliCarensPotentiaMateriali ∧
  M.angeliHabentPotentiamIntellectivam ∧
  M.habitusOperativiInAngelis ∧
  ¬ M.habitusAdEsseNaturaleInAngelis

/-- Doctrinal theses of `I-II.q51.a1`: No human operative habit is *totaliter* from nature; habits arise inchoately from specific/individual nature. -/
def Thesis_I_II_q51_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.origoNaturalisHabitus .totaliterANaturaInHomine ∧
  M.origoNaturalisHabitus .partimANaturaSpecieiIntellectiva ∧
  M.origoNaturalisHabitus .partimANaturaIndividuiComplexione ∧
  M.intellectusPrincipiorumInchoative ∧
  M.seminaVirtutumNaturaliaInAppetitu

/-- Doctrinal theses of `I-II.q51.a2`: Habits are caused by acts only in agents containing both active and passive principles (*movens motum*). -/
def Thesis_I_II_q51_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.agensMereActivumAcquiritHabitum ∧
  M.habitusExActibusInMoventeMoto ∧
  M.multiplicitasActuumCausatHabitum

/-- Doctrinal theses of `I-II.q51.a3`: Moral virtue, opinion, and memory require many acts; science can arise from one self-evident act in the possible intellect. -/
def Thesis_I_II_q51_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.activumDebetTotaliterVincerePass ∧
  ¬ M.virtusMoralisGeneraturUnoActu ∧
  M.scientiaPotestGenerariUnoActuInt ∧
  ¬ M.opinioEtMemoriaGeneranturUnoActu

/-- Doctrinal theses of `I-II.q51.a4`: Habits ordered to supernatural beatitude must be infused by God; God can also infuse acquirable habits directly. -/
def Thesis_I_II_q51_a4 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.habitusInfusiADeo .ordinatiAdFinemSupernaturalemBeatitudinis ∧
  M.habitusInfusiADeo .acquirebilesSineSecundisCausisAdManifestationem ∧
  M.habitusAdBeatitudinemExceduntNat ∧
  M.deusPotestProducereSineSecCausis ∧
  M.modalis.conveniens M.deusPotestProducereSineSecCausis

/-- Doctrinal theses of `I-II.q52.a1`: Habits increase analogically both *secundum formam in se* (extensively) and *secundum participationem subiecti* (intensively). -/
def Thesis_I_II_q52_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.augmentumTransferturAnalogice ∧
  ¬ M.formaSubstantialisEtIndivRecMagMin ∧
  M.habitusAugentur .secundumFormamInSe ∧
  M.habitusAugentur .secundumParticipationemSubiecti ∧
  M.distinctioHabitusInSeEtParticipatio.idemRe ⟨"habitusInSe"⟩ ⟨"habitusParticipatio"⟩ ∧
  M.distinctioHabitusInSeEtParticipatio.differensRatione ⟨"habitusInSe"⟩ ⟨"habitusParticipatio"⟩

/-- Doctrinal theses of `I-II.q52.a2`: Intensive increase occurs by deeper participation, not form-addition; extensive increase of science occurs by object-addition. -/
def Thesis_I_II_q52_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.augmentumPerAdditionemFormae ∧
  M.augmentumPerProfundioremPartic ∧
  ¬ M.augmentumPerAdditionemQual.simpliciter .secundumParticipationemSubiecti ∧
  M.augmentumPerAdditionemQual.secundumQuid .extensioAdPluraObiecta .secundumFormamInSe

/-- Doctrinal theses of `I-II.q52.a3`: Not every act increases its habit; only acts of equal or greater intensity increase or dispose to increase it. -/
def Thesis_I_II_q52_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.similesActusSimilesHabitusCausant ∧
  ¬ M.quilibetActusAugetHabitum ∧
  M.actusProportionatusAugetAutDisp ∧
  M.actusRemissiorDisponitAdDiminut

/-- Doctrinal theses of `I-II.q53.a1`: Habits corrupt *per se* by contraries and *per accidens* by subject corruption, except incorruptible first-principle habits. -/
def Thesis_I_II_q53_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.corruptioHabitusModi .perSePerContrarium ∧
  M.corruptioHabitusModi .perAccidensPerSubiectum ∧
  M.habitusCorporalesCorrumpUtroque ∧
  M.habitusScientiaeCorruptioPerFalsam ∧
  M.habitusAppetitiviPerIudiciumContr ∧
  M.habitusPrimorumPrincipIncorrupt

/-- Doctrinal theses of `I-II.q53.a2`: Habits diminish in the same two ways they increase and by the same contrary causes that corrupt them. -/
def Thesis_I_II_q53_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.habitusDiminuiturUtAugetur ∧
  M.diminutioEstViaAdCorruptionem ∧
  ¬ M.habitusPrimorumPrincipDiminuitur

/-- Doctrinal theses of `I-II.q53.a3`: Cessation from act corrupts or diminishes habits not *per se*, but *per accidens* as *removens prohibens*. -/
def Thesis_I_II_q53_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.cessatioAbActuCorrumpitPerSe ∧
  M.cessatioAbActuPerAccidensRemovens ∧
  M.cessatioExponitPassionesEtPhantasm

/-- Core Thomistic theses of Question 49: *De habitibus in generali* (`I-II.q49.a1`–`a4`). -/
def CoreQ49_DeHabitibusInGenerali (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  Thesis_I_II_q49_a1 M ∧
  Thesis_I_II_q49_a2 M ∧
  Thesis_I_II_q49_a3 M ∧
  Thesis_I_II_q49_a4 M

/-- Core Thomistic theses of Question 50: *De subiecto habituum* (`I-II.q50.a1`–`a6`). -/
def CoreQ50_DeSubiectoHabituum (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  Thesis_I_II_q50_a1 M ∧
  Thesis_I_II_q50_a2 M ∧
  Thesis_I_II_q50_a3 M ∧
  Thesis_I_II_q50_a4 M ∧
  Thesis_I_II_q50_a5 M ∧
  Thesis_I_II_q50_a6 M

/-- Core Thomistic theses of Question 51: *De causa habituum* (`I-II.q51.a1`–`a4`). -/
def CoreQ51_DeCausaHabituum (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  Thesis_I_II_q51_a1 M ∧
  Thesis_I_II_q51_a2 M ∧
  Thesis_I_II_q51_a3 M ∧
  Thesis_I_II_q51_a4 M

/-- Core Thomistic theses of Question 52: *De augmento habituum* (`I-II.q52.a1`–`a3`). -/
def CoreQ52_DeAugmentoHabituum (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  Thesis_I_II_q52_a1 M ∧
  Thesis_I_II_q52_a2 M ∧
  Thesis_I_II_q52_a3 M

/-- Core Thomistic theses of Question 53: *De corruptione et diminutione habituum* (`I-II.q53.a1`–`a3`). -/
def CoreQ53_DeCorruptioneHabituum (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  Thesis_I_II_q53_a1 M ∧
  Thesis_I_II_q53_a2 M ∧
  Thesis_I_II_q53_a3 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_II_Q49_Q53_DeHabitibusEtVirtutibus`.
Conjoins the five active `ImplicitPremises` (`IP-0491`..`IP-0495`), full packet-faithful
*Disputatio* soundness (including all 4 non-bijective articles), and all core doctrinal
theses across all 20 articles of ST I-II, qq. 49–53, while keeping 13th-century
`PhysicalCosmology` modularly detached.
-/
def RespondeoBody (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ49_DeHabitibusInGenerali M ∧
  CoreQ50_DeSubiectoHabituum M ∧
  CoreQ51_DeCausaHabituum M ∧
  CoreQ52_DeAugmentoHabituum M ∧
  CoreQ53_DeCorruptioneHabituum M

/-! ## Question 49: De habitibus in generali (`I-II.q49.a1` – `I-II.q49.a4`) -/

/--
@provenance st_id="I-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Qualitas", "Accidens", "AnalogiaEntis"]
@english_summary "Derived from habere in two senses (having something vs. se habere well or ill), habit as a moral-psychological disposition is an inherent accidental quality rather than the predicament of clothing (IP-0491). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q49_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (∀ s : SensusHabitus, M.habitusDerivaturAbHabendo s) ∧
    (M.onto.aptitudoAdSubiectum M.habitusExemplar ∧ M.onto.inhaerentiaActualis M.habitusExemplar) ∧
    M.habitusMoralisEstQualitas ∧
    ¬ M.habitusTantumPraedicamentumVestitus ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    M.ip.ip_0491_habitus_qualitas_modus_naturae_et_necessitas ∧
    M.hasDisputatioEdge .I_II_q49_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q49_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q49_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ49, _, _, _, _⟩ := hB
  rcases hQ49.1 with ⟨hSens, hGr, hQual, hNoVest⟩
  have hAcc : M.onto.aptitudoAdSubiectum M.habitusExemplar ∧
      M.onto.inhaerentiaActualis M.habitusExemplar :=
    ⟨M.onto.accidens_aptitudo M.habitusExemplar (Or.inl hGr),
     M.onto.inhaerens_actualis M.habitusExemplar hGr⟩
  have hEdge := hDisp.2.1 .I_II_q49_a1
  exact ⟨hSens, hAcc, hQual, hNoVest, fun h => AnalogiaEntis.noConfusion h, hIP.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q49.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Qualitas", "Determinatio", "Natura", "Conveniens", "SecundumQuid"]
@english_summary "Quality determines the subject's accidental being; disposition and habit form the first species of quality as a mode in order to nature (hence involving good as conveniens naturae and evil as unsuitable), distinguished from disposition by lastingness (IP-0491). Non-bijective Disputatio: 3 OBJ, 2 RES (RES_1->OBJ_1, RES_2->OBJ_3), DirectResp: OBJ_2."
-/
theorem thm_I_II_q49_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.qualitasImplicatModumSubstantiae ∧
    (∀ sp : SpeciesQualitatis, M.distinctioSpeciesQualitatis sp) ∧
    M.habitusEtDispositioInPrimaSpecie ∧
    M.habitusDiffertADispDifficileMobile ∧
    M.habitusConveniensNaturaeBonus ∧
    M.habitusNonConveniensNaturaeMalus ∧
    M.graph_I_II_q49_a2.bijective = false ∧
    ¬ Function.Surjective M.target_q49_a2 ∧
    M.directResp_q49_a2 .obj2 ∧
    M.hasDirectRespNode .I_II_q49_a2 (.obj 2) ∧
    M.hasDisputatioEdge .I_II_q49_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q49_a2 ⟨2, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, hQ49, _, _, _, _⟩ := hB
  rcases hQ49.2.1 with ⟨hMod, hSp, hPrim, hDiff, hBon, hMal⟩
  rcases hDisp with ⟨_, hEdges, hDirect, hG49, hT49, hD49, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q49_a2 := by
    rw [hT49]
    exact disputatio_non_bijective_witnesses.1
  have hBij : M.graph_I_II_q49_a2.bijective = false := by
    rw [hG49]
    rfl
  exact ⟨hMod, hSp, hPrim, hDiff, hBon, hMal, hBij, hNonSurj, hD49,
    (hDirect .I_II_q49_a2 (.obj 2)).mpr (by simp [disputatioOf]),
    (hEdges .I_II_q49_a2 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q49_a2 ⟨2, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "Motus", "SecundumQuid"]
@english_summary "Every habit implies order to an act, both consequently from its relation to nature (which is ordered to operation as its end) and primarily when subjected in a power whose ratio is principle of act (IP-0491). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q49_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.habitusImportatOrdinemAdActum ∧
    M.naturaOrdinaturAdOperationem ∧
    M.habitusInPotentiaPrincipaliterAdAct ∧
    ¬ M.habitusCarensOmniOrdineAdActum ∧
    M.hasDisputatioEdge .I_II_q49_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q49_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q49_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ49, _, _, _, _⟩ := hB
  rcases hQ49.2.2.1 with ⟨hOrd, hNat, hPot, hNoCare⟩
  have hEdge := hDisp.2.1 .I_II_q49_a3
  exact ⟨hOrd, hNat, hPot, hNoCare,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PotentiaPassiva", "ActusPurus", "Natura"]
@english_summary "Habits are necessary wherever three conditions hold: the subject stands as potency to act (excluding God, ActusPurus), is determinable to multiple acts, and requires multiple variably commensurable factors (IP-0491); this core metaphysical thesis is independent of 13th-century PhysicalCosmology. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q49_a4 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
    (M.onto.esseIdemCumEssentia M.deus ∧ ¬ M.onto.habetPotentiamPass M.deus ∧ ¬ M.onto.materiaPrima M.deus) ∧
    (∀ c : ConditioNecessitatisHabitus, M.conditioNecessitatisHabitus c) ∧
    M.necessariumEstAliquibusHabereHab ∧
    ¬ M.habitusInActuPuroDeo ∧
    M.hasDisputatioEdge .I_II_q49_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q49_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q49_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, hQ49, _, _, _, _⟩ := hB
  rcases hQ49.2.2.2 with ⟨hGod, hCond, hNec, hNoGod⟩
  have hActus : M.onto.esseIdemCumEssentia M.deus ∧ ¬ M.onto.habetPotentiamPass M.deus ∧
      ¬ M.onto.materiaPrima M.deus :=
    actusPurus_excludit_compositionem M.onto M.deus hGod
  have hEdge := hDisp.2.1 .I_II_q49_a4
  exact ⟨hGod, hActus, hCond, hNec, hNoGod,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 50: De subiecto habituum (`I-II.q50.a1` – `I-II.q50.a6`) -/

/--
@provenance st_id="I-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "No operative habit resides principally in the body (only secondarily as serving the soul's operations), and bodily dispositions to form like health and beauty are habits imperfectly secundum quid due to mutable causes (IP-0492). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q50_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.nullusHabitusOpPrincipaliterInCorp ∧
    M.habitusFormaeUtSanitasImperfecti ∧
    ¬ M.alexanderNegavitHabitusInCorpore ∧
    (¬ M.habitusInCorporeQual.simpliciter .dispositioAdOperationem ∧
     M.habitusInCorporeQual.secundumQuid .secundarioUtInstrumentumAnimae .dispositioAdOperationem) ∧
    (¬ M.habitusInCorporeQual.simpliciter .dispositioAdFormamAnimam ∧
     M.habitusInCorporeQual.secundumQuid .imperfecteQuiaCausaeMutabiles .dispositioAdFormamAnimam) ∧
    M.ip.ip_0492_subiectum_habitus_potentiae_animae_et_angeli ∧
    M.hasDisputatioEdge .I_II_q50_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a1 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, hQ50, _, _, _⟩ := hB
  rcases hQ50.1 with ⟨hNoOp, hForm, hNoAlex, hOpNS, hOpSec, hFmNS, hFmSec⟩
  have hD1 := distinguo_simpliciter_secundumQuid M.habitusInCorporeQual
    .dispositioAdOperationem .secundarioUtInstrumentumAnimae hOpNS hOpSec
  have hD2 := distinguo_simpliciter_secundumQuid M.habitusInCorporeQual
    .dispositioAdFormamAnimam .imperfecteQuiaCausaeMutabiles hFmNS hFmSec
  have hEdge := hDisp.2.1 .I_II_q50_a1
  exact ⟨hNoOp, hForm, hNoAlex, hD1, hD2, hIP.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q50.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "Simpliciter", "SecundumQuid", "Accidens"]
@english_summary "In relation to human nature, the soul's essence is its completing form and cannot be the subject of habit; operative habits belong to the soul in respect of its powers, while only grace resides in the soul's essence secundum quid as participating the Divine Nature (IP-0492). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q50_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.habitusOperativusInPotentiisAnimae ∧
    M.gratiaUtHabitusInEssentiaAnimae ∧
    ¬ M.habitusHumanusNatInEssentiaAnimae ∧
    (¬ M.habitusInEssentiaAnimaeQual.simpliciter () ∧
     M.habitusInEssentiaAnimaeQual.secundumQuid .perParticipationemNaturaeDivinaeGratia ()) ∧
    M.hasDisputatioEdge .I_II_q50_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a2 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ50, _, _, _⟩ := hB
  rcases hQ50.2.1 with ⟨hPot, hGrat, hNoHum, hNS, hSec⟩
  have hD := distinguo_simpliciter_secundumQuid M.habitusInEssentiaAnimaeQual
    () .perParticipationemNaturaeDivinaeGratia hNS hSec
  have hEdge := hDisp.2.1 .I_II_q50_a2
  exact ⟨hPot, hGrat, hNoHum, hD,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q50.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "Natura", "Substantia"]
@english_summary "Insofar as sensitive powers act by natural instinct they are determined to one and admit no habit; insofar as they act at the command of reason they are open to various determinations and admit habits (IP-0492). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q50_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.habitusInPotentiaSensitiva .exInstinctuNaturae ∧
    M.habitusInPotentiaSensitiva .exImperioRationis ∧
    ¬ M.brutaHabentHabitusProprieDictos ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    M.hasDisputatioEdge .I_II_q50_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ50, _, _, _⟩ := hB
  rcases hQ50.2.2.1 with ⟨hNoInst, hImp, hNoBrut⟩
  have hEdge := hDisp.2.1 .I_II_q50_a3
  exact ⟨hNoInst, hImp, hNoBrut, fun h => GradusEntis.noConfusion h,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q50.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "PotentiaPassiva", "SecundumQuid"]
@english_summary "Refuting Averroist monopsychism, Aquinas establishes the individual possible intellect as the proper subject of intellectual habits (science, wisdom, understanding), since understanding belongs to the intellect itself rather than sensitive powers (IP-0492). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q50_a4 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.intellectusPossibilisUnicusAverr ∧
    M.habitusScientiaeInIntellectuPoss ∧
    M.intelligereEstPropriusActusIntell ∧
    M.hasDisputatioEdge .I_II_q50_a4 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ50, _, _, _⟩ := hB
  rcases hQ50.2.2.2.1 with ⟨hNoAv, hPoss, hAct⟩
  have hEdge := hDisp.2.1 .I_II_q50_a4
  exact ⟨hNoAv, hPoss, hAct,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q50.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "SecundumQuid"]
@english_summary "Because the will is a rational power capable of diverse directions to act and habit is defined as that which one uses when one wills, habits must exist in the will (IP-0492). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q50_a5 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.voluntasPotentiaRationalisAdMulta ∧
    M.habitusEstQuoQuisUtiturCumVoluerit ∧
    M.habitusInVoluntate ∧
    M.hasDisputatioEdge .I_II_q50_a5 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a5 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a5 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ50, _, _, _⟩ := hB
  rcases hQ50.2.2.2.2.1 with ⟨hMult, hUt, hVol⟩
  have hEdge := hDisp.2.1 .I_II_q50_a5
  exact ⟨hMult, hUt, hVol,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q50.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Substantia", "ActusPurus", "PotentiaPassiva", "SecundumQuid"]
@english_summary "Although angels lack material potency (and hence natural-being habits), they retain creaturely intellective potency relative to God (ActusPurus) and therefore possess immaterial operative and deiform habits (IP-0492). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q50_a6 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.angeliCarensPotentiaMateriali ∧
    M.angeliHabentPotentiamIntellectivam ∧
    M.habitusOperativiInAngelis ∧
    ¬ M.habitusAdEsseNaturaleInAngelis ∧
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.actusPurusDeus ∧
    M.hasDisputatioEdge .I_II_q50_a6 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a6 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q50_a6 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, hQ50, _, _, _⟩ := hB
  rcases hQ50.2.2.2.2.2 with ⟨hNoMat, hPot, hOp, hNoNat⟩
  have hEdge := hDisp.2.1 .I_II_q50_a6
  exact ⟨hNoMat, hPot, hOp, hNoNat, fun h => GradusEntis.noConfusion h,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 51: De causa habituum (`I-II.q51.a1` – `I-II.q51.a4`) -/

/--
@provenance st_id="I-II.q51.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "Virtus", "SecundumQuid"]
@english_summary "No human operative habit is totally from nature; rather, habits originate inchoately (partly from nature, partly from an extrinsic principle) via species-level intellective principles (requiring phantasms) and individual bodily temperaments (IP-0493). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q51_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.origoNaturalisHabitus .totaliterANaturaInHomine ∧
    M.origoNaturalisHabitus .partimANaturaSpecieiIntellectiva ∧
    M.origoNaturalisHabitus .partimANaturaIndividuiComplexione ∧
    M.intellectusPrincipiorumInchoative ∧
    M.seminaVirtutumNaturaliaInAppetitu ∧
    M.ip.ip_0493_causa_habitus_natura_actus_et_infusio ∧
    M.hasDisputatioEdge .I_II_q51_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a1 ⟨2, .obj 2, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ51, _, _⟩ := hB
  rcases hQ51.1 with ⟨hNoTot, hSpec, hInd, hInch, hSem⟩
  have hEdge := hDisp.2.1 .I_II_q51_a1
  exact ⟨hNoTot, hSpec, hInd, hInch, hSem, hIP.2.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q51.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PotentiaPassiva", "Motus", "Virtus"]
@english_summary "Merely active natural agents cannot acquire habits from their own acts; habits are generated by repeated acts in agents combining active and passive principles (movens motum), as appetite moved by reason and possible intellect moved by first principles (IP-0493). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q51_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.agensMereActivumAcquiritHabitum ∧
    M.habitusExActibusInMoventeMoto ∧
    M.multiplicitasActuumCausatHabitum ∧
    M.hasDisputatioEdge .I_II_q51_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ51, _, _⟩ := hB
  rcases hQ51.2.1 with ⟨hNoAct, hMov, hMult⟩
  have hEdge := hDisp.2.1 .I_II_q51_a2
  exact ⟨hNoAct, hMov, hMult,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q51.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PotentiaPassiva", "Virtus", "Ratio"]
@english_summary "A habit arises only when the active principle entirely overcomes (totaliter vincit) the passive potency (IP-0493): one self-evident demonstration can generate science in the possible intellect, whereas moral virtues, opinion, and sensitive memory require repeated acts. Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q51_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.activumDebetTotaliterVincerePass ∧
    ¬ M.virtusMoralisGeneraturUnoActu ∧
    M.scientiaPotestGenerariUnoActuInt ∧
    ¬ M.opinioEtMemoriaGeneranturUnoActu ∧
    M.graph_I_II_q51_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q51_a3 ∧
    (M.directResp_q51_a3 .obj1 ∧ M.directResp_q51_a3 .obj2 ∧ M.directResp_q51_a3 .obj3) ∧
    (M.hasDirectRespNode .I_II_q51_a3 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q51_a3 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q51_a3 (.obj 3)) := by
  obtain ⟨_, hDisp, _, _, hQ51, _, _⟩ := hB
  rcases hQ51.2.2.1 with ⟨hVinc, hNoMor, hSci, hNoOp⟩
  rcases hDisp with ⟨_, _, hDirect, _, _, _, hG51a3, hT51a3, hD1, hD2, hD3, _⟩
  have hNonSurj : ¬ Function.Surjective M.target_q51_a3 := by
    rw [hT51a3]
    exact disputatio_non_bijective_witnesses.2.1
  have hBij : M.graph_I_II_q51_a3.bijective = false := by
    rw [hG51a3]
    rfl
  exact ⟨hVinc, hNoMor, hSci, hNoOp, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q51_a3 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q51_a3 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q51_a3 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/--
@provenance st_id="I-II.q51.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Beatitudo", "Conveniens", "Possibile", "Virtus"]
@english_summary "Habits ordered to supernatural beatitude exceed human nature's proportion and exist solely by divine infusion, while God can fittingly infuse even naturally acquirable habits without second causes to manifest His power (IP-0493). Non-bijective many-to-many Disputatio: RES_1 -> {OBJ_1, OBJ_2, OBJ_3}."
-/
theorem thm_I_II_q51_a4 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.habitusInfusiADeo .ordinatiAdFinemSupernaturalemBeatitudinis ∧
    M.habitusInfusiADeo .acquirebilesSineSecundisCausisAdManifestationem ∧
    M.habitusAdBeatitudinemExceduntNat ∧
    M.deusPotestProducereSineSecCausis ∧
    M.modalis.possibile M.deusPotestProducereSineSecCausis ∧
    M.graph_I_II_q51_a4.bijective = false ∧
    (M.rel_q51_a4 .res1 .obj1 ∧ M.rel_q51_a4 .res1 .obj2 ∧ M.rel_q51_a4 .res1 .obj3 ∧
     M.rel_q51_a4 .res2 .obj2 ∧ M.rel_q51_a4 .res3 .obj3) ∧
    M.hasDisputatioEdge .I_II_q51_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a4 ⟨1, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a4 ⟨1, .obj 3, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q51_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, hQ51, _, _⟩ := hB
  rcases hQ51.2.2.2 with ⟨hSup, hAcq, hExc, hProd, hConv⟩
  rcases hDisp with ⟨_, hEdges, _, _, _, _, _, _, _, _, _, hG51a4, hR51a4, _⟩
  have hBij : M.graph_I_II_q51_a4.bijective = false := by
    rw [hG51a4]
    rfl
  have hMany : M.rel_q51_a4 .res1 .obj1 ∧ M.rel_q51_a4 .res1 .obj2 ∧ M.rel_q51_a4 .res1 .obj3 ∧
      M.rel_q51_a4 .res2 .obj2 ∧ M.rel_q51_a4 .res3 .obj3 := by
    rw [hR51a4]
    exact disputatio_non_bijective_witnesses.2.2.1
  exact ⟨hSup, hAcq, hExc, hProd, M.modalis.conv_impl_poss M.deusPotestProducereSineSecCausis hConv,
    hBij, hMany,
    (hEdges .I_II_q51_a4 ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q51_a4 ⟨1, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q51_a4 ⟨1, .obj 3, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q51_a4 ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdges .I_II_q51_a4 ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Question 52: De augmento habituum (`I-II.q52.a1` – `I-II.q52.a3`) -/

/--
@provenance st_id="I-II.q52.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "AnalogiaEntis", "IdemRe", "DifferensRatione", "FormaSubstantialis"]
@english_summary "Increase transfers analogically from bodily quantity to spiritual perfection; unlike substantial or essentially indivisible forms, habits (specified in relation to something) increase both in themselves (extensively) and via deeper subject participation (intensively), differing ratione while idem re (IP-0494). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q52_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.augmentumTransferturAnalogice ∧
    ¬ M.formaSubstantialisEtIndivRecMagMin ∧
    M.habitusAugentur .secundumFormamInSe ∧
    M.habitusAugentur .secundumParticipationemSubiecti ∧
    (M.distinctioHabitusInSeEtParticipatio.idemRe ⟨"habitusInSe"⟩ ⟨"habitusParticipatio"⟩ ∧
     M.distinctioHabitusInSeEtParticipatio.differensRatione ⟨"habitusInSe"⟩ ⟨"habitusParticipatio"⟩) ∧
    AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum ∧
    M.ip.ip_0494_augmentum_habitus_participatio_et_actus_proportionatus ∧
    M.hasDisputatioEdge .I_II_q52_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q52_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q52_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ52, _⟩ := hB
  rcases hQ52.1 with ⟨hAna, hNoInd, hInSe, hPart, hId, hDiff⟩
  have hEdge := hDisp.2.1 .I_II_q52_a1
  exact ⟨hAna, hNoInd, hInSe, hPart, ⟨hId, hDiff⟩,
    fun h => AnalogiaEntis.noConfusion h, hIP.2.2.2.1,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q52.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "Intensive increase of habits does not happen by adding form to form (which would change species or merely enlarge a subject), but by the subject participating the same form more perfectly; extensive addition occurs secundum quid when science extends to further conclusions (IP-0494). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q52_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.augmentumPerAdditionemFormae ∧
    M.augmentumPerProfundioremPartic ∧
    (¬ M.augmentumPerAdditionemQual.simpliciter .secundumParticipationemSubiecti ∧
     M.augmentumPerAdditionemQual.secundumQuid .extensioAdPluraObiecta .secundumFormamInSe) ∧
    M.hasDisputatioEdge .I_II_q52_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_II_q52_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q52_a2 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨_, hDisp, _, _, _, hQ52, _⟩ := hB
  rcases hQ52.2.1 with ⟨hNoAdd, hProf, hNS, hSec⟩
  have hEdge := hDisp.2.1 .I_II_q52_a2
  exact ⟨hNoAdd, hProf, ⟨hNS, hSec⟩,
    (hEdge ⟨1, .obj 1, .distinguishedSecundumQuid⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .distinguishedSecundumQuid⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q52.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Motus"]
@english_summary "Because like acts cause like habits and use of habit lies under the will, not every act increases its habit (IP-0494): acts equal to or surpassing the habit's intensity increase or dispose to increase it, whereas remiss acts dispose to diminution. Non-bijective Disputatio: 3 OBJ, 0 RES, DirectResp: OBJ_1..3."
-/
theorem thm_I_II_q52_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.similesActusSimilesHabitusCausant ∧
    ¬ M.quilibetActusAugetHabitum ∧
    M.actusProportionatusAugetAutDisp ∧
    M.actusRemissiorDisponitAdDiminut ∧
    M.graph_I_II_q52_a3.bijective = false ∧
    ¬ Function.Surjective M.target_q52_a3 ∧
    (M.directResp_q52_a3 .obj1 ∧ M.directResp_q52_a3 .obj2 ∧ M.directResp_q52_a3 .obj3) ∧
    (M.hasDirectRespNode .I_II_q52_a3 (.obj 1) ∧
     M.hasDirectRespNode .I_II_q52_a3 (.obj 2) ∧
     M.hasDirectRespNode .I_II_q52_a3 (.obj 3)) := by
  obtain ⟨_, hDisp, _, _, _, hQ52, _⟩ := hB
  rcases hQ52.2.2 with ⟨hSim, hNoQuil, hProp, hRem⟩
  rcases hDisp with ⟨_, _, hDirect, _, _, _, _, _, _, _, _, _, _, hG52a3, hT52a3, hD1, hD2, hD3⟩
  have hNonSurj : ¬ Function.Surjective M.target_q52_a3 := by
    rw [hT52a3]
    exact disputatio_non_bijective_witnesses.2.1
  have hBij : M.graph_I_II_q52_a3.bijective = false := by
    rw [hG52a3]
    rfl
  exact ⟨hSim, hNoQuil, hProp, hRem, hBij, hNonSurj, ⟨hD1, hD2, hD3⟩,
    ⟨(hDirect .I_II_q52_a3 (.obj 1)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q52_a3 (.obj 2)).mpr (by simp [disputatioOf]),
     (hDirect .I_II_q52_a3 (.obj 3)).mpr (by simp [disputatioOf])⟩⟩

/-! ## Question 53: De corruptione et diminutione habituum (`I-II.q53.a1` – `I-II.q53.a3`) -/

/--
@provenance st_id="I-II.q53.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PerSe", "PerAccidens", "Ratio", "Virtus"]
@english_summary "Habits corrupt per se through their contrary and per accidens through corruption of their subject (IP-0495): bodily habits corrupt both ways, science and moral virtues corrupt per se via contrary rational judgment or sophistical reasoning, while habits of first principles remain wholly incorruptible. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q53_a1 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.corruptioHabitusModi .perSePerContrarium ∧
    M.corruptioHabitusModi .perAccidensPerSubiectum ∧
    M.habitusCorporalesCorrumpUtroque ∧
    M.habitusScientiaeCorruptioPerFalsam ∧
    M.habitusAppetitiviPerIudiciumContr ∧
    M.habitusPrimorumPrincipIncorrupt ∧
    M.ip.ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens ∧
    M.hasDisputatioEdge .I_II_q53_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q53_a1 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q53_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ53⟩ := hB
  rcases hQ53.1 with ⟨hPS, hPA, hCorp, hSci, hApp, hInc⟩
  have hEdge := hDisp.2.1 .I_II_q53_a1
  exact ⟨hPS, hPA, hCorp, hSci, hApp, hInc, hIP.2.2.2.2,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q53.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PerSe", "PerAccidens"]
@english_summary "Habits diminish in the same two ways they increase and by the same contrary causes through which they are corrupted, since diminution is the road to corruption just as generation founds increase (IP-0495). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q53_a2 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.habitusDiminuiturUtAugetur ∧
    M.diminutioEstViaAdCorruptionem ∧
    ¬ M.habitusPrimorumPrincipDiminuitur ∧
    M.hasDisputatioEdge .I_II_q53_a2 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q53_a2 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q53_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ53⟩ := hB
  rcases hQ53.2.1 with ⟨hDim, hVia, hNoPrim⟩
  have hEdge := hDisp.2.1 .I_II_q53_a2
  exact ⟨hDim, hVia, hNoPrim,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/--
@provenance st_id="I-II.q53.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PerSe", "PerAccidens", "Motus"]
@english_summary "Mere cessation from act does not corrupt or diminish a habit per se, but per accidens as removens prohibens, leaving unchecked sensitive passions and contrary imaginative fancies to erode moral and intellectual habits (IP-0495). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q53_a3 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.cessatioAbActuCorrumpitPerSe ∧
    M.cessatioAbActuPerAccidensRemovens ∧
    M.cessatioExponitPassionesEtPhantasm ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.hasDisputatioEdge .I_II_q53_a3 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q53_a3 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_II_q53_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨_, hDisp, _, _, _, _, hQ53⟩ := hB
  rcases hQ53.2.2 with ⟨hNoPS, hRem, hExp⟩
  have hEdge := hDisp.2.1 .I_II_q53_a3
  exact ⟨hNoPS, hRem, hExp, fun h => CausalitasModus.noConfusion h,
    (hEdge ⟨1, .obj 1, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨2, .obj 2, .refutedPremise⟩).mpr (by decide),
    (hEdge ⟨3, .obj 3, .refutedPremise⟩).mpr (by decide)⟩

/-! ## Landmark Cluster & Physics-Invariance Theorems -/

/--
Aggregate certificate tying together all 20 article theorems and all 4 explicitly non-bijective
*Disputatio* resolutions across `I_II_Q49_Q53_DeHabitibusEtVirtutibus`.
-/
theorem thm_cluster_all_20 (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.habitusMoralisEstQualitas ∧
    (M.habitusEtDispositioInPrimaSpecie ∧ M.graph_I_II_q49_a2.bijective = false) ∧
    M.habitusImportatOrdinemAdActum ∧
    (M.necessariumEstAliquibusHabereHab ∧ ¬ M.habitusInActuPuroDeo) ∧
    M.nullusHabitusOpPrincipaliterInCorp ∧
    (M.habitusOperativusInPotentiisAnimae ∧ M.gratiaUtHabitusInEssentiaAnimae) ∧
    M.habitusInPotentiaSensitiva .exImperioRationis ∧
    (¬ M.intellectusPossibilisUnicusAverr ∧ M.habitusScientiaeInIntellectuPoss) ∧
    M.habitusInVoluntate ∧
    M.habitusOperativiInAngelis ∧
    ¬ M.origoNaturalisHabitus .totaliterANaturaInHomine ∧
    M.habitusExActibusInMoventeMoto ∧
    (M.scientiaPotestGenerariUnoActuInt ∧ M.graph_I_II_q51_a3.bijective = false) ∧
    (M.habitusInfusiADeo .ordinatiAdFinemSupernaturalemBeatitudinis ∧
     M.graph_I_II_q51_a4.bijective = false) ∧
    M.habitusAugentur .secundumParticipationemSubiecti ∧
    M.augmentumPerProfundioremPartic ∧
    (¬ M.quilibetActusAugetHabitum ∧ M.graph_I_II_q52_a3.bijective = false) ∧
    M.habitusPrimorumPrincipIncorrupt ∧
    M.diminutioEstViaAdCorruptionem ∧
    M.cessatioAbActuPerAccidensRemovens :=
  ⟨(thm_I_II_q49_a1 M hB).2.2.1,
   ⟨(thm_I_II_q49_a2 M hB).2.2.1, (thm_I_II_q49_a2 M hB).2.2.2.2.2.2.1⟩,
   (thm_I_II_q49_a3 M hB).1,
   ⟨(thm_I_II_q49_a4 M hB).2.2.2.1, (thm_I_II_q49_a4 M hB).2.2.2.2.1⟩,
   (thm_I_II_q50_a1 M hB).1,
   ⟨(thm_I_II_q50_a2 M hB).1, (thm_I_II_q50_a2 M hB).2.1⟩,
   (thm_I_II_q50_a3 M hB).2.1,
   ⟨(thm_I_II_q50_a4 M hB).1, (thm_I_II_q50_a4 M hB).2.1⟩,
   (thm_I_II_q50_a5 M hB).2.2.1,
   (thm_I_II_q50_a6 M hB).2.2.1,
   (thm_I_II_q51_a1 M hB).1,
   (thm_I_II_q51_a2 M hB).2.1,
   ⟨(thm_I_II_q51_a3 M hB).2.2.1, (thm_I_II_q51_a3 M hB).2.2.2.2.1⟩,
   ⟨(thm_I_II_q51_a4 M hB).1, (thm_I_II_q51_a4 M hB).2.2.2.2.2.1⟩,
   (thm_I_II_q52_a1 M hB).2.2.2.1,
   (thm_I_II_q52_a2 M hB).2.1,
   ⟨(thm_I_II_q52_a3 M hB).2.1, (thm_I_II_q52_a3 M hB).2.2.2.2.1⟩,
   (thm_I_II_q53_a1 M hB).2.2.2.2.2.1,
   (thm_I_II_q53_a2 M hB).2.1,
   (thm_I_II_q53_a3 M hB).2.1⟩

/--
Physics-invariance witness: core habit-theory theorems across `I_II_Q49_Q53_DeHabitibusEtVirtutibus`
remain valid even when 13th-century `PhysicalCosmology` is replaced by `ModernDetachedCosmology`.
-/
theorem habitus_physics_invariant
    (Pphys : @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus ModernDetachedCosmology)
    (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.necessariumEstAliquibusHabereHab ∧
    M.habitusScientiaeInIntellectuPoss ∧
    M.habitusPrimorumPrincipIncorrupt ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus.ip_phys_0491_corpus_caeleste_et_elementa_simplicia
        ModernDetachedCosmology Pphys := by
  refine ⟨(thm_I_II_q49_a4 M hB).2.2.2.1,
          (thm_I_II_q50_a4 M hB).2.1,
          (thm_I_II_q53_a1 M hB).2.2.2.2.2.1, ?_⟩
  intro h
  exact (@PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus.ip_phys_0491_iff_cosmologia
    ModernDetachedCosmology Pphys).mp h |>.1

end FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus
