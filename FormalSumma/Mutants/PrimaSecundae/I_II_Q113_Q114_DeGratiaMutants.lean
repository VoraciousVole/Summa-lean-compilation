import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q113_Q114_DeGratia

/-!
@provenance st_id="I-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Virtus", "Gratia", "PeccatumMortale", "Iustitia", "Simpliciter", "SecundumQuid", "IusPaternum", "UltimusFinis"]
@english_summary "Adversarial counterfactual mutants and dual refutation / counterfeit-satisfiability proofs for FormalSumma.Adjudicated.I_II_Q113_Q114_DeGratia (ST I-II, qq. 113-114), verifying without importing the witness model that RespondeoBody refutes key objections and historical counter-positions while each mutant remains satisfiable in an adversarial state."
-/

namespace FormalSumma.Mutants.I_II_Q113_Q114_DeGratiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q113_Q114_DeGratia
open FormalSumma.Adjudicated.I_II_Q113_Q114_DeGratia

/-- Neutral `OrdoModalis` baseline for constructing adversarial counterfeit states. -/
private def adversarialOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Minimal neutral carrier state grounded in `defaultIP` from which single-field counterfeit states are derived. -/
private def adversarialBaseState : I_II_Q113_Q114_DeGratiaState where
  ip := defaultIP
  ordoModalis := adversarialOrdoModalis
  disputatioEdge := fun _ _ _ _ => False
  iustitiaSecundumSensum := fun _ => False
  iustificatioImpiiEstTransmutatioAdIustitiam := False
  iustificatioImpiiEstRemissioPeccatorum := False
  remissioOffensaeExigitBenevolentiamDei := False
  remissioCulpaeExigitGratiaeInfusionem := False
  cessatioActusVelTransitusAdAliudVitiumTollitReatum := False
  deusMovetOmniaSecundumPropriamNaturam := False
  requiriturMotusLiberiArbitrii := fun _ => False
  fidesEstPrimaConversioMentisAdDeum := False
  requiriturMotusFidei := fun _ => False
  requiriturMotusContraPeccatum := fun _ => False
  contritioUniversalisSufficitProOblitis := False
  infusioEtRemissio := { idemRe := fun _ _ => False, differensRatione := fun _ _ => False }
  connumeraturInIustificatione := fun _ => False
  iustificatioFitInTempore := fun _ => False
  daturUltimumTempusPeccatiEtPrimumInstansGratiae := False
  daturUltimumInstansPeccati := False
  gratiaeInfusioEstNaturaliterPrima := False
  ordoNaturalisPraeceditMotusInDeumMotumContraPeccatum := False
  motusContraPeccatumPraeceditRemissionemCulpae := False
  creatioExNihiloMaximusModusAgendi := False
  bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi := False
  iustificatioMaiorGlorificatione := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  animaEstNaturaliterCapaxDeiUtImago := False
  iustificatioEstMiraculosa := fun _ => False
  homoPotestMereriADeo := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  meritumExigitMotumVoluntarium := False
  meritumFacitDeumDebitoremSibiIpsi := False
  potestMereriVitamAeternam := fun _ => False
  nihilAgitUltraSuamVirtutem := False
  mereturVitamAeternamExPrincipio := fun _ _ => False
  meritumCondignumInGratiaConveniens := False
  caritasEstPrincipalePrincipiumMerendi := False
  caritasImperatOmnibusVirtutibusUtFinisUltimus := False
  dilectioMaximeFacitActumVoluntarium := False
  homoPotestSibiMereriPrimamGratiam := fun _ => False
  principiumMeritiNonCaditSubEodemMerito := False
  potestMereriPrimamGratiamAlteri := fun _ _ => False
  homoPotestSibiMereriReparationemPostLapsum := fun _ => False
  peccatumMortaleInterrumpitMotionemGratiae := False
  homoInGratiaMereturAugmentumGratiaeEtCaritatis := fun _ => False
  motusGratiaeExtenditurAdAugmentum := False
  homoPotestMereriPerseverantiam := fun _ => False
  perseverantiaViaeDependetExSoloMotuDivinoUtPrincipio := False
  bonaTemporaliaCaduntSubMerito := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }

/-! ## Mutant 1: `OBJ_Q113_A2_CessationAloneRemitsGuilt` (`ST I-II, q. 113, a. 2`) -/

/-- Counter-position claiming guilt is remitted merely by ceasing an act or turning to another vice without infused grace. -/
def OBJ_Q113_A2_CessationAloneRemitsGuilt (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  M.cessatioActusVelTransitusAdAliudVitiumTollitReatum

theorem OBJ_Q113_A2_CessationAloneRemitsGuilt_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q113_A2_CessationAloneRemitsGuilt M := by
  intro M hB hMut
  exact (thm_I_II_q113_a2 M hB).2.2.1 hMut

theorem OBJ_Q113_A2_CessationAloneRemitsGuilt_counterfeit_sat :
    ∃ M_counter, OBJ_Q113_A2_CessationAloneRemitsGuilt M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q113_Q114_DeGratiaState :=
    { adversarialBaseState with cessatioActusVelTransitusAdAliudVitiumTollitReatum := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact (thm_I_II_q113_a2 M_counter hB).2.2.1 trivial

/-! ## Mutant 2: `MUT_Pelagian_MeritWithoutGrace` (`ST I-II, q. 114, aa. 2, 5`) -/

/-- Pelagian counter-position claiming man without grace can merit eternal life and condignly merit first grace for himself. -/
def MUT_Pelagian_MeritWithoutGrace (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  M.potestMereriVitamAeternam .naturaIntegraSineGratia ∧
  M.potestMereriVitamAeternam .naturaCorruptaSineGratia ∧
  M.homoPotestSibiMereriPrimamGratiam .exCondigno

theorem MUT_Pelagian_MeritWithoutGrace_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Pelagian_MeritWithoutGrace M := by
  intro M hB hMut
  exact (thm_I_II_q114_a2 M hB).2.1 hMut.1

theorem MUT_Pelagian_MeritWithoutGrace_counterfeit_sat :
    ∃ M_counter, MUT_Pelagian_MeritWithoutGrace M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q113_Q114_DeGratiaState :=
    { adversarialBaseState with
      potestMereriVitamAeternam := fun _ => True
      homoPotestSibiMereriPrimamGratiam := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_II_q114_a2 M_counter hB).2.1 trivial

/-! ## Mutant 3: `MUT_SemiPelagian_UnformedFaithAndSuccessive` (`ST I-II, q. 113, aa. 4, 7`) -/

/-- Counter-position claiming unformed faith alone suffices and justification proceeds successively in time. -/
def MUT_SemiPelagian_UnformedFaithAndSuccessive (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  M.requiriturMotusFidei .fidesInformisSola ∧
  M.iustificatioFitInTempore .successiveInTemporeExResistentia

theorem MUT_SemiPelagian_UnformedFaithAndSuccessive_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_SemiPelagian_UnformedFaithAndSuccessive M := by
  intro M hB hMut
  exact (thm_I_II_q113_a4 M hB).2.2.1 hMut.1

theorem MUT_SemiPelagian_UnformedFaithAndSuccessive_counterfeit_sat :
    ∃ M_counter, MUT_SemiPelagian_UnformedFaithAndSuccessive M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q113_Q114_DeGratiaState :=
    { adversarialBaseState with
      requiriturMotusFidei := fun _ => True
      iustificatioFitInTempore := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_II_q113_a4 M_counter hB).2.2.1 trivial

/-! ## Mutant 4: `OBJ_Q114_A6_A9_MereHumanCondignAndPerseverance` (`ST I-II, q. 114, aa. 6, 9`) -/

/-- Counter-position claiming a mere human merits first grace condignly for another and merits wayfarer perseverance. -/
def OBJ_Q114_A6_A9_MereHumanCondignAndPerseverance (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  M.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCondigno ∧
  M.homoPotestMereriPerseverantiam .perseverantiaViae

theorem OBJ_Q114_A6_A9_MereHumanCondignAndPerseverance_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q114_A6_A9_MereHumanCondignAndPerseverance M := by
  intro M hB hMut
  exact (thm_I_II_q114_a6 M hB).2.2.1 hMut.1

theorem OBJ_Q114_A6_A9_MereHumanCondignAndPerseverance_counterfeit_sat :
    ∃ M_counter, OBJ_Q114_A6_A9_MereHumanCondignAndPerseverance M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q113_Q114_DeGratiaState :=
    { adversarialBaseState with
      potestMereriPrimamGratiamAlteri := fun _ _ => True
      homoPotestMereriPerseverantiam := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_II_q114_a6 M_counter hB).2.2.1 trivial

/-! ## Mutant 5: `MUT_Q113_A9_Q114_A10_SimpliciterCollapse` (`ST I-II, q. 113, a. 9; q. 114, aa. 1, 10`) -/

/-- Counter-position collapsing Scholastic *secundum quid* qualifications into unqualified *simpliciter* claims. -/
def MUT_Q113_A9_Q114_A10_SimpliciterCollapse (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  M.iustificatioMaiorGlorificatione.simpliciter () ∧
  M.homoPotestMereriADeo.simpliciter () ∧
  M.bonaTemporaliaCaduntSubMerito.simpliciter .secundumSeUtBonaParticularia

theorem MUT_Q113_A9_Q114_A10_SimpliciterCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q113_A9_Q114_A10_SimpliciterCollapse M := by
  intro M hB hMut
  exact (thm_I_II_q113_a9 M hB).2.2.2.2.1 hMut.1

theorem MUT_Q113_A9_Q114_A10_SimpliciterCollapse_counterfeit_sat :
    ∃ M_counter, MUT_Q113_A9_Q114_A10_SimpliciterCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q113_Q114_DeGratiaState :=
    { adversarialBaseState with
      iustificatioMaiorGlorificatione := { simpliciter := fun _ => True, secundumQuid := fun _ _ => False }
      homoPotestMereriADeo := { simpliciter := fun _ => True, secundumQuid := fun _ _ => False }
      bonaTemporaliaCaduntSubMerito := { simpliciter := fun _ => True, secundumQuid := fun _ _ => False } }
  refine ⟨M_counter, ⟨trivial, trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_II_q113_a9 M_counter hB).2.2.2.2.1 trivial

end FormalSumma.Mutants.I_II_Q113_Q114_DeGratiaMutants
