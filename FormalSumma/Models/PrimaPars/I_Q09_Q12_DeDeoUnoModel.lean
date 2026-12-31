import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q09_Q12_DeDeoUno

/-!
@provenance st_id="I.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "ActusPurus", "Motus", "Accidens", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "Natura", "Substantia", "IpsumEsseSubsistens", "EssentiaDivina", "Virtus", "Gratia", "Beatitudo", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Non-trivial model witness for ST I, qq. 9-12 (I_Q09_Q12_DeDeoUno) instantiated directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse, omega0Ontologia, EntitasUniversi, petrusViator, paulusViator), proving RespondeoBody witnessState and distinctness (|D| > 1) with zero sorry/axiom/native_decide."
-/

namespace FormalSumma.Models.I_Q09_Q12_DeDeoUnoModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q09_Q12_DeDeoUno
open FormalSumma.Adjudicated.I_Q09_Q12_DeDeoUno

/-! ## Canonical Universe & Ontologia Witness -/

/-- The canonical universe bound by this model witness is definitionally `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/--
@non_trivial_witness
Instantiation of `FormalSumma.Adjudicated.I_Q09_Q12_DeDeoUno.I_Q09_Q12_DeDeoUnoState`
directly over `Ω₀`:
- Carrier `U := EntitasUniversi` (populating all six `GradusEntis` grades, including
  `deusActusPurus`, `angelusMichael`, `homo petrusViator`, `homo paulusViator`,
  `panisSubstantia`, `albedoInhaerens`, and `speciesEucharisticaSineSubiecto`).
- Ontology `ontologia := omega0Ontologia` (reused verbatim without modification).
- Representative creature `creaturaExemplum := .homo petrusViator` grounded in `Ω₀`.
- Packet-faithful `hasObjection`, `hasSedContra`, `hasReply`, and `replyResolvesObjection`
  predicates matching `disputatioOf` across all 25 articles (including non-bijective
  `I.q12.a6` and zero-`Sed contra` `I.q10.a1`).
-/
def witnessState : I_Q09_Q12_DeDeoUnoState where
  ip                      := defaultIP
  U                       := EntitasUniversi
  ontologia               := omega0Ontologia
  deus                    := .deusActusPurus
  creaturaExemplum        := .homo petrusViator
  essentiaDei             := ⟨.deusActusPurus⟩
  esseDei                 := ⟨.deusActusPurus⟩
  naturaDei               := ⟨.deusActusPurus⟩
  aeternitasDei           := .deusActusPurus
  distinctioEntisEtUni    := ⟨fun _ _ => True, fun r1 r2 => r1 ≠ r2⟩
  ensRatio                := ⟨"ens"⟩
  unumRatio               := ⟨"unum"⟩
  aeternumQualificatum    := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      match r, x with
      | .proprieEtSimpliciter, .deusActusPurus => True
      | .perParticipationemEsse, .homo _ => True
      | .perParticipationemEsse, .angelusMichael => True
      | _, _ => False
  }
  mediumVisionis          := ⟨.deusActusPurus, .deusActusPurus⟩
  visioneQualificata      := {
    simpliciter  := fun _ => False
    secundumQuid := fun r x =>
      match r, x with
      | .quoadModumReiVisae, .deusActusPurus => True
      | _, _ => False
  }
  cognitioNaturalisStatus := ⟨True, False⟩
  -- Many-to-many Disputatio interface
  hasObjection            := fun a o => ∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings
  hasSedContra            := fun a s =>
    match a, s with
    | .I_q10_a1, _ => False
    | _, .sc1 => True
  hasReply                := fun a r => ∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings
  replyResolvesObjection  := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
  -- Question 9: De Dei immutabilitate (aa. 1-2)
  estOmninoImmutabilis                   := fun x => x = .deusActusPurus
  moveturAliquoModo                      := fun x => x ≠ .deusActusPurus
  infinitaPlenitudoPerfectionis          := fun x => x = .deusActusPurus
  solusDeusOmninoImmutabilis             := True
  mutabilisSecundumModum                 := fun x _ => x ≠ .deusActusPurus
  mutabilisExPotentiaAlterius            := fun x => x ≠ .deusActusPurus
  conservatioDivinaUtContinuataActio     := True
  -- Question 10: De aeternitate Dei (aa. 1-6)
  definitioAeternitatisBoethiiValida     := True
  interminabilisCarensPrincipioEtFine    := True
  aeternitasTotaSimulSineSuccessione     := True
  perfectaPossessioVitaeImmutabilis      := True
  tempusNumerusMotusPriusEtPosterius     := True
  estAeternus                            := fun x => x = .deusActusPurus
  aeternitasConsequiturImmutabilitatem   := True
  deusEstSuaAeternitas                   := True
  creaturaEstSuaDuratio                  := fun x => x = .deusActusPurus
  aeternitasProprieInSoloDeo             := True
  aeternitasDiffertATempore              := True
  differtEssentialiter                   := fun m1 m2 mode =>
    m1 = .aeternitas ∧ m2 = .tempus ∧ mode = .perSeTotaSimul
  mensuraEssendiPermanens                := fun m => m = .aeternitas
  mensuraMotusSuccessiva                 := fun m => m = .tempus
  aevumMediumInterAeternitatemEtTempus   := True
  aevumMensuratEsseIntransmutabileAdiunctum := True
  habetPriusEtPosteriusInSe              := fun m => m = .tempus
  compatiturPriusEtPosteriusAdiunctum    := fun m => m = .aevum
  estUnumAevumTantum                     := True
  estUnumTempusTantum                    := True
  mensuratioPerSimplicissimumGeneris     := True
  -- Question 11: De unitate Dei (aa. 1-4)
  unumAdditRemSupraEns                   := False
  unumSignificatEnsIndivisum             := True
  unumConvertiturCumEnte                 := True
  esseCuiuslibetConsistitInIndivisione   := True
  unumOpponiturMultis                    := fun _ => True
  unumPriusMultitudineSecundumRationem   := True
  deusEstUnus                            := True
  pluresDiiPossibiles                    := False
  probaturUnitasDeiVia                   := fun _ => True
  deusEstMaximeUnus                      := True
  deusEstMaximeEns                       := True
  deusEstMaximeIndivisus                 := True
  -- Question 12: Quomodo Deus a nobis cognoscatur (aa. 1-13)
  intellectusCreatusPotestVidereEssentiamDei     := True
  deusMaximeCognoscibilisInSe                    := True
  visioDeiNecessariaAdUltimamBeatitudinem        := True
  desideriumNaturaleCausaePrimaeNonInane         := True
  essentiaDeiVideturPerSpeciemCreatam            := False
  essentiaDeiIpsaFitFormaIntelligibilis          := True
  requiriturLumenGloriaExPartePotentiae          := True
  essentiaDeiVideturOculoCorporeo                := False
  deusVideturSensuAutImaginatione                := False
  deusVideturSoloIntellectu                      := True
  intellectusCreatusNaturaliterVidetDeum         := False
  cognitumInCognoscenteSecundumModumCognoscentis := True
  cognoscereIpsumEsseSubsistensConnaturalSoliDeo := True
  intellectusCreatusIndigetLumineGloria          := True
  lumenGloriaEstDispositioSupernaturalisCreata   := True
  beatiEfficiunturDeiformes                      := True
  unusAlioPerfectiusVidetDeum                    := True
  diversitasVisionisExLumineGloriaEtCaritate     := True
  intellectusCreatusComprehenditDeum             := False
  comprehendereEstCognoscereQuantumCognoscibilis := True
  deusInfiniteCognoscibilisEst                   := True
  lumenGloriaInfinitumInCreatura                 := False
  vidensDeumCognoscitOmniaQuaeDeusFacitAutPotest := False
  tantoPluraInDeoCognoscunturQuantoPerfectiusVidetur := True
  eaQuaeInDeoVidenturCognoscunturPerAliasSimilitudines := False
  eaQuaeInDeoVidenturPerSolamEssentiamDivinamVidentur  := True
  omniaQuaeInDeoVidenturSimulVidentur            := True
  omniaQuaeInDeoVidenturSuccessiveVidentur      := False
  homoInHacVitaMortaliPotestVidereEssentiamDei   := False
  cognitioNaturalisIncipitASensu                 := True
  ratioNaturalisCognoscitDeumAnEst               := True
  ratioNaturalisCognoscitDeiEssentiamQuidEst     := False
  cognitioPerGratiamPerfectiorQuamNaturalis      := True
  gratiaConfortatLumenNaturaleEtSignaFormat      := True
  cognitioPerGratiamInViaEstVisioEssentiae       := False

/-! ## Direct `rfl` Unifications with `Ω₀` -/

/-- Definitional unification tying `witnessUniverse` directly to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Definitional unification tying `witnessState.ontologia` directly to `omega0Ontologia`. -/
theorem witness_ontologia_eq_omega0 : witnessState.ontologia = omega0Ontologia := rfl

/-- Definitional unification tying `witnessState.deus` to `EntitasUniversi.deusActusPurus`. -/
theorem witness_deus_eq_omega0 : witnessState.deus = EntitasUniversi.deusActusPurus := rfl

/-- Definitional unification tying `witnessState.creaturaExemplum` to `petrusViator` in `Ω₀`. -/
theorem witness_creatura_eq_petrus : witnessState.creaturaExemplum = .homo petrusViator := rfl

/-! ## Non-Triviality (`|D| > 1`) Theorems -/

/--
@non_trivial_witness
Proves `|agents| > 1` and distinctness of canonical rational agents in `Ω₀` (`petrusViator ≠ paulusViator`).
-/
theorem witness_non_trivial_agents :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length :=
  ⟨omega0_non_trivial_agents, by decide⟩

/--
@non_trivial_witness
Proves `|U| > 1` over `EntitasUniversi` and distinctness of God, angels, `petrusViator`, `paulusViator`, bread, and accidents.
-/
theorem witness_non_trivial_entities :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.angelusMichael ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.panisSubstantia ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  decide

/-! ## Main Model-Satisfaction Proof -/

/-- `witnessState` (instantiated directly over `Ω₀`) satisfies the full `RespondeoBody` of `I_Q09_Q12_DeDeoUno`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q09_Q12_DeDeoUno.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      rcases hO with ⟨r, m, hm⟩
      exact ⟨r, m, ⟨o, m, hm⟩, hm⟩
    · intro _ _ _ _ h; exact h
    · intro s h; exact h
    · refine ⟨⟨.res1, .refutedPremise, by decide⟩,
        ⟨.res2, .refutedPremise, by decide⟩,
        ⟨.res2, .refutedPremise, by decide⟩,
        trivial,
        ⟨.obj1, .refutedPremise, by decide⟩,
        ⟨.obj2, .refutedPremise, by decide⟩,
        ?_, ?_⟩
      · intro r hr
        rcases hr with ⟨o, m, hm⟩
        cases r <;> cases o <;> cases m <;> simp [disputatioOf] at hm <;>
          first | exact Or.inl rfl | exact Or.inr rfl
      · intro hr
        rcases hr with ⟨o, m, hm⟩
        cases o <;> cases m <;> simp [disputatioOf] at hm
    · intro _ _ _ _ h; exact h
  · -- CoreQ9_Immutabilitas
    refine ⟨⟨rfl, rfl, (fun h => h rfl), rfl⟩,
      ⟨trivial, trivial, (fun _ h => h rfl), (fun h => h rfl), (by intro h; cases h), ?_⟩⟩
    intro c hc
    cases c with
    | deusActusPurus => exact False.elim (hc rfl)
    | angelusMichael => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | homo _ => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | panisSubstantia => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | corpusNaturaleLapideum => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | animalIrrationaleBrutum => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | albedoInhaerens => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | habitusQualitasInhaerens => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | speciesEucharisticaSineSubiecto => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
  · -- CoreQ10_Aeternitas
    refine ⟨⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨rfl, trivial, trivial, rfl, ?_⟩,
      ⟨trivial, rfl, trivial, (by intro h; cases h), trivial⟩,
      ⟨trivial, ⟨rfl, rfl, rfl⟩, rfl, rfl⟩,
      ⟨trivial, trivial, rfl, (by intro h; cases h), rfl, (by intro h; cases h), (by intro h; cases h)⟩,
      ⟨trivial, trivial, trivial⟩⟩
    intro c hc
    cases c with
    | deusActusPurus => exact False.elim (hc rfl)
    | angelusMichael => intro h; cases h
    | homo _ => intro h; cases h
    | panisSubstantia => intro h; cases h
    | corpusNaturaleLapideum => intro h; cases h
    | animalIrrationaleBrutum => intro h; cases h
    | albedoInhaerens => intro h; cases h
    | habitusQualitasInhaerens => intro h; cases h
    | speciesEucharisticaSineSubiecto => intro h; cases h
  · -- CoreQ11_Unitas
    refine ⟨⟨id, trivial, trivial, trivial, trivial, (by dsimp [witnessState]; decide)⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, id, fun _ => trivial⟩,
      ⟨trivial, trivial, trivial, rfl, rfl, rfl⟩⟩
  · -- CoreQ12_CognitioDei
    exact ⟨⟨trivial, trivial, trivial, trivial⟩,
      ⟨id, trivial, trivial, rfl⟩,
      ⟨id, id, trivial⟩,
      ⟨id, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨id, trivial, trivial, id⟩,
      ⟨id, trivial⟩,
      ⟨id, trivial⟩,
      ⟨trivial, id⟩,
      ⟨id, id⟩,
      ⟨trivial, trivial, id, trivial, id⟩,
      ⟨trivial, trivial, id⟩⟩

/-- Concrete downstream check: `petrusViator` and `paulusViator` in `Ω₀` are both mutable *ex potentia alterius* and distinct from God's eternity. -/
theorem omega0_viatores_mutable_and_non_eternal :
    (witnessState.mutabilisExPotentiaAlterius (.homo petrusViator) ∧
     ¬ witnessState.creaturaEstSuaDuratio (.homo petrusViator)) ∧
    (witnessState.mutabilisExPotentiaAlterius (.homo paulusViator) ∧
     ¬ witnessState.creaturaEstSuaDuratio (.homo paulusViator)) := by
  have hQ9 := (thm_I_q9_a2 witnessState witness_satisfies_body).2.2.2.2.1
  have hQ10 := (thm_I_q10_a2 witnessState witness_satisfies_body).2.2.2.2.1
  exact ⟨⟨(hQ9 (.homo petrusViator) (by decide)).1, hQ10 (.homo petrusViator) (by decide)⟩,
         ⟨(hQ9 (.homo paulusViator) (by decide)).1, hQ10 (.homo paulusViator) (by decide)⟩⟩

end FormalSumma.Models.I_Q09_Q12_DeDeoUnoModel
