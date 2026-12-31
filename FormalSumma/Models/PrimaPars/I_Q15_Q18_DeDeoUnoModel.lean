import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q15_Q18_DeDeoUno

/-!
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Exemplar", "Ratio", "Verum", "Ens", "Esse", "Essentia", "Quidditas", "Natura", "Suppositum", "Adaequatio", "Intellectus", "QuodIntelligitur", "QuoIntelligitur", "AnalogiaEntis", "IdemRe", "DifferensRatione", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "ActusPurus"]
@english_summary "Explicit non-trivial semantic witness model for cluster I_Q15_Q18_DeDeoUno (ST I, qq. 15-18: Divine Ideas, Truth, Falsity, and Divine Life), grounded in the canonical Thomistic universe Ω₀, petrusViator, paulusViator, and omega0Ontologia, satisfying RespondeoBody."
-/

namespace FormalSumma.Models.I_Q15_Q18_DeDeoUnoModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q15_Q18_DeDeoUno
open FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno

/-- Canonical universe witness `Ω₀` (`petrusViator` and `paulusViator` with distinct ontological grades). -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) carries a multi-agent domain (`|agents| = 2 > 1`) with
`petrusViator ≠ paulusViator`, yielding distinct `EntitasUniversi` creatures
`homo petrusViator ≠ homo paulusViator` alongside `deusActusPurus`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · intro h
    injection h with hEq
    exact omega0_non_trivial_agents hEq

/-- Modal ordering separating fittingness (`conveniens`) and suppositional necessity from absolute necessity (`necessariumAbsolute`). -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Explicit `I_Q15_Q18_DeDeoUnoState` grounded in `Ω₀`, `petrusViator`, and `omega0Ontologia`. -/
def witnessState : FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.I_Q15_Q18_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  deus := .deusActusPurus
  creatura := .homo petrusViator
  essentiaDei := ⟨.deusActusPurus⟩
  esseDei := ⟨.deusActusPurus⟩
  naturaDei := ⟨.deusActusPurus⟩
  quidditasRei := ⟨.homo petrusViator⟩
  suppositumEntis := ⟨.homo petrusViator⟩
  distinctioIdearum :=
    { idemRe := fun _ _ => True
      differensRatione := fun r1 r2 => r1 ≠ r2 }
  distinctioTranscendentalium :=
    { idemRe := fun _ _ => True
      differensRatione := fun r1 r2 => r1 ≠ r2 }
  ratioIdeaePrimus := ⟨"ratio_ideae_hominis"⟩
  ratioIdeaeSecundus := ⟨"ratio_ideae_angeli"⟩
  ratioEntis := ⟨"ratio_entis"⟩
  ratioVeri := ⟨"ratio_veri"⟩
  ratioBoni := ⟨"ratio_boni"⟩
  cognitioIdeaDivina := ⟨.deusActusPurus, ⟨"essentia_divina_ut_idea"⟩⟩
  cognitioVitaDivina := ⟨.deusActusPurus, ⟨"essentia_divina_ut_vita"⟩⟩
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
  -- Question 15: De Ideis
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
  -- Question 16: De Veritate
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
  -- Question 17: De Falsitate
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
  -- Question 18: De Vita Dei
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

/-- Verification that `witnessState` satisfies the full `DisputatioWellFormed` condition. -/
theorem witness_disputatio : DisputatioWellFormed witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a o ho
    rcases ho with ⟨r, m, hmem⟩ | hdir
    · exact Or.inl ⟨r, m, Or.inl ⟨o, m, hmem⟩, hmem⟩
    · exact Or.inr hdir
  · intro a r o m h
    exact h
  · intro a r s m h
    exact h
  · intro a
    rfl
  · refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [witnessState, disputatioOf]
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact Or.inl ⟨.res1, .refutedPremise, by simp [disputatioOf]⟩
    · exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by simp [disputatioOf]⟩
    · exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by simp [disputatioOf]⟩
    · exact Or.inl ⟨.obj1, .refutedPremise, by simp [disputatioOf]⟩
    · exact Or.inl ⟨.obj2, .distinguishedSecundumQuid, by simp [disputatioOf]⟩
    · exact Or.inl ⟨.obj3, .distinguishedSecundumQuid, by simp [disputatioOf]⟩
    · exact Or.inr ⟨.sc1, .qualifiedSedContra, by simp [disputatioOf]⟩
    · simp [witnessState, disputatioOf]
    · simp [witnessState, disputatioOf]
    · simp [witnessState, disputatioOf]
    · simp [witnessState, disputatioOf]
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact Or.inl ⟨.res1, .refutedPremise, by simp [disputatioOf]⟩
    · exact Or.inl ⟨.res2, .refutedPremise, by simp [disputatioOf]⟩
    · exact Or.inr (by simp [disputatioOf])
    · exact Or.inl ⟨.obj1, .refutedPremise, by simp [disputatioOf]⟩
    · exact Or.inl ⟨.obj2, .refutedPremise, by simp [disputatioOf]⟩
    · simp [witnessState, disputatioOf]
    · simp [witnessState, disputatioOf]
    · simp [witnessState, disputatioOf]
    · simp [witnessState, disputatioOf]
    · simp [witnessState, disputatioOf]
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [witnessState, disputatioOf]

/-- Verification that `witnessState` satisfies `CoreQ15_DeIdeis`. -/
theorem witness_core_q15 : CoreQ15_DeIdeis witnessState := by
  refine ⟨?_, ?_, ?_⟩
  · exact ⟨rfl, trivial, trivial, trivial, trivial, trivial, trivial, rfl⟩
  · refine ⟨trivial, trivial, trivial, trivial, rfl, ?_, trivial, ?_⟩ <;> simp [witnessState]
  · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩

/-- Verification that `witnessState` satisfies `CoreQ16_DeVeritate`. -/
theorem witness_core_q16 : CoreQ16_DeVeritate witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨trivial, trivial, rfl, rfl, trivial, ?_, ?_, ?_⟩
    · intro h; cases h
    · exact ⟨fun h => EntitasUniversi.noConfusion h, Or.inl rfl⟩
    · exact ⟨fun h => EntitasUniversi.noConfusion h, Or.inr rfl⟩
  · refine ⟨trivial, trivial, rfl, ?_, ?_, ?_, ?_⟩
    · intro h; cases h
    · intro h; cases h
    · exact ⟨rfl, Or.inl rfl⟩
    · exact ⟨rfl, Or.inr rfl⟩
  · refine ⟨trivial, trivial, trivial, ?_, trivial, ?_⟩ <;> simp [witnessState]
  · refine ⟨trivial, trivial, trivial, ?_, trivial, ?_⟩ <;> simp [witnessState]
  · exact ⟨trivial, trivial, trivial, rfl, rfl⟩
  · exact ⟨rfl, trivial, trivial⟩
  · exact ⟨trivial, trivial, trivial⟩
  · exact ⟨trivial, trivial, trivial⟩

/-- Verification that `witnessState` satisfies `CoreQ17_DeFalsitate`. -/
theorem witness_core_q17 : CoreQ17_DeFalsitate witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨rfl, id, id, trivial, Or.inl rfl, Or.inr rfl⟩
  · exact ⟨id, trivial, trivial⟩
  · exact ⟨trivial, trivial, rfl⟩
  · exact ⟨trivial, trivial, trivial⟩

/-- Verification that `witnessState` satisfies `CoreQ18_DeVitaDei`. -/
theorem witness_core_q18 : CoreQ18_DeVitaDei witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact ⟨trivial, trivial, trivial⟩
  · exact ⟨trivial, trivial, trivial, rfl⟩
  · exact ⟨trivial, trivial, trivial, rfl, fun _ => trivial⟩
  · exact ⟨trivial, trivial, trivial, trivial, rfl⟩

/-- `witnessState` satisfies the full adjudicated `RespondeoBody` for `I_Q15_Q18_DeDeoUno`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno.RespondeoBody witnessState :=
  ⟨defaultIP_conjunction,
   witness_disputatio,
   witness_core_q15,
   witness_core_q16,
   witness_core_q17,
   witness_core_q18⟩

end FormalSumma.Models.I_Q15_Q18_DeDeoUnoModel
