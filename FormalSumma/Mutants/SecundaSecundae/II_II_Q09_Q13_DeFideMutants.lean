import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q09_Q13_DeFide

/-!
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Vitium", "Voluntarium", "IusNaturale", "IusPaternum", "PeccatumMortale", "Gratia", "StatusViae"]
@english_summary "Adversarial mutant verification suite for cluster II_II_Q09_Q13_DeFide (ST II-II, qq. 9-13). Defines 6 distinct objection and historical counter-position mutants without importing the Model file, proving both refutation under RespondeoBody and counterfeit satisfiability for every mutant."
-/

namespace FormalSumma.Mutants.II_II_Q09_Q13_DeFideMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide
open FormalSumma.Adjudicated.II_II_Q09_Q13_DeFide

/-! ## Mutant 1: `OBJ_q9_a2_scientia_de_divinis_simpliciter` -/

/--
Objection mutant (`II-II.q9.a2` objs. 1–3): collapses the gift of knowledge into wisdom by
claiming the gift of knowledge is *simpliciter* about divine and eternal things rather than
formally specified by created things.
-/
def OBJ_q9_a2_scientia_de_divinis_simpliciter (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.scientiaEstDeDivinis.simpliciter .resDivinaeEtAeternae

theorem OBJ_q9_a2_scientia_de_divinis_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q9_a2_scientia_de_divinis_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q9_a2 M hB).2.2.2.1 hMut

theorem OBJ_q9_a2_scientia_de_divinis_simpliciter_counterfeit_sat :
    ∃ M_counter,
      OBJ_q9_a2_scientia_de_divinis_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            scientiaEstDeDivinis :=
              { canonicalWitness.scientiaEstDeDivinis with simpliciter := fun _ => True } },
          trivial, ?_⟩
  intro hB
  exact OBJ_q9_a2_scientia_de_divinis_simpliciter_refuted _ hB trivial

/-! ## Mutant 2: `MUT_q10_a1_pura_negatio_peccatum` -/

/--
Counter-position mutant (`II-II.q10.a1`): treats unbelief as pure negation (*pura negatio*) in
those who have never heard the faith as a formal sin rather than a condition bearing the
character of punishment (*poena*).
-/
def MUT_q10_a1_pura_negatio_peccatum (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.infidelitasPuraNegatioEstPeccatum

theorem MUT_q10_a1_pura_negatio_peccatum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q10_a1_pura_negatio_peccatum M := by
  intro M hB hMut
  exact (thm_II_II_q10_a1 M hB).2.1 hMut

theorem MUT_q10_a1_pura_negatio_peccatum_counterfeit_sat :
    ∃ M_counter,
      MUT_q10_a1_pura_negatio_peccatum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with infidelitasPuraNegatioEstPeccatum := True }, trivial, ?_⟩
  intro hB
  exact MUT_q10_a1_pura_negatio_peccatum_refuted _ hB trivial

/-! ## Mutant 3: `MUT_q10_a8_coactio_infidelium` -/

/--
Historical coercionist mutant (`II-II.q10.a8`): asserts that unbelievers who have never
received the faith (pagans and Jews) should be compelled to believe.
-/
def MUT_q10_a8_coactio_infidelium (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.infidelesQuiNonSusceperuntCogendiAdCredendum

theorem MUT_q10_a8_coactio_infidelium_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q10_a8_coactio_infidelium M := by
  intro M hB hMut
  exact (thm_II_II_q10_a8 M hB).2.1 hMut

theorem MUT_q10_a8_coactio_infidelium_counterfeit_sat :
    ∃ M_counter,
      MUT_q10_a8_coactio_infidelium M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with infidelesQuiNonSusceperuntCogendiAdCredendum := True }, trivial, ?_⟩
  intro hB
  exact MUT_q10_a8_coactio_infidelium_refuted _ hB trivial

/-! ## Mutant 4: `MUT_q10_a12_baptismus_invitis_parentibus` -/

/--
Historical Scotist counter-position mutant (`II-II.q10.a12`): overrides `ius paternum` and
universal Church custom by permitting forced baptism of unbelievers' children against their
parents' will before `usus rationis`.
-/
def MUT_q10_a12_baptismus_invitis_parentibus (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.pueriInfideliumInvitisParentibusBaptizandi

theorem MUT_q10_a12_baptismus_invitis_parentibus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q10_a12_baptismus_invitis_parentibus M := by
  intro M hB hMut
  exact (thm_II_II_q10_a12 M hB).2.1 hMut

theorem MUT_q10_a12_baptismus_invitis_parentibus_counterfeit_sat :
    ∃ M_counter,
      MUT_q10_a12_baptismus_invitis_parentibus M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with pueriInfideliumInvitisParentibusBaptizandi := True }, trivial, ?_⟩
  intro hB
  exact MUT_q10_a12_baptismus_invitis_parentibus_refuted _ hB trivial

/-! ## Mutant 5: `OBJ_q11_a4_relapsi_a_paenitentia_exclusi` -/

/--
Rigorist objection mutant (`II-II.q11.a4` objs. 1–3): excludes relapsed heretics even from
sacramental Penance upon repentance.
-/
def OBJ_q11_a4_relapsi_a_paenitentia_exclusi (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.relapsiEtiamAPaenitentiaExcluduntur

theorem OBJ_q11_a4_relapsi_a_paenitentia_exclusi_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q11_a4_relapsi_a_paenitentia_exclusi M := by
  intro M hB hMut
  exact (thm_II_II_q11_a4 M hB).2.2.2.1 hMut

theorem OBJ_q11_a4_relapsi_a_paenitentia_exclusi_counterfeit_sat :
    ∃ M_counter,
      OBJ_q11_a4_relapsi_a_paenitentia_exclusi M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with relapsiEtiamAPaenitentiaExcluduntur := True }, trivial, ?_⟩
  intro hB
  exact OBJ_q11_a4_relapsi_a_paenitentia_exclusi_refuted _ hB trivial

/-! ## Mutant 6: `MUT_q13_a3_homicidium_gravius_simpliciter` -/

/--
External-harm counter-position mutant (`II-II.q13.a3` obj. 1): treats murder as graver than
blasphemy *simpliciter* rather than only *secundum quid* in external harm (`secundumEffectumNocendi`).
-/
def MUT_q13_a3_homicidium_gravius_simpliciter (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.qualGravitasBlasphemiae.simpliciter .homicidium

theorem MUT_q13_a3_homicidium_gravius_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q13_a3_homicidium_gravius_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q13_a3 M hB).2.2.2.2.1 hMut

theorem MUT_q13_a3_homicidium_gravius_simpliciter_counterfeit_sat :
    ∃ M_counter,
      MUT_q13_a3_homicidium_gravius_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            qualGravitasBlasphemiae :=
              { canonicalWitness.qualGravitasBlasphemiae with simpliciter := fun l => l = .homicidium } },
          rfl, ?_⟩
  intro hB
  exact MUT_q13_a3_homicidium_gravius_simpliciter_refuted _ hB rfl

end FormalSumma.Mutants.II_II_Q09_Q13_DeFideMutants
