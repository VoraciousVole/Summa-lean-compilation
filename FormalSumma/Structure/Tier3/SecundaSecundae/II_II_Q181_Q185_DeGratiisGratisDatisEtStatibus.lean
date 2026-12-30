import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="II-II.q181.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "SecundumSe", "QuoadNos", "Conveniens", "Iustitia", "UltimusFinis", "PeccatumMortale", "PerSe", "Gratia"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Secunda Secundae, Questions 181-185 (II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus, 28 articles): active life and moral virtues, prudence, teaching, and eschatological cessation (q. 181); excellence, merit, mutual relation, and priority between active and contemplative life (q. 182); notion of state, diversity of offices and states in the Church, and threefold spiritual degrees (q. 183); Christian perfection in charity, counsels versus precepts, state of perfection in bishops and religious vs. parish priests (q. 184); and episcopal vocation, acceptance, suitability, constancy under persecution, personal property, stewardship of Church goods, and religious observances of bishops (q. 185), together with OrdoModalis non-collapse proofs."
-/

namespace FormalSumma.Structure.Tier3.II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`II-II.q181`–`II-II.q185`) -/

/-- Canonical enumeration of all 28 articles in `II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus`. -/
inductive ArticulusStatuum where
  | II_II_q181_a1 | II_II_q181_a2 | II_II_q181_a3 | II_II_q181_a4
  | II_II_q182_a1 | II_II_q182_a2 | II_II_q182_a3 | II_II_q182_a4
  | II_II_q183_a1 | II_II_q183_a2 | II_II_q183_a3 | II_II_q183_a4
  | II_II_q184_a1 | II_II_q184_a2 | II_II_q184_a3 | II_II_q184_a4
  | II_II_q184_a5 | II_II_q184_a6 | II_II_q184_a7 | II_II_q184_a8
  | II_II_q185_a1 | II_II_q185_a2 | II_II_q185_a3 | II_II_q185_a4
  | II_II_q185_a5 | II_II_q185_a6 | II_II_q185_a7 | II_II_q185_a8
  deriving DecidableEq, Repr, BEq

/-- Complete list of the 28 authentic articles in `II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus`. -/
def allArticles : List ArticulusStatuum :=
  [ .II_II_q181_a1, .II_II_q181_a2, .II_II_q181_a3, .II_II_q181_a4
  , .II_II_q182_a1, .II_II_q182_a2, .II_II_q182_a3, .II_II_q182_a4
  , .II_II_q183_a1, .II_II_q183_a2, .II_II_q183_a3, .II_II_q183_a4
  , .II_II_q184_a1, .II_II_q184_a2, .II_II_q184_a3, .II_II_q184_a4
  , .II_II_q184_a5, .II_II_q184_a6, .II_II_q184_a7, .II_II_q184_a8
  , .II_II_q185_a1, .II_II_q185_a2, .II_II_q185_a3, .II_II_q185_a4
  , .II_II_q185_a5, .II_II_q185_a6, .II_II_q185_a7, .II_II_q185_a8
  ]

theorem allArticles_count : allArticles.length = 28 := rfl

/-- Exact `ArticleRecord` Disputatio metadata matching the sliced context packet. -/
def recordOf : ArticulusStatuum → ArticleRecord
  | .II_II_q181_a1 =>
      { stId := "II-II.q181.a1", part := .II_II, question := 181, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q181_a2 =>
      { stId := "II-II.q181.a2", part := .II_II, question := 181, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q181_a3 =>
      { stId := "II-II.q181.a3", part := .II_II, question := 181, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q181_a4 =>
      { stId := "II-II.q181.a4", part := .II_II, question := 181, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q182_a1 =>
      { stId := "II-II.q182.a1", part := .II_II, question := 182, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q182_a2 =>
      { stId := "II-II.q182.a2", part := .II_II, question := 182, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q182_a3 =>
      { stId := "II-II.q182.a3", part := .II_II, question := 182, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions := []
      , directRespondeoTargets := [.obj 1, .obj 2, .obj 3]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q182_a4 =>
      { stId := "II-II.q182.a4", part := .II_II, question := 182, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q183_a1 =>
      { stId := "II-II.q183.a1", part := .II_II, question := 183, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q183_a2 =>
      { stId := "II-II.q183.a2", part := .II_II, question := 183, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q183_a3 =>
      { stId := "II-II.q183.a3", part := .II_II, question := 183, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q183_a4 =>
      { stId := "II-II.q183.a4", part := .II_II, question := 183, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a1 =>
      { stId := "II-II.q184.a1", part := .II_II, question := 184, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a2 =>
      { stId := "II-II.q184.a2", part := .II_II, question := 184, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a3 =>
      { stId := "II-II.q184.a3", part := .II_II, question := 184, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a4 =>
      { stId := "II-II.q184.a4", part := .II_II, question := 184, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a5 =>
      { stId := "II-II.q184.a5", part := .II_II, question := 184, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a6 =>
      { stId := "II-II.q184.a6", part := .II_II, question := 184, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a7 =>
      { stId := "II-II.q184.a7", part := .II_II, question := 184, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q184_a8 =>
      { stId := "II-II.q184.a8", part := .II_II, question := 184, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 6, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 6], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q185_a1 =>
      { stId := "II-II.q185.a1", part := .II_II, question := 185, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q185_a2 =>
      { stId := "II-II.q185.a2", part := .II_II, question := 185, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q185_a3 =>
      { stId := "II-II.q185.a3", part := .II_II, question := 185, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q185_a4 =>
      { stId := "II-II.q185.a4", part := .II_II, question := 185, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q185_a5 =>
      { stId := "II-II.q185.a5", part := .II_II, question := 185, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q185_a6 =>
      { stId := "II-II.q185.a6", part := .II_II, question := 185, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q185_a7 =>
      { stId := "II-II.q185.a7", part := .II_II, question := 185, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.sc 1], .QUALIFIED_SED_CONTRA⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q185_a8 =>
      { stId := "II-II.q185.a8", part := .II_II, question := 185, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }

/-- Every objection across all 28 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 3 articles in `II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus` exhibit non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_3 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 3 := rfl

/-- Zero articles in `II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Twofold division of human life ordered to knowledge and action (`ST II-II, qq. 181-182`). -/
inductive GenusVitae where
  | vitaActiva
  | vitaContemplativa
  deriving DecidableEq, Repr, BEq

/-- Distinction among ecclesiastical duty (`officium`), rank (`gradus`), and state (`status`) (`ST II-II, q. 183, a. 1-3`). -/
inductive DistinctioOfficiiGradusStatus where
  | officiumAdActum
  | gradusAdSuperioritatem
  | statusAdLibertatemVelObligationem
  deriving DecidableEq, Repr, BEq

/-- Threefold spiritual division of beginners, proficient, and perfect (`ST II-II, q. 183, a. 4`). -/
inductive GradusSpiritualisCaritatis where
  | incipientes
  | proficientes
  | perfecti
  deriving DecidableEq, Repr, BEq

/-- Degrees of perfection in charity (`ST II-II, q. 184, a. 2`). -/
inductive GradusPerfectionisCaritatis where
  | comprehensioDivinaInDeoSolo
  | perfectioPatriaeActualis
  | perfectioViaePraeceptorum
  | perfectioViaeConsiliorum
  deriving DecidableEq, Repr, BEq

/-- Ecclesiastical offices and states compared regarding the `status perfectionis` (`ST II-II, q. 184, a. 5-8`). -/
inductive StatusEcclesiasticus where
  | statusEpiscopalisPerfectores
  | statusReligiosusPerficiendi
  | officiumPlebaniEtArchidiaconi
  | vitaLaicaSineVotoSolemnitatis
  deriving DecidableEq, Repr, BEq

/-- Distinction between what constitutes perfection essentially vs. instrumentally (`ST II-II, q. 184, a. 3`). -/
inductive RatioPerfectionis where
  | essentialiterInCaritateEtPraeceptis
  | instrumentaliterInConsiliis
  deriving DecidableEq, Repr, BEq

/-- Comparison sense (`simpliciter` / `secundum se` vs. `secundum quid` / `quoad nos`) (`ST II-II, q. 182, a. 1-4; q. 184, a. 7`). -/
inductive ModusComparationis where
  | simpliciterSecundumSe
  | secundumQuidQuoadNos
  deriving DecidableEq, Repr, BEq

/-- Property regime of a bishop regarding personal goods vs. ecclesiastical revenues (`ST II-II, q. 185, a. 6-7`). -/
inductive RegimenBonorumEpiscopi where
  | dominiumPropriiPatrimonialis
  | dispensatioBonorumEcclesiasticorumPauperibus
  deriving DecidableEq, Repr, BEq

/-- Patristic, apostolic, and philosophical traditions engaged across `II-II, qq. 181-185`. -/
inductive TraditioExegeticaHistorica where
  | paulusApostolusCorGalTim
  | augustinusDeConsensuEtAdHonoratum
  | gregoriusMagnusMoraliaEtPastoralis
  | dionysiusHierarchiaEcclesiastica
  | aristotelesEthicaNicomachea
  | scripturaDeMariaEtMartha
  deriving DecidableEq, Repr, BEq

/-- Modal register distinguishing obligation of charity/natural end from ecclesiastical fittingness. -/
inductive GradusModalisExegeseos where
  | necessitasExCaritateEtFineUltimo
  | necessitasExStatuVelObligatione
  | convenientiaHistoricaEcclesiastica
  deriving DecidableEq, Repr, BEq

/-- Whether a form of life remains in its proper operational mode in beatitude (`ST II-II, q. 181, a. 4`). -/
def vitaRemanetInPatria : GenusVitae → Bool
  | .vitaActiva        => false
  | .vitaContemplativa => true

/-- Whether an ecclesiastical condition constitutes a formal `status perfectionis` (`ST II-II, q. 184, a. 5-8`). -/
def estInStatuPerfectionis : StatusEcclesiasticus → Bool
  | .statusEpiscopalisPerfectores   => true
  | .statusReligiosusPerficiendi    => true
  | .officiumPlebaniEtArchidiaconi  => false
  | .vitaLaicaSineVotoSolemnitatis => false

/-- Complete typed exegetical/historical taxonomy structure for `II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus`. -/
structure DeStatibusExegeticalTaxonomy where
  articles                        : List ArticulusStatuum
  record                          : ArticulusStatuum → ArticleRecord
  allCovered                      : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                   : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                    : ∀ a, (record a).authorship = .AUTHENTIC_ST
  allPartII_II                    : ∀ a, (record a).part = .II_II
  generaVitae                     : List GenusVitae
  generaVitaeExhaustiva           : generaVitae.length = 2
  gradusSpirituales               : List GradusSpiritualisCaritatis
  gradusSpiritualesTres           : gradusSpirituales.length = 3
  vitaInPatria                    : GenusVitae → Bool
  contemplativeRemainsInPatria    : vitaInPatria .vitaContemplativa = true
  activeCeasesInPatria            : vitaInPatria .vitaActiva = false
  statusPerfectionisCheck         : StatusEcclesiasticus → Bool
  bishopsInStateOfPerfection      : statusPerfectionisCheck .statusEpiscopalisPerfectores = true
  religiousInStateOfPerfection    : statusPerfectionisCheck .statusReligiosusPerficiendi = true
  parishPriestsNotInState         : statusPerfectionisCheck .officiumPlebaniEtArchidiaconi = false
  modalis                         : OrdoModalis
  ecclesiasticalOrderFittingNonAbs : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `DeStatibusExegeticalTaxonomy` grounded in `ST II-II, qq. 181-185`. -/
def canonicalDeStatibusTaxonomy : DeStatibusExegeticalTaxonomy where
  articles                     := allArticles
  record                       := recordOf
  allCovered                   := all_articles_objections_covered
  allRegisterS5                := fun a => by cases a <;> rfl
  allAuthentic                 := fun a => by cases a <;> rfl
  allPartII_II                 := fun a => by cases a <;> rfl
  generaVitae                  := [.vitaActiva, .vitaContemplativa]
  generaVitaeExhaustiva        := rfl
  gradusSpirituales            := [.incipientes, .proficientes, .perfecti]
  gradusSpiritualesTres        := rfl
  vitaInPatria                 := vitaRemanetInPatria
  contemplativeRemainsInPatria := rfl
  activeCeasesInPatria         := rfl
  statusPerfectionisCheck      := estInStatuPerfectionis
  bishopsInStateOfPerfection   := rfl
  religiousInStateOfPerfection := rfl
  parishPriestsNotInState      := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  ecclesiasticalOrderFittingNonAbs := by
    refine ⟨estInStatuPerfectionis .statusEpiscopalisPerfectores = true, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Kernel non-collapse theorem specialized to `II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus`:
the fittingness (`conveniens`) of diverse ecclesiastical offices and states (`q. 183, a. 2`),
threefold spiritual grades (`q. 183, a. 4`), and contingent pastoral/canonical arrangements
(`q. 184-185`) never collapses into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem deStatibus_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/--
Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
and realized in `canonicalDeStatibusTaxonomy`: ecclesiastical orderings of states and offices
are fitting (`conveniens`) and possible (`possibile`), yet not absolutely necessary (`¬ necessariumAbsolute`).
-/
theorem deStatibus_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalDeStatibusTaxonomy.modalis.conveniens
      (canonicalDeStatibusTaxonomy.gradusSpirituales.length = 3) ∧
     canonicalDeStatibusTaxonomy.modalis.possibile
      (canonicalDeStatibusTaxonomy.gradusSpirituales.length = 3) ∧
     ¬ canonicalDeStatibusTaxonomy.modalis.necessariumAbsolute
      (canonicalDeStatibusTaxonomy.gradusSpirituales.length = 3)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, rfl, id⟩

/--
Every `conveniens` thesis admitted by `OrdoModalis` entails `possibile`, preserving the
distinction between fitting ecclesiastical order and absolute metaphysical necessity.
-/
theorem deStatibus_conveniens_impl_possibile_non_abs :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`II-II.q181.a1` .. `II-II.q185.a8`) -/

/-- Typed specification for `II-II.q181.a1` (actions of the moral virtues in the active life). -/
structure OperaVirtutumMoraliumSpec where
  genus                 : GenusVitae
  allMoralActsPertain   : Bool
  disposesContemplation : Bool

def q181_a1_spec : OperaVirtutumMoraliumSpec where
  genus                 := .vitaActiva
  allMoralActsPertain   := true
  disposesContemplation := true

/--
@provenance st_id="II-II.q181.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Iustitia", "PerSe"]
@english_summary "In II-II.q181.a1, all actions of the moral virtues belong to the active life (`vita activa`) insofar as they direct exterior operations and regulate passions toward neighborly rectitude, while also disposing the soul toward contemplation."
-/
theorem thm_II_II_q181_a1 :
    q181_a1_spec.genus = .vitaActiva ∧
    q181_a1_spec.allMoralActsPertain = true ∧
    q181_a1_spec.disposesContemplation = true ∧
    allObjectionsCovered (recordOf .II_II_q181_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q181.a2` (prudence belonging essentially to the active life). -/
structure PrudentiaVitaeActivaeSpec where
  primaryGenus             : GenusVitae
  essentiallyActive        : Bool
  extendedSenseSpeculative : Bool

def q181_a2_spec : PrudentiaVitaeActivaeSpec where
  primaryGenus             := .vitaActiva
  essentiallyActive        := true
  extendedSenseSpeculative := true

/--
@provenance st_id="II-II.q181.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "SecundumQuid", "Simpliciter"]
@english_summary "In II-II.q181.a2, prudence essentially belongs to the active life (`vita activa`) as right reason about moral actions (`recta ratio agibilium`), though in an extended `secundum quid` sense contemplative counsel is sometimes called prudence."
-/
theorem thm_II_II_q181_a2 :
    q181_a2_spec.primaryGenus = .vitaActiva ∧
    q181_a2_spec.essentiallyActive = true ∧
    q181_a2_spec.extendedSenseSpeculative = true ∧
    allObjectionsCovered (recordOf .II_II_q181_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q181.a3` (teaching as a work of the active life rooted in contemplation). -/
structure DoctrinaVitaeActivaeSpec where
  outwardActGenus        : GenusVitae
  rootedInContemplation  : Bool
  orderedToNeighborGood  : Bool

def q181_a3_spec : DoctrinaVitaeActivaeSpec where
  outwardActGenus       := .vitaActiva
  rootedInContemplation := true
  orderedToNeighborGood := true

/--
@provenance st_id="II-II.q181.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Gratia", "SecundumSe"]
@english_summary "In II-II.q181.a3, teaching (`doctrina`) involves both the interior truth contemplated (pertaining to the contemplative life) and external speech instructing a hearer out of fraternal charity, so as an outward ministerial work it pertains to the active life."
-/
theorem thm_II_II_q181_a3 :
    q181_a3_spec.outwardActGenus = .vitaActiva ∧
    q181_a3_spec.rootedInContemplation = true ∧
    q181_a3_spec.orderedToNeighborGood = true ∧
    allObjectionsCovered (recordOf .II_II_q181_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q181.a4` (cessation of the active life after this life). -/
structure DiuturnitasVitaeActivaeSpec where
  activeRemainsAfterDeath        : Bool
  contemplativeRemainsAfterDeath : Bool
  scripturalWitness              : TraditioExegeticaHistorica

def q181_a4_spec : DiuturnitasVitaeActivaeSpec where
  activeRemainsAfterDeath        := canonicalDeStatibusTaxonomy.vitaInPatria .vitaActiva
  contemplativeRemainsAfterDeath := canonicalDeStatibusTaxonomy.vitaInPatria .vitaContemplativa
  scripturalWitness              := .scripturaDeMariaEtMartha

/--
@provenance st_id="II-II.q181.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["UltimusFinis", "Esse", "Ratio"]
@english_summary "In II-II.q181.a4, the active life does not remain after this life because bodily necessities, external labors, and the struggle against passions cease in beatitude, whereas the contemplative life begun here is perfected and endures forever (Lk 10:42)."
-/
theorem thm_II_II_q181_a4 :
    q181_a4_spec.activeRemainsAfterDeath = false ∧
    q181_a4_spec.contemplativeRemainsAfterDeath = true ∧
    q181_a4_spec.scripturalWitness = .scripturaDeMariaEtMartha ∧
    allObjectionsCovered (recordOf .II_II_q181_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q182.a1` (superiority of the contemplative life over the active life). -/
structure DignitasVitaeContemplativaeSpec where
  superiorSimpliciter    : GenusVitae
  comparisonMode         : ModusComparationis
  urgentNeedMayPreferAct : Bool
  philosophicalWitness   : TraditioExegeticaHistorica

def q182_a1_spec : DignitasVitaeContemplativaeSpec where
  superiorSimpliciter    := .vitaContemplativa
  comparisonMode         := .simpliciterSecundumSe
  urgentNeedMayPreferAct := true
  philosophicalWitness   := .aristotelesEthicaNicomachea

/--
@provenance st_id="II-II.q182.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumSe", "SecundumQuid", "UltimusFinis"]
@english_summary "In II-II.q182.a1, citing Aristotle's Nicomachean Ethics and Lk 10:42, the contemplative life is `simpliciter` and `secundum se` more excellent than the active life by eight marks of perfection, though `secundum quid` urgent bodily or pastoral necessity may require choosing the active life."
-/
theorem thm_II_II_q182_a1 :
    q182_a1_spec.superiorSimpliciter = .vitaContemplativa ∧
    q182_a1_spec.comparisonMode = .simpliciterSecundumSe ∧
    q182_a1_spec.urgentNeedMayPreferAct = true ∧
    allObjectionsCovered (recordOf .II_II_q182_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q182.a2` (greater merit of the contemplative life per se). -/
structure MeritumVitaeContemplativaeSpec where
  greaterMeritPerSe      : GenusVitae
  orderedDirectlyToGod   : Bool
  activeMoreMeritPerAcc  : Bool

def q182_a2_spec : MeritumVitaeContemplativaeSpec where
  greaterMeritPerSe     := .vitaContemplativa
  orderedDirectlyToGod  := true
  activeMoreMeritPerAcc := true

/--
@provenance st_id="II-II.q182.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PerSe", "Gratia", "SecundumSe", "SecundumQuid"]
@english_summary "In II-II.q182.a2, since merit derives chiefly from charity toward God, the contemplative life is `per se` of greater merit because it tends directly to God, although `per accidens` an active work performed from greater abundance of divine love can merit more."
-/
theorem thm_II_II_q182_a2 :
    q182_a2_spec.greaterMeritPerSe = .vitaContemplativa ∧
    q182_a2_spec.orderedDirectlyToGod = true ∧
    q182_a2_spec.activeMoreMeritPerAcc = true ∧
    allObjectionsCovered (recordOf .II_II_q182_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q182.a3` (how the active life hinders or disposes to contemplation; non-bijective). -/
structure ImpedimentumVitaeActivaeSpec where
  actualWorkHindersActualContemp : Bool
  calmingPassionsDisposes        : Bool
  patristicWitness               : TraditioExegeticaHistorica

def q182_a3_spec : ImpedimentumVitaeActivaeSpec where
  actualWorkHindersActualContemp := true
  calmingPassionsDisposes        := true
  patristicWitness               := .gregoriusMagnusMoraliaEtPastoralis

/--
@provenance st_id="II-II.q182.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "PerSe", "SecundumQuid"]
@english_summary "In II-II.q182.a3, the active life hinders actual contemplation insofar as external occupation cannot be performed simultaneously with concentrated attention to truth, yet aids contemplation dispositively by quieting the passions; all three objections are resolved directly in the respondeo (`DirectResp:OBJ_1,OBJ_2,OBJ_3`)."
-/
theorem thm_II_II_q182_a3 :
    q182_a3_spec.actualWorkHindersActualContemp = true ∧
    q182_a3_spec.calmingPassionsDisposes = true ∧
    (recordOf .II_II_q182_a3).isNonBijective = true ∧
    (recordOf .II_II_q182_a3).resolutions = [] ∧
    (recordOf .II_II_q182_a3).directRespondeoTargets = [.obj 1, .obj 2, .obj 3] ∧
    allObjectionsCovered (recordOf .II_II_q182_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q182.a4` (order of priority between active and contemplative life). -/
structure OrdoPrioritatisVitarumSpec where
  priorSecundumNaturam : GenusVitae
  priorQuoadNos        : GenusVitae
  mutualReturnPossible : Bool

def q182_a4_spec : OrdoPrioritatisVitarumSpec where
  priorSecundumNaturam := .vitaContemplativa
  priorQuoadNos        := .vitaActiva
  mutualReturnPossible := true

/--
@provenance st_id="II-II.q182.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumSe", "QuoadNos", "Ratio"]
@english_summary "In II-II.q182.a4, `secundum naturam` (by nature and end) the contemplative life is prior, whereas in the order of generation `quoad nos` the active life precedes the contemplative because moral discipline prepares the soul for contemplation, from which one also returns to action."
-/
theorem thm_II_II_q182_a4 :
    q182_a4_spec.priorSecundumNaturam = .vitaContemplativa ∧
    q182_a4_spec.priorQuoadNos = .vitaActiva ∧
    q182_a4_spec.mutualReturnPossible = true ∧
    allObjectionsCovered (recordOf .II_II_q182_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q183.a1` (the notion of `status` as stable condition of freedom or servitude). -/
structure RatioStatusSpec where
  distinction          : DistinctioOfficiiGradusStatus
  requiresImmobility   : Bool
  pertainsToPersonCond : Bool

def q183_a1_spec : RatioStatusSpec where
  distinction          := .statusAdLibertatemVelObligationem
  requiresImmobility   := true
  pertainsToPersonCond := true

/--
@provenance st_id="II-II.q183.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Esse", "PerSe"]
@english_summary "In II-II.q183.a1, `status` properly denotes a certain immobility and permanence in what pertains to a person's own condition of freedom or servitude/obligation (`sui iuris` or bound to another), rather than transitory actions or external goods."
-/
theorem thm_II_II_q183_a1 :
    q183_a1_spec.distinction = .statusAdLibertatemVelObligationem ∧
    q183_a1_spec.requiresImmobility = true ∧
    q183_a1_spec.pertainsToPersonCond = true ∧
    allObjectionsCovered (recordOf .II_II_q183_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q183.a2` (fitting diversity of offices and states in the Church). -/
structure DiversitasStatuumEcclesiaeSpec where
  modalGrade         : GradusModalisExegeseos
  diverseStatesFit   : Bool
  paulineBodyAnalogy : TraditioExegeticaHistorica

def q183_a2_spec : DiversitasStatuumEcclesiaeSpec where
  modalGrade         := .convenientiaHistoricaEcclesiastica
  diverseStatesFit   := true
  paulineBodyAnalogy := .paulusApostolusCorGalTim

/--
@provenance st_id="II-II.q183.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Gratia", "Ratio"]
@english_summary "In II-II.q183.a2, following St. Paul (1 Cor 12), it is fitting (`conveniens`) that there be diverse offices and states in the Church for the perfection of the whole Body, the orderly execution of distinct ministries, and the beauty of hierarchical order."
-/
theorem thm_II_II_q183_a2 :
    q183_a2_spec.modalGrade = .convenientiaHistoricaEcclesiastica ∧
    q183_a2_spec.diverseStatesFit = true ∧
    q183_a2_spec.paulineBodyAnalogy = .paulusApostolusCorGalTim ∧
    canonicalDeStatibusTaxonomy.modalis.conveniens (q183_a2_spec.diverseStatesFit = true) ∧
    ¬ canonicalDeStatibusTaxonomy.modalis.necessariumAbsolute (q183_a2_spec.diverseStatesFit = true) ∧
    allObjectionsCovered (recordOf .II_II_q183_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q183.a3` (distinction of duties according to their actions). -/
structure DistinctioOfficiorumSpec where
  officiumBasis : DistinctioOfficiiGradusStatus
  gradusBasis   : DistinctioOfficiiGradusStatus
  statusBasis   : DistinctioOfficiiGradusStatus

def q183_a3_spec : DistinctioOfficiorumSpec where
  officiumBasis := .officiumAdActum
  gradusBasis   := .gradusAdSuperioritatem
  statusBasis   := .statusAdLibertatemVelObligationem

/--
@provenance st_id="II-II.q183.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "SecundumQuid", "PerSe"]
@english_summary "In II-II.q183.a3, duties (`officia`) differ specifically according to the diverse actions to which persons are deputed, whereas `gradus` denotes superiority and inferiority and `status` denotes a stable condition of freedom or obligation."
-/
theorem thm_II_II_q183_a3 :
    q183_a3_spec.officiumBasis = .officiumAdActum ∧
    q183_a3_spec.gradusBasis = .gradusAdSuperioritatem ∧
    q183_a3_spec.statusBasis = .statusAdLibertatemVelObligationem ∧
    allObjectionsCovered (recordOf .II_II_q183_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q183.a4` (threefold spiritual degrees: beginners, proficient, perfect). -/
structure TresGradusSpiritualesSpec where
  grades     : List GradusSpiritualisCaritatis
  modalGrade : GradusModalisExegeseos

def q183_a4_spec : TresGradusSpiritualesSpec where
  grades     := canonicalDeStatibusTaxonomy.gradusSpirituales
  modalGrade := .convenientiaHistoricaEcclesiastica

/--
@provenance st_id="II-II.q183.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Gratia", "Ratio"]
@english_summary "In II-II.q183.a4, the spiritual life fittingly distinguishes three states according to progress in charity: beginners (`incipientes`) resisting mortal sin, the proficient (`proficientes`) growing in virtue, and the perfect (`perfecti`) clinging chiefly to God."
-/
theorem thm_II_II_q183_a4 :
    q183_a4_spec.grades = [.incipientes, .proficientes, .perfecti] ∧
    q183_a4_spec.grades.length = 3 ∧
    canonicalDeStatibusTaxonomy.modalis.conveniens (q183_a4_spec.grades.length = 3) ∧
    ¬ canonicalDeStatibusTaxonomy.modalis.necessariumAbsolute (q183_a4_spec.grades.length = 3) ∧
    allObjectionsCovered (recordOf .II_II_q183_a4) = true :=
  ⟨rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q184.a1` (perfection of the Christian life consisting chiefly in charity). -/
structure PerfectioInCaritateSpec where
  consistsChieflyInCharity : Bool
  charityUnitesToFinalEnd  : Bool
  otherVirtuesDispositive  : Bool

def q184_a1_spec : PerfectioInCaritateSpec where
  consistsChieflyInCharity := true
  charityUnitesToFinalEnd  := true
  otherVirtuesDispositive  := true

/--
@provenance st_id="II-II.q184.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["UltimusFinis", "PerSe", "Gratia", "SecundumQuid"]
@english_summary "In II-II.q184.a1, since each thing is perfect insofar as it attains its proper ultimate end (`ultimus finis`), and charity is the virtue that directly unites the human soul to God, the perfection of the Christian life consists essentially and chiefly in charity."
-/
theorem thm_II_II_q184_a1 :
    q184_a1_spec.consistsChieflyInCharity = true ∧
    q184_a1_spec.charityUnitesToFinalEnd = true ∧
    q184_a1_spec.otherVirtuesDispositive = true ∧
    allObjectionsCovered (recordOf .II_II_q184_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q184.a2` (possibility of perfection in this life `in via`). -/
structure PerfectioInHacVitaSpec where
  attainableInViaPrecepts : GradusPerfectionisCaritatis
  attainableInViaCounsels : GradusPerfectionisCaritatis
  reservedForPatria       : GradusPerfectionisCaritatis
  possibleInThisLife      : Bool

def q184_a2_spec : PerfectioInHacVitaSpec where
  attainableInViaPrecepts := .perfectioViaePraeceptorum
  attainableInViaCounsels := .perfectioViaeConsiliorum
  reservedForPatria       := .perfectioPatriaeActualis
  possibleInThisLife      := true

/--
@provenance st_id="II-II.q184.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumQuid", "PeccatumMortale", "Gratia"]
@english_summary "In II-II.q184.a2, while absolute total comprehension belongs to God alone and uninterrupted actual love belongs to heaven (`patria`), perfection in this life (`in via`) is truly possible by excluding both mortal sin (common necessity) and all worldly attachments hindering charity."
-/
theorem thm_II_II_q184_a2 :
    q184_a2_spec.attainableInViaPrecepts = .perfectioViaePraeceptorum ∧
    q184_a2_spec.attainableInViaCounsels = .perfectioViaeConsiliorum ∧
    q184_a2_spec.reservedForPatria = .perfectioPatriaeActualis ∧
    q184_a2_spec.possibleInThisLife = true ∧
    allObjectionsCovered (recordOf .II_II_q184_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q184.a3` (perfection consisting essentially in precepts, instrumentally in counsels). -/
structure PraeceptaEtConsiliaSpec where
  preceptsRole : RatioPerfectionis
  counselsRole : RatioPerfectionis

def q184_a3_spec : PraeceptaEtConsiliaSpec where
  preceptsRole := .essentialiterInCaritateEtPraeceptis
  counselsRole := .instrumentaliterInConsiliis

/--
@provenance st_id="II-II.q184.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PerSe", "UltimusFinis", "Ratio"]
@english_summary "In II-II.q184.a3, perfection consists essentially (`essentialiter`) in the precepts of charity (love of God and neighbor), whereas the evangelical counsels (poverty, chastity, obedience) pertain to perfection instrumentally by removing earthly impediments to charity."
-/
theorem thm_II_II_q184_a3 :
    q184_a3_spec.preceptsRole = .essentialiterInCaritateEtPraeceptis ∧
    q184_a3_spec.counselsRole = .instrumentaliterInConsiliis ∧
    allObjectionsCovered (recordOf .II_II_q184_a3) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q184.a4` (distinction between interior perfection and the outward state of perfection). -/
structure PerfectusNonSemperInStatuSpec where
  interiorPerfectionWithoutState : Bool
  stateWithoutInteriorPerfection : Bool

def q184_a4_spec : PerfectusNonSemperInStatuSpec where
  interiorPerfectionWithoutState := true
  stateWithoutInteriorPerfection := true

/--
@provenance st_id="II-II.q184.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Esse", "Gratia"]
@english_summary "In II-II.q184.a4, not everyone who possesses interior perfection of charity is in the `status perfectionis`, nor is everyone in the state of perfection inwardly perfect: `status` requires a perpetual solemn obligation to things pertaining to perfection."
-/
theorem thm_II_II_q184_a4 :
    q184_a4_spec.interiorPerfectionWithoutState = true ∧
    q184_a4_spec.stateWithoutInteriorPerfection = true ∧
    allObjectionsCovered (recordOf .II_II_q184_a4) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q184.a5` (prelates/bishops and religious as specifically in the state of perfection). -/
structure PraelatiEtReligiosiInStatuSpec where
  bishopsStatus      : StatusEcclesiasticus
  religiousStatus    : StatusEcclesiasticus
  bothInPerfectionSt : Bool

def q184_a5_spec : PraelatiEtReligiosiInStatuSpec where
  bishopsStatus      := .statusEpiscopalisPerfectores
  religiousStatus    := .statusReligiosusPerficiendi
  bothInPerfectionSt := true

/--
@provenance st_id="II-II.q184.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "SecundumQuid", "Gratia"]
@english_summary "In II-II.q184.a5, bishops and religious are specially in the state of perfection: religious by solemn perpetual vows binding themselves to acquire perfection, and bishops by perpetual pastoral obligation to exercise perfection for the salvation of their flock."
-/
theorem thm_II_II_q184_a5 :
    canonicalDeStatibusTaxonomy.statusPerfectionisCheck q184_a5_spec.bishopsStatus = true ∧
    canonicalDeStatibusTaxonomy.statusPerfectionisCheck q184_a5_spec.religiousStatus = true ∧
    q184_a5_spec.bothInPerfectionSt = true ∧
    allObjectionsCovered (recordOf .II_II_q184_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q184.a6` (not all ecclesiastical prelates, but bishops specifically, are in the state of perfection). -/
structure NonOmnesPraelatiSpec where
  bishopsInState       : Bool
  parishPriestsInState : Bool

def q184_a6_spec : NonOmnesPraelatiSpec where
  bishopsInState       := canonicalDeStatibusTaxonomy.statusPerfectionisCheck .statusEpiscopalisPerfectores
  parishPriestsInState := canonicalDeStatibusTaxonomy.statusPerfectionisCheck .officiumPlebaniEtArchidiaconi

/--
@provenance st_id="II-II.q184.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumQuid", "Ratio", "Esse"]
@english_summary "In II-II.q184.a6, not all ecclesiastical prelates are in the state of perfection, but bishops only: bishops contract a perpetual spiritual bond akin to marriage with their Church, whereas parish priests and archdeacons do not assume that perpetual solemn obligation of state."
-/
theorem thm_II_II_q184_a6 :
    q184_a6_spec.bishopsInState = true ∧
    q184_a6_spec.parishPriestsInState = false ∧
    allObjectionsCovered (recordOf .II_II_q184_a6) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q184.a7` (superiority of the episcopal state over the religious state). -/
structure EpiscopiSuperReligiososSpec where
  higherState       : StatusEcclesiasticus
  lowerState        : StatusEcclesiasticus
  dionysianWitness  : TraditioExegeticaHistorica
  comparisonMode    : ModusComparationis

def q184_a7_spec : EpiscopiSuperReligiososSpec where
  higherState      := .statusEpiscopalisPerfectores
  lowerState       := .statusReligiosusPerficiendi
  dionysianWitness := .dionysiusHierarchiaEcclesiastica
  comparisonMode   := .simpliciterSecundumSe

/--
@provenance st_id="II-II.q184.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "In II-II.q184.a7, following Dionysius, the episcopal state is more perfect `simpliciter` than the religious state because bishops stand as `perfectores` communicating perfection to others, whereas religious stand as `perficiendi` exercising themselves in acquiring perfection."
-/
theorem thm_II_II_q184_a7 :
    q184_a7_spec.higherState = .statusEpiscopalisPerfectores ∧
    q184_a7_spec.lowerState = .statusReligiosusPerficiendi ∧
    q184_a7_spec.dionysianWitness = .dionysiusHierarchiaEcclesiastica ∧
    q184_a7_spec.comparisonMode = .simpliciterSecundumSe ∧
    allObjectionsCovered (recordOf .II_II_q184_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q184.a8` (religious state superior to parish priests and archdeacons). -/
structure ReligiosiSuperPlebanosSpec where
  religiousInPerfectionState : Bool
  curatesInPerfectionState   : Bool
  curatePastoralWorkHigherSQ : Bool

def q184_a8_spec : ReligiosiSuperPlebanosSpec where
  religiousInPerfectionState := canonicalDeStatibusTaxonomy.statusPerfectionisCheck .statusReligiosusPerficiendi
  curatesInPerfectionState   := canonicalDeStatibusTaxonomy.statusPerfectionisCheck .officiumPlebaniEtArchidiaconi
  curatePastoralWorkHigherSQ := true

/--
@provenance st_id="II-II.q184.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "In II-II.q184.a8, religious are in a higher state of perfection than parish priests and archdeacons because religious bind themselves perpetually to the three evangelical counsels, whereas curates are not in a state of perfection even if `secundum quid` an act of pastoral cure excels a private work."
-/
theorem thm_II_II_q184_a8 :
    q184_a8_spec.religiousInPerfectionState = true ∧
    q184_a8_spec.curatesInPerfectionState = false ∧
    q184_a8_spec.curatePastoralWorkHigherSQ = true ∧
    (recordOf .II_II_q184_a8).numObjections = 6 ∧
    allObjectionsCovered (recordOf .II_II_q184_a8) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q185.a1` (lawfulness of desiring the episcopal office). -/
structure AppetereEpiscopatumSpec where
  desiringHonorUnlawful     : Bool
  desiringGoodWorkPraiseworthy : Bool
  ambitiousDesirePresumptuous : Bool

def q185_a1_spec : AppetereEpiscopatumSpec where
  desiringHonorUnlawful        := true
  desiringGoodWorkPraiseworthy := true
  ambitiousDesirePresumptuous  := true

/--
@provenance st_id="II-II.q185.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "Iustitia", "Gratia"]
@english_summary "In II-II.q185.a1, desiring the episcopate for preeminence or honor is unlawful ambition, and desiring the office itself is perilous and presumptuous, whereas desiring the good work of serving neighbor's salvation (1 Tim 3:1) in humility is praiseworthy."
-/
theorem thm_II_II_q185_a1 :
    q185_a1_spec.desiringHonorUnlawful = true ∧
    q185_a1_spec.desiringGoodWorkPraiseworthy = true ∧
    q185_a1_spec.ambitiousDesirePresumptuous = true ∧
    (recordOf .II_II_q185_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .II_II_q185_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q185.a2` (unlawfulness of obstinately refusing an episcopal appointment). -/
structure RecusareEpiscopatumSpec where
  humbleExcuseLawful         : Bool
  finalObstinateRefusalSin   : Bool
  boundByCharityAndObedience : Bool

def q185_a2_spec : RecusareEpiscopatumSpec where
  humbleExcuseLawful         := true
  finalObstinateRefusalSin   := true
  boundByCharityAndObedience := true

/--
@provenance st_id="II-II.q185.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumQuid", "Iustitia", "Gratia"]
@english_summary "In II-II.q185.a2, while a candidate may humbly excuse himself out of reverence, it is unlawful to refuse an episcopate absolutely (`finaliter`) against the command of a superior and the urgent charitable need of the Church."
-/
theorem thm_II_II_q185_a2 :
    q185_a2_spec.humbleExcuseLawful = true ∧
    q185_a2_spec.finalObstinateRefusalSin = true ∧
    q185_a2_spec.boundByCharityAndObedience = true ∧
    allObjectionsCovered (recordOf .II_II_q185_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q185.a3` (whether a bishop-elect must be better than others). -/
structure EligereMelioremSpec where
  requiresPastoralSuitability : Bool
  mustExceedEverySubjectSimp  : Bool
  electorsMustPickBestFit     : Bool

def q185_a3_spec : EligereMelioremSpec where
  requiresPastoralSuitability := true
  mustExceedEverySubjectSimp  := false
  electorsMustPickBestFit     := true

/--
@provenance st_id="II-II.q185.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "In II-II.q185.a3, a bishop-elect need not be `simpliciter` higher in personal charity than every single subject, yet must possess suitability (`idoneitas`) to govern and teach, and electors sin if they knowingly pass over the more suitable candidate."
-/
theorem thm_II_II_q185_a3 :
    q185_a3_spec.requiresPastoralSuitability = true ∧
    q185_a3_spec.mustExceedEverySubjectSimp = false ∧
    q185_a3_spec.electorsMustPickBestFit = true ∧
    allObjectionsCovered (recordOf .II_II_q185_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q185.a4` (whether a bishop may pass to the religious state). -/
structure TransireAdReligionemSpec where
  freelyAbandonFlockLawful : Bool
  requiresPapalDispensation : Bool
  higherToLowerRestricted  : Bool

def q185_a4_spec : TransireAdReligionemSpec where
  freelyAbandonFlockLawful  := false
  requiresPapalDispensation := true
  higherToLowerRestricted   := true

/--
@provenance st_id="II-II.q185.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "SecundumQuid", "Iustitia"]
@english_summary "In II-II.q185.a4, a bishop may not freely forsake his episcopal cure to enter religion, since he is perpetually bound to his flock and may not descend from the higher perfection state of bishop (`perfectores`) to the religious state without papal dispensation for grave cause."
-/
theorem thm_II_II_q185_a4 :
    q185_a4_spec.freelyAbandonFlockLawful = false ∧
    q185_a4_spec.requiresPapalDispensation = true ∧
    q185_a4_spec.higherToLowerRestricted = true ∧
    allObjectionsCovered (recordOf .II_II_q185_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q185.a5` (constancy of a bishop during bodily persecution). -/
structure DeserereSubditosSpec where
  fleeWhenFlockNeedsPresence : Bool
  fleeIfPersonalAndFlockSafe : Bool
  patristicWitness           : TraditioExegeticaHistorica

def q185_a5_spec : DeserereSubditosSpec where
  fleeWhenFlockNeedsPresence := false
  fleeIfPersonalAndFlockSafe := true
  patristicWitness           := .augustinusDeConsensuEtAdHonoratum

/--
@provenance st_id="II-II.q185.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumQuid", "PeccatumMortale", "Iustitia"]
@english_summary "In II-II.q185.a5, following St. Augustine's Letter to Honoratus and Jn 10, a bishop sins mortally like a hireling if he flees bodily persecution when his presence is necessary for the flock's salvation, though he may withdraw when danger targets him alone and the flock remains provided for."
-/
theorem thm_II_II_q185_a5 :
    q185_a5_spec.fleeWhenFlockNeedsPresence = false ∧
    q185_a5_spec.fleeIfPersonalAndFlockSafe = true ∧
    q185_a5_spec.patristicWitness = .augustinusDeConsensuEtAdHonoratum ∧
    allObjectionsCovered (recordOf .II_II_q185_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q185.a6` (lawfulness of a bishop possessing personal property). -/
structure HaberePropriumEpiscopiSpec where
  patrimonialRegime     : RegimenBonorumEpiscopi
  ecclesiasticalRegime  : RegimenBonorumEpiscopi
  mayHoldPersonalGoods  : Bool

def q185_a6_spec : HaberePropriumEpiscopiSpec where
  patrimonialRegime    := .dominiumPropriiPatrimonialis
  ecclesiasticalRegime := .dispensatioBonorumEcclesiasticorumPauperibus
  mayHoldPersonalGoods := true

/--
@provenance st_id="II-II.q185.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Iustitia", "SecundumQuid", "Ratio"]
@english_summary "In II-II.q185.a6, because bishops are not bound by a vow of poverty, it is lawful for a bishop to hold personal or patrimonial property (`habere proprium`), provided it is kept distinct from ecclesiastical revenues held strictly in stewardship."
-/
theorem thm_II_II_q185_a6 :
    q185_a6_spec.patrimonialRegime = .dominiumPropriiPatrimonialis ∧
    q185_a6_spec.ecclesiasticalRegime = .dispensatioBonorumEcclesiasticorumPauperibus ∧
    q185_a6_spec.mayHoldPersonalGoods = true ∧
    allObjectionsCovered (recordOf .II_II_q185_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q185.a7` (stewardship of ecclesiastical goods and mortal sin; non-bijective). -/
structure DispensatioBonorumSpec where
  stewardshipNotOwnership  : RegimenBonorumEpiscopi
  withholdingIsMortalSin   : Bool
  qualifiedSedContra       : Bool

def q185_a7_spec : DispensatioBonorumSpec where
  stewardshipNotOwnership := .dispensatioBonorumEcclesiasticorumPauperibus
  withholdingIsMortalSin  := true
  qualifiedSedContra      := true

/--
@provenance st_id="II-II.q185.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PeccatumMortale", "Iustitia", "Ratio"]
@english_summary "In II-II.q185.a7, bishops hold ecclesiastical revenues as stewards (`dispensatores`) rather than private owners and sin mortally (`peccatum mortale`) if they withhold superfluous ecclesiastical goods from the poor or divert them to private gain; includes `RES_4->SC_1:QUALIFIED_SED_CONTRA`."
-/
theorem thm_II_II_q185_a7 :
    q185_a7_spec.stewardshipNotOwnership = .dispensatioBonorumEcclesiasticorumPauperibus ∧
    q185_a7_spec.withholdingIsMortalSin = true ∧
    (recordOf .II_II_q185_a7).isNonBijective = true ∧
    (⟨[.sc 1], .QUALIFIED_SED_CONTRA⟩ ∈ (recordOf .II_II_q185_a7).resolutions) ∧
    allObjectionsCovered (recordOf .II_II_q185_a7) = true :=
  ⟨rfl, rfl, rfl, by decide, rfl⟩

/-- Typed specification for `II-II.q185.a8` (religious elevated to the episcopate and monastic observances; non-bijective). -/
structure ReligiosiEpiscopiObservantiaeSpec where
  boundToSubstantialVows       : Bool
  incompatibleMonasticCease    : Bool
  mergedFirstResolution        : Bool

def q185_a8_spec : ReligiosiEpiscopiObservantiaeSpec where
  boundToSubstantialVows    := true
  incompatibleMonasticCease := true
  mergedFirstResolution     := true

/--
@provenance st_id="II-II.q185.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumQuid", "Conveniens", "Ratio"]
@english_summary "In II-II.q185.a8, religious elevated to the episcopate remain bound to the substantial religious vows insofar as compatible with their higher state, while exterior monastic observances hindering pastoral duties fittingly cease; exhibits non-bijective topology (`RES_1->OBJ_1,OBJ_2,OBJ_3`)."
-/
theorem thm_II_II_q185_a8 :
    q185_a8_spec.boundToSubstantialVows = true ∧
    q185_a8_spec.incompatibleMonasticCease = true ∧
    (recordOf .II_II_q185_a8).isNonBijective = true ∧
    (⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩ ∈ (recordOf .II_II_q185_a8).resolutions) ∧
    allObjectionsCovered (recordOf .II_II_q185_a8) = true :=
  ⟨rfl, rfl, rfl, by decide, rfl⟩

end FormalSumma.Structure.Tier3.II_II_Q181_Q185_DeGratiisGratisDatisEtStatibus
