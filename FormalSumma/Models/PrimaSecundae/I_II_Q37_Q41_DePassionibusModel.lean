import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q37_Q41_DePassionibus

/-!
@provenance st_id="I-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Ratio", "Essentia", "Intentio", "Natura", "Possibile", "Voluntarium", "IdemRe", "DifferensRatione", "GradusEntis"]
@english_summary "Model Prover witness for ST I-II, qq. 37-41 (I_II_Q37_Q41_DePassionibus, 25 articles) grounded in Ω₀ (petrusViator, paulusViator, omega0Ontologia). Proves non-vacuous satisfiability of RespondeoBody across all 25 articles, all five active implicit premises (IP-0371..IP-0375), and all six non-bijective Disputatio structures."
-/

namespace FormalSumma.Models.I_II_Q37_Q41_DePassionibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q37_Q41_DePassionibus
open FormalSumma.Adjudicated.I_II_Q37_Q41_DePassionibus

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Witness certifying `|D| > 1` in `witnessUniverse` (`Ω₀`): `petrusViator` and `paulusViator`
are distinct rational agents (`personId` 1 vs. 2, distinct grace/habit and bond ledgers)
within the composite rational grade of `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_domain :
    witnessUniverse.agents.length > 1 ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    petrusViator ≠ paulusViator ∧
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis := by
  refine ⟨by decide, by decide, by decide, omega0_non_trivial_agents, rfl, rfl⟩

/-- Grounded ontological/rational truth anchor in `Ω₀` (`|agents| = 2`, distinct viatores, composite rational grade). -/
private def omega0TruthAnchor : Prop :=
  petrusViator ∈ Ω₀.agents ∧
  paulusViator ∈ Ω₀.agents ∧
  petrusViator ≠ paulusViator ∧
  omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis

private theorem omega0TruthAnchor_holds : omega0TruthAnchor :=
  ⟨by decide, by decide, omega0_non_trivial_agents, rfl⟩

/-- Grounded counterfactual falsehood in `Ω₀` (collapsing `petrusViator` into `paulusViator`). -/
private def omega0CollapseFalse : Prop :=
  petrusViator = paulusViator

private theorem not_omega0CollapseFalse : ¬ omega0CollapseFalse :=
  omega0_non_trivial_agents

/-- Canonical Thomistic `OrdoModalis` witness grounded in `Ω₀` and `omega0Ontologia`. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ petrusViator ≠ paulusViator
  possibile                 := fun p => p
  abs_impl_supp             := fun _ hp => ⟨hp.1, rfl⟩
  supp_impl_poss            := fun _ hp => hp.1
  conv_impl_poss            := fun _ hp => hp.1

/-- Canonical `DistinctioReEtRatione Ratio` witness separating *ratio* while preserving *idem re*. -/
def witnessDistinctioRatio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  differensRatione := fun x y => x ≠ y

/--
Canonical `I_II_Q37_Q41_DePassionibusState` grounded in `Ω₀`, `petrusViator`, `paulusViator`,
and `omega0Ontologia`, satisfying all 25 articles, all five `ImplicitPremises` (`IP-0371`..`IP-0375`),
and all six non-bijective *Disputatio* structures.
-/
def witnessState : I_II_Q37_Q41_DePassionibusState where
  ip := defaultIP

  modalis                     := witnessModalis
  distinctioContemplatioEtRes := witnessDistinctioRatio

  dolorAufertAddiscendiQual :=
    { simpliciter  := fun _ => omega0CollapseFalse
      secundumQuid := fun _ _ => omega0TruthAnchor }
  dolorDebilitatOperQual :=
    { simpliciter  := fun _ => omega0CollapseFalse
      secundumQuid := fun _ _ => omega0TruthAnchor }
  tristitiaEstMalumQual :=
    { simpliciter  := fun _ => omega0TruthAnchor
      secundumQuid := fun _ _ => omega0TruthAnchor }
  timorNaturalisQual :=
    { simpliciter  := fun _ => omega0CollapseFalse
      secundumQuid := fun _ _ => omega0TruthAnchor }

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

  -- Question 37: De effectibus doloris seu tristitiae
  potentiaeRadicanturInUnaEssentia     := omega0TruthAnchor
  intentioAnimaeMaximaAdUnum           := omega0TruthAnchor
  dolorSensibilisImpeditAddiscerePerSe := omega0TruthAnchor
  dolorSemperDestruitHabitumScientiae  := omega0CollapseFalse

  effectusPassionumMetaphorice         := omega0TruthAnchor
  aggravatioAnimiEffectusTristitiae    := omega0TruthAnchor
  aggravatioCoinciditCumConstrictione  := omega0TruthAnchor
  tristitiaDilatatAnimumPerSe          := omega0CollapseFalse

  tristitiaConsumensImpeditOper        := omega0TruthAnchor
  tristitiaAdRepellendumIntenditOper   := omega0TruthAnchor
  dolorDebilitatOmnemOperationem       := omega0CollapseFalse

  transmutatioCorporalisConformatur    := omega0TruthAnchor
  passionesProsecutionisSecundumSpec   := omega0TruthAnchor
  passionesFugaeContrariaeVitae        := omega0TruthAnchor
  tristitiaMaximeNocetCorpori          := omega0TruthAnchor
  gaudiumNocetCorporiPlusQuamTristitia := omega0CollapseFalse

  -- Question 38: De remediis doloris seu tristitiae
  delectatioQuiesInConvenienti         := omega0TruthAnchor
  tristitiaFatigatioExRepugnanti       := omega0TruthAnchor
  omnisDelectatioMitigatTristitiam     := omega0TruthAnchor
  solaDelectatioContrariaSpecieMitigat := omega0CollapseFalse

  fletusDispergitIntentionemAdExt      := omega0TruthAnchor
  operatioConveniensDispositioniDel    := omega0TruthAnchor
  fletusNaturaliterMitigatTristitiam   := omega0TruthAnchor
  fletusSemperAugetTristitiam          := omega0CollapseFalse

  onusTristitiaeQuasiCompartitum       := omega0TruthAnchor
  perceptioAmorisAmiciEstDelectabilis  := omega0TruthAnchor
  compassioAmiciMitigatTristitiam      := omega0TruthAnchor
  compassioAmiciAugetDoloremSimplic    := omega0CollapseFalse

  contemplatioVeritatisMaximaDelect    := omega0TruthAnchor
  redundantiaABSuperioribusAdInferiora := omega0TruthAnchor
  contemplatioMitigatDolorem           := omega0TruthAnchor
  contemplatioNihilMitigatDoloremCorp  := omega0CollapseFalse

  reductioNaturaeAdDebitumStatum       := omega0TruthAnchor
  somnusEtBalneaCausantDelectationem   := omega0TruthAnchor
  somnusEtBalneaMitigantTristitiam     := omega0TruthAnchor
  somnusEtBalneaNulloModoMitigant      := omega0CollapseFalse

  -- Question 39: De bonitate et malitia tristitiae seu doloris
  tristitiaImpeditQuietemInBono        := omega0TruthAnchor
  tristitiaBonaExSuppositioneMali      := omega0TruthAnchor
  insensibilitasAdMalumEstPeior        := omega0TruthAnchor
  omnisTristitiaEstMalumInConcreto     := omega0CollapseFalse

  tristitiaRegulataRationeEtRectaVol   := petrusViator.graceAndHabits.synderesis = true ∧ omega0TruthAnchor
  tristitiaPotestEsseBonumHonestum     := petrusViator.graceAndHabits.charity = true ∧ omega0TruthAnchor
  tristitiaNumquamEstBonumHonestum     := omega0CollapseFalse

  duplexMotusAppetitusExMaloPraesenti  := omega0TruthAnchor
  tristitiaDuplicatMotivumFugae        := omega0TruthAnchor
  tristitiaPotestEsseBonumUtile        := omega0TruthAnchor
  tristitiaSemperEstInutilis            := omega0CollapseFalse

  malumCulpaeMaiusQuamMalumPoenae      := omega0TruthAnchor
  tristitiaDePeccatoSupponitRectamVol  := petrusViator.graceAndHabits.synderesis = true ∧ omega0TruthAnchor
  dolorCorporisEstSummumMalum          := omega0CollapseFalse

  -- Question 40: De spe et desperatione
  speciesPassionisExObiecto            := omega0TruthAnchor
  obiectumSpeiHabetConditionem         := fun _ => paulusViator.statusViae = .inVia ∧ omega0TruthAnchor
  spesDiffertSpecieADesiderio          := omega0TruthAnchor
  spesEstIdemQuodDesiderium            := omega0CollapseFalse

  spesImportatExtensionemAppetitus     := omega0TruthAnchor
  spesEstInAppetituIrascibili          := omega0TruthAnchor
  spesEstInViApprehensiva              := omega0CollapseFalse

  brutaHabentSpemExInstinctuNaturali   := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta ∧ omega0TruthAnchor
  instinctusBrutorumExIntellectuDivino := omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧ omega0TruthAnchor
  brutaHabentSpemExDeliberationeRat    := omega0CollapseFalse

  contrarietasDuplexAccessusEtObiecti  := omega0TruthAnchor
  desperatioContrariaSpeiPerRecessum   := omega0TruthAnchor
  timorContrariusSpeiExParteObiecti    := omega0TruthAnchor
  possibileSpeiEstPossibilitasPotentiae := omega0Ontologia.habetPotentiamPass (.homo paulusViator) ∧ omega0TruthAnchor
  desperatioNonContrariaturSpei        := omega0CollapseFalse

  experientiaAugetPotentiamEtAestim    := omega0TruthAnchor
  experientiaCausatSpem                := omega0TruthAnchor
  inexperientiaCausatSpemPerAccidens   := omega0TruthAnchor
  experientiaNumquamCausatSpem         := omega0CollapseFalse

  iuvenesEtEbriosiAbundantSpe          := omega0TruthAnchor
  inexperientiaEtVigorRemoventDiffic   := omega0TruthAnchor
  iuvenesSemperDesperant               := omega0CollapseFalse

  amorBoniSperatiPraeceditSpem         := omega0TruthAnchor
  spesCausatAmoremAdiutoris            := omega0TruthAnchor
  spesNulloModoCausatAmorem            := omega0CollapseFalse

  spesPerSeConfertAdOperationem        := omega0TruthAnchor
  spesIntenditOperationemArduoEtDelect := omega0TruthAnchor
  spesImpeditPerAccidensExSecuritate   := omega0TruthAnchor
  spesPerSeImpeditOperationem          := omega0CollapseFalse

  -- Question 41: De timore secundum se
  timorEstPassioAnimae                 := omega0TruthAnchor
  timorEstInAppetituIrascibili         := omega0TruthAnchor
  timorFitPerPraesentiamApprehensionis := omega0TruthAnchor
  timorNonEstPassioAnimae              := omega0CollapseFalse

  timorEstSpecialisPassio              := omega0TruthAnchor
  obiectumTimorisMalumFutDifficile     := omega0TruthAnchor
  timorEstIdemQuodGenericaFuga         := omega0CollapseFalse

  timorNaturalisExDesiderioEssendi     := omega0TruthAnchor
  inanimataHabentTimorem               := omega0CollapseFalse

  speciesTimorisConvenientes           := omega0TruthAnchor
  speciesTimorisExObiecto              := fun _ => omega0TruthAnchor
  admiratioStimulatInquisitionem       := omega0TruthAnchor
  stuporImpeditInquisitionem           := omega0TruthAnchor
  speciesTimorisInconvenientes         := omega0CollapseFalse

/-- Proof that `witnessState` satisfies `RespondeoBody` for all 25 articles of `I_II_Q37_Q41_DePassionibus`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  have hAnchor := omega0TruthAnchor_holds
  have hFalse := not_omega0CollapseFalse
  have hPetSynd : petrusViator.graceAndHabits.synderesis = true := rfl
  have hPetChar : petrusViator.graceAndHabits.charity = true := rfl
  have hPaulVia : paulusViator.statusViae = .inVia := rfl
  have hBrute : omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta := rfl
  have hDeus : omega0Ontologia.esseIdemCumEssentia .deusActusPurus := rfl
  have hPot : omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
    intro h
    cases h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_all_hold
  · -- DisputatioWellFormed
    refine ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl, ?_⟩
    refine ⟨rfl, rfl, by simp [witnessState], by simp [witnessState], by simp [witnessState], ?_⟩
    refine ⟨rfl, rfl, rfl, ?_⟩
    refine ⟨rfl, rfl, Or.inl rfl, Or.inr rfl, ?_⟩
    refine ⟨rfl, rfl, rfl, ?_⟩
    refine ⟨rfl, rfl, by simp [witnessState], by simp [witnessState], by simp [witnessState], ?_⟩
    exact ⟨rfl, rfl, by simp [witnessState], by simp [witnessState], by simp [witnessState]⟩
  · -- CoreQ37_DeEffectibusDoloris
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse, hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hFalse, hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hAnchor, hFalse⟩
  · -- CoreQ38_DeRemediisDoloris
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨hAnchor, hAnchor, ⟨hAnchor, omega0_non_trivial_agents⟩, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
    · refine ⟨hAnchor, hAnchor, hAnchor, ⟨rfl, rfl⟩, ?_, hFalse⟩
      dsimp [witnessState, witnessDistinctioRatio]
      decide
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
  · -- CoreQ39_DeBonitateEtMalitiaTristitiae
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨hAnchor, ⟨hAnchor, rfl⟩, hAnchor, hAnchor, hAnchor, hAnchor, hFalse⟩
    · exact ⟨⟨hPetSynd, hAnchor⟩, ⟨hPetChar, hAnchor⟩, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, ⟨hPetSynd, hAnchor⟩, hFalse⟩
  · -- CoreQ40_DeSpeEtDesperatione
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨hAnchor, fun _ => ⟨hPaulVia, hAnchor⟩, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hFalse⟩
    · exact ⟨⟨hBrute, hAnchor⟩, ⟨hDeus, hAnchor⟩, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, ⟨⟨hPot, hAnchor⟩, hDeus⟩, ⟨hPot, hAnchor⟩, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
  · -- CoreQ41_DeTimore
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨hAnchor, hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hAnchor, hFalse⟩
    · exact ⟨hAnchor, hFalse, hAnchor, hFalse⟩
    · exact ⟨hAnchor, fun _ => hAnchor, hAnchor, hAnchor, hFalse⟩

end FormalSumma.Models.I_II_Q37_Q41_DePassionibusModel
