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

/-- Non-collapsing `OrdoModalis` baseline anchored to `omega0OrdoModalis`. -/
private def adversarialOrdoModalis : OrdoModalis := omega0OrdoModalis

private def adversarialDisputatioEdge
    (art : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, dst, rel with
  | "I-II.q113.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q113.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q113.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a6", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q113.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a7", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a7", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a7", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a7", .res4, .obj4, .refutedPremise => True
  | "I-II.q113.a7", .res5, .obj5, .distinguishedSecundumQuid => True
  | "I-II.q113.a8", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q113.a8", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a8", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a9", .respondeo, .obj1, .directRespondeo => True
  | "I-II.q113.a9", .res1, .obj2, .refutedPremise => True
  | "I-II.q113.a9", .res2, .obj3, .refutedPremise => True
  | "I-II.q113.a10", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a10", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a10", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q114.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q114.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a3", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q114.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a4", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q114.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a7", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a7", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a7", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q114.a8", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a8", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a8", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a9", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a9", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a9", .respondeo, .obj3, .directRespondeo => True
  | "I-II.q114.a10", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a10", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a10", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a10", .res4, .sc1, .qualifiedSedContra => True
  | _, _, _, _ => False

/-- Baseline carrier state grounded in `Ω₀` grace transitions (`stepGratia`, `stepActus`, `petrusViator`, `paulusViator`) and `defaultIP`. -/
private def adversarialBaseState : I_II_Q113_Q114_DeGratiaState where
  ip := defaultIP
  ordoModalis := adversarialOrdoModalis
  disputatioEdge := adversarialDisputatioEdge
  iustitiaSecundumSensum := fun _ => (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  iustificatioImpiiEstTransmutatioAdIustitiam :=
    paulusViator.graceAndHabits.sanctifyingGrace = false ∧
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  iustificatioImpiiEstRemissioPeccatorum :=
    (stepGratia paulusViator).graceAndHabits.charity = true
  remissioOffensaeExigitBenevolentiamDei := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  remissioCulpaeExigitGratiaeInfusionem :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  cessatioActusVelTransitusAdAliudVitiumTollitReatum :=
    paulusViator.graceAndHabits.sanctifyingGrace = true
  deusMovetOmniaSecundumPropriamNaturam :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  requiriturMotusLiberiArbitrii := fun s => s = .adultusCumUsuRationis
  fidesEstPrimaConversioMentisAdDeum := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  requiriturMotusFidei := fun m => m = .fidesFormataPerCaritatem
  requiriturMotusContraPeccatum := fun m => m = .detestatioPeccatorumCumProposito
  contritioUniversalisSufficitProOblitis := (stepGratia paulusViator).graceAndHabits.charity = true
  infusioEtRemissio :=
    { idemRe := fun a b =>
        (a = .infusioGratiae ∧ b = .remissioCulpae) ∨ a = b
      differensRatione := fun a b => a ≠ b }
  connumeraturInIustificatione := fun _ =>
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  iustificatioFitInTempore := fun o => o = .inInstantiExInfinitateVirtutisDivinae
  daturUltimumTempusPeccatiEtPrimumInstansGratiae :=
    (stepGratia paulusViator).personId = paulusViator.personId
  daturUltimumInstansPeccati := petrusViator = paulusViator
  gratiaeInfusioEstNaturaliterPrima := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  ordoNaturalisPraeceditMotusInDeumMotumContraPeccatum :=
    (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  motusContraPeccatumPraeceditRemissionemCulpae :=
    (stepGratia paulusViator).graceAndHabits.charity = true
  creatioExNihiloMaximusModusAgendi := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi :=
    omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens ∧
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  iustificatioMaiorGlorificatione :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .exParteOperisEtQuantitatisProportionis }
  animaEstNaturaliterCapaxDeiUtImago :=
    ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  iustificatioEstMiraculosa := fun m => m = .extraordinariaSubitoPraeterConsuetumModumUtPaulus
  homoPotestMereriADeo :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .secundumOrdinationemDivinamEtIusPaternum }
  meritumExigitMotumVoluntarium := petrusViator.statusViae = .inVia
  meritumFacitDeumDebitoremSibiIpsi := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  potestMereriVitamAeternam := fun s => s = .statusGratiae
  nihilAgitUltraSuamVirtutem := paulusViator.graceAndHabits.sanctifyingGrace = false
  mereturVitamAeternamExPrincipio := fun p m =>
    (p = .exGratiaSpiritusSanctiEtAdoptione ∧ m = .exCondigno) ∨
    (p = .exLiberoArbitrioTantum ∧ m = .exCongruo)
  meritumCondignumInGratiaConveniens := petrusViator.graceAndHabits.sanctifyingGrace = true
  caritasEstPrincipalePrincipiumMerendi := petrusViator.graceAndHabits.charity = true
  caritasImperatOmnibusVirtutibusUtFinisUltimus := (stepGratia paulusViator).graceAndHabits.charity = true
  dilectioMaximeFacitActumVoluntarium := petrusViator.graceAndHabits.charity = true
  homoPotestSibiMereriPrimamGratiam := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  principiumMeritiNonCaditSubEodemMerito := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  potestMereriPrimamGratiamAlteri := fun p m =>
    (p = .christusCaputEcclesiae ∧ m = .exCondigno) ∨
    (p = .purusHomoIustus ∧ m = .exCongruo)
  homoPotestSibiMereriReparationemPostLapsum := fun _ =>
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = true
  peccatumMortaleInterrumpitMotionemGratiae :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  homoInGratiaMereturAugmentumGratiaeEtCaritatis := fun _ =>
    petrusViator.graceAndHabits.sanctifyingGrace = true
  motusGratiaeExtenditurAdAugmentum := (stepGratia petrusViator).graceAndHabits.charity = true
  homoPotestMereriPerseverantiam := fun s => s = .perseverantiaGloriaeInPatria
  perseverantiaViaeDependetExSoloMotuDivinoUtPrincipio :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  bonaTemporaliaCaduntSubMerito :=
    { simpliciter := fun r => r = .utInstrumentaAdFinemUltimum
      secundumQuid := fun _ r => r = .secundumSeUtBonaParticularia }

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
    { adversarialBaseState with
      cessatioActusVelTransitusAdAliudVitiumTollitReatum :=
        (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q113_a2 M_counter hB).2.2.1 rfl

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
      potestMereriVitamAeternam := fun _ =>
        (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
      homoPotestSibiMereriPrimamGratiam := fun _ =>
        paulusViator.graceAndHabits.synderesis = true }
  refine ⟨M_counter, ⟨rfl, rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_I_II_q114_a2 M_counter hB).2.1 rfl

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
      requiriturMotusFidei := fun _ =>
        (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
      iustificatioFitInTempore := fun _ =>
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  refine ⟨M_counter, ⟨rfl, fun h => EntitasUniversi.noConfusion h⟩, ?_⟩
  intro hB
  exact (thm_I_II_q113_a4 M_counter hB).2.2.1 rfl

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
      potestMereriPrimamGratiamAlteri := fun _ _ =>
        petrusViator.graceAndHabits.charity = true
      homoPotestMereriPerseverantiam := fun _ =>
        (stepGratia petrusViator).graceAndHabits.sanctifyingGrace = true }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_I_II_q114_a6 M_counter hB).2.2.1 rfl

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
      iustificatioMaiorGlorificatione :=
        { adversarialBaseState.iustificatioMaiorGlorificatione with
          simpliciter := fun _ => (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true }
      homoPotestMereriADeo :=
        { adversarialBaseState.homoPotestMereriADeo with
          simpliciter := fun _ => petrusViator.graceAndHabits.charity = true }
      bonaTemporaliaCaduntSubMerito :=
        { adversarialBaseState.bonaTemporaliaCaduntSubMerito with
          simpliciter := fun _ => omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens } }
  refine ⟨M_counter, ⟨rfl, rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_I_II_q113_a9 M_counter hB).2.2.2.2.1 rfl

end FormalSumma.Mutants.I_II_Q113_Q114_DeGratiaMutants
