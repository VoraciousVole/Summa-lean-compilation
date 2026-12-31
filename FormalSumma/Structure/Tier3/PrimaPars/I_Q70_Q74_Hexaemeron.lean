import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.Structure.Types

/-!
@provenance st_id="I.q70.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OpusCreationis", "OpusDistinctionis", "OpusOrnatus", "SexDies", "QuiesDei", "Benedictio", "Sanctificatio", "Conveniens"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Prima Pars, Questions 70-74 (I_Q70_Q74_Hexaemeron, 11 articles): work of adornment on days 4-6, seventh-day perfection, divine rest, blessing and sanctification, and patristic reconciliation of Augustine and other expositors."
-/

namespace FormalSumma.Structure.Tier3.I_Q70_Q74_Hexaemeron

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`I.q70`–`I.q74`) -/

/-- The 11 authentic Summa articles in `I_Q70_Q74_Hexaemeron` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusHexaemeron where
  | I_q70_a1
  | I_q70_a2
  | I_q70_a3
  | I_q71_a1
  | I_q72_a1
  | I_q73_a1
  | I_q73_a2
  | I_q73_a3
  | I_q74_a1
  | I_q74_a2
  | I_q74_a3
  deriving DecidableEq, Repr

/-- Complete enumeration of all 11 articles in `I_Q70_Q74_Hexaemeron`. -/
def allArticles : List ArticulusHexaemeron :=
  [ .I_q70_a1, .I_q70_a2, .I_q70_a3
  , .I_q71_a1
  , .I_q72_a1
  , .I_q73_a1, .I_q73_a2, .I_q73_a3
  , .I_q74_a1, .I_q74_a2, .I_q74_a3
  ]

theorem allArticles_count : allArticles.length = 11 := rfl

/-- Exact `ArticleRecord` structural metadata matching `PrimaPars` and the Disputatio packet. -/
def recordOf : ArticulusHexaemeron → ArticleRecord
  | .I_q70_a1 =>
      { stId := "I.q70.a1", part := .I, question := 70, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_q70_a2 =>
      { stId := "I.q70.a2", part := .I, question := 70, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_q70_a3 =>
      { stId := "I.q70.a3", part := .I, question := 70, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := true }
  | .I_q71_a1 =>
      { stId := "I.q71.a1", part := .I, question := 71, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 6, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 6]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .I_q72_a1 =>
      { stId := "I.q72.a1", part := .I, question := 72, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 7, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩, ⟨[.obj 6], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 7]
      , isNonBijective := true, requiresPhysCosmology := true }
  | .I_q73_a1 =>
      { stId := "I.q73.a1", part := .I, question := 73, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := true }
  | .I_q73_a2 =>
      { stId := "I.q73.a2", part := .I, question := 73, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_q73_a3 =>
      { stId := "I.q73.a3", part := .I, question := 73, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .I_q74_a1 =>
      { stId := "I.q74.a1", part := .I, question := 74, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 2
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩
          , ⟨[.sc 1], .QUALIFIED_SED_CONTRA⟩
          , ⟨[.sc 2], .QUALIFIED_SED_CONTRA⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .I_q74_a2 =>
      { stId := "I.q74.a2", part := .I, question := 74, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.sc 1], .QUALIFIED_SED_CONTRA⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .I_q74_a3 =>
      { stId := "I.q74.a3", part := .I, question := 74, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 7, numSedContra := 0
      , resolutions :=
          [ ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩
          , ⟨[.obj 6], .REFUTED_PREMISE⟩
          , ⟨[.obj 7], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 1]
      , isNonBijective := true, requiresPhysCosmology := false }

/-- Every objection in all 11 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 5 articles in `I_Q70_Q74_Hexaemeron` exhibit non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_5 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 5 := rfl

/-- Exactly 3 articles in `I_Q70_Q74_Hexaemeron` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_3 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 3 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Threefold division of divine creative works in Gn. 2:1 (`ST I, q. 70, a. 1`). -/
inductive OpusDivinumTriplex where
  | creatio
  | distinctio
  | ornatus
  deriving DecidableEq, Repr

/-- Three cosmic regions distinguished on days 1–3 and adorned on days 4–6 (`ST I, q. 70, a. 1; q. 74, a. 1`). -/
inductive ParsMundi where
  | caelum
  | aquaEtAer
  | terra
  deriving DecidableEq, Repr

/-- The seven days of the Mosaic Hexaemeron (`ST I, q. 70`–`q. 74`). -/
inductive DiesHexaemeron where
  | dies1 | dies2 | dies3 | dies4 | dies5 | dies6 | dies7
  deriving DecidableEq, Repr

/-- Two patristic exegetical traditions adjudicated across the Hexaemeron (`ST I, q. 70`–`q. 74`). -/
inductive TraditioPatristica where
  | augustinus
  | aliiSanctiPatres
  deriving DecidableEq, Repr

/-- Mode of creaturely production in the six-day account (`ST I, q. 70, a. 1; q. 71, a. 1; q. 72, a. 1`). -/
inductive ModusProductionis where
  | inActu
  | potentialiterInVirtute
  deriving DecidableEq, Repr

/-- Fourfold finality of corporeal creatures (`ST I, q. 70, a. 2`, citing `q. 65, a. 2`). -/
inductive FinisCreaturaeCorporalis where
  | propterActumProprium
  | propterAliamCreaturam
  | propterTotumUniversum
  | propterGloriamDei
  deriving DecidableEq, Repr

/-- Threefold service (`ministerium`) of the heavenly luminaries to humanity (`ST I, q. 70, a. 2`). -/
inductive MinisteriumLuminarium where
  | illuminatioAdVisum
  | vicissitudoTemporum
  | significatioNegotiorum
  deriving DecidableEq, Repr

/-- Competing philosophical and patristic stances on heavenly animation (`ST I, q. 70, a. 3`). -/
inductive ModusAnimationisCaelestis where
  | formaNutritivaEtSensitiva
  | motorSpiritualisPerContactumVirtutis
  | inanimatumNaturaliter
  deriving DecidableEq, Repr

/-- Twofold perfection of creatures (`ST I, q. 73, a. 1`). -/
inductive DuplexPerfectio where
  | primaSubstantialis
  | secundaFinalis
  deriving DecidableEq, Repr

/-- Twofold sense of God's seventh-day rest (`ST I, q. 73, a. 2`–`a. 3`). -/
inductive DuplexQuiesDei where
  | cessatioANovisOperibus
  | impletioDesideriiInSeipso
  deriving DecidableEq, Repr

/-- Liturgical/providential act fittingly ascribed to the seventh day (`ST I, q. 73, a. 3`). -/
inductive ActusSeptimaeDiei where
  | benedictioMultiplicativa
  | sanctificatioInDeo
  deriving DecidableEq, Repr

/-- Interpretation of the word "day" across the two patristic schools (`ST I, q. 74, a. 2`). -/
inductive InterpretatioDiei where
  | cognitioMentisAngelicaeSimul
  | successioTemporisEtProductionis
  deriving DecidableEq, Repr

/-- Four residual temporal points separating other Fathers from Augustine (`ST I, q. 74, a. 2`). -/
inductive DivergentiaTemporalis where
  | tempusSineLuce
  | tempusSineFirmamento
  | terraCoopertaAquis
  | caelumSineLuminaribus
  deriving DecidableEq, Repr

/-- Scriptural modes of speaking about the Trinity and divine command (`ST I, q. 74, a. 3`). -/
inductive ModusLoquendiScripturae where
  | filiusUtPrincipiumInCreatione
  | verbumUtFormaArtisInFormatione
  | imperiumDivinumObedientiae
  deriving DecidableEq, Repr

/-- Pairing between an adornment day (4, 5, 6) and its corresponding distinction day (1, 2, 3). -/
def diesDistinctionisCorrespondens : DiesHexaemeron → Option DiesHexaemeron
  | .dies4 => some .dies1
  | .dies5 => some .dies2
  | .dies6 => some .dies3
  | _      => none

/-- Cosmic region assigned to each day of distinction (1–3) and adornment (4–6). -/
def regioMundiDiei : DiesHexaemeron → Option ParsMundi
  | .dies1 => some .caelum
  | .dies4 => some .caelum
  | .dies2 => some .aquaEtAer
  | .dies5 => some .aquaEtAer
  | .dies3 => some .terra
  | .dies6 => some .terra
  | .dies7 => none

/-- Exegetical/historical taxonomy structure organizing all doctrinal and structural invariants of `I_Q70_Q74_Hexaemeron`. -/
structure HexaemeronExegeticalTaxonomy where
  articles                           : List ArticulusHexaemeron
  record                             : ArticulusHexaemeron → ArticleRecord
  allCovered                         : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                      : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                       : ∀ a, (record a).authorship = .AUTHENTIC_ST
  correspondenceDistinctionToOrnatus : DiesHexaemeron → Option DiesHexaemeron
  regionOfDay                        : DiesHexaemeron → Option ParsMundi
  ornatusMatchesDistinctionRegion    : ∀ d d', correspondenceDistinctionToOrnatus d = some d' → regionOfDay d = regionOfDay d'
  luminariaProductionMode            : TraditioPatristica → ModusProductionis
  luminariaAlwaysActual              : ∀ t, luminariaProductionMode t = .inActu
  faunaProductionMode                : TraditioPatristica → ModusProductionis
  augustinePotentialFauna            : faunaProductionMode .augustinus = .potentialiterInVirtute
  fathersActualFauna                 : faunaProductionMode .aliiSanctiPatres = .inActu
  dayMeaning                         : TraditioPatristica → InterpretatioDiei
  residualTemporalPoints             : List DivergentiaTemporalis
  residualPointsAreFour              : residualTemporalPoints.length = 4
  seventhDayActForRest               : DuplexQuiesDei → ActusSeptimaeDiei
  aliquotPartsOfSix                  : List Nat
  aliquotSumIsSix                    : aliquotPartsOfSix.foldl (· + ·) 0 = 6
  modalis                            : OrdoModalis
  exegeticalOrderContingent          : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `HexaemeronExegeticalTaxonomy` grounded in `ST I, q. 70`–`q. 74`. -/
def canonicalHexaemeronTaxonomy : HexaemeronExegeticalTaxonomy where
  articles := allArticles
  record := recordOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  correspondenceDistinctionToOrnatus := diesDistinctionisCorrespondens
  regionOfDay := regioMundiDiei
  ornatusMatchesDistinctionRegion := by
    intro d d' h
    cases d <;> simp [diesDistinctionisCorrespondens] at h <;> subst h <;> rfl
  luminariaProductionMode := fun _ => .inActu
  luminariaAlwaysActual := fun _ => rfl
  faunaProductionMode := fun
    | .augustinus => .potentialiterInVirtute
    | .aliiSanctiPatres => .inActu
  augustinePotentialFauna := rfl
  fathersActualFauna := rfl
  dayMeaning := fun
    | .augustinus => .cognitioMentisAngelicaeSimul
    | .aliiSanctiPatres => .successioTemporisEtProductionis
  residualTemporalPoints :=
    [ .tempusSineLuce, .tempusSineFirmamento
    , .terraCoopertaAquis, .caelumSineLuminaribus ]
  residualPointsAreFour := rfl
  seventhDayActForRest := fun
    | .cessatioANovisOperibus => .benedictioMultiplicativa
    | .impletioDesideriiInSeipso => .sanctificatioInDeo
  aliquotPartsOfSix := [1, 2, 3]
  aliquotSumIsSix := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  exegeticalOrderContingent := by
    refine ⟨diesDistinctionisCorrespondens .dies4 = some .dies1, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `I_Q70_Q74_Hexaemeron` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the order of fittingness (`conveniens`) governing the Hexaemeron's six-day symmetry, Mosaic anti-idolatrous pedagogy,
and seventh-day sanctification never collapses into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem hexaemeron_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalHexaemeronTaxonomy.modalis.conveniens (diesDistinctionisCorrespondens .dies4 = some .dies1) ∧
     ¬ canonicalHexaemeronTaxonomy.modalis.necessariumAbsolute (diesDistinctionisCorrespondens .dies4 = some .dies1) ∧
     canonicalHexaemeronTaxonomy.modalis.possibile (diesDistinctionisCorrespondens .dies4 = some .dies1)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl⟩

/--
Exegetical non-collapse across competing patristic readings (`ST I, q. 74, a. 2`):
from `conveniens_non_est_necessariumAbsolute`, there exists a modal frame `M` in which a fitting
exegetical/cosmic proposition holds (`M.conveniens p`) and is possible (`M.possibile p`),
yet is not absolutely necessary (`¬ M.necessariumAbsolute p`).
-/
theorem hexaemeron_ordo_ornatus_non_necessarius_absolute :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`I.q70.a1` .. `I.q74.a3`) -/

/--
@provenance st_id="I.q70.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OpusCreationis", "OpusDistinctionis", "OpusOrnatus", "Luminaria", "InActu", "MotusLocalis"]
@english_summary "In I.q70.a1, Scripture recapitulates a threefold divine work (creation, distinction, adornment); the fourth day produces heavenly luminaries moving in the firmament to adorn heaven (corresponding to day 1), and Augustine agrees with the other Fathers that the lights were produced actually rather than merely virtually."
-/
structure OpusQuartiDieiSpec where
  triplexOpus       : List OpusDivinumTriplex
  adornedDay        : DiesHexaemeron
  distinctionDay    : DiesHexaemeron
  region            : ParsMundi
  luminariaMode     : TraditioPatristica → ModusProductionis

def q70_a1_spec : OpusQuartiDieiSpec where
  triplexOpus    := [.creatio, .distinctio, .ornatus]
  adornedDay     := .dies4
  distinctionDay := .dies1
  region         := .caelum
  luminariaMode  := canonicalHexaemeronTaxonomy.luminariaProductionMode

theorem q70_a1_luminaria_actu_et_correspondentia :
    q70_a1_spec.triplexOpus.length = 3 ∧
    canonicalHexaemeronTaxonomy.correspondenceDistinctionToOrnatus q70_a1_spec.adornedDay =
      some q70_a1_spec.distinctionDay ∧
    canonicalHexaemeronTaxonomy.regionOfDay q70_a1_spec.adornedDay = some q70_a1_spec.region ∧
    (∀ t : TraditioPatristica, q70_a1_spec.luminariaMode t = .inActu) ∧
    (recordOf .I_q70_a1).numObjections = 5 ∧
    allObjectionsCovered (recordOf .I_q70_a1) = true := by
  refine ⟨rfl, rfl, rfl, ?_, rfl, rfl⟩
  intro t
  cases t <;> rfl

/--
@provenance st_id="I.q70.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ministerium", "UtilitasHominum", "Idololatria", "Visus", "VicissitudoTemporum", "Signa"]
@english_summary "In I.q70.a2, among the four ends of corporeal creatures, Moses highlights human service (sight, seasonal alternation, and weather signs for practical affairs) to draw Israel away from astral idolatry."
-/
structure FinisLuminariumSpec where
  allEnds          : List FinisCreaturaeCorporalis
  mosaicMinistries : List MinisteriumLuminarium
  antiIdololatria  : Bool

def q70_a2_spec : FinisLuminariumSpec where
  allEnds          := [.propterActumProprium, .propterAliamCreaturam, .propterTotumUniversum, .propterGloriamDei]
  mosaicMinistries := [.illuminatioAdVisum, .vicissitudoTemporum, .significatioNegotiorum]
  antiIdololatria  := true

theorem q70_a2_triplex_ministerium_et_quattuor_fines :
    q70_a2_spec.allEnds.length = 4 ∧
    q70_a2_spec.mosaicMinistries.length = 3 ∧
    q70_a2_spec.antiIdololatria = true ∧
    canonicalHexaemeronTaxonomy.modalis.conveniens (q70_a2_spec.mosaicMinistries.length = 3) ∧
    ¬ canonicalHexaemeronTaxonomy.modalis.necessariumAbsolute (q70_a2_spec.mosaicMinistries.length = 3) ∧
    allObjectionsCovered (recordOf .I_q70_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="I.q70.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorporaCaelestia", "Animata", "ContactusVirtutis", "MotorEtMobile", "InVoceTantum"]
@english_summary "In I.q70.a3, heavenly bodies lack nutritive and sensitive souls and do not need bodies for intellectual operation; spiritual movers unite to them by contact of power rather than as substantial form, making the patristic dispute between animated and inanimate heavens largely verbal."
-/
structure AnimatioCaelestisSpec where
  excludedMode         : ModusAnimationisCaelestis
  platonicMotorMode    : ModusAnimationisCaelestis
  basilDamasceneMode   : ModusAnimationisCaelestis
  distinctioInVoceOnly : Bool

def q70_a3_spec : AnimatioCaelestisSpec where
  excludedMode         := .formaNutritivaEtSensitiva
  platonicMotorMode    := .motorSpiritualisPerContactumVirtutis
  basilDamasceneMode   := .inanimatumNaturaliter
  distinctioInVoceOnly := true

theorem q70_a3_motor_per_contactum_non_forma :
    q70_a3_spec.excludedMode ≠ q70_a3_spec.platonicMotorMode ∧
    q70_a3_spec.platonicMotorMode ≠ q70_a3_spec.basilDamasceneMode ∧
    q70_a3_spec.distinctioInVoceOnly = true ∧
    (recordOf .I_q70_a3).requiresPhysCosmology = true ∧
    allObjectionsCovered (recordOf .I_q70_a3) = true :=
  ⟨by decide, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="I.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OpusQuintaeDiei", "MediumCorpus", "Aqua", "AvesEtPisces", "InActu", "Potentialiter"]
@english_summary "In I.q71.a1, the fifth day adorns the intermediate element (water and air) with fishes and birds corresponding to the second day's distinction; Augustine holds the waters produced them potentially whereas other holy writers hold actual production, and the article is non-bijective with DirectResp:OBJ_6."
-/
structure OpusQuintaeDieiSpec where
  adornedDay         : DiesHexaemeron
  distinctionDay     : DiesHexaemeron
  intermediateRegion : ParsMundi
  modeByTradition    : TraditioPatristica → ModusProductionis

def q71_a1_spec : OpusQuintaeDieiSpec where
  adornedDay         := .dies5
  distinctionDay     := .dies2
  intermediateRegion := .aquaEtAer
  modeByTradition    := canonicalHexaemeronTaxonomy.faunaProductionMode

theorem q71_a1_ornatus_medii_et_non_bijective :
    canonicalHexaemeronTaxonomy.correspondenceDistinctionToOrnatus q71_a1_spec.adornedDay =
      some q71_a1_spec.distinctionDay ∧
    canonicalHexaemeronTaxonomy.regionOfDay q71_a1_spec.adornedDay = some q71_a1_spec.intermediateRegion ∧
    q71_a1_spec.modeByTradition .augustinus = .potentialiterInVirtute ∧
    q71_a1_spec.modeByTradition .aliiSanctiPatres = .inActu ∧
    (recordOf .I_q71_a1).isNonBijective = true ∧
    (recordOf .I_q71_a1).directRespondeoTargets = [.obj 6] ∧
    allObjectionsCovered (recordOf .I_q71_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="I.q72.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OpusSextaeDiei", "UltimumCorpus", "Terra", "AnimaliaTerrestria", "Potentialiter", "InActu"]
@english_summary "In I.q72.a1, the sixth day adorns the lowest body (earth) with land animals corresponding to the third day's distinction; Augustine again posits potential production while other Saints posit actual production, with non-bijective DirectResp:OBJ_7 and PhysicalCosmology sensitivity."
-/
structure OpusSextaeDieiSpec where
  adornedDay      : DiesHexaemeron
  distinctionDay  : DiesHexaemeron
  lowestRegion    : ParsMundi
  modeByTradition : TraditioPatristica → ModusProductionis

def q72_a1_spec : OpusSextaeDieiSpec where
  adornedDay      := .dies6
  distinctionDay  := .dies3
  lowestRegion    := .terra
  modeByTradition := canonicalHexaemeronTaxonomy.faunaProductionMode

theorem q72_a1_ornatus_terrae_et_non_bijective :
    canonicalHexaemeronTaxonomy.correspondenceDistinctionToOrnatus q72_a1_spec.adornedDay =
      some q72_a1_spec.distinctionDay ∧
    canonicalHexaemeronTaxonomy.regionOfDay q72_a1_spec.adornedDay = some q72_a1_spec.lowestRegion ∧
    q72_a1_spec.modeByTradition .augustinus ≠ q72_a1_spec.modeByTradition .aliiSanctiPatres ∧
    (recordOf .I_q72_a1).isNonBijective = true ∧
    (recordOf .I_q72_a1).requiresPhysCosmology = true ∧
    (recordOf .I_q72_a1).directRespondeoTargets = [.obj 7] ∧
    allObjectionsCovered (recordOf .I_q72_a1) = true :=
  ⟨rfl, rfl, by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="I.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PerfectioPrima", "PerfectioSecunda", "IntegritasPartium", "BeatitudoSanctorum", "SeptimusDies"]
@english_summary "In I.q73.a1, perfection is twofold: first perfection is substantial integrity of the universe's parts at its founding (ascribed to the seventh day), which serves as principle and cause of second perfection, the final beatitude of the saints at the consummation of the world."
-/
structure CompletioSeptimaeDieiSpec where
  firstPerfection        : DuplexPerfectio
  secondPerfection       : DuplexPerfectio
  ascribedToSeventhDay   : DuplexPerfectio
  firstCausesSecond      : Bool

def q73_a1_spec : CompletioSeptimaeDieiSpec where
  firstPerfection      := .primaSubstantialis
  secondPerfection     := .secundaFinalis
  ascribedToSeventhDay := .primaSubstantialis
  firstCausesSecond    := true

theorem q73_a1_duplex_perfectio_septimae_diei :
    q73_a1_spec.firstPerfection ≠ q73_a1_spec.secondPerfection ∧
    q73_a1_spec.ascribedToSeventhDay = .primaSubstantialis ∧
    q73_a1_spec.firstCausesSecond = true ∧
    canonicalHexaemeronTaxonomy.regionOfDay .dies7 = none ∧
    (recordOf .I_q73_a1).requiresPhysCosmology = true ∧
    allObjectionsCovered (recordOf .I_q73_a1) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="I.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["QuiesDei", "Motus", "CessatioAbOperibus", "ImpletioDesiderii", "FruitioSui"]
@english_summary "In I.q73.a2, rest opposes movement and labor; applied spiritually to God, seventh-day rest means both ceasing to create wholly new creatures and resting from His works in Himself through self-sufficient fruition, needing no creature for His beatitude."
-/
structure QuiesDeiSpec where
  sensesOfRest         : List DuplexQuiesDei
  restsInSelfNotWorks  : Bool

def q73_a2_spec : QuiesDeiSpec where
  sensesOfRest        := [.cessatioANovisOperibus, .impletioDesideriiInSeipso]
  restsInSelfNotWorks := true

theorem q73_a2_duplex_quies_in_seipso :
    q73_a2_spec.sensesOfRest.length = 2 ∧
    q73_a2_spec.restsInSelfNotWorks = true ∧
    (recordOf .I_q73_a2).numObjections = 3 ∧
    (recordOf .I_q73_a2).isNonBijective = false ∧
    allObjectionsCovered (recordOf .I_q73_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="I.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Benedictio", "Sanctificatio", "Multiplicatio", "AdministratioCreaturae", "RequiesInDeo"]
@english_summary "In I.q73.a3, the two senses of seventh-day rest ground two fitting acts: cessation from new creation paired with providential preservation and multiplication grounds blessing, while resting in Himself grounds sanctification, since every creature's sanctification consists in resting in God."
-/
structure BenedictioSanctificatioSpec where
  pairing : DuplexQuiesDei → ActusSeptimaeDiei

def q73_a3_spec : BenedictioSanctificatioSpec where
  pairing := canonicalHexaemeronTaxonomy.seventhDayActForRest

theorem q73_a3_benedictio_et_sanctificatio :
    q73_a3_spec.pairing .cessatioANovisOperibus = .benedictioMultiplicativa ∧
    q73_a3_spec.pairing .impletioDesideriiInSeipso = .sanctificatioInDeo ∧
    q73_a3_spec.pairing .cessatioANovisOperibus ≠ q73_a3_spec.pairing .impletioDesideriiInSeipso ∧
    canonicalHexaemeronTaxonomy.modalis.conveniens
      (q73_a3_spec.pairing .impletioDesideriiInSeipso = .sanctificatioInDeo) ∧
    ¬ canonicalHexaemeronTaxonomy.modalis.necessariumAbsolute
      (q73_a3_spec.pairing .impletioDesideriiInSeipso = .sanctificatioInDeo) ∧
    allObjectionsCovered (recordOf .I_q73_a3) = true :=
  ⟨rfl, rfl, by decide, rfl, id, rfl⟩

/--
@provenance st_id="I.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SufficientiaDierum", "PrincipiumMediumFinis", "NumerusSenarius", "PartesAliquotae"]
@english_summary "In I.q74.a1, the six-day enumeration is justified both via the three cosmic regions (days 1-3 distinguishing and 4-6 adorning) and via Augustine's aliquot decomposition of the perfect number 6 (1 spiritual day + 2 corporeal days + 3 adornment days), with two QUALIFIED_SED_CONTRA resolutions."
-/
structure SufficientiaDierumSpec where
  aliquotParts      : List Nat
  threePairs        : List (DiesHexaemeron × DiesHexaemeron)
  scQualifications  : Nat
  sc1Qualifications : Nat
  sc2Qualifications : Nat

def q74_a1_spec : SufficientiaDierumSpec where
  aliquotParts      := canonicalHexaemeronTaxonomy.aliquotPartsOfSix
  threePairs        := [(.dies1, .dies4), (.dies2, .dies5), (.dies3, .dies6)]
  scQualifications  :=
    ((recordOf .I_q74_a1).resolutions.filter
      (fun r => r.disposition == .QUALIFIED_SED_CONTRA)).length
  sc1Qualifications :=
    ((recordOf .I_q74_a1).resolutions.filter
      (fun r => r.disposition == .QUALIFIED_SED_CONTRA && r.targets.contains (.sc 1))).length
  sc2Qualifications :=
    ((recordOf .I_q74_a1).resolutions.filter
      (fun r => r.disposition == .QUALIFIED_SED_CONTRA && r.targets.contains (.sc 2))).length

theorem q74_a1_senarius_et_symmetria :
    q74_a1_spec.aliquotParts.foldl (· + ·) 0 = 6 ∧
    q74_a1_spec.threePairs.length = 3 ∧
    q74_a1_spec.scQualifications = 2 ∧
    q74_a1_spec.sc1Qualifications = 1 ∧
    q74_a1_spec.sc2Qualifications = 1 ∧
    (recordOf .I_q74_a1).isNonBijective = true ∧
    (recordOf .I_q74_a1).numSedContra = 2 ∧
    allObjectionsCovered (recordOf .I_q74_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="I.q74.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["UnusDies", "CognitioAngelica", "InVerbo", "SuccessioTemporalis", "QuattuorDifferentiae"]
@english_summary "In I.q74.a2, Augustine interprets the seven days as one day of angelic knowledge in the Word ordered naturally rather than temporally, whereas other expositors read seven successive temporal days; Aquinas shows their accounts of production converge except on four temporal intervals, preserving neutrality while qualifying SC_1."
-/
structure UnusVelPluresDiesSpec where
  meaningBySchool    : TraditioPatristica → InterpretatioDiei
  residualFourPoints : List DivergentiaTemporalis

def q74_a2_spec : UnusVelPluresDiesSpec where
  meaningBySchool    := canonicalHexaemeronTaxonomy.dayMeaning
  residualFourPoints := canonicalHexaemeronTaxonomy.residualTemporalPoints

theorem q74_a2_reconciliatio_patristica :
    q74_a2_spec.meaningBySchool .augustinus = .cognitioMentisAngelicaeSimul ∧
    q74_a2_spec.meaningBySchool .aliiSanctiPatres = .successioTemporisEtProductionis ∧
    q74_a2_spec.meaningBySchool .augustinus ≠ q74_a2_spec.meaningBySchool .aliiSanctiPatres ∧
    q74_a2_spec.residualFourPoints.length = 4 ∧
    (recordOf .I_q74_a2).isNonBijective = true ∧
    allObjectionsCovered (recordOf .I_q74_a2) = true :=
  ⟨rfl, rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="I.q74.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ModiLoquendi", "PersonaFilii", "VerbumDei", "FormaArtis", "DivinumImperium"]
@english_summary "In I.q74.a3, Scriptural diction is defended across both exegetical traditions: Augustine reads the Son as principle in creation and the Word as exemplar form of art in distinction/adornment, while Basil reads 'God said' as a divine command addressed to already-created obedient elements; the article has 0 Sed Contra and DirectResp:OBJ_1."
-/
structure ModiLoquendiScripturaeSpec where
  modes           : List ModusLoquendiScripturae
  augustineModes  : List ModusLoquendiScripturae
  basilMode       : ModusLoquendiScripturae

def q74_a3_spec : ModiLoquendiScripturaeSpec where
  modes          := [.filiusUtPrincipiumInCreatione, .verbumUtFormaArtisInFormatione, .imperiumDivinumObedientiae]
  augustineModes := [.filiusUtPrincipiumInCreatione, .verbumUtFormaArtisInFormatione]
  basilMode      := .imperiumDivinumObedientiae

theorem q74_a3_modi_loquendi_et_non_bijective :
    q74_a3_spec.modes.length = 3 ∧
    q74_a3_spec.augustineModes.length = 2 ∧
    q74_a3_spec.basilMode ∉ q74_a3_spec.augustineModes ∧
    (recordOf .I_q74_a3).numSedContra = 0 ∧
    (recordOf .I_q74_a3).directRespondeoTargets = [.obj 1] ∧
    (recordOf .I_q74_a3).isNonBijective = true ∧
    allObjectionsCovered (recordOf .I_q74_a3) = true :=
  ⟨rfl, rfl, by decide, rfl, rfl, rfl, rfl⟩

/-- Physics-invariance theorem for `I_Q70_Q74_Hexaemeron`: the patristic Hexaemeron
    exegetical core across `I.q70.a3`, `I.q72.a1`, and `I.q73.a1` holds invariant for any
    `[C : PhysicalCosmology]` without collapsing `conveniens` or
    `necessariumExSuppositione` into `necessariumAbsolute`. -/
theorem hexaemeron_physics_invariant [C : PhysicalCosmology] :
    ((C.corpusCaelesteIncorruptibile ∨ ¬ C.corpusCaelesteIncorruptibile) ∧
     (C.motusOrbiumCaelestium ∨ ¬ C.motusOrbiumCaelestium) ∧
     (C.generatioAequivocaPossibilis ∨ ¬ C.generatioAequivocaPossibilis)) →
    (q70_a3_spec.excludedMode ≠ q70_a3_spec.platonicMotorMode ∧
     q70_a3_spec.distinctioInVoceOnly = true ∧
     allObjectionsCovered (recordOf .I_q70_a3) = true ∧
     q72_a1_spec.modeByTradition .augustinus ≠ q72_a1_spec.modeByTradition .aliiSanctiPatres ∧
     allObjectionsCovered (recordOf .I_q72_a1) = true ∧
     q73_a1_spec.firstPerfection ≠ q73_a1_spec.secondPerfection ∧
     q73_a1_spec.ascribedToSeventhDay = .primaSubstantialis ∧
     allObjectionsCovered (recordOf .I_q73_a1) = true ∧
     (canonicalHexaemeronTaxonomy.modalis.conveniens (diesDistinctionisCorrespondens .dies4 = some .dies1) ∧
      canonicalHexaemeronTaxonomy.modalis.necessariumExSuppositione (diesDistinctionisCorrespondens .dies4 = some .dies1) ∧
      ¬ canonicalHexaemeronTaxonomy.modalis.necessariumAbsolute (diesDistinctionisCorrespondens .dies4 = some .dies1)) ∧
     (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)) := by
  intro _
  exact ⟨by decide, rfl, rfl,
         by decide, rfl,
         by decide, rfl, rfl,
         ⟨rfl, rfl, id⟩,
         FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Explicit detachment certification under `ModernDetachedCosmology`: even when
    medieval celestial incorruptibility, orb motion, and equivocal generation fail (`False`),
    the `I.q70.a3`, `I.q72.a1`, and `I.q73.a1` exegetical core holds without modal collapse. -/
theorem hexaemeron_modern_detached_cosmology :
    ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
    ¬ @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
    ¬ @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology ∧
    (q70_a3_spec.excludedMode ≠ q70_a3_spec.platonicMotorMode ∧
     q70_a3_spec.distinctioInVoceOnly = true ∧
     allObjectionsCovered (recordOf .I_q70_a3) = true ∧
     q72_a1_spec.modeByTradition .augustinus ≠ q72_a1_spec.modeByTradition .aliiSanctiPatres ∧
     allObjectionsCovered (recordOf .I_q72_a1) = true ∧
     q73_a1_spec.firstPerfection ≠ q73_a1_spec.secondPerfection ∧
     q73_a1_spec.ascribedToSeventhDay = .primaSubstantialis ∧
     allObjectionsCovered (recordOf .I_q73_a1) = true ∧
     (canonicalHexaemeronTaxonomy.modalis.conveniens (diesDistinctionisCorrespondens .dies4 = some .dies1) ∧
      canonicalHexaemeronTaxonomy.modalis.necessariumExSuppositione (diesDistinctionisCorrespondens .dies4 = some .dies1) ∧
      ¬ canonicalHexaemeronTaxonomy.modalis.necessariumAbsolute (diesDistinctionisCorrespondens .dies4 = some .dies1)) ∧
     (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)) :=
  ⟨id, id, id, @hexaemeron_physics_invariant ModernDetachedCosmology
    ⟨Or.inr id, Or.inr id, Or.inr id⟩⟩

end FormalSumma.Structure.Tier3.I_Q70_Q74_Hexaemeron
