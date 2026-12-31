import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="III.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Conveniens", "Natura", "Persona", "Sacramentum", "Consensus", "Electio", "Virtus", "Ratio", "Simpliciter"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Tertia Pars, Questions 27-31 (III_Q27_Q31_VitaChristi, 24 articles): sanctification of the Blessed Virgin in the womb, threefold virginity and vow, true unconsummated espousal to Joseph, angelic Annunciation and human-nature consent, and Christ's Davidic-Adamic flesh, Gospel genealogies, fourfold human production, and patristic distinction of corporeal substance from seminal ratio."
-/

namespace FormalSumma.Structure.Tier3.III_Q27_Q31_VitaChristi

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`III.q27`–`III.q31`) -/

/-- The 24 authentic Summa articles in `III_Q27_Q31_VitaChristi` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusVitaeChristi where
  | III_q27_a1 | III_q27_a2 | III_q27_a3 | III_q27_a4 | III_q27_a5 | III_q27_a6
  | III_q28_a1 | III_q28_a2 | III_q28_a3 | III_q28_a4
  | III_q29_a1 | III_q29_a2
  | III_q30_a1 | III_q30_a2 | III_q30_a3 | III_q30_a4
  | III_q31_a1 | III_q31_a2 | III_q31_a3 | III_q31_a4
  | III_q31_a5 | III_q31_a6 | III_q31_a7 | III_q31_a8
  deriving DecidableEq, Repr, BEq

/-- Complete enumeration of all 24 articles in `III_Q27_Q31_VitaChristi`. -/
def allArticles : List ArticulusVitaeChristi :=
  [ .III_q27_a1, .III_q27_a2, .III_q27_a3, .III_q27_a4, .III_q27_a5, .III_q27_a6
  , .III_q28_a1, .III_q28_a2, .III_q28_a3, .III_q28_a4
  , .III_q29_a1, .III_q29_a2
  , .III_q30_a1, .III_q30_a2, .III_q30_a3, .III_q30_a4
  , .III_q31_a1, .III_q31_a2, .III_q31_a3, .III_q31_a4
  , .III_q31_a5, .III_q31_a6, .III_q31_a7, .III_q31_a8
  ]

theorem allArticles_count : allArticles.length = 24 := rfl

/-- Exact `ArticleRecord` structural metadata matching `TertiaPars` and the Disputatio packet. -/
def recordOf : ArticulusVitaeChristi → ArticleRecord
  | .III_q27_a1 =>
      { stId := "III.q27.a1", part := .III, question := 27, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q27_a2 =>
      { stId := "III.q27.a2", part := .III, question := 27, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q27_a3 =>
      { stId := "III.q27.a3", part := .III, question := 27, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q27_a4 =>
      { stId := "III.q27.a4", part := .III, question := 27, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q27_a5 =>
      { stId := "III.q27.a5", part := .III, question := 27, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q27_a6 =>
      { stId := "III.q27.a6", part := .III, question := 27, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q28_a1 =>
      { stId := "III.q28.a1", part := .III, question := 28, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q28_a2 =>
      { stId := "III.q28.a2", part := .III, question := 28, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q28_a3 =>
      { stId := "III.q28.a3", part := .III, question := 28, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 6, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩, ⟨[.obj 6], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q28_a4 =>
      { stId := "III.q28.a4", part := .III, question := 28, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q29_a1 =>
      { stId := "III.q29.a1", part := .III, question := 29, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q29_a2 =>
      { stId := "III.q29.a2", part := .III, question := 29, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q30_a1 =>
      { stId := "III.q30.a1", part := .III, question := 30, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q30_a2 =>
      { stId := "III.q30.a2", part := .III, question := 30, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q30_a3 =>
      { stId := "III.q30.a3", part := .III, question := 30, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q30_a4 =>
      { stId := "III.q30.a4", part := .III, question := 30, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a1 =>
      { stId := "III.q31.a1", part := .III, question := 31, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a2 =>
      { stId := "III.q31.a2", part := .III, question := 31, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a3 =>
      { stId := "III.q31.a3", part := .III, question := 31, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a4 =>
      { stId := "III.q31.a4", part := .III, question := 31, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a5 =>
      { stId := "III.q31.a5", part := .III, question := 31, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a6 =>
      { stId := "III.q31.a6", part := .III, question := 31, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a7 =>
      { stId := "III.q31.a7", part := .III, question := 31, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q31_a8 =>
      { stId := "III.q31.a8", part := .III, question := 31, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 2], .REFUTED_PREMISE⟩, ⟨[.obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 1]
      , isNonBijective := true, requiresPhysCosmology := false }

/-- Every objection in all 24 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 1 article (`III.q31.a8`) in `III_Q27_Q31_VitaChristi` has non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_1 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 1 := rfl

/-- Zero articles in `III_Q27_Q31_VitaChristi` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The five thematic divisions of `III.q27`–`III.q31` concerning Christ's entrance into the world. -/
inductive SectioIngressusChristi where
  | sanctificatioVirginis
  | virginitasMatris
  | desponsatioMatris
  | annuntiatioVirginis
  | materiaEtGenealogia
  deriving DecidableEq, Repr

/-- Three ascending stages of the Blessed Virgin's plenitude of grace (`ST III, q. 27, a. 5`). -/
inductive GradusPlenitudinisGratiae where
  | sanctificatioInUtero
  | conceptioFiliiDei
  | glorificatioInPatria
  deriving DecidableEq, Repr

/-- Condition of the *fomes peccati* across the stages of Mary's sanctification (`ST III, q. 27, a. 3`). -/
inductive StatusFomitis where
  | nonSublatus
  | ligatusPerAbundantiamGratiae
  | totaliterExtinctusInConceptione
  deriving DecidableEq, Repr

/-- Threefold temporal scope of Mary's perpetual virginity (`ST III, q. 28, a. 1`–`a. 3`). -/
inductive TempusVirginitatis where
  | inConcipiendo
  | inPartu
  | postPartum
  deriving DecidableEq, Repr

/-- Twofold form of the Blessed Virgin's vow of virginity (`ST III, q. 28, a. 4`). -/
inductive ModusVotiVirginitatis where
  | subCondicioneDiviniPlacitiAnteDesponsationem
  | absoluteCumConsensusIosephPostDesponsationem
  deriving DecidableEq, Repr

/-- Three Augustinian goods of true marriage verified in Mary and Joseph (`ST III, q. 29, a. 2`). -/
inductive BonumMatrimonii where
  | proles
  | fides
  | sacramentum
  deriving DecidableEq, Repr

/-- Threefold liturgical and rhetorical order of Gabriel's Annunciation (`ST III, q. 30, a. 4`). -/
inductive GradusAnnuntiationis where
  | salutatioAdAttentionem
  | instructioDeMysterio
  | consensusPerObedientiam
  deriving DecidableEq, Repr

/-- Two canonical Gospel genealogies harmonized by Aquinas (`ST III, q. 31, a. 3`). -/
inductive GenealogiaEvangelica where
  | matthaeusDescendensRegalis
  | lucasAscendensSacerdotalis
  deriving DecidableEq, Repr

/-- Fourfold divine modes of producing human nature across salvation history (`ST III, q. 31, a. 4`). -/
inductive ModusProductionisHominis where
  | sineViroEtFemina_Adam
  | deViroSineFemina_Eva
  | deViroEtFemina_PropagatioOrdinaria
  | deFeminaSineViro_Christus
  deriving DecidableEq, Repr

/-- Augustinian distinction governing Christ's vs. Levi's presence in the patriarchs (`ST III, q. 31, a. 6`–`a. 8`). -/
inductive ModusExistentiaeInPatribus where
  | secundumCorpulentamSubstantiam
  | secundumSeminalemRationem
  deriving DecidableEq, Repr

/-- Historical descendants traced in `III.q31.a6`–`a.8` for the patriarchs Abraham and Adam. -/
inductive ProgeniesInPatribus where
  | christus
  | leviEtCeteriFiliiAdae
  deriving DecidableEq, Repr

/-- Assignment of each article to its thematic section in `III.q27`–`III.q31`. -/
def sectioOf : ArticulusVitaeChristi → SectioIngressusChristi
  | .III_q27_a1 | .III_q27_a2 | .III_q27_a3 | .III_q27_a4 | .III_q27_a5 | .III_q27_a6 => .sanctificatioVirginis
  | .III_q28_a1 | .III_q28_a2 | .III_q28_a3 | .III_q28_a4 => .virginitasMatris
  | .III_q29_a1 | .III_q29_a2 => .desponsatioMatris
  | .III_q30_a1 | .III_q30_a2 | .III_q30_a3 | .III_q30_a4 => .annuntiatioVirginis
  | .III_q31_a1 | .III_q31_a2 | .III_q31_a3 | .III_q31_a4
  | .III_q31_a5 | .III_q31_a6 | .III_q31_a7 | .III_q31_a8 => .materiaEtGenealogia

/-- Exegetical/historical taxonomy structure organizing all doctrinal and structural invariants of `III_Q27_Q31_VitaChristi`. -/
structure VitaChristiExegeticalTaxonomy where
  articles                           : List ArticulusVitaeChristi
  record                             : ArticulusVitaeChristi → ArticleRecord
  sectionOf                          : ArticulusVitaeChristi → SectioIngressusChristi
  allCovered                         : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                      : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                       : ∀ a, (record a).authorship = .AUTHENTIC_ST
  nonBijectiveOnlyQ31A8              : ∀ a, (record a).isNonBijective = true ↔ a = .III_q31_a8
  graceStages                        : List GradusPlenitudinisGratiae
  threeGraceStages                   : graceStages.length = 3
  fomesInStage                       : GradusPlenitudinisGratiae → StatusFomitis
  fomesBoundThenExtinguished         : fomesInStage .sanctificatioInUtero = .ligatusPerAbundantiamGratiae ∧
                                       fomesInStage .conceptioFiliiDei = .totaliterExtinctusInConceptione
  virginityScopes                    : List TempusVirginitatis
  perpetualVirginityThreefold        : virginityScopes.length = 3
  marriageGoods                      : List BonumMatrimonii
  trueMarriageThreeGoods             : marriageGoods.length = 3
  annunciationOrder                  : List GradusAnnuntiationis
  threefoldAnnunciation              : annunciationOrder.length = 3
  fourProductionModes                : List ModusProductionisHominis
  fourProductionModesComplete        : fourProductionModes.length = 4
  presenceInPatriarchs               : ProgeniesInPatribus → List ModusExistentiaeInPatribus
  christOnlyCorporealInPatriarchs    : presenceInPatriarchs .christus = [.secundumCorpulentamSubstantiam]
  leviCorporealAndSeminalInPatriarchs : presenceInPatriarchs .leviEtCeteriFiliiAdae =
                                       [.secundumCorpulentamSubstantiam, .secundumSeminalemRationem]
  modalis                            : OrdoModalis
  ingressusOrderContingent           : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `VitaChristiExegeticalTaxonomy` grounded in `ST III, q. 27`–`q. 31`. -/
def canonicalVitaChristiTaxonomy : VitaChristiExegeticalTaxonomy where
  articles := allArticles
  record := recordOf
  sectionOf := sectioOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  nonBijectiveOnlyQ31A8 := by
    intro a
    cases a <;> simp [recordOf]
  graceStages := [.sanctificatioInUtero, .conceptioFiliiDei, .glorificatioInPatria]
  threeGraceStages := rfl
  fomesInStage := fun
    | .sanctificatioInUtero => .ligatusPerAbundantiamGratiae
    | .conceptioFiliiDei    => .totaliterExtinctusInConceptione
    | .glorificatioInPatria => .totaliterExtinctusInConceptione
  fomesBoundThenExtinguished := ⟨rfl, rfl⟩
  virginityScopes := [.inConcipiendo, .inPartu, .postPartum]
  perpetualVirginityThreefold := rfl
  marriageGoods := [.proles, .fides, .sacramentum]
  trueMarriageThreeGoods := rfl
  annunciationOrder := [.salutatioAdAttentionem, .instructioDeMysterio, .consensusPerObedientiam]
  threefoldAnnunciation := rfl
  fourProductionModes :=
    [ .sineViroEtFemina_Adam
    , .deViroSineFemina_Eva
    , .deViroEtFemina_PropagatioOrdinaria
    , .deFeminaSineViro_Christus ]
  fourProductionModesComplete := rfl
  presenceInPatriarchs := fun
    | .christus              => [.secundumCorpulentamSubstantiam]
    | .leviEtCeteriFiliiAdae => [.secundumCorpulentamSubstantiam, .secundumSeminalemRationem]
  christOnlyCorporealInPatriarchs := rfl
  leviCorporealAndSeminalInPatriarchs := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  ingressusOrderContingent := by
    refine ⟨sectioOf .III_q29_a1 = .desponsatioMatris, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `III_Q27_Q31_VitaChristi` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the order of redemptive fittingness (`conveniens`) governing Mary's sanctification, Christ's birth from an espoused virgin,
the angelic Annunciation, and taking flesh from a woman never collapses into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem vitaChristi_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalVitaChristiTaxonomy.modalis.conveniens (sectioOf .III_q29_a1 = .desponsatioMatris) ∧
     ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q29_a1 = .desponsatioMatris) ∧
     canonicalVitaChristiTaxonomy.modalis.possibile (sectioOf .III_q29_a1 = .desponsatioMatris)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl⟩

/--
Exegetical and salvific-historical non-collapse (`ST III, q. 29, a. 1; q. 30, a. 1; q. 31, a. 4`):
from `conveniens_non_est_necessariumAbsolute`, there exists a modal frame `M` in which a fitting
salvific disposition holds (`M.conveniens p`) and is genuinely possible (`M.possibile p`),
yet is not absolutely necessary (`¬ M.necessariumAbsolute p`).
-/
theorem ingressus_christi_conveniens_non_necessarium_absolute :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`III.q27.a1` .. `III.q31.a8`) -/

/--
@provenance st_id="III.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Sanctificatio", "Gratia", "Conveniens", "MaterDei", "NativitasExUtero"]
@english_summary "In III.q27.a1, although Scripture does not explicitly record the Blessed Virgin's sanctification in the womb, it is reasonably inferred from the Church's feast of her Nativity and her fittingness as Mother of God, ranking above Jeremiah and John the Baptist."
-/
structure SanctificatioInUteroSpec where
  sectionTag         : SectioIngressusChristi
  liturgicalWitness  : Bool
  inferredByReason   : Bool
  higherThanProphets : Bool

def q27_a1_spec : SanctificatioInUteroSpec where
  sectionTag         := sectioOf .III_q27_a1
  liturgicalWitness  := true
  inferredByReason   := true
  higherThanProphets := true

theorem q27_a1_sanctificatio_ante_nativitatem :
    q27_a1_spec.sectionTag = .sanctificatioVirginis ∧
    q27_a1_spec.liturgicalWitness = true ∧
    q27_a1_spec.inferredByReason = true ∧
    q27_a1_spec.higherThanProphets = true ∧
    (recordOf .III_q27_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q27_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q27.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Animatio", "Gratia", "PeccatumOriginale", "RedemptioUniversalis", "AnimaRationalis"]
@english_summary "In III.q27.a2, Aquinas argues from his 13th-century premise of sanctificatio post animationem that Mary's sanctification could not precede animation because only a rational creature is the subject of grace, and prior to animation she could not have contracted original sin whose cleansing belongs universally to Christ's redemption. Historical-dogmatic bridge note: the subsequent Magisterial definition of the Immaculate Conception (Ineffabilis Deus, 1854; CCC 490-492) teaches that Mary was preserved immune from all stain of original sin from the very first instant of her conception by singular prevenient grace in view of the foreseen merits of Christ's universal redemption."
-/
structure SanctificatioPostAnimationemSpec where
  beforeAnimation        : Bool
  requiresRationalSoul   : Bool
  preservesUniversalRedemption : Bool

def q27_a2_spec : SanctificatioPostAnimationemSpec where
  beforeAnimation              := false
  requiresRationalSoul         := true
  preservesUniversalRedemption := true

theorem q27_a2_sanctificatio_post_animationem :
    q27_a2_spec.beforeAnimation = false ∧
    q27_a2_spec.requiresRationalSoul = true ∧
    q27_a2_spec.preservesUniversalRedemption = true ∧
    (recordOf .III_q27_a2).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q27_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q27.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["FomesPeccati", "Ligatio", "Extinctio", "Gratia", "Virtus", "SpiritusSanctus"]
@english_summary "In III.q27.a3, the fomes of sin was not totally removed in Mary's first sanctification as to its essence, but was bound by abundant sanctifying grace and divine providence, and was afterward wholly extinguished when she conceived the Son of God."
-/
structure FomesPeccatiSpec where
  stageToStatus : GradusPlenitudinisGratiae → StatusFomitis

def q27_a3_spec : FomesPeccatiSpec where
  stageToStatus := canonicalVitaChristiTaxonomy.fomesInStage

theorem q27_a3_fomes_ligatus_deinde_extinctus :
    q27_a3_spec.stageToStatus .sanctificatioInUtero = .ligatusPerAbundantiamGratiae ∧
    q27_a3_spec.stageToStatus .conceptioFiliiDei = .totaliterExtinctusInConceptione ∧
    q27_a3_spec.stageToStatus .sanctificatioInUtero ≠ q27_a3_spec.stageToStatus .conceptioFiliiDei ∧
    (recordOf .III_q27_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q27_a3) = true :=
  ⟨rfl, rfl, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q27.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PeccatumActuale", "PeccatumVeniale", "Electio", "Gratia", "Providentia"]
@english_summary "In III.q27.a4, God so prepares those whom He elects for a sacred office that they become fit; hence the Blessed Virgin received such fullness of grace as to be preserved free from every actual sin, both mortal and venial."
-/
structure ImmunitasAPeccatoSpec where
  freeFromMortalSin : Bool
  freeFromVenialSin : Bool
  bySpecialPrivilege : Bool

def q27_a4_spec : ImmunitasAPeccatoSpec where
  freeFromMortalSin  := true
  freeFromVenialSin  := true
  bySpecialPrivilege := true

theorem q27_a4_immunitas_ab_omni_peccato_actuali :
    q27_a4_spec.freeFromMortalSin = true ∧
    q27_a4_spec.freeFromVenialSin = true ∧
    q27_a4_spec.bySpecialPrivilege = true ∧
    (recordOf .III_q27_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q27_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q27.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PlenitudoGratiae", "Gratia", "Principium", "Virtus", "Gloria"]
@english_summary "In III.q27.a5, the nearer a creature approaches the principle of grace, the more fully it receives grace; thus Mary's grace grew across three stages—sanctification in the womb, conception of Christ, and beatific glory—to an unmatched creaturely fullness."
-/
structure PlenitudoGratiaeSpec where
  stages               : List GradusPlenitudinisGratiae
  firstStage           : GradusPlenitudinisGratiae
  secondStage          : GradusPlenitudinisGratiae
  thirdStage           : GradusPlenitudinisGratiae
  exceedsAllPureCreatures : Bool

def q27_a5_spec : PlenitudoGratiaeSpec where
  stages                  := canonicalVitaChristiTaxonomy.graceStages
  firstStage              := .sanctificatioInUtero
  secondStage             := .conceptioFiliiDei
  thirdStage              := .glorificatioInPatria
  exceedsAllPureCreatures := true

theorem q27_a5_triplex_plenitudo_gratiae :
    q27_a5_spec.stages.length = 3 ∧
    q27_a5_spec.firstStage ≠ q27_a5_spec.secondStage ∧
    q27_a5_spec.secondStage ≠ q27_a5_spec.thirdStage ∧
    q27_a5_spec.exceedsAllPureCreatures = true ∧
    allObjectionsCovered (recordOf .III_q27_a5) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q27.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Proprium", "Sanctificatio", "Gratia", "Ieremias", "IoannesBaptista", "Privilegium"]
@english_summary "In III.q27.a6, sanctification in the womb was granted to Jeremiah and John the Baptist as prophetic figures of Christ, so it was not unique to Mary simpliciter; yet she alone received freedom from even venial sin and the fullness of grace."
-/
structure ComparatioSanctificatorumSpec where
  sharedWithJeremiahAndJohn : Bool
  uniqueFreedomFromVenial   : Bool

def q27_a6_spec : ComparatioSanctificatorumSpec where
  sharedWithJeremiahAndJohn := true
  uniqueFreedomFromVenial   := true

theorem q27_a6_privilegium_post_christum :
    q27_a6_spec.sharedWithJeremiahAndJohn = true ∧
    q27_a6_spec.uniqueFreedomFromVenial = true ∧
    (recordOf .III_q27_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q27_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q28.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virginitas", "Conceptio", "SpiritusSanctus", "SineSemineVirili", "Conveniens", "Regeneratio"]
@english_summary "In III.q28.a1, we must confess simply that Christ's Mother was a virgin in conceiving Him without male seed by the power of the Holy Ghost, fitting the Father's sole paternity, the Word's eternal birth, Christ's sinlessness, and our spiritual rebirth."
-/
structure VirginitasInConcipiendoSpec where
  scope               : TempusVirginitatis
  reasonsOfFittingness : Nat
  confessedSimpliciter : Bool

def q28_a1_spec : VirginitasInConcipiendoSpec where
  scope                := .inConcipiendo
  reasonsOfFittingness := 4
  confessedSimpliciter := true

theorem q28_a1_virgo_in_concipiendo :
    q28_a1_spec.scope ∈ canonicalVitaChristiTaxonomy.virginityScopes ∧
    q28_a1_spec.reasonsOfFittingness = 4 ∧
    q28_a1_spec.confessedSimpliciter = true ∧
    (recordOf .III_q28_a1).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q28_a1) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q28.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virginitas", "Partus", "Integritas", "Miraculum", "ClausoUtero"]
@english_summary "In III.q28.a2, without any doubt Mary remained a virgin in giving birth: He who came to heal corruption could not destroy His Mother's virginal integrity, entering the world miraculously through the closed womb without pain or injury."
-/
structure VirginitasInPartuSpec where
  scope           : TempusVirginitatis
  healsCorruption : Bool
  miraculousBirth : Bool

def q28_a2_spec : VirginitasInPartuSpec where
  scope           := .inPartu
  healsCorruption := true
  miraculousBirth := true

theorem q28_a2_virgo_in_partu :
    q28_a2_spec.scope ∈ canonicalVitaChristiTaxonomy.virginityScopes ∧
    q28_a2_spec.healsCorruption = true ∧
    q28_a2_spec.miraculousBirth = true ∧
    (recordOf .III_q28_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q28_a2) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q28.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VirginitasPerpetua", "PostPartum", "Primogenitus", "FratresDomini", "Helvidius"]
@english_summary "In III.q28.a3, rejecting the error of Helvidius, Aquinas shows Mary remained a virgin after Christ's birth for Christ's perfection, the Spirit's sanctuary, Mary's sanctity, and Joseph's reverence, while explaining Scriptural idioms like 'firstborn' and 'brethren of the Lord'."
-/
structure VirginitasPostPartumSpec where
  scope               : TempusVirginitatis
  fourFittingReasons  : Nat
  scripturalIdiomsResolved : Bool

def q28_a3_spec : VirginitasPostPartumSpec where
  scope                    := .postPartum
  fourFittingReasons       := 4
  scripturalIdiomsResolved := true

theorem q28_a3_virgo_post_partum :
    q28_a3_spec.scope ∈ canonicalVitaChristiTaxonomy.virginityScopes ∧
    q28_a3_spec.fourFittingReasons = 4 ∧
    q28_a3_spec.scripturalIdiomsResolved = true ∧
    (recordOf .III_q28_a3).numObjections = 6 ∧
    allObjectionsCovered (recordOf .III_q28_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q28.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VotumVirginitatis", "Consensus", "Desponsatio", "Exemplum", "Virtus"]
@english_summary "In III.q28.a4, to make virginity meritorious by vow, Mary first vowed virginity conditionally on God's will before her espousal, and after being espoused to Joseph she bound herself together with him by an absolute vow of continence."
-/
structure VotumVirginitatisSpec where
  beforeEspousal : ModusVotiVirginitatis
  afterEspousal  : ModusVotiVirginitatis

def q28_a4_spec : VotumVirginitatisSpec where
  beforeEspousal := .subCondicioneDiviniPlacitiAnteDesponsationem
  afterEspousal  := .absoluteCumConsensusIosephPostDesponsationem

theorem q28_a4_duplex_modus_voti :
    q28_a4_spec.beforeEspousal ≠ q28_a4_spec.afterEspousal ∧
    q28_a4_spec.beforeEspousal = .subCondicioneDiviniPlacitiAnteDesponsationem ∧
    q28_a4_spec.afterEspousal = .absoluteCumConsensusIosephPostDesponsationem ∧
    (recordOf .III_q28_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q28_a4) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q29.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Desponsatio", "Conveniens", "Fides", "Genealogia", "Daemon", "Virtus"]
@english_summary "In III.q29.a1, it was fitting that Christ be born of an espoused virgin for three sets of reasons: on Christ's part (honor, Davidic genealogy, shelter from Herod, Joseph's care), on Mary's part (reputation and service), and on our part (credible witness and sanctifying both marriage and virginity)."
-/
structure DesponsatioConvenientiaSpec where
  sectionTag         : SectioIngressusChristi
  beneficiaryParties : Nat
  isConvenientNotAbs : Bool

def q29_a1_spec : DesponsatioConvenientiaSpec where
  sectionTag         := sectioOf .III_q29_a1
  beneficiaryParties := 3
  isConvenientNotAbs := true

theorem q29_a1_desponsatio_ex_convenientia :
    q29_a1_spec.sectionTag = .desponsatioMatris ∧
    q29_a1_spec.beneficiaryParties = 3 ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q29_a1_spec.isConvenientNotAbs = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q29_a1_spec.isConvenientNotAbs = true) ∧
    (recordOf .III_q29_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q29_a1) = true :=
  ⟨rfl, rfl, rfl, id, rfl, rfl⟩

/--
@provenance st_id="III.q29.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VerumMatrimonium", "Consensus", "Proles", "Fides", "Sacramentum", "IndivisibilisConiunctio"]
@english_summary "In III.q29.a2, the marriage between Mary and Joseph was completely true in its first perfection (form by indivisible union of wills and consent, without carnal consummation) and in its second perfection (realizing all three goods: offspring in Christ, fidelity, and sacrament)."
-/
structure VerumMatrimoniumSpec where
  goodsRealized      : List BonumMatrimonii
  trueByConsent      : Bool
  carnalConsummation : Bool

def q29_a2_spec : VerumMatrimoniumSpec where
  goodsRealized      := canonicalVitaChristiTaxonomy.marriageGoods
  trueByConsent      := true
  carnalConsummation := false

theorem q29_a2_verum_matrimonium_sine_commixtione :
    q29_a2_spec.goodsRealized.length = 3 ∧
    .proles ∈ q29_a2_spec.goodsRealized ∧
    .fides ∈ q29_a2_spec.goodsRealized ∧
    .sacramentum ∈ q29_a2_spec.goodsRealized ∧
    q29_a2_spec.trueByConsent = true ∧
    q29_a2_spec.carnalConsummation = false ∧
    allObjectionsCovered (recordOf .III_q29_a2) = true :=
  ⟨rfl, by decide, by decide, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q30.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Annuntiatio", "Consensus", "NaturaHumana", "DesponsatioSpiritualis", "Conveniens"]
@english_summary "In III.q30.a1, it was fitting to announce the Incarnation to Mary beforehand so her mind might conceive Christ by faith before her womb, so she could give voluntary consent in the name of all human nature, and to signify the spiritual marriage of the Son of God with human nature."
-/
structure AnnuntiatioConveniensSpec where
  sectionTag         : SectioIngressusChristi
  mindBeforeBody     : Bool
  universalConsent   : Bool
  fourFittingReasons : Nat

def q30_a1_spec : AnnuntiatioConveniensSpec where
  sectionTag         := sectioOf .III_q30_a1
  mindBeforeBody     := true
  universalConsent   := true
  fourFittingReasons := 4

theorem q30_a1_annuntiatio_propter_consensum :
    q30_a1_spec.sectionTag = .annuntiatioVirginis ∧
    q30_a1_spec.mindBeforeBody = true ∧
    q30_a1_spec.universalConsent = true ∧
    q30_a1_spec.fourFittingReasons = 4 ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q30_a1_spec.universalConsent = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q30_a1_spec.universalConsent = true) ∧
    allObjectionsCovered (recordOf .III_q30_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q30.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Angelus", "Gabriel", "OrdoDivinus", "Reparatio", "Illuminatio"]
@english_summary "In III.q30.a2, it was fitting that an angel (Gabriel, 'Strength of God') make the Annunciation to maintain the hierarchical order of divine illumination through angels, to repair the angel-mediated fall of Eve, and to manifest the Virgin's high dignity."
-/
structure AnnuntiatioPerAngelumSpec where
  messengerName        : String
  hierarchicalOrder    : Bool
  antithesisToSerpent  : Bool

def q30_a2_spec : AnnuntiatioPerAngelumSpec where
  messengerName       := "Gabriel"
  hierarchicalOrder   := true
  antithesisToSerpent := true

theorem q30_a2_missio_gabrielis :
    q30_a2_spec.messengerName = "Gabriel" ∧
    q30_a2_spec.hierarchicalOrder = true ∧
    q30_a2_spec.antithesisToSerpent = true ∧
    (recordOf .III_q30_a2).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q30_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q30.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VisioCorporalis", "CorpusAssumptum", "VerbumInvisibile", "Certitudo", "Sensus"]
@english_summary "In III.q30.a3, Gabriel appeared to the Blessed Virgin in a bodily vision so that the announcement of the invisible God assuming visible flesh might correspond to the mystery itself, give sensory certainty beyond imagination, and preserve humility by appearing in human guise."
-/
structure VisioCorporalisAngeliSpec where
  bodilyVision           : Bool
  congruentWithIncarnation : Bool
  greaterCertitude       : Bool

def q30_a3_spec : VisioCorporalisAngeliSpec where
  bodilyVision             := true
  congruentWithIncarnation := true
  greaterCertitude         := true

theorem q30_a3_visio_corporalis_angeli :
    q30_a3_spec.bodilyVision = true ∧
    q30_a3_spec.congruentWithIncarnation = true ∧
    q30_a3_spec.greaterCertitude = true ∧
    (recordOf .III_q30_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q30_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q30.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OrdoAnnuntiationis", "Salutatio", "Instructio", "Consensus", "Obedientia"]
@english_summary "In III.q30.a4, the Annunciation proceeded in becoming rhetorical and spiritual order: first greeting Mary to render her attentive and reverent, then instructing her concerning the mystery and virginal mode of conception, and finally receiving her obedient consent."
-/
structure OrdoAnnuntiationisSpec where
  steps          : List GradusAnnuntiationis
  firstStep      : GradusAnnuntiationis
  middleStep     : GradusAnnuntiationis
  finalStep      : GradusAnnuntiationis

def q30_a4_spec : OrdoAnnuntiationisSpec where
  steps      := canonicalVitaChristiTaxonomy.annunciationOrder
  firstStep  := .salutatioAdAttentionem
  middleStep := .instructioDeMysterio
  finalStep  := .consensusPerObedientiam

theorem q30_a4_ordo_triplex_annuntiationis :
    q30_a4_spec.steps.length = 3 ∧
    q30_a4_spec.firstStep ≠ q30_a4_spec.middleStep ∧
    q30_a4_spec.middleStep ≠ q30_a4_spec.finalStep ∧
    (recordOf .III_q30_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q30_a4) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q31.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CaroChristi", "Adam", "NaturaHumana", "Redemptio", "Principium"]
@english_summary "In III.q31.a1, Christ assumed human nature specifically from Adam's stock so that the very same nature that sinned and fell in Adam might satisfy and be restored in Christ, sharing Adam's lineage without inheriting Adam's guilt."
-/
structure CaroAbAdamSpec where
  sectionTag         : SectioIngressusChristi
  sameNatureRestored : Bool
  freeFromAdamGuilt  : Bool

def q31_a1_spec : CaroAbAdamSpec where
  sectionTag         := sectioOf .III_q31_a1
  sameNatureRestored := true
  freeFromAdamGuilt  := true

theorem q31_a1_caro_christi_ab_adam :
    q31_a1_spec.sectionTag = .materiaEtGenealogia ∧
    q31_a1_spec.sameNatureRestored = true ∧
    q31_a1_spec.freeFromAdamGuilt = true ∧
    (recordOf .III_q31_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q31_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q31.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SemenDavid", "Abraham", "Promissio", "RexEtSacerdos", "Fides"]
@english_summary "In III.q31.a2, Christ is specially called the son of Abraham and of David because to them were given the solemn divine promises of universal blessing in Christ and eternal royal-priestly dominion, exemplifying both faith and victorious charity."
-/
structure SemenDavidEtAbrahaeSpec where
  promisedToAbraham  : Bool
  promisedToDavid    : Bool
  royalAndPriestly   : Bool

def q31_a2_spec : SemenDavidEtAbrahaeSpec where
  promisedToAbraham := true
  promisedToDavid   := true
  royalAndPriestly  := true

theorem q31_a2_caro_de_semine_david :
    q31_a2_spec.promisedToAbraham = true ∧
    q31_a2_spec.promisedToDavid = true ∧
    q31_a2_spec.royalAndPriestly = true ∧
    (recordOf .III_q31_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q31_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q31.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["GenealogiaChristi", "Matthaeus", "Lucas", "LexLeviratus", "Historia"]
@english_summary "In III.q31.a3, Matthew's descending genealogy presents Christ's royal dignity through Joseph's legal line from Abraham and David, while Luke's ascending genealogy through Nathan traces His priestly and universal Adamic humanity, reconciling apparent discrepancies via legal vs. natural fatherhood."
-/
structure GenealogiaEvangelicaSpec where
  matthewLine : GenealogiaEvangelica
  lukeLine    : GenealogiaEvangelica
  harmonized  : Bool

def q31_a3_spec : GenealogiaEvangelicaSpec where
  matthewLine := .matthaeusDescendensRegalis
  lukeLine    := .lucasAscendensSacerdotalis
  harmonized  := true

theorem q31_a3_harmonia_genealogiarum :
    q31_a3_spec.matthewLine ≠ q31_a3_spec.lukeLine ∧
    q31_a3_spec.harmonized = true ∧
    (recordOf .III_q31_a3).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q31_a3) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NasciDeFemina", "Conveniens", "QuattuorModi", "NobilitasSexus"]
@english_summary "In III.q31.a4, though the Son of God could have formed flesh otherwise, it was fitting that He be born of a woman to ennoble both sexes and complete the fourfold divine pattern of human formation: Adam without either sex, Eve from man alone, ordinary humanity from both, and Christ from woman alone."
-/
structure QuattuorModiFormationisSpec where
  allFourModes : List ModusProductionisHominis
  christMode   : ModusProductionisHominis

def q31_a4_spec : QuattuorModiFormationisSpec where
  allFourModes := canonicalVitaChristiTaxonomy.fourProductionModes
  christMode   := .deFeminaSineViro_Christus

theorem q31_a4_quattuor_modi_et_nativitas_de_femina :
    q31_a4_spec.allFourModes.length = 4 ∧
    q31_a4_spec.christMode ∈ q31_a4_spec.allFourModes ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q31_a4_spec.christMode = .deFeminaSineViro_Christus) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q31_a4_spec.christMode = .deFeminaSineViro_Christus) ∧
    allObjectionsCovered (recordOf .III_q31_a4) = true :=
  ⟨rfl, by decide, rfl, id, rfl⟩

/--
@provenance st_id="III.q31.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PurissimiSanguines", "MateriaConceptionis", "SpiritusSanctus", "VirtusActiva", "PrincipiumPassivum"]
@english_summary "In III.q31.a5, Christ's body was formed miraculously by the active power of the Holy Ghost from the Virgin's purest blood, which supplied the natural passive material principle prepared for conception without the impurity of concupiscent seed."
-/
structure PurissimiSanguinesSpec where
  activePrincipleHolyGhost : Bool
  passiveMaterialFromMary  : Bool
  pureBloodNotConcupiscence : Bool

def q31_a5_spec : PurissimiSanguinesSpec where
  activePrincipleHolyGhost  := true
  passiveMaterialFromMary   := true
  pureBloodNotConcupiscence := true

theorem q31_a5_purissimi_sanguines_virginis :
    q31_a5_spec.activePrincipleHolyGhost = true ∧
    q31_a5_spec.passiveMaterialFromMary = true ∧
    q31_a5_spec.pureBloodNotConcupiscence = true ∧
    (recordOf .III_q31_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q31_a5) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q31.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["AliquidSignatum", "CorpulentaSubstantia", "RatioSeminalis", "PatresAntiqui"]
@english_summary "In III.q31.a6, Christ's flesh was not in Adam and the patriarchs as a distinct signate portion of matter nor according to seminal ratio (since He was conceived without male seed), but only in a broad originative sense according to corporeal substance."
-/
structure CaroInPatribusSignataSpec where
  inPatriarchsAsSignatePart : Bool
  presenceModesOfChrist      : List ModusExistentiaeInPatribus

def q31_a6_spec : CaroInPatribusSignataSpec where
  inPatriarchsAsSignatePart := false
  presenceModesOfChrist     := canonicalVitaChristiTaxonomy.presenceInPatriarchs .christus

theorem q31_a6_non_secundum_aliquid_signatum :
    q31_a6_spec.inPatriarchsAsSignatePart = false ∧
    q31_a6_spec.presenceModesOfChrist = [.secundumCorpulentamSubstantiam] ∧
    .secundumSeminalemRationem ∉ q31_a6_spec.presenceModesOfChrist ∧
    (recordOf .III_q31_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q31_a6) = true :=
  ⟨rfl, rfl, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q31.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PeccatoObnoxia", "PeccatumOriginale", "RatioSeminalis", "CorpulentaSubstantia"]
@english_summary "In III.q31.a7, although the matter from which Christ's flesh was derived existed in sinful ancestors according to corporeal substance, Christ did not contract original sin because He was not in Adam according to seminal ratio but was conceived by the Holy Ghost."
-/
structure ImmunitasCaroInPatribusSpec where
  christModes         : List ModusExistentiaeInPatribus
  christContractedSin : Bool

def q31_a7_spec : ImmunitasCaroInPatribusSpec where
  christModes         := canonicalVitaChristiTaxonomy.presenceInPatriarchs .christus
  christContractedSin := false

theorem q31_a7_caro_christi_non_obnoxia_peccato :
    q31_a7_spec.christModes = [.secundumCorpulentamSubstantiam] ∧
    q31_a7_spec.christContractedSin = false ∧
    (recordOf .III_q31_a7).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q31_a7) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q31.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Decimatio", "LumbiAbrahae", "Levi", "CorpulentaSubstantia", "RatioSeminalis", "Scriptura"]
@english_summary "In III.q31.a8 (Heb. 7:9-10), following Augustine's exegesis, Levi paid tithes in Abraham's loins because he was in Abraham according to both corporeal substance and seminal ratio, whereas Christ was in Abraham only according to corporeal substance and thus was not tithed; this article is non-bijective with DirectResp:OBJ_1."
-/
structure DecimatioInLumbisAbrahaeSpec where
  christPresence : List ModusExistentiaeInPatribus
  leviPresence   : List ModusExistentiaeInPatribus
  christTithed   : Bool
  leviTithed     : Bool

def q31_a8_spec : DecimatioInLumbisAbrahaeSpec where
  christPresence := canonicalVitaChristiTaxonomy.presenceInPatriarchs .christus
  leviPresence   := canonicalVitaChristiTaxonomy.presenceInPatriarchs .leviEtCeteriFiliiAdae
  christTithed   := false
  leviTithed     := true

theorem q31_a8_non_decimata_et_non_bijective :
    q31_a8_spec.christPresence = [.secundumCorpulentamSubstantiam] ∧
    q31_a8_spec.leviPresence = [.secundumCorpulentamSubstantiam, .secundumSeminalemRationem] ∧
    q31_a8_spec.christTithed = false ∧
    q31_a8_spec.leviTithed = true ∧
    (recordOf .III_q31_a8).isNonBijective = true ∧
    (recordOf .III_q31_a8).directRespondeoTargets = [.obj 1] ∧
    allObjectionsCovered (recordOf .III_q31_a8) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.III_Q27_Q31_VitaChristi
