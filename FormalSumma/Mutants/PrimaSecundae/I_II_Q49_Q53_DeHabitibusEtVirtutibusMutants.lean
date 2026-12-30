import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q49_Q53_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "ActusPurus", "PotentiaPassiva", "Ratio", "Virtus", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Adversarial objection and historical counter-position mutants for I_II_Q49_Q53_DeHabitibusEtVirtutibus (ST I-II, qq. 49-53), proving both refutation under RespondeoBody and counterfeit satisfiability without importing the canonical model file."
-/

namespace FormalSumma.Mutants.I_II_Q49_Q53_DeHabitibusEtVirtutibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q49_Q53_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus

/-! ### Self-Contained Counterfeit Baseline State -/

private def mutantModalis : OrdoModalis where
  necessariumAbsolute       := fun p => petrusViator = paulusViator ∧ p
  necessariumExSuppositione := fun p => Ω₀.eucharistia = true ∧ p
  conveniens                := fun p => Ω₀.dimensioSust = true ∧ p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ ⟨hEq, _⟩ => absurd hEq omega0_non_trivial_agents
  supp_impl_poss            := fun _ ⟨_, hp⟩ => hp
  conv_impl_poss            := fun _ ⟨_, hp⟩ => hp

private def mutantDistinctioHabitus : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => Ω₀.agents.length = 2
  differensRatione := fun r₁ r₂ => r₁.nomen ≠ r₂.nomen

private def baseState :
    FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.I_II_Q49_Q53_DeHabitibusEtVirtutibusState where
  ip                                 := defaultIP

  U                                  := EntitasUniversi
  onto                               := omega0Ontologia
  modalis                            := mutantModalis
  deus                               := .deusActusPurus
  habitusExemplar                    := .albedoInhaerens
  distinctioHabitusInSeEtParticipatio := mutantDistinctioHabitus

  habitusInCorporeQual               :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r m =>
        (r = .secundarioUtInstrumentumAnimae ∧ m = .dispositioAdOperationem) ∨
        (r = .imperfecteQuiaCausaeMutabiles ∧ m = .dispositioAdFormamAnimam) }
  habitusInEssentiaAnimaeQual        :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .perParticipationemNaturaeDivinaeGratia ∧
        petrusViator.graceAndHabits.sanctifyingGrace = true }
  augmentumPerAdditionemQual         :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r m =>
        r = .extensioAdPluraObiecta ∧ m = .secundumFormamInSe }

  hasDisputatioEdge                  := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode                  := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts                   := fun a =>
    ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_II_q49_a2                  := disputatioOf .I_II_q49_a2
  target_q49_a2                      := disputatioTarget_I_II_q49_a2
  directResp_q49_a2                  := fun o => o = .obj2
  graph_I_II_q51_a3                  := disputatioOf .I_II_q51_a3
  target_q51_a3                      := disputatioTarget_Res0
  directResp_q51_a3                  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3
  graph_I_II_q51_a4                  := disputatioOf .I_II_q51_a4
  rel_q51_a4                         := disputatioRel_I_II_q51_a4
  graph_I_II_q52_a3                  := disputatioOf .I_II_q52_a3
  target_q52_a3                      := disputatioTarget_Res0
  directResp_q52_a3                  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3

  habitusDerivaturAbHabendo          := fun _ => omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens
  habitusMoralisEstQualitas          := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  habitusTantumPraedicamentumVestitus := petrusViator = paulusViator

  qualitasImplicatModumSubstantiae   := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  distinctioSpeciesQualitatis        := fun _ => Ω₀.agents.length = 2
  habitusEtDispositioInPrimaSpecie   := petrusViator.graceAndHabits.acquiredJustice = true
  habitusDiffertADispDifficileMobile := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  habitusConveniensNaturaeBonus      := petrusViator.graceAndHabits.charity = true
  habitusNonConveniensNaturaeMalus   := paulusViator.graceAndHabits.charity = false

  habitusImportatOrdinemAdActum      := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  naturaOrdinaturAdOperationem       := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  habitusInPotentiaPrincipaliterAdAct := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  habitusCarensOmniOrdineAdActum     := omega0Ontologia.habetPotentiamPass .deusActusPurus

  conditioNecessitatisHabitus        := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  necessariumEstAliquibusHabereHab   := ∃ a ∈ Ω₀.agents, omega0Ontologia.habetPotentiamPass (.homo a)
  habitusInActuPuroDeo               := omega0Ontologia.habetPotentiamPass .deusActusPurus

  nullusHabitusOpPrincipaliterInCorp := omega0Ontologia.gradus (.homo petrusViator) ≠ GradusEntis.substantiaCorporeaBruta
  habitusFormaeUtSanitasImperfecti   := omega0Ontologia.materiaPrima .panisSubstantia
  alexanderNegavitHabitusInCorpore   := omega0Ontologia.gradus .panisSubstantia = GradusEntis.actusPurusDeus

  habitusOperativusInPotentiisAnimae := petrusViator.graceAndHabits.synderesis = true
  gratiaUtHabitusInEssentiaAnimae    := petrusViator.graceAndHabits.sanctifyingGrace = true
  habitusHumanusNatInEssentiaAnimae  := paulusViator.graceAndHabits.sanctifyingGrace = true

  habitusInPotentiaSensitiva         := fun m =>
    m = .exImperioRationis ∧
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  brutaHabentHabitusProprieDictos    := omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCompositaRationalis

  intellectusPossibilisUnicusAverr   := petrusViator.personId = paulusViator.personId
  habitusScientiaeInIntellectuPoss   := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  intelligereEstPropriusActusIntell  := omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis

  voluntasPotentiaRationalisAdMulta  := petrusViator.graceAndHabits ≠ paulusViator.graceAndHabits
  habitusEstQuoQuisUtiturCumVoluerit := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  habitusInVoluntate                 := petrusViator.graceAndHabits.charity = true

  angeliCarensPotentiaMateriali      := ¬ omega0Ontologia.materiaPrima .angelusMichael
  angeliHabentPotentiamIntellectivam := omega0Ontologia.habetPotentiamPass .angelusMichael
  habitusOperativiInAngelis          := omega0Ontologia.gradus .angelusMichael = GradusEntis.substantiaSeparataAngelus
  habitusAdEsseNaturaleInAngelis     := omega0Ontologia.materiaPrima .angelusMichael

  origoNaturalisHabitus              := fun o => o ≠ .totaliterANaturaInHomine ∧ Ω₀.agents.length = 2
  intellectusPrincipiorumInchoative  := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  seminaVirtutumNaturaliaInAppetitu  := paulusViator.graceAndHabits.synderesis = true

  agensMereActivumAcquiritHabitum    := omega0Ontologia.habetPotentiamPass .deusActusPurus
  habitusExActibusInMoventeMoto      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  multiplicitasActuumCausatHabitum   := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true

  activumDebetTotaliterVincerePass   := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  virtusMoralisGeneraturUnoActu      := paulusViator.graceAndHabits.acquiredJustice = true
  scientiaPotestGenerariUnoActuInt   := petrusViator.graceAndHabits.synderesis = true
  opinioEtMemoriaGeneranturUnoActu   := paulusViator.graceAndHabits.charity = true

  habitusInfusiADeo                  := fun _ => (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  habitusAdBeatitudinemExceduntNat   := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  deusPotestProducereSineSecCausis   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  augmentumTransferturAnalogice      := AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum
  formaSubstantialisEtIndivRecMagMin := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  habitusAugentur                    := fun _ => petrusViator.graceAndHabits.charity = true

  augmentumPerAdditionemFormae       := petrusViator = paulusViator
  augmentumPerProfundioremPartic     := (stepGratia paulusViator).graceAndHabits.charity = true

  similesActusSimilesHabitusCausant  := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  quilibetActusAugetHabitum          := (stepActus paulusViator false false).graceAndHabits.acquiredJustice = true
  actusProportionatusAugetAutDisp    := (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true
  actusRemissiorDisponitAdDiminut    := (stepActus petrusViator false true).graceAndHabits.charity = false

  corruptioHabitusModi               := fun _ => CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  habitusCorporalesCorrumpUtroque    := omega0Ontologia.materiaPrima (.homo petrusViator)
  habitusScientiaeCorruptioPerFalsam := petrusViator.personId ≠ paulusViator.personId
  habitusAppetitiviPerIudiciumContr  := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  habitusPrimorumPrincipIncorrupt    := ∀ a ∈ Ω₀.agents, (stepActus a false true).graceAndHabits.synderesis = true

  habitusDiminuiturUtAugetur         := Ω₀.agents.length = 2
  diminutioEstViaAdCorruptionem      := (stepActus petrusViator false true).graceAndHabits.charity = false
  habitusPrimorumPrincipDiminuitur   := (stepActus petrusViator false true).graceAndHabits.synderesis = false

  cessatioAbActuCorrumpitPerSe       := CausalitasModus.perSe = CausalitasModus.perAccidens
  cessatioAbActuPerAccidensRemovens  := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  cessatioExponitPassionesEtPhantasm := paulusViator.graceAndHabits.acquiredJustice = false

/-! ### 1. Objection Mutant (`I-II.q49.a4`): Habits Exist in God (`ActusPurus`) -/

/-- `OBJ_I_II_q49_a4_habitusInDeo`: attributes habits to God (`ActusPurus`), contrary to the potency condition. -/
def OBJ_I_II_q49_a4_habitusInDeo (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.habitusInActuPuroDeo

theorem OBJ_I_II_q49_a4_habitusInDeo_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_I_II_q49_a4_habitusInDeo M := by
  intro M hB hMut
  exact (thm_I_II_q49_a4 M hB).2.2.2.2.1 hMut

theorem OBJ_I_II_q49_a4_habitusInDeo_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q49_a4_habitusInDeo M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  refine ⟨{ baseState with habitusInActuPuroDeo := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus },
    rfl, fun hB => OBJ_I_II_q49_a4_habitusInDeo_refuted _ hB rfl⟩

/-! ### 2. Historical Counter-Position (`I-II.q50.a4`): Averroist Monopsychism -/

/-- `MUT_Averroes_IntellectusUnicus`: posits a single separate possible intellect shared by all humans. -/
def MUT_Averroes_IntellectusUnicus (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.intellectusPossibilisUnicusAverr

theorem MUT_Averroes_IntellectusUnicus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_Averroes_IntellectusUnicus M := by
  intro M hB hMut
  exact (thm_I_II_q50_a4 M hB).1 hMut

theorem MUT_Averroes_IntellectusUnicus_counterfeit_sat :
    ∃ M_counter, MUT_Averroes_IntellectusUnicus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  refine ⟨{ baseState with intellectusPossibilisUnicusAverr := Ω₀.agents.length = 2 },
    rfl, fun hB => MUT_Averroes_IntellectusUnicus_refuted _ hB rfl⟩

/-! ### 3. Objection Mutant (`I-II.q50.a3`): Brutes Possess Habits Properly So Called -/

/-- `OBJ_I_II_q50_a3_brutaHabitusProprii`: attributes proper operative habits to irrational brute animals. -/
def OBJ_I_II_q50_a3_brutaHabitusProprii (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.brutaHabentHabitusProprieDictos

theorem OBJ_I_II_q50_a3_brutaHabitusProprii_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_I_II_q50_a3_brutaHabitusProprii M := by
  intro M hB hMut
  exact (thm_I_II_q50_a3 M hB).2.2.1 hMut

theorem OBJ_I_II_q50_a3_brutaHabitusProprii_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q50_a3_brutaHabitusProprii M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  refine ⟨{ baseState with brutaHabentHabitusProprieDictos := omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta },
    rfl, fun hB => OBJ_I_II_q50_a3_brutaHabitusProprii_refuted _ hB rfl⟩

/-! ### 4. Objection Mutant (`I-II.q51.a3`): Moral Virtue Generated by a Single Act -/

/-- `OBJ_I_II_q51_a3_virtusMoralisUnoActu`: claims a single act suffices to generate acquired moral virtue. -/
def OBJ_I_II_q51_a3_virtusMoralisUnoActu (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.virtusMoralisGeneraturUnoActu

theorem OBJ_I_II_q51_a3_virtusMoralisUnoActu_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_I_II_q51_a3_virtusMoralisUnoActu M := by
  intro M hB hMut
  exact (thm_I_II_q51_a3 M hB).2.1 hMut

theorem OBJ_I_II_q51_a3_virtusMoralisUnoActu_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q51_a3_virtusMoralisUnoActu M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  refine ⟨{ baseState with virtusMoralisGeneraturUnoActu := petrusViator.graceAndHabits.acquiredJustice = true },
    rfl, fun hB => OBJ_I_II_q51_a3_virtusMoralisUnoActu_refuted _ hB rfl⟩

/-! ### 5. Historical Counter-Position (`I-II.q52.a2`): Intensive Increase by Form Addition -/

/-- `MUT_AugmentumPerAdditionemFormae`: treats intensive habit increase as adding form to form. -/
def MUT_AugmentumPerAdditionemFormae (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.augmentumPerAdditionemFormae

theorem MUT_AugmentumPerAdditionemFormae_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_AugmentumPerAdditionemFormae M := by
  intro M hB hMut
  exact (thm_I_II_q52_a2 M hB).1 hMut

theorem MUT_AugmentumPerAdditionemFormae_counterfeit_sat :
    ∃ M_counter, MUT_AugmentumPerAdditionemFormae M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  refine ⟨{ baseState with augmentumPerAdditionemFormae := petrusViator ≠ paulusViator },
    omega0_non_trivial_agents,
    fun hB => MUT_AugmentumPerAdditionemFormae_refuted _ hB omega0_non_trivial_agents⟩

/-! ### 6. Objection Mutant (`I-II.q53.a3`): Cessation from Act Corrupts Habits *Per Se* -/

/-- `OBJ_I_II_q53_a3_cessatioPerSeCorrumpit`: holds that mere cessation from act corrupts habits *per se*. -/
def OBJ_I_II_q53_a3_cessatioPerSeCorrumpit (M : I_II_Q49_Q53_DeHabitibusEtVirtutibusState) : Prop :=
  M.cessatioAbActuCorrumpitPerSe

theorem OBJ_I_II_q53_a3_cessatioPerSeCorrumpit_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_I_II_q53_a3_cessatioPerSeCorrumpit M := by
  intro M hB hMut
  exact (thm_I_II_q53_a3 M hB).1 hMut

theorem OBJ_I_II_q53_a3_cessatioPerSeCorrumpit_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q53_a3_cessatioPerSeCorrumpit M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  refine ⟨{ baseState with cessatioAbActuCorrumpitPerSe := CausalitasModus.perSe ≠ CausalitasModus.perAccidens },
    fun h => CausalitasModus.noConfusion h,
    fun hB => OBJ_I_II_q53_a3_cessatioPerSeCorrumpit_refuted _ hB (fun h => CausalitasModus.noConfusion h)⟩

end FormalSumma.Mutants.I_II_Q49_Q53_DeHabitibusEtVirtutibusMutants
