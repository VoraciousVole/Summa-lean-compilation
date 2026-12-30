import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q103_Q106_DeGubernatione

/-!
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "PerSe", "PerAccidens", "Virtus", "Simpliciter", "SecundumQuid", "PotentiaActiva", "UltimusFinis", "Substantia", "Possibile"]
@english_summary "Independent Adversarial Verifier for ST I, qq. 103-106 (I_Q103_Q106_DeGubernatione). Defines 5 distinct doctrinal and structural mutants (ancient fortuitous world, deistic self-conservation without annihilability, occasionalism, bottom-up angelic illumination, and non-bijective Disputatio collapse) without importing the Model module, proving both refutation by RespondeoBody and counterfeit satisfiability."
-/

namespace FormalSumma.Mutants.I_Q103_Q106_DeGubernationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q103_Q106_DeGubernatione
open FormalSumma.Adjudicated.I_Q103_Q106_DeGubernatione

/-- Local baseline modality for constructing counterfeit states without importing the Model module. -/
private def counterfeitModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local baseline law for constructing counterfeit states without importing the Model module. -/
private def counterfeitLex : Lex Bool where
  estOrdinatioRationis := True
  adBonumCommune       := True
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => True

/-- Baseline state matching the signature of `I_Q103_Q106_DeGubernationeState`, locally constructed
for single-axis mutant perturbations. -/
private def baselineCounterState : I_Q103_Q106_DeGubernationeState where
  ip := defaultIP
  U                  := EntitasUniversi
  onto               := omega0Ontologia
  modalis            := counterfeitModalis
  Actus              := Bool
  lexDivina          := counterfeitLex
  Obiectum           := EntitasUniversi
  Species            := EntitasUniversi
  illuminatioMedium  := ⟨EntitasUniversi.deusActusPurus, EntitasUniversi.angelusMichael⟩
  deus               := EntitasUniversi.deusActusPurus
  creaturaRationalis := EntitasUniversi.homo petrusViator
  creaturaMaterialis := EntitasUniversi.panisSubstantia
  angelusSuperior    := EntitasUniversi.angelusMichael
  angelusInferior    := EntitasUniversi.angelusMichael
  effectusContingens := EntitasUniversi.homo paulusViator
  hasDisputatioEdge            := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode            := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts             := fun a =>
    ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_q103_a4              := disputatioOf .I_q103_a4
  target_q103_a4               := disputatioTarget_I_q103_a4
  directResp_q103_a4_satisfies := fun o => o = .obj3
  graph_I_q105_a8              := disputatioOf .I_q105_a8
  target_q105_a8               := disputatioTarget_I_q105_a8
  directResp_q105_a8_satisfies := fun _ => True
  mundusRegiturFortuito                      := False
  mundusGubernaturAbAliquo                   := True
  inNaturaSemperAutInPluriumBonum            := True
  ordoCertusSignumGubernationis              := True
  bonitasDivinaProduxitEtPerducitAdFinem     := True
  resNaturalesDirectaeUtSagitta              := True
  stabileEtMotusIndigentGubernatione         := True
  necessitasNaturalisImpressioDeiNonViolenta := True
  finisRespondetPrincipio                    := True
  principiumRerumExtrinsecumDeus             := True
  finisGubernationisExtraMundum              := True
  bonumUniversalePerEssentiamDeus            := True
  bonumCreatumPerParticipationem             := True
  finisUtHabitusEtRepraesentatus             := True
  ordoUniversiFinisProximusNonUltimus        := True
  mundusGubernaturAbUno                      := True
  gubernatioOptimaAbUno                      := True
  unitasPertinetAdRationemBoni               := True
  intentioGubernantisPaxEtUnitas             := True
  perSeUnumMeliorCausaUnitatisQuamMulti      := True
  difformitasMotuumExDiversitateMobilium     := True
  contrariaConveniuntInFiniUltimo            := True
  essentialiterBonoNullaAdditio              := True
  effectusGubernationisSecundumModum         := fun _ => True
  effectusUnusExParteFinisAssimilatio        := True
  conservatioRerumInBono                     := True
  motioRerumAdBonum                          := True
  effectusInParticulariInnumerabiles         := True
  ordoUniversiIncluditConservationemEtMotionem := True
  omniaSubdunturDivinaeGubernationi          := True
  deusCausaUniversalisTotiusEntis            := True
  nihilNonOrdinatumInDivinamBonitatem        := True
  inferioraCorruptibiliaEtHumanaSubduntur    := True
  casualiaSubOrdineSuperiori                 := True
  irrationaliaAgunturNonAguntPerSe           := True
  creaturaRationalisRegiturEtGubernatSeipsam := True
  deusImmediateGubernatQuantumAdRationem     := True
  deusMediateGubernatQuantumAdExecutionem    := True
  creaturaeCausaeBonitatisInAliis            := True
  providentiaNonDivisaUtPlato                := True
  mediatioExDignitateNonExDefectu            := True
  praeterOrdinemQual                         :=
    ⟨fun _ => False, fun r _ => r = .ordoParticularisSecundaeCausae⟩
  causaImpediensReduciturAdPrimamCausam      := True
  nihilTotaliterMalum                        := True
  casualeEtContingensRespectuCausaeProximae  := True
  resistentiaOrdiniQual                      :=
    ⟨fun _ => False, fun r _ => r = .ordoParticularisSecundaeCausae⟩
  omneAgensTenditInBonum                     := True
  omnisInclinatioImpressioPrimiMoventis      := True
  peccatorContranititurParticulariBono       := True
  resContrariaeImpugnantOrdinemParticularem  := True
  creaturaeIndigentConservationePerSe        := True
  conservatioIndirectaOmnibusNecessaria      := False
  causaFiendiVsCausaEssendi                  := True
  creaturaAdDeumUtAerAdSolem                 := True
  potentiaAdNonEsseMagisInDeoSubtrahente     := True
  incommunicabileCreaturaeSubsistereSineDeo  := True
  conservatioContinuatioActionisSineMotu     := True
  deusConservatQuasdamMediantibusCausis      := True
  deusPrincipalisConservatorOmnium           := True
  creaturaNonPotestConservareSeipsam         := True
  creaturaConservatFormamSineNovaMutatione   := True
  deusProduxitResExLiberaVoluntate           := True
  deusAgitExNecessitateNaturae               := False
  deusPotestAnnihilare                       := True
  annihilatioPerCessationemInfluxusNonActionem := True
  annihilatioSineDetrimentoDivinaeBonitatis  := True
  aliquidAnnihilatur                         := False
  creaturaeImmaterialesSinePotentiaAdNonEsse := True
  creaturaeMaterialesManentSecundumMateriam  := True
  annihilatioNonManifestatGratiam            := True
  conservatioPerpetuaCreaturarum             := True
  duratioInfinitaExInfinitaVirtuteDei        := True
  formaeEtAccidentiaManentInPotentiaMateriae := True
  deusImmediateMovetMateriamAdFormam                 := True
  potentiaPassivaSubVirtuteActiva                    := True
  assimilatioPerVirtualemContinentiam                := True
  angeliImprimuntFormasPerSeSineSeminibus            := False
  deusCognoscitRationesPropriasOmniumFormarum        := True
  deusOrdinansCausasSecundasPotestSineIpsas          := True
  deusImmediateMovetQuodcumqueCorpus                 := True
  motusCorporisConsequiturAutTenditAdFormam          := True
  tactusVirtualisSineTactuCorporali                  := True
  deusMovetUtDesideratumEtNotumASeipso               := True
  potentiaInfinitaNonInMagnitudineMovetInTempore     := True
  deusImmediateMovetIntellectumCreatum               := True
  deusDatVirtutemIntelligendi                        := True
  deusImprimitSpeciesIntelligibiles                  := True
  operatioIntellectualisADeoUtPrimaCausa             := True
  movetIntellectumSineVisioneEssentiaePerSimilitudines := True
  deusMovetVoluntatemUtObiectumEtInterius            := True
  solusDeusBonumUniversale                           := True
  solusDeusCausatVirtutemVolendi                     := True
  motioDivinaNonCogitVoluntatem                      := True
  moveriExSeNonRepugnatMoveriADeo                    := True
  ratioMeritiEtDemeritiSalva                         := True
  deusOperaturInOmniOperante                         := True
  occasionalismusImpossibilis                        := True
  creaturaeHabentPropriamOperationem                 := True
  deusOperaturTripliciterFinisAgensForma             := True
  unaActioAPrimoEtSecundoAgente                      := True
  deusPotestContraOrdinemPrimaeCausae                := False
  deusPotestPraeterOrdinemCausarumSecundarum         := True
  miraculumEstContraNaturam                          := False
  deusMutaturFaciendoMiracula                        := False
  miraculumCausaSimpliciterOccultaOmnibus            := True
  creatioEtIustificatioProprieMiracula               := False
  miraculumExceditFacultatemEtConsuetudinemNaturae   := True
  scientiaApostolorumManifestaInEffectibus           := True
  miraculumDiciturComparatumAdNaturamNonAdDeum       := True
  gradusMiraculorumDistincti                         := fun _ => True
  unusAngelusIlluminatAlium                          := True
  illuminatioFortificandoVirtutemIntellectivam       := True
  illuminatioProponendoVeritatemParticulatam         := True
  omnesAngeliVidentEssentiamDei                      := True
  superiorAngelusCognoscitPluraInDeo                 := True
  angelusTraditLumenNaturaeGratiaeVelGloria          := False
  angelusMovetVoluntatemExPartePotentiae             := False
  angelusSufficienterMovetUtObiectum                 := False
  angelusInclinatVoluntatemPerModumSuadentis         := True
  purgatioAngelicaADefectuNescientiae                := True
  inferiorAngelusIlluminatSuperiorem                 := False
  semperInferioresASuperioribusIlluminantur          := True
  ordoSpiritualiumNunquamPraetermittitur             := True
  ecclesiasticaHierarchiaImperfecteImitaturCaelestem := True
  voluntasAngeliRegulataLegeDivina                   := True
  bonumEstDiffusivumSui                              := True
  superiorImpartitOmniaQuaePercipitQuantumPossibile  := True
  inferiusRecipitNonItaExcellenter                   := True
  inferioresPenitusIgnoraveruntIncarnationem         := False
  semperNovaUsqueAdIudiciumRevelantur                := True

/-! ## Mutant 1: `OBJ_MundusFortuitus` (`ST I, q. 103, a. 1, obj. 1`) -/

/-- Ancient atomist/Epicurean objection (`ST I, q. 103, a. 1`): the world is governed by chance
(*per accidens*) rather than by an ordering divine intellect. -/
def OBJ_MundusFortuitus (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  M.mundusRegiturFortuito ∧ ¬ M.mundusGubernaturAbAliquo

theorem OBJ_MundusFortuitus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MundusFortuitus M := by
  intro M hB hMut
  exact hB.2.2.2.1.1.1 hMut.1

theorem OBJ_MundusFortuitus_counterfeit_sat :
    ∃ M_counter, OBJ_MundusFortuitus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q103_Q106_DeGubernationeState :=
    { baselineCounterState with
      mundusRegiturFortuito := True
      mundusGubernaturAbAliquo := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.1.1.1 trivial

/-! ## Mutant 2: `MUT_ConservatioPerSeCreaturae` (`ST I, q. 104, a. 1, a. 3`) -/

/-- Deistic counter-position (`ST I, q. 104, a. 1, 3`): creatures need only indirect conservation
(removal of corrupting agents) and God cannot annihilate them. -/
def MUT_ConservatioPerSeCreaturae (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  M.conservatioIndirectaOmnibusNecessaria ∧ ¬ M.deusPotestAnnihilare

theorem MUT_ConservatioPerSeCreaturae_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ConservatioPerSeCreaturae M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.1.1.2.1 hMut.1

theorem MUT_ConservatioPerSeCreaturae_counterfeit_sat :
    ∃ M_counter, MUT_ConservatioPerSeCreaturae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q103_Q106_DeGubernationeState :=
    { baselineCounterState with
      conservatioIndirectaOmnibusNecessaria := True
      deusPotestAnnihilare := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.1.1.2.1 trivial

/-! ## Mutant 3: `MUT_Occasionalismus` (`ST I, q. 105, a. 5`) -/

/-- Occasionalist counter-position (`ST I, q. 105, a. 5`): God alone acts, stripping created
substances of their own authentic secondary operations. -/
def MUT_Occasionalismus (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  ¬ M.occasionalismusImpossibilis ∧ ¬ M.creaturaeHabentPropriamOperationem

theorem MUT_Occasionalismus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Occasionalismus M := by
  intro M hB hMut
  exact hMut.1 hB.2.2.2.2.2.2.2.1.1.2.1

theorem MUT_Occasionalismus_counterfeit_sat :
    ∃ M_counter, MUT_Occasionalismus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q103_Q106_DeGubernationeState :=
    { baselineCounterState with
      occasionalismusImpossibilis := False
      creaturaeHabentPropriamOperationem := False }
  refine ⟨M_counter, ⟨id, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.2.2.1.1.2.1

/-! ## Mutant 4: `OBJ_IlluminatioInferiorisAdSuperiorem` (`ST I, q. 106, a. 3, obj. 1-2`) -/

/-- Hierarchical-inversion objection (`ST I, q. 106, a. 3`): inferior angels enlighten superior
angels rather than always being enlightened by them. -/
def OBJ_IlluminatioInferiorisAdSuperiorem (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  M.inferiorAngelusIlluminatSuperiorem ∧ ¬ M.semperInferioresASuperioribusIlluminantur

theorem OBJ_IlluminatioInferiorisAdSuperiorem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IlluminatioInferiorisAdSuperiorem M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.2.2.2.2.2.1.1 hMut.1

theorem OBJ_IlluminatioInferiorisAdSuperiorem_counterfeit_sat :
    ∃ M_counter, OBJ_IlluminatioInferiorisAdSuperiorem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q103_Q106_DeGubernationeState :=
    { baselineCounterState with
      inferiorAngelusIlluminatSuperiorem := True
      semperInferioresASuperioribusIlluminantur := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.2.2.2.2.2.1.1 trivial

/-! ## Mutant 5: `MUT_NonBijectiveCollapse` (`I.q103.a4`, `I.q105.a8` Disputatio Collapse) -/

/-- Structural *Disputatio* collapse mutant falsely asserting that the non-bijective reply maps
of `I.q103.a4` or `I.q105.a8` are bijective. -/
def MUT_NonBijectiveCollapse (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  M.graph_I_q103_a4.bijective = true ∨ M.graph_I_q105_a8.bijective = true

theorem MUT_NonBijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_NonBijectiveCollapse M := by
  intro M hB hMut
  obtain ⟨_, hDisp, _⟩ := hB
  obtain ⟨_, _, _, hG103_4, _, _, hG105_8, _⟩ := hDisp
  rcases hMut with h1 | h2
  · rw [hG103_4] at h1
    cases h1
  · rw [hG105_8] at h2
    cases h2

theorem MUT_NonBijectiveCollapse_counterfeit_sat :
    ∃ M_counter, MUT_NonBijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q103_Q106_DeGubernationeState :=
    { baselineCounterState with
      graph_I_q103_a4 := { disputatioOf .I_q103_a4 with bijective := true } }
  refine ⟨M_counter, Or.inl rfl, ?_⟩
  intro hB
  obtain ⟨_, _, _, hG103_4, _⟩ := hB.2.1
  have hFalse : (true : Bool) = false := congrArg DisputatioSignature.bijective hG103_4
  cases hFalse

end FormalSumma.Mutants.I_Q103_Q106_DeGubernationeMutants
