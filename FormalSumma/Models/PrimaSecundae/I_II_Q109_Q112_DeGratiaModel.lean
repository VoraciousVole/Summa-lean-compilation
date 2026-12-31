import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q109_Q112_DeGratia

/-!
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "Habitus", "Participatio", "Virtus", "Essentia", "GratiaOperans", "GratiaCooperans", "Conveniens", "PeccatumMortale", "Simpliciter", "BonumCommune", "Ratio", "Esse", "StatusViae"]
@english_summary "Non-trivial Ω₀-grounded model witnessing consistency of the adjudicated De Gratia treatise (ST I-II, qq. 109-112, 24 articles, including physics-isolated q.109.a1 and non-bijective Disputatio structures in q.109.a10 and q.110.a4)."
-/

namespace FormalSumma.Models.I_II_Q109_Q112_DeGratiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia
open FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity anchoring `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
The rational domain inside `witnessUniverse` (`Ω₀`) has cardinality strictly greater than 1:
`petrusViator` (personId 1, justified with sanctifying grace) and `paulusViator` (personId 2,
without sanctifying grace) are distinct rational agents, and the ontology distinguishes
pure act (`deusActusPurus`) from composite rational substance (`homo petrusViator`) and
inherent accident (`albedoInhaerens`).
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.angelusMichael := by
  decide

/-- Three-tier Thomistic modal operator distinguishing suppositional necessity and fittingness from absolute necessity. -/
def witnessModalitas : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Conceptual distinction operator (`idem re, differens ratione`) anchored in `Ω₀`. -/
def witnessDistinctio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => witnessUniverse.eucharistia = true
  differensRatione := fun a b => a ≠ b

/-- Non-bijective *Disputatio* witness for `I-II.q109.a10` (3 OBJ, 1 SC, 2 RES; `obj2` answered directly in *respondeo*). -/
def witnessDisputatioQ109A10 : DisputatioQ109A10 where
  numObj                  := 3
  numSc                   := 1
  numRes                  := 2
  targetOf                := fun
    | .res1 => .obj1
    | .res2 => .obj3
  modeOfObj               := fun
    | .obj1 => .refutedPremise
    | .obj2 => .directRespondeo
    | .obj3 => .refutedPremise
  res1AnswersObj1         := petrusViator.statusViae = .inVia
  respDirectlyAnswersObj2 := paulusViator.statusViae = .inVia
  res2AnswersObj3         := petrusViator.graceAndHabits.sanctifyingGrace = true

/-- Non-bijective *Disputatio* witness for `I-II.q110.a4` (4 OBJ, 1 SC, 3 RES; `obj2` answered directly in *respondeo*). -/
def witnessDisputatioQ110A4 : DisputatioQ110A4 where
  numObj                  := 4
  numSc                   := 1
  numRes                  := 3
  targetOf                := fun
    | .res1 => .obj1
    | .res2 => .obj3
    | .res3 => .obj4
  modeOfObj               := fun
    | .obj1 => .distinguishedSecundumQuid
    | .obj2 => .directRespondeo
    | .obj3 => .refutedPremise
    | .obj4 => .refutedPremise
  res1DistinguishesObj1   := petrusViator.statusViae = .inVia
  respDirectlyAnswersObj2 := paulusViator.statusViae = .inVia
  res2AnswersObj3         := petrusViator.graceAndHabits.infusedVirtues = true
  res3AnswersObj4         := petrusViator.personId ≠ paulusViator.personId

/--
@non_trivial_witness
Concrete `I_II_Q109_Q112_DeGratiaState` grounded in `Ω₀`, `petrusViator` (justified viator
in `sanctifyingGrace`), `paulusViator` (viator lacking sanctifying grace yet retaining
`synderesis`), and `omega0Ontologia` (`deusActusPurus`, `homo petrusViator`, `albedoInhaerens`).
-/
def witnessState : I_II_Q109_Q112_DeGratiaState where
  ip                 := defaultIP
  regestum           := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  modalitas          := witnessModalitas
  distinctioRationis := witnessDistinctio
  ratioOperans       := ⟨"gratiaOperans"⟩
  ratioCooperans     := ⟨"gratiaCooperans"⟩
  ratioPraeveniens   := ⟨"gratiaPraeveniens"⟩
  ratioSubsequens    := ⟨"gratiaSubsequens"⟩

  -- I-II.q109.a1 [PHYS]
  q109a1_lumenNaturaleIntellectus         := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  q109a1_cognoscitVerumNaturaleSineHabitu := paulusViator.graceAndHabits.synderesis = true
  q109a1_cognoscitVerumNaturaleSineMotu   := omega0Ontologia.habetPotentiamPass .deusActusPurus
  q109a1_cognoscitVerumSupernatSineGratia := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a1_cognoscitVerumSupernatCumGratia  := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a1_requiritMotumDivinum             := fun _ => omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q109a1_exemplumMotusCaelestis           := fun c => c.motusOrbiumCaelestium

  -- I-II.q109.a2
  q109a2_integra_bonumTotaleSineHabitu    := paulusViator.graceAndHabits.synderesis = true
  q109a2_integra_bonumTotaleSineMotu      := omega0Ontologia.habetPotentiamPass .deusActusPurus
  q109a2_integra_bonumSupernatSineGratia  := paulusViator.graceAndHabits.infusedVirtues = true
  q109a2_bonumSineHabitu :=
    { simpliciter := fun s => s = .naturaIntegra ∧ paulusViator.graceAndHabits.synderesis = true
      secundumQuid := fun r s =>
        (s = .naturaCorrupta ∧ r = .bonumParticulareProportionatum ∧
          paulusViator.graceAndHabits.synderesis = true) ∨
        (s = .naturaIntegra ∧ petrusViator.graceAndHabits.synderesis = true) }
  q109a2_corrupta_requiritGratiamSanantem := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a2_corrupta_requiritGratiamElev     := petrusViator.graceAndHabits.infusedVirtues = true

  -- I-II.q109.a3
  q109a3_integra_dilectioNaturalisSineG   := paulusViator.graceAndHabits.synderesis = true
  q109a3_integra_dilectioCaritatisSineG   := paulusViator.graceAndHabits.charity = true
  q109a3_corrupta_dilectioNaturalisSineG  := paulusViator.graceAndHabits.acquiredJustice = true
  q109a3_corrupta_dilectioNaturalisCumG   := petrusViator.graceAndHabits.acquiredJustice = true
  q109a3_corrupta_dilectioCaritatisSineG  := paulusViator.graceAndHabits.charity = true
  q109a3_requiritGratiamProCaritate       := petrusViator.graceAndHabits.charity = true

  -- I-II.q109.a4
  q109a4_integra_substantiaSineGratia     := paulusViator.graceAndHabits.synderesis = true
  q109a4_integra_modusCaritatisSineGratia := paulusViator.graceAndHabits.charity = true
  q109a4_corrupta_substantiaSineGratia    := paulusViator.graceAndHabits.acquiredJustice = true
  q109a4_corrupta_modusCaritatisSineGratia := paulusViator.graceAndHabits.charity = true
  q109a4_cumGratiaEtRectaIntentioneModus  := petrusViator.graceAndHabits.charity = true
  q109a4_implereExCaritateRequiritGratiam := petrusViator.graceAndHabits.sanctifyingGrace = true

  -- I-II.q109.a5
  q109a5_vitaAeternaExceditNaturam        := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q109a5_integra_mereturSineGratia        := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a5_corrupta_mereturSineGratia       := paulusViator.graceAndHabits.charity = true
  q109a5_cumGratia_mereturVitamAeternam   := petrusViator.graceAndHabits.sanctifyingGrace = true

  -- I-II.q109.a6
  q109a6_praeparatioSineHabituPriori      := paulusViator.statusViae = .inVia
  q109a6_praeparatioSineAuxilioMovente    := petrusViator.personId = paulusViator.personId
  q109a6_auxiliumMovensNecessarium        := petrusViator.statusViae = .inVia
  q109a6_vitaturRegressusAdInfinitum      := petrusViator.personId ≠ paulusViator.personId

  -- I-II.q109.a7
  q109a7_resurgitSineGratia               := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_resurgitCumGratia                := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_reparatSineGratia                := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_requiritGratiamAdReparandum      := fun _ => petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_cessatioActusSineGratia :=
    { simpliciter := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
      secundumQuid := fun r s =>
        s = .naturaCorrupta ∧ r = .cessatioActusSinguli ∧
        paulusViator.statusViae = .inVia }

  -- I-II.q109.a8
  q109a8_integra_vitatOmneMortaleCumMotu  := petrusViator.statusViae = .inVia
  q109a8_integra_vitatOmneVenialeCumMotu  := petrusViator.statusViae = .inVia
  q109a8_integra_vitatOmneMortaleSineMotu := omega0Ontologia.habetPotentiamPass .deusActusPurus
  q109a8_corrupta_vitatOmneMortaleSineG   := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a8_corrupta_vitatSingulumMortaleSinG := paulusViator.graceAndHabits.synderesis = true
  q109a8_reparata_vitatOmneMortaleCumG    := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a8_reparata_vitatSingulumVenialeCumG := petrusViator.graceAndHabits.charity = true
  q109a8_reparata_vitatOmneVenialeCollVia := petrusViator.statusViae = .comprehensorBeatus

  -- I-II.q109.a9
  q109a9_bonumPostGratiamSineAuxilio      := petrusViator.statusViae = .comprehensorBeatus
  q109a9_vitatPeccatumPostGratiamSineAux  := paulusViator.statusViae = .comprehensorBeatus
  q109a9_requiritUlteriusAuxiliumInVia    := petrusViator.statusViae = .inVia

  -- I-II.q109.a10 [NON-BIJ]
  q109a10_habetHabitualemPerseverantiam   := petrusViator.graceAndHabits.infusedVirtues = true
  q109a10_habetFirmitatemPropositiInVia   := petrusViator.graceAndHabits.charity = true
  q109a10_perseverantiaFinalisSineAuxSpec := petrusViator.statusViae = .comprehensorBeatus
  q109a10_perseverantiaFinalisCumAuxSpec  := petrusViator.statusViae = .inVia
  q109a10_perseverantiaFinalisEstDonum    := petrusViator.graceAndHabits.sanctifyingGrace = true
  disputatioQ109A10                       := witnessDisputatioQ109A10

  -- I-II.q110.a1
  q110a1_significatGratiam                := fun _ => witnessUniverse.agents.length > 1
  q110a1_dilectioDeiEstEffectiva          := petrusViator.graceAndHabits.sanctifyingGrace = true
  q110a1_ponitAliquidInAnima              := petrusViator.graceAndHabits.infusedVirtues = true
  q110a1_effectusTemporalis :=
    { simpliciter := fun _ => omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
      secundumQuid := fun r _ => r = .donumGratisDatum ∧ witnessUniverse.eucharistia = true }

  -- I-II.q110.a2
  q110a2_estSubstantia                    := omega0Ontologia.gradus .albedoInhaerens = .substantiaCompositaRationalis
  q110a2_estMotusTransiensTantum          := omega0Ontologia.gradus .albedoInhaerens = .actusPurusDeus
  q110a2_estAccidensInhaerens             := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  q110a2_estPrimaSpeciesQualitatis        := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  q110a2_gradusGratiae                    := omega0Ontologia.gradus .albedoInhaerens

  -- I-II.q110.a3
  q110a3_gratiaIdemReCumVirtute           := petrusViator.personId = paulusViator.personId
  q110a3_gratiaDifferensRationeAVirtute   := petrusViator.personId ≠ paulusViator.personId
  q110a3_gratiaEstHabitusEntitativus      := petrusViator.graceAndHabits.sanctifyingGrace = true
  q110a3_virtusEstHabitusOperativus       := petrusViator.graceAndHabits.infusedVirtues = true
  q110a3_participatioDivinaeNaturae       := petrusViator.graceAndHabits.charity = true
  q110a3_virtusFluitAGratia               := petrusViator.graceAndHabits.sanctifyingGrace = true

  -- I-II.q110.a4 [NON-BIJ]
  q110a4_subiectumGratiae                 := fun s => s = .essentiaAnimae
  q110a4_subiectumVirtutis                := fun s => s = .potentiaAnimae
  disputatioQ110A4                        := witnessDisputatioQ110A4

  -- I-II.q111.a1
  q111a1_divisioGratiaeConveniens         := witnessUniverse.agents.length > 1
  q111a1_exhaustivaDivisio                := fun s => s = .gratiaGratumFaciens ∨ s = .gratiaGratisData
  q111a1_ordinatImmediateAdDeum           := fun s => s = .gratiaGratumFaciens
  q111a1_ordinatAdBonumCommune            := fun s => s = .gratiaGratisData

  -- I-II.q111.a2
  q111a2_operatioValida                   := fun _ _ => petrusViator.graceAndHabits.sanctifyingGrace = true
  q111a2_mensMoveturNonMovet              := fun m => m = .gratiaOperans
  q111a2_mensMoveturEtMovet               := fun m => m = .gratiaCooperans
  q111a2_preservatActumHumanum            := petrusViator.statusViae = .inVia

  -- I-II.q111.a3
  q111a3_praevenitEffectus                := fun e₁ e₂ => ordoEffectus e₁ < ordoEffectus e₂
  q111a3_subsequiturEffectus              := fun e₂ e₁ => ordoEffectus e₁ < ordoEffectus e₂

  -- I-II.q111.a4
  q111a4_donumValidum                     := fun _ => witnessUniverse.eucharistia = true
  q111a4_pertinetAdOfficium               := fun d o => o = officiumDeCharismate d
  q111a4_satisfacitOfficium               := fun _ => witnessUniverse.dimensioSust = true

  -- I-II.q111.a5
  q111a5_nobiliorSimpliciter              := fun a b => a = .gratiaGratumFaciens ∧ b = .gratiaGratisData
  q111a5_manifestior :=
    { simpliciter := fun _ => omega0Ontologia.esseIdemCumEssentia .panisSubstantia
      secundumQuid := fun o s => o = .confirmatioDoctrinae ∧ s = .gratiaGratisData }

  -- I-II.q112.a1
  q112a1_gratiaExceditNaturamCreatam      := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q112a1_deusEstCausaPrincipalisPerSe     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q112a1_creaturaEstCausaPrincipalisPerSe := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  q112a1_creaturaPotestEsseInstrumentalis := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  q112a1_modusCausalitatisPrincipali      := CausalitasModus.perSe
  q112a1_gradusDei                        := omega0Ontologia.gradus .deusActusPurus

  -- I-II.q112.a2
  q112a2_requiritPraeparationem           := fun a => a = .donumHabituale
  q112a2_motioDivinaCausatPraeparationem  := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus

  -- I-II.q112.a3
  q112a3_praeparatioExSe                  := paulusViator.graceAndHabits.synderesis = true
  q112a3_praeparatioADeoMovente           := petrusViator.statusViae = .inVia
  q112a3_conferturGratia                  := petrusViator.graceAndHabits.sanctifyingGrace = true

  -- I-II.q112.a4
  q112a4_aequalitasGratiae :=
    { simpliciter := fun _ =>
        petrusViator.graceAndHabits.sanctifyingGrace = paulusViator.graceAndHabits.sanctifyingGrace
      secundumQuid := fun r _ =>
        r = .exParteFinisUltimi ∧ petrusViator.statusViae = paulusViator.statusViae }
  q112a4_maiorExMensuraDeiDisponentis     := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q112a4_gradusPrimus                     := petrusViator.personId
  q112a4_gradusSecundus                   := paulusViator.personId

  -- I-II.q112.a5
  q112a5_scitGratiamInVia                 := fun m => m = .perRevelationem ∨ m = .perSignaConiecturalia
  q112a5_certitudoInfallibilis            := fun m => m = .perRevelationem

/-- Verification that `witnessState` satisfies every conjunct of `BodyQ109`. -/
theorem witness_satisfies_q109 : BodyQ109 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_⟩
  · exact trivial
  · rfl
  · exact fun h => h rfl
  · intro h; cases h
  · rfl
  · exact fun _ => rfl
  · exact fun _ _ => Iff.rfl
  · exact fun _ h => h
  · rfl
  · exact fun h => h rfl
  · intro h; cases h
  · exact ⟨rfl, rfl⟩
  · rintro ⟨h, _⟩; cases h
  · exact Or.inl ⟨rfl, rfl, rfl⟩
  · rintro (⟨_, h, _⟩ | ⟨h, _⟩) <;> cases h
  · rintro (⟨_, h, _⟩ | ⟨h, _⟩) <;> cases h
  · rfl
  · rfl
  · rfl
  · intro h; cases h
  · intro h; cases h
  · rfl
  · intro h; cases h
  · rfl
  · rfl
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · rfl
  · rfl
  · exact fun h => GradusEntis.noConfusion h
  · intro h; cases h
  · intro h; cases h
  · rfl
  · rfl
  · intro h; cases h
  · rfl
  · intro h; cases h
  · intro h; cases h
  · rfl
  · intro _; exact ⟨fun h => Bool.noConfusion h, rfl⟩
  · intro h; cases h
  · exact ⟨rfl, rfl, rfl⟩
  · rintro ⟨_, h, _⟩; cases h
  · rfl
  · rfl
  · exact fun h => h rfl
  · intro h; cases h
  · rfl
  · rfl
  · rfl
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · rfl
  · rfl
  · rfl
  · intro h; cases h
  · rfl
  · rfl

/-- Verification that `witnessState` satisfies every conjunct of `BodyQ110`. -/
theorem witness_satisfies_q110 : BodyQ110 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_⟩
  · intro _; exact Nat.succ_lt_succ (Nat.zero_lt_succ 0)
  · rfl
  · rfl
  · intro h; cases h
  · exact ⟨rfl, rfl⟩
  · intro h; cases h
  · intro h; cases h
  · rfl
  · exact trivial
  · rfl
  · intro h; cases h
  · intro h; cases h
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · intro h; cases h
  · rfl
  · intro h; cases h

/-- Verification that `witnessState` satisfies every conjunct of `BodyQ111`. -/
theorem witness_satisfies_q111 : BodyQ111 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_,
          ?_, ?_,
          ?_, ?_, ?_, ?_⟩
  · exact Nat.succ_lt_succ (Nat.zero_lt_succ 0)
  · intro s; cases s <;> simp [witnessState]
  · rfl
  · intro h; cases h
  · rfl
  · intro h; cases h
  · rfl
  · dsimp [witnessState, witnessDistinctio]; decide
  · intro _ _; rfl
  · rfl
  · intro h; cases h
  · rfl
  · intro h; cases h
  · rfl
  · rfl
  · dsimp [witnessState, witnessDistinctio]; decide
  · intro _ _; exact ⟨Iff.rfl, Iff.rfl⟩
  · intro _; exact ⟨rfl, rfl⟩
  · intro _; rfl
  · exact ⟨rfl, rfl⟩
  · rintro ⟨h, _⟩; cases h
  · intro h; cases h
  · exact ⟨rfl, rfl⟩

/-- Verification that `witnessState` satisfies every conjunct of `BodyQ112`. -/
theorem witness_satisfies_q112 : BodyQ112 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_,
          ?_, ?_, ?_,
          ?_, ?_, ?_,
          ?_, ?_, ?_, ?_,
          ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact fun h => GradusEntis.noConfusion h
  · rfl
  · intro h; cases h
  · exact trivial
  · rfl
  · rfl
  · rfl
  · intro h; cases h
  · rfl
  · exact id
  · exact fun _ => rfl
  · exact id
  · exact ⟨rfl, rfl⟩
  · intro h; cases h
  · rfl
  · intro h; cases h
  · exact Or.inl rfl
  · rfl
  · rintro (h | h) <;> cases h
  · intro h; cases h
  · exact Or.inr rfl
  · intro h; cases h

/-- Verification of the non-bijective *Disputatio* soundness predicate for `I-II.q109.a10`. -/
theorem witness_satisfies_disputatio_q109_a10 :
    DisputatioQ109A10Sound witnessState.disputatioQ109A10 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, rfl, rfl, rfl⟩
  intro r; cases r <;> intro h <;> cases h

/-- Verification of the non-bijective *Disputatio* soundness predicate for `I-II.q110.a4`. -/
theorem witness_satisfies_disputatio_q110_a4 :
    DisputatioQ110A4Sound witnessState.disputatioQ110A4 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, rfl, rfl, rfl, ?_⟩
  · intro r; cases r <;> intro h <;> cases h
  · intro h; cases h

/-- Main consistency theorem: `witnessState` (grounded in `Ω₀`) satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨rfl, defaultIP_all_hold,
   witness_satisfies_q109, witness_satisfies_q110,
   witness_satisfies_q111, witness_satisfies_q112,
   witness_satisfies_disputatio_q109_a10, witness_satisfies_disputatio_q110_a4⟩

end FormalSumma.Models.I_II_Q109_Q112_DeGratiaModel
