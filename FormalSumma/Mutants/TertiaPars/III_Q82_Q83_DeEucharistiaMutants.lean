import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q82_Q83_DeEucharistia

/-!
@provenance st_id="III.q82.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "Sacramentum", "OrdoSacramentalis", "CharacterSacramentalis", "Sacrificium", "PassioChristi", "Conveniens", "NecessariumAbsolute"]
@english_summary "Adversarial mutant suite for III_Q82_Q83_DeEucharistia defining five distinct doctrinal and modal counter-positions (lay consecration, Donatist invalidity of sinful/heretical/degraded ministers, co-consecration effect duplication, repeated crucifixion in the Mass, and absolute temporal necessity), each proven refuted by RespondeoBody and counterfeit-satisfiable."
-/

namespace FormalSumma.Mutants.III_Q82_Q83_DeEucharistiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q82_Q83_DeEucharistia
open FormalSumma.Adjudicated.III_Q82_Q83_DeEucharistia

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

private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => False.elim h
  conv_impl_poss := fun _ h => h

private def baseCounterfeitState : III_Q82_Q83_DeEucharistiaState where
  ip := defaultIP
  U := EntitasUniversi
  ordoModalis := baseOrdoModalis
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

/-! ### Mutant 1 (`III.q82.a1`): Lay or Diaconal Consecration (`OBJ_III_q82_a1_laicus_consecrat`) -/

/-- Counter-position claiming that a lay faithful or deacon can validly consecrate the Eucharist. -/
def OBJ_III_q82_a1_laicus_consecrat (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.potestConsecrareEucharistiam M.laicusFidelis ∧
  M.potestConsecrareEucharistiam M.diaconusMinister

theorem OBJ_III_q82_a1_laicus_consecrat_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q82_a1_laicus_consecrat M := by
  intro M hB hMut
  exact (thm_III_q82_a1 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_III_q82_a1_laicus_consecrat_counterfeit_sat :
    ∃ M_counter, OBJ_III_q82_a1_laicus_consecrat M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q82_Q83_DeEucharistiaState :=
    { baseCounterfeitState with potestConsecrareEucharistiam := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_III_q82_a1 M_counter hB).2.2.2.2.2.1 trivial

/-! ### Mutant 2 (`III.q82.a5, a7, a8`): Donatist Invalidity (`MUT_Donatismus_malus_non_consecrat`) -/

/-- Historical Donatist counter-position denying valid consecration to sinful, heretical, or
degraded priests. -/
def MUT_Donatismus_malus_non_consecrat (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  ¬ M.potestConsecrareEucharistiam M.sacerdosMalus ∧
  ¬ M.potestConsecrareEucharistiam M.sacerdosHaereticus ∧
  ¬ M.potestConsecrareEucharistiam M.sacerdosDegradatus

theorem MUT_Donatismus_malus_non_consecrat_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Donatismus_malus_non_consecrat M := by
  intro M hB hMut
  exact hMut.1 (thm_III_q82_a5 M hB).2.1

theorem MUT_Donatismus_malus_non_consecrat_counterfeit_sat :
    ∃ M_counter, MUT_Donatismus_malus_non_consecrat M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q82_Q83_DeEucharistiaState :=
    { baseCounterfeitState with
      potestConsecrareEucharistiam := fun u => u = baseCounterfeitState.sacerdosBonus }
  refine ⟨M_counter, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro hEq
    cases hEq
  · intro hEq
    cases hEq
  · intro hEq
    cases hEq
  · intro hB
    have hMalus := (thm_III_q82_a5 M_counter hB).2.1
    cases hMalus

/-! ### Mutant 3 (`III.q82.a2`): Co-Consecration Duplicates Effect (`OBJ_III_q82_a2_effectus_duplicatur`) -/

/-- Objection counter-position claiming multiple co-consecrating priests duplicate the
sacramental effect on one host. -/
def OBJ_III_q82_a2_effectus_duplicatur (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.effectusSacramentalisDuplicatur

theorem OBJ_III_q82_a2_effectus_duplicatur_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q82_a2_effectus_duplicatur M := by
  intro M hB hMut
  exact (thm_III_q82_a2 M hB).2.2.2.1 hMut

theorem OBJ_III_q82_a2_effectus_duplicatur_counterfeit_sat :
    ∃ M_counter, OBJ_III_q82_a2_effectus_duplicatur M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q82_Q83_DeEucharistiaState :=
    { baseCounterfeitState with effectusSacramentalisDuplicatur := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact (thm_III_q82_a2 M_counter hB).2.2.2.1 trivial

/-! ### Mutant 4 (`III.q83.a1`): Repeated Crucifixion (`OBJ_III_q83_a1_iterum_crucifigitur`) -/

/-- Objection counter-position claiming that sacramental immolation implies Christ is
crucified anew. -/
def OBJ_III_q83_a1_iterum_crucifigitur (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.christusIterumCrucifigitur

theorem OBJ_III_q83_a1_iterum_crucifigitur_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q83_a1_iterum_crucifigitur M := by
  intro M hB hMut
  exact (thm_III_q83_a1 M hB).2.2.1 hMut

theorem OBJ_III_q83_a1_iterum_crucifigitur_counterfeit_sat :
    ∃ M_counter, OBJ_III_q83_a1_iterum_crucifigitur M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q82_Q83_DeEucharistiaState :=
    { baseCounterfeitState with christusIterumCrucifigitur := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact (thm_III_q83_a1 M_counter hB).2.2.1 trivial

/-! ### Mutant 5 (`III.q83.a2`): Modal Collapse of Liturgical Hours (`MUT_III_q83_a2_necessitas_absoluta_temporis`) -/

/-- Modal-collapse counter-position elevating fitting liturgical hours into absolute
metaphysical necessity. -/
def MUT_III_q83_a2_necessitas_absoluta_temporis (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.ordoModalis.necessariumAbsolute M.necessariumTemporeAbsoluto

theorem MUT_III_q83_a2_necessitas_absoluta_temporis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_III_q83_a2_necessitas_absoluta_temporis M := by
  intro M hB hMut
  exact (thm_III_q83_a2 M hB).2.2.2.2.2.1 hMut

theorem MUT_III_q83_a2_necessitas_absoluta_temporis_counterfeit_sat :
    ∃ M_counter,
      MUT_III_q83_a2_necessitas_absoluta_temporis M_counter ∧ ¬ RespondeoBody M_counter := by
  let collapseModalis : OrdoModalis :=
    { necessariumAbsolute := fun _ => True
      necessariumExSuppositione := fun _ => True
      conveniens := fun _ => True
      possibile := fun _ => True
      abs_impl_supp := fun _ _ => trivial
      supp_impl_poss := fun _ _ => trivial
      conv_impl_poss := fun _ _ => trivial }
  let M_counter : III_Q82_Q83_DeEucharistiaState :=
    { baseCounterfeitState with ordoModalis := collapseModalis }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact (thm_III_q83_a2 M_counter hB).2.2.2.2.2.1 trivial

end FormalSumma.Mutants.III_Q82_Q83_DeEucharistiaMutants
