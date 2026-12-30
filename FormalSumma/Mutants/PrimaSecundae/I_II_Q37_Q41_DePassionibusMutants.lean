import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q37_Q41_DePassionibus

/-!
@provenance st_id="I-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "BonumHonestum", "MalumCulpae", "Spes", "Desperatio", "Timor", "Fuga"]
@english_summary "Adversarial Verifier for ST I-II, qq. 37-41 (I_II_Q37_Q41_DePassionibus). Defines 6 distinct objection and historical counter-position mutants (OBJ_*/MUT_*) without importing the Model file, and dual-proves both refutation under RespondeoBody and counterfeit satisfiability for every mutant."
-/

namespace FormalSumma.Mutants.I_II_Q37_Q41_DePassionibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q37_Q41_DePassionibus
open FormalSumma.Adjudicated.I_II_Q37_Q41_DePassionibus

/-- Local baseline state grounded in `Ω₀` used only to construct counterfeit-satisfiable mutant states. -/
private def counterfeitBase : I_II_Q37_Q41_DePassionibusState where
  ip := defaultIP
  modalis :=
    { necessariumAbsolute       := fun p => p
      necessariumExSuppositione := fun p => p
      conveniens                := fun p => p
      possibile                 := fun p => p
      abs_impl_supp             := fun _ h => h
      supp_impl_poss            := fun _ h => h
      conv_impl_poss            := fun _ h => h }
  distinctioContemplatioEtRes :=
    { idemRe           := fun _ _ => petrusViator ≠ paulusViator
      differensRatione := fun x y => x ≠ y }
  dolorAufertAddiscendiQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun _ _ => petrusViator ≠ paulusViator }
  dolorDebilitatOperQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun _ _ => petrusViator ≠ paulusViator }
  tristitiaEstMalumQual :=
    { simpliciter  := fun _ => petrusViator ≠ paulusViator
      secundumQuid := fun _ _ => petrusViator ≠ paulusViator }
  timorNaturalisQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun _ _ => petrusViator ≠ paulusViator }
  hasDisputatioEdge  := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode  := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts   := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_II_q37_a3  := disputatioOf .I_II_q37_a3
  target_q37_a3      := disputatioTarget_Res0
  directResp_q37_a3  := fun o => o ∈ [Obj3.obj1, Obj3.obj2, Obj3.obj3]
  graph_I_II_q38_a3  := disputatioOf .I_II_q38_a3
  target_q38_a3      := disputatioTarget_I_II_q38_a3
  directResp_q38_a3  := fun o => o = .obj3
  graph_I_II_q39_a1  := disputatioOf .I_II_q39_a1
  target_q39_a1      := disputatioTarget_I_II_q39_a1
  directResp_q39_a1  := fun o => o = .obj2 ∨ o = .obj3
  graph_I_II_q40_a6  := disputatioOf .I_II_q40_a6
  target_q40_a6      := disputatioTarget_I_II_q40_a6
  directResp_q40_a6  := fun o => o = .obj2
  graph_I_II_q40_a7  := disputatioOf .I_II_q40_a7
  target_q40_a7      := disputatioTarget_Res0
  directResp_q40_a7  := fun o => o ∈ [Obj3.obj1, Obj3.obj2, Obj3.obj3]
  graph_I_II_q41_a3  := disputatioOf .I_II_q41_a3
  target_q41_a3      := disputatioTarget_Res0
  directResp_q41_a3  := fun o => o ∈ [Obj3.obj1, Obj3.obj2, Obj3.obj3]
  potentiaeRadicanturInUnaEssentia     := petrusViator ≠ paulusViator
  intentioAnimaeMaximaAdUnum           := petrusViator ≠ paulusViator
  dolorSensibilisImpeditAddiscerePerSe := petrusViator ≠ paulusViator
  dolorSemperDestruitHabitumScientiae  := petrusViator = paulusViator
  effectusPassionumMetaphorice         := petrusViator ≠ paulusViator
  aggravatioAnimiEffectusTristitiae    := petrusViator ≠ paulusViator
  aggravatioCoinciditCumConstrictione  := petrusViator ≠ paulusViator
  tristitiaDilatatAnimumPerSe          := petrusViator = paulusViator
  tristitiaConsumensImpeditOper        := petrusViator ≠ paulusViator
  tristitiaAdRepellendumIntenditOper   := petrusViator ≠ paulusViator
  dolorDebilitatOmnemOperationem       := petrusViator = paulusViator
  transmutatioCorporalisConformatur    := petrusViator ≠ paulusViator
  passionesProsecutionisSecundumSpec   := petrusViator ≠ paulusViator
  passionesFugaeContrariaeVitae        := petrusViator ≠ paulusViator
  tristitiaMaximeNocetCorpori          := petrusViator ≠ paulusViator
  gaudiumNocetCorporiPlusQuamTristitia := petrusViator = paulusViator
  delectatioQuiesInConvenienti         := petrusViator ≠ paulusViator
  tristitiaFatigatioExRepugnanti       := petrusViator ≠ paulusViator
  omnisDelectatioMitigatTristitiam     := petrusViator ≠ paulusViator
  solaDelectatioContrariaSpecieMitigat := petrusViator = paulusViator
  fletusDispergitIntentionemAdExt      := petrusViator ≠ paulusViator
  operatioConveniensDispositioniDel    := petrusViator ≠ paulusViator
  fletusNaturaliterMitigatTristitiam   := petrusViator ≠ paulusViator
  fletusSemperAugetTristitiam          := petrusViator = paulusViator
  onusTristitiaeQuasiCompartitum       := petrusViator ≠ paulusViator
  perceptioAmorisAmiciEstDelectabilis  := petrusViator ≠ paulusViator
  compassioAmiciMitigatTristitiam      := petrusViator ≠ paulusViator
  compassioAmiciAugetDoloremSimplic    := petrusViator = paulusViator
  contemplatioVeritatisMaximaDelect    := petrusViator ≠ paulusViator
  redundantiaABSuperioribusAdInferiora := petrusViator ≠ paulusViator
  contemplatioMitigatDolorem           := petrusViator ≠ paulusViator
  contemplatioNihilMitigatDoloremCorp  := petrusViator = paulusViator
  reductioNaturaeAdDebitumStatum       := petrusViator ≠ paulusViator
  somnusEtBalneaCausantDelectationem   := petrusViator ≠ paulusViator
  somnusEtBalneaMitigantTristitiam     := petrusViator ≠ paulusViator
  somnusEtBalneaNulloModoMitigant      := petrusViator = paulusViator
  tristitiaImpeditQuietemInBono        := petrusViator ≠ paulusViator
  tristitiaBonaExSuppositioneMali      := petrusViator ≠ paulusViator
  insensibilitasAdMalumEstPeior        := petrusViator ≠ paulusViator
  omnisTristitiaEstMalumInConcreto     := petrusViator = paulusViator
  tristitiaRegulataRationeEtRectaVol   := petrusViator ≠ paulusViator
  tristitiaPotestEsseBonumHonestum     := petrusViator ≠ paulusViator
  tristitiaNumquamEstBonumHonestum     := petrusViator = paulusViator
  duplexMotusAppetitusExMaloPraesenti  := petrusViator ≠ paulusViator
  tristitiaDuplicatMotivumFugae        := petrusViator ≠ paulusViator
  tristitiaPotestEsseBonumUtile        := petrusViator ≠ paulusViator
  tristitiaSemperEstInutilis            := petrusViator = paulusViator
  malumCulpaeMaiusQuamMalumPoenae      := petrusViator ≠ paulusViator
  tristitiaDePeccatoSupponitRectamVol  := petrusViator ≠ paulusViator
  dolorCorporisEstSummumMalum          := petrusViator = paulusViator
  speciesPassionisExObiecto            := petrusViator ≠ paulusViator
  obiectumSpeiHabetConditionem         := fun _ => petrusViator ≠ paulusViator
  spesDiffertSpecieADesiderio          := petrusViator ≠ paulusViator
  spesEstIdemQuodDesiderium            := petrusViator = paulusViator
  spesImportatExtensionemAppetitus     := petrusViator ≠ paulusViator
  spesEstInAppetituIrascibili          := petrusViator ≠ paulusViator
  spesEstInViApprehensiva              := petrusViator = paulusViator
  brutaHabentSpemExInstinctuNaturali   := petrusViator ≠ paulusViator
  instinctusBrutorumExIntellectuDivino := petrusViator ≠ paulusViator
  brutaHabentSpemExDeliberationeRat    := petrusViator = paulusViator
  contrarietasDuplexAccessusEtObiecti  := petrusViator ≠ paulusViator
  desperatioContrariaSpeiPerRecessum   := petrusViator ≠ paulusViator
  timorContrariusSpeiExParteObiecti    := petrusViator ≠ paulusViator
  possibileSpeiEstPossibilitasPotentiae := petrusViator ≠ paulusViator
  desperatioNonContrariaturSpei        := petrusViator = paulusViator
  experientiaAugetPotentiamEtAestim    := petrusViator ≠ paulusViator
  experientiaCausatSpem                := petrusViator ≠ paulusViator
  inexperientiaCausatSpemPerAccidens   := petrusViator ≠ paulusViator
  experientiaNumquamCausatSpem         := petrusViator = paulusViator
  iuvenesEtEbriosiAbundantSpe          := petrusViator ≠ paulusViator
  inexperientiaEtVigorRemoventDiffic   := petrusViator ≠ paulusViator
  iuvenesSemperDesperant               := petrusViator = paulusViator
  amorBoniSperatiPraeceditSpem         := petrusViator ≠ paulusViator
  spesCausatAmoremAdiutoris            := petrusViator ≠ paulusViator
  spesNulloModoCausatAmorem            := petrusViator = paulusViator
  spesPerSeConfertAdOperationem        := petrusViator ≠ paulusViator
  spesIntenditOperationemArduoEtDelect := petrusViator ≠ paulusViator
  spesImpeditPerAccidensExSecuritate   := petrusViator ≠ paulusViator
  spesPerSeImpeditOperationem          := petrusViator = paulusViator
  timorEstPassioAnimae                 := petrusViator ≠ paulusViator
  timorEstInAppetituIrascibili         := petrusViator ≠ paulusViator
  timorFitPerPraesentiamApprehensionis := petrusViator ≠ paulusViator
  timorNonEstPassioAnimae              := petrusViator = paulusViator
  timorEstSpecialisPassio              := petrusViator ≠ paulusViator
  obiectumTimorisMalumFutDifficile     := petrusViator ≠ paulusViator
  timorEstIdemQuodGenericaFuga         := petrusViator = paulusViator
  timorNaturalisExDesiderioEssendi     := petrusViator ≠ paulusViator
  inanimataHabentTimorem               := petrusViator = paulusViator
  speciesTimorisConvenientes           := petrusViator ≠ paulusViator
  speciesTimorisExObiecto              := fun _ => petrusViator ≠ paulusViator
  admiratioStimulatInquisitionem       := petrusViator ≠ paulusViator
  stuporImpeditInquisitionem           := petrusViator ≠ paulusViator
  speciesTimorisInconvenientes         := petrusViator = paulusViator

/-! ## Mutant 1 (`OBJ_q37_a1_PainDestroysScience`) -/

/--
Objection mutant (`ST I-II, q. 37, a. 1`, obj. 1/3): asserts that pain *simpliciter* removes
the power to learn and always destroys the acquired habit of science.
-/
def OBJ_q37_a1_PainDestroysScience (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.dolorAufertAddiscendiQual.simpliciter () ∧
  M.dolorSemperDestruitHabitumScientiae

theorem OBJ_q37_a1_PainDestroysScience_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q37_a1_PainDestroysScience M := by
  intro M hB hMut
  have hQ37a1 := hB.2.2.1.1
  exact hQ37a1.2.2.2.1 hMut.1

theorem OBJ_q37_a1_PainDestroysScience_counterfeit_sat :
    ∃ M_counter, OBJ_q37_a1_PainDestroysScience M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q37_Q41_DePassionibusState :=
    { counterfeitBase with
      dolorAufertAddiscendiQual :=
        { simpliciter  := fun _ => petrusViator ≠ paulusViator
          secundumQuid := fun _ _ => petrusViator ≠ paulusViator }
      dolorSemperDestruitHabitumScientiae := petrusViator ≠ paulusViator }
  refine ⟨M_counter, ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact OBJ_q37_a1_PainDestroysScience_refuted M_counter hB
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩

/-! ## Mutant 2 (`MUT_Stoic_AllSorrowEvil`) -/

/--
Historical Stoic counter-position (`ST I-II, q. 39, aa. 1-2`): asserts that every sorrow is
evil in concrete moral reality and can never be a *bonum honestum*.
-/
def MUT_Stoic_AllSorrowEvil (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.omnisTristitiaEstMalumInConcreto ∧
  M.tristitiaNumquamEstBonumHonestum

theorem MUT_Stoic_AllSorrowEvil_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Stoic_AllSorrowEvil M := by
  intro M hB hMut
  have hQ39a1 := hB.2.2.2.2.1.1
  exact hQ39a1.2.2.2.2.2.2 hMut.1

theorem MUT_Stoic_AllSorrowEvil_counterfeit_sat :
    ∃ M_counter, MUT_Stoic_AllSorrowEvil M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q37_Q41_DePassionibusState :=
    { counterfeitBase with
      omnisTristitiaEstMalumInConcreto := petrusViator ≠ paulusViator
      tristitiaNumquamEstBonumHonestum := petrusViator ≠ paulusViator }
  refine ⟨M_counter, ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact MUT_Stoic_AllSorrowEvil_refuted M_counter hB
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩

/-! ## Mutant 3 (`OBJ_q39_a4_BodilyPainSummumMalum`) -/

/--
Objection mutant (`ST I-II, q. 39, a. 4`, obj. 1-3): asserts that bodily pain is the
greatest evil (*summum malum*), ignoring the supremacy of *malum culpae*.
-/
def OBJ_q39_a4_BodilyPainSummumMalum (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.dolorCorporisEstSummumMalum

theorem OBJ_q39_a4_BodilyPainSummumMalum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q39_a4_BodilyPainSummumMalum M := by
  intro M hB hMut
  have hQ39a4 := hB.2.2.2.2.1.2.2.2
  exact hQ39a4.2.2 hMut

theorem OBJ_q39_a4_BodilyPainSummumMalum_counterfeit_sat :
    ∃ M_counter, OBJ_q39_a4_BodilyPainSummumMalum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q37_Q41_DePassionibusState :=
    { counterfeitBase with
      dolorCorporisEstSummumMalum := petrusViator ≠ paulusViator }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_q39_a4_BodilyPainSummumMalum_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 4 (`OBJ_q40_a1_HopeIsDesireInApprehensive`) -/

/--
Objection mutant (`ST I-II, q. 40, aa. 1-2`): collapses hope into concupiscible desire and
places hope in the cognitive/apprehensive power instead of the irascible appetite.
-/
def OBJ_q40_a1_HopeIsDesireInApprehensive (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.spesEstIdemQuodDesiderium ∧
  M.spesEstInViApprehensiva

theorem OBJ_q40_a1_HopeIsDesireInApprehensive_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q40_a1_HopeIsDesireInApprehensive M := by
  intro M hB hMut
  have hQ40a1 := hB.2.2.2.2.2.1.1
  exact hQ40a1.2.2.2 hMut.1

theorem OBJ_q40_a1_HopeIsDesireInApprehensive_counterfeit_sat :
    ∃ M_counter, OBJ_q40_a1_HopeIsDesireInApprehensive M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q37_Q41_DePassionibusState :=
    { counterfeitBase with
      spesEstIdemQuodDesiderium := petrusViator ≠ paulusViator
      spesEstInViApprehensiva   := petrusViator ≠ paulusViator }
  refine ⟨M_counter, ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact OBJ_q40_a1_HopeIsDesireInApprehensive_refuted M_counter hB
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩

/-! ## Mutant 5 (`OBJ_q41_a3_InanimateNaturalFear`) -/

/--
Objection mutant (`ST I-II, q. 41, aa. 2-3`): treats fear as natural *simpliciter*, attributes
fear to inanimate things, and reduces fear to generic *fuga*.
-/
def OBJ_q41_a3_InanimateNaturalFear (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.timorNaturalisQual.simpliciter () ∧
  M.inanimataHabentTimorem ∧
  M.timorEstIdemQuodGenericaFuga

theorem OBJ_q41_a3_InanimateNaturalFear_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q41_a3_InanimateNaturalFear M := by
  intro M hB hMut
  have hQ41a3 := hB.2.2.2.2.2.2.2.2.1
  exact hQ41a3.2.1 hMut.1

theorem OBJ_q41_a3_InanimateNaturalFear_counterfeit_sat :
    ∃ M_counter, OBJ_q41_a3_InanimateNaturalFear M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q37_Q41_DePassionibusState :=
    { counterfeitBase with
      timorNaturalisQual :=
        { simpliciter  := fun _ => petrusViator ≠ paulusViator
          secundumQuid := fun _ _ => petrusViator ≠ paulusViator }
      inanimataHabentTimorem       := petrusViator ≠ paulusViator
      timorEstIdemQuodGenericaFuga := petrusViator ≠ paulusViator }
  refine ⟨M_counter, ⟨omega0_non_trivial_agents, omega0_non_trivial_agents, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact OBJ_q41_a3_InanimateNaturalFear_refuted M_counter hB
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents, omega0_non_trivial_agents⟩

/-! ## Mutant 6 (`MUT_NonBijectiveCollapse_q37_a3`) -/

/--
Structural Disputatio mutant (`I-II.q37.a3`, `[NON-BIJ]`): flattens the 0-reply, 3-objection
`DirectResp` structure of `I-II.q37.a3` by asserting its *Disputatio* signature is bijective.
-/
def MUT_NonBijectiveCollapse_q37_a3 (M : I_II_Q37_Q41_DePassionibusState) : Prop :=
  M.graph_I_II_q37_a3.bijective = true

theorem MUT_NonBijectiveCollapse_q37_a3_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_NonBijectiveCollapse_q37_a3 M := by
  intro M hB hMut
  have hEq : M.graph_I_II_q37_a3 = disputatioOf .I_II_q37_a3 := hB.2.1.2.2.2.1
  dsimp [MUT_NonBijectiveCollapse_q37_a3] at hMut
  rw [hEq] at hMut
  cases hMut

theorem MUT_NonBijectiveCollapse_q37_a3_counterfeit_sat :
    ∃ M_counter, MUT_NonBijectiveCollapse_q37_a3 M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q37_Q41_DePassionibusState :=
    { counterfeitBase with
      graph_I_II_q37_a3 := { disputatioOf .I_II_q37_a3 with bijective := true } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact MUT_NonBijectiveCollapse_q37_a3_refuted M_counter hB rfl

end FormalSumma.Mutants.I_II_Q37_Q41_DePassionibusMutants
