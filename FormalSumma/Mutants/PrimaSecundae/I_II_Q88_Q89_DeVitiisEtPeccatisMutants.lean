import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q88_Q89_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Circumstantia", "Accidens", "Motus", "Ratio", "Possibile"]
@english_summary "Adversarial counterfactual mutants and refutation proofs for I_II_Q88_Q89_DeVitiisEtPeccatis (ST I-II, qq. 88-89), proving both that RespondeoBody refutes each historical counter-position/objection and that each mutant is satisfiable by a counterfactual state falsifying RespondeoBody."
-/

namespace FormalSumma.Mutants.I_II_Q88_Q89_DeVitiisEtPeccatisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q88_Q89_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q88_Q89_DeVitiisEtPeccatis

/-! ## Local Counterfactual Carrier Baseline (Independent of Model Module) -/

private def counterfactualModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

private def counterfactualBaseline : I_II_Q88_Q89_DeVitiisEtPeccatisState where
  ip := defaultIP
  modalis := counterfactualModalis
  disputatioEdge := fun _ _ _ _ => True
  venialeEtMortaleConvenienterCondividuntur := True
  divisioAnalogicaPerPriusEtPosterius := True
  mortaleCorruptioPrincipiiVitaeSpiritualis := True
  venialeExcluditOrdinemAdFinem :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .habitualiterPerCaritatem => False
        | .actualiterInActuSingulari => True }
  mortalEtVenialeDifferuntGenere := True
  modusVenialitatisValet := fun _ => True
  venialeExGenereAdmittitDistinctasSpecies := True
  venialeEstDispositioAdMortale :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .perSeExParteSpeciei => False
        | .perAccidensRemovensProhibens => True
        | .perSeExParteAgentisFinemPonentis => True }
  transitusVenialisAdMortale := fun m => match m with
    | .idemActusNumeroPrimoVenialisDeindeMortalis => False
    | .perAdditionemNovaeDeformitatisMortalis => True
    | .perAggregationemMultorumVenialium => False
  infinitaeVenialesNonAequantUnamPoenamDamni := True
  circumstantiaInquantumAccidensFacitMortale := False
  circumstantiaUtDifferentiaSpecificaFacitMortale := True
  delectatioMorosaInVenialiNonEstMortalis := True
  mortalePotestFieriVenialeSimpliciter := False
  mortaleExGenereFitVenialeExCausaPerSubstractionemRationis := True
  venialeCausatMaculam :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .nitorHabitualisGratiaeEtCaritatis => False
        | .nitorActualisActuumVirtutis => True }
  venialeNonDiminuitHabitualemCaritatem := True
  fundamentumEstFidesCaritateFormata := True
  venialiaSignificanturPerLignumFaenumStipulam := True
  ignisPurgatoriusVelTribulatioConsumatPraeterFundamentum := True
  potuitPeccareVenialiterAnteMortale := fun _ => False
  iustitiaOriginalisInfallibiliterOrdinatInferioraRationi := True
  intellectusAngelicusNonEstDiscursivus := True
  potestPeccareVenialiter := fun s => match s with
    | .infidelisInPrimisMotibus => True
    | _ => False
  primiMotusInfideliumSuntMortalia := False
  sensualitasFidelisEtInfidelis :=
    { idemRe := fun _ _ => True
      differensRatione := fun _ _ => True }
  gratiaSacramentalisNonMinuitCulpaConsensu := True
  venialeCumSoloOriginaliAbsqueMortaliPossibile := False
  ususRationisObligatAdOrdinationemInDebitumFinem := True

/-! ## Mutant 1: `OBJ_Q88_A1_VenialExcludesEndSimpliciter` (`ST I-II, q. 88, a. 1, obj. 3`) -/

/--
Objection mutant (`ST I-II, q. 88, a. 1, obj. 3`): asserts that venial sin excludes
order to the ultimate end *simpliciter* (collapsing the analogical division with mortal sin).
-/
def OBJ_Q88_A1_VenialExcludesEndSimpliciter (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  M.venialeExcluditOrdinemAdFinem.simpliciter ()

theorem OBJ_Q88_A1_VenialExcludesEndSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q88_A1_VenialExcludesEndSimpliciter M := by
  intro M hB
  exact (thm_I_II_q88_a1 M hB).2.2.2.2.1

theorem OBJ_Q88_A1_VenialExcludesEndSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_Q88_A1_VenialExcludesEndSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q88_Q89_DeVitiisEtPeccatisState :=
    { counterfactualBaseline with
      venialeExcluditOrdinemAdFinem :=
        { counterfactualBaseline.venialeExcluditOrdinemAdFinem with
          simpliciter := fun _ => petrusViator ≠ paulusViator } }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_Q88_A1_VenialExcludesEndSimpliciter_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 2: `MUT_Q88_A4_AccumulatedVenialsEqualMortal` (`ST I-II, q. 88, a. 4, obj. 2-3`) -/

/--
Stoic-parity / Jovinianist counter-position (`ST I-II, q. 88, a. 4, obj. 2-3`):
asserts that aggregating many venial sins produces a mortal sin.
-/
def MUT_Q88_A4_AccumulatedVenialsEqualMortal (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  M.transitusVenialisAdMortale .perAggregationemMultorumVenialium

theorem MUT_Q88_A4_AccumulatedVenialsEqualMortal_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q88_A4_AccumulatedVenialsEqualMortal M := by
  intro M hB
  exact (thm_I_II_q88_a4 M hB).2.2.1

theorem MUT_Q88_A4_AccumulatedVenialsEqualMortal_counterfeit_sat :
    ∃ M_counter, MUT_Q88_A4_AccumulatedVenialsEqualMortal M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q88_Q89_DeVitiisEtPeccatisState :=
    { counterfactualBaseline with
      transitusVenialisAdMortale := fun m => match m with
        | .perAggregationemMultorumVenialium => petrusViator ≠ paulusViator
        | other => counterfactualBaseline.transitusVenialisAdMortale other }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact MUT_Q88_A4_AccumulatedVenialsEqualMortal_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 3: `OBJ_Q88_A5_AccidentalCircumstanceMakesMortal` (`ST I-II, q. 88, a. 5, obj. 1-2`) -/

/--
Objection mutant (`ST I-II, q. 88, a. 5, obj. 1-2`): asserts that a circumstance
merely insofar as it is an accident makes a venial sin mortal.
-/
def OBJ_Q88_A5_AccidentalCircumstanceMakesMortal (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  M.circumstantiaInquantumAccidensFacitMortale

theorem OBJ_Q88_A5_AccidentalCircumstanceMakesMortal_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q88_A5_AccidentalCircumstanceMakesMortal M := by
  intro M hB
  exact (thm_I_II_q88_a5 M hB).2.1

theorem OBJ_Q88_A5_AccidentalCircumstanceMakesMortal_counterfeit_sat :
    ∃ M_counter, OBJ_Q88_A5_AccidentalCircumstanceMakesMortal M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q88_Q89_DeVitiisEtPeccatisState :=
    { counterfactualBaseline with
      circumstantiaInquantumAccidensFacitMortale := petrusViator ≠ paulusViator }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_Q88_A5_AccidentalCircumstanceMakesMortal_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 4: `MUT_Q89_A4_AngelsCanSinVenially` (`ST I-II, q. 89, a. 4, obj. 1-3`) -/

/--
Historical counter-position (`ST I-II, q. 89, a. 4, obj. 1-3`): asserts that
either a good angel or a fallen angel can commit a venial sin.
-/
def MUT_Q89_A4_AngelsCanSinVenially (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  M.potestPeccareVenialiter .angelusBonus ∨ M.potestPeccareVenialiter .angelusMalus

theorem MUT_Q89_A4_AngelsCanSinVenially_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q89_A4_AngelsCanSinVenially M := by
  intro M hB hMut
  have h89_4 := thm_I_II_q89_a4 M hB
  rcases hMut with hBon | hMal
  · exact h89_4.2.2.1 hBon
  · exact h89_4.2.2.2.1 hMal

theorem MUT_Q89_A4_AngelsCanSinVenially_counterfeit_sat :
    ∃ M_counter, MUT_Q89_A4_AngelsCanSinVenially M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q88_Q89_DeVitiisEtPeccatisState :=
    { counterfactualBaseline with
      potestPeccareVenialiter := fun s => match s with
        | .angelusMalus => petrusViator ≠ paulusViator
        | other => counterfactualBaseline.potestPeccareVenialiter other }
  have hMut : MUT_Q89_A4_AngelsCanSinVenially M_counter := Or.inr omega0_non_trivial_agents
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_Q89_A4_AngelsCanSinVenially_refuted M_counter hB hMut

/-! ## Mutant 5: `OBJ_Q89_A5_UnbelieversFirstMovementsMortal` (`ST I-II, q. 89, a. 5, obj. 1-3`) -/

/--
Objection mutant (`ST I-II, q. 89, a. 5, obj. 1-3`): asserts that unconsented first
movements of sensuality in unbelievers are mortal sins.
-/
def OBJ_Q89_A5_UnbelieversFirstMovementsMortal (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  M.primiMotusInfideliumSuntMortalia

theorem OBJ_Q89_A5_UnbelieversFirstMovementsMortal_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q89_A5_UnbelieversFirstMovementsMortal M := by
  intro M hB
  exact (thm_I_II_q89_a5 M hB).1

theorem OBJ_Q89_A5_UnbelieversFirstMovementsMortal_counterfeit_sat :
    ∃ M_counter, OBJ_Q89_A5_UnbelieversFirstMovementsMortal M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q88_Q89_DeVitiisEtPeccatisState :=
    { counterfactualBaseline with
      primiMotusInfideliumSuntMortalia := petrusViator ≠ paulusViator }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_Q89_A5_UnbelieversFirstMovementsMortal_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 6: `OBJ_Q89_A6_VenialWithOriginalSinAlone` (`ST I-II, q. 89, a. 6, obj. 1-3`) -/

/--
Objection mutant (`ST I-II, q. 89, a. 6, obj. 1-3`): asserts that venial sin can
exist in a human subject with original sin alone and without mortal sin.
-/
def OBJ_Q89_A6_VenialWithOriginalSinAlone (M : I_II_Q88_Q89_DeVitiisEtPeccatisState) : Prop :=
  M.venialeCumSoloOriginaliAbsqueMortaliPossibile

theorem OBJ_Q89_A6_VenialWithOriginalSinAlone_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q89_A6_VenialWithOriginalSinAlone M := by
  intro M hB
  exact (thm_I_II_q89_a6 M hB).1

theorem OBJ_Q89_A6_VenialWithOriginalSinAlone_counterfeit_sat :
    ∃ M_counter, OBJ_Q89_A6_VenialWithOriginalSinAlone M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q88_Q89_DeVitiisEtPeccatisState :=
    { counterfactualBaseline with
      venialeCumSoloOriginaliAbsqueMortaliPossibile := petrusViator ≠ paulusViator }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_Q89_A6_VenialWithOriginalSinAlone_refuted M_counter hB omega0_non_trivial_agents

end FormalSumma.Mutants.I_II_Q88_Q89_DeVitiisEtPeccatisMutants
