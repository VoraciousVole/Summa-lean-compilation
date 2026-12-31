import FormalSumma.Adjudicated.PrimaPars.I_Q01_Q03
import FormalSumma.Models.CanonicalUniverse

/-!
@provenance st_id="I.q1.a1" locus="objectio" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "PerSeNotum", "QuoadSe", "QuoadNos", "DemonstratioQuia", "Esse", "Essentia", "AnalogiaEntis", "ActusPurus", "CausaEfficiens"]
@english_summary "Counterfeit-satisfiable adversarial mutant suite for ST I, qq. 1-3 (I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas). Formalizes 5 objection mutants (OBJ_*) and 4 historical counter-position mutants (MUT_*), proving for EVERY mutant both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody (zero sorry/axiom/native_decide)."
-/

namespace FormalSumma.Mutants.I_Q01_Q03Mutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q01_Q03

/-! ## Objection Mutants (`OBJ_*`) -/

/--
@provenance st_id="I.q1.a1" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ratio"]
@english_summary "Objection mutant claiming philosophical disciplines suffice without revealed sacred doctrine."
-/
def OBJ_PhilosophySufficesWithoutRevelation (M : I_Q01_Q03State) : Prop :=
  ¬ M.praeterPhilosophiamNecessaria

theorem OBJ_PhilosophySufficesWithoutRevelation_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_PhilosophySufficesWithoutRevelation M := by
  intro M hB hMut
  exact hMut (thm_I_q1_a1 M hB).1

theorem OBJ_PhilosophySufficesWithoutRevelation_counterfeit_sat :
    ∃ M_counter, OBJ_PhilosophySufficesWithoutRevelation M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State := { M₀ with praeterPhilosophiamNecessaria := petrusViator = paulusViator }
  exact ⟨M_counter, omega0_non_trivial_agents, fun hB => omega0_non_trivial_agents (thm_I_q1_a1 M_counter hB).1⟩

/--
@provenance st_id="I.q2.a1" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["PerSeNotum", "QuoadNos"]
@english_summary "Objection mutant claiming the proposition 'God exists' is self-evident to us (quoad nos)."
-/
def OBJ_DeumEssePerSeNotumQuoadNos (M : I_Q01_Q03State) : Prop :=
  M.deumEssePerSeNotum.quoadNos

theorem OBJ_DeumEssePerSeNotumQuoadNos_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DeumEssePerSeNotumQuoadNos M := by
  intro M hB hMut
  exact (thm_I_q2_a1 M hB).2.1 hMut

theorem OBJ_DeumEssePerSeNotumQuoadNos_counterfeit_sat :
    ∃ M_counter, OBJ_DeumEssePerSeNotumQuoadNos M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State :=
    { M₀ with deumEssePerSeNotum := ⟨omega0Ontologia.esseIdemCumEssentia .deusActusPurus, petrusViator ≠ paulusViator⟩ }
  exact ⟨M_counter, omega0_non_trivial_agents, fun hB => (thm_I_q2_a1 M_counter hB).2.1 omega0_non_trivial_agents⟩

/--
@provenance st_id="I.q3.a4" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia"]
@english_summary "Objection mutant claiming God is composed of distinct essence and act of being (esse)."
-/
def OBJ_DeusCompositusExEsseEtEssentia (M : I_Q01_Q03State) : Prop :=
  M.compositioIn M.deus .essentiaEtEsse

theorem OBJ_DeusCompositusExEsseEtEssentia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DeusCompositusExEsseEtEssentia M := by
  intro M hB hMut
  exact (thm_I_q3_a4 M hB).1 hMut

theorem OBJ_DeusCompositusExEsseEtEssentia_counterfeit_sat :
    ∃ M_counter, OBJ_DeusCompositusExEsseEtEssentia M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State :=
    { M₀ with compositioIn := fun _ m => m = .essentiaEtEsse }
  exact ⟨M_counter, rfl, fun hB => (thm_I_q3_a4 M_counter hB).1 rfl⟩

/--
@provenance st_id="I.q2.a2" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["DemonstratioQuia"]
@english_summary "Objection mutant denying that God's existence can be demonstrated a posteriori (quia)."
-/
def OBJ_DeusNonDemonstrabilisQuia (M : I_Q01_Q03State) : Prop :=
  ¬ M.demonstratioDeumEsse .quia

theorem OBJ_DeusNonDemonstrabilisQuia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DeusNonDemonstrabilisQuia M := by
  intro M hB hMut
  exact hMut (thm_I_q2_a2 M hB).2.1

theorem OBJ_DeusNonDemonstrabilisQuia_counterfeit_sat :
    ∃ M_counter, OBJ_DeusNonDemonstrabilisQuia M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State := { M₀ with demonstratioDeumEsse := fun _ => petrusViator = paulusViator }
  exact ⟨M_counter, omega0_non_trivial_agents, fun hB => omega0_non_trivial_agents (thm_I_q2_a2 M_counter hB).2.1⟩

/--
@provenance st_id="I.q3.a1" locus="obj1" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Ens"]
@english_summary "Objection mutant claiming that God is a body (corpus)."
-/
def OBJ_DeusEstCorpus (M : I_Q01_Q03State) : Prop :=
  M.estCorpus M.deus

theorem OBJ_DeusEstCorpus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DeusEstCorpus M := by
  intro M hB hMut
  exact (thm_I_q3_a1 M hB).1 hMut

theorem OBJ_DeusEstCorpus_counterfeit_sat :
    ∃ M_counter, OBJ_DeusEstCorpus M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State := { M₀ with estCorpus := fun _ => petrusViator ≠ paulusViator }
  exact ⟨M_counter, omega0_non_trivial_agents, fun hB => (thm_I_q3_a1 M_counter hB).1 omega0_non_trivial_agents⟩

/-! ## Historical Counter-Position Mutants (`MUT_*`) -/

/--
@provenance st_id="I.q2.a1" locus="respondeo" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["PerSeNotum", "QuoadNos", "Essentia"]
@english_summary "Historical counter-position mutant (Ontologism): claims God's essence is directly known to us and 'God exists' is self-evident quoad nos."
-/
def MUT_Ontologism (M : I_Q01_Q03State) : Prop :=
  M.essentiaDeiNotaQuoadNos ∧ M.deumEssePerSeNotum.quoadNos

theorem MUT_Ontologism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Ontologism M := by
  intro M hB hMut
  exact (thm_I_q2_a1 M hB).2.2.1 hMut.1

theorem MUT_Ontologism_counterfeit_sat :
    ∃ M_counter, MUT_Ontologism M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State :=
    { M₀ with
      essentiaDeiNotaQuoadNos := petrusViator ≠ paulusViator
      deumEssePerSeNotum      := ⟨omega0Ontologia.esseIdemCumEssentia .deusActusPurus, petrusViator ≠ paulusViator⟩ }
  exact ⟨M_counter, ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩,
    fun hB => (thm_I_q2_a1 M_counter hB).2.2.1 omega0_non_trivial_agents⟩

/--
@provenance st_id="I.q3.a8" locus="respondeo" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["CausaEfficiens", "Esse", "Simpliciter"]
@english_summary "Historical counter-position mutant (Pantheistic Composition / David of Dinant & Amalric): claims God enters into the composition of other things."
-/
def MUT_PantheisticComposition (M : I_Q01_Q03State) : Prop :=
  M.intratCompositionemAliorum M.deus ∧ M.compositioIn M.deus .cumAliis

theorem MUT_PantheisticComposition_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_PantheisticComposition M := by
  intro M hB hMut
  exact (thm_I_q3_a8 M hB).1 hMut.1

theorem MUT_PantheisticComposition_counterfeit_sat :
    ∃ M_counter, MUT_PantheisticComposition M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State :=
    { M₀ with
      intratCompositionemAliorum := fun _ => petrusViator ≠ paulusViator
      compositioIn               := fun _ m => m = .cumAliis }
  exact ⟨M_counter, ⟨omega0_non_trivial_agents, rfl⟩,
    fun hB => (thm_I_q3_a8 M_counter hB).1 omega0_non_trivial_agents⟩

/--
@provenance st_id="I.q3.a5" locus="respondeo" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Ens"]
@english_summary "Historical counter-position mutant (Univocity of Being): claims being is predicated univocally of God and creatures."
-/
def MUT_UnivocityOfBeing (M : I_Q01_Q03State) : Prop :=
  M.analogiaDeiEtCreaturae = AnalogiaEntis.univocum

theorem MUT_UnivocityOfBeing_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_UnivocityOfBeing M := by
  intro M hB hMut
  exact (thm_I_q3_a5 M hB).2.2.2.1 hMut

theorem MUT_UnivocityOfBeing_counterfeit_sat :
    ∃ M_counter, MUT_UnivocityOfBeing M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State :=
    { M₀ with analogiaDeiEtCreaturae := AnalogiaEntis.univocum }
  exact ⟨M_counter, rfl, fun hB => (thm_I_q3_a5 M_counter hB).2.2.2.1 rfl⟩

/--
@provenance st_id="I.q1.a8" locus="ad2" authorship=OBJECTION_REPORTED register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ratio"]
@english_summary "Historical counter-position mutant (Inverted Authority Hierarchy / Rationalist Inversion): reverses ST I q.1 a.8 ad 2 by making philosophers intrinsic/necessary and canonical Scripture extrinsic/probable."
-/
def MUT_InvertedAuthorityHierarchy (M : I_Q01_Q03State) : Prop :=
  M.certitudoAuctoritatis .philosophiNaturales = .proprieExNecessitate ∧
  M.certitudoAuctoritatis .scripturaCanonica = .extrinsecumProbabiliter

theorem MUT_InvertedAuthorityHierarchy_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_InvertedAuthorityHierarchy M := by
  intro M hB hMut
  have hScr := (thm_I_q1_a8 M hB).2.2.2.2.1
  have hEq : GradusCertitudinis.proprieExNecessitate = GradusCertitudinis.extrinsecumProbabiliter :=
    hScr.symm.trans hMut.2
  cases hEq

theorem MUT_InvertedAuthorityHierarchy_counterfeit_sat :
    ∃ M_counter, MUT_InvertedAuthorityHierarchy M_counter ∧ ¬ RespondeoBody M_counter := by
  obtain ⟨M₀, _⟩ := respondeoBody_consistent
  let M_counter : I_Q01_Q03State :=
    { M₀ with
      certitudoAuctoritatis := fun
        | .philosophiNaturales => .proprieExNecessitate
        | .doctoresEcclesiae   => .proprieProbabiliter
        | .scripturaCanonica   => .extrinsecumProbabiliter }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  have hScr := (thm_I_q1_a8 M_counter hB).2.2.2.2.1
  exact nomatch hScr

end FormalSumma.Mutants.I_Q01_Q03Mutants
