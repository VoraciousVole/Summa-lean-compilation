import FormalSumma.Kernel.Distinctions

/-!
@provenance st_id="I.q29.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "RelatioRealis", "RelatioSubsistens", "RelatioOppositionis", "EssentiaDivina", "PersonaDivina"]
@english_summary "Trinitarian kernel encoding immanent processions, four real relations, and three subsistent Persons opposed by relation of origin."
-/
namespace FormalSumma.Kernel

/-- The three Divine Persons as subsistent relations of origin (`ST I, qq. 27–29`). -/
inductive PersonaDivina where
  | pater
  | filius
  | spiritusSanctus
  deriving DecidableEq, Repr

/-- The four real relations in God (`ST I, q. 28, a. 4`). -/
inductive RelatioRealis where
  | paternitas
  | filiatio
  | spiratioActiva
  | spiratioPassiva
  deriving DecidableEq, Repr

/-- Relative opposition of origin: distinguishes the three Persons while preserving numerical identity of `EssentiaDivina`. -/
def relatioOppositionis : RelatioRealis → RelatioRealis → Bool
  | .paternitas, .filiatio => true
  | .filiatio, .paternitas => true
  | .spiratioActiva, .spiratioPassiva => true
  | .spiratioPassiva, .spiratioActiva => true
  | _, _ => false

structure SystemaTrinitarium (EssentiaDivina : Type) where
  essentiaUnica        : EssentiaDivina
  essentiaPersonae     : PersonaDivina → EssentiaDivina
  idemReCumEssentia    : ∀ p : PersonaDivina, essentiaPersonae p = essentiaUnica
  relatioConstitutiva  : PersonaDivina → RelatioRealis
  distinctioOppositione :
    ∀ p q : PersonaDivina, p ≠ q →
      relatioConstitutiva p ≠ relatioConstitutiva q

theorem filiatio_opponitur_paternitati :
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true := rfl

end FormalSumma.Kernel
