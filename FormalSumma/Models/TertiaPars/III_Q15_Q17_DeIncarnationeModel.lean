import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q15_Q17_DeIncarnatione

/-!
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "FomesPeccati", "Ignorantia", "Passibilis", "DolorSensibilis", "Tristitia", "Timor", "Admiratio", "Ira", "Viator", "Beatitudo", "Suppositum", "Hypostasis", "Natura", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Canonical witness model instantiating III_Q15_Q17_DeIncarnationeState over Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState and non-trivial agent distinctness."
-/

namespace FormalSumma.Models.III_Q15_Q17_DeIncarnationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione
open FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione

/-- Canonical Thomistic universe witnessing `ST III, qq. 15-17`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
`@non_trivial_witness`: `Ω₀` contains two distinct rational agents (`petrusViator ≠ paulusViator`,
`|agents| = 2 > 1`) and distinct ontological grades (`deusActusPurus ≠ homo petrusViator`).
-/
theorem witness_non_trivial_distinct :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · simp [witnessUniverse, Ω₀]
  · intro h; cases h

/-- Witness Disputatio record for non-bijective article `III.q15.a4`. -/
def witnessDisputatioQ15A4 : DisputatioIIIq15a4 where
  obj       := fun _ => False
  sedContra := witnessUniverse.eucharistia = true
  respondet := fun r o => match r, o with
    | .res1, .obj1 => True
    | .res2, _     => True
    | .res3, .obj3 => True
    | _, _         => False
  modus     := fun r o m =>
    (match r, o with
      | .res1, .obj1 => True
      | .res2, _     => True
      | .res3, .obj3 => True
      | _, _         => False) ∧ m = .refutedPremise

/-- Witness Disputatio record for non-bijective article `III.q16.a7`. -/
def witnessDisputatioQ16A7 : DisputatioIIIq16a7 where
  obj                := fun _ => False
  sedContra          := petrusViator ≠ paulusViator
  respondet          := fun r o =>
    (r = .res1 ∧ o = .obj1) ∨
    (r = .res2 ∧ o = .obj2) ∨
    (r = .res3 ∧ o = .obj4)
  directRespondeoObj := fun o => o = .obj3
  modus              := fun r o m =>
    ((r = .res1 ∧ o = .obj1) ∨
     (r = .res2 ∧ o = .obj2) ∨
     (r = .res3 ∧ o = .obj4)) ∧ m = .refutedPremise

/--
`@non_trivial_witness`: Canonical state witness for `III_Q15_Q17_DeIncarnationeState`,
grounded in `Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`.
-/
def witnessState : III_Q15_Q17_DeIncarnationeState where
  ip := defaultIP

  -- Core hypostatic-union foundation
  unioInHypostasi         := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  unioSecundumEssentiam   := EntitasUniversi.deusActusPurus = EntitasUniversi.homo petrusViator
  unioAccidentalis        := omega0Ontologia.aptitudoAdSubiectum (.homo petrusViator)
  duaeNaturaeDistinctae   := EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator
  unusSuppositus          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  suppositumEstAeternum   := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  naturaDivinaImmutabilis := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  naturaHumanaCreata      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)

  -- III.q15.a1: Sin in Christ
  plenitudoGratiaeEtVirtutum      :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  peccatumSimpliciter             := petrusViator = paulusViator
  peccatumSecundumQuidCulpa       := paulusViator.graceAndHabits.sanctifyingGrace = true
  peccatumSecundumQuidPoena       := omega0Ontologia.materiaPrima (.homo petrusViator)
  peccatumSecundumQuidSacrificium := petrusViator.graceAndHabits.charity = true

  -- III.q15.a2: Fomes of sin
  appetitusInferiorSubiectus := petrusViator.graceAndHabits.synderesis = true
  fomesPeccatiInChristo      := omega0Ontologia.habetPotentiamPass .deusActusPurus

  -- III.q15.a3: Ignorance
  scientiaPlena := fun g => match g with
    | .scientiaDivina => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    | _               => petrusViator.graceAndHabits.infusedVirtues = true
  ignorantiaSimpliciter        := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  ignorantiaSecundumQuidDivina := paulusViator.characters.confirmation = true
  experientiaCrescitPossibile  := petrusViator ≠ paulusViator

  -- III.q15.a4 [NON-BIJ]: Passibility of Christ's soul
  animaPassibilis             := fun m => m ≠ .passioVitiosa
  passionesRegulataeRatione   := petrusViator.graceAndHabits.acquiredJustice = true
  animaPassibilisSecundumQuid := omega0Ontologia.materiaPrima (.homo petrusViator)
  disputatioQ15A4             := witnessDisputatioQ15A4

  -- III.q15.a5: Sensible pain
  dispensatioNonRedundat   := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  corpusPassibileEtMortale := omega0Ontologia.materiaPrima (.homo petrusViator)
  dolorSensibilisInChristo := omega0Ontologia.materiaPrima (.homo petrusViator)

  -- III.q15.a6: Sorrow
  gaudiumFruitionis  := petrusViator.graceAndHabits.charity = true
  tristitiaInChristo := omega0Ontologia.habetPotentiamPass (.homo petrusViator)

  -- III.q15.a7: Fear
  timorInChristo      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  incertitudoRationis := paulusViator.graceAndHabits.charity = true
  timorExPeccato      := petrusViator = paulusViator

  -- III.q15.a8: Wonder
  admiratioSimpliciter  := omega0Ontologia.habetPotentiamPass .deusActusPurus
  admiratioSecundumQuid := fun g => g = .scientiaAcquisita

  -- III.q15.a9: Anger
  iraSecundumQuid := fun g => g = .iraPerZelum

  -- III.q15.a10: Simultaneous viator and comprehensor
  statusViaeChristi := fun s => s = petrusViator.statusViae ∨ s = .comprehensorBeatus
  beatitudoInAnima  := petrusViator.graceAndHabits.sanctifyingGrace = true

  -- III.q16.a1: "God is man"
  veraDeusEstHomo  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  modusDeusEstHomo := fun m => m = .identitasSuppositi

  -- III.q16.a2: "Man is God"
  veraHomoEstDeus  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  modusHomoEstDeus := fun m => m = .identitasSuppositi

  -- III.q16.a3: "homo dominicus"
  diciturHomoDominicus            := petrusViator.ecclesialBonds.matrimony = true
  homoDominicusImplicatDivisionem := petrusViator ≠ paulusViator

  -- III.q16.a4: Concrete communicatio idiomatum
  praedicatioConcretaHumanaDeDeo    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  praedicatioConcretaDivinaDeHomine := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  -- III.q16.a5: Abstract barrier between natures
  praedicatioAbstractaHumanaDeDivina :=
    EntitasUniversi.deusActusPurus = EntitasUniversi.homo petrusViator
  praedicatioAbstractaDivinaDeHumana :=
    EntitasUniversi.deusActusPurus = EntitasUniversi.homo paulusViator

  -- III.q16.a6: "God was made man"
  filiusDeiFactusEstHomo      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  mutatioInNaturaDivina       := omega0Ontologia.habetPotentiamPass .deusActusPurus
  relatioAssumptionisInHumana := omega0Ontologia.habetPotentiamPass (.homo petrusViator)

  -- III.q16.a7 [NON-BIJ]: "Man was made God"
  homoFactusEstDeusSimpliciter := paulusViator.graceAndHabits.acquiredJustice = true
  homoFactusEstDeusSecundum    := fun s => s = .terminusAssumptionisSecundumQuid
  disputatioQ16A7              := witnessDisputatioQ16A7

  -- III.q16.a8: "Christ is a creature"
  christusCreaturaSimpliciter  := omega0Ontologia.habetPotentiamPass .deusActusPurus
  christusCreaturaSecundumQuid := omega0Ontologia.habetPotentiamPass (.homo petrusViator)

  -- III.q16.a9: "This Man began to be"
  isteHomoIncoepitEsseSimpliciter  := omega0Ontologia.habetPotentiamPass .deusActusPurus
  isteHomoIncoepitEsseSecundumQuid := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  isteHomoFuitSemper               := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus

  -- III.q16.a10-12: Reduplication
  reduplicatioCreatura   := fun m => m = .rationeNaturae
  reduplicatioDeus       := fun m => m = .rationeSuppositi
  reduplicatioHypostasis := fun m => m = .rationeSuppositi

  -- III.q17.a1: "Christ is one or two"
  christusUnumSimpliciter          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  christusDuoSimpliciter           := petrusViator = paulusViator
  christusDuoSecundumQuidSuppositi :=
    EntitasUniversi.deusActusPurus = EntitasUniversi.panisSubstantia
  christusDuoSecundumQuidNaturarum :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator
  numerusNaturarum                 := witnessUniverse.agents.length
  numerusSuppositorum              := petrusViator.personId

  -- III.q17.a2: "Only one being (esse) in Christ"
  esseChristi := fun a => match a with
    | .essePersonaleSimpliciter => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    | .esseSecundumQuidNaturae  => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  duoEssePersonalia             := petrusViator = paulusViator
  essePertinetPerSeAdSuppositum := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  numerusEsseSimpliciter        := petrusViator.personId

/-- Proof that the canonical witness state `witnessState` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, trivial,
    rfl, ?_, ?_, ?_, rfl, ?_, ?_, ?_, ⟨rfl, rfl⟩, ?_, trivial, rfl, rfl,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, omega0_non_trivial_agents, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_⟩
  -- ¬ unioSecundumEssentiam
  · intro h; cases h
  -- ¬ unioAccidentalis
  · intro h; exact h
  -- duaeNaturaeDistinctae
  · intro h; cases h
  -- suppositumEstAeternum
  · intro h; exact h rfl
  -- naturaDivinaImmutabilis
  · intro h; exact h rfl
  -- naturaHumanaCreata
  · intro h; cases h
  -- dispensatioNonRedundat
  · intro h; cases h
  -- III.q15.a1
  · intro _
    exact ⟨omega0_non_trivial_agents, (by intro h; cases h), trivial, rfl⟩
  -- III.q15.a2
  · intro _
    exact ⟨rfl, fun h => h rfl⟩
  -- III.q15.a3
  · intro _
    refine ⟨?_, ?_, ?_, omega0_non_trivial_agents⟩
    · intro g; cases g <;> rfl
    · intro h; cases h
    · intro h; cases h
  -- III.q15.a4
  · refine ⟨?_, ?_, ?_, ?_, rfl, trivial⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro h; exact h rfl
  -- DisputatioQ15A4Sound
  · refine ⟨⟨trivial, ⟨trivial, rfl⟩⟩, ⟨trivial, ⟨trivial, rfl⟩⟩,
      ⟨trivial, ⟨trivial, rfl⟩⟩, ⟨trivial, ⟨trivial, rfl⟩⟩,
      ⟨trivial, ⟨trivial, rfl⟩⟩, ?_, ?_, ?_⟩
    · intro o ho; cases o <;> simp [witnessState, witnessDisputatioQ15A4] at ho ⊢
    · intro o ho; cases o <;> simp [witnessState, witnessDisputatioQ15A4] at ho ⊢
    · intro _ o ho; exact ho
  -- III.q15.a5
  · intro _; trivial
  -- III.q15.a6
  · intro _ h; cases h
  -- III.q15.a7
  · intro _
    exact ⟨(fun h => nomatch h), (by intro h; cases h), omega0_non_trivial_agents⟩
  -- III.q15.a8
  · exact ⟨fun h => h rfl, fun _ => Iff.rfl⟩
  -- III.q15.a9
  · intro _; exact ⟨(by intro h; cases h), rfl⟩
  -- III.q15.a10
  · intro _; exact ⟨Or.inl rfl, Or.inr rfl⟩
  -- III.q16.a1
  · intro _; exact ⟨rfl, fun _ => Iff.rfl⟩
  -- III.q16.a2
  · intro _; exact ⟨rfl, fun _ => Iff.rfl⟩
  -- III.q16.a3
  · intro _ h; cases h
  -- III.q16.a4
  · intro _; exact ⟨rfl, rfl⟩
  -- III.q16.a5
  · intro _; exact ⟨(fun h => nomatch h), (fun h => nomatch h)⟩
  -- III.q16.a6
  · intro _; exact ⟨(fun h => nomatch h), (fun h => h rfl), (fun h => nomatch h)⟩
  -- III.q16.a7
  · intro _; exact ⟨(by intro h; cases h), fun _ => Iff.rfl⟩
  -- DisputatioQ16A7Sound
  · refine ⟨⟨Or.inl ⟨rfl, rfl⟩, ⟨Or.inl ⟨rfl, rfl⟩, rfl⟩⟩,
      ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), rfl⟩⟩,
      ⟨Or.inr (Or.inr ⟨rfl, rfl⟩), ⟨Or.inr (Or.inr ⟨rfl, rfl⟩), rfl⟩⟩,
      rfl, ?_, ?_, ?_⟩
    · intro r hr; rcases hr with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ <;> cases h
    · intro o ho
      rcases ho with ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, h⟩
      · cases h
      · cases h
      · exact h
    · intro _ o ho; exact ho
  -- III.q16.a8
  · intro _; exact ⟨(fun h => h rfl), (fun h => nomatch h)⟩
  -- III.q16.a9
  · intro _; exact ⟨(fun h => h rfl), (fun h => nomatch h), (fun h => h rfl)⟩
  -- III.q16.a10-12
  · intro _; exact ⟨fun _ => Iff.rfl, fun _ => Iff.rfl, fun _ => Iff.rfl⟩
  -- III.q17.a1
  · intro _
    exact ⟨rfl, omega0_non_trivial_agents, (fun h => nomatch h),
      (fun h => nomatch h), rfl, rfl⟩
  -- III.q17.a2
  · intro _
    exact ⟨rfl, (fun h => nomatch h), omega0_non_trivial_agents, rfl, rfl⟩

end FormalSumma.Models.III_Q15_Q17_DeIncarnationeModel
