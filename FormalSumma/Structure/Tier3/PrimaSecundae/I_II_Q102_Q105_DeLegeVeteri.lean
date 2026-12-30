import FormalSumma.Kernel.Modality
import FormalSumma.Structure.Types

/-!
@provenance st_id="I-II.q102.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Ratio", "UltimusFinis", "Conveniens", "Determinatio", "PerSe", "Intentio", "Electio", "Esse"]
@english_summary "Tier-3 S5 structural and exegetical-historical formalization of Summa Theologiae Prima Secundae, Questions 102-105 (I_II_Q102_Q105_DeLegeVeteri, 18 articles): causes, cessation, and historical status of the Old Law's ceremonial precepts (qq. 102-103) and judicial precepts (qq. 104-105), with OrdoModalis non-collapse proofs."
-/
namespace FormalSumma.Structure.Tier3.I_II_Q102_Q105_DeLegeVeteri

open FormalSumma.Kernel
open FormalSumma.Structure

/-! ## Typed Exegetical / Historical Taxonomy (`S5_EXEGETICAL_HISTORICAL`) -/

/-- Canonical enumeration of the 18 articles in `I_II_Q102_Q105_DeLegeVeteri`. -/
inductive ArticulusDeLegeVeteri where
  | I_II_q102_a1 | I_II_q102_a2 | I_II_q102_a3 | I_II_q102_a4 | I_II_q102_a5 | I_II_q102_a6
  | I_II_q103_a1 | I_II_q103_a2 | I_II_q103_a3 | I_II_q103_a4
  | I_II_q104_a1 | I_II_q104_a2 | I_II_q104_a3 | I_II_q104_a4
  | I_II_q105_a1 | I_II_q105_a2 | I_II_q105_a3 | I_II_q105_a4
  deriving DecidableEq, Repr, BEq

/-- Taxonomic division of Old Law precepts treated across `ST I-II, qq. 102-105`. -/
inductive GenusPraeceptiVeterisLegis where
  | caeremonialeInGenere
  | caeremonialeSacrificia
  | caeremonialeSacra
  | caeremonialeSacramenta
  | caeremonialeObservantiae
  | iudicialeInGenere
  | iudicialeDePrincipibus
  | iudicialeDeConvictuCivium
  | iudicialeDeExtraneis
  | iudicialeDeDomesticaConversatione
  deriving DecidableEq, Repr, BEq

/-- Exegetical-historical explanatory principle (`ratio`) adduced in the `respondeo`. -/
inductive RatioDeterminandi where
  | ordoSapientiaeDivinae
  | duplexLitteralisEtFiguralis
  | purgatioIrregularitatisCorporalis
  | mutatioStatusCultus
  | determinatioExInstitutione
  | evacuatioMortuaNonMortifera
  | ordinatioPoliticaEtOeconomica
  deriving DecidableEq, Repr, BEq

/-- Salvation-historical temporal and moral obligation status of the Old Law precepts. -/
inductive StatusHistoricalisObligandi where
  | anteLegemPerInstinctum
  | subLegeVeteriTemporalis
  | postChristumMortuaEtMortifera
  | postChristumMortuaNonMortifera
  deriving DecidableEq, Repr, BEq

/-- Modal and epistemic register of the `respondeo` determination within `S5_EXEGETICAL_HISTORICAL`. -/
inductive GradusModalisExegeseos where
  | necessitasOrdinisSapientiae
  | determinatioExSuppositioneFinis
  | convenientiaLegislativa
  deriving DecidableEq, Repr, BEq

/-- Complete typed exegetical/historical taxonomy record for an article in `I_II_Q102_Q105_DeLegeVeteri`. -/
structure LexVetusTaxonomia where
  articulus               : ArticulusDeLegeVeteri
  record                  : ArticleRecord
  genusPraecepti          : GenusPraeceptiVeterisLegis
  ratioDeterminandi       : RatioDeterminandi
  statusObligandi         : StatusHistoricalisObligandi
  gradusModalis           : GradusModalisExegeseos
  estFiguralisPerSe       : Bool
  habetVimIustificandiExSe : Bool
  deriving DecidableEq, Repr

/-- Identifies articles whose `respondeo` rests on structural necessity of divine wisdom or faith-consistency. -/
def estNecessariumInOrdineLegis (t : LexVetusTaxonomia) : Prop :=
  t.gradusModalis = .necessitasOrdinisSapientiae

/-- Identifies articles whose determination rests on legislative fittingness (`convenientia`) or positive supposition. -/
def estConvenientiaVelDeterminatio (t : LexVetusTaxonomia) : Prop :=
  t.gradusModalis = .convenientiaLegislativa ∨
  t.gradusModalis = .determinatioExSuppositioneFinis

/-- Legislative fittingness (`convenientiaLegislativa`) does not collapse into necessity of divine order. -/
theorem not_necessarium_of_conveniens {t : LexVetusTaxonomia}
    (h : t.gradusModalis = .convenientiaLegislativa) :
    ¬ estNecessariumInOrdineLegis t := by
  intro hm
  rw [estNecessariumInOrdineLegis, h] at hm
  cases hm

/-- Suppositional positive determination does not collapse into necessity of divine order. -/
theorem not_necessarium_of_determinatio {t : LexVetusTaxonomia}
    (h : t.gradusModalis = .determinatioExSuppositioneFinis) :
    ¬ estNecessariumInOrdineLegis t := by
  intro hm
  rw [estNecessariumInOrdineLegis, h] at hm
  cases hm

/-- Exact match between the `ArticulusDeLegeVeteri` constructor and the `ArticleRecord` `(question, article)` pair. -/
def coordsMatch (t : LexVetusTaxonomia) : Bool :=
  match t.articulus with
  | .I_II_q102_a1 => t.record.question == 102 && t.record.article == 1
  | .I_II_q102_a2 => t.record.question == 102 && t.record.article == 2
  | .I_II_q102_a3 => t.record.question == 102 && t.record.article == 3
  | .I_II_q102_a4 => t.record.question == 102 && t.record.article == 4
  | .I_II_q102_a5 => t.record.question == 102 && t.record.article == 5
  | .I_II_q102_a6 => t.record.question == 102 && t.record.article == 6
  | .I_II_q103_a1 => t.record.question == 103 && t.record.article == 1
  | .I_II_q103_a2 => t.record.question == 103 && t.record.article == 2
  | .I_II_q103_a3 => t.record.question == 103 && t.record.article == 3
  | .I_II_q103_a4 => t.record.question == 103 && t.record.article == 4
  | .I_II_q104_a1 => t.record.question == 104 && t.record.article == 1
  | .I_II_q104_a2 => t.record.question == 104 && t.record.article == 2
  | .I_II_q104_a3 => t.record.question == 104 && t.record.article == 3
  | .I_II_q104_a4 => t.record.question == 104 && t.record.article == 4
  | .I_II_q105_a1 => t.record.question == 105 && t.record.article == 1
  | .I_II_q105_a2 => t.record.question == 105 && t.record.article == 2
  | .I_II_q105_a3 => t.record.question == 105 && t.record.article == 3
  | .I_II_q105_a4 => t.record.question == 105 && t.record.article == 4

/-! ## Modal Grounding (`OrdoModalis`) and Non-Collapse Theorems -/

/-- Canonical `OrdoModalis` interpretation for legislative and exegetical fittingness (`ex convenientia`)
    arguments in `I_II_Q102_Q105_DeLegeVeteri`. Across `I-II.q102.a3-a6` and `I-II.q105.a1-a4`, positive
    ceremonial and judicial determinations of the Old Law are shown to be `conveniens` and `possibile`
    without collapsing into `necessariumAbsolute` (and judicial precepts may even be re-enacted or
    varied by sovereigns as positive law per `I-II.q104.a3`). -/
def lexVetusConveniensOrdo : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Kernel non-collapse theorem specialized to `I_II_Q102_Q105_DeLegeVeteri`:
    fittingness (`OrdoModalis.conveniens`) cannot universally entail `OrdoModalis.necessariumAbsolute`. -/
theorem lexVetus_conveniens_non_collapse_universal :
    ¬ (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.necessariumAbsolute p) := by
  intro hAll
  obtain ⟨M, p, hConv, hNotAbs⟩ := FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute
  exact hNotAbs (hAll M p hConv)

/-- Witnessed modal non-collapse grounded in `FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute`
    for any true fittingness thesis `p` in `DeLegeVeteri` (e.g. specific sacrificial species in `I-II.q102.a3`
    or the mixed-polity arrangement in `I-II.q105.a1`). -/
theorem lexVetus_conveniens_witness (p : Prop) (hp : p) :
    lexVetusConveniensOrdo.conveniens p ∧
    lexVetusConveniensOrdo.possibile p ∧
    ¬ lexVetusConveniensOrdo.necessariumAbsolute p ∧
    (∃ (M : OrdoModalis) (q : Prop), M.conveniens q ∧ ¬ M.necessariumAbsolute q) :=
  ⟨hp, hp, id, FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-! ## All 18 Articles of `I_II_Q102_Q105_DeLegeVeteri` -/

/-- Structural and taxonomic record for `I-II.q102.a1`. -/
def tax_I_II_q102_a1 : LexVetusTaxonomia :=
  { articulus := .I_II_q102_a1
  , record :=
      { stId := "I-II.q102.a1", part := .I_II, question := 102, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeInGenere
  , ratioDeterminandi := .ordoSapientiaeDivinae
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .necessitasOrdinisSapientiae
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q102.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "UltimusFinis", "Intentio"]
@english_summary "Establishes from Metaph. I, 2 that whatever proceeds from Divine wisdom must be ordered to a due end; hence the ceremonial precepts of the Old Law were not arbitrary but possess reasonable causes derived from their end, though their positive determinations depend on the divine will."
-/
theorem thm_I_II_q102_a1 :
    allObjectionsCovered tax_I_II_q102_a1.record = true ∧
    coordsMatch tax_I_II_q102_a1 = true ∧
    tax_I_II_q102_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q102_a1.record.authorship = .AUTHENTIC_ST ∧
    tax_I_II_q102_a1.ratioDeterminandi = .ordoSapientiaeDivinae ∧
    estNecessariumInOrdineLegis tax_I_II_q102_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Structural and taxonomic record for `I-II.q102.a2`. -/
def tax_I_II_q102_a2 : LexVetusTaxonomia :=
  { articulus := .I_II_q102_a2
  , record :=
      { stId := "I-II.q102.a2", part := .I_II, question := 102, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeInGenere
  , ratioDeterminandi := .duplexLitteralisEtFiguralis
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .determinatioExSuppositioneFinis
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q102.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "UltimusFinis", "PerSe"]
@english_summary "Demonstrates that the ceremonial precepts have a twofold cause corresponding to their twofold end: a literal cause ordered to divine worship for that time (shunning idolatry, recalling benefits, signifying divine excellence, disposing the mind) and a figurative/mystical cause foreshadowing Christ (allegorical, moral, and anagogical senses)."
-/
theorem thm_I_II_q102_a2 :
    allObjectionsCovered tax_I_II_q102_a2.record = true ∧
    coordsMatch tax_I_II_q102_a2 = true ∧
    tax_I_II_q102_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q102_a2.ratioDeterminandi = .duplexLitteralisEtFiguralis ∧
    tax_I_II_q102_a2.estFiguralisPerSe = true ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q102_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_determinatio rfl⟩

/-- Structural and taxonomic record for `I-II.q102.a3`. -/
def tax_I_II_q102_a3 : LexVetusTaxonomia :=
  { articulus := .I_II_q102_a3
  , record :=
      { stId := "I-II.q102.a3", part := .I_II, question := 102, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 14, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [ .obj 1, .obj 2, .obj 3, .obj 4, .obj 5, .obj 6, .obj 7
                         , .obj 8, .obj 9, .obj 10, .obj 11, .obj 12, .obj 13, .obj 14 ]
            , disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 6], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 7], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 8], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 9], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 10], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 11], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 12], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 13], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 14], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeSacrificia
  , ratioDeterminandi := .duplexLitteralisEtFiguralis
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q102.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "Conveniens", "UltimusFinis"]
@english_summary "Assigns fitting literal and mystical causes for the Mosaic sacrificial ceremonies (holocausts, sin-offerings, peace-offerings, animal species, and rites), resolving 14 objections via a many-to-many collective distinction (`RES_2` covering `OBJ_1..OBJ_14`) grounded in ex convenientia divine pedagogy rather than absolute necessity."
-/
theorem thm_I_II_q102_a3 :
    allObjectionsCovered tax_I_II_q102_a3.record = true ∧
    coordsMatch tax_I_II_q102_a3 = true ∧
    tax_I_II_q102_a3.record.isNonBijective = true ∧
    tax_I_II_q102_a3.genusPraecepti = .caeremonialeSacrificia ∧
    tax_I_II_q102_a3.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q102_a3 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Structural and taxonomic record for `I-II.q102.a4`. -/
def tax_I_II_q102_a4 : LexVetusTaxonomia :=
  { articulus := .I_II_q102_a4
  , record :=
      { stId := "I-II.q102.a4", part := .I_II, question := 102, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 10, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 6], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 7], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 8], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 9], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 10], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeSacra
  , ratioDeterminandi := .duplexLitteralisEtFiguralis
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q102.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "Conveniens", "Determinatio"]
@english_summary "Explains the ceremonies pertaining to holy things (tabernacle, ark, sanctuary vessels, times, and vestments) from human reverence requiring distinction from common things and determinate figuration of Christ's mysteries."
-/
theorem thm_I_II_q102_a4 :
    allObjectionsCovered tax_I_II_q102_a4.record = true ∧
    coordsMatch tax_I_II_q102_a4 = true ∧
    tax_I_II_q102_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q102_a4.genusPraecepti = .caeremonialeSacra ∧
    tax_I_II_q102_a4.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q102_a4 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I-II.q102.a5`. -/
def tax_I_II_q102_a5 : LexVetusTaxonomia :=
  { articulus := .I_II_q102_a5
  , record :=
      { stId := "I-II.q102.a5", part := .I_II, question := 102, article := 5
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 10, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 5], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 6], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 7], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 8, .obj 9], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 10], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := true, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeSacramenta
  , ratioDeterminandi := .duplexLitteralisEtFiguralis
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q102.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "Conveniens", "Determinatio"]
@english_summary "Accounts for the Old Law's sacraments (circumcision, paschal lamb, priestly consecration, legal purifications from corporal irregularity) across both the whole people and Levitical ministers, resolving 10 objections in 9 replies (`RES_8` merging `OBJ_8` and `OBJ_9`)."
-/
theorem thm_I_II_q102_a5 :
    allObjectionsCovered tax_I_II_q102_a5.record = true ∧
    coordsMatch tax_I_II_q102_a5 = true ∧
    tax_I_II_q102_a5.record.isNonBijective = true ∧
    tax_I_II_q102_a5.genusPraecepti = .caeremonialeSacramenta ∧
    tax_I_II_q102_a5.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q102_a5 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I-II.q102.a6`. -/
def tax_I_II_q102_a6 : LexVetusTaxonomia :=
  { articulus := .I_II_q102_a6
  , record :=
      { stId := "I-II.q102.a6", part := .I_II, question := 102, article := 6
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 11, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 6], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 7], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 8], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 9], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 10], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 11], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeObservantiae
  , ratioDeterminandi := .duplexLitteralisEtFiguralis
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q102.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Electio", "Conveniens", "Ratio"]
@english_summary "Shows that the ceremonial observances of Israel's daily life (dietary prohibitions, clothing, mingled seeds, fringes) befitted a people specially chosen (`electio`) for divine worship and figuratively signified the Christian moral life."
-/
theorem thm_I_II_q102_a6 :
    allObjectionsCovered tax_I_II_q102_a6.record = true ∧
    coordsMatch tax_I_II_q102_a6 = true ∧
    tax_I_II_q102_a6.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q102_a6.genusPraecepti = .caeremonialeObservantiae ∧
    tax_I_II_q102_a6.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q102_a6 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I-II.q103.a1`. -/
def tax_I_II_q103_a1 : LexVetusTaxonomia :=
  { articulus := .I_II_q103_a1
  , record :=
      { stId := "I-II.q103.a1", part := .I_II, question := 103, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeInGenere
  , ratioDeterminandi := .duplexLitteralisEtFiguralis
  , statusObligandi := .anteLegemPerInstinctum
  , gradusModalis := .determinatioExSuppositioneFinis
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Determinatio", "Conveniens"]
@english_summary "Distinguishes pre-Mosaic ceremonies from the legal ceremonies of the Old Law: before the Law, devout worshippers and prophets fixed external worship not by statutory precept of a written law (`lex`) but by human devotion and heavenly prophetic instinct (`quasi lex privata`)."
-/
theorem thm_I_II_q103_a1 :
    allObjectionsCovered tax_I_II_q103_a1.record = true ∧
    coordsMatch tax_I_II_q103_a1 = true ∧
    tax_I_II_q103_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q103_a1.statusObligandi = .anteLegemPerInstinctum ∧
    tax_I_II_q103_a1.gradusModalis = .determinatioExSuppositioneFinis ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q103_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_determinatio rfl⟩

/-- Structural and taxonomic record for `I-II.q103.a2`. -/
def tax_I_II_q103_a2 : LexVetusTaxonomia :=
  { articulus := .I_II_q103_a2
  , record :=
      { stId := "I-II.q103.a2", part := .I_II, question := 103, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeInGenere
  , ratioDeterminandi := .purgatioIrregularitatisCorporalis
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .determinatioExSuppositioneFinis
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q103.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "PerSe", "Esse"]
@english_summary "Separates spiritual uncleanness of sin from corporal legal irregularity: Old Law ceremonies cleansed the flesh as 'justices of the flesh' (Heb. 9:10-13) but had no intrinsic power (`per se`) to justify the soul from sin, except through faith in Christ whom they signified (with circumcision conferring grace from faith)."
-/
theorem thm_I_II_q103_a2 :
    allObjectionsCovered tax_I_II_q103_a2.record = true ∧
    coordsMatch tax_I_II_q103_a2 = true ∧
    tax_I_II_q103_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q103_a2.ratioDeterminandi = .purgatioIrregularitatisCorporalis ∧
    tax_I_II_q103_a2.habetVimIustificandiExSe = false ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q103_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_determinatio rfl⟩

/-- Structural and taxonomic record for `I-II.q103.a3`. -/
def tax_I_II_q103_a3 : LexVetusTaxonomia :=
  { articulus := .I_II_q103_a3
  , record :=
      { stId := "I-II.q103.a3", part := .I_II, question := 103, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 4, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeInGenere
  , ratioDeterminandi := .mutatioStatusCultus
  , statusObligandi := .postChristumMortuaEtMortifera
  , gradusModalis := .necessitasOrdinisSapientiae
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q103.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "UltimusFinis"]
@english_summary "Proves that Old Law ceremonies ceased at the coming of Christ because external worship must correspond proportionally to the threefold state of interior worship (faith/hope in things to come under the Old Law, present grace under the New Law, and open possession in Beatitude)."
-/
theorem thm_I_II_q103_a3 :
    allObjectionsCovered tax_I_II_q103_a3.record = true ∧
    coordsMatch tax_I_II_q103_a3 = true ∧
    tax_I_II_q103_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q103_a3.ratioDeterminandi = .mutatioStatusCultus ∧
    tax_I_II_q103_a3.statusObligandi = .postChristumMortuaEtMortifera ∧
    estNecessariumInOrdineLegis tax_I_II_q103_a3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Structural and taxonomic record for `I-II.q103.a4`. -/
def tax_I_II_q103_a4 : LexVetusTaxonomia :=
  { articulus := .I_II_q103_a4
  , record :=
      { stId := "I-II.q103.a4", part := .I_II, question := 103, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .caeremonialeInGenere
  , ratioDeterminandi := .mutatioStatusCultus
  , statusObligandi := .postChristumMortuaEtMortifera
  , gradusModalis := .necessitasOrdinisSapientiae
  , estFiguralisPerSe := true
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q103.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "Ratio", "Intentio"]
@english_summary "Demonstrates that observing Old Law ceremonies after Christ's Passion and the Gospel's promulgation is a mortal sin, because ceremonies are professions of faith by deeds, and signifying Christ as still to come constitutes a false profession of faith (Augustine's threefold temporal distinction: dead, deadly, and tolerated transition)."
-/
theorem thm_I_II_q103_a4 :
    allObjectionsCovered tax_I_II_q103_a4.record = true ∧
    coordsMatch tax_I_II_q103_a4 = true ∧
    tax_I_II_q103_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q103_a4.statusObligandi = .postChristumMortuaEtMortifera ∧
    tax_I_II_q103_a4.estFiguralisPerSe = true ∧
    estNecessariumInOrdineLegis tax_I_II_q103_a4 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Structural and taxonomic record for `I-II.q104.a1`. -/
def tax_I_II_q104_a1 : LexVetusTaxonomia :=
  { articulus := .I_II_q104_a1
  , record :=
      { stId := "I-II.q104.a1", part := .I_II, question := 104, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeInGenere
  , ratioDeterminandi := .determinatioExInstitutione
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .necessitasOrdinisSapientiae
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q104.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Determinatio", "Ratio"]
@english_summary "Defines judicial precepts by two formal conditions distinguishing them from moral and ceremonial precepts: they regulate man's relations to his neighbor (`ordinatio ad proximum`) and derive binding force not solely from natural reason's dictate but from positive divine institution (`determinatio`)."
-/
theorem thm_I_II_q104_a1 :
    allObjectionsCovered tax_I_II_q104_a1.record = true ∧
    coordsMatch tax_I_II_q104_a1 = true ∧
    tax_I_II_q104_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q104_a1.genusPraecepti = .iudicialeInGenere ∧
    tax_I_II_q104_a1.estFiguralisPerSe = false ∧
    estNecessariumInOrdineLegis tax_I_II_q104_a1 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Structural and taxonomic record for `I-II.q104.a2`. -/
def tax_I_II_q104_a2 : LexVetusTaxonomia :=
  { articulus := .I_II_q104_a2
  , record :=
      { stId := "I-II.q104.a2", part := .I_II, question := 104, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeInGenere
  , ratioDeterminandi := .determinatioExInstitutione
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .determinatioExSuppositioneFinis
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q104.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["LexVetus", "PerSe", "Ratio", "Intentio"]
@english_summary "Distinguishes two modes of figuration: ceremonial precepts are figurative primarily and of themselves (`primo et per se`), whereas judicial precepts were instituted principally to order Israel's polity in justice and equity and are figurative only consequently (`ex consequenti`)."
-/
theorem thm_I_II_q104_a2 :
    allObjectionsCovered tax_I_II_q104_a2.record = true ∧
    coordsMatch tax_I_II_q104_a2 = true ∧
    tax_I_II_q104_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q104_a2.estFiguralisPerSe = false ∧
    tax_I_II_q104_a2.gradusModalis = .determinatioExSuppositioneFinis ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q104_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_determinatio rfl⟩

/-- Structural and taxonomic record for `I-II.q104.a3`. -/
def tax_I_II_q104_a3 : LexVetusTaxonomia :=
  { articulus := .I_II_q104_a3
  , record :=
      { stId := "I-II.q104.a3", part := .I_II, question := 104, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeInGenere
  , ratioDeterminandi := .evacuatioMortuaNonMortifera
  , statusObligandi := .postChristumMortuaNonMortifera
  , gradusModalis := .necessitasOrdinisSapientiae
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q104.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Intentio", "PerSe"]
@english_summary "Establishes the asymmetric annulment of judicial vs. ceremonial precepts: because judicial precepts were not instituted `per se` to signify Christ as yet to come, after Christ's coming they are dead (`mortua`, lacking Old Law binding force) yet not deadly (`non mortifera`) if enacted by a ruler as civil law, unless observed as still binding by Mosaic institution."
-/
theorem thm_I_II_q104_a3 :
    allObjectionsCovered tax_I_II_q104_a3.record = true ∧
    coordsMatch tax_I_II_q104_a3 = true ∧
    tax_I_II_q104_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q104_a3.ratioDeterminandi = .evacuatioMortuaNonMortifera ∧
    tax_I_II_q104_a3.statusObligandi = .postChristumMortuaNonMortifera ∧
    estNecessariumInOrdineLegis tax_I_II_q104_a3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Structural and taxonomic record for `I-II.q104.a4`. -/
def tax_I_II_q104_a4 : LexVetusTaxonomia :=
  { articulus := .I_II_q104_a4
  , record :=
      { stId := "I-II.q104.a4", part := .I_II, question := 104, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 3, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeInGenere
  , ratioDeterminandi := .determinatioExInstitutione
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .determinatioExSuppositioneFinis
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q104.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Ratio"]
@english_summary "Divides the judicial precepts systematically according to the four orders of human society: (1) sovereign to subjects, (2) citizens among themselves, (3) citizens toward foreigners, and (4) domestic household members."
-/
theorem thm_I_II_q104_a4 :
    allObjectionsCovered tax_I_II_q104_a4.record = true ∧
    coordsMatch tax_I_II_q104_a4 = true ∧
    tax_I_II_q104_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q104_a4.genusPraecepti = .iudicialeInGenere ∧
    tax_I_II_q104_a4.gradusModalis = .determinatioExSuppositioneFinis ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q104_a4 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_determinatio rfl⟩

/-- Structural and taxonomic record for `I-II.q105.a1`. -/
def tax_I_II_q105_a1 : LexVetusTaxonomia :=
  { articulus := .I_II_q105_a1
  , record :=
      { stId := "I-II.q105.a1", part := .I_II, question := 105, article := 1
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 5, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeDePrincipibus
  , ratioDeterminandi := .ordinatioPoliticaEtOeconomica
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Electio", "Conveniens", "Ratio"]
@english_summary "Evaluates the Mosaic constitution concerning rulers via Aristotle's Politics as a fitting mixed regime combining monarchy (Moses/successors), aristocracy (seventy-two elders), and democracy (popular eligibility and election `electio`), tempered against tyranny by divine reservation and kingly law."
-/
theorem thm_I_II_q105_a1 :
    allObjectionsCovered tax_I_II_q105_a1.record = true ∧
    coordsMatch tax_I_II_q105_a1 = true ∧
    tax_I_II_q105_a1.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q105_a1.genusPraecepti = .iudicialeDePrincipibus ∧
    tax_I_II_q105_a1.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q105_a1 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

/-- Structural and taxonomic record for `I-II.q105.a2`. -/
def tax_I_II_q105_a2 : LexVetusTaxonomia :=
  { articulus := .I_II_q105_a2
  , record :=
      { stId := "I-II.q105.a2", part := .I_II, question := 105, article := 2
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 12, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 6], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 7], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 8], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 9], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 10], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 11], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 12], disposition := .DISTINGUISHED_SECUNDUM_QUID } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeDeConvictuCivium
  , ratioDeterminandi := .ordinatioPoliticaEtOeconomica
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q105.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Ratio", "Conveniens", "Determinatio"]
@english_summary "Shows the suitability of the Mosaic civic judicial precepts across both judicial authority (judges, testimony, proportional punishments) and private voluntary commerce (inheritance, jubilee land stability, loans, pledges, deposits, wages), resolving 12 objections."
-/
theorem thm_I_II_q105_a2 :
    allObjectionsCovered tax_I_II_q105_a2.record = true ∧
    coordsMatch tax_I_II_q105_a2 = true ∧
    tax_I_II_q105_a2.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q105_a2.genusPraecepti = .iudicialeDeConvictuCivium ∧
    tax_I_II_q105_a2.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q105_a2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I-II.q105.a3`. -/
def tax_I_II_q105_a3 : LexVetusTaxonomia :=
  { articulus := .I_II_q105_a3
  , record :=
      { stId := "I-II.q105.a3", part := .I_II, question := 105, article := 3
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 6, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 6], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeDeExtraneis
  , ratioDeterminandi := .ordinatioPoliticaEtOeconomica
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q105.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Conveniens", "Ratio"]
@english_summary "Defends the fittingness of the Old Law's precepts regarding foreigners in both peaceful relations (hospitality to travelers/strangers, graduated admission to citizenship by generations per Politics III) and hostile relations (just war conditions, offers of peace, restraint)."
-/
theorem thm_I_II_q105_a3 :
    allObjectionsCovered tax_I_II_q105_a3.record = true ∧
    coordsMatch tax_I_II_q105_a3 = true ∧
    tax_I_II_q105_a3.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q105_a3.genusPraecepti = .iudicialeDeExtraneis ∧
    tax_I_II_q105_a3.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q105_a3 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-- Structural and taxonomic record for `I-II.q105.a4`. -/
def tax_I_II_q105_a4 : LexVetusTaxonomia :=
  { articulus := .I_II_q105_a4
  , record :=
      { stId := "I-II.q105.a4", part := .I_II, question := 105, article := 4
      , authorship := .AUTHENTIC_ST, register := .S5_EXEGETICAL_HISTORICAL
      , numObjections := 9, numSedContra := 1
      , resolutions :=
          [ { targets := [.obj 1], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 2], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 3], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 4], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 5], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 6], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 7], disposition := .REFUTED_PREMISE }
          , { targets := [.obj 8], disposition := .DISTINGUISHED_SECUNDUM_QUID }
          , { targets := [.obj 9], disposition := .REFUTED_PREMISE } ]
      , directRespondeoTargets := []
      , isNonBijective := false, requiresPhysCosmology := false }
  , genusPraecepti := .iudicialeDeDomesticaConversatione
  , ratioDeterminandi := .ordinatioPoliticaEtOeconomica
  , statusObligandi := .subLegeVeteriTemporalis
  , gradusModalis := .convenientiaLegislativa
  , estFiguralisPerSe := false
  , habetVimIustificandiExSe := false }

/--
@provenance st_id="I-II.q105.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Lex", "LexVetus", "Conveniens", "Ratio"]
@english_summary "Organizes the Old Law's household precepts around the three Aristotelian domestic relations (master-servant, husband-wife, father-son) serving individual and species preservation, accounting for historical concessions such as the bill of divorce."
-/
theorem thm_I_II_q105_a4 :
    allObjectionsCovered tax_I_II_q105_a4.record = true ∧
    coordsMatch tax_I_II_q105_a4 = true ∧
    tax_I_II_q105_a4.record.register = .S5_EXEGETICAL_HISTORICAL ∧
    tax_I_II_q105_a4.genusPraecepti = .iudicialeDeDomesticaConversatione ∧
    tax_I_II_q105_a4.gradusModalis = .convenientiaLegislativa ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q105_a4 :=
  ⟨rfl, rfl, rfl, rfl, rfl, not_necessarium_of_conveniens rfl⟩

/-! ## Block-Wide Structural & Modal Verification (`I_II_Q102_Q105_DeLegeVeteri`) -/

/-- Canonical list of all 18 taxonomized articles in `I_II_Q102_Q105_DeLegeVeteri`. -/
def allArticles : List LexVetusTaxonomia :=
  [ tax_I_II_q102_a1, tax_I_II_q102_a2, tax_I_II_q102_a3, tax_I_II_q102_a4, tax_I_II_q102_a5, tax_I_II_q102_a6
  , tax_I_II_q103_a1, tax_I_II_q103_a2, tax_I_II_q103_a3, tax_I_II_q103_a4
  , tax_I_II_q104_a1, tax_I_II_q104_a2, tax_I_II_q104_a3, tax_I_II_q104_a4
  , tax_I_II_q105_a1, tax_I_II_q105_a2, tax_I_II_q105_a3, tax_I_II_q105_a4 ]

theorem allArticles_count : allArticles.length = 18 := rfl

theorem allArticles_covered :
    allArticles.all (fun t => allObjectionsCovered t.record) = true := rfl

theorem allArticles_coordsMatch :
    allArticles.all coordsMatch = true := rfl

theorem allArticles_authentic_S5 :
    allArticles.all (fun t =>
      t.record.authorship == .AUTHENTIC_ST &&
      t.record.register == .S5_EXEGETICAL_HISTORICAL &&
      t.record.part == .I_II) = true := rfl

theorem allArticles_nonBijective_count :
    (allArticles.filter (fun t => t.record.isNonBijective)).length = 2 := rfl

theorem allArticles_physCosmology_count :
    (allArticles.filter (fun t => t.record.requiresPhysCosmology)).length = 0 := rfl

theorem allArticles_stIds_unique :
    (allArticles.map (fun t => t.record.stId)).eraseDups.length = 18 := rfl

/-- Structural separation between ceremonial precepts (`estFiguralisPerSe = true`, dead and deadly
    post-Christum in `I-II.q103.a4`) and judicial precepts (`estFiguralisPerSe = false`, dead
    but not deadly post-Christum in `I-II.q104.a3`). -/
theorem ceremonial_vs_judicial_post_christum :
    tax_I_II_q103_a4.estFiguralisPerSe = true ∧
    tax_I_II_q103_a4.statusObligandi = .postChristumMortuaEtMortifera ∧
    tax_I_II_q104_a3.estFiguralisPerSe = false ∧
    tax_I_II_q104_a3.statusObligandi = .postChristumMortuaNonMortifera :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Block-level modal separation theorem: `I_II_Q102_Q105_DeLegeVeteri` contains both
    order-of-wisdom necessities (e.g. `I-II.q102.a1`, `I-II.q103.a4`) and non-compulsory
    `ex convenientia` legislative determinations (e.g. `I-II.q102.a3`, `I-II.q105.a1`),
    and `conveniens` never collapses into `necessariumAbsolute` under `OrdoModalis`. -/
theorem lexVetus_modal_separation :
    estNecessariumInOrdineLegis tax_I_II_q102_a1 ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q102_a3 ∧
    ¬ estNecessariumInOrdineLegis tax_I_II_q105_a1 ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ⟨rfl, not_necessarium_of_conveniens rfl, not_necessarium_of_conveniens rfl,
   FormalSumma.Kernel.conveniens_non_est_necessariumAbsolute⟩

end FormalSumma.Structure.Tier3.I_II_Q102_Q105_DeLegeVeteri
