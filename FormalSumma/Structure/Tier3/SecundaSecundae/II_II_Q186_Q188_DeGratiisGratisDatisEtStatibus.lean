import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="II-II.q186.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virtus", "Esse", "Ratio", "SecundumSe", "Habitus", "PerSe", "Essentia", "Conveniens", "Consilium", "Intentio"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Secunda Secundae, Questions 186-188 (II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus, 24 articles): constitutive essence and three vows of the religious state (poverty, continence, obedience), transgression of the rule and gravity of sin (q. 186); lawful and competent activities of religious including teaching/preaching, secular business out of charity, manual labor, living on alms, mendicancy, and coarse attire (q. 187); and diversity, active/military/preaching/studious ends, contemplative precedence, common possessions, and solitary vs. cenobitic life among religious orders (q. 188), together with OrdoModalis non-collapse proofs."
-/

namespace FormalSumma.Structure.Tier3.II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`II-II.q186`–`II-II.q188`) -/

/-- Canonical enumeration of all 24 articles in `II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus`. -/
inductive ArticulusStatuumReligionis where
  | II_II_q186_a1 | II_II_q186_a2 | II_II_q186_a3 | II_II_q186_a4 | II_II_q186_a5
  | II_II_q186_a6 | II_II_q186_a7 | II_II_q186_a8 | II_II_q186_a9 | II_II_q186_a10
  | II_II_q187_a1 | II_II_q187_a2 | II_II_q187_a3 | II_II_q187_a4 | II_II_q187_a5 | II_II_q187_a6
  | II_II_q188_a1 | II_II_q188_a2 | II_II_q188_a3 | II_II_q188_a4 | II_II_q188_a5
  | II_II_q188_a6 | II_II_q188_a7 | II_II_q188_a8
  deriving DecidableEq, Repr, BEq

/-- Complete list of the 24 authentic articles in `II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus`. -/
def allArticles : List ArticulusStatuumReligionis :=
  [ .II_II_q186_a1, .II_II_q186_a2, .II_II_q186_a3, .II_II_q186_a4, .II_II_q186_a5
  , .II_II_q186_a6, .II_II_q186_a7, .II_II_q186_a8, .II_II_q186_a9, .II_II_q186_a10
  , .II_II_q187_a1, .II_II_q187_a2, .II_II_q187_a3, .II_II_q187_a4, .II_II_q187_a5, .II_II_q187_a6
  , .II_II_q188_a1, .II_II_q188_a2, .II_II_q188_a3, .II_II_q188_a4, .II_II_q188_a5
  , .II_II_q188_a6, .II_II_q188_a7, .II_II_q188_a8
  ]

theorem allArticles_count : allArticles.length = 24 := rfl

/-- Exact `ArticleRecord` Disputatio metadata matching the sliced context packet. -/
def recordOf : ArticulusStatuumReligionis → ArticleRecord
  | .II_II_q186_a1 =>
      { stId := "II-II.q186.a1", part := .II_II, question := 186, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q186_a2 =>
      { stId := "II-II.q186.a2", part := .II_II, question := 186, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q186_a3 =>
      { stId := "II-II.q186.a3", part := .II_II, question := 186, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 6, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩, ⟨[.obj 6], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q186_a4 =>
      { stId := "II-II.q186.a4", part := .II_II, question := 186, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q186_a5 =>
      { stId := "II-II.q186.a5", part := .II_II, question := 186, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3, .obj 4, .obj 5], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩, ⟨[.obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 4], .REFUTED_PREMISE⟩, ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q186_a6 =>
      { stId := "II-II.q186.a6", part := .II_II, question := 186, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q186_a7 =>
      { stId := "II-II.q186.a7", part := .II_II, question := 186, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q186_a8 =>
      { stId := "II-II.q186.a8", part := .II_II, question := 186, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩
          , ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q186_a9 =>
      { stId := "II-II.q186.a9", part := .II_II, question := 186, article := 9
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q186_a10 =>
      { stId := "II-II.q186.a10", part := .II_II, question := 186, article := 10
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q187_a1 =>
      { stId := "II-II.q187.a1", part := .II_II, question := 187, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q187_a2 =>
      { stId := "II-II.q187.a2", part := .II_II, question := 187, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q187_a3 =>
      { stId := "II-II.q187.a3", part := .II_II, question := 187, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 1, .obj 2, .obj 3, .obj 4, .obj 5], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 4], .REFUTED_PREMISE⟩, ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q187_a4 =>
      { stId := "II-II.q187.a4", part := .II_II, question := 187, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q187_a5 =>
      { stId := "II-II.q187.a5", part := .II_II, question := 187, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q187_a6 =>
      { stId := "II-II.q187.a6", part := .II_II, question := 187, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q188_a1 =>
      { stId := "II-II.q188.a1", part := .II_II, question := 188, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q188_a2 =>
      { stId := "II-II.q188.a2", part := .II_II, question := 188, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩
          , ⟨[.obj 1, .obj 2, .obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .II_II_q188_a3 =>
      { stId := "II-II.q188.a3", part := .II_II, question := 188, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q188_a4 =>
      { stId := "II-II.q188.a4", part := .II_II, question := 188, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q188_a5 =>
      { stId := "II-II.q188.a5", part := .II_II, question := 188, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q188_a6 =>
      { stId := "II-II.q188.a6", part := .II_II, question := 188, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q188_a7 =>
      { stId := "II-II.q188.a7", part := .II_II, question := 188, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .II_II_q188_a8 =>
      { stId := "II-II.q188.a8", part := .II_II, question := 188, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection across all 24 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 4 articles in `II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus` exhibit non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_4 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 4 := rfl

/-- Zero articles in `II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The three essential vows constituting the religious state (`ST II-II, q. 186, aa. 3-8`). -/
inductive VotumEssentialeReligionis where
  | paupertasVoluntaria
  | continentiaPerpetua
  | obedientia
  deriving DecidableEq, Repr, BEq

/-- Three ways a thing pertains to Christian perfection (`ST II-II, q. 186, a. 2`). -/
inductive RatioPertinentiaeAdPerfectionem where
  | essentialiterInCaritate
  | consequenterExCaritate
  | instrumentaliterEtDispositive
  deriving DecidableEq, Repr, BEq

/-- Threefold holocaust of human goods offered to God through the three vows (`ST II-II, q. 186, a. 7`). -/
inductive BonumHolocaustiTriplicis where
  | bonaExterioraPerPaupertatem
  | bonumPropriiCorporisPerContinentiam
  | bonumAnimaeVoluntasPerObedientiam
  deriving DecidableEq, Repr, BEq

/-- Hierarchical rank among the three vows: obedience (3) > continence (2) > poverty (1) (`ST II-II, q. 186, a. 8; q. 188, a. 7, ad 1`). -/
def gradusExcellentiaeVoti : VotumEssentialeReligionis → Nat
  | .paupertasVoluntaria => 1
  | .continentiaPerpetua => 2
  | .obedientia          => 3

/-- Canonical correspondence between the three vows and the threefold holocaust (`ST II-II, q. 186, a. 7`). -/
def holocaustumVoti : VotumEssentialeReligionis → BonumHolocaustiTriplicis
  | .paupertasVoluntaria => .bonaExterioraPerPaupertatem
  | .continentiaPerpetua => .bonumPropriiCorporisPerContinentiam
  | .obedientia          => .bonumAnimaeVoluntasPerObedientiam

/-- Deontic classification of transgressions of a religious rule (`ST II-II, q. 186, a. 9`). -/
inductive ModusTransgressionisRegulae where
  | peccatumMortaleExVotoVelPraeceptoVelContemptu
  | peccatumVenialeExOmissioneObservantiae
  | obligatioAdPoenamTaxatamSineCulpa
  deriving DecidableEq, Repr, BEq

/-- Conditions determining whether a religious sins more or less grievously than a secular (`ST II-II, q. 186, a. 10`). -/
inductive ConditioGravitatisPeccati where
  | graviusContraVotum
  | graviusExContemptu
  | graviusPropterScandalum
  | leviusExInfirmitateVelIgnorantiaOcculte
  deriving DecidableEq, Repr, BEq

/-- Twofold sense in which an act may be declared unlawful (`ST II-II, q. 187, a. 1`). -/
inductive ModusIlliciti where
  | exContrarioInSeipso
  | exDefectuPotestatisVelIurisdictionis
  deriving DecidableEq, Repr, BEq

/-- Four ends to which manual labor is ordered (`ST II-II, q. 187, a. 3`). -/
inductive FinisLaborisManualis where
  | victusQuaerendus
  | otiumTollendum
  | concupiscentiaRefrenanda
  | eleemosynaFacienda
  deriving DecidableEq, Repr, BEq

/-- Titles justifying religious living on alms (`ST II-II, q. 187, a. 4`). -/
inductive TitulusEleemosynae where
  | dominiumExLiberalitateDonantis
  | debitumExNecessitate
  | debitumExMinisterioVelStudioCommuni
  | illicitumExOtioSineUtilitate
  deriving DecidableEq, Repr, BEq

/-- Moral evaluation of mendicancy according to motive (`ST II-II, q. 187, a. 5`). -/
inductive MotivatioMendicitatis where
  | humilitasDiscreta
  | necessitasVelUtilitasCommunis
  | cupiditasVelOtiumIllicitum
  deriving DecidableEq, Repr, BEq

/-- Signification of coarse religious attire (`ST II-II, q. 187, a. 6`). -/
inductive SignificatioVestitusVilis where
  | signumPoenitentiaeEtHumilitatis
  | signumContemptusMundiEtExemplum
  | vanaGloriaVelAvaritiaVitiosa
  deriving DecidableEq, Repr, BEq

/-- Twofold principle differentiating religious orders (`ST II-II, q. 188, a. 1`). -/
inductive PrincipiumDistinctionisReligionum where
  | diversitasFiniumPrincipalior
  | diversitasExercitiorumSecundaria
  deriving DecidableEq, Repr, BEq

/-- Threefold hierarchy of religious orders by end (`ST II-II, q. 188, a. 6`). -/
inductive GradusExcellenceReligionum where
  | contemplataAliisTradereDocendoEtPraedicando
  | vitaContemplativaSimpliciter
  | operaExterioraVitaeActivae
  deriving DecidableEq, Repr, BEq

/-- Threefold degree of common poverty proportioned to each grade of religious order (`ST II-II, q. 188, a. 7`). -/
inductive GradusPaupertatisCommunis where
  | paupertasMinimaSollicitudo
  | possessionesModeratae
  | abundantiaCommuniumAdOperaActiva
  deriving DecidableEq, Repr, BEq

/-- Canonical proportion between order grade and common poverty (`ST II-II, q. 188, a. 7`). -/
def paupertasProportionata : GradusExcellenceReligionum → GradusPaupertatisCommunis
  | .contemplataAliisTradereDocendoEtPraedicando => .paupertasMinimaSollicitudo
  | .vitaContemplativaSimpliciter                 => .possessionesModeratae
  | .operaExterioraVitaeActivae                   => .abundantiaCommuniumAdOperaActiva

/-- Evaluation of solitary vs. community religious life (`ST II-II, q. 188, a. 8`). -/
inductive StatusSolitudinis where
  | contemplansIamPerfectusPraeeminet
  | exercitatioInSocietateNecessaria
  | solitudoAbsqueExercitioPericulosa
  deriving DecidableEq, Repr, BEq

/-- Patristic, monastic, philosophical, and canonical authorities cited across `II-II, qq. 186-188`. -/
inductive TraditioExegeticaHistorica where
  | augustinusDeOperibusMonachorumEtEpistolae
  | gregoriusMagnusMoraliaEtHomiliaeInEzech
  | hieronymusAdRusticumEtContraVigilantium
  | dionysiusEcclesiasticaHierarchia
  | chrysostomusHomiliaeInMatthaeum
  | collationesPatrumMoysesNesterosAntonius
  | aristotelesEthicaEtPolitica
  | conciliaEtDecretalesEcclesiae
  deriving DecidableEq, Repr, BEq

/-- Modal register distinguishing precept-necessity, suppositional necessity of a state/end, and fittingness. -/
inductive GradusModalisStatuum where
  | necessitasPraeceptiAdSalvationem
  | necessitasExSuppositioneStatusVelFinis
  | convenientiaHistoricaDisciplinae
  deriving DecidableEq, Repr, BEq

/-- Complete typed exegetical/historical taxonomy structure for `II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus`. -/
structure DeStatibusReligionisExegeticalTaxonomy where
  articles                        : List ArticulusStatuumReligionis
  record                          : ArticulusStatuumReligionis → ArticleRecord
  allCovered                      : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                   : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                    : ∀ a, (record a).authorship = .AUTHENTIC_ST
  allPartII_II                    : ∀ a, (record a).part = .II_II
  essentialVows                   : List VotumEssentialeReligionis
  essentialVowsAreThree           : essentialVows.length = 3
  vowRank                         : VotumEssentialeReligionis → Nat
  obedienceChiefVow               : vowRank .obedientia > vowRank .continentiaPerpetua ∧
                                    vowRank .continentiaPerpetua > vowRank .paupertasVoluntaria
  perfectionConsistsInCharity     : RatioPertinentiaeAdPerfectionem
  vowsAreInstrumental             : RatioPertinentiaeAdPerfectionem
  distinctPerfectionAndVows       : perfectionConsistsInCharity ≠ vowsAreInstrumental
  orderGrades                     : List GradusExcellenceReligionum
  orderGradesAreThree             : orderGrades.length = 3
  povertyByGrade                  : GradusExcellenceReligionum → GradusPaupertatisCommunis
  teachingOrderMinimalCare        : povertyByGrade .contemplataAliisTradereDocendoEtPraedicando =
                                      .paupertasMinimaSollicitudo
  activeOrderAbundantCommon       : povertyByGrade .operaExterioraVitaeActivae =
                                      .abundantiaCommuniumAdOperaActiva
  everyRuleBreachMortal           : Bool
  notEveryRuleBreachMortal        : everyRuleBreachMortal = false
  manualLaborAlwaysBinding        : Bool
  manualLaborConditional          : manualLaborAlwaysBinding = false
  modalis                         : OrdoModalis
  historicalOrderFittingNonAbs    : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `DeStatibusReligionisExegeticalTaxonomy` grounded in `ST II-II, qq. 186-188`. -/
def canonicalDeStatibusReligionisTaxonomy : DeStatibusReligionisExegeticalTaxonomy where
  articles                    := allArticles
  record                      := recordOf
  allCovered                  := all_articles_objections_covered
  allRegisterS5               := fun a => by cases a <;> rfl
  allAuthentic                := fun a => by cases a <;> rfl
  allPartII_II                := fun a => by cases a <;> rfl
  essentialVows               := [.paupertasVoluntaria, .continentiaPerpetua, .obedientia]
  essentialVowsAreThree       := rfl
  vowRank                     := gradusExcellentiaeVoti
  obedienceChiefVow           := ⟨Nat.lt_succ_self 2, Nat.lt_succ_self 1⟩
  perfectionConsistsInCharity := .essentialiterInCaritate
  vowsAreInstrumental         := .instrumentaliterEtDispositive
  distinctPerfectionAndVows   := by decide
  orderGrades                 := [ .contemplataAliisTradereDocendoEtPraedicando
                                 , .vitaContemplativaSimpliciter
                                 , .operaExterioraVitaeActivae ]
  orderGradesAreThree         := rfl
  povertyByGrade              := paupertasProportionata
  teachingOrderMinimalCare    := rfl
  activeOrderAbundantCommon   := rfl
  everyRuleBreachMortal       := false
  notEveryRuleBreachMortal    := rfl
  manualLaborAlwaysBinding    := false
  manualLaborConditional      := rfl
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
    refine ⟨paupertasProportionata .contemplataAliisTradereDocendoEtPraedicando =
            .paupertasMinimaSollicitudo, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Kernel non-collapse theorem specialized to `II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus`:
the ecclesial-historical fittingness (`conveniens` / `convenienter`) of diverse religious orders (`q. 188, a. 1`),
active, military, preaching, and studious institutes (`q. 188, aa. 2-5`), proportioned common possessions
(`q. 188, a. 7`), mendicancy out of humility (`q. 187, a. 5`), and particular monastic observances (`q. 186, aa. 2, 9`)
never collapses into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem deStatibusReligionis_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/--
Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
and realized in `canonicalDeStatibusReligionisTaxonomy`: the institutional ordering of religious orders
to teaching and preaching with minimal temporal solicitude is fitting (`conveniens`) and possible (`possibile`),
yet not absolutely necessary (`¬ necessariumAbsolute`).
-/
theorem deStatibusReligionis_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalDeStatibusReligionisTaxonomy.modalis.conveniens
      (canonicalDeStatibusReligionisTaxonomy.povertyByGrade .contemplataAliisTradereDocendoEtPraedicando =
        .paupertasMinimaSollicitudo) ∧
     canonicalDeStatibusReligionisTaxonomy.modalis.possibile
      (canonicalDeStatibusReligionisTaxonomy.povertyByGrade .contemplataAliisTradereDocendoEtPraedicando =
        .paupertasMinimaSollicitudo) ∧
     ¬ canonicalDeStatibusReligionisTaxonomy.modalis.necessariumAbsolute
      (canonicalDeStatibusReligionisTaxonomy.povertyByGrade .contemplataAliisTradereDocendoEtPraedicando =
        .paupertasMinimaSollicitudo)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, rfl, id⟩

/--
Every `conveniens` thesis admitted by `OrdoModalis` entails `possibile`, preserving the distinction
between conditional/disciplinary fittingness (`convenientia`) and absolute necessity across `qq. 186-188`.
-/
theorem deStatibusReligionis_conveniens_impl_possibile_non_abs :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`II-II.q186.a1` .. `II-II.q188.a8`) -/

/-- Typed specification for `II-II.q186.a1` (religion as a state of perfection by antonomasia). -/
structure StatusPerfectionisAntonomasticeSpec where
  virtueOfReligionCommon : Bool
  totalHolocaustToGod    : Bool
  whollyAdheringToGod    : Bool
  authority              : TraditioExegeticaHistorica

def q186_a1_spec : StatusPerfectionisAntonomasticeSpec where
  virtueOfReligionCommon := true
  totalHolocaustToGod    := true
  whollyAdheringToGod    := true
  authority              := .gregoriusMagnusMoraliaEtHomiliaeInEzech

/--
@provenance st_id="II-II.q186.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virtus", "Ratio", "Esse", "Intentio", "StatusViae"]
@english_summary "In II-II.q186.a1, 'religious' is ascribed antonomastically to those who devote themselves wholly as a holocaust to God's service; because human perfection consists in adhering wholly to God, religion designates the state of perfection by the end intended."
-/
theorem thm_II_II_q186_a1 :
    q186_a1_spec.virtueOfReligionCommon = true ∧
    q186_a1_spec.totalHolocaustToGod = true ∧
    q186_a1_spec.whollyAdheringToGod = true ∧
    q186_a1_spec.authority = .gregoriusMagnusMoraliaEtHomiliaeInEzech ∧
    (recordOf .II_II_q186_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .II_II_q186_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a2` (whether every religious is bound to all the counsels). -/
structure ObligatioAdConsiliaSpec where
  essentialMode          : RatioPertinentiaeAdPerfectionem
  consequentMode         : RatioPertinentiaeAdPerfectionem
  instrumentalMode       : RatioPertinentiaeAdPerfectionem
  boundToAlreadyBePerfect : Bool
  boundToTendAndRule     : Bool

def q186_a2_spec : ObligatioAdConsiliaSpec where
  essentialMode           := .essentialiterInCaritate
  consequentMode          := .consequenterExCaritate
  instrumentalMode        := .instrumentaliterEtDispositive
  boundToAlreadyBePerfect := false
  boundToTendAndRule      := true

/--
@provenance st_id="II-II.q186.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Consilium", "Intentio", "Ratio", "SecundumSe", "Conveniens"]
@english_summary "In II-II.q186.a2, things pertain to perfection essentially (charity), consequently, or instrumentally (counsels/exercises). A religious is not bound to have already attained perfect charity nor to keep every particular counsel, but is bound to tend toward perfection and observe the practices prescribed by the professed rule."
-/
theorem thm_II_II_q186_a2 :
    q186_a2_spec.essentialMode = .essentialiterInCaritate ∧
    q186_a2_spec.instrumentalMode = .instrumentaliterEtDispositive ∧
    q186_a2_spec.boundToAlreadyBePerfect = false ∧
    q186_a2_spec.boundToTendAndRule = true ∧
    allObjectionsCovered (recordOf .II_II_q186_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a3` (voluntary poverty as first foundation of the religious state). -/
structure PaupertasVoluntariaSpec where
  vow                    : VotumEssentialeReligionis
  firstFoundation        : Bool
  removesWorldlyAffection : Bool
  distinguishedBishopsObj4 : Bool

def q186_a3_spec : PaupertasVoluntariaSpec where
  vow                      := .paupertasVoluntaria
  firstFoundation          := true
  removesWorldlyAffection  := true
  distinguishedBishopsObj4 := true

/--
@provenance st_id="II-II.q186.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Consilium", "Virtus", "Ratio", "Beatitudo", "SecundumQuid"]
@english_summary "In II-II.q186.a3, voluntary poverty—living without private property—is the first foundation of the school of perfection because possessing worldly goods entices affection away from God; OBJ_4 on Aristotelian riches is distinguished between active-life instrumentality and contemplative/charity hindrance."
-/
theorem thm_II_II_q186_a3 :
    q186_a3_spec.vow = .paupertasVoluntaria ∧
    q186_a3_spec.firstFoundation = true ∧
    q186_a3_spec.removesWorldlyAffection = true ∧
    (recordOf .II_II_q186_a3).numObjections = 6 ∧
    allObjectionsCovered (recordOf .II_II_q186_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a4` (perpetual continence as removal of twofold hindrance). -/
structure ContinentiaPerpetuaSpec where
  vow                     : VotumEssentialeReligionis
  removesVenerealPleasure : Bool
  removesFamilySolicitude : Bool
  marriedOrdersSecundumQuid : Bool

def q186_a4_spec : ContinentiaPerpetuaSpec where
  vow                       := .continentiaPerpetua
  removesVenerealPleasure   := true
  removesFamilySolicitude   := true
  marriedOrdersSecundumQuid := true

/--
@provenance st_id="II-II.q186.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PassioAnimae", "Intentio", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "In II-II.q186.a4, perpetual continence is required for religious perfection because sexual union hinders total devotion to God both by vehement pleasure increasing concupiscence and by domestic solicitude; married military/lay institutes are religious only `secundum quid`."
-/
theorem thm_II_II_q186_a4 :
    q186_a4_spec.vow = .continentiaPerpetua ∧
    q186_a4_spec.removesVenerealPleasure = true ∧
    q186_a4_spec.removesFamilySolicitude = true ∧
    q186_a4_spec.marriedOrdersSecundumQuid = true ∧
    allObjectionsCovered (recordOf .II_II_q186_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a5` (obedience as discipleship in the school of perfection; non-bijective). -/
structure ObedientiaReligionisSpec where
  vow                 : VotumEssentialeReligionis
  schoolDiscipleship  : Bool
  necessityOfFreeWill : Bool
  patristicAuthority  : TraditioExegeticaHistorica

def q186_a5_spec : ObedientiaReligionisSpec where
  vow                 := .obedientia
  schoolDiscipleship  := true
  necessityOfFreeWill := true
  patristicAuthority  := .dionysiusEcclesiasticaHierarchia

/--
@provenance st_id="II-II.q186.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Voluntarium", "Imperium", "Habitus", "Virtus", "PerSe"]
@english_summary "In II-II.q186.a5, since the religious state is a discipline toward perfection, disciples must submit to the instruction and command of a superior through obedience—a necessity not of coercion but of free will offering one's will to God; RES_1 addresses all five objections (`[NON-BIJ]`)."
-/
theorem thm_II_II_q186_a5 :
    q186_a5_spec.vow = .obedientia ∧
    q186_a5_spec.schoolDiscipleship = true ∧
    q186_a5_spec.necessityOfFreeWill = true ∧
    (recordOf .II_II_q186_a5).isNonBijective = true ∧
    allObjectionsCovered (recordOf .II_II_q186_a5) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a6` (the three counsels must come under a vow). -/
structure ObligatioVotiSpec where
  requiresVowForState      : Bool
  fixesUnwaveringFollowing : Bool
  offersWholeSuccessiveLife : Bool
  modalGrade               : GradusModalisStatuum

def q186_a6_spec : ObligatioVotiSpec where
  requiresVowForState       := true
  fixesUnwaveringFollowing  := true
  offersWholeSuccessiveLife := true
  modalGrade                := .necessitasExSuppositioneStatusVelFinis

/--
@provenance st_id="II-II.q186.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NecessariumExSuppositione", "Voluntarium", "Esse", "Intentio"]
@english_summary "In II-II.q186.a6, a `status perfectionis` requires a stable obligation to what belongs to perfection, effected toward God by a vow; only through a vow can a human being offer his whole successive life to God and render his following of Christ immovable."
-/
theorem thm_II_II_q186_a6 :
    q186_a6_spec.requiresVowForState = true ∧
    q186_a6_spec.fixesUnwaveringFollowing = true ∧
    q186_a6_spec.offersWholeSuccessiveLife = true ∧
    q186_a6_spec.modalGrade = .necessitasExSuppositioneStatusVelFinis ∧
    allObjectionsCovered (recordOf .II_II_q186_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a7` (sufficiency of the three vows for constituting the religious state). -/
structure SufficientiaTriumVotorumSpec where
  vows                   : List VotumEssentialeReligionis
  holocaustCorrespondence : List BonumHolocaustiTriplicis
  threefoldAspectCount   : Nat

def q186_a7_spec : SufficientiaTriumVotorumSpec where
  vows                    := canonicalDeStatibusReligionisTaxonomy.essentialVows
  holocaustCorrespondence := canonicalDeStatibusReligionisTaxonomy.essentialVows.map holocaustumVoti
  threefoldAspectCount    := 3

/--
@provenance st_id="II-II.q186.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Essentia", "Ratio", "PassioAnimae", "Voluntarium", "Conveniens"]
@english_summary "In II-II.q186.a7, the three vows adequately constitute the religious state under three aspects: removing the three hindrances to charity, quieting the three sources of worldly solicitude, and offering the threefold human good (external goods, body, and soul/will) as a complete holocaust."
-/
theorem thm_II_II_q186_a7 :
    q186_a7_spec.vows.length = 3 ∧
    q186_a7_spec.holocaustCorrespondence =
      [ .bonaExterioraPerPaupertatem
      , .bonumPropriiCorporisPerContinentiam
      , .bonumAnimaeVoluntasPerObedientiam ] ∧
    q186_a7_spec.threefoldAspectCount = 3 ∧
    allObjectionsCovered (recordOf .II_II_q186_a7) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a8` (preeminence of obedience among the three vows; non-bijective). -/
structure PraeeminentiaObedientiaeSpec where
  chiefVow           : VotumEssentialeReligionis
  offersOwnWill      : Bool
  containsOtherVows  : Bool
  closestToEnd       : Bool

def q186_a8_spec : PraeeminentiaObedientiaeSpec where
  chiefVow          := .obedientia
  offersOwnWill     := true
  containsOtherVows := true
  closestToEnd      := true

/--
@provenance st_id="II-II.q186.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Voluntarium", "Essentia", "PerSe", "Intentio", "Virtus"]
@english_summary "In II-II.q186.a8, obedience is the chief and most essential of the three vows for three reasons: man offers his own will (higher than body or external goods), obedience includes the other vows, and it extends directly to acts nearest the end of religion; RES_2 spans OBJ_1..OBJ_3 (`[NON-BIJ]`)."
-/
theorem thm_II_II_q186_a8 :
    q186_a8_spec.chiefVow = .obedientia ∧
    gradusExcellentiaeVoti q186_a8_spec.chiefVow > gradusExcellentiaeVoti .continentiaPerpetua ∧
    gradusExcellentiaeVoti .continentiaPerpetua > gradusExcellentiaeVoti .paupertasVoluntaria ∧
    (recordOf .II_II_q186_a8).isNonBijective = true ∧
    allObjectionsCovered (recordOf .II_II_q186_a8) = true :=
  ⟨rfl, Nat.lt_succ_self 2, Nat.lt_succ_self 1, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a9` (whether every transgression of the rule is a mortal sin). -/
structure TransgressioRegulaeSpec where
  everyTransgressionIsMortal : Bool
  essentialVowsBindMortally  : Bool
  observanceBreachMode       : ModusTransgressionisRegulae
  dominicanRuleMode          : ModusTransgressionisRegulae

def q186_a9_spec : TransgressioRegulaeSpec where
  everyTransgressionIsMortal := canonicalDeStatibusReligionisTaxonomy.everyRuleBreachMortal
  essentialVowsBindMortally  := true
  observanceBreachMode       := .peccatumVenialeExOmissioneObservantiae
  dominicanRuleMode          := .obligatioAdPoenamTaxatamSineCulpa

/--
@provenance st_id="II-II.q186.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Lex", "Intentio", "Habitus"]
@english_summary "In II-II.q186.a9, a religious does not sin mortally by every transgression of his rule: breaches of the three essential vows, common precepts, explicit precepts, or acts done out of contempt are mortal, whereas omissions of exterior observances are venial—or in the Order of Friars Preachers bind only to fixed penalty unless accompanied by neglect, lust, or contempt."
-/
theorem thm_II_II_q186_a9 :
    q186_a9_spec.everyTransgressionIsMortal = false ∧
    q186_a9_spec.essentialVowsBindMortally = true ∧
    q186_a9_spec.observanceBreachMode = .peccatumVenialeExOmissioneObservantiae ∧
    q186_a9_spec.dominicanRuleMode = .obligatioAdPoenamTaxatamSineCulpa ∧
    allObjectionsCovered (recordOf .II_II_q186_a9) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q186.a10` (comparative gravity of sin in a religious vs. a secular). -/
structure GravitasPeccatiReligiosiSpec where
  heavierConditions : List ConditioGravitatisPeccati
  lighterCondition  : ConditioGravitatisPeccati
  supportedByFellows : Bool

def q186_a10_spec : GravitasPeccatiReligiosiSpec where
  heavierConditions  := [.graviusContraVotum, .graviusExContemptu, .graviusPropterScandalum]
  lighterCondition   := .leviusExInfirmitateVelIgnorantiaOcculte
  supportedByFellows := true

/--
@provenance st_id="II-II.q186.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PeccatumMortale", "Vitium", "Intentio", "Ratio", "Gratia"]
@english_summary "In II-II.q186.a10, a religious sins more grievously than a secular in the same species of sin in three cases—when acting against a vow, out of contempt (ingratitude), or with public scandal—but sins less grievously if acting secretly from weakness or ignorance, recovering more easily through right intention and fraternal support."
-/
theorem thm_II_II_q186_a10 :
    q186_a10_spec.heavierConditions.length = 3 ∧
    q186_a10_spec.lighterCondition = .leviusExInfirmitateVelIgnorantiaOcculte ∧
    q186_a10_spec.supportedByFellows = true ∧
    allObjectionsCovered (recordOf .II_II_q186_a10) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q187.a1` (lawfulness of religious teaching and preaching by orders or delegation). -/
structure LicentiaDocendiEtPraedicandiSpec where
  contraryToReligiousState  : Bool
  lackOfPowerMode           : ModusIlliciti
  orderCannotBeDelegated    : Bool
  jurisdictionCanBeDelegated : Bool

def q187_a1_spec : LicentiaDocendiEtPraedicandiSpec where
  contraryToReligiousState   := false
  lackOfPowerMode            := .exDefectuPotestatisVelIurisdictionis
  orderCannotBeDelegated     := true
  jurisdictionCanBeDelegated := true

/--
@provenance st_id="II-II.q187.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Sacramentum", "Lex", "Ratio", "Virtus", "PerAccidens"]
@english_summary "In II-II.q187.a1, the religious state involves nothing contrary to teaching or preaching (rejecting the error refuted by Pope Boniface IV); rather, a religious lacks the power of order or jurisdiction merely from his state as such, and may lawfully exercise these acts upon receiving holy orders, ordinary office, or delegated jurisdiction."
-/
theorem thm_II_II_q187_a1 :
    q187_a1_spec.contraryToReligiousState = false ∧
    q187_a1_spec.lackOfPowerMode = .exDefectuPotestatisVelIurisdictionis ∧
    q187_a1_spec.orderCannotBeDelegated = true ∧
    q187_a1_spec.jurisdictionCanBeDelegated = true ∧
    allObjectionsCovered (recordOf .II_II_q187_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q187.a2` (engaging in secular business from charity vs. cupidity). -/
structure NegotiaSaeculariaSpec where
  fromCupidityLawful         : Bool
  fromCharityWithPermission  : Bool
  orderedToLoveOfGodAndNeighbor : Bool

def q187_a2_spec : NegotiaSaeculariaSpec where
  fromCupidityLawful            := false
  fromCharityWithPermission     := true
  orderedToLoveOfGodAndNeighbor := true

/--
@provenance st_id="II-II.q187.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Intentio", "FinisOperantis", "Virtus", "BonumCommune"]
@english_summary "In II-II.q187.a2, neither monks nor clerics may engage in secular business out of cupidity; however, out of charity for a neighbor in need, with due moderation and the superior's permission, they may administer or direct temporal affairs in obedience to divine love (James 1:27)."
-/
theorem thm_II_II_q187_a2 :
    q187_a2_spec.fromCupidityLawful = false ∧
    q187_a2_spec.fromCharityWithPermission = true ∧
    q187_a2_spec.orderedToLoveOfGodAndNeighbor = true ∧
    allObjectionsCovered (recordOf .II_II_q187_a2) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q187.a3` (manual labor; non-bijective). -/
structure LaborManualisSpec where
  fourEnds                 : List FinisLaborisManualis
  alwaysBindingOnReligious : Bool
  bindingWhenNoOtherMeans  : Bool
  publicSpiritualWorksExempt : Bool

def q187_a3_spec : LaborManualisSpec where
  fourEnds                   := [ .victusQuaerendus, .otiumTollendum
                                , .concupiscentiaRefrenanda, .eleemosynaFacienda ]
  alwaysBindingOnReligious   := canonicalDeStatibusReligionisTaxonomy.manualLaborAlwaysBinding
  bindingWhenNoOtherMeans    := true
  publicSpiritualWorksExempt := true

/--
@provenance st_id="II-II.q187.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NecessariumExSuppositione", "LexNaturalis", "BonumCommune", "ActusHumanus", "SecundumSe"]
@english_summary "In II-II.q187.a3, manual labor is ordered to four ends (livelihood, removing idleness, taming concupiscence, almsgiving). As a means to livelihood it binds by suppositional necessity when one has no other lawful support; for curbing idleness or flesh it is non-necessary `secundum se`, and those publicly serving the common good in spiritual works are exempt (`RES_3` distinguishes all 5 objections, `[NON-BIJ]`)."
-/
theorem thm_II_II_q187_a3 :
    q187_a3_spec.fourEnds.length = 4 ∧
    q187_a3_spec.alwaysBindingOnReligious = false ∧
    q187_a3_spec.bindingWhenNoOtherMeans = true ∧
    q187_a3_spec.publicSpiritualWorksExempt = true ∧
    (recordOf .II_II_q187_a3).isNonBijective = true ∧
    allObjectionsCovered (recordOf .II_II_q187_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q187.a4` (living on alms by gift, necessity, or due stipend). -/
structure DeEleemosynisVivereSpec where
  lawfulTitles             : List TitulusEleemosynae
  fourWaysDueByReturn      : Nat
  idleLivingWithoutUtility : TitulusEleemosynae

def q187_a4_spec : DeEleemosynisVivereSpec where
  lawfulTitles             := [ .dominiumExLiberalitateDonantis
                              , .debitumExNecessitate
                              , .debitumExMinisterioVelStudioCommuni ]
  fourWaysDueByReturn      := 4
  idleLivingWithoutUtility := .illicitumExOtioSineUtilitate

/--
@provenance st_id="II-II.q187.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ius", "Iustitia", "BonumCommune", "Sacramentum", "Ratio"]
@english_summary "In II-II.q187.a4, religious may lawfully live on alms either as donated property (endowments or movables) or as due to them by necessity (bodily weakness, insufficient labor, prior upbringing) or in return for spiritual ministry (authorized preaching, altar service, study of Scripture for the common good, or prior endowment of the monastery), whereas idle reliance on alms without need or utility is unlawful."
-/
theorem thm_II_II_q187_a4 :
    q187_a4_spec.lawfulTitles.length = 3 ∧
    q187_a4_spec.fourWaysDueByReturn = 4 ∧
    q187_a4_spec.idleLivingWithoutUtility = .illicitumExOtioSineUtilitate ∧
    (recordOf .II_II_q187_a4).numObjections = 5 ∧
    allObjectionsCovered (recordOf .II_II_q187_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q187.a5` (lawfulness of begging out of humility, necessity, or common utility). -/
structure MendicitasReligiosaSpec where
  praiseworthyHumility : MotivatioMendicitatis
  lawfulNeedOrUtility  : MotivatioMendicitatis
  unlawfulCovetousness : MotivatioMendicitatis
  modalGrade           : GradusModalisStatuum

def q187_a5_spec : MendicitasReligiosaSpec where
  praiseworthyHumility := .humilitasDiscreta
  lawfulNeedOrUtility  := .necessitasVelUtilitasCommunis
  unlawfulCovetousness := .cupiditasVelOtiumIllicitum
  modalGrade           := .convenientiaHistoricaDisciplinae

/--
@provenance st_id="II-II.q187.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Virtus", "SecundumQuid", "BonumCommune", "Intentio"]
@english_summary "In II-II.q187.a5, begging may be considered either as an act of abasement—praiseworthy when discreetly assumed as a remedy against pride—or on the part of the goods sought, which is unlawful when moved by greed/idleness but lawful for religious and seculars alike when motivated by necessity or common utility (e.g., scholars pursuing wisdom); OBJ_4 distinguishes disgrace of fault from external defect."
-/
theorem thm_II_II_q187_a5 :
    q187_a5_spec.praiseworthyHumility = .humilitasDiscreta ∧
    q187_a5_spec.lawfulNeedOrUtility = .necessitasVelUtilitasCommunis ∧
    q187_a5_spec.unlawfulCovetousness = .cupiditasVelOtiumIllicitum ∧
    canonicalDeStatibusReligionisTaxonomy.modalis.conveniens (q187_a5_spec.modalGrade = .convenientiaHistoricaDisciplinae) ∧
    ¬ canonicalDeStatibusReligionisTaxonomy.modalis.necessariumAbsolute (q187_a5_spec.modalGrade = .convenientiaHistoricaDisciplinae) ∧
    allObjectionsCovered (recordOf .II_II_q187_a5) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q187.a6` (wearing coarse attire as a sign of penance and contempt of worldly glory). -/
structure VestimentaVilioraSpec where
  signOfPenance          : SignificatioVestitusVilis
  signOfContemptOfWorld  : SignificatioVestitusVilis
  viciousVainglory       : SignificatioVestitusVilis
  appearanceOfGoodPerSe  : Bool

def q187_a6_spec : VestimentaVilioraSpec where
  signOfPenance         := .signumPoenitentiaeEtHumilitatis
  signOfContemptOfWorld := .signumContemptusMundiEtExemplum
  viciousVainglory      := .vanaGloriaVelAvaritiaVitiosa
  appearanceOfGoodPerSe := true

/--
@provenance st_id="II-II.q187.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PerSe", "Intentio", "Habitus", "Vitium", "Conveniens"]
@english_summary "In II-II.q187.a6, coarse attire has of itself the appearance of good (penance and contempt of worldly glory) and is praiseworthy when worn for self-humiliation or edifying example, though sinful when motivated by vainglory, avarice, or negligence."
-/
theorem thm_II_II_q187_a6 :
    q187_a6_spec.signOfPenance = .signumPoenitentiaeEtHumilitatis ∧
    q187_a6_spec.signOfContemptOfWorld = .signumContemptusMundiEtExemplum ∧
    q187_a6_spec.viciousVainglory = .vanaGloriaVelAvaritiaVitiosa ∧
    q187_a6_spec.appearanceOfGoodPerSe = true ∧
    allObjectionsCovered (recordOf .II_II_q187_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q188.a1` (multiplicity of religious orders by diverse ends and exercises). -/
structure DiversitasReligionumSpec where
  primaryPrinciple   : PrincipiumDistinctionisReligionum
  secondaryPrinciple : PrincipiumDistinctionisReligionum
  sharesEssentialVows : Bool
  requiresPapalApproval : Bool

def q188_a1_spec : DiversitasReligionumSpec where
  primaryPrinciple      := .diversitasFiniumPrincipalior
  secondaryPrinciple    := .diversitasExercitiorumSecundaria
  sharesEssentialVows   := true
  requiresPapalApproval := true

/--
@provenance st_id="II-II.q188.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CausaFinalis", "Esse", "Ratio", "Conveniens", "BonumCommune"]
@english_summary "In II-II.q188.a1, while the episcopal state is one as active agent, religious orders are fittingly manifold—differentiated principally by their diverse ends (works of charity) and secondarily by their diverse ascetic exercises—without prejudice to the three common vows and subject to papal authority to prevent confusion."
-/
theorem thm_II_II_q188_a1 :
    q188_a1_spec.primaryPrinciple = .diversitasFiniumPrincipalior ∧
    q188_a1_spec.secondaryPrinciple = .diversitasExercitiorumSecundaria ∧
    q188_a1_spec.sharesEssentialVows = true ∧
    q188_a1_spec.requiresPapalApproval = true ∧
    allObjectionsCovered (recordOf .II_II_q188_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q188.a2` (orders established for works of the active life; non-bijective). -/
structure ReligioVitaeActivaeSpec where
  fittingForActiveWorks   : Bool
  serviceRedoundsToGod    : Bool
  inWorldByBodyNotMind    : Bool
  modalGrade              : GradusModalisStatuum

def q188_a2_spec : ReligioVitaeActivaeSpec where
  fittingForActiveWorks := true
  serviceRedoundsToGod  := true
  inWorldByBodyNotMind  := true
  modalGrade            := .convenientiaHistoricaDisciplinae

/--
@provenance st_id="II-II.q188.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Intentio", "Virtus", "SecundumQuid", "Ratio"]
@english_summary "In II-II.q188.a2, religious orders are fittingly (`convenienter`) instituted for works of the active life because charity encompasses neighbor as well as God, and services rendered to neighbors for God's sake become sacrifices offered to God while leaving the mind detached from the world; RES_2 distinguishes all three objections (`[NON-BIJ]`)."
-/
theorem thm_II_II_q188_a2 :
    q188_a2_spec.fittingForActiveWorks = true ∧
    q188_a2_spec.serviceRedoundsToGod = true ∧
    q188_a2_spec.inWorldByBodyNotMind = true ∧
    (recordOf .II_II_q188_a2).isNonBijective = true ∧
    canonicalDeStatibusReligionisTaxonomy.modalis.conveniens (q188_a2_spec.fittingForActiveWorks = true) ∧
    ¬ canonicalDeStatibusReligionisTaxonomy.modalis.necessariumAbsolute (q188_a2_spec.fittingForActiveWorks = true) ∧
    allObjectionsCovered (recordOf .II_II_q188_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q188.a3` (religious orders directed to soldiering). -/
structure ReligioMilitarisSpec where
  forWorldlyGainAllowed   : Bool
  forDefenseOfFaithAndPoor : Bool
  requiresSovereignOrChurchAuth : Bool
  modalGrade              : GradusModalisStatuum

def q188_a3_spec : ReligioMilitarisSpec where
  forWorldlyGainAllowed         := false
  forDefenseOfFaithAndPoor      := true
  requiresSovereignOrChurchAuth := true
  modalGrade                    := .convenientiaHistoricaDisciplinae

/--
@provenance st_id="II-II.q188.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Iustitia", "BonumCommune", "SecundumQuid", "Intentio"]
@english_summary "In II-II.q188.a3, a military religious order may fittingly (`convenienter`) be established—not for worldly ends nor by private authority, but under the authority of the prince or the Church for the defense of divine worship, public safety, and the poor and oppressed; OBJ_1 distinguishes forgiving one's own injury from tolerating wrongs against others or God."
-/
theorem thm_II_II_q188_a3 :
    q188_a3_spec.forWorldlyGainAllowed = false ∧
    q188_a3_spec.forDefenseOfFaithAndPoor = true ∧
    q188_a3_spec.requiresSovereignOrChurchAuth = true ∧
    canonicalDeStatibusReligionisTaxonomy.modalis.conveniens (q188_a3_spec.forDefenseOfFaithAndPoor = true) ∧
    ¬ canonicalDeStatibusReligionisTaxonomy.modalis.necessariumAbsolute (q188_a3_spec.forDefenseOfFaithAndPoor = true) ∧
    allObjectionsCovered (recordOf .II_II_q188_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/-- Typed specification for `II-II.q188.a4` (religious orders for preaching and hearing confessions). -/
structure ReligioPraedicantiumSpec where
  mostFittinglyInstituted   : Bool
  spiritualAlmsSurpassBodily : Bool
  actsByPrelatesAuthority   : Bool
  modalGrade                : GradusModalisStatuum

def q188_a4_spec : ReligioPraedicantiumSpec where
  mostFittinglyInstituted    := true
  spiritualAlmsSurpassBodily := true
  actsByPrelatesAuthority    := true
  modalGrade                 := .convenientiaHistoricaDisciplinae

/--
@provenance st_id="II-II.q188.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "CausaInstrumentalis", "SacraDoctrina", "BonumCommune"]
@english_summary "In II-II.q188.a4, it is most fitting (`convenientissimum`) to establish a religious order for preaching, hearing confessions, and the salvation of souls, since spiritual alms surpass bodily relief, zeal for souls is the highest sacrifice, and religious assist prelates as subordinate ministers by delegated authority."
-/
theorem thm_II_II_q188_a4 :
    q188_a4_spec.mostFittinglyInstituted = true ∧
    q188_a4_spec.spiritualAlmsSurpassBodily = true ∧
    q188_a4_spec.actsByPrelatesAuthority = true ∧
    (recordOf .II_II_q188_a4).numObjections = 5 ∧
    allObjectionsCovered (recordOf .II_II_q188_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q188.a5` (religious orders established for the study of sacred letters). -/
structure ReligioStudiiLitterarumSpec where
  enlightensContemplation  : Bool
  necessaryForPreaching    : Bool
  curbsFleshAndAvarice     : Bool
  orderedToSacraDoctrina   : Bool

def q188_a5_spec : ReligioStudiiLitterarumSpec where
  enlightensContemplation := true
  necessaryForPreaching   := true
  curbsFleshAndAvarice    := true
  orderedToSacraDoctrina  := true

/--
@provenance st_id="II-II.q188.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SacraDoctrina", "Conveniens", "Ratio", "Virtus", "Habitus"]
@english_summary "In II-II.q188.a5, it is fitting (`congrue`) to establish a religious order for study in three respects: it aids contemplation directly by enlightening the intellect and indirectly by guarding against doctrinal error, it is necessary for preaching orders, and it tames carnal concupiscence, removes avarice, and fosters obedience—provided secular learning is ordered to `sacra doctrina`."
-/
theorem thm_II_II_q188_a5 :
    q188_a5_spec.enlightensContemplation = true ∧
    q188_a5_spec.necessaryForPreaching = true ∧
    q188_a5_spec.curbsFleshAndAvarice = true ∧
    q188_a5_spec.orderedToSacraDoctrina = true ∧
    allObjectionsCovered (recordOf .II_II_q188_a5) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q188.a6` (threefold rank of excellence among religious orders). -/
structure PraeeminentiaContemplativaeSpec where
  orderedRanks            : List GradusExcellenceReligionum
  teachingSurpassesSimple : Bool
  discretionOverStrictness : Bool

def q188_a6_spec : PraeeminentiaContemplativaeSpec where
  orderedRanks             := canonicalDeStatibusReligionisTaxonomy.orderGrades
  teachingSurpassesSimple  := true
  discretionOverStrictness := true

/--
@provenance st_id="II-II.q188.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CausaFinalis", "Ratio", "Simpliciter", "Virtus", "Conveniens"]
@english_summary "In II-II.q188.a6, religious orders are ranked chiefly by their end and secondarily by the proportion of their observances (guided by discretion) to that end: first stand orders that hand on the fruits of contemplation in teaching and preaching; second, purely contemplative orders; third, orders devoted to external corporal works of the active life."
-/
theorem thm_II_II_q188_a6 :
    q188_a6_spec.orderedRanks =
      [ .contemplataAliisTradereDocendoEtPraedicando
      , .vitaContemplativaSimpliciter
      , .operaExterioraVitaeActivae ] ∧
    q188_a6_spec.teachingSurpassesSimple = true ∧
    q188_a6_spec.discretionOverStrictness = true ∧
    allObjectionsCovered (recordOf .II_II_q188_a6) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q188.a7` (common possessions proportioned to the order's end). -/
structure PossessioInCommuniSpec where
  privateOwnershipCompatible  : Bool
  moderateCommonCompatible    : Bool
  teachingOrderPoverty        : GradusPaupertatisCommunis
  contemplativeOrderPoverty   : GradusPaupertatisCommunis
  activeOrderPoverty          : GradusPaupertatisCommunis

def q188_a7_spec : PossessioInCommuniSpec where
  privateOwnershipCompatible := false
  moderateCommonCompatible   := true
  teachingOrderPoverty       := paupertasProportionata .contemplataAliisTradereDocendoEtPraedicando
  contemplativeOrderPoverty  := paupertasProportionata .vitaContemplativaSimpliciter
  activeOrderPoverty         := paupertasProportionata .operaExterioraVitaeActivae

/--
@provenance st_id="II-II.q188.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio", "Intentio", "Conveniens"]
@english_summary "In II-II.q188.a7, poverty is an instrument removing solicitude, love of wealth, and elation; while private property is incompatible with religious perfection, moderate common possessions do not diminish it, and each degree of order receives a proportioned degree of common poverty—abundant for active corporal works, moderate for pure contemplation, and minimal-care provisions for teaching and preaching orders."
-/
theorem thm_II_II_q188_a7 :
    q188_a7_spec.privateOwnershipCompatible = false ∧
    q188_a7_spec.moderateCommonCompatible = true ∧
    q188_a7_spec.teachingOrderPoverty = .paupertasMinimaSollicitudo ∧
    q188_a7_spec.contemplativeOrderPoverty = .possessionesModeratae ∧
    q188_a7_spec.activeOrderPoverty = .abundantiaCommuniumAdOperaActiva ∧
    allObjectionsCovered (recordOf .II_II_q188_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Typed specification for `II-II.q188.a8` (solitary life vs. community life as means and state). -/
structure VitaSolitariaVsSocialisSpec where
  solitudeForAlreadyPerfect : StatusSolitudinis
  communityForTraining      : StatusSolitudinis
  untrainedSolitudeDanger   : StatusSolitudinis
  solitudeIsInstrumentOnly  : Bool

def q188_a8_spec : VitaSolitariaVsSocialisSpec where
  solitudeForAlreadyPerfect := .contemplansIamPerfectusPraeeminet
  communityForTraining      := .exercitatioInSocietateNecessaria
  untrainedSolitudeDanger   := .solitudoAbsqueExercitioPericulosa
  solitudeIsInstrumentOnly  := true

/--
@provenance st_id="II-II.q188.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Virtus", "Habitus", "SecundumQuid", "Natura", "Gratia"]
@english_summary "In II-II.q188.a8, solitude—like poverty—is an instrument of perfection adapted to contemplation rather than action. Community life is necessary for training the intellect and restraining affections, whereas the solitary life, if undertaken after monastic formation or by singular divine grace, surpasses community life as the already-perfect surpasses the schooled, though without prior training it is most dangerous."
-/
theorem thm_II_II_q188_a8 :
    q188_a8_spec.solitudeForAlreadyPerfect = .contemplansIamPerfectusPraeeminet ∧
    q188_a8_spec.communityForTraining = .exercitatioInSocietateNecessaria ∧
    q188_a8_spec.untrainedSolitudeDanger = .solitudoAbsqueExercitioPericulosa ∧
    q188_a8_spec.solitudeIsInstrumentOnly = true ∧
    (recordOf .II_II_q188_a8).numObjections = 5 ∧
    allObjectionsCovered (recordOf .II_II_q188_a8) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.II_II_Q186_Q188_DeGratiisGratisDatisEtStatibus
