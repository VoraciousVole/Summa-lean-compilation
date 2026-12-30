import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="III.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Virtus", "NecessariumExSuppositione", "Possibile", "Simpliciter", "Ratio", "Essentia", "Fruitio", "Persona", "Natura", "Suppositum", "Hypostasis"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Tertia Pars, Questions 42-46 (III_Q42_Q46_VitaChristi, 28 articles): Christ's preaching to Jews and Gentiles, public unwritten teaching, miracles by divine power across the fourfold hierarchy of creation, the Transfiguration's transient glory and Trinitarian witnesses, and the Passion's suppositional necessity, fittingness on the Cross, generality of suffering, supreme pain, simultaneous beatific fruition and lower-soul sorrow, historical time and place, and attribution to the divine Suppositum rather than the impassible divine nature."
-/

namespace FormalSumma.Structure.Tier3.III_Q42_Q46_VitaChristi

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`III.q42`–`III.q46`) -/

/-- The 28 authentic Summa articles in `III_Q42_Q46_VitaChristi` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusVitaeChristi where
  | III_q42_a1 | III_q42_a2 | III_q42_a3 | III_q42_a4
  | III_q43_a1 | III_q43_a2 | III_q43_a3 | III_q43_a4
  | III_q44_a1 | III_q44_a2 | III_q44_a3 | III_q44_a4
  | III_q45_a1 | III_q45_a2 | III_q45_a3 | III_q45_a4
  | III_q46_a1 | III_q46_a2 | III_q46_a3 | III_q46_a4
  | III_q46_a5 | III_q46_a6 | III_q46_a7 | III_q46_a8
  | III_q46_a9 | III_q46_a10 | III_q46_a11 | III_q46_a12
  deriving DecidableEq, Repr, BEq

/-- Complete enumeration of all 28 articles in `III_Q42_Q46_VitaChristi`. -/
def allArticles : List ArticulusVitaeChristi :=
  [ .III_q42_a1, .III_q42_a2, .III_q42_a3, .III_q42_a4
  , .III_q43_a1, .III_q43_a2, .III_q43_a3, .III_q43_a4
  , .III_q44_a1, .III_q44_a2, .III_q44_a3, .III_q44_a4
  , .III_q45_a1, .III_q45_a2, .III_q45_a3, .III_q45_a4
  , .III_q46_a1, .III_q46_a2, .III_q46_a3, .III_q46_a4
  , .III_q46_a5, .III_q46_a6, .III_q46_a7, .III_q46_a8
  , .III_q46_a9, .III_q46_a10, .III_q46_a11, .III_q46_a12
  ]

theorem allArticles_count : allArticles.length = 28 := rfl

/-- Exact `ArticleRecord` structural metadata matching `TertiaPars` and the Disputatio packet. -/
def recordOf : ArticulusVitaeChristi → ArticleRecord
  | .III_q42_a1 =>
      { stId := "III.q42.a1", part := .III, question := 42, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q42_a2 =>
      { stId := "III.q42.a2", part := .III, question := 42, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q42_a3 =>
      { stId := "III.q42.a3", part := .III, question := 42, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q42_a4 =>
      { stId := "III.q42.a4", part := .III, question := 42, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q43_a1 =>
      { stId := "III.q43.a1", part := .III, question := 43, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q43_a2 =>
      { stId := "III.q43.a2", part := .III, question := 43, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q43_a3 =>
      { stId := "III.q43.a3", part := .III, question := 43, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q43_a4 =>
      { stId := "III.q43.a4", part := .III, question := 43, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q44_a1 =>
      { stId := "III.q44.a1", part := .III, question := 44, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q44_a2 =>
      { stId := "III.q44.a2", part := .III, question := 44, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q44_a3 =>
      { stId := "III.q44.a3", part := .III, question := 44, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q44_a4 =>
      { stId := "III.q44.a4", part := .III, question := 44, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q45_a1 =>
      { stId := "III.q45.a1", part := .III, question := 45, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q45_a2 =>
      { stId := "III.q45.a2", part := .III, question := 45, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q45_a3 =>
      { stId := "III.q45.a3", part := .III, question := 45, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q45_a4 =>
      { stId := "III.q45.a4", part := .III, question := 45, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a1 =>
      { stId := "III.q46.a1", part := .III, question := 46, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a2 =>
      { stId := "III.q46.a2", part := .III, question := 46, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a3 =>
      { stId := "III.q46.a3", part := .III, question := 46, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a4 =>
      { stId := "III.q46.a4", part := .III, question := 46, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a5 =>
      { stId := "III.q46.a5", part := .III, question := 46, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q46_a6 =>
      { stId := "III.q46.a6", part := .III, question := 46, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 6, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩, ⟨[.obj 6], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a7 =>
      { stId := "III.q46.a7", part := .III, question := 46, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a8 =>
      { stId := "III.q46.a8", part := .III, question := 46, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a9 =>
      { stId := "III.q46.a9", part := .III, question := 46, article := 9
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a10 =>
      { stId := "III.q46.a10", part := .III, question := 46, article := 10
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a11 =>
      { stId := "III.q46.a11", part := .III, question := 46, article := 11
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q46_a12 =>
      { stId := "III.q46.a12", part := .III, question := 46, article := 12
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection in all 28 articles is covered by a reply resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 1 article (`III.q46.a5`) in `III_Q42_Q46_VitaChristi` has non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_1 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 1 := rfl

/-- Zero articles in `III_Q42_Q46_VitaChristi` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The five thematic divisions of `III.q42`–`III.q46` concerning Christ's teaching, miracles, Transfiguration, and Passion. -/
inductive SectioDoctrinaEtPassioChristi where
  | doctrinaChristi
  | miraculaInGenerali
  | miraculaInSpecie
  | transfiguratio
  | passioChristi
  deriving DecidableEq, Repr

/-- Distinction of audiences in Christ's preaching (`ST III, q. 42, a. 1`). -/
inductive DestinatariusPraedicationis where
  | iudaeiPerPraesentiamCorporalem
  | gentesPerApostolosPostResurrectionem
  deriving DecidableEq, Repr

/-- Twofold classification of scandal in Christ's public preaching (`ST III, q. 42, a. 2`). -/
inductive GenusScandali where
  | scandalumPusillorumExInfirmitate
  | scandalumPharisaeorumExMalitia
  deriving DecidableEq, Repr

/-- Fourfold cosmological hierarchy of creatures over which Christ worked miracles (`ST III, q. 44, a. 1`–`a. 4`). -/
inductive OrdoCreaturarumMiraculi where
  | substantiaeSpirituales
  | corporaCaelestia
  | homines
  | creaturaeIrrationales
  deriving DecidableEq, Repr

/-- Distinction between essence and mode of being of the Transfiguration's clarity (`ST III, q. 45, a. 2`). -/
inductive ModusClaritatisTransfigurationis where
  | claritasGloriaeSecundumEssentiam
  | passioTransiensNonQualitasQuiescens
  deriving DecidableEq, Repr

/-- Aristotelian-Thomistic threefold distinction of necessity applied to Christ's Passion (`ST III, q. 46, a. 1`). -/
inductive GenusNecessitatisPassionis where
  | necessitasCoactionis
  | necessitasNaturaeAbsoluta
  | necessitasExSuppositioneFinis
  deriving DecidableEq, Repr

/-- Distinction of divine power regarding alternative modes of human redemption (`ST III, q. 46, a. 2`). -/
inductive RatioPotentiaeDivinae where
  | potentiaAbsolutaSimpliciter
  | potentiaOrdinataExSuppositione
  deriving DecidableEq, Repr

/-- Distinction between totality of genus vs. totality of species in Christ's sufferings (`ST III, q. 46, a. 5`). -/
inductive AmbitusGeneralitatisPassionis where
  | secundumOmneGenusPassionis
  | nonSecundumOmnemSpeciemSingularem
  deriving DecidableEq, Repr

/-- Subject-distinctions for Christ's soul, body, Person, and divine nature during the Passion (`ST III, q. 46, a. 7, 8, 12`). -/
inductive SubjectumPassionisEtFruitionis where
  | essentiaAnimaeEtRatioSuperior
  | ratioInferiorEtAppetitusSensitivus
  | suppositumPersonaFiliiDei
  | naturaDivinaImpassibilis
  deriving DecidableEq, Repr

/-- Assignment of each article to its thematic section in `III.q42`–`III.q46`. -/
def sectioOf : ArticulusVitaeChristi → SectioDoctrinaEtPassioChristi
  | .III_q42_a1 | .III_q42_a2 | .III_q42_a3 | .III_q42_a4 => .doctrinaChristi
  | .III_q43_a1 | .III_q43_a2 | .III_q43_a3 | .III_q43_a4 => .miraculaInGenerali
  | .III_q44_a1 | .III_q44_a2 | .III_q44_a3 | .III_q44_a4 => .miraculaInSpecie
  | .III_q45_a1 | .III_q45_a2 | .III_q45_a3 | .III_q45_a4 => .transfiguratio
  | .III_q46_a1 | .III_q46_a2 | .III_q46_a3 | .III_q46_a4
  | .III_q46_a5 | .III_q46_a6 | .III_q46_a7 | .III_q46_a8
  | .III_q46_a9 | .III_q46_a10 | .III_q46_a11 | .III_q46_a12 => .passioChristi

/-- Exegetical/historical taxonomy structure organizing all doctrinal and structural invariants of `III_Q42_Q46_VitaChristi`. -/
structure VitaChristiDoctrinaPassioTaxonomy where
  articles                           : List ArticulusVitaeChristi
  record                             : ArticulusVitaeChristi → ArticleRecord
  sectionOf                          : ArticulusVitaeChristi → SectioDoctrinaEtPassioChristi
  allCovered                         : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                      : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                       : ∀ a, (record a).authorship = .AUTHENTIC_ST
  nonBijectiveOnlyQ46A5              : ∀ a, (record a).isNonBijective = true ↔ a = .III_q46_a5
  miracleHierarchy                   : List OrdoCreaturarumMiraculi
  fourMiracleOrders                  : miracleHierarchy.length = 4
  passionNecessityApplies            : GenusNecessitatisPassionis → Bool
  passionOnlySuppositional           : passionNecessityApplies .necessitasCoactionis = false ∧
                                       passionNecessityApplies .necessitasNaturaeAbsoluta = false ∧
                                       passionNecessityApplies .necessitasExSuppositioneFinis = true
  subjectSuffers                     : SubjectumPassionisEtFruitionis → Bool
  subjectEnjoysFruition              : SubjectumPassionisEtFruitionis → Bool
  passionAndFruitionSplit            : subjectEnjoysFruition .essentiaAnimaeEtRatioSuperior = true ∧
                                       subjectSuffers .ratioInferiorEtAppetitusSensitivus = true
  idiomCommunication                 : subjectSuffers .suppositumPersonaFiliiDei = true ∧
                                       subjectSuffers .naturaDivinaImpassibilis = false
  modalis                            : OrdoModalis
  passioOrderContingent              : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `VitaChristiDoctrinaPassioTaxonomy` grounded in `ST III, q. 42`–`q. 46`. -/
def canonicalVitaChristiTaxonomy : VitaChristiDoctrinaPassioTaxonomy where
  articles := allArticles
  record := recordOf
  sectionOf := sectioOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  nonBijectiveOnlyQ46A5 := by
    intro a
    cases a <;> simp [recordOf]
  miracleHierarchy :=
    [ .substantiaeSpirituales
    , .corporaCaelestia
    , .homines
    , .creaturaeIrrationales ]
  fourMiracleOrders := rfl
  passionNecessityApplies := fun
    | .necessitasCoactionis          => false
    | .necessitasNaturaeAbsoluta     => false
    | .necessitasExSuppositioneFinis => true
  passionOnlySuppositional := ⟨rfl, rfl, rfl⟩
  subjectSuffers := fun
    | .essentiaAnimaeEtRatioSuperior      => false
    | .ratioInferiorEtAppetitusSensitivus => true
    | .suppositumPersonaFiliiDei          => true
    | .naturaDivinaImpassibilis           => false
  subjectEnjoysFruition := fun
    | .essentiaAnimaeEtRatioSuperior      => true
    | .ratioInferiorEtAppetitusSensitivus => false
    | .suppositumPersonaFiliiDei          => true
    | .naturaDivinaImpassibilis           => false
  passionAndFruitionSplit := ⟨rfl, rfl⟩
  idiomCommunication := ⟨rfl, rfl⟩
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  passioOrderContingent := by
    refine ⟨sectioOf .III_q46_a3 = .passioChristi, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `III_Q42_Q46_VitaChristi` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the salvific fittingness (`conveniens`) of Christ's unwritten preaching, miracles, Transfiguration, and Passion on the Cross
does not collapse into absolute metaphysical necessity (`necessariumAbsolute`), preserving divine freedom (`potentia absoluta`)
alongside suppositional necessity (`necessariumExSuppositione`).
-/
theorem passio_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalVitaChristiTaxonomy.modalis.conveniens (sectioOf .III_q46_a3 = .passioChristi) ∧
     ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q46_a3 = .passioChristi) ∧
     canonicalVitaChristiTaxonomy.modalis.necessariumExSuppositione (sectioOf .III_q46_a1 = .passioChristi) ∧
     canonicalVitaChristiTaxonomy.modalis.possibile (sectioOf .III_q46_a2 = .passioChristi)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl, rfl⟩

/--
Exegetical-historical modal separation (`ST III, q. 45, a. 1; q. 46, a. 1`–`a. 4`):
from `conveniens_non_est_necessariumAbsolute`, there exists a modal frame `M` in which a fitting
historical economy holds (`M.conveniens p`) and is genuinely possible (`M.possibile p`),
yet is not absolutely necessary (`¬ M.necessariumAbsolute p`).
-/
theorem doctrina_et_passio_conveniens_non_necessarium_absolute :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`III.q42.a1` .. `III.q46.a12`) -/

/--
@provenance st_id="III.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Praedicatio", "Iudaei", "Gentes", "Promissio", "Fides", "Apostoli"]
@english_summary "In III.q42.a1, it was fitting for Christ in His own bodily presence to preach only to the Jews to fulfill the promises made to the patriarchs, preserve order before the Passion, and give Gentiles greater merit of faith, while preaching to the Gentiles afterward through His apostles."
-/
structure PraedicatioAdIudaeosEtGentesSpec where
  sectionTag            : SectioDoctrinaEtPassioChristi
  bodilyMissionAudience : DestinatariusPraedicationis
  postPassionAudience   : DestinatariusPraedicationis

def q42_a1_spec : PraedicatioAdIudaeosEtGentesSpec where
  sectionTag            := sectioOf .III_q42_a1
  bodilyMissionAudience := .iudaeiPerPraesentiamCorporalem
  postPassionAudience   := .gentesPerApostolosPostResurrectionem

theorem q42_a1_praedicatio_iudaeis_et_gentibus :
    q42_a1_spec.sectionTag = .doctrinaChristi ∧
    q42_a1_spec.bodilyMissionAudience ≠ q42_a1_spec.postPassionAudience ∧
    (recordOf .III_q42_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q42_a1) = true :=
  ⟨rfl, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q42.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Scandalum", "Veritas", "Pusilli", "Pharisaei", "Malitia", "Praedicatio"]
@english_summary "In III.q42.a2, Christ avoided the scandal of the weak arising from ignorance or infirmity, yet rightly did not suppress saving truth to avoid offending malicious Pharisees who took scandal out of envy and hatred."
-/
structure VitatioScandaliSpec where
  avoidWeakScandal     : GenusScandali → Bool
  forsakesTruthForMalice : Bool

def q42_a2_spec : VitatioScandaliSpec where
  avoidWeakScandal := fun
    | .scandalumPusillorumExInfirmitate => true
    | .scandalumPharisaeorumExMalitia   => false
  forsakesTruthForMalice := false

theorem q42_a2_scandalum_pharisaeorum_non_vitandum :
    q42_a2_spec.avoidWeakScandal .scandalumPusillorumExInfirmitate = true ∧
    q42_a2_spec.avoidWeakScandal .scandalumPharisaeorumExMalitia = false ∧
    q42_a2_spec.forsakesTruthForMalice = false ∧
    (recordOf .III_q42_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q42_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q42.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Publice", "Occulte", "Parabola", "Discipuli", "Veritas", "Praedicatio"]
@english_summary "In III.q42.a3, Christ taught openly as to the substance of His doctrine, hiding nothing in secret sects, yet adapted His mode and timing to His hearers—speaking in parables to the crowds while explaining mysteries privately to His disciples."
-/
structure DocerePubliceSpec where
  openInSubstance        : Bool
  adaptedModeInParables  : Bool
  privateExplanationToDisciples : Bool

def q42_a3_spec : DocerePubliceSpec where
  openInSubstance               := true
  adaptedModeInParables         := true
  privateExplanationToDisciples := true

theorem q42_a3_doctrina_publica_et_adaptata :
    q42_a3_spec.openInSubstance = true ∧
    q42_a3_spec.adaptedModeInParables = true ∧
    q42_a3_spec.privateExplanationToDisciples = true ∧
    (recordOf .III_q42_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q42_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q42.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Scriptura", "Verbum", "Cor", "LexNova", "Apostoli", "Conveniens"]
@english_summary "In III.q42.a4, it was fitting that Christ did not commit His doctrine to writing Himself, both because the most excellent Teacher inscribes truth upon hearts rather than parchment, and because His doctrine surpasses finite books and was handed down in ordered succession through the apostles."
-/
structure DoctrinaNonScriptaSpec where
  christWroteBooks        : Bool
  threeFittingReasons     : Nat
  transmittedViaApostles  : Bool

def q42_a4_spec : DoctrinaNonScriptaSpec where
  christWroteBooks       := false
  threeFittingReasons    := 3
  transmittedViaApostles := true

theorem q42_a4_christus_non_scripsit_ex_convenientia :
    q42_a4_spec.christWroteBooks = false ∧
    q42_a4_spec.threeFittingReasons = 3 ∧
    q42_a4_spec.transmittedViaApostles = true ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q42_a4_spec.christWroteBooks = false) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q42_a4_spec.christWroteBooks = false) ∧
    allObjectionsCovered (recordOf .III_q42_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q43.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Miraculum", "Doctrina", "Fides", "Divinitas", "Virtus", "Conveniens"]
@english_summary "In III.q43.a1, it was fitting for Christ to work miracles for two principal reasons: to confirm His supernatural doctrine beyond human reason, and to manifest God's personal presence dwelling in Him."
-/
structure NecessitasConvenientiaMiraculorumSpec where
  sectionTag         : SectioDoctrinaEtPassioChristi
  confirmsDoctrine   : Bool
  manifestsGodhead   : Bool
  principalReasons   : Nat

def q43_a1_spec : NecessitasConvenientiaMiraculorumSpec where
  sectionTag       := sectioOf .III_q43_a1
  confirmsDoctrine := true
  manifestsGodhead := true
  principalReasons := 2

theorem q43_a1_miracula_ad_confirmationem_doctrinae :
    q43_a1_spec.sectionTag = .miraculaInGenerali ∧
    q43_a1_spec.confirmsDoctrine = true ∧
    q43_a1_spec.manifestsGodhead = true ∧
    q43_a1_spec.principalReasons = 2 ∧
    allObjectionsCovered (recordOf .III_q43_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q43.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VirtusDivina", "InstrumentumConiunctum", "NaturaHumana", "Miraculum", "Potentia"]
@english_summary "In III.q43.a2, true miracles exceed every created power and can be worked solely by divine power; hence Christ wrought His miracles by His own divine power using His human nature as an instrument united to the Godhead."
-/
structure VirtusDivinaMiraculorumSpec where
  workedByDivinePower         : Bool
  humanNatureAsUnitedInstrument : Bool
  achievableByCreatedPower    : Bool

def q43_a2_spec : VirtusDivinaMiraculorumSpec where
  workedByDivinePower           := true
  humanNatureAsUnitedInstrument := true
  achievableByCreatedPower      := false

theorem q43_a2_miracula_virtute_divina :
    q43_a2_spec.workedByDivinePower = true ∧
    q43_a2_spec.humanNatureAsUnitedInstrument = true ∧
    q43_a2_spec.achievableByCreatedPower = false ∧
    (recordOf .III_q43_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q43_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q43.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CanaGalilaeae", "InitiumSignorum", "HumanitasVera", "Baptismus", "Praedicatio"]
@english_summary "In III.q43.a3, Christ truly began working miracles at the wedding feast of Cana after His baptism, rather than in infancy, so that the truth of His humanity might first be manifest and miracles might attend His public teaching."
-/
structure InitiumMiraculorumSpec where
  beganAtCanaAfterBaptism : Bool
  childhoodMiraclesAccepted : Bool

def q43_a3_spec : InitiumMiraculorumSpec where
  beganAtCanaAfterBaptism   := true
  childhoodMiraclesAccepted := false

theorem q43_a3_initium_miraculorum_in_cana :
    q43_a3_spec.beganAtCanaAfterBaptism = true ∧
    q43_a3_spec.childhoodMiraclesAccepted = false ∧
    (recordOf .III_q43_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q43_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q43.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Divinitas", "SignumSufficiens", "AuctoritasPropria", "Virtus", "Testimonium"]
@english_summary "In III.q43.a4, Christ's miracles sufficiently proved His Godhead by the transcendent nature of the works themselves, by His sovereign manner of working them on His own authority, and by the doctrine of His divine Sonship which they confirmed."
-/
structure SufficientiaMiraculorumSpec where
  proofDimensions : Nat
  byOwnAuthority  : Bool
  sufficientProof : Bool

def q43_a4_spec : SufficientiaMiraculorumSpec where
  proofDimensions := 3
  byOwnAuthority  := true
  sufficientProof := true

theorem q43_a4_miracula_sufficienter_ostendunt_divinitatem :
    q43_a4_spec.proofDimensions = 3 ∧
    q43_a4_spec.byOwnAuthority = true ∧
    q43_a4_spec.sufficientProof = true ∧
    (recordOf .III_q43_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q43_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SubstantiaeSpirituales", "Daemones", "Angeli", "Imperium", "Miraculum"]
@english_summary "In III.q44.a1, Christ fittingly wrought miracles concerning spiritual substances—receiving angelic ministry and expelling demons—to demonstrate His supreme lordship over both good and evil spirits and to liberate humanity from demonic bondage."
-/
structure MiraculaCircaSpiritualesSpec where
  sectionTag         : SectioDoctrinaEtPassioChristi
  creatureOrder      : OrdoCreaturarumMiraculi
  dominionOverSpirits : Bool

def q44_a1_spec : MiraculaCircaSpiritualesSpec where
  sectionTag          := sectioOf .III_q44_a1
  creatureOrder       := .substantiaeSpirituales
  dominionOverSpirits := true

theorem q44_a1_miracula_in_spiritualibus :
    q44_a1_spec.sectionTag = .miraculaInSpecie ∧
    q44_a1_spec.creatureOrder ∈ canonicalVitaChristiTaxonomy.miracleHierarchy ∧
    q44_a1_spec.dominionOverSpirits = true ∧
    (recordOf .III_q44_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q44_a1) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q44.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorporaCaelestia", "StellaNativitatis", "ObscuratioSolis", "OrdoUniversi", "Conveniens"]
@english_summary "In III.q44.a2, Christ fittingly wrought miracles in the heavenly bodies at His Nativity (the star) and Passion (the darkening of the sun) to testify to His cosmic sovereignty without indulging ostentatious demands."
-/
structure MiraculaCircaCaelestiaSpec where
  creatureOrder          : OrdoCreaturarumMiraculi
  starAndEclipseWitness  : Bool

def q44_a2_spec : MiraculaCircaCaelestiaSpec where
  creatureOrder         := .corporaCaelestia
  starAndEclipseWitness := true

theorem q44_a2_miracula_in_caelestibus :
    q44_a2_spec.creatureOrder ∈ canonicalVitaChristiTaxonomy.miracleHierarchy ∧
    q44_a2_spec.starAndEclipseWitness = true ∧
    (recordOf .III_q44_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q44_a2) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q44.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Homines", "Sanatio", "Misericordia", "SalusAnimaeEtCorporis", "Resurrectio"]
@english_summary "In III.q44.a3, Christ fittingly wrought miracles chiefly upon men—healing infirmities and raising the dead—because He came principally for human salvation, revealing His power to heal souls through bodily restoration."
-/
structure MiraculaCircaHominesSpec where
  creatureOrder     : OrdoCreaturarumMiraculi
  principalTarget   : Bool
  healsBodyAndSoul  : Bool

def q44_a3_spec : MiraculaCircaHominesSpec where
  creatureOrder    := .homines
  principalTarget  := true
  healsBodyAndSoul := true

theorem q44_a3_miracula_circa_homines :
    q44_a3_spec.creatureOrder ∈ canonicalVitaChristiTaxonomy.miracleHierarchy ∧
    q44_a3_spec.principalTarget = true ∧
    q44_a3_spec.healsBodyAndSoul = true ∧
    (recordOf .III_q44_a3).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q44_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q44.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CreaturaeIrrationales", "Natura", "SignumMysticum", "Creator", "Imperium"]
@english_summary "In III.q44.a4, Christ fittingly wrought miracles on irrational creatures (calming the sea, multiplying loaves, withering the fig tree) to manifest the Creator's dominion over all physical nature and signify spiritual mysteries."
-/
structure MiraculaCircaIrrationalesSpec where
  creatureOrder    : OrdoCreaturarumMiraculi
  signifiesMystery : Bool

def q44_a4_spec : MiraculaCircaIrrationalesSpec where
  creatureOrder    := .creaturaeIrrationales
  signifiesMystery := true

theorem q44_a4_miracula_circa_irrationales :
    q44_a4_spec.creatureOrder ∈ canonicalVitaChristiTaxonomy.miracleHierarchy ∧
    q44_a4_spec.signifiesMystery = true ∧
    (recordOf .III_q44_a4).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q44_a4) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q45.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Transfiguratio", "Gloria", "Passio", "Fides", "Spes", "Conveniens"]
@english_summary "In III.q45.a1, it was fitting that Christ be transfigured before His Passion so that the disciples might glimpse the glory of the kingdom toward which His Cross leads and be fortified in faith and hope against the coming scandal."
-/
structure TransfiguratioConveniensSpec where
  sectionTag         : SectioDoctrinaEtPassioChristi
  precedesPassion    : Bool
  fortifiesDisciples : Bool

def q45_a1_spec : TransfiguratioConveniensSpec where
  sectionTag         := sectioOf .III_q45_a1
  precedesPassion    := true
  fortifiesDisciples := true

theorem q45_a1_transfiguratio_ex_convenientia :
    q45_a1_spec.sectionTag = .transfiguratio ∧
    q45_a1_spec.precedesPassion = true ∧
    q45_a1_spec.fortifiesDisciples = true ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q45_a1_spec.fortifiesDisciples = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q45_a1_spec.fortifiesDisciples = true) ∧
    allObjectionsCovered (recordOf .III_q45_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ClaritasGloriosa", "Essentia", "ModusEssendi", "PassioTransiens", "QualitasQuiescens"]
@english_summary "In III.q45.a2, the brightness of the Transfiguration was truly the clarity of glory as to its essence (overflowing from Christ's Godhead and beatified soul), yet not as to its mode of being—it occurred transiently like a passing miracle rather than as a permanent impassible quality."
-/
structure ClaritasTransfigurationisSpec where
  essenceMode  : ModusClaritatisTransfigurationis
  existenceMode : ModusClaritatisTransfigurationis
  bodyRemainedPassible : Bool

def q45_a2_spec : ClaritasTransfigurationisSpec where
  essenceMode          := .claritasGloriaeSecundumEssentiam
  existenceMode        := .passioTransiensNonQualitasQuiescens
  bodyRemainedPassible := true

theorem q45_a2_claritas_gloriosa_secundum_essentiam :
    q45_a2_spec.essenceMode ≠ q45_a2_spec.existenceMode ∧
    q45_a2_spec.bodyRemainedPassible = true ∧
    (recordOf .III_q45_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q45_a2) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q45.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Testes", "Moyses", "Elias", "LexEtProphetae", "Discipuli"]
@english_summary "In III.q45.a3, the witnesses of the Transfiguration were fittingly chosen: Moses and Elias representing the Law and the Prophets (the dead and the living), together with Peter, James, and John as the three chief witnesses of the Gospel."
-/
structure TestesTransfigurationisSpec where
  oldTestamentWitnesses : Nat
  apostolicWitnesses    : Nat
  lawAndProphetsSignified : Bool

def q45_a3_spec : TestesTransfigurationisSpec where
  oldTestamentWitnesses   := 2
  apostolicWitnesses      := 3
  lawAndProphetsSignified := true

theorem q45_a3_testes_transfigurationis :
    q45_a3_spec.oldTestamentWitnesses = 2 ∧
    q45_a3_spec.apostolicWitnesses = 3 ∧
    q45_a3_spec.lawAndProphetsSignified = true ∧
    (recordOf .III_q45_a3).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q45_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VoxPaterna", "NubesLucida", "Trinitas", "FiliusDilectus", "Adoptio"]
@english_summary "In III.q45.a4, the Father's voice from the bright cloud ('This is My beloved Son, hear Him') was fittingly added to manifest the entire Trinity and confirm Christ's natural Sonship as the model of our filial adoption."
-/
structure VoxPaternaSpec where
  trinityManifested : Bool
  commandToHearHim  : Bool

def q45_a4_spec : VoxPaternaSpec where
  trinityManifested := true
  commandToHearHim  := true

theorem q45_a4_testimonium_paternae_vocis :
    q45_a4_spec.trinityManifested = true ∧
    q45_a4_spec.commandToHearHim = true ∧
    (recordOf .III_q45_a4).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q45_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NecessariumExSuppositione", "NecessitasCoactionis", "PassioChristi", "Scriptura", "Finis"]
@english_summary "In III.q46.a1, Christ's Passion was not necessary by compulsion nor by absolute metaphysical necessity on God's part, but was necessary ex suppositione—presupposing the end of human salvation, God's eternal decree, and the prophetic Scriptures."
-/
structure NecessitasPassionisSpec where
  sectionTag          : SectioDoctrinaEtPassioChristi
  necessityPredicate  : GenusNecessitatisPassionis → Bool

def q46_a1_spec : NecessitasPassionisSpec where
  sectionTag         := sectioOf .III_q46_a1
  necessityPredicate := canonicalVitaChristiTaxonomy.passionNecessityApplies

theorem q46_a1_necessitas_ex_suppositione_finis :
    q46_a1_spec.sectionTag = .passioChristi ∧
    q46_a1_spec.necessityPredicate .necessitasCoactionis = false ∧
    q46_a1_spec.necessityPredicate .necessitasNaturaeAbsoluta = false ∧
    q46_a1_spec.necessityPredicate .necessitasExSuppositioneFinis = true ∧
    canonicalVitaChristiTaxonomy.modalis.necessariumExSuppositione
      (q46_a1_spec.necessityPredicate .necessitasExSuppositioneFinis = true) ∧
    (recordOf .III_q46_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q46_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Possibile", "Simpliciter", "PotentiaAbsoluta", "PotentiaOrdinata", "Iustitia"]
@english_summary "In III.q46.a2, speaking simply and absolutely, another way of delivering mankind was possible to God's power; yet on the supposition of God's foreknowledge and ordained justice requiring full satisfaction, no other way was possible."
-/
structure AliusModusPossibilisSpec where
  possibleUnder : RatioPotentiaeDivinae → Bool

def q46_a2_spec : AliusModusPossibilisSpec where
  possibleUnder := fun
    | .potentiaAbsolutaSimpliciter   => true
    | .potentiaOrdinataExSuppositione => false

theorem q46_a2_alius_modus_possibilis_simpliciter :
    q46_a2_spec.possibleUnder .potentiaAbsolutaSimpliciter = true ∧
    q46_a2_spec.possibleUnder .potentiaOrdinataExSuppositione = false ∧
    canonicalVitaChristiTaxonomy.modalis.possibile
      (q46_a2_spec.possibleUnder .potentiaAbsolutaSimpliciter = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute
      (q46_a2_spec.possibleUnder .potentiaAbsolutaSimpliciter = true) ∧
    allObjectionsCovered (recordOf .III_q46_a2) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "ModusConvenientior", "Caritas", "Obedientia", "DignitasHumana"]
@english_summary "In III.q46.a3, no way of liberating the human race was more fitting than Christ's Passion, since it concurrently manifests divine love, models every virtue, merits grace and glory, deters sin, and enables human nature itself to conquer the devil."
-/
structure ModusConvenientiorSpec where
  concurringGoodsCount : Nat
  mostFittingWay       : Bool

def q46_a3_spec : ModusConvenientiorSpec where
  concurringGoodsCount := 5
  mostFittingWay       := true

theorem q46_a3_passio_modus_convenientior :
    q46_a3_spec.concurringGoodsCount = 5 ∧
    q46_a3_spec.mostFittingWay = true ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q46_a3_spec.mostFittingWay = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q46_a3_spec.mostFittingWay = true) ∧
    allObjectionsCovered (recordOf .III_q46_a3) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q46.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Crux", "Conveniens", "LignumVitae", "Virtus", "FiguraScripturae"]
@english_summary "In III.q46.a4, it was most fitting that Christ suffer specifically upon the Cross—as an example of every virtue, to remedy the sin of the forbidden tree by the tree of the Cross, to purify the air and draw all nations, and to fulfill prophetic figures."
-/
structure MorsCrucisSpec where
  mostFittingDeath : Bool
  reasonsCount     : Nat

def q46_a4_spec : MorsCrucisSpec where
  mostFittingDeath := true
  reasonsCount     := 7

theorem q46_a4_convenientia_crucis :
    q46_a4_spec.mostFittingDeath = true ∧
    q46_a4_spec.reasonsCount = 7 ∧
    canonicalVitaChristiTaxonomy.modalis.conveniens (q46_a4_spec.mostFittingDeath = true) ∧
    ¬ canonicalVitaChristiTaxonomy.modalis.necessariumAbsolute (q46_a4_spec.mostFittingDeath = true) ∧
    allObjectionsCovered (recordOf .III_q46_a4) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q46.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["GeneralitasPassionis", "SecundumGenus", "SecundumSpeciem", "Passio", "Sensus"]
@english_summary "In III.q46.a5, Christ endured every kind of suffering according to genus (from all classes of persons, in every external and internal good, and across all bodily members and senses), though not every individual species of suffering; this article has non-bijective Disputatio topology."
-/
structure GeneralitasPassionisSpec where
  scopeOfGenus   : AmbitusGeneralitatisPassionis
  scopeOfSpecies : AmbitusGeneralitatisPassionis

def q46_a5_spec : GeneralitasPassionisSpec where
  scopeOfGenus   := .secundumOmneGenusPassionis
  scopeOfSpecies := .nonSecundumOmnemSpeciemSingularem

theorem q46_a5_generalitas_passionis_et_non_bijective :
    q46_a5_spec.scopeOfGenus ≠ q46_a5_spec.scopeOfSpecies ∧
    (recordOf .III_q46_a5).isNonBijective = true ∧
    (recordOf .III_q46_a5).resolutions.length = 3 ∧
    allObjectionsCovered (recordOf .III_q46_a5) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["DolorMaximus", "Tristitia", "ComplexioOptima", "Ratio", "Passio"]
@english_summary "In III.q46.a6, both the bodily pain and interior sorrow of Christ's Passion were the greatest pains of this life, owing to the universality of causes, the perfection of His bodily sensibility, the absence of mitigating overflow from higher reason, and His voluntary acceptance for universal redemption."
-/
structure DolorMaximusSpec where
  bodilyPainGreatest     : Bool
  interiorSorrowGreatest : Bool
  fourContributingCauses : Nat

def q46_a6_spec : DolorMaximusSpec where
  bodilyPainGreatest     := true
  interiorSorrowGreatest := true
  fourContributingCauses := 4

theorem q46_a6_dolor_passionis_maximus :
    q46_a6_spec.bodilyPainGreatest = true ∧
    q46_a6_spec.interiorSorrowGreatest = true ∧
    q46_a6_spec.fourContributingCauses = 4 ∧
    (recordOf .III_q46_a6).numObjections = 6 ∧
    allObjectionsCovered (recordOf .III_q46_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["TotaAnima", "Essentia", "RatioSuperior", "RatioInferior", "Potentia"]
@english_summary "In III.q46.a7, Christ suffered in His whole soul as to its essence (in which all powers are rooted), though as to its powers, pain affected the sensitive appetite and lower reason rather than the higher reason in its beatific contemplation of God."
-/
structure TotaAnimaPassaSpec where
  wholeSoulByEssence       : Bool
  higherReasonAsSubject    : Bool
  lowerPowersAsSubject     : Bool

def q46_a7_spec : TotaAnimaPassaSpec where
  wholeSoulByEssence    := true
  higherReasonAsSubject := canonicalVitaChristiTaxonomy.subjectSuffers .essentiaAnimaeEtRatioSuperior
  lowerPowersAsSubject  := canonicalVitaChristiTaxonomy.subjectSuffers .ratioInferiorEtAppetitusSensitivus

theorem q46_a7_tota_anima_secundum_essentiam :
    q46_a7_spec.wholeSoulByEssence = true ∧
    q46_a7_spec.higherReasonAsSubject = false ∧
    q46_a7_spec.lowerPowersAsSubject = true ∧
    (recordOf .III_q46_a7).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q46_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Fruitio", "GaudiumBeatitudinis", "Passio", "DispensatioDivina", "RatioSuperior"]
@english_summary "In III.q46.a8, Christ's Passion did not interrupt the beatific fruition of His whole soul in its higher reason and essence, because by divine dispensation beatific joy was withheld from overflowing into the lower powers and body."
-/
structure FruitioEtPassioSimulSpec where
  fruitionUninterrupted : Bool
  overflowWithheld      : Bool

def q46_a8_spec : FruitioEtPassioSimulSpec where
  fruitionUninterrupted := canonicalVitaChristiTaxonomy.subjectEnjoysFruition .essentiaAnimaeEtRatioSuperior
  overflowWithheld      := true

theorem q46_a8_fruitio_cum_passione :
    q46_a8_spec.fruitionUninterrupted = true ∧
    q46_a8_spec.overflowWithheld = true ∧
    (recordOf .III_q46_a8).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q46_a8) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["TempusPassionis", "Pascha", "AetasIuvenilis", "Conveniens", "Figura"]
@english_summary "In III.q46.a9, Christ suffered at a fitting time: at the Passover in spring equinox and full moon, on the sixth day of the week, and in the prime of manhood (neither child nor old man), fulfilling the Paschal figure and demonstrating mature voluntary sacrifice."
-/
structure TempusPassionisSpec where
  paschalSeason   : Bool
  primeOfManhood  : Bool
  fittingTime     : Bool

def q46_a9_spec : TempusPassionisSpec where
  paschalSeason  := true
  primeOfManhood := true
  fittingTime    := true

theorem q46_a9_tempus_conveniens_passionis :
    q46_a9_spec.paschalSeason = true ∧
    q46_a9_spec.primeOfManhood = true ∧
    q46_a9_spec.fittingTime = true ∧
    (recordOf .III_q46_a9).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q46_a9) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LocusPassionis", "Ierusalem", "ExtraPortam", "Calvaria", "Sacrificium"]
@english_summary "In III.q46.a10, Christ suffered in a fitting place: at Jerusalem, the central city of Old Testament worship, yet outside the city gate on Calvary, signifying that salvation extends to the Gentiles and fulfilling the sin-offering burned outside the camp."
-/
structure LocusPassionisSpec where
  atJerusalem      : Bool
  outsideCityGate  : Bool
  universalSalvationSignified : Bool

def q46_a10_spec : LocusPassionisSpec where
  atJerusalem                 := true
  outsideCityGate             := true
  universalSalvationSignified := true

theorem q46_a10_locus_conveniens_passionis :
    q46_a10_spec.atJerusalem = true ∧
    q46_a10_spec.outsideCityGate = true ∧
    q46_a10_spec.universalSalvationSignified = true ∧
    (recordOf .III_q46_a10).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q46_a10) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Latrones", "Prophetia", "Mansuetudo", "Iudicium", "Conveniens"]
@english_summary "In III.q46.a11, although Christ's enemies crucified Him between two thieves out of malice, divine providence rendered this fitting to fulfill Isaiah's prophecy, manifest His humility, and prefigure His final judgment separating believers from unbelievers."
-/
structure CrucifixioCumLatronibusSpec where
  maliceOfPersecutors : Bool
  providentialFitness : Bool
  judgmentPrefigured  : Bool

def q46_a11_spec : CrucifixioCumLatronibusSpec where
  maliceOfPersecutors := true
  providentialFitness := true
  judgmentPrefigured  := true

theorem q46_a11_crucifixio_cum_latronibus :
    q46_a11_spec.maliceOfPersecutors = true ∧
    q46_a11_spec.providentialFitness = true ∧
    q46_a11_spec.judgmentPrefigured = true ∧
    (recordOf .III_q46_a11).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q46_a11) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q46.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Suppositum", "Persona", "Hypostasis", "Natura", "Divinitas", "CommunicatioIdiomatum"]
@english_summary "In III.q46.a12, by the communication of idioms in the hypostatic union, the Passion is truly attributed to the divine Person or Suppositum of the Son of God according to His passible human nature, but never to the impassible divine nature itself."
-/
structure PassioEtDivinitasSpec where
  attributedToSuppositum    : Bool
  attributedToDivineNature  : Bool

def q46_a12_spec : PassioEtDivinitasSpec where
  attributedToSuppositum   := canonicalVitaChristiTaxonomy.subjectSuffers .suppositumPersonaFiliiDei
  attributedToDivineNature := canonicalVitaChristiTaxonomy.subjectSuffers .naturaDivinaImpassibilis

theorem q46_a12_passio_suppositi_non_divinae_naturae :
    q46_a12_spec.attributedToSuppositum = true ∧
    q46_a12_spec.attributedToDivineNature = false ∧
    (recordOf .III_q46_a12).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q46_a12) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.III_Q42_Q46_VitaChristi
