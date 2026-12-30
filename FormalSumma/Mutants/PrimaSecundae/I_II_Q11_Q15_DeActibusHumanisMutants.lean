import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q11_Q15_DeActibusHumanis

/-!
@provenance st_id="I-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Beatitudo", "Intentio", "Electio", "Consilium", "Consensus", "Ratio", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for cluster I_II_Q11_Q15_DeActibusHumanis (ST I-II, qq. 11-15) independently defining 6 Scholastic objection/counter-position mutants (OBJ_* / MUT_*) with dual refutation and counterfeit-satisfiability proofs without importing the Model file."
-/

namespace FormalSumma.Mutants.I_II_Q11_Q15_DeActibusHumanisMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q11_Q15_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q11_Q15_DeActibusHumanis
open FormalSumma.Models

/-- Minimal local `OrdoModalis` used solely to construct counterfeit mutant states without importing any model module. -/
private def counterfeitModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Minimal baseline state grounded in `Ω₀` (`petrusViator ≠ paulusViator`) from which single-field mutant states are constructed. -/
private def counterfeitBaseState : I_II_Q11_Q15_DeActibusHumanisState where
  ip := defaultIP
  modalis := counterfeitModalis
  disputatioEdge := fun _ _ _ _ => petrusViator ≠ paulusViator
  fruitioPertinetAdAmoremEtDelectationem := False
  bonumEtFinisEstObiectumAppetitus := False
  fruitioEstActusPotentiae := fun _ => False
  fruitioCreaturae := ⟨fun _ => False, fun _ _ => False⟩
  cognoscitUniversalemRationemFinis := fun _ => False
  imperatSibimetAdFinem := fun _ => False
  fruitioFinis := ⟨fun _ => False, fun _ _ => False⟩
  voluntasQuiescitSimpliciterInUltimoFine := False
  fruitioHabitualis := ⟨fun _ => False, fun _ _ => False⟩
  intentioEstActusProprieVoluntatis := False
  intentioEstActusProprieIntellectus := False
  intentioPraesupponitOrdinationemRationis := False
  voluntasMovetAliasViresAdFinem := False
  intentioPotestEsseFinis := fun _ => False
  nonTantumUltimiFinisIntentio := False
  potestSimulDuoIntendere := fun _ => False
  meliusQuodAdPluraValetEligitur := False
  motusVoluntatisEstUnusIdemque := fun _ => False
  finisEstRatioVolendiMedia := False
  intentioBrutorum := ⟨fun _ => False, fun _ _ => False⟩
  electioEstSubstantialiterVoluntatis := False
  electioEstMaterialiterVoluntatis := False
  electioEstFormaliterRationis := False
  substantiaActusEstUtMateriaRespectuOrdinis := False
  electioConvenitCreaturae := fun _ => False
  appetitusSensitivusDeterminatusAdUnum := False
  voluntasIndeterminataRespectuParticularium := False
  electioCaditSuper := fun _ => False
  finisUtSicEstPrincipiumNonConclusio := False
  electioEstOperabilium := fun _ => False
  electioSemperEstHumanorumActuum := False
  electioSolumPossibilium := False
  electioCaditInImpossibile := False
  impossibilisConclusioNonSequiturExPossibili := False
  electioMediaPossibiliaProponit := False
  homoLibereEligit := False
  homoExNecessitateEligit := False
  homoExNecessitateVultBeatitudinem := False
  ratioApprehenditDefectumInBonisParticularibus := False
  consiliumEstInquisitioRationis := False
  electioConsequiturIudiciumConsilii := False
  actionesSuntCircaSingulariaContingentiaIncerta := False
  consiliumCaditSuper := fun _ => False
  finisUtPrincipiumSupponiturInConsilio := False
  consiliumEstOperabilium := fun _ => False
  consiliumPertinetAdContingentiaSingularia := False
  consiliumDeOmnibusQuaeAguntur := False
  consiliumExcluditResParvasEtDeterminatasArtes := False
  consiliumAdmittitArtesConiecturalesEtDubia := False
  consiliumProceditOrdine := fun _ => False
  finisEstPriorInIntentionePosteriusInEsse := False
  consiliumEstFinitumInActu := fun _ => False
  consiliumProceditInInfinitumInActu := False
  consiliumPotestEsseInfinitumPotentia := False
  consensusEstActusPotentiae := fun _ => False
  consensusImportatApplicationemAppetitusCumComplacentia := False
  consensusProprieConvenit := fun _ => False
  brutaNonHabentPotestatemApplicandiMotum := False
  consensusProprieCaditSuper := fun _ => False
  applicatioAppetitusAdFinemEstSimplexVoluntas := False
  consensusPraesupponitDeterminationemConsilii := False
  consensusInActumPertinetAd := fun _ => False
  finalisSententiaPertinetAdRationemSuperiorem := False
  ratioSuperiorIncluditVoluntatemInConsensu := False

/-! ## Mutant 1: `OBJ_q11_a1_intellect_enjoyment` (`ST I-II, q. 11, a. 1, obj. 1-3`) -/

/-- Objection mutant claiming enjoyment (*fruitio*) is an act of the intellect rather than appetite. -/
def OBJ_q11_a1_intellect_enjoyment (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.fruitioEstActusPotentiae .intellectusRatio

theorem OBJ_q11_a1_intellect_enjoyment_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q11_a1_intellect_enjoyment M := by
  intro M hB hMut
  exact (thm_I_II_q11_a1 M hB).2.2.2.1 hMut

theorem OBJ_q11_a1_intellect_enjoyment_counterfeit_sat :
    ∃ M_counter, OBJ_q11_a1_intellect_enjoyment M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q11_Q15_DeActibusHumanisState :=
    { counterfeitBaseState with
      fruitioEstActusPotentiae := fun p => p = .intellectusRatio }
  have hSat : OBJ_q11_a1_intellect_enjoyment M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_q11_a1_intellect_enjoyment_refuted M_counter hB hSat⟩

/-! ## Mutant 2: `OBJ_q11_a2_brutes_enjoy_simpliciter` (`ST I-II, q. 11, a. 2, obj. 1`) -/

/-- Objection mutant claiming irrational animals possess enjoyment *simpliciter*. -/
def OBJ_q11_a2_brutes_enjoy_simpliciter (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.fruitioCreaturae.simpliciter .animalBrutum

theorem OBJ_q11_a2_brutes_enjoy_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q11_a2_brutes_enjoy_simpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q11_a2 M hB).2.2.1 hMut

theorem OBJ_q11_a2_brutes_enjoy_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q11_a2_brutes_enjoy_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q11_Q15_DeActibusHumanisState :=
    { counterfeitBaseState with
      fruitioCreaturae :=
        { simpliciter  := fun c => c = .animalBrutum
          secundumQuid := fun _ _ => False } }
  have hSat : OBJ_q11_a2_brutes_enjoy_simpliciter M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_q11_a2_brutes_enjoy_simpliciter_refuted M_counter hB hSat⟩

/-! ## Mutant 3: `MUT_q13_a3_election_of_ultimate_end` (`ST I-II, q. 13, a. 3, obj. 1`) -/

/-- Counter-position mutant claiming human choice (*electio*) falls directly upon the ultimate end (`Beatitudo`). -/
def MUT_q13_a3_election_of_ultimate_end (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.electioCaditSuper .ultimusFinisBeatitudo

theorem MUT_q13_a3_election_of_ultimate_end_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q13_a3_election_of_ultimate_end M := by
  intro M hB hMut
  exact (thm_I_II_q13_a3 M hB).2.2.1 hMut

theorem MUT_q13_a3_election_of_ultimate_end_counterfeit_sat :
    ∃ M_counter, MUT_q13_a3_election_of_ultimate_end M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q11_Q15_DeActibusHumanisState :=
    { counterfeitBaseState with
      electioCaditSuper := fun o => o = .ultimusFinisBeatitudo }
  have hSat : MUT_q13_a3_election_of_ultimate_end M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_q13_a3_election_of_ultimate_end_refuted M_counter hB hSat⟩

/-! ## Mutant 4: `MUT_q13_a6_necessitarian_determinism` (`ST I-II, q. 13, a. 6, obj. 1-3`) -/

/-- Determinist counter-position claiming man chooses all things by necessity rather than freely. -/
def MUT_q13_a6_necessitarian_determinism (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.homoExNecessitateEligit

theorem MUT_q13_a6_necessitarian_determinism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q13_a6_necessitarian_determinism M := by
  intro M hB hMut
  exact (thm_I_II_q13_a6 M hB).2.1 hMut

theorem MUT_q13_a6_necessitarian_determinism_counterfeit_sat :
    ∃ M_counter, MUT_q13_a6_necessitarian_determinism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q11_Q15_DeActibusHumanisState :=
    { counterfeitBaseState with
      homoExNecessitateEligit := petrusViator ≠ paulusViator }
  have hSat : MUT_q13_a6_necessitarian_determinism M_counter := omega0_non_trivial_agents
  exact ⟨M_counter, hSat, fun hB => MUT_q13_a6_necessitarian_determinism_refuted M_counter hB hSat⟩

/-! ## Mutant 5: `OBJ_q14_a6_infinite_actual_counsel` (`ST I-II, q. 14, a. 6, obj. 1-3`) -/

/-- Objection mutant claiming practical counsel proceeds to infinity in act. -/
def OBJ_q14_a6_infinite_actual_counsel (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.consiliumProceditInInfinitumInActu

theorem OBJ_q14_a6_infinite_actual_counsel_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q14_a6_infinite_actual_counsel M := by
  intro M hB hMut
  exact (thm_I_II_q14_a6 M hB).2.2.1 hMut

theorem OBJ_q14_a6_infinite_actual_counsel_counterfeit_sat :
    ∃ M_counter, OBJ_q14_a6_infinite_actual_counsel M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q11_Q15_DeActibusHumanisState :=
    { counterfeitBaseState with
      consiliumProceditInInfinitumInActu := petrusViator ∈ Ω₀.agents }
  have hSat : OBJ_q14_a6_infinite_actual_counsel M_counter := List.Mem.head _
  exact ⟨M_counter, hSat, fun hB => OBJ_q14_a6_infinite_actual_counsel_refuted M_counter hB hSat⟩

/-! ## Mutant 6: `OBJ_q15_a4_lower_reason_final_consent` (`ST I-II, q. 15, a. 4, obj. 1-3`) -/

/-- Objection mutant claiming final consent to act belongs to the lower reason rather than higher reason. -/
def OBJ_q15_a4_lower_reason_final_consent (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.consensusInActumPertinetAd .ratioInferior

theorem OBJ_q15_a4_lower_reason_final_consent_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q15_a4_lower_reason_final_consent M := by
  intro M hB hMut
  exact (thm_I_II_q15_a4 M hB).2.1 hMut

theorem OBJ_q15_a4_lower_reason_final_consent_counterfeit_sat :
    ∃ M_counter, OBJ_q15_a4_lower_reason_final_consent M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q11_Q15_DeActibusHumanisState :=
    { counterfeitBaseState with
      consensusInActumPertinetAd := fun p => p = .ratioInferior }
  have hSat : OBJ_q15_a4_lower_reason_final_consent M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_q15_a4_lower_reason_final_consent_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.I_II_Q11_Q15_DeActibusHumanisMutants
