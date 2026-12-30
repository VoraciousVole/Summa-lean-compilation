import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="II-II.q176.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Conveniens", "Esse", "SecundumSe", "Intentio", "Simpliciter", "Motus", "Natura", "QuoadNos"]
@english_summary "Tier-3 S5 exegetical-historical formalization of Summa Theologiae Secunda Secundae, Questions 176-180 (II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus, 16 articles): gratuitous graces of tongues (q. 176), the word of wisdom and knowledge (q. 177), and miracles (q. 178), followed by the division of human life into active and contemplative (q. 179) and the structural, affective, cognitive, and temporal analysis of the contemplative life (q. 180), together with OrdoModalis non-collapse proofs."
-/
namespace FormalSumma.Structure.Tier3.II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Typed Exegetical / Historical Taxonomy (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Canonical enumeration of the 16 authentic articles in `II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus`. -/
inductive ArticulusDeGratiisEtStatibus where
  | II_II_q176_a1 | II_II_q176_a2
  | II_II_q177_a1 | II_II_q177_a2
  | II_II_q178_a1 | II_II_q178_a2
  | II_II_q179_a1 | II_II_q179_a2
  | II_II_q180_a1 | II_II_q180_a2 | II_II_q180_a3 | II_II_q180_a4
  | II_II_q180_a5 | II_II_q180_a6 | II_II_q180_a7 | II_II_q180_a8
  deriving DecidableEq, Repr, BEq

/-- Thematic division of Questions 176-180 across gratuitous graces and states/forms of life. -/
inductive TractatusThematicus where
  | gratiaLinguarum
  | gratiaSermonis
  | gratiaMiraculorum
  | divisioVitaeActivaeEtContemplativae
  | vitaContemplativa
  deriving DecidableEq, Repr, BEq

/-- Primary exegetical, patristic, and philosophical traditions engaged in `II-II.q176`–`q180`. -/
inductive TraditioExegetica where
  | paulinaEtApostolica
  | augustiniana
  | gregoriana
  | dionysianaEtVictorina
  | aristotelicaEthicaEtNoetica
  deriving DecidableEq, Repr, BEq

/-- Specific authorities cited, harmonized, or distinguished in the block. -/
inductive AuctoritasExaminata where
  | paulusApostolus
  | gregoriusMagnus
  | augustinus
  | dionysiusAreopagita
  | richardusDeSanctoVictore
  | bernardusClaraevallensis
  | hieronymusEtAmbrosius
  | aristoteles
  deriving DecidableEq, Repr, BEq

/-- Structural mode by which a gratuitous grace, operation, or element pertains to its subject or form of life. -/
inductive ModusAttributionis where
  | instrumentaliterPerVirtutemDivinam
  | habitualiterInPotestateUtentis
  | essentialiterInIntellectu
  | motivumEtTerminusInAffectu
  | dispositivePerVirtutesVelEffectus
  | secundumStatumViaeVelPatriae
  deriving DecidableEq, Repr, BEq

/-- Modal and epistemic register of the `respondeo` determination within `S5_EXEGETICAL_HISTORICAL`. -/
inductive GradusModalisExegeseos where
  | necessitasMetaphysica
  | necessitasExFineEcclesiae
  | exSuppositioneStatusViae
  | convenientiaExpositiva
  deriving DecidableEq, Repr, BEq

/-- Complete typed exegetical/historical taxonomy record for an article in `II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus`. -/
structure DeGratiisEtStatibusTaxonomia where
  articulus          : ArticulusDeGratiisEtStatibus
  record             : ArticleRecord
  tractatus          : TractatusThematicus
  traditioPrimaria   : TraditioExegetica
  traditionesCollat  : List TraditioExegetica
  auctoritates       : List AuctoritasExaminata
  modusAttributionis : ModusAttributionis
  gradusModalis      : GradusModalisExegeseos
  admittitConcordiam : Bool
  deriving DecidableEq, Repr

/-- Predicate identifying determinations grounded in metaphysical or teleological-ecclesial necessity. -/
def estNecessariumMetaphysice (t : DeGratiisEtStatibusTaxonomia) : Prop :=
  t.gradusModalis = .necessitasMetaphysica ∨
  t.gradusModalis = .necessitasExFineEcclesiae

/-- Predicate identifying determinations resting on fittingness (`ex convenientia`) or suppositional state of the wayfarer (`status viae`). -/
def estConvenientiaVelSuppositio (t : DeGratiisEtStatibusTaxonomia) : Prop :=
  t.gradusModalis = .convenientiaExpositiva ∨
  t.gradusModalis = .exSuppositioneStatusViae

/-- Fittingness-based determinations do not collapse into metaphysical or teleological necessity. -/
theorem not_necessarium_of_conveniens {t : DeGratiisEtStatibusTaxonomia}
    (h : t.gradusModalis = .convenientiaExpositiva) :
    ¬ estNecessariumMetaphysice t := by
  intro hm
  rcases hm with h1 | h2
  · rw [h] at h1; cases h1
  · rw [h] at h2; cases h2

/-- Wayfarer-supposition determinations (`status viae`) do not collapse into absolute metaphysical necessity. -/
theorem not_necessarium_of_suppositio {t : DeGratiisEtStatibusTaxonomia}
    (h : t.gradusModalis = .exSuppositioneStatusViae) :
    ¬ estNecessariumMetaphysice t := by
  intro hm
  rcases hm with h1 | h2
  · rw [h] at h1; cases h1
  · rw [h] at h2; cases h2

/-- Exact match between the `ArticulusDeGratiisEtStatibus` constructor and the `ArticleRecord` `(question, article)` pair. -/
def coordsMatch (t : DeGratiisEtStatibusTaxonomia) : Bool :=
  match t.articulus with
  | .II_II_q176_a1 => t.record.question == 176 && t.record.article == 1
  | .II_II_q176_a2 => t.record.question == 176 && t.record.article == 2
  | .II_II_q177_a1 => t.record.question == 177 && t.record.article == 1
  | .II_II_q177_a2 => t.record.question == 177 && t.record.article == 2
  | .II_II_q178_a1 => t.record.question == 178 && t.record.article == 1
  | .II_II_q178_a2 => t.record.question == 178 && t.record.article == 2
  | .II_II_q179_a1 => t.record.question == 179 && t.record.article == 1
  | .II_II_q179_a2 => t.record.question == 179 && t.record.article == 2
  | .II_II_q180_a1 => t.record.question == 180 && t.record.article == 1
  | .II_II_q180_a2 => t.record.question == 180 && t.record.article == 2
  | .II_II_q180_a3 => t.record.question == 180 && t.record.article == 3
  | .II_II_q180_a4 => t.record.question == 180 && t.record.article == 4
  | .II_II_q180_a5 => t.record.question == 180 && t.record.article == 5
  | .II_II_q180_a6 => t.record.question == 180 && t.record.article == 6
  | .II_II_q180_a7 => t.record.question == 180 && t.record.article == 7
  | .II_II_q180_a8 => t.record.question == 180 && t.record.article == 8

/-! ## Modal Grounding (`OrdoModalis`) and Non-Collapse Theorems -/

/-- Canonical `OrdoModalis` model for fittingness (`conveniens` / `convenientius`) arguments in `II-II.q176`–`q180`:
    e.g., speaking in all tongues vs. making one tongue understood by all (`II-II.q176.a1`, ad 2),
    limiting public ecclesial teaching (`II-II.q177.a2`), fitting division of life (`II-II.q179.a1`),
    and Dionysian threefold intellectual movement (`II-II.q180.a6`). -/
def gratiaeEtStatibusConveniensOrdo : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Kernel non-collapse theorem specialized to `II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus`:
    fittingness (`OrdoModalis.conveniens`) cannot universally entail `OrdoModalis.necessariumAbsolute`. -/
theorem gratiae_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/-- Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
    for any true fittingness thesis `p` in Questions 176-180 (such as the gift of speaking in all tongues
    over the alternative miracle of making one tongue intelligible to all in `II-II.q176.a1`, ad 2). -/
theorem gratiae_conveniens_witness (p : Prop) (hp : p) :
    gratiaeEtStatibusConveniensOrdo.conveniens p ∧
    gratiaeEtStatibusConveniensOrdo.possibile p ∧
    ¬ gratiaeEtStatibusConveniensOrdo.necessariumAbsolute p ∧
    (∃ (M : OrdoModalis) (q : Prop), M.conveniens q ∧ ¬ M.necessariumAbsolute q) :=
  ⟨hp, hp, id, FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-! ## All 16 Articles of `II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus` -/

/-- Structural and taxonomic record for `II-II.q176.a1`. -/
def tax_II_II_q176_a1 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q176_a1
  , record :=
      { stId := "II-II.q176.a1", part := .II_II, question := 176, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .gratiaLinguarum
  , traditioPrimaria := .paulinaEtApostolica
  , traditionesCollat := [.gregoriana, .augustiniana]
  , auctoritates := [.paulusApostolus, .gregoriusMagnus, .augustinus]
  , modusAttributionis := .habitualiterInPotestateUtentis
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q176.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Conveniens", "SecundumSe"]
@english_summary "Explains why Christ's first disciples received the gift of all tongues to preach to all nations as a remedy for Babel's division, noting in `ad 2` that speaking all tongues was `convenientius` (not absolutely necessary over making one tongue understood by all) and in `ad 3` that the Church now speaks all tongues."
-/
theorem thm_II_II_q176_a1 :
    allObjectionsCovered tax_II_II_q176_a1.record = true ∧
    coordsMatch tax_II_II_q176_a1 = true ∧
    tax_II_II_q176_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q176_a1.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_II_II_q176_a1 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Structural and taxonomic record for `II-II.q176.a2`. -/
def tax_II_II_q176_a2 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q176_a2
  , record :=
      { stId := "II-II.q176.a2", part := .II_II, question := 176, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 1, .obj 2, .obj 3, .obj 4], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  , tractatus := .gratiaLinguarum
  , traditioPrimaria := .paulinaEtApostolica
  , traditionesCollat := [.augustiniana]
  , auctoritates := [.paulusApostolus, .augustinus, .aristoteles]
  , modusAttributionis := .secundumStatumViaeVelPatriae
  , gradusModalis := .exSuppositioneStatusViae
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q176.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "SecundumSe", "Gratia"]
@english_summary "Non-bijective Disputatio (`RES_3->OBJ_1..4` with `DISTINGUISHED_SECUNDUM_QUID`): establishes that prophecy surpasses the gift of tongues in three ways (mental illumination over vocal signs, knowledge of things over words, and greater utility for Church, speaker, and unbelievers), while distinguishing habitual possession of tongues from prophetic passion in this imperfect life."
-/
theorem thm_II_II_q176_a2 :
    allObjectionsCovered tax_II_II_q176_a2.record = true ∧
    coordsMatch tax_II_II_q176_a2 = true ∧
    tax_II_II_q176_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q176_a2.record.isNonBijective = true ∧
    tax_II_II_q176_a2.gradusModalis = .exSuppositioneStatusViae ∧
    ¬ estNecessariumMetaphysice tax_II_II_q176_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_suppositio rfl⟩

/-- Structural and taxonomic record for `II-II.q177.a1`. -/
def tax_II_II_q177_a1 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q177_a1
  , record :=
      { stId := "II-II.q177.a1", part := .II_II, question := 177, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .gratiaSermonis
  , traditioPrimaria := .paulinaEtApostolica
  , traditionesCollat := [.augustiniana, .gregoriana]
  , auctoritates := [.paulusApostolus, .augustinus, .gregoriusMagnus]
  , modusAttributionis := .instrumentaliterPerVirtutemDivinam
  , gradusModalis := .necessitasExFineEcclesiae
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q177.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Intentio", "Esse"]
@english_summary "Shows that the Holy Spirit provides the grace of efficacious speech for the profit of the Church in three rhetorical modes—teaching the intellect, delighting the affections to listen willingly, and swaying the will to love and fulfill God's word—using the human tongue instrumentally while perfecting hearts inwardly."
-/
theorem thm_II_II_q177_a1 :
    allObjectionsCovered tax_II_II_q177_a1.record = true ∧
    coordsMatch tax_II_II_q177_a1 = true ∧
    tax_II_II_q177_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q177_a1.tractatus = .gratiaSermonis ∧
    tax_II_II_q177_a1.gradusModalis = .necessitasExFineEcclesiae ∧
    estNecessariumMetaphysice tax_II_II_q177_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inr rfl⟩

/-- Structural and taxonomic record for `II-II.q177.a2`. -/
def tax_II_II_q177_a2 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q177_a2
  , record :=
      { stId := "II-II.q177.a2", part := .II_II, question := 177, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .gratiaSermonis
  , traditioPrimaria := .paulinaEtApostolica
  , traditionesCollat := []
  , auctoritates := [.paulusApostolus]
  , modusAttributionis := .secundumStatumViaeVelPatriae
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := false }

/--
@provenance st_id="II-II.q177.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Conveniens", "Esse"]
@english_summary "Distinguishes private familiar instruction from public ecclesial teaching (`1 Cor. 14:34`, `1 Tim. 2:12`): affirms that the grace of the word of wisdom and knowledge can belong to women for private instruction while denying public preaching in the Church on grounds of order, moral prudence, and `convenienter` fitness."
-/
theorem thm_II_II_q177_a2 :
    allObjectionsCovered tax_II_II_q177_a2.record = true ∧
    coordsMatch tax_II_II_q177_a2 = true ∧
    tax_II_II_q177_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q177_a2.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_II_II_q177_a2 :=
  ⟨rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `II-II.q178.a1`. -/
def tax_II_II_q178_a1 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q178_a1
  , record :=
      { stId := "II-II.q178.a1", part := .II_II, question := 178, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1, .obj 2, .obj 3, .obj 4, .obj 5], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  , tractatus := .gratiaMiraculorum
  , traditioPrimaria := .paulinaEtApostolica
  , traditionesCollat := [.gregoriana, .augustiniana]
  , auctoritates := [.paulusApostolus, .gregoriusMagnus, .augustinus]
  , modusAttributionis := .instrumentaliterPerVirtutemDivinam
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q178.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Natura", "Motus"]
@english_summary "Non-bijective Disputatio (`RES_1->OBJ_1..5` with `DISTINGUISHED_SECUNDUM_QUID`): establishes the gratuitous grace of working miracles to confirm preached truth via sensible supernatural effects; proves that divine omnipotence cannot reside in a creature as an abiding habit, so God moves the miracle-worker's mind or body instrumentally."
-/
theorem thm_II_II_q178_a1 :
    allObjectionsCovered tax_II_II_q178_a1.record = true ∧
    coordsMatch tax_II_II_q178_a1 = true ∧
    tax_II_II_q178_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q178_a1.record.isNonBijective = true ∧
    tax_II_II_q178_a1.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_II_II_q178_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `II-II.q178.a2`. -/
def tax_II_II_q178_a2 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q178_a2
  , record :=
      { stId := "II-II.q178.a2", part := .II_II, question := 178, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 1, .obj 2, .obj 3, .obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  , tractatus := .gratiaMiraculorum
  , traditioPrimaria := .augustiniana
  , traditionesCollat := [.paulinaEtApostolica]
  , auctoritates := [.augustinus, .hieronymusEtAmbrosius, .paulusApostolus]
  , modusAttributionis := .instrumentaliterPerVirtutemDivinam
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q178.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Gratia", "Natura", "SecundumSe"]
@english_summary "Non-bijective Disputatio (`RES_4->OBJ_1..4`): distinguishes imaginary illusions and natural prodigies of demons from true miracles wrought solely by divine power; proves that true miracles confirming true faith and invoking Christ's name can be worked instrumentally by the wicked, whereas miracles attesting holiness are worked only for saints."
-/
theorem thm_II_II_q178_a2 :
    allObjectionsCovered tax_II_II_q178_a2.record = true ∧
    coordsMatch tax_II_II_q178_a2 = true ∧
    tax_II_II_q178_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q178_a2.record.isNonBijective = true ∧
    tax_II_II_q178_a2.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_II_II_q178_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `II-II.q179.a1`. -/
def tax_II_II_q179_a1 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q179_a1
  , record :=
      { stId := "II-II.q179.a1", part := .II_II, question := 179, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .divisioVitaeActivaeEtContemplativae
  , traditioPrimaria := .gregoriana
  , traditionesCollat := [.aristotelicaEthicaEtNoetica, .dionysianaEtVictorina]
  , auctoritates := [.gregoriusMagnus, .aristoteles, .dionysiusAreopagita]
  , modusAttributionis := .essentialiterInIntellectu
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q179.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "Conveniens", "Motus", "Intentio", "SecundumSe"]
@english_summary "Grounds the division of human life into active and contemplative (`convenienter dividitur`) in the principle that a living being's life is manifested by its most proper operation (`intelligere et secundum rationem agere`), distinguishing those chiefly intent on the contemplation of truth from those intent on external actions."
-/
theorem thm_II_II_q179_a1 :
    allObjectionsCovered tax_II_II_q179_a1.record = true ∧
    coordsMatch tax_II_II_q179_a1 = true ∧
    tax_II_II_q179_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q179_a1.tractatus = .divisioVitaeActivaeEtContemplativae ∧
    tax_II_II_q179_a1.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_II_II_q179_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `II-II.q179.a2`. -/
def tax_II_II_q179_a2 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q179_a2
  , record :=
      { stId := "II-II.q179.a2", part := .II_II, question := 179, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .divisioVitaeActivaeEtContemplativae
  , traditioPrimaria := .aristotelicaEthicaEtNoetica
  , traditionesCollat := [.augustiniana, .gregoriana]
  , auctoritates := [.aristoteles, .augustinus, .gregoriusMagnus]
  , modusAttributionis := .essentialiterInIntellectu
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q179.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Simpliciter", "Intentio"]
@english_summary "Demonstrates the sufficiency of the twofold division of human life from the twofold end of intellective knowledge—truth itself (contemplative) or external action (active)—excluding Aristotle's bestial life of bodily pleasure and subsuming Augustine's composite life under its two simple extremes."
-/
theorem thm_II_II_q179_a2 :
    allObjectionsCovered tax_II_II_q179_a2.record = true ∧
    coordsMatch tax_II_II_q179_a2 = true ∧
    tax_II_II_q179_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q179_a2.tractatus = .divisioVitaeActivaeEtContemplativae ∧
    tax_II_II_q179_a2.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_II_II_q179_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `II-II.q180.a1`. -/
def tax_II_II_q180_a1 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a1
  , record :=
      { stId := "II-II.q180.a1", part := .II_II, question := 180, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .gregoriana
  , traditionesCollat := [.aristotelicaEthicaEtNoetica]
  , auctoritates := [.gregoriusMagnus, .aristoteles]
  , modusAttributionis := .motivumEtTerminusInAffectu
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "Intentio", "Motus"]
@english_summary "Harmonizes Aristotle (truth as intellectual end) with Gregory (charity as contemplative essence): the contemplative life belongs to the intellect as to the essence of its act, but to the will and charity as to its moving intention and its terminating delight, which intensifies love."
-/
theorem thm_II_II_q180_a1 :
    allObjectionsCovered tax_II_II_q180_a1.record = true ∧
    coordsMatch tax_II_II_q180_a1 = true ∧
    tax_II_II_q180_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a1.modusAttributionis = .motivumEtTerminusInAffectu ∧
    tax_II_II_q180_a1.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_II_II_q180_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `II-II.q180.a2`. -/
def tax_II_II_q180_a2 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a2
  , record :=
      { stId := "II-II.q180.a2", part := .II_II, question := 180, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .aristotelicaEthicaEtNoetica
  , traditionesCollat := [.gregoriana, .augustiniana]
  , auctoritates := [.aristoteles, .gregoriusMagnus, .augustinus, .hieronymusEtAmbrosius]
  , modusAttributionis := .dispositivePerVirtutesVelEffectus
  , gradusModalis := .necessitasMetaphysica
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Intentio", "SecundumSe"]
@english_summary "Distinguishes essential from dispositive membership in the contemplative life: moral virtues belong not essentially (per Aristotle, Ethics II and X) but dispositively, by curbing impetuous passions (especially chastity) and quieting outward disturbances to preserve peace and cleanness of heart."
-/
theorem thm_II_II_q180_a2 :
    allObjectionsCovered tax_II_II_q180_a2.record = true ∧
    coordsMatch tax_II_II_q180_a2 = true ∧
    tax_II_II_q180_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a2.modusAttributionis = .dispositivePerVirtutesVelEffectus ∧
    tax_II_II_q180_a2.gradusModalis = .necessitasMetaphysica ∧
    estNecessariumMetaphysice tax_II_II_q180_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl⟩

/-- Structural and taxonomic record for `II-II.q180.a3`. -/
def tax_II_II_q180_a3 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a3
  , record :=
      { stId := "II-II.q180.a3", part := .II_II, question := 180, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .dionysianaEtVictorina
  , traditionesCollat := [.augustiniana]
  , auctoritates := [.dionysiusAreopagita, .richardusDeSanctoVictore, .bernardusClaraevallensis, .augustinus]
  , modusAttributionis := .essentialiterInIntellectu
  , gradusModalis := .exSuppositioneStatusViae
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Intentio", "Simpliciter"]
@english_summary "Contrasts angelic simple apprehension with human discursive progression (Dionysius, Div. Nom. VII): human contemplative life derives its unity from one crowning act (contemplation of truth) while embracing preparatory acts—prayer, hearing, reading, cogitation, meditation, and subsequent admiration."
-/
theorem thm_II_II_q180_a3 :
    allObjectionsCovered tax_II_II_q180_a3.record = true ∧
    coordsMatch tax_II_II_q180_a3 = true ∧
    tax_II_II_q180_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a3.traditioPrimaria = .dionysianaEtVictorina ∧
    tax_II_II_q180_a3.gradusModalis = .exSuppositioneStatusViae ∧
    ¬ estNecessariumMetaphysice tax_II_II_q180_a3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_suppositio rfl⟩

/-- Structural and taxonomic record for `II-II.q180.a4`. -/
def tax_II_II_q180_a4 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a4
  , record :=
      { stId := "II-II.q180.a4", part := .II_II, question := 180, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .augustiniana
  , traditionesCollat := [.dionysianaEtVictorina, .aristotelicaEthicaEtNoetica]
  , auctoritates := [.augustinus, .bernardusClaraevallensis, .richardusDeSanctoVictore, .aristoteles]
  , modusAttributionis := .dispositivePerVirtutesVelEffectus
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "SecundumSe", "Simpliciter"]
@english_summary "Synthesizes the fourfold order of the contemplative life (moral virtues, non-contemplative acts, contemplation of divine effects, and contemplation of divine truth itself) and maps Richard of St. Victor's six degrees of contemplation as manuductive steps from sensible creatures to God."
-/
theorem thm_II_II_q180_a4 :
    allObjectionsCovered tax_II_II_q180_a4.record = true ∧
    coordsMatch tax_II_II_q180_a4 = true ∧
    tax_II_II_q180_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a4.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_II_II_q180_a4 :=
  ⟨rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `II-II.q180.a5`. -/
def tax_II_II_q180_a5 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a5
  , record :=
      { stId := "II-II.q180.a5", part := .II_II, question := 180, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .augustiniana
  , traditionesCollat := [.gregoriana, .dionysianaEtVictorina]
  , auctoritates := [.augustinus, .gregoriusMagnus, .dionysiusAreopagita, .aristoteles]
  , modusAttributionis := .secundumStatumViaeVelPatriae
  , gradusModalis := .exSuppositioneStatusViae
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "Natura", "SecundumSe"]
@english_summary "Distinguishes being in this life actually (using bodily senses) from being in this life potentially (soul united as form while abstracted from senses and phantasms, as in Paul's rapture): proves on Augustine's and Gregory's authority that ordinary wayfarer contemplation cannot attain the vision of God's essence."
-/
theorem thm_II_II_q180_a5 :
    allObjectionsCovered tax_II_II_q180_a5.record = true ∧
    coordsMatch tax_II_II_q180_a5 = true ∧
    tax_II_II_q180_a5.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a5.modusAttributionis = .secundumStatumViaeVelPatriae ∧
    tax_II_II_q180_a5.gradusModalis = .exSuppositioneStatusViae ∧
    ¬ estNecessariumMetaphysice tax_II_II_q180_a5 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_suppositio rfl⟩

/-- Structural and taxonomic record for `II-II.q180.a6`. -/
def tax_II_II_q180_a6 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a6
  , record :=
      { stId := "II-II.q180.a6", part := .II_II, question := 180, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .dionysianaEtVictorina
  , traditionesCollat := [.aristotelicaEthicaEtNoetica]
  , auctoritates := [.dionysiusAreopagita, .richardusDeSanctoVictore, .aristoteles]
  , modusAttributionis := .essentialiterInIntellectu
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Simpliciter", "Motus", "Natura", "Conveniens"]
@english_summary "Explains Dionysius's threefold analogy of local motion (circular, straight, oblique) applied to intelligible operations (`motus ut actus perfecti`), distinguishing uniform angelic intuition from the soul's threefold concentration and subsuming Richard of St. Victor's avian motion metaphors under them."
-/
theorem thm_II_II_q180_a6 :
    allObjectionsCovered tax_II_II_q180_a6.record = true ∧
    coordsMatch tax_II_II_q180_a6 = true ∧
    tax_II_II_q180_a6.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a6.traditioPrimaria = .dionysianaEtVictorina ∧
    tax_II_II_q180_a6.gradusModalis = .convenientiaExpositiva ∧
    ¬ estNecessariumMetaphysice tax_II_II_q180_a6 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `II-II.q180.a7`. -/
def tax_II_II_q180_a7 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a7
  , record :=
      { stId := "II-II.q180.a7", part := .II_II, question := 180, article := 7
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .gregoriana
  , traditionesCollat := [.aristotelicaEthicaEtNoetica, .augustiniana]
  , auctoritates := [.gregoriusMagnus, .aristoteles, .augustinus]
  , modusAttributionis := .motivumEtTerminusInAffectu
  , gradusModalis := .convenientiaExpositiva
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "Natura", "Conveniens"]
@english_summary "Establishes a twofold delight in contemplation—from the natural fitness (`operatio sibi conveniens`) of rational knowing and from charity's union with the Beloved—surpassing all carnal pleasure and even the joy of perfect lower contemplation, notwithstanding bodily weakness or struggle in via."
-/
theorem thm_II_II_q180_a7 :
    allObjectionsCovered tax_II_II_q180_a7.record = true ∧
    coordsMatch tax_II_II_q180_a7 = true ∧
    tax_II_II_q180_a7.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a7.modusAttributionis = .motivumEtTerminusInAffectu ∧
    tax_II_II_q180_a7.gradusModalis = .convenientiaExpositiva ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, rfl, rfl, rfl, rfl, FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Structural and taxonomic record for `II-II.q180.a8`. -/
def tax_II_II_q180_a8 : DeGratiisEtStatibusTaxonomia :=
  { articulus := .II_II_q180_a8
  , record :=
      { stId := "II-II.q180.a8", part := .II_II, question := 180, article := 8
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , tractatus := .vitaContemplativa
  , traditioPrimaria := .aristotelicaEthicaEtNoetica
  , traditionesCollat := [.gregoriana, .augustiniana, .dionysianaEtVictorina]
  , auctoritates := [.aristoteles, .gregoriusMagnus, .augustinus, .dionysiusAreopagita]
  , modusAttributionis := .secundumStatumViaeVelPatriae
  , gradusModalis := .exSuppositioneStatusViae
  , admittitConcordiam := true }

/--
@provenance st_id="II-II.q180.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["QuoadNos", "SecundumSe", "Natura"]
@english_summary "Proves the continuity of the contemplative life both `secundum se` (centered on incorruptible things and free from any contrary) and `quoad nos` (arising from the incorruptible intellect without bodily fatigue), while explaining why its highest pitch cannot remain uninterrupted in mortal life."
-/
theorem thm_II_II_q180_a8 :
    allObjectionsCovered tax_II_II_q180_a8.record = true ∧
    coordsMatch tax_II_II_q180_a8 = true ∧
    tax_II_II_q180_a8.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_II_II_q180_a8.gradusModalis = .exSuppositioneStatusViae ∧
    ¬ estNecessariumMetaphysice tax_II_II_q180_a8 :=
  ⟨rfl, rfl, rfl, rfl, not_necessarium_of_suppositio rfl⟩

/-! ## Block-Wide Structural & Modal Verification (`II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus`) -/

/-- Canonical list of all 16 taxonomized articles in `II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus`. -/
def allArticles : List DeGratiisEtStatibusTaxonomia :=
  [ tax_II_II_q176_a1, tax_II_II_q176_a2
  , tax_II_II_q177_a1, tax_II_II_q177_a2
  , tax_II_II_q178_a1, tax_II_II_q178_a2
  , tax_II_II_q179_a1, tax_II_II_q179_a2
  , tax_II_II_q180_a1, tax_II_II_q180_a2, tax_II_II_q180_a3, tax_II_II_q180_a4
  , tax_II_II_q180_a5, tax_II_II_q180_a6, tax_II_II_q180_a7, tax_II_II_q180_a8 ]

theorem allArticles_count : allArticles.length = 16 := rfl

theorem allArticles_covered :
    allArticles.all (fun t => allObjectionsCovered t.record) = true := rfl

theorem allArticles_coordsMatch :
    allArticles.all coordsMatch = true := rfl

theorem allArticles_authentic_S5 :
    allArticles.all (fun t =>
      t.record.authorship == .AUTHENTIC_ST &&
      t.record.register == .S5_EXEGETICAL_HISTORICAL &&
      t.record.part == .II_II) = true := rfl

theorem allArticles_nonBijective_count :
    (allArticles.filter (fun t => t.record.isNonBijective)).length = 3 := rfl

theorem allArticles_physCosmology_count :
    (allArticles.filter (fun t => t.record.requiresPhysCosmology)).length = 0 := rfl

theorem allArticles_stIds_unique :
    (allArticles.map (fun t => t.record.stId)).eraseDups.length = 16 := rfl

/-- Block-level modal separation theorem: `II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus`
    exhibits both necessary metaphysical/ecclesial determinations (e.g. `II-II.q178.a1`, `II-II.q180.a1`)
    and non-compulsory `ex convenientia` determinations (e.g. `II-II.q176.a1`, `II-II.q179.a1`),
    and `OrdoModalis.conveniens` never collapses into `OrdoModalis.necessariumAbsolute`. -/
theorem gratiae_et_statibus_modal_separation :
    estNecessariumMetaphysice tax_II_II_q178_a1 ∧
    ¬ estNecessariumMetaphysice tax_II_II_q176_a1 ∧
    ¬ estNecessariumMetaphysice tax_II_II_q179_a1 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨Or.inl rfl, not_necessarium_of_conveniens rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

end FormalSumma.Structure.Tier3.II_II_Q176_Q180_DeGratiisGratisDatisEtStatibus
