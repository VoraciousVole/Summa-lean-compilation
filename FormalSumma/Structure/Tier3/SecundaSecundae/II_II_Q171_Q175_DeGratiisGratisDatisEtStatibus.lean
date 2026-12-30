import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="II-II.q171.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Habitus", "Essentia", "Natura", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "Motus", "Intentio"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Secunda Secundae, Questions 171-175 (II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus, 28 articles): essence, transient light, object, partiality, discernment, and infallibility of prophecy (q. 171); divine cause, angelic mediation, natural and moral dispositions, and demonic counterfeits (q. 172); mode of prophetic knowledge without beatific vision, light vs. species, sensory abstraction, and prophetic instinct (q. 173); threefold division, superiority of intellectual vision, degrees, Moses, non-prophecy in the blessed, and historical growth across ages (q. 174); elevation, cognitive formality, Paul's transient vision of the Divine Essence, sensory withdrawal, non-separation from the body, and nescience of bodily state in rapture (q. 175), together with OrdoModalis non-collapse proofs."
-/

namespace FormalSumma.Structure.Tier3.II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`II-II.q171`–`II-II.q175`) -/

/-- Canonical enumeration of all 28 articles in `II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus`. -/
inductive ArticulusProphetiaeEtRaptus where
  | II_II_q171_a1 | II_II_q171_a2 | II_II_q171_a3 | II_II_q171_a4 | II_II_q171_a5 | II_II_q171_a6
  | II_II_q172_a1 | II_II_q172_a2 | II_II_q172_a3 | II_II_q172_a4 | II_II_q172_a5 | II_II_q172_a6
  | II_II_q173_a1 | II_II_q173_a2 | II_II_q173_a3 | II_II_q173_a4
  | II_II_q174_a1 | II_II_q174_a2 | II_II_q174_a3 | II_II_q174_a4 | II_II_q174_a5 | II_II_q174_a6
  | II_II_q175_a1 | II_II_q175_a2 | II_II_q175_a3 | II_II_q175_a4 | II_II_q175_a5 | II_II_q175_a6
  deriving DecidableEq, Repr, BEq

/-- Complete list of the 28 authentic articles in `II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus`. -/
def allArticles : List ArticulusProphetiaeEtRaptus :=
  [ .II_II_q171_a1, .II_II_q171_a2, .II_II_q171_a3, .II_II_q171_a4, .II_II_q171_a5, .II_II_q171_a6
  , .II_II_q172_a1, .II_II_q172_a2, .II_II_q172_a3, .II_II_q172_a4, .II_II_q172_a5, .II_II_q172_a6
  , .II_II_q173_a1, .II_II_q173_a2, .II_II_q173_a3, .II_II_q173_a4
  , .II_II_q174_a1, .II_II_q174_a2, .II_II_q174_a3, .II_II_q174_a4, .II_II_q174_a5, .II_II_q174_a6
  , .II_II_q175_a1, .II_II_q175_a2, .II_II_q175_a3, .II_II_q175_a4, .II_II_q175_a5, .II_II_q175_a6
  ]

theorem allArticles_count : allArticles.length = 28 := rfl

/-- Exact `ArticleRecord` Disputatio metadata matching the sliced context packet. -/
def recordOf : ArticulusProphetiaeEtRaptus → ArticleRecord
  | .II_II_q171_a1 =>
      { stId := "II-II.q171.a1", part := .II_II, question := 171, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q171_a2 =>
      { stId := "II-II.q171.a2", part := .II_II, question := 171, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q171_a3 =>
      { stId := "II-II.q171.a3", part := .II_II, question := 171, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q171_a4 =>
      { stId := "II-II.q171.a4", part := .II_II, question := 171, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q171_a5 =>
      { stId := "II-II.q171.a5", part := .II_II, question := 171, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions := []
      , directRespondeoTargets := [.obj 1, .obj 2, .obj 3]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q171_a6 =>
      { stId := "II-II.q171.a6", part := .II_II, question := 171, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q172_a1 =>
      { stId := "II-II.q172.a1", part := .II_II, question := 172, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q172_a2 =>
      { stId := "II-II.q172.a2", part := .II_II, question := 172, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q172_a3 =>
      { stId := "II-II.q172.a3", part := .II_II, question := 172, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q172_a4 =>
      { stId := "II-II.q172.a4", part := .II_II, question := 172, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q172_a5 =>
      { stId := "II-II.q172.a5", part := .II_II, question := 172, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q172_a6 =>
      { stId := "II-II.q172.a6", part := .II_II, question := 172, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q173_a1 =>
      { stId := "II-II.q173.a1", part := .II_II, question := 173, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q173_a2 =>
      { stId := "II-II.q173.a2", part := .II_II, question := 173, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q173_a3 =>
      { stId := "II-II.q173.a3", part := .II_II, question := 173, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.sc 1], .QUALIFIED_SED_CONTRA⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q173_a4 =>
      { stId := "II-II.q173.a4", part := .II_II, question := 173, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions := []
      , directRespondeoTargets := [.obj 1, .obj 2, .obj 3]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q174_a1 =>
      { stId := "II-II.q174.a1", part := .II_II, question := 174, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q174_a2 =>
      { stId := "II-II.q174.a2", part := .II_II, question := 174, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q174_a3 =>
      { stId := "II-II.q174.a3", part := .II_II, question := 174, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q174_a4 =>
      { stId := "II-II.q174.a4", part := .II_II, question := 174, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q174_a5 =>
      { stId := "II-II.q174.a5", part := .II_II, question := 174, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q174_a6 =>
      { stId := "II-II.q174.a6", part := .II_II, question := 174, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q175_a1 =>
      { stId := "II-II.q175.a1", part := .II_II, question := 175, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q175_a2 =>
      { stId := "II-II.q175.a2", part := .II_II, question := 175, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q175_a3 =>
      { stId := "II-II.q175.a3", part := .II_II, question := 175, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q175_a4 =>
      { stId := "II-II.q175.a4", part := .II_II, question := 175, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q175_a5 =>
      { stId := "II-II.q175.a5", part := .II_II, question := 175, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q175_a6 =>
      { stId := "II-II.q175.a6", part := .II_II, question := 175, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection across all 28 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 3 articles in `II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus` exhibit non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_3 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 3 := rfl

/-- Zero articles in `II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Charismatic vs. sanctifying grace classification (`ST II-II, q. 171, prooemium; q. 172, a. 4`). -/
inductive GenusGratiae where
  | gratiaGratisDataAdUtilitatemEcclesiae
  | gratiaGratumFaciensPerCaritatem
  deriving DecidableEq, Repr, BEq

/-- Primary vs. secondary and confirmatory acts of prophecy (`ST II-II, q. 171, a. 1`). -/
inductive ActusProphetiae where
  | cognitioPrimaria
  | locutioSecundaria
  | miraculaConfirmativa
  deriving DecidableEq, Repr, BEq

/-- Epistemic and causal modes of prophetic or quasi-prophetic motion (`ST II-II, q. 171, a. 5; q. 172, a. 1, 5; q. 173, a. 4`). -/
inductive ModusMotionisPropheticae where
  | lumenPropheticumCumCognitione
  | instinctusPropheticusSineCognitione
  | divinatioNaturalis
  | suggerentiaDaemonica
  deriving DecidableEq, Repr, BEq

/-- Threefold division of prophecy (`ST II-II, q. 174, a. 1`). -/
inductive DivisioProphetiae where
  | prophetiaPraedestinationis
  | prophetiaPraescientiae
  | prophetiaComminationis
  deriving DecidableEq, Repr, BEq

/-- Cognitive medium of prophetic revelation (`ST II-II, q. 173, a. 2-3; q. 174, a. 2-3`). -/
inductive MediumVisionisPropheticae where
  | visioIntellectualisPura
  | visioImaginariaCumLumineIntellectuali
  | visioSensibilisCorporalis
  deriving DecidableEq, Repr, BEq

/-- Three historical ages of progressive prophetic disclosure (`ST II-II, q. 174, a. 6`). -/
inductive AetasRevelationis where
  | anteLegemPatriarchae
  | subLegeMoysesEtProphetae
  | tempusGratiaeChristusEtApostoli
  deriving DecidableEq, Repr, BEq

/-- Cognitive state of the human subject relative to the Divine Essence (`ST II-II, q. 173, a. 1; q. 174, a. 5; q. 175, a. 3`). -/
inductive StatusVisionisDivinae where
  | viatorPerSpeculumPropheticum
  | raptusTransiensInEssentiam
  | comprehensorPerHabitumGloriae
  deriving DecidableEq, Repr, BEq

/-- Mode of bodily abstraction or separation in prophecy and rapture (`ST II-II, q. 173, a. 3; q. 175, a. 4-5`). -/
inductive StatusUnionisAnimaeEtCorporis where
  | sensusExterioresVigiles
  | alienatioASensibusSalvaFormaSubstantiali
  | separatioAnimaePerMortem
  deriving DecidableEq, Repr, BEq

/-- Patristic, apostolic, and exegetical authorities engaged in `II-II, qq. 171-175`. -/
inductive TraditioExegeticaHistorica where
  | paulus2Cor12Et1Cor14
  | augustinusDeGenesiAdLitt
  | hieronymusEtGlossaOrdinaria
  | dionysiusHierarchiaCaelestis
  | gregoriusMoraliaEtHomiliae
  deriving DecidableEq, Repr, BEq

/-- Modal register distinguishing absolute divine truth, suppositional conditions, and historical/dispositive fittingness. -/
inductive GradusModalisExegeseos where
  | necessitasExVeritateDivina
  | necessitasExSuppositioneMedii
  | convenientiaHistoricaDispositiva
  deriving DecidableEq, Repr, BEq

/-- Whether sensory alienation is suppositionally required for a given prophetic medium (`ST II-II, q. 173, a. 3`). -/
def requiritAlienationemASensibus : MediumVisionisPropheticae → Bool
  | .visioIntellectualisPura               => false
  | .visioImaginariaCumLumineIntellectuali => true
  | .visioSensibilisCorporalis             => false

/-- Whether a prophetic division can be averted conditionally via secondary causes (`ST II-II, q. 171, a. 6; q. 174, a. 1`). -/
def conditionalisInCausisSecundis : DivisioProphetiae → Bool
  | .prophetiaPraedestinationis => false
  | .prophetiaPraescientiae     => false
  | .prophetiaComminationis     => true

/-- Complete typed exegetical/historical taxonomy structure for `II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus`. -/
structure DeGratiisGratisDatisEtStatibusTaxonomy where
  articles                        : List ArticulusProphetiaeEtRaptus
  record                          : ArticulusProphetiaeEtRaptus → ArticleRecord
  allCovered                      : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                   : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                    : ∀ a, (record a).authorship = .AUTHENTIC_ST
  allPartII_II                    : ∀ a, (record a).part = .II_II
  gratiaClassification            : GenusGratiae
  isGratiaGratisData              : gratiaClassification = .gratiaGratisDataAdUtilitatemEcclesiae
  prophetiaIsPermanentHabitus     : Bool
  notPermanentHabitus             : prophetiaIsPermanentHabitus = false
  prophetiaCanSubesseFalsum       : Bool
  cannotSubesseFalsum             : prophetiaCanSubesseFalsum = false
  moralGoodnessStrictlyNecessary  : Bool
  moralGoodnessNotStrictlyNec     : moralGoodnessStrictlyNecessary = false
  propheticDivisions              : List DivisioProphetiae
  propheticDivisionsAreThree      : propheticDivisions.length = 3
  revelationAges                  : List AetasRevelationis
  revelationAgesAreThree          : revelationAges.length = 3
  paulVisionMode                  : StatusVisionisDivinae
  paulSawEssenceTransiently       : paulVisionMode = .raptusTransiensInEssentiam
  paulBodilyState                 : StatusUnionisAnimaeEtCorporis
  paulRetainedSubstantialUnion    : paulBodilyState = .alienatioASensibusSalvaFormaSubstantiali
  modalis                         : OrdoModalis
  dispositiveOrderFittingNonAbs   : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `DeGratiisGratisDatisEtStatibusTaxonomy` grounded in `ST II-II, qq. 171-175`. -/
def canonicalProphetiaRaptusTaxonomy : DeGratiisGratisDatisEtStatibusTaxonomy where
  articles                       := allArticles
  record                         := recordOf
  allCovered                     := all_articles_objections_covered
  allRegisterS5                  := fun a => by cases a <;> rfl
  allAuthentic                   := fun a => by cases a <;> rfl
  allPartII_II                   := fun a => by cases a <;> rfl
  gratiaClassification           := .gratiaGratisDataAdUtilitatemEcclesiae
  isGratiaGratisData             := rfl
  prophetiaIsPermanentHabitus    := false
  notPermanentHabitus            := rfl
  prophetiaCanSubesseFalsum      := false
  cannotSubesseFalsum            := rfl
  moralGoodnessStrictlyNecessary := false
  moralGoodnessNotStrictlyNec    := rfl
  propheticDivisions             :=
    [.prophetiaPraedestinationis, .prophetiaPraescientiae, .prophetiaComminationis]
  propheticDivisionsAreThree     := rfl
  revelationAges                 :=
    [.anteLegemPatriarchae, .subLegeMoysesEtProphetae, .tempusGratiaeChristusEtApostoli]
  revelationAgesAreThree         := rfl
  paulVisionMode                 := .raptusTransiensInEssentiam
  paulSawEssenceTransiently      := rfl
  paulBodilyState                := .alienatioASensibusSalvaFormaSubstantiali
  paulRetainedSubstantialUnion   := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  dispositiveOrderFittingNonAbs := by
    refine ⟨([AetasRevelationis.anteLegemPatriarchae, AetasRevelationis.subLegeMoysesEtProphetae, AetasRevelationis.tempusGratiaeChristusEtApostoli]).length = 3, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Kernel non-collapse theorem specialized to `II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus`:
dispositive and historical fittingness (`conveniens`)—such as angelic mediation (`q. 172, a. 2`),
natural temperament (`q. 172, a. 3`), moral goodness (`q. 172, a. 4`), and the historical pedagogy
of prophetic revelation across the three ages (`q. 174, a. 6`)—never collapses into absolute
metaphysical necessity (`necessariumAbsolute`).
-/
theorem prophetia_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/--
Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
and realized in `canonicalProphetiaRaptusTaxonomy`: moral and natural dispositions for prophecy and
the threefold historical progression of revelation are fitting (`conveniens`) and possible (`possibile`),
yet not absolutely necessary (`¬ necessariumAbsolute`).
-/
theorem prophetia_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalProphetiaRaptusTaxonomy.modalis.conveniens
      (canonicalProphetiaRaptusTaxonomy.moralGoodnessStrictlyNecessary = false) ∧
     canonicalProphetiaRaptusTaxonomy.modalis.possibile
      (canonicalProphetiaRaptusTaxonomy.moralGoodnessStrictlyNecessary = false) ∧
     ¬ canonicalProphetiaRaptusTaxonomy.modalis.necessariumAbsolute
      (canonicalProphetiaRaptusTaxonomy.moralGoodnessStrictlyNecessary = false)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, rfl, id⟩

/--
Every `conveniens` thesis admitted by `OrdoModalis` entails `possibile`, preserving the contingency
of divine charismatic distribution (`gratia gratis data`) against absolute determinism.
-/
theorem prophetia_conveniens_impl_possibile_non_abs :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`II-II.q171.a1` .. `II-II.q175.a6`) -/

/-- Typed specification for `II-II.q171.a1` (prophecy pertaining primarily to knowledge). -/
structure EssentiaProphetiaeSpec where
  primaryAct       : ActusProphetiae
  secondaryAct     : ActusProphetiae
  confirmatoryAct  : ActusProphetiae
  gratiaKind       : GenusGratiae

def q171_a1_spec : EssentiaProphetiaeSpec where
  primaryAct      := .cognitioPrimaria
  secondaryAct    := .locutioSecundaria
  confirmatoryAct := .miraculaConfirmativa
  gratiaKind      := .gratiaGratisDataAdUtilitatemEcclesiae

/--
@provenance st_id="II-II.q171.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Ratio", "Essentia", "SecundumSe"]
@english_summary "In II-II.q171.a1, prophecy pertains first and principally to knowledge (`cognitio`) of things far removed from human cognition, secondarily to speech (`locutio`) declaring the revealed truth for the edification of others, and confirmatorily to miracles."
-/
theorem thm_II_II_q171_a1 :
    q171_a1_spec.primaryAct = .cognitioPrimaria ∧
    q171_a1_spec.secondaryAct = .locutioSecundaria ∧
    q171_a1_spec.confirmatoryAct = .miraculaConfirmativa ∧
    q171_a1_spec.gratiaKind = .gratiaGratisDataAdUtilitatemEcclesiae ∧
    allObjectionsCovered (recordOf .II_II_q171_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q171.a2` (prophecy as transient passion/light rather than permanent habit). -/
structure HabitualitasProphetiaeSpec where
  isPermanentHabitus     : Bool
  isTransientImpression  : Bool
  operableAtProphetWill  : Bool

def q171_a2_spec : HabitualitasProphetiaeSpec where
  isPermanentHabitus    := false
  isTransientImpression := true
  operableAtProphetWill := false

/--
@provenance st_id="II-II.q171.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Habitus", "Motus", "SecundumQuid", "Gratia"]
@english_summary "In II-II.q171.a2, prophecy is not an abiding habit (`habitus`) usable at the prophet's will, but a transient divine impression or light (`passio sive impressio transeuns`), like air illuminated only while the sun shines upon it, leaving at most a remote dispositive aptitude."
-/
theorem thm_II_II_q171_a2 :
    q171_a2_spec.isPermanentHabitus = false ∧
    q171_a2_spec.isTransientImpression = true ∧
    q171_a2_spec.operableAtProphetWill = false ∧
    allObjectionsCovered (recordOf .II_II_q171_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q171.a3` (scope of prophetic object and primacy of future contingencies). -/
structure ObiectumProphetiaeSpec where
  extendsToPastAndPresent  : Bool
  extendsToDivineMysteries : Bool
  chieflyFutureContingents : Bool

def q171_a3_spec : ObiectumProphetiaeSpec where
  extendsToPastAndPresent  := true
  extendsToDivineMysteries := true
  chieflyFutureContingents := true

/--
@provenance st_id="II-II.q171.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Possibile", "PerSe", "Simpliciter"]
@english_summary "In II-II.q171.a3, prophecy extends to all truths remote from ordinary human cognition—including divine mysteries, hidden present facts, and the distant past—yet belongs chiefly (`principalissime`) to future contingencies, which are farthest from human reason and sense."
-/
theorem thm_II_II_q171_a3 :
    q171_a3_spec.extendsToPastAndPresent = true ∧
    q171_a3_spec.extendsToDivineMysteries = true ∧
    q171_a3_spec.chieflyFutureContingents = true ∧
    allObjectionsCovered (recordOf .II_II_q171_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q171.a4` (partiality of prophetic revelation vs. omniscience). -/
structure MensuraProphetabiliumSpec where
  knowsAllProphetabilia : Bool
  orderedToEcclesia     : Bool

def q171_a4_spec : MensuraProphetabiliumSpec where
  knowsAllProphetabilia := false
  orderedToEcclesia     := true

/--
@provenance st_id="II-II.q171.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Intentio", "Habitus", "SecundumQuid"]
@english_summary "In II-II.q171.a4, a prophet does not know all prophetically knowable truths (`omnia prophetabilia`), because prophetic light is not a total habit like beatific glory, but a particular divine illumination imparted in the measure needed for the Church's utility."
-/
theorem thm_II_II_q171_a4 :
    q171_a4_spec.knowsAllProphetabilia = false ∧
    q171_a4_spec.orderedToEcclesia = true ∧
    allObjectionsCovered (recordOf .II_II_q171_a4) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q171.a5` (non-bijective article: discernment between divine light and one's own spirit). -/
structure DiscretioSpiritusSpec where
  fullLightYieldsCertainty : Bool
  instinctMayLackDiscern   : Bool
  isNonBijectiveTopology   : Bool

def q171_a5_spec : DiscretioSpiritusSpec where
  fullLightYieldsCertainty := true
  instinctMayLackDiscern   := true
  isNonBijectiveTopology   := true

/--
@provenance st_id="II-II.q171.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Motus", "SecundumSe", "Gratia"]
@english_summary "In II-II.q171.a5, when moved by full prophetic light, the prophet discerns with complete certainty what is divinely revealed from what arises from his own spirit; yet when moved solely by an inferior prophetic instinct, he may lack reflective discernment."
-/
theorem thm_II_II_q171_a5 :
    q171_a5_spec.fullLightYieldsCertainty = true ∧
    q171_a5_spec.instinctMayLackDiscern = true ∧
    (recordOf .II_II_q171_a5).isNonBijective = true ∧
    (recordOf .II_II_q171_a5).directRespondeoTargets = [.obj 1, .obj 2, .obj 3] ∧
    allObjectionsCovered (recordOf .II_II_q171_a5) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q171.a6` (infallibility of prophecy and conditional commination). -/
structure InfallibilitasProphetiaeSpec where
  canBeFalseInItself         : Bool
  comminationConditional     : Bool
  apparentFalsityFromOwnMind : Bool

def q171_a6_spec : InfallibilitasProphetiaeSpec where
  canBeFalseInItself         := false
  comminationConditional     := conditionalisInCausisSecundis .prophetiaComminationis
  apparentFalsityFromOwnMind := true

/--
@provenance st_id="II-II.q171.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "SecundumSe", "SecundumQuid", "Intentio"]
@english_summary "In II-II.q171.a6, falsehood cannot underlie prophecy (`non potest subesse falsum`), since prophecy proceeds from the uncreated Divine Truth; unfulfilled threats belong to prophecy of commination conditioned on secondary causes, or else to words spoken from the prophet's own spirit."
-/
theorem thm_II_II_q171_a6 :
    q171_a6_spec.canBeFalseInItself = false ∧
    q171_a6_spec.comminationConditional = true ∧
    q171_a6_spec.apparentFalsityFromOwnMind = true ∧
    allObjectionsCovered (recordOf .II_II_q171_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q172.a1` (supernatural origin vs. natural divination). -/
structure CausaSupernaturalisSpec where
  strictProphecyIsNatural : Bool
  naturalDivinationExists : Bool
  causeIsGod              : Bool

def q172_a1_spec : CausaSupernaturalisSpec where
  strictProphecyIsNatural := false
  naturalDivinationExists := true
  causeIsGod              := true

/--
@provenance st_id="II-II.q172.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Gratia", "Possibile", "Simpliciter"]
@english_summary "In II-II.q172.a1, prophecy strictly understood cannot be natural (`non est naturalis`), because knowing future contingencies in themselves exceeds every created natural power and belongs exclusively to God, though an imperfect natural divination from temperament or dreams exists."
-/
theorem thm_II_II_q172_a1 :
    q172_a1_spec.strictProphecyIsNatural = false ∧
    q172_a1_spec.naturalDivinationExists = true ∧
    q172_a1_spec.causeIsGod = true ∧
    allObjectionsCovered (recordOf .II_II_q172_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q172.a2` (ordinary angelic mediation vs. immediate divine illumination). -/
structure MediatioAngelicaProphetiaeSpec where
  authorityTradition   : TraditioExegeticaHistorica
  ordinarilyViaAngels  : Bool
  godCanActImmediately : Bool
  modalGrade           : GradusModalisExegeseos

def q172_a2_spec : MediatioAngelicaProphetiaeSpec where
  authorityTradition   := .dionysiusHierarchiaCaelestis
  ordinarilyViaAngels  := true
  godCanActImmediately := true
  modalGrade           := .convenientiaHistoricaDispositiva

/--
@provenance st_id="II-II.q172.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Motus", "SecundumSe", "Conveniens"]
@english_summary "In II-II.q172.a2, following Dionysius's law of hierarchy, prophetic revelation from God is ordinarily mediated through angels enlightening the prophet's intellect and forming phantasms, though God retains power to illuminate immediately without angelic mediation."
-/
theorem thm_II_II_q172_a2 :
    q172_a2_spec.authorityTradition = .dionysiusHierarchiaCaelestis ∧
    q172_a2_spec.ordinarilyViaAngels = true ∧
    q172_a2_spec.godCanActImmediately = true ∧
    ¬ canonicalProphetiaRaptusTaxonomy.modalis.necessariumAbsolute (q172_a2_spec.ordinarilyViaAngels = true) ∧
    allObjectionsCovered (recordOf .II_II_q172_a2) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q172.a3` (natural disposition as fitting rather than strictly necessary). -/
structure DispositioNaturalisSpec where
  strictlyNecessary : Bool
  dispositivelyApt  : Bool
  graceSuppliesLack : Bool
  modalGrade        : GradusModalisExegeseos

def q172_a3_spec : DispositioNaturalisSpec where
  strictlyNecessary := false
  dispositivelyApt  := true
  graceSuppliesLack := true
  modalGrade        := .convenientiaHistoricaDispositiva

/--
@provenance st_id="II-II.q172.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Gratia", "Possibile", "Conveniens"]
@english_summary "In II-II.q172.a3, no natural disposition is strictly required for prophecy, since divine omnipotence can elevate any intellect (as Amos) and supply natural deficiencies; yet a clear imagination and detached intellect remain fitting natural dispositions."
-/
theorem thm_II_II_q172_a3 :
    q172_a3_spec.strictlyNecessary = false ∧
    q172_a3_spec.dispositivelyApt = true ∧
    q172_a3_spec.graceSuppliesLack = true ∧
    ¬ canonicalProphetiaRaptusTaxonomy.modalis.necessariumAbsolute (q172_a3_spec.dispositivelyApt = true) ∧
    allObjectionsCovered (recordOf .II_II_q172_a3) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q172.a4` (moral goodness as fitting disposition rather than strict requirement). -/
structure BonitasMorumSpec where
  gratiaClassification : GenusGratiae
  requiredForValidity  : Bool
  fittingDisposition   : Bool
  modalGrade           : GradusModalisExegeseos

def q172_a4_spec : BonitasMorumSpec where
  gratiaClassification := .gratiaGratisDataAdUtilitatemEcclesiae
  requiredForValidity  := false
  fittingDisposition   := true
  modalGrade           := .convenientiaHistoricaDispositiva

/--
@provenance st_id="II-II.q172.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Persona", "SecundumQuid", "Conveniens"]
@english_summary "In II-II.q172.a4, moral goodness (`bonitas morum`) and sanctifying charity are not strictly necessary for prophecy—since prophecy is a `gratia gratis data` usable even by sinners like Balaam—yet moral purity is highly fitting (`conveniens`) so disordered passions do not hinder contemplation."
-/
theorem thm_II_II_q172_a4 :
    q172_a4_spec.gratiaClassification = .gratiaGratisDataAdUtilitatemEcclesiae ∧
    q172_a4_spec.requiredForValidity = false ∧
    q172_a4_spec.fittingDisposition = true ∧
    canonicalProphetiaRaptusTaxonomy.modalis.conveniens (q172_a4_spec.fittingDisposition = true) ∧
    ¬ canonicalProphetiaRaptusTaxonomy.modalis.necessariumAbsolute (q172_a4_spec.fittingDisposition = true) ∧
    allObjectionsCovered (recordOf .II_II_q172_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q172.a5` (improper/counterfeit prophecy from demons). -/
structure ProphetiaDaemonumSpec where
  motionMode           : ModusMotionisPropheticae
  isTrueProphecy       : Bool
  basedOnNaturalAcumen : Bool

def q172_a5_spec : ProphetiaDaemonumSpec where
  motionMode           := .suggerentiaDaemonica
  isTrueProphecy       := false
  basedOnNaturalAcumen := true

/--
@provenance st_id="II-II.q172.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "SecundumQuid", "Simpliciter", "Ratio"]
@english_summary "In II-II.q172.a5, demons cannot produce true prophecy (`simpliciter`), since they do not know future contingencies in God's eternal decree; yet an improper prophecy (`secundum quid`) arises from demons when they disclose hidden things known by natural angelic acumen or divine permission."
-/
theorem thm_II_II_q172_a5 :
    q172_a5_spec.motionMode = .suggerentiaDaemonica ∧
    q172_a5_spec.isTrueProphecy = false ∧
    q172_a5_spec.basedOnNaturalAcumen = true ∧
    allObjectionsCovered (recordOf .II_II_q172_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q172.a6` (occasional truth-telling among demonic prophets). -/
structure VeritasProphetarumDaemonumSpec where
  sometimesSpeakTruth   : Bool
  mixedWithFalsehood    : Bool
  sometimesGodConstrained : Bool

def q172_a6_spec : VeritasProphetarumDaemonumSpec where
  sometimesSpeakTruth     := true
  mixedWithFalsehood      := true
  sometimesGodConstrained := true

/--
@provenance st_id="II-II.q172.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Esse", "Natura", "Intentio"]
@english_summary "In II-II.q172.a6, prophets of demons sometimes utter truths—either by conjectural inference from natural causes (commonly mingled with falsehood to deceive) or when God overrides demonic malice to manifest truth, since no intellect is wholly devoid of truth."
-/
theorem thm_II_II_q172_a6 :
    q172_a6_spec.sometimesSpeakTruth = true ∧
    q172_a6_spec.mixedWithFalsehood = true ∧
    q172_a6_spec.sometimesGodConstrained = true ∧
    allObjectionsCovered (recordOf .II_II_q172_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q173.a1` (non-vision of the Divine Essence in ordinary prophecy). -/
structure VisioEssentiaeInProphetiaSpec where
  visionStatus        : StatusVisionisDivinae
  seeDivineEssenceNow : Bool
  viaCreatedMirrors   : Bool

def q173_a1_spec : VisioEssentiaeInProphetiaSpec where
  visionStatus        := .viatorPerSpeculumPropheticum
  seeDivineEssenceNow := false
  viaCreatedMirrors   := true

/--
@provenance st_id="II-II.q173.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Essentia", "Esse", "SecundumQuid", "Gratia"]
@english_summary "In II-II.q173.a1, ordinary prophets do not behold the very essence of God (`ipsam Dei essentiam`), which constitutes beatitude, but see divine truths as reflected in created likenesses and species illuminated by prophetic light (`speculum aeternitatis` figuratively)."
-/
theorem thm_II_II_q173_a1 :
    q173_a1_spec.visionStatus = .viatorPerSpeculumPropheticum ∧
    q173_a1_spec.seeDivineEssenceNow = false ∧
    q173_a1_spec.viaCreatedMirrors = true ∧
    allObjectionsCovered (recordOf .II_II_q173_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q173.a2` (infusion of prophetic light vs. infused or reordered species). -/
structure LumenEtSpeciesPropheticaeSpec where
  lightAlwaysRequired    : Bool
  newSpeciesSometimes    : Bool
  phantasmsCanBeReordered : Bool

def q173_a2_spec : LumenEtSpeciesPropheticaeSpec where
  lightAlwaysRequired     := true
  newSpeciesSometimes     := true
  phantasmsCanBeReordered := true

/--
@provenance st_id="II-II.q173.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Motus", "Gratia", "PerSe"]
@english_summary "In II-II.q173.a2, prophetic revelation always and essentially requires the infusion of supernatural intellectual light (`lumen propheticum`) for infallible judgment; additionally, God sometimes infuses new intelligible or imaginative species and sometimes ordinates pre-existing phantasms."
-/
theorem thm_II_II_q173_a2 :
    q173_a2_spec.lightAlwaysRequired = true ∧
    q173_a2_spec.newSpeciesSometimes = true ∧
    q173_a2_spec.phantasmsCanBeReordered = true ∧
    allObjectionsCovered (recordOf .II_II_q173_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q173.a3` (non-bijective article: sensory alienation conditional on imaginative vision). -/
structure AlienatioASensibusSpec where
  requiredForImaginative  : Bool
  requiredForIntellectual : Bool
  qualifiesSedContra      : Bool

def q173_a3_spec : AlienatioASensibusSpec where
  requiredForImaginative  := requiritAlienationemASensibus .visioImaginariaCumLumineIntellectuali
  requiredForIntellectual := requiritAlienationemASensibus .visioIntellectualisPura
  qualifiesSedContra      := true

/--
@provenance st_id="II-II.q173.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Motus", "Ratio", "SecundumQuid", "Natura"]
@english_summary "In II-II.q173.a3, prophetic revelation is not always accompanied by alienation from the senses: sensory withdrawal is required when revelation occurs via interior imaginative vision, whereas purely intellectual judgment or prophecy upon sensible signs leaves the exterior senses awake."
-/
theorem thm_II_II_q173_a3 :
    q173_a3_spec.requiredForImaginative = true ∧
    q173_a3_spec.requiredForIntellectual = false ∧
    (recordOf .II_II_q173_a3).isNonBijective = true ∧
    ⟨[.sc 1], .QUALIFIED_SED_CONTRA⟩ ∈ (recordOf .II_II_q173_a3).resolutions ∧
    allObjectionsCovered (recordOf .II_II_q173_a3) = true :=
  ⟨rfl, rfl, rfl, by decide, rfl⟩

/-- Typed specification for `II-II.q173.a4` (non-bijective article: imperfect instrumental prophecy without comprehension). -/
structure CognitioProphetatorumSpec where
  fullLightKnowsWhatHeSays : Bool
  instinctMayNotKnow       : Bool
  directRespondeoAllObjs   : Bool

def q173_a4_spec : CognitioProphetatorumSpec where
  fullLightKnowsWhatHeSays := true
  instinctMayNotKnow       := true
  directRespondeoAllObjs   := true

/--
@provenance st_id="II-II.q173.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Intentio", "Motus", "Ratio", "SecundumQuid"]
@english_summary "In II-II.q173.a4, because the prophet's mind is an imperfect instrument moved by the Holy Spirit, a prophet illuminated by full prophetic light always understands what he prophesies, whereas one moved only by prophetic instinct (like Caiaphas) can utter prophetic truth without knowing its meaning."
-/
theorem thm_II_II_q173_a4 :
    q173_a4_spec.fullLightKnowsWhatHeSays = true ∧
    q173_a4_spec.instinctMayNotKnow = true ∧
    (recordOf .II_II_q173_a4).isNonBijective = true ∧
    (recordOf .II_II_q173_a4).directRespondeoTargets = [.obj 1, .obj 2, .obj 3] ∧
    allObjectionsCovered (recordOf .II_II_q173_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q174.a1` (threefold division of prophecy: predestination, foreknowledge, commination). -/
structure DivisioProphetiaeSpec where
  authoritySource : TraditioExegeticaHistorica
  divisions       : List DivisioProphetiae
  countIsThree    : Bool

def q174_a1_spec : DivisioProphetiaeSpec where
  authoritySource := .hieronymusEtGlossaOrdinaria
  divisions       := [.prophetiaPraedestinationis, .prophetiaPraescientiae, .prophetiaComminationis]
  countIsThree    := true

/--
@provenance st_id="II-II.q174.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Intentio", "SecundumSe", "Possibile"]
@english_summary "In II-II.q174.a1, following Jerome and the Gloss, prophecy is fittingly divided into prophecy of predestination (infallible divine decree of grace), prophecy of foreknowledge (human free acts foreknown), and prophecy of commination (threats conditioned on secondary causes)."
-/
theorem thm_II_II_q174_a1 :
    q174_a1_spec.authoritySource = .hieronymusEtGlossaOrdinaria ∧
    q174_a1_spec.divisions.length = 3 ∧
    conditionalisInCausisSecundis .prophetiaComminationis = true ∧
    allObjectionsCovered (recordOf .II_II_q174_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q174.a2` (dignity of purely intellectual prophecy over imaginative prophecy). -/
structure DignitasVisionisIntellectualisSpec where
  higherMedium : MediumVisionisPropheticae
  lowerMedium  : MediumVisionisPropheticae
  intellectIsHigher : Bool

def q174_a2_spec : DignitasVisionisIntellectualisSpec where
  higherMedium      := .visioIntellectualisPura
  lowerMedium       := .visioImaginariaCumLumineIntellectuali
  intellectIsHigher := true

/--
@provenance st_id="II-II.q174.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio", "Essentia"]
@english_summary "In II-II.q174.a2, prophecy that judges truth by pure intellectual light without imaginative vision is simply higher (`altior`) than prophecy accompanied by imaginative vision, because intellectual cognition surpasses corporeal phantasms and approaches closer to angelic vision."
-/
theorem thm_II_II_q174_a2 :
    q174_a2_spec.higherMedium = .visioIntellectualisPura ∧
    q174_a2_spec.lowerMedium = .visioImaginariaCumLumineIntellectuali ∧
    q174_a2_spec.intellectIsHigher = true ∧
    allObjectionsCovered (recordOf .II_II_q174_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q174.a3` (gradation of prophetic degrees via imaginative and communicative modes). -/
structure GradusProphetiaeSpec where
  distinguishedByImaginativeMode : Bool
  includesDreamAndWakingVision   : Bool
  includesSpeakerHierarchy       : Bool

def q174_a3_spec : GradusProphetiaeSpec where
  distinguishedByImaginativeMode := true
  includesDreamAndWakingVision   := true
  includesSpeakerHierarchy       := true

/--
@provenance st_id="II-II.q174.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Motus", "SecundumSe", "Conveniens"]
@english_summary "In II-II.q174.a3, the degrees of prophecy are rightly distinguished by the clearness of the imaginative and auditory manifestation—ranging from nocturnal dreams to waking visions, and from human or angelic speakers to the manifest representation of God."
-/
theorem thm_II_II_q174_a3 :
    q174_a3_spec.distinguishedByImaginativeMode = true ∧
    q174_a3_spec.includesDreamAndWakingVision = true ∧
    q174_a3_spec.includesSpeakerHierarchy = true ∧
    allObjectionsCovered (recordOf .II_II_q174_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q174.a4` (preeminence of Moses among the prophets). -/
structure EximiaDignitasMoysiSpec where
  historicalAge         : AetasRevelationis
  highestOldTestament   : Bool
  directIntellectualVis : Bool
  foundedLawAndSigns    : Bool

def q174_a4_spec : EximiaDignitasMoysiSpec where
  historicalAge         := .subLegeMoysesEtProphetae
  highestOldTestament   := true
  directIntellectualVis := true
  foundedLawAndSigns    := true

/--
@provenance st_id="II-II.q174.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Essentia", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "In II-II.q174.a4, Moses was the greatest of the Old Testament prophets (`eximius prophetarum`) by excellence of intellectual vision (seeing God face to face), power of miracles, divine familiarity, and legislative foundation of Israel, surpassed only by Christ as Lord of prophets."
-/
theorem thm_II_II_q174_a4 :
    q174_a4_spec.historicalAge = .subLegeMoysesEtProphetae ∧
    q174_a4_spec.highestOldTestament = true ∧
    q174_a4_spec.directIntellectualVis = true ∧
    q174_a4_spec.foundedLawAndSigns = true ∧
    allObjectionsCovered (recordOf .II_II_q174_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q174.a5` (incompatibility of beatific comprehension with strict prophecy). -/
structure ComprehensorEtProphetiaSpec where
  comprehensorStatus      : StatusVisionisDivinae
  strictlyAProphet        : Bool
  surpassedByBeatificView : Bool

def q174_a5_spec : ComprehensorEtProphetiaSpec where
  comprehensorStatus      := .comprehensorPerHabitumGloriae
  strictlyAProphet        := false
  surpassedByBeatificView := true

/--
@provenance st_id="II-II.q174.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Essentia", "Esse", "Habitus", "SecundumSe"]
@english_summary "In II-II.q174.a5, a blessed comprehensor cannot strictly be called a prophet, because prophecy denotes obscure cognition from afar (`procul`), which disappears when the intellect sees the Divine Essence face to face in glory."
-/
theorem thm_II_II_q174_a5 :
    q174_a5_spec.comprehensorStatus = .comprehensorPerHabitumGloriae ∧
    q174_a5_spec.strictlyAProphet = false ∧
    q174_a5_spec.surpassedByBeatificView = true ∧
    allObjectionsCovered (recordOf .II_II_q174_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q174.a6` (historical progression of prophetic clarity across three ages). -/
structure ProgressusProphetiaeSpec where
  authoritySource : TraditioExegeticaHistorica
  agesInOrder     : List AetasRevelationis
  grewOverTime    : Bool
  modalGrade      : GradusModalisExegeseos

def q174_a6_spec : ProgressusProphetiaeSpec where
  authoritySource := .gregoriusMoraliaEtHomiliae
  agesInOrder     := [.anteLegemPatriarchae, .subLegeMoysesEtProphetae, .tempusGratiaeChristusEtApostoli]
  grewOverTime    := true
  modalGrade      := .convenientiaHistoricaDispositiva

/--
@provenance st_id="II-II.q174.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Motus", "Gratia", "Conveniens", "Ratio"]
@english_summary "In II-II.q174.a6, following Gregory the Great, prophetic knowledge of the mysteries of faith grew progressively across historical time—from before the Law, to under the Law, to the time of Grace—fittingly instructing humanity from imperfect to perfect."
-/
theorem thm_II_II_q174_a6 :
    q174_a6_spec.authoritySource = .gregoriusMoraliaEtHomiliae ∧
    q174_a6_spec.agesInOrder.length = 3 ∧
    q174_a6_spec.grewOverTime = true ∧
    canonicalProphetiaRaptusTaxonomy.modalis.conveniens (q174_a6_spec.agesInOrder.length = 3) ∧
    ¬ canonicalProphetiaRaptusTaxonomy.modalis.necessariumAbsolute (q174_a6_spec.agesInOrder.length = 3) ∧
    allObjectionsCovered (recordOf .II_II_q174_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q175.a1` (rapture as divine elevation above nature). -/
structure ElevatioRaptusSpec where
  authoritySource   : TraditioExegeticaHistorica
  aboveNaturalPower : Bool
  contraryToNature  : Bool

def q175_a1_spec : ElevatioRaptusSpec where
  authoritySource   := .paulus2Cor12Et1Cor14
  aboveNaturalPower := true
  contraryToNature  := false

/--
@provenance st_id="II-II.q175.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Motus", "Gratia", "SecundumQuid"]
@english_summary "In II-II.q175.a1, the human soul is carried away in rapture (`raptus`) to divine things by a superior divine impulse—not against its obediential potency to God, yet above its natural mode of operation and withdrawn from sensible activity."
-/
theorem thm_II_II_q175_a1 :
    q175_a1_spec.authoritySource = .paulus2Cor12Et1Cor14 ∧
    q175_a1_spec.aboveNaturalPower = true ∧
    q175_a1_spec.contraryToNature = false ∧
    allObjectionsCovered (recordOf .II_II_q175_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q175.a2` (rapture belonging formally to the cognitive power). -/
structure VisCognoscitivaRaptusSpec where
  formallyCognitive  : Bool
  appetiteAsImpulse  : Bool

def q175_a2_spec : VisCognoscitivaRaptusSpec where
  formallyCognitive := true
  appetiteAsImpulse := true

/--
@provenance st_id="II-II.q175.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Intentio", "Motus", "Ratio", "SecundumQuid"]
@english_summary "In II-II.q175.a2, rapture pertains formally and principally to the cognitive power (`vis cognoscitiva`), since its term is the elevated contemplation of divine truth, while the appetitive power concurs as dispositive cause or consequent delight."
-/
theorem thm_II_II_q175_a2 :
    q175_a2_spec.formallyCognitive = true ∧
    q175_a2_spec.appetiteAsImpulse = true ∧
    allObjectionsCovered (recordOf .II_II_q175_a2) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q175.a3` (St. Paul's transient vision of the Divine Essence in rapture). -/
structure VisioPauliInRaptuSpec where
  authoritySource    : TraditioExegeticaHistorica
  visionStatus       : StatusVisionisDivinae
  sawDivineEssence   : Bool
  remainedViator     : Bool

def q175_a3_spec : VisioPauliInRaptuSpec where
  authoritySource  := .augustinusDeGenesiAdLitt
  visionStatus     := .raptusTransiensInEssentiam
  sawDivineEssence := true
  remainedViator   := true

/--
@provenance st_id="II-II.q175.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Essentia", "Habitus", "SecundumQuid", "Gratia"]
@english_summary "In II-II.q175.a3, following Augustine, Paul in rapture saw the very essence of God (`ipsam Dei essentiam`) by way of a transient act of glory (`per modum actus transeuntis`), without receiving the permanent beatific habit, thereby remaining a viator."
-/
theorem thm_II_II_q175_a3 :
    q175_a3_spec.authoritySource = .augustinusDeGenesiAdLitt ∧
    q175_a3_spec.visionStatus = .raptusTransiensInEssentiam ∧
    q175_a3_spec.sawDivineEssence = true ∧
    q175_a3_spec.remainedViator = true ∧
    allObjectionsCovered (recordOf .II_II_q175_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q175.a4` (necessary withdrawal from exterior senses in Paul's rapture). -/
structure AlienatioPauliASensibusSpec where
  withdrawnFromSenses   : Bool
  withdrawnFromPhantasm : Bool
  suppositionalNecessity : GradusModalisExegeseos

def q175_a4_spec : AlienatioPauliASensibusSpec where
  withdrawnFromSenses    := true
  withdrawnFromPhantasm  := true
  suppositionalNecessity := .necessitasExSuppositioneMedii

/--
@provenance st_id="II-II.q175.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Essentia", "Natura", "Possibile", "Ratio"]
@english_summary "In II-II.q175.a4, Paul in rapture had to be completely alienated from his exterior senses and phantasms, because the mortal human intellect cannot behold the Divine Essence immediately while concurrently attending to bodily sense operations."
-/
theorem thm_II_II_q175_a4 :
    q175_a4_spec.withdrawnFromSenses = true ∧
    q175_a4_spec.withdrawnFromPhantasm = true ∧
    q175_a4_spec.suppositionalNecessity = .necessitasExSuppositioneMedii ∧
    allObjectionsCovered (recordOf .II_II_q175_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q175.a5` (non-separation of Paul's soul from his body as substantial form). -/
structure UnioSubstantialisInRaptuSpec where
  bodilyStatus              : StatusUnionisAnimaeEtCorporis
  whollySeparatedInEssence  : Bool
  retainedSubstantialUnion  : Bool

def q175_a5_spec : UnioSubstantialisInRaptuSpec where
  bodilyStatus             := .alienatioASensibusSalvaFormaSubstantiali
  whollySeparatedInEssence := false
  retainedSubstantialUnion := true

/--
@provenance st_id="II-II.q175.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "Natura", "SecundumQuid", "Simpliciter"]
@english_summary "In II-II.q175.a5, Paul's soul in rapture was not wholly separated from his body according to substantial being (`esse naturae`), which would constitute bodily death, though it was separated according to its sensory and imaginative operations."
-/
theorem thm_II_II_q175_a5 :
    q175_a5_spec.bodilyStatus = .alienatioASensibusSalvaFormaSubstantiali ∧
    q175_a5_spec.whollySeparatedInEssence = false ∧
    q175_a5_spec.retainedSubstantialUnion = true ∧
    allObjectionsCovered (recordOf .II_II_q175_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q175.a6` (Paul's certainty of the vision vs. nescience of bodily state). -/
structure ScientiaEtIgnorantiaPauliSpec where
  knewHeSawGod          : Bool
  knewBodilySeparation  : Bool
  absorbedInDivineLight : Bool

def q175_a6_spec : ScientiaEtIgnorantiaPauliSpec where
  knewHeSawGod          := true
  knewBodilySeparation  := false
  absorbedInDivineLight := true

/--
@provenance st_id="II-II.q175.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Essentia", "Intentio", "SecundumQuid"]
@english_summary "In II-II.q175.a6, Paul knew with certainty that he was rapt to the third heaven and beheld God, yet remained ignorant of whether he was in the body or out of the body (2 Cor. 12:2-3), because his intellect was wholly absorbed in God without reflecting on the body."
-/
theorem thm_II_II_q175_a6 :
    q175_a6_spec.knewHeSawGod = true ∧
    q175_a6_spec.knewBodilySeparation = false ∧
    q175_a6_spec.absorbedInDivineLight = true ∧
    allObjectionsCovered (recordOf .II_II_q175_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.II_II_Q171_Q175_DeGratiisGratisDatisEtStatibus
