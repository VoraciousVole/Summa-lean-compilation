import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q09_Q12_DeDeoUno

/-!
@provenance st_id="I.q9.a1" locus="objectio" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Motus", "Aeternitas", "Tempus", "Unum", "EssentiaDivina", "LumenGloria", "QuoIntelligitur"]
@english_summary "Counterfeit-satisfiable adversarial mutant suite for ST I, qq. 9-12 (I_Q09_Q12_DeDeoUno). Formalizes 3 objection mutants (OBJ_*) and 3 historical counter-position mutants (MUT_*), proving for EVERY mutant both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody (zero sorry/axiom/native_decide)."
-/

namespace FormalSumma.Mutants.I_Q09_Q12_DeDeoUnoMutants

open FormalSumma.Kernel
open FormalSumma.Adjudicated.I_Q09_Q12_DeDeoUno

/-! ## Objection Mutants (`OBJ_*`) -/

/--
@provenance st_id="I.q9.a1" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Motus"]
@english_summary "Objection mutant claiming that God is moved or mutable in some respect."
-/
def OBJ_DeusAliquoModoMovetur (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  M.moveturAliquoModo M.deus

theorem OBJ_DeusAliquoModoMovetur_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DeusAliquoModoMovetur M := by
  intro M hB hMut
  exact (thm_I_q9_a1 M hB).2.1 hMut

theorem OBJ_DeusAliquoModoMovetur_counterfeit_sat :
    ∃ M_counter, OBJ_DeusAliquoModoMovetur M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q09_Q12_DeDeoUnoState := { M₀ with moveturAliquoModo := fun _ => True }
  exact ⟨M_counter, trivial, fun hB => (thm_I_q9_a1 M_counter hB).2.1 trivial⟩

/--
@provenance st_id="I.q10.a4" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["Aeternitas", "Tempus"]
@english_summary "Objection mutant denying that eternity differs essentially from time."
-/
def OBJ_AeternitasNonDiffertATempore (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  ¬ M.aeternitasDiffertATempore

theorem OBJ_AeternitasNonDiffertATempore_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_AeternitasNonDiffertATempore M := by
  intro M hB hMut
  exact hMut (thm_I_q10_a4 M hB).1

theorem OBJ_AeternitasNonDiffertATempore_counterfeit_sat :
    ∃ M_counter, OBJ_AeternitasNonDiffertATempore M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q09_Q12_DeDeoUnoState := { M₀ with aeternitasDiffertATempore := False }
  exact ⟨M_counter, id, fun hB => (thm_I_q10_a4 M_counter hB).1⟩

/--
@provenance st_id="I.q12.a4" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "Natura"]
@english_summary "Objection mutant claiming a created intellect can see the divine essence by its natural power alone."
-/
def OBJ_CreaturaNaturaliterVidetDeum (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  M.intellectusCreatusNaturaliterVidetDeum

theorem OBJ_CreaturaNaturaliterVidetDeum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_CreaturaNaturaliterVidetDeum M := by
  intro M hB hMut
  exact (thm_I_q12_a4 M hB).1 hMut

theorem OBJ_CreaturaNaturaliterVidetDeum_counterfeit_sat :
    ∃ M_counter, OBJ_CreaturaNaturaliterVidetDeum M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q09_Q12_DeDeoUnoState :=
    { M₀ with intellectusCreatusNaturaliterVidetDeum := True }
  exact ⟨M_counter, trivial, fun hB => (thm_I_q12_a4 M_counter hB).1 trivial⟩

/-! ## Historical Counter-Position Mutants (`MUT_*`) -/

/--
@provenance st_id="I.q11.a3" locus="respondeo" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["Unum", "SimplicitasDivina"]
@english_summary "Historical counter-position mutant (Polytheism / Dualism): denies God is uniquely one and affirms multiple gods are possible."
-/
def MUT_PolytheismPluresDii (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  ¬ M.deusEstUnus ∧ M.pluresDiiPossibiles

theorem MUT_PolytheismPluresDii_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_PolytheismPluresDii M := by
  intro M hB hMut
  exact hMut.1 (thm_I_q11_a3 M hB).1

theorem MUT_PolytheismPluresDii_counterfeit_sat :
    ∃ M_counter, MUT_PolytheismPluresDii M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q09_Q12_DeDeoUnoState :=
    { M₀ with deusEstUnus := False, pluresDiiPossibiles := True }
  exact ⟨M_counter, ⟨id, trivial⟩, fun hB => (thm_I_q11_a3 M_counter hB).1⟩

/--
@provenance st_id="I.q12.a2" locus="respondeo" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "QuoIntelligitur"]
@english_summary "Historical counter-position mutant (Mediated Created-Species Vision): claims the divine essence is seen through a created intelligible likeness rather than becoming the intellect's form directly."
-/
def MUT_VisioPerSpeciemCreatam (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  M.essentiaDeiVideturPerSpeciemCreatam ∧ ¬ M.essentiaDeiIpsaFitFormaIntelligibilis

theorem MUT_VisioPerSpeciemCreatam_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_VisioPerSpeciemCreatam M := by
  intro M hB hMut
  exact (thm_I_q12_a2 M hB).1 hMut.1

theorem MUT_VisioPerSpeciemCreatam_counterfeit_sat :
    ∃ M_counter, MUT_VisioPerSpeciemCreatam M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q09_Q12_DeDeoUnoState :=
    { M₀ with
      essentiaDeiVideturPerSpeciemCreatam   := True
      essentiaDeiIpsaFitFormaIntelligibilis := False }
  exact ⟨M_counter, ⟨trivial, id⟩, fun hB => (thm_I_q12_a2 M_counter hB).1 trivial⟩

/--
@provenance st_id="I.q12.a7" locus="respondeo" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "LumenGloria"]
@english_summary "Historical counter-position mutant (Eunomian Comprehension): claims a created intellect comprehends God through an infinite created light of glory."
-/
def MUT_EunomianComprehension (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  M.intellectusCreatusComprehenditDeum ∧ M.lumenGloriaInfinitumInCreatura

theorem MUT_EunomianComprehension_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_EunomianComprehension M := by
  intro M hB hMut
  exact (thm_I_q12_a7 M hB).1 hMut.1

theorem MUT_EunomianComprehension_counterfeit_sat :
    ∃ M_counter, MUT_EunomianComprehension M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q09_Q12_DeDeoUnoState :=
    { M₀ with
      intellectusCreatusComprehenditDeum := True
      lumenGloriaInfinitumInCreatura     := True }
  exact ⟨M_counter, ⟨trivial, trivial⟩, fun hB => (thm_I_q12_a7 M_counter hB).1 trivial⟩

end FormalSumma.Mutants.I_Q09_Q12_DeDeoUnoMutants
