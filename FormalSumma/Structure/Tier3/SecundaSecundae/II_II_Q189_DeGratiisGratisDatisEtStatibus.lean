import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="II-II.q189.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumSe", "Simpliciter", "Intentio", "Esse", "Ratio", "Accidens", "PerSe", "PerAccidens", "Consilium", "Iustitia"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Secunda Secundae, Question 189 (II_II_Q189_DeGratiisGratisDatisEtStatibus, 10 articles): entrance into the religious state (status religionis) as a spiritual exercise toward perfection of charity; the merit and obligation of simple and solemn vows; perpetual obligation according to the vower's intention; reception of children for education prior to solemn profession; filial piety and parental necessity; non-perpetual obligation of parish priests vs. bishops; transfer between religious orders; inducing others to enter religion; and prompt adherence to divine counsel without prolonged consultation of carnal friends, together with OrdoModalis non-collapse proofs."
-/

namespace FormalSumma.Structure.Tier3.II_II_Q189_DeGratiisGratisDatisEtStatibus

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`II-II.q189.a1`–`II-II.q189.a10`) -/

/-- Canonical enumeration of all 10 articles in `II_II_Q189_DeGratiisGratisDatisEtStatibus`. -/
inductive ArticulusQ189 where
  | II_II_q189_a1
  | II_II_q189_a2
  | II_II_q189_a3
  | II_II_q189_a4
  | II_II_q189_a5
  | II_II_q189_a6
  | II_II_q189_a7
  | II_II_q189_a8
  | II_II_q189_a9
  | II_II_q189_a10
  deriving DecidableEq, Repr, BEq

/-- Complete list of the 10 authentic articles in `II_II_Q189_DeGratiisGratisDatisEtStatibus`. -/
def allArticles : List ArticulusQ189 :=
  [ .II_II_q189_a1, .II_II_q189_a2, .II_II_q189_a3, .II_II_q189_a4, .II_II_q189_a5
  , .II_II_q189_a6, .II_II_q189_a7, .II_II_q189_a8, .II_II_q189_a9, .II_II_q189_a10
  ]

theorem allArticles_count : allArticles.length = 10 := rfl

/-- Exact `ArticleRecord` Disputatio metadata matching the sliced context packet. -/
def recordOf : ArticulusQ189 → ArticleRecord
  | .II_II_q189_a1 =>
      { stId := "II-II.q189.a1", part := .II_II, question := 189, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a2 =>
      { stId := "II-II.q189.a2", part := .II_II, question := 189, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a3 =>
      { stId := "II-II.q189.a3", part := .II_II, question := 189, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a4 =>
      { stId := "II-II.q189.a4", part := .II_II, question := 189, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a5 =>
      { stId := "II-II.q189.a5", part := .II_II, question := 189, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a6 =>
      { stId := "II-II.q189.a6", part := .II_II, question := 189, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a7 =>
      { stId := "II-II.q189.a7", part := .II_II, question := 189, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 3]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q189_a8 =>
      { stId := "II-II.q189.a8", part := .II_II, question := 189, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a9 =>
      { stId := "II-II.q189.a9", part := .II_II, question := 189, article := 9
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q189_a10 =>
      { stId := "II-II.q189.a10", part := .II_II, question := 189, article := 10
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection across all 10 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 1 article (`II-II.q189.a7`) exhibits non-bijective Disputatio topology (`DirectResp:OBJ_3`). -/
theorem non_bijective_count_eq_1 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 1 := rfl

/-- Zero articles in `II_II_Q189_DeGratiisGratisDatisEtStatibus` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Pedagogical and ascetical function of the religious state (`ST II-II, q. 189, a. 1`). -/
inductive StatusReligionisExercitium where
  | exercitiumSpiritualeAdPerfectionemCaritatis
  | statusPerfectionisAcquisitaeInSaeculo
  deriving DecidableEq, Repr, BEq

/-- Twofold division of the religious vow (`ST II-II, q. 189, a. 2, 5`). -/
inductive GenusVotiReligionis where
  | votumSimplexInteriorPromissio
  | votumSolemneConsecratioEcclesiastica
  deriving DecidableEq, Repr, BEq

/-- Pastoral and ecclesiastical status with respect to perpetual obligation (`ST II-II, q. 189, a. 7`). -/
inductive ObligatioPastoralisStatus where
  | ordoEpiscopalisPerpetuus
  | presbyteratusCuratusVelArchidiaconatus
  | fidelisSineObligationePerpetua
  deriving DecidableEq, Repr, BEq

/-- Distinction in filial piety toward parents (`ST II-II, q. 189, a. 6`). -/
inductive ConditioPietatisFilialis where
  | necessitasExtremaParentum
  | obsequiumOrdinariumSineNecessitate
  deriving DecidableEq, Repr, BEq

/-- Conditions governing transfer from one religious order to another (`ST II-II, q. 189, a. 8`). -/
inductive CausaTranslationisReligionis where
  | sineMagnaUtilitateVelNecessitate
  | propterMagnamUtilitatemVelNecessitatem
  deriving DecidableEq, Repr, BEq

/-- Aristotelian and evangelical criteria for counsel and deliberation (`ST II-II, q. 189, a. 10`). -/
inductive RatioDeliberationisConsilii where
  | inMagnisEtDubiisDiuturnaDeliberatio
  | inCertisEtDeterminatisPromptaAdhaesio
  deriving DecidableEq, Repr, BEq

/-- Patristic, canonical, scriptural, and philosophical sources cited in `ST II-II, q. 189`. -/
inductive TraditioExegeticaQ189 where
  | gregoriusMagnusHomEtEpistulae
  | augustinusDeVotoEtGlossaPs75
  | scripturaIac5_20EtEvangelia
  | aristotelesEthicaNicomacheaIII
  | iusCanonicumDeVotisEtPueris
  deriving DecidableEq, Repr, BEq

/-- Modal classification of obligations vs. counsels of fittingness in `ST II-II, q. 189`. -/
inductive GradusModalisStatuum where
  | necessitasExPraeceptoPietatis
  | necessitasExSuppositioneVoti
  | convenientiaConsiliiEvangelici
  deriving DecidableEq, Repr, BEq

/-- Whether a pastoral status carries an intrinsic perpetual bond preventing religious entrance (`ST II-II, q. 189, a. 7`). -/
def impeditTransitumAdReligionem : ObligatioPastoralisStatus → Bool
  | .ordoEpiscopalisPerpetuus               => true
  | .presbyteratusCuratusVelArchidiaconatus => false
  | .fidelisSineObligationePerpetua         => false

/-- Whether transfer between religious orders is commendable (`ST II-II, q. 189, a. 8`). -/
def estTranslatioLaudabilis : CausaTranslationisReligionis → Bool
  | .sineMagnaUtilitateVelNecessitate      => false
  | .propterMagnamUtilitatemVelNecessitatem => true

/-- Whether prolonged deliberation with many counselors is required (`ST II-II, q. 189, a. 10`). -/
def requiritDiuturnamDeliberationem : RatioDeliberationisConsilii → Bool
  | .inMagnisEtDubiisDiuturnaDeliberatio     => true
  | .inCertisEtDeterminatisPromptaAdhaesio   => false

/-- Complete typed exegetical/historical taxonomy structure for `II_II_Q189_DeGratiisGratisDatisEtStatibus`. -/
structure DeStatibusIngressusTaxonomy where
  articles                        : List ArticulusQ189
  record                          : ArticulusQ189 → ArticleRecord
  allCovered                      : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                   : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                    : ∀ a, (record a).authorship = .AUTHENTIC_ST
  allPartII_II                    : ∀ a, (record a).part = .II_II
  vowTypes                        : List GenusVotiReligionis
  vowTypesAreTwo                  : vowTypes.length = 2
  pastoralImpediment              : ObligatioPastoralisStatus → Bool
  episcopacyImpedesReligiousEntry : pastoralImpediment .ordoEpiscopalisPerpetuus = true
  parishPriestMayEnterReligion    : pastoralImpediment .presbyteratusCuratusVelArchidiaconatus = false
  transferEvaluator               : CausaTranslationisReligionis → Bool
  arbitraryTransferNotLaudable    : transferEvaluator .sineMagnaUtilitateVelNecessitate = false
  justifiedTransferLaudable       : transferEvaluator .propterMagnamUtilitatemVelNecessitatem = true
  deliberationRule                : RatioDeliberationisConsilii → Bool
  noLongDeliberationForCounsel    : deliberationRule .inCertisEtDeterminatisPromptaAdhaesio = false
  modalis                         : OrdoModalis
  counselOrderFittingNonAbs       : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `DeStatibusIngressusTaxonomy` grounded in `ST II-II, q. 189`. -/
def canonicalDeStatibusIngressusTaxonomy : DeStatibusIngressusTaxonomy where
  articles                        := allArticles
  record                          := recordOf
  allCovered                      := all_articles_objections_covered
  allRegisterS5                   := fun a => by cases a <;> rfl
  allAuthentic                    := fun a => by cases a <;> rfl
  allPartII_II                    := fun a => by cases a <;> rfl
  vowTypes                        := [.votumSimplexInteriorPromissio, .votumSolemneConsecratioEcclesiastica]
  vowTypesAreTwo                  := rfl
  pastoralImpediment              := impeditTransitumAdReligionem
  episcopacyImpedesReligiousEntry := rfl
  parishPriestMayEnterReligion    := rfl
  transferEvaluator               := estTranslatioLaudabilis
  arbitraryTransferNotLaudable    := rfl
  justifiedTransferLaudable       := rfl
  deliberationRule                := requiritDiuturnamDeliberationem
  noLongDeliberationForCounsel    := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  counselOrderFittingNonAbs := by
    refine ⟨requiritDiuturnamDeliberationem .inCertisEtDeterminatisPromptaAdhaesio = false, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Kernel non-collapse theorem specialized to `II_II_Q189_DeGratiisGratisDatisEtStatibus`:
the evangelical fittingness (`conveniens`) of entering religion without prior proficiency (`a. 1`),
binding oneself by vow (`a. 2`), receiving children for formation (`a. 5`), inducing others (`a. 9`),
and entering promptly without carnal deliberation (`a. 10`) never collapses into absolute metaphysical
necessity (`necessariumAbsolute`).
-/
theorem q189_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/--
Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
and realized in `canonicalDeStatibusIngressusTaxonomy`: entering religion promptly under evangelical
counsel is fitting (`conveniens`) and possible (`possibile`), yet not absolutely necessary
(`¬ necessariumAbsolute`).
-/
theorem q189_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalDeStatibusIngressusTaxonomy.modalis.conveniens
      (canonicalDeStatibusIngressusTaxonomy.deliberationRule
        .inCertisEtDeterminatisPromptaAdhaesio = false) ∧
     canonicalDeStatibusIngressusTaxonomy.modalis.possibile
      (canonicalDeStatibusIngressusTaxonomy.deliberationRule
        .inCertisEtDeterminatisPromptaAdhaesio = false) ∧
     ¬ canonicalDeStatibusIngressusTaxonomy.modalis.necessariumAbsolute
      (canonicalDeStatibusIngressusTaxonomy.deliberationRule
        .inCertisEtDeterminatisPromptaAdhaesio = false)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, rfl, id⟩

/--
Every `conveniens` counsel or canonical discipline admitted by `OrdoModalis` entails `possibile`,
preserving the distinction between evangelical counsels of perfection and absolute necessity.
-/
theorem q189_conveniens_impl_possibile_non_abs :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`II-II.q189.a1` .. `II-II.q189.a10`) -/

/-- Typed specification for `II-II.q189.a1` (entrance of those unpracticed in the commandments). -/
structure ExercitiumSpiritualeSpec where
  statusType            : StatusReligionisExercitium
  requiresPriorMastery  : Bool
  removesObstacles      : Bool
  modalGrade            : GradusModalisStatuum

def q189_a1_spec : ExercitiumSpiritualeSpec where
  statusType            := .exercitiumSpiritualeAdPerfectionemCaritatis
  requiresPriorMastery  := false
  removesObstacles      := true
  modalGrade            := .convenientiaConsiliiEvangelici

/--
@provenance st_id="II-II.q189.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumSe", "Ratio", "PerSe", "Intentio"]
@english_summary "In II-II.q189.a1, those who are not yet practiced in keeping the commandments may fittingly enter religion, because the religious state is a spiritual schooling (quoddam spirituale exercitium) designed to remove obstacles to charity and train the beginner toward perfection."
-/
theorem thm_II_II_q189_a1 :
    q189_a1_spec.statusType = .exercitiumSpiritualeAdPerfectionemCaritatis ∧
    q189_a1_spec.requiresPriorMastery = false ∧
    q189_a1_spec.removesObstacles = true ∧
    (recordOf .II_II_q189_a1).numObjections = 5 ∧
    allObjectionsCovered (recordOf .II_II_q189_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a2` (binding oneself by vow to enter religion). -/
structure VotumIngressusSpec where
  vowType               : GenusVotiReligionis
  workMorePraiseworthy  : Bool
  actOfLatria           : Bool
  historicalSource      : TraditioExegeticaQ189

def q189_a2_spec : VotumIngressusSpec where
  vowType               := .votumSimplexInteriorPromissio
  workMorePraiseworthy  := true
  actOfLatria           := true
  historicalSource      := .gregoriusMagnusHomEtEpistulae

/--
@provenance st_id="II-II.q189.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumSe", "Intentio", "Iustitia", "Ratio"]
@english_summary "In II-II.q189.a2, one may laudably bind oneself by vow to enter religion, since as shown in ST II-II.q88.a6 a good work performed out of a vow is more praiseworthy than the same work without a vow, as it belongs to divine worship and stabilizes the will."
-/
theorem thm_II_II_q189_a2 :
    q189_a2_spec.workMorePraiseworthy = true ∧
    q189_a2_spec.actOfLatria = true ∧
    q189_a2_spec.vowType = .votumSimplexInteriorPromissio ∧
    (recordOf .II_II_q189_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .II_II_q189_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a3` (obligation to fulfill a vow of entering religion). -/
structure ObligatioVotiImplendiSpec where
  promiseMadeToGod      : Bool
  boundExSuppositione   : GradusModalisStatuum
  historicalSource      : TraditioExegeticaQ189

def q189_a3_spec : ObligatioVotiImplendiSpec where
  promiseMadeToGod      := true
  boundExSuppositione   := .necessitasExSuppositioneVoti
  historicalSource      := .gregoriusMagnusHomEtEpistulae

/--
@provenance st_id="II-II.q189.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Iustitia", "Simpliciter", "Ratio", "Esse"]
@english_summary "In II-II.q189.a3, a vow is a promise made to God in matters pertaining to God; therefore, as Gregory teaches in his letter to Boniface, one who has vowed to enter religion is bound by fidelity to fulfill that vow."
-/
theorem thm_II_II_q189_a3 :
    q189_a3_spec.promiseMadeToGod = true ∧
    q189_a3_spec.boundExSuppositione = .necessitasExSuppositioneVoti ∧
    q189_a3_spec.historicalSource = .gregoriusMagnusHomEtEpistulae ∧
    allObjectionsCovered (recordOf .II_II_q189_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a4` (perpetuity of remaining in religion as determined by the will's intention). -/
structure PerpetuitasVotiSpec where
  proceedsFromWill      : Bool
  measuredByIntention   : Bool
  historicalSource      : TraditioExegeticaQ189

def q189_a4_spec : PerpetuitasVotiSpec where
  proceedsFromWill      := true
  measuredByIntention   := true
  historicalSource      := .augustinusDeVotoEtGlossaPs75

/--
@provenance st_id="II-II.q189.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Intentio", "SecundumSe", "PerSe", "Ratio"]
@english_summary "In II-II.q189.a4, because the obligation of a vow proceeds from the will (vovere voluntatis est, Augustine), the extent of the obligation to remain perpetually in religion follows the intention of the one who vows."
-/
theorem thm_II_II_q189_a4 :
    q189_a4_spec.proceedsFromWill = true ∧
    q189_a4_spec.measuredByIntention = true ∧
    q189_a4_spec.historicalSource = .augustinusDeVotoEtGlossaPs75 ∧
    allObjectionsCovered (recordOf .II_II_q189_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a5` (reception of children in religion for training prior to solemn profession). -/
structure ReceptioPuerorumSpec where
  simpleVowForm         : GenusVotiReligionis
  solemnVowForm         : GenusVotiReligionis
  receivedForFormation  : Bool
  solemnBeforePuberty   : Bool
  historicalSource      : TraditioExegeticaQ189

def q189_a5_spec : ReceptioPuerorumSpec where
  simpleVowForm         := .votumSimplexInteriorPromissio
  solemnVowForm         := .votumSolemneConsecratioEcclesiastica
  receivedForFormation  := true
  solemnBeforePuberty   := false
  historicalSource      := .iusCanonicumDeVotisEtPueris

/--
@provenance st_id="II-II.q189.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumSe", "Ratio", "Consilium"]
@english_summary "In II-II.q189.a5, distinguishing the simple vow (interior deliberation) from the solemn vow (canonical consecration), children may be received into religious houses for education and spiritual training, while solemn perpetual profession awaits the canonical age of discretion."
-/
theorem thm_II_II_q189_a5 :
    q189_a5_spec.receivedForFormation = true ∧
    q189_a5_spec.solemnBeforePuberty = false ∧
    q189_a5_spec.simpleVowForm ≠ q189_a5_spec.solemnVowForm ∧
    (recordOf .II_II_q189_a5).numObjections = 4 ∧
    allObjectionsCovered (recordOf .II_II_q189_a5) = true :=
  ⟨rfl, rfl, by decide, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a6` (filial piety and parental deference relative to entering religion). -/
structure PietasParentumSpec where
  parentsArePrinciple   : Bool
  extremeNeedBlocks     : ConditioPietatisFilialis
  ordinaryDeference     : ConditioPietatisFilialis
  modalPrecept          : GradusModalisStatuum

def q189_a6_spec : PietasParentumSpec where
  parentsArePrinciple   := true
  extremeNeedBlocks     := .necessitasExtremaParentum
  ordinaryDeference     := .obsequiumOrdinariumSineNecessitate
  modalPrecept          := .necessitasExPraeceptoPietatis

/--
@provenance st_id="II-II.q189.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PerSe", "PerAccidens", "Iustitia", "Ratio"]
@english_summary "In II-II.q189.a6, parents hold the character of a principle (rationem principii) and are owed filial piety per se; hence one may not abandon parents in extreme necessity, whereas outside extreme necessity one ought not to be withheld from entering religion through mere parental deference."
-/
theorem thm_II_II_q189_a6 :
    q189_a6_spec.parentsArePrinciple = true ∧
    q189_a6_spec.extremeNeedBlocks ≠ q189_a6_spec.ordinaryDeference ∧
    q189_a6_spec.modalPrecept = .necessitasExPraeceptoPietatis ∧
    allObjectionsCovered (recordOf .II_II_q189_a6) = true :=
  ⟨rfl, by decide, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a7` (non-bijective article: parish priests vs. bishops entering religion). -/
structure TransitusPresbyterorumSpec where
  bishopStatus          : ObligatioPastoralisStatus
  parishPriestStatus    : ObligatioPastoralisStatus
  nonBijectiveTopology  : Bool

def q189_a7_spec : TransitusPresbyterorumSpec where
  bishopStatus          := .ordoEpiscopalisPerpetuus
  parishPriestStatus    := .presbyteratusCuratusVelArchidiaconatus
  nonBijectiveTopology  := true

/--
@provenance st_id="II-II.q189.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumSe", "Iustitia", "Ratio"]
@english_summary "In II-II.q189.a7 (non-bijective Disputatio resolving OBJ_3 directly in Respondeo), because a perpetual vow stands prior to every lesser obligation, bishops bound perpetually to their flock cannot pass to religion without dispensation, whereas parish priests and archdeacons lack such a perpetual bond and may lawfully enter religion."
-/
theorem thm_II_II_q189_a7 :
    impeditTransitumAdReligionem q189_a7_spec.bishopStatus = true ∧
    impeditTransitumAdReligionem q189_a7_spec.parishPriestStatus = false ∧
    (recordOf .II_II_q189_a7).isNonBijective = true ∧
    (recordOf .II_II_q189_a7).directRespondeoTargets = [.obj 3] ∧
    allObjectionsCovered (recordOf .II_II_q189_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a8` (passing from one religious order to another). -/
structure TranslatioReligionisSpec where
  ordinaryCase          : CausaTranslationisReligionis
  exceptionalCase       : CausaTranslationisReligionis
  avoidsScandal         : Bool

def q189_a8_spec : TranslatioReligionisSpec where
  ordinaryCase          := .sineMagnaUtilitateVelNecessitate
  exceptionalCase       := .propterMagnamUtilitatemVelNecessitatem
  avoidsScandal         := true

/--
@provenance st_id="II-II.q189.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PerAccidens", "SecundumSe", "Consilium", "Ratio"]
@english_summary "In II-II.q189.a8, transferring from one religious order to another is not commendable unless for great utility or necessity, because arbitrary transfer frequently causes scandal to those who remain and stability in one's professed rule is ordinarily safer."
-/
theorem thm_II_II_q189_a8 :
    estTranslatioLaudabilis q189_a8_spec.ordinaryCase = false ∧
    estTranslatioLaudabilis q189_a8_spec.exceptionalCase = true ∧
    q189_a8_spec.avoidsScandal = true ∧
    allObjectionsCovered (recordOf .II_II_q189_a8) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a9` (merit of inducing others to enter religion). -/
structure InductioAliorumSpec where
  meritsGreatReward     : Bool
  excludesFraud         : Bool
  historicalSource      : TraditioExegeticaQ189

def q189_a9_spec : InductioAliorumSpec where
  meritsGreatReward     := true
  excludesFraud         := true
  historicalSource      := .scripturaIac5_20EtEvangelia

/--
@provenance st_id="II-II.q189.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Intentio", "PerSe", "Accidens", "Consilium"]
@english_summary "In II-II.q189.a9, those who induce others to enter religion not only do not sin but merit a great reward (James 5:20), provided they persuade rightly without deceit or coercion."
-/
theorem thm_II_II_q189_a9 :
    q189_a9_spec.meritsGreatReward = true ∧
    q189_a9_spec.excludesFraud = true ∧
    q189_a9_spec.historicalSource = .scripturaIac5_20EtEvangelia ∧
    allObjectionsCovered (recordOf .II_II_q189_a9) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q189.a10` (prompt entrance into religion without protracted deliberation with carnal friends). -/
structure DeliberatioConsiliiSpec where
  doubtfulCase          : RatioDeliberationisConsilii
  determinedCounselCase : RatioDeliberationisConsilii
  philosophicalSource   : TraditioExegeticaQ189

def q189_a10_spec : DeliberatioConsiliiSpec where
  doubtfulCase          := .inMagnisEtDubiisDiuturnaDeliberatio
  determinedCounselCase := .inCertisEtDeterminatisPromptaAdhaesio
  philosophicalSource   := .aristotelesEthicaNicomacheaIII

/--
@provenance st_id="II-II.q189.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Consilium", "Ratio", "SecundumSe", "Esse"]
@english_summary "In II-II.q189.a10, citing Aristotle (Ethic. III, 3), long deliberation and the counsel of many are required in great and doubtful matters, whereas in things certain and divinely counseled—such as entering the religious state—protracted hesitation and consultation with relatives are unnecessary."
-/
theorem thm_II_II_q189_a10 :
    requiritDiuturnamDeliberationem q189_a10_spec.doubtfulCase = true ∧
    requiritDiuturnamDeliberationem q189_a10_spec.determinedCounselCase = false ∧
    q189_a10_spec.philosophicalSource = .aristotelesEthicaNicomacheaIII ∧
    allObjectionsCovered (recordOf .II_II_q189_a10) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.II_II_Q189_DeGratiisGratisDatisEtStatibus
