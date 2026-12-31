import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere

/-!
@cluster "III_Q60_Q63_DeSacramentisInGenere"
@part "III"
@articles 24
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q60.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "UltimusFinis", "Gratia", "Esse", "Virtus", "Substantia", "Intentio", "Ratio", "Conveniens", "Essentia", "SecundumSe", "Natura", "PerSe", "PerAccidens", "Motus", "CausaEfficiens", "CausaFinalis", "Iustitia", "PotentiaActiva", "PotentiaPassiva", "CharacterSacramentalis", "Participatio", "AnalogiaEntis", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Phase 5B.1 D3_FIRST_ORDER_DEEP Adjudicated formalization of Summa Theologiae Tertia Pars, qq. 60-63 (De sacramentis in genere, 24 articles, register S4_SACRAMENTAL) parameterized over a first-order typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags), Wave-3 carrier != respect QualifiedPred separation, active deductive consumption of bridge_ip_0601..0605 across 23/24 article theorems, full reconciliation of all 7 dual-blind divergences (including two-step instrumental derivation from Christ's Passion via conjoined humanity), and a total negatively-guarded Option ModusResponsionis Disputatio table across all 24 articles."
-/

namespace FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere

/-! ## Adjudicated Sacramental Taxonomies -/

/-- Historical economies of salvation relevant to sacramental necessity (`ST III, q. 61`). -/
inductive StatusHistoriaeSalutis where
  | antePeccatum
  | postPeccatumAnteChristum
  | postAdventumChristi
  deriving DecidableEq, Repr

/-- The seven sacraments of the New Law (`ST III, q. 63, a. 6`). -/
inductive SpeciesSacramentiNovaeLegis where
  | baptismus
  | confirmatio
  | eucharistia
  | paenitentia
  | extremaUnctio
  | ordo
  | matrimonium
  deriving DecidableEq, Repr

/-- Threefold temporal signification of a sacrament (`ST III, q. 60, a. 3`). -/
inductive RespectusSignificationis where
  | rememorativumPassionis
  | demonstrativumGratiae
  | prognosticumGloria
  deriving DecidableEq, Repr

/-- Effect of altering sacramental words on the essential/due sense (`ST III, q. 60, a. 8`). -/
inductive EffectusVariationisVerborum where
  | corrumpitSensumDebitum
  | servatSensumDebitum
  deriving DecidableEq, Repr

/-- Modes in which grace is said to be contained in a sacrament (`ST III, q. 62, a. 3`). -/
inductive ModusContinendiGratiam where
  | tanquamInSigno
  | tanquamInCausaInstrumentali
  | tanquamInVaseLocaliter
  deriving DecidableEq, Repr

/-- Distinction between Christ's humanity as conjoined instrument and sacraments as separated instruments (`ST III, q. 62, a. 5`). -/
inductive GenusInstrumenti where
  | coniunctumHumanitasChristi
  | separatumSacramentum
  deriving DecidableEq, Repr

/-- Metaphysical classification of the sacramental character (`ST III, q. 63, a. 2`). -/
inductive GenusCharacteris where
  | potentiaSpiritualisInstrumentalis
  | habitus
  | passio
  | figuraCorporea
  deriving DecidableEq, Repr

/-- Candidate subjects of inherence for the sacramental character vs. sanctifying grace (`ST III, q. 63, a. 4`). -/
inductive SubiectumCharacteris where
  | essentiaAnimae
  | potentiaIntellectiva
  | potentiaSensitiva
  | corpus
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed in `distinguo` operations across `ST III, qq. 60–63` (strictly distinct from `U` and `StatusHistoriaeSalutis`). -/
inductive RespectusSacramentalis where
  | signumSensibilePerSe
  | resSpiritualisSignificata
  | protestatioFideiInChristumVenturum
  | causaPrincipalisGratiae
  | causaInstrumentalisGratiae
  | deputatioAdCultumDivinum
  | gratiaSanctificans
  | participatioSacerdotiiChristi
  | plenitudoCapitis
  deriving DecidableEq, Repr

/-! ## Complete Negatively-Guarded `Option` *Disputatio* Architecture (`qq. 60–63`, 24 Articles) -/

/-- Closed enumeration of all 24 articles of `ST III, qq. 60–63`. -/
inductive ArticulusQ60Q63 where
  | q60_a1 | q60_a2 | q60_a3 | q60_a4 | q60_a5 | q60_a6 | q60_a7 | q60_a8
  | q61_a1 | q61_a2 | q61_a3 | q61_a4
  | q62_a1 | q62_a2 | q62_a3 | q62_a4 | q62_a5 | q62_a6
  | q63_a1 | q63_a2 | q63_a3 | q63_a4 | q63_a5 | q63_a6
  deriving DecidableEq, Repr

/-- Bijection from `ArticulusQ60Q63` to canonical `ArticulusId` strings. -/
def articulusIdOf : ArticulusQ60Q63 → ArticulusId
  | .q60_a1 => ⟨"III.q60.a1"⟩
  | .q60_a2 => ⟨"III.q60.a2"⟩
  | .q60_a3 => ⟨"III.q60.a3"⟩
  | .q60_a4 => ⟨"III.q60.a4"⟩
  | .q60_a5 => ⟨"III.q60.a5"⟩
  | .q60_a6 => ⟨"III.q60.a6"⟩
  | .q60_a7 => ⟨"III.q60.a7"⟩
  | .q60_a8 => ⟨"III.q60.a8"⟩
  | .q61_a1 => ⟨"III.q61.a1"⟩
  | .q61_a2 => ⟨"III.q61.a2"⟩
  | .q61_a3 => ⟨"III.q61.a3"⟩
  | .q61_a4 => ⟨"III.q61.a4"⟩
  | .q62_a1 => ⟨"III.q62.a1"⟩
  | .q62_a2 => ⟨"III.q62.a2"⟩
  | .q62_a3 => ⟨"III.q62.a3"⟩
  | .q62_a4 => ⟨"III.q62.a4"⟩
  | .q62_a5 => ⟨"III.q62.a5"⟩
  | .q62_a6 => ⟨"III.q62.a6"⟩
  | .q63_a1 => ⟨"III.q63.a1"⟩
  | .q63_a2 => ⟨"III.q63.a2"⟩
  | .q63_a3 => ⟨"III.q63.a3"⟩
  | .q63_a4 => ⟨"III.q63.a4"⟩
  | .q63_a5 => ⟨"III.q63.a5"⟩
  | .q63_a6 => ⟨"III.q63.a6"⟩

/-- Resolution source locus within an article's Scholastic *Disputatio* (`Respondeo` or `RES_1..RES_5`). -/
inductive FonsResolutionis where
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Target locus addressed by a resolution (`OBJ_1..OBJ_5` or `SC_1`). -/
inductive ScopusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical disposition tagging each *Disputatio* resolution edge. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Exact `numObjections` count matching `FormalSumma/Structure/TertiaPars.lean` (`4` for `q62.a4` and `q63.a2`, `3` otherwise). -/
def canonNumObjections : ArticulusQ60Q63 → Nat
  | .q62_a4 | .q63_a2 => 4
  | _                 => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/TertiaPars.lean` (`1` across all 24 articles). -/
def canonNumSedContra : ArticulusQ60Q63 → Nat
  | _ => 1

/-- Exact `resolutions.length` count matching `FormalSumma/Structure/TertiaPars.lean` (all 24 articles bijective). -/
def canonNumResolutions : ArticulusQ60Q63 → Nat
  | .q62_a4 | .q63_a2 => 4
  | _                 => 3

/--
Total, negatively-guarded `Option ModusResponsionis` *Disputatio* table across all 24 articles of
`ST III, qq. 60–63`, matching `FormalSumma/Structure/TertiaPars.lean` and returning `none` on
every non-edge, out-of-range locus, or unmapped *ad* slot.
-/
def canonDisputatioEdge (a : ArticulusQ60Q63) (src : FonsResolutionis)
    (tgt : ScopusDisputationis) : Option ModusResponsionis :=
  match a with
  | .q60_a4 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q61_a3 | .q62_a1 | .q63_a1 | .q63_a3 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q62_a4 | .q63_a2 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .refutedPremise
      | _, _         => none
  | .q60_a1 | .q60_a2 | .q60_a3 | .q60_a5 | .q60_a6 | .q60_a7 | .q60_a8
  | .q61_a1 | .q61_a2 | .q61_a4
  | .q62_a2 | .q62_a3 | .q62_a5 | .q62_a6
  | .q63_a4 | .q63_a5 | .q63_a6 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none

/-! ## First-Order Typed Carrier State (`100%` Rich Non-`Prop` Fields, `0` Bare `: Prop` Flags) -/

/--
First-order typed carrier state for cluster `III_Q60_Q63_DeSacramentisInGenere` parameterized
over `(U : Type)`. Every field is a typed Kernel record, entity anchor, relational/functional
predicate over `U`, `TriplexSacramentum U U U`, `DistinctioReEtRatione U`, `QualifiedPred`
(preserving Wave-3 carrier ≠ respect separation), `OrdoSacramentalis`, `StatusViae`, or total
`Option ModusResponsionis` *Disputatio* map (`0` bare `: Prop` flags, `0` `QualifiedPred α α`
conflations, `0` unused fields).
-/
structure III_Q60_Q63_DeSacramentisInGenereState (U : Type) where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0601`..`IP-0605`). -/
  ip          : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere
  /-- Core `Prima Pars` ontology separating `actusPurusDeus` from material/spiritual creatures. -/
  ontologia   : OntologiaPrima U
  /-- Non-collapsing Thomistic modal hierarchy (`necessariumAbsolute`, `necessariumExSuppositione`, `conveniens`, `possibile`). -/
  ordoModalis : OrdoModalis
  /-- Analogical mode unifying diverse sacraments in the genus of sign (`q. 60, a. 1`). -/
  modusDenominationisSigni : AnalogiaEntis

  -- Complete 24-article negatively-guarded Disputatio table and corpus counts
  numObjections  : ArticulusQ60Q63 → Nat
  numSedContra   : ArticulusQ60Q63 → Nat
  numResolutions : ArticulusQ60Q63 → Nat
  disputatioEdge : ArticulusQ60Q63 → FonsResolutionis → ScopusDisputationis → Option ModusResponsionis

  -- Distinguished causal anchors in U (God as sole principal cause, Christ's humanity as conjoined instrument, Christ's Passion)
  deus             : U
  humanitasChristi : U
  passioChristi    : U

  -- Question 60 (aa. 1–8): Sign genus, sanctifying ordination, threefold temporal respect, sensibility, hylomorphism, & verbal form
  estSacramentumNovaeLegis       : U → Prop
  estSacramentumVeterisLegis     : U → Prop
  speciesSacramenti              : U → Option SpeciesSacramentiNovaeLegis
  estSignum                      : U → Prop
  estSignumReiSacrae             : U → Prop
  sanctificatHominem             : U → Prop
  significatTripliciter          : U → RespectusSignificationis → Prop
  estResSensibilis               : U → Prop
  cognitioHumanaPerSensibilia    : U → Prop
  sensibilitasQualificata        : QualifiedPred U RespectusSacramentalis
  triplexStructura               : U → TriplexSacramentum U U U
  habetMateriamDeterminatam      : U → U → Prop
  instituiturADeoMateria         : U → Prop
  sufficitArbitriumHumanum       : U → Prop
  habetFormamVerborum            : U → U → Prop
  determinatUtFormaMateriam      : U → U → Prop
  habetVerbaDeterminata          : U → Prop
  instituiturADeoForma           : U → Prop
  variatioFormaeVerborum         : U → EffectusVariationisVerborum → U
  estSacramentumValidum          : U → Prop
  estMutatioIllicitaSineEcclesia : U → EffectusVariationisVerborum → Prop

  -- Question 61 (aa. 1–4): Suppositional necessity across salvation history
  adSalutemNecessarium          : StatusHistoriaeSalutis → Prop
  remediumContraPeccatum        : StatusHistoriaeSalutis → Prop
  confertGratiamExOpereOperato  : StatusHistoriaeSalutis → Prop
  protestaturFidemInChristum    : StatusHistoriaeSalutis → Prop
  integritasSineDefectuPeccati  : StatusHistoriaeSalutis → Prop
  necessitasAnteChristumQual    : QualifiedPred StatusHistoriaeSalutis RespectusSacramentalis
  numerusRituumDispensationis   : StatusHistoriaeSalutis → Nat
  gradusPerfectionisSigni       : StatusHistoriaeSalutis → Nat

  -- Question 62 (aa. 1–6): Principal vs. instrumental grace causality, sacramental grace, containment, fluent power, & Passion chain
  causatGratiamModo                 : U → ModusCausalitatisSacramentalis → Prop
  causalitasGratiaeQual             : QualifiedPred U RespectusSacramentalis
  additAuxiliumSpecialeAdFinem      : U → SpeciesSacramentiNovaeLegis → Prop
  continetGratiamModo               : U → ModusContinendiGratiam → Prop
  habetVirtutemInstrumentalem       : U → Prop
  estVirtusFluensIncompleta         : U → Prop
  estCausaSineQuaNonTantum          : U → Prop
  genusInstrumentiOf                : U → Option GenusInstrumenti
  derivaturVirtusA                  : U → U → Prop
  modusCausalitatisRitus            : U → CausalitasModus
  iustificatioExFidePassioniChristi : U → Prop

  -- Question 63 (aa. 1–6): Indelible sacramental character, quality species, Christ's priesthood, intellective subject, & orders degrees
  imprimitCharacterem            : U → Prop
  deputatAdCultumDivinum         : U → Prop
  characterSacramenti            : U → Option U
  estCharacter                   : U → Prop
  characterQualificatus          : QualifiedPred U RespectusSacramentalis
  genusCharacterisOf             : U → GenusCharacteris
  configuratSacerdotioChristi    : U → U → Prop
  sacerdotiumQualificatum        : QualifiedPred U RespectusSacramentalis
  estGratiaSanctificans          : U → Prop
  subiectumInAnima               : U → SubiectumCharacteris
  distinctioGratiaeEtCharacteris : DistinctioReEtRatione U
  estSacerdotiumAeternum         : U → Prop
  estCharacterIndelebilis        : U → Prop
  deleturPerPeccatum             : U → Prop
  deleturPerMortem               : U → Prop
  permanetInStatu                : U → StatusViae → Prop
  gradusOrdinisCharacteris       : U → Option OrdoSacramentalis

/-! ## Per-Article Negatively-Guarded *Disputatio* Predicates (All 24 Articles) -/

/-- Exact total *Disputatio* soundness across all 24 articles of `ST III, qq. 60–63`. -/
def DisputatioClusterSound {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  (∀ a : ArticulusQ60Q63, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusQ60Q63, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusQ60Q63, M.numResolutions a = canonNumResolutions a) ∧
  (∀ a : ArticulusQ60Q63, ∀ src : FonsResolutionis, ∀ tgt : ScopusDisputationis,
    M.disputatioEdge a src tgt = canonDisputatioEdge a src tgt)

def disputatio_q60_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a1 = 3 ∧ M.numSedContra .q60_a1 = 1 ∧ M.numResolutions .q60_a1 = 3 ∧
  M.disputatioEdge .q60_a1 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a1 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a1 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a1 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a1 .res4 .obj4 = none

def disputatio_q60_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a2 = 3 ∧ M.numSedContra .q60_a2 = 1 ∧ M.numResolutions .q60_a2 = 3 ∧
  M.disputatioEdge .q60_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a2 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a2 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a2 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a2 .res4 .obj4 = none

def disputatio_q60_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a3 = 3 ∧ M.numSedContra .q60_a3 = 1 ∧ M.numResolutions .q60_a3 = 3 ∧
  M.disputatioEdge .q60_a3 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a3 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a3 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a3 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a3 .res4 .obj4 = none

def disputatio_q60_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a4 = 3 ∧ M.numSedContra .q60_a4 = 1 ∧ M.numResolutions .q60_a4 = 3 ∧
  M.disputatioEdge .q60_a4 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q60_a4 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a4 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a4 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a4 .res4 .obj4 = none

def disputatio_q60_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a5 = 3 ∧ M.numSedContra .q60_a5 = 1 ∧ M.numResolutions .q60_a5 = 3 ∧
  M.disputatioEdge .q60_a5 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a5 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a5 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a5 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a5 .res4 .obj4 = none

def disputatio_q60_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a6 = 3 ∧ M.numSedContra .q60_a6 = 1 ∧ M.numResolutions .q60_a6 = 3 ∧
  M.disputatioEdge .q60_a6 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a6 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a6 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a6 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a6 .res4 .obj4 = none

def disputatio_q60_a7 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a7 = 3 ∧ M.numSedContra .q60_a7 = 1 ∧ M.numResolutions .q60_a7 = 3 ∧
  M.disputatioEdge .q60_a7 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a7 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a7 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a7 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a7 .res4 .obj4 = none

def disputatio_q60_a8 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q60_a8 = 3 ∧ M.numSedContra .q60_a8 = 1 ∧ M.numResolutions .q60_a8 = 3 ∧
  M.disputatioEdge .q60_a8 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a8 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a8 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a8 .respondeo .obj1 = none ∧
  M.disputatioEdge .q60_a8 .res4 .obj4 = none

def disputatio_q61_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q61_a1 = 3 ∧ M.numSedContra .q61_a1 = 1 ∧ M.numResolutions .q61_a1 = 3 ∧
  M.disputatioEdge .q61_a1 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q61_a1 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q61_a1 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q61_a1 .respondeo .obj1 = none ∧
  M.disputatioEdge .q61_a1 .res4 .obj4 = none

def disputatio_q61_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q61_a2 = 3 ∧ M.numSedContra .q61_a2 = 1 ∧ M.numResolutions .q61_a2 = 3 ∧
  M.disputatioEdge .q61_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q61_a2 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q61_a2 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q61_a2 .respondeo .obj1 = none ∧
  M.disputatioEdge .q61_a2 .res4 .obj4 = none

def disputatio_q61_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q61_a3 = 3 ∧ M.numSedContra .q61_a3 = 1 ∧ M.numResolutions .q61_a3 = 3 ∧
  M.disputatioEdge .q61_a3 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q61_a3 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q61_a3 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q61_a3 .respondeo .obj1 = none ∧
  M.disputatioEdge .q61_a3 .res4 .obj4 = none

def disputatio_q61_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q61_a4 = 3 ∧ M.numSedContra .q61_a4 = 1 ∧ M.numResolutions .q61_a4 = 3 ∧
  M.disputatioEdge .q61_a4 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q61_a4 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q61_a4 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q61_a4 .respondeo .obj1 = none ∧
  M.disputatioEdge .q61_a4 .res4 .obj4 = none

def disputatio_q62_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q62_a1 = 3 ∧ M.numSedContra .q62_a1 = 1 ∧ M.numResolutions .q62_a1 = 3 ∧
  M.disputatioEdge .q62_a1 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a1 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q62_a1 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a1 .respondeo .obj1 = none ∧
  M.disputatioEdge .q62_a1 .res4 .obj4 = none

def disputatio_q62_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q62_a2 = 3 ∧ M.numSedContra .q62_a2 = 1 ∧ M.numResolutions .q62_a2 = 3 ∧
  M.disputatioEdge .q62_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a2 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a2 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a2 .respondeo .obj1 = none ∧
  M.disputatioEdge .q62_a2 .res4 .obj4 = none

def disputatio_q62_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q62_a3 = 3 ∧ M.numSedContra .q62_a3 = 1 ∧ M.numResolutions .q62_a3 = 3 ∧
  M.disputatioEdge .q62_a3 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a3 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a3 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a3 .respondeo .obj1 = none ∧
  M.disputatioEdge .q62_a3 .res4 .obj4 = none

def disputatio_q62_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q62_a4 = 4 ∧ M.numSedContra .q62_a4 = 1 ∧ M.numResolutions .q62_a4 = 4 ∧
  M.disputatioEdge .q62_a4 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a4 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a4 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a4 .res4 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q62_a4 .respondeo .obj1 = none ∧
  M.disputatioEdge .q62_a4 .res5 .obj5 = none

def disputatio_q62_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q62_a5 = 3 ∧ M.numSedContra .q62_a5 = 1 ∧ M.numResolutions .q62_a5 = 3 ∧
  M.disputatioEdge .q62_a5 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a5 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a5 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a5 .respondeo .obj1 = none ∧
  M.disputatioEdge .q62_a5 .res4 .obj4 = none

def disputatio_q62_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q62_a6 = 3 ∧ M.numSedContra .q62_a6 = 1 ∧ M.numResolutions .q62_a6 = 3 ∧
  M.disputatioEdge .q62_a6 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a6 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a6 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a6 .respondeo .obj1 = none ∧
  M.disputatioEdge .q62_a6 .res4 .obj4 = none

def disputatio_q63_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q63_a1 = 3 ∧ M.numSedContra .q63_a1 = 1 ∧ M.numResolutions .q63_a1 = 3 ∧
  M.disputatioEdge .q63_a1 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q63_a1 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q63_a1 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q63_a1 .respondeo .obj1 = none ∧
  M.disputatioEdge .q63_a1 .res4 .obj4 = none

def disputatio_q63_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q63_a2 = 4 ∧ M.numSedContra .q63_a2 = 1 ∧ M.numResolutions .q63_a2 = 4 ∧
  M.disputatioEdge .q63_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q63_a2 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q63_a2 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q63_a2 .res4 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q63_a2 .respondeo .obj1 = none ∧
  M.disputatioEdge .q63_a2 .res5 .obj5 = none

def disputatio_q63_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q63_a3 = 3 ∧ M.numSedContra .q63_a3 = 1 ∧ M.numResolutions .q63_a3 = 3 ∧
  M.disputatioEdge .q63_a3 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q63_a3 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q63_a3 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q63_a3 .respondeo .obj1 = none ∧
  M.disputatioEdge .q63_a3 .res4 .obj4 = none

def disputatio_q63_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q63_a4 = 3 ∧ M.numSedContra .q63_a4 = 1 ∧ M.numResolutions .q63_a4 = 3 ∧
  M.disputatioEdge .q63_a4 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q63_a4 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q63_a4 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q63_a4 .respondeo .obj1 = none ∧
  M.disputatioEdge .q63_a4 .res4 .obj4 = none

def disputatio_q63_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q63_a5 = 3 ∧ M.numSedContra .q63_a5 = 1 ∧ M.numResolutions .q63_a5 = 3 ∧
  M.disputatioEdge .q63_a5 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q63_a5 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q63_a5 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q63_a5 .respondeo .obj1 = none ∧
  M.disputatioEdge .q63_a5 .res4 .obj4 = none

def disputatio_q63_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.numObjections .q63_a6 = 3 ∧ M.numSedContra .q63_a6 = 1 ∧ M.numResolutions .q63_a6 = 3 ∧
  M.disputatioEdge .q63_a6 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q63_a6 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q63_a6 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q63_a6 .respondeo .obj1 = none ∧
  M.disputatioEdge .q63_a6 .res4 .obj4 = none

/-! ## Implicit-Premise Bundle, Ontological Anchors, & Per-Article First-Order Clauses -/

/-- Explicit conjunction of the five Scholastic/Aristotelian/Patristic bridge premises (`IP-0601`..`IP-0605`). -/
def ImplicitPremisesActive {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0601_sensible_sign_epistemic_proportionality ∧
  M.ip.ip_0602_sacramental_hylomorphism_and_institution ∧
  M.ip.ip_0603_salvation_history_necessity_proportion ∧
  M.ip.ip_0604_instrumental_causality_and_transient_power ∧
  M.ip.ip_0605_character_faculty_and_indelibility

/-- Core ontological & domain inhabitation foundation over `(U : Type)` witnessing all 7 New Law species, Old Law rites, grace, and characters. -/
def SacramentalDomainFoundation {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ontologia.gradus M.deus = .actusPurusDeus ∧
  M.ontologia.gradus M.humanitasChristi = .substantiaCompositaRationalis ∧
  M.ontologia.habetPotentiamPass M.humanitasChristi ∧
  M.estSacerdotiumAeternum M.humanitasChristi ∧
  (∀ sp : SpeciesSacramentiNovaeLegis,
    ∃ s : U, M.estSacramentumNovaeLegis s ∧ M.speciesSacramenti s = some sp) ∧
  (∃ v : U, M.estSacramentumVeterisLegis v ∧ ¬ M.estSacramentumNovaeLegis v) ∧
  (∃ g : U, M.estGratiaSanctificans g ∧ ¬ M.estResSensibilis g)

/-- `III.q60.a1`: Every sacrament belongs to the genus of sign, unified analogically by attribution to human sanctification (`IP-0601`). -/
def clause_q60_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0601_sensible_sign_epistemic_proportionality →
    M.modusDenominationisSigni = .analogiaAttributionis ∧
    (∀ s : U, (M.estSacramentumNovaeLegis s ∨ M.estSacramentumVeterisLegis s) →
      M.estSignum s ∧ M.estSignumReiSacrae s)

/-- `III.q60.a2`: Not every sign of a sacred thing is a sacrament, but strictly a sign of a sacred thing insofar as it sanctifies men (`IP-0601`). -/
def clause_q60_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0601_sensible_sign_epistemic_proportionality →
    (∀ x : U, (M.estSacramentumNovaeLegis x ∨ M.estSacramentumVeterisLegis x) ↔
      (M.estSignumReiSacrae x ∧ M.sanctificatHominem x)) ∧
    (∃ r : U, M.estSignumReiSacrae r ∧ ¬ M.sanctificatHominem r ∧
      ¬ M.estSacramentumNovaeLegis r ∧ ¬ M.estSacramentumVeterisLegis r)

/-- `III.q60.a3`: Every sacrament signifies a threefold temporal reality: Christ's past Passion, present grace, and future glory (`IP-0601`). -/
def clause_q60_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0601_sensible_sign_epistemic_proportionality →
    ∀ s : U, (M.estSacramentumNovaeLegis s ∨ M.estSacramentumVeterisLegis s) →
      M.significatTripliciter s .rememorativumPassionis ∧
      M.significatTripliciter s .demonstrativumGratiae ∧
      M.significatTripliciter s .prognosticumGloria

/-- `III.q60.a4`: Every sacrament is a sensible thing proportionate to human cognition, while the spiritual reality (`resTantum`) is non-sensible *simpliciter* and sensible only *secundum quid* as signified (`divergences` q60.a4). -/
def clause_q60_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0601_sensible_sign_epistemic_proportionality →
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.estResSensibilis s ∧
      M.cognitioHumanaPerSensibilia s ∧
      M.sensibilitasQualificata.simpliciter s ∧
      M.estResSensibilis (M.triplexStructura s).sacramentumTantum ∧
      M.estGratiaSanctificans (M.triplexStructura s).resTantum ∧
      ¬ M.estResSensibilis (M.triplexStructura s).resTantum) ∧
    (∀ g : U, M.estGratiaSanctificans g →
      ¬ M.sensibilitasQualificata.simpliciter g ∧
      M.sensibilitasQualificata.secundumQuid .resSpiritualisSignificata g)

/-- `III.q60.a5`: Determinate sensible matter instituted by God—never human arbitrariness—is required (`IP-0602`). -/
def clause_q60_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0602_sacramental_hylomorphism_and_institution →
    ∀ s : U, M.estSacramentumNovaeLegis s →
      M.habetMateriamDeterminatam s (M.triplexStructura s).sacramentumTantum ∧
      M.instituiturADeoMateria s ∧
      ¬ M.sufficitArbitriumHumanum s

/-- `III.q60.a6`: Words are required to determine the signification of sensible matter after the manner of form determining matter (`IP-0602`). -/
def clause_q60_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0602_sacramental_hylomorphism_and_institution →
    ∀ s : U, M.estSacramentumNovaeLegis s →
      ∃ m f : U,
        M.habetMateriamDeterminatam s m ∧
        M.habetFormamVerborum s f ∧
        M.determinatUtFormaMateriam f m

/-- `III.q60.a7`: Determinate words instituted by God are required as specifying sacramental form (`IP-0602`). -/
def clause_q60_a7 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0602_sacramental_hylomorphism_and_institution →
    ∀ s : U, M.estSacramentumNovaeLegis s →
      M.habetVerbaDeterminata s ∧
      M.instituiturADeoForma s ∧
      M.estSacramentumValidum s

/-- `III.q60.a8`: Corrupting the due sense invalidates the sacrament, while preserving the due sense retains validity though unauthorized change is illicit (`divergences` q60.a8). -/
def clause_q60_a8 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0602_sacramental_hylomorphism_and_institution →
    ∀ s : U, M.estSacramentumNovaeLegis s →
      ¬ M.estSacramentumValidum (M.variatioFormaeVerborum s .corrumpitSensumDebitum) ∧
      M.estSacramentumValidum (M.variatioFormaeVerborum s .servatSensumDebitum) ∧
      M.estMutatioIllicitaSineEcclesia s .servatSensumDebitum

/-- `III.q61.a1`: Sacraments are necessary for salvation *ex suppositione* and *ex convenientia*, without absolute necessity restricting God (`IP-0603`). -/
def clause_q61_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0603_salvation_history_necessity_proportion →
    M.adSalutemNecessarium .postAdventumChristi ∧
    M.ordoModalis.necessariumExSuppositione (M.adSalutemNecessarium .postAdventumChristi) ∧
    M.ordoModalis.conveniens (M.adSalutemNecessarium .postAdventumChristi) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.adSalutemNecessarium .postAdventumChristi)

/-- `III.q61.a2`: Before sin, in the defectless state of innocence, sacraments were neither necessary nor remedies (`IP-0603`). -/
def clause_q61_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0603_salvation_history_necessity_proportion →
    (∀ st : StatusHistoriaeSalutis, M.integritasSineDefectuPeccati st ↔ st = .antePeccatum) ∧
    ¬ M.adSalutemNecessarium .antePeccatum ∧
    ¬ M.remediumContraPeccatum .antePeccatum

/-- `III.q61.a3`: After sin and before Christ, sacraments were necessary as professions of faith in Christ to come without conferring grace *ex opere operato* (`divergences` q61.a3). -/
def clause_q61_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0603_salvation_history_necessity_proportion →
    M.adSalutemNecessarium .postPeccatumAnteChristum ∧
    M.remediumContraPeccatum .postPeccatumAnteChristum ∧
    ¬ M.confertGratiamExOpereOperato .postPeccatumAnteChristum ∧
    M.protestaturFidemInChristum .postPeccatumAnteChristum ∧
    ¬ M.necessitasAnteChristumQual.simpliciter .postPeccatumAnteChristum ∧
    M.necessitasAnteChristumQual.secundumQuid
      .protestatioFideiInChristumVenturum .postPeccatumAnteChristum ∧
    M.ordoModalis.necessariumExSuppositione (M.adSalutemNecessarium .postPeccatumAnteChristum) ∧
    M.ordoModalis.conveniens (M.adSalutemNecessarium .postPeccatumAnteChristum) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.adSalutemNecessarium .postPeccatumAnteChristum)

/-- `III.q61.a4`: After Christ's coming, sacraments are fewer in rite count, higher in perfection, and confer grace *ex opere operato* (`IP-0603`). -/
def clause_q61_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0603_salvation_history_necessity_proportion →
    M.adSalutemNecessarium .postAdventumChristi ∧
    M.confertGratiamExOpereOperato .postAdventumChristi ∧
    M.protestaturFidemInChristum .postAdventumChristi ∧
    M.numerusRituumDispensationis .postAdventumChristi <
      M.numerusRituumDispensationis .postPeccatumAnteChristum ∧
    M.gradusPerfectionisSigni .postAdventumChristi >
      M.gradusPerfectionisSigni .postPeccatumAnteChristum

/-- `III.q62.a1`: God alone causes grace principally (`∀ g, causatPrincipaliter g ↔ g = M.deus`), while New Law sacraments cause grace instrumentally (`divergences` q62.a1). -/
def clause_q62_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0604_instrumental_causality_and_transient_power →
    (∀ g : U, M.causatGratiamModo g .causaPrincipalis ↔ g = M.deus) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.causatGratiamModo s .causaInstrumentalis ∧
      ¬ M.causatGratiamModo s .causaPrincipalis ∧
      ¬ M.causalitasGratiaeQual.simpliciter s ∧
      M.causalitasGratiaeQual.secundumQuid .causaInstrumentalisGratiae s)

/-- `III.q62.a2`: Sacramental grace adds over sanctifying grace a special divine assistance directed to each sacrament's specific end (`IP-0604`). -/
def clause_q62_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0604_instrumental_causality_and_transient_power →
    ∀ s : U, ∀ sp : SpeciesSacramentiNovaeLegis,
      M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some sp →
        M.additAuxiliumSpecialeAdFinem s sp

/-- `III.q62.a3`: New Law sacraments contain grace significatively and instrumentally, never locally as in a vessel (`IP-0604`). -/
def clause_q62_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0604_instrumental_causality_and_transient_power →
    ∀ s : U, M.estSacramentumNovaeLegis s →
      M.continetGratiamModo s .tanquamInSigno ∧
      M.continetGratiamModo s .tanquamInCausaInstrumentali ∧
      ¬ M.continetGratiamModo s .tanquamInVaseLocaliter

/-- `III.q62.a4`: New Law sacraments possess a real, fluent/incomplete instrumental power, excluding *causa sine qua non* occasionalism (`IP-0604`). -/
def clause_q62_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0604_instrumental_causality_and_transient_power →
    ∀ s : U, M.estSacramentumNovaeLegis s →
      M.habetVirtutemInstrumentalem s ∧
      M.estVirtusFluensIncompleta s ∧
      ¬ M.estCausaSineQuaNonTantum s ∧
      M.modusCausalitatisRitus s = .perSe

/-- `III.q62.a5`: Two-step instrumental derivation chain from Christ's Passion through Christ's humanity (conjoined instrument) to New Law sacraments (separated instruments) (`divergences` q62.a5). -/
def clause_q62_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0604_instrumental_causality_and_transient_power →
    M.genusInstrumentiOf M.humanitasChristi = some .coniunctumHumanitasChristi ∧
    M.derivaturVirtusA M.humanitasChristi M.passioChristi ∧
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.genusInstrumentiOf s = some .separatumSacramentum ∧
      M.derivaturVirtusA s M.humanitasChristi ∧
      M.habetVirtutemInstrumentalem s)

/-- `III.q62.a6`: Old Law sacraments lacked instrumental grace-causing power and *per se* efficacy, justifying only through faith in Christ's Passion (`IP-0604`). -/
def clause_q62_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0604_instrumental_causality_and_transient_power →
    ∀ v : U, M.estSacramentumVeterisLegis v →
      ¬ M.causatGratiamModo v .causaInstrumentalis ∧
      ¬ M.causatGratiamModo v .causaPrincipalis ∧
      ¬ M.habetVirtutemInstrumentalem v ∧
      M.modusCausalitatisRitus v = .perAccidens ∧
      M.iustificatioExFidePassioniChristi v

/-- `III.q63.a1`: Character-imprinting New Law sacraments imprint a spiritual character deputing the faithful to divine worship, distinct *secundum quid* from grace (`IP-0605`). -/
def clause_q63_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0605_character_faculty_and_indelibility →
    (∀ s : U, M.imprimitCharacterem s →
      M.estSacramentumNovaeLegis s ∧
      M.deputatAdCultumDivinum s ∧
      ∃ c : U, M.characterSacramenti s = some c ∧
        M.estCharacter c ∧
        (M.triplexStructura s).resEtSacramentum = c ∧
        ¬ M.characterQualificatus.simpliciter c ∧
        M.characterQualificatus.secundumQuid .deputatioAdCultumDivinum c) ∧
    (∃ s : U, M.imprimitCharacterem s)

/-- `III.q63.a2`: Every sacramental character belongs to Aristotle's 2nd quality species (`potentiaSpiritualisInstrumentalis`), excluding `habitus`, `passio`, and `figuraCorporea` (`IP-0605`). -/
def clause_q63_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0605_character_faculty_and_indelibility →
    ∀ c : U, M.estCharacter c →
      M.genusCharacterisOf c = .potentiaSpiritualisInstrumentalis

/-- `III.q63.a3`: Every sacramental character configures the soul to Christ's priesthood by participation (*secundum quid*), not fullness of headship *simpliciter* (`IP-0605`). -/
def clause_q63_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0605_character_faculty_and_indelibility →
    ∀ c : U, M.estCharacter c →
      M.configuratSacerdotioChristi c M.humanitasChristi ∧
      ¬ M.sacerdotiumQualificatum.simpliciter c ∧
      M.sacerdotiumQualificatum.secundumQuid .participatioSacerdotiiChristi c

/-- `III.q63.a4`: The character is subjected in `potentiaIntellectiva` (excluding sensitive powers and body), whereas sanctifying grace inheres in `essentiaAnimae` (`divergences` q63.a4). -/
def clause_q63_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0605_character_faculty_and_indelibility →
    (∀ c : U, M.estCharacter c →
      M.subiectumInAnima c = .potentiaIntellectiva) ∧
    (∀ g : U, M.estGratiaSanctificans g →
      M.subiectumInAnima g = .essentiaAnimae) ∧
    (∀ c g : U, M.estCharacter c → M.estGratiaSanctificans g →
      ¬ M.distinctioGratiaeEtCharacteris.idemRe c g ∧
      M.distinctioGratiaeEtCharacteris.differensRatione c g)

/-- `III.q63.a5`: Rooted in Christ's eternal priesthood, every character is indelible—erased neither by sin nor by death—and remains across `inVia`, `comprehensorBeatus`, and `damnatus` (`divergences` q63.a5). -/
def clause_q63_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  (M.ip.ip_0605_character_faculty_and_indelibility ∧
   M.estSacerdotiumAeternum M.humanitasChristi) →
    ∀ c : U, M.estCharacter c →
      M.estCharacterIndelebilis c ∧
      ¬ M.deleturPerPeccatum c ∧
      ¬ M.deleturPerMortem c ∧
      M.permanetInStatu c .inVia ∧
      M.permanetInStatu c .comprehensorBeatus ∧
      M.permanetInStatu c .damnatus

/-- `III.q63.a6`: Among the seven New Law sacraments, exactly Baptism, Confirmation, and Orders (across distinct `OrdoSacramentalis` degrees) imprint a character (`IP-0605`). -/
def clause_q63_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.ip.ip_0605_character_faculty_and_indelibility →
    (∀ s : U, ∀ sp : SpeciesSacramentiNovaeLegis,
      M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some sp →
        (M.imprimitCharacterem s ↔
          (sp = .baptismus ∨ sp = .confirmatio ∨ sp = .ordo))) ∧
    (∃ cD cP cE : U,
      M.estCharacter cD ∧ M.gradusOrdinisCharacteris cD = some .diaconus ∧
      M.estCharacter cP ∧ M.gradusOrdinisCharacteris cP = some .presbyter ∧
      M.estCharacter cE ∧ M.gradusOrdinisCharacteris cE = some .episcopus)

/-! ## Restrictive Cluster Conjunction (`RespondeoBody`) -/

/--
Restrictive cluster-wide `RespondeoBody` conjoining *Disputatio* soundness across all 24 articles,
all five explicit implicit premises (`IP-0601`..`IP-0605`), domain foundation, and all 24
first-order doctrinal clauses.
-/
def RespondeoBody {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  DisputatioClusterSound M ∧
  ImplicitPremisesActive M ∧
  SacramentalDomainFoundation M ∧
  clause_q60_a1 M ∧ clause_q60_a2 M ∧ clause_q60_a3 M ∧ clause_q60_a4 M ∧
  clause_q60_a5 M ∧ clause_q60_a6 M ∧ clause_q60_a7 M ∧ clause_q60_a8 M ∧
  clause_q61_a1 M ∧ clause_q61_a2 M ∧ clause_q61_a3 M ∧ clause_q61_a4 M ∧
  clause_q62_a1 M ∧ clause_q62_a2 M ∧ clause_q62_a3 M ∧ clause_q62_a4 M ∧
  clause_q62_a5 M ∧ clause_q62_a6 M ∧
  clause_q63_a1 M ∧ clause_q63_a2 M ∧ clause_q63_a3 M ∧ clause_q63_a4 M ∧
  clause_q63_a5 M ∧ clause_q63_a6 M

/-! ## Formalized Article Theorems (24 / 24: `III.q60.a1` .. `III.q63.a6`) -/

/--
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "AnalogiaEntis", "Ratio"]
@english_summary "A sacrament belongs to the genus of sign by analogy of attribution to human sanctification (neither univocal nor equivocal via bridge_ip_0601_analogia_signi)."
-/
theorem thm_III_q60_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.modusDenominationisSigni = .analogiaAttributionis ∧
    M.modusDenominationisSigni ≠ .univocum ∧
    M.modusDenominationisSigni ≠ .aequivocum ∧
    (∀ s : U, (M.estSacramentumNovaeLegis s ∨ M.estSacramentumVeterisLegis s) →
      M.estSignum s ∧ M.estSignumReiSacrae s) ∧
    disputatio_q60_a1 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP1 := hB.2.1.1
  have ⟨hAna, hSign⟩ := hB.2.2.2.1 hIP1
  have hBridge :=
    bridge_ip_0601_analogia_signi M.ip M.modusDenominationisSigni hIP1 (fun _ => hAna)
  exact ⟨hAna, hBridge.1, hBridge.2, hSign,
    ⟨hNO .q60_a1, hNS .q60_a1, hNR .q60_a1,
      hDisp .q60_a1 .res1 .obj1, hDisp .q60_a1 .res2 .obj2, hDisp .q60_a1 .res3 .obj3,
      hDisp .q60_a1 .respondeo .obj1, hDisp .q60_a1 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "Ratio"]
@english_summary "Not every sign of a sacred thing is a sacrament; strictly a sacrament is a sign of a sacred thing insofar as it sanctifies men (analogical unity via bridge_ip_0601_analogia_signi)."
-/
theorem thm_III_q60_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ x : U, (M.estSacramentumNovaeLegis x ∨ M.estSacramentumVeterisLegis x) ↔
      (M.estSignumReiSacrae x ∧ M.sanctificatHominem x)) ∧
    (∃ r : U, M.estSignumReiSacrae r ∧ ¬ M.sanctificatHominem r ∧
      ¬ M.estSacramentumNovaeLegis r ∧ ¬ M.estSacramentumVeterisLegis r) ∧
    M.modusDenominationisSigni ≠ .univocum ∧
    disputatio_q60_a2 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP1 := hB.2.1.1
  have ⟨hAna, _⟩ := hB.2.2.2.1 hIP1
  have ⟨hIff, hEx⟩ := hB.2.2.2.2.1 hIP1
  have hBridge :=
    bridge_ip_0601_analogia_signi M.ip M.modusDenominationisSigni hIP1 (fun _ => hAna)
  exact ⟨hIff, hEx, hBridge.1,
    ⟨hNO .q60_a2, hNS .q60_a2, hNR .q60_a2,
      hDisp .q60_a2 .res1 .obj1, hDisp .q60_a2 .res2 .obj2, hDisp .q60_a2 .res3 .obj3,
      hDisp .q60_a2 .respondeo .obj1, hDisp .q60_a2 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "Gratia", "UltimusFinis"]
@english_summary "Every sacrament signifies three ordered realities: Christ's past Passion (rememorative), present grace (demonstrative), and future glory (prognostic), unified analogically (bridge_ip_0601)."
-/
theorem thm_III_q60_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, (M.estSacramentumNovaeLegis s ∨ M.estSacramentumVeterisLegis s) →
      M.significatTripliciter s .rememorativumPassionis ∧
      M.significatTripliciter s .demonstrativumGratiae ∧
      M.significatTripliciter s .prognosticumGloria) ∧
    M.modusDenominationisSigni ≠ .aequivocum ∧
    disputatio_q60_a3 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP1 := hB.2.1.1
  have ⟨hAna, _⟩ := hB.2.2.2.1 hIP1
  have hTrip := hB.2.2.2.2.2.1 hIP1
  have hBridge :=
    bridge_ip_0601_analogia_signi M.ip M.modusDenominationisSigni hIP1 (fun _ => hAna)
  exact ⟨hTrip, hBridge.2,
    ⟨hNO .q60_a3, hNS .q60_a3, hNR .q60_a3,
      hDisp .q60_a3 .res1 .obj1, hDisp .q60_a3 .res2 .obj2, hDisp .q60_a3 .res3 .obj3,
      hDisp .q60_a3 .respondeo .obj1, hDisp .q60_a3 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Natura", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "A sacrament is always a sensible sign proportionate to human cognition, while non-sensible sanctifying grace (resTantum) is distinguished via distinguo_simpliciter_secundumQuid and bridge_ip_0601 (RES_1->OBJ_1 distinguished)."
-/
theorem thm_III_q60_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.estResSensibilis s ∧
      M.cognitioHumanaPerSensibilia s ∧
      M.sensibilitasQualificata.simpliciter s ∧
      ¬ M.estResSensibilis (M.triplexStructura s).resTantum) ∧
    (∃ g : U, M.estGratiaSanctificans g ∧
      ¬ M.sensibilitasQualificata.simpliciter g ∧
      M.sensibilitasQualificata.secundumQuid .resSpiritualisSignificata g) ∧
    M.modusDenominationisSigni ≠ .univocum ∧
    disputatio_q60_a4 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP1 := hB.2.1.1
  have ⟨g, hg, _⟩ := hB.2.2.1.2.2.2.2.2.2
  have ⟨hAna, _⟩ := hB.2.2.2.1 hIP1
  have ⟨hSac, hGratQ⟩ := hB.2.2.2.2.2.2.1 hIP1
  have ⟨hNSimp, hSec⟩ := hGratQ g hg
  have hDist :=
    distinguo_simpliciter_secundumQuid M.sensibilitasQualificata g .resSpiritualisSignificata
      hNSimp hSec
  have hBridge :=
    bridge_ip_0601_analogia_signi M.ip M.modusDenominationisSigni hIP1 (fun _ => hAna)
  refine ⟨?_, ⟨g, hg, hDist.1, hDist.2⟩, hBridge.1,
    ⟨hNO .q60_a4, hNS .q60_a4, hNR .q60_a4,
      hDisp .q60_a4 .res1 .obj1, hDisp .q60_a4 .res2 .obj2, hDisp .q60_a4 .res3 .obj3,
      hDisp .q60_a4 .respondeo .obj1, hDisp .q60_a4 .res4 .obj4⟩⟩
  intro s hs
  have hS := hSac s hs
  exact ⟨hS.1, hS.2.1, hS.2.2.1, hS.2.2.2.2.2⟩

/--
@provenance st_id="III.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Substantia", "PerSe", "PerAccidens"]
@english_summary "Determinate sensible matter instituted by God—never human arbitrariness—is required for every New Law sacrament (deduced via bridge_ip_0602_hylomorphism_and_institution)."
-/
theorem thm_III_q60_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.habetMateriamDeterminatam s (M.triplexStructura s).sacramentumTantum ∧
      M.instituiturADeoMateria s ∧
      ¬ M.sufficitArbitriumHumanum s) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q60_a5 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP2 := hB.2.1.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have hA5 := hB.2.2.2.2.2.2.2.1 hIP2
  have hA7 := hB.2.2.2.2.2.2.2.2.2.1 hIP2
  have ⟨_, hDivM, hNoArb⟩ := hA5 s0 hs0
  have ⟨hDetV, hDivF, _⟩ := hA7 s0 hs0
  have hBridge :=
    bridge_ip_0602_hylomorphism_and_institution M.ip
      (M.instituiturADeoMateria s0) (M.instituiturADeoForma s0)
      (M.habetVerbaDeterminata s0) (M.sufficitArbitriumHumanum s0)
      hIP2 (fun _ => ⟨hDivM, hDivF, hDetV, hNoArb⟩)
  exact ⟨hA5, hBridge.2.2.2.2,
    ⟨hNO .q60_a5, hNS .q60_a5, hNR .q60_a5,
      hDisp .q60_a5 .res1 .obj1, hDisp .q60_a5 .res2 .obj2, hDisp .q60_a5 .res3 .obj3,
      hDisp .q60_a5 .respondeo .obj1, hDisp .q60_a5 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "FormaSubstantialis", "MateriaPrima", "PerSe"]
@english_summary "Words are required in New Law sacraments to determine the signification of sensible matter after the manner of form determining matter (bridge_ip_0602_hylomorphism_and_institution)."
-/
theorem thm_III_q60_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s →
      ∃ m f : U,
        M.habetMateriamDeterminatam s m ∧
        M.habetFormamVerborum s f ∧
        M.determinatUtFormaMateriam f m) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q60_a6 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP2 := hB.2.1.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have hA5 := hB.2.2.2.2.2.2.2.1 hIP2
  have hA6 := hB.2.2.2.2.2.2.2.2.1 hIP2
  have hA7 := hB.2.2.2.2.2.2.2.2.2.1 hIP2
  have ⟨_, hDivM, hNoArb⟩ := hA5 s0 hs0
  have ⟨hDetV, hDivF, _⟩ := hA7 s0 hs0
  have hBridge :=
    bridge_ip_0602_hylomorphism_and_institution M.ip
      (M.instituiturADeoMateria s0) (M.instituiturADeoForma s0)
      (M.habetVerbaDeterminata s0) (M.sufficitArbitriumHumanum s0)
      hIP2 (fun _ => ⟨hDivM, hDivF, hDetV, hNoArb⟩)
  exact ⟨hA6, hBridge.2.2.2.2,
    ⟨hNO .q60_a6, hNS .q60_a6, hNR .q60_a6,
      hDisp .q60_a6 .res1 .obj1, hDisp .q60_a6 .res2 .obj2, hDisp .q60_a6 .res3 .obj3,
      hDisp .q60_a6 .respondeo .obj1, hDisp .q60_a6 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q60.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Essentia", "PerSe"]
@english_summary "Determinate words instituted by God are required as specifying sacramental form giving species and validity (bridge_ip_0602_hylomorphism_and_institution)."
-/
theorem thm_III_q60_a7 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.habetVerbaDeterminata s ∧
      M.instituiturADeoForma s ∧
      M.estSacramentumValidum s ∧
      ¬ M.sufficitArbitriumHumanum s) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q60_a7 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP2 := hB.2.1.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have hA5 := hB.2.2.2.2.2.2.2.1 hIP2
  have hA7 := hB.2.2.2.2.2.2.2.2.2.1 hIP2
  have ⟨_, hDivM0, hNoArb0⟩ := hA5 s0 hs0
  have ⟨hDetV0, hDivF0, _⟩ := hA7 s0 hs0
  have hBridge0 :=
    bridge_ip_0602_hylomorphism_and_institution M.ip
      (M.instituiturADeoMateria s0) (M.instituiturADeoForma s0)
      (M.habetVerbaDeterminata s0) (M.sufficitArbitriumHumanum s0)
      hIP2 (fun _ => ⟨hDivM0, hDivF0, hDetV0, hNoArb0⟩)
  refine ⟨?_, hBridge0.2.2.2.2,
    ⟨hNO .q60_a7, hNS .q60_a7, hNR .q60_a7,
      hDisp .q60_a7 .res1 .obj1, hDisp .q60_a7 .res2 .obj2, hDisp .q60_a7 .res3 .obj3,
      hDisp .q60_a7 .respondeo .obj1, hDisp .q60_a7 .res4 .obj4⟩⟩
  intro s hs
  have ⟨_, hDivM, hNoArb⟩ := hA5 s hs
  have ⟨hDetV, hDivF, hVal⟩ := hA7 s hs
  have hBridge :=
    bridge_ip_0602_hylomorphism_and_institution M.ip
      (M.instituiturADeoMateria s) (M.instituiturADeoForma s)
      (M.habetVerbaDeterminata s) (M.sufficitArbitriumHumanum s)
      hIP2 (fun _ => ⟨hDivM, hDivF, hDetV, hNoArb⟩)
  exact ⟨hBridge.2.2.1, hBridge.2.1, hVal, hBridge.2.2.2.1⟩

/--
@provenance st_id="III.q60.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Intentio", "Ratio", "PerSe", "PerAccidens"]
@english_summary "Per-sacrament verbal alterations corrupting the due sense destroy validity, whereas variations preserving due sense remain valid yet illicit without Church authority (bridge_ip_0602)."
-/
theorem thm_III_q60_a8 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s →
      ¬ M.estSacramentumValidum (M.variatioFormaeVerborum s .corrumpitSensumDebitum) ∧
      M.estSacramentumValidum (M.variatioFormaeVerborum s .servatSensumDebitum) ∧
      M.estMutatioIllicitaSineEcclesia s .servatSensumDebitum) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q60_a8 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP2 := hB.2.1.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have hA5 := hB.2.2.2.2.2.2.2.1 hIP2
  have hA7 := hB.2.2.2.2.2.2.2.2.2.1 hIP2
  have hA8 := hB.2.2.2.2.2.2.2.2.2.2.1 hIP2
  have ⟨_, hDivM0, hNoArb0⟩ := hA5 s0 hs0
  have ⟨hDetV0, hDivF0, _⟩ := hA7 s0 hs0
  have hBridge :=
    bridge_ip_0602_hylomorphism_and_institution M.ip
      (M.instituiturADeoMateria s0) (M.instituiturADeoForma s0)
      (M.habetVerbaDeterminata s0) (M.sufficitArbitriumHumanum s0)
      hIP2 (fun _ => ⟨hDivM0, hDivF0, hDetV0, hNoArb0⟩)
  exact ⟨hA8, hBridge.2.2.2.2,
    ⟨hNO .q60_a8, hNS .q60_a8, hNR .q60_a8,
      hDisp .q60_a8 .res1 .obj1, hDisp .q60_a8 .res2 .obj2, hDisp .q60_a8 .res3 .obj3,
      hDisp .q60_a8 .respondeo .obj1, hDisp .q60_a8 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "UltimusFinis", "NecessariumExSuppositione", "Conveniens", "NecessariumAbsolute", "Possibile"]
@english_summary "Sacraments are necessary for salvation by suppositional necessity and fittingness—entailing possibility via bridge_ip_0603_suppositional_necessity—without collapsing into absolute necessity."
-/
theorem thm_III_q61_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.adSalutemNecessarium .postAdventumChristi ∧
    M.ordoModalis.necessariumExSuppositione (M.adSalutemNecessarium .postAdventumChristi) ∧
    M.ordoModalis.conveniens (M.adSalutemNecessarium .postAdventumChristi) ∧
    M.ordoModalis.possibile (M.adSalutemNecessarium .postAdventumChristi) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.adSalutemNecessarium .postAdventumChristi) ∧
    disputatio_q61_a1 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP3 := hB.2.1.2.2.1
  have ⟨hNec, hSupp, hConv, hNoAbs⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1 hIP3
  have hBridge :=
    bridge_ip_0603_suppositional_necessity M.ip M.ordoModalis
      (M.adSalutemNecessarium .postAdventumChristi) hIP3 (fun _ => ⟨hSupp, hConv, hNoAbs⟩)
  exact ⟨hNec, hBridge.1, hBridge.2.1, hBridge.2.2.1, hBridge.2.2.2,
    ⟨hNO .q61_a1, hNS .q61_a1, hNR .q61_a1,
      hDisp .q61_a1 .res1 .obj1, hDisp .q61_a1 .res2 .obj2, hDisp .q61_a1 .res3 .obj3,
      hDisp .q61_a1 .respondeo .obj1, hDisp .q61_a1 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Natura", "Peccatum"]
@english_summary "Before sin, in the state of defectless integrity (antePeccatum), sacraments were neither necessary for salvation nor remedies against sin."
-/
theorem thm_III_q61_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.integritasSineDefectuPeccati .antePeccatum ∧
    ¬ M.integritasSineDefectuPeccati .postPeccatumAnteChristum ∧
    ¬ M.adSalutemNecessarium .antePeccatum ∧
    ¬ M.remediumContraPeccatum .antePeccatum ∧
    disputatio_q61_a2 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP3 := hB.2.1.2.2.1
  have ⟨hIntIff, hNoNec, hNoRem⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP3
  have hNPost : ¬ M.integritasSineDefectuPeccati .postPeccatumAnteChristum := by
    intro h; cases (hIntIff .postPeccatumAnteChristum).mp h
  exact ⟨(hIntIff .antePeccatum).mpr rfl, hNPost, hNoNec, hNoRem,
    ⟨hNO .q61_a2, hNS .q61_a2, hNR .q61_a2,
      hDisp .q61_a2 .res1 .obj1, hDisp .q61_a2 .res2 .obj2, hDisp .q61_a2 .res3 .obj3,
      hDisp .q61_a2 .respondeo .obj1, hDisp .q61_a2 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione"]
@english_summary "After sin and before Christ, sacraments were suppositionally necessary (bridge_ip_0603) as sensible protestations of faith in Christ to come while not conferring grace ex opere operato (RES_2->OBJ_2 distinguished)."
-/
theorem thm_III_q61_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.adSalutemNecessarium .postPeccatumAnteChristum ∧
    M.remediumContraPeccatum .postPeccatumAnteChristum ∧
    ¬ M.confertGratiamExOpereOperato .postPeccatumAnteChristum ∧
    M.protestaturFidemInChristum .postPeccatumAnteChristum ∧
    (¬ M.necessitasAnteChristumQual.simpliciter .postPeccatumAnteChristum ∧
     M.necessitasAnteChristumQual.secundumQuid
       .protestatioFideiInChristumVenturum .postPeccatumAnteChristum) ∧
    M.ordoModalis.possibile (M.adSalutemNecessarium .postPeccatumAnteChristum) ∧
    disputatio_q61_a3 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP3 := hB.2.1.2.2.1
  have ⟨hNec, hRem, hNoExOp, hFid, hNSimp, hSec, hSupp, hConv, hNoAbs⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP3
  have hDist :=
    distinguo_simpliciter_secundumQuid M.necessitasAnteChristumQual .postPeccatumAnteChristum
      .protestatioFideiInChristumVenturum hNSimp hSec
  have hBridge :=
    bridge_ip_0603_suppositional_necessity M.ip M.ordoModalis
      (M.adSalutemNecessarium .postPeccatumAnteChristum) hIP3 (fun _ => ⟨hSupp, hConv, hNoAbs⟩)
  exact ⟨hNec, hRem, hNoExOp, hFid, hDist, hBridge.2.2.1,
    ⟨hNO .q61_a3, hNS .q61_a3, hNR .q61_a3,
      hDisp .q61_a3 .res1 .obj1, hDisp .q61_a3 .res2 .obj2, hDisp .q61_a3 .res3 .obj3,
      hDisp .q61_a3 .respondeo .obj1, hDisp .q61_a3 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Conveniens"]
@english_summary "After Christ's coming, sacraments remain suppositionally necessary (bridge_ip_0603) as fewer in rite count, higher in perfection, and efficaciously conferring grace ex opere operato."
-/
theorem thm_III_q61_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.adSalutemNecessarium .postAdventumChristi ∧
    M.confertGratiamExOpereOperato .postAdventumChristi ∧
    M.protestaturFidemInChristum .postAdventumChristi ∧
    M.numerusRituumDispensationis .postAdventumChristi <
      M.numerusRituumDispensationis .postPeccatumAnteChristum ∧
    M.gradusPerfectionisSigni .postAdventumChristi >
      M.gradusPerfectionisSigni .postPeccatumAnteChristum ∧
    M.ordoModalis.possibile (M.adSalutemNecessarium .postAdventumChristi) ∧
    disputatio_q61_a4 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP3 := hB.2.1.2.2.1
  have ⟨_, hSupp, hConv, hNoAbs⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1 hIP3
  have ⟨hNec, hExOp, hFid, hPauc, hPerf⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP3
  have hBridge :=
    bridge_ip_0603_suppositional_necessity M.ip M.ordoModalis
      (M.adSalutemNecessarium .postAdventumChristi) hIP3 (fun _ => ⟨hSupp, hConv, hNoAbs⟩)
  exact ⟨hNec, hExOp, hFid, hPauc, hPerf, hBridge.2.2.1,
    ⟨hNO .q61_a4, hNS .q61_a4, hNR .q61_a4,
      hDisp .q61_a4 .res1 .obj1, hDisp .q61_a4 .res2 .obj2, hDisp .q61_a4 .res3 .obj3,
      hDisp .q61_a4 .respondeo .obj1, hDisp .q61_a4 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "Gratia", "SecundumQuid"]
@english_summary "God alone (ActusPurus) is principal cause of grace, whereas every New Law sacrament causes grace instrumentally (bridge_ip_0604_instrumental_causality, RES_2->OBJ_2 distinguished)."
-/
theorem thm_III_q62_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.ontologia.esseIdemCumEssentia M.deus ∧
    (∀ g : U, M.causatGratiamModo g .causaPrincipalis ↔ g = M.deus) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.causatGratiamModo s .causaInstrumentalis ∧
      ¬ M.causatGratiamModo s .causaPrincipalis ∧
      ¬ M.causalitasGratiaeQual.simpliciter s ∧
      M.causalitasGratiaeQual.secundumQuid .causaInstrumentalisGratiae s) ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    disputatio_q62_a1 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP4 := hB.2.1.2.2.2.1
  have hGradD := hB.2.2.1.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have hPurus := actusPurus_excludit_compositionem M.ontologia M.deus hGradD
  have ⟨hPrincIff, hSacC⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨_, _, hNS0, hSec0⟩ := hSacC s0 hs0
  have hBridge0 :=
    bridge_ip_0604_instrumental_causality M.ip M.causalitasGratiaeQual s0
      .causaInstrumentalisGratiae hIP4 (fun _ => ⟨hNS0, hSec0⟩)
  exact ⟨hPurus.1, hPrincIff, hSacC, hBridge0.2,
    ⟨hNO .q62_a1, hNS .q62_a1, hNR .q62_a1,
      hDisp .q62_a1 .res1 .obj1, hDisp .q62_a1 .res2 .obj2, hDisp .q62_a1 .res3 .obj3,
      hDisp .q62_a1 .respondeo .obj1, hDisp .q62_a1 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "Virtus", "CausaFinalis", "CausaInstrumentalis"]
@english_summary "Sacramental grace adds to sanctifying grace and the virtues/gifts a special divine assistance ordered to the specific end of each sacrament (bridge_ip_0604)."
-/
theorem thm_III_q62_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, ∀ sp : SpeciesSacramentiNovaeLegis,
      M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some sp →
        M.additAuxiliumSpecialeAdFinem s sp) ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    disputatio_q62_a2 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP4 := hB.2.1.2.2.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have ⟨_, hSacC⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have hC2 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨_, _, hNS0, hSec0⟩ := hSacC s0 hs0
  have hBridge :=
    bridge_ip_0604_instrumental_causality M.ip M.causalitasGratiaeQual s0
      .causaInstrumentalisGratiae hIP4 (fun _ => ⟨hNS0, hSec0⟩)
  exact ⟨hC2, hBridge.2,
    ⟨hNO .q62_a2, hNS .q62_a2, hNR .q62_a2,
      hDisp .q62_a2 .res1 .obj1, hDisp .q62_a2 .res2 .obj2, hDisp .q62_a2 .res3 .obj3,
      hDisp .q62_a2 .respondeo .obj1, hDisp .q62_a2 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Signum", "CausaInstrumentalis"]
@english_summary "New Law sacraments contain grace significatively and virtually as instrumental causes (bridge_ip_0604), never locally as liquid in a vessel."
-/
theorem thm_III_q62_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.continetGratiamModo s .tanquamInSigno ∧
      M.continetGratiamModo s .tanquamInCausaInstrumentali ∧
      ¬ M.continetGratiamModo s .tanquamInVaseLocaliter) ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    disputatio_q62_a3 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP4 := hB.2.1.2.2.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have ⟨_, hSacC⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have hC3 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨_, _, hNS0, hSec0⟩ := hSacC s0 hs0
  have hBridge :=
    bridge_ip_0604_instrumental_causality M.ip M.causalitasGratiaeQual s0
      .causaInstrumentalisGratiae hIP4 (fun _ => ⟨hNS0, hSec0⟩)
  exact ⟨hC3, hBridge.2,
    ⟨hNO .q62_a3, hNS .q62_a3, hNR .q62_a3,
      hDisp .q62_a3 .res1 .obj1, hDisp .q62_a3 .res2 .obj2, hDisp .q62_a3 .res3 .obj3,
      hDisp .q62_a3 .respondeo .obj1, hDisp .q62_a3 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "CausaInstrumentalis", "Gratia", "PotentiaActiva"]
@english_summary "A real, fluent/incomplete instrumental power resides in New Law sacraments—excluding causa sine qua non occasionalism—via bridge_ip_0604 (4 OBJ / 4 RES)."
-/
theorem thm_III_q62_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.habetVirtutemInstrumentalem s ∧
      M.estVirtusFluensIncompleta s ∧
      ¬ M.estCausaSineQuaNonTantum s ∧
      M.modusCausalitatisRitus s = .perSe) ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    disputatio_q62_a4 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP4 := hB.2.1.2.2.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have ⟨_, hSacC⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have hC4 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨_, _, hNS0, hSec0⟩ := hSacC s0 hs0
  have hBridge :=
    bridge_ip_0604_instrumental_causality M.ip M.causalitasGratiaeQual s0
      .causaInstrumentalisGratiae hIP4 (fun _ => ⟨hNS0, hSec0⟩)
  exact ⟨hC4, hBridge.2,
    ⟨hNO .q62_a4, hNS .q62_a4, hNR .q62_a4,
      hDisp .q62_a4 .res1 .obj1, hDisp .q62_a4 .res2 .obj2,
      hDisp .q62_a4 .res3 .obj3, hDisp .q62_a4 .res4 .obj4,
      hDisp .q62_a4 .respondeo .obj1, hDisp .q62_a4 .res5 .obj5⟩⟩

/--
@provenance st_id="III.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "CausaInstrumentalis", "CausaEfficiens"]
@english_summary "New Law sacraments (separated instruments) derive their grace-causing power via a two-step relational chain from Christ's Passion through Christ's humanity (conjoined instrument, distinct from separated instruments; bridge_ip_0604)."
-/
theorem thm_III_q62_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.genusInstrumentiOf M.humanitasChristi = some .coniunctumHumanitasChristi ∧
    M.derivaturVirtusA M.humanitasChristi M.passioChristi ∧
    (∀ s : U, M.estSacramentumNovaeLegis s →
      M.genusInstrumentiOf s = some .separatumSacramentum ∧
      M.genusInstrumentiOf s ≠ M.genusInstrumentiOf M.humanitasChristi ∧
      M.derivaturVirtusA s M.humanitasChristi ∧
      M.habetVirtutemInstrumentalem s) ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    disputatio_q62_a5 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP4 := hB.2.1.2.2.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have ⟨_, hSacC⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨hConj, hDerCP, hSepChain⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨_, _, hNS0, hSec0⟩ := hSacC s0 hs0
  have hBridge :=
    bridge_ip_0604_instrumental_causality M.ip M.causalitasGratiaeQual s0
      .causaInstrumentalisGratiae hIP4 (fun _ => ⟨hNS0, hSec0⟩)
  refine ⟨hConj, hDerCP, ?_, hBridge.2,
    ⟨hNO .q62_a5, hNS .q62_a5, hNR .q62_a5,
      hDisp .q62_a5 .res1 .obj1, hDisp .q62_a5 .res2 .obj2, hDisp .q62_a5 .res3 .obj3,
      hDisp .q62_a5 .respondeo .obj1, hDisp .q62_a5 .res4 .obj4⟩⟩
  intro s hs
  have ⟨hSep, hDerSC, hVirt⟩ := hSepChain s hs
  have hNe : M.genusInstrumentiOf s ≠ M.genusInstrumentiOf M.humanitasChristi := by
    rw [hSep, hConj]; decide
  exact ⟨hSep, hNe, hDerSC, hVirt⟩

/--
@provenance st_id="III.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "PerAccidens", "PerSe"]
@english_summary "Old Law sacraments did not cause sanctifying grace instrumentally or per se (operating only perAccidens ≠ perSe via bridge_ip_0602 and bridge_ip_0604), with justification coming through faith in Christ's Passion."
-/
theorem thm_III_q62_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ v : U, M.estSacramentumVeterisLegis v →
      ¬ M.causatGratiamModo v .causaInstrumentalis ∧
      ¬ M.habetVirtutemInstrumentalem v ∧
      M.modusCausalitatisRitus v = .perAccidens ∧
      M.modusCausalitatisRitus v ≠ .perSe ∧
      M.iustificatioExFidePassioniChristi v) ∧
    (∃ v : U, M.estSacramentumVeterisLegis v ∧ ¬ M.habetVirtutemInstrumentalem v) ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    disputatio_q62_a6 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP4 := hB.2.1.2.2.2.1
  have ⟨s0, hs0, _⟩ := hB.2.2.1.2.2.2.2.1 .baptismus
  have ⟨v0, hv0, _⟩ := hB.2.2.1.2.2.2.2.2.1
  have ⟨_, hSacC⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have hC6 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨_, _, hNS0, hSec0⟩ := hSacC s0 hs0
  have hBridge :=
    bridge_ip_0604_instrumental_causality M.ip M.causalitasGratiaeQual s0
      .causaInstrumentalisGratiae hIP4 (fun _ => ⟨hNS0, hSec0⟩)
  refine ⟨?_, ⟨v0, hv0, (hC6 v0 hv0).2.2.1⟩, hBridge.2,
    ⟨hNO .q62_a6, hNS .q62_a6, hNR .q62_a6,
      hDisp .q62_a6 .res1 .obj1, hDisp .q62_a6 .res2 .obj2, hDisp .q62_a6 .res3 .obj3,
      hDisp .q62_a6 .respondeo .obj1, hDisp .q62_a6 .res4 .obj4⟩⟩
  intro v hv
  have ⟨hNI, _, hNV, hMod, hFid⟩ := hC6 v hv
  have hNPerSe : M.modusCausalitatisRitus v ≠ .perSe := by rw [hMod]; decide
  exact ⟨hNI, hNV, hMod, hNPerSe, hFid⟩

/--
@provenance st_id="III.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Sacramentum", "SecundumQuid", "Simpliciter"]
@english_summary "Character-imprinting New Law sacraments imprint a spiritual resEtSacramentum character deputing the faithful to divine worship, distinguished from sanctifying grace via bridge_ip_0605 (RES_2->OBJ_2 distinguished)."
-/
theorem thm_III_q63_a1 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∃ s c : U,
      M.estSacramentumNovaeLegis s ∧
      M.imprimitCharacterem s ∧
      M.deputatAdCultumDivinum s ∧
      M.characterSacramenti s = some c ∧
      M.estCharacter c ∧
      (M.triplexStructura s).resEtSacramentum = c ∧
      ¬ M.characterQualificatus.simpliciter c ∧
      M.characterQualificatus.secundumQuid .deputatioAdCultumDivinum c) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    disputatio_q63_a1 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP5 := hB.2.1.2.2.2.2
  have hAet := hB.2.2.1.2.2.2.1
  have ⟨hCharRule, ⟨s, hsImp⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD5 :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP5, hAet⟩
  have ⟨hNov, hDep, ⟨c, hOptC, hc, hResEtSac, hNSimp, hSec⟩⟩ := hCharRule s hsImp
  have ⟨_, _, _, hVia, hBeat, hDamn⟩ := hD5 c hc
  have hBridge :=
    bridge_ip_0605_character_faculty_and_indelibility M.ip M.characterQualificatus c
      .deputatioAdCultumDivinum (M.permanetInStatu c) hIP5
      (fun _ => ⟨hNSimp, hSec, hVia, hBeat, hDamn⟩)
  exact ⟨⟨s, c, hNov, hsImp, hDep, hOptC, hc, hResEtSac, hBridge.1.1, hBridge.1.2⟩,
    hBridge.2.2.2.2.1,
    ⟨hNO .q63_a1, hNS .q63_a1, hNR .q63_a1,
      hDisp .q63_a1 .res1 .obj1, hDisp .q63_a1 .res2 .obj2, hDisp .q63_a1 .res3 .obj3,
      hDisp .q63_a1 .respondeo .obj1, hDisp .q63_a1 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "PotentiaActiva", "PotentiaPassiva", "Habitus"]
@english_summary "Every sacramental character is an instrumental spiritual power (potentiaSpiritualisInstrumentalis)—distinct from habit, passion, and corporeal figure—grounded in bridge_ip_0605 (4 OBJ / 4 RES)."
-/
theorem thm_III_q63_a2 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ c : U, M.estCharacter c →
      M.genusCharacterisOf c = .potentiaSpiritualisInstrumentalis ∧
      M.genusCharacterisOf c ≠ .habitus ∧
      M.genusCharacterisOf c ≠ .passio ∧
      M.genusCharacterisOf c ≠ .figuraCorporea) ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.episcopus ∧
    disputatio_q63_a2 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP5 := hB.2.1.2.2.2.2
  have hAet := hB.2.2.1.2.2.2.1
  have ⟨hCharRule, ⟨s, hsImp⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD2 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD5 :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP5, hAet⟩
  have ⟨_, _, ⟨c0, _, hc0, _, hNS0, hSec0⟩⟩ := hCharRule s hsImp
  have ⟨_, _, _, hVia, hBeat, hDamn⟩ := hD5 c0 hc0
  have hBridge :=
    bridge_ip_0605_character_faculty_and_indelibility M.ip M.characterQualificatus c0
      .deputatioAdCultumDivinum (M.permanetInStatu c0) hIP5
      (fun _ => ⟨hNS0, hSec0, hVia, hBeat, hDamn⟩)
  refine ⟨?_, hBridge.2.2.2.2.2,
    ⟨hNO .q63_a2, hNS .q63_a2, hNR .q63_a2,
      hDisp .q63_a2 .res1 .obj1, hDisp .q63_a2 .res2 .obj2,
      hDisp .q63_a2 .res3 .obj3, hDisp .q63_a2 .res4 .obj4,
      hDisp .q63_a2 .respondeo .obj1, hDisp .q63_a2 .res5 .obj5⟩⟩
  intro c hc
  have hGen := hD2 c hc
  refine ⟨hGen, ?_, ?_, ?_⟩ <;> rw [hGen] <;> decide

/--
@provenance st_id="III.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Participatio", "SecundumQuid", "Simpliciter"]
@english_summary "Every sacramental character is the character of Christ, configuring the faithful to His priesthood by participation rather than fullness of Headship simpliciter (bridge_ip_0605, RES_2->OBJ_2 distinguished)."
-/
theorem thm_III_q63_a3 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ c : U, M.estCharacter c →
      M.configuratSacerdotioChristi c M.humanitasChristi ∧
      ¬ M.sacerdotiumQualificatum.simpliciter c ∧
      M.sacerdotiumQualificatum.secundumQuid .participatioSacerdotiiChristi c) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    disputatio_q63_a3 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP5 := hB.2.1.2.2.2.2
  have hAet := hB.2.2.1.2.2.2.1
  have ⟨hCharRule, ⟨s, hsImp⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD3 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD5 :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP5, hAet⟩
  have ⟨_, _, ⟨c0, _, hc0, _, _, _⟩⟩ := hCharRule s hsImp
  have ⟨_, hNS0, hSec0⟩ := hD3 c0 hc0
  have ⟨_, _, _, hVia, hBeat, hDamn⟩ := hD5 c0 hc0
  have hBridge :=
    bridge_ip_0605_character_faculty_and_indelibility M.ip M.sacerdotiumQualificatum c0
      .participatioSacerdotiiChristi (M.permanetInStatu c0) hIP5
      (fun _ => ⟨hNS0, hSec0, hVia, hBeat, hDamn⟩)
  exact ⟨hD3, hBridge.2.2.2.2.1,
    ⟨hNO .q63_a3, hNS .q63_a3, hNR .q63_a3,
      hDisp .q63_a3 .res1 .obj1, hDisp .q63_a3 .res2 .obj2, hDisp .q63_a3 .res3 .obj3,
      hDisp .q63_a3 .respondeo .obj1, hDisp .q63_a3 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Essentia", "Gratia", "IdemRe", "DifferensRatione"]
@english_summary "Every sacramental character inheres in potentiaIntellectiva (excluding essentiaAnimae, potentiaSensitiva, and corpus), distinct re et ratione from sanctifying grace in essentiaAnimae (bridge_ip_0605)."
-/
theorem thm_III_q63_a4 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ c : U, M.estCharacter c →
      M.subiectumInAnima c = .potentiaIntellectiva ∧
      M.subiectumInAnima c ≠ .essentiaAnimae ∧
      M.subiectumInAnima c ≠ .potentiaSensitiva ∧
      M.subiectumInAnima c ≠ .corpus) ∧
    (∀ c g : U, M.estCharacter c → M.estGratiaSanctificans g →
      M.subiectumInAnima g = .essentiaAnimae ∧
      M.subiectumInAnima c ≠ M.subiectumInAnima g ∧
      ¬ M.distinctioGratiaeEtCharacteris.idemRe c g ∧
      M.distinctioGratiaeEtCharacteris.differensRatione c g) ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.episcopus ∧
    disputatio_q63_a4 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP5 := hB.2.1.2.2.2.2
  have hAet := hB.2.2.1.2.2.2.1
  have ⟨hCharRule, ⟨s, hsImp⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have ⟨hSubC, hSubG, hDistCG⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD5 :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP5, hAet⟩
  have ⟨_, _, ⟨c0, _, hc0, _, hNS0, hSec0⟩⟩ := hCharRule s hsImp
  have ⟨_, _, _, hVia, hBeat, hDamn⟩ := hD5 c0 hc0
  have hBridge :=
    bridge_ip_0605_character_faculty_and_indelibility M.ip M.characterQualificatus c0
      .deputatioAdCultumDivinum (M.permanetInStatu c0) hIP5
      (fun _ => ⟨hNS0, hSec0, hVia, hBeat, hDamn⟩)
  refine ⟨?_, ?_, hBridge.2.2.2.2.2,
    ⟨hNO .q63_a4, hNS .q63_a4, hNR .q63_a4,
      hDisp .q63_a4 .res1 .obj1, hDisp .q63_a4 .res2 .obj2, hDisp .q63_a4 .res3 .obj3,
      hDisp .q63_a4 .respondeo .obj1, hDisp .q63_a4 .res4 .obj4⟩⟩
  · intro c hc
    have hS := hSubC c hc
    refine ⟨hS, ?_, ?_, ?_⟩ <;> rw [hS] <;> decide
  · intro c g hc hg
    have hSC := hSubC c hc
    have hSG := hSubG g hg
    have hNe : M.subiectumInAnima c ≠ M.subiectumInAnima g := by rw [hSC, hSG]; decide
    have ⟨hNId, hDiff⟩ := hDistCG c g hc hg
    exact ⟨hSG, hNe, hNId, hDiff⟩

/--
@provenance st_id="III.q63.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Peccatum", "StatusViae"]
@english_summary "Because Christ's priesthood is eternal, every sacramental character inheres indelibly—erased neither by sin nor by death—and remains across inVia, comprehensorBeatus, and damnatus (bridge_ip_0605)."
-/
theorem thm_III_q63_a5 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    M.estSacerdotiumAeternum M.humanitasChristi ∧
    (∀ c : U, M.estCharacter c →
      M.estCharacterIndelebilis c ∧
      ¬ M.deleturPerPeccatum c ∧
      ¬ M.deleturPerMortem c ∧
      M.permanetInStatu c .inVia ∧
      M.permanetInStatu c .comprehensorBeatus ∧
      M.permanetInStatu c .damnatus) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    disputatio_q63_a5 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP5 := hB.2.1.2.2.2.2
  have hAet := hB.2.2.1.2.2.2.1
  have ⟨hCharRule, ⟨s, hsImp⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD5 :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP5, hAet⟩
  have ⟨_, _, ⟨c0, _, hc0, _, hNS0, hSec0⟩⟩ := hCharRule s hsImp
  have ⟨_, _, _, hVia, hBeat, hDamn⟩ := hD5 c0 hc0
  have hBridge :=
    bridge_ip_0605_character_faculty_and_indelibility M.ip M.characterQualificatus c0
      .deputatioAdCultumDivinum (M.permanetInStatu c0) hIP5
      (fun _ => ⟨hNS0, hSec0, hVia, hBeat, hDamn⟩)
  exact ⟨hAet, hD5, hBridge.2.2.2.2.1,
    ⟨hNO .q63_a5, hNS .q63_a5, hNR .q63_a5,
      hDisp .q63_a5 .res1 .obj1, hDisp .q63_a5 .res2 .obj2, hDisp .q63_a5 .res3 .obj3,
      hDisp .q63_a5 .respondeo .obj1, hDisp .q63_a5 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q63.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Sacramentum"]
@english_summary "Among the seven New Law sacraments, exactly Baptism, Confirmation, and Orders (across diaconus ≠ episcopus via bridge_ip_0605) imprint a character, while Eucharist, Penance, Extreme Unction, and Matrimony do not."
-/
theorem thm_III_q63_a6 {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) (hB : RespondeoBody M) :
    (∀ s : U, M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some .baptismus →
      M.imprimitCharacterem s) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some .confirmatio →
      M.imprimitCharacterem s) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some .ordo →
      M.imprimitCharacterem s) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some .eucharistia →
      ¬ M.imprimitCharacterem s) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some .paenitentia →
      ¬ M.imprimitCharacterem s) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some .extremaUnctio →
      ¬ M.imprimitCharacterem s) ∧
    (∀ s : U, M.estSacramentumNovaeLegis s → M.speciesSacramenti s = some .matrimonium →
      ¬ M.imprimitCharacterem s) ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.episcopus ∧
    disputatio_q63_a6 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.1
  have hIP5 := hB.2.1.2.2.2.2
  have hAet := hB.2.2.1.2.2.2.1
  have ⟨hCharRule, ⟨s0, hsImp⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hD5 :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP5, hAet⟩
  have ⟨hIff, _⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 hIP5
  have ⟨_, _, ⟨c0, _, hc0, _, hNS0, hSec0⟩⟩ := hCharRule s0 hsImp
  have ⟨_, _, _, hVia, hBeat, hDamn⟩ := hD5 c0 hc0
  have hBridge :=
    bridge_ip_0605_character_faculty_and_indelibility M.ip M.characterQualificatus c0
      .deputatioAdCultumDivinum (M.permanetInStatu c0) hIP5
      (fun _ => ⟨hNS0, hSec0, hVia, hBeat, hDamn⟩)
  refine ⟨fun s hs hSp => (hIff s .baptismus hs hSp).mpr (Or.inl rfl),
    fun s hs hSp => (hIff s .confirmatio hs hSp).mpr (Or.inr (Or.inl rfl)),
    fun s hs hSp => (hIff s .ordo hs hSp).mpr (Or.inr (Or.inr rfl)),
    ?_, ?_, ?_, ?_, hBridge.2.2.2.2.2,
    ⟨hNO .q63_a6, hNS .q63_a6, hNR .q63_a6,
      hDisp .q63_a6 .res1 .obj1, hDisp .q63_a6 .res2 .obj2, hDisp .q63_a6 .res3 .obj3,
      hDisp .q63_a6 .respondeo .obj1, hDisp .q63_a6 .res4 .obj4⟩⟩
  · intro s hs hSp hImp
    rcases (hIff s .eucharistia hs hSp).mp hImp with h | h | h <;> cases h
  · intro s hs hSp hImp
    rcases (hIff s .paenitentia hs hSp).mp hImp with h | h | h <;> cases h
  · intro s hs hSp hImp
    rcases (hIff s .extremaUnctio hs hSp).mp hImp with h | h | h <;> cases h
  · intro s hs hSp hImp
    rcases (hIff s .matrimonium hs hSp).mp hImp with h | h | h <;> cases h

end FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere
