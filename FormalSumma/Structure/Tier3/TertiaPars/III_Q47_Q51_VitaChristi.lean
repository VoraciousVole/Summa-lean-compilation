import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
Tier-3 S5 exegetical-historical formalization of Summa Theologiae Tertia Pars,
Questions 47-51 (`III_Q47_Q51_VitaChristi`, 28 articles):
- `III.q47`: Efficient and voluntary causes of Christ's Passion, obedience, Father's tradition, suffering under the Gentiles, knowledge and guilt of the persecutors;
- `III.q48`: Modes in which the Passion causes salvation (merit, superabundant satisfaction, true sacrifice, redemption, proprium of Christ as Redeemer, conjoined instrumental efficiency);
- `III.q49`: Sixfold salvific effects of the Passion (remission of sin, deliverance from the devil's power, release from debt of punishment, reconciliation with God, opening heaven's gate, Christ's fourfold exaltation);
- `III.q50`: Christ's death and the triduum (fittingness of dying, unsevered hypostatic union of the Word with dead flesh and separated soul, whether Christ was strictly `homo` during the triduum, numerical identity of His body living and dead, salvific efficacy of His death);
- `III.q51`: Christ's burial (fittingness and becoming manner of burial, incorruption of His body in the tomb, and historical synecdochic reckoning of three days and three nights).
-/

namespace FormalSumma.Structure.Tier3.III_Q47_Q51_VitaChristi

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`III.q47`–`III.q51`) -/

/-- The 28 authentic Summa articles in `III_Q47_Q51_VitaChristi` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusPassioMorsSepultura where
  | III_q47_a1 | III_q47_a2 | III_q47_a3 | III_q47_a4 | III_q47_a5 | III_q47_a6
  | III_q48_a1 | III_q48_a2 | III_q48_a3 | III_q48_a4 | III_q48_a5 | III_q48_a6
  | III_q49_a1 | III_q49_a2 | III_q49_a3 | III_q49_a4 | III_q49_a5 | III_q49_a6
  | III_q50_a1 | III_q50_a2 | III_q50_a3 | III_q50_a4 | III_q50_a5 | III_q50_a6
  | III_q51_a1 | III_q51_a2 | III_q51_a3 | III_q51_a4
  deriving DecidableEq, Repr, BEq

/-- Complete enumeration of all 28 articles in `III_Q47_Q51_VitaChristi`. -/
def allArticles : List ArticulusPassioMorsSepultura :=
  [ .III_q47_a1, .III_q47_a2, .III_q47_a3, .III_q47_a4, .III_q47_a5, .III_q47_a6
  , .III_q48_a1, .III_q48_a2, .III_q48_a3, .III_q48_a4, .III_q48_a5, .III_q48_a6
  , .III_q49_a1, .III_q49_a2, .III_q49_a3, .III_q49_a4, .III_q49_a5, .III_q49_a6
  , .III_q50_a1, .III_q50_a2, .III_q50_a3, .III_q50_a4, .III_q50_a5, .III_q50_a6
  , .III_q51_a1, .III_q51_a2, .III_q51_a3, .III_q51_a4
  ]

theorem allArticles_count : allArticles.length = 28 := rfl

/-- Exact `ArticleRecord` structural metadata matching `TertiaPars` and the Disputatio packet. -/
def recordOf : ArticulusPassioMorsSepultura → ArticleRecord
  | .III_q47_a1 =>
      { stId := "III.q47.a1", part := .III, question := 47, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q47_a2 =>
      { stId := "III.q47.a2", part := .III, question := 47, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q47_a3 =>
      { stId := "III.q47.a3", part := .III, question := 47, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q47_a4 =>
      { stId := "III.q47.a4", part := .III, question := 47, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q47_a5 =>
      { stId := "III.q47.a5", part := .III, question := 47, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q47_a6 =>
      { stId := "III.q47.a6", part := .III, question := 47, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q48_a1 =>
      { stId := "III.q48.a1", part := .III, question := 48, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q48_a2 =>
      { stId := "III.q48.a2", part := .III, question := 48, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q48_a3 =>
      { stId := "III.q48.a3", part := .III, question := 48, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q48_a4 =>
      { stId := "III.q48.a4", part := .III, question := 48, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q48_a5 =>
      { stId := "III.q48.a5", part := .III, question := 48, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q48_a6 =>
      { stId := "III.q48.a6", part := .III, question := 48, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q49_a1 =>
      { stId := "III.q49.a1", part := .III, question := 49, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q49_a2 =>
      { stId := "III.q49.a2", part := .III, question := 49, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q49_a3 =>
      { stId := "III.q49.a3", part := .III, question := 49, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q49_a4 =>
      { stId := "III.q49.a4", part := .III, question := 49, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q49_a5 =>
      { stId := "III.q49.a5", part := .III, question := 49, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q49_a6 =>
      { stId := "III.q49.a6", part := .III, question := 49, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q50_a1 =>
      { stId := "III.q50.a1", part := .III, question := 50, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q50_a2 =>
      { stId := "III.q50.a2", part := .III, question := 50, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q50_a3 =>
      { stId := "III.q50.a3", part := .III, question := 50, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩
          , ⟨[.obj 1, .obj 2, .obj 3, .obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q50_a4 =>
      { stId := "III.q50.a4", part := .III, question := 50, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q50_a5 =>
      { stId := "III.q50.a5", part := .III, question := 50, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q50_a6 =>
      { stId := "III.q50.a6", part := .III, question := 50, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q51_a1 =>
      { stId := "III.q51.a1", part := .III, question := 51, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q51_a2 =>
      { stId := "III.q51.a2", part := .III, question := 51, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q51_a3 =>
      { stId := "III.q51.a3", part := .III, question := 51, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q51_a4 =>
      { stId := "III.q51.a4", part := .III, question := 51, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection in all 28 articles is covered by a reply resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 3 articles (`III.q48.a2`, `III.q48.a3`, `III.q50.a3`) have non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_3 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 3 := rfl

/-- Zero articles in `III_Q47_Q51_VitaChristi` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The five thematic divisions of `III.q47`–`III.q51` concerning Christ's Passion, Death, and Burial. -/
inductive SectioPassionisEtMortis where
  | causaPassionis
  | modusCausandiSalutem
  | effectusPassionis
  | morsChristiEtTriduum
  | sepulturaChristi
  deriving DecidableEq, Repr

/-- Threefold manner in which God the Father delivered Christ up to the Passion (`ST III, q. 47, a. 3`). -/
inductive ModusTraditionisPatris where
  | praeordinatioAeterna
  | inspiratioCaritatisEtVoluntatisPatiendi
  | nonProtectioAPersecutoribus
  deriving DecidableEq, Repr

/-- Distinction in knowledge and guilt among those who brought about Christ's death (`ST III, q. 47, a. 5`–`a. 6`). -/
inductive OrdoPersecutorum where
  | principesScienterExInvidia
  | minoresEtGentilesPerIgnorantiam
  deriving DecidableEq, Repr

/-- Five redemptive modes whereby Christ's Passion operates our salvation (`ST III, q. 48, a. 1`–`a. 6`). -/
inductive ModusOperandiPassionis where
  | meritum
  | satisfactioSuperabundans
  | sacrificiumVerum
  | redemptioPerPretiumSanguinis
  | efficientiaInstrumentalisConiuncta
  deriving DecidableEq, Repr

/-- Six salvific effects of Christ's Passion (`ST III, q. 49, a. 1`–`a. 6`). -/
inductive EffectusSalvificusPassionis where
  | liberatioAPeccato
  | liberatioAPotestateDiaboli
  | liberatioAReatuPoenae
  | reconciliatioCumDeo
  | apertioIanuaeCaeli
  | exaltatioChristiQuadruplex
  deriving DecidableEq, Repr

/-- Fourfold exaltation merited by Christ's Passion (`ST III, q. 49, a. 6`). -/
inductive GradusExaltationis where
  | resurrectio
  | ascensio
  | sessioAdDexteramPatris
  | potestasIudiciaria
  deriving DecidableEq, Repr

/-- State of the hypostatic union and human constituents during the three days of Christ's death (`ST III, q. 50, a. 2`–`a. 5`). -/
inductive RelatioUnionisInTriduo where
  | animaSeparataACorpore
  | divinitasInseparataACarne
  | divinitasInseparataAbAnimaSeparata
  deriving DecidableEq, Repr

/-- Mode of reckoning the time Christ lay in the tomb (`ST III, q. 51, a. 4`). -/
inductive ComputusTriduiSepulturae where
  | parsProTotoSynecdoche
  | unaDiesIntegrataEtDuaeNoctes
  | tresDiesEtTresNoctesScripturales
  deriving DecidableEq, Repr

/-- Assignment of each article to its thematic section in `III.q47`–`III.q51`. -/
def sectioOf : ArticulusPassioMorsSepultura → SectioPassionisEtMortis
  | .III_q47_a1 | .III_q47_a2 | .III_q47_a3 | .III_q47_a4 | .III_q47_a5 | .III_q47_a6 => .causaPassionis
  | .III_q48_a1 | .III_q48_a2 | .III_q48_a3 | .III_q48_a4 | .III_q48_a5 | .III_q48_a6 => .modusCausandiSalutem
  | .III_q49_a1 | .III_q49_a2 | .III_q49_a3 | .III_q49_a4 | .III_q49_a5 | .III_q49_a6 => .effectusPassionis
  | .III_q50_a1 | .III_q50_a2 | .III_q50_a3 | .III_q50_a4 | .III_q50_a5 | .III_q50_a6 => .morsChristiEtTriduum
  | .III_q51_a1 | .III_q51_a2 | .III_q51_a3 | .III_q51_a4 => .sepulturaChristi

/-- Exegetical and historical taxonomy structure organizing `III_Q47_Q51_VitaChristi`. -/
structure PassioMorsSepulturaTaxonomy where
  articles                    : List ArticulusPassioMorsSepultura
  record                      : ArticulusPassioMorsSepultura → ArticleRecord
  sectionOf                   : ArticulusPassioMorsSepultura → SectioPassionisEtMortis
  allCovered                  : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5               : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                : ∀ a, (record a).authorship = .AUTHENTIC_ST
  nonBijectiveTriple          : ∀ a, (record a).isNonBijective = true ↔
                                  (a = .III_q48_a2 ∨ a = .III_q48_a3 ∨ a = .III_q50_a3)
  traditioPatrisModi          : List ModusTraditionisPatris
  threeTraditioModi           : traditioPatrisModi.length = 3
  causalityModes              : List ModusOperandiPassionis
  fiveCausalityModes          : causalityModes.length = 5
  passionEffects              : List EffectusSalvificusPassionis
  sixPassionEffects           : passionEffects.length = 6
  exaltationDegrees           : List GradusExaltationis
  fourExaltationDegrees       : exaltationDegrees.length = 4
  triduumHypostaticStatus     : RelatioUnionisInTriduo → Bool
  hypostasisNeverSevered      : triduumHypostaticStatus .animaSeparataACorpore = true ∧
                                triduumHypostaticStatus .divinitasInseparataACarne = true ∧
                                triduumHypostaticStatus .divinitasInseparataAbAnimaSeparata = true
  modalis                     : OrdoModalis
  redemptiveOrderContingent   : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `PassioMorsSepulturaTaxonomy` grounded in `ST III, q. 47`–`q. 51`. -/
def canonicalPassioTaxonomy : PassioMorsSepulturaTaxonomy where
  articles := allArticles
  record := recordOf
  sectionOf := sectioOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  nonBijectiveTriple := by
    intro a
    cases a <;> simp [recordOf]
  traditioPatrisModi :=
    [ .praeordinatioAeterna
    , .inspiratioCaritatisEtVoluntatisPatiendi
    , .nonProtectioAPersecutoribus ]
  threeTraditioModi := rfl
  causalityModes :=
    [ .meritum
    , .satisfactioSuperabundans
    , .sacrificiumVerum
    , .redemptioPerPretiumSanguinis
    , .efficientiaInstrumentalisConiuncta ]
  fiveCausalityModes := rfl
  passionEffects :=
    [ .liberatioAPeccato
    , .liberatioAPotestateDiaboli
    , .liberatioAReatuPoenae
    , .reconciliatioCumDeo
    , .apertioIanuaeCaeli
    , .exaltatioChristiQuadruplex ]
  sixPassionEffects := rfl
  exaltationDegrees :=
    [ .resurrectio
    , .ascensio
    , .sessioAdDexteramPatris
    , .potestasIudiciaria ]
  fourExaltationDegrees := rfl
  triduumHypostaticStatus := fun _ => true
  hypostasisNeverSevered := ⟨rfl, rfl, rfl⟩
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  redemptiveOrderContingent := by
    refine ⟨sectioOf .III_q50_a1 = .morsChristiEtTriduum, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `III_Q47_Q51_VitaChristi` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the historical-redemptive fittingness (`conveniens`) of Christ suffering under the Gentiles (`III.q47.a4`),
undergoing bodily death (`III.q50.a1`), and being laid in a tomb (`III.q51.a1`) does not collapse into
absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem passio_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalPassioTaxonomy.modalis.conveniens (sectioOf .III_q47_a4 = .causaPassionis) ∧
     ¬ canonicalPassioTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q47_a4 = .causaPassionis) ∧
     canonicalPassioTaxonomy.modalis.conveniens (sectioOf .III_q50_a1 = .morsChristiEtTriduum) ∧
     ¬ canonicalPassioTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q50_a1 = .morsChristiEtTriduum) ∧
     canonicalPassioTaxonomy.modalis.conveniens (sectioOf .III_q51_a1 = .sepulturaChristi) ∧
     ¬ canonicalPassioTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q51_a1 = .sepulturaChristi)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl, id, rfl, id⟩

/-! ## Per-Article S5 Formalizations (`III.q47.a1`–`III.q51.a4`) -/

/--
@provenance st_id="III.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PassioChristi", "Occisio", "Voluntas", "CausaDirecta", "CausaIndirecta"]
@english_summary "In III.q47.a1, Christ's persecutors slew Him directly by inflicting mortal violence, whereas Christ laid down His own life indirectly and voluntarily by not warding off death when He possessed power to prevent it."
-/
structure OccisioVoluntariaSpec where
  sectionTag          : SectioPassionisEtMortis
  directPersecutors   : Bool
  indirectVoluntary   : Bool

def q47_a1_spec : OccisioVoluntariaSpec where
  sectionTag        := sectioOf .III_q47_a1
  directPersecutors := true
  indirectVoluntary := true

theorem q47_a1_ab_aliis_et_voluntarie :
    q47_a1_spec.sectionTag = .causaPassionis ∧
    q47_a1_spec.directPersecutors = true ∧
    q47_a1_spec.indirectVoluntary = true ∧
    (recordOf .III_q47_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q47_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Obedientia", "Caritas", "Imperium", "Conveniens", "Sacrificium"]
@english_summary "In III.q47.a2, Christ suffered out of obedience to the Father's command, which was fittingly united with supreme charity toward God and neighbor so that His Passion might be most acceptable."
-/
structure ObedientiaInPassioneSpec where
  fromObedienceToFather : Bool
  unitedWithCharity     : Bool
  underFatherCommand    : Bool

def q47_a2_spec : ObedientiaInPassioneSpec where
  fromObedienceToFather := true
  unitedWithCharity     := true
  underFatherCommand    := true

theorem q47_a2_ex_obedientia_et_caritate :
    q47_a2_spec.fromObedienceToFather = true ∧
    q47_a2_spec.unitedWithCharity = true ∧
    q47_a2_spec.underFatherCommand = true ∧
    (recordOf .III_q47_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q47_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["TraditioPatris", "Praeordinatio", "Caritas", "Gratia", "Iustitia"]
@english_summary "In III.q47.a3, God the Father delivered Christ up to the Passion in three ways: eternally preordaining the Passion for human redemption, infusing into Christ the charity-driven will to suffer, and not shielding Him from persecutors."
-/
structure TraditioPatrisSpec where
  modes               : List ModusTraditionisPatris
  fatherSinned        : Bool

def q47_a3_spec : TraditioPatrisSpec where
  modes        := canonicalPassioTaxonomy.traditioPatrisModi
  fatherSinned := false

theorem q47_a3_pater_tradidit_tripliciter :
    q47_a3_spec.modes.length = 3 ∧
    .praeordinatioAeterna ∈ q47_a3_spec.modes ∧
    q47_a3_spec.fatherSinned = false ∧
    (recordOf .III_q47_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q47_a3) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q47.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Gentes", "Iudaei", "Prophetia", "SalusUniversalis"]
@english_summary "In III.q47.a4, it was fitting (conveniens, though not absolutely necessary) for Christ to suffer at the hands of the Gentiles after being delivered by the Jews, fulfilling His own prediction and signifying that salvation passes to all nations."
-/
structure PassioPerManusGentiumSpec where
  deliveredByJews     : Bool
  executedByGentiles  : Bool
  signifiesUniversal  : Bool

def q47_a4_spec : PassioPerManusGentiumSpec where
  deliveredByJews    := true
  executedByGentiles := true
  signifiesUniversal := true

theorem q47_a4_conveniens_per_manus_gentium :
    q47_a4_spec.deliveredByJews = true ∧
    q47_a4_spec.executedByGentiles = true ∧
    q47_a4_spec.signifiesUniversal = true ∧
    canonicalPassioTaxonomy.modalis.conveniens (sectioOf .III_q47_a4 = .causaPassionis) ∧
    ¬ canonicalPassioTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q47_a4 = .causaPassionis) ∧
    allObjectionsCovered (recordOf .III_q47_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q47.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Cognitio", "Ignorantia", "Principes", "Divinitas", "SignaMessiae"]
@english_summary "In III.q47.a5, the Jewish rulers knew from evident signs that Christ was the promised Messiah, though blinded by envy and ignorant of His divinity, whereas the common people and Gentile soldiers acted out of broader ignorance."
-/
structure CognitioOccisorumSpec where
  rulersOrder        : OrdoPersecutorum
  commonOrder        : OrdoPersecutorum
  knewFullDivinity   : Bool

def q47_a5_spec : CognitioOccisorumSpec where
  rulersOrder      := .principesScienterExInvidia
  commonOrder      := .minoresEtGentilesPerIgnorantiam
  knewFullDivinity := false

theorem q47_a5_distinctio_cognitionis_persecutorum :
    q47_a5_spec.rulersOrder ≠ q47_a5_spec.commonOrder ∧
    q47_a5_spec.knewFullDivinity = false ∧
    (recordOf .III_q47_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q47_a5) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q47.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PeccatumGravissimum", "Iudaei", "Gentiles", "Ignorantia", "Iustitia"]
@english_summary "In III.q47.a6, the sin of killing Christ was most grievous in species, yet varied in subjective guilt: the Jewish elders who knew the Scriptures sinned more gravely than Pilate and the Gentile soldiers whose ignorance partially excused them."
-/
structure GravitasPeccatiCrucifixorumSpec where
  gravestInSpecies   : Bool
  rulersMoreGuilty   : Bool
  ignoranceMitigates : Bool

def q47_a6_spec : GravitasPeccatiCrucifixorumSpec where
  gravestInSpecies   := true
  rulersMoreGuilty   := true
  ignoranceMitigates := true

theorem q47_a6_gravitas_peccati_secundum_scientiam :
    q47_a6_spec.gravestInSpecies = true ∧
    q47_a6_spec.rulersMoreGuilty = true ∧
    q47_a6_spec.ignoranceMitigates = true ∧
    (recordOf .III_q47_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q47_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Meritum", "Gratia", "CaputEcclesiae", "Caritas", "Salus"]
@english_summary "In III.q48.a1, Christ as Head of the Church merited grace and eternal salvation for all His members through the voluntary charity and obedience of His Passion."
-/
structure MeritumPassionisSpec where
  sectionTag     : SectioPassionisEtMortis
  causalityMode  : ModusOperandiPassionis
  christAsHead   : Bool

def q48_a1_spec : MeritumPassionisSpec where
  sectionTag    := sectioOf .III_q48_a1
  causalityMode := .meritum
  christAsHead  := true

theorem q48_a1_salus_per_modum_meriti :
    q48_a1_spec.sectionTag = .modusCausandiSalutem ∧
    q48_a1_spec.causalityMode ∈ canonicalPassioTaxonomy.causalityModes ∧
    q48_a1_spec.christAsHead = true ∧
    (recordOf .III_q48_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q48_a1) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q48.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Satisfactio", "Persona", "Caritas", "SanguisChristi", "Superabundans"]
@english_summary "In III.q48.a2, Christ's Passion wrought superabundant satisfaction for all human sins owing to His supreme charity, the infinite dignity of His divine Person, and the greatness of His suffering; this article is non-bijective (RES_1 distinguishes OBJ_1, OBJ_2, and OBJ_3 together)."
-/
structure SatisfactioPassionisSpec where
  causalityMode          : ModusOperandiPassionis
  superabundantDignity   : Bool
  mergedTargets          : List DisputatioTarget

def q48_a2_spec : SatisfactioPassionisSpec where
  causalityMode        := .satisfactioSuperabundans
  superabundantDignity := true
  mergedTargets        := [.obj 1, .obj 2, .obj 3]

theorem q48_a2_satisfactio_superabundans_non_bijective :
    q48_a2_spec.causalityMode ∈ canonicalPassioTaxonomy.causalityModes ∧
    q48_a2_spec.superabundantDignity = true ∧
    q48_a2_spec.mergedTargets.length = 3 ∧
    (recordOf .III_q48_a2).isNonBijective = true ∧
    allObjectionsCovered (recordOf .III_q48_a2) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q48.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Sacrificium", "Oblatio", "Caritas", "PlacatioDei"]
@english_summary "In III.q48.a3, Christ's Passion was a true, perfect, and most acceptable sacrifice offered to God out of charity to reconcile mankind; this article is non-bijective (RES_1 addresses OBJ_1, OBJ_2, and OBJ_3 jointly)."
-/
structure SacrificiumPassionisSpec where
  causalityMode  : ModusOperandiPassionis
  trueSacrifice  : Bool
  mergedTargets  : List DisputatioTarget

def q48_a3_spec : SacrificiumPassionisSpec where
  causalityMode := .sacrificiumVerum
  trueSacrifice := true
  mergedTargets := [.obj 1, .obj 2, .obj 3]

theorem q48_a3_sacrificium_verum_non_bijective :
    q48_a3_spec.causalityMode ∈ canonicalPassioTaxonomy.causalityModes ∧
    q48_a3_spec.trueSacrifice = true ∧
    q48_a3_spec.mergedTargets.length = 3 ∧
    (recordOf .III_q48_a3).isNonBijective = true ∧
    allObjectionsCovered (recordOf .III_q48_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q48.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Redemptio", "SanguisChristi", "Pretium", "ServitusPeccati"]
@english_summary "In III.q48.a4, Christ's Passion redeemed humanity by paying the price of His precious Blood to God (not to the devil), thereby releasing man from both the bondage of sin and the debt of punishment."
-/
structure RedemptioPassionisSpec where
  causalityMode    : ModusOperandiPassionis
  pricePaidToGod   : Bool
  pricePaidToDevil : Bool

def q48_a4_spec : RedemptioPassionisSpec where
  causalityMode    := .redemptioPerPretiumSanguinis
  pricePaidToGod   := true
  pricePaidToDevil := false

theorem q48_a4_redemptio_pretio_sanguinis :
    q48_a4_spec.causalityMode ∈ canonicalPassioTaxonomy.causalityModes ∧
    q48_a4_spec.pricePaidToGod = true ∧
    q48_a4_spec.pricePaidToDevil = false ∧
    (recordOf .III_q48_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q48_a4) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q48.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Redemptor", "Persona", "Natura", "SanguisChristi", "Trinitas"]
@english_summary "In III.q48.a5, being Redeemer is proper to Christ immediately as man who paid the price of His blood, while principally and authoritatively redemption belongs to the whole Blessed Trinity as first cause."
-/
structure PropriumRedemptorisSpec where
  immediateAsMan        : Bool
  principalWholeTrinity : Bool

def q48_a5_spec : PropriumRedemptorisSpec where
  immediateAsMan        := true
  principalWholeTrinity := true

theorem q48_a5_esse_redemptorem_proprium_christi :
    q48_a5_spec.immediateAsMan = true ∧
    q48_a5_spec.principalWholeTrinity = true ∧
    (recordOf .III_q48_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q48_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q48.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Efficientia", "InstrumentumConiunctum", "Natura", "Divinitas", "Salus"]
@english_summary "In III.q48.a6, Christ's Passion causes our salvation efficiently: the Godhead is the principal efficient cause, and Christ's humanity and Passion operate as the conjoined instrumental cause."
-/
structure EfficientiaPassionisSpec where
  causalityMode          : ModusOperandiPassionis
  principalDivinity      : Bool
  instrumentalHumanity   : Bool

def q48_a6_spec : EfficientiaPassionisSpec where
  causalityMode        := .efficientiaInstrumentalisConiuncta
  principalDivinity    := true
  instrumentalHumanity := true

theorem q48_a6_efficientia_instrumentalis_coniuncta :
    q48_a6_spec.causalityMode ∈ canonicalPassioTaxonomy.causalityModes ∧
    q48_a6_spec.principalDivinity = true ∧
    q48_a6_spec.instrumentalHumanity = true ∧
    (recordOf .III_q48_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q48_a6) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["RemissioPeccatorum", "Caritas", "Redemptio", "Efficientia", "Fides"]
@english_summary "In III.q49.a1, Christ's Passion delivers us from sin by provoking charity, by redemption, and as an instrumental efficient cause whose grace is applied through faith and the sacraments."
-/
structure LiberatioAPeccatoSpec where
  sectionTag     : SectioPassionisEtMortis
  effect         : EffectusSalvificusPassionis
  universalCause : Bool

def q49_a1_spec : LiberatioAPeccatoSpec where
  sectionTag     := sectioOf .III_q49_a1
  effect         := .liberatioAPeccato
  universalCause := true

theorem q49_a1_liberatio_a_peccato :
    q49_a1_spec.sectionTag = .effectusPassionis ∧
    q49_a1_spec.effect ∈ canonicalPassioTaxonomy.passionEffects ∧
    q49_a1_spec.universalCause = true ∧
    (recordOf .III_q49_a1).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q49_a1) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q49.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PotestasDiaboli", "Iustitia", "Peccatum", "Reconciliatio", "Redemptio"]
@english_summary "In III.q49.a2, Christ's Passion freed mankind from the devil's power in three ways: by blotting out sin, by reconciling man to God, and by overcoming the devil through justice rather than sheer force."
-/
structure LiberatioADiaboloSpec where
  effect           : EffectusSalvificusPassionis
  overcomeByJustice : Bool

def q49_a2_spec : LiberatioADiaboloSpec where
  effect            := .liberatioAPotestateDiaboli
  overcomeByJustice := true

theorem q49_a2_liberatio_a_potestate_diaboli :
    q49_a2_spec.effect ∈ canonicalPassioTaxonomy.passionEffects ∧
    q49_a2_spec.overcomeByJustice = true ∧
    (recordOf .III_q49_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q49_a2) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ReatusPoenae", "Satisfactio", "ConfiguratioChristo", "Gratia"]
@english_summary "In III.q49.a3, Christ's Passion delivered men from the debt of punishment directly through His sufficient satisfaction and indirectly by removing the cause of punishment (sin) through configuration to Christ."
-/
structure LiberatioAPoenaSpec where
  effect             : EffectusSalvificusPassionis
  directSatisfaction : Bool
  indirectRemovalSin : Bool

def q49_a3_spec : LiberatioAPoenaSpec where
  effect             := .liberatioAReatuPoenae
  directSatisfaction := true
  indirectRemovalSin := true

theorem q49_a3_liberatio_a_reatu_poenae :
    q49_a3_spec.effect ∈ canonicalPassioTaxonomy.passionEffects ∧
    q49_a3_spec.directSatisfaction = true ∧
    q49_a3_spec.indirectRemovalSin = true ∧
    (recordOf .III_q49_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q49_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Reconciliatio", "Sacrificium", "Caritas", "InimicitiaPeccati"]
@english_summary "In III.q49.a4, Christ's Passion reconciled us to God not by changing God's immutable love, but by removing sin on man's part and offering an all-pleasing sacrifice."
-/
structure ReconciliatioDeoSpec where
  effect           : EffectusSalvificusPassionis
  removesManSin    : Bool
  changesGodLove   : Bool

def q49_a4_spec : ReconciliatioDeoSpec where
  effect         := .reconciliatioCumDeo
  removesManSin  := true
  changesGodLove := false

theorem q49_a4_reconciliatio_deo :
    q49_a4_spec.effect ∈ canonicalPassioTaxonomy.passionEffects ∧
    q49_a4_spec.removesManSin = true ∧
    q49_a4_spec.changesGodLove = false ∧
    (recordOf .III_q49_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q49_a4) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q49.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["IanuaCaeli", "PeccatumOriginale", "PeccatumActuale", "SanguisChristi"]
@english_summary "In III.q49.a5, Christ's Passion removed the twofold obstacle closing the gate of heaven—the common sin of human nature and personal sin—thereby opening heaven to the redeemed."
-/
structure ApertioCaeliSpec where
  effect             : EffectusSalvificusPassionis
  removesNatureBar   : Bool
  removesPersonalBar : Bool

def q49_a5_spec : ApertioCaeliSpec where
  effect             := .apertioIanuaeCaeli
  removesNatureBar   := true
  removesPersonalBar := true

theorem q49_a5_aperta_ianua_caeli :
    q49_a5_spec.effect ∈ canonicalPassioTaxonomy.passionEffects ∧
    q49_a5_spec.removesNatureBar = true ∧
    q49_a5_spec.removesPersonalBar = true ∧
    (recordOf .III_q49_a5).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q49_a5) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q49.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Exaltatio", "Humilitas", "Resurrectio", "Ascensio", "Iudicium"]
@english_summary "In III.q49.a6, by humbling Himself to death on the Cross, Christ merited fourfold exaltation: His Resurrection, Ascension, session at the Father's right hand, and supreme judicial power."
-/
structure ExaltatioChristiSpec where
  effect            : EffectusSalvificusPassionis
  exaltationDegrees : List GradusExaltationis

def q49_a6_spec : ExaltatioChristiSpec where
  effect            := .exaltatioChristiQuadruplex
  exaltationDegrees := canonicalPassioTaxonomy.exaltationDegrees

theorem q49_a6_meruit_exaltationem_quadruplicem :
    q49_a6_spec.effect ∈ canonicalPassioTaxonomy.passionEffects ∧
    q49_a6_spec.exaltationDegrees.length = 4 ∧
    .resurrectio ∈ q49_a6_spec.exaltationDegrees ∧
    (recordOf .III_q49_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q49_a6) = true :=
  ⟨by decide, rfl, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MorsChristi", "Conveniens", "Satisfactio", "VeritasCarnis", "Resurrectio"]
@english_summary "In III.q50.a1, it was fitting (conveniens, not absolutely necessary) for Christ to die: to satisfy for human death, prove the truth of His assumed flesh, dispel fear of death, model dying to sin, and inspire hope of resurrection."
-/
structure ConvenientiaMortisSpec where
  sectionTag         : SectioPassionisEtMortis
  provesTrueFlesh    : Bool
  inspiresHopeRising : Bool

def q50_a1_spec : ConvenientiaMortisSpec where
  sectionTag         := sectioOf .III_q50_a1
  provesTrueFlesh    := true
  inspiresHopeRising := true

theorem q50_a1_conveniens_christum_mori :
    q50_a1_spec.sectionTag = .morsChristiEtTriduum ∧
    q50_a1_spec.provesTrueFlesh = true ∧
    q50_a1_spec.inspiresHopeRising = true ∧
    canonicalPassioTaxonomy.modalis.conveniens (sectioOf .III_q50_a1 = .morsChristiEtTriduum) ∧
    ¬ canonicalPassioTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q50_a1 = .morsChristiEtTriduum) ∧
    allObjectionsCovered (recordOf .III_q50_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q50.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Hypostasis", "Persona", "UnioHypostatica", "CaroChristi", "Gratia"]
@english_summary "In III.q50.a2, although Christ's soul was separated from His body at death, the hypostatic union of the divine Person with His flesh in the tomb was never severed, since what is assumed by the grace of union is never laid aside."
-/
structure UnioDivinitatisEtCarnisSpec where
  soulSeparatedFromBody   : Bool
  divinityUnitedToFlesh   : Bool

def q50_a2_spec : UnioDivinitatisEtCarnisSpec where
  soulSeparatedFromBody := true
  divinityUnitedToFlesh := true

theorem q50_a2_divinitas_non_separata_a_carne :
    q50_a2_spec.soulSeparatedFromBody = true ∧
    q50_a2_spec.divinityUnitedToFlesh = true ∧
    canonicalPassioTaxonomy.triduumHypostaticStatus .divinitasInseparataACarne = true ∧
    (recordOf .III_q50_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q50_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q50.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["AnimaSeparata", "Hypostasis", "Persona", "UnioHypostatica"]
@english_summary "In III.q50.a3, Christ's Godhead remained hypostatically united to His separated soul during the triduum just as to His body; this article is non-bijective (RES_2 refutes OBJ_1..OBJ_4 together)."
-/
structure UnioDivinitatisEtAnimaeSpec where
  divinityUnitedToSeparatedSoul : Bool
  mergedTargets                 : List DisputatioTarget

def q50_a3_spec : UnioDivinitatisEtAnimaeSpec where
  divinityUnitedToSeparatedSoul := true
  mergedTargets                 := [.obj 1, .obj 2, .obj 3, .obj 4]

theorem q50_a3_divinitas_non_separata_ab_anima_non_bijective :
    q50_a3_spec.divinityUnitedToSeparatedSoul = true ∧
    canonicalPassioTaxonomy.triduumHypostaticStatus .divinitasInseparataAbAnimaSeparata = true ∧
    q50_a3_spec.mergedTargets.length = 4 ∧
    (recordOf .III_q50_a3).isNonBijective = true ∧
    allObjectionsCovered (recordOf .III_q50_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q50.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "AnimaSeparata", "Essentia", "Natura", "Hypostasis"]
@english_summary "In III.q50.a4, during the three days of His death Christ was not strictly (simpliciter) a man because His soul was separated from His body, even though both soul and body remained hypostatically united to the Word."
-/
structure ChristusInTriduoHomoSpec where
  wasManSimpliciter          : Bool
  wasManSecundumQuidMortuus  : Bool
  hypostaticUnionIntact      : Bool

def q50_a4_spec : ChristusInTriduoHomoSpec where
  wasManSimpliciter         := false
  wasManSecundumQuidMortuus := true
  hypostaticUnionIntact     := true

theorem q50_a4_in_triduo_non_homo_simpliciter :
    q50_a4_spec.wasManSimpliciter = false ∧
    q50_a4_spec.wasManSecundumQuidMortuus = true ∧
    q50_a4_spec.hypostaticUnionIntact = true ∧
    (recordOf .III_q50_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q50_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q50.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["IdemNumero", "Simpliciter", "Hypostasis", "Essentia", "Esse"]
@english_summary "In III.q50.a5, Christ's dead body was numerically the same (idem numero) as His living body secundum suppositum by the unchanging hypostasis of the Son, though not simpliciter in point of animating substantial form."
-/
structure IdentitasCorporisSpec where
  sameSecundumSuppositum : Bool
  sameSecundumAnimamForm : Bool

def q50_a5_spec : IdentitasCorporisSpec where
  sameSecundumSuppositum := true
  sameSecundumAnimamForm := false

theorem q50_a5_corpus_idem_numero_secundum_suppositum :
    q50_a5_spec.sameSecundumSuppositum = true ∧
    q50_a5_spec.sameSecundumAnimamForm = false ∧
    (recordOf .III_q50_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q50_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q50.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MorsChristi", "Meritum", "Efficientia", "Salus", "ArticulusFidei"]
@english_summary "In III.q50.a6, Christ's death wrought our salvation both by way of merit—in the Passion undergone in charity—and by way of efficiency, insofar as the Godhead remained united to His dead body to destroy our death."
-/
structure OperatioMortisAdSalutemSpec where
  operatesByMerit      : Bool
  operatesByEfficiency : Bool

def q50_a6_spec : OperatioMortisAdSalutemSpec where
  operatesByMerit      := true
  operatesByEfficiency := true

theorem q50_a6_mors_operata_merito_et_efficientia :
    q50_a6_spec.operatesByMerit = true ∧
    q50_a6_spec.operatesByEfficiency = true ∧
    (recordOf .III_q50_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q50_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q51.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Sepultura", "Conveniens", "VeritasMortis", "Resurrectio", "ArticulusFidei"]
@english_summary "In III.q51.a1, it was fitting (conveniens, not absolutely necessary) that Christ be buried to confirm the truth of His death, give hope of resurrection from the tombs, and signify spiritual burial with Him."
-/
structure ConvenientiaSepulturaeSpec where
  sectionTag         : SectioPassionisEtMortis
  confirmsTrueDeath  : Bool
  figuresSpiritual   : Bool

def q51_a1_spec : ConvenientiaSepulturaeSpec where
  sectionTag        := sectioOf .III_q51_a1
  confirmsTrueDeath := true
  figuresSpiritual  := true

theorem q51_a1_conveniens_christum_sepeliri :
    q51_a1_spec.sectionTag = .sepulturaChristi ∧
    q51_a1_spec.confirmsTrueDeath = true ∧
    q51_a1_spec.figuresSpiritual = true ∧
    canonicalPassioTaxonomy.modalis.conveniens (sectioOf .III_q51_a1 = .sepulturaChristi) ∧
    ¬ canonicalPassioTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q51_a1 = .sepulturaChristi) ∧
    allObjectionsCovered (recordOf .III_q51_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q51.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ModusSepulturae", "SepulcrumNovum", "SindonMunda", "Historia"]
@english_summary "In III.q51.a2, Christ's burial in another's new hewn tomb with clean linen and aromatics by honorable disciples was becoming, foreclosing claims of theft or confusion and signifying purity of reverence."
-/
structure ModusSepulturaeSpec where
  newHewnTomb        : Bool
  cleanLinenAromas   : Bool
  guardsAgainstFraud : Bool

def q51_a2_spec : ModusSepulturaeSpec where
  newHewnTomb        := true
  cleanLinenAromas   := true
  guardsAgainstFraud := true

theorem q51_a2_modus_sepulturae_decentissimus :
    q51_a2_spec.newHewnTomb = true ∧
    q51_a2_spec.cleanLinenAromas = true ∧
    q51_a2_spec.guardsAgainstFraud = true ∧
    (recordOf .III_q51_a2).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q51_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q51.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Incorruptio", "CorpusChristi", "Conveniens", "Scriptura", "Divinitas"]
@english_summary "In III.q51.a3, it was fitting that Christ's body was not reduced to dust in the tomb, both because it was united to the Godhead and to manifest that His death sprang from natural infirmity rather than sin's corruption."
-/
structure IncorruptioInSepulcroSpec where
  reducedToDust      : Bool
  preservedByDivinity : Bool

def q51_a3_spec : IncorruptioInSepulcroSpec where
  reducedToDust       := false
  preservedByDivinity := true

theorem q51_a3_corpus_non_resolutum_in_cinerem :
    q51_a3_spec.reducedToDust = false ∧
    q51_a3_spec.preservedByDivinity = true ∧
    (recordOf .III_q51_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q51_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q51.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Triduum", "Synecdoche", "Scriptura", "MorsDuplex", "Historia"]
@english_summary "In III.q51.a4, Christ lay in the tomb one full day and two nights (part of Friday, all Saturday, part of Sunday night), which Scripture reckons by synecdoche (pars pro toto) as three days and three nights, symbolizing His single light destroying our twofold death."
-/
structure TempusInSepulcroSpec where
  historicalSpan : ComputusTriduiSepulturae
  hermeneutic    : ComputusTriduiSepulturae
  scripturalSpan : ComputusTriduiSepulturae

def q51_a4_spec : TempusInSepulcroSpec where
  historicalSpan := .unaDiesIntegrataEtDuaeNoctes
  hermeneutic    := .parsProTotoSynecdoche
  scripturalSpan := .tresDiesEtTresNoctesScripturales

theorem q51_a4_computus_synecdochicus_sepulturae :
    q51_a4_spec.historicalSpan ≠ q51_a4_spec.scripturalSpan ∧
    q51_a4_spec.hermeneutic = .parsProTotoSynecdoche ∧
    (recordOf .III_q51_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q51_a4) = true :=
  ⟨by decide, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.III_Q47_Q51_VitaChristi
