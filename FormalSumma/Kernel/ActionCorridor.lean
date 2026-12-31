import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw

/-!
@provenance st_id="I-II.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ObiectumMorale", "FinisOperantis", "Circumstantia", "Conscientia", "Intentio", "PerSe", "PerAccidens", "Habitus", "Virtus", "VirtusAcquisita", "VirtusInfusa", "MediumRationis", "MediumRei", "LexNaturalis", "AnalogiaEntis"]
@english_summary "Shared first-order cross-treatise corridor interfaces unifying ST I-II human act psychology (qq. 6-21), habit/virtue ontology (qq. 49-63), and law (qq. 90-94) with ST II-II moral casuistry (double effect q.64.a7, just war q.40, usury q.78, lying q.110, continence q.155) without flattening into bare Prop bags."
-/
namespace FormalSumma.Kernel

/-- Moral quality classification of an object, circumstance, end, or complete human act (`ST I-II, q. 18, aa. 2-8`). -/
inductive QualitasMoralis where
  | bonum
  | indifferensInSpecie
  | malum
  deriving DecidableEq, Repr

/-- Intentional causality mode separating per-se intended objects/ends from side effects *praeter intentionem* (`ST I-II, q. 18, a. 7`; `ST II-II, q. 64, a. 7`). -/
inductive ModusIntentionis where
  | perSeIntentum
  | praeterIntentionem
  deriving DecidableEq, Repr

/-- Epistemic/moral status of practical reason's dictate (*conscientia*) in `ST I-II, q. 19, aa. 5-6`. -/
inductive StatusConscientiae where
  | recta
  | erroneaVincibilis
  | erroneaInvincibilis
  deriving DecidableEq, Repr

/-- Origin of a habit or virtue separating naturally acquired habits from divinely infused virtues (`ST I-II, q. 63, aa. 2-3`). -/
inductive OrigoHabitus where
  | acquisitusPerActus
  | infususADeo
  deriving DecidableEq, Repr

/--
Shared first-order human-act specification projecting `ST I-II, qq. 6-21` primitives directly into
`ST II-II` moral casuistry so that `I-II` theorems deductively constrain `II-II` conclusions.
-/
structure ActusCorridorSpec (Agens Obiectum Finis : Type) where
  agens              : Agens
  genus              : GenusActus
  obiectumExterius   : Obiectum
  finisOperantis     : Finis
  qualObiecti        : QualitasMoralis
  qualCircumstantiae : QualitasMoralis
  qualFinis          : QualitasMoralis
  modusEffectus      : ModusIntentionis
  conscientia        : StatusConscientiae
  sequiturConscientiam : Bool
  proportioDebita    : Bool

/-- Pseudo-Dionysian integrity rule (`ST I-II, q. 18, a. 4`): *bonum ex integra causa*. -/
def estActusBonusSimpliciter {A O F : Type} (a : ActusCorridorSpec A O F) : Prop :=
  a.genus = .actusHumanus ∧
  a.qualObiecti ≠ .malum ∧
  a.qualCircumstantiae ≠ .malum ∧
  a.qualFinis = .bonum ∧
  a.sequiturConscientiam = true ∧
  (a.conscientia = .recta ∨ a.conscientia = .erroneaInvincibilis)

/-- Pseudo-Dionysian defect rule (`ST I-II, q. 18, a. 4`; `q. 19, aa. 5-6`): *malum ex quocumque defectu*. -/
def estActusMalusSimpliciter {A O F : Type} (a : ActusCorridorSpec A O F) : Prop :=
  a.genus = .actusHumanus ∧
  (a.qualObiecti = .malum ∨
   a.qualCircumstantiae = .malum ∨
   a.qualFinis = .malum ∨
   a.sequiturConscientiam = false ∨
   a.conscientia = .erroneaVincibilis)

/--
Core first-order bridge theorem (`ST I-II, q. 18, a. 4`; `ST II-II, q. 110, a. 3`):
an intrinsically evil exterior object (`qualObiecti = .malum`) renders a deliberate human act
evil *simpliciter* even when the agent's intended end (`qualFinis`) is `.bonum`.
-/
theorem malum_ex_obiecto_non_excusatur_fine {A O F : Type} (a : ActusCorridorSpec A O F)
    (hHum : a.genus = .actusHumanus) (hObj : a.qualObiecti = .malum) :
    estActusMalusSimpliciter a ∧ ¬ estActusBonusSimpliciter a := by
  refine ⟨⟨hHum, Or.inl hObj⟩, ?_⟩
  intro hBon
  exact hBon.2.1 hObj

/--
Core first-order bridge theorem (`ST I-II, q. 19, a. 5`):
acting against conscience (`sequiturConscientiam = false`) is always evil *simpliciter*,
even when conscience is erring (`erroneaVincibilis` or `erroneaInvincibilis`).
-/
theorem contra_conscientiam_semper_malum {A O F : Type} (a : ActusCorridorSpec A O F)
    (hHum : a.genus = .actusHumanus) (hContra : a.sequiturConscientiam = false) :
    estActusMalusSimpliciter a ∧ ¬ estActusBonusSimpliciter a := by
  refine ⟨⟨hHum, Or.inr (Or.inr (Or.inr (Or.inl hContra)))⟩, ?_⟩
  intro hBon
  have hSeq := hBon.2.2.2.2.1
  rw [hContra] at hSeq
  cases hSeq

/--
Core first-order bridge theorem (`ST I-II, q. 19, a. 6`):
following a vincibly erring conscience (`erroneaVincibilis`) fails to excuse from sin,
while an invincibly erring conscience (`erroneaInvincibilis`) excuses when object/end/circumstances are upright.
-/
theorem conscientia_erronea_vincibilis_non_excusat {A O F : Type} (a : ActusCorridorSpec A O F)
    (hHum : a.genus = .actusHumanus) (hVinc : a.conscientia = .erroneaVincibilis) :
    estActusMalusSimpliciter a ∧ ¬ estActusBonusSimpliciter a := by
  refine ⟨⟨hHum, Or.inr (Or.inr (Or.inr (Or.inr hVinc)))⟩, ?_⟩
  intro hBon
  rcases hBon.2.2.2.2.2 with hR | hI
  · rw [hVinc] at hR; cases hR
  · rw [hVinc] at hI; cases hI

/--
Double-effect corridor rule (`ST I-II, q. 18, a. 7` + `ST II-II, q. 64, a. 7`):
an effect occurring *praeter intentionem* (`perAccidens` relative to the intended object of preservation)
permits a licit act iff the act itself is non-evil in object/circumstances/end AND satisfies
due proportionality (`proportioDebita = true`). Notice that `proportioDebita` is an explicit
extra-`I-II` bridge condition exposed when `I-II.q18` is pushed into `II-II.q64.a7`.
-/
def estLicitumPerDuplicemEffectum {A O F : Type} (a : ActusCorridorSpec A O F) : Prop :=
  estActusBonusSimpliciter a ∧
  a.modusEffectus = .praeterIntentionem ∧
  a.proportioDebita = true

theorem duplex_effectus_requirit_praeter_intentionem_et_proportionem {A O F : Type}
    (a : ActusCorridorSpec A O F) (hLic : estLicitumPerDuplicemEffectum a) :
    a.modusEffectus ≠ .perSeIntentum ∧
    a.proportioDebita = true ∧
    a.qualObiecti ≠ .malum := by
  refine ⟨?_, hLic.2.2, hLic.1.2.1⟩
  rw [hLic.2.1]
  decide

/--
Shared first-order habit/virtue corridor specification projecting `ST I-II, qq. 49-63`
directly into `ST II-II` virtue treatises (`Fides`, `Spes`, `Caritas`, `Prudentia`, `Iustitia`,
`Fortitudo`, `Temperantia`).
-/
structure HabitusCorridorSpec (Subiectum Facultas RatioObj : Type) where
  subiectum        : Subiectum
  facultas         : Facultas
  ratioFormalis    : RatioObj
  origo            : OrigoHabitus
  medium           : MediumVirtutis
  habetCaritatem   : Bool
  habetPrudentiam  : Bool

/-- Virtue *simpliciter* requires charity as commanding form and prudence for moral rectitude (`ST I-II, q. 65, aa. 1-2`; `ST II-II, q. 23, a. 7`). -/
def estVirtusPerfectaSimpliciter {S F R : Type} (h : HabitusCorridorSpec S F R) : Prop :=
  h.habetCaritatem = true ∧ h.habetPrudentiam = true

/-- Imperfect acquired virtue *secundum quid* can exist without charity when ordered to a genuine particular good (`ST II-II, q. 23, a. 7`). -/
def estVirtusImperfectaSecundumQuid {S F R : Type} (h : HabitusCorridorSpec S F R) : Prop :=
  h.origo = .acquisitusPerActus ∧ h.habetCaritatem = false

theorem virtus_imperfecta_non_est_perfecta {S F R : Type} (h : HabitusCorridorSpec S F R)
    (hImp : estVirtusImperfectaSecundumQuid h) :
    ¬ estVirtusPerfectaSimpliciter h := by
  intro hPerf
  have hT := hPerf.1
  rw [hImp.2] at hT
  cases hT

end FormalSumma.Kernel
