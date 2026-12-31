import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.Structure.Types

/-!
@provenance st_id="I.q65.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "SecundumSe", "Substantia", "PerSe", "Ens", "Natura", "MateriaPrima", "Simpliciter", "SecundumQuid", "Motus", "CorpusCaeleste", "Ratio", "Conveniens", "Possibile", "FormaSubstantialis", "FormaAccidentalis", "QuodIntelligitur"]
@english_summary "Tier-3 S5 structural and exegetical-historical formalization of Summa Theologiae Prima Pars, Questions 65-69 (I_Q65_Q69_Hexaemeron, 18 articles): creation of corporeal creatures, formless matter, light, the firmament, waters, heavens, and third-day earth/plants, together with patristic-philosophical taxonomy and OrdoModalis non-collapse proofs."
-/
namespace FormalSumma.Structure.Tier3.I_Q65_Q69_Hexaemeron

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Typed Exegetical / Historical Taxonomy (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Canonical enumeration of the 18 articles in `I_Q65_Q69_Hexaemeron`. -/
inductive ArticulusHexaemeron where
  | I_q65_a1 | I_q65_a2 | I_q65_a3 | I_q65_a4
  | I_q66_a1 | I_q66_a2 | I_q66_a3 | I_q66_a4
  | I_q67_a1 | I_q67_a2 | I_q67_a3 | I_q67_a4
  | I_q68_a1 | I_q68_a2 | I_q68_a3 | I_q68_a4
  | I_q69_a1 | I_q69_a2
  deriving DecidableEq, Repr, BEq

/-- Hexaemeron work classification (`opus creationis`, `opus distinctionis`, and `opus ornatus`). -/
inductive OpusHexaemeron where
  | opusCreationis
  | opusDistinctionisPrimusDies
  | opusDistinctionisSecundusDies
  | opusDistinctionisTertiusDies
  | opusOrnatusInchoatioTertiusDies
  deriving DecidableEq, Repr, BEq

/-- Primary patristic, Mosaic, and scholastic exegetical traditions engaged in qq. 65-69. -/
inductive TraditioExegetica where
  | augustiniana
  | patristicaOrientalis
  | condescensionisMosaicae
  | concordiaScholastica
  | auctoritasMediaevalis
  deriving DecidableEq, Repr, BEq

/-- Philosophical, patristic, or heretical positions examined and adjudicated in qq. 65-69. -/
inductive AuctoritasExaminata where
  | aristoteles
  | plato
  | empedocles
  | antiquiNaturales
  | avicenna
  | averroes
  | avicebron
  | porphyrius
  | origenes
  | manichaeiHaeretici
  | basiliusEtChrysostomus
  | strabusEtBeda
  | rabanusEtDamascenus
  | ambrosiusEtDionysius
  deriving DecidableEq, Repr, BEq

/-- Semantic and exegetical register of key Hexaemeron terms (`lux`, `caelum`, `informitas`, `productio`). -/
inductive SensusLocutionis where
  | proprieEtNaturaliter
  | secundumPrimamImpositionem
  | secundumUsumExtensum
  | perParticipationem
  | metaphoraVelCondescensio
  | causaliterNonActu
  deriving DecidableEq, Repr, BEq

/-- Modal and epistemic status of the respondeo determination within `S5_EXEGETICAL_HISTORICAL`. -/
inductive GradusModalisExegeseos where
  | necessitasMetaphysica
  | veritasScripturaeInconcussa
  | exSuppositioneCosmologica
  | convenientiaExpositiva
  deriving DecidableEq, Repr, BEq

/-- Complete typed exegetical/historical taxonomy record for an article in `I_Q65_Q69_Hexaemeron`. -/
structure HexaemeronTaxonomia where
  articulus          : ArticulusHexaemeron
  record             : ArticleRecord
  opus               : OpusHexaemeron
  traditioPrimaria   : TraditioExegetica
  traditionesCollat  : List TraditioExegetica
  auctoritatesCrit   : List AuctoritasExaminata
  sensus             : SensusLocutionis
  gradusModalis      : GradusModalisExegeseos
  admittitConcordiam : Bool
  deriving DecidableEq, Repr

/-- Decidable check separating metaphysical/scriptural necessity from fittingness/suppositional readings. -/
def estNecessariumMetaphysice (t : HexaemeronTaxonomia) : Prop :=
  t.gradusModalis = .necessitasMetaphysica ∨
  t.gradusModalis = .veritasScripturaeInconcussa

/-- Decidable check identifying articles whose exegetical conclusion rests on fittingness or cosmological supposition. -/
def estConvenientiaVelSuppositio (t : HexaemeronTaxonomia) : Prop :=
  t.gradusModalis = .convenientiaExpositiva ∨
  t.gradusModalis = .exSuppositioneCosmologica

/-- Fittingness-based exegetical conclusions do not collapse into metaphysical/scriptural necessity. -/
theorem not_necessarium_of_conveniens {t : HexaemeronTaxonomia}
    (h : t.gradusModalis = .convenientiaExpositiva) :
    ¬ estNecessariumMetaphysice t := by
  intro hm
  rcases hm with h1 | h2
  · rw [h] at h1; cases h1
  · rw [h] at h2; cases h2

/-- Cosmological-supposition determinations do not collapse into metaphysical/scriptural necessity. -/
theorem not_necessarium_of_suppositio {t : HexaemeronTaxonomia}
    (h : t.gradusModalis = .exSuppositioneCosmologica) :
    ¬ estNecessariumMetaphysice t := by
  intro hm
  rcases hm with h1 | h2
  · rw [h] at h1; cases h1
  · rw [h] at h2; cases h2

/-- Exact match between the `ArticulusHexaemeron` constructor and the `ArticleRecord` `(question, article)` pair. -/
def coordsMatch (t : HexaemeronTaxonomia) : Bool :=
  match t.articulus with
  | .I_q65_a1 => t.record.question == 65 && t.record.article == 1
  | .I_q65_a2 => t.record.question == 65 && t.record.article == 2
  | .I_q65_a3 => t.record.question == 65 && t.record.article == 3
  | .I_q65_a4 => t.record.question == 65 && t.record.article == 4
  | .I_q66_a1 => t.record.question == 66 && t.record.article == 1
  | .I_q66_a2 => t.record.question == 66 && t.record.article == 2
  | .I_q66_a3 => t.record.question == 66 && t.record.article == 3
  | .I_q66_a4 => t.record.question == 66 && t.record.article == 4
  | .I_q67_a1 => t.record.question == 67 && t.record.article == 1
  | .I_q67_a2 => t.record.question == 67 && t.record.article == 2
  | .I_q67_a3 => t.record.question == 67 && t.record.article == 3
  | .I_q67_a4 => t.record.question == 67 && t.record.article == 4
  | .I_q68_a1 => t.record.question == 68 && t.record.article == 1
  | .I_q68_a2 => t.record.question == 68 && t.record.article == 2
  | .I_q68_a3 => t.record.question == 68 && t.record.article == 3
  | .I_q68_a4 => t.record.question == 68 && t.record.article == 4
  | .I_q69_a1 => t.record.question == 69 && t.record.article == 1
  | .I_q69_a2 => t.record.question == 69 && t.record.article == 2

/-! ## Modal Grounding (`OrdoModalis`) and Non-Collapse Theorems -/

/-- Canonical `OrdoModalis` interpretation for exegetical fittingness (`ex convenientia`) arguments in the Hexaemeron.
    In `I.q66.a3`, `I.q67.a4`, `I.q68.a1`, `I.q68.a3`, and `I.q69.a1`-`a2`, Thomas explicitly distinguishes
    non-compulsory fittingness (`conveniens` / `congruens`) from absolute metaphysical necessity (`necessariumAbsolute`). -/
def hexaemeronConveniensOrdo : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Kernel non-collapse theorem specialized to `I_Q65_Q69_Hexaemeron`:
    fittingness (`OrdoModalis.conveniens`) cannot universally entail `OrdoModalis.necessariumAbsolute`. -/
theorem hexaemeron_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/-- Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
    for any true fittingness thesis `p` (e.g., `CaelumEmpyreum` in `I.q66.a3` or first-day `lux` in `I.q67.a4`). -/
theorem hexaemeron_conveniens_witness (p : Prop) (hp : p) :
    hexaemeronConveniensOrdo.conveniens p ∧
    hexaemeronConveniensOrdo.possibile p ∧
    ¬ hexaemeronConveniensOrdo.necessariumAbsolute p ∧
    (∃ (M : OrdoModalis) (q : Prop), M.conveniens q ∧ ¬ M.necessariumAbsolute q) :=
  ⟨hp, hp, id, FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-! ## All 18 Articles of `I_Q65_Q69_Hexaemeron` -/

/-- Structural and taxonomic record for `I.q65.a1`. -/
def tax_I_q65_a1 : HexaemeronTaxonomia :=
  { articulus := .I_q65_a1
  , record :=
      { stId := "I.q65.a1", part := .I, question := 65, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusCreationis
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := []
  , auctoritatesCrit := [.manichaeiHaeretici]
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := false }

/--
@provenance st_id="I.q65.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "SecundumSe", "Ens", "Ratio"]
@english_summary "Refutes Manichaean dualism: because diverse things cannot unite of themselves (`secundum se`), the common `esse` shared by spiritual and corporeal creatures necessitates one single principle of being (God), while 2 Cor. 4:4's 'god of this world' refers to servitude rather than creation."
-/
theorem thm_I_q65_a1 :
    allObjectionsCovered tax_I_q65_a1.record = true ∧
    coordsMatch tax_I_q65_a1 = true ∧
    tax_I_q65_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q65_a1.record.authorship = .AUTHENTIC_ST ∧
    tax_I_q65_a1.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_I_q65_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `I.q65.a2`. -/
def tax_I_q65_a2 : HexaemeronTaxonomia :=
  { articulus := .I_q65_a2
  , record :=
      { stId := "I.q65.a2", part := .I, question := 65, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusCreationis
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := []
  , auctoritatesCrit := [.origenes]
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .veritasScripturaeInconcussa
  , admittitConcordiam := false }

/--
@provenance st_id="I.q65.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "Ratio", "Natura", "Conveniens"]
@english_summary "Refutes Origen's *Peri Archon* thesis that corporeal creatures were made only as punishment for spiritual sin (contradicting Genesis's 'God saw that it was good' and rendering cosmic order accidental); establishes the fourfold teleological order of parts, nobler creatures, whole universe, and divine goodness."
-/
theorem thm_I_q65_a2 :
    allObjectionsCovered tax_I_q65_a2.record = true ∧
    coordsMatch tax_I_q65_a2 = true ∧
    tax_I_q65_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q65_a2.record.authorship = .AUTHENTIC_ST ∧
    tax_I_q65_a2.auctoritatesCrit = [.origenes] ∧
    estNecessariumMetaphysice tax_I_q65_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inr rfl⟩

/-- Structural and taxonomic record for `I.q65.a3`. -/
def tax_I_q65_a3 : HexaemeronTaxonomia :=
  { articulus := .I_q65_a3
  , record :=
      { stId := "I.q65.a3", part := .I, question := 65, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusCreationis
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.condescensionisMosaicae]
  , auctoritatesCrit := []
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := false }

/--
@provenance st_id="I.q65.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Substantia", "MateriaPrima", "Esse", "SecundumQuid"]
@english_summary "Refutes emanationist hierarchies attributing corporeal creation to angels: creation produces a thing according to its whole `substantia` with nothing presupposed, and the primary `substratum` (`materia prima`) belongs exclusively to the supreme cause, as Moses teaches in Gen. 1:1."
-/
theorem thm_I_q65_a3 :
    allObjectionsCovered tax_I_q65_a3.record = true ∧
    coordsMatch tax_I_q65_a3 = true ∧
    tax_I_q65_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q65_a3.record.authorship = .AUTHENTIC_ST ∧
    tax_I_q65_a3.opus = .opusCreationis ∧
    estNecessariumMetaphysice tax_I_q65_a3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `I.q65.a4`. -/
def tax_I_q65_a4 : HexaemeronTaxonomia :=
  { articulus := .I_q65_a4
  , record :=
      { stId := "I.q65.a4", part := .I, question := 65, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := true }
  , opus := .opusCreationis
  , traditioPrimaria := .augustiniana
  , traditionesCollat := [.concordiaScholastica, .condescensionisMosaicae]
  , auctoritatesCrit := [.plato, .avicenna, .aristoteles, .manichaeiHaeretici]
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := false }

/--
@provenance st_id="I.q65.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["FormaSubstantialis", "MateriaPrima", "Esse", "Motus"]
@english_summary "Diagnoses the common root of Platonic participation, Avicennian angel-emanation, and dualist heresy as treating forms as if made `per se`; following Aristotle (Metaph. VII), composites come to be, angels only move composite agents, and in first production matter obeys God's word immediately ('Dixit Deus, fiat')."
-/
theorem thm_I_q65_a4 :
    allObjectionsCovered tax_I_q65_a4.record = true ∧
    coordsMatch tax_I_q65_a4 = true ∧
    tax_I_q65_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q65_a4.record.requiresPhysCosmology = true ∧
    tax_I_q65_a4.record.isNonBijective = false ∧
    estNecessariumMetaphysice tax_I_q65_a4 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `I.q66.a1`. -/
def tax_I_q66_a1 : HexaemeronTaxonomia :=
  { articulus := .I_q66_a1
  , record :=
      { stId := "I.q66.a1", part := .I, question := 66, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 2
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.sc 1], disposition := .QUALIFIED_SED_CONTRA }
          , { targets := [.sc 2], disposition := .QUALIFIED_SED_CONTRA } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  , opus := .opusCreationis
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.augustiniana, .patristicaOrientalis]
  , auctoritatesCrit := [.antiquiNaturales, .basiliusEtChrysostomus, .ambrosiusEtDionysius]
  , sensus := .secundumUsumExtensum
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := true }

/--
@provenance st_id="I.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MateriaPrima", "FormaSubstantialis", "FormaAccidentalis", "Ens", "Simpliciter"]
@english_summary "Non-bijective Disputatio (3 OBJ, 2 SC, 5 RES): reconciles Augustine (prime matter without any form precedes formation by origin/nature, since temporal priority would be `ens actu sine actu` or reduce generation to alteration) with Basil, Ambrose, and Chrysostom (`informitas` as lack of threefold beauty preceding formation in duration)."
-/
theorem thm_I_q66_a1 :
    allObjectionsCovered tax_I_q66_a1.record = true ∧
    coordsMatch tax_I_q66_a1 = true ∧
    tax_I_q66_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q66_a1.record.isNonBijective = true ∧
    tax_I_q66_a1.record.numSedContra = 2 ∧
    tax_I_q66_a1.record.resolutions.length = 5 ∧
    tax_I_q66_a1.record.resolutions.filter (fun r => r.disposition == .QUALIFIED_SED_CONTRA) =
      [⟨[.sc 1], .QUALIFIED_SED_CONTRA⟩, ⟨[.sc 2], .QUALIFIED_SED_CONTRA⟩] ∧
    tax_I_q66_a1.admittitConcordiam = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Structural and taxonomic record for `I.q66.a2`. -/
def tax_I_q66_a2 : HexaemeronTaxonomia :=
  { articulus := .I_q66_a2
  , record :=
      { stId := "I.q66.a2", part := .I, question := 66, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := true }
  , opus := .opusCreationis
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := []
  , auctoritatesCrit := [.plato, .aristoteles, .avicebron, .averroes, .antiquiNaturales]
  , sensus := .perParticipationem
  , gradusModalis := .exSuppositioneCosmologica
  , admittitConcordiam := false }

/--
@provenance st_id="I.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MateriaPrima", "CorpusCaeleste", "Motus", "Natura", "Simpliciter", "SecundumQuid", "QuodIntelligitur"]
@english_summary "Physics-flagged comparative history of celestial vs. elemental matter: critiques Plato (indissolubility by divine will alone), Avicebron (single form of corporeity), and Averroes (heavenly body as matter without substantial form), concluding under Aristotelian natural motion that celestial and elemental matter agree only analogically in potentiality."
-/
theorem thm_I_q66_a2 :
    allObjectionsCovered tax_I_q66_a2.record = true ∧
    coordsMatch tax_I_q66_a2 = true ∧
    tax_I_q66_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q66_a2.record.requiresPhysCosmology = true ∧
    tax_I_q66_a2.gradusModalis = .exSuppositioneCosmologica ∧
    ¬ estNecessariumMetaphysice tax_I_q66_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_suppositio rfl⟩

/-- Structural and taxonomic record for `I.q66.a3`. -/
def tax_I_q66_a3 : HexaemeronTaxonomia :=
  { articulus := .I_q66_a3
  , record :=
      { stId := "I.q66.a3", part := .I, question := 66, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := true }
  , opus := .opusCreationis
  , traditioPrimaria := .auctoritasMediaevalis
  , traditionesCollat := [.patristicaOrientalis, .augustiniana]
  , auctoritatesCrit := [.strabusEtBeda, .basiliusEtChrysostomus, .porphyrius]
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="I.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Ratio", "Possibile", "CorpusCaeleste"]
@english_summary "Explicit `ex convenientia` thesis: the empyrean heaven rests on the authority of Strabus, Bede, and Basil (distinct from Porphyry's Platonic fiery ether); finding their arguments `non multum cogentes`, Thomas grounds it in a `convenientior ratio` from the twofold beginning of spiritual and bodily glory—fitting rather than metaphysically necessary."
-/
theorem thm_I_q66_a3 :
    allObjectionsCovered tax_I_q66_a3.record = true ∧
    coordsMatch tax_I_q66_a3 = true ∧
    tax_I_q66_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q66_a3.record.requiresPhysCosmology = true ∧
    tax_I_q66_a3.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_I_q66_a3 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Structural and taxonomic record for `I.q66.a4`. -/
def tax_I_q66_a4 : HexaemeronTaxonomia :=
  { articulus := .I_q66_a4
  , record :=
      { stId := "I.q66.a4", part := .I, question := 66, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .CONCEDED_SECUNDUM_QUID }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  , opus := .opusCreationis
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.augustiniana, .patristicaOrientalis]
  , auctoritatesCrit := []
  , sensus := .secundumUsumExtensum
  , gradusModalis := .exSuppositioneCosmologica
  , admittitConcordiam := true }

/--
@provenance st_id="I.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Motus", "MateriaPrima", "SecundumQuid"]
@english_summary "Non-bijective Disputatio (5 OBJ, 5 RES with `CONCEDED_SECUNDUM_QUID` on OBJ_3): contrasts the common fourfold enumeration of first-created things (angelic nature, empyrean heaven, formless matter, time) per Eastern Fathers with Augustine's twofold enumeration excluding time where formlessness precedes formation only by nature."
-/
theorem thm_I_q66_a4 :
    allObjectionsCovered tax_I_q66_a4.record = true ∧
    coordsMatch tax_I_q66_a4 = true ∧
    tax_I_q66_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q66_a4.record.isNonBijective = true ∧
    (tax_I_q66_a4.record.resolutions.any
      (fun r => r.disposition == .CONCEDED_SECUNDUM_QUID)) = true ∧
    ¬ estNecessariumMetaphysice tax_I_q66_a4 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_suppositio rfl⟩

/-- Structural and taxonomic record for `I.q67.a1`. -/
def tax_I_q67_a1 : HexaemeronTaxonomia :=
  { articulus := .I_q67_a1
  , record :=
      { stId := "I.q67.a1", part := .I, question := 67, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions := []
      , directRespondeoTargets := [.obj 1, .obj 2, .obj 3]
      , isNonBijective := true, requiresPhysCosmology := false }
  , opus := .opusDistinctionisPrimusDies
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.patristicaOrientalis]
  , auctoritatesCrit := [.ambrosiusEtDionysius]
  , sensus := .secundumUsumExtensum
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="I.q67.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Ratio", "SecundumQuid", "Conveniens", "QuodIntelligitur"]
@english_summary "Non-bijective Disputatio (`0 RES`, `DirectResp: OBJ_1..3`): resolves Ambrose's claim that 'light' in spiritual things is metaphorical versus its proper attribution by distinguishing `prima impositio` (visual manifestation) from `usus loquentium` (extended to all intellectual manifestation)."
-/
theorem thm_I_q67_a1 :
    allObjectionsCovered tax_I_q67_a1.record = true ∧
    coordsMatch tax_I_q67_a1 = true ∧
    tax_I_q67_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q67_a1.record.isNonBijective = true ∧
    tax_I_q67_a1.record.resolutions = [] ∧
    tax_I_q67_a1.record.directRespondeoTargets.length = 3 ∧
    ¬ estNecessariumMetaphysice tax_I_q67_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I.q67.a2`. -/
def tax_I_q67_a2 : HexaemeronTaxonomia :=
  { articulus := .I_q67_a2
  , record :=
      { stId := "I.q67.a2", part := .I, question := 67, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusDistinctionisPrimusDies
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := []
  , auctoritatesCrit := []
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := false }

/--
@provenance st_id="I.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Motus", "Natura", "Possibile", "Ratio"]
@english_summary "Demonstrates that corporeal light (`lumen`) cannot be a body on three grounds: place (two bodies cannot naturally coexist in one place), motion (illumination is instantaneous and omnidirectional rather than determinate local motion), and generation/corruption (candle occlusion)."
-/
theorem thm_I_q67_a2 :
    allObjectionsCovered tax_I_q67_a2.record = true ∧
    coordsMatch tax_I_q67_a2 = true ∧
    tax_I_q67_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q67_a2.record.authorship = .AUTHENTIC_ST ∧
    tax_I_q67_a2.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_I_q67_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `I.q67.a3`. -/
def tax_I_q67_a3 : HexaemeronTaxonomia :=
  { articulus := .I_q67_a3
  , record :=
      { stId := "I.q67.a3", part := .I, question := 67, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusDistinctionisPrimusDies
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := []
  , auctoritatesCrit := [.aristoteles]
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := false }

/--
@provenance st_id="I.q67.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["FormaSubstantialis", "FormaAccidentalis", "Esse", "PerSe", "Natura"]
@english_summary "Refutes both intentional-being accounts of `lumen` (light denominates air in act and causes real physical heating) and substantial-form accounts (substantial forms are not `per se` sensible and cannot be accidental in air); determines light as an active quality consequent on the sun's substantial form."
-/
theorem thm_I_q67_a3 :
    allObjectionsCovered tax_I_q67_a3.record = true ∧
    coordsMatch tax_I_q67_a3 = true ∧
    tax_I_q67_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q67_a3.record.authorship = .AUTHENTIC_ST ∧
    tax_I_q67_a3.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_I_q67_a3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `I.q67.a4`. -/
def tax_I_q67_a4 : HexaemeronTaxonomia :=
  { articulus := .I_q67_a4
  , record :=
      { stId := "I.q67.a4", part := .I, question := 67, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusDistinctionisPrimusDies
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.augustiniana, .patristicaOrientalis, .condescensionisMosaicae]
  , auctoritatesCrit := [.basiliusEtChrysostomus, .aristoteles]
  , sensus := .secundumUsumExtensum
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="I.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "Ratio", "Natura", "FormaSubstantialis"]
@english_summary "Surveys the twofold patristic exegesis of first-day light—Augustine (spiritual formation of angelic nature) versus Basil and Chrysostom (omission of angels due to temporal horizon or Mosaic condescension against idolatry)—and gives four `ex convenientia` reasons for light opening the work of distinction."
-/
theorem thm_I_q67_a4 :
    allObjectionsCovered tax_I_q67_a4.record = true ∧
    coordsMatch tax_I_q67_a4 = true ∧
    tax_I_q67_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q67_a4.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_I_q67_a4 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Structural and taxonomic record for `I.q68.a1`. -/
def tax_I_q68_a1 : HexaemeronTaxonomia :=
  { articulus := .I_q68_a1
  , record :=
      { stId := "I.q68.a1", part := .I, question := 68, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2, .obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := true }
  , opus := .opusDistinctionisSecundusDies
  , traditioPrimaria := .augustiniana
  , traditionesCollat := [.patristicaOrientalis, .concordiaScholastica]
  , auctoritatesCrit := [.empedocles, .plato, .aristoteles, .basiliusEtChrysostomus, .ambrosiusEtDionysius]
  , sensus := .secundumUsumExtensum
  , gradusModalis := .exSuppositioneCosmologica
  , admittitConcordiam := true }

/--
@provenance st_id="I.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "Ratio", "Natura", "Conveniens", "Substantia"]
@english_summary "Non-bijective (`RES_2->OBJ_2,OBJ_3`) and physics-flagged: applies Augustine's two hermeneutical rules (hold Scripture's truth unshaken, never bind Scripture exclusively to a falsifiable reading) to evaluate second-day firmament accounts across Empedocles, Plato, Aristotle, Dionysius, and Basil's atmospheric reading."
-/
theorem thm_I_q68_a1 :
    allObjectionsCovered tax_I_q68_a1.record = true ∧
    coordsMatch tax_I_q68_a1 = true ∧
    tax_I_q68_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q68_a1.record.isNonBijective = true ∧
    tax_I_q68_a1.record.requiresPhysCosmology = true ∧
    tax_I_q68_a1.gradusModalis = .exSuppositioneCosmologica ∧
    ¬ estNecessariumMetaphysice tax_I_q68_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, not_necessarium_of_suppositio rfl⟩

/-- Structural and taxonomic record for `I.q68.a2`. -/
def tax_I_q68_a2 : HexaemeronTaxonomia :=
  { articulus := .I_q68_a2
  , record :=
      { stId := "I.q68.a2", part := .I, question := 68, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusDistinctionisSecundusDies
  , traditioPrimaria := .augustiniana
  , traditionesCollat := [.patristicaOrientalis, .auctoritasMediaevalis]
  , auctoritatesCrit := [.origenes, .basiliusEtChrysostomus, .strabusEtBeda]
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .veritasScripturaeInconcussa
  , admittitConcordiam := true }

/--
@provenance st_id="I.q68.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "MateriaPrima", "CorpusCaeleste", "Possibile"]
@english_summary "Upheld on Scriptural authority (Augustine): waters above the firmament are corporeal rather than Origen's 'spiritual substances' (following Basil), with their exact physical character (elemental, crystalline/aqueous heaven, formless matter, or sub-lunar vapor) determined by the firmament model while rejecting infinite rarefaction."
-/
theorem thm_I_q68_a2 :
    allObjectionsCovered tax_I_q68_a2.record = true ∧
    coordsMatch tax_I_q68_a2 = true ∧
    tax_I_q68_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q68_a2.gradusModalis = .veritasScripturaeInconcussa ∧
    estNecessariumMetaphysice tax_I_q68_a2 :=
  ⟨rfl, rfl, rfl, rfl, Or.inr rfl⟩

/-- Structural and taxonomic record for `I.q68.a3`. -/
def tax_I_q68_a3 : HexaemeronTaxonomia :=
  { articulus := .I_q68_a3
  , record :=
      { stId := "I.q68.a3", part := .I, question := 68, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusDistinctionisSecundusDies
  , traditioPrimaria := .condescensionisMosaicae
  , traditionesCollat := [.concordiaScholastica]
  , auctoritatesCrit := [.antiquiNaturales]
  , sensus := .metaphoraVelCondescensio
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="I.q68.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Conveniens", "MateriaPrima", "Ratio", "Natura"]
@english_summary "Rejects a superficial reading of Genesis as endorsing ancient infinite-water cosmology; explains Moses's omission of 'air' as condescension to `rudis populus` while implying transparent air over the `abyssus`, showing `convenienter dicitur` that the firmament divides waters whether taken as starry heaven or cloudy air."
-/
theorem thm_I_q68_a3 :
    allObjectionsCovered tax_I_q68_a3.record = true ∧
    coordsMatch tax_I_q68_a3 = true ∧
    tax_I_q68_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q68_a3.traditioPrimaria = .condescensionisMosaicae ∧
    tax_I_q68_a3.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_I_q68_a3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I.q68.a4`. -/
def tax_I_q68_a4 : HexaemeronTaxonomia :=
  { articulus := .I_q68_a4
  , record :=
      { stId := "I.q68.a4", part := .I, question := 68, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusDistinctionisSecundusDies
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.patristicaOrientalis, .auctoritasMediaevalis, .augustiniana]
  , auctoritatesCrit := [.basiliusEtChrysostomus, .rabanusEtDamascenus]
  , sensus := .perParticipationem
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="I.q68.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "Natura", "Ratio", "SecundumQuid"]
@english_summary "Harmonizes Chrysostom (one heaven; Hebrew plural idiom) and Basil/Damascene (many heavens) as `magis in voce quam in re`; systematizes Scripture's threefold sense of `caelum` (`proprie et naturaliter`, `per participationem` across Damascene and Rabanus, and `metaphorice` including Augustine's three visions)."
-/
theorem thm_I_q68_a4 :
    allObjectionsCovered tax_I_q68_a4.record = true ∧
    coordsMatch tax_I_q68_a4 = true ∧
    tax_I_q68_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q68_a4.admittitConcordiam = true ∧
    tax_I_q68_a4.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_I_q68_a4 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I.q69.a1`. -/
def tax_I_q69_a1 : HexaemeronTaxonomia :=
  { articulus := .I_q69_a1
  , record :=
      { stId := "I.q69.a1", part := .I, question := 69, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusDistinctionisTertiusDies
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.augustiniana, .patristicaOrientalis]
  , auctoritatesCrit := []
  , sensus := .proprieEtNaturaliter
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="I.q69.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["FormaSubstantialis", "MateriaPrima", "Natura", "Motus", "Conveniens"]
@english_summary "Bifurcates the third-day gathering of waters across the two patristic paradigms: under Augustine, an order of origin/nature (spiritual light, celestial firmament, elemental substantial forms of water and earth); under other Fathers, a temporal sequence removing the threefold `informitas` of heaven, abyss, and earth."
-/
theorem thm_I_q69_a1 :
    allObjectionsCovered tax_I_q69_a1.record = true ∧
    coordsMatch tax_I_q69_a1 = true ∧
    tax_I_q69_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q69_a1.opus = .opusDistinctionisTertiusDies ∧
    tax_I_q69_a1.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_I_q69_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I.q69.a2`. -/
def tax_I_q69_a2 : HexaemeronTaxonomia :=
  { articulus := .I_q69_a2
  , record :=
      { stId := "I.q69.a2", part := .I, question := 69, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , opus := .opusOrnatusInchoatioTertiusDies
  , traditioPrimaria := .concordiaScholastica
  , traditionesCollat := [.augustiniana, .patristicaOrientalis]
  , auctoritatesCrit := []
  , sensus := .causaliterNonActu
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="I.q69.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Ratio", "Conveniens"]
@english_summary "Explains the third-day production of plants as removing earth's second `informitas` (lack of vegetal ornament), comparing Augustine's causal/seminal interpretation (Gen. 2:4-5, prior to `opus propagationis`) with other commentators' actual institution of perfect plant species."
-/
theorem thm_I_q69_a2 :
    allObjectionsCovered tax_I_q69_a2.record = true ∧
    coordsMatch tax_I_q69_a2 = true ∧
    tax_I_q69_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_q69_a2.opus = .opusOrnatusInchoatioTertiusDies ∧
    tax_I_q69_a2.sensus = .causaliterNonActu ∧
    tax_I_q69_a2.gradusModalis = .convenientiaExpositiva ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-! ## Block-Wide Structural & Modal Verification (`I_Q65_Q69_Hexaemeron`) -/

/-- Canonical list of all 18 taxonomized articles in `I_Q65_Q69_Hexaemeron`. -/
def allArticles : List HexaemeronTaxonomia :=
  [ tax_I_q65_a1, tax_I_q65_a2, tax_I_q65_a3, tax_I_q65_a4
  , tax_I_q66_a1, tax_I_q66_a2, tax_I_q66_a3, tax_I_q66_a4
  , tax_I_q67_a1, tax_I_q67_a2, tax_I_q67_a3, tax_I_q67_a4
  , tax_I_q68_a1, tax_I_q68_a2, tax_I_q68_a3, tax_I_q68_a4
  , tax_I_q69_a1, tax_I_q69_a2 ]

theorem allArticles_count : allArticles.length = 18 := rfl

theorem allArticles_covered :
    allArticles.all (fun t => allObjectionsCovered t.record) = true := rfl

theorem allArticles_coordsMatch :
    allArticles.all coordsMatch = true := rfl

theorem allArticles_authentic_S5 :
    allArticles.all (fun t =>
      t.record.authorship == .AUTHENTIC_ST &&
      t.record.register == .S5_EXEGETICAL_HISTORICAL &&
      t.record.part == .I) = true := rfl

theorem allArticles_nonBijective_count :
    (allArticles.filter (fun t => t.record.isNonBijective)).length = 4 := rfl

theorem allArticles_physCosmology_count :
    (allArticles.filter (fun t => t.record.requiresPhysCosmology)).length = 4 := rfl

theorem allArticles_stIds_unique :
    (allArticles.map (fun t => t.record.stId)).eraseDups.length = 18 := rfl

/-- Block-level modal separation theorem: `I_Q65_Q69_Hexaemeron` contains both
    metaphysically/scripturally necessary determinations (e.g. `I.q65.a1`) and
    non-compulsory `ex convenientia` determinations (e.g. `I.q66.a3`), and `conveniens`
    never collapses into `necessariumAbsolute` under `OrdoModalis`. -/
theorem hexaemeron_modal_separation :
    estNecessariumMetaphysice tax_I_q65_a1 ∧
    ¬ estNecessariumMetaphysice tax_I_q66_a3 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨Or.inl rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Physics-invariance theorem for `I_Q65_Q69_Hexaemeron`: the patristic Hexaemeron
    exegetical core across `I.q65.a4`, `I.q66.a2–a3`, and `I.q68.a1–a2` holds invariant
    for any `[C : PhysicalCosmology]` without collapsing `exSuppositioneCosmologica` or
    `convenientiaExpositiva` into `necessitasMetaphysica` (nor `conveniens` into
    `necessariumAbsolute`). -/
theorem hexaemeron_physics_invariant [C : PhysicalCosmology] :
    ((C.corpusCaelesteIncorruptibile ∨ ¬ C.corpusCaelesteIncorruptibile) ∧
     (C.motusOrbiumCaelestium ∨ ¬ C.motusOrbiumCaelestium)) →
    (allObjectionsCovered tax_I_q65_a4.record = true ∧
     estNecessariumMetaphysice tax_I_q65_a4 ∧
     allObjectionsCovered tax_I_q66_a2.record = true ∧
     tax_I_q66_a2.gradusModalis = .exSuppositioneCosmologica ∧
     ¬ estNecessariumMetaphysice tax_I_q66_a2 ∧
     allObjectionsCovered tax_I_q66_a3.record = true ∧
     tax_I_q66_a3.gradusModalis = .convenientiaExpositiva ∧
     ¬ estNecessariumMetaphysice tax_I_q66_a3 ∧
     allObjectionsCovered tax_I_q68_a1.record = true ∧
     tax_I_q68_a1.gradusModalis = .exSuppositioneCosmologica ∧
     ¬ estNecessariumMetaphysice tax_I_q68_a1 ∧
     allObjectionsCovered tax_I_q68_a2.record = true ∧
     estNecessariumMetaphysice tax_I_q68_a2 ∧
     (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)) := by
  intro _
  exact ⟨rfl, Or.inl rfl,
         rfl, rfl, not_necessarium_of_suppositio rfl,
         rfl, rfl, not_necessarium_of_conveniens rfl,
         rfl, rfl, not_necessarium_of_suppositio rfl,
         rfl, Or.inr rfl,
         FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Explicit detachment certification under `ModernDetachedCosmology`: even where
    medieval celestial incorruptibility and celestial orb motion fail (`False`),
    the Hexaemeron exegetical core remains intact without modal collapse. -/
theorem hexaemeron_modern_detached_cosmology :
    ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
    ¬ @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
    (allObjectionsCovered tax_I_q65_a4.record = true ∧
     estNecessariumMetaphysice tax_I_q65_a4 ∧
     allObjectionsCovered tax_I_q66_a2.record = true ∧
     tax_I_q66_a2.gradusModalis = .exSuppositioneCosmologica ∧
     ¬ estNecessariumMetaphysice tax_I_q66_a2 ∧
     allObjectionsCovered tax_I_q66_a3.record = true ∧
     tax_I_q66_a3.gradusModalis = .convenientiaExpositiva ∧
     ¬ estNecessariumMetaphysice tax_I_q66_a3 ∧
     allObjectionsCovered tax_I_q68_a1.record = true ∧
     tax_I_q68_a1.gradusModalis = .exSuppositioneCosmologica ∧
     ¬ estNecessariumMetaphysice tax_I_q68_a1 ∧
     allObjectionsCovered tax_I_q68_a2.record = true ∧
     estNecessariumMetaphysice tax_I_q68_a2 ∧
     (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)) :=
  ⟨id, id, @hexaemeron_physics_invariant ModernDetachedCosmology
    ⟨Or.inr id, Or.inr id⟩⟩

end FormalSumma.Structure.Tier3.I_Q65_Q69_Hexaemeron
