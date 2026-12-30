import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I.q4.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Ratio", "Simpliciter", "PerSe", "Univocum", "Aequivocum", "IpsumEsseSubsistens", "Ens", "Virtus", "Determinatio", "SecundumQuid", "Motus", "Essentia", "UltimusFinis", "Natura", "Accidens", "PerAccidens", "Possibile", "Persona", "Substantia", "SecundumSe"]
@english_summary "BlindA pure specification-only Lean 4 formalization of Summa Theologiae, Prima Pars, qq. 4-8 (De perfectione Dei, De bono in communi, De bonitate Dei, De infinitate Dei, De existentia Dei in rebus) covering 21 articles including 6 non-bijective Disputatio structures."
-/
namespace FormalSumma.BlindA.I_Q04_Q08_DeDeoUno

open FormalSumma.Kernel

/-! ### Auxiliary Scholastic Types & Disputatio Topology -/

/-- Scholastic reply tactic connecting a `Responsum` (`ad N`) to one or more `Obiectio` nodes. -/
inductive TacticumDisputationis where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  deriving DecidableEq, Repr

/-- Directed reply link in a many-to-many Scholastic `Disputatio`. -/
structure NexusResponsi where
  resIdx   : Nat
  objIdx   : Nat
  tacticum : TacticumDisputationis
  deriving DecidableEq, Repr

/-- Complete `Disputatio` reply topology supporting non-bijective `Obiectio`/`Responsum` mappings. -/
structure TabulaDisputationis where
  numObj     : Nat
  numSC      : Nat
  numRes     : Nat
  nexus      : List NexusResponsi
  directResp : List Nat
  deriving DecidableEq, Repr

/-- Structural completeness and index-bounds condition for a `TabulaDisputationis`. -/
def disputatioCompleta (t : TabulaDisputationis) : Prop :=
  (∀ o : Nat, 1 ≤ o → o ≤ t.numObj →
    (∃ e ∈ t.nexus, e.objIdx = o) ∨ o ∈ t.directResp) ∧
  (∀ e ∈ t.nexus, 1 ≤ e.resIdx ∧ e.resIdx ≤ t.numRes ∧ 1 ≤ e.objIdx ∧ e.objIdx ≤ t.numObj) ∧
  (∀ o ∈ t.directResp, 1 ≤ o ∧ o ≤ t.numObj)

/-- Qualification respect separating substantial *esse* from ultimate perfection (`ST I, q. 5, a. 1, ad 1`). -/
inductive RespectusBoniEntis where
  | secundumEsseSubstantiale
  | secundumUltimamPerfectionem
  deriving DecidableEq, Repr

/-- Aristotelian fourfold classification of causes (`ST I, q. 5, a. 4`). -/
inductive OrdoCausarum where
  | finalis
  | efficiens
  | formalis
  | materialis
  deriving DecidableEq, Repr

/-- Threefold division of the good according to appetite (`ST I, q. 5, a. 6`). -/
inductive DivisioBoni where
  | honestum
  | utile
  | delectabile
  deriving DecidableEq, Repr

/-- Kinds of likeness between agent/exemplar and effect (`ST I, q. 4, a. 3`). -/
inductive ModusSimilitudinis where
  | secundumSpeciem
  | secundumGenus
  | secundumAnalogiam
  deriving DecidableEq, Repr

/-- Kinds of infinity distinguishing formal perfection from material indeterminacy (`ST I, q. 7, a. 1-3`). -/
inductive ModusInfinitatis where
  | secundumFormam
  | secundumMateriam
  | secundumQuantitatem
  deriving DecidableEq, Repr

/-- Modes of presence in place (`ST I, q. 8, a. 2`). -/
inductive ModusPraesentiaeLoci where
  | circumscriptive
  | definitive
  | repletive
  deriving DecidableEq, Repr

/-- Modes in which God exists in creatures (`ST I, q. 8, a. 3`). -/
inductive ModusInessendiDei where
  | perEssentiam
  | perPraesentiam
  | perPotentiam
  | perGratiam
  deriving DecidableEq, Repr

/-- Explicit many-to-many `Disputatio` map for `I.q4.a1` (3 OBJ, 1 SC, 3 RES; RES_3 answers OBJ_1, OBJ_2, OBJ_3). -/
def disputatio_I_q4_a1 : TabulaDisputationis :=
  { numObj := 3
    numSC := 1
    numRes := 3
    nexus :=
      [ { resIdx := 1, objIdx := 1, tacticum := .distinguishedSecundumQuid }
      , { resIdx := 2, objIdx := 2, tacticum := .distinguishedSecundumQuid }
      , { resIdx := 3, objIdx := 1, tacticum := .refutedPremise }
      , { resIdx := 3, objIdx := 2, tacticum := .refutedPremise }
      , { resIdx := 3, objIdx := 3, tacticum := .refutedPremise } ]
    directResp := [] }

/-- Explicit non-bijective `Disputatio` map for `I.q4.a2` (3 OBJ, 1 SC, 2 RES; OBJ_2 answered directly in Respondeo). -/
def disputatio_I_q4_a2 : TabulaDisputationis :=
  { numObj := 3
    numSC := 1
    numRes := 2
    nexus :=
      [ { resIdx := 1, objIdx := 1, tacticum := .refutedPremise }
      , { resIdx := 2, objIdx := 3, tacticum := .refutedPremise } ]
    directResp := [2] }

/-- Explicit non-bijective `Disputatio` map for `I.q4.a3` (4 OBJ, 1 SC, 4 RES; OBJ_4 conceded secundum quid). -/
def disputatio_I_q4_a3 : TabulaDisputationis :=
  { numObj := 4
    numSC := 1
    numRes := 4
    nexus :=
      [ { resIdx := 1, objIdx := 1, tacticum := .refutedPremise }
      , { resIdx := 2, objIdx := 2, tacticum := .refutedPremise }
      , { resIdx := 3, objIdx := 3, tacticum := .refutedPremise }
      , { resIdx := 4, objIdx := 4, tacticum := .concededSecundumQuid } ]
    directResp := [] }

/-- Explicit non-bijective `Disputatio` map for `I.q6.a4` (2 OBJ, 1 SC, 0 RES; both OBJ answered directly in Respondeo). -/
def disputatio_I_q6_a4 : TabulaDisputationis :=
  { numObj := 2
    numSC := 1
    numRes := 0
    nexus := []
    directResp := [1, 2] }

/-- Explicit non-bijective `Disputatio` map for `I.q7.a1` (3 OBJ, 1 SC, 2 RES; OBJ_1 answered directly in Respondeo). -/
def disputatio_I_q7_a1 : TabulaDisputationis :=
  { numObj := 3
    numSC := 1
    numRes := 2
    nexus :=
      [ { resIdx := 1, objIdx := 2, tacticum := .refutedPremise }
      , { resIdx := 2, objIdx := 3, tacticum := .distinguishedSecundumQuid } ]
    directResp := [1] }

/-- Explicit non-bijective `Disputatio` map for `I.q8.a1` (4 OBJ, 1 SC, 4 RES; OBJ_4 conceded secundum quid). -/
def disputatio_I_q8_a1 : TabulaDisputationis :=
  { numObj := 4
    numSC := 1
    numRes := 4
    nexus :=
      [ { resIdx := 1, objIdx := 1, tacticum := .refutedPremise }
      , { resIdx := 2, objIdx := 2, tacticum := .refutedPremise }
      , { resIdx := 3, objIdx := 3, tacticum := .refutedPremise }
      , { resIdx := 4, objIdx := 4, tacticum := .concededSecundumQuid } ]
    directResp := [] }

/-! ### Specification Interface (`SpecI_Q04_Q08_DeDeoUno`) -/

/-- Pure specification signature for *Summa Theologiae*, Prima Pars, qq. 4-8. -/
structure SpecI_Q04_Q08_DeDeoUno (U : Type) where
  ontologia                   : OntologiaPrima U
  modalitas                   : OrdoModalis
  deus                        : U
  deusEstActusPurus           : ontologia.gradus deus = GradusEntis.actusPurusDeus
  disputatio                  : ArticulusId → Option TabulaDisputationis

  -- Domain concepts for qq. 4-5 (Perfection, Likeness, and Goodness in General)
  inActu                      : U → Prop
  maximeInActu                : U → Prop
  primumPrincipiumEffectivum  : U → Prop
  ipsumEsseSubsistens         : U → Prop
  perfectus                   : U → Prop
  maximePerfectus             : U → Prop
  universaliterPerfectus      : U → Prop
  perfectioRei                : Type
  estPerfectioCreaturae       : perfectioRei → Prop
  continetPerfectionem        : U → perfectioRei → Prop
  continetEminenter           : U → perfectioRei → Prop
  causaEfficiens              : U → U → Prop
  similis                     : ModusSimilitudinis → U → U → Prop
  analogiaInter               : U → U → AnalogiaEntis
  similisProprie              : U → U → Prop
  ens                         : QualifiedPred U RespectusBoniEntis
  bonum                       : QualifiedPred U RespectusBoniEntis
  distinctioEnsBonum          : DistinctioReEtRatione Ratio
  ratioEns                    : Ratio
  ratioBonum                  : Ratio
  priorRatione                : Ratio → Ratio → Prop
  appetibile                  : U → Prop
  habetRationemCausae         : OrdoCausarum → Ratio → Prop
  primaInOrderCausationis     : OrdoCausarum → Prop
  habetModum                  : U → Prop
  habetSpeciem                : U → Prop
  habetOrdinem                : U → Prop
  bonumSubDivisione           : DivisioBoni → U → Prop
  ratioBoni                   : U → Prop

  -- Domain concepts for q. 6 (Goodness of God)
  bonumPraecipue              : U → Prop
  summumBonumSimpliciter      : U → Prop
  summumBonumInGenere         : U → Prop
  bonusPerEssentiam           : U → Prop
  perfectioTriplexIdenticaEss : U → Prop
  bonitasDivinaPrincipium     : U → Prop
  bonitasInhaerensCreaturae   : U → Prop
  bonitasParticipata          : U → Prop
  denominaturBonumExtrinsece  : U → Prop
  denominaturBonumIntrinsece  : U → Prop

  -- Domain concepts for q. 7 (Infinity of God)
  infinitus                   : ModusInfinitatis → U → Prop
  infinitusSimpliciterEss     : U → Prop
  infinitusSecundumQuid       : U → Prop
  esseReceptumInEssentia      : U → Prop
  magnitudo                   : Type
  magnitudoInfinitaInActu     : magnitudo → Prop
  magnitudoInfinitaInPotentia : magnitudo → Prop
  multitudo                   : Type
  multitudoInfinitaInActu     : CausalitasModus → multitudo → Prop
  multitudoInfinitaInPotentia : multitudo → Prop

  -- Domain concepts for q. 8 (Existence of God in Things)
  inRe                        : U → U → Prop
  inReUtAgens                 : U → U → Prop
  inReIntime                  : U → U → Prop
  estParsEssentiae            : U → U → Prop
  estAccidensIn               : U → U → Prop
  conservatInEsse             : U → U → Prop
  locus                       : Type
  inLoco                      : ModusPraesentiaeLoci → U → locus → Prop
  ubique                      : ModusPraesentiaeLoci → U → Prop
  inReModo                    : ModusInessendiDei → U → U → Prop
  subiectumPotestati          : U → U → Prop
  apertumCognitioni           : U → U → Prop
  causaEssendi                : U → U → Prop
  ubiquePrimoEtPerSe          : U → Prop

/-! ### Article Theses (`I.q4.a1` – `I.q8.a4`) -/

/--
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "PrimumPrincipiumEffectivum", "Perfectus", "MaximeInActu", "Simpliciter", "SecundumQuid"]
@english_summary "God is maximally perfect because as first effective principle He is pure act without passive potency; non-bijective Disputatio encodes RES_3 replying to OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_I_q4_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (S.primumPrincipiumEffectivum S.deus ∧
   ¬ S.ontologia.habetPotentiamPass S.deus ∧
   S.inActu S.deus ∧
   S.maximeInActu S.deus) ∧
  (∀ x : U, S.maximeInActu x → S.maximePerfectus x ∧ S.perfectus x) ∧
  (S.maximePerfectus S.deus ∧ S.perfectus S.deus) ∧
  (S.disputatio ⟨"I.q4.a1"⟩ = some disputatio_I_q4_a1 ∧
   disputatioCompleta disputatio_I_q4_a1 ∧
   disputatio_I_q4_a1.numObj = 3 ∧
   disputatio_I_q4_a1.numRes = 3 ∧
   ({ resIdx := 3, objIdx := 1, tacticum := .refutedPremise } ∈ disputatio_I_q4_a1.nexus) ∧
   ({ resIdx := 3, objIdx := 2, tacticum := .refutedPremise } ∈ disputatio_I_q4_a1.nexus) ∧
   ({ resIdx := 3, objIdx := 3, tacticum := .refutedPremise } ∈ disputatio_I_q4_a1.nexus))

/--
@provenance st_id="I.q4.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IpsumEsseSubsistens", "UniversaliterPerfectus", "CausaEfficiens", "EminentioreModo", "Esse"]
@english_summary "The perfections of all created things pre-exist eminently in God, both because He is their first efficient cause and because He is ipsum esse subsistens; non-bijective Disputatio marks OBJ_2 as DirectResp."
-/
def thesis_I_q4_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (S.ipsumEsseSubsistens S.deus ∧ S.ontologia.esseIdemCumEssentia S.deus) ∧
  (∀ p : S.perfectioRei, S.estPerfectioCreaturae p →
    S.continetPerfectionem S.deus p ∧ S.continetEminenter S.deus p) ∧
  S.universaliterPerfectus S.deus ∧
  (S.disputatio ⟨"I.q4.a2"⟩ = some disputatio_I_q4_a2 ∧
   disputatioCompleta disputatio_I_q4_a2 ∧
   disputatio_I_q4_a2.numObj = 3 ∧
   disputatio_I_q4_a2.numRes = 2 ∧
   2 ∈ disputatio_I_q4_a2.directResp)

/--
@provenance st_id="I.q4.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Similitudo", "Univocum", "Aequivocum", "AnalogiaEntis", "SecundumQuid"]
@english_summary "Creatures are not univocally like God by species or genus, but bear an analogical likeness as effects of the universal agent, and likeness is predicated non-reciprocally (creature to God); OBJ_4 is conceded secundum quid."
-/
def thesis_I_q4_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (∀ c : U, S.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
    ¬ S.similis .secundumSpeciem c S.deus ∧
    ¬ S.similis .secundumGenus c S.deus ∧
    (S.causaEfficiens S.deus c →
      S.similis .secundumAnalogiam c S.deus ∧
      S.analogiaInter c S.deus ≠ AnalogiaEntis.univocum ∧
      S.similisProprie c S.deus ∧
      ¬ S.similisProprie S.deus c)) ∧
  (S.disputatio ⟨"I.q4.a3"⟩ = some disputatio_I_q4_a3 ∧
   disputatioCompleta disputatio_I_q4_a3 ∧
   disputatio_I_q4_a3.numObj = 4 ∧
   disputatio_I_q4_a3.numRes = 4 ∧
   ({ resIdx := 4, objIdx := 4, tacticum := .concededSecundumQuid } ∈ disputatio_I_q4_a3.nexus))

/--
@provenance st_id="I.q5.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "IdemRe", "DifferensRatione", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Goodness and being are really identical and differ only in ratio, since good adds the aspect of desirability; simpliciter and secundum quid invert between substantial esse and ultimate perfection."
-/
def thesis_I_q5_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (S.distinctioEnsBonum.idemRe S.ratioEns S.ratioBonum ∧
   S.distinctioEnsBonum.differensRatione S.ratioEns S.ratioBonum) ∧
  (∀ x : U, S.bonum.simpliciter x → S.ens.simpliciter x ∨ S.ens.secundumQuid .secundumUltimamPerfectionem x) ∧
  (∀ x : U, S.ens.simpliciter x → S.bonum.secundumQuid .secundumEsseSubstantiale x) ∧
  (∀ x : U, S.bonum.simpliciter x ↔ S.appetibile x ∧ S.bonum.secundumQuid .secundumUltimamPerfectionem x)

/--
@provenance st_id="I.q5.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "Ratio", "PriorRatione"]
@english_summary "In idea (secundum rationem), being is prior to goodness, because ens is what first falls under intellectual apprehension and bonum presupposes ens."
-/
def thesis_I_q5_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.priorRatione S.ratioEns S.ratioBonum ∧
  ¬ S.priorRatione S.ratioBonum S.ratioEns ∧
  S.distinctioEnsBonum.idemRe S.ratioEns S.ratioBonum

/--
@provenance st_id="I.q5.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "Actus", "Perfectus", "SecundumQuid"]
@english_summary "Every being, insofar as it is a being, is in act and therefore in some way perfect and good (at least secundum quid by its substantial esse)."
-/
def thesis_I_q5_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x : U, S.ens.simpliciter x →
    S.inActu x ∧ S.bonum.secundumQuid .secundumEsseSubstantiale x ∧ S.appetibile x

/--
@provenance st_id="I.q5.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Ratio", "CausaFinalis", "UltimusFinis"]
@english_summary "Since goodness is what all things desire, it primarily bears the ratio of a final cause, which is first in the order of causality."
-/
def thesis_I_q5_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.habetRationemCausae .finalis S.ratioBonum ∧
  S.primaInOrderCausationis .finalis ∧
  (∀ c : OrdoCausarum, c ≠ .finalis → ¬ S.primaInOrderCausationis c)

/--
@provenance st_id="I.q5.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Modus", "Species", "Ordo", "Perfectus"]
@english_summary "The ratio of goodness consists in mode (commensuration of principles), species (form), and order (relation to the end)."
-/
def thesis_I_q5_a5 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x : U, S.ratioBoni x ↔ (S.habetModum x ∧ S.habetSpeciem x ∧ S.habetOrdinem x)

/--
@provenance st_id="I.q5.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Honestum", "Utile", "Delectabile", "UltimusFinis"]
@english_summary "Goodness is exhaustively divided according to appetitive movement into the virtuous/fitting (honestum), the useful (utile), and the pleasant (delectabile)."
-/
def thesis_I_q5_a6 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x : U, S.bonum.simpliciter x →
    (S.bonumSubDivisione .honestum x ∨
     S.bonumSubDivisione .utile x ∨
     S.bonumSubDivisione .delectabile x)

/--
@provenance st_id="I.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Appetibile", "CausaEfficiens", "Perfectus"]
@english_summary "Being good belongs pre-eminently to God, because every effect desires its own perfection which pre-exists as likeness in the first effective cause."
-/
def thesis_I_q6_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.bonumPraecipue S.deus ∧
  S.bonum.simpliciter S.deus ∧
  S.appetibile S.deus ∧
  (∀ x : U, S.causaEfficiens S.deus x → S.appetibile S.deus)

/--
@provenance st_id="I.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SummumBonum", "Simpliciter", "Univocum", "Aequivocum", "Perfectus"]
@english_summary "God is the supreme good simpliciter, not merely within some genus or order of beings, because all created perfections flow from Him as a non-univocal universal cause."
-/
def thesis_I_q6_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.summumBonumSimpliciter S.deus ∧
  ¬ (S.summumBonumInGenere S.deus ∧ ¬ S.summumBonumSimpliciter S.deus) ∧
  (∀ x : U, S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    ¬ S.summumBonumSimpliciter x)

/--
@provenance st_id="I.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "Accidens", "UltimusFinis", "ActusPurus"]
@english_summary "God alone is essentially good, because in Him alone are substantial esse, accidental perfection, and ordination to the ultimate end identical with His essence."
-/
def thesis_I_q6_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x : U,
    (S.bonusPerEssentiam x ↔ S.ontologia.gradus x = GradusEntis.actusPurusDeus) ∧
    (S.bonusPerEssentiam x →
      S.ontologia.esseIdemCumEssentia x ∧ S.perfectioTriplexIdenticaEss x)

/--
@provenance st_id="I.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonitas", "DenominatioExtrinseca", "Participatio", "Similitudo"]
@english_summary "All things are called good extrinsically by the divine goodness as first exemplar, efficient, and final principle, and intrinsically by a participated created goodness inherent in each; non-bijective Disputatio answers both OBJs directly in Respondeo (0 RES)."
-/
def thesis_I_q6_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.bonitasDivinaPrincipium S.deus ∧
  (∀ x : U, S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    S.bonum.secundumQuid .secundumEsseSubstantiale x →
      S.denominaturBonumExtrinsece x ∧
      S.denominaturBonumIntrinsece x ∧
      S.bonitasInhaerensCreaturae x ∧
      S.bonitasParticipata x) ∧
  (S.disputatio ⟨"I.q6.a4"⟩ = some disputatio_I_q6_a4 ∧
   disputatioCompleta disputatio_I_q6_a4 ∧
   disputatio_I_q6_a4.numObj = 2 ∧
   disputatio_I_q6_a4.numRes = 0 ∧
   1 ∈ disputatio_I_q6_a4.directResp ∧
   2 ∈ disputatio_I_q6_a4.directResp)

/--
@provenance st_id="I.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitus", "IpsumEsseSubsistens", "Determinatio", "Essentia", "Esse", "SecundumQuid"]
@english_summary "God is formally infinite and maximally perfect because His subsistent esse is not received or limited by any essence, unlike imperfect material infinity; non-bijective Disputatio marks OBJ_1 as DirectResp."
-/
def thesis_I_q7_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (S.ipsumEsseSubsistens S.deus ∧ ¬ S.esseReceptumInEssentia S.deus) ∧
  (S.infinitus .secundumFormam S.deus ∧
   ¬ S.infinitus .secundumMateriam S.deus ∧
   S.maximePerfectus S.deus) ∧
  (S.disputatio ⟨"I.q7.a1"⟩ = some disputatio_I_q7_a1 ∧
   disputatioCompleta disputatio_I_q7_a1 ∧
   disputatio_I_q7_a1.numObj = 3 ∧
   disputatio_I_q7_a1.numRes = 2 ∧
   1 ∈ disputatio_I_q7_a1.directResp ∧
   ({ resIdx := 1, objIdx := 2, tacticum := .refutedPremise } ∈ disputatio_I_q7_a1.nexus) ∧
   ({ resIdx := 2, objIdx := 3, tacticum := .distinguishedSecundumQuid } ∈ disputatio_I_q7_a1.nexus))

/--
@provenance st_id="I.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitus", "Simpliciter", "SecundumQuid", "Essentia", "Esse"]
@english_summary "Only God can be essentially and absolutely infinite; creatures may be infinite only secundum quid (e.g., matter in potency or form relative to matter), because their esse is received and limited."
-/
def thesis_I_q7_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (∀ x : U, S.infinitusSimpliciterEss x ↔ S.ontologia.gradus x = GradusEntis.actusPurusDeus) ∧
  (∀ x : U, S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    S.esseReceptumInEssentia x ∧ ¬ S.infinitusSimpliciterEss x) ∧
  (∀ x : U, S.infinitusSecundumQuid x → S.modalitas.possibile (S.infinitusSecundumQuid x))

/--
@provenance st_id="I.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitus", "Magnitudo", "Possibile", "Determinatio"]
@english_summary "An actually infinite magnitude cannot exist (neither mathematically nor naturally), although potential infinity by division or addition remains possible."
-/
def thesis_I_q7_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ¬ S.modalitas.possibile (∃ m : S.magnitudo, S.magnitudoInfinitaInActu m) ∧
  (∀ m : S.magnitudo, S.magnitudoInfinitaInPotentia m → ¬ S.magnitudoInfinitaInActu m)

/--
@provenance st_id="I.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitus", "Multitudo", "PerSe", "PerAccidens", "Possibile"]
@english_summary "An actually infinite multitude is impossible both per se and per accidens, whereas a potentially infinite multitude (by succession or division) is possible."
-/
def thesis_I_q7_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ¬ S.modalitas.possibile (∃ k : S.multitudo, S.multitudoInfinitaInActu .perSe k) ∧
  ¬ S.modalitas.possibile (∃ k : S.multitudo, S.multitudoInfinitaInActu .perAccidens k) ∧
  (∀ k : S.multitudo, S.multitudoInfinitaInPotentia k →
    ¬ S.multitudoInfinitaInActu .perSe k ∧ ¬ S.multitudoInfinitaInActu .perAccidens k)

/--
@provenance st_id="I.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "Accidens", "CausaEfficiens", "SecundumQuid"]
@english_summary "God is intimately in all things neither as part of their essence nor as an accident, but as the agent continuously causing and conserving their esse; non-bijective Disputatio concedes OBJ_4 secundum quid."
-/
def thesis_I_q8_a1 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  (∀ x : U, S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    S.conservatInEsse S.deus x ∧
    S.inRe S.deus x ∧
    S.inReUtAgens S.deus x ∧
    S.inReIntime S.deus x ∧
    ¬ S.estParsEssentiae S.deus x ∧
    ¬ S.estAccidensIn S.deus x) ∧
  (S.disputatio ⟨"I.q8.a1"⟩ = some disputatio_I_q8_a1 ∧
   disputatioCompleta disputatio_I_q8_a1 ∧
   disputatio_I_q8_a1.numObj = 4 ∧
   disputatio_I_q8_a1.numRes = 4 ∧
   ({ resIdx := 4, objIdx := 4, tacticum := .concededSecundumQuid } ∈ disputatio_I_q8_a1.nexus))

/--
@provenance st_id="I.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ubique", "Locus", "Repletive", "Circumscriptive", "Definitive", "Esse"]
@english_summary "God is everywhere repletively—giving esse, power, and operation to everything in every place—and not circumscriptively or definitively as bounded by place."
-/
def thesis_I_q8_a2 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  S.ubique .repletive S.deus ∧
  ¬ S.ubique .circumscriptive S.deus ∧
  ¬ S.ubique .definitive S.deus ∧
  (∀ l : S.locus, S.inLoco .repletive S.deus l ∧ ¬ S.inLoco .circumscriptive S.deus l)

/--
@provenance st_id="I.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerEssentiam", "PerPraesentiam", "PerPotentiam", "PerGratiam", "Esse", "Virtus"]
@english_summary "God is in all things by power (all things are subject to Him), by presence (all things are open to His gaze), and by essence (as cause of their esse), distinct from His special indwelling by grace."
-/
def thesis_I_q8_a3 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x : U, S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    (S.inReModo .perPotentiam S.deus x ∧ S.subiectumPotestati x S.deus) ∧
    (S.inReModo .perPraesentiam S.deus x ∧ S.apertumCognitioni x S.deus) ∧
    (S.inReModo .perEssentiam S.deus x ∧ S.causaEssendi S.deus x)

/--
@provenance st_id="I.q8.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ubique", "PerSe", "PerAccidens", "Simpliciter", "ActusPurus"]
@english_summary "To be everywhere primarily and per se (primo et per se, and not merely by parts or per accidens) belongs to God alone."
-/
def thesis_I_q8_a4 {U : Type} (S : SpecI_Q04_Q08_DeDeoUno U) : Prop :=
  ∀ x : U, S.ubiquePrimoEtPerSe x ↔ S.ontologia.gradus x = GradusEntis.actusPurusDeus

end FormalSumma.BlindA.I_Q04_Q08_DeDeoUno
