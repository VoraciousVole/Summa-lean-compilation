import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q15_Q18_DeDeoUno

/-!
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Exemplar", "Verum", "Ens", "Esse", "Adaequatio", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Disputatio"]
@english_summary "Adversarial mutant suite for I_Q15_Q18_DeDeoUno (ST I, qq. 15-18). Defines five distinct objection/counter-position mutants across Questions 15-18 and non-bijective Disputatio structure, proving both refutation under RespondeoBody and counterfeit satisfiability without importing the witness model."
-/

namespace FormalSumma.Mutants.I_Q15_Q18_DeDeoUnoMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q15_Q18_DeDeoUno
open FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno

/-- Local modal ordering helper used only to instantiate counterfeit witness states. -/
private def counterOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Local baseline state grounded in `Ω₀` / `omega0Ontologia` for constructing minimal single-field counterfeit models. -/
private def counterBaseState : I_Q15_Q18_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterOrdoModalis
  deus := .deusActusPurus
  creatura := .homo paulusViator
  essentiaDei := ⟨.deusActusPurus⟩
  esseDei := ⟨.deusActusPurus⟩
  naturaDei := ⟨.deusActusPurus⟩
  quidditasRei := ⟨.homo paulusViator⟩
  suppositumEntis := ⟨.homo paulusViator⟩
  distinctioIdearum :=
    { idemRe := fun _ _ => True
      differensRatione := fun r1 r2 => r1 ≠ r2 }
  distinctioTranscendentalium :=
    { idemRe := fun _ _ => True
      differensRatione := fun r1 r2 => r1 ≠ r2 }
  ratioIdeaePrimus := ⟨"ratio_ideae_1"⟩
  ratioIdeaeSecundus := ⟨"ratio_ideae_2"⟩
  ratioEntis := ⟨"ratio_entis"⟩
  ratioVeri := ⟨"ratio_veri"⟩
  ratioBoni := ⟨"ratio_boni"⟩
  cognitioIdeaDivina := ⟨.deusActusPurus, ⟨"idea_medium"⟩⟩
  cognitioVitaDivina := ⟨.deusActusPurus, ⟨"vita_medium"⟩⟩
  hasObjection := fun a o =>
    (∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings) ∨
    o ∈ (disputatioOf a).directRespObjs
  hasSedContra := fun _ s => s = .sc1
  hasReply := fun a r =>
    (∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings) ∨
    (∃ s m, (r, s, m) ∈ (disputatioOf a).sedContraReplies)
  replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
  replyQualifiesSedContra := fun a r s m => (r, s, m) ∈ (disputatioOf a).sedContraReplies
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  ideaeInMenteDivina := True
  mundusNonACasuFactus := True
  ideaEstFormaExemplaris := True
  ideaNonExtraDeumSubsistens := True
  essentiaDeiPrincipiumOperativumAdAlia := True
  ideaInDeoIdemReCumEssentia := True
  pluresIdeaeInDeo := True
  ordoUniversiPerSeIntentus := True
  ideaUtQuodIntelligiturNonQuo := True
  respectusIdearumTantumRatione := True
  officiumIdeae := fun _ => True
  ideaExemplarOmniumFactorum := True
  ideaRatioOmniumCognitorum := True
  malumNonHabetIdeamPropriam := True
  materiaEtGenusNonHabentIdeamSeparatam := True
  providentiaExtenditurAdSingularia := True
  veritasPrimoInIntellectu := True
  veritasQualificata :=
    { simpliciter  := fun x => x = .deusActusPurus
      secundumQuid := fun r x =>
        x ≠ .deusActusPurus ∧ (r = .adIntellectumDivinumPerSe ∨ r = .inReSecundario) }
  adaequatioIntellectusEtRei := True
  dependentiaReiAbIntellectuDivino := CausalitasModus.perSe
  dependentiaReiAbIntellectuHumano := CausalitasModus.perAccidens
  esseReiCausatVeritatemIntellectus := True
  veritasUtCognitaInComponendoEtDividendo := True
  operatioVeritatis :=
    { simpliciter  := fun op => op = .compositioEtDivisio
      secundumQuid := fun r op =>
        r = .inSensuVelSimpliciApprehensione ∧
        (op = .simplexApprehensioQuidditatis ∨ op = .sensusPropriiSensibilis) }
  sensusEtSimplexNonCognoscuntVeritatem := True
  verumEtEnsConvertunturSupposito := True
  verumAdditRelationemAdIntellectum := True
  nonEnsCognosciturUtEnsRationis := True
  verumPriusBonoRationeSimpliciter := True
  bonumPriusInOrdineAppetibilium := True
  ordoConceptuumEnsVerumBonum := True
  deusEstIpsaVeritas := True
  esseDeiEstIpseActusIntelligendi := True
  intellectusDivinusSineCompositioneIudicat := True
  analogiaVeritatis := AnalogiaEntis.analogiaAttributionis
  veritasInIntellectibusCreatisMultiplex := True
  veritasInRebusUnaPrimaVeritate := True
  solaVeritasIntellectusDiviniAeterna := True
  veritasIntellectusCreatiNonAeterna := True
  universaliaNonAeternaNisiInIntellectu := True
  veritasDivinaOmninoImmutabilis := True
  veritasIntellectusNostriMutabilis := True
  veritasEnuntiationisMutaturMutataRe := True
  falsitasQualificata :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .adIntellectumHumanumPerAccidens ∨ r = .inArteVelPeccato }
  resNaturalisFalsaSimpliciter := False
  resNaturalisDependentiaPerSe := CausalitasModus.perSe
  falsitasInRebusSecundumQuidAdNos := True
  falsitasInSensuCircaPropriumPerSe := False
  falsitasInSensuPerAccidens := True
  falsitasInSensuNonUtCognita := True
  intellectusCircaQuidditatemPerSeInfallibilis := True
  falsitasIntellectusInCompositione := True
  verumEtFalsumOpponunturUtContraria := True
  falsitasAliquidPonitEtSubiectumDeterminat := True
  omneFalsumFundaturInAliquoVero := True
  vivereEstSeipsumMovereAdOperationem := True
  motusLargoModoIncludeImmanentem := True
  corporaInanimataNonVivuntProprie := True
  vivereViventibusEstEsse := True
  viverePraedicatumSubstantialeNonAccidentale := True
  vitaImproprieProOperationeVitali := True
  vitaMaximeProprieInDeo := True
  gradusVitaeActus := fun _ => True
  intelligereDeiEstActusPerfecti := True
  vitaDeiAeternaEtSinePrincipio := True
  inDeoIdemIntelligereIntellectusEtIntellectum := True
  omniaInDeoUtIntellectaSuntVitaDivina := True
  malaNonSuntVitaInDeo := True
  resMaterialesVeriusEsseSimpliciterInDeo := True

/-! ## Mutant 1: Platonist Extramental Subsistence of Ideas (`I.q15.a1`) -/

/-- Counter-position (`I.q15.a1` Platonist error): exemplar ideas subsist outside the divine mind. -/
def OBJ_I_q15_a1_IdeaeExtraDeum (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  ¬ M.ideaNonExtraDeumSubsistens

theorem OBJ_I_q15_a1_IdeaeExtraDeum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q15_a1_IdeaeExtraDeum M := by
  intro M hB hMut
  exact hMut hB.2.2.1.1.2.2.2.2.1

theorem OBJ_I_q15_a1_IdeaeExtraDeum_counterfeit_sat :
    ∃ M_counter, OBJ_I_q15_a1_IdeaeExtraDeum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with ideaNonExtraDeumSubsistens := False }, ?_, ?_⟩
  · exact id
  · intro hB
    exact hB.2.2.1.1.2.2.2.2.1

/-! ## Mutant 2: Protagorean Human-Measure of Natural Truth (`I.q16.a1`) -/

/-- Counter-position (`I.q16.a1` Protagorean relativism): natural things depend *per se* on the human intellect. -/
def MUT_I_q16_a1_MensuraHumanaPerSe (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.dependentiaReiAbIntellectuHumano = CausalitasModus.perSe

theorem MUT_I_q16_a1_MensuraHumanaPerSe_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M →
      ¬ MUT_I_q16_a1_MensuraHumanaPerSe M := by
  intro M hB hMut
  have hAcc : M.dependentiaReiAbIntellectuHumano = CausalitasModus.perAccidens :=
    hB.2.2.2.1.1.2.2.2.1
  rw [hMut] at hAcc
  cases hAcc

theorem MUT_I_q16_a1_MensuraHumanaPerSe_counterfeit_sat :
    ∃ M_counter, MUT_I_q16_a1_MensuraHumanaPerSe M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with dependentiaReiAbIntellectuHumano := CausalitasModus.perSe }, rfl, ?_⟩
  intro hB
  have hAcc : CausalitasModus.perSe = CausalitasModus.perAccidens :=
    hB.2.2.2.1.1.2.2.2.1
  cases hAcc

/-! ## Mutant 3: Natural Things False *Simpliciter* (`I.q17.a1`) -/

/-- Objection mutant (`I.q17.a1` obj. 1-3): natural things are false *simpliciter*. -/
def OBJ_I_q17_a1_ResFalsaSimpliciter (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.resNaturalisFalsaSimpliciter

theorem OBJ_I_q17_a1_ResFalsaSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q17_a1_ResFalsaSimpliciter M := by
  intro M hB hMut
  exact hB.2.2.2.2.1.1.2.1 hMut

theorem OBJ_I_q17_a1_ResFalsaSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_I_q17_a1_ResFalsaSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with resNaturalisFalsaSimpliciter := True }, trivial, ?_⟩
  intro hB
  exact hB.2.2.2.2.1.1.2.1 trivial

/-! ## Mutant 4: Life as Mere Accident Rather Than Substantial *Esse* (`I.q18.a2`) -/

/-- Objection mutant (`I.q18.a2` obj. 1-2): denies *vivere viventibus est esse*. -/
def OBJ_I_q18_a2_VivereNonEstEsse (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  ¬ M.vivereViventibusEstEsse

theorem OBJ_I_q18_a2_VivereNonEstEsse_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q18_a2_VivereNonEstEsse M := by
  intro M hB hMut
  exact hMut hB.2.2.2.2.2.2.1.1

theorem OBJ_I_q18_a2_VivereNonEstEsse_counterfeit_sat :
    ∃ M_counter, OBJ_I_q18_a2_VivereNonEstEsse M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with vivereViventibusEstEsse := False }, id, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.2.1.1

/-! ## Mutant 5: Collapsing Non-Bijective *Disputatio* Structure (`I.q16.a2`) -/

/-- Structural mutant: forces a standalone `res1` reply onto `I.q16.a2` (violating 0-reply non-bijectivity). -/
def MUT_I_q16_a2_StandaloneReply (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.hasReply .I_q16_a2 .res1

theorem MUT_I_q16_a2_StandaloneReply_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M →
      ¬ MUT_I_q16_a2_StandaloneReply M := by
  intro M hB hMut
  exact hB.2.1.2.2.2.2.1.2.2.1 .res1 hMut

theorem MUT_I_q16_a2_StandaloneReply_counterfeit_sat :
    ∃ M_counter, MUT_I_q16_a2_StandaloneReply M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody M_counter := by
  let M_bad : I_Q15_Q18_DeDeoUnoState :=
    { counterBaseState with
      hasReply := fun a r =>
        (a = .I_q16_a2 ∧ r = .res1) ∨
        counterBaseState.hasReply a r }
  refine ⟨M_bad, Or.inl ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact hB.2.1.2.2.2.2.1.2.2.1 .res1 (Or.inl ⟨rfl, rfl⟩)

end FormalSumma.Mutants.I_Q15_Q18_DeDeoUnoMutants
