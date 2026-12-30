import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I.q4.a1..I.q8.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Perfectio", "ActusPurus", "IpsumEsseSubsistens", "Similitudo", "AnalogiaEntis", "Bonum", "Ens", "IdemRe", "DifferensRatione", "CausaFinalis", "Modus", "Species", "Ordo", "Honestum", "Utile", "Delectabile", "SummumBonum", "Infinitum", "Magnitudo", "Multitudo", "Ubique", "PerEssentiam", "PerPraesentiam", "PerPotentiam"]
@english_summary "BlindB pure specification module for ST I, qq. 4-8 (De Deo Uno: divine perfection, goodness in general, divine goodness, divine infinity, and the existence of God in things), including explicit non-bijective Disputatio encodings for I.q4.a1, I.q4.a2, I.q4.a3, I.q6.a4, I.q7.a1, and I.q8.a1."
-/

namespace FormalSumma.BlindB.I_Q04_Q08_DeDeoUno

open FormalSumma.Kernel

/-- Threefold division of created/human goodness (`ST I, q. 5, a. 6`). -/
inductive DivisioBoni where
  | honestum
  | utile
  | delectabile
  deriving DecidableEq, Repr

/-- Aristotelian-Thomistic causal modes referenced in `ST I, q. 5, a. 4` and `q. 6, a. 4`. -/
inductive ModusCausae where
  | causaFinalis
  | causaFormalis
  | causaEfficiens
  | causaMaterialis
  | causaExemplaris
  deriving DecidableEq, Repr

/-- Modes of likeness between creatures and God (`ST I, q. 4, a. 3`). -/
inductive GenusSimilitudinis where
  | secundumSpeciem
  | secundumGenus
  | secundumAnalogiamEsse
  deriving DecidableEq, Repr

/-- Distinctions of infinity (`ST I, q. 7, aa. 1-4`). -/
inductive ModusInfinitatis where
  | secundumEssentiam
  | secundumMateriam
  | secundumMagnitudinem
  | secundumMultitudinemActu
  | secundumMultitudinemPotentia
  deriving DecidableEq, Repr

/-- Ways of existing in a thing (`ST I, q. 8, a. 1`). -/
inductive LocusInRe where
  | utParsEssentiae
  | utAccidens
  | utAgensCausansEsse
  | utCircumscriptus
  deriving DecidableEq, Repr

/-- Threefold mode of divine ubiquity (`ST I, q. 8, a. 3`). -/
inductive ModusUbique where
  | perPotentiam
  | perPraesentiam
  | perEssentiam
  deriving DecidableEq, Repr

/-- Classification of a Scholastic `ad` reply status in a Disputatio map. -/
inductive StatusObiectionis where
  | REFUTED_PREMISE
  | DISTINGUISHED_SECUNDUM_QUID
  | CONCEDED_SECUNDUM_QUID
  deriving DecidableEq, Repr

/-- Directed link from a reply (`RES_k`) to an objection (`OBJ_j`) with its dialectical status. -/
structure DisputatioLink where
  resId  : String
  objId  : String
  status : StatusObiectionis
  deriving DecidableEq, Repr

/-- Explicit structural encoding of an article's Disputatio topology (handling many-to-many and direct-respondeo replies). -/
structure DisputatioArticulus where
  stId         : String
  numObj       : Nat
  numSc        : Nat
  numRes       : Nat
  links        : List DisputatioLink
  directResp   : List String
  nonBijectiva : Bool
  deriving DecidableEq, Repr

/-- Structural validity predicate for non-bijective Disputatio articles. -/
def disputatioNonBijectivaValida (d : DisputatioArticulus) : Prop :=
  d.nonBijectiva = true ∧
    (d.numRes ≠ d.numObj ∨
     d.links.length > d.numRes ∨
     d.links.any (fun l => l.status == StatusObiectionis.CONCEDED_SECUNDUM_QUID) = true)

/-- Explicit non-bijective Disputatio map for `I.q4.a1`: `RES_3` refutes `OBJ_1`, `OBJ_2`, and `OBJ_3`. -/
def disputatio_I_q4_a1 : DisputatioArticulus :=
  { stId := "I.q4.a1"
    numObj := 3
    numSc := 1
    numRes := 3
    links :=
      [ ⟨"RES_1", "OBJ_1", StatusObiectionis.DISTINGUISHED_SECUNDUM_QUID⟩
      , ⟨"RES_2", "OBJ_2", StatusObiectionis.DISTINGUISHED_SECUNDUM_QUID⟩
      , ⟨"RES_3", "OBJ_1", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_3", "OBJ_2", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_3", "OBJ_3", StatusObiectionis.REFUTED_PREMISE⟩ ]
    directResp := []
    nonBijectiva := true }

/-- Explicit non-bijective Disputatio map for `I.q4.a2`: `OBJ_2` is answered directly in the `respondeo`. -/
def disputatio_I_q4_a2 : DisputatioArticulus :=
  { stId := "I.q4.a2"
    numObj := 3
    numSc := 1
    numRes := 2
    links :=
      [ ⟨"RES_1", "OBJ_1", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_2", "OBJ_3", StatusObiectionis.REFUTED_PREMISE⟩ ]
    directResp := ["OBJ_2"]
    nonBijectiva := true }

/-- Explicit non-bijective Disputatio map for `I.q4.a3`: `RES_4` concedes `OBJ_4` `secundum quid`. -/
def disputatio_I_q4_a3 : DisputatioArticulus :=
  { stId := "I.q4.a3"
    numObj := 4
    numSc := 1
    numRes := 4
    links :=
      [ ⟨"RES_1", "OBJ_1", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_2", "OBJ_2", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_3", "OBJ_3", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_4", "OBJ_4", StatusObiectionis.CONCEDED_SECUNDUM_QUID⟩ ]
    directResp := []
    nonBijectiva := true }

/-- Explicit non-bijective Disputatio map for `I.q6.a4`: zero separate `ad` replies; both `OBJ_1` and `OBJ_2` answered directly in the `respondeo`. -/
def disputatio_I_q6_a4 : DisputatioArticulus :=
  { stId := "I.q6.a4"
    numObj := 2
    numSc := 1
    numRes := 0
    links := []
    directResp := ["OBJ_1", "OBJ_2"]
    nonBijectiva := true }

/-- Explicit non-bijective Disputatio map for `I.q7.a1`: `OBJ_1` answered directly in the `respondeo`. -/
def disputatio_I_q7_a1 : DisputatioArticulus :=
  { stId := "I.q7.a1"
    numObj := 3
    numSc := 1
    numRes := 2
    links :=
      [ ⟨"RES_1", "OBJ_2", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_2", "OBJ_3", StatusObiectionis.DISTINGUISHED_SECUNDUM_QUID⟩ ]
    directResp := ["OBJ_1"]
    nonBijectiva := true }

/-- Explicit non-bijective Disputatio map for `I.q8.a1`: `RES_4` concedes `OBJ_4` `secundum quid`. -/
def disputatio_I_q8_a1 : DisputatioArticulus :=
  { stId := "I.q8.a1"
    numObj := 4
    numSc := 1
    numRes := 4
    links :=
      [ ⟨"RES_1", "OBJ_1", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_2", "OBJ_2", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_3", "OBJ_3", StatusObiectionis.REFUTED_PREMISE⟩
      , ⟨"RES_4", "OBJ_4", StatusObiectionis.CONCEDED_SECUNDUM_QUID⟩ ]
    directResp := []
    nonBijectiva := true }

/-- Core specification structure for `ST I, qq. 4-8` (`De Deo Uno`: perfection, goodness, infinity, and omnipresence). -/
structure SpecI_Q04_Q08_DeDeoUno (U : Type) where
  ontologia                        : OntologiaPrima U
  modalis                          : OrdoModalis
  ratioEns                         : Ratio
  ratioBonum                       : Ratio
  distinctioEnsBonum               : DistinctioReEtRatione Ratio
  estDeus                          : U → Prop
  estCreatura                      : U → Prop
  estIpsumEsseSubsistens           : U → Prop
  esseParticipatum                 : U → Prop
  inActu                           : U → Prop
  maximeInActu                     : U → Prop
  perfectum                        : QualifiedPred U Ratio
  maximePerfectum                  : U → Prop
  perfectioCreaturae               : Ratio → Prop
  habetPerfectionem                : U → Ratio → Prop
  habetPerfectionemSupereminenter  : U → Ratio → Prop
  similis                          : U → U → GenusSimilitudinis → Prop
  ens                              : U → Prop
  bonum                            : U → Prop
  appetibile                       : U → Prop
  priorSecundumRationem            : Ratio → Ratio → Prop
  habetCausalitatem                : U → ModusCausae → Prop
  primaInIntentione                : U → Prop
  ultimaInExecutione               : U → Prop
  habetModum                       : U → Prop
  habetSpeciem                     : U → Prop
  habetOrdinem                     : U → Prop
  bonumHumanum                     : U → Prop
  secundumDivisionemBoni           : U → DivisioBoni → Prop
  summumBonum                      : QualifiedPred U Ratio
  bonumPerEssentiam                : U → Prop
  bonumPerParticipationem          : U → Prop
  bonumPropriumInhaerens           : U → Prop
  denominaturBonaABonitateDivina   : U → U → Prop
  infinitum                        : ModusInfinitatis → U → Prop
  infinitumSecundumQuid            : Ratio → U → Prop
  estFormaLimitata                 : U → Prop
  magnitudo                        : U → Prop
  multitudo                        : U → Prop
  estCausaEsse                     : U → U → Prop
  conservatInEsse                  : U → U → Prop
  estIn                            : U → U → LocusInRe → Prop
  intimePraesens                   : U → U → Prop
  estLocus                         : U → Prop
  ubique                           : QualifiedPred U Ratio
  ubiquePer                        : U → ModusUbique → Prop
  subiectumPotentiae               : U → U → Prop
  apertumScientiae                 : U → U → Prop
  circumscriptus                   : U → Prop
  primarioEtPerSe                  : U → Prop
  nonBijectivaMap                  : List DisputatioArticulus
  deus_actusPurus                  : ∀ g, estDeus g ↔ ontologia.gradus g = GradusEntis.actusPurusDeus
  creatura_non_deus                : ∀ x, estCreatura x → ¬ estDeus x
  nonBijectiva_exact               :
    nonBijectivaMap =
      [ disputatio_I_q4_a1
      , disputatio_I_q4_a2
      , disputatio_I_q4_a3
      , disputatio_I_q6_a4
      , disputatio_I_q7_a1
      , disputatio_I_q8_a1 ]

/--
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Perfectum", "InActu", "PotentiaPassiva", "MateriaPrima", "Simpliciter"]
@english_summary "God is maximally perfect because perfection follows actuality and God, as pure act without passive potency or prime matter, is maximally in act. Non-bijective Disputatio: RES_3 refutes OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_I_q4_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  disputatioNonBijectivaValida disputatio_I_q4_a1 ∧
  (∀ x, S.inActu x → S.perfectum.simpliciter x) ∧
  (∀ g, S.estDeus g →
    S.inActu g ∧
    S.maximeInActu g ∧
    ¬ S.ontologia.habetPotentiamPass g ∧
    ¬ S.ontologia.materiaPrima g ∧
    S.perfectum.simpliciter g ∧
    S.maximePerfectum g)

/--
@provenance st_id="I.q4.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IpsumEsseSubsistens", "Perfectio", "CausaEfficiens", "Simpliciter", "Supereminenter"]
@english_summary "The perfections of all created things pre-exist in God supereminently, both as the first effective cause and as subsisting being itself containing the entire perfection of being. Non-bijective Disputatio: OBJ_2 is answered directly in the respondeo."
-/
def thesis_I_q4_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  disputatioNonBijectivaValida disputatio_I_q4_a2 ∧
  "OBJ_2" ∈ disputatio_I_q4_a2.directResp ∧
  (∀ g, S.estDeus g →
    S.estIpsumEsseSubsistens g ∧
    S.habetCausalitatem g ModusCausae.causaEfficiens ∧
    (∀ p : Ratio, S.perfectioCreaturae p →
      S.habetPerfectionem g p ∧ S.habetPerfectionemSupereminenter g p))

/--
@provenance st_id="I.q4.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Similitudo", "AnalogiaEntis", "Esse", "SecundumSpeciem", "SecundumGenus", "ConcedereSecundumQuid"]
@english_summary "Creatures are like God neither specifically nor generically, but only according to analogy of being as effects sharing in esse; God is not said to be like creatures. Non-bijective Disputatio: RES_4 concedes OBJ_4 secundum quid."
-/
def thesis_I_q4_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  disputatioNonBijectivaValida disputatio_I_q4_a3 ∧
  (∀ g x, S.estDeus g → S.estCreatura x →
    ¬ S.similis x g GenusSimilitudinis.secundumSpeciem ∧
    ¬ S.similis x g GenusSimilitudinis.secundumGenus ∧
    S.similis x g GenusSimilitudinis.secundumAnalogiamEsse ∧
    ¬ S.similis g x GenusSimilitudinis.secundumAnalogiamEsse)

/--
@provenance st_id="I.q5.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Ens", "IdemRe", "DifferensRatione", "Appetibile", "Perfectum"]
@english_summary "Goodness and being are really the same and differ only in notion, since goodness expresses the ratio of appetibility which follows perfection and actuality."
-/
def thesis_I_q5_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.distinctioEnsBonum.idemRe S.ratioEns S.ratioBonum ∧
  S.distinctioEnsBonum.differensRatione S.ratioEns S.ratioBonum ∧
  (∀ x, (S.bonum x ↔ S.ens x) ∧ (S.bonum x ↔ S.appetibile x))

/--
@provenance st_id="I.q5.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "Ratio", "PriorSecundumRationem"]
@english_summary "In notion being is strictly prior to goodness, because being is the first object conceived by the intellect and is presupposed by the ratio of goodness."
-/
def thesis_I_q5_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.priorSecundumRationem S.ratioEns S.ratioBonum ∧
  ¬ S.priorSecundumRationem S.ratioBonum S.ratioEns

/--
@provenance st_id="I.q5.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "InActu", "Perfectum", "Simpliciter"]
@english_summary "Every being, insofar as it is a being, is in act and therefore in some way perfect and good."
-/
def thesis_I_q5_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x, S.ens x → S.inActu x ∧ S.bonum x

/--
@provenance st_id="I.q5.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "CausaFinalis", "Appetibile", "CausaFormalis", "CausaEfficiens"]
@english_summary "Because goodness is what all things desire, the ratio of goodness primarily implies the aspect of a final cause, first in intention and last in execution."
-/
def thesis_I_q5_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x, S.bonum x →
    S.appetibile x ∧
    S.habetCausalitatem x ModusCausae.causaFinalis ∧
    S.primaInIntentione x ∧
    S.ultimaInExecutione x

/--
@provenance st_id="I.q5.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Bonum", "Modus", "Species", "Ordo", "Perfectum"]
@english_summary "The ratio of goodness in things consists in mode, species, and order, corresponding to measure/commensuration, specifying form, and inclination toward the end."
-/
def thesis_I_q5_a5 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x, S.bonum x ↔ (S.habetModum x ∧ S.habetSpeciem x ∧ S.habetOrdinem x)

/--
@provenance st_id="I.q5.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Honestum", "Utile", "Delectabile", "Appetibile"]
@english_summary "Goodness, properly in the order of human appetite and analogically beyond, is exhaustively divided into the virtuous (honestum), the useful (utile), and the pleasant (delectabile)."
-/
def thesis_I_q5_a6 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x, S.bonumHumanum x →
    S.secundumDivisionemBoni x DivisioBoni.honestum ∨
    S.secundumDivisionemBoni x DivisioBoni.utile ∨
    S.secundumDivisionemBoni x DivisioBoni.delectabile

/--
@provenance st_id="I.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Deus", "Appetibile", "CausaEfficiens", "Perfectum"]
@english_summary "To be good belongs pre-eminently to God, since all things desire their own perfection, which is a likeness of God as the first effective cause."
-/
def thesis_I_q6_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ g, S.estDeus g →
    S.bonum g ∧
    S.appetibile g ∧
    S.habetCausalitatem g ModusCausae.causaEfficiens ∧
    S.perfectum.simpliciter g

/--
@provenance st_id="I.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SummumBonum", "Simpliciter", "SecundumQuid", "CausaEfficiens", "Perfectio"]
@english_summary "God is the supreme good simpliciter and not merely within a particular genus or order, because every desired perfection flows from Him as first cause and pre-exists in Him supereminently."
-/
def thesis_I_q6_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ g, S.estDeus g →
    S.summumBonum.simpliciter g ∧
    (∀ r : Ratio, S.summumBonum.secundumQuid r g → S.summumBonum.simpliciter g) ∧
    (∀ p : Ratio, S.perfectioCreaturae p → S.habetPerfectionemSupereminenter g p)

/--
@provenance st_id="I.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Essentia", "Esse", "Participatio", "ActusPurus"]
@english_summary "God alone is essentially good, since only in God is essence identical with esse; every creature is good only by participation."
-/
def thesis_I_q6_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (∀ g, S.estDeus g →
    S.bonumPerEssentiam g ∧
    S.ontologia.esseIdemCumEssentia g ∧
    ¬ S.bonumPerParticipationem g) ∧
  (∀ x, S.estCreatura x →
    ¬ S.bonumPerEssentiam x ∧
    (S.bonum x → S.bonumPerParticipationem x))

/--
@provenance st_id="I.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "CausaExemplaris", "CausaEfficiens", "CausaFinalis", "Participatio"]
@english_summary "All things are called good from the divine goodness as first exemplar, effective, and final cause, yet each creature also has its own intrinsic created goodness as a likeness of the divine goodness. Non-bijective Disputatio: both OBJ_1 and OBJ_2 are answered directly in the respondeo with zero separate ad replies."
-/
def thesis_I_q6_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  disputatioNonBijectivaValida disputatio_I_q6_a4 ∧
  disputatio_I_q6_a4.numRes = 0 ∧
  "OBJ_1" ∈ disputatio_I_q6_a4.directResp ∧
  "OBJ_2" ∈ disputatio_I_q6_a4.directResp ∧
  (∀ g x, S.estDeus g → S.estCreatura x → S.bonum x →
    S.habetCausalitatem g ModusCausae.causaExemplaris ∧
    S.habetCausalitatem g ModusCausae.causaEfficiens ∧
    S.habetCausalitatem g ModusCausae.causaFinalis ∧
    S.denominaturBonaABonitateDivina x g ∧
    S.bonumPropriumInhaerens x)

/--
@provenance st_id="I.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitum", "IpsumEsseSubsistens", "MateriaPrima", "FormaSubstantialis", "Perfectum"]
@english_summary "God is essentially infinite and perfect because, as subsisting being itself unreceived in any matter or limiting essence, His form and act are unlimited. Non-bijective Disputatio: OBJ_1 is answered directly in the respondeo."
-/
def thesis_I_q7_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  disputatioNonBijectivaValida disputatio_I_q7_a1 ∧
  "OBJ_1" ∈ disputatio_I_q7_a1.directResp ∧
  (∀ g, S.estDeus g →
    S.estIpsumEsseSubsistens g ∧
    ¬ S.ontologia.materiaPrima g ∧
    ¬ S.estFormaLimitata g ∧
    S.infinitum ModusInfinitatis.secundumEssentiam g ∧
    ¬ S.infinitum ModusInfinitatis.secundumMateriam g ∧
    S.perfectum.simpliciter g)

/--
@provenance st_id="I.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitum", "Essentia", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Nothing other than God can be infinite in essence (simpliciter), because every created thing has received and limited being, though creatures may be infinite secundum quid in some respect."
-/
def thesis_I_q7_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x, S.estCreatura x →
    S.esseParticipatum x ∧
    ¬ S.infinitum ModusInfinitatis.secundumEssentiam x ∧
    (∀ r : Ratio, S.infinitumSecundumQuid r x →
      ¬ S.infinitum ModusInfinitatis.secundumEssentiam x)

/--
@provenance st_id="I.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitum", "Magnitudo", "Possibile", "SecundumQuid", "Essentia"]
@english_summary "No actually infinite magnitude can exist in nature or mathematics, since every magnitude is bounded by its determinate form or figure, even though magnitude admits potential infinity by division."
-/
def thesis_I_q7_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ¬ S.modalis.possibile (∃ x : U, S.magnitudo x ∧ S.infinitum ModusInfinitatis.secundumMagnitudinem x)

/--
@provenance st_id="I.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitum", "Multitudo", "Possibile", "SecundumQuid", "Ordo"]
@english_summary "An actually infinite multitude is impossible in created things, whereas a potentially infinite multitude by succession is possible secundum quid."
-/
def thesis_I_q7_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ¬ S.modalis.possibile (∃ x : U, S.multitudo x ∧ S.infinitum ModusInfinitatis.secundumMultitudinemActu x) ∧
  (∀ x : U, S.multitudo x → S.infinitum ModusInfinitatis.secundumMultitudinemPotentia x →
    S.modalis.possibile (S.infinitum ModusInfinitatis.secundumMultitudinemPotentia x))

/--
@provenance st_id="I.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "IpsumEsseSubsistens", "Accidens", "Essentia", "ConcedereSecundumQuid"]
@english_summary "God is in all things intimately, not as part of their essence nor as an accident, but as an agent continuously causing and conserving their esse. Non-bijective Disputatio: RES_4 concedes OBJ_4 secundum quid."
-/
def thesis_I_q8_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  disputatioNonBijectivaValida disputatio_I_q8_a1 ∧
  (∀ g x, S.estDeus g → S.estCreatura x → S.ens x →
    ¬ S.estIn g x LocusInRe.utParsEssentiae ∧
    ¬ S.estIn g x LocusInRe.utAccidens ∧
    S.estCausaEsse g x ∧
    S.conservatInEsse g x ∧
    S.estIn g x LocusInRe.utAgensCausansEsse ∧
    S.intimePraesens g x)

/--
@provenance st_id="I.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ubique", "Simpliciter", "SecundumQuid", "Esse", "Circumscriptus"]
@english_summary "God is everywhere (ubique) by giving being and power to everything occupying every place, yet He is not circumscribed or contained by any place."
-/
def thesis_I_q8_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ g, S.estDeus g →
    S.ubique.simpliciter g ∧
    ¬ S.circumscriptus g ∧
    (∀ l : U, S.estLocus l →
      ¬ S.estIn g l LocusInRe.utCircumscriptus ∧ S.intimePraesens g l)

/--
@provenance st_id="I.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ubique", "PerPotentiam", "PerPraesentiam", "PerEssentiam", "Esse"]
@english_summary "God is everywhere by power (all things are subject to His power), by presence (all things are bare and open to His knowledge), and by essence (He is present to all as the cause of their being)."
-/
def thesis_I_q8_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ g, S.estDeus g →
    S.ubiquePer g ModusUbique.perPotentiam ∧
    S.ubiquePer g ModusUbique.perPraesentiam ∧
    S.ubiquePer g ModusUbique.perEssentiam ∧
    (∀ x, S.estCreatura x → S.ens x →
      S.subiectumPotentiae x g ∧
      S.apertumScientiae x g ∧
      S.estCausaEsse g x)

/--
@provenance st_id="I.q8.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ubique", "Simpliciter", "SecundumQuid", "PerSe", "Deus"]
@english_summary "To be everywhere primarily and absolutely (primo et simpliciter) belongs to God alone; no creature can be everywhere simpliciter, though a creature might be said to be everywhere only secundum quid."
-/
def thesis_I_q8_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (∀ g, S.estDeus g → S.ubique.simpliciter g ∧ S.primarioEtPerSe g) ∧
  (∀ x, S.estCreatura x → ¬ (S.ubique.simpliciter x ∧ S.primarioEtPerSe x))

end FormalSumma.BlindB.I_Q04_Q08_DeDeoUno
