import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments

/-!
@provenance st_id="III.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["GradusEntis", "ActusPurus", "Substantia", "Accidens", "AptitudoAdSubiectum", "SpeciesSacramentalis", "StatusViae", "CharacterSacramentalis", "GratiaSanctificans", "Virtus"]
@english_summary "Upfront orthogonal product-state universe Ω₀ (CanonicalThomisticUniverse) preventing flat-enum drift while accommodating Eucharistic accidents sustained sine subiecto."
-/
namespace FormalSumma.Models

open FormalSumma.Kernel

/-- Stable identity for a rational agent across moral, sacramental, and eschatological transitions. -/
abbrev CanonicalPersonId := Nat

/-- Indelible sacramental characters (`ST III, q. 63, a. 5`). -/
structure SacramentalCharacters where
  baptism      : Bool
  confirmation : Bool
  orders       : Option OrdoSacramentalis
  deriving DecidableEq, Repr

/-- Orthogonal habit and grace ledger (`ST I-II, qq. 49–63, 110`). -/
structure HabitLedger where
  sanctifyingGrace : Bool
  charity          : Bool
  infusedVirtues   : Bool
  acquiredJustice  : Bool
  synderesis       : Bool
  deriving DecidableEq, Repr

/-- Orthogonal ecclesial/social bonds ledger. -/
structure BondLedger where
  matrimony   : Bool
  vows        : Bool
  jurisdiction : Bool
  deriving DecidableEq, Repr

/-- Orthogonal rational-creature state (`personId × statusViae × characters × graceAndHabits × ecclesialBonds`). -/
structure RationalAgentState where
  personId       : CanonicalPersonId
  statusViae     : StatusViae
  characters     : SacramentalCharacters
  graceAndHabits : HabitLedger
  ecclesialBonds : BondLedger
  deriving DecidableEq, Repr

/-- Identity-preserving moral/habitual action step. -/
def stepActus (s : RationalAgentState) (growJustice : Bool) (mortalSin : Bool) : RationalAgentState :=
  { s with
    graceAndHabits := { s.graceAndHabits with
      acquiredJustice  := s.graceAndHabits.acquiredJustice || growJustice
      sanctifyingGrace := if mortalSin then false else s.graceAndHabits.sanctifyingGrace
      charity          := if mortalSin then false else s.graceAndHabits.charity
    }
  }

/-- Identity-preserving grace infusion step (never erases indelible characters!). -/
def stepGratia (s : RationalAgentState) : RationalAgentState :=
  { s with
    graceAndHabits := { s.graceAndHabits with
      sanctifyingGrace := true
      charity          := true
      infusedVirtues   := true
    }
  }

/-- Identity-preserving sacramental character step (indelible; never demotes existing orders). -/
def stepSacramentum (s : RationalAgentState) (newOrd : Option OrdoSacramentalis) : RationalAgentState :=
  { s with
    characters := { s.characters with
      baptism := true
      orders  := match s.characters.orders, newOrd with
        | some existing, _ => some existing
        | none, o => o
    }
  }

/-- Identity-preserving death transition preserving indelible characters. -/
def stepMors (s : RationalAgentState) (dest : StatusViae) : RationalAgentState :=
  { s with statusViae := dest }

theorem stepActus_preserves_personId (s : RationalAgentState) (g m : Bool) :
    (stepActus s g m).personId = s.personId := rfl

theorem stepGratia_preserves_personId (s : RationalAgentState) :
    (stepGratia s).personId = s.personId := rfl

theorem stepSacramentum_preserves_personId (s : RationalAgentState) (o : Option OrdoSacramentalis) :
    (stepSacramentum s o).personId = s.personId := rfl

theorem stepMors_preserves_personId (s : RationalAgentState) (d : StatusViae) :
    (stepMors s d).personId = s.personId := rfl

/-- Mortal sin never erases an indelible sacramental character (`ST III, q. 63, a. 5`). -/
theorem stepActus_preserves_characters (s : RationalAgentState) (g m : Bool) :
    (stepActus s g m).characters = s.characters := rfl

/-- Entities populating the canonical Thomistic universe `Ω₀` across all `GradusEntis` grades.

    **Architectural Note (Closed Sum vs. Sigma-Fibered Sub-Universes):**
    In v1, `EntitasUniversi` is a finite closed inductive populating all six `GradusEntis` grades
    with non-sacramental natural/moral constructors (`corpusNaturaleLapideum`, `animalIrrationaleBrutum`,
    `habitusQualitasInhaerens`) alongside rational `homo` states and Eucharistic species (`III q. 77`).
    An alternative v2 architecture—eliminating closed-sum exhaustive-match coupling when individual
    treatises introduce domain-specific natural kinds, artifacts, or Christological/sacramental entities—is
    a **Sigma-fibered or open typeclass-projected universe** `Σ (g : GradusEntis), FibraEntis g`
    (or `[UniversusThomisticus U]` equipped with canonical grade projections and `Ω₀` embedding lenses),
    allowing local treatise fibers to extend `substantiaCorporeaBruta` or `accidensInhaerens` modularly. -/
inductive EntitasUniversi where
  | deusActusPurus
  | angelusMichael
  | homo (state : RationalAgentState)
  | corpusNaturaleLapideum
  | animalIrrationaleBrutum
  | panisSubstantia
  | albedoInhaerens
  | habitusQualitasInhaerens
  | speciesEucharisticaSineSubiecto
  deriving DecidableEq, Repr

/-- Orthogonal canonical Thomistic universe `Ω₀`. -/
structure CanonicalThomisticUniverse where
  agents       : List RationalAgentState
  eucharistia  : Bool
  dimensioSust : Bool
  deriving DecidableEq, Repr

def gradusOf : EntitasUniversi → GradusEntis
  | .deusActusPurus                  => GradusEntis.actusPurusDeus
  | .angelusMichael                  => GradusEntis.substantiaSeparataAngelus
  | .homo _                          => GradusEntis.substantiaCompositaRationalis
  | .corpusNaturaleLapideum          => GradusEntis.substantiaCorporeaBruta
  | .animalIrrationaleBrutum         => GradusEntis.substantiaCorporeaBruta
  | .panisSubstantia                 => GradusEntis.substantiaCorporeaBruta
  | .albedoInhaerens                 => GradusEntis.accidensInhaerens
  | .habitusQualitasInhaerens        => GradusEntis.accidensInhaerens
  | .speciesEucharisticaSineSubiecto => GradusEntis.speciesSacramentalisSineSubiecto

/-- Canonical `OntologiaPrima` instance unifying `Prima Pars` ontology with `ST III q. 77` species *sine subiecto*. -/
def omega0Ontologia : OntologiaPrima EntitasUniversi where
  gradus := gradusOf
  esseIdemCumEssentia := fun x => x = .deusActusPurus
  habetPotentiamPass  := fun x => x ≠ .deusActusPurus
  materiaPrima        := fun x => match x with
    | .homo _ | .corpusNaturaleLapideum | .animalIrrationaleBrutum | .panisSubstantia => True
    | _ => False
  formaSubstantialis  := fun x => match x with
    | .angelusMichael | .homo _ | .corpusNaturaleLapideum | .animalIrrationaleBrutum | .panisSubstantia => True
    | _ => False
  aptitudoAdSubiectum := fun x => match x with
    | .albedoInhaerens | .habitusQualitasInhaerens | .speciesEucharisticaSineSubiecto => True
    | _ => False
  inhaerentiaActualis := fun x => gradusOf x = GradusEntis.accidensInhaerens
  actusPurus_simplicitas := by
    intro x hx
    cases x <;> simp [gradusOf] at hx ⊢
  accidens_aptitudo := by
    intro x hx
    cases x <;> simp [gradusOf] at hx ⊢
  inhaerens_actualis := by
    intro x hx
    cases x <;> simp [gradusOf] at hx ⊢
  species_sine_subiecto := by
    intro x hx
    cases x <;> simp [gradusOf] at hx ⊢

def petrusViator : RationalAgentState :=
  { personId := 1
    statusViae := .inVia
    characters := ⟨true, true, some .presbyter⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨false, true, true⟩ }

def paulusViator : RationalAgentState :=
  { personId := 2
    statusViae := .inVia
    characters := ⟨true, false, none⟩
    graceAndHabits := ⟨false, false, false, false, true⟩
    ecclesialBonds := ⟨true, false, false⟩ }

/-- Canonical beatified/comprehensor human-nature state (`personId = 0`) for Christological and eschatological models. -/
def christusComprehensorHumanitas : RationalAgentState :=
  { personId := 0
    statusViae := .comprehensorBeatus
    characters := ⟨false, false, none⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨false, false, true⟩ }

/-- Non-collapsing canonical `OrdoModalis` over `Prop` separating absolute metaphysical necessity (`False`
    for contingent decrees) from suppositional necessity (`ex suppositione`), fittingness (`conveniens`),
    and logical possibility (`possibile`). -/
def omega0OrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

def Ω₀ : CanonicalThomisticUniverse :=
  { agents := [petrusViator, paulusViator]
    eucharistia := true
    dimensioSust := true }

/-- `@non_trivial_witness`: `Ω₀` contains distinct rational agents (`|agents| > 1`) and distinct ontological grades. -/
theorem omega0_non_trivial_agents : petrusViator ≠ paulusViator := by decide

theorem omega0_non_trivial_entitates :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  decide

theorem omega0_non_trivial_natural_entitates :
    EntitasUniversi.corpusNaturaleLapideum ≠ EntitasUniversi.animalIrrationaleBrutum ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens := by
  decide

end FormalSumma.Models
