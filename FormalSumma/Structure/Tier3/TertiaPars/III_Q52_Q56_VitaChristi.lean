import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.Structure.Types

/-!
@provenance st_id="III.q52.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Infernus", "Resurrectio", "CorpusGloriosum", "Argumentum", "CausaInstrumentalis", "AnimaSeparata", "SecundumQuid"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Tertia Pars, Questions 52-56 (III_Q52_Q56_VitaChristi, 24 articles): Christ's descent into hell (fittingness, Limbo of the Fathers vs. hell of the lost, totus vs. totum, temporal stay, deliverance of the holy Fathers vs. damned, unbaptized infants, and purgatory), His Resurrection (fivefold necessity, third day, order of perfect vs. imperfect resurrection, divine efficient cause), the quality of His risen body (truth, glory, integrity, scars), its manifestation (chosen witnesses, angelic witness, periodic appearances, Emmaus appearance in another shape, signs and proofs), and its exemplar and instrumental causality of bodily and spiritual resurrection."
-/

namespace FormalSumma.Structure.Tier3.III_Q52_Q56_VitaChristi

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Canonical Article Index & Disputatio Topology (`III.q52`–`III.q56`) -/

/-- The 24 authentic Summa articles in `III_Q52_Q56_VitaChristi` (`S5_EXEGETICAL_HISTORICAL`). -/
inductive ArticulusVitaeChristi where
  | III_q52_a1 | III_q52_a2 | III_q52_a3 | III_q52_a4
  | III_q52_a5 | III_q52_a6 | III_q52_a7 | III_q52_a8
  | III_q53_a1 | III_q53_a2 | III_q53_a3 | III_q53_a4
  | III_q54_a1 | III_q54_a2 | III_q54_a3 | III_q54_a4
  | III_q55_a1 | III_q55_a2 | III_q55_a3 | III_q55_a4
  | III_q55_a5 | III_q55_a6
  | III_q56_a1 | III_q56_a2
  deriving DecidableEq, Repr, BEq

/-- Complete enumeration of all 24 articles in `III_Q52_Q56_VitaChristi`. -/
def allArticles : List ArticulusVitaeChristi :=
  [ .III_q52_a1, .III_q52_a2, .III_q52_a3, .III_q52_a4
  , .III_q52_a5, .III_q52_a6, .III_q52_a7, .III_q52_a8
  , .III_q53_a1, .III_q53_a2, .III_q53_a3, .III_q53_a4
  , .III_q54_a1, .III_q54_a2, .III_q54_a3, .III_q54_a4
  , .III_q55_a1, .III_q55_a2, .III_q55_a3, .III_q55_a4
  , .III_q55_a5, .III_q55_a6
  , .III_q56_a1, .III_q56_a2
  ]

theorem allArticles_count : allArticles.length = 24 := rfl

/-- Exact `ArticleRecord` structural metadata matching `TertiaPars` and the Disputatio packet. -/
def recordOf : ArticulusVitaeChristi → ArticleRecord
  | .III_q52_a1 =>
      { stId := "III.q52.a1", part := .III, question := 52, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q52_a2 =>
      { stId := "III.q52.a2", part := .III, question := 52, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3, .obj 4, .obj 5], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 4], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q52_a3 =>
      { stId := "III.q52.a3", part := .III, question := 52, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q52_a4 =>
      { stId := "III.q52.a4", part := .III, question := 52, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q52_a5 =>
      { stId := "III.q52.a5", part := .III, question := 52, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q52_a6 =>
      { stId := "III.q52.a6", part := .III, question := 52, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q52_a7 =>
      { stId := "III.q52.a7", part := .III, question := 52, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q52_a8 =>
      { stId := "III.q52.a8", part := .III, question := 52, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q53_a1 =>
      { stId := "III.q53.a1", part := .III, question := 53, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q53_a2 =>
      { stId := "III.q53.a2", part := .III, question := 53, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q53_a3 =>
      { stId := "III.q53.a3", part := .III, question := 53, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 2], .REFUTED_PREMISE⟩, ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := [.obj 1]
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q53_a4 =>
      { stId := "III.q53.a4", part := .III, question := 53, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q54_a1 =>
      { stId := "III.q54.a1", part := .III, question := 54, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q54_a2 =>
      { stId := "III.q54.a2", part := .III, question := 54, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q54_a3 =>
      { stId := "III.q54.a3", part := .III, question := 54, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := true }
  | .III_q54_a4 =>
      { stId := "III.q54.a4", part := .III, question := 54, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q55_a1 =>
      { stId := "III.q55.a1", part := .III, question := 55, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1, .obj 2, .obj 3], .REFUTED_PREMISE⟩
          , ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  | .III_q55_a2 =>
      { stId := "III.q55.a2", part := .III, question := 55, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q55_a3 =>
      { stId := "III.q55.a3", part := .III, question := 55, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q55_a4 =>
      { stId := "III.q55.a4", part := .III, question := 55, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q55_a5 =>
      { stId := "III.q55.a5", part := .III, question := 55, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q55_a6 =>
      { stId := "III.q55.a6", part := .III, question := 55, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩
          , ⟨[.obj 5], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q56_a1 =>
      { stId := "III.q56.a1", part := .III, question := 56, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .DISTINGUISHED_SECUNDUM_QUID⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  | .III_q56_a2 =>
      { stId := "III.q56.a2", part := .III, question := 56, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ ⟨[.obj 1], .REFUTED_PREMISE⟩, ⟨[.obj 2], .REFUTED_PREMISE⟩
          , ⟨[.obj 3], .REFUTED_PREMISE⟩, ⟨[.obj 4], .REFUTED_PREMISE⟩ ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }

/-- Every objection in all 24 articles is covered by a reply or direct respondeo resolution. -/
theorem all_articles_objections_covered :
    allArticles.all (fun a => allObjectionsCovered (recordOf a)) = true := rfl

/-- Exactly 3 articles (`III.q52.a2`, `III.q53.a3`, `III.q55.a1`) have non-bijective Disputatio topology. -/
theorem non_bijective_count_eq_3 :
    (allArticles.filter (fun a => (recordOf a).isNonBijective)).length = 3 := rfl

/-- Exactly 1 article (`III.q54.a3`) is flagged for `PhysicalCosmology`. -/
theorem phys_cosmology_count_eq_1 :
    (allArticles.filter (fun a => (recordOf a).requiresPhysCosmology)).length = 1 := rfl

/-! ## Exegetical & Historical Taxonomy Types (`S5_EXEGETICAL_HISTORICAL`) -/

/-- The five thematic divisions of `III.q52`–`III.q56` concerning Christ's descent and Resurrection. -/
inductive SectioPaschalisChristi where
  | descensusAdInferos
  | resurrectioInSe
  | qualitasCorporisResurgentis
  | manifestatioResurrectionis
  | causalitasResurrectionis
  deriving DecidableEq, Repr

/-- The four receptacles of the underworld distinguished in `ST III, q. 52`. -/
inductive ReceptaculumInferni where
  | limbusPatrum
  | purgatorium
  | infernusDamnatorum
  | limbusPuerorum
  deriving DecidableEq, Repr

/-- Twofold mode of local presence in hell (`ST III, q. 52, a. 2`). -/
inductive ModusPraesentiaeInInferno where
  | perEssentiam
  | perEffectum
  deriving DecidableEq, Repr

/-- Masculine personal (`totus`) vs. neuter integral (`totum`) predication (`ST III, q. 52, a. 3`). -/
inductive PredicatioTotius where
  | totusPersona
  | totumNaturaIntegraliter
  deriving DecidableEq, Repr

/-- Five teleological grounds of Christ's Resurrection (`ST III, q. 53, a. 1`). -/
inductive RatioNecessitatisResurrectionis where
  | commendatioDivinaeIustitiae
  | instructioFidei
  | erectioSpei
  | ordinatioVitaeFidelium
  | complementumSalutis
  deriving DecidableEq, Repr

/-- Distinction between imperfect return to mortal life and perfect immortal Resurrection (`ST III, q. 53, a. 3`). -/
inductive GenusResurrectionis where
  | resurrectioImperfectaAdMortem
  | resurrectioPerfectaAdImmortalitatem
  deriving DecidableEq, Repr

/-- Dispositions of Christ's risen glorious body actually argued in `ST III, q. 54, a. 2` (*Respondeo* and *Ad 1–3*). -/
inductive QualitasCorporisGloriosi where
  | gloriosum
  | spirituale
  | clarum
  | impassibile
  deriving DecidableEq, Repr

/-- Twofold sense of "proof" (*argumentum*) and modes of manifesting the Resurrection (`ST III, q. 55, a. 5`–`a. 6`). -/
inductive ModusManifestationisResurrectionis where
  | testimoniumAngelorumEtScripturae
  | signaSensibiliaCorporisEtCicatricum
  deriving DecidableEq, Repr

/-- Twofold causality of Christ's Resurrection in bodies and souls (`ST III, q. 56, a. 1`–`a. 2`). -/
inductive ModusCausalitatisResurrectionis where
  | causaExemplaris
  | causaEfficiensInstrumentalis
  deriving DecidableEq, Repr

/-- Assignment of each article to its thematic section in `III.q52`–`III.q56`. -/
def sectioOf : ArticulusVitaeChristi → SectioPaschalisChristi
  | .III_q52_a1 | .III_q52_a2 | .III_q52_a3 | .III_q52_a4
  | .III_q52_a5 | .III_q52_a6 | .III_q52_a7 | .III_q52_a8 => .descensusAdInferos
  | .III_q53_a1 | .III_q53_a2 | .III_q53_a3 | .III_q53_a4 => .resurrectioInSe
  | .III_q54_a1 | .III_q54_a2 | .III_q54_a3 | .III_q54_a4 => .qualitasCorporisResurgentis
  | .III_q55_a1 | .III_q55_a2 | .III_q55_a3 | .III_q55_a4
  | .III_q55_a5 | .III_q55_a6 => .manifestatioResurrectionis
  | .III_q56_a1 | .III_q56_a2 => .causalitasResurrectionis

/-- Exegetical/historical taxonomy structure organizing all doctrinal and structural invariants of `III_Q52_Q56_VitaChristi`. -/
structure PaschaEtResurrectioTaxonomy where
  articles                      : List ArticulusVitaeChristi
  record                        : ArticulusVitaeChristi → ArticleRecord
  sectionOf                     : ArticulusVitaeChristi → SectioPaschalisChristi
  allCovered                    : articles.all (fun a => allObjectionsCovered (record a)) = true
  allRegisterS5                 : ∀ a, (record a).register = .S5_EXEGETICAL_HISTORICAL
  allAuthentic                  : ∀ a, (record a).authorship = .AUTHENTIC_ST
  nonBijectiveExactSet          : ∀ a, (record a).isNonBijective = true ↔
                                    (a = .III_q52_a2 ∨ a = .III_q53_a3 ∨ a = .III_q55_a1)
  physCosmologyOnlyQ54A3        : ∀ a, (record a).requiresPhysCosmology = true ↔ a = .III_q54_a3
  hellPresence                  : ReceptaculumInferni → List ModusPraesentiaeInInferno
  essentialPresenceOnlyLimbo    : hellPresence .limbusPatrum = [.perEssentiam, .perEffectum]
  effectualPresenceInOthers     : hellPresence .infernusDamnatorum = [.perEffectum] ∧
                                  hellPresence .purgatorium = [.perEffectum] ∧
                                  hellPresence .limbusPuerorum = [.perEffectum]
  deliveranceByDescent          : ReceptaculumInferni → Bool
  holyFathersDeliveredOnly      : deliveranceByDescent .limbusPatrum = true ∧
                                  deliveranceByDescent .infernusDamnatorum = false ∧
                                  deliveranceByDescent .limbusPuerorum = false ∧
                                  deliveranceByDescent .purgatorium = false
  resurrectionNecessities       : List RatioNecessitatisResurrectionis
  fiveNecessityReasons          : resurrectionNecessities.length = 5
  risenQualities                : List QualitasCorporisGloriosi
  fourRisenQualities            : risenQualities.length = 4
  manifestationModes            : List ModusManifestationisResurrectionis
  twoManifestationModes         : manifestationModes.length = 2
  causalityModes                : List ModusCausalitatisResurrectionis
  twoCausalityModes             : causalityModes.length = 2
  modalis                       : OrdoModalis
  paschalOrderContingent        : ∃ p : Prop, modalis.conveniens p ∧ ¬ modalis.necessariumAbsolute p

/-- Canonical instantiation of `PaschaEtResurrectioTaxonomy` grounded in `ST III, q. 52`–`q. 56`. -/
def canonicalPaschaTaxonomy : PaschaEtResurrectioTaxonomy where
  articles := allArticles
  record := recordOf
  sectionOf := sectioOf
  allCovered := all_articles_objections_covered
  allRegisterS5 := fun a => by cases a <;> rfl
  allAuthentic := fun a => by cases a <;> rfl
  nonBijectiveExactSet := by
    intro a
    cases a <;> simp [recordOf]
  physCosmologyOnlyQ54A3 := by
    intro a
    cases a <;> simp [recordOf]
  hellPresence := fun
    | .limbusPatrum       => [.perEssentiam, .perEffectum]
    | .purgatorium        => [.perEffectum]
    | .infernusDamnatorum => [.perEffectum]
    | .limbusPuerorum     => [.perEffectum]
  essentialPresenceOnlyLimbo := rfl
  effectualPresenceInOthers := ⟨rfl, rfl, rfl⟩
  deliveranceByDescent := fun
    | .limbusPatrum       => true
    | .purgatorium        => false
    | .infernusDamnatorum => false
    | .limbusPuerorum     => false
  holyFathersDeliveredOnly := ⟨rfl, rfl, rfl, rfl⟩
  resurrectionNecessities :=
    [ .commendatioDivinaeIustitiae
    , .instructioFidei
    , .erectioSpei
    , .ordinatioVitaeFidelium
    , .complementumSalutis ]
  fiveNecessityReasons := rfl
  risenQualities := [.gloriosum, .spirituale, .clarum, .impassibile]
  fourRisenQualities := rfl
  manifestationModes :=
    [ .testimoniumAngelorumEtScripturae
    , .signaSensibiliaCorporisEtCicatricum ]
  twoManifestationModes := rfl
  causalityModes := [.causaExemplaris, .causaEfficiensInstrumentalis]
  twoCausalityModes := rfl
  modalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun P => P
    conveniens                := fun P => P
    possibile                 := fun P => P
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  paschalOrderContingent := by
    refine ⟨sectioOf .III_q52_a1 = .descensusAdInferos, rfl, id⟩

/-! ## Non-Collapse Modal Theorems (`conveniens` vs `necessariumAbsolute`) -/

/--
Modal non-collapse grounded in `III_Q52_Q56_VitaChristi` via `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`:
the salvific fittingness (`conveniens`) of Christ's descent into hell, His third-day Resurrection, retaining His scars,
and selective manifestation to chosen witnesses never collapses into absolute metaphysical necessity (`necessariumAbsolute`).
-/
theorem pascha_conveniens_non_est_necessariumAbsolute :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (canonicalPaschaTaxonomy.modalis.conveniens (sectioOf .III_q52_a1 = .descensusAdInferos) ∧
     ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q52_a1 = .descensusAdInferos) ∧
     canonicalPaschaTaxonomy.modalis.possibile (sectioOf .III_q52_a1 = .descensusAdInferos)) := by
  refine ⟨FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute, ?_⟩
  exact ⟨rfl, id, rfl⟩

/--
Suppositional necessity of the Resurrection (`III.q53.a1`) and fittingness of the third day (`III.q53.a2`)
imply possibility (`possibile`) without collapsing into `necessariumAbsolute`.
-/
theorem resurrectio_ex_suppositione_non_est_necessariumAbsolute :
    canonicalPaschaTaxonomy.modalis.necessariumExSuppositione
      (canonicalPaschaTaxonomy.resurrectionNecessities.length = 5) ∧
    canonicalPaschaTaxonomy.modalis.possibile
      (canonicalPaschaTaxonomy.resurrectionNecessities.length = 5) ∧
    ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute
      (canonicalPaschaTaxonomy.resurrectionNecessities.length = 5) :=
  ⟨rfl, canonicalPaschaTaxonomy.modalis.supp_impl_poss _ rfl, id⟩

/-! ## Article-by-Article Bilingual Formalization (All 24 Articles) -/

/--
@provenance st_id="III.q52.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Infernus", "PoenaPeccati", "PassioChristi", "AnimaSeparata"]
@english_summary "In III.q52.a1, it was fitting (conveniens) for Christ to descend into hell to bear the whole penalty of sin, deliver His detained friends after conquering the devil through the Passion, and manifest His power to those beneath the earth."
-/
structure DescensusConveniensSpec where
  boreFullPenalty       : Bool
  deliveredFriends      : Bool
  manifestedPowerBelow  : Bool

def q52_a1_spec : DescensusConveniensSpec where
  boreFullPenalty      := true
  deliveredFriends     := true
  manifestedPowerBelow := true

theorem q52_a1_descensus_conveniens :
    q52_a1_spec.boreFullPenalty = true ∧
    q52_a1_spec.deliveredFriends = true ∧
    q52_a1_spec.manifestedPowerBelow = true ∧
    canonicalPaschaTaxonomy.modalis.conveniens (sectioOf .III_q52_a1 = .descensusAdInferos) ∧
    ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute (sectioOf .III_q52_a1 = .descensusAdInferos) ∧
    allObjectionsCovered (recordOf .III_q52_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q52.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["InfernusDamnatorum", "LimbusPatrum", "PerEssentiam", "PerEffectum", "SecundumQuid"]
@english_summary "In III.q52.a2, Christ descended by His essence (secundum essentiam) only into the hell of the just (Limbo of the Fathers), whereas He descended into all parts of hell (including the hell of the lost) by His effect (secundum effectum); this article is non-bijective (RES_1 targets OBJ_1..OBJ_5)."
-/
structure LocusDescensusSpec where
  inLimboModes   : List ModusPraesentiaeInInferno
  inDamnedModes  : List ModusPraesentiaeInInferno

def q52_a2_spec : LocusDescensusSpec where
  inLimboModes  := canonicalPaschaTaxonomy.hellPresence .limbusPatrum
  inDamnedModes := canonicalPaschaTaxonomy.hellPresence .infernusDamnatorum

theorem q52_a2_essentia_vs_effectus_et_non_bijective :
    .perEssentiam ∈ q52_a2_spec.inLimboModes ∧
    .perEssentiam ∉ q52_a2_spec.inDamnedModes ∧
    .perEffectum ∈ q52_a2_spec.inDamnedModes ∧
    (recordOf .III_q52_a2).isNonBijective = true ∧
    (recordOf .III_q52_a2).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q52_a2) = true :=
  ⟨by decide, by decide, by decide, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q52.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Persona", "Hypostasis", "Totus", "Totum", "UnioHypostatica", "AnimaSeparata"]
@english_summary "In III.q52.a3, the whole Christ (totus, signifying the Person of the Son hypostatically united to the separated soul) was in hell, even though not the whole of Christ (totum, signifying all parts of human nature) was there since His body lay in the tomb."
-/
structure TotusChristusInInfernoSpec where
  wholePersonInHell     : Bool
  wholeNaturePartsInHell : Bool
  predicationMode       : PredicatioTotius

def q52_a3_spec : TotusChristusInInfernoSpec where
  wholePersonInHell      := true
  wholeNaturePartsInHell := false
  predicationMode        := .totusPersona

theorem q52_a3_totus_sed_non_totum :
    q52_a3_spec.wholePersonInHell = true ∧
    q52_a3_spec.wholeNaturePartsInHell = false ∧
    q52_a3_spec.predicationMode = .totusPersona ∧
    (recordOf .III_q52_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q52_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q52.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MoraInInferno", "Sepultura", "Triduum", "Resurrectio"]
@english_summary "In III.q52.a4, just as Christ willed His body to remain in the tomb until the third day to prove the truth of His death, His soul remained in hell until His body rose again at the Resurrection."
-/
structure MoraInInfernoSpec where
  soulStayedUntilResurrection : Bool
  matchedBodyDurationInTomb   : Bool

def q52_a4_spec : MoraInInfernoSpec where
  soulStayedUntilResurrection := true
  matchedBodyDurationInTomb   := true

theorem q52_a4_mora_usque_ad_resurrectionem :
    q52_a4_spec.soulStayedUntilResurrection = true ∧
    q52_a4_spec.matchedBodyDurationInTomb = true ∧
    (recordOf .III_q52_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q52_a4) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q52.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["SanctiPatres", "LimbusPatrum", "ReatusPeccatiOriginalis", "PassioChristi", "Beatitudo"]
@english_summary "In III.q52.a5, Christ descending into hell in virtue of His Passion removed the debt of original sin by which the holy Fathers were detained and delivered them into the blessedness of seeing God."
-/
structure LiberatioSanctorumPatrumSpec where
  targetReceptacle : ReceptaculumInferni
  delivered        : Bool

def q52_a5_spec : LiberatioSanctorumPatrumSpec where
  targetReceptacle := .limbusPatrum
  delivered        := canonicalPaschaTaxonomy.deliveranceByDescent .limbusPatrum

theorem q52_a5_sancti_patres_liberati :
    q52_a5_spec.targetReceptacle = .limbusPatrum ∧
    q52_a5_spec.delivered = true ∧
    (recordOf .III_q52_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q52_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q52.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Damnati", "Fides", "Caritas", "PassioChristi", "Gratia"]
@english_summary "In III.q52.a6, Christ did not deliver the damned from the hell of the lost, because His Passion works through faith and charity, which those who died in mortal sin wholly lacked."
-/
structure DamnatiNonLiberatiSpec where
  targetReceptacle : ReceptaculumInferni
  delivered        : Bool
  lackedFaithCharity : Bool

def q52_a6_spec : DamnatiNonLiberatiSpec where
  targetReceptacle   := .infernusDamnatorum
  delivered          := canonicalPaschaTaxonomy.deliveranceByDescent .infernusDamnatorum
  lackedFaithCharity := true

theorem q52_a6_damnati_non_liberati :
    q52_a6_spec.targetReceptacle = .infernusDamnatorum ∧
    q52_a6_spec.delivered = false ∧
    q52_a6_spec.lackedFaithCharity = true ∧
    (recordOf .III_q52_a6).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q52_a6) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q52.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Pueri", "PeccatumOriginale", "Fides", "Sacramentum", "SecundumQuid"]
@english_summary "In III.q52.a7, children who died solely in original sin were not delivered by Christ's descent into hell, because they possessed neither actual faith nor the sacramental remedy uniting them to Christ's Passion."
-/
structure PueriInOriginaliSpec where
  targetReceptacle : ReceptaculumInferni
  delivered        : Bool
  hadFaithOrSacrament : Bool

def q52_a7_spec : PueriInOriginaliSpec where
  targetReceptacle    := .limbusPuerorum
  delivered           := canonicalPaschaTaxonomy.deliveranceByDescent .limbusPuerorum
  hadFaithOrSacrament := false

theorem q52_a7_pueri_non_liberati :
    q52_a7_spec.targetReceptacle = .limbusPuerorum ∧
    q52_a7_spec.delivered = false ∧
    q52_a7_spec.hadFaithOrSacrament = false ∧
    (recordOf .III_q52_a7).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q52_a7) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q52.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Purgatorium", "ReatusPoenae", "Gratia", "PassioChristi"]
@english_summary "In III.q52.a8, Christ's descent did not by its general power empty purgatory of all souls, because souls in purgatory still owe a temporal debt of punishment for personal sins even though they possess grace."
-/
structure PurgatoriumInDescensuSpec where
  targetReceptacle       : ReceptaculumInferni
  generalDeliverance     : Bool
  temporalDebtRemained   : Bool

def q52_a8_spec : PurgatoriumInDescensuSpec where
  targetReceptacle     := .purgatorium
  generalDeliverance   := canonicalPaschaTaxonomy.deliveranceByDescent .purgatorium
  temporalDebtRemained := true

theorem q52_a8_purgatorium_non_generaliter_liberatum :
    q52_a8_spec.targetReceptacle = .purgatorium ∧
    q52_a8_spec.generalDeliverance = false ∧
    q52_a8_spec.temporalDebtRemained = true ∧
    (recordOf .III_q52_a8).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q52_a8) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q53.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Resurrectio", "NecessariumExSuppositione", "Conveniens", "Iustitia", "Fides", "Spes"]
@english_summary "In III.q53.a1, it was necessary ex suppositione (fitting and teleologically required) for Christ to rise again for five reasons: commending divine justice, instructing faith, raising hope, ordering Christian life, and completing our salvation."
-/
structure NecessitasResurrectionisSpec where
  fiveReasons : List RatioNecessitatisResurrectionis

def q53_a1_spec : NecessitasResurrectionisSpec where
  fiveReasons := canonicalPaschaTaxonomy.resurrectionNecessities

theorem q53_a1_quinque_rationes_resurrectionis :
    q53_a1_spec.fiveReasons.length = 5 ∧
    .complementumSalutis ∈ q53_a1_spec.fiveReasons ∧
    canonicalPaschaTaxonomy.modalis.necessariumExSuppositione (q53_a1_spec.fiveReasons.length = 5) ∧
    ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute (q53_a1_spec.fiveReasons.length = 5) ∧
    allObjectionsCovered (recordOf .III_q53_a1) = true :=
  ⟨rfl, by decide, rfl, id, rfl⟩

/--
@provenance st_id="III.q53.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["TertiaDies", "Conveniens", "VeritasMortis", "Resurrectio"]
@english_summary "In III.q53.a2, it was fitting (conveniens) for Christ to rise on the third day: neither immediately (which would obscure the truth of His death) nor delayed to the general resurrection (which would weaken faith), counted by synecdoche across Friday, Saturday, and Sunday."
-/
structure TertiaDiesResurrectionisSpec where
  thirdDayBySynecdoche : Bool
  provedTruthOfDeath   : Bool
  avoidedDelayWeakening : Bool

def q53_a2_spec : TertiaDiesResurrectionisSpec where
  thirdDayBySynecdoche  := true
  provedTruthOfDeath    := true
  avoidedDelayWeakening := true

theorem q53_a2_tertia_dies_conveniens :
    q53_a2_spec.thirdDayBySynecdoche = true ∧
    q53_a2_spec.provedTruthOfDeath = true ∧
    q53_a2_spec.avoidedDelayWeakening = true ∧
    canonicalPaschaTaxonomy.modalis.conveniens (q53_a2_spec.thirdDayBySynecdoche = true) ∧
    ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute (q53_a2_spec.thirdDayBySynecdoche = true) ∧
    allObjectionsCovered (recordOf .III_q53_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q53.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["PrimogenitusMortuorum", "ResurrectioPerfecta", "ResurrectioImperfecta", "Immortalitas"]
@english_summary "In III.q53.a3, Christ was the first to rise with a perfect resurrection to immortal life never to die again, whereas earlier raised persons (like Lazarus) experienced only an imperfect resurrection returning to mortal life; this article is non-bijective with DirectResp:OBJ_1."
-/
structure OrdoResurrectionisSpec where
  christResurrectionType  : GenusResurrectionis
  priorMiraclesType       : GenusResurrectionis

def q53_a3_spec : OrdoResurrectionisSpec where
  christResurrectionType := .resurrectioPerfectaAdImmortalitatem
  priorMiraclesType      := .resurrectioImperfectaAdMortem

theorem q53_a3_primus_resurrectione_perfecta_et_non_bijective :
    q53_a3_spec.christResurrectionType ≠ q53_a3_spec.priorMiraclesType ∧
    q53_a3_spec.christResurrectionType = .resurrectioPerfectaAdImmortalitatem ∧
    (recordOf .III_q53_a3).isNonBijective = true ∧
    (recordOf .III_q53_a3).directRespondeoTargets = [.obj 1] ∧
    allObjectionsCovered (recordOf .III_q53_a3) = true :=
  ⟨by decide, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q53.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VirtusDivina", "UnioHypostatica", "CausaResurrectionis", "AnimaSeparata"]
@english_summary "In III.q53.a4, because the Word's divinity remained hypostatically united to both Christ's soul and His body in death, Christ was the efficient cause of His own Resurrection by His divine power, not by human soul or body alone."
-/
structure CausaPropriaeResurrectionisSpec where
  divinityUnitedToBodyAndSoul : Bool
  raisedByOwnDivinePower      : Bool
  raisedByHumanSoulAlone      : Bool

def q53_a4_spec : CausaPropriaeResurrectionisSpec where
  divinityUnitedToBodyAndSoul := true
  raisedByOwnDivinePower      := true
  raisedByHumanSoulAlone      := false

theorem q53_a4_causa_sui_resurrectionis_per_divinitatem :
    q53_a4_spec.divinityUnitedToBodyAndSoul = true ∧
    q53_a4_spec.raisedByOwnDivinePower = true ∧
    q53_a4_spec.raisedByHumanSoulAlone = false ∧
    (recordOf .III_q53_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q53_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["VerumCorpus", "CaroEtOssa", "Resurrectio", "NaturaHumana"]
@english_summary "In III.q54.a1, after His Resurrection Christ had a true human body of flesh and bones (not an imaginary or aerial apparition), because resurrection restores the very body that fell in death."
-/
structure VerumCorpusResurgensSpec where
  trueFleshAndBones : Bool
  aerialApparition  : Bool

def q54_a1_spec : VerumCorpusResurgensSpec where
  trueFleshAndBones := true
  aerialApparition  := false

theorem q54_a1_verum_corpus_post_resurrectionem :
    q54_a1_spec.trueFleshAndBones = true ∧
    q54_a1_spec.aerialApparition = false ∧
    (recordOf .III_q54_a1).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q54_a1) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q54.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusGloriosum", "CorpusSpirituale", "Claritas", "Impassibilitas", "Dispensatio"]
@english_summary "In III.q54.a2, Christ's body rose glorious (gloriosum, spirituale, clarum, impassibile) because His Resurrection is the exemplar of ours, was merited by His Passion, and overflows from His beatified soul, with outward clarity dispensationally veiled to human eyes (without enumerating the four dotes or agilitas)."
-/
structure CorpusGloriosumSpec where
  exemplarOurResurrection       : Bool
  meritedByPassion              : Bool
  overflowFromBeatifiedSoul     : Bool
  clarityVeiledByDispensation   : Bool
  risenQualities                : List QualitasCorporisGloriosi

def q54_a2_spec : CorpusGloriosumSpec where
  exemplarOurResurrection     := true
  meritedByPassion            := true
  overflowFromBeatifiedSoul   := true
  clarityVeiledByDispensation := true
  risenQualities              := canonicalPaschaTaxonomy.risenQualities

theorem q54_a2_corpus_gloriosum_respondeo :
    q54_a2_spec.exemplarOurResurrection = true ∧
    q54_a2_spec.meritedByPassion = true ∧
    q54_a2_spec.overflowFromBeatifiedSoul = true ∧
    q54_a2_spec.clarityVeiledByDispensation = true ∧
    .gloriosum ∈ q54_a2_spec.risenQualities ∧
    .spirituale ∈ q54_a2_spec.risenQualities ∧
    .clarum ∈ q54_a2_spec.risenQualities ∧
    .impassibile ∈ q54_a2_spec.risenQualities ∧
    (recordOf .III_q54_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q54_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, by decide, by decide, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["IntegritasCorporis", "Sanguis", "CorpusGloriosum", "NaturaHumana"]
@english_summary "In III.q54.a3 (flagged for PhysicalCosmology), Christ's body rose again wholly entire in all parts belonging to the perfection of human nature, including all His shed blood reunited and glorified."
-/
structure IntegritasCorporisSpec where
  allNaturalPartsEntire : Bool
  shedBloodReunited     : Bool

def q54_a3_spec : IntegritasCorporisSpec where
  allNaturalPartsEntire := true
  shedBloodReunited     := true

theorem q54_a3_integritas_corporis_et_phys_flag :
    q54_a3_spec.allNaturalPartsEntire = true ∧
    q54_a3_spec.shedBloodReunited = true ∧
    (recordOf .III_q54_a3).requiresPhysCosmology = true ∧
    (recordOf .III_q54_a3).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q54_a3) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Christological bodily-integrity core of `III.q54.a3`, parameterized over any `PhysicalCosmology`
instance so the *quatuor humores* medical premise (`C.elementaQuattuorLocusNat` in *Ad 3*) is isolated. -/
def Q54_A3_IntegritasCore (_C : PhysicalCosmology) : Prop :=
  q54_a3_spec.allNaturalPartsEntire = true ∧
  q54_a3_spec.shedBloodReunited = true ∧
  (recordOf .III_q54_a3).requiresPhysCosmology = true

/-- Parametric invariance theorem for `III.q54.a3`: Christ's bodily integrity holds under every
`PhysicalCosmology`, detaching the 13th-century humoral/elemental physiology (`C.elementaQuattuorLocusNat`). -/
theorem q54_a3_integritas_cosmology_invariant [C : PhysicalCosmology] :
    Q54_A3_IntegritasCore C ∧
    (C.elementaQuattuorLocusNat → Q54_A3_IntegritasCore C) :=
  ⟨⟨rfl, rfl, rfl⟩, fun _ => ⟨rfl, rfl, rfl⟩⟩

/-- Explicit detachment contrast certifying that `III.q54.a3`'s theological core holds under
`ModernDetachedCosmology` even though `elementaQuattuorLocusNat` fails there. -/
theorem q54_a3_cosmology_detachment :
    Q54_A3_IntegritasCore ModernDetachedCosmology ∧
    @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
    ¬ @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology :=
  ⟨⟨rfl, rfl, rfl⟩, trivial, id⟩

/--
@provenance st_id="III.q54.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Cicatrices", "Conveniens", "TropaeaVictoriae", "Testimonium", "Iudicium"]
@english_summary "In III.q54.a4, it was fitting (conveniens) for Christ's glorified body to retain the scars of His wounds not from defect but as trophies of victory, to confirm faith, intercede with the Father, and witness at the judgment."
-/
structure CicatricesCorporisSpec where
  retainedScars      : Bool
  signOfImpotence    : Bool
  trophyOfVictory    : Bool

def q54_a4_spec : CicatricesCorporisSpec where
  retainedScars   := true
  signOfImpotence := false
  trophyOfVictory := true

theorem q54_a4_cicatrices_convenientes :
    q54_a4_spec.retainedScars = true ∧
    q54_a4_spec.signOfImpotence = false ∧
    q54_a4_spec.trophyOfVictory = true ∧
    canonicalPaschaTaxonomy.modalis.conveniens (q54_a4_spec.retainedScars = true) ∧
    ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute (q54_a4_spec.retainedScars = true) ∧
    allObjectionsCovered (recordOf .III_q54_a4) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Manifestatio", "TestesPraeordinati", "Fides", "Conveniens"]
@english_summary "In III.q55.a1, Christ's Resurrection was fittingly manifested not to all indiscriminately, but to preordained witnesses so that faith might preserve its merit through apostolic preaching; this article is non-bijective (RES_1 targets OBJ_1..OBJ_3)."
-/
structure ManifestatioElectisSpec where
  manifestedToAllDirectly : Bool
  manifestedToChosenWitnesses : Bool

def q55_a1_spec : ManifestatioElectisSpec where
  manifestedToAllDirectly     := false
  manifestedToChosenWitnesses := true

theorem q55_a1_testibus_praeordinatis_et_non_bijective :
    q55_a1_spec.manifestedToAllDirectly = false ∧
    q55_a1_spec.manifestedToChosenWitnesses = true ∧
    (recordOf .III_q55_a1).isNonBijective = true ∧
    canonicalPaschaTaxonomy.modalis.conveniens (q55_a1_spec.manifestedToChosenWitnesses = true) ∧
    ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute (q55_a1_spec.manifestedToChosenWitnesses = true) ∧
    allObjectionsCovered (recordOf .III_q55_a1) = true :=
  ⟨rfl, rfl, rfl, rfl, id, rfl⟩

/--
@provenance st_id="III.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["OrdoDivinus", "Conveniens", "Angeli", "Testimonium", "Fides"]
@english_summary "In III.q55.a2, it was not fitting for the disciples to behold the act of rising itself; rather, the Resurrection in fieri was witnessed by angels and afterwards demonstrated to the disciples by seeing Christ alive."
-/
structure VisioIpsiusResurrectionisSpec where
  disciplesSawActInFieri : Bool
  angelsAnnouncedAct     : Bool
  disciplesSawLivingLord : Bool

def q55_a2_spec : VisioIpsiusResurrectionisSpec where
  disciplesSawActInFieri := false
  angelsAnnouncedAct     := true
  disciplesSawLivingLord := true

theorem q55_a2_non_videntibus_resurrexit :
    q55_a2_spec.disciplesSawActInFieri = false ∧
    q55_a2_spec.angelsAnnouncedAct = true ∧
    q55_a2_spec.disciplesSawLivingLord = true ∧
    (recordOf .III_q55_a2).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q55_a2) = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q55.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conversatio", "VitaGloriosa", "VeritasResurrectionis", "Apparitio"]
@english_summary "In III.q55.a3, Christ did not live continuously with His disciples after rising lest He obscure His passage to immortal glorious life, yet He appeared repeatedly and ate with them to manifest the truth of His Resurrection."
-/
structure ConversatioPostResurrectionemSpec where
  continuousMortalCohabitation : Bool
  periodicManifestations       : Bool

def q55_a3_spec : ConversatioPostResurrectionemSpec where
  continuousMortalCohabitation := false
  periodicManifestations       := true

theorem q55_a3_non_continue_conversatus :
    q55_a3_spec.continuousMortalCohabitation = false ∧
    q55_a3_spec.periodicManifestations = true ∧
    (recordOf .III_q55_a3).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q55_a3) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q55.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["AliaEffigies", "Conveniens", "OculiTenebantur", "Fides"]
@english_summary "In III.q55.a4, it was fitting for Christ to appear to the disciples in another shape (as on the road to Emmaus), not by changing His bodily substance but by holding their eyes to signify their wavering faith until recognition in the breaking of bread."
-/
structure AliaEffigiesSpec where
  bodilySubstanceChanged : Bool
  sensoryAppearanceAdapted : Bool

def q55_a4_spec : AliaEffigiesSpec where
  bodilySubstanceChanged   := false
  sensoryAppearanceAdapted := true

theorem q55_a4_in_alia_effigie_conveniens :
    q55_a4_spec.bodilySubstanceChanged = false ∧
    q55_a4_spec.sensoryAppearanceAdapted = true ∧
    canonicalPaschaTaxonomy.modalis.conveniens (q55_a4_spec.sensoryAppearanceAdapted = true) ∧
    ¬ canonicalPaschaTaxonomy.modalis.necessariumAbsolute (q55_a4_spec.sensoryAppearanceAdapted = true) ∧
    (recordOf .III_q55_a4).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q55_a4) = true :=
  ⟨rfl, rfl, rfl, id, rfl, rfl⟩

/--
@provenance st_id="III.q55.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Argumentum", "SignumSensibile", "Fides", "Ratio"]
@english_summary "In III.q55.a5, distinguishing syllogistic demonstration (which cannot compel faith) from sensible and scriptural signs (argumenta), Christ fittingly demonstrated His Resurrection by signs confirming the reality of His risen life."
-/
structure ArgumentaResurrectionisSpec where
  syllogisticCoercionOfFaith : Bool
  demonstrationBySigns       : Bool

def q55_a5_spec : ArgumentaResurrectionisSpec where
  syllogisticCoercionOfFaith := false
  demonstrationBySigns       := true

theorem q55_a5_argumenta_ut_signa :
    q55_a5_spec.syllogisticCoercionOfFaith = false ∧
    q55_a5_spec.demonstrationBySigns = true ∧
    (recordOf .III_q55_a5).numObjections = 3 ∧
    allObjectionsCovered (recordOf .III_q55_a5) = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/--
@provenance st_id="III.q55.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Testimonium", "Signa", "Cicatrices", "VerumCorpus", "CorpusGloriosum"]
@english_summary "In III.q55.a6, Christ's proofs sufficiently manifested His Resurrection both by testimony (angels and Scripture) and by sensible signs showing a true body (touch, eating), the same numerical body (scars), and a glorious divine body (closed doors, vanishing)."
-/
structure SufficientiaArgumentorumSpec where
  modesUsed : List ModusManifestationisResurrectionis

def q55_a6_spec : SufficientiaArgumentorumSpec where
  modesUsed := canonicalPaschaTaxonomy.manifestationModes

theorem q55_a6_sufficientia_argumentorum :
    q55_a6_spec.modesUsed.length = 2 ∧
    .testimoniumAngelorumEtScripturae ∈ q55_a6_spec.modesUsed ∧
    .signaSensibiliaCorporisEtCicatricum ∈ q55_a6_spec.modesUsed ∧
    (recordOf .III_q55_a6).numObjections = 5 ∧
    allObjectionsCovered (recordOf .III_q55_a6) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q56.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CausaExemplaris", "CausaEfficiensInstrumentalis", "ResurrectioCorporum", "VirtusDivina"]
@english_summary "In III.q56.a1, as first in the order of resurrection, Christ's Resurrection is both the exemplar cause and (through the hypostatically united divinity) the instrumental efficient cause of the resurrection of our bodies."
-/
structure CausaResurrectionisCorporumSpec where
  causalModes : List ModusCausalitatisResurrectionis

def q56_a1_spec : CausaResurrectionisCorporumSpec where
  causalModes := canonicalPaschaTaxonomy.causalityModes

theorem q56_a1_causa_resurrectionis_corporum :
    q56_a1_spec.causalModes.length = 2 ∧
    .causaExemplaris ∈ q56_a1_spec.causalModes ∧
    .causaEfficiensInstrumentalis ∈ q56_a1_spec.causalModes ∧
    (recordOf .III_q56_a1).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q56_a1) = true :=
  ⟨rfl, by decide, by decide, rfl, rfl⟩

/--
@provenance st_id="III.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Iustificatio", "ResurrectioAnimarum", "CausaExemplaris", "CausaEfficiensInstrumentalis", "Gratia"]
@english_summary "In III.q56.a2, working in virtue of the Godhead alongside the Passion (which removes sin), Christ's Resurrection is the exemplar and instrumental efficient cause of our spiritual resurrection and justification in newness of life."
-/
structure CausaResurrectionisAnimarumSpec where
  causalModes     : List ModusCausalitatisResurrectionis
  effectsGraceNewLife : Bool

def q56_a2_spec : CausaResurrectionisAnimarumSpec where
  causalModes         := canonicalPaschaTaxonomy.causalityModes
  effectsGraceNewLife := true

theorem q56_a2_causa_resurrectionis_animarum :
    q56_a2_spec.causalModes.length = 2 ∧
    q56_a2_spec.effectsGraceNewLife = true ∧
    .causaExemplaris ∈ q56_a2_spec.causalModes ∧
    .causaEfficiensInstrumentalis ∈ q56_a2_spec.causalModes ∧
    (recordOf .III_q56_a2).numObjections = 4 ∧
    allObjectionsCovered (recordOf .III_q56_a2) = true :=
  ⟨rfl, rfl, by decide, by decide, rfl, rfl⟩

end FormalSumma.Structure.Tier3.III_Q52_Q56_VitaChristi
