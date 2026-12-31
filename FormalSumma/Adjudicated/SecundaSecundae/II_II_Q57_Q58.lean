import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q57_Q58

/-!
@provenance st_id="II-II.q57.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaLegalis", "IustitiaParticularis", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "MediumRationis", "Imperium", "Essentia", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens"]
@english_summary "Wave 5B.1 first-order semantically deepened (D3_FIRST_ORDER_DEEP) Adjudicated formalization for Phase-2 Pilot 3 ST II-II qq. 57-58 (De Iure et Iustitia, all 16 articles), parameterized over a typed carrier (U : Type) with 100% rich non-Prop state fields, active deductive ImplicitPremises bridge consumption (bridge_ip_0301, bridge_ip_0302, bridge_ip_0305), ST I-II ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec), and a total negatively-guarded Option ModusResolutionis Disputatio table across all 16 articles (including merged reply II-II.q58.a6)."
-/
namespace FormalSumma.Adjudicated.II_II_Q57_Q58

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q57_Q58

/-! ### Adjudicated Concept-Locked Taxonomies & Article Identifiers -/

/-- All 16 articles of `ST II-II, qq. 57-58` for total negatively-guarded *Disputatio* coverage. -/
inductive ArticulusIusEtIustitia where
  | q57_a1 | q57_a2 | q57_a3 | q57_a4
  | q58_a1 | q58_a2 | q58_a3 | q58_a4 | q58_a5 | q58_a6
  | q58_a7 | q58_a8 | q58_a9 | q58_a10 | q58_a11 | q58_a12
  deriving DecidableEq, Repr

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold mode of generality for a virtue (`II-II.q58.a6`): predication vs. causal command. -/
inductive GenusGeneralitatis where
  | perPraedicationem
  | perVirtutemSiveImperium
  deriving DecidableEq, Repr

/-- Kinds of alterity (*ad alterum*) separating civic right from domestic/dominative and metaphorical senses (`II-II.q57.a4`, `II-II.q58.a2`). -/
inductive GenusAlteritatis where
  | alteritasSimpliciter
  | alteritasDomesticaPaterna
  | alteritasDominativa
  | alteritasMetaphoricaIntraSe
  deriving DecidableEq, Repr

/-- Operative powers evaluated as candidate subjects of moral virtues (`II-II.q58.a4`, `II-II.q58.a9`, `II-II.q58.a12`). -/
inductive PotentiaSubiecti where
  | intellectus
  | voluntas
  | appetitusConcupiscibilis
  | appetitusIrascibilis
  deriving DecidableEq, Repr

/-- Primary division of justice (`II-II.q58.a5-a8`, `II-II.q58.a12`). -/
inductive SpeciesIustitiae where
  | iustitiaLegalisGeneralis
  | iustitiaParticularis
  deriving DecidableEq, Repr

/-- Matter classification distinguishing external operations from internal passions (`II-II.q58.a8-a11`). -/
inductive MateriaIustitiae where
  | operatioExterna
  | passioInterna
  deriving DecidableEq, Repr

/-- Ground of commensuration separating absolute natural commensuration, rational consequence among nations, and human compact (`II-II.q57.a2-a3`). -/
inductive OrigoCommensurationis where
  | exNaturaReiAbsoluta
  | exRationeNaturaliConsequenti
  | exCondictoPrivatoVelPublico
  deriving DecidableEq, Repr

/-- Moral virtues and general virtue compared across `II-II.q58.a4-a12`. -/
inductive VirtusComparata where
  | iustitiaLegalis
  | virtusGeneralisAdBonumCommune
  | iustitiaParticularis
  | fortitudoCircaTimores
  | temperantiaCircaConcupiscentias
  deriving DecidableEq, Repr

/-- Scholastic respects qualifying `SpeciesIuris` and `GenusAlteritatis` (`II-II.q57.a3-a4`). -/
inductive RespectusIuris where
  | exRationeNaturaliInterGentes
  | secundumSubiectionemPaternam
  | secundumDominiumHerile
  deriving DecidableEq, Repr

/-- Scholastic respect qualifying metaphorical intra-psychic justice (`II-II.q58.a2`). -/
inductive RespectusAlteritatis where
  | metaphoriceInterPotentiasAnimae
  deriving DecidableEq, Repr

/-- Scholastic respects qualifying justice as habit, causal general virtue, special matter, and rational mean (`II-II.q58.a1, a6, a8, a10`). -/
inductive RespectusVirtutis where
  | secundumHabitumInVoluntate
  | perVirtutemSiveImperiumAdBonumCommune
  | perEssentiamUnivocamOmniVirtuti
  | quoadMateriamSpecialemExternam
  | quoadRationemRectamCommensurantem
  deriving DecidableEq, Repr

/-- Exterior/interior action titles wired through `ActionCorridor.ActusCorridorSpec` (`II-II.q58.a2-a3, a5, a9, a11`). -/
inductive TitulusActusIustitiae where
  | reddereDebitumAlteriCivi
  | actusVirtutisImperatusAdBonumCommune
  | usurpatioReiAlienaeContraIus
  deriving DecidableEq, Repr

/-- Agent ends (`finis operantis`) wired through `ActionCorridor.ActusCorridorSpec` (`II-II.q58.a5, a7, a11-a12`). -/
inductive FinisActusIustitiae where
  | bonumCommuneCivitatis
  | bonumSingulareAlteriusPersonae
  | commodumPrivatumContraIus
  deriving DecidableEq, Repr

def id_II_II_q57_a1  : ArticulusId := ⟨"II-II.q57.a1"⟩
def id_II_II_q57_a2  : ArticulusId := ⟨"II-II.q57.a2"⟩
def id_II_II_q57_a3  : ArticulusId := ⟨"II-II.q57.a3"⟩
def id_II_II_q57_a4  : ArticulusId := ⟨"II-II.q57.a4"⟩
def id_II_II_q58_a1  : ArticulusId := ⟨"II-II.q58.a1"⟩
def id_II_II_q58_a2  : ArticulusId := ⟨"II-II.q58.a2"⟩
def id_II_II_q58_a3  : ArticulusId := ⟨"II-II.q58.a3"⟩
def id_II_II_q58_a4  : ArticulusId := ⟨"II-II.q58.a4"⟩
def id_II_II_q58_a5  : ArticulusId := ⟨"II-II.q58.a5"⟩
def id_II_II_q58_a6  : ArticulusId := ⟨"II-II.q58.a6"⟩
def id_II_II_q58_a7  : ArticulusId := ⟨"II-II.q58.a7"⟩
def id_II_II_q58_a8  : ArticulusId := ⟨"II-II.q58.a8"⟩
def id_II_II_q58_a9  : ArticulusId := ⟨"II-II.q58.a9"⟩
def id_II_II_q58_a10 : ArticulusId := ⟨"II-II.q58.a10"⟩
def id_II_II_q58_a11 : ArticulusId := ⟨"II-II.q58.a11"⟩
def id_II_II_q58_a12 : ArticulusId := ⟨"II-II.q58.a12"⟩

/-- Bijective mapping from `ArticulusIusEtIustitia` to canonical `ArticulusId`. -/
def articulusIdOf : ArticulusIusEtIustitia → ArticulusId
  | .q57_a1  => id_II_II_q57_a1
  | .q57_a2  => id_II_II_q57_a2
  | .q57_a3  => id_II_II_q57_a3
  | .q57_a4  => id_II_II_q57_a4
  | .q58_a1  => id_II_II_q58_a1
  | .q58_a2  => id_II_II_q58_a2
  | .q58_a3  => id_II_II_q58_a3
  | .q58_a4  => id_II_II_q58_a4
  | .q58_a5  => id_II_II_q58_a5
  | .q58_a6  => id_II_II_q58_a6
  | .q58_a7  => id_II_II_q58_a7
  | .q58_a8  => id_II_II_q58_a8
  | .q58_a9  => id_II_II_q58_a9
  | .q58_a10 => id_II_II_q58_a10
  | .q58_a11 => id_II_II_q58_a11
  | .q58_a12 => id_II_II_q58_a12

/-! ### Total, Negatively-Guarded *Disputatio* Topology Across All 16 Articles -/

/-- Exact `numObjections` count matching `FormalSumma/Structure/SecundaSecundae.lean`. -/
def canonNumObiectiones : ArticulusIusEtIustitia → Nat
  | .q58_a1 => 6
  | .q58_a2 => 4
  | .q58_a6 => 4
  | _       => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/SecundaSecundae.lean` (`0` for `q58.a1`, `1` otherwise). -/
def canonNumSedContra : ArticulusIusEtIustitia → Nat
  | .q58_a1 => 0
  | _       => 1

/-- Exact `numResponsiones` count matching `FormalSumma/Structure/SecundaSecundae.lean`. -/
def canonNumResponsiones : ArticulusIusEtIustitia → Nat
  | .q58_a1  => 6
  | .q57_a3  => 2
  | .q58_a11 => 2
  | _        => 3

/-- Exact `directRespondeoTargets` indicator (`q57.a3` `OBJ_1`, `q58.a2` `OBJ_2`, `q58.a11` `OBJ_2`). -/
def canonDirecteResponsus (a : ArticulusIusEtIustitia) (obj : Nat) : Bool :=
  match a, obj with
  | .q57_a3, 1  => true
  | .q58_a2, 2  => true
  | .q58_a11, 2 => true
  | _, _        => false

/-- Exact `isNonBijective` indicator (`q57.a3`, `q58.a2`, `q58.a6`, `q58.a11`). -/
def canonNonBijectivus : ArticulusIusEtIustitia → Bool
  | .q57_a3 | .q58_a2 | .q58_a6 | .q58_a11 => true
  | _ => false

/-- Total, negatively-guarded `Option ModusResolutionis` *Disputatio* table `(art, res, obj)` across
    all 16 articles of `ST II-II, qq. 57-58`, returning `none` on all non-edges and direct-*respondeo* slots
    while encoding landmark merged reply `q58.a6` (`RES_1 -> OBJ_1, OBJ_2`). -/
def canonDisputatioEdge (a : ArticulusIusEtIustitia) (res obj : Nat) : Option ModusResolutionis :=
  match a with
  | .q57_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q57_a2 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q57_a3 =>
      match res, obj with
      | 1, 2 => some .distinguishedSecundumQuid
      | 2, 3 => some .refutedPremise
      | _, _ => none
  | .q57_a4 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q58_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | 4, 4 => some .refutedPremise
      | 5, 5 => some .refutedPremise
      | 6, 6 => some .refutedPremise
      | _, _ => none
  | .q58_a2 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 3 => some .refutedPremise
      | 3, 4 => some .refutedPremise
      | _, _ => none
  | .q58_a3 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q58_a4 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q58_a5 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q58_a6 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 1, 2 => some .refutedPremise
      | 2, 3 => some .refutedPremise
      | 3, 4 => some .refutedPremise
      | _, _ => none
  | .q58_a7 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q58_a8 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q58_a9 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q58_a10 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q58_a11 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 3 => some .refutedPremise
      | _, _ => none
  | .q58_a12 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none

/-! ### First-Order Typed Domain State (`II_II_Q57_Q58State`, 100% Rich Non-`Prop` Fields) -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Iustitia", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "Imperium", "Essentia"]
@english_summary "First-order typed record state for ST II-II qq. 57-58 parameterized over carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags, 0 unused fields, 0 QualifiedPred conflations), unifying ImplicitPremises (IP-301..IP-305), OntologiaPrima, OrdoModalis, RelatioIurisEtLegis U (Lex U), ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec), and the negatively-guarded 16-article Option ModusResolutionis Disputatio graph."
-/
structure II_II_Q57_Q58State (U : Type) where
  -- Explicit unstated bridge premises (IP-301..IP-305; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q57_Q58

  -- Kernel ontological, modal, and jurisprudential interfaces over U
  ontologia                   : OntologiaPrima U
  ordoModalis                 : OrdoModalis
  estPersonaRationalis        : U → Prop
  estAnimalIrrationale        : U → Prop
  estResExternaIusta          : U → Prop
  estExemplarLegisScriptae    : U → Prop
  lexHumana                   : Lex U
  relatioIurisLegis           : RelatioIurisEtLegis U (Lex U)
  distIusEtLex                : DistinctioReEtRatione U

  -- Quaestio 57 (De Iure, aa. 1-4): species iuris, commensuration origin, alterity relations
  exemplarSpecieiIuris        : SpeciesIuris → U
  origoCommensurationis       : SpeciesIuris → OrigoCommensurationis
  competitNaturaeAnimali      : SpeciesIuris → Bool
  derivatioExLegeNaturali     : SpeciesIuris → Option DerivatioLegis
  qualIusNaturale             : QualifiedPred SpeciesIuris RespectusIuris
  qualIusPoliticum            : QualifiedPred GenusAlteritatis RespectusIuris
  relatioAlteritatis          : U → U → GenusAlteritatis
  estSubditusDomesticus       : U → U → SpeciesIuris → Prop

  -- Quaestio 58 (De Iustitia, aa. 1-12): ActionCorridor, HabitusCorridor, real mean, generality
  habitusVirtutis             : VirtusComparata → U → HabitusCorridorSpec U PotentiaSubiecti Ratio
  actusIustitiae              : TitulusActusIustitiae → U → U → ActusCorridorSpec U TitulusActusIustitiae FinisActusIustitiae
  reddereUnicuiqueSuum        : U → U → U → Prop
  qualIustitiaAdAlterum       : QualifiedPred GenusAlteritatis RespectusAlteritatis
  ordinatAdBonum              : SpeciesIustitiae → FinisActusIustitiae
  imperatActumVirtutis        : SpeciesIustitiae → VirtusComparata → Bool
  modusGeneralitatis          : SpeciesIustitiae → Option GenusGeneralitatis
  distVirtutum                : DistinctioReEtRatione VirtusComparata
  qualVirtusIustitiae         : QualifiedPred VirtusComparata RespectusVirtutis
  materiaPropriaVirtutis      : VirtusComparata → MateriaIustitiae
  gradusExcellentiaeVirtutis  : VirtusComparata → Nat

  -- Total negatively-guarded 16-article Disputatio topology
  numObiectiones              : ArticulusIusEtIustitia → Nat
  numSedContra                : ArticulusIusEtIustitia → Nat
  numResponsiones             : ArticulusIusEtIustitia → Nat
  directeResponsus            : ArticulusIusEtIustitia → Nat → Bool
  estArticulusNonBijectivus   : ArticulusIusEtIustitia → Bool
  disputatioEdge              : ArticulusIusEtIustitia → Nat → Nat → Option ModusResolutionis
  articulusIdMap              : ArticulusIusEtIustitia → ArticulusId

/-! ### Per-Article *Disputatio* Predicates (With Explicit `= none` Negative Guards) -/

def disputatio_q57_a1 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q57_a1 = id_II_II_q57_a1 ∧
  M.numObiectiones .q57_a1 = 3 ∧ M.numSedContra .q57_a1 = 1 ∧ M.numResponsiones .q57_a1 = 3 ∧
  M.estArticulusNonBijectivus .q57_a1 = false ∧
  M.disputatioEdge .q57_a1 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q57_a1 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q57_a1 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q57_a1 1 2 = none

def disputatio_q57_a2 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q57_a2 = id_II_II_q57_a2 ∧
  M.numObiectiones .q57_a2 = 3 ∧ M.numSedContra .q57_a2 = 1 ∧ M.numResponsiones .q57_a2 = 3 ∧
  M.estArticulusNonBijectivus .q57_a2 = false ∧
  M.disputatioEdge .q57_a2 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q57_a2 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q57_a2 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q57_a2 1 2 = none

def disputatio_q57_a3 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q57_a3 = id_II_II_q57_a3 ∧
  M.estArticulusNonBijectivus .q57_a3 = true ∧
  M.numObiectiones .q57_a3 = 3 ∧ M.numSedContra .q57_a3 = 1 ∧ M.numResponsiones .q57_a3 = 2 ∧
  M.directeResponsus .q57_a3 1 = true ∧
  M.disputatioEdge .q57_a3 1 1 = none ∧
  M.disputatioEdge .q57_a3 1 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q57_a3 2 3 = some .refutedPremise ∧
  M.disputatioEdge .q57_a3 3 3 = none

def disputatio_q57_a4 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q57_a4 = id_II_II_q57_a4 ∧
  M.numObiectiones .q57_a4 = 3 ∧ M.numSedContra .q57_a4 = 1 ∧ M.numResponsiones .q57_a4 = 3 ∧
  M.estArticulusNonBijectivus .q57_a4 = false ∧
  M.disputatioEdge .q57_a4 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q57_a4 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q57_a4 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q57_a4 1 3 = none

def disputatio_q58_a1 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a1 = id_II_II_q58_a1 ∧
  M.numObiectiones .q58_a1 = 6 ∧ M.numSedContra .q58_a1 = 0 ∧ M.numResponsiones .q58_a1 = 6 ∧
  M.estArticulusNonBijectivus .q58_a1 = false ∧
  M.disputatioEdge .q58_a1 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a1 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q58_a1 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q58_a1 4 4 = some .refutedPremise ∧
  M.disputatioEdge .q58_a1 5 5 = some .refutedPremise ∧
  M.disputatioEdge .q58_a1 6 6 = some .refutedPremise ∧
  M.disputatioEdge .q58_a1 7 7 = none

def disputatio_q58_a2 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a2 = id_II_II_q58_a2 ∧
  M.estArticulusNonBijectivus .q58_a2 = true ∧
  M.numObiectiones .q58_a2 = 4 ∧ M.numSedContra .q58_a2 = 1 ∧ M.numResponsiones .q58_a2 = 3 ∧
  M.directeResponsus .q58_a2 2 = true ∧
  M.disputatioEdge .q58_a2 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a2 2 2 = none ∧
  M.disputatioEdge .q58_a2 2 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a2 3 4 = some .refutedPremise

def disputatio_q58_a3 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a3 = id_II_II_q58_a3 ∧
  M.numObiectiones .q58_a3 = 3 ∧ M.numSedContra .q58_a3 = 1 ∧ M.numResponsiones .q58_a3 = 3 ∧
  M.disputatioEdge .q58_a3 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a3 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q58_a3 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a3 1 2 = none

def disputatio_q58_a4 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a4 = id_II_II_q58_a4 ∧
  M.numObiectiones .q58_a4 = 3 ∧ M.numSedContra .q58_a4 = 1 ∧ M.numResponsiones .q58_a4 = 3 ∧
  M.disputatioEdge .q58_a4 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a4 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q58_a4 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a4 1 2 = none

def disputatio_q58_a5 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a5 = id_II_II_q58_a5 ∧
  M.numObiectiones .q58_a5 = 3 ∧ M.numSedContra .q58_a5 = 1 ∧ M.numResponsiones .q58_a5 = 3 ∧
  M.disputatioEdge .q58_a5 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a5 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q58_a5 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a5 1 2 = none

/-- Landmark non-bijective merged-reply Disputatio predicate for `II-II.q58.a6` (`RES_1 -> OBJ_1 & OBJ_2`). -/
def disputatio_q58_a6 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a6 = id_II_II_q58_a6 ∧
  M.estArticulusNonBijectivus .q58_a6 = true ∧
  M.numObiectiones .q58_a6 = 4 ∧ M.numSedContra .q58_a6 = 1 ∧ M.numResponsiones .q58_a6 = 3 ∧
  M.disputatioEdge .q58_a6 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a6 1 2 = some .refutedPremise ∧
  M.disputatioEdge .q58_a6 2 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a6 3 4 = some .refutedPremise ∧
  M.disputatioEdge .q58_a6 2 2 = none ∧
  M.disputatioEdge .q58_a6 4 4 = none

def disputatio_q58_a7 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a7 = id_II_II_q58_a7 ∧
  M.numObiectiones .q58_a7 = 3 ∧ M.numSedContra .q58_a7 = 1 ∧ M.numResponsiones .q58_a7 = 3 ∧
  M.disputatioEdge .q58_a7 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a7 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q58_a7 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q58_a7 1 2 = none

def disputatio_q58_a8 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a8 = id_II_II_q58_a8 ∧
  M.numObiectiones .q58_a8 = 3 ∧ M.numSedContra .q58_a8 = 1 ∧ M.numResponsiones .q58_a8 = 3 ∧
  M.disputatioEdge .q58_a8 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a8 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q58_a8 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a8 1 2 = none

def disputatio_q58_a9 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a9 = id_II_II_q58_a9 ∧
  M.numObiectiones .q58_a9 = 3 ∧ M.numSedContra .q58_a9 = 1 ∧ M.numResponsiones .q58_a9 = 3 ∧
  M.disputatioEdge .q58_a9 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a9 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q58_a9 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a9 1 2 = none

def disputatio_q58_a10 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a10 = id_II_II_q58_a10 ∧
  M.numObiectiones .q58_a10 = 3 ∧ M.numSedContra .q58_a10 = 1 ∧ M.numResponsiones .q58_a10 = 3 ∧
  M.disputatioEdge .q58_a10 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a10 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q58_a10 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a10 1 2 = none

def disputatio_q58_a11 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a11 = id_II_II_q58_a11 ∧
  M.estArticulusNonBijectivus .q58_a11 = true ∧
  M.numObiectiones .q58_a11 = 3 ∧ M.numSedContra .q58_a11 = 1 ∧ M.numResponsiones .q58_a11 = 2 ∧
  M.directeResponsus .q58_a11 2 = true ∧
  M.disputatioEdge .q58_a11 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a11 2 2 = none ∧
  M.disputatioEdge .q58_a11 2 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a11 3 3 = none

def disputatio_q58_a12 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.articulusIdMap .q58_a12 = id_II_II_q58_a12 ∧
  M.numObiectiones .q58_a12 = 3 ∧ M.numSedContra .q58_a12 = 1 ∧ M.numResponsiones .q58_a12 = 3 ∧
  M.disputatioEdge .q58_a12 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q58_a12 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q58_a12 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q58_a12 1 2 = none

/-- Total *Disputatio* soundness across all 16 articles of `qq. 57-58`. -/
def DisputatioQ57Q58Sound {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  (∀ a : ArticulusIusEtIustitia, M.articulusIdMap a = articulusIdOf a) ∧
  (∀ a : ArticulusIusEtIustitia, M.numObiectiones a = canonNumObiectiones a) ∧
  (∀ a : ArticulusIusEtIustitia, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusIusEtIustitia, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusIusEtIustitia, ∀ o : Nat, M.directeResponsus a o = canonDirecteResponsus a o) ∧
  (∀ a : ArticulusIusEtIustitia, M.estArticulusNonBijectivus a = canonNonBijectivus a) ∧
  (∀ a : ArticulusIusEtIustitia, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  disputatio_q57_a1 M ∧ disputatio_q57_a2 M ∧ disputatio_q57_a3 M ∧ disputatio_q57_a4 M ∧
  disputatio_q58_a1 M ∧ disputatio_q58_a2 M ∧ disputatio_q58_a3 M ∧ disputatio_q58_a4 M ∧
  disputatio_q58_a5 M ∧ disputatio_q58_a6 M ∧ disputatio_q58_a7 M ∧ disputatio_q58_a8 M ∧
  disputatio_q58_a9 M ∧ disputatio_q58_a10 M ∧ disputatio_q58_a11 M ∧ disputatio_q58_a12 M

/-! ### Modular First-Order Doctrinal Clauses & `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-301..IP-305`). -/
def ImplicitPremisesQ57Q58 {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.ip.ip_301_ulpian_animal_nature_vs_human_reason ∧
  M.ip.ip_302_aristotelian_part_whole_polis ∧
  M.ip.ip_303_faculty_psychology_will_rectification ∧
  M.ip.ip_304_causal_vs_predicative_generality ∧
  M.ip.ip_305_objective_real_mean_commensuration

/-- First-order doctrinal clauses for Quaestio 57 (*De Iure*, aa. 1–4). -/
def Q57FirstOrderDoctrine {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  -- Ontological carrier witnesses: distinct rational persons, non-rational animal, external just thing, written law exemplar
  (∃ p1 p2 : U, p1 ≠ p2 ∧ M.estPersonaRationalis p1 ∧ M.estPersonaRationalis p2 ∧
    M.ontologia.gradus p1 = .substantiaCompositaRationalis ∧
    M.ontologia.gradus p2 = .substantiaCompositaRationalis ∧
    M.relatioAlteritatis p1 p2 = .alteritasSimpliciter) ∧
  (∃ anim : U, M.estAnimalIrrationale anim ∧ ¬ M.estPersonaRationalis anim ∧
    M.ontologia.gradus anim = .substantiaCorporeaBruta) ∧
  -- II-II.q57.a1: Ius = ipsa res iusta, distinct from Lex (aliqualis ratio iuris)
  estLexVera M.lexHumana ∧
  (∃ r l : U, M.estResExternaIusta r ∧ M.estExemplarLegisScriptae l ∧
    M.ontologia.gradus r = .substantiaCorporeaBruta ∧
    M.lexHumana.praecipit r ∧
    M.relatioIurisLegis.ipsaResIusta r ∧
    M.relatioIurisLegis.estAlteritas r ∧
    ¬ M.relatioIurisLegis.ipsaResIusta l ∧
    M.relatioIurisLegis.ratioIuris M.lexHumana r ∧
    ¬ M.distIusEtLex.idemRe l r ∧
    M.distIusEtLex.differensRatione l r) ∧
  (∀ x : U, M.estExemplarLegisScriptae x → ¬ M.relatioIurisLegis.ipsaResIusta x) ∧
  -- II-II.q57.a2: Fitting division of right into ius naturale (ex natura rei) and ius positivum (ex condicto)
  (∀ sp : SpeciesIuris,
    M.relatioIurisLegis.ipsaResIusta (M.exemplarSpecieiIuris sp) ∧
    M.relatioIurisLegis.species (M.exemplarSpecieiIuris sp) = sp) ∧
  M.ordoModalis.conveniens
    (M.origoCommensurationis .iusNaturale = .exNaturaReiAbsoluta ∧
     M.origoCommensurationis .iusPositivum = .exCondictoPrivatoVelPublico) ∧
  M.origoCommensurationis .iusNaturale = .exNaturaReiAbsoluta ∧
  M.origoCommensurationis .iusPositivum = .exCondictoPrivatoVelPublico ∧
  M.derivatioExLegeNaturali .iusNaturale = none ∧
  M.derivatioExLegeNaturali .iusPositivum = some .determinatio ∧
  -- II-II.q57.a3: Ius gentium deduced by human natural reason (conclusioExPrincipiis), distinct from animal-common ius naturale and positive compact
  M.origoCommensurationis .iusGentium = .exRationeNaturaliConsequenti ∧
  M.derivatioExLegeNaturali .iusGentium = some .conclusioExPrincipiis ∧
  M.competitNaturaeAnimali .iusNaturale = true ∧
  M.competitNaturaeAnimali .iusGentium = false ∧
  M.competitNaturaeAnimali .iusPositivum = false ∧
  M.qualIusNaturale.simpliciter .iusNaturale ∧
  ¬ M.qualIusNaturale.simpliciter .iusGentium ∧
  ¬ M.qualIusNaturale.simpliciter .iusPositivum ∧
  M.qualIusNaturale.secundumQuid .exRationeNaturaliInterGentes .iusGentium ∧
  -- II-II.q57.a4: Paternal and dominative right as secundum quid domestic species vs. civic alteritas simpliciter
  M.qualIusPoliticum.simpliciter .alteritasSimpliciter ∧
  ¬ M.qualIusPoliticum.simpliciter .alteritasDomesticaPaterna ∧
  ¬ M.qualIusPoliticum.simpliciter .alteritasDominativa ∧
  M.qualIusPoliticum.secundumQuid .secundumSubiectionemPaternam .alteritasDomesticaPaterna ∧
  M.qualIusPoliticum.secundumQuid .secundumDominiumHerile .alteritasDominativa ∧
  (∃ pater filius : U, pater ≠ filius ∧ M.estSubditusDomesticus pater filius .iusPaternum ∧
    M.relatioAlteritatis pater filius = .alteritasDomesticaPaterna) ∧
  (∃ dominus servus : U, dominus ≠ servus ∧ M.estSubditusDomesticus dominus servus .iusDominativum ∧
    M.relatioAlteritatis dominus servus = .alteritasDominativa)

/-- First-order doctrinal clauses for Quaestio 58 (*De Iustitia*, aa. 1–12). -/
def Q58FirstOrderDoctrine {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  -- II-II.q58.a1 & a4: Fitting definition of justice as habit in the will; infused vs. acquired corridor witnesses
  M.ordoModalis.conveniens
    (∀ x : U, M.estPersonaRationalis x →
      (M.habitusVirtutis .iustitiaParticularis x).facultas = .voluntas ∧
      (M.habitusVirtutis .iustitiaParticularis x).medium = .mediumRei) ∧
  M.qualVirtusIustitiae.secundumQuid .secundumHabitumInVoluntate .iustitiaParticularis ∧
  (∀ x : U, M.estPersonaRationalis x →
    (M.habitusVirtutis .iustitiaLegalis x).subiectum = x ∧
    (M.habitusVirtutis .iustitiaLegalis x).facultas = .voluntas ∧
    (M.habitusVirtutis .iustitiaLegalis x).medium = .mediumRei ∧
    (M.habitusVirtutis .iustitiaParticularis x).subiectum = x ∧
    (M.habitusVirtutis .iustitiaParticularis x).facultas = .voluntas ∧
    (M.habitusVirtutis .iustitiaParticularis x).medium = .mediumRei ∧
    (M.habitusVirtutis .fortitudoCircaTimores x).facultas = .appetitusIrascibilis ∧
    (M.habitusVirtutis .fortitudoCircaTimores x).medium = .mediumRationis ∧
    (M.habitusVirtutis .temperantiaCircaConcupiscentias x).facultas = .appetitusConcupiscibilis ∧
    (M.habitusVirtutis .temperantiaCircaConcupiscentias x).medium = .mediumRationis) ∧
  (∃ pInf pAcq : U, M.estPersonaRationalis pInf ∧ M.estPersonaRationalis pAcq ∧
    estVirtusPerfectaSimpliciter (M.habitusVirtutis .iustitiaParticularis pInf) ∧
    estVirtusImperfectaSecundumQuid (M.habitusVirtutis .iustitiaParticularis pAcq)) ∧
  -- II-II.q58.a2: Justice properly always ad alterum; intra-self only metaphorically
  (∀ x : U, M.relatioAlteritatis x x = .alteritasMetaphoricaIntraSe) ∧
  M.qualIustitiaAdAlterum.simpliciter .alteritasSimpliciter ∧
  ¬ M.qualIustitiaAdAlterum.simpliciter .alteritasMetaphoricaIntraSe ∧
  M.qualIustitiaAdAlterum.secundumQuid .metaphoriceInterPotentiasAnimae .alteritasMetaphoricaIntraSe ∧
  -- II-II.q58.a3 & a11: Moral virtue rectifying deliberate human acts; proper act reddere unicuique suum
  (∀ a b : U, M.estPersonaRationalis a → M.estPersonaRationalis b → a ≠ b →
    (M.actusIustitiae .reddereDebitumAlteriCivi a b).agens = a ∧
    (M.actusIustitiae .reddereDebitumAlteriCivi a b).obiectumExterius = .reddereDebitumAlteriCivi ∧
    (M.actusIustitiae .reddereDebitumAlteriCivi a b).finisOperantis = .bonumSingulareAlteriusPersonae ∧
    estActusBonusSimpliciter (M.actusIustitiae .reddereDebitumAlteriCivi a b) ∧
    (M.actusIustitiae .actusVirtutisImperatusAdBonumCommune a b).finisOperantis = .bonumCommuneCivitatis ∧
    estActusBonusSimpliciter (M.actusIustitiae .actusVirtutisImperatusAdBonumCommune a b) ∧
    (M.actusIustitiae .usurpatioReiAlienaeContraIus a b).genus = .actusHumanus ∧
    (M.actusIustitiae .usurpatioReiAlienaeContraIus a b).qualObiecti = .malum) ∧
  (∃ a b r : U, M.reddereUnicuiqueSuum a b r) ∧
  (∀ a b r : U, M.reddereUnicuiqueSuum a b r →
    a ≠ b ∧ M.estPersonaRationalis a ∧ M.estPersonaRationalis b ∧ M.estResExternaIusta r ∧
    M.relatioAlteritatis a b = .alteritasSimpliciter) ∧
  -- II-II.q58.a5 & a7: General legal justice (bonum commune via command) vs. particular justice (singular other)
  M.ordinatAdBonum .iustitiaLegalisGeneralis = .bonumCommuneCivitatis ∧
  M.ordinatAdBonum .iustitiaParticularis = .bonumSingulareAlteriusPersonae ∧
  M.imperatActumVirtutis .iustitiaLegalisGeneralis .iustitiaParticularis = true ∧
  M.imperatActumVirtutis .iustitiaLegalisGeneralis .fortitudoCircaTimores = true ∧
  M.imperatActumVirtutis .iustitiaLegalisGeneralis .temperantiaCircaConcupiscentias = true ∧
  M.imperatActumVirtutis .iustitiaParticularis .fortitudoCircaTimores = false ∧
  -- II-II.q58.a6: Causal generality per virtutem/imperium (NOT per praedicationem); idemRe with general virtue yet differensRatione, and distinct in subject/essence from passions virtues
  M.modusGeneralitatis .iustitiaLegalisGeneralis = some .perVirtutemSiveImperium ∧
  M.modusGeneralitatis .iustitiaParticularis = none ∧
  M.qualVirtusIustitiae.secundumQuid .perVirtutemSiveImperiumAdBonumCommune .iustitiaLegalis ∧
  ¬ M.qualVirtusIustitiae.secundumQuid .perEssentiamUnivocamOmniVirtuti .iustitiaLegalis ∧
  M.distVirtutum.idemRe .iustitiaLegalis .virtusGeneralisAdBonumCommune ∧
  M.distVirtutum.differensRatione .iustitiaLegalis .virtusGeneralisAdBonumCommune ∧
  ¬ M.distVirtutum.idemRe .iustitiaLegalis .temperantiaCircaConcupiscentias ∧
  M.distVirtutum.differensRatione .iustitiaLegalis .temperantiaCircaConcupiscentias ∧
  -- II-II.q58.a8, a9, a10, a12: External operations vs. passions, mediumRei also mediumRationis (ad 1), preeminence
  M.materiaPropriaVirtutis .iustitiaLegalis = .operatioExterna ∧
  M.materiaPropriaVirtutis .iustitiaParticularis = .operatioExterna ∧
  M.materiaPropriaVirtutis .fortitudoCircaTimores = .passioInterna ∧
  M.materiaPropriaVirtutis .temperantiaCircaConcupiscentias = .passioInterna ∧
  M.qualVirtusIustitiae.secundumQuid .quoadMateriamSpecialemExternam .iustitiaParticularis ∧
  M.qualVirtusIustitiae.secundumQuid .quoadRationemRectamCommensurantem .iustitiaParticularis ∧
  M.gradusExcellentiaeVirtutis .iustitiaLegalis > M.gradusExcellentiaeVirtutis .iustitiaParticularis ∧
  M.gradusExcellentiaeVirtutis .iustitiaParticularis > M.gradusExcellentiaeVirtutis .fortitudoCircaTimores ∧
  M.gradusExcellentiaeVirtutis .fortitudoCircaTimores > M.gradusExcellentiaeVirtutis .temperantiaCircaConcupiscentias

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaLegalis", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "Imperium", "Essentia"]
@english_summary "Restrictive first-order conjunction encoding all core Aquinas theses across ST II-II qq. 57-58 over carrier (U : Type), integrating ImplicitPremises IP-301..IP-305, ActionCorridor, and all 16 negatively-guarded Option ModusResolutionis Disputatio graphs."
-/
def RespondeoBody {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  ImplicitPremisesQ57Q58 M ∧
  Q57FirstOrderDoctrine M ∧
  Q58FirstOrderDoctrine M ∧
  DisputatioQ57Q58Sound M

/-! ### Per-Article First-Order Adjudicated Theorems (All 16 Articles) -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Ratio", "Iustitia"]
@english_summary "Right (ius) is the external just thing itself (ipsa res iusta) ordered ad alterum, formally and really distinct from written law (lex), which is an ordinance of reason for the common good (deductively verified via bridge_ip_0302_iustitia_legalis_bonum_commune) serving as aliqualis ratio iuris."
-/
theorem thm_II_II_q57_a1 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    (M.lexHumana.estOrdinatioRationis ∧ M.lexHumana.adBonumCommune ∧
     M.lexHumana.aCuraCommunitatis ∧ M.lexHumana.promulgatio) ∧
    (∃ r l : U, r ≠ l ∧ M.estResExternaIusta r ∧ M.estExemplarLegisScriptae l ∧
      M.relatioIurisLegis.ipsaResIusta r ∧
      M.relatioIurisLegis.estAlteritas r ∧
      ¬ M.relatioIurisLegis.ipsaResIusta l ∧
      M.relatioIurisLegis.ratioIuris M.lexHumana r ∧
      ¬ M.distIusEtLex.idemRe l r ∧
      M.distIusEtLex.differensRatione l r) ∧
    disputatio_q57_a1 M := by
  have hIP2 := hB.1.2.1
  have hLex := hB.2.1.2.2.1
  have hBr := bridge_ip_0302_iustitia_legalis_bonum_commune M.ip M.lexHumana hIP2 (fun _ => hLex)
  rcases hB.2.1.2.2.2.1 with ⟨r, l, hRes, hExL, _, _, hIpsa, hAlt, hNotIpsaL, hRat, hNId, hDiff⟩
  have hNe : r ≠ l := fun hEq => hNotIpsaL (hEq ▸ hIpsa)
  exact ⟨hBr, ⟨r, l, hNe, hRes, hExL, hIpsa, hAlt, hNotIpsaL, hRat, hNId, hDiff⟩,
    hB.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IusNaturale", "IusPositivum", "Natura", "Conveniens"]
@english_summary "Right is fittingly (conveniens, implying possibile in OrdoModalis) divided into natural right (ex natura rei absoluta, underived) and positive right (ex condicto, determinatio), separated across SpeciesIuris alongside bridge_ip_0301_ius_gentium_et_naturale."
-/
theorem thm_II_II_q57_a2 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens
      (M.origoCommensurationis .iusNaturale = .exNaturaReiAbsoluta ∧
       M.origoCommensurationis .iusPositivum = .exCondictoPrivatoVelPublico) ∧
    M.ordoModalis.possibile
      (M.origoCommensurationis .iusNaturale = .exNaturaReiAbsoluta ∧
       M.origoCommensurationis .iusPositivum = .exCondictoPrivatoVelPublico) ∧
    M.origoCommensurationis .iusNaturale ≠ M.origoCommensurationis .iusPositivum ∧
    M.derivatioExLegeNaturali .iusNaturale = none ∧
    M.derivatioExLegeNaturali .iusPositivum = some .determinatio ∧
    M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusNaturale) ≠
      M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusPositivum) ∧
    M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusGentium) ≠ .iusPositivum ∧
    disputatio_q57_a2 M := by
  have hQ57 := hB.2.1
  have hEx := hQ57.2.2.2.2.2.1
  have hConv := hQ57.2.2.2.2.2.2.1
  have hPoss := M.ordoModalis.conv_impl_poss _ hConv
  have hONat := hQ57.2.2.2.2.2.2.2.1
  have hOPos := hQ57.2.2.2.2.2.2.2.2.1
  have hDNat := hQ57.2.2.2.2.2.2.2.2.2.1
  have hDPos := hQ57.2.2.2.2.2.2.2.2.2.2.1
  have hBr := bridge_ip_0301_ius_gentium_et_naturale
    M.ip M.relatioIurisLegis (M.exemplarSpecieiIuris .iusGentium)
    hB.1.1 (fun _ => hEx .iusGentium)
  have hONe : M.origoCommensurationis .iusNaturale ≠ M.origoCommensurationis .iusPositivum := by
    rw [hONat, hOPos]; decide
  have hSpNe : M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusNaturale) ≠
      M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusPositivum) := by
    rw [(hEx .iusNaturale).2, (hEx .iusPositivum).2]; decide
  exact ⟨hConv, hPoss, hONe, hDNat, hDPos, hSpNe, hBr.2.2, hB.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusNaturale", "IusPositivum", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Ius gentium is deductively separated from strict animal-common ius naturale and from ius positivum via bridge_ip_0301_ius_gentium_et_naturale and distinguo_simpliciter_secundumQuid, standing as rational conclusion (conclusioExPrincipiis) proper to rational persons."
-/
theorem thm_II_II_q57_a3 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.relatioIurisLegis.ipsaResIusta (M.exemplarSpecieiIuris .iusGentium) ∧
    M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusGentium) ≠ .iusNaturale ∧
    M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusGentium) ≠ .iusPositivum ∧
    M.origoCommensurationis .iusGentium = .exRationeNaturaliConsequenti ∧
    M.derivatioExLegeNaturali .iusGentium = some .conclusioExPrincipiis ∧
    M.competitNaturaeAnimali .iusNaturale = true ∧
    M.competitNaturaeAnimali .iusGentium = false ∧
    (¬ M.qualIusNaturale.simpliciter .iusGentium ∧
     M.qualIusNaturale.secundumQuid .exRationeNaturaliInterGentes .iusGentium) ∧
    disputatio_q57_a3 M := by
  have hQ57 := hB.2.1
  have hBr := bridge_ip_0301_ius_gentium_et_naturale
    M.ip M.relatioIurisLegis (M.exemplarSpecieiIuris .iusGentium)
    hB.1.1 (fun _ => hQ57.2.2.2.2.2.1 .iusGentium)
  have hRest := hQ57.2.2.2.2.2.2.2.2.2.2.2
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualIusNaturale .iusGentium .exRationeNaturaliInterGentes
    hRest.2.2.2.2.2.2.1 hRest.2.2.2.2.2.2.2.2.1
  exact ⟨hBr.1, hBr.2.1, hBr.2.2, hRest.1, hRest.2.1, hRest.2.2.1, hRest.2.2.2.1, hDist,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPaternum", "IusDominativum", "Ius", "Simpliciter", "SecundumQuid"]
@english_summary "Paternal right and dominative right are relational secundum quid domestic species distinct from civic right ad alterum simpliciter (verified via distinguo_simpliciter_secundumQuid and bridge_ip_0301_ius_gentium_et_naturale) without relying on PhysicalCosmology."
-/
theorem thm_II_II_q57_a4 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.qualIusPoliticum.simpliciter .alteritasSimpliciter ∧
    (¬ M.qualIusPoliticum.simpliciter .alteritasDomesticaPaterna ∧
     M.qualIusPoliticum.secundumQuid .secundumSubiectionemPaternam .alteritasDomesticaPaterna) ∧
    (¬ M.qualIusPoliticum.simpliciter .alteritasDominativa ∧
     M.qualIusPoliticum.secundumQuid .secundumDominiumHerile .alteritasDominativa) ∧
    (∃ pater filius : U, pater ≠ filius ∧ M.estSubditusDomesticus pater filius .iusPaternum ∧
      M.relatioAlteritatis pater filius ≠ .alteritasSimpliciter) ∧
    (∃ dominus servus : U, dominus ≠ servus ∧ M.estSubditusDomesticus dominus servus .iusDominativum ∧
      M.relatioAlteritatis dominus servus ≠ .alteritasSimpliciter) ∧
    M.relatioIurisLegis.species (M.exemplarSpecieiIuris .iusGentium) ≠ .iusNaturale ∧
    disputatio_q57_a4 M := by
  have hQ57 := hB.2.1
  have hBr := bridge_ip_0301_ius_gentium_et_naturale
    M.ip M.relatioIurisLegis (M.exemplarSpecieiIuris .iusGentium)
    hB.1.1 (fun _ => hQ57.2.2.2.2.2.1 .iusGentium)
  have hTail := hQ57.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  rcases hTail with ⟨hSimp, hNSP, hNSD, hSQP, hSQD, ⟨p, f, hpf, hSubP, hRelP⟩, ⟨d, s, hds, hSubD, hRelD⟩⟩
  have hDP := distinguo_simpliciter_secundumQuid M.qualIusPoliticum .alteritasDomesticaPaterna .secundumSubiectionemPaternam hNSP hSQP
  have hDD := distinguo_simpliciter_secundumQuid M.qualIusPoliticum .alteritasDominativa .secundumDominiumHerile hNSD hSQD
  refine ⟨hSimp, hDP, hDD, ⟨p, f, hpf, hSubP, ?_⟩, ⟨d, s, hds, hSubD, ?_⟩, hBr.2.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  · rw [hRelP]; decide
  · rw [hRelD]; decide

/--
@provenance st_id="II-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Habitus", "Voluntas", "Conveniens", "SecundumQuid"]
@english_summary "Justice is fittingly defined as the perpetual and constant will rendering to each his right, designating a HabitusCorridorSpec in the will observing mediumRei (deductively verified via bridge_ip_0305_medium_rei_et_voluntas and ActionCorridor.virtus_imperfecta_non_est_perfecta)."
-/
theorem thm_II_II_q58_a1 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens
      (∀ x : U, M.estPersonaRationalis x →
        (M.habitusVirtutis .iustitiaParticularis x).facultas = .voluntas ∧
        (M.habitusVirtutis .iustitiaParticularis x).medium = .mediumRei) ∧
    M.qualVirtusIustitiae.secundumQuid .secundumHabitumInVoluntate .iustitiaParticularis ∧
    (∃ pInf pAcq : U, pInf ≠ pAcq ∧
      estVirtusPerfectaSimpliciter (M.habitusVirtutis .iustitiaParticularis pInf) ∧
      estVirtusImperfectaSecundumQuid (M.habitusVirtutis .iustitiaParticularis pAcq) ∧
      ¬ estVirtusPerfectaSimpliciter (M.habitusVirtutis .iustitiaParticularis pAcq) ∧
      (M.habitusVirtutis .iustitiaParticularis pInf).medium ≠ .mediumRationis) ∧
    disputatio_q58_a1 M := by
  have hQ58 := hB.2.2.1
  rcases hQ58.2.2.2.1 with ⟨pInf, pAcq, hRInf, _, hPerf, hImp⟩
  have hNotPerf := virtus_imperfecta_non_est_perfecta _ hImp
  have hNe : pInf ≠ pAcq := fun hEq => hNotPerf (hEq ▸ hPerf)
  have hMedInf := (hQ58.2.2.1 pInf hRInf).2.2.2.2.2.1
  have hBr := bridge_ip_0305_medium_rei_et_voluntas
    M.ip (M.habitusVirtutis .iustitiaParticularis pInf).medium .actusHumanus
    hB.1.2.2.2.2 (fun _ => ⟨hMedInf, rfl⟩)
  exact ⟨hQ58.1, hQ58.2.1, ⟨pInf, pAcq, hNe, hPerf, hImp, hNotPerf, hBr.1⟩,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "SecundumQuid", "Ius"]
@english_summary "Justice properly speaking is always ad alterum between distinct rational persons; reflexive intra-agent relation is alteritasMetaphoricaIntraSe and holds only secundum quid (distinguo_simpliciter_secundumQuid)."
-/
theorem thm_II_II_q58_a2 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    (∃ p1 p2 : U, p1 ≠ p2 ∧ M.relatioAlteritatis p1 p2 = .alteritasSimpliciter ∧
      M.relatioAlteritatis p1 p1 = .alteritasMetaphoricaIntraSe ∧
      M.relatioAlteritatis p1 p2 ≠ M.relatioAlteritatis p1 p1) ∧
    M.qualIustitiaAdAlterum.simpliciter .alteritasSimpliciter ∧
    (¬ M.qualIustitiaAdAlterum.simpliciter .alteritasMetaphoricaIntraSe ∧
     M.qualIustitiaAdAlterum.secundumQuid .metaphoriceInterPotentiasAnimae .alteritasMetaphoricaIntraSe) ∧
    disputatio_q58_a2 M := by
  rcases hB.2.1.1 with ⟨p1, p2, hNe, _, _, _, _, hAlt⟩
  have hQ58 := hB.2.2.1
  have hRefl := hQ58.2.2.2.2.1 p1
  have hSimp := hQ58.2.2.2.2.2.1
  have hNS := hQ58.2.2.2.2.2.2.1
  have hSQ := hQ58.2.2.2.2.2.2.2.1
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualIustitiaAdAlterum .alteritasMetaphoricaIntraSe .metaphoriceInterPotentiasAnimae hNS hSQ
  have hRelNe : M.relatioAlteritatis p1 p2 ≠ M.relatioAlteritatis p1 p1 := by
    rw [hAlt, hRefl]; decide
  exact ⟨⟨p1, p2, hNe, hAlt, hRefl, hRelNe⟩, hSimp, hDist,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "ActusHumanus", "Habitus"]
@english_summary "Justice is a moral virtue rectifying deliberate human acts (actusHumanus ≠ actusHominis via bridge_ip_0305_medium_rei_et_voluntas) into estActusBonusSimpliciter while condemning unjust usurpation via ActionCorridor.malum_ex_obiecto_non_excusatur_fine."
-/
theorem thm_II_II_q58_a3 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    (∃ a b : U, a ≠ b ∧ M.estPersonaRationalis a ∧ M.estPersonaRationalis b ∧
      estActusBonusSimpliciter (M.actusIustitiae .reddereDebitumAlteriCivi a b) ∧
      (M.actusIustitiae .reddereDebitumAlteriCivi a b).genus ≠ .actusHominis ∧
      estActusMalusSimpliciter (M.actusIustitiae .usurpatioReiAlienaeContraIus a b) ∧
      ¬ estActusBonusSimpliciter (M.actusIustitiae .usurpatioReiAlienaeContraIus a b)) ∧
    disputatio_q58_a3 M := by
  rcases hB.2.1.1 with ⟨a, b, hNe, hRa, hRb, _⟩
  have hQ58 := hB.2.2.1
  have hAct := hQ58.2.2.2.2.2.2.2.2.1 a b hRa hRb hNe
  have hMed := (hQ58.2.2.1 a hRa).2.2.2.2.2.1
  have hBr := bridge_ip_0305_medium_rei_et_voluntas
    M.ip (M.habitusVirtutis .iustitiaParticularis a).medium
    (M.actusIustitiae .reddereDebitumAlteriCivi a b).genus
    hB.1.2.2.2.2 (fun _ => ⟨hMed, hAct.2.2.2.1.1⟩)
  have hMal := malum_ex_obiecto_non_excusatur_fine
    (M.actusIustitiae .usurpatioReiAlienaeContraIus a b) hAct.2.2.2.2.2.2.1 hAct.2.2.2.2.2.2.2
  exact ⟨⟨a, b, hNe, hRa, hRb, hAct.2.2.2.1, hBr.2, hMal.1, hMal.2⟩,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntas", "Virtus"]
@english_summary "Justice resides strictly in the rational appetite (voluntas) as its subject, distinct from intellect and the irascible/concupiscible appetites of fortitude and temperance (IP-303 & bridge_ip_0305_medium_rei_et_voluntas)."
-/
theorem thm_II_II_q58_a4 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.ip.ip_303_faculty_psychology_will_rectification ∧
    (∀ x : U, M.estPersonaRationalis x →
      (M.habitusVirtutis .iustitiaParticularis x).facultas = .voluntas ∧
      (M.habitusVirtutis .iustitiaLegalis x).facultas = .voluntas ∧
      (M.habitusVirtutis .iustitiaParticularis x).facultas ≠ .intellectus ∧
      (M.habitusVirtutis .iustitiaParticularis x).facultas ≠
        (M.habitusVirtutis .fortitudoCircaTimores x).facultas ∧
      (M.habitusVirtutis .iustitiaParticularis x).facultas ≠
        (M.habitusVirtutis .temperantiaCircaConcupiscentias x).facultas ∧
      (M.habitusVirtutis .iustitiaParticularis x).medium ≠ .mediumRationis) ∧
    disputatio_q58_a4 M := by
  have hHab := hB.2.2.1.2.2.1
  refine ⟨hB.1.2.2.1, ?_, hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hx := hHab x hRx
  have hBr := bridge_ip_0305_medium_rei_et_voluntas
    M.ip (M.habitusVirtutis .iustitiaParticularis x).medium .actusHumanus
    hB.1.2.2.2.2 (fun _ => ⟨hx.2.2.2.2.2.1, rfl⟩)
  refine ⟨hx.2.2.2.2.1, hx.2.1, ?_, ?_, ?_, hBr.1⟩
  · rw [hx.2.2.2.2.1]; decide
  · rw [hx.2.2.2.2.1, hx.2.2.2.2.2.2.1]; decide
  · rw [hx.2.2.2.2.1, hx.2.2.2.2.2.2.2.2.1]; decide

/--
@provenance st_id="II-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Imperium", "Virtus"]
@english_summary "Legal justice is a general virtue directing the acts of all moral virtues toward the common good by command, aligned with estLexVera.adBonumCommune via bridge_ip_0302_iustitia_legalis_bonum_commune."
-/
theorem thm_II_II_q58_a5 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.lexHumana.adBonumCommune ∧
    M.ordinatAdBonum .iustitiaLegalisGeneralis = .bonumCommuneCivitatis ∧
    M.imperatActumVirtutis .iustitiaLegalisGeneralis .iustitiaParticularis = true ∧
    M.imperatActumVirtutis .iustitiaLegalisGeneralis .fortitudoCircaTimores = true ∧
    M.imperatActumVirtutis .iustitiaLegalisGeneralis .temperantiaCircaConcupiscentias = true ∧
    disputatio_q58_a5 M := by
  have hBr := bridge_ip_0302_iustitia_legalis_bonum_commune
    M.ip M.lexHumana hB.1.2.1 (fun _ => hB.2.1.2.2.1)
  have hOrd := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2
  exact ⟨hBr.2.1, hOrd.1, hOrd.2.2.1, hOrd.2.2.2.1, hOrd.2.2.2.2.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaLegalis", "Essentia", "Imperium", "IdemRe", "DifferensRatione"]
@english_summary "Landmark II-II.q58.a6: Legal justice is general per virtutem sive imperium (never per praedicationem), coinciding idemRe in substance with general virtue while differing ratione (differensRatione), and remaining distinct in subject/essence from passions virtues (IP-304 & bridge_ip_0302_iustitia_legalis_bonum_commune)."
-/
theorem thm_II_II_q58_a6 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.ip.ip_304_causal_vs_predicative_generality ∧
    M.lexHumana.adBonumCommune ∧
    M.modusGeneralitatis .iustitiaLegalisGeneralis = some .perVirtutemSiveImperium ∧
    M.modusGeneralitatis .iustitiaLegalisGeneralis ≠ some .perPraedicationem ∧
    M.qualVirtusIustitiae.secundumQuid .perVirtutemSiveImperiumAdBonumCommune .iustitiaLegalis ∧
    ¬ M.qualVirtusIustitiae.secundumQuid .perEssentiamUnivocamOmniVirtuti .iustitiaLegalis ∧
    M.distVirtutum.idemRe .iustitiaLegalis .virtusGeneralisAdBonumCommune ∧
    M.distVirtutum.differensRatione .iustitiaLegalis .virtusGeneralisAdBonumCommune ∧
    ¬ M.distVirtutum.idemRe .iustitiaLegalis .temperantiaCircaConcupiscentias ∧
    M.distVirtutum.differensRatione .iustitiaLegalis .temperantiaCircaConcupiscentias ∧
    disputatio_q58_a6 M := by
  have hBr := bridge_ip_0302_iustitia_legalis_bonum_commune
    M.ip M.lexHumana hB.1.2.1 (fun _ => hB.2.1.2.2.1)
  have hGen := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have hModNe : M.modusGeneralitatis .iustitiaLegalisGeneralis ≠ some .perPraedicationem := by
    rw [hGen.1]; decide
  exact ⟨hB.1.2.2.2.1, hBr.2.1, hGen.1, hModNe, hGen.2.2.1, hGen.2.2.2.1,
    hGen.2.2.2.2.1, hGen.2.2.2.2.2.1, hGen.2.2.2.2.2.2.1, hGen.2.2.2.2.2.2.2.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaParticularis", "IustitiaLegalis", "BonumCommune"]
@english_summary "Besides general legal justice ordering man to the common good (bridge_ip_0302_iustitia_legalis_bonum_commune), there exists a distinct particular justice ordering man immediately to the singular good of another person without universal command over passion virtues."
-/
theorem thm_II_II_q58_a7 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.lexHumana.adBonumCommune ∧
    M.ordinatAdBonum .iustitiaLegalisGeneralis = .bonumCommuneCivitatis ∧
    M.ordinatAdBonum .iustitiaParticularis = .bonumSingulareAlteriusPersonae ∧
    M.ordinatAdBonum .iustitiaLegalisGeneralis ≠ M.ordinatAdBonum .iustitiaParticularis ∧
    M.modusGeneralitatis .iustitiaParticularis = none ∧
    M.imperatActumVirtutis .iustitiaParticularis .fortitudoCircaTimores = false ∧
    disputatio_q58_a7 M := by
  have hBr := bridge_ip_0302_iustitia_legalis_bonum_commune
    M.ip M.lexHumana hB.1.2.1 (fun _ => hB.2.1.2.2.1)
  have hOrd := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2
  have hONe : M.ordinatAdBonum .iustitiaLegalisGeneralis ≠ M.ordinatAdBonum .iustitiaParticularis := by
    rw [hOrd.1, hOrd.2.1]; decide
  exact ⟨hBr.2.1, hOrd.1, hOrd.2.1, hONe, hOrd.2.2.2.2.2.2.2.1, hOrd.2.2.2.2.2.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Virtus", "SecundumQuid"]
@english_summary "Particular justice has a special proper matter (operatioExterna ≠ passioInterna), qualified secundum quid quoad materiam and measuring mediumRei (bridge_ip_0305_medium_rei_et_voluntas)."
-/
theorem thm_II_II_q58_a8 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.materiaPropriaVirtutis .iustitiaParticularis = .operatioExterna ∧
    M.materiaPropriaVirtutis .iustitiaParticularis ≠ .passioInterna ∧
    M.qualVirtusIustitiae.secundumQuid .quoadMateriamSpecialemExternam .iustitiaParticularis ∧
    (∃ x : U, M.estPersonaRationalis x ∧
      (M.habitusVirtutis .iustitiaParticularis x).medium ≠ .mediumRationis) ∧
    disputatio_q58_a8 M := by
  rcases hB.2.1.1 with ⟨x, _, _, hRx, _⟩
  have hMat := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have hMed := (hB.2.2.1.2.2.1 x hRx).2.2.2.2.2.1
  have hBr := bridge_ip_0305_medium_rei_et_voluntas
    M.ip (M.habitusVirtutis .iustitiaParticularis x).medium .actusHumanus
    hB.1.2.2.2.2 (fun _ => ⟨hMed, rfl⟩)
  have hMNe : M.materiaPropriaVirtutis .iustitiaParticularis ≠ .passioInterna := by
    rw [hMat.2.1]; decide
  exact ⟨hMat.2.1, hMNe, hMat.2.2.2.2.1, ⟨x, hRx, hBr.1⟩,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntas", "Virtus"]
@english_summary "Justice is strictly about external operations in the will (operatioExterna), whereas fortitude and temperance rectify internal passions (passioInterna) in the sensitive appetites (bridge_ip_0305_medium_rei_et_voluntas)."
-/
theorem thm_II_II_q58_a9 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.materiaPropriaVirtutis .iustitiaParticularis ≠
      M.materiaPropriaVirtutis .fortitudoCircaTimores ∧
    M.materiaPropriaVirtutis .iustitiaParticularis ≠
      M.materiaPropriaVirtutis .temperantiaCircaConcupiscentias ∧
    (∀ x : U, M.estPersonaRationalis x →
      (M.habitusVirtutis .iustitiaParticularis x).facultas = .voluntas ∧
      (M.habitusVirtutis .iustitiaParticularis x).medium ≠ .mediumRationis) ∧
    disputatio_q58_a9 M := by
  have hMat := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have hHab := hB.2.2.1.2.2.1
  have hNeF : M.materiaPropriaVirtutis .iustitiaParticularis ≠
      M.materiaPropriaVirtutis .fortitudoCircaTimores := by
    rw [hMat.2.1, hMat.2.2.1]; decide
  have hNeT : M.materiaPropriaVirtutis .iustitiaParticularis ≠
      M.materiaPropriaVirtutis .temperantiaCircaConcupiscentias := by
    rw [hMat.2.1, hMat.2.2.2.1]; decide
  refine ⟨hNeF, hNeT, ?_, hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hx := hHab x hRx
  have hBr := bridge_ip_0305_medium_rei_et_voluntas
    M.ip (M.habitusVirtutis .iustitiaParticularis x).medium .actusHumanus
    hB.1.2.2.2.2 (fun _ => ⟨hx.2.2.2.2.2.1, rfl⟩)
  exact ⟨hx.2.2.2.2.1, hBr.1⟩

/--
@provenance st_id="II-II.q58.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Iustitia", "Virtus"]
@english_summary "Justice observes the objective real mean (mediumRei ≠ mediumRationis via bridge_ip_0305_medium_rei_et_voluntas), unlike fortitude and temperance (mediumRationis), while mediumRei is also a rational mean quoad rationem rectam per q58.a10 ad 1."
-/
theorem thm_II_II_q58_a10 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    (∀ x : U, M.estPersonaRationalis x →
      (M.habitusVirtutis .iustitiaParticularis x).medium = .mediumRei ∧
      (M.habitusVirtutis .fortitudoCircaTimores x).medium = .mediumRationis ∧
      (M.habitusVirtutis .temperantiaCircaConcupiscentias x).medium = .mediumRationis ∧
      (M.habitusVirtutis .iustitiaParticularis x).medium ≠
        (M.habitusVirtutis .temperantiaCircaConcupiscentias x).medium) ∧
    M.qualVirtusIustitiae.secundumQuid .quoadRationemRectamCommensurantem .iustitiaParticularis ∧
    disputatio_q58_a10 M := by
  have hHab := hB.2.2.1.2.2.1
  have hMat := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  refine ⟨?_, hMat.2.2.2.2.2.1, hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hx := hHab x hRx
  have hMedI := hx.2.2.2.2.2.1
  have hMedF := hx.2.2.2.2.2.2.2.1
  have hMedT := hx.2.2.2.2.2.2.2.2.2
  have hBr := bridge_ip_0305_medium_rei_et_voluntas
    M.ip (M.habitusVirtutis .iustitiaParticularis x).medium .actusHumanus
    hB.1.2.2.2.2 (fun _ => ⟨hMedI, rfl⟩)
  refine ⟨hMedI, hMedF, hMedT, ?_⟩
  rw [hMedT]
  exact hBr.1

/--
@provenance st_id="II-II.q58.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "MediumRei"]
@english_summary "The proper act of justice is the ternary external act reddereUnicuiqueSuum between distinct rational persons over a commensurable external just thing according to mediumRei (bridge_ip_0305_medium_rei_et_voluntas)."
-/
theorem thm_II_II_q58_a11 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    (∃ a b r : U, M.reddereUnicuiqueSuum a b r ∧
      a ≠ b ∧ M.estPersonaRationalis a ∧ M.estPersonaRationalis b ∧ M.estResExternaIusta r ∧
      M.relatioAlteritatis a b = .alteritasSimpliciter ∧
      estActusBonusSimpliciter (M.actusIustitiae .reddereDebitumAlteriCivi a b) ∧
      (M.actusIustitiae .reddereDebitumAlteriCivi a b).genus ≠ .actusHominis) ∧
    disputatio_q58_a11 M := by
  have hQ58 := hB.2.2.1
  rcases hQ58.2.2.2.2.2.2.2.2.2.1 with ⟨a, b, r, hRed⟩
  have hProps := hQ58.2.2.2.2.2.2.2.2.2.2.1 a b r hRed
  have hAct := hQ58.2.2.2.2.2.2.2.2.1 a b hProps.2.1 hProps.2.2.1 hProps.1
  have hMed := (hQ58.2.2.1 a hProps.2.1).2.2.2.2.2.1
  have hBr := bridge_ip_0305_medium_rei_et_voluntas
    M.ip (M.habitusVirtutis .iustitiaParticularis a).medium
    (M.actusIustitiae .reddereDebitumAlteriCivi a b).genus
    hB.1.2.2.2.2 (fun _ => ⟨hMed, hAct.2.2.2.1.1⟩)
  exact ⟨⟨a, b, r, hRed, hProps.1, hProps.2.1, hProps.2.2.1, hProps.2.2.2.1, hProps.2.2.2.2,
    hAct.2.2.2.1, hBr.2⟩, hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "BonumCommune", "Virtus", "Voluntas"]
@english_summary "Justice excels all other moral virtues: legal justice by ordering to the common good (bridge_ip_0302_iustitia_legalis_bonum_commune), and particular justice by residing in the rational will above fortitude and temperance in the sensitive appetites."
-/
theorem thm_II_II_q58_a12 {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.lexHumana.adBonumCommune ∧
    M.gradusExcellentiaeVirtutis .iustitiaLegalis > M.gradusExcellentiaeVirtutis .iustitiaParticularis ∧
    M.gradusExcellentiaeVirtutis .iustitiaParticularis > M.gradusExcellentiaeVirtutis .fortitudoCircaTimores ∧
    M.gradusExcellentiaeVirtutis .iustitiaLegalis > M.gradusExcellentiaeVirtutis .temperantiaCircaConcupiscentias ∧
    disputatio_q58_a12 M := by
  have hBr := bridge_ip_0302_iustitia_legalis_bonum_commune
    M.ip M.lexHumana hB.1.2.1 (fun _ => hB.2.1.2.2.1)
  have hTail := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have hTrans : M.gradusExcellentiaeVirtutis .iustitiaLegalis >
      M.gradusExcellentiaeVirtutis .temperantiaCircaConcupiscentias :=
    Nat.lt_trans hTail.2.2 (Nat.lt_trans hTail.2.1 hTail.1)
  exact ⟨hBr.2.1, hTail.1, hTail.2.1, hTrans,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-! ### Landmark Non-Bijective *Disputatio* & Physics-Invariance Theorems -/

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "Iustitia", "IustitiaLegalis", "Imperium", "IdemRe", "DifferensRatione"]
@english_summary "Certifies all 4 non-bijective Disputatio landmarks (q57.a3, q58.a2, merged-reply q58.a6 RES_1 -> OBJ_1 & OBJ_2, q58.a11), explicit Option = none negative guards, and the 0-SedContra structure of q58.a1."
-/
theorem disputatio_all_non_bijective_landmarks {U : Type}
    (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus .q57_a3 = true ∧
    M.estArticulusNonBijectivus .q58_a2 = true ∧
    M.estArticulusNonBijectivus .q58_a6 = true ∧
    M.estArticulusNonBijectivus .q58_a11 = true ∧
    M.disputatioEdge .q58_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q58_a6 1 2 = some .refutedPremise ∧
    M.disputatioEdge .q58_a6 2 2 = none ∧
    M.disputatioEdge .q57_a3 1 1 = none ∧
    M.numSedContra .q58_a1 = 0 ∧
    M.numObiectiones .q58_a1 = 6 := by
  have hD := hB.2.2.2
  exact ⟨hD.2.2.2.2.2.1 .q57_a3, hD.2.2.2.2.2.1 .q58_a2,
    hD.2.2.2.2.2.1 .q58_a6, hD.2.2.2.2.2.1 .q58_a11,
    hD.2.2.2.2.2.2.1 .q58_a6 1 1, hD.2.2.2.2.2.2.1 .q58_a6 1 2,
    hD.2.2.2.2.2.2.1 .q58_a6 2 2, hD.2.2.2.2.2.2.1 .q57_a3 1 1,
    hD.2.2.1 .q58_a1, hD.2.1 .q58_a1⟩

/--
@provenance st_id="II-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPaternum", "IusDominativum", "Iustitia"]
@english_summary "Physics-invariance witness certifying that PhysicalCosmology substrate IP-PHYS-301 is cleanly isolated and refuted under ModernDetachedCosmology without affecting any theorem of RespondeoBody."
-/
theorem respondeoBody_physics_invariant {U : Type}
    (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    M.qualIusPoliticum.simpliciter .alteritasSimpliciter ∧
    (∀ P : @PhysicalCosmologyPremisesII_II_Q57_Q58 ModernDetachedCosmology,
      ¬ @PhysicalCosmologyPremisesII_II_Q57_Q58.ip_phys_301_household_polis_material_substrate
          ModernDetachedCosmology P) :=
  ⟨(thm_II_II_q57_a4 M hB).1, ip_phys_301_refuted_under_modern_cosmology⟩

end FormalSumma.Adjudicated.II_II_Q57_Q58
