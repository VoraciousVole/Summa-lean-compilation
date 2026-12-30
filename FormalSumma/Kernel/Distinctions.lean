/-!
@provenance st_id="I.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "AnalogiaEntis"]
@english_summary "Reusable Scholastic distinguo operators separating simpliciter/secundum quid, quoad se/quoad nos, per se/per accidens, idem re/differens ratione, and analogy of being."
-/
namespace FormalSumma.Kernel

/-- Formal Scholastic qualification: unqualified (`simpliciter`) vs. in a respect (`secundumQuid r`). -/
structure QualifiedPred (α : Type) (Respectus : Type) where
  simpliciter  : α → Prop
  secundumQuid : Respectus → α → Prop

/-- Epistemic vs. ontological self-evidence (`ST I, q. 2, a. 1`). -/
structure PerSeNotumStatus where
  quoadSe  : Prop
  quoadNos : Prop

/-- Causality mode distinguishing essential (`perSe`) from incidental (`perAccidens`). -/
inductive CausalitasModus where
  | perSe
  | perAccidens
  deriving DecidableEq, Repr

/-- Real identity vs. conceptual distinction (`idem re, differens ratione`). -/
structure DistinctioReEtRatione (α : Type) where
  idemRe          : α → α → Prop
  differensRatione : α → α → Prop

/-- Direct object (`quod intelligitur`) vs. cognitive medium (`quo intelligitur`). -/
structure CognitioMedium (Obiectum : Type) (Species : Type) where
  quodIntelligitur : Obiectum
  quoIntelligitur  : Species

/-- Modes of predication (`univocum`, `aequivocum`, `analogia entis`). -/
inductive AnalogiaEntis where
  | univocum
  | aequivocum
  | analogiaAttributionis
  | analogiaProportionalitatis
  deriving DecidableEq, Repr

/-- Standard Scholastic *distinguo*: denies `simpliciter` while conceding `secundumQuid`. -/
theorem distinguo_simpliciter_secundumQuid {α Respectus : Type}
    (P : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hNonSimp : ¬ P.simpliciter x) (hSec : P.secundumQuid r x) :
    ¬ P.simpliciter x ∧ P.secundumQuid r x :=
  ⟨hNonSimp, hSec⟩

/-- Self-evidence `quoad se` does not entail self-evidence `quoad nos` (`ST I, q. 2, a. 1`). -/
theorem perSeNotum_quoadSe_non_semper_quoadNos :
    ∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos :=
  ⟨⟨True, False⟩, trivial, id⟩

end FormalSumma.Kernel
