import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.Structure.Types

/-!
@provenance st_id="III.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Principium", "SpiritusSanctus", "Gratia", "Natura", "Hypostasis", "Persona", "Suppositum", "Filiatio", "Paternitas", "Conveniens", "Simpliciter", "ActusSecundus", "Virtus", "Ratio"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Tertia Pars, Questions 32-36 (III_Q32_Q36_VitaChristi, 28 articles): active and passive principles of Christ's conception, instantaneous formation, animation, assumption, and sanctification in the first instant (with full use of free-will, merit, and beatific comprehension), eternal vs. temporal nativity of one divine Person, true Theotokos motherhood and painless birth in Bethlehem at the fullness of time, and the ordered manifestation of the newborn Christ to shepherds and Magi via angels and a miraculous non-celestial star."
-/

namespace FormalSumma.Structure.Tier3.III_Q32_Q36_VitaChristi

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`III.q32`–`III.q36`) -/

/-- The 28 authentic Summa articles in `III_Q32_Q36_VitaChristi` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusVitaeChristi where
  | III_q32_a1 | III_q32_a2 | III_q32_a3 | III_q32_a4
  | III_q33_a1 | III_q33_a2 | III_q33_a3 | III_q33_a4
  | III_q34_a1 | III_q34_a2 | III_q34_a3 | III_q34_a4
  | III_q35_a1 | III_q35_a2 | III_q35_a3 | III_q35_a4
  | III_q35_a5 | III_q35_a6 | III_q35_a7 | III_q35_a8
  | III_q36_a1 | III_q36_a2 | III_q36_a3 | III_q36_a4
  | III_q36_a5 | III_q36_a6 | III_q36_a7 | III_q36_a8
  deriving DecidableEq, Repr, BEq

/-- Complete enumeration of all 28 articles in `III_Q32_Q36_VitaChristi`. -/
def allArticles : List ArticulusVitaeChristi :=
  [ .III_q32_a1, .III_q32_a2, .III_q32_a3, .III_q32_a4
  , .III_q33_a1, .III_q33_a2, .III_q33_a3, .III_q33_a4
  , .III_q34_a1, .III_q34_a2, .III_q34_a3, .III_q34_a4
  , .III_q35_a1, .III_q35_a2, .III_q35_a3, .III_q35_a4
  , .III_q35_a5, .III_q35_a6, .III_q35_a7, .III_q35_a8
  , .III_q36_a1, .III_q36_a2, .III_q36_a3, .III_q36_a4
  , .III_q36_a5, .III_q36_a6, .III_q36_a7, .III_q36_a8
  ]

theorem allArticles_count : allArticles.length = 28 := rfl

/-- Exact `ArticleRecord` structural metadata matching `TertiaPars` and the Disputatio packet. -/
def recordOf : ArticulusVitaeChristi → ArticleRecord
  | .III_q32_a1 =>
      { stId := "III.q32.a1", part := .III, question := 32, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q32_a2 =>
      { stId := "III.q32.a2", part := .III, question := 32, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q32_a3 =>
      { stId := "III.q32.a3", part := .III, question := 32, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 3]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q32_a4 =>
      { stId := "III.q32.a4", part := .III, question := 32, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q33_a1 =>
      { stId := "III.q33.a1", part := .III, question := 33, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q33_a2 =>
      { stId := "III.q33.a2", part := .III, question := 33, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q33_a3 =>
      { stId := "III.q33.a3", part := .III, question := 33, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 2]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q33_a4 =>
      { stId := "III.q33.a4", part := .III, question := 33, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q34_a1 =>
      { stId := "III.q34.a1", part := .III, question := 34, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q34_a2 =>
      { stId := "III.q34.a2", part := .III, question := 34, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q34_a3 =>
      { stId := "III.q34.a3", part := .III, question := 34, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q34_a4 =>
      { stId := "III.q34.a4", part := .III, question := 34, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 2]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q35_a1 =>
      { stId := "III.q35.a1", part := .III, question := 35, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q35_a2 =>
      { stId := "III.q35.a2", part := .III, question := 35, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q35_a3 =>
      { stId := "III.q35.a3", part := .III, question := 35, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q35_a4 =>
      { stId := "III.q35.a4", part := .III, question := 35, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q35_a5 =>
      { stId := "III.q35.a5", part := .III, question := 35, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q35_a6 =>
      { stId := "III.q35.a6", part := .III, question := 35, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q35_a7 =>
      { stId := "III.q35.a7", part := .III, question := 35, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q35_a8 =>
      { stId := "III.q35.a8", part := .III, question := 35, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q36_a1 =>
      { stId := "III.q36.a1", part := .III, question := 36, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q36_a2 =>
      { stId := "III.q36.a2", part := .III, question := 36, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q36_a3 =>
      { stId := "III.q36.a3", part := .III, question := 36, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q36_a4 =>
      { stId := "III.q36.a4", part := .III, question := 36, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q36_a5 =>
      { stId := "III.q36.a5", part := .III, question := 36, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q36_a6 =>
      { stId := "III.q36.a6", part := .III, question := 36, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q36_a7 =>
      { stId := "III.q36.a7", part := .III, question := 36, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q36_a8 =>
      { stId := "III.q36.a8", part := .III, question := 36, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection in all 28 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 4 articles (`III.q32.a3`, `III.q33.a3`, `III.q34.a4`, `III.q36.a2`) have non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_4 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 4 := rfl

/-- Zero articles in `III_Q32_Q36_VitaChristi` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The five thematic divisions of `III.q32`–`III.q36` concerning Christ's conception, perfection, nativity, and manifestation. -/
inductive SectioConceptionisEtNativitatis where
  | principiumActivumConceptionis
  | modusEtOrdoConceptionis
  | perfectioProlisConceptae
  | nativitasChristi
  | manifestatioChristiNati
  deriving DecidableEq, Repr

/-- Causal roles in Christ's virginal conception (`ST III, q. 32, a. 1`–`a. 4`). -/
inductive PrincipiumConceptionis where
  | totaTrinitasUtCausaEfficiens
  | spiritusSanctusPerAppropriationem
  | beataVirgoUtPrincipiumPassivumMateriale
  deriving DecidableEq, Repr

/-- Simultaneous events verified in the very first instant of Christ's conception (`ST III, q. 33`–`q. 34`). -/
inductive EventusPrimiInstantis where
  | formatioCorporis
  | animatioRationalis
  | assumptioAVerbo
  | sanctificatioPerGratiam
  | ususLiberiArbitrii
  | actusMerendi
  | visioBeatificaComprehensoris
  deriving DecidableEq, Repr

/-- Distinction between *simpliciter* and *secundum quid* qualifications in Christ's conception (`ST III, q. 33, a. 4`). -/
inductive QualificatioConceptionis where
  | simpliciterMiraculosa_principiumActivum
  | secundumQuidNaturalis_principiumPassivum
  deriving DecidableEq, Repr

/-- Twofold nativity of Christ terminating in one divine Person/Hypostasis (`ST III, q. 35, a. 1`–`a. 5`). -/
inductive NativitasChristi where
  | aeternaExPatre_naturaDivina
  | temporalisExMatre_naturaHumana
  deriving DecidableEq, Repr

/-- Ontological roles of Person (*suppositum*) and Nature in nativity (`ST III, q. 35, a. 1`). -/
inductive LocusNativitatis where
  | personaUtSubiectumQuodNascitur
  | naturaUtTerminusInQuaNascitur
  deriving DecidableEq, Repr

/-- Historical recipients and chronological stages in the manifestation of Christ's birth (`ST III, q. 36, a. 3`, `a. 6`). -/
inductive GradusManifestationis where
  | pastoribusIudaeisPerAngelos
  | magisGentibusPerStellam
  | simeoniEtAnnaeInTemplo
  deriving DecidableEq, Repr

/-- Three symbolic gifts offered by the Magi in adoration of Christ (`ST III, q. 36, a. 8`). -/
inductive MunusMagorum where
  | aurum_Regi
  | thus_Deo
  | myrrha_MortaliRedemptori
  deriving DecidableEq, Repr

/-- Assignment of each article to its thematic section in `III.q32`–`III.q36`. -/
def sectioOf : ArticulusVitaeChristi → SectioConceptionisEtNativitatis
  | .III_q32_a1 | .III_q32_a2 | .III_q32_a3 | .III_q32_a4 => .principiumActivumConceptionis
  | .III_q33_a1 | .III_q33_a2 | .III_q33_a3 | .III_q33_a4 => .modusEtOrdoConceptionis
  | .III_q34_a1 | .III_q34_a2 | .III_q34_a3 | .III_q34_a4 => .perfectioProlisConceptae
  | .III_q35_a1 | .III_q35_a2 | .III_q35_a3 | .III_q35_a4
  | .III_q35_a5 | .III_q35_a6 | .III_q35_a7 | .III_q35_a8 => .nativitasChristi
  | .III_q36_a1 | .III_q36_a2 | .III_q36_a3 | .III_q36_a4
  | .III_q36_a5 | .III_q36_a6 | .III_q36_a7 | .III_q36_a8 => .manifestatioChristiNati

/-- Exegetical/historical taxonomy structure organizing all doctrinal and structural invariants of `III_Q32_Q36_VitaChristi`. -/
structure VitaChristiConceptionNativityTaxonomy where
  articles                     : List ArticulusVitaeChristi
  record                       : ArticulusVitaeChristi → ArticleRecord
  sectionOf                    : ArticulusVitaeChristi → SectioConceptionisEtNativitatis
  allCovered                   : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                 : ∀ a, (record a).authorship = .AUTHENTIC_ST
  nonBijectiveExact            : articles.filter (fun a => (record a).isNonBijective) =
                                 [.III_q32_a3, .III_q33_a3, .III_q34_a4, .III_q36_a2]
  conceptionPrinciples         : List PrincipiumConceptionis
  threeConceptionPrinciples    : conceptionPrinciples.length = 3
  firstInstantEvents           : List EventusPrimiInstantis
  sevenFirstInstantEvents      : firstInstantEvents.length = 7
  nativityPair                 : List NativitasChristi
  twoNativitiesOneSuppositum   : nativityPair.length = 2
  manifestationOrder           : List GradusManifestationis
  orderedManifestationThreefold : manifestationOrder.length = 3
  magiGifts                    : List MunusMagorum
  threeMagiGifts               : magiGifts.length = 3
  modalis                      : OrdoModalis
  historicalOrderContingent    : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `VitaChristiConceptionNativityTaxonomy` grounded in `ST III, q. 32`–`q. 36`. -/
def canonicalVitaChristiTaxonomy : VitaChristiConceptionNativityTaxonomy where
  articles := allArticles
  record := recordOf
  sectionOf := sectioOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  nonBijectiveExact := rfl
  conceptionPrinciples :=
    [ .totaTrinitasUtCausaEfficiens
    , .spiritusSanctusPerAppropriationem
    , .beataVirgoUtPrincipiumPassivumMateriale ]
  threeConceptionPrinciples := rfl
  firstInstantEvents :=
    [ .formatioCorporis
    , .animatioRationalis
    , .assumptioAVerbo
    , .sanctificatioPerGratiam
    , .ususLiberiArbitrii
    , .actusMerendi
    , .visioBeatificaComprehensoris ]
  sevenFirstInstantEvents := rfl
  nativityPair := [.aeternaExPatre_naturaDivina, .temporalisExMatre_naturaHumana]
  twoNativitiesOneSuppositum := rfl
  manifestationOrder :=
    [ .pastoribusIudaeisPerAngelos
    , .magisGentibusPerStellam
    , .simeoniEtAnnaeInTemplo ]
  orderedManifestationThreefold := rfl
  magiGifts := [.aurum_Regi, .thus_Deo, .myrrha_MortaliRedemptori]
  threeMagiGifts := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  historicalOrderContingent := by
    refine ⟨sectioOf .III_q35_a7 = .nativitasChristi, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `III_Q32_Q36_VitaChristi` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the order of salvific fittingness (`conveniens`) governing the attribution of conception to the Holy Ghost,
the place (Bethlehem) and fullness of time of Christ's nativity, and the selective manifestation via angels and a star
never collapses into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem vitaChristi_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalVitaChristiTaxonomy.modalis.conveniens (sectioOf .III_q35_a7 = .nativitasChristi) ∧
     ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q35_a7 = .nativitasChristi) ∧
     canonicalVitaChristiTaxonomy.modalis.possibile (sectioOf .III_q35_a7 = .nativitasChristi)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl⟩

/--
Exegetical and historical non-collapse (`ST III, q. 32, a. 1; q. 35, a. 7–8; q. 36, a. 1–6`):
from `conveniens_non_est_necessariumAbsolute`, there exists a modal frame `M` in which a fitting
historical circumstance of Christ's birth or manifestation holds (`M.conveniens p`) and is genuinely
possible (`M.possibile p`), yet is not absolutely necessary (`¬ M.necessariumAbsolute p`).
-/
theorem nativitas_et_manifestatio_conveniens_non_necessarium_absolute :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`III.q32.a1` .. `III.q36.a8`) -/

/--
@provenance st_id="III.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SpiritusSanctus", "Principium", "Conveniens", "Gratia", "Amor", "Filiatio"]
@english_summary "In III.q32.a1, although the formation of Christ's body is an undivided work of the entire Trinity as efficient cause, it is fittingly appropriated to the Holy Ghost because He is the love of Father and Son, the principle of holiness, and the giver of grace and filiation."
-/
structure SpiritusSanctusAppropriatioSpec where
  sectionTag            : SectioConceptionisEtNativitatis
  wholeTrinityEfficient : Bool
  appropriatedToSpirit  : Bool
  reasonsOfFittingness  : Nat

def q32_a1_spec : SpiritusSanctusAppropriatioSpec where
  sectionTag            := sectioOf .III_q32_a1
  wholeTrinityEfficient := true
  appropriatedToSpirit  := true
  reasonsOfFittingness  := 3

theorem q32_a1_conceptio_appropriata_spiritui_sancto :
    q32_a1_spec.sectionTag = .principiumActivumConceptionis ∧
    q32_a1_spec.wholeTrinityEfficient = true ∧
    q32_a1_spec.appropriatedToSpirit = true ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q32_a1_spec.appropriatedToSpirit = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q32_a1_spec.appropriatedToSpirit = true) ∧
    allObjectionsCovered (recordOf .III_q32_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q32.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conceptio", "SpiritusSanctus", "CausaEfficiens", "Materia", "PraepositioDe"]
@english_summary "In III.q32.a2, Christ is truly said to be conceived 'of' (de) the Holy Ghost insofar as the preposition 'de' signifies active efficient origin rather than material consubstantiality, whereas He is conceived of the Virgin Mary as material cause."
-/
structure ConceptusDeSpirituSanctoSpec where
  deSpirituUtEfficiens : Bool
  deVirgineUtMateria   : Bool
  consubstantialMatter : Bool

def q32_a2_spec : ConceptusDeSpirituSanctoSpec where
  deSpirituUtEfficiens := true
  deVirgineUtMateria   := true
  consubstantialMatter := false

theorem q32_a2_conceptus_de_spiritu_sancto :
    q32_a2_spec.deSpirituUtEfficiens = true ∧
    q32_a2_spec.deVirgineUtMateria = true ∧
    q32_a2_spec.consubstantialMatter = false ∧
    (recordOf .III_q32_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q32_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q32.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Paternitas", "Filiatio", "Natura", "SpiritusSanctus", "SimilitudoSpeciei"]
@english_summary "In III.q32.a3, the Holy Ghost cannot be called Christ's Father according to His humanity because true paternity requires generating one of the same specific nature from one's own substance; this article is non-bijective with DirectResp:OBJ_3."
-/
structure PaternitasSpiritusNegataSpec where
  spiritCalledFatherOfChrist : Bool
  requiresSameSpecificNature : Bool

def q32_a3_spec : PaternitasSpiritusNegataSpec where
  spiritCalledFatherOfChrist := false
  requiresSameSpecificNature := true

theorem q32_a3_spiritus_non_pater_et_non_bijective :
    q32_a3_spec.spiritCalledFatherOfChrist = false ∧
    q32_a3_spec.requiresSameSpecificNature = true ∧
    (recordOf .III_q32_a3).isNonBijective = true ∧
    (recordOf .III_q32_a3).directRespondeoTargets = [.obj 3] ∧
    allObjectionsCovered (recordOf .III_q32_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q32.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virtus", "PrincipiumPassivum", "Materia", "BeataVirgo", "Conceptio"]
@english_summary "In III.q32.a4, the Blessed Virgin did not cooperate actively as a formative agent in the conception of Christ's body—the active power belonged solely to the Holy Ghost—but cooperated passively by supplying the prepared maternal matter."
-/
structure CooperatioMariaeSpec where
  principleRole        : PrincipiumConceptionis
  activeFormativeAgent : Bool
  passiveMaterialAgent : Bool

def q32_a4_spec : CooperatioMariaeSpec where
  principleRole        := .beataVirgoUtPrincipiumPassivumMateriale
  activeFormativeAgent := false
  passiveMaterialAgent := true

theorem q32_a4_beata_virgo_principium_passivum :
    q32_a4_spec.principleRole ∈ canonicalVitaChristiTaxonomy.conceptionPrinciples ∧
    q32_a4_spec.activeFormativeAgent = false ∧
    q32_a4_spec.passiveMaterialAgent = true ∧
    (recordOf .III_q32_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q32_a4) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q33.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["FormatioCorporis", "PrimumInstans", "VirtusInfinita", "SpiritusSanctus", "Motus"]
@english_summary "In III.q33.a1, Christ's body was completely formed in all its members in the very first instant of His conception, because the infinite power of the Holy Ghost acts instantaneously and it was unfitting for the Word to assume an unformed body."
-/
structure FormatioInPrimoInstantiSpec where
  sectionTag         : SectioConceptionisEtNativitatis
  event              : EventusPrimiInstantis
  formedInFirstInstant : Bool

def q33_a1_spec : FormatioInPrimoInstantiSpec where
  sectionTag           := sectioOf .III_q33_a1
  event                := .formatioCorporis
  formedInFirstInstant := true

theorem q33_a1_corpus_formatum_in_primo_instanti :
    q33_a1_spec.sectionTag = .modusEtOrdoConceptionis ∧
    q33_a1_spec.event ∈ canonicalVitaChristiTaxonomy.firstInstantEvents ∧
    q33_a1_spec.formedInFirstInstant = true ∧
    (recordOf .III_q33_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q33_a1) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q33.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Animatio", "AnimaRationalis", "PrimumInstans", "DispositioMateriae", "Natura"]
@english_summary "In III.q33.a2, because a body receives its rational soul as soon as its organic disposition is complete, and Christ's body was completely formed in the first instant of conception, His body was animated by a rational soul in that same first instant."
-/
structure AnimatioInPrimoInstantiSpec where
  event                   : EventusPrimiInstantis
  animatedInFirstInstant  : Bool
  successiveSoulsRejected : Bool

def q33_a2_spec : AnimatioInPrimoInstantiSpec where
  event                   := .animatioRationalis
  animatedInFirstInstant  := true
  successiveSoulsRejected := true

theorem q33_a2_corpus_animatum_in_primo_instanti :
    q33_a2_spec.event ∈ canonicalVitaChristiTaxonomy.firstInstantEvents ∧
    q33_a2_spec.animatedInFirstInstant = true ∧
    q33_a2_spec.successiveSoulsRejected = true ∧
    (recordOf .III_q33_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q33_a2) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/-- Christological instantaneous-conception core of `III.q33.a1–a2`, parameterized over
`PhysicalCosmology` so Aristotelian successive animation of ordinary embryos
(`C.animatioSuccessivaEmbryonis`) is isolated from Christ's full human conception in the first instant. -/
def Q33_A1_A2_ConceptioInstantaneaCore (_C : PhysicalCosmology) : Prop :=
  q33_a1_spec.formedInFirstInstant = true ∧
  q33_a2_spec.animatedInFirstInstant = true ∧
  q33_a2_spec.successiveSoulsRejected = true

/-- Parametric invariance theorem for `III.q33.a1–a2`: Christ's instantaneous formation and
rational animation in the first instant hold invariantly across every `PhysicalCosmology`,
independent of Aristotelian successive embryological animation (`C.animatioSuccessivaEmbryonis`). -/
theorem q33_a1_a2_conceptio_instantanea_cosmology_invariant [C : PhysicalCosmology] :
    Q33_A1_A2_ConceptioInstantaneaCore C ∧
    (C.animatioSuccessivaEmbryonis → Q33_A1_A2_ConceptioInstantaneaCore C) :=
  ⟨⟨rfl, rfl, rfl⟩, fun _ => ⟨rfl, rfl, rfl⟩⟩

/-- Explicit detachment contrast certifying that Christ's instantaneous full human conception
holds under `ModernDetachedCosmology` independently of `C.animatioSuccessivaEmbryonis`. -/
theorem q33_a1_a2_cosmology_detachment :
    Q33_A1_A2_ConceptioInstantaneaCore ModernDetachedCosmology ∧
    @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology ∧
    ¬ @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology :=
  ⟨⟨rfl, rfl, rfl⟩, trivial, id⟩

/--
@provenance st_id="III.q33.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Assumptio", "Verbum", "Hypostasis", "PrimumInstans", "SimulTempore"]
@english_summary "In III.q33.a3, Christ's flesh was not first conceived and afterward assumed by the Word, but was assumed in the very first instant of its conception without temporal interval; this article is non-bijective with DirectResp:OBJ_2."
-/
structure AssumptioInPrimoInstantiSpec where
  event                    : EventusPrimiInstantis
  assumedBeforeConception  : Bool
  assumedInFirstInstant    : Bool

def q33_a3_spec : AssumptioInPrimoInstantiSpec where
  event                   := .assumptioAVerbo
  assumedBeforeConception := false
  assumedInFirstInstant   := true

theorem q33_a3_assumptio_in_primo_instanti_et_non_bijective :
    q33_a3_spec.event ∈ canonicalVitaChristiTaxonomy.firstInstantEvents ∧
    q33_a3_spec.assumedBeforeConception = false ∧
    q33_a3_spec.assumedInFirstInstant = true ∧
    (recordOf .III_q33_a3).isNonBijective = true ∧
    (recordOf .III_q33_a3).directRespondeoTargets = [.obj 2] ∧
    allObjectionsCovered (recordOf .III_q33_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q33.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Miraculum", "Natura", "Simpliciter", "SecundumQuid", "PrincipiumActivum"]
@english_summary "In III.q33.a4, Christ's conception was miraculous simpliciter because its active principle (the Holy Ghost) and instantaneous formation transcended nature, though natural secundum quid with respect to the passive maternal matter."
-/
structure ConceptioMiraculosaSpec where
  absoluteQualification : QualificatioConceptionis
  relativeQualification : QualificatioConceptionis

def q33_a4_spec : ConceptioMiraculosaSpec where
  absoluteQualification := .simpliciterMiraculosa_principiumActivum
  relativeQualification := .secundumQuidNaturalis_principiumPassivum

theorem q33_a4_conceptio_simpliciter_miraculosa :
    q33_a4_spec.absoluteQualification ≠ q33_a4_spec.relativeQualification ∧
    q33_a4_spec.absoluteQualification = .simpliciterMiraculosa_principiumActivum ∧
    q33_a4_spec.relativeQualification = .secundumQuidNaturalis_principiumPassivum ∧
    (recordOf .III_q33_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q33_a4) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q34.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Sanctificatio", "Gratia", "Habitus", "PrimumInstans", "UnioHypostatica"]
@english_summary "In III.q34.a1, Christ was sanctified by the fullness of habitual grace in the very first instant of His conception, since from that first instant His human soul was hypostatically united to the Word."
-/
structure SanctificatioChristiSpec where
  sectionTag            : SectioConceptionisEtNativitatis
  event                 : EventusPrimiInstantis
  fullnessInFirstInstant : Bool

def q34_a1_spec : SanctificatioChristiSpec where
  sectionTag             := sectioOf .III_q34_a1
  event                  := .sanctificatioPerGratiam
  fullnessInFirstInstant := true

theorem q34_a1_sanctificatio_in_primo_instanti :
    q34_a1_spec.sectionTag = .perfectioProlisConceptae ∧
    q34_a1_spec.event ∈ canonicalVitaChristiTaxonomy.firstInstantEvents ∧
    q34_a1_spec.fullnessInFirstInstant = true ∧
    (recordOf .III_q34_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q34_a1) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q34.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LiberumArbitrium", "ActusSecundus", "Gratia", "Sapientia", "PrimumInstans"]
@english_summary "In III.q34.a2, Christ as man had the actual use (actus secundus) of free-will in the first instant of His conception, possessing full infused perfection of intellect and will unimpeded by bodily infancy."
-/
structure UsusLiberiArbitriiSpec where
  event                : EventusPrimiInstantis
  hasActusSecundusFreeWill : Bool
  impededByInfancy     : Bool

def q34_a2_spec : UsusLiberiArbitriiSpec where
  event                    := .ususLiberiArbitrii
  hasActusSecundusFreeWill := true
  impededByInfancy         := false

theorem q34_a2_usus_liberi_arbitrii_in_primo_instanti :
    q34_a2_spec.event ∈ canonicalVitaChristiTaxonomy.firstInstantEvents ∧
    q34_a2_spec.hasActusSecundusFreeWill = true ∧
    q34_a2_spec.impededByInfancy = false ∧
    (recordOf .III_q34_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q34_a2) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q34.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Meritum", "Gratia", "LiberumArbitrium", "Iustitia", "PrimumInstans"]
@english_summary "In III.q34.a3, having both sanctifying grace and the active use of free-will in the first instant of His conception, Christ truly merited in that first instant, though not what He already possessed from the beginning."
-/
structure MeritumInPrimoInstantiSpec where
  event                  : EventusPrimiInstantis
  couldMeritInFirstInstant : Bool
  meritedAlreadyPossessed : Bool

def q34_a3_spec : MeritumInPrimoInstantiSpec where
  event                    := .actusMerendi
  couldMeritInFirstInstant := true
  meritedAlreadyPossessed  := false

theorem q34_a3_christus_meruit_in_primo_instanti :
    q34_a3_spec.event ∈ canonicalVitaChristiTaxonomy.firstInstantEvents ∧
    q34_a3_spec.couldMeritInFirstInstant = true ∧
    q34_a3_spec.meritedAlreadyPossessed = false ∧
    (recordOf .III_q34_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q34_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q34.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Comprehensor", "Viator", "VisioBeatifica", "Esse", "PrimumInstans"]
@english_summary "In III.q34.a4, Christ was a perfect comprehensor enjoying the beatific vision in the first instant of His conception while simultaneously a viator as to His passible body; this article is non-bijective with DirectResp:OBJ_2."
-/
structure ComprehensorInPrimoInstantiSpec where
  event                : EventusPrimiInstantis
  isComprehensor       : Bool
  simulViatorPassibilis : Bool

def q34_a4_spec : ComprehensorInPrimoInstantiSpec where
  event                 := .visioBeatificaComprehensoris
  isComprehensor        := true
  simulViatorPassibilis := true

theorem q34_a4_comprehensor_et_non_bijective :
    q34_a4_spec.event ∈ canonicalVitaChristiTaxonomy.firstInstantEvents ∧
    q34_a4_spec.isComprehensor = true ∧
    q34_a4_spec.simulViatorPassibilis = true ∧
    (recordOf .III_q34_a4).isNonBijective = true ∧
    (recordOf .III_q34_a4).directRespondeoTargets = [.obj 2] ∧
    allObjectionsCovered (recordOf .III_q34_a4) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q35.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Nativitas", "Persona", "Suppositum", "Natura", "PerSe", "Esse"]
@english_summary "In III.q35.a1, nativity regards the person or suppositum per se as the subject that is born, while it regards the nature as the term in which the person is born."
-/
structure NativitasPersonaeEtNaturaeSpec where
  sectionTag     : SectioConceptionisEtNativitatis
  subjectOfBirth : LocusNativitatis
  termOfBirth    : LocusNativitatis

def q35_a1_spec : NativitasPersonaeEtNaturaeSpec where
  sectionTag     := sectioOf .III_q35_a1
  subjectOfBirth := .personaUtSubiectumQuodNascitur
  termOfBirth    := .naturaUtTerminusInQuaNascitur

theorem q35_a1_nativitas_personae_ut_subiecti :
    q35_a1_spec.sectionTag = .nativitasChristi ∧
    q35_a1_spec.subjectOfBirth ≠ q35_a1_spec.termOfBirth ∧
    q35_a1_spec.subjectOfBirth = .personaUtSubiectumQuodNascitur ∧
    (recordOf .III_q35_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q35_a1) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q35.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NativitasTemporalis", "NativitasAeterna", "Hypostasis", "Natura", "Suppositum"]
@english_summary "In III.q35.a2, a temporal nativity from the Virgin must be attributed to Christ alongside His eternal nativity from the Father, because both nativities terminate in the one divine hypostasis according to two distinct natures."
-/
structure DuplexNativitasSpec where
  nativities : List NativitasChristi
  singleHypostasis : Bool

def q35_a2_spec : DuplexNativitasSpec where
  nativities       := canonicalVitaChristiTaxonomy.nativityPair
  singleHypostasis := true

theorem q35_a2_nativitas_temporalis_et_aeterna :
    q35_a2_spec.nativities.length = 2 ∧
    .aeternaExPatre_naturaDivina ∈ q35_a2_spec.nativities ∧
    .temporalisExMatre_naturaHumana ∈ q35_a2_spec.nativities ∧
    q35_a2_spec.singleHypostasis = true ∧
    (recordOf .III_q35_a2).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q35_a2) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q35.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Maternitas", "BeataVirgo", "NativitasTemporalis", "NaturaHumana", "Materia"]
@english_summary "In III.q35.a3, the Blessed Virgin is truly and properly the Mother of Christ according to His temporal nativity, having supplied the matter of His human body and conceived and borne Him."
-/
structure MaternitasTemporalisSpec where
  isTrueMotherByTemporalBirth : Bool
  suppliedMaternalMatter      : Bool

def q35_a3_spec : MaternitasTemporalisSpec where
  isTrueMotherByTemporalBirth := true
  suppliedMaternalMatter      := true

theorem q35_a3_beata_virgo_mater_christi :
    q35_a3_spec.isTrueMotherByTemporalBirth = true ∧
    q35_a3_spec.suppliedMaternalMatter = true ∧
    (recordOf .III_q35_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q35_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q35.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MaterDei", "Theotokos", "Hypostasis", "Persona", "Natura", "UnioHypostatica"]
@english_summary "In III.q35.a4, against Nestorius, the Blessed Virgin must be called Mother of God (Mater Dei) because nativity pertains to the person/hypostasis, and the very Person conceived and born of her according to human nature is God."
-/
structure MaterDeiSpec where
  isMaterDei               : Bool
  groundedInPersonSubject  : Bool
  motherOfDivineNature     : Bool

def q35_a4_spec : MaterDeiSpec where
  isMaterDei              := true
  groundedInPersonSubject := true
  motherOfDivineNature    := false

theorem q35_a4_beata_virgo_mater_dei :
    q35_a4_spec.isMaterDei = true ∧
    q35_a4_spec.groundedInPersonSubject = true ∧
    q35_a4_spec.motherOfDivineNature = false ∧
    (recordOf .III_q35_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q35_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q35.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Filiatio", "Suppositum", "RelatioRealis", "RelatioRationis", "Hypostasis"]
@english_summary "In III.q35.a5, because real filiation is a personal property belonging to the suppositum, Christ has only one real personal filiation (eternal, to the Father), while His temporal relation to His Mother does not multiply personal filiations."
-/
structure UnaFiliatioInChristoSpec where
  realPersonalFiliationsCount : Nat
  realMaternityInMary         : Bool

def q35_a5_spec : UnaFiliatioInChristoSpec where
  realPersonalFiliationsCount := 1
  realMaternityInMary         := true

theorem q35_a5_una_filiatio_personalis :
    q35_a5_spec.realPersonalFiliationsCount = 1 ∧
    q35_a5_spec.realMaternityInMary = true ∧
    (recordOf .III_q35_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q35_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q35.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PartusSineDolore", "Virginitas", "Integritas", "Miraculum", "Concupiscentia"]
@english_summary "In III.q35.a6, Christ was born without His Mother suffering pain or corruption: pain belongs to Eve's curse upon carnal conception, whereas Christ was conceived without concupiscence and issued miraculously from an intact womb."
-/
structure PartusSineDoloreSpec where
  birthWithoutPain     : Bool
  miraculousIntegrity  : Bool

def q35_a6_spec : PartusSineDoloreSpec where
  birthWithoutPain    := true
  miraculousIntegrity := true

theorem q35_a6_christus_natus_sine_dolore_matris :
    q35_a6_spec.birthWithoutPain = true ∧
    q35_a6_spec.miraculousIntegrity = true ∧
    (recordOf .III_q35_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q35_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q35.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Bethlehem", "Conveniens", "Prophetia", "David", "Paupertas"]
@english_summary "In III.q35.a7, it was fitting (ex convenientia) that Christ be born in Bethlehem—signifying 'House of Bread'—to fulfill Micah's prophecy, manifest His Davidic lineage, submit to the Roman census, and commend poverty in a manger."
-/
structure NativitasInBethlehemSpec where
  bornInBethlehem    : Bool
  fulfillsMicah      : Bool
  isConvenientNotAbs : Bool

def q35_a7_spec : NativitasInBethlehemSpec where
  bornInBethlehem    := true
  fulfillsMicah      := true
  isConvenientNotAbs := true

theorem q35_a7_nativitas_in_bethlehem_ex_convenientia :
    q35_a7_spec.bornInBethlehem = true ∧
    q35_a7_spec.fulfillsMicah = true ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q35_a7_spec.isConvenientNotAbs = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q35_a7_spec.isConvenientNotAbs = true) ∧
    allObjectionsCovered (recordOf .III_q35_a7) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q35.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PlenitudoTemporis", "Conveniens", "Lex", "Gratia", "Historia"]
@english_summary "In III.q35.a8, Christ was born at the fitting 'fullness of time' (ex convenientia): when human pride in law and philosophy had revealed its need for grace, under Roman peace for the Gospel's spread, and at winter midnight symbolizing rising light."
-/
structure TempusNativitatisSpec where
  fullnessOfTime     : Bool
  fittingHistoricalEra : Bool
  isConvenientNotAbs : Bool

def q35_a8_spec : TempusNativitatisSpec where
  fullnessOfTime       := true
  fittingHistoricalEra := true
  isConvenientNotAbs   := true

theorem q35_a8_tempus_conveniens_nativitatis :
    q35_a8_spec.fullnessOfTime = true ∧
    q35_a8_spec.fittingHistoricalEra = true ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q35_a8_spec.isConvenientNotAbs = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q35_a8_spec.isConvenientNotAbs = true) ∧
    allObjectionsCovered (recordOf .III_q35_a8) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Manifestatio", "Fides", "Passio", "Conveniens", "Humilitas"]
@english_summary "In III.q36.a1, Christ's birth ought not to have been manifested to all immediately: universal immediate manifestation would have hindered the Passion, diminished the merit of faith, and obscured the truth of His assumed humanity."
-/
structure NonManifestandaOmnibusSpec where
  sectionTag             : SectioConceptionisEtNativitatis
  manifestedToAllAtOnce  : Bool
  protectsMeritOfFaith   : Bool

def q36_a1_spec : NonManifestandaOmnibusSpec where
  sectionTag            := sectioOf .III_q36_a1
  manifestedToAllAtOnce := false
  protectsMeritOfFaith  := true

theorem q36_a1_nativitas_non_manifestanda_omnibus :
    q36_a1_spec.sectionTag = .manifestatioChristiNati ∧
    q36_a1_spec.manifestedToAllAtOnce = false ∧
    q36_a1_spec.protectsMeritOfFaith = true ∧
    (recordOf .III_q36_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q36_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q36.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Manifestatio", "Testimonium", "Salus", "Conveniens", "Fides"]
@english_summary "In III.q36.a2, Christ's birth had to be manifested to some witnesses so that His coming might bear fruit for salvation and be attested in the world; this article has non-bijective many-to-many Disputatio topology."
-/
structure ManifestandaAliquibusSpec where
  manifestedToSome     : Bool
  witnessesForSalvation : Bool

def q36_a2_spec : ManifestandaAliquibusSpec where
  manifestedToSome      := true
  witnessesForSalvation := true

theorem q36_a2_manifestanda_aliquibus_et_non_bijective :
    q36_a2_spec.manifestedToSome = true ∧
    q36_a2_spec.witnessesForSalvation = true ∧
    (recordOf .III_q36_a2).isNonBijective = true ∧
    (recordOf .III_q36_a2).resolutions.length = 3 ∧
    allObjectionsCovered (recordOf .III_q36_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q36.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Pastores", "Magi", "Iudaei", "Gentes", "Simeon", "Anna", "Conveniens"]
@english_summary "In III.q36.a3, the recipients of the birth's manifestation were fittingly chosen from every human condition—Jews and Gentiles, poor shepherds and wise Magi, men and women (Simeon and Anna)—signifying universal salvation."
-/
structure ElectioTestiumSpec where
  includesJewsAndGentiles : Bool
  includesAllConditions   : Bool
  recipientGroups         : List GradusManifestationis

def q36_a3_spec : ElectioTestiumSpec where
  includesJewsAndGentiles := true
  includesAllConditions   := true
  recipientGroups         := canonicalVitaChristiTaxonomy.manifestationOrder

theorem q36_a3_testes_convenienter_electi :
    q36_a3_spec.includesJewsAndGentiles = true ∧
    q36_a3_spec.includesAllConditions = true ∧
    q36_a3_spec.recipientGroups.length = 3 ∧
    (recordOf .III_q36_a3).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q36_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q36.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Infantia", "ManifestatioPerAlios", "VeritasHumanitatis", "Conveniens"]
@english_summary "In III.q36.a4, Christ fittingly refrained from proclaiming His own birth in infancy and willed to be manifested by others, both to safeguard the credibility of His true human infancy and to uphold humble order."
-/
structure ManifestatioPerAliosSpec where
  manifestedByOthersInInfancy : Bool
  protectsTruthOfInfancy      : Bool

def q36_a4_spec : ManifestatioPerAliosSpec where
  manifestedByOthersInInfancy := true
  protectsTruthOfInfancy      := true

theorem q36_a4_manifestatio_per_alios :
    q36_a4_spec.manifestedByOthersInInfancy = true ∧
    q36_a4_spec.protectsTruthOfInfancy = true ∧
    (recordOf .III_q36_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q36_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q36.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Angeli", "Stella", "Pastores", "Magi", "PaedagogiaDivina", "Conveniens"]
@english_summary "In III.q36.a5, Christ's birth was fittingly announced to Jewish shepherds by rational angels (accustomed to Scripture and angelic visions) and to Gentile Magi by a visible star (accustomed to astronomical observation)."
-/
structure MediaManifestationisSpec where
  angelsForShepherds : Bool
  starForMagi        : Bool
  isConvenientNotAbs : Bool

def q36_a5_spec : MediaManifestationisSpec where
  angelsForShepherds := true
  starForMagi        := true
  isConvenientNotAbs := true

theorem q36_a5_manifestatio_per_angelos_et_stellam :
    q36_a5_spec.angelsForShepherds = true ∧
    q36_a5_spec.starForMagi = true ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q36_a5_spec.isConvenientNotAbs = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q36_a5_spec.isConvenientNotAbs = true) ∧
    (recordOf .III_q36_a5).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q36_a5) = true :=
  ⟨rfl, rfl, rfl, id, rfl, rfl⟩

/--
@provenance st_id="III.q36.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OrdoManifestationis", "Epiphania", "Pastores", "Magi", "Templum", "Conveniens"]
@english_summary "In III.q36.a6, the manifestation followed a fitting salvific-historical order: first to Jewish shepherds on the day of birth ('to the Jew first'), then to Gentile Magi from afar, and afterward to Simeon and Anna in the Temple."
-/
structure OrdoManifestationisSpec where
  orderedStages : List GradusManifestationis
  firstStage    : GradusManifestationis
  secondStage   : GradusManifestationis
  thirdStage    : GradusManifestationis

def q36_a6_spec : OrdoManifestationisSpec where
  orderedStages := canonicalVitaChristiTaxonomy.manifestationOrder
  firstStage    := .pastoribusIudaeisPerAngelos
  secondStage   := .magisGentibusPerStellam
  thirdStage    := .simeoniEtAnnaeInTemplo

theorem q36_a6_ordo_conveniens_manifestationis :
    q36_a6_spec.orderedStages.length = 3 ∧
    q36_a6_spec.firstStage ≠ q36_a6_spec.secondStage ∧
    q36_a6_spec.secondStage ≠ q36_a6_spec.thirdStage ∧
    (recordOf .III_q36_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q36_a6) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q36.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["StellaMagorum", "Caelum", "Motus", "Miraculum", "CorpusLuminosum"]
@english_summary "In III.q36.a7, the star that guided the Magi was not an ordinary star of the heavenly system, as shown by its daytime visibility, southward course, and stopping over the house, but a newly created miraculous luminous body."
-/
structure StellaMagorumSpec where
  ordinaryCelestialStar : Bool
  newlyCreatedMiraculous : Bool
  distinctiveMotion     : Bool

def q36_a7_spec : StellaMagorumSpec where
  ordinaryCelestialStar  := false
  newlyCreatedMiraculous := true
  distinctiveMotion      := true

theorem q36_a7_stella_non_de_systemate_caelesti :
    q36_a7_spec.ordinaryCelestialStar = false ∧
    q36_a7_spec.newlyCreatedMiraculous = true ∧
    q36_a7_spec.distinctiveMotion = true ∧
    (recordOf .III_q36_a7).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q36_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q36.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["AdoratioMagorum", "Munera", "Aurum", "Thus", "Myrrha", "PrimitiaeGentium", "Conveniens"]
@english_summary "In III.q36.a8, it was fitting that the Magi, moved by the star, prophetic expectation, and interior divine inspiration, came as firstfruits of the Gentiles to adore Christ and offer gold to the King, frankincense to God, and myrrh to the mortal Redeemer."
-/
structure AdoratioMagorumSpec where
  gifts               : List MunusMagorum
  firstfruitsGentiles : Bool
  interiorInspiration : Bool

def q36_a8_spec : AdoratioMagorumSpec where
  gifts               := canonicalVitaChristiTaxonomy.magiGifts
  firstfruitsGentiles := true
  interiorInspiration := true

theorem q36_a8_magi_adorantes_et_munera :
    q36_a8_spec.gifts.length = 3 ∧
    .aurum_Regi ∈ q36_a8_spec.gifts ∧
    .thus_Deo ∈ q36_a8_spec.gifts ∧
    .myrrha_MortaliRedemptori ∈ q36_a8_spec.gifts ∧
    q36_a8_spec.firstfruitsGentiles = true ∧
    q36_a8_spec.interiorInspiration = true ∧
    (recordOf .III_q36_a8).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q36_a8) = true :=
  ⟨rfl, by decide, by decide, by decide, rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.III_Q32_Q36_VitaChristi
