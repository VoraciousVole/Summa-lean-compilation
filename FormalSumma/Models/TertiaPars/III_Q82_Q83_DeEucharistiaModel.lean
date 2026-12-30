import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q82_Q83_DeEucharistia

/-!
@provenance st_id="III.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "Sacramentum", "Intentio", "OrdoSacramentalis", "CharacterSacramentalis", "Sacrificium", "PassioChristi", "Conveniens", "Lex", "Simpliciter", "SecundumQuid"]
@english_summary "Canonical witness model instantiating III_Q82_Q83_DeEucharistiaState over the orthogonal Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving satisfaction of RespondeoBody across all 16 articles."
-/

namespace FormalSumma.Models.III_Q82_Q83_DeEucharistiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q82_Q83_DeEucharistia
open FormalSumma.Adjudicated.III_Q82_Q83_DeEucharistia

/-- Canonical Thomistic universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: Domain `|D| > 1` witness proving `petrusViator` and `paulusViator`
in `witnessUniverse` are distinct rational agents, alongside distinct ontological grades. -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_⟩
  · decide
  · intro h
    cases h
  · intro h
    cases h

private def sacerdosMalusAgent : RationalAgentState :=
  stepActus petrusViator false true

private def sacerdosHaereticusAgent : RationalAgentState :=
  { petrusViator with
    personId := 3
    graceAndHabits := ⟨false, false, false, false, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

private def sacerdosExcommunicatusAgent : RationalAgentState :=
  { petrusViator with
    personId := 4
    graceAndHabits := ⟨false, false, false, false, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

private def sacerdosDegradatusAgent : RationalAgentState :=
  { petrusViator with
    personId := 5
    graceAndHabits := ⟨false, false, false, false, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

private def diaconusAgent : RationalAgentState :=
  stepSacramentum { paulusViator with personId := 6 } (some OrdoSacramentalis.diaconus)

private def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => False.elim h
  conv_impl_poss := fun _ h => h

/-- Canonical model state instantiating `III_Q82_Q83_DeEucharistiaState` over `EntitasUniversi`,
grounded in `Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : III_Q82_Q83_DeEucharistiaState where
  ip := defaultIP
  U := EntitasUniversi
  ordoModalis := witnessOrdoModalis
  statusEuch :=
    { substantiaPanisAnte := True
      substantiaPanisPost := False
      corpusChristiVerumPost := Ω₀.eucharistia = true
      annihilatioPanis := False
      accidentiaPanisRemanent :=
        omega0Ontologia.aptitudoAdSubiectum EntitasUniversi.speciesEucharisticaSineSubiecto
      dimensioQuantitativaSust := Ω₀.dimensioSust = true
      estConversioTotalis := True }
  statutaEccl :=
    { estOrdinatioRationis := True
      adBonumCommune := True
      aCuraCommunitatis := True
      promulgatio := True
      praecipit := fun _ => True }
  distSacrSacrificium :=
    { idemRe := fun _ _ => True
      differensRatione := fun a b => a ≠ b }
  christusPrincipalis := EntitasUniversi.deusActusPurus
  sacerdosBonus := EntitasUniversi.homo petrusViator
  sacerdosMalus := EntitasUniversi.homo sacerdosMalusAgent
  sacerdosHaereticus := EntitasUniversi.homo sacerdosHaereticusAgent
  sacerdosExcommunicatus := EntitasUniversi.homo sacerdosExcommunicatusAgent
  sacerdosDegradatus := EntitasUniversi.homo sacerdosDegradatusAgent
  diaconusMinister := EntitasUniversi.homo diaconusAgent
  laicusFidelis := EntitasUniversi.homo paulusViator
  hostiaUna := EntitasUniversi.speciesEucharisticaSineSubiecto
  ecclesiaLocus := EntitasUniversi.panisSubstantia
  vasSacrum := EntitasUniversi.albedoInhaerens
  domusPrivata := EntitasUniversi.panisSubstantia
  defectusCasualis := EntitasUniversi.albedoInhaerens
  personaChristi := ⟨EntitasUniversi.deusActusPurus⟩
  sacramentumEuch := EntitasUniversi.speciesEucharisticaSineSubiecto
  triplexEucharistiae :=
    ⟨EntitasUniversi.speciesEucharisticaSineSubiecto,
     EntitasUniversi.deusActusPurus,
     EntitasUniversi.homo petrusViator⟩
  intentioConsecrandi := ⟨"intentio_consecrandi"⟩
  esseSacramenti := ⟨EntitasUniversi.speciesEucharisticaSineSubiecto⟩
  essentiaSacramenti := ⟨EntitasUniversi.speciesEucharisticaSineSubiecto⟩
  ratioSacrificii := ⟨"sacrificium_eucharisticum"⟩
  predValorMissae :=
    ⟨fun _ => False, fun r _ => r = RespectusMinistriEtRitus.quoadSacramentumExOpereOperato⟩
  predCommunioAbIndignis :=
    ⟨fun _ => False, fun r _ => r = RespectusMinistriEtRitus.quoadCommunicantesCumSententiaEcclesiae⟩
  predAbstinentia :=
    ⟨fun _ => False, fun r _ => r = RespectusMinistriEtRitus.quoadAbstinentiamProTemporisDevotione⟩
  predLocusEtVasa :=
    ⟨fun _ => False, fun r _ => r = RespectusMinistriEtRitus.quoadCasumNecessitatis⟩
  predVerbaCanonis :=
    ⟨fun _ => False, fun r _ => r = RespectusMinistriEtRitus.quoadSignificationemPassionis⟩
  predActionesRitus :=
    ⟨fun _ => False, fun r _ => r = RespectusMinistriEtRitus.quoadCircumstantiasRitus⟩
  predDefectusRitus :=
    ⟨fun _ => False, fun r _ => r = RespectusMinistriEtRitus.quoadDefectumPerAccidens⟩
  habetCharacteremSacerdotalem := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  characterEstIndelebilis := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  potestConsecrareEucharistiam := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  agitInPersonaChristi := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  habetOrdoSacramentalis := fun u o =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some o
  coConsecrantSimulUnaHostia := fun u₁ u₂ h =>
    (∃ s₁, u₁ = EntitasUniversi.homo s₁ ∧ s₁.characters.orders = some OrdoSacramentalis.presbyter) ∧
    (∃ s₂, u₂ = EntitasUniversi.homo s₂ ∧ s₂.characters.orders = some OrdoSacramentalis.presbyter) ∧
    omega0Ontologia.gradus h = GradusEntis.speciesSacramentalisSineSubiecto
  intentioDirectaInIdemInstans := fun u₁ u₂ => u₁ ≠ u₂
  effectusSacramentalisDuplicatur := False
  potestDispensareOrdinario := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  habetManusConsecratas := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  teneturConsecransSumere := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  eucharistiaEstSacrificium := Ω₀.eucharistia = true
  dispenserPriorParticipat := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  exercitiumEstLicitum := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧
      s.characters.orders = some OrdoSacramentalis.presbyter ∧
      s.graceAndHabits.sanctifyingGrace = true ∧
      s.ecclesialBonds.jurisdiction = true
  valorSacramentiAequalis := fun u₁ u₂ =>
    (∃ s₁, u₁ = EntitasUniversi.homo s₁ ∧ s₁.characters.orders = some OrdoSacramentalis.presbyter) ∧
    (∃ s₂, u₂ = EntitasUniversi.homo s₂ ∧ s₂.characters.orders = some OrdoSacramentalis.presbyter)
  meritumPersonaleMinuitur := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.graceAndHabits.sanctifyingGrace = false
  oratioInPersonaEcclesiae := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.characters.orders = some OrdoSacramentalis.presbyter
  debetVitariCommunioExSententia := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.ecclesialBonds.jurisdiction = false
  licitumRecipereAnteSententiam := fun u =>
    ∃ s, u = EntitasUniversi.homo s ∧ s.ecclesialBonds.jurisdiction = true
  licitumOmninoAbstinere := fun _ => False
  christusImmolaturSacramentaliter := True
  christusIterumCrucifigitur := False
  imagoRepraesentativaPassionis := True
  confertParticipationemPassionis := True
  tempusCelebrationisConveniens := True
  celebratioQuotidianaConveniens := True
  horaePassionisCommemorantur := True
  necessariumTemporeAbsoluto := False
  celebratioInEcclesiaEtVasisSacris := True
  licitumInDomoNecessitate := True
  verbaCanonisConveniunt := fun _ => True
  actionesRitusConveniunt := True
  significatioDuplexVerbisEtFactis := True
  statutaEcclesiaeSufficiuntAdDefectus := True
  remediumDefectusAdhibetur := fun _ => True
  obiectioHold := fun _ _ => False
  sedContraHold := fun _ n => n = 1
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  estArticulusNonBijectivus := fun a => a = id_III_q83_a3 ∨ a = id_III_q83_a4
  nexusResolvit := fun _ => True

private theorem witness_presbyter_petrus :
    ∃ s, witnessState.sacerdosBonus = EntitasUniversi.homo s ∧
      s.characters.orders = some OrdoSacramentalis.presbyter :=
  ⟨petrusViator, rfl, rfl⟩

private theorem witness_presbyter_malus :
    ∃ s, witnessState.sacerdosMalus = EntitasUniversi.homo s ∧
      s.characters.orders = some OrdoSacramentalis.presbyter :=
  ⟨sacerdosMalusAgent, rfl, rfl⟩

private theorem witness_presbyter_haereticus :
    ∃ s, witnessState.sacerdosHaereticus = EntitasUniversi.homo s ∧
      s.characters.orders = some OrdoSacramentalis.presbyter :=
  ⟨sacerdosHaereticusAgent, rfl, rfl⟩

private theorem witness_presbyter_excommunicatus :
    ∃ s, witnessState.sacerdosExcommunicatus = EntitasUniversi.homo s ∧
      s.characters.orders = some OrdoSacramentalis.presbyter :=
  ⟨sacerdosExcommunicatusAgent, rfl, rfl⟩

private theorem witness_presbyter_degradatus :
    ∃ s, witnessState.sacerdosDegradatus = EntitasUniversi.homo s ∧
      s.characters.orders = some OrdoSacramentalis.presbyter :=
  ⟨sacerdosDegradatusAgent, rfl, rfl⟩

/-- Semantic soundness theorem proving `witnessState` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioSound
    refine ⟨?_, ?_, ?_⟩ <;> (intro _ _ _ _; exact ⟨trivial, id⟩)
  · -- Body_III_q82_a1
    refine ⟨witness_presbyter_petrus, ⟨diaconusAgent, rfl, rfl⟩,
      witness_presbyter_petrus, witness_presbyter_petrus, ?_, ?_, ?_,
      trivial, rfl, trivial, trivial, trivial, trivial⟩
    · rintro ⟨s, hs, ho⟩
      cases hs
      cases ho
    · rintro ⟨s, hs, ho⟩
      cases hs
      cases ho
    · exact ⟨trivial, id, rfl, id, trivial, rfl, trivial⟩
  · -- Body_III_q82_a2
    refine ⟨⟨witness_presbyter_petrus, witness_presbyter_malus, rfl⟩, ?_, id,
      ⟨witness_presbyter_petrus, witness_presbyter_malus, rfl⟩,
      trivial, rfl, trivial, trivial, trivial⟩
    intro hEq
    cases hEq
  · -- Body_III_q82_a3
    refine ⟨witness_presbyter_petrus, witness_presbyter_petrus, ?_, ?_,
      trivial, rfl, trivial, trivial, trivial⟩
    · rintro ⟨s, hs, ho⟩
      cases hs
      cases ho
    · rintro ⟨s, hs, ho⟩
      cases hs
      cases ho
  · -- Body_III_q82_a4
    refine ⟨witness_presbyter_petrus, rfl, witness_presbyter_petrus, trivial, ?_,
      trivial, rfl, trivial, trivial, trivial⟩
    dsimp [witnessState]
    decide
  · -- Body_III_q82_a5
    refine ⟨witness_presbyter_malus, witness_presbyter_malus, ?_, ?_,
      trivial, rfl, trivial, trivial, trivial⟩
    · rintro ⟨s, hs, _, hg, _⟩
      cases hs
      cases hg
    · exact ⟨petrusViator, rfl, rfl, rfl, rfl⟩
  · -- Body_III_q82_a6
    refine ⟨⟨witness_presbyter_malus, witness_presbyter_petrus⟩,
      ⟨sacerdosMalusAgent, rfl, rfl⟩, witness_presbyter_malus, id, rfl, ?_,
      trivial, rfl, trivial, trivial, trivial⟩
    intro h
    cases h
  · -- Body_III_q82_a7
    refine ⟨witness_presbyter_haereticus, witness_presbyter_excommunicatus,
      witness_presbyter_haereticus, witness_presbyter_excommunicatus, ?_, ?_,
      trivial, rfl, trivial, trivial, trivial⟩
    · rintro ⟨s, hs, _, hg, _⟩
      cases hs
      cases hg
    · rintro ⟨s, hs, _, hg, _⟩
      cases hs
      cases hg
  · -- Body_III_q82_a8
    refine ⟨witness_presbyter_degradatus, witness_presbyter_degradatus,
      witness_presbyter_degradatus, ?_,
      trivial, rfl, trivial, trivial, trivial⟩
    rintro ⟨s, hs, _, hg, _⟩
    cases hs
    cases hg
  · -- Body_III_q82_a9
    refine ⟨⟨sacerdosHaereticusAgent, rfl, rfl⟩,
      ⟨sacerdosExcommunicatusAgent, rfl, rfl⟩,
      ⟨sacerdosMalusAgent, rfl, rfl⟩,
      id, rfl, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q82_a10
    exact ⟨id, id, rfl, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q83_a1
    exact ⟨trivial, id, trivial, trivial, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q83_a2
    exact ⟨trivial, trivial, trivial, trivial, id, trivial, rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- Body_III_q83_a3
    exact ⟨Or.inl rfl, trivial, trivial, id, rfl, trivial, rfl,
      trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- Body_III_q83_a4
    refine ⟨Or.inr rfl, fun _ => trivial, id, rfl, trivial, rfl,
      trivial, trivial, trivial, trivial, trivial, trivial, trivial, fun _ _ _ => trivial, trivial⟩
  · -- Body_III_q83_a5
    exact ⟨trivial, trivial, id, rfl, trivial, rfl,
      trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- Body_III_q83_a6
    exact ⟨⟨trivial, trivial, trivial, trivial⟩, trivial, trivial, trivial, trivial, id, rfl,
      trivial, rfl, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩

end FormalSumma.Models.III_Q82_Q83_DeEucharistiaModel
