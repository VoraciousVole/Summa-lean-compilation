import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Adversarial counterfeit mutants and dual refutation / counterfeit-satisfiability proofs for ST II-II qq. 110-114 (De Iustitia), kept strictly independent of the Model witness module."
-/
namespace FormalSumma.Mutants.II_II_Q110_Q114_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

/--
@provenance st_id="II-II.q110.a3" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Intentio", "Peccatum"]
@english_summary "Objection mutant (ST II-II, q. 110, a. 3, obj. 4) asserting that a good end excuses a lie from sin."
-/
def OBJ_q110_a3_GoodEndJustifiesLie (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.finisBonusExcusatMendaciumAPeccato

theorem OBJ_q110_a3_GoodEndJustifiesLie_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M →
      ¬ OBJ_q110_a3_GoodEndJustifiesLie M := by
  intro M hB hMut
  exact (thm_II_II_q110_a3 M hB).2.2.2.1 hMut

theorem OBJ_q110_a3_GoodEndJustifiesLie_counterfeit_sat :
    ∃ M_counter, OBJ_q110_a3_GoodEndJustifiesLie M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with finisBonusExcusatMendaciumAPeccato := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q110_a3 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q110.a3" locus="ad4" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Intentio", "Peccatum"]
@english_summary "Objection mutant (ST II-II, q. 110, a. 3, ad 4) asserting it is lawful to lie to rescue another from danger."
-/
def OBJ_q110_a3_LieToRescueFromDanger (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.licetMentiriAdLiberandumAPericulo

theorem OBJ_q110_a3_LieToRescueFromDanger_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M →
      ¬ OBJ_q110_a3_LieToRescueFromDanger M := by
  intro M hB hMut
  exact (thm_II_II_q110_a3 M hB).2.2.2.2.2.1 hMut

theorem OBJ_q110_a3_LieToRescueFromDanger_counterfeit_sat :
    ∃ M_counter, OBJ_q110_a3_LieToRescueFromDanger M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with licetMentiriAdLiberandumAPericulo := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q110_a3 _ hB).2.2.2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q110.a4" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "PeccatumMortale"]
@english_summary "Objection mutant (ST II-II, q. 110, a. 4, obj. 1) asserting that every lie is a mortal sin."
-/
def OBJ_q110_a4_EveryLieIsMortalSin (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.omneMendaciumEstPeccatumMortale

theorem OBJ_q110_a4_EveryLieIsMortalSin_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M →
      ¬ OBJ_q110_a4_EveryLieIsMortalSin M := by
  intro M hB hMut
  exact (thm_II_II_q110_a4 M hB).2.2.2.1 hMut

theorem OBJ_q110_a4_EveryLieIsMortalSin_counterfeit_sat :
    ∃ M_counter, OBJ_q110_a4_EveryLieIsMortalSin M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with omneMendaciumEstPeccatumMortale := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q110_a4 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q111.a2" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simulatio", "Hypocrisis"]
@english_summary "Objection mutant (ST II-II, q. 111, a. 2, obj. 1-3) collapsing all dissimulation into hypocrisy."
-/
def OBJ_q111_a2_AllDissimulationIsHypocrisy (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.omnisSimulatioEstHypocrisis

theorem OBJ_q111_a2_AllDissimulationIsHypocrisy_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M →
      ¬ OBJ_q111_a2_AllDissimulationIsHypocrisy M := by
  intro M hB hMut
  exact (thm_II_II_q111_a2 M hB).2.2.2.1 hMut

theorem OBJ_q111_a2_AllDissimulationIsHypocrisy_counterfeit_sat :
    ∃ M_counter, OBJ_q111_a2_AllDissimulationIsHypocrisy M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with omnisSimulatioEstHypocrisis := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q111_a2 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q113.a2" locus="objectio" authorship=COUNTER_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ironia", "Iactantia", "PerSe"]
@english_summary "Historical counter-position mutant (ST II-II, q. 113, a. 2) asserting irony is per se a graver sin than boasting."
-/
def MUT_q113_a2_IronyGraverThanBoasting (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.ironiaPerSeEstGraviorQuamIactantia

theorem MUT_q113_a2_IronyGraverThanBoasting_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M →
      ¬ MUT_q113_a2_IronyGraverThanBoasting M := by
  intro M hB hMut
  exact (thm_II_II_q113_a2 M hB).2.2.2.1 hMut

theorem MUT_q113_a2_IronyGraverThanBoasting_counterfeit_sat :
    ∃ M_counter, MUT_q113_a2_IronyGraverThanBoasting M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with ironiaPerSeEstGraviorQuamIactantia := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q113_a2 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q114.a2" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Iustitia", "DebitumHonestatis"]
@english_summary "Objection mutant (ST II-II, q. 114, a. 2) asserting friendliness renders strict legal debt rather than a debt of equity."
-/
def OBJ_q114_a2_FriendlinessStrictLegalDebt (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.affabilitasRedditDebitumLegaleStrictum

theorem OBJ_q114_a2_FriendlinessStrictLegalDebt_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M →
      ¬ OBJ_q114_a2_FriendlinessStrictLegalDebt M := by
  intro M hB hMut
  exact (thm_II_II_q114_a2 M hB).2.2.2.1 hMut

theorem OBJ_q114_a2_FriendlinessStrictLegalDebt_counterfeit_sat :
    ∃ M_counter, OBJ_q114_a2_FriendlinessStrictLegalDebt M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with affabilitasRedditDebitumLegaleStrictum := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q114_a2 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q111.a4" locus="objectio" authorship=COUNTER_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Disputatio topology mutant collapsing the non-bijective structure of II-II.q111.a4 into a 1-to-1 response count."
-/
def MUT_q111_a4_BijectiveDisputatioCollapse (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numResponsiones id_II_II_q111_a4 = M.numObiectiones id_II_II_q111_a4

theorem MUT_q111_a4_BijectiveDisputatioCollapse_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M →
      ¬ MUT_q111_a4_BijectiveDisputatioCollapse M := by
  intro M hB hMut
  have hNB := (disputatio_II_II_q111_a4_non_bijective M hB).2.2.2.2.1
  unfold MUT_q111_a4_BijectiveDisputatioCollapse at hMut
  omega

theorem MUT_q111_a4_BijectiveDisputatioCollapse_counterfeit_sat :
    ∃ M_counter, MUT_q111_a4_BijectiveDisputatioCollapse M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            numResponsiones := fun aid =>
              if aid = id_II_II_q111_a4 then 3 else canonicalWitness.numResponsiones aid },
          ?_, ?_⟩
  · simp [MUT_q111_a4_BijectiveDisputatioCollapse, canonicalWitness, id_II_II_q111_a4,
          id_II_II_q110_a3, id_II_II_q110_a4, id_II_II_q111_a1]
  · intro hB
    have hNB := (disputatio_II_II_q111_a4_non_bijective _ hB).2.2.2.2.1
    simp [canonicalWitness, id_II_II_q111_a4, id_II_II_q110_a3, id_II_II_q110_a4,
          id_II_II_q111_a1] at hNB

end FormalSumma.Mutants.II_II_Q110_Q114_DeIustitiaMutants
