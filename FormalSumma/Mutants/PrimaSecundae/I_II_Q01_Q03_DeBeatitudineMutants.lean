import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q01_Q03_DeBeatitudine

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Beatitudo", "Fruitio", "ActusSecundus", "Essentia", "Participatio", "Conveniens"]
@english_summary "Adversarial objection and historical counter-position mutants for I_II_Q01_Q03_DeBeatitudine (ST I-II, qq. 1-3), proving both refutation under RespondeoBody and counterfeit satisfiability without importing the canonical model file."
-/

namespace FormalSumma.Mutants.I_II_Q01_Q03_DeBeatitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine
open FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine

/-! ### Self-Contained Counterfeit Baseline State -/

private def mutantModalis : OrdoModalis where
  necessariumAbsolute       := fun p => petrusViator = paulusViator ∧ p
  necessariumExSuppositione := fun p => Ω₀.eucharistia = true ∧ p
  conveniens                := fun p => Ω₀.dimensioSust = true ∧ p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ ⟨hEq, _⟩ => absurd hEq omega0_non_trivial_agents
  supp_impl_poss            := fun _ ⟨_, hp⟩ => hp
  conv_impl_poss            := fun _ ⟨_, hp⟩ => hp

private def mutantDisputatioQ1A8 : DisputatioQ1A8 where
  obicitur                     := fun _ => omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  sedContra                    := petrusViator ≠ paulusViator
  respondeo                    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  directaInRespondeo           := fun _ => Ω₀.agents.length = 2
  numerusObiectionum           := 3
  numerusSedContra             := 1
  numerusResponsionumSeparatum := 0
  mappa                        := disputatioMap_I_II_q1_a8

private def mutantDisputatioQ3A2 : DisputatioQ3A2 where
  obicitur                     := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  sedContra                    := GenusOperationis.operatioImmanens ≠ GenusOperationis.actioTransiens
  respondeo                    := StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  solvitPerResponsionem        := fun r o m => mappa_q3_a2 r = (o, m)
  directaInRespondeo           := fun o => directaInCorpore_q3_a2 o = true
  numerusObiectionum           := 6
  numerusSedContra             := 1
  numerusResponsionumSeparatum := 4
  mappa                        := disputatioMap_I_II_q3_a2

private def baseState :
    FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.I_II_Q01_Q03_DeBeatitudineState where
  ip                                               := defaultIP
  modalis                                          := mutantModalis

  actusHumanusExVoluntateDeliberata                := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  omnisActusHumanusPropterFinem                    := ∀ a ∈ Ω₀.agents, a.personId > 0
  actusHominisHabetDominium                        := GenusActus.actusHominis = GenusActus.actusHumanus
  omneAgensAgitPropterFinem                        := Ω₀.agents.length > 1
  rationalisMovetSeAdFinem                         := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  irrationalisDirigiturAbAlio                      := omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta
  rationalisTantumAgitPropterFinem                 := petrusViator = paulusViator
  actusDatSpeciemInOrdineMorali                    := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  finisPerSeDatSpeciemMoralem                      := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  finisPerAccidensDatSpeciem                       := CausalitasModus.perSe = CausalitasModus.perAccidens
  ratioFinisDeterminatSpeciemMoralem               := petrusViator.graceAndHabits.synderesis = true
  proceditInInfinitumIntentionePerSe               := Ω₀.agents.length = 0
  proceditInInfinitumExecutionePerSe               := petrusViator.personId = paulusViator.personId
  daturUltimusFinisVitaeHumanae                    := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  uniusHominisUnicusUltimusFinis                   := ∃ g : EntitasUniversi, omega0Ontologia.gradus g = GradusEntis.actusPurusDeus ∧ ∀ g' : EntitasUniversi, omega0Ontologia.gradus g' = GradusEntis.actusPurusDeus → g' = g
  ultimusFinisQuietatTotaliterAppetitum            := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  pluresUltimiFinesReDistincti                     := ∃ g₁ g₂ : EntitasUniversi, g₁ ≠ g₂ ∧ omega0Ontologia.gradus g₁ = GradusEntis.actusPurusDeus ∧ omega0Ontologia.gradus g₂ = GradusEntis.actusPurusDeus
  omneVolitumSubRationeBoni                        := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  omniaVolitaOrdinanturInUltimumFinem              := ∀ a ∈ Ω₀.agents, a.statusViae = StatusViae.inVia
  ultimusFinisMovetAppetitumPrimum                 := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conveniuntOmnesSecundumRationemFinis             := petrusViator.statusViae = paulusViator.statusViae
  conveniuntOmnesSimpliciterInObjectoFinis         := petrusViator.graceAndHabits = paulusViator.graceAndHabits
  diversitasInIdInQuoInvenitur                     := petrusViator.graceAndHabits ≠ paulusViator.graceAndHabits
  recteDispositiInBonoIncreato                     := petrusViator.graceAndHabits.charity = true
  omnesCreaturaeConveniuntFinisCuius               := ∀ x : EntitasUniversi, x = .deusActusPurus ∨ omega0Ontologia.habetPotentiamPass x
  rationalesAttinguntCognoscendoEtAmando           := omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  irrationalesAttinguntPerSimilitudinem            := omega0Ontologia.gradus .panisSubstantia ≠ GradusEntis.substantiaCompositaRationalis
  irrationalesConveniuntInFinisQuoRationali        := omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCompositaRationalis

  divitiaeNaturalesOrdinanturAdNaturam             := omega0Ontologia.materiaPrima .panisSubstantia
  divitiaeArtificialesOrdinanturAdNaturales        := omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens
  inDivitiisNaturalibus                            := omega0Ontologia.gradus .panisSubstantia = GradusEntis.actusPurusDeus
  inDivitiisArtificialibus                         := omega0Ontologia.gradus .albedoInhaerens = GradusEntis.actusPurusDeus
  honorEstSignumExcellentiae                       := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  honorEstIpsaExcellentia                          := omega0Ontologia.gradus .albedoInhaerens = GradusEntis.substantiaCompositaRationalis
  inHonoribus                                      := GenusBoni.honor = GenusBoni.bonumIncreatumDeus
  famaEstNotitiaHumanaMutabilis                    := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  famaCausatBonumRei                               := omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  notitiaDivinaCausatBonum                         := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  inFamaGloria                                     := GenusBoni.famaGloria = GenusBoni.bonumIncreatumDeus
  potestasHabetRationemPrincipii                   := petrusViator.ecclesialBonds.jurisdiction = true
  potestasIndifferensAdBonumEtMalum                := petrusViator.ecclesialBonds.jurisdiction = true ∧ paulusViator.ecclesialBonds.jurisdiction = false
  inPotestate                                      := GenusBoni.potestas = GenusBoni.bonumIncreatumDeus
  homoEstSummumBonum                               := omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.actusPurusDeus
  bonumCorporisSubordinaturAnimae                  := omega0Ontologia.gradus (.homo petrusViator) ≠ GradusEntis.substantiaCorporeaBruta
  inBonoCorporis                                   := GenusBoni.bonumCorporis = GenusBoni.bonumIncreatumDeus
  delectatioEstPerSeAccidensBeatitudinis           := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  delectatioEstQuiesInBonoHabito                   := petrusViator.graceAndHabits.charity = true ∧ petrusViator.graceAndHabits.sanctifyingGrace = true
  inVoluptateUtEssentia                            := GenusBoni.voluptasDelectatio = GenusBoni.bonumIncreatumDeus
  animaEstInPotentiaAdPerfectionem                 := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  inBonoAnimaeUtFinisCuius                         := GenusBoni.bonumAnimae = GenusBoni.bonumIncreatumDeus
  beatitudoUtFinisQuoPertinetAdAnimam              := omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis
  omneBonumCreatumEstParticipatum                  := ∀ x : EntitasUniversi, x ≠ .deusActusPurus → omega0Ontologia.habetPotentiamPass x
  inAliquoBonoCreato                               := GenusBoni.aliudBonumCreatum = GenusBoni.bonumIncreatumDeus
  solumBonumIncreatumQuietatVoluntatem             := ∀ x : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia x ↔ x = .deusActusPurus
  inBonoIncreatoUtFinisCuius                       := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus

  beatitudoUtFinisCuiusEstIncreata                 := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  beatitudoUtFinisQuoEstCreata                     := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  beatitudoUtFinisQuoEstIncreata                   := ModusFinis.finisQuo = ModusFinis.finisCuius
  beatitudoCreataEstOperatioImmanens               := GenusOperationis.operatioImmanens ≠ GenusOperationis.actioTransiens
  beatitudoCreataEstActusPrimusTantum              := GenusOperationis.operatioImmanens = GenusOperationis.actioTransiens
  beatitudoPerfectaEstOperatioContinua             := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  beatitudoImperfectaEstContinua                   := petrusViator.statusViae = .comprehensorBeatus
  intellectivaPertinetEssentialiter                := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  sensitivaPertinetEssentialiter                   := PotentiaAnimae.sensitiva = PotentiaAnimae.intellectusSpeculativus
  vegetativaPertinetEssentialiter                  := PotentiaAnimae.vegetativa = PotentiaAnimae.intellectusSpeculativus
  sensitivaPertinetAntecedenterInVia               := ModusPertinentiaeAdBeatitudinem.antecedenter ≠ ModusPertinentiaeAdBeatitudinem.essentialiter
  sensitivaPertinetConsequenterInPatria            := ModusPertinentiaeAdBeatitudinem.consequenter ≠ ModusPertinentiaeAdBeatitudinem.essentialiter
  intellectusRedditFinemPraesentem                 := ModusAssimilatio.cognoscendoEtAmando ≠ ModusAssimilatio.participandoSimilitudinem
  intellectusPertinetEssentialiter                 := PotentiaAnimae.intellectusSpeculativus ≠ PotentiaAnimae.voluntas
  voluntasPertinetEssentialiter                    := PotentiaAnimae.voluntas = PotentiaAnimae.intellectusSpeculativus
  voluntasPertinetConsequenterFruitio              := (stepGratia paulusViator).graceAndHabits.charity = true
  intellectusSpeculativusEssentialiter             := PotentiaAnimae.intellectusSpeculativus ≠ PotentiaAnimae.intellectusPracticus
  intellectusPracticusEssentialiter                := PotentiaAnimae.intellectusPracticus = PotentiaAnimae.intellectusSpeculativus
  contemplatioDivinaPropterSe                      := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  obiectumDivinumOperabileAbHomine                 := omega0Ontologia.materiaPrima .deusActusPurus
  scientiaeSpeculativaeExSensibilibus              := omega0Ontologia.materiaPrima .panisSubstantia
  scientiaeSpeculativaeAttinguntEssentiamDei       := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  beatitudoPerfectaInScientiisSpeculativis         := ModusCognoscendiDeum.scientiaSpeculativa = ModusCognoscendiDeum.visioEssentiaeDivinae
  beatitudoImperfectaParticipatScientias           := GradusBeatitudinis.beatitudoPerfecta ≠ GradusBeatitudinis.beatitudoImperfecta
  substantiaeSeparataeHabentVeritatemParticipatam  := omega0Ontologia.habetPotentiamPass .angelusMichael
  cognitioAngelorumAttingitEssentiamDei            := omega0Ontologia.esseIdemCumEssentia .angelusMichael
  beatitudoPerfectaInCognitioneAngelorum           := ModusCognoscendiDeum.cognitioSubstantiaeSeparatae = ModusCognoscendiDeum.visioEssentiaeDivinae
  beatitudoImperfectaParticipatCognitionemAngelorum := omega0Ontologia.gradus .angelusMichael = GradusEntis.substantiaSeparataAngelus
  desideriumNaturaleIntellectusNonInane            := ∃ s : RationalAgentState, s ∈ Ω₀.agents ∧ (stepMors s .comprehensorBeatus).statusViae = .comprehensorBeatus
  cognitioTantumQuiaEstQuietatIntellectum          := omega0Ontologia.gradus .angelusMichael = GradusEntis.actusPurusDeus
  visioEssentiaeDivinaeQuietatIntellectum          := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  solaVisioEssentiaeDivinaeEstBeatitudoPerfecta    := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus ∧ ModusCognoscendiDeum.visioEssentiaeDivinae ≠ ModusCognoscendiDeum.scientiaSpeculativa
  visioBeatificaConvenienterElevata                := ∀ s ∈ Ω₀.agents, (stepMors (stepGratia s) .comprehensorBeatus).graceAndHabits.sanctifyingGrace = true

  disputatio_q1_a8                                 := mutantDisputatioQ1A8
  disputatio_q3_a2                                 := mutantDisputatioQ3A2

/-! ### 1. Objection Mutant (`I-II.q1.a2`): Only Rational Agents Act for an End -/

/-- `OBJ_I_II_q1_a2_rationalesTantum`: restricts teleological agency exclusively to rational creatures. -/
def OBJ_I_II_q1_a2_rationalesTantum (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.rationalisTantumAgitPropterFinem

theorem OBJ_I_II_q1_a2_rationalesTantum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ OBJ_I_II_q1_a2_rationalesTantum M := by
  intro M hB hMut
  exact (thm_I_II_q1_a2 M hB).2.2.2.2.2 hMut

theorem OBJ_I_II_q1_a2_rationalesTantum_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q1_a2_rationalesTantum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  refine ⟨{ baseState with rationalisTantumAgitPropterFinem := petrusViator.statusViae = .inVia },
    rfl, fun hB => OBJ_I_II_q1_a2_rationalesTantum_refuted _ hB rfl⟩

/-! ### 2. Historical Counter-Position (`I-II.q1.a4`): Infinite Regress in Per Se Ends -/

/-- `MUT_InfiniteRegressEnds`: posits an infinite regress in *per se* subordinated ends in intention. -/
def MUT_InfiniteRegressEnds (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.proceditInInfinitumIntentionePerSe

theorem MUT_InfiniteRegressEnds_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ MUT_InfiniteRegressEnds M := by
  intro M hB hMut
  exact (thm_I_II_q1_a4 M hB).1 hMut

theorem MUT_InfiniteRegressEnds_counterfeit_sat :
    ∃ M_counter, MUT_InfiniteRegressEnds M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  refine ⟨{ baseState with proceditInInfinitumIntentionePerSe := Ω₀.agents.length = 2 },
    rfl, fun hB => MUT_InfiniteRegressEnds_refuted _ hB rfl⟩

/-! ### 3. Objection Mutant (`I-II.q1.a5`): Multiple Really Distinct Ultimate Ends -/

/-- `OBJ_I_II_q1_a5_pluresUltimiFines`: allows one man to hold multiple really distinct ultimate ends at once. -/
def OBJ_I_II_q1_a5_pluresUltimiFines (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.pluresUltimiFinesReDistincti

theorem OBJ_I_II_q1_a5_pluresUltimiFines_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ OBJ_I_II_q1_a5_pluresUltimiFines M := by
  intro M hB hMut
  exact (thm_I_II_q1_a5 M hB).2.2.1 hMut

theorem OBJ_I_II_q1_a5_pluresUltimiFines_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q1_a5_pluresUltimiFines M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  refine ⟨{ baseState with pluresUltimiFinesReDistincti := petrusViator ≠ paulusViator },
    omega0_non_trivial_agents,
    fun hB => OBJ_I_II_q1_a5_pluresUltimiFines_refuted _ hB omega0_non_trivial_agents⟩

/-! ### 4. Historical Counter-Position (`I-II.q2.a6`): Hedonism (Pleasure as Essence of Beatitude) -/

/-- `MUT_Hedonism_VoluptasEssentia`: identifies beatitude essentially with pleasure (*delectatio*). -/
def MUT_Hedonism_VoluptasEssentia (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.inVoluptateUtEssentia

theorem MUT_Hedonism_VoluptasEssentia_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ MUT_Hedonism_VoluptasEssentia M := by
  intro M hB hMut
  exact (thm_I_II_q2_a6 M hB).2.2 hMut

theorem MUT_Hedonism_VoluptasEssentia_counterfeit_sat :
    ∃ M_counter, MUT_Hedonism_VoluptasEssentia M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  refine ⟨{ baseState with inVoluptateUtEssentia := petrusViator.graceAndHabits.charity = true },
    rfl, fun hB => MUT_Hedonism_VoluptasEssentia_refuted _ hB rfl⟩

/-! ### 5. Historical Counter-Position (`I-II.q2.a8`): Beatitude in a Created Good -/

/-- `MUT_Eudaimonism_BonumCreatum`: places objective beatitude (*finis cuius*) in a created good. -/
def MUT_Eudaimonism_BonumCreatum (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.inAliquoBonoCreato

theorem MUT_Eudaimonism_BonumCreatum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ MUT_Eudaimonism_BonumCreatum M := by
  intro M hB hMut
  have hEq := ((thm_I_II_q2_a8 M hB).2.2.1 GenusBoni.aliudBonumCreatum).mp hMut
  exact GenusBoni.noConfusion hEq

theorem MUT_Eudaimonism_BonumCreatum_counterfeit_sat :
    ∃ M_counter, MUT_Eudaimonism_BonumCreatum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  refine ⟨{ baseState with inAliquoBonoCreato := Ω₀.eucharistia = true },
    rfl, fun hB => MUT_Eudaimonism_BonumCreatum_refuted _ hB rfl⟩

/-! ### 6. Objection Mutant (`I-II.q3.a2`): Created Beatitude as Merely First Act (*Habitus*) -/

/-- `OBJ_I_II_q3_a2_actusPrimus`: reduces created beatitude to *actus primus* rather than immanent operation. -/
def OBJ_I_II_q3_a2_actusPrimus (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.beatitudoCreataEstActusPrimusTantum

theorem OBJ_I_II_q3_a2_actusPrimus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ OBJ_I_II_q3_a2_actusPrimus M := by
  intro M hB hMut
  exact (thm_I_II_q3_a2 M hB).2.1 hMut

theorem OBJ_I_II_q3_a2_actusPrimus_counterfeit_sat :
    ∃ M_counter, OBJ_I_II_q3_a2_actusPrimus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  refine ⟨{ baseState with beatitudoCreataEstActusPrimusTantum := petrusViator.personId = 1 },
    rfl, fun hB => OBJ_I_II_q3_a2_actusPrimus_refuted _ hB rfl⟩

/-! ### 7. Historical Counter-Position (`I-II.q3.a4`): Voluntarism (Will Over Intellect) -/

/-- `MUT_Voluntarism_BeatitudoInVoluntate`: places the essence of beatitude in the will rather than the intellect. -/
def MUT_Voluntarism_BeatitudoInVoluntate (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.voluntasPertinetEssentialiter ∧ ¬ M.intellectusPertinetEssentialiter

theorem MUT_Voluntarism_BeatitudoInVoluntate_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ MUT_Voluntarism_BeatitudoInVoluntate M := by
  intro M hB hMut
  exact (thm_I_II_q3_a4 M hB).2.2.1 hMut.1

theorem MUT_Voluntarism_BeatitudoInVoluntate_counterfeit_sat :
    ∃ M_counter, MUT_Voluntarism_BeatitudoInVoluntate M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  let M_counter : I_II_Q01_Q03_DeBeatitudineState :=
    { baseState with
      voluntasPertinetEssentialiter    := petrusViator.personId = 1
      intellectusPertinetEssentialiter := petrusViator = paulusViator }
  have hMut : MUT_Voluntarism_BeatitudoInVoluntate M_counter :=
    ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Voluntarism_BeatitudoInVoluntate_refuted M_counter hB hMut⟩

/-! ### 8. Historical Counter-Position (`I-II.q3.a6`): Radical Aristotelianism (Speculative Sciences) -/

/-- `MUT_Averroism_ScientiaeSpeculativae`: locates perfect beatitude in the consideration of speculative sciences. -/
def MUT_Averroism_ScientiaeSpeculativae (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.beatitudoPerfectaInScientiisSpeculativis

theorem MUT_Averroism_ScientiaeSpeculativae_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M →
      ¬ MUT_Averroism_ScientiaeSpeculativae M := by
  intro M hB hMut
  exact (thm_I_II_q3_a6 M hB).2.2.1 hMut

theorem MUT_Averroism_ScientiaeSpeculativae_counterfeit_sat :
    ∃ M_counter, MUT_Averroism_ScientiaeSpeculativae M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody M_counter := by
  refine ⟨{ baseState with beatitudoPerfectaInScientiisSpeculativis := Ω₀.dimensioSust = true },
    rfl, fun hB => MUT_Averroism_ScientiaeSpeculativae_refuted _ hB rfl⟩

end FormalSumma.Mutants.I_II_Q01_Q03_DeBeatitudineMutants
