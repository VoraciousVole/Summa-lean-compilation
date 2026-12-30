import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="I-II.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Lex", "LexDivina", "LexNaturalis", "Conveniens", "Gratia", "Iustitia", "Determinatio", "Virtus", "BonumCommune", "Ratio"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Prima Secundae, Questions 98-101 (I_II_Q98_Q101_DeLegeVeteri, 28 articles): goodness, divine origin, angelic mediation, covenantal particularity, and Mosaic timing of the Old Law; threefold division of moral, ceremonial, and judicial precepts; natural-law grounding, Decalogue order, indispensability, mode of virtue/charity, and non-justification of moral precepts; worship, figurative sense, multiplicity, and fourfold taxonomy of ceremonial precepts, together with OrdoModalis non-collapse proofs."
-/

namespace FormalSumma.Structure.Tier3.I_II_Q98_Q101_DeLegeVeteri

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`I-II.q98`–`I-II.q101`) -/

/-- Canonical enumeration of all 28 articles in `I_II_Q98_Q101_DeLegeVeteri`. -/
inductive ArticulusLegisVeteris where
  | I_II_q98_a1 | I_II_q98_a2 | I_II_q98_a3 | I_II_q98_a4 | I_II_q98_a5 | I_II_q98_a6
  | I_II_q99_a1 | I_II_q99_a2 | I_II_q99_a3 | I_II_q99_a4 | I_II_q99_a5 | I_II_q99_a6
  | I_II_q100_a1 | I_II_q100_a2 | I_II_q100_a3 | I_II_q100_a4 | I_II_q100_a5 | I_II_q100_a6
  | I_II_q100_a7 | I_II_q100_a8 | I_II_q100_a9 | I_II_q100_a10 | I_II_q100_a11 | I_II_q100_a12
  | I_II_q101_a1 | I_II_q101_a2 | I_II_q101_a3 | I_II_q101_a4
  deriving DecidableEq, Repr, BEq

/-- Complete list of the 28 authentic articles in `I_II_Q98_Q101_DeLegeVeteri`. -/
def allArticles : List ArticulusLegisVeteris :=
  [ .I_II_q98_a1, .I_II_q98_a2, .I_II_q98_a3, .I_II_q98_a4, .I_II_q98_a5, .I_II_q98_a6
  , .I_II_q99_a1, .I_II_q99_a2, .I_II_q99_a3, .I_II_q99_a4, .I_II_q99_a5, .I_II_q99_a6
  , .I_II_q100_a1, .I_II_q100_a2, .I_II_q100_a3, .I_II_q100_a4, .I_II_q100_a5, .I_II_q100_a6
  , .I_II_q100_a7, .I_II_q100_a8, .I_II_q100_a9, .I_II_q100_a10, .I_II_q100_a11, .I_II_q100_a12
  , .I_II_q101_a1, .I_II_q101_a2, .I_II_q101_a3, .I_II_q101_a4
  ]

theorem allArticles_count : allArticles.length = 28 := rfl

/-- Exact `ArticleRecord` Disputatio metadata matching the sliced context packet. -/
def recordOf : ArticulusLegisVeteris → ArticleRecord
  | .I_II_q98_a1 =>
      { stId := "I-II.q98.a1", part := .I_II, question := 98, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q98_a2 =>
      { stId := "I-II.q98.a2", part := .I_II, question := 98, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q98_a3 =>
      { stId := "I-II.q98.a3", part := .I_II, question := 98, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q98_a4 =>
      { stId := "I-II.q98.a4", part := .I_II, question := 98, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q98_a5 =>
      { stId := "I-II.q98.a5", part := .I_II, question := 98, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q98_a6 =>
      { stId := "I-II.q98.a6", part := .I_II, question := 98, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q99_a1 =>
      { stId := "I-II.q99.a1", part := .I_II, question := 99, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q99_a2 =>
      { stId := "I-II.q99.a2", part := .I_II, question := 99, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q99_a3 =>
      { stId := "I-II.q99.a3", part := .I_II, question := 99, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q99_a4 =>
      { stId := "I-II.q99.a4", part := .I_II, question := 99, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q99_a5 =>
      { stId := "I-II.q99.a5", part := .I_II, question := 99, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 3, .obj 4]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .I_II_q99_a6 =>
      { stId := "I-II.q99.a6", part := .I_II, question := 99, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a1 =>
      { stId := "I-II.q100.a1", part := .I_II, question := 100, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions := []
      , directRespondeoTargets := [.obj 1, .obj 2, .obj 3]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .I_II_q100_a2 =>
      { stId := "I-II.q100.a2", part := .I_II, question := 100, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a3 =>
      { stId := "I-II.q100.a3", part := .I_II, question := 100, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a4 =>
      { stId := "I-II.q100.a4", part := .I_II, question := 100, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a5 =>
      { stId := "I-II.q100.a5", part := .I_II, question := 100, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 6, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩, ⟨[.obj 6], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a6 =>
      { stId := "I-II.q100.a6", part := .I_II, question := 100, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a7 =>
      { stId := "I-II.q100.a7", part := .I_II, question := 100, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a8 =>
      { stId := "I-II.q100.a8", part := .I_II, question := 100, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a9 =>
      { stId := "I-II.q100.a9", part := .I_II, question := 100, article := 9
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a10 =>
      { stId := "I-II.q100.a10", part := .I_II, question := 100, article := 10
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a11 =>
      { stId := "I-II.q100.a11", part := .I_II, question := 100, article := 11
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q100_a12 =>
      { stId := "I-II.q100.a12", part := .I_II, question := 100, article := 12
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q101_a1 =>
      { stId := "I-II.q101.a1", part := .I_II, question := 101, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q101_a2 =>
      { stId := "I-II.q101.a2", part := .I_II, question := 101, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 4]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .I_II_q101_a3 =>
      { stId := "I-II.q101.a3", part := .I_II, question := 101, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_II_q101_a4 =>
      { stId := "I-II.q101.a4", part := .I_II, question := 101, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection across all 28 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 3 articles in `I_II_Q98_Q101_DeLegeVeteri` exhibit non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_3 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 3 := rfl

/-- Zero articles in `I_II_Q98_Q101_DeLegeVeteri` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Threefold division of the precepts of the Old Law (`ST I-II, q. 99, a. 2-5`). -/
inductive GenusPraeceptiLegisVeteris where
  | moralia
  | caeremonialia
  | iudicialia
  deriving DecidableEq, Repr, BEq

/-- Salvific-historical status and pedagogical role of the Old Law (`ST I-II, q. 98, a. 1, 6; q. 99, a. 6`). -/
inductive StatusHistoricusLegis where
  | lexNaturaeObscurata
  | lexVetusPaedagogusInChristum
  | lexNovaGratiaePerfecta
  deriving DecidableEq, Repr, BEq

/-- Three grades of moral precepts in their relation to `lex naturalis` (`ST I-II, q. 100, a. 1, 3, 11`). -/
inductive GradusPraeceptorumMoralium where
  | principiaPrimaPerSeNota
  | praeceptaDecalogiProxima
  | praeceptaMoraliaRemotiora
  deriving DecidableEq, Repr, BEq

/-- Two tables of the Decalogue (`ST I-II, q. 100, a. 4-6`). -/
inductive TabulaDecalogi where
  | primaTabulaAdDeum
  | secundaTabulaAdProximum
  deriving DecidableEq, Repr, BEq

/-- Pedagogical mode of inducement proper to the Old Law vs. New Law (`ST I-II, q. 99, a. 6`). -/
inductive ModusInducendiLegis where
  | promissionesEtComminationesTemporales
  | promissionesSpiritualesGratiae
  deriving DecidableEq, Repr, BEq

/-- Distinction regarding dispensability of Decalogue precepts (`ST I-II, q. 100, a. 8`). -/
inductive StatusDispensabilitatis where
  | indispensabiliaSimpliciter
  | mutatioMateriaePerDominiumDivinum
  deriving DecidableEq, Repr, BEq

/-- Distinction between substance of virtuous act, acquired mode of virtue, and mode of charity (`ST I-II, q. 100, a. 9-10`). -/
inductive ModusObservantiae where
  | substantiaActusVirtutis
  | modusVirtutisAcquisitae
  | modusCaritatisUtFinis
  deriving DecidableEq, Repr, BEq

/-- Twofold exegetical reason of the ceremonial precepts (`ST I-II, q. 101, a. 2`). -/
inductive RatioCaeremonialium where
  | litteralisAdCultumProTempore
  | figuralisAdChristumEtEcclesiam
  deriving DecidableEq, Repr, BEq

/-- Fourfold division of ceremonial precepts (`ST I-II, q. 101, a. 4`). -/
inductive SpeciesCaeremoniarum where
  | sacrificia
  | sacra
  | sacramenta
  | observantiae
  deriving DecidableEq, Repr, BEq

/-- Patristic, apostolic, and philosophical traditions engaged in `I-II, qq. 98-101`. -/
inductive TraditioExegeticaHistorica where
  | paulusApostolusGalRomHeb
  | augustinusContraManichaeosEtDecalogus
  | dionysiusHierarchiaCaelestis
  | origenesEtPatresDeDecalogo
  | aristotelesEthicaEtPolitica
  deriving DecidableEq, Repr, BEq

/-- Modal register distinguishing theological/natural-law necessity from historical-pedagogical fittingness. -/
inductive GradusModalisExegeseos where
  | necessitasExOrdineLegisNaturalis
  | necessitasExSuppositioneFinis
  | convenientiaHistoricaPaedagogica
  deriving DecidableEq, Repr, BEq

/-- Number of Decalogue precepts assigned to each table (`ST I-II, q. 100, a. 4-5`). -/
def numerusPraeceptorumInTabula : TabulaDecalogi → Nat
  | .primaTabulaAdDeum     => 3
  | .secundaTabulaAdProximum => 7

/-- Whether a moral grade is immediately promulgated in the Decalogue or presupposes/follows it. -/
def requiritEruditionemSapientum : GradusPraeceptorumMoralium → Bool
  | .principiaPrimaPerSeNota   => false
  | .praeceptaDecalogiProxima  => false
  | .praeceptaMoraliaRemotiora => true

/-- Complete typed exegetical/historical taxonomy structure for `I_II_Q98_Q101_DeLegeVeteri`. -/
structure DeLegeVeteriExegeticalTaxonomy where
  articles                        : List ArticulusLegisVeteris
  record                          : ArticulusLegisVeteris → ArticleRecord
  allCovered                      : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                   : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                    : ∀ a, (record a).authorship = .AUTHENTIC_ST
  allPartI_II                     : ∀ a, (record a).part = .I_II
  tripartitaPraecepta             : List GenusPraeceptiLegisVeteris
  tripartitaExhaustiva            : tripartitaPraecepta.length = 3
  decalogueCountByTable           : TabulaDecalogi → Nat
  decalogueTotalIsTen             : decalogueCountByTable .primaTabulaAdDeum +
                                    decalogueCountByTable .secundaTabulaAdProximum = 10
  ceremonialSpecies               : List SpeciesCaeremoniarum
  ceremonialSpeciesAreFour        : ceremonialSpecies.length = 4
  inducementMode                  : StatusHistoricusLegis → ModusInducendiLegis
  oldLawUsesTemporalPromises      : inducementMode .lexVetusPaedagogusInChristum =
                                      .promissionesEtComminationesTemporales
  newLawUsesSpiritualPromises     : inducementMode .lexNovaGratiaePerfecta =
                                      .promissionesSpiritualesGratiae
  moralPreceptsJustifyExOpereSuo  : Bool
  moralPreceptsDoNotJustify       : moralPreceptsJustifyExOpereSuo = false
  decalogueDispensableByHumans    : Bool
  decalogueNotDispensable         : decalogueDispensableByHumans = false
  modalis                         : OrdoModalis
  historicalOrderFittingNonAbs    : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `DeLegeVeteriExegeticalTaxonomy` grounded in `ST I-II, qq. 98-101`. -/
def canonicalDeLegeVeteriTaxonomy : DeLegeVeteriExegeticalTaxonomy where
  articles              := allArticles
  record                := recordOf
  allCovered            := all_articles_objections_covered
  allRegisterS5         := fun a => by cases a <;> rfl
  allAuthentic          := fun a => by cases a <;> rfl
  allPartI_II           := fun a => by cases a <;> rfl
  tripartitaPraecepta   := [.moralia, .caeremonialia, .iudicialia]
  tripartitaExhaustiva  := rfl
  decalogueCountByTable := numerusPraeceptorumInTabula
  decalogueTotalIsTen   := rfl
  ceremonialSpecies     := [.sacrificia, .sacra, .sacramenta, .observantiae]
  ceremonialSpeciesAreFour := rfl
  inducementMode := fun
    | .lexNaturaeObscurata          => .promissionesEtComminationesTemporales
    | .lexVetusPaedagogusInChristum => .promissionesEtComminationesTemporales
    | .lexNovaGratiaePerfecta       => .promissionesSpiritualesGratiae
  oldLawUsesTemporalPromises     := rfl
  newLawUsesSpiritualPromises    := rfl
  moralPreceptsJustifyExOpereSuo := false
  moralPreceptsDoNotJustify      := rfl
  decalogueDispensableByHumans   := false
  decalogueNotDispensable        := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  historicalOrderFittingNonAbs := by
    refine ⟨numerusPraeceptorumInTabula .primaTabulaAdDeum +
            numerusPraeceptorumInTabula .secundaTabulaAdProximum = 10, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Kernel non-collapse theorem specialized to `I_II_Q98_Q101_DeLegeVeteri`:
the historical-pedagogical fittingness (`conveniens` / `congruum`) governing the election of Israel (`q. 98, a. 4`),
the Mosaic timing (`q. 98, a. 6`), temporal promises (`q. 99, a. 6`), and the manifold ceremonial precepts
(`q. 101, a. 3-4`) never collapses into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem deLegeVeteri_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/--
Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
and realized in `canonicalDeLegeVeteriTaxonomy`: historical-pedagogical ordinances of the Old Law
are fitting (`conveniens`) and possible (`possibile`), yet not absolutely necessary (`¬ necessariumAbsolute`).
-/
theorem deLegeVeteri_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalDeLegeVeteriTaxonomy.modalis.conveniens
      (canonicalDeLegeVeteriTaxonomy.inducementMode .lexVetusPaedagogusInChristum =
        .promissionesEtComminationesTemporales) ∧
     canonicalDeLegeVeteriTaxonomy.modalis.possibile
      (canonicalDeLegeVeteriTaxonomy.inducementMode .lexVetusPaedagogusInChristum =
        .promissionesEtComminationesTemporales) ∧
     ¬ canonicalDeLegeVeteriTaxonomy.modalis.necessariumAbsolute
      (canonicalDeLegeVeteriTaxonomy.inducementMode .lexVetusPaedagogusInChristum =
        .promissionesEtComminationesTemporales)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, rfl, id⟩

/--
Every `conveniens` thesis admitted by `OrdoModalis` entails `possibile`, while leaving room
for non-necessity (`¬ necessariumAbsolute`) across the dispensable historical economy of `LexVetus`.
-/
theorem deLegeVeteri_conveniens_impl_possibile_non_abs :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`I-II.q98.a1` .. `I-II.q101.a4`) -/

/-- Typed specification for `I-II.q98.a1` (goodness and relative imperfection of the Old Law). -/
structure BonitasLegisVeterisSpec where
  historicalStatus   : StatusHistoricusLegis
  accordsWithReason  : Bool
  repressesConcupisc : Bool
  perfectsInternal   : Bool

def q98_a1_spec : BonitasLegisVeterisSpec where
  historicalStatus   := .lexVetusPaedagogusInChristum
  accordsWithReason  := true
  repressesConcupisc := true
  perfectsInternal   := false

/--
@provenance st_id="I-II.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "Lex", "Gratia", "Conveniens"]
@english_summary "In I-II.q98.a1, the Old Law was good (`lex vetus est bona`) because it harmonized with reason and restrained concupiscence, yet remained imperfect relative to the New Law of grace, serving as a pedagogue leading to Christ (Gal. 3:24)."
-/
theorem thm_I_II_q98_a1 :
    q98_a1_spec.accordsWithReason = true ∧
    q98_a1_spec.repressesConcupisc = true ∧
    q98_a1_spec.perfectsInternal = false ∧
    q98_a1_spec.historicalStatus = .lexVetusPaedagogusInChristum ∧
    allObjectionsCovered (recordOf .I_II_q98_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q98.a2` (divine authorship of the Old Law against Manichaean dualism). -/
structure OriginesDivinaeSpec where
  critiquedTradition : TraditioExegeticaHistorica
  ordainedToChrist   : Bool
  leadsToTrueGod     : Bool

def q98_a2_spec : OriginesDivinaeSpec where
  critiquedTradition := .augustinusContraManichaeosEtDecalogus
  ordainedToChrist   := true
  leadsToTrueGod     := true

/--
@provenance st_id="I-II.q98.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "LexDivina", "Intentio", "Esse"]
@english_summary "In I-II.q98.a2, against Manichaean dualism, the Old Law was given by the true and good God: its end manifests its author, since it directs human beings to true monotheistic worship and prepares the way to Christ."
-/
theorem thm_I_II_q98_a2 :
    q98_a2_spec.ordainedToChrist = true ∧
    q98_a2_spec.leadsToTrueGod = true ∧
    q98_a2_spec.critiquedTradition = .augustinusContraManichaeosEtDecalogus ∧
    (recordOf .I_II_q98_a2).numObjections = 4 ∧
    allObjectionsCovered (recordOf .I_II_q98_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q98.a3` (promulgation through angelic mediation). -/
structure MediatioAngelicaSpec where
  authoritySource    : TraditioExegeticaHistorica
  principalAuthorGod : Bool
  ministerialAngels  : Bool

def q98_a3_spec : MediatioAngelicaSpec where
  authoritySource    := .dionysiusHierarchiaCaelestis
  principalAuthorGod := true
  ministerialAngels  := true

/--
@provenance st_id="I-II.q98.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexDivina", "LexVetus", "Ratio", "SecundumSe"]
@english_summary "In I-II.q98.a3, following Dionysius and Gal. 3:19, God remains the principal author of the Old Law while promulgating it through the ministry of angels according to the hierarchical order of divine providence, unlike the New Law spoken immediately by the incarnate Son."
-/
theorem thm_I_II_q98_a3 :
    q98_a3_spec.principalAuthorGod = true ∧
    q98_a3_spec.ministerialAngels = true ∧
    q98_a3_spec.authoritySource = .dionysiusHierarchiaCaelestis ∧
    allObjectionsCovered (recordOf .I_II_q98_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q98.a4` (historical fittingness of giving the Law to the Jewish people alone). -/
structure ElectioPopuliSpec where
  modalGrade         : GradusModalisExegeseos
  givenToJewsAlone   : Bool
  gentilesSalvable   : Bool

def q98_a4_spec : ElectioPopuliSpec where
  modalGrade       := .convenientiaHistoricaPaedagogica
  givenToJewsAlone := true
  gentilesSalvable := true

/--
@provenance st_id="I-II.q98.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "LexVetus", "Gratia", "LexNaturalis"]
@english_summary "In I-II.q98.a4, it was fitting (`conveniens`) that the Old Law be given to the Jewish people alone to preserve true worship in a people chosen by grace, consecrate Christ's lineage, and humble human pride, while Gentiles could still be saved by faith and natural law."
-/
theorem thm_I_II_q98_a4 :
    q98_a4_spec.modalGrade = .convenientiaHistoricaPaedagogica ∧
    q98_a4_spec.givenToJewsAlone = true ∧
    q98_a4_spec.gentilesSalvable = true ∧
    ¬ canonicalDeLegeVeteriTaxonomy.modalis.necessariumAbsolute (q98_a4_spec.givenToJewsAlone = true) ∧
    allObjectionsCovered (recordOf .I_II_q98_a4) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `I-II.q98.a5` (scope of obligation: moral vs. positive precepts). -/
structure ObligatioGentiumSpec where
  allBoundToMoralia       : Bool
  onlyJewsBoundToPositive : Bool
  proselytesAdmitted      : Bool

def q98_a5_spec : ObligatioGentiumSpec where
  allBoundToMoralia       := true
  onlyJewsBoundToPositive := true
  proselytesAdmitted      := true

/--
@provenance st_id="I-II.q98.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "LexNaturalis", "BonumCommune", "PerSe"]
@english_summary "In I-II.q98.a5, only the Jewish people (and proselytes who joined their polity) were bound to observe the positive ceremonial and judicial precepts of the Old Law, whereas all human beings were bound to its moral precepts insofar as these belong to the natural law."
-/
theorem thm_I_II_q98_a5 :
    q98_a5_spec.allBoundToMoralia = true ∧
    q98_a5_spec.onlyJewsBoundToPositive = true ∧
    q98_a5_spec.proselytesAdmitted = true ∧
    allObjectionsCovered (recordOf .I_II_q98_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q98.a6` (Mosaic timing between natural law and the law of grace). -/
structure TempusCongruumMoysiSpec where
  precedingStage : StatusHistoricusLegis
  givenStage     : StatusHistoricusLegis
  succeedingStage : StatusHistoricusLegis
  modalGrade     : GradusModalisExegeseos

def q98_a6_spec : TempusCongruumMoysiSpec where
  precedingStage  := .lexNaturaeObscurata
  givenStage      := .lexVetusPaedagogusInChristum
  succeedingStage := .lexNovaGratiaePerfecta
  modalGrade      := .convenientiaHistoricaPaedagogica

/--
@provenance st_id="I-II.q98.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "LexVetus", "LexNaturalis", "Gratia", "Motus"]
@english_summary "In I-II.q98.a6, the Old Law was most fittingly (`congruo tempore`) given at the time of Moses—after natural knowledge had been darkened by sin and human pride tested, yet before the full manifestation of Christ's grace—as an intermediate pedagogue."
-/
theorem thm_I_II_q98_a6 :
    q98_a6_spec.precedingStage = .lexNaturaeObscurata ∧
    q98_a6_spec.givenStage = .lexVetusPaedagogusInChristum ∧
    q98_a6_spec.succeedingStage = .lexNovaGratiaePerfecta ∧
    q98_a6_spec.modalGrade = .convenientiaHistoricaPaedagogica ∧
    canonicalDeLegeVeteriTaxonomy.modalis.conveniens (q98_a6_spec.givenStage = .lexVetusPaedagogusInChristum) ∧
    ¬ canonicalDeLegeVeteriTaxonomy.modalis.necessariumAbsolute (q98_a6_spec.givenStage = .lexVetusPaedagogusInChristum) ∧
    allObjectionsCovered (recordOf .I_II_q98_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `I-II.q99.a1` (multiplicity of precepts ordered to one common end). -/
structure PluralitasPraeceptorumSpec where
  singleUltimateEnd  : Bool
  multiplePrecepts   : Bool
  orderedToFriendship : Bool

def q99_a1_spec : PluralitasPraeceptorumSpec where
  singleUltimateEnd   := true
  multiplePrecepts    := true
  orderedToFriendship := true

/--
@provenance st_id="I-II.q99.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "BonumCommune", "Ratio", "Intentio"]
@english_summary "In I-II.q99.a1, although the Old Law is directed to one supreme end (friendship of human beings with God and one another), it rightly contains many precepts (`plura praecepta`) corresponding to the diverse acts and states required to attain that end."
-/
theorem thm_I_II_q99_a1 :
    q99_a1_spec.singleUltimateEnd = true ∧
    q99_a1_spec.multiplePrecepts = true ∧
    q99_a1_spec.orderedToFriendship = true ∧
    allObjectionsCovered (recordOf .I_II_q99_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q99.a2` (inclusion of moral precepts in the Old Law). -/
structure PraeceptaMoraliaInclusaSpec where
  genus              : GenusPraeceptiLegisVeteris
  containedInOldLaw  : Bool
  neededDueToSin     : Bool

def q99_a2_spec : PraeceptaMoraliaInclusaSpec where
  genus             := .moralia
  containedInOldLaw := true
  neededDueToSin    := true

/--
@provenance st_id="I-II.q99.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "LexNaturalis", "Virtus", "Ratio"]
@english_summary "In I-II.q99.a2, the Old Law contains moral precepts directing human acts according to reason and virtue, because human reason had been obscured by sin and needed explicit divine instruction concerning the natural law."
-/
theorem thm_I_II_q99_a2 :
    q99_a2_spec.genus = .moralia ∧
    q99_a2_spec.genus ∈ canonicalDeLegeVeteriTaxonomy.tripartitaPraecepta ∧
    q99_a2_spec.containedInOldLaw = true ∧
    q99_a2_spec.neededDueToSin = true ∧
    allObjectionsCovered (recordOf .I_II_q99_a2) = true :=
  ⟨rfl, by simp [q99_a2_spec, canonicalDeLegeVeteriTaxonomy], rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q99.a3` (ceremonial precepts as determinations of divine worship). -/
structure PraeceptaCaeremonialiaSpec where
  genus                 : GenusPraeceptiLegisVeteris
  determinesMoralWorship : Bool
  prefiguresChrist      : Bool

def q99_a3_spec : PraeceptaCaeremonialiaSpec where
  genus                  := .caeremonialia
  determinesMoralWorship := true
  prefiguresChrist       := true

/--
@provenance st_id="I-II.q99.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Determinatio", "LexDivina", "Conveniens"]
@english_summary "In I-II.q99.a3, besides moral precepts, the Old Law comprises ceremonial precepts as specific determinations of the moral duty of divine worship, uniting the community in sensible reverence and prefiguring Christ."
-/
theorem thm_I_II_q99_a3 :
    q99_a3_spec.genus = .caeremonialia ∧
    q99_a3_spec.genus ∈ canonicalDeLegeVeteriTaxonomy.tripartitaPraecepta ∧
    q99_a3_spec.determinesMoralWorship = true ∧
    q99_a3_spec.prefiguresChrist = true ∧
    allObjectionsCovered (recordOf .I_II_q99_a3) = true :=
  ⟨rfl, by simp [q99_a3_spec, canonicalDeLegeVeteriTaxonomy], rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q99.a4` (judicial precepts as determinations of justice among men). -/
structure PraeceptaIudicialiaSpec where
  genus                  : GenusPraeceptiLegisVeteris
  determinesHumanJustice : Bool
  ordersPolity           : Bool

def q99_a4_spec : PraeceptaIudicialiaSpec where
  genus                  := .iudicialia
  determinesHumanJustice := true
  ordersPolity           := true

/--
@provenance st_id="I-II.q99.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Determinatio", "Iustitia", "BonumCommune", "LexHumana"]
@english_summary "In I-II.q99.a4, besides moral and ceremonial precepts, the Old Law contains judicial precepts (`praecepta iudicialia`) as determinations of the moral precept of justice governing civic relations among members of the Israelite commonwealth."
-/
theorem thm_I_II_q99_a4 :
    q99_a4_spec.genus = .iudicialia ∧
    q99_a4_spec.genus ∈ canonicalDeLegeVeteriTaxonomy.tripartitaPraecepta ∧
    q99_a4_spec.determinesHumanJustice = true ∧
    q99_a4_spec.ordersPolity = true ∧
    allObjectionsCovered (recordOf .I_II_q99_a4) = true :=
  ⟨rfl, by simp [q99_a4_spec, canonicalDeLegeVeteriTaxonomy], rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q99.a5` (exhaustiveness of the threefold precept division; non-bijective). -/
structure SufficientiaTriplicisDivisionisSpec where
  genera              : List GenusPraeceptiLegisVeteris
  fourthSpeciesExists : Bool

def q99_a5_spec : SufficientiaTriplicisDivisionisSpec where
  genera              := canonicalDeLegeVeteriTaxonomy.tripartitaPraecepta
  fourthSpeciesExists := false

/--
@provenance st_id="I-II.q99.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "Iustitia", "Determinatio"]
@english_summary "In I-II.q99.a5, the Old Law contains no fourth kind of precept beyond the moral, ceremonial, and judicial precepts: admonitions, promises, and narratives dispose the hearer to obey rather than forming a separate precept class; this article exhibits non-bijective Disputatio topology (`DirectResp:OBJ_3,OBJ_4`)."
-/
theorem thm_I_II_q99_a5 :
    q99_a5_spec.genera.length = 3 ∧
    q99_a5_spec.fourthSpeciesExists = false ∧
    (recordOf .I_II_q99_a5).isNonBijective = true ∧
    (recordOf .I_II_q99_a5).directRespondeoTargets = [.obj 3, .obj 4] ∧
    allObjectionsCovered (recordOf .I_II_q99_a5) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q99.a6` (pedagogy of temporal promises and threats). -/
structure InductioTemporalisSpec where
  inducement     : ModusInducendiLegis
  modalGrade     : GradusModalisExegeseos
  pedagogicalEnd : StatusHistoricusLegis

def q99_a6_spec : InductioTemporalisSpec where
  inducement     := canonicalDeLegeVeteriTaxonomy.inducementMode .lexVetusPaedagogusInChristum
  modalGrade     := .convenientiaHistoricaPaedagogica
  pedagogicalEnd := .lexNovaGratiaePerfecta

/--
@provenance st_id="I-II.q99.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Conveniens", "Gratia", "Intentio"]
@english_summary "In I-II.q99.a6, the Old Law fittingly induced an imperfect and carnally minded people to obedience through temporal promises and threats, training them like children toward the spiritual goods promised in the New Law."
-/
theorem thm_I_II_q99_a6 :
    q99_a6_spec.inducement = .promissionesEtComminationesTemporales ∧
    q99_a6_spec.modalGrade = .convenientiaHistoricaPaedagogica ∧
    q99_a6_spec.pedagogicalEnd = .lexNovaGratiaePerfecta ∧
    ¬ canonicalDeLegeVeteriTaxonomy.modalis.necessariumAbsolute
      (q99_a6_spec.inducement = .promissionesEtComminationesTemporales) ∧
    allObjectionsCovered (recordOf .I_II_q99_a6) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `I-II.q100.a1` (natural-law grounding of all moral precepts; non-bijective). -/
structure ReductioAdLegemNaturaeSpec where
  grades              : List GradusPraeceptorumMoralium
  allBelongToNatLaw   : Bool

def q100_a1_spec : ReductioAdLegemNaturaeSpec where
  grades            := [.principiaPrimaPerSeNota, .praeceptaDecalogiProxima, .praeceptaMoraliaRemotiora]
  allBelongToNatLaw := true

/--
@provenance st_id="I-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexNaturalis", "LexVetus", "Ratio", "PerSe"]
@english_summary "In I-II.q100.a1, all moral precepts of the Old Law belong to the natural law in three distinct epistemic grades—first self-evident principles, proximate Decalogue conclusions, and remote conclusions discerned by the wise; all three objections are answered directly in the respondeo (`DirectResp:OBJ_1,OBJ_2,OBJ_3`)."
-/
theorem thm_I_II_q100_a1 :
    q100_a1_spec.grades.length = 3 ∧
    q100_a1_spec.allBelongToNatLaw = true ∧
    (recordOf .I_II_q100_a1).isNonBijective = true ∧
    (recordOf .I_II_q100_a1).resolutions = [] ∧
    (recordOf .I_II_q100_a1).directRespondeoTargets = [.obj 1, .obj 2, .obj 3] ∧
    allObjectionsCovered (recordOf .I_II_q100_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a2` (scope of divine vs. human law over acts of all virtues). -/
structure ActusOmniumVirtutumSpec where
  commandsAllVirtues : Bool
  orderedToDivineGood : Bool
  exceedsHumanLaw    : Bool

def q100_a2_spec : ActusOmniumVirtutumSpec where
  commandsAllVirtues  := true
  orderedToDivineGood := true
  exceedsHumanLaw     := true

/--
@provenance st_id="I-II.q100.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virtus", "LexDivina", "LexHumana", "BonumCommune", "Iustitia"]
@english_summary "In I-II.q100.a2, unlike human law which commands only acts ordered to earthly civic justice, divine law orders human beings to the community of God and therefore prescribes acts of all virtues insofar as they fall under reason."
-/
theorem thm_I_II_q100_a2 :
    q100_a2_spec.commandsAllVirtues = true ∧
    q100_a2_spec.orderedToDivineGood = true ∧
    q100_a2_spec.exceedsHumanLaw = true ∧
    allObjectionsCovered (recordOf .I_II_q100_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a3` (reducibility of all moral precepts to the Decalogue). -/
structure ReductioAdDecalogumSpec where
  charityPrincipiaAreTwo : Bool
  remoteMoraliaReduced   : Bool
  proximateGrade         : GradusPraeceptorumMoralium

def q100_a3_spec : ReductioAdDecalogumSpec where
  charityPrincipiaAreTwo := true
  remoteMoraliaReduced   := true
  proximateGrade         := .praeceptaDecalogiProxima

/--
@provenance st_id="I-II.q100.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexNaturalis", "Ratio", "PerSe", "LexVetus"]
@english_summary "In I-II.q100.a3, all moral precepts of the Old Law are reducible to the ten precepts of the Decalogue: the two precepts of love of God and neighbor as first principles implicit in them, and the remote moral precepts as secondary conclusions derived from them."
-/
theorem thm_I_II_q100_a3 :
    q100_a3_spec.charityPrincipiaAreTwo = true ∧
    q100_a3_spec.remoteMoraliaReduced = true ∧
    q100_a3_spec.proximateGrade = .praeceptaDecalogiProxima ∧
    allObjectionsCovered (recordOf .I_II_q100_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a4` (distinction of the ten precepts across the two tables). -/
structure DistinctioDecalogiSpec where
  tableCount    : TabulaDecalogi → Nat
  patristicRef  : TraditioExegeticaHistorica
  twoCoveting   : Bool

def q100_a4_spec : DistinctioDecalogiSpec where
  tableCount   := canonicalDeLegeVeteriTaxonomy.decalogueCountByTable
  patristicRef := .origenesEtPatresDeDecalogo
  twoCoveting  := true

/--
@provenance st_id="I-II.q100.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Iustitia", "Ratio", "Conveniens"]
@english_summary "In I-II.q100.a4, comparing Augustine's and Origen's divisions of the Decalogue, Thomas defends the distinction of ten precepts across two tables (three toward God and seven toward neighbor, distinguishing the two prohibitions of concupiscence by their objects)."
-/
theorem thm_I_II_q100_a4 :
    q100_a4_spec.tableCount .primaTabulaAdDeum = 3 ∧
    q100_a4_spec.tableCount .secundaTabulaAdProximum = 7 ∧
    q100_a4_spec.tableCount .primaTabulaAdDeum + q100_a4_spec.tableCount .secundaTabulaAdProximum = 10 ∧
    q100_a4_spec.twoCoveting = true ∧
    allObjectionsCovered (recordOf .I_II_q100_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a5` (sufficiency of the number ten for duties to God and neighbor). -/
structure SufficientiaDecemPraeceptorumSpec where
  firstTableDuties  : Nat
  secondTableDuties : Nat
  coversDeedWordDesire : Bool

def q100_a5_spec : SufficientiaDecemPraeceptorumSpec where
  firstTableDuties     := 3
  secondTableDuties    := 7
  coversDeedWordDesire := true

/--
@provenance st_id="I-II.q100.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Iustitia", "LexVetus", "Ratio", "BonumCommune"]
@english_summary "In I-II.q100.a5, the number ten exhaustively encompasses all natural duties of justice: three precepts govern reverence toward God (in worship, speech, and Sabbath rest), and seven govern justice toward neighbor (affirmative honor of parents plus negative prohibitions in deed, word, and desire)."
-/
theorem thm_I_II_q100_a5 :
    q100_a5_spec.firstTableDuties + q100_a5_spec.secondTableDuties = 10 ∧
    q100_a5_spec.coversDeedWordDesire = true ∧
    (recordOf .I_II_q100_a5).numObjections = 6 ∧
    allObjectionsCovered (recordOf .I_II_q100_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a6` (proper order of the Decalogue precepts). -/
structure OrdoDecalogiSpec where
  godBeforeNeighbor      : Bool
  parentsBeforeHarms     : Bool
  deedBeforeWordAndHeart : Bool

def q100_a6_spec : OrdoDecalogiSpec where
  godBeforeNeighbor      := true
  parentsBeforeHarms     := true
  deedBeforeWordAndHeart := true

/--
@provenance st_id="I-II.q100.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Iustitia", "Conveniens", "SecundumSe"]
@english_summary "In I-II.q100.a6, the ten precepts follow a fitting rational order: duties toward God precede duties toward neighbor, special filial debt precedes general prohibitions, and harms in deed (life, marriage, property) precede harms in word and inner coveting."
-/
theorem thm_I_II_q100_a6 :
    q100_a6_spec.godBeforeNeighbor = true ∧
    q100_a6_spec.parentsBeforeHarms = true ∧
    q100_a6_spec.deedBeforeWordAndHeart = true ∧
    allObjectionsCovered (recordOf .I_II_q100_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a7` (mode of formulation and immediate divine promulgation). -/
structure ModusTradendiDecalogumSpec where
  immediateByGod       : Bool
  adaptedToAllPeople   : Bool
  reasonsOrMotivesAdded : Bool

def q100_a7_spec : ModusTradendiDecalogumSpec where
  immediateByGod        := true
  adaptedToAllPeople    := true
  reasonsOrMotivesAdded := true

/--
@provenance st_id="I-II.q100.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexDivina", "LexVetus", "Conveniens", "Ratio"]
@english_summary "In I-II.q100.a7, the Decalogue precepts are suitably formulated directly by God to the whole people, stated clearly according to what is evident to all, with motives of divine benefit or punishment annexed where human compliance needs reinforcement."
-/
theorem thm_I_II_q100_a7 :
    q100_a7_spec.immediateByGod = true ∧
    q100_a7_spec.adaptedToAllPeople = true ∧
    q100_a7_spec.reasonsOrMotivesAdded = true ∧
    (recordOf .I_II_q100_a7).numObjections = 5 ∧
    allObjectionsCovered (recordOf .I_II_q100_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a8` (indispensability of the Decalogue precepts). -/
structure IndispensabilitasDecalogiSpec where
  status           : StatusDispensabilitatis
  containsLawIntent : Bool
  humanDispensation : Bool

def q100_a8_spec : IndispensabilitasDecalogiSpec where
  status            := .indispensabiliaSimpliciter
  containsLawIntent := true
  humanDispensation := canonicalDeLegeVeteriTaxonomy.decalogueDispensableByHumans

/--
@provenance st_id="I-II.q100.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexNaturalis", "Intentio", "Iustitia", "BonumCommune", "SecundumSe"]
@english_summary "In I-II.q100.a8, the precepts of the Decalogue are strictly indispensable (`indispensabilia`) because they embody the very intention of the divine legislator—order to God and justice; apparent Old Testament exceptions involve God as supreme Lord altering the underlying matter rather than dispensing against justice."
-/
theorem thm_I_II_q100_a8 :
    q100_a8_spec.status = .indispensabiliaSimpliciter ∧
    q100_a8_spec.containsLawIntent = true ∧
    q100_a8_spec.humanDispensation = false ∧
    allObjectionsCovered (recordOf .I_II_q100_a8) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a9` (whether the mode of virtue falls under the precept). -/
structure ModusVirtutisSpec where
  actSubstanceSubPraecepto : ModusObservantiae
  acquiredMode             : ModusObservantiae
  aristotelianReference    : TraditioExegeticaHistorica
  modeIsPenaltyObligation  : Bool

def q100_a9_spec : ModusVirtutisSpec where
  actSubstanceSubPraecepto := .substantiaActusVirtutis
  acquiredMode             := .modusVirtutisAcquisitae
  aristotelianReference    := .aristotelesEthicaEtPolitica
  modeIsPenaltyObligation  := false

/--
@provenance st_id="I-II.q100.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virtus", "ActusHominis", "Lex", "Intentio"]
@english_summary "In I-II.q100.a9, citing Aristotle's Nicomachean Ethics, the substance of a virtuous act falls under the precept of the law, but the `modus virtutis` (acting knowingly, willingly, and from a firm habit with delight) does not fall under the precept as an obligation incurring penalty, though it is the end toward which law trains."
-/
theorem thm_I_II_q100_a9 :
    q100_a9_spec.actSubstanceSubPraecepto = .substantiaActusVirtutis ∧
    q100_a9_spec.acquiredMode = .modusVirtutisAcquisitae ∧
    q100_a9_spec.modeIsPenaltyObligation = false ∧
    q100_a9_spec.aristotelianReference = .aristotelesEthicaEtPolitica ∧
    allObjectionsCovered (recordOf .I_II_q100_a9) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a10` (whether the mode of charity falls under the divine precept). -/
structure ModusCaritatisSpec where
  charityMode          : ModusObservantiae
  fallsAsEndOfPrecept  : Bool
  strictMeasureInVia   : Bool

def q100_a10_spec : ModusCaritatisSpec where
  charityMode         := .modusCaritatisUtFinis
  fallsAsEndOfPrecept := true
  strictMeasureInVia  := false

/--
@provenance st_id="I-II.q100.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexDivina", "Gratia", "Intentio", "Virtus"]
@english_summary "In I-II.q100.a10, the act of charity falls directly under the divine precept, whereas the `modus caritatis` (referring every act to God in charity) falls under the precept not as the strict measure of fulfilling each particular command in this life, but as the intended end (`finis praecepti`)."
-/
theorem thm_I_II_q100_a10 :
    q100_a10_spec.charityMode = .modusCaritatisUtFinis ∧
    q100_a10_spec.fallsAsEndOfPrecept = true ∧
    q100_a10_spec.strictMeasureInVia = false ∧
    allObjectionsCovered (recordOf .I_II_q100_a10) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a11` (distinction of additional remote moral precepts besides the Decalogue). -/
structure AliaPraeceptaMoraliaSpec where
  grade                : GradusPraeceptorumMoralium
  requiresWiseInquiry  : Bool
  protectsDecalogue    : Bool

def q100_a11_spec : AliaPraeceptaMoraliaSpec where
  grade               := .praeceptaMoraliaRemotiora
  requiresWiseInquiry := requiritEruditionemSapientum .praeceptaMoraliaRemotiora
  protectsDecalogue   := true

/--
@provenance st_id="I-II.q100.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexNaturalis", "Ratio", "Virtus", "Determinatio"]
@english_summary "In I-II.q100.a11, besides the two foundational principles of charity and the ten precepts of the Decalogue, the Old Law rightly distinguishes superadded moral precepts—remote conclusions of natural reason discerned by the wise that apply and safeguard the Decalogue."
-/
theorem thm_I_II_q100_a11 :
    q100_a11_spec.grade = .praeceptaMoraliaRemotiora ∧
    q100_a11_spec.requiresWiseInquiry = true ∧
    q100_a11_spec.protectsDecalogue = true ∧
    allObjectionsCovered (recordOf .I_II_q100_a11) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q100.a12` (moral precepts of the Old Law do not justify by themselves). -/
structure IustificatioExLegeSpec where
  justifiesExOpereSuo   : Bool
  disposesToJustice     : Bool
  justificationByGrace  : Bool
  apostolicWitness      : TraditioExegeticaHistorica

def q100_a12_spec : IustificatioExLegeSpec where
  justifiesExOpereSuo  := canonicalDeLegeVeteriTaxonomy.moralPreceptsJustifyExOpereSuo
  disposesToJustice    := true
  justificationByGrace := true
  apostolicWitness     := .paulusApostolusGalRomHeb

/--
@provenance st_id="I-II.q100.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Iustitia", "Virtus", "LexVetus", "PerAccidens"]
@english_summary "In I-II.q100.a12, following St. Paul, the moral precepts of the Old Law could not justify human beings as an efficient cause of sanctifying `gratia` (which comes only through faith in Christ), though they could produce acquired civic righteousness and dispose sinners to seek grace."
-/
theorem thm_I_II_q100_a12 :
    q100_a12_spec.justifiesExOpereSuo = false ∧
    q100_a12_spec.disposesToJustice = true ∧
    q100_a12_spec.justificationByGrace = true ∧
    q100_a12_spec.apostolicWitness = .paulusApostolusGalRomHeb ∧
    allObjectionsCovered (recordOf .I_II_q100_a12) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q101.a1` (nature of ceremonial precepts as determinations of divine worship). -/
structure RatioCultusCaeremoniarumSpec where
  genus                 : GenusPraeceptiLegisVeteris
  pertainsToDivineWorship : Bool
  exteriorSensibleActs  : Bool

def q101_a1_spec : RatioCultusCaeremoniarumSpec where
  genus                   := .caeremonialia
  pertainsToDivineWorship := true
  exteriorSensibleActs    := true

/--
@provenance st_id="I-II.q101.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Determinatio", "LexDivina", "Natura"]
@english_summary "In I-II.q101.a1, the essence of the ceremonial precepts consists in their ordering exterior sensible acts to the worship of God (`cultus Dei`), serving as divine determinations of the natural moral duty to honor God."
-/
theorem thm_I_II_q101_a1 :
    q101_a1_spec.genus = .caeremonialia ∧
    q101_a1_spec.pertainsToDivineWorship = true ∧
    q101_a1_spec.exteriorSensibleActs = true ∧
    (recordOf .I_II_q101_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .I_II_q101_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q101.a2` (figurative character of the ceremonial precepts; non-bijective). -/
structure FiguralitasCaeremoniarumSpec where
  ratios             : List RatioCaeremonialium
  figurativeOfChrist : Bool

def q101_a2_spec : FiguralitasCaeremoniarumSpec where
  ratios             := [.litteralisAdCultumProTempore, .figuralisAdChristumEtEcclesiam]
  figurativeOfChrist := true

/--
@provenance st_id="I-II.q101.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "Gratia", "Conveniens"]
@english_summary "In I-II.q101.a2, the ceremonial precepts are figurative (`figuralia`): they possess both a literal rationale ordering Israel's worship for that historical state and a figurative rationale prefiguring Christ and the mysteries of grace; OBJ_4 is answered directly in the respondeo (`DirectResp:OBJ_4`)."
-/
theorem thm_I_II_q101_a2 :
    q101_a2_spec.ratios.length = 2 ∧
    q101_a2_spec.figurativeOfChrist = true ∧
    (recordOf .I_II_q101_a2).isNonBijective = true ∧
    (recordOf .I_II_q101_a2).directRespondeoTargets = [.obj 4] ∧
    allObjectionsCovered (recordOf .I_II_q101_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `I-II.q101.a3` (fittingness of the multitude of ceremonial precepts). -/
structure MultitudoCaeremoniarumSpec where
  modalGrade         : GradusModalisExegeseos
  curbsIdolatry      : Bool
  manifestsChristRich : Bool

def q101_a3_spec : MultitudoCaeremoniarumSpec where
  modalGrade          := .convenientiaHistoricaPaedagogica
  curbsIdolatry       := true
  manifestsChristRich := true

/--
@provenance st_id="I-II.q101.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "LexVetus", "Ratio", "Intentio"]
@english_summary "In I-II.q101.a3, it was fitting (`conveniens`) that the Old Law contain numerous ceremonial precepts, both to keep a people prone to idolatry continuously occupied in divine worship and to signify the manifold mysteries of Christ."
-/
theorem thm_I_II_q101_a3 :
    q101_a3_spec.modalGrade = .convenientiaHistoricaPaedagogica ∧
    q101_a3_spec.curbsIdolatry = true ∧
    q101_a3_spec.manifestsChristRich = true ∧
    canonicalDeLegeVeteriTaxonomy.modalis.conveniens (q101_a3_spec.curbsIdolatry = true) ∧
    ¬ canonicalDeLegeVeteriTaxonomy.modalis.necessariumAbsolute (q101_a3_spec.curbsIdolatry = true) ∧
    allObjectionsCovered (recordOf .I_II_q101_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `I-II.q101.a4` (fourfold division of ceremonial precepts). -/
structure QuattuorSpeciesCaeremoniarumSpec where
  species    : List SpeciesCaeremoniarum
  modalGrade : GradusModalisExegeseos

def q101_a4_spec : QuattuorSpeciesCaeremoniarumSpec where
  species    := canonicalDeLegeVeteriTaxonomy.ceremonialSpecies
  modalGrade := .convenientiaHistoricaPaedagogica

/--
@provenance st_id="I-II.q101.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Determinatio", "Conveniens", "Ratio"]
@english_summary "In I-II.q101.a4, the ceremonial precepts are fittingly divided into four classes: `sacrificia` (offerings directly to God), `sacra` (places, vessels, and ministers of worship), `sacramenta` (rites sanctifying the worshippers), and `observantiae` (distinctive dietary and daily observances of the chosen people)."
-/
theorem thm_I_II_q101_a4 :
    q101_a4_spec.species = [.sacrificia, .sacra, .sacramenta, .observantiae] ∧
    q101_a4_spec.species.length = 4 ∧
    q101_a4_spec.modalGrade = .convenientiaHistoricaPaedagogica ∧
    (recordOf .I_II_q101_a4).numObjections = 5 ∧
    allObjectionsCovered (recordOf .I_II_q101_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.I_II_Q98_Q101_DeLegeVeteri
