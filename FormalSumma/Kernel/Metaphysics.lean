import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions

/-!
@provenance st_id="I.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["GradusEntis", "ActusPurus", "Substantia", "Accidens", "AptitudoAdSubiectum", "InhaerentiaActualis", "MateriaPrima", "FormaSubstantialis", "CausaEfficiens"]
@english_summary "Core Prima Pars ontology accommodating Eucharistic accidents sustained sine subiecto via AptitudoAdSubiectum (ST I q.3 a.5 & ST III q.77 a.1 ad 2)."
-/
namespace FormalSumma.Kernel

/-- Metaphysical grade accommodating Eucharistic accidents sustained *divinitus sine subiecto*. -/
inductive GradusEntis where
  | actusPurusDeus
  | substantiaSeparataAngelus
  | substantiaCompositaRationalis
  | substantiaCorporeaBruta
  | accidensInhaerens
  | speciesSacramentalisSineSubiecto
  deriving DecidableEq, Repr

/-- Core `Ens` interface separating pure act (`ActusPurus`), substance, and accident by *aptitude* for a subject. -/
structure OntologiaPrima (U : Type) where
  gradus               : U → GradusEntis
  esseIdemCumEssentia  : U → Prop
  habetPotentiamPass   : U → Prop
  materiaPrima         : U → Prop
  formaSubstantialis   : U → Prop
  aptitudoAdSubiectum  : U → Prop
  inhaerentiaActualis  : U → Prop
  actusPurus_simplicitas :
    ∀ x, gradus x = GradusEntis.actusPurusDeus →
      esseIdemCumEssentia x ∧ ¬ habetPotentiamPass x ∧ ¬ materiaPrima x
  accidens_aptitudo :
    ∀ x, (gradus x = GradusEntis.accidensInhaerens ∨ gradus x = GradusEntis.speciesSacramentalisSineSubiecto) →
      aptitudoAdSubiectum x
  inhaerens_actualis :
    ∀ x, gradus x = GradusEntis.accidensInhaerens → inhaerentiaActualis x
  species_sine_subiecto :
    ∀ x, gradus x = GradusEntis.speciesSacramentalisSineSubiecto → ¬ inhaerentiaActualis x

/-- Compatibility theorem: an accident sustained *sine subiecto* still retains `aptitudoAdSubiectum`. -/
theorem species_retinet_aptitudinem {U : Type} (O : OntologiaPrima U) (x : U)
    (hx : O.gradus x = GradusEntis.speciesSacramentalisSineSubiecto) :
    O.aptitudoAdSubiectum x ∧ ¬ O.inhaerentiaActualis x :=
  ⟨O.accidens_aptitudo x (Or.inr hx), O.species_sine_subiecto x hx⟩

/-- Pure actuality (`ActusPurus`) excludes passive potency and prime matter (`ST I, q. 3, a. 1-2, 4`). -/
theorem actusPurus_excludit_compositionem {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  O.actusPurus_simplicitas g hg

end FormalSumma.Kernel
