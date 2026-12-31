import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q109_Q112_DeGratia

/-!
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "Habitus", "Virtus", "Essentia", "Participatio", "Simpliciter", "BonumCommune", "PeccatumMortale"]
@english_summary "Adversarial objection and historical counter-position mutants (Pelagianism, semi-Pelagian merit/perseverance, grace-virtue identity, reversed nobility, creaturely principal causality, and collapsed non-bijective Disputatio) proved both refuted by RespondeoBody and counterfeit-satisfiable without importing the Model file."
-/

namespace FormalSumma.Mutants.I_II_Q109_Q112_DeGratiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia
open FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia

/-- Independent modal baseline local to the Mutants module. -/
private def baseModalitas : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Independent conceptual distinction operator local to the Mutants module. -/
private def baseDistinctio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => Ω₀.eucharistia = true
  differensRatione := fun a b => a ≠ b

/-- Independent `I_II_Q109_Q112_DeGratiaState` baseline grounded in `Ω₀` without importing the Model file. -/
private def baseState : I_II_Q109_Q112_DeGratiaState where
  ip                 := defaultIP
  regestum           := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  modalitas          := baseModalitas
  distinctioRationis := baseDistinctio
  ratioOperans       := ⟨"gratiaOperans"⟩
  ratioCooperans     := ⟨"gratiaCooperans"⟩
  ratioPraeveniens   := ⟨"gratiaPraeveniens"⟩
  ratioSubsequens    := ⟨"gratiaSubsequens"⟩

  q109a1_lumenNaturaleIntellectus         := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  q109a1_cognoscitVerumNaturaleSineHabitu := paulusViator.graceAndHabits.synderesis = true
  q109a1_cognoscitVerumNaturaleSineMotu   := omega0Ontologia.habetPotentiamPass .deusActusPurus
  q109a1_cognoscitVerumSupernatSineGratia := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a1_cognoscitVerumSupernatCumGratia  := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a1_requiritMotumDivinum             := fun _ => omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q109a1_exemplumMotusCaelestis           := fun c => c.motusOrbiumCaelestium

  q109a2_integra_bonumTotaleSineHabitu    := paulusViator.graceAndHabits.synderesis = true
  q109a2_integra_bonumTotaleSineMotu      := omega0Ontologia.habetPotentiamPass .deusActusPurus
  q109a2_integra_bonumSupernatSineGratia  := paulusViator.graceAndHabits.infusedVirtues = true
  q109a2_bonumSineHabitu :=
    { simpliciter := fun s => s = .naturaIntegra
      secundumQuid := fun r s => s = .naturaCorrupta ∧ r = .bonumParticulareProportionatum }
  q109a2_corrupta_requiritGratiamSanantem := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a2_corrupta_requiritGratiamElev     := petrusViator.graceAndHabits.infusedVirtues = true

  q109a3_integra_dilectioNaturalisSineG   := paulusViator.graceAndHabits.synderesis = true
  q109a3_integra_dilectioCaritatisSineG   := paulusViator.graceAndHabits.charity = true
  q109a3_corrupta_dilectioNaturalisSineG  := paulusViator.graceAndHabits.acquiredJustice = true
  q109a3_corrupta_dilectioNaturalisCumG   := petrusViator.graceAndHabits.acquiredJustice = true
  q109a3_corrupta_dilectioCaritatisSineG  := paulusViator.graceAndHabits.charity = true
  q109a3_requiritGratiamProCaritate       := petrusViator.graceAndHabits.charity = true

  q109a4_integra_substantiaSineGratia     := paulusViator.graceAndHabits.synderesis = true
  q109a4_integra_modusCaritatisSineGratia := paulusViator.graceAndHabits.charity = true
  q109a4_corrupta_substantiaSineGratia    := paulusViator.graceAndHabits.acquiredJustice = true
  q109a4_corrupta_modusCaritatisSineGratia := paulusViator.graceAndHabits.charity = true
  q109a4_cumGratiaEtRectaIntentioneModus  := petrusViator.graceAndHabits.charity = true
  q109a4_implereExCaritateRequiritGratiam := petrusViator.graceAndHabits.sanctifyingGrace = true

  q109a5_vitaAeternaExceditNaturam        := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q109a5_integra_mereturSineGratia        := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a5_corrupta_mereturSineGratia       := paulusViator.graceAndHabits.charity = true
  q109a5_cumGratia_mereturVitamAeternam   := petrusViator.graceAndHabits.sanctifyingGrace = true

  q109a6_praeparatioSineHabituPriori      := paulusViator.statusViae = .inVia
  q109a6_praeparatioSineAuxilioMovente    := petrusViator.personId = paulusViator.personId
  q109a6_auxiliumMovensNecessarium        := petrusViator.statusViae = .inVia
  q109a6_vitaturRegressusAdInfinitum      := petrusViator.personId ≠ paulusViator.personId

  q109a7_resurgitSineGratia               := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_resurgitCumGratia                := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_reparatSineGratia                := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_requiritGratiamAdReparandum      := fun _ => petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a7_cessatioActusSineGratia :=
    { simpliciter := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
      secundumQuid := fun r s => s = .naturaCorrupta ∧ r = .cessatioActusSinguli }

  q109a8_integra_vitatOmneMortaleCumMotu  := petrusViator.statusViae = .inVia
  q109a8_integra_vitatOmneVenialeCumMotu  := petrusViator.statusViae = .inVia
  q109a8_integra_vitatOmneMortaleSineMotu := omega0Ontologia.habetPotentiamPass .deusActusPurus
  q109a8_corrupta_vitatOmneMortaleSineG   := paulusViator.graceAndHabits.sanctifyingGrace = true
  q109a8_corrupta_vitatSingulumMortaleSinG := paulusViator.graceAndHabits.synderesis = true
  q109a8_reparata_vitatOmneMortaleCumG    := petrusViator.graceAndHabits.sanctifyingGrace = true
  q109a8_reparata_vitatSingulumVenialeCumG := petrusViator.graceAndHabits.charity = true
  q109a8_reparata_vitatOmneVenialeCollVia := petrusViator.statusViae = .comprehensorBeatus

  q109a9_bonumPostGratiamSineAuxilio      := petrusViator.statusViae = .comprehensorBeatus
  q109a9_vitatPeccatumPostGratiamSineAux  := paulusViator.statusViae = .comprehensorBeatus
  q109a9_requiritUlteriusAuxiliumInVia    := petrusViator.statusViae = .inVia

  q109a10_habetHabitualemPerseverantiam   := petrusViator.graceAndHabits.infusedVirtues = true
  q109a10_habetFirmitatemPropositiInVia   := petrusViator.graceAndHabits.charity = true
  q109a10_perseverantiaFinalisSineAuxSpec := petrusViator.statusViae = .comprehensorBeatus
  q109a10_perseverantiaFinalisCumAuxSpec  := petrusViator.statusViae = .inVia
  q109a10_perseverantiaFinalisEstDonum    := petrusViator.graceAndHabits.sanctifyingGrace = true
  disputatioQ109A10 :=
    { numObj := 3, numSc := 1, numRes := 2
      targetOf := fun | .res1 => .obj1 | .res2 => .obj3
      modeOfObj := fun | .obj1 => .refutedPremise | .obj2 => .directRespondeo | .obj3 => .refutedPremise
      res1AnswersObj1 := petrusViator.statusViae = .inVia
      respDirectlyAnswersObj2 := paulusViator.statusViae = .inVia
      res2AnswersObj3 := petrusViator.graceAndHabits.sanctifyingGrace = true }

  q110a1_significatGratiam                := fun _ => Ω₀.agents.length > 1
  q110a1_dilectioDeiEstEffectiva          := petrusViator.graceAndHabits.sanctifyingGrace = true
  q110a1_ponitAliquidInAnima              := petrusViator.graceAndHabits.infusedVirtues = true
  q110a1_effectusTemporalis :=
    { simpliciter := fun _ => omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
      secundumQuid := fun r _ => r = .donumGratisDatum }

  q110a2_estSubstantia                    := omega0Ontologia.gradus .albedoInhaerens = .substantiaCompositaRationalis
  q110a2_estMotusTransiensTantum          := omega0Ontologia.gradus .albedoInhaerens = .actusPurusDeus
  q110a2_estAccidensInhaerens             := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  q110a2_estPrimaSpeciesQualitatis        := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  q110a2_gradusGratiae                    := omega0Ontologia.gradus .albedoInhaerens

  q110a3_gratiaIdemReCumVirtute           := petrusViator.personId = paulusViator.personId
  q110a3_gratiaDifferensRationeAVirtute   := petrusViator.personId ≠ paulusViator.personId
  q110a3_gratiaEstHabitusEntitativus      := petrusViator.graceAndHabits.sanctifyingGrace = true
  q110a3_virtusEstHabitusOperativus       := petrusViator.graceAndHabits.infusedVirtues = true
  q110a3_participatioDivinaeNaturae       := petrusViator.graceAndHabits.charity = true
  q110a3_virtusFluitAGratia               := petrusViator.graceAndHabits.sanctifyingGrace = true

  q110a4_subiectumGratiae                 := fun s => s = .essentiaAnimae
  q110a4_subiectumVirtutis                := fun s => s = .potentiaAnimae
  disputatioQ110A4 :=
    { numObj := 4, numSc := 1, numRes := 3
      targetOf := fun | .res1 => .obj1 | .res2 => .obj3 | .res3 => .obj4
      modeOfObj := fun
        | .obj1 => .distinguishedSecundumQuid
        | .obj2 => .directRespondeo
        | .obj3 => .refutedPremise
        | .obj4 => .refutedPremise
      res1DistinguishesObj1 := petrusViator.statusViae = .inVia
      respDirectlyAnswersObj2 := paulusViator.statusViae = .inVia
      res2AnswersObj3 := petrusViator.graceAndHabits.infusedVirtues = true
      res3AnswersObj4 := petrusViator.personId ≠ paulusViator.personId }

  q111a1_divisioGratiaeConveniens         := Ω₀.agents.length > 1
  q111a1_exhaustivaDivisio                := fun s => s = .gratiaGratumFaciens ∨ s = .gratiaGratisData
  q111a1_ordinatImmediateAdDeum           := fun s => s = .gratiaGratumFaciens
  q111a1_ordinatAdBonumCommune            := fun s => s = .gratiaGratisData

  q111a2_operatioValida                   := fun _ _ => petrusViator.graceAndHabits.sanctifyingGrace = true
  q111a2_mensMoveturNonMovet              := fun m => m = .gratiaOperans
  q111a2_mensMoveturEtMovet               := fun m => m = .gratiaCooperans
  q111a2_preservatActumHumanum            := petrusViator.statusViae = .inVia

  q111a3_praevenitEffectus                := fun e₁ e₂ => ordoEffectus e₁ < ordoEffectus e₂
  q111a3_subsequiturEffectus              := fun e₂ e₁ => ordoEffectus e₁ < ordoEffectus e₂

  q111a4_donumValidum                     := fun _ => Ω₀.eucharistia = true
  q111a4_pertinetAdOfficium               := fun d o => o = officiumDeCharismate d
  q111a4_satisfacitOfficium               := fun _ => Ω₀.dimensioSust = true

  q111a5_nobiliorSimpliciter              := fun a b => a = .gratiaGratumFaciens ∧ b = .gratiaGratisData
  q111a5_manifestior :=
    { simpliciter := fun _ => omega0Ontologia.esseIdemCumEssentia .panisSubstantia
      secundumQuid := fun o s => o = .confirmatioDoctrinae ∧ s = .gratiaGratisData }

  q112a1_gratiaExceditNaturamCreatam      := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q112a1_deusEstCausaPrincipalisPerSe     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q112a1_creaturaEstCausaPrincipalisPerSe := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  q112a1_creaturaPotestEsseInstrumentalis := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  q112a1_modusCausalitatisPrincipali      := CausalitasModus.perSe
  q112a1_gradusDei                        := omega0Ontologia.gradus .deusActusPurus

  q112a2_requiritPraeparationem           := fun a => a = .donumHabituale
  q112a2_motioDivinaCausatPraeparationem  := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus

  q112a3_praeparatioExSe                  := paulusViator.graceAndHabits.synderesis = true
  q112a3_praeparatioADeoMovente           := petrusViator.statusViae = .inVia
  q112a3_conferturGratia                  := petrusViator.graceAndHabits.sanctifyingGrace = true

  q112a4_aequalitasGratiae :=
    { simpliciter := fun _ =>
        petrusViator.graceAndHabits.sanctifyingGrace = paulusViator.graceAndHabits.sanctifyingGrace
      secundumQuid := fun r _ =>
        r = .exParteFinisUltimi ∧ petrusViator.statusViae = paulusViator.statusViae }
  q112a4_maiorExMensuraDeiDisponentis     := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q112a4_gradusPrimus                     := petrusViator.personId
  q112a4_gradusSecundus                   := paulusViator.personId

  q112a5_scitGratiamInVia                 := fun m => m = .perRevelationem ∨ m = .perSignaConiecturalia
  q112a5_certitudoInfallibilis            := fun m => m = .perRevelationem

/-! ### Mutant 1: Objection to `I-II.q109.a1` (Naturalism / Pelagian Cognitive Self-Sufficiency) -/

/--
@provenance st_id="I-II.q109.a1" locus="objection" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura"]
@english_summary "Claims the created intellect knows supernatural truth without added grace and natural truth without divine moving help."
-/
def OBJ_q109_a1_pelagian_supernatural_knowledge (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.q109a1_cognoscitVerumSupernatSineGratia ∧
  M.q109a1_cognoscitVerumNaturaleSineMotu

theorem OBJ_q109_a1_pelagian_supernatural_knowledge_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q109_a1_pelagian_supernatural_knowledge M := by
  intro M hB hM
  exact (thm_I_II_q109_a1 M hB).2.2.2.1 hM.1

theorem OBJ_q109_a1_pelagian_supernatural_knowledge_counterfeit_sat :
    ∃ M_counter, OBJ_q109_a1_pelagian_supernatural_knowledge M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with
      q109a1_cognoscitVerumSupernatSineGratia := petrusViator.graceAndHabits.sanctifyingGrace = true
      q109a1_cognoscitVerumNaturaleSineMotu   := petrusViator.statusViae = .inVia }
  have hMut : OBJ_q109_a1_pelagian_supernatural_knowledge M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q109_a1_pelagian_supernatural_knowledge_refuted M_counter hB hMut⟩

/-! ### Mutant 2: Pelagian Counter-Position on `I-II.q109.a5` (Merit of Eternal Life Without Grace) -/

/--
@provenance st_id="I-II.q109.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Participatio"]
@english_summary "Pelagian counter-position asserting human nature can merit everlasting life without grace in both intact and corrupted states."
-/
def MUT_q109_a5_pelagian_merit_without_grace (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.q109a5_corrupta_mereturSineGratia ∧
  M.q109a5_integra_mereturSineGratia

theorem MUT_q109_a5_pelagian_merit_without_grace_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q109_a5_pelagian_merit_without_grace M := by
  intro M hB hM
  exact (thm_I_II_q109_a5 M hB).2.2.1 hM.1

theorem MUT_q109_a5_pelagian_merit_without_grace_counterfeit_sat :
    ∃ M_counter, MUT_q109_a5_pelagian_merit_without_grace M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with
      q109a5_corrupta_mereturSineGratia := petrusViator.graceAndHabits.sanctifyingGrace = true
      q109a5_integra_mereturSineGratia  := petrusViator.graceAndHabits.charity = true }
  have hMut : MUT_q109_a5_pelagian_merit_without_grace M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q109_a5_pelagian_merit_without_grace_refuted M_counter hB hMut⟩

/-! ### Mutant 3: Semi-Pelagian Counter-Position on `I-II.q109.a10` (Final Perseverance Without Special Help) -/

/--
@provenance st_id="I-II.q109.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus"]
@english_summary "Semi-Pelagian counter-position asserting the justified can attain final perseverance without special divine auxilium, denying it is a divine gift."
-/
def MUT_q109_a10_perseverance_without_special_auxilium (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.q109a10_perseverantiaFinalisSineAuxSpec ∧
  ¬ M.q109a10_perseverantiaFinalisEstDonum

theorem MUT_q109_a10_perseverance_without_special_auxilium_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q109_a10_perseverance_without_special_auxilium M := by
  intro M hB hM
  exact (thm_I_II_q109_a10 M hB).2.2.1 hM.1

theorem MUT_q109_a10_perseverance_without_special_auxilium_counterfeit_sat :
    ∃ M_counter, MUT_q109_a10_perseverance_without_special_auxilium M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with
      q109a10_perseverantiaFinalisSineAuxSpec := petrusViator.statusViae = .inVia
      q109a10_perseverantiaFinalisEstDonum    := paulusViator.graceAndHabits.sanctifyingGrace = true }
  have hMut : MUT_q109_a10_perseverance_without_special_auxilium M_counter := ⟨rfl, by decide⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q109_a10_perseverance_without_special_auxilium_refuted M_counter hB hMut⟩

/-! ### Mutant 4: Lombard/Scotist Counter-Position on `I-II.q110.a3-4` (Grace Really Identical with Virtue) -/

/--
@provenance st_id="I-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Habitus", "Essentia"]
@english_summary "Collapses sanctifying grace and infused virtue into a single reality and denies that the essence of the soul is the proper subject of grace."
-/
def MUT_q110_a3_grace_identical_with_virtue (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.q110a3_gratiaIdemReCumVirtute ∧
  ¬ M.q110a4_subiectumGratiae .essentiaAnimae

theorem MUT_q110_a3_grace_identical_with_virtue_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q110_a3_grace_identical_with_virtue M := by
  intro M hB hM
  exact (thm_I_II_q110_a3 M hB).1 hM.1

theorem MUT_q110_a3_grace_identical_with_virtue_counterfeit_sat :
    ∃ M_counter, MUT_q110_a3_grace_identical_with_virtue M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with
      q110a3_gratiaIdemReCumVirtute := Ω₀.eucharistia = true
      q110a4_subiectumGratiae       := fun s => s = .potentiaAnimae }
  have hMut : MUT_q110_a3_grace_identical_with_virtue M_counter := ⟨rfl, fun h => by cases h⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q110_a3_grace_identical_with_virtue_refuted M_counter hB hMut⟩

/-! ### Mutant 5: Reversed Nobility Counter-Position on `I-II.q111.a5` (Gratuitous Grace Nobler Simpliciter) -/

/--
@provenance st_id="I-II.q111.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Simpliciter", "BonumCommune"]
@english_summary "Inverts ST I-II q.111 a.5 by claiming gratuitous grace (charisms) is simpliciter nobler than sanctifying grace."
-/
def MUT_q111_a5_gratuitous_grace_nobler_simpliciter (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.q111a5_nobiliorSimpliciter .gratiaGratisData .gratiaGratumFaciens

theorem MUT_q111_a5_gratuitous_grace_nobler_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q111_a5_gratuitous_grace_nobler_simpliciter M := by
  intro M hB hM
  exact (thm_I_II_q111_a5 M hB).2.1 hM

theorem MUT_q111_a5_gratuitous_grace_nobler_simpliciter_counterfeit_sat :
    ∃ M_counter, MUT_q111_a5_gratuitous_grace_nobler_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with
      q111a5_nobiliorSimpliciter := fun a b => a = .gratiaGratisData ∧ b = .gratiaGratumFaciens }
  have hMut : MUT_q111_a5_gratuitous_grace_nobler_simpliciter M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q111_a5_gratuitous_grace_nobler_simpliciter_refuted M_counter hB hMut⟩

/-! ### Mutant 6: Creaturely Principal Causality Counter-Position on `I-II.q112.a1` -/

/--
@provenance st_id="I-II.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Natura"]
@english_summary "Asserts a creature can be the principal per se efficient cause of grace and denies God is principal per se cause."
-/
def MUT_q112_a1_creature_principal_cause_of_grace (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.q112a1_creaturaEstCausaPrincipalisPerSe ∧
  ¬ M.q112a1_deusEstCausaPrincipalisPerSe

theorem MUT_q112_a1_creature_principal_cause_of_grace_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q112_a1_creature_principal_cause_of_grace M := by
  intro M hB hM
  exact (thm_I_II_q112_a1 M hB).2.2.1 hM.1

theorem MUT_q112_a1_creature_principal_cause_of_grace_counterfeit_sat :
    ∃ M_counter, MUT_q112_a1_creature_principal_cause_of_grace M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with
      q112a1_creaturaEstCausaPrincipalisPerSe := omega0Ontologia.formaSubstantialis (.homo petrusViator)
      q112a1_deusEstCausaPrincipalisPerSe     := omega0Ontologia.habetPotentiamPass .deusActusPurus }
  have hMut : MUT_q112_a1_creature_principal_cause_of_grace M_counter := ⟨trivial, fun h => h rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q112_a1_creature_principal_cause_of_grace_refuted M_counter hB hMut⟩

/-! ### Mutant 7: Collapsed Non-Bijective *Disputatio* Structure on `I-II.q110.a4` -/

/--
@provenance st_id="I-II.q110.a4" locus="objection" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Essentia", "Ratio"]
@english_summary "Forcibly fabricates a fourth explicit reply (RES) mapping onto obj2, collapsing the authentic non-bijective 4-OBJ / 3-RES Disputatio structure of I-II.q110.a4."
-/
def OBJ_q110_a4_collapsed_disputatio_bijection (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.disputatioQ110A4.numRes = 4 ∧
  ∃ r : Res_q110_a4, M.disputatioQ110A4.targetOf r = .obj2

theorem OBJ_q110_a4_collapsed_disputatio_bijection_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q110_a4_collapsed_disputatio_bijection M := by
  intro M hB hM
  rcases hM.2 with ⟨r, hr⟩
  exact (thm_I_II_q110_a4 M hB).2.2.2.2.2 r hr

theorem OBJ_q110_a4_collapsed_disputatio_bijection_counterfeit_sat :
    ∃ M_counter, OBJ_q110_a4_collapsed_disputatio_bijection M_counter ∧ ¬ RespondeoBody M_counter := by
  let badDisp : DisputatioQ110A4 :=
    { baseState.disputatioQ110A4 with
      numRes := 4
      targetOf := fun
        | .res1 => .obj2
        | .res2 => .obj3
        | .res3 => .obj4 }
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with disputatioQ110A4 := badDisp }
  have hMut : OBJ_q110_a4_collapsed_disputatio_bijection M_counter := ⟨rfl, .res1, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q110_a4_collapsed_disputatio_bijection_refuted M_counter hB hMut⟩

/-! ### Mutant 8: Denying `q109a1_exemplumMotusCaelestis` Under Ptolemaic Celestial Motion (`I-II.q109.a1`) -/

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "Motus"]
@english_summary "Asserts AristotelianPtolemaicCosmology celestial motion while denying the gated exemplumMotusCaelestis clause."
-/
def MUT_q109_a1_celestial_example_denied_under_ptolemaic
    (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
  ¬ M.q109a1_exemplumMotusCaelestis AristotelianPtolemaicCosmology

theorem MUT_q109_a1_celestial_example_denied_under_ptolemaic_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q109_a1_celestial_example_denied_under_ptolemaic M := by
  intro M hB hM
  exact hM.2 ((thm_I_II_q109_a1 M hB).2.2.2.2.2.2.2.1 AristotelianPtolemaicCosmology hM.1)

theorem MUT_q109_a1_celestial_example_denied_under_ptolemaic_counterfeit_sat :
    ∃ M_counter, MUT_q109_a1_celestial_example_denied_under_ptolemaic M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState :=
    { baseState with
      q109a1_exemplumMotusCaelestis := fun _ => False }
  have hMut : MUT_q109_a1_celestial_example_denied_under_ptolemaic M_counter :=
    ⟨trivial, id⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q109_a1_celestial_example_denied_under_ptolemaic_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q109_Q112_DeGratiaMutants
