import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.Structure.Types

/-!
@provenance st_id="III.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Gratia", "Lex", "Sacramentum", "Virtus", "Natura", "Iustitia", "Ratio", "Esse"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Tertia Pars, Questions 37-41 (III_Q37_Q41_VitaChristi, 26 articles): Christ's circumcision, naming as Jesus, presentation in the temple, and Mary's purification; John's baptism as preparatory without grace; Christ's baptism in the Jordan, the opening of the heavens, the real dove, and the Father's voice; Christ's common social manner of life, poverty, and legal observance; and Christ's temptation in the desert after fasting."
-/

namespace FormalSumma.Structure.Tier3.III_Q37_Q41_VitaChristi

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`III.q37`–`III.q41`) -/

/-- The 26 authentic Summa articles in `III_Q37_Q41_VitaChristi` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusVitaeChristi where
  | III_q37_a1 | III_q37_a2 | III_q37_a3 | III_q37_a4
  | III_q38_a1 | III_q38_a2 | III_q38_a3 | III_q38_a4 | III_q38_a5 | III_q38_a6
  | III_q39_a1 | III_q39_a2 | III_q39_a3 | III_q39_a4 | III_q39_a5 | III_q39_a6 | III_q39_a7 | III_q39_a8
  | III_q40_a1 | III_q40_a2 | III_q40_a3 | III_q40_a4
  | III_q41_a1 | III_q41_a2 | III_q41_a3 | III_q41_a4
  deriving DecidableEq, Repr, BEq

/-- Complete enumeration of all 26 articles in `III_Q37_Q41_VitaChristi`. -/
def allArticles : List ArticulusVitaeChristi :=
  [ .III_q37_a1, .III_q37_a2, .III_q37_a3, .III_q37_a4
  , .III_q38_a1, .III_q38_a2, .III_q38_a3, .III_q38_a4, .III_q38_a5, .III_q38_a6
  , .III_q39_a1, .III_q39_a2, .III_q39_a3, .III_q39_a4, .III_q39_a5, .III_q39_a6, .III_q39_a7, .III_q39_a8
  , .III_q40_a1, .III_q40_a2, .III_q40_a3, .III_q40_a4
  , .III_q41_a1, .III_q41_a2, .III_q41_a3, .III_q41_a4
  ]

theorem allArticles_count : allArticles.length = 26 := rfl

/-- Exact `ArticleRecord` structural metadata matching `TertiaPars` and the Disputatio packet. -/
def recordOf : ArticulusVitaeChristi → ArticleRecord
  | .III_q37_a1 =>
      { stId := "III.q37.a1", part := .III, question := 37, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q37_a2 =>
      { stId := "III.q37.a2", part := .III, question := 37, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q37_a3 =>
      { stId := "III.q37.a3", part := .III, question := 37, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q37_a4 =>
      { stId := "III.q37.a4", part := .III, question := 37, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q38_a1 =>
      { stId := "III.q38.a1", part := .III, question := 38, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q38_a2 =>
      { stId := "III.q38.a2", part := .III, question := 38, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q38_a3 =>
      { stId := "III.q38.a3", part := .III, question := 38, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q38_a4 =>
      { stId := "III.q38.a4", part := .III, question := 38, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q38_a5 =>
      { stId := "III.q38.a5", part := .III, question := 38, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q38_a6 =>
      { stId := "III.q38.a6", part := .III, question := 38, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q39_a1 =>
      { stId := "III.q39.a1", part := .III, question := 39, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q39_a2 =>
      { stId := "III.q39.a2", part := .III, question := 39, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q39_a3 =>
      { stId := "III.q39.a3", part := .III, question := 39, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 1, .obj 2, .obj 3, .obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q39_a4 =>
      { stId := "III.q39.a4", part := .III, question := 39, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q39_a5 =>
      { stId := "III.q39.a5", part := .III, question := 39, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := true }
  | .III_q39_a6 =>
      { stId := "III.q39.a6", part := .III, question := 39, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q39_a7 =>
      { stId := "III.q39.a7", part := .III, question := 39, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q39_a8 =>
      { stId := "III.q39.a8", part := .III, question := 39, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q40_a1 =>
      { stId := "III.q40.a1", part := .III, question := 40, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q40_a2 =>
      { stId := "III.q40.a2", part := .III, question := 40, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩, ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q40_a3 =>
      { stId := "III.q40.a3", part := .III, question := 40, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q40_a4 =>
      { stId := "III.q40.a4", part := .III, question := 40, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q41_a1 =>
      { stId := "III.q41.a1", part := .III, question := 41, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q41_a2 =>
      { stId := "III.q41.a2", part := .III, question := 41, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q41_a3 =>
      { stId := "III.q41.a3", part := .III, question := 41, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q41_a4 =>
      { stId := "III.q41.a4", part := .III, question := 41, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 7, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩, ⟨[.obj 6], .REFUTED_PREMISE⟩
          , ⟨[.obj 7], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection in all 26 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 4 articles (`III.q39.a3`, `III.q39.a8`, `III.q40.a2`, `III.q41.a2`) have non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_4 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 4 := rfl

/-- Exactly 1 article (`III.q39.a5`) in `III_Q37_Q41_VitaChristi` is flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_1 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 1 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The five thematic divisions of `III.q37`–`III.q41` concerning Christ's legal rites, baptism, conversation, and temptation. -/
inductive SectioVitaeChristi where
  | circumcisioEtLegalia
  | baptismusIoannis
  | baptismusChristi
  | modusConversationis
  | tentatioChristi
  deriving DecidableEq, Repr

/-- Mode of Christ's and Mary's submission to Mosaic legal observances (`ST III, q. 37, a. 1, 3, 4; q. 40, a. 4`). -/
inductive ModusObservantiaeLegalis where
  | voluntariaHumilitasNonDebitum
  | praefiguratioEtTerminatioLegis
  deriving DecidableEq, Repr

/-- Structural comparison between John's preparatory baptism and Christ's sacramental baptism (`ST III, q. 38`). -/
inductive OrdoBaptismi where
  | baptismusIoannisPraeparatorius
  | baptismusChristiSacramentalis
  deriving DecidableEq, Repr

/-- Efficacy status of a baptismal rite with respect to sanctifying grace (`ST III, q. 38, a. 2–3, 6`). -/
inductive VirtusGratiaeInBaptismo where
  | aDeoSineGratiaInPraeparatione
  | aDeoCumGratiaPerPassionemChristi
  deriving DecidableEq, Repr

/-- The fourfold Trinitarian and cosmic signs manifested at Christ's baptism in the Jordan (`ST III, q. 39, a. 5–8`). -/
inductive SignumTheophaniae where
  | aperturaCaelorum
  | descensusSpiritusInColumbaVera
  | voxPatrisTestimonium
  | lavatioInIordane
  deriving DecidableEq, Repr

/-- Characteristics of Christ's public conversation among human beings (`ST III, q. 40, a. 1–4`). -/
inductive NotaConversationisChristi where
  | vitaCommunisInterHomines
  | victusEtVestitusCommunis
  | paupertasVoluntaria
  | observantiaLegisMosaicae
  deriving DecidableEq, Repr

/-- Canonical threefold order of the devil's temptations in the desert (`ST III, q. 41, a. 4`). -/
inductive GradusTentationis where
  | gula_lapidesInPanes
  | inanisGloria_pinnaculumTempli
  | avaritiaEtSuperbia_regnaMundi
  deriving DecidableEq, Repr

/-- Assignment of each article to its thematic division in `III.q37`–`III.q41`. -/
def sectioOf : ArticulusVitaeChristi → SectioVitaeChristi
  | .III_q37_a1 | .III_q37_a2 | .III_q37_a3 | .III_q37_a4 => .circumcisioEtLegalia
  | .III_q38_a1 | .III_q38_a2 | .III_q38_a3 | .III_q38_a4 | .III_q38_a5 | .III_q38_a6 => .baptismusIoannis
  | .III_q39_a1 | .III_q39_a2 | .III_q39_a3 | .III_q39_a4
  | .III_q39_a5 | .III_q39_a6 | .III_q39_a7 | .III_q39_a8 => .baptismusChristi
  | .III_q40_a1 | .III_q40_a2 | .III_q40_a3 | .III_q40_a4 => .modusConversationis
  | .III_q41_a1 | .III_q41_a2 | .III_q41_a3 | .III_q41_a4 => .tentatioChristi

/-- Exegetical/historical taxonomy structure organizing all doctrinal and structural invariants of `III_Q37_Q41_VitaChristi`. -/
structure VitaChristiPublicaTaxonomy where
  articles                     : List ArticulusVitaeChristi
  record                       : ArticulusVitaeChristi → ArticleRecord
  sectionOf                    : ArticulusVitaeChristi → SectioVitaeChristi
  allCovered                   : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                 : ∀ a, (record a).authorship = .AUTHENTIC_ST
  nonBijectiveSet              : ∀ a, (record a).isNonBijective = true ↔
                                 (a = .III_q39_a3 ∨ a = .III_q39_a8 ∨ a = .III_q40_a2 ∨ a = .III_q41_a2)
  physCosmologyOnlyQ39A5       : ∀ a, (record a).requiresPhysCosmology = true ↔ a = .III_q39_a5
  baptismVirtue                : OrdoBaptismi → VirtusGratiaeInBaptismo
  johnWithoutGrace             : baptismVirtue .baptismusIoannisPraeparatorius = .aDeoSineGratiaInPraeparatione
  christConfersGrace           : baptismVirtue .baptismusChristiSacramentalis = .aDeoCumGratiaPerPassionemChristi
  theophanySigns               : List SignumTheophaniae
  fourTheophanySigns           : theophanySigns.length = 4
  conversationMarks            : List NotaConversationisChristi
  fourConversationMarks        : conversationMarks.length = 4
  temptationSequence           : List GradusTentationis
  threefoldTemptationOrder     : temptationSequence.length = 3
  modalis                      : OrdoModalis
  salvificOrderContingent      : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `VitaChristiPublicaTaxonomy` grounded in `ST III, q. 37`–`q. 41`. -/
def canonicalVitaChristiPublicaTaxonomy : VitaChristiPublicaTaxonomy where
  articles := allArticles
  record := recordOf
  sectionOf := sectioOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  nonBijectiveSet := by
    intro a
    cases a <;> simp [recordOf]
  physCosmologyOnlyQ39A5 := by
    intro a
    cases a <;> simp [recordOf]
  baptismVirtue := fun
    | .baptismusIoannisPraeparatorius => .aDeoSineGratiaInPraeparatione
    | .baptismusChristiSacramentalis => .aDeoCumGratiaPerPassionemChristi
  johnWithoutGrace := rfl
  christConfersGrace := rfl
  theophanySigns :=
    [ .lavatioInIordane
    , .aperturaCaelorum
    , .descensusSpiritusInColumbaVera
    , .voxPatrisTestimonium ]
  fourTheophanySigns := rfl
  conversationMarks :=
    [ .vitaCommunisInterHomines
    , .victusEtVestitusCommunis
    , .paupertasVoluntaria
    , .observantiaLegisMosaicae ]
  fourConversationMarks := rfl
  temptationSequence :=
    [ .gula_lapidesInPanes
    , .inanisGloria_pinnaculumTempli
    , .avaritiaEtSuperbia_regnaMundi ]
  threefoldTemptationOrder := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  salvificOrderContingent := by
    refine ⟨sectioOf .III_q39_a1 = .baptismusChristi, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `III_Q37_Q41_VitaChristi` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the order of redemptive fittingness (`conveniens`) governing Christ's circumcision and legal observance,
John's preparatory baptism, Christ's Jordan baptism and theophany, His common and poor public life,
and His desert temptation does not collapse into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem vitaChristi_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalVitaChristiPublicaTaxonomy.modalis.conveniens (sectioOf .III_q39_a1 = .baptismusChristi) ∧
     ¬ canonicalVitaChristiPublicaTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q39_a1 = .baptismusChristi) ∧
     canonicalVitaChristiPublicaTaxonomy.modalis.possibile (sectioOf .III_q39_a1 = .baptismusChristi)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl⟩

/--
Salvific-historical non-collapse (`ST III, q. 37, a. 1; q. 38, a. 1; q. 39, a. 1; q. 40, a. 1; q. 41, a. 1`):
from `conveniens_non_est_necessariumAbsolute`, there exists a modal frame `M` in which a fitting
historical economy holds (`M.conveniens p`) and is genuinely possible (`M.possibile p`),
yet is not absolutely necessary (`¬ M.necessariumAbsolute p`).
-/
theorem dispensatio_vitae_christi_non_necessaria_absolute :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`III.q37.a1` .. `III.q41.a4`) -/

/--
@provenance st_id="III.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Circumcisio", "Lex", "Abraham", "VeritasCarnis", "Conveniens", "Exemplum"]
@english_summary "In III.q37.a1, Christ fittingly underwent circumcision—not out of debt of sin, but to demonstrate true human flesh from Abraham, approve the Old Law He fulfilled, remove Jewish pretext for rejecting Him, and give an example of obedience."
-/
structure CircumcisioChristiSpec where
  sectionTag         : SectioVitaeChristi
  observanceMode     : ModusObservantiaeLegalis
  boundBySinDebt     : Bool
  reasonsOfFittingness : Nat

def q37_a1_spec : CircumcisioChristiSpec where
  sectionTag           := sectioOf .III_q37_a1
  observanceMode       := .voluntariaHumilitasNonDebitum
  boundBySinDebt       := false
  reasonsOfFittingness := 7

theorem q37_a1_circumcisio_ex_convenientia :
    q37_a1_spec.sectionTag = .circumcisioEtLegalia ∧
    q37_a1_spec.observanceMode = .voluntariaHumilitasNonDebitum ∧
    q37_a1_spec.boundBySinDebt = false ∧
    q37_a1_spec.reasonsOfFittingness = 7 ∧
    (recordOf .III_q37_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q37_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q37.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NomenIesus", "Salvator", "Natura", "Ratio", "Angelus", "ImpositioNominis"]
@english_summary "In III.q37.a2, a name should correspond to a thing's nature and office; thus the name Jesus ('Savior') was fittingly given to Christ by divine revelation through the angel and imposed on the day of His circumcision."
-/
structure ImpositioNominisSpec where
  imposedName          : String
  answersToNature      : Bool
  namedAtCircumcision  : Bool

def q37_a2_spec : ImpositioNominisSpec where
  imposedName         := "Iesus"
  answersToNature     := true
  namedAtCircumcision := true

theorem q37_a2_nomen_iesus_conveniens :
    q37_a2_spec.imposedName = "Iesus" ∧
    q37_a2_spec.answersToNature = true ∧
    q37_a2_spec.namedAtCircumcision = true ∧
    (recordOf .III_q37_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q37_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q37.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Oblatio", "Templum", "Primogenitus", "Lex", "Redemptio", "Humilitas"]
@english_summary "In III.q37.a3, Christ wished to be presented in the temple as the Firstborn according to the Law in order to silence Jewish calumnies, offer His humanity to the Father as the true priest and victim, and avoid imposing burdens He was exempt from except by humility."
-/
structure OblatioInTemploSpec where
  observanceMode       : ModusObservantiaeLegalis
  presentedAsFirstborn : Bool
  silencesCalumny      : Bool

def q37_a3_spec : OblatioInTemploSpec where
  observanceMode       := .praefiguratioEtTerminatioLegis
  presentedAsFirstborn := true
  silencesCalumny      := true

theorem q37_a3_oblatio_christi_in_templo :
    q37_a3_spec.observanceMode = .praefiguratioEtTerminatioLegis ∧
    q37_a3_spec.presentedAsFirstborn = true ∧
    q37_a3_spec.silencesCalumny = true ∧
    (recordOf .III_q37_a3).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q37_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q37.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PurgatioMatris", "Gratia", "Exemplum", "Humilitas", "Lex", "Virginitas"]
@english_summary "In III.q37.a4, although the Virgin Mother contracted no legal uncleanness in her virginal conception and birth, she fittingly submitted to the rite of purification in the temple for humility, obedience to the Law, and the avoidance of scandal."
-/
structure PurgatioMatrisSpec where
  subjectToLegalImpurity : Bool
  submittedForHumility   : Bool
  avoidsScandal          : Bool

def q37_a4_spec : PurgatioMatrisSpec where
  subjectToLegalImpurity := false
  submittedForHumility   := true
  avoidsScandal          := true

theorem q37_a4_purgatio_matris_ex_humilitate :
    q37_a4_spec.subjectToLegalImpurity = false ∧
    q37_a4_spec.submittedForHumility = true ∧
    q37_a4_spec.avoidsScandal = true ∧
    (recordOf .III_q37_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q37_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q38.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["BaptismusIoannis", "Praeparatio", "Paenitentia", "Conveniens", "Sacramentum"]
@english_summary "In III.q38.a1, it was fitting for John to baptize for four reasons: to baptize Christ, to accustom men to baptism, to prepare souls by penance for Christ's baptism of grace, and to manifest Christ."
-/
structure BaptismusIoannisConveniensSpec where
  sectionTag         : SectioVitaeChristi
  baptismOrder       : OrdoBaptismi
  fourFittingReasons : Nat

def q38_a1_spec : BaptismusIoannisConveniensSpec where
  sectionTag         := sectioOf .III_q38_a1
  baptismOrder       := .baptismusIoannisPraeparatorius
  fourFittingReasons := 4

theorem q38_a1_baptismus_ioannis_conveniens :
    q38_a1_spec.sectionTag = .baptismusIoannis ∧
    q38_a1_spec.baptismOrder = .baptismusIoannisPraeparatorius ∧
    q38_a1_spec.fourFittingReasons = 4 ∧
    canonicalVitaChristiPublicaTaxonomy.modalis.conveniens (q38_a1_spec.baptismOrder = .baptismusIoannisPraeparatorius) ∧
    ¬ canonicalVitaChristiPublicaTaxonomy.modalis.necessariumAbsolute (q38_a1_spec.baptismOrder = .baptismusIoannisPraeparatorius) ∧
    allObjectionsCovered (recordOf .III_q38_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q38.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["BaptismusIoannis", "AuctoritasDivina", "Substantia", "Sacramentum", "Deus"]
@english_summary "In III.q38.a2, John's baptism may be considered in its substance (a corporeal washing) and in its signification/institution (from God, by whose interior inspiration and mission John baptized)."
-/
structure OrigoBaptismiIoannisSpec where
  baptismOrder     : OrdoBaptismi
  institutedByGod  : Bool
  corporalWashing  : Bool

def q38_a2_spec : OrigoBaptismiIoannisSpec where
  baptismOrder    := .baptismusIoannisPraeparatorius
  institutedByGod := true
  corporalWashing := true

theorem q38_a2_baptismus_ioannis_a_deo :
    q38_a2_spec.baptismOrder = .baptismusIoannisPraeparatorius ∧
    q38_a2_spec.institutedByGod = true ∧
    q38_a2_spec.corporalWashing = true ∧
    (recordOf .III_q38_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q38_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q38.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "BaptismusIoannis", "Dispositio", "Paenitentia", "Sacramentum"]
@english_summary "In III.q38.a3, the whole preparation of John's baptism was ordered to Christ's baptism; hence John's baptism did not confer sanctifying grace itself, but only disposed recipients by inducing penance and faith in the coming Savior."
-/
structure GratiaInBaptismoIoannisSpec where
  virtueStatus      : VirtusGratiaeInBaptismo
  disposesByPenance : Bool

def q38_a3_spec : GratiaInBaptismoIoannisSpec where
  virtueStatus      := canonicalVitaChristiPublicaTaxonomy.baptismVirtue .baptismusIoannisPraeparatorius
  disposesByPenance := true

theorem q38_a3_non_contulit_gratiam :
    q38_a3_spec.virtueStatus = .aDeoSineGratiaInPraeparatione ∧
    q38_a3_spec.virtueStatus ≠ canonicalVitaChristiPublicaTaxonomy.baptismVirtue .baptismusChristiSacramentalis ∧
    q38_a3_spec.disposesByPenance = true ∧
    (recordOf .III_q38_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q38_a3) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q38.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["BaptismusIoannis", "Praeparatio", "Multitudo", "Testimonium", "Paenitentia"]
@english_summary "In III.q38.a4, others besides Christ rightly received John's baptism for two reasons: so that John's ministry would prepare a wider people for Christ, and so that others might witness Christ's humility and the Father's testimony."
-/
structure SubiectiBaptismiIoannisSpec where
  christAlone      : Bool
  preparesPeople   : Bool
  twoFittingReasons : Nat

def q38_a4_spec : SubiectiBaptismiIoannisSpec where
  christAlone       := false
  preparesPeople    := true
  twoFittingReasons := 2

theorem q38_a4_non_solus_christus_baptizatus :
    q38_a4_spec.christAlone = false ∧
    q38_a4_spec.preparesPeople = true ∧
    q38_a4_spec.twoFittingReasons = 2 ∧
    (recordOf .III_q38_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q38_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q38.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Cessatio", "BaptismusIoannis", "PassioChristi", "Praecursor", "Transitus"]
@english_summary "In III.q38.a5, John's baptism did not fittingly cease immediately after Christ was baptized; it continued until John's imprisonment and the full inauguration of Christ's own grace-giving baptism after the Passion."
-/
structure CessatioBaptismiIoannisSpec where
  ceasedImmediatelyAtJordan : Bool
  continuedUntilPrison      : Bool

def q38_a5_spec : CessatioBaptismiIoannisSpec where
  ceasedImmediatelyAtJordan := false
  continuedUntilPrison      := true

theorem q38_a5_non_cessavit_statim :
    q38_a5_spec.ceasedImmediatelyAtJordan = false ∧
    q38_a5_spec.continuedUntilPrison = true ∧
    (recordOf .III_q38_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q38_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q38.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["BaptismusChristi", "SpiritusSanctus", "Gratia", "Sacramentum", "Rebaptizatio"]
@english_summary "In III.q38.a6, those baptized with John's baptism still had to receive Christ's baptism (not as rebaptism, since John's rite conferred neither the Holy Spirit nor sacramental character, but as completion by the sacrament of grace)."
-/
structure BaptizandiBaptismoChristiSpec where
  ioannesVirtue     : VirtusGratiaeInBaptismo
  christusVirtue    : VirtusGratiaeInBaptismo
  requiredInChrist  : Bool

def q38_a6_spec : BaptizandiBaptismoChristiSpec where
  ioannesVirtue    := canonicalVitaChristiPublicaTaxonomy.baptismVirtue .baptismusIoannisPraeparatorius
  christusVirtue   := canonicalVitaChristiPublicaTaxonomy.baptismVirtue .baptismusChristiSacramentalis
  requiredInChrist := true

theorem q38_a6_baptizati_ioanne_baptizandi_christo :
    q38_a6_spec.ioannesVirtue = .aDeoSineGratiaInPraeparatione ∧
    q38_a6_spec.christusVirtue = .aDeoCumGratiaPerPassionemChristi ∧
    q38_a6_spec.requiredInChrist = true ∧
    (recordOf .III_q38_a6).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q38_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q39.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["BaptismusChristi", "SanctificatioAquarum", "Iustitia", "Exemplum", "Conveniens"]
@english_summary "In III.q39.a1, it was fitting for Christ to be baptized—not to be cleansed from sin, but to sanctify the waters by the contact of His pure flesh, to fulfill all justice by humility, and to inaugurate our baptism."
-/
structure BaptismusChristiConveniensSpec where
  sectionTag         : SectioVitaeChristi
  cleansedFromSin    : Bool
  sanctifiesWaters   : Bool
  fulfillsAllJustice : Bool

def q39_a1_spec : BaptismusChristiConveniensSpec where
  sectionTag         := sectioOf .III_q39_a1
  cleansedFromSin    := false
  sanctifiesWaters   := true
  fulfillsAllJustice := true

theorem q39_a1_christus_debuit_baptizari :
    q39_a1_spec.sectionTag = .baptismusChristi ∧
    q39_a1_spec.cleansedFromSin = false ∧
    q39_a1_spec.sanctifiesWaters = true ∧
    q39_a1_spec.fulfillsAllJustice = true ∧
    canonicalVitaChristiPublicaTaxonomy.modalis.conveniens (q39_a1_spec.sanctifiesWaters = true) ∧
    ¬ canonicalVitaChristiPublicaTaxonomy.modalis.necessariumAbsolute (q39_a1_spec.sanctifiesWaters = true) ∧
    allObjectionsCovered (recordOf .III_q39_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q39.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["BaptismusIoannis", "Iustitia", "Humilitas", "Auctoritas", "Praecursor"]
@english_summary "In III.q39.a2, it was fitting for Christ to receive John's baptism (not His own) so as to fulfill every stage of divine justice, commend John's preparatory mission, and signify that Christ leads humanity from imperfect rites to His own perfect sacrament."
-/
structure ChristusBaptizatusAIoanneSpec where
  receivedJohnsBaptism  : Bool
  commendsJohnsMinistry : Bool

def q39_a2_spec : ChristusBaptizatusAIoanneSpec where
  receivedJohnsBaptism  := true
  commendsJohnsMinistry := true

theorem q39_a2_baptizatus_baptismo_ioannis :
    q39_a2_spec.receivedJohnsBaptism = true ∧
    q39_a2_spec.commendsJohnsMinistry = true ∧
    (recordOf .III_q39_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q39_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q39.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["TempusBaptismi", "AetasPerfecta", "TrigintaAnni", "Praedicatio", "MaturaAetas"]
@english_summary "In III.q39.a3 (non-bijective Disputatio topology where RES_3 addresses OBJ_1..OBJ_4), Christ was fittingly baptized in His thirtieth year, the age of bodily and spiritual maturity prescribed for public teaching and priestly ministry before His Passion."
-/
structure TempusBaptismiSpec where
  ageAtBaptism       : Nat
  matureTeachingAge  : Bool

def q39_a3_spec : TempusBaptismiSpec where
  ageAtBaptism      := 30
  matureTeachingAge := true

theorem q39_a3_tempus_baptismi_non_bijective :
    q39_a3_spec.ageAtBaptism = 30 ∧
    q39_a3_spec.matureTeachingAge = true ∧
    (recordOf .III_q39_a3).isNonBijective = true ∧
    (recordOf .III_q39_a3).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q39_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q39.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Iordanes", "TerraPromissionis", "Transitus", "Sacramentum", "Signum"]
@english_summary "In III.q39.a4, Christ was fittingly baptized in the river Jordan because through the Jordan the children of Israel entered the Promised Land, prefiguring Christian baptism as the gateway into the heavenly kingdom."
-/
structure LocusBaptismiIordanesSpec where
  theophanySign       : SignumTheophaniae
  prefiguresPromisedLand : Bool

def q39_a4_spec : LocusBaptismiIordanesSpec where
  theophanySign          := .lavatioInIordane
  prefiguresPromisedLand := true

theorem q39_a4_baptismus_in_iordane :
    q39_a4_spec.theophanySign ∈ canonicalVitaChristiPublicaTaxonomy.theophanySigns ∧
    q39_a4_spec.prefiguresPromisedLand = true ∧
    (recordOf .III_q39_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q39_a4) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q39.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CaeliAperti", "Visio", "CaelumEmpyreum", "Virtus", "Sacramentum"]
@english_summary "In III.q39.a5 (flagged PhysicalCosmology), the opening of the heavens at Christ's baptism—understood either as a luminous atmospheric parting or spiritual manifestation—signified that heavenly glory, closed by Adam's sin, is opened by Christ's baptism."
-/
structure CaeliApertiSpec where
  theophanySign     : SignumTheophaniae
  signifiesAccessToHeaven : Bool
  physCosmologyFlag : Bool

def q39_a5_spec : CaeliApertiSpec where
  theophanySign           := .aperturaCaelorum
  signifiesAccessToHeaven := true
  physCosmologyFlag       := (recordOf .III_q39_a5).requiresPhysCosmology

theorem q39_a5_caeli_aperti_phys_cosmology :
    q39_a5_spec.theophanySign ∈ canonicalVitaChristiPublicaTaxonomy.theophanySigns ∧
    q39_a5_spec.signifiesAccessToHeaven = true ∧
    q39_a5_spec.physCosmologyFlag = true ∧
    (recordOf .III_q39_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q39_a5) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/-- Visionary/prophetic theological core of `III.q39.a5` (*caeli aperti*), parameterized over any
`PhysicalCosmology` instance so solid Ptolemaic celestial spheres (`C.corpusCaelesteIncorruptibile`)
are cleanly isolated. -/
def Q39_A5_CaeliApertiCore (_C : PhysicalCosmology) : Prop :=
  q39_a5_spec.theophanySign ∈ canonicalVitaChristiPublicaTaxonomy.theophanySigns ∧
  q39_a5_spec.signifiesAccessToHeaven = true ∧
  q39_a5_spec.physCosmologyFlag = true

/-- Parametric invariance theorem for `III.q39.a5`: the *caeli aperti* visionary/prophetic sense
holds under every `PhysicalCosmology` without requiring solid Ptolemaic celestial spheres. -/
theorem q39_a5_caeli_aperti_cosmology_invariant [C : PhysicalCosmology] :
    Q39_A5_CaeliApertiCore C ∧
    (C.corpusCaelesteIncorruptibile → Q39_A5_CaeliApertiCore C) :=
  ⟨⟨by decide, rfl, rfl⟩, fun _ => ⟨by decide, rfl, rfl⟩⟩

/-- Explicit detachment contrast certifying that `III.q39.a5`'s theological core holds under
`ModernDetachedCosmology` without requiring `C.corpusCaelesteIncorruptibile`. -/
theorem q39_a5_cosmology_detachment :
    Q39_A5_CaeliApertiCore ModernDetachedCosmology ∧
    @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
    ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology :=
  ⟨⟨by decide, rfl, rfl⟩, trivial, id⟩

/--
@provenance st_id="III.q39.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SpiritusSanctus", "SpeciesColumbae", "Simplicitas", "Gratia", "Sacramentum"]
@english_summary "In III.q39.a6, the Holy Spirit fittingly descended upon Christ at His baptism in the form of a dove to manifest the fullness of spiritual grace in Christ and to signify the simplicity, gentleness, and fruitfulness bestowed in baptism."
-/
structure SpiritusInColumbaSpec where
  theophanySign      : SignumTheophaniae
  signifiesGentleness : Bool
  manifestsTrinitarianGrace : Bool

def q39_a6_spec : SpiritusInColumbaSpec where
  theophanySign             := .descensusSpiritusInColumbaVera
  signifiesGentleness       := true
  manifestsTrinitarianGrace := true

theorem q39_a6_spiritus_in_specie_columbae :
    q39_a6_spec.theophanySign ∈ canonicalVitaChristiPublicaTaxonomy.theophanySigns ∧
    q39_a6_spec.signifiesGentleness = true ∧
    q39_a6_spec.manifestsTrinitarianGrace = true ∧
    (recordOf .III_q39_a6).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q39_a6) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q39.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VerumAnimal", "Columba", "Creatura", "Veritas", "Signum"]
@english_summary "In III.q39.a7, the dove in which the Holy Spirit appeared was a real living animal newly formed by divine power—not a mere optical illusion—since signs of the Truth must be grounded in reality rather than deception."
-/
structure ColumbaVerumAnimalSpec where
  realLivingAnimal : Bool
  newlyFormedByGod : Bool
  notMereIllusion  : Bool

def q39_a7_spec : ColumbaVerumAnimalSpec where
  realLivingAnimal := true
  newlyFormedByGod := true
  notMereIllusion  := true

theorem q39_a7_columba_verum_animal :
    q39_a7_spec.realLivingAnimal = true ∧
    q39_a7_spec.newlyFormedByGod = true ∧
    q39_a7_spec.notMereIllusion = true ∧
    (recordOf .III_q39_a7).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q39_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q39.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VoxPatris", "Testimonium", "FiliusDei", "Trinitas", "Adoptio"]
@english_summary "In III.q39.a8 (non-bijective Disputatio topology where RES_3 addresses OBJ_1..OBJ_3), the Father's audible voice fittingly bore witness to the Son at His baptism so that all three Divine Persons might appear and reveal the Son's eternal filiation as the exemplar of our baptismal adoption."
-/
structure VoxPatrisTestimoniumSpec where
  theophanySign       : SignumTheophaniae
  manifestsTrinity    : Bool
  exemplarOfAdoption  : Bool

def q39_a8_spec : VoxPatrisTestimoniumSpec where
  theophanySign      := .voxPatrisTestimonium
  manifestsTrinity   := true
  exemplarOfAdoption := true

theorem q39_a8_vox_patris_non_bijective :
    q39_a8_spec.theophanySign ∈ canonicalVitaChristiPublicaTaxonomy.theophanySigns ∧
    q39_a8_spec.manifestsTrinity = true ∧
    q39_a8_spec.exemplarOfAdoption = true ∧
    (recordOf .III_q39_a8).isNonBijective = true ∧
    (recordOf .III_q39_a8).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q39_a8) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conversatio", "VitaActiva", "VitaContemplativa", "Praedicatio", "FinisIncarnationis"]
@english_summary "In III.q40.a1, Christ's manner of life had to conform to the end of the Incarnation—illuminating men and imparting truth; therefore He chose not a solitary life like John the Baptist, but social intercourse among men while uniting active ministry with contemplation."
-/
structure ConversatioInterHominesSpec where
  sectionTag         : SectioVitaeChristi
  conversationMark   : NotaConversationisChristi
  socialNotSolitary  : Bool

def q40_a1_spec : ConversatioInterHominesSpec where
  sectionTag        := sectioOf .III_q40_a1
  conversationMark  := .vitaCommunisInterHomines
  socialNotSolitary := true

theorem q40_a1_conversatio_inter_homines :
    q40_a1_spec.sectionTag = .modusConversationis ∧
    q40_a1_spec.conversationMark ∈ canonicalVitaChristiPublicaTaxonomy.conversationMarks ∧
    q40_a1_spec.socialNotSolitary = true ∧
    canonicalVitaChristiPublicaTaxonomy.modalis.conveniens (q40_a1_spec.socialNotSolitary = true) ∧
    ¬ canonicalVitaChristiPublicaTaxonomy.modalis.necessariumAbsolute (q40_a1_spec.socialNotSolitary = true) ∧
    allObjectionsCovered (recordOf .III_q40_a1) = true :=
  ⟨rfl, by decide, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q40.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Austeritas", "VitaCommunis", "CibusEtPotus", "VeritasHumanitatis", "Praedicatio"]
@english_summary "In III.q40.a2 (non-bijective Disputatio topology where RES_1 addresses OBJ_1..OBJ_3), Christ fittingly led a common outward life in food, drink, and dress rather than John's extreme austerity so that He might mingle freely with all and manifest the truth of His assumed human nature."
-/
structure VitaCommunisSpec where
  conversationMark    : NotaConversationisChristi
  commonFoodAndDress  : Bool
  manifestsTrueHumanity : Bool

def q40_a2_spec : VitaCommunisSpec where
  conversationMark      := .victusEtVestitusCommunis
  commonFoodAndDress    := true
  manifestsTrueHumanity := true

theorem q40_a2_vita_communis_non_bijective :
    q40_a2_spec.conversationMark ∈ canonicalVitaChristiPublicaTaxonomy.conversationMarks ∧
    q40_a2_spec.commonFoodAndDress = true ∧
    q40_a2_spec.manifestsTrueHumanity = true ∧
    (recordOf .III_q40_a2).isNonBijective = true ∧
    (recordOf .III_q40_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q40_a2) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q40.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Paupertas", "Divitiae", "Praedicatio", "Virtus", "Exemplum"]
@english_summary "In III.q40.a3, it was fitting for Christ to lead a life of voluntary poverty in this world for four reasons: to exercise the office of preacher, to manifest divine rather than earthly power, to despise worldly riches, and to direct human desire toward heavenly goods."
-/
structure PaupertasChristiSpec where
  conversationMark   : NotaConversationisChristi
  fourFittingReasons : Nat
  voluntaryPoverty   : Bool

def q40_a3_spec : PaupertasChristiSpec where
  conversationMark   := .paupertasVoluntaria
  fourFittingReasons := 4
  voluntaryPoverty   := true

theorem q40_a3_paupertas_voluntaria :
    q40_a3_spec.conversationMark ∈ canonicalVitaChristiPublicaTaxonomy.conversationMarks ∧
    q40_a3_spec.fourFittingReasons = 4 ∧
    q40_a3_spec.voluntaryPoverty = true ∧
    (recordOf .III_q40_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q40_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "Obedientia", "Iustitia", "Sabbathum", "VeritasLegis"]
@english_summary "In III.q40.a4, Christ conformed His conduct in all things to the Mosaic Law, proving His true observance while refuting Pharisaic misinterpretations (such as healing on the Sabbath) as Author and fulfiller of the Law."
-/
structure ConformitasLegiSpec where
  conversationMark   : NotaConversationisChristi
  observanceMode     : ModusObservantiaeLegalis
  refutesMisreadings : Bool

def q40_a4_spec : ConformitasLegiSpec where
  conversationMark   := .observantiaLegisMosaicae
  observanceMode     := .praefiguratioEtTerminatioLegis
  refutesMisreadings := true

theorem q40_a4_conformitas_secundum_legem :
    q40_a4_spec.conversationMark ∈ canonicalVitaChristiPublicaTaxonomy.conversationMarks ∧
    q40_a4_spec.observanceMode = .praefiguratioEtTerminatioLegis ∧
    q40_a4_spec.refutesMisreadings = true ∧
    (recordOf .III_q40_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q40_a4) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Tentatio", "Victoria", "Exemplum", "Misericordia", "Diabolus", "Conveniens"]
@english_summary "In III.q41.a1, Christ willed to be tempted for four reasons: to aid us against temptation, to warn us that no one however holy is exempt, to give us an example of overcoming the devil, and to fill us with confidence in His mercy."
-/
structure TentatioChristiConveniensSpec where
  sectionTag         : SectioVitaeChristi
  fourFittingReasons : Nat
  voluntarilyAssumed : Bool

def q41_a1_spec : TentatioChristiConveniensSpec where
  sectionTag         := sectioOf .III_q41_a1
  fourFittingReasons := 4
  voluntarilyAssumed := true

theorem q41_a1_tentatio_ex_convenientia :
    q41_a1_spec.sectionTag = .tentatioChristi ∧
    q41_a1_spec.fourFittingReasons = 4 ∧
    q41_a1_spec.voluntarilyAssumed = true ∧
    canonicalVitaChristiPublicaTaxonomy.modalis.conveniens (q41_a1_spec.voluntarilyAssumed = true) ∧
    ¬ canonicalVitaChristiPublicaTaxonomy.modalis.necessariumAbsolute (q41_a1_spec.voluntarilyAssumed = true) ∧
    allObjectionsCovered (recordOf .III_q41_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q41.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Desertum", "LocusTentationis", "Solitudo", "Hostis", "Pugna"]
@english_summary "In III.q41.a2 (non-bijective Disputatio topology where RES_1 addresses OBJ_1..OBJ_3), Christ fittingly entered the desert to be tempted—not out of presumption, but led by the Spirit to engage the enemy in open combat where the devil delights to assail the solitary, as in Adam's paradise contrast."
-/
structure LocusTentationisDesertumSpec where
  ledBySpiritToDesert : Bool
  engagedOpenly       : Bool

def q41_a2_spec : LocusTentationisDesertumSpec where
  ledBySpiritToDesert := true
  engagedOpenly       := true

theorem q41_a2_tentatio_in_deserto_non_bijective :
    q41_a2_spec.ledBySpiritToDesert = true ∧
    q41_a2_spec.engagedOpenly = true ∧
    (recordOf .III_q41_a2).isNonBijective = true ∧
    (recordOf .III_q41_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q41_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q41.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ieiunium", "QuadragintaDies", "Fames", "Tempus", "NaturaHumana"]
@english_summary "In III.q41.a3, it was fitting that Christ be tempted after His forty-day fast so that His hunger might give the devil an occasion to approach Him believing Him merely human, and so that Christ might teach us to fast before spiritual combat."
-/
structure TentatioPostIeiuniumSpec where
  fastDays          : Nat
  hungerRevealsHumanity : Bool

def q41_a3_spec : TentatioPostIeiuniumSpec where
  fastDays              := 40
  hungerRevealsHumanity := true

theorem q41_a3_tentatio_post_ieiunium :
    q41_a3_spec.fastDays = 40 ∧
    q41_a3_spec.hungerRevealsHumanity = true ∧
    (recordOf .III_q41_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q41_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q41.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OrdoTentationum", "Gula", "InanisGloria", "Avaritia", "Scriptura", "Victoria"]
@english_summary "In III.q41.a4, the devil's temptations proceeded in an intelligible progression—from gluttony (stones into bread), through vainglory (cast down from the temple pinnacle), to avarice and ambition (the kingdoms of the world)—each answered by Christ from Scripture without sin."
-/
structure OrdoTentationumSpec where
  sequence   : List GradusTentationis
  first      : GradusTentationis
  second     : GradusTentationis
  third      : GradusTentationis

def q41_a4_spec : OrdoTentationumSpec where
  sequence := canonicalVitaChristiPublicaTaxonomy.temptationSequence
  first    := .gula_lapidesInPanes
  second   := .inanisGloria_pinnaculumTempli
  third    := .avaritiaEtSuperbia_regnaMundi

theorem q41_a4_modus_et_ordo_tentationum :
    q41_a4_spec.sequence.length = 3 ∧
    q41_a4_spec.first ≠ q41_a4_spec.second ∧
    q41_a4_spec.second ≠ q41_a4_spec.third ∧
    (recordOf .III_q41_a4).numObjections = 7 ∧
    allObjectionsCovered (recordOf .III_q41_a4) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl⟩

end FormalSumma.Structure.Tier3.III_Q37_Q41_VitaChristi
