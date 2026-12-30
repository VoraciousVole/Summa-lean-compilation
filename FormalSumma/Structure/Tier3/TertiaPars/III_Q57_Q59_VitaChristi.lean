import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="III.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ascensio", "Conveniens", "SessioAdDexteram", "PotestasIudiciaria", "Natura", "Virtus", "Gloria", "SecundumQuid", "SecundumSe"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Tertia Pars, Questions 57-59 (III_Q57_Q59_VitaChristi, 16 articles): Christ's fitting Ascension above all corporeal heavens and spiritual creatures by His own twofold power as cause of salvation, His session at the right hand of the Father as God and as man, and His universal judiciary power acquired by grace of union and merit over all men and angels unto the future General Judgment."
-/

namespace FormalSumma.Structure.Tier3.III_Q57_Q59_VitaChristi

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`III.q57`–`III.q59`) -/

/-- The 16 authentic Summa articles in `III_Q57_Q59_VitaChristi` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusExaltationis where
  | III_q57_a1 | III_q57_a2 | III_q57_a3 | III_q57_a4 | III_q57_a5 | III_q57_a6
  | III_q58_a1 | III_q58_a2 | III_q58_a3 | III_q58_a4
  | III_q59_a1 | III_q59_a2 | III_q59_a3 | III_q59_a4 | III_q59_a5 | III_q59_a6
  deriving DecidableEq, Repr, BEq

/-- Complete enumeration of all 16 articles in `III_Q57_Q59_VitaChristi`. -/
def allArticles : List ArticulusExaltationis :=
  [ .III_q57_a1, .III_q57_a2, .III_q57_a3, .III_q57_a4, .III_q57_a5, .III_q57_a6
  , .III_q58_a1, .III_q58_a2, .III_q58_a3, .III_q58_a4
  , .III_q59_a1, .III_q59_a2, .III_q59_a3, .III_q59_a4, .III_q59_a5, .III_q59_a6
  ]

theorem allArticles_count : allArticles.length = 16 := rfl

/-- Exact `ArticleRecord` structural metadata matching `TertiaPars` and the Disputatio packet. -/
def recordOf : ArticulusExaltationis → ArticleRecord
  | .III_q57_a1 =>
      { stId := "III.q57.a1", part := .III, question := 57, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q57_a2 =>
      { stId := "III.q57.a2", part := .III, question := 57, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q57_a3 =>
      { stId := "III.q57.a3", part := .III, question := 57, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q57_a4 =>
      { stId := "III.q57.a4", part := .III, question := 57, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q57_a5 =>
      { stId := "III.q57.a5", part := .III, question := 57, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q57_a6 =>
      { stId := "III.q57.a6", part := .III, question := 57, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q58_a1 =>
      { stId := "III.q58.a1", part := .III, question := 58, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q58_a2 =>
      { stId := "III.q58.a2", part := .III, question := 58, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q58_a3 =>
      { stId := "III.q58.a3", part := .III, question := 58, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q58_a4 =>
      { stId := "III.q58.a4", part := .III, question := 58, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 1, .obj 2, .obj 3, .obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q59_a1 =>
      { stId := "III.q59.a1", part := .III, question := 59, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q59_a2 =>
      { stId := "III.q59.a2", part := .III, question := 59, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q59_a3 =>
      { stId := "III.q59.a3", part := .III, question := 59, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q59_a4 =>
      { stId := "III.q59.a4", part := .III, question := 59, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q59_a5 =>
      { stId := "III.q59.a5", part := .III, question := 59, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .DISTINGUISHED_SECUNDUM_QUID⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q59_a6 =>
      { stId := "III.q59.a6", part := .III, question := 59, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection in all 16 articles is covered by a reply resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 1 article (`III.q58.a4`) in `III_Q57_Q59_VitaChristi` has non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_1 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 1 := rfl

/-- Zero articles in `III_Q57_Q59_VitaChristi` are flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_0 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 0 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The three thematic divisions of `III.q57`–`III.q59` concerning Christ's exaltation. -/
inductive SectioExaltationis where
  | ascensioChristi
  | sessioAdDexteram
  | iudiciariaPotestas
  deriving DecidableEq, Repr

/-- Two senses of "according to" (*secundum quod*) in `ST III, q. 57, a. 2`–`a. 3`. -/
inductive SensusSecundumQuodAscensionis where
  | condicioAscendentis_NaturaHumana
  | virtusAscensionis_NaturaDivinaEtAnimaGlorificata
  deriving DecidableEq, Repr

/-- Dual mode of Christ's Ascension as cause of our salvation (`ST III, q. 57, a. 6`). -/
inductive ModusCausalitatisAscensionis where
  | exParteNostra_ElevatioMentisPerFidemSpemCaritatem
  | exParteChristi_PraeparatioViaeIntercessioEtMissioDonorum
  deriving DecidableEq, Repr

/-- Two Scriptural senses of "sitting" (*sessio*) (`ST III, q. 58, a. 1`). -/
inductive SensusSessionis where
  | quiesEtPermansioInGloriaRegia
  | potestasRegiaVelIudiciaria
  deriving DecidableEq, Repr

/-- Three theological senses of "right hand of the Father" (*dextera Patris*) (`ST III, q. 58, a. 2`–`a. 3`). -/
inductive SensusDexteraePatris where
  | gloriaEtBeatitudoPatris
  | potestasIudiciariaEtRegia
  | aequalitasMaiestatisCumPatre
  deriving DecidableEq, Repr

/-- Three requisites for passing judgment (`ST III, q. 59, a. 1`). -/
inductive RequisitumIudicii where
  | potestasCoercitiva
  | zelusRectitudinis
  | sapientiaDiscernens
  deriving DecidableEq, Repr

/-- Multiple concurring titles by which Christ's human nature holds judiciary power (`ST III, q. 59, a. 3`). -/
inductive TitulusPotestatisIudiciariae where
  | exGratiaUnionisEtCapitis
  | exMeritoPassionisEtHumilitatis
  deriving DecidableEq, Repr

/-- Twofold temporal economy of Christ's judgment (`ST III, q. 59, a. 5`). -/
inductive OrdoIudiciiChristi where
  | iudiciumInHocTemporeEtPostMortem
  | iudiciumUniversaleFuturumInConsummatione
  deriving DecidableEq, Repr

/-- Assignment of each article to its thematic section in `III.q57`–`III.q59`. -/
def sectioOf : ArticulusExaltationis → SectioExaltationis
  | .III_q57_a1 | .III_q57_a2 | .III_q57_a3 | .III_q57_a4 | .III_q57_a5 | .III_q57_a6 => .ascensioChristi
  | .III_q58_a1 | .III_q58_a2 | .III_q58_a3 | .III_q58_a4 => .sessioAdDexteram
  | .III_q59_a1 | .III_q59_a2 | .III_q59_a3 | .III_q59_a4 | .III_q59_a5 | .III_q59_a6 => .iudiciariaPotestas

/-- Exegetical/historical taxonomy structure organizing all doctrinal and structural invariants of `III_Q57_Q59_VitaChristi`. -/
structure ExaltatioChristiExegeticalTaxonomy where
  articles                      : List ArticulusExaltationis
  record                        : ArticulusExaltationis → ArticleRecord
  sectionOf                     : ArticulusExaltationis → SectioExaltationis
  allCovered                    : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                 : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                  : ∀ a, (record a).authorship = .AUTHENTIC_ST
  nonBijectiveOnlyQ58A4         : ∀ a, (record a).isNonBijective = true ↔ a = .III_q58_a4
  ascensionSenses               : List SensusSecundumQuodAscensionis
  twoAscensionSenses            : ascensionSenses.length = 2
  salvationCausalModes          : List ModusCausalitatisAscensionis
  twoSalvationCausalModes       : salvationCausalModes.length = 2
  sessionSenses                 : List SensusSessionis
  twoSessionSenses              : sessionSenses.length = 2
  rightHandSenses               : List SensusDexteraePatris
  threeRightHandSenses          : rightHandSenses.length = 3
  judgmentRequisites            : List RequisitumIudicii
  threeJudgmentRequisites       : judgmentRequisites.length = 3
  judiciaryTitles               : List TitulusPotestatisIudiciariae
  twoJudiciaryTitles            : judiciaryTitles.length = 2
  judgmentEconomies             : List OrdoIudiciiChristi
  twoJudgmentEconomies          : judgmentEconomies.length = 2
  modalis                       : OrdoModalis
  exaltationOrderContingent     : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `ExaltatioChristiExegeticalTaxonomy` grounded in `ST III, q. 57`–`q. 59`. -/
def canonicalExaltatioTaxonomy : ExaltatioChristiExegeticalTaxonomy where
  articles := allArticles
  record := recordOf
  sectionOf := sectioOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  nonBijectiveOnlyQ58A4 := by
    intro a
    cases a <;> simp [recordOf]
  ascensionSenses :=
    [ .condicioAscendentis_NaturaHumana
    , .virtusAscensionis_NaturaDivinaEtAnimaGlorificata ]
  twoAscensionSenses := rfl
  salvationCausalModes :=
    [ .exParteNostra_ElevatioMentisPerFidemSpemCaritatem
    , .exParteChristi_PraeparatioViaeIntercessioEtMissioDonorum ]
  twoSalvationCausalModes := rfl
  sessionSenses := [.quiesEtPermansioInGloriaRegia, .potestasRegiaVelIudiciaria]
  twoSessionSenses := rfl
  rightHandSenses :=
    [ .gloriaEtBeatitudoPatris
    , .potestasIudiciariaEtRegia
    , .aequalitasMaiestatisCumPatre ]
  threeRightHandSenses := rfl
  judgmentRequisites := [.potestasCoercitiva, .zelusRectitudinis, .sapientiaDiscernens]
  threeJudgmentRequisites := rfl
  judiciaryTitles := [.exGratiaUnionisEtCapitis, .exMeritoPassionisEtHumilitatis]
  twoJudiciaryTitles := rfl
  judgmentEconomies := [.iudiciumInHocTemporeEtPostMortem, .iudiciumUniversaleFuturumInConsummatione]
  twoJudgmentEconomies := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  exaltationOrderContingent := by
    refine ⟨sectioOf .III_q57_a1 = .ascensioChristi, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `III_Q57_Q59_VitaChristi` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the redemptive fittingness (`conveniens`) governing Christ's bodily Ascension (`ST III, q. 57, a. 1`),
His session at the Father's right hand (`ST III, q. 58, a. 1`), and the historical exercise of His
judiciary power (`ST III, q. 59, a. 2`–`a. 5`) does not collapse into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem exaltatio_christi_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalExaltatioTaxonomy.modalis.conveniens (sectioOf .III_q57_a1 = .ascensioChristi) ∧
     ¬ canonicalExaltatioTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q57_a1 = .ascensioChristi) ∧
     canonicalExaltatioTaxonomy.modalis.possibile (sectioOf .III_q57_a1 = .ascensioChristi)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl⟩

/--
Salvific-historical non-collapse (`ST III, q. 57, a. 1; q. 58, a. 1; q. 59, a. 3`):
from `conveniens_non_est_necessariumAbsolute`, there exists a modal frame `M` in which an exegetical
salvific disposition is genuinely fitting (`M.conveniens p`) and possible (`M.possibile p`),
without collapsing into absolute necessity (`¬ M.necessariumAbsolute p`).
-/
theorem ascensio_et_iudicium_conveniens_non_necessarium_absolute :
    ∃ (M : OrdoModalis) (p : Prop),
      M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute with ⟨M, p, hConv, hNotAbs⟩
  exact ⟨M, p, hConv, M.conv_impl_poss p hConv, hNotAbs⟩

/-! ## Per-Article Typed Definitions & Theorems (`III.q57.a1` .. `III.q59.a6`) -/

/--
@provenance st_id="III.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ascensio", "Conveniens", "LocusProportionatus", "CorpusGloriosum", "Motus", "Fides"]
@english_summary "In III.q57.a1, because place ought to be proportionate to what is placed in it, it was fitting for Christ's risen, incorruptible, and glorious body to ascend from an earthly abode of generation and corruption to heaven, preparing our way and drawing our faith, hope, and charity upward."
-/
structure AscensioConveniensSpec where
  sectionTag            : SectioExaltationis
  placeProportionate    : Bool
  gloriousBody          : Bool
  isConvenientNotAbs    : Bool

def q57_a1_spec : AscensioConveniensSpec where
  sectionTag         := sectioOf .III_q57_a1
  placeProportionate := true
  gloriousBody       := true
  isConvenientNotAbs := true

theorem q57_a1_convenientia_ascensionis :
    q57_a1_spec.sectionTag = .ascensioChristi ∧
    q57_a1_spec.placeProportionate = true ∧
    q57_a1_spec.gloriousBody = true ∧
    canonicalExaltatioTaxonomy.modalis.conveniens (q57_a1_spec.isConvenientNotAbs = true) ∧
    ¬ canonicalExaltatioTaxonomy.modalis.necessariumAbsolute (q57_a1_spec.isConvenientNotAbs = true) ∧
    (recordOf .III_q57_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q57_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl, rfl⟩

/--
@provenance st_id="III.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SecundumQuod", "NaturaHumana", "NaturaDivina", "MotusLocalis", "Virtus"]
@english_summary "In III.q57.a2, 'according to' denotes either the condition of the one ascending (whereby local ascension belongs to Christ according to His human nature, not His uncircumscribed Divine nature) or the efficient power of ascension (which belongs to His Divine nature)."
-/
structure AscensioSecundumNaturamSpec where
  conditionSense : SensusSecundumQuodAscensionis
  powerSense     : SensusSecundumQuodAscensionis
  localMotionInDivineNature : Bool

def q57_a2_spec : AscensioSecundumNaturamSpec where
  conditionSense            := .condicioAscendentis_NaturaHumana
  powerSense                := .virtusAscensionis_NaturaDivinaEtAnimaGlorificata
  localMotionInDivineNature := false

theorem q57_a2_duplex_sensus_secundum_quod :
    q57_a2_spec.conditionSense ∈ canonicalExaltatioTaxonomy.ascensionSenses ∧
    q57_a2_spec.powerSense ∈ canonicalExaltatioTaxonomy.ascensionSenses ∧
    q57_a2_spec.conditionSense ≠ q57_a2_spec.powerSense ∧
    q57_a2_spec.localMotionInDivineNature = false ∧
    (recordOf .III_q57_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q57_a2) = true :=
  ⟨by decide, by decide, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PropriaVirtus", "DuplexNatura", "Agilitas", "AnimaGlorificata", "Motus"]
@english_summary "In III.q57.a3, because Christ has a twofold nature—Divine and human—He ascended by His own power both principally by His Divine power and instrumentally by the power of His glorified soul moving His agile body, unlike Elijah or external violent elevation."
-/
structure AscensioPropriaVirtuteSpec where
  principalDivinePower      : Bool
  instrumentalGlorifiedSoul : Bool
  violentOrExternalLift     : Bool

def q57_a3_spec : AscensioPropriaVirtuteSpec where
  principalDivinePower      := true
  instrumentalGlorifiedSoul := true
  violentOrExternalLift     := false

theorem q57_a3_ascensio_propria_virtute :
    q57_a3_spec.principalDivinePower = true ∧
    q57_a3_spec.instrumentalGlorifiedSoul = true ∧
    q57_a3_spec.violentOrExternalLift = false ∧
    (recordOf .III_q57_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q57_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CaeliCorporei", "BonitasDivina", "LocusAltissimus", "Empyreum", "SecundumQuid"]
@english_summary "In III.q57.a4, the more fully a body participates in divine goodness, the higher its bodily place; because Christ's glorified body surpasses every corporeal creature in grace and glory, it ascended fittingly above all the corporeal heavens (Eph. 4:10)."
-/
structure AscensioSuperCaelosSpec where
  aboveAllCorporealHeavens : Bool
  proportionalToGoodness   : Bool
  requiresPhysCosmologyFlag : Bool

def q57_a4_spec : AscensioSuperCaelosSpec where
  aboveAllCorporealHeavens  := true
  proportionalToGoodness    := true
  requiresPhysCosmologyFlag := (recordOf .III_q57_a4).requiresPhysCosmology

theorem q57_a4_super_omnes_caelos_corporeos :
    q57_a4_spec.aboveAllCorporealHeavens = true ∧
    q57_a4_spec.proportionalToGoodness = true ∧
    q57_a4_spec.requiresPhysCosmologyFlag = false ∧
    (recordOf .III_q57_a4).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q57_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q57.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CreaturaSpiritualis", "UnioPersonaliter", "Nobilitas", "Beatitudo", "Locus"]
@english_summary "In III.q57.a5, a higher place is due to a nobler subject both corporeally and spiritually; through the grace of hypostatic union with the Godhead, Christ's body possesses a dignity surpassing every spiritual creature and thus ascended above all angels."
-/
structure AscensioSuperSpiritualesSpec where
  aboveAllSpiritualCreatures : Bool
  groundedInHypostaticUnion  : Bool

def q57_a5_spec : AscensioSuperSpiritualesSpec where
  aboveAllSpiritualCreatures := true
  groundedInHypostaticUnion  := true

theorem q57_a5_super_omnes_spirituales_creaturas :
    q57_a5_spec.aboveAllSpiritualCreatures = true ∧
    q57_a5_spec.groundedInHypostaticUnion = true ∧
    (recordOf .III_q57_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q57_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q57.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CausaSalutis", "Intercessio", "SpiritusSanctus", "Fides", "Spes", "Caritas"]
@english_summary "In III.q57.a6, Christ's Ascension causes our salvation in two ways: on our part by directing our minds upward in faith, hope, charity, and reverence; and on His part by opening the heavenly way, interceding before the Father, and bestowing spiritual gifts."
-/
structure AscensioCausaSalutisSpec where
  causalModes : List ModusCausalitatisAscensionis
  ourPartMode : ModusCausalitatisAscensionis
  christPartMode : ModusCausalitatisAscensionis

def q57_a6_spec : AscensioCausaSalutisSpec where
  causalModes    := canonicalExaltatioTaxonomy.salvationCausalModes
  ourPartMode    := .exParteNostra_ElevatioMentisPerFidemSpemCaritatem
  christPartMode := .exParteChristi_PraeparatioViaeIntercessioEtMissioDonorum

theorem q57_a6_duplex_causalitas_salutis :
    q57_a6_spec.causalModes.length = 2 ∧
    q57_a6_spec.ourPartMode ∈ q57_a6_spec.causalModes ∧
    q57_a6_spec.christPartMode ∈ q57_a6_spec.causalModes ∧
    q57_a6_spec.ourPartMode ≠ q57_a6_spec.christPartMode ∧
    allObjectionsCovered (recordOf .III_q57_a6) = true :=
  ⟨rfl, by decide, by decide, by decide, rfl⟩

/--
@provenance st_id="III.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Sessio", "DexteraPatris", "Permansio", "PotestasRegia", "IudiciariaPotestas", "Conveniens"]
@english_summary "In III.q58.a1, 'sitting' signifies both abiding rest in royal beatitude and judicial or regal authority, while 'right hand of the Father' metaphorically denotes the Father's supreme glory and goods; hence Christ is fittingly said to sit at the Father's right hand."
-/
structure SessioAdDexteramSpec where
  sectionTag         : SectioExaltationis
  sensesOfSitting    : List SensusSessionis
  literalBodilyPlace : Bool
  isConvenientNotAbs : Bool

def q58_a1_spec : SessioAdDexteramSpec where
  sectionTag         := sectioOf .III_q58_a1
  sensesOfSitting    := canonicalExaltatioTaxonomy.sessionSenses
  literalBodilyPlace := false
  isConvenientNotAbs := true

theorem q58_a1_duplex_sensus_sessionis :
    q58_a1_spec.sectionTag = .sessioAdDexteram ∧
    q58_a1_spec.sensesOfSitting.length = 2 ∧
    q58_a1_spec.literalBodilyPlace = false ∧
    canonicalExaltatioTaxonomy.modalis.conveniens (q58_a1_spec.isConvenientNotAbs = true) ∧
    ¬ canonicalExaltatioTaxonomy.modalis.necessariumAbsolute (q58_a1_spec.isConvenientNotAbs = true) ∧
    (recordOf .III_q58_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q58_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl, rfl⟩

/--
@provenance st_id="III.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NaturaDivina", "DexteraPatris", "Aequalitas", "Maiestas", "Gloria", "Beatitudo"]
@english_summary "In III.q58.a2, three things are meant by the Father's right hand—eternal glory, judiciary power, and equality of majesty with the Father; according to His Divine nature, Christ sits at the Father's right hand by natural equality of honor and power."
-/
structure SessioSecundumDivinamSpec where
  rightHandSenses : List SensusDexteraePatris
  naturalEquality : Bool

def q58_a2_spec : SessioSecundumDivinamSpec where
  rightHandSenses := canonicalExaltatioTaxonomy.rightHandSenses
  naturalEquality := true

theorem q58_a2_sessio_secundum_divinam_naturam :
    q58_a2_spec.rightHandSenses.length = 3 ∧
    .aequalitasMaiestatisCumPatre ∈ q58_a2_spec.rightHandSenses ∧
    q58_a2_spec.naturalEquality = true ∧
    (recordOf .III_q58_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q58_a2) = true :=
  ⟨rfl, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["NaturaHumana", "GratiaUnionis", "PotioraBona", "Beatitudo", "RegiaPotestas"]
@english_summary "In III.q58.a3, according to His human nature, Christ sits at the Father's right hand not by equality of divine nature, but insofar as He possesses the Father's most excellent goods of beatific glory and royal judiciary power through the grace of union and habitual grace."
-/
structure SessioSecundumHumanamSpec where
  byGraceOfUnionAndGlory : Bool
  byEqualityOfNature     : Bool

def q58_a3_spec : SessioSecundumHumanamSpec where
  byGraceOfUnionAndGlory := true
  byEqualityOfNature     := false

theorem q58_a3_sessio_secundum_humanam_naturam :
    q58_a3_spec.byGraceOfUnionAndGlory = true ∧
    q58_a3_spec.byEqualityOfNature = false ∧
    (recordOf .III_q58_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q58_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PropriumChristi", "PotioraBona", "SecundumSe", "SecundumQuid", "Sancti", "Participatio"]
@english_summary "In III.q58.a4, sitting at the Father's right hand in the full possession of divine glory and supreme judiciary dominion is proper to Christ simpliciter, whereas saints share in beatitude and delegated judgment only secundum quid by participation; this article has non-bijective many-to-many Disputatio topology (RES_4->OBJ_1..OBJ_4)."
-/
structure PropriumSessionisSpec where
  properToChristSimpliciter : Bool
  saintsParticipateSecundumQuid : Bool
  isNonBijectiveFlag        : Bool

def q58_a4_spec : PropriumSessionisSpec where
  properToChristSimpliciter     := true
  saintsParticipateSecundumQuid := true
  isNonBijectiveFlag            := (recordOf .III_q58_a4).isNonBijective

theorem q58_a4_proprium_christi_et_non_bijective :
    q58_a4_spec.properToChristSimpliciter = true ∧
    q58_a4_spec.saintsParticipateSecundumQuid = true ∧
    q58_a4_spec.isNonBijectiveFlag = true ∧
    (recordOf .III_q58_a4).numObjections = 4 ∧
    (recordOf .III_q58_a4).resolutions.length = 4 ∧
    allObjectionsCovered (recordOf .III_q58_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["IudiciariaPotestas", "PotestasCoercitiva", "ZelusRectitudinis", "Sapientia", "Verbum", "Appropriatio"]
@english_summary "In III.q59.a1, judgment requires coercive power, zeal for rectitude, and discerning wisdom; although judicial authority belongs commonly to the whole Trinity, it is specially appropriated to Christ the Son as the Wisdom and Word of the Father."
-/
structure PotestasIudiciariaAppropriataSpec where
  sectionTag : SectioExaltationis
  requisites : List RequisitumIudicii
  appropriatedToSonAsWisdom : Bool

def q59_a1_spec : PotestasIudiciariaAppropriataSpec where
  sectionTag                := sectioOf .III_q59_a1
  requisites                := canonicalExaltatioTaxonomy.judgmentRequisites
  appropriatedToSonAsWisdom := true

theorem q59_a1_triplex_requisitum_iudicii :
    q59_a1_spec.sectionTag = .iudiciariaPotestas ∧
    q59_a1_spec.requisites.length = 3 ∧
    .potestasCoercitiva ∈ q59_a1_spec.requisites ∧
    .zelusRectitudinis ∈ q59_a1_spec.requisites ∧
    .sapientiaDiscernens ∈ q59_a1_spec.requisites ∧
    q59_a1_spec.appropriatedToSonAsWisdom = true ∧
    allObjectionsCovered (recordOf .III_q59_a1) = true :=
  ⟨rfl, rfl, by decide, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q59.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Homo", "CaputEcclesiae", "Propinquitas", "FormaVisibilis", "Iudicium", "Conveniens"]
@english_summary "In III.q59.a2, judiciary power belongs to Christ also according to His human nature (Jn. 5:27) for three fitting reasons: His kinship with human beings to be judged, His headship over the Church, and so that all—both good and wicked—may behold their Judge in visible human form."
-/
structure IudiciumSecundumHumanitatemSpec where
  belongsAsMan           : Bool
  threeFittingReasons    : Nat
  visibleToAllAtJudgment : Bool

def q59_a2_spec : IudiciumSecundumHumanitatemSpec where
  belongsAsMan           := true
  threeFittingReasons    := 3
  visibleToAllAtJudgment := true

theorem q59_a2_potestas_iudiciaria_secundum_humanam :
    q59_a2_spec.belongsAsMan = true ∧
    q59_a2_spec.threeFittingReasons = 3 ∧
    q59_a2_spec.visibleToAllAtJudgment = true ∧
    canonicalExaltatioTaxonomy.modalis.conveniens (q59_a2_spec.belongsAsMan = true) ∧
    ¬ canonicalExaltatioTaxonomy.modalis.necessariumAbsolute (q59_a2_spec.belongsAsMan = true) ∧
    allObjectionsCovered (recordOf .III_q59_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q59.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Meritum", "GratiaUnionis", "Passio", "Exaltatio", "Causa"]
@english_summary "In III.q59.a3, since one and the same dignity may be due from diverse concurring causes, judiciary power belongs to Christ's humanity both from the grace of union and Headship and also by merit of His humble Passion (Phil. 2:8-9)."
-/
structure IudiciumExMeritoSpec where
  titles : List TitulusPotestatisIudiciariae
  bothUnionAndMeritConcur : Bool

def q59_a3_spec : IudiciumExMeritoSpec where
  titles                  := canonicalExaltatioTaxonomy.judiciaryTitles
  bothUnionAndMeritConcur := true

theorem q59_a3_concursus_unionis_et_meriti :
    q59_a3_spec.titles.length = 2 ∧
    .exGratiaUnionisEtCapitis ∈ q59_a3_spec.titles ∧
    .exMeritoPassionisEtHumilitatis ∈ q59_a3_spec.titles ∧
    q59_a3_spec.bothUnionAndMeritConcur = true ∧
    (recordOf .III_q59_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q59_a3) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q59.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Universalis", "OmnesHomines", "ViviEtMortui", "Iustitia", "Gubernatio"]
@english_summary "In III.q59.a4, Christ's judiciary power extends universally to all human affairs—both according to His Divine nature as universal Creator and Governor, and according to His human nature to which all judgment over living and dead, believers and unbelievers, is committed."
-/
structure IudiciumUniversaleHominumSpec where
  universalOverAllHumans : Bool
  coversLivingAndDead    : Bool
  coversBothNatures      : Bool

def q59_a4_spec : IudiciumUniversaleHominumSpec where
  universalOverAllHumans := true
  coversLivingAndDead    := true
  coversBothNatures      := true

theorem q59_a4_potestas_universalis_respectu_hominum :
    q59_a4_spec.universalOverAllHumans = true ∧
    q59_a4_spec.coversLivingAndDead = true ∧
    q59_a4_spec.coversBothNatures = true ∧
    (recordOf .III_q59_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q59_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q59.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["IudiciumFuturum", "ResMutabilis", "Consummatio", "Resurrectio", "Iustitia"]
@english_summary "In III.q59.a5, because a changeable subject cannot receive a completely final judgment prior to its consummation—and human deeds, examples, posterity, and bodily resurrection remain incomplete until the end of time—a future General Judgment remains beyond temporal and particular judgments."
-/
structure IudiciumGeneraleFuturumSpec where
  economies       : List OrdoIudiciiChristi
  temporalJudgment : OrdoIudiciiChristi
  finalJudgment    : OrdoIudiciiChristi

def q59_a5_spec : IudiciumGeneraleFuturumSpec where
  economies        := canonicalExaltatioTaxonomy.judgmentEconomies
  temporalJudgment := .iudiciumInHocTemporeEtPostMortem
  finalJudgment    := .iudiciumUniversaleFuturumInConsummatione

theorem q59_a5_necessitas_consummati_iudicii_futuri :
    q59_a5_spec.economies.length = 2 ∧
    q59_a5_spec.temporalJudgment ≠ q59_a5_spec.finalJudgment ∧
    q59_a5_spec.finalJudgment ∈ q59_a5_spec.economies ∧
    (recordOf .III_q59_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q59_a5) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q59.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Angeli", "IudiciariaPotestas", "NaturaHumana", "Ministratio", "Daemones"]
@english_summary "In III.q59.a6, angels are subject to Christ's judiciary power not only according to His Divine nature, but also according to His human nature, by reason of the supreme dignity of His hypostatic union, their ministry to His earthly life, and their final reward or condemnation."
-/
structure IudiciumAngelorumSpec where
  extendsToAngelsAsGod : Bool
  extendsToAngelsAsMan : Bool
  coversGoodAndEvilAngels : Bool

def q59_a6_spec : IudiciumAngelorumSpec where
  extendsToAngelsAsGod    := true
  extendsToAngelsAsMan    := true
  coversGoodAndEvilAngels := true

theorem q59_a6_potestas_etiam_ad_angelos :
    q59_a6_spec.extendsToAngelsAsGod = true ∧
    q59_a6_spec.extendsToAngelsAsMan = true ∧
    q59_a6_spec.coversGoodAndEvilAngels = true ∧
    (recordOf .III_q59_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q59_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

end FormalSumma.Structure.Tier3.III_Q57_Q59_VitaChristi
