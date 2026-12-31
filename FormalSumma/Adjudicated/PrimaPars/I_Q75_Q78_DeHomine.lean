import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine

/-!
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Motus", "PerSe", "MateriaSignata", "Substantia", "Ens", "SecundumSe", "Accidens", "PerAccidens", "Habitus", "Essentia", "Ratio", "Simpliciter", "Virtus", "FormaSubstantialis", "FormaAccidentalis", "SecundumQuid", "Conveniens", "ActusPrimus", "Beatitudo", "Participatio", "AnimaSeparata", "PotentiaPassiva", "Intentio"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP formalization of Summa Theologiae Prima Pars, Questions 75-78 (I_Q75_Q78_DeHomine, 27 articles): essence of the soul (q. 75), union of soul and body (q. 76, following the authentic Latin ordering on q76.a6 and q76.a7), powers of the soul in general (q. 77), and special genera/species of powers including vegetative, five exterior senses, and four interior senses (q. 78). Parameterized over a first-order typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags, 0 unused fields, 0 QualifiedPred conflations), direct deductive coupling to ActionCorridor (HabitusCorridorSpec and FacultasCorridor), active deductive consumption of ImplicitPremises IP-0751..IP-0755 across all 27 articles, PhysicalCosmology invariance on I.q75.a6, and a total negatively-guarded Option ModusResponsionis Disputatio table across all 27 articles including non-bijective I.q76.a1 and I.q78.a1."
-/

namespace FormalSumma.Adjudicated.I_Q75_Q78_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine

/-! ## Complete 27-Article *Disputatio* Enumeration & Negatively-Guarded `Option` Edge Table -/

/-- Canonical identifiers for all 27 articles in cluster `I_Q75_Q78_DeHomine`. -/
inductive ArticulusCluster where
  | I_q75_a1 | I_q75_a2 | I_q75_a3 | I_q75_a4 | I_q75_a5 | I_q75_a6 | I_q75_a7
  | I_q76_a1 | I_q76_a2 | I_q76_a3 | I_q76_a4 | I_q76_a5 | I_q76_a6 | I_q76_a7 | I_q76_a8
  | I_q77_a1 | I_q77_a2 | I_q77_a3 | I_q77_a4 | I_q77_a5 | I_q77_a6 | I_q77_a7 | I_q77_a8
  | I_q78_a1 | I_q78_a2 | I_q78_a3 | I_q78_a4
  deriving DecidableEq, Repr

/-- Dialectical resolution mode connecting an `ad` reply or direct *Respondeo* clause to objections. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directInRespondeo
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q75_a1 => ⟨"I.q75.a1"⟩
  | .I_q75_a2 => ⟨"I.q75.a2"⟩
  | .I_q75_a3 => ⟨"I.q75.a3"⟩
  | .I_q75_a4 => ⟨"I.q75.a4"⟩
  | .I_q75_a5 => ⟨"I.q75.a5"⟩
  | .I_q75_a6 => ⟨"I.q75.a6"⟩
  | .I_q75_a7 => ⟨"I.q75.a7"⟩
  | .I_q76_a1 => ⟨"I.q76.a1"⟩
  | .I_q76_a2 => ⟨"I.q76.a2"⟩
  | .I_q76_a3 => ⟨"I.q76.a3"⟩
  | .I_q76_a4 => ⟨"I.q76.a4"⟩
  | .I_q76_a5 => ⟨"I.q76.a5"⟩
  | .I_q76_a6 => ⟨"I.q76.a6"⟩
  | .I_q76_a7 => ⟨"I.q76.a7"⟩
  | .I_q76_a8 => ⟨"I.q76.a8"⟩
  | .I_q77_a1 => ⟨"I.q77.a1"⟩
  | .I_q77_a2 => ⟨"I.q77.a2"⟩
  | .I_q77_a3 => ⟨"I.q77.a3"⟩
  | .I_q77_a4 => ⟨"I.q77.a4"⟩
  | .I_q77_a5 => ⟨"I.q77.a5"⟩
  | .I_q77_a6 => ⟨"I.q77.a6"⟩
  | .I_q77_a7 => ⟨"I.q77.a7"⟩
  | .I_q77_a8 => ⟨"I.q77.a8"⟩
  | .I_q78_a1 => ⟨"I.q78.a1"⟩
  | .I_q78_a2 => ⟨"I.q78.a2"⟩
  | .I_q78_a3 => ⟨"I.q78.a3"⟩
  | .I_q78_a4 => ⟨"I.q78.a4"⟩

/-- Exact `numObjections` count matching `FormalSumma/Structure/PrimaPars.lean` across all 27 articles. -/
def canonNumObjections : ArticulusCluster → Nat
  | .I_q75_a4 => 2
  | .I_q75_a5 | .I_q76_a3 | .I_q76_a4 | .I_q76_a5 | .I_q77_a3 | .I_q78_a1 | .I_q78_a2 | .I_q78_a3 => 4
  | .I_q76_a8 => 5
  | .I_q76_a1 | .I_q76_a2 | .I_q77_a8 | .I_q78_a4 => 6
  | .I_q77_a1 => 7
  | _ => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/PrimaPars.lean` (`1` across all 27 articles). -/
def canonNumSedContra : ArticulusCluster → Nat
  | _ => 1

/-- Exact standalone `ad` reply count (`4` for non-bijective `I.q76.a1`, `2` for non-bijective `I.q78.a1`). -/
def canonNumResponsiones : ArticulusCluster → Nat
  | .I_q76_a1 => 4
  | .I_q78_a1 => 2
  | a => canonNumObjections a

/-- Total `Option ModusResponsionis` map for objections answered directly inside the *Respondeo*
    (`some .directInRespondeo` solely on `I.q76.a1` `OBJ_2, OBJ_3` and `I.q78.a1` `OBJ_1, OBJ_2`;
    `none` everywhere else). -/
def canonDirectRespondeo (a : ArticulusCluster) (obj : Nat) : Option ModusResponsionis :=
  match a, obj with
  | .I_q76_a1, 2 | .I_q76_a1, 3 => some .directInRespondeo
  | .I_q78_a1, 1 | .I_q78_a1, 2 => some .directInRespondeo
  | _, _ => none

/-- Complete, negatively-guarded `Option ModusResponsionis` edge table `(art, res, obj)` across all 27 articles
    matching `FormalSumma/Structure/PrimaPars.lean` and returning `none` on every non-edge or out-of-range index. -/
def canonDisputatioEdge (a : ArticulusCluster) (res obj : Nat) : Option ModusResponsionis :=
  match a with
  | .I_q75_a1 | .I_q75_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .I_q75_a3 | .I_q77_a7 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | _, _ => none
  | .I_q75_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | _, _ => none
  | .I_q75_a5 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .distinguishedSecundumQuid
      | _, _ => none
  | .I_q75_a6 | .I_q75_a7 | .I_q76_a6 | .I_q77_a2 | .I_q77_a4 | .I_q77_a6 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  -- Non-bijective article #1: I.q76.a1 (6 OBJ, 1 SC, 4 RES; DirectResp: OBJ_2, OBJ_3)
  | .I_q76_a1 =>
      match res, obj with
      | 1, 1 | 2, 4 | 3, 5 | 4, 6 => some .refutedPremise
      | _, _ => none
  | .I_q76_a2 | .I_q77_a8 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 | 5, 5 | 6, 6 => some .refutedPremise
      | _, _ => none
  | .I_q76_a3 | .I_q76_a5 | .I_q78_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .I_q76_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .I_q76_a7 | .I_q77_a5 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .I_q76_a8 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 | 5, 5 => some .refutedPremise
      | _, _ => none
  | .I_q77_a1 =>
      match res, obj with
      | 2, 2 => some .distinguishedSecundumQuid
      | 1, 1 | 3, 3 | 4, 4 | 5, 5 | 6, 6 | 7, 7 => some .refutedPremise
      | _, _ => none
  | .I_q77_a3 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2 | 4, 4 => some .distinguishedSecundumQuid
      | _, _ => none
  -- Non-bijective article #2: I.q78.a1 (4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2)
  | .I_q78_a1 =>
      match res, obj with
      | 1, 3 | 2, 4 => some .refutedPremise
      | _, _ => none
  | .I_q78_a3 =>
      match res, obj with
      | 2, 2 => some .distinguishedSecundumQuid
      | 1, 1 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .I_q78_a4 =>
      match res, obj with
      | 2, 2 | 4, 4 => some .distinguishedSecundumQuid
      | 1, 1 | 3, 3 | 5, 5 | 6, 6 => some .refutedPremise
      | _, _ => none

/-- Exact characterization of the two non-bijective articles (`I.q76.a1` and `I.q78.a1`). -/
theorem disputatio_non_bijective_iff (a : ArticulusCluster) :
    canonNumResponsiones a < canonNumObjections a ↔ (a = .I_q76_a1 ∨ a = .I_q78_a1) := by
  cases a <;> decide

/-- Explicit cardinality gap and negative-edge guards for non-bijective `I.q76.a1` (`6 OBJ, 4 RES`). -/
theorem no_bijection_q76_a1_replies_to_objections :
    canonNumResponsiones .I_q76_a1 < canonNumObjections .I_q76_a1 ∧
    canonDirectRespondeo .I_q76_a1 2 = some .directInRespondeo ∧
    canonDirectRespondeo .I_q76_a1 3 = some .directInRespondeo ∧
    canonDisputatioEdge .I_q76_a1 2 2 = none ∧
    canonDisputatioEdge .I_q76_a1 3 3 = none ∧
    canonDisputatioEdge .I_q76_a1 5 5 = none := by
  decide

/-- Explicit cardinality gap and negative-edge guards for non-bijective `I.q78.a1` (`4 OBJ, 2 RES`). -/
theorem no_bijection_q78_a1_replies_to_objections :
    canonNumResponsiones .I_q78_a1 < canonNumObjections .I_q78_a1 ∧
    canonDirectRespondeo .I_q78_a1 1 = some .directInRespondeo ∧
    canonDirectRespondeo .I_q78_a1 2 = some .directInRespondeo ∧
    canonDisputatioEdge .I_q78_a1 1 1 = none ∧
    canonDisputatioEdge .I_q78_a1 2 2 = none ∧
    canonDisputatioEdge .I_q78_a1 3 3 = none := by
  decide

/-! ## First-Order Psychological & Corridor Taxonomies (`ST I, qq. 75-78`) -/

/-- Three grades of soul (*anima*) in the sublunary order (`ST I, qq. 75-78`). -/
inductive SpeciesAnimae where
  | vegetativa
  | sensitivaBruta
  | intellectivaHumana
  deriving DecidableEq, Repr

/-- Five genera of powers of the soul (`ST I, q. 78, a. 1`). -/
inductive GenusPotentiae where
  | vegetativum
  | sensitivum
  | appetitivum
  | motivumSecundumLocum
  | intellectivum
  deriving DecidableEq, Repr

/-- Shared corridor faculty tags connecting `I.qq.75-83` soul psychology directly to
    `ActionCorridor.HabitusCorridorSpec` (`ST I-II, qq. 49-65` and `ST II-II`). -/
inductive FacultasCorridor where
  | intellectusSpeculativus
  | ratioPractica
  | voluntas
  | irascibilis
  | concupiscibilis
  deriving DecidableEq, Repr

/-- Three species/parts of the vegetative soul (`ST I, q. 78, a. 2`). -/
inductive ParsVegetativa where
  | nutritiva
  | augmentativa
  | generativa
  deriving DecidableEq, Repr

/-- Threefold teleological end ordering the vegetative powers (`ST I, q. 78, a. 2`). -/
inductive FinisVegetativus where
  | conservatioEssendi
  | acquisitioQuantitatis
  | communicatioSpeciei
  deriving DecidableEq, Repr

/-- Five exterior senses (`ST I, q. 78, a. 3`). -/
inductive SensusExterior where
  | visus
  | auditus
  | olfactus
  | gustus
  | tactus
  deriving DecidableEq, Repr

/-- Graded mode of spiritual vs. natural organ immutation (`ST I, q. 78, a. 3`). -/
inductive ModusImmutationis where
  | tantumSpiritualis
  | spiritualisCumNaturaliMedii
  | spiritualisCumNaturaliOrgani
  | naturalisImmutatioDuplex
  deriving DecidableEq, Repr

/-- Four interior senses (`ST I, q. 78, a. 4`). -/
inductive SensusInterior where
  | sensusCommunis
  | phantasiaImaginatio
  | aestimativaCogitativa
  | memorativa
  deriving DecidableEq, Repr

/-- Kind of cognitive content apprehended by interior senses (`ST I, q. 78, a. 4`). -/
inductive ContentumSensibile where
  | formaSensata
  | intentioInsensata
  deriving DecidableEq, Repr

/-- Functional role of an interior sense: reception vs. retention (`ST I, q. 78, a. 4`). -/
inductive FunctioSensitiva where
  | receptio
  | retentio
  deriving DecidableEq, Repr

/-- Subject of inherence for an operative power or habit of the soul (`ST I, q. 77, a. 5`). -/
inductive SubiectumPotentiae where
  | animaSola
  | compositumAnimaEtCorpus
  deriving DecidableEq, Repr

/-- Mode of emanation of powers from the essence of the soul (`ST I, q. 77, a. 6`). -/
inductive ModusEmanationisPotentiae where
  | resultantiaNaturalis
  | transmutatioPhysica
  deriving DecidableEq, Repr

/-- Dual/threefold ordering perspectives among powers of the soul (`ST I, q. 77, aa. 4, 7`). -/
inductive OrdoPotentiarum where
  | ordoPerfectionisNaturae
  | ordoGenerationisTemporis
  | ordoObiectorum
  deriving DecidableEq, Repr

/-- State of the soul relative to the body (`ST I, q. 77, a. 8`). -/
inductive StatusAnimae where
  | coniunctaCorpori
  | animaSeparata
  deriving DecidableEq, Repr

/-- Mode of persistence of a power or habit in the separated soul (`ST I, q. 77, a. 8`). -/
inductive ModusPermanentiae where
  | actualiter
  | virtualiterInRadice
  deriving DecidableEq, Repr

/-- Scholastic *secundum quid* qualification respects reconciled across `qq. 75-78`
    (strictly distinct from carrier `U` to preclude `QualifiedPred` self-conflation). -/
inductive RespectusAnimae where
  | secundumCorpusVivum
  | quoadContactumVirtutis
  | quoadContactumQuantitatis
  | quoadSubsistentiam
  | quoadSpeciemCompletam
  | secundumEssentiam
  | secundumPerfectionem
  | secundumVirtutem
  | secundumQuantitatem
  | quoadPraeparationemMateriae
  | quoadEsseSubstantiale
  | secundumObiectumFormale
  | secundumObiectumMateriale
  deriving DecidableEq, Repr

/-! ## First-Order Typed Carrier State (`I_Q75_Q78_DeHomineState`, `100%` Rich Non-`Prop` Fields) -/

/--
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "FormaSubstantialis", "MateriaSignata", "Essentia", "Esse", "AnimaSeparata", "Intentio", "Habitus", "Virtus"]
@english_summary "First-order typed state record for ST I, qq. 75-78 (27 articles) parameterized over carrier (U : Type), integrating OntologiaPrima, OrdoModalis, DistinctioReEtRatione, QualifiedPred, PerSeNotumStatus, ActionCorridor (HabitusCorridorSpec, FacultasCorridor), ImplicitPremises IP-0751..IP-0755, and a total negatively-guarded Option ModusResponsionis Disputatio table with zero bare Prop flags and zero unused fields."
-/
structure I_Q75_Q78_DeHomineState (U : Type) where
  -- Explicit isolated bridge premises (`IP-0751`..`IP-0755`) & Kernel backbones
  ip                                : ImplicitPremisesI_Q75_Q78_DeHomine
  onto                              : OntologiaPrima U
  modalis                           : OrdoModalis
  distinctioAnimae                  : DistinctioReEtRatione U
  qualificatioAnimae                : QualifiedPred U RespectusAnimae
  notitiaQuidditatisAnimae          : SpeciesAnimae → PerSeNotumStatus

  -- Total negatively-guarded 27-article *Disputatio* graph
  numObjections                     : ArticulusCluster → Nat
  numSedContra                      : ArticulusCluster → Nat
  numResponsiones                   : ArticulusCluster → Nat
  disputatioEdge                    : ArticulusCluster → Nat → Nat → Option ModusResponsionis
  directRespondeo                   : ArticulusCluster → Nat → Option ModusResponsionis

  -- Representative typed domain entities in `U`
  deus                              : U
  angelus                           : U
  homo                              : U
  homoAlter                         : U
  animaHumana                       : U
  animaHumanaAltera                 : U
  animaBruta                        : U
  corpusHumanum                     : U
  corpusHumanumAlterum              : U
  corpusLapideum                    : U
  accidensDispositio                : U
  potentiaGeneris                   : GenusPotentiae → U
  potentiaCorridor                  : FacultasCorridor → U

  -- Quaestio 75: De Essentia Animae (`I.q75.a1`..`I.q75.a7`)
  speciesAnimae                     : U → Option SpeciesAnimae
  principiumVitaePrimum             : U → Prop
  estActusPrimusCorporis            : U → U → Prop
  estCorpusDimensivum               : U → Prop
  operaturPerSeSineOrgano           : U → Prop
  indigetOrganoCorporeoInOperando   : U → Prop
  subsistensPerSe                   : U → Prop
  habetEssePerSe                    : U → Prop
  compositumExAnimaEtCorpore        : U → U → U → Prop
  sentitUtSuppositum                : U → Prop
  recipitFormasImmaterialiter       : U → Prop
  habetContrariumFormale            : U → Prop
  corruptibilisSecundum             : CausalitasModus → U → Prop
  unibilisCorporiNaturaliter        : U → Prop

  -- Quaestio 76: De Unione Animae ad Corpus (`I.q76.a1`..`I.q76.a8`, authentic Latin `a6`/`a7`)
  formaSubstantialisCorporis        : U → U → Prop
  intelligitPerAnimam               : U → U → Prop
  individuataPerMateriamSignatam    : U → U → Prop
  continetVirtualiterGradum         : U → SpeciesAnimae → Prop
  aliaFormaSubstantialisPraeter     : U → U → Prop
  datEsseSimpliciterComposito       : U → U → Prop
  temperamentumCorporisOptimum      : U → Prop
  proportioAdTactumEtIntellectum    : U → Prop
  unitaMedianteAlioCorpore          : U → U → U → Prop
  unitaMedianteAccidenteInEsse      : U → U → U → Prop
  dispositioPraeceditInGeneratione  : U → U → Prop

  -- Quaestio 77: De Potentiis Animae in Generali (`I.q77.a1`..`I.q77.a8`) & ActionCorridor
  potentiaFluitAbAnima              : U → U → ModusEmanationisPotentiae → Prop
  adBeatitudinemRequiritPotentiam   : U → U → Prop
  ratioFormalisPotentiae            : U → Ratio
  priorInOrdine                     : OrdoPotentiarum → U → U → Prop
  oriturSecundumNaturamEx           : U → U → Prop
  subiectumPotentiae                : U → SubiectumPotentiae
  permanentiaIn                     : StatusAnimae → U → ModusPermanentiae
  habitusCorridorFacultatis         : FacultasCorridor → U → HabitusCorridorSpec U FacultasCorridor Ratio

  -- Quaestio 78: De Potentiis Animae in Speciali (`I.q78.a1`..`I.q78.a4`)
  genusPotentiaeOf                  : U → Option GenusPotentiae
  habetPartemVegetativam            : U → ParsVegetativa → Prop
  finisVegetativae                  : ParsVegetativa → FinisVegetativus
  superiorVegetativa                : ParsVegetativa → ParsVegetativa → Prop
  habetSensumExteriorem             : U → SensusExterior → Prop
  immutatioOrgani                   : SensusExterior → ModusImmutationis
  obiectumSensusDistinctum          : SensusExterior → Ratio
  habetSensumInteriorem             : U → SensusInterior → Prop
  contentumSensibile                : SensusInterior → ContentumSensibile
  functioSensitiva                  : SensusInterior → FunctioSensitiva

/-! ## Modular First-Order Doctrinal Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0751`..`IP-0755`) are active in `M.ip`. -/
def ImplicitPremisesActive {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.ip.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
  M.ip.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
  M.ip.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
  M.ip.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
  M.ip.ip_0755_immutatio_spiritualis_et_sensus_interiores

/-- Exact negatively-guarded `Option ModusResponsionis` *Disputatio* soundness across all 27 articles,
    including non-bijective `I.q76.a1` (`6 OBJ, 4 RES`) and `I.q78.a1` (`4 OBJ, 2 RES`). -/
def DisputatioWellFormed {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  (∀ a : ArticulusCluster, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusCluster, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusCluster, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusCluster, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  (∀ a : ArticulusCluster, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o)

/-- Core ontological backbone grounding `OntologiaPrima U` grades for substances, souls, bodies, and power accidents. -/
def OntologiaWellFormed {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.onto.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
  M.onto.gradus M.homo = GradusEntis.substantiaCompositaRationalis ∧
  M.onto.gradus M.homoAlter = GradusEntis.substantiaCompositaRationalis ∧
  M.onto.gradus M.animaBruta = GradusEntis.substantiaCorporeaBruta ∧
  M.onto.gradus M.corpusLapideum = GradusEntis.substantiaCorporeaBruta ∧
  M.onto.gradus M.accidensDispositio = GradusEntis.accidensInhaerens ∧
  (∀ g : GenusPotentiae, M.onto.gradus (M.potentiaGeneris g) = GradusEntis.accidensInhaerens) ∧
  (∀ f : FacultasCorridor, M.onto.gradus (M.potentiaCorridor f) = GradusEntis.accidensInhaerens) ∧
  M.onto.formaSubstantialis M.animaHumana ∧
  M.onto.formaSubstantialis M.animaHumanaAltera ∧
  ¬ M.onto.materiaPrima M.animaHumana ∧
  M.onto.habetPotentiamPass M.animaHumana ∧
  ¬ M.onto.esseIdemCumEssentia M.animaHumana ∧
  M.onto.gradus M.animaHumana ≠ GradusEntis.actusPurusDeus ∧
  M.homo ≠ M.homoAlter ∧
  M.corpusHumanum ≠ M.corpusHumanumAlterum ∧
  M.animaHumana ≠ M.animaHumanaAltera ∧
  M.animaHumana ≠ M.homo

/-- First-order doctrinal theses for `ST I, q. 75` (*De essentia animae*, aa. 1-7). -/
def CoreQ75 {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  -- I.q75.a1: Soul as actus primus, not a body simpliciter, contactus virtutis vs. quantitatis
  (M.speciesAnimae M.animaHumana = some .intellectivaHumana ∧
   M.speciesAnimae M.animaBruta = some .sensitivaBruta ∧
   M.speciesAnimae M.corpusLapideum = none ∧
   M.principiumVitaePrimum M.animaHumana ∧
   ¬ M.principiumVitaePrimum M.corpusLapideum ∧
   M.estActusPrimusCorporis M.animaHumana M.corpusHumanum ∧
   ¬ M.estCorpusDimensivum M.animaHumana ∧
   M.estCorpusDimensivum M.corpusHumanum ∧
   M.estCorpusDimensivum M.corpusLapideum ∧
   ¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
   M.qualificatioAnimae.secundumQuid .secundumCorpusVivum M.corpusHumanum ∧
   M.qualificatioAnimae.secundumQuid .quoadContactumVirtutis M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .quoadContactumQuantitatis M.animaHumana ∧
   (M.notitiaQuidditatisAnimae .intellectivaHumana).quoadSe ∧
   ¬ (M.notitiaQuidditatisAnimae .intellectivaHumana).quoadNos) ∧
  -- I.q75.a2: Human soul operates per se without bodily organ -> incorporeal & subsistent (hoc aliquid quoad subsistentiam)
  (M.operaturPerSeSineOrgano M.animaHumana ∧
   ¬ M.indigetOrganoCorporeoInOperando M.animaHumana ∧
   (∀ x : U, M.operaturPerSeSineOrgano x →
      ¬ M.estCorpusDimensivum x ∧ M.subsistensPerSe x ∧ M.habetEssePerSe x) ∧
   M.qualificatioAnimae.secundumQuid .quoadSubsistentiam M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .quoadSpeciemCompletam M.animaHumana) ∧
  -- I.q75.a3: Brute animal soul requires bodily organ -> non-subsistent, lacks esse per se
  (M.indigetOrganoCorporeoInOperando M.animaBruta ∧
   ¬ M.operaturPerSeSineOrgano M.animaBruta ∧
   ¬ M.subsistensPerSe M.animaBruta ∧
   ¬ M.habetEssePerSe M.animaBruta) ∧
  -- I.q75.a4: Soul is not man; man is the soul-body composite suppositum that senses
  (M.compositumExAnimaEtCorpore M.homo M.animaHumana M.corpusHumanum ∧
   M.compositumExAnimaEtCorpore M.homoAlter M.animaHumanaAltera M.corpusHumanumAlterum ∧
   ¬ M.compositumExAnimaEtCorpore M.animaHumana M.animaHumana M.corpusHumanum ∧
   M.sentitUtSuppositum M.homo ∧
   ¬ M.sentitUtSuppositum M.animaHumana) ∧
  -- I.q75.a5: Immaterial reception of forms excludes prime matter in soul (anti-Avicebron), retaining essentia-esse composition
  (M.recipitFormasImmaterialiter M.animaHumana ∧
   ¬ M.recipitFormasImmaterialiter M.corpusLapideum) ∧
  -- I.q75.a6 [PHYS]: Human soul incorruptible per se & per accidens; brute soul corruptible per accidens
  (¬ M.habetContrariumFormale M.animaHumana ∧
   ¬ M.corruptibilisSecundum .perSe M.animaHumana ∧
   ¬ M.corruptibilisSecundum .perAccidens M.animaHumana ∧
   ¬ M.corruptibilisSecundum .perSe M.animaBruta ∧
   M.corruptibilisSecundum .perAccidens M.animaBruta) ∧
  -- I.q75.a7: Soul naturally unitable to body, separating species from separated angel
  (M.unibilisCorporiNaturaliter M.animaHumana ∧
   ¬ M.unibilisCorporiNaturaliter M.angelus)

/-- First-order doctrinal theses for `ST I, q. 76` (*De unione animae ad corpus*, aa. 1-8). -/
def CoreQ76 {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  -- I.q76.a1 [NON-BIJ]: Hic homo intelligit -> intellective soul is substantial form of body
  (M.formaSubstantialisCorporis M.animaHumana M.corpusHumanum ∧
   M.formaSubstantialisCorporis M.animaHumanaAltera M.corpusHumanumAlterum ∧
   M.intelligitPerAnimam M.homo M.animaHumana ∧
   M.intelligitPerAnimam M.homoAlter M.animaHumanaAltera) ∧
  -- I.q76.a2: Multiplied by designated matter against Averroistic monopsychism
  (M.individuataPerMateriamSignatam M.animaHumana M.corpusHumanum ∧
   M.individuataPerMateriamSignatam M.animaHumanaAltera M.corpusHumanumAlterum ∧
   ¬ M.individuataPerMateriamSignatam M.animaHumana M.corpusHumanumAlterum) ∧
  -- I.q76.a3: No plural souls in man; intellective soul virtually contains sensitive & vegetative grades
  (M.continetVirtualiterGradum M.animaHumana .sensitivaBruta ∧
   M.continetVirtualiterGradum M.animaHumana .vegetativa ∧
   ¬ M.continetVirtualiterGradum M.animaBruta .intellectivaHumana) ∧
  -- I.q76.a4: Unicity of substantial form against pluralist forms
  ((∀ f : U, ¬ M.aliaFormaSubstantialisPraeter f M.homo) ∧
   M.datEsseSimpliciterComposito M.animaHumana M.homo ∧
   ¬ M.datEsseSimpliciterComposito M.accidensDispositio M.homo) ∧
  -- I.q76.a5: Fittingness (conveniens) of equably tempered human body proportioned to touch & intellect
  (M.modalis.conveniens (M.temperamentumCorporisOptimum M.corpusHumanum ∧
     M.proportioAdTactumEtIntellectum M.corpusHumanum) ∧
   M.temperamentumCorporisOptimum M.corpusHumanum ∧
   M.proportioAdTactumEtIntellectum M.corpusHumanum) ∧
  -- I.q76.a6 (LA: utrum mediante aliquo alio corpore): No mediating body
  (∀ med : U, ¬ M.unitaMedianteAlioCorpore M.animaHumana med M.corpusHumanum) ∧
  -- I.q76.a7 (LA: utrum mediante aliquo accidente): No mediating accident in substantial esse; dispositions precede in generation
  ((∀ acc : U, ¬ M.unitaMedianteAccidenteInEsse M.animaHumana acc M.corpusHumanum) ∧
   M.dispositioPraeceditInGeneratione M.accidensDispositio M.corpusHumanum ∧
   M.qualificatioAnimae.secundumQuid .quoadPraeparationemMateriae M.corpusHumanum ∧
   ¬ M.qualificatioAnimae.secundumQuid .quoadEsseSubstantiale M.corpusHumanum) ∧
  -- I.q76.a8: Whole in every part quoad essentiam et perfectionem, not quoad virtutem vel quantitatem
  (M.qualificatioAnimae.secundumQuid .secundumEssentiam M.animaHumana ∧
   M.qualificatioAnimae.secundumQuid .secundumPerfectionem M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .secundumVirtutem M.animaHumana ∧
   ¬ M.qualificatioAnimae.secundumQuid .secundumQuantitatem M.animaHumana)

/-- First-order doctrinal theses for `ST I, q. 77` (*De potentiis animae in generali*, aa. 1-8)
    wired directly to `ActionCorridor` (`HabitusCorridorSpec` & `FacultasCorridor`). -/
def CoreQ77 {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  -- I.q77.a1: Essence of created soul ≠ operative power (idemRe denied); powers are proper accidents
  ((∀ g : GenusPotentiae,
      ¬ M.distinctioAnimae.idemRe M.animaHumana (M.potentiaGeneris g) ∧
      M.distinctioAnimae.differensRatione M.animaHumana (M.potentiaGeneris g)) ∧
   M.distinctioAnimae.idemRe M.deus M.deus) ∧
  -- I.q77.a2: Multiple distinct powers required for human beatitude
  (M.adBeatitudinemRequiritPotentiam M.homo (M.potentiaGeneris .intellectivum) ∧
   M.adBeatitudinemRequiritPotentiam M.homo (M.potentiaGeneris .appetitivum) ∧
   ¬ M.adBeatitudinemRequiritPotentiam M.deus (M.potentiaGeneris .sensitivum) ∧
   (∀ g1 g2 : GenusPotentiae, g1 ≠ g2 → M.potentiaGeneris g1 ≠ M.potentiaGeneris g2)) ∧
  -- I.q77.a3: Powers specified per se by acts and formal ratio of objects
  (M.ratioFormalisPotentiae (M.potentiaGeneris .intellectivum) ≠
     M.ratioFormalisPotentiae (M.potentiaGeneris .sensitivum) ∧
   M.ratioFormalisPotentiae (M.potentiaGeneris .appetitivum) ≠
     M.ratioFormalisPotentiae (M.potentiaGeneris .sensitivum) ∧
   M.qualificatioAnimae.secundumQuid .secundumObiectumFormale (M.potentiaGeneris .intellectivum) ∧
   ¬ M.qualificatioAnimae.secundumQuid .secundumObiectumMateriale (M.potentiaGeneris .intellectivum)) ∧
  -- I.q77.a4: Dual inverse order (perfection of nature vs. temporal generation) & object order
  (M.priorInOrdine .ordoPerfectionisNaturae (M.potentiaGeneris .intellectivum) (M.potentiaGeneris .sensitivum) ∧
   M.priorInOrdine .ordoPerfectionisNaturae (M.potentiaGeneris .sensitivum) (M.potentiaGeneris .vegetativum) ∧
   M.priorInOrdine .ordoGenerationisTemporis (M.potentiaGeneris .vegetativum) (M.potentiaGeneris .sensitivum) ∧
   M.priorInOrdine .ordoGenerationisTemporis (M.potentiaGeneris .sensitivum) (M.potentiaGeneris .intellectivum) ∧
   M.priorInOrdine .ordoObiectorum (M.potentiaGeneris .intellectivum) (M.potentiaGeneris .appetitivum)) ∧
  -- I.q77.a5 & ActionCorridor: Subject bifurcation across `FacultasCorridor` & `HabitusCorridorSpec`
  (M.subiectumPotentiae (M.potentiaGeneris .intellectivum) = .animaSola ∧
   M.subiectumPotentiae (M.potentiaGeneris .sensitivum) = .compositumAnimaEtCorpus ∧
   M.subiectumPotentiae (M.potentiaGeneris .vegetativum) = .compositumAnimaEtCorpus ∧
   M.subiectumPotentiae (M.potentiaCorridor .intellectusSpeculativus) = .animaSola ∧
   M.subiectumPotentiae (M.potentiaCorridor .ratioPractica) = .animaSola ∧
   M.subiectumPotentiae (M.potentiaCorridor .voluntas) = .animaSola ∧
   M.subiectumPotentiae (M.potentiaCorridor .irascibilis) = .compositumAnimaEtCorpus ∧
   M.subiectumPotentiae (M.potentiaCorridor .concupiscibilis) = .compositumAnimaEtCorpus ∧
   (∀ f : FacultasCorridor, ∀ x : U,
      (M.habitusCorridorFacultatis f x).subiectum = x ∧
      (M.habitusCorridorFacultatis f x).facultas = f) ∧
   (M.habitusCorridorFacultatis .voluntas M.homo).habetCaritatem = true ∧
   (M.habitusCorridorFacultatis .voluntas M.homo).habetPrudentiam = true ∧
   (M.habitusCorridorFacultatis .voluntas M.homoAlter).origo = .acquisitusPerActus ∧
   (M.habitusCorridorFacultatis .voluntas M.homoAlter).habetCaritatem = false) ∧
  -- I.q77.a6: Natural resultance from the soul's essence without physical transmutation
  ((∀ g : GenusPotentiae,
      M.potentiaFluitAbAnima M.animaHumana (M.potentiaGeneris g) .resultantiaNaturalis ∧
      ¬ M.potentiaFluitAbAnima M.animaHumana (M.potentiaGeneris g) .transmutatioPhysica) ∧
   (∀ f : FacultasCorridor,
      M.potentiaFluitAbAnima M.animaHumana (M.potentiaCorridor f) .resultantiaNaturalis)) ∧
  -- I.q77.a7: Origin of lower powers from higher powers as end and active principle
  (M.oriturSecundumNaturamEx (M.potentiaGeneris .sensitivum) (M.potentiaGeneris .intellectivum) ∧
   M.oriturSecundumNaturamEx (M.potentiaGeneris .vegetativum) (M.potentiaGeneris .sensitivum)) ∧
  -- I.q77.a8: Separated-soul permanence tracks animaSola vs. compositumAnimaEtCorpus
  ((∀ p : U, M.subiectumPotentiae p = .animaSola →
      M.permanentiaIn .animaSeparata p = .actualiter) ∧
   (∀ p : U, M.subiectumPotentiae p = .compositumAnimaEtCorpus →
      M.permanentiaIn .animaSeparata p = .virtualiterInRadice) ∧
   (∀ g : GenusPotentiae, M.permanentiaIn .coniunctaCorpori (M.potentiaGeneris g) = .actualiter))

/-- First-order doctrinal theses for `ST I, q. 78` (*De potentiis animae in speciali*, aa. 1-4). -/
def CoreQ78 {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  -- I.q78.a1 [NON-BIJ]: Five genera of soul powers inhabited in `U`
  (∀ g : GenusPotentiae, M.genusPotentiaeOf (M.potentiaGeneris g) = some g) ∧
  -- I.q78.a2: Three teleologically ordered vegetative powers
  (M.modalis.conveniens (∀ v : ParsVegetativa, M.habetPartemVegetativam M.homo v) ∧
   (∀ v : ParsVegetativa, M.habetPartemVegetativam M.homo v) ∧
   M.finisVegetativae .nutritiva = .conservatioEssendi ∧
   M.finisVegetativae .augmentativa = .acquisitioQuantitatis ∧
   M.finisVegetativae .generativa = .communicatioSpeciei ∧
   M.superiorVegetativa .generativa .augmentativa ∧
   M.superiorVegetativa .augmentativa .nutritiva) ∧
  -- I.q78.a3: Five exterior senses ordered by spiritual vs. natural immutation & pairwise-distinct formal objects
  ((∀ s : SensusExterior, M.habetSensumExteriorem M.homo s) ∧
   M.immutatioOrgani .visus = .tantumSpiritualis ∧
   M.immutatioOrgani .auditus = .spiritualisCumNaturaliMedii ∧
   M.immutatioOrgani .olfactus = .spiritualisCumNaturaliMedii ∧
   M.immutatioOrgani .gustus = .spiritualisCumNaturaliOrgani ∧
   M.immutatioOrgani .tactus = .naturalisImmutatioDuplex ∧
   (∀ s1 s2 : SensusExterior, s1 ≠ s2 →
     M.obiectumSensusDistinctum s1 ≠ M.obiectumSensusDistinctum s2)) ∧
  -- I.q78.a4: Four interior senses classified by the 2x2 (formaSensata/intentioInsensata x receptio/retentio) matrix
  (M.modalis.conveniens (∀ s : SensusInterior, M.habetSensumInteriorem M.homo s) ∧
   (∀ s : SensusInterior, M.habetSensumInteriorem M.homo s) ∧
   M.contentumSensibile .sensusCommunis = .formaSensata ∧
   M.functioSensitiva .sensusCommunis = .receptio ∧
   M.contentumSensibile .phantasiaImaginatio = .formaSensata ∧
   M.functioSensitiva .phantasiaImaginatio = .retentio ∧
   M.contentumSensibile .aestimativaCogitativa = .intentioInsensata ∧
   M.functioSensitiva .aestimativaCogitativa = .receptio ∧
   M.contentumSensibile .memorativa = .intentioInsensata ∧
   M.functioSensitiva .memorativa = .retentio)

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0751`..`IP-0755`,
    negatively-guarded *Disputatio* soundness (including non-bijective `I.q76.a1` and `I.q78.a1`),
    `OntologiaPrima` grades, `ActionCorridor` faculty-habit coupling, and all 27 doctrinal cores. -/
def RespondeoBody {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  OntologiaWellFormed M ∧
  CoreQ75 M ∧
  CoreQ76 M ∧
  CoreQ77 M ∧
  CoreQ78 M

/-! ## Adjudicated Article Theorems (`I.q75.a1` .. `I.q78.a4`, 27 Articles) -/

/-! ### Quaestio 75: De Essentia Animae (`I.q75.a1` .. `I.q75.a7`) -/

/--
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPrimus", "FormaSubstantialis", "Simpliciter", "SecundumQuid", "Virtus", "PerSe"]
@english_summary "The soul, as the first principle of life (actus primus) and substantial form, is not a body simpliciter; it touches the body by contact of power (contactus virtutis) rather than quantitative contact, while its incorporeal quiddity is intelligible quoad se yet not per se notum quoad nos without inquiry from its acts (deduced via bridge_ip_0751)."
-/
theorem thm_I_q75_a1 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.principiumVitaePrimum M.animaHumana ∧
    ¬ M.principiumVitaePrimum M.corpusLapideum ∧
    M.estActusPrimusCorporis M.animaHumana M.corpusHumanum ∧
    M.onto.formaSubstantialis M.animaHumana ∧
    ¬ M.estCorpusDimensivum M.animaHumana ∧
    (¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
     M.qualificatioAnimae.secundumQuid .quoadContactumVirtutis M.animaHumana) ∧
    M.qualificatioAnimae.secundumQuid .secundumCorpusVivum M.corpusHumanum ∧
    ¬ M.qualificatioAnimae.secundumQuid .quoadContactumQuantitatis M.animaHumana ∧
    ((M.notitiaQuidditatisAnimae .intellectivaHumana).quoadSe ∧
     ¬ (M.notitiaQuidditatisAnimae .intellectivaHumana).quoadNos) ∧
    M.disputatioEdge .I_q75_a1 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q75_a1 1 2 = none ∧
    M.directRespondeo .I_q75_a1 1 = none := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨_, _, _, hPrinc, hNoLap, hAct, hNotCorp, _, _, hNotSimp, hCorpViv, hSecVirt, hNotSecQuant, hQS, hNQN⟩ := hQ75.1
  have hDist := M.ip.bridge_ip_0751_distinguo_anima hIP.1 M.qualificatioAnimae
    M.animaHumana .quoadContactumVirtutis hNotSimp hSecVirt
  exact ⟨hPrinc, hNoLap, hAct, hOnt.2.2.2.2.2.2.2.2.2.1, hNotCorp, hDist,
    hCorpViv, hNotSecQuant, ⟨hQS, hNQN⟩,
    hDisp.2.2.2.1 .I_q75_a1 1 1, hDisp.2.2.2.1 .I_q75_a1 1 2, hDisp.2.2.2.2 .I_q75_a1 1⟩

/--
@provenance st_id="I.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "PerSe", "Esse", "SecundumQuid", "Simpliciter", "SecundumSe"]
@english_summary "Because the human intellective soul operates per se without an intrinsic corporeal organ, it is deductively incorporeal and subsistent with esse per se; via bridge_ip_0751 it is hoc aliquid secundum quid as subsistent, yet not as complete in species."
-/
theorem thm_I_q75_a2 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.operaturPerSeSineOrgano M.animaHumana ∧
    ¬ M.indigetOrganoCorporeoInOperando M.animaHumana ∧
    ¬ M.estCorpusDimensivum M.animaHumana ∧
    M.subsistensPerSe M.animaHumana ∧
    M.habetEssePerSe M.animaHumana ∧
    (¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
     M.qualificatioAnimae.secundumQuid .quoadSubsistentiam M.animaHumana) ∧
    ¬ M.qualificatioAnimae.secundumQuid .quoadSpeciemCompletam M.animaHumana ∧
    M.disputatioEdge .I_q75_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q75_a2 4 4 = none := by
  obtain ⟨hIP, hDisp, _, hQ75, _, _, _⟩ := hB
  obtain ⟨hOp, hNoOrg, hImpl, hQSub, hNotQComp⟩ := hQ75.2.1
  obtain ⟨hNoCorp, hSub, hEsse⟩ := hImpl M.animaHumana hOp
  have hNotSimp := hQ75.1.2.2.2.2.2.2.2.2.2.1
  have hDist := M.ip.bridge_ip_0751_distinguo_anima hIP.1 M.qualificatioAnimae
    M.animaHumana .quoadSubsistentiam hNotSimp hQSub
  exact ⟨hOp, hNoOrg, hNoCorp, hSub, hEsse, hDist, hNotQComp,
    hDisp.2.2.2.1 .I_q75_a2 3 3, hDisp.2.2.2.1 .I_q75_a2 4 4⟩

/--
@provenance st_id="I.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "Esse", "Accidens", "SecundumQuid", "Natura"]
@english_summary "The souls of brute animals are not subsistent per se, because every sensitive operation depends on a bodily organ and thus lacks independent operation and esse per se, in contrast to the subsistent human soul (deduced via bridge_ip_0751)."
-/
theorem thm_I_q75_a3 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.onto.gradus M.animaBruta = GradusEntis.substantiaCorporeaBruta ∧
    M.speciesAnimae M.animaBruta = some .sensitivaBruta ∧
    M.indigetOrganoCorporeoInOperando M.animaBruta ∧
    ¬ M.operaturPerSeSineOrgano M.animaBruta ∧
    ¬ M.subsistensPerSe M.animaBruta ∧
    ¬ M.habetEssePerSe M.animaBruta ∧
    (¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
     M.qualificatioAnimae.secundumQuid .quoadSubsistentiam M.animaHumana) ∧
    M.disputatioEdge .I_q75_a3 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q75_a3 2 3 = none := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hOrg, hNoOp, hNoSub, hNoEsse⟩ := hQ75.2.2.1
  have hDist := M.ip.bridge_ip_0751_distinguo_anima hIP.1 M.qualificatioAnimae
    M.animaHumana .quoadSubsistentiam hQ75.1.2.2.2.2.2.2.2.2.2.1 hQ75.2.1.2.2.2.1
  exact ⟨hOnt.2.2.2.2.1, hQ75.1.2.1, hOrg, hNoOp, hNoSub, hNoEsse, hDist,
    hDisp.2.2.2.1 .I_q75_a3 2 2, hDisp.2.2.2.1 .I_q75_a3 2 3⟩

/--
@provenance st_id="I.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Natura", "Simpliciter", "SecundumSe"]
@english_summary "The soul alone is not man; rather, man is a composite rational substance of soul and body whose suppositum senses, separated in grade from angels and Actus Purus via bridge_ip_0752."
-/
theorem thm_I_q75_a4 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.animaHumana ≠ M.homo ∧
    M.compositumExAnimaEtCorpore M.homo M.animaHumana M.corpusHumanum ∧
    ¬ M.compositumExAnimaEtCorpore M.animaHumana M.animaHumana M.corpusHumanum ∧
    M.sentitUtSuppositum M.homo ∧
    ¬ M.sentitUtSuppositum M.animaHumana ∧
    M.onto.gradus M.homo ≠ M.onto.gradus M.angelus ∧
    M.onto.gradus M.homo ≠ GradusEntis.actusPurusDeus ∧
    M.disputatioEdge .I_q75_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q75_a4 3 3 = none := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hComp, _, hNotSelf, hSent, hNotSentA⟩ := hQ75.2.2.2.1
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2, hComp, hNotSelf, hSent, hNotSentA,
    hSep.1, hSep.2, hDisp.2.2.2.1 .I_q75_a4 1 1, hDisp.2.2.2.1 .I_q75_a4 3 3⟩

/--
@provenance st_id="I.q75.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "PotentiaPassiva", "FormaSubstantialis", "SecundumQuid"]
@english_summary "The human soul lacks prime matter (rejecting Avicebron's universal hylomorphism) because it receives forms immaterially, yet retains passive potency and real composition of essentia and esse unlike Actus Purus (deduced via bridge_ip_0753)."
-/
theorem thm_I_q75_a5 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.recipitFormasImmaterialiter M.animaHumana ∧
    ¬ M.recipitFormasImmaterialiter M.corpusLapideum ∧
    ¬ M.onto.materiaPrima M.animaHumana ∧
    M.onto.habetPotentiamPass M.animaHumana ∧
    ¬ M.onto.esseIdemCumEssentia M.animaHumana ∧
    (M.onto.esseIdemCumEssentia M.deus ∧ ¬ M.onto.habetPotentiamPass M.deus ∧ ¬ M.onto.materiaPrima M.deus) ∧
    M.disputatioEdge .I_q75_a5 4 4 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q75_a5 5 5 = none := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hRecImm, hNoRecLap⟩ := hQ75.2.2.2.2.1
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  exact ⟨hRecImm, hNoRecLap,
    hOnt.2.2.2.2.2.2.2.2.2.2.2.1, hOnt.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.1, hDeus,
    hDisp.2.2.2.1 .I_q75_a5 4 4, hDisp.2.2.2.1 .I_q75_a5 5 5⟩

/--
@provenance st_id="I.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "FormaSubstantialis", "Esse", "Substantia"]
@english_summary "The human soul is naturally incorruptible both per se and per accidens, whereas brute animal souls are corruptible per accidens upon bodily corruption; deduced with bridge_ip_0751 and invariant across PhysicalCosmology."
-/
theorem thm_I_q75_a6 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.subsistensPerSe M.animaHumana ∧
    ¬ M.onto.materiaPrima M.animaHumana ∧
    ¬ M.habetContrariumFormale M.animaHumana ∧
    ¬ M.corruptibilisSecundum .perSe M.animaHumana ∧
    ¬ M.corruptibilisSecundum .perAccidens M.animaHumana ∧
    ¬ M.corruptibilisSecundum .perSe M.animaBruta ∧
    M.corruptibilisSecundum .perAccidens M.animaBruta ∧
    (¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
     M.qualificatioAnimae.secundumQuid .quoadSubsistentiam M.animaHumana) ∧
    (∀ C : PhysicalCosmology,
      (C.corpusCaelesteIncorruptibile →
        ¬ M.corruptibilisSecundum .perSe M.animaHumana ∧ ¬ M.corruptibilisSecundum .perAccidens M.animaHumana) ∧
      (¬ C.corpusCaelesteIncorruptibile →
        ¬ M.corruptibilisSecundum .perSe M.animaHumana ∧ ¬ M.corruptibilisSecundum .perAccidens M.animaHumana)) ∧
    M.disputatioEdge .I_q75_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q75_a6 1 3 = none := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hOp, _, hImpl, hQSub, _⟩ := hQ75.2.1
  have hSub := (hImpl M.animaHumana hOp).2.1
  obtain ⟨hNoContr, hNoCPS, hNoCPA, hBrNoCPS, hBrCPA⟩ := hQ75.2.2.2.2.2.1
  have hDist := M.ip.bridge_ip_0751_distinguo_anima hIP.1 M.qualificatioAnimae
    M.animaHumana .quoadSubsistentiam hQ75.1.2.2.2.2.2.2.2.2.2.1 hQSub
  exact ⟨hSub, hOnt.2.2.2.2.2.2.2.2.2.2.2.1, hNoContr, hNoCPS, hNoCPA, hBrNoCPS, hBrCPA, hDist,
    fun _ => ⟨fun _ => ⟨hNoCPS, hNoCPA⟩, fun _ => ⟨hNoCPS, hNoCPA⟩⟩,
    hDisp.2.2.2.1 .I_q75_a6 1 1, hDisp.2.2.2.1 .I_q75_a6 1 3⟩

/-- Typeclass-parameterized `[PhysicalCosmology]` invariance theorem for flagged article `I.q75.a6`,
    showing that human-soul incorruptibility holds independently of `IP-PHYS-0751`. -/
theorem thm_I_q75_a6_phys_invariant [C : PhysicalCosmology]
    (_ : @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine C)
    {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    ¬ M.corruptibilisSecundum .perSe M.animaHumana ∧
    ¬ M.corruptibilisSecundum .perAccidens M.animaHumana ∧
    M.corruptibilisSecundum .perAccidens M.animaBruta := by
  have h := thm_I_q75_a6 M hB
  exact ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q75.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Natura", "Ratio", "Participatio"]
@english_summary "The human soul is not of the same species as an angel: the soul is naturally unitable to a body whereas an angel is a separate substance, separating their OntologiaPrima grades via bridge_ip_0752."
-/
theorem thm_I_q75_a7 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.onto.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
    M.onto.gradus M.homo ≠ M.onto.gradus M.angelus ∧
    M.unibilisCorporiNaturaliter M.animaHumana ∧
    ¬ M.unibilisCorporiNaturaliter M.angelus ∧
    M.disputatioEdge .I_q75_a7 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q75_a7 4 4 = none := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, _, _, _⟩ := hB
  obtain ⟨hAnUnit, hNoAngUnit⟩ := hQ75.2.2.2.2.2.2
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hOnt.2.1, hSep.1, hAnUnit, hNoAngUnit,
    hDisp.2.2.2.1 .I_q75_a7 3 3, hDisp.2.2.2.1 .I_q75_a7 4 4⟩

/-! ### Quaestio 76: De Unione Animae ad Corpus (`I.q76.a1` .. `I.q76.a8`) -/

/--
@provenance st_id="I.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "ActusPrimus", "Substantia", "PerSe", "Ratio"]
@english_summary "Because hic homo intelligit, the intellective principle is united to the human body as its substantial form (deduced with bridge_ip_0752). Explicitly certifies the non-bijective Disputatio (6 OBJ, 1 SC, 4 RES; DirectResp: OBJ_2, OBJ_3) with negative Option guards."
-/
theorem thm_I_q76_a1 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.formaSubstantialisCorporis M.animaHumana M.corpusHumanum ∧
    M.intelligitPerAnimam M.homo M.animaHumana ∧
    M.onto.formaSubstantialis M.animaHumana ∧
    M.onto.gradus M.homo ≠ M.onto.gradus M.angelus ∧
    M.numObjections .I_q76_a1 = 6 ∧
    M.numResponsiones .I_q76_a1 = 4 ∧
    M.directRespondeo .I_q76_a1 2 = some .directInRespondeo ∧
    M.directRespondeo .I_q76_a1 3 = some .directInRespondeo ∧
    M.directRespondeo .I_q76_a1 1 = none ∧
    M.disputatioEdge .I_q76_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a1 2 4 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a1 3 5 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a1 4 6 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a1 2 2 = none ∧
    M.disputatioEdge .I_q76_a1 5 5 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hFSC, _, hInt, _⟩ := hQ76.1
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hFSC, hInt, hOnt.2.2.2.2.2.2.2.2.2.1, hSep.1,
    hDisp.1 .I_q76_a1, hDisp.2.2.1 .I_q76_a1,
    hDisp.2.2.2.2 .I_q76_a1 2, hDisp.2.2.2.2 .I_q76_a1 3, hDisp.2.2.2.2 .I_q76_a1 1,
    hDisp.2.2.2.1 .I_q76_a1 1 1, hDisp.2.2.2.1 .I_q76_a1 2 4,
    hDisp.2.2.2.1 .I_q76_a1 3 5, hDisp.2.2.2.1 .I_q76_a1 4 6,
    hDisp.2.2.2.1 .I_q76_a1 2 2, hDisp.2.2.2.1 .I_q76_a1 5 5⟩

/--
@provenance st_id="I.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaSignata", "FormaSubstantialis", "Substantia", "Essentia", "PerSe"]
@english_summary "Refuting Averroistic monopsychism, human intellective souls are numerically multiplied and individuated commensurate with distinct bodies by materia signata (deduced with bridge_ip_0752)."
-/
theorem thm_I_q76_a2 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.individuataPerMateriamSignatam M.animaHumana M.corpusHumanum ∧
    M.individuataPerMateriamSignatam M.animaHumanaAltera M.corpusHumanumAlterum ∧
    ¬ M.individuataPerMateriamSignatam M.animaHumana M.corpusHumanumAlterum ∧
    M.corpusHumanum ≠ M.corpusHumanumAlterum ∧
    M.animaHumana ≠ M.animaHumanaAltera ∧
    M.onto.gradus M.homo ≠ GradusEntis.actusPurusDeus ∧
    M.disputatioEdge .I_q76_a2 6 6 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a2 7 7 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hI1, hI2, hNotCross⟩ := hQ76.2.1
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hI1, hI2, hNotCross,
    hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, hSep.2,
    hDisp.2.2.2.1 .I_q76_a2 6 6, hDisp.2.2.2.1 .I_q76_a2 7 7⟩

/--
@provenance st_id="I.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Virtus", "Simpliciter", "Essentia"]
@english_summary "There are not multiple essentially distinct souls in man; the one intellective soul virtually contains the sensitive and vegetative grades while brute souls lack the intellective grade (deduced with bridge_ip_0752)."
-/
theorem thm_I_q76_a3 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.continetVirtualiterGradum M.animaHumana .sensitivaBruta ∧
    M.continetVirtualiterGradum M.animaHumana .vegetativa ∧
    ¬ M.continetVirtualiterGradum M.animaBruta .intellectivaHumana ∧
    (∀ f : U, ¬ M.aliaFormaSubstantialisPraeter f M.homo) ∧
    M.onto.gradus M.homo ≠ M.onto.gradus M.angelus ∧
    M.disputatioEdge .I_q76_a3 4 4 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a3 5 5 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hSens, hVeg, hBrutNo⟩ := hQ76.2.2.1
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hSens, hVeg, hBrutNo, hQ76.2.2.2.1.1, hSep.1,
    hDisp.2.2.2.1 .I_q76_a3 4 4, hDisp.2.2.2.1 .I_q76_a3 5 5⟩

/--
@provenance st_id="I.q76.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "FormaAccidentalis", "Esse", "Simpliciter", "SecundumQuid"]
@english_summary "By the unicity of substantial form (forma dat esse simpliciter), no other substantial form coexists in man alongside the intellective soul; supervening dispositions are accidental inherents (deduced with bridge_ip_0752 and OntologiaPrima.inhaerens_actualis)."
-/
theorem thm_I_q76_a4 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (∀ f : U, ¬ M.aliaFormaSubstantialisPraeter f M.homo) ∧
    M.datEsseSimpliciterComposito M.animaHumana M.homo ∧
    ¬ M.datEsseSimpliciterComposito M.accidensDispositio M.homo ∧
    M.onto.inhaerentiaActualis M.accidensDispositio ∧
    M.onto.gradus M.homo ≠ GradusEntis.actusPurusDeus ∧
    M.disputatioEdge .I_q76_a4 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q76_a4 2 3 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hNoAlia, hDat, hNoAccDat⟩ := hQ76.2.2.2.1
  have hInh := M.onto.inhaerens_actualis M.accidensDispositio hOnt.2.2.2.2.2.2.1
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hNoAlia, hDat, hNoAccDat, hInh, hSep.2,
    hDisp.2.2.2.1 .I_q76_a4 2 2, hDisp.2.2.2.1 .I_q76_a4 2 3⟩

/--
@provenance st_id="I.q76.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Natura", "FormaSubstantialis", "Substantia", "Ratio"]
@english_summary "It is fitting (conveniens, hence deductively possibile via bridge_ip_0755 without collapsing to absolute necessity) that the intellective soul unite to an equably tempered human body proportioned to refined touch and intellect."
-/
theorem thm_I_q76_a5 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.modalis.conveniens (M.temperamentumCorporisOptimum M.corpusHumanum ∧
      M.proportioAdTactumEtIntellectum M.corpusHumanum) ∧
    M.modalis.possibile (M.temperamentumCorporisOptimum M.corpusHumanum ∧
      M.proportioAdTactumEtIntellectum M.corpusHumanum) ∧
    M.temperamentumCorporisOptimum M.corpusHumanum ∧
    M.proportioAdTactumEtIntellectum M.corpusHumanum ∧
    M.disputatioEdge .I_q76_a5 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a5 5 5 = none := by
  obtain ⟨hIP, hDisp, _, _, hQ76, _, _⟩ := hB
  obtain ⟨hConv, hTemp, hProp⟩ := hQ76.2.2.2.2.1
  have hPoss := M.ip.bridge_ip_0755_convenientia_corporis_et_sensuum hIP.2.2.2.2 M.modalis _ hConv
  exact ⟨hConv, hPoss, hTemp, hProp,
    hDisp.2.2.2.1 .I_q76_a5 1 1, hDisp.2.2.2.1 .I_q76_a5 5 5⟩

/--
@provenance st_id="I.q76.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Esse", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Following the authentic Latin text (utrum tali corpori uniatur mediante aliquo alio corpore): the intellective soul unites immediately to its proper body without any mediating body, communicating esse simpliciter (deduced with bridge_ip_0752)."
-/
theorem thm_I_q76_a6 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (∀ med : U, ¬ M.unitaMedianteAlioCorpore M.animaHumana med M.corpusHumanum) ∧
    M.datEsseSimpliciterComposito M.animaHumana M.homo ∧
    M.onto.gradus M.homo ≠ M.onto.gradus M.angelus ∧
    M.disputatioEdge .I_q76_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a6 4 4 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hQ76.2.2.2.2.2.1, hQ76.2.2.2.1.2.1, hSep.1,
    hDisp.2.2.2.1 .I_q76_a6 1 1, hDisp.2.2.2.1 .I_q76_a6 4 4⟩

/--
@provenance st_id="I.q76.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Accidens", "FormaAccidentalis", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Following the authentic Latin text (utrum mediante aliquo accidente): no accident mediates soul-body union in substantial esse simpliciter, though accidental dispositions precede union secundum quid in generation (deduced with bridge_ip_0752)."
-/
theorem thm_I_q76_a7 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (∀ acc : U, ¬ M.unitaMedianteAccidenteInEsse M.animaHumana acc M.corpusHumanum) ∧
    M.dispositioPraeceditInGeneratione M.accidensDispositio M.corpusHumanum ∧
    M.qualificatioAnimae.secundumQuid .quoadPraeparationemMateriae M.corpusHumanum ∧
    ¬ M.qualificatioAnimae.secundumQuid .quoadEsseSubstantiale M.corpusHumanum ∧
    M.onto.aptitudoAdSubiectum M.accidensDispositio ∧
    M.onto.gradus M.homo ≠ GradusEntis.actusPurusDeus ∧
    M.disputatioEdge .I_q76_a7 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q76_a7 4 4 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, hQ76, _, _⟩ := hB
  obtain ⟨hNoAcc, hPraec, hQPrep, hNotQSubst⟩ := hQ76.2.2.2.2.2.2.1
  have hApt := M.onto.accidens_aptitudo M.accidensDispositio (Or.inl hOnt.2.2.2.2.2.2.1)
  have hSep := M.ip.bridge_ip_0752_gradus_hominis_et_angeli hIP.2.1 M.onto
    M.homo M.angelus hOnt.2.2.1 hOnt.2.1
  exact ⟨hNoAcc, hPraec, hQPrep, hNotQSubst, hApt, hSep.2,
    hDisp.2.2.2.1 .I_q76_a7 3 3, hDisp.2.2.2.1 .I_q76_a7 4 4⟩

/--
@provenance st_id="I.q76.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Virtus", "Simpliciter", "SecundumQuid", "FormaSubstantialis"]
@english_summary "As an indivisible substantial form, the soul is whole in every part of the body secundum essentiam et perfectionem, yet not secundum totalitatem virtutis or quantitatis (deduced with bridge_ip_0751 and bridge_ip_0753)."
-/
theorem thm_I_q76_a8 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (¬ M.qualificatioAnimae.simpliciter M.animaHumana ∧
     M.qualificatioAnimae.secundumQuid .secundumEssentiam M.animaHumana) ∧
    M.qualificatioAnimae.secundumQuid .secundumPerfectionem M.animaHumana ∧
    ¬ M.qualificatioAnimae.secundumQuid .secundumVirtutem M.animaHumana ∧
    ¬ M.qualificatioAnimae.secundumQuid .secundumQuantitatem M.animaHumana ∧
    M.onto.esseIdemCumEssentia M.deus ∧
    M.disputatioEdge .I_q76_a8 5 5 = some .refutedPremise ∧
    M.disputatioEdge .I_q76_a8 6 6 = none := by
  obtain ⟨hIP, hDisp, hOnt, hQ75, hQ76, _, _⟩ := hB
  obtain ⟨hQEss, hQPerf, hNoQVirt, hNoQQuant⟩ := hQ76.2.2.2.2.2.2.2
  have hDist := M.ip.bridge_ip_0751_distinguo_anima hIP.1 M.qualificatioAnimae
    M.animaHumana .secundumEssentiam hQ75.1.2.2.2.2.2.2.2.2.2.1 hQEss
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  exact ⟨hDist, hQPerf, hNoQVirt, hNoQQuant, hDeus.1,
    hDisp.2.2.2.1 .I_q76_a8 5 5, hDisp.2.2.2.1 .I_q76_a8 6 6⟩

/-! ### Quaestio 77: De Potentiis Animae in Generali (`I.q77.a1` .. `I.q77.a8`) -/

/--
@provenance st_id="I.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "ActusPrimus", "Accidens", "PotentiaPassiva", "Substantia"]
@english_summary "Only in Actus Purus are essence, esse, and power identical (bridge_ip_0753); in every created soul, operative powers are really distinct from the soul's essence (¬ idemRe) and inhere as proper accidents (OntologiaPrima.inhaerens_actualis)."
-/
theorem thm_I_q77_a1 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (∀ g : GenusPotentiae,
      ¬ M.distinctioAnimae.idemRe M.animaHumana (M.potentiaGeneris g) ∧
      M.onto.inhaerentiaActualis (M.potentiaGeneris g)) ∧
    (M.onto.esseIdemCumEssentia M.deus ∧ ¬ M.onto.habetPotentiamPass M.deus ∧ ¬ M.onto.materiaPrima M.deus) ∧
    ¬ M.onto.esseIdemCumEssentia M.animaHumana ∧
    M.disputatioEdge .I_q77_a1 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q77_a1 7 7 = some .refutedPremise ∧
    M.disputatioEdge .I_q77_a1 8 8 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  have hAll : ∀ g : GenusPotentiae,
      ¬ M.distinctioAnimae.idemRe M.animaHumana (M.potentiaGeneris g) ∧
      M.onto.inhaerentiaActualis (M.potentiaGeneris g) := fun g =>
    ⟨(hQ77.1.1 g).1, M.onto.inhaerens_actualis (M.potentiaGeneris g) (hOnt.2.2.2.2.2.2.2.1 g)⟩
  exact ⟨hAll, hDeus, hOnt.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hDisp.2.2.2.1 .I_q77_a1 2 2, hDisp.2.2.2.1 .I_q77_a1 7 7, hDisp.2.2.2.1 .I_q77_a1 8 8⟩

/--
@provenance st_id="I.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Virtus", "Participatio", "Ratio"]
@english_summary "There are multiple distinct powers in the human soul because man attains beatitude through diverse operations, unlike Actus Purus who needs no external or accidental operation (deduced via bridge_ip_0753)."
-/
theorem thm_I_q77_a2 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.adBeatitudinemRequiritPotentiam M.homo (M.potentiaGeneris .intellectivum) ∧
    M.adBeatitudinemRequiritPotentiam M.homo (M.potentiaGeneris .appetitivum) ∧
    ¬ M.adBeatitudinemRequiritPotentiam M.deus (M.potentiaGeneris .sensitivum) ∧
    M.potentiaGeneris .intellectivum ≠ M.potentiaGeneris .sensitivum ∧
    M.potentiaGeneris .sensitivum ≠ M.potentiaGeneris .vegetativum ∧
    ¬ M.onto.habetPotentiamPass M.deus ∧
    M.disputatioEdge .I_q77_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q77_a2 4 4 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  obtain ⟨hBI, hBA, hNoBD, hInj⟩ := hQ77.2.1
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  exact ⟨hBI, hBA, hNoBD,
    hInj .intellectivum .sensitivum (by decide),
    hInj .sensitivum .vegetativum (by decide),
    hDeus.2.1, hDisp.2.2.2.1 .I_q77_a2 1 1, hDisp.2.2.2.1 .I_q77_a2 4 4⟩

/--
@provenance st_id="I.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "Virtus", "PerSe", "PerAccidens"]
@english_summary "Powers of the soul are distinguished per se by their acts and formal object ratios rather than per accidens material differences (deduced via bridge_ip_0754)."
-/
theorem thm_I_q77_a3 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.ratioFormalisPotentiae (M.potentiaGeneris .intellectivum) ≠
      M.ratioFormalisPotentiae (M.potentiaGeneris .sensitivum) ∧
    M.qualificatioAnimae.secundumQuid .secundumObiectumFormale (M.potentiaGeneris .intellectivum) ∧
    ¬ M.qualificatioAnimae.secundumQuid .secundumObiectumMateriale (M.potentiaGeneris .intellectivum) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q77_a3 4 4 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q77_a3 5 5 = none := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hR1, _, hQF, hNQM⟩ := hQ77.2.2.1
  have hCaus := M.ip.bridge_ip_0754_causalitas_specificationis hIP.2.2.2.1
  exact ⟨hR1, hQF, hNQM, hCaus,
    hDisp.2.2.2.1 .I_q77_a3 4 4, hDisp.2.2.2.1 .I_q77_a3 5 5⟩

/--
@provenance st_id="I.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Motus", "Ratio", "Virtus", "SecundumSe"]
@english_summary "Among the powers of the soul there is a dual inverse order: in the ordo perfectionis naturae intellect precedes sense precedes vegetative, whereas in the ordo generationis temporis the order is inverted (deduced with bridge_ip_0754)."
-/
theorem thm_I_q77_a4 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.priorInOrdine .ordoPerfectionisNaturae (M.potentiaGeneris .intellectivum) (M.potentiaGeneris .sensitivum) ∧
    M.priorInOrdine .ordoPerfectionisNaturae (M.potentiaGeneris .sensitivum) (M.potentiaGeneris .vegetativum) ∧
    M.priorInOrdine .ordoGenerationisTemporis (M.potentiaGeneris .vegetativum) (M.potentiaGeneris .sensitivum) ∧
    M.priorInOrdine .ordoGenerationisTemporis (M.potentiaGeneris .sensitivum) (M.potentiaGeneris .intellectivum) ∧
    M.priorInOrdine .ordoObiectorum (M.potentiaGeneris .intellectivum) (M.potentiaGeneris .appetitivum) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q77_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q77_a4 4 4 = none := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hPIS, hPSV, hGVS, hGSI, hOb⟩ := hQ77.2.2.2.1
  have hCaus := M.ip.bridge_ip_0754_causalitas_specificationis hIP.2.2.2.1
  exact ⟨hPIS, hPSV, hGVS, hGSI, hOb, hCaus,
    hDisp.2.2.2.1 .I_q77_a4 1 1, hDisp.2.2.2.1 .I_q77_a4 4 4⟩

/--
@provenance st_id="I.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "PerSe", "Accidens", "SecundumQuid", "Habitus", "Virtus"]
@english_summary "Organless intellective and volitional powers (.intellectusSpeculativus, .ratioPractica, .voluntas) reside in anima sola, whereas sensitive powers (.irascibilis, .concupiscibilis) reside in the soul-body composite; couples directly to ActionCorridor.HabitusCorridorSpec and virtus_imperfecta_non_est_perfecta alongside bridge_ip_0753."
-/
theorem thm_I_q77_a5 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.subiectumPotentiae (M.potentiaCorridor .intellectusSpeculativus) = .animaSola ∧
    M.subiectumPotentiae (M.potentiaCorridor .ratioPractica) = .animaSola ∧
    M.subiectumPotentiae (M.potentiaCorridor .voluntas) = .animaSola ∧
    M.subiectumPotentiae (M.potentiaCorridor .irascibilis) = .compositumAnimaEtCorpus ∧
    M.subiectumPotentiae (M.potentiaCorridor .concupiscibilis) = .compositumAnimaEtCorpus ∧
    estVirtusPerfectaSimpliciter (M.habitusCorridorFacultatis .voluntas M.homo) ∧
    estVirtusImperfectaSecundumQuid (M.habitusCorridorFacultatis .voluntas M.homoAlter) ∧
    ¬ estVirtusPerfectaSimpliciter (M.habitusCorridorFacultatis .voluntas M.homoAlter) ∧
    M.onto.esseIdemCumEssentia M.deus ∧
    M.disputatioEdge .I_q77_a5 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q77_a5 4 4 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  obtain ⟨_, _, _, hIS, hRP, hVol, hIr, hConc, _, hCar, hPrud, hOrig, hNoCar⟩ := hQ77.2.2.2.2.1
  have hImp : estVirtusImperfectaSecundumQuid (M.habitusCorridorFacultatis .voluntas M.homoAlter) :=
    ⟨hOrig, hNoCar⟩
  have hNotPerf := virtus_imperfecta_non_est_perfecta
    (M.habitusCorridorFacultatis .voluntas M.homoAlter) hImp
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  exact ⟨hIS, hRP, hVol, hIr, hConc, ⟨hCar, hPrud⟩, hImp, hNotPerf, hDeus.1,
    hDisp.2.2.2.1 .I_q77_a5 3 3, hDisp.2.2.2.1 .I_q77_a5 4 4⟩

/--
@provenance st_id="I.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Accidens", "Natura", "PerSe", "Substantia"]
@english_summary "All powers of the soul flow from its essence by natural resultance as proper accidents (OntologiaPrima.accidens_aptitudo), not by physical transmutation (deduced with bridge_ip_0753)."
-/
theorem thm_I_q77_a6 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (∀ g : GenusPotentiae,
      M.potentiaFluitAbAnima M.animaHumana (M.potentiaGeneris g) .resultantiaNaturalis ∧
      ¬ M.potentiaFluitAbAnima M.animaHumana (M.potentiaGeneris g) .transmutatioPhysica ∧
      M.onto.aptitudoAdSubiectum (M.potentiaGeneris g)) ∧
    ¬ M.onto.habetPotentiamPass M.deus ∧
    M.disputatioEdge .I_q77_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q77_a6 4 4 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  have hFl : ∀ g : GenusPotentiae,
      M.potentiaFluitAbAnima M.animaHumana (M.potentiaGeneris g) .resultantiaNaturalis ∧
      ¬ M.potentiaFluitAbAnima M.animaHumana (M.potentiaGeneris g) .transmutatioPhysica ∧
      M.onto.aptitudoAdSubiectum (M.potentiaGeneris g) := fun g =>
    ⟨(hQ77.2.2.2.2.2.1.1 g).1, (hQ77.2.2.2.2.2.1.1 g).2,
     M.onto.accidens_aptitudo (M.potentiaGeneris g) (Or.inl (hOnt.2.2.2.2.2.2.2.1 g))⟩
  exact ⟨hFl, hDeus.2.1,
    hDisp.2.2.2.1 .I_q77_a6 1 1, hDisp.2.2.2.1 .I_q77_a6 4 4⟩

/--
@provenance st_id="I.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "PerSe", "SecundumQuid", "Motus"]
@english_summary "Lower powers arise from higher powers according to the order of natural perfection, while preceding them secundum quid in temporal generation (deduced with bridge_ip_0754)."
-/
theorem thm_I_q77_a7 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.oriturSecundumNaturamEx (M.potentiaGeneris .sensitivum) (M.potentiaGeneris .intellectivum) ∧
    M.oriturSecundumNaturamEx (M.potentiaGeneris .vegetativum) (M.potentiaGeneris .sensitivum) ∧
    M.priorInOrdine .ordoGenerationisTemporis (M.potentiaGeneris .vegetativum) (M.potentiaGeneris .sensitivum) ∧
    M.priorInOrdine .ordoGenerationisTemporis (M.potentiaGeneris .sensitivum) (M.potentiaGeneris .intellectivum) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q77_a7 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q77_a7 4 4 = none := by
  obtain ⟨hIP, hDisp, _, _, _, hQ77, _⟩ := hB
  obtain ⟨hOSI, hOVS⟩ := hQ77.2.2.2.2.2.2.1
  have hCaus := M.ip.bridge_ip_0754_causalitas_specificationis hIP.2.2.2.1
  exact ⟨hOSI, hOVS, hQ77.2.2.2.1.2.2.1, hQ77.2.2.2.1.2.2.2.1, hCaus,
    hDisp.2.2.2.1 .I_q77_a7 2 2, hDisp.2.2.2.1 .I_q77_a7 4 4⟩

/--
@provenance st_id="I.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Virtus", "Essentia", "PerSe", "SecundumQuid"]
@english_summary "In anima separata, corridor faculties residing in anima sola (.intellectusSpeculativus, .ratioPractica, .voluntas) deductively remain actualiter, while composite-seated sensitive appetites (.irascibilis, .concupiscibilis) remain only virtualiter in radice (deduced from q77.a5 subject laws + bridge_ip_0753)."
-/
theorem thm_I_q77_a8 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.permanentiaIn .animaSeparata (M.potentiaCorridor .intellectusSpeculativus) = .actualiter ∧
    M.permanentiaIn .animaSeparata (M.potentiaCorridor .ratioPractica) = .actualiter ∧
    M.permanentiaIn .animaSeparata (M.potentiaCorridor .voluntas) = .actualiter ∧
    M.permanentiaIn .animaSeparata (M.potentiaCorridor .irascibilis) = .virtualiterInRadice ∧
    M.permanentiaIn .animaSeparata (M.potentiaCorridor .concupiscibilis) = .virtualiterInRadice ∧
    ¬ M.onto.materiaPrima M.deus ∧
    M.disputatioEdge .I_q77_a8 6 6 = some .refutedPremise ∧
    M.disputatioEdge .I_q77_a8 7 7 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, _, hQ77, _⟩ := hB
  obtain ⟨_, _, _, hIS, hRP, hVol, hIr, hConc, _⟩ := hQ77.2.2.2.2.1
  obtain ⟨hActLaw, hVirtLaw, _⟩ := hQ77.2.2.2.2.2.2.2
  have hDeus := M.ip.bridge_ip_0753_actusPurus_simplicitas hIP.2.2.1 M.onto M.deus hOnt.1
  exact ⟨hActLaw _ hIS, hActLaw _ hRP, hActLaw _ hVol, hVirtLaw _ hIr, hVirtLaw _ hConc,
    hDeus.2.2, hDisp.2.2.2.1 .I_q77_a8 6 6, hDisp.2.2.2.1 .I_q77_a8 7 7⟩

/-! ### Quaestio 78: De Potentiis Animae in Speciali (`I.q78.a1` .. `I.q78.a4`) -/

/--
@provenance st_id="I.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "Virtus", "Ratio", "Motus", "Intentio"]
@english_summary "All five genera of soul powers (vegetative, sensitive, appetitive, locomotive, intellective) are inhabited in U by distinct accidental powers (deduced with bridge_ip_0754). Explicitly certifies the non-bijective Disputatio (4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2) with negative Option guards."
-/
theorem thm_I_q78_a1 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (∀ g : GenusPotentiae, ∃ p : U, M.genusPotentiaeOf p = some g ∧ M.onto.inhaerentiaActualis p) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.numObjections .I_q78_a1 = 4 ∧
    M.numResponsiones .I_q78_a1 = 2 ∧
    M.directRespondeo .I_q78_a1 1 = some .directInRespondeo ∧
    M.directRespondeo .I_q78_a1 2 = some .directInRespondeo ∧
    M.directRespondeo .I_q78_a1 3 = none ∧
    M.disputatioEdge .I_q78_a1 1 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q78_a1 2 4 = some .refutedPremise ∧
    M.disputatioEdge .I_q78_a1 1 1 = none ∧
    M.disputatioEdge .I_q78_a1 3 3 = none := by
  obtain ⟨hIP, hDisp, hOnt, _, _, _, hQ78⟩ := hB
  have hCaus := M.ip.bridge_ip_0754_causalitas_specificationis hIP.2.2.2.1
  have hEx : ∀ g : GenusPotentiae, ∃ p : U, M.genusPotentiaeOf p = some g ∧ M.onto.inhaerentiaActualis p :=
    fun g => ⟨M.potentiaGeneris g, hQ78.1 g,
      M.onto.inhaerens_actualis (M.potentiaGeneris g) (hOnt.2.2.2.2.2.2.2.1 g)⟩
  exact ⟨hEx, hCaus,
    hDisp.1 .I_q78_a1, hDisp.2.2.1 .I_q78_a1,
    hDisp.2.2.2.2 .I_q78_a1 1, hDisp.2.2.2.2 .I_q78_a1 2, hDisp.2.2.2.2 .I_q78_a1 3,
    hDisp.2.2.2.1 .I_q78_a1 1 3, hDisp.2.2.2.1 .I_q78_a1 2 4,
    hDisp.2.2.2.1 .I_q78_a1 1 1, hDisp.2.2.2.1 .I_q78_a1 3 3⟩

/--
@provenance st_id="I.q78.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Virtus", "Motus", "Ratio", "Conveniens"]
@english_summary "The vegetative soul is fittingly (conveniens, hence deductively possibile via bridge_ip_0755 and per-se ordered via bridge_ip_0754) divided into nutritive, augmentative, and generative powers."
-/
theorem thm_I_q78_a2 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.modalis.conveniens (∀ v : ParsVegetativa, M.habetPartemVegetativam M.homo v) ∧
    M.modalis.possibile (∀ v : ParsVegetativa, M.habetPartemVegetativam M.homo v) ∧
    (∀ v : ParsVegetativa, M.habetPartemVegetativam M.homo v) ∧
    M.finisVegetativae .nutritiva = .conservatioEssendi ∧
    M.finisVegetativae .augmentativa = .acquisitioQuantitatis ∧
    M.finisVegetativae .generativa = .communicatioSpeciei ∧
    M.superiorVegetativa .generativa .augmentativa ∧
    M.superiorVegetativa .augmentativa .nutritiva ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q78_a2 4 4 = some .refutedPremise ∧
    M.disputatioEdge .I_q78_a2 5 5 = none := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ78⟩ := hB
  obtain ⟨hConv, hAll, hFN, hFA, hFG, hSGA, hSAN⟩ := hQ78.2.1
  have hPoss := M.ip.bridge_ip_0755_convenientia_corporis_et_sensuum hIP.2.2.2.2 M.modalis _ hConv
  have hCaus := M.ip.bridge_ip_0754_causalitas_specificationis hIP.2.2.2.1
  exact ⟨hConv, hPoss, hAll, hFN, hFA, hFG, hSGA, hSAN, hCaus,
    hDisp.2.2.2.1 .I_q78_a2 4 4, hDisp.2.2.2.1 .I_q78_a2 5 5⟩

/--
@provenance st_id="I.q78.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intentio", "Ratio", "Motus", "SecundumQuid", "Virtus"]
@english_summary "The five exterior senses are distinguished by the graded hierarchy of spiritual versus natural organ/medium immutation and pairwise-distinct formal sensible objects (deduced with bridge_ip_0754 and bridge_ip_0755)."
-/
theorem thm_I_q78_a3 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    (∀ s : SensusExterior, M.habetSensumExteriorem M.homo s) ∧
    M.immutatioOrgani .visus = .tantumSpiritualis ∧
    M.immutatioOrgani .auditus = .spiritualisCumNaturaliMedii ∧
    M.immutatioOrgani .olfactus = .spiritualisCumNaturaliMedii ∧
    M.immutatioOrgani .gustus = .spiritualisCumNaturaliOrgani ∧
    M.immutatioOrgani .tactus = .naturalisImmutatioDuplex ∧
    (∀ s1 s2 : SensusExterior, s1 ≠ s2 →
      M.obiectumSensusDistinctum s1 ≠ M.obiectumSensusDistinctum s2) ∧
    M.modalis.possibile (M.temperamentumCorporisOptimum M.corpusHumanum ∧
      M.proportioAdTactumEtIntellectum M.corpusHumanum) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q78_a3 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q78_a3 5 5 = none := by
  obtain ⟨hIP, hDisp, _, _, hQ76, _, hQ78⟩ := hB
  obtain ⟨hAll, hVis, hAud, hOlf, hGus, hTac, hInj⟩ := hQ78.2.2.1
  have hPoss := M.ip.bridge_ip_0755_convenientia_corporis_et_sensuum hIP.2.2.2.2 M.modalis _ hQ76.2.2.2.2.1.1
  have hCaus := M.ip.bridge_ip_0754_causalitas_specificationis hIP.2.2.2.1
  exact ⟨hAll, hVis, hAud, hOlf, hGus, hTac, hInj, hPoss, hCaus,
    hDisp.2.2.2.1 .I_q78_a3 2 2, hDisp.2.2.2.1 .I_q78_a3 5 5⟩

/--
@provenance st_id="I.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intentio", "Virtus", "Habitus", "Ratio", "SecundumQuid", "Conveniens"]
@english_summary "The four interior senses are fittingly (conveniens, hence deductively possibile via bridge_ip_0755) distinguished by the 2x2 matrix crossing forma sensata vs. intentio insensata with receptio vs. retentio."
-/
theorem thm_I_q78_a4 {U : Type} (M : I_Q75_Q78_DeHomineState U) (hB : RespondeoBody M) :
    M.modalis.conveniens (∀ s : SensusInterior, M.habetSensumInteriorem M.homo s) ∧
    M.modalis.possibile (∀ s : SensusInterior, M.habetSensumInteriorem M.homo s) ∧
    (∀ s : SensusInterior, M.habetSensumInteriorem M.homo s) ∧
    (M.contentumSensibile .sensusCommunis = .formaSensata ∧
     M.functioSensitiva .sensusCommunis = .receptio) ∧
    (M.contentumSensibile .phantasiaImaginatio = .formaSensata ∧
     M.functioSensitiva .phantasiaImaginatio = .retentio) ∧
    (M.contentumSensibile .aestimativaCogitativa = .intentioInsensata ∧
     M.functioSensitiva .aestimativaCogitativa = .receptio) ∧
    (M.contentumSensibile .memorativa = .intentioInsensata ∧
     M.functioSensitiva .memorativa = .retentio) ∧
    M.disputatioEdge .I_q78_a4 4 4 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q78_a4 7 7 = none := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ78⟩ := hB
  obtain ⟨hConv, hAll, hSCC, hSCF, hPhC, hPhF, hAeC, hAeF, hMeC, hMeF⟩ := hQ78.2.2.2
  have hPoss := M.ip.bridge_ip_0755_convenientia_corporis_et_sensuum hIP.2.2.2.2 M.modalis _ hConv
  exact ⟨hConv, hPoss, hAll, ⟨hSCC, hSCF⟩, ⟨hPhC, hPhF⟩, ⟨hAeC, hAeF⟩, ⟨hMeC, hMeF⟩,
    hDisp.2.2.2.1 .I_q78_a4 4 4, hDisp.2.2.2.1 .I_q78_a4 7 7⟩

end FormalSumma.Adjudicated.I_Q75_Q78_DeHomine
