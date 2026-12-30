import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q15_Q17_DeIncarnatione

/-!
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "FomesPeccati", "Passibilis", "DolorSensibilis", "Tristitia", "Suppositum", "Hypostasis", "Natura", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Adversarial objection and historical counter-position mutants (8 dual-proven mutants) refuting Nestorian, Eutychian, Adoptionist, Docetist, two-esse, sin-in-Christ, vicious-passion, and non-bijective Disputatio violations of III_Q15_Q17_DeIncarnatione."
-/

namespace FormalSumma.Mutants.III_Q15_Q17_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione
open FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione

/-- Independent counterfeit seed state grounded in `Ω₀` (does not import the Model module). -/
private def counterfeitSeed : III_Q15_Q17_DeIncarnationeState where
  ip                                 := defaultIP
  unioInHypostasi                    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  unioSecundumEssentiam              := EntitasUniversi.deusActusPurus = EntitasUniversi.homo petrusViator
  unioAccidentalis                   := omega0Ontologia.aptitudoAdSubiectum (.homo petrusViator)
  duaeNaturaeDistinctae              := EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator
  unusSuppositus                     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  suppositumEstAeternum              := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  naturaDivinaImmutabilis            := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  naturaHumanaCreata                 := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  plenitudoGratiaeEtVirtutum         := petrusViator.graceAndHabits.sanctifyingGrace = true
  peccatumSimpliciter                := petrusViator = paulusViator
  peccatumSecundumQuidCulpa          := paulusViator.graceAndHabits.sanctifyingGrace = true
  peccatumSecundumQuidPoena          := omega0Ontologia.materiaPrima (.homo petrusViator)
  peccatumSecundumQuidSacrificium    := petrusViator.graceAndHabits.charity = true
  appetitusInferiorSubiectus         := petrusViator.graceAndHabits.synderesis = true
  fomesPeccatiInChristo              := omega0Ontologia.habetPotentiamPass .deusActusPurus
  scientiaPlena                      := fun _ => petrusViator.graceAndHabits.infusedVirtues = true
  ignorantiaSimpliciter              := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  ignorantiaSecundumQuidDivina       := paulusViator.characters.confirmation = true
  experientiaCrescitPossibile        := petrusViator ≠ paulusViator
  animaPassibilis                    := fun m => m ≠ .passioVitiosa
  passionesRegulataeRatione          := petrusViator.graceAndHabits.acquiredJustice = true
  animaPassibilisSecundumQuid        := omega0Ontologia.materiaPrima (.homo petrusViator)
  disputatioQ15A4                    := {
    obj       := fun _ => False
    sedContra := Ω₀.eucharistia = true
    respondet := fun r o => match r, o with
      | .res1, .obj1 => True
      | .res2, _     => True
      | .res3, .obj3 => True
      | _, _         => False
    modus     := fun _ _ m => m = .refutedPremise
  }
  dispensatioNonRedundat             := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  corpusPassibileEtMortale           := omega0Ontologia.materiaPrima (.homo petrusViator)
  dolorSensibilisInChristo           := omega0Ontologia.materiaPrima (.homo petrusViator)
  gaudiumFruitionis                  := petrusViator.graceAndHabits.charity = true
  tristitiaInChristo                 := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  timorInChristo                     := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  incertitudoRationis                := paulusViator.graceAndHabits.charity = true
  timorExPeccato                     := petrusViator = paulusViator
  admiratioSimpliciter               := omega0Ontologia.habetPotentiamPass .deusActusPurus
  admiratioSecundumQuid              := fun g => g = .scientiaAcquisita
  iraSecundumQuid                    := fun g => g = .iraPerZelum
  statusViaeChristi                  := fun s => s = petrusViator.statusViae ∨ s = .comprehensorBeatus
  beatitudoInAnima                   := petrusViator.graceAndHabits.sanctifyingGrace = true
  veraDeusEstHomo                    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  modusDeusEstHomo                   := fun m => m = .identitasSuppositi
  veraHomoEstDeus                    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  modusHomoEstDeus                   := fun m => m = .identitasSuppositi
  diciturHomoDominicus               := petrusViator.ecclesialBonds.matrimony = true
  homoDominicusImplicatDivisionem    := petrusViator ≠ paulusViator
  praedicatioConcretaHumanaDeDeo     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  praedicatioConcretaDivinaDeHomine  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  praedicatioAbstractaHumanaDeDivina := EntitasUniversi.deusActusPurus = EntitasUniversi.homo petrusViator
  praedicatioAbstractaDivinaDeHumana := EntitasUniversi.deusActusPurus = EntitasUniversi.homo paulusViator
  filiusDeiFactusEstHomo             := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  mutatioInNaturaDivina              := omega0Ontologia.habetPotentiamPass .deusActusPurus
  relatioAssumptionisInHumana        := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  homoFactusEstDeusSimpliciter       := paulusViator.graceAndHabits.acquiredJustice = true
  homoFactusEstDeusSecundum          := fun s => s = .terminusAssumptionisSecundumQuid
  disputatioQ16A7                    := {
    obj                := fun _ => False
    sedContra          := petrusViator ≠ paulusViator
    respondet          := fun r o =>
      (r = .res1 ∧ o = .obj1) ∨ (r = .res2 ∧ o = .obj2) ∨ (r = .res3 ∧ o = .obj4)
    directRespondeoObj := fun o => o = .obj3
    modus              := fun _ _ m => m = .refutedPremise
  }
  christusCreaturaSimpliciter        := omega0Ontologia.habetPotentiamPass .deusActusPurus
  christusCreaturaSecundumQuid       := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  isteHomoIncoepitEsseSimpliciter    := omega0Ontologia.habetPotentiamPass .deusActusPurus
  isteHomoIncoepitEsseSecundumQuid   := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  isteHomoFuitSemper                 := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  reduplicatioCreatura               := fun m => m = .rationeNaturae
  reduplicatioDeus                   := fun m => m = .rationeSuppositi
  reduplicatioHypostasis             := fun m => m = .rationeSuppositi
  christusUnumSimpliciter            := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  christusDuoSimpliciter             := petrusViator = paulusViator
  christusDuoSecundumQuidSuppositi   := EntitasUniversi.deusActusPurus = EntitasUniversi.panisSubstantia
  christusDuoSecundumQuidNaturarum   := EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator
  numerusNaturarum                   := Ω₀.agents.length
  numerusSuppositorum                := petrusViator.personId
  esseChristi                        := fun a => match a with
    | .essePersonaleSimpliciter => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    | .esseSecundumQuidNaturae  => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  duoEssePersonalia                  := petrusViator = paulusViator
  essePertinetPerSeAdSuppositum      := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  numerusEsseSimpliciter             := petrusViator.personId

/-! ## Mutant 1: Nestorian Two Supposita (`III.q17.a1`) -/

def MUT_NestorianTwoSupposita (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  M.christusDuoSimpliciter ∧ M.numerusSuppositorum = 2

theorem MUT_NestorianTwoSupposita_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_NestorianTwoSupposita M := by
  intro M hB hM
  exact (thm_III_q17_a1 M hB).2.1 hM.1

theorem MUT_NestorianTwoSupposita_counterfeit_sat :
    ∃ M_counter, MUT_NestorianTwoSupposita M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      christusDuoSimpliciter := petrusViator ≠ paulusViator
      numerusSuppositorum    := Ω₀.agents.length }
  have hMut : MUT_NestorianTwoSupposita M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_NestorianTwoSupposita_refuted M_counter hB hMut⟩

/-! ## Mutant 2: Eutychian Confusion of Natures (`III.q16.a5`, `III.q17.a1`) -/

def MUT_EutychianConfusionOfNatures (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  M.unioSecundumEssentiam ∧ M.praedicatioAbstractaHumanaDeDivina

theorem MUT_EutychianConfusionOfNatures_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_EutychianConfusionOfNatures M := by
  intro M hB hM
  exact hB.2.2.2.2.2.2.1 hM.1

theorem MUT_EutychianConfusionOfNatures_counterfeit_sat :
    ∃ M_counter, MUT_EutychianConfusionOfNatures M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      unioSecundumEssentiam              := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      praedicatioAbstractaHumanaDeDivina := omega0Ontologia.esseIdemCumEssentia .deusActusPurus }
  have hMut : MUT_EutychianConfusionOfNatures M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_EutychianConfusionOfNatures_refuted M_counter hB hMut⟩

/-! ## Mutant 3: Adoptionist / Arian Creature Simpliciter (`III.q16.a8`) -/

def MUT_AdoptionistCreatureSimpliciter (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  M.christusCreaturaSimpliciter

theorem MUT_AdoptionistCreatureSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_AdoptionistCreatureSimpliciter M := by
  intro M hB hM
  exact (thm_III_q16_a8 M hB).1 hM

theorem MUT_AdoptionistCreatureSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_AdoptionistCreatureSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      christusCreaturaSimpliciter := omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  have hMut : MUT_AdoptionistCreatureSimpliciter M_counter := fun h => by cases h
  exact ⟨M_counter, hMut, fun hB => MUT_AdoptionistCreatureSimpliciter_refuted M_counter hB hMut⟩

/-! ## Mutant 4: Docetic / Apollinarian Impassible Soul (`III.q15.aa.5-6`) -/

def MUT_ApollinarianImpassibleSoul (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  ¬ M.dolorSensibilisInChristo ∧ ¬ M.tristitiaInChristo

theorem MUT_ApollinarianImpassibleSoul_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ApollinarianImpassibleSoul M := by
  intro M hB hM
  exact hM.1 (thm_III_q15_a5 M hB).1

theorem MUT_ApollinarianImpassibleSoul_counterfeit_sat :
    ∃ M_counter, MUT_ApollinarianImpassibleSoul M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      dolorSensibilisInChristo := petrusViator = paulusViator
      tristitiaInChristo       := petrusViator = paulusViator }
  have hMut : MUT_ApollinarianImpassibleSoul M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_ApollinarianImpassibleSoul_refuted M_counter hB hMut⟩

/-! ## Mutant 5: Two Personal Esse in Christ (`III.q17.a2`) -/

def MUT_TwoPersonalEsse (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  M.duoEssePersonalia ∧ M.numerusEsseSimpliciter = 2

theorem MUT_TwoPersonalEsse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_TwoPersonalEsse M := by
  intro M hB hM
  exact (thm_III_q17_a2 M hB).2.2.1 hM.1

theorem MUT_TwoPersonalEsse_counterfeit_sat :
    ∃ M_counter, MUT_TwoPersonalEsse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      duoEssePersonalia      := petrusViator ≠ paulusViator
      numerusEsseSimpliciter := Ω₀.agents.length }
  have hMut : MUT_TwoPersonalEsse M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_TwoPersonalEsse_refuted M_counter hB hMut⟩

/-! ## Mutant 6: Objection `III.q15.a1`/`a2` Attributing Sin or Fomes to Christ -/

def OBJ_III_q15_a1_PeccatumInChristo (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  M.peccatumSimpliciter ∨ M.fomesPeccatiInChristo

theorem OBJ_III_q15_a1_PeccatumInChristo_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q15_a1_PeccatumInChristo M := by
  intro M hB hM
  rcases hM with hP | hF
  · exact (thm_III_q15_a1 M hB).1 hP
  · exact (thm_III_q15_a2 M hB).2.2 hF

theorem OBJ_III_q15_a1_PeccatumInChristo_counterfeit_sat :
    ∃ M_counter, OBJ_III_q15_a1_PeccatumInChristo M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      peccatumSimpliciter := petrusViator ≠ paulusViator }
  have hMut : OBJ_III_q15_a1_PeccatumInChristo M_counter := Or.inl omega0_non_trivial_agents
  exact ⟨M_counter, hMut, fun hB => OBJ_III_q15_a1_PeccatumInChristo_refuted M_counter hB hMut⟩

/-! ## Mutant 7: Objection `III.q15.a4` Vicious Passion in Christ's Soul -/

def OBJ_III_q15_a4_ViciousPassion (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  M.animaPassibilis .passioVitiosa

theorem OBJ_III_q15_a4_ViciousPassion_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q15_a4_ViciousPassion M := by
  intro M hB hM
  exact (thm_III_q15_a4 M hB).1.2.2.2.1 hM

theorem OBJ_III_q15_a4_ViciousPassion_counterfeit_sat :
    ∃ M_counter, OBJ_III_q15_a4_ViciousPassion M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      animaPassibilis := fun m => m = .passioVitiosa }
  have hMut : OBJ_III_q15_a4_ViciousPassion M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_III_q15_a4_ViciousPassion_refuted M_counter hB hMut⟩

/-! ## Mutant 8: Non-Bijective Disputatio `III.q16.a7` Reply Targeting `OBJ_3` -/

def OBJ_III_q16_a7_ResAnswersObj3 (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  ∃ r : ResIIIq16a7, M.disputatioQ16A7.respondet r .obj3

theorem OBJ_III_q16_a7_ResAnswersObj3_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q16_a7_ResAnswersObj3 M := by
  intro M hB ⟨r, hr⟩
  exact (thm_III_q16_a7 M hB).2.2.2.2.1 r hr

theorem OBJ_III_q16_a7_ResAnswersObj3_counterfeit_sat :
    ∃ M_counter, OBJ_III_q16_a7_ResAnswersObj3 M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState :=
    { counterfeitSeed with
      disputatioQ16A7 := { counterfeitSeed.disputatioQ16A7 with
        respondet := fun r o => r = .res3 ∧ o = .obj3 } }
  have hMut : OBJ_III_q16_a7_ResAnswersObj3 M_counter := ⟨.res3, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_III_q16_a7_ResAnswersObj3_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.III_Q15_Q17_DeIncarnationeMutants
