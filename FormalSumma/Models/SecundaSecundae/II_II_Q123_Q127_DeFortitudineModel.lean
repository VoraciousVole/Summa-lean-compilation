import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q123_Q127_DeFortitudine

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Habitualiter", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia", "Esse", "Essentia", "Motus", "Persona"]
@english_summary "Concrete Ω₀-grounded witness model for ST II-II, qq. 123-127 (De Fortitudine, Martyrio, Timore, Intimiditate, et Audacia), proving non-trivial satisfiability of Adjudicated.RespondeoBody over distinct rational agents (petrusViator ≠ paulusViator) and non-bijective Disputatio structures."
-/
namespace FormalSumma.Models.II_II_Q123_Q127_DeFortitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine

/-- Canonical Thomistic universe `Ω₀` instantiating the fortitude domain. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has domain cardinality `|agents| > 1` witnessed by distinct rational
agents `petrusViator ≠ paulusViator`, alongside distinct ontological grades and principal acts of
fortitude.
-/
theorem witness_distinct_agents : petrusViator ≠ paulusViator := by decide

theorem witness_domain_card_gt_one : witnessUniverse.agents.length > 1 := by decide

theorem witness_distinct_acts : ActusFortitudinis.sustinere ≠ ActusFortitudinis.aggredi := by decide

/-- Canonical cardinal-virtue ranking *simpliciter*: prudence < justice < fortitude < temperance. -/
private def canonicalOrdo : CardinalVirtue → Nat
  | .prudentia   => 1
  | .iustitia    => 2
  | .fortitudo   => 3
  | .temperantia => 4

/-- Non-bijective `Disputatio` witness for `II-II.q123.a3` (`RES_1` refutes `OBJ_1..3`; `RES_2->OBJ_2`; `RES_3->OBJ_3`). -/
private def witnessDisp_q123_a3 : SchemaDisputatio 3 1 3 where
  obiectum
    | ⟨0, _⟩ => petrusViator = paulusViator
    | ⟨1, _⟩ => MediumVirtutis.mediumRationis = MediumVirtutis.mediumRei
    | ⟨2, _⟩ => ActusFortitudinis.sustinere = ActusFortitudinis.aggredi
  sedContra   := fun _ => petrusViator.statusViae = .inVia
  responsio   := fun _ => petrusViator ≠ paulusViator
  directeResp := fun _ => petrusViator = paulusViator

/-- Non-bijective `Disputatio` witness for `II-II.q123.a7` (`0 RES`; `respondeo` directly resolves `OBJ_1..3`). -/
private def witnessDisp_q123_a7 : SchemaDisputatio 3 1 0 where
  obiectum    := fun _ => petrusViator = paulusViator
  sedContra   := fun _ => petrusViator.statusViae = .inVia
  responsio   := fun i => Fin.elim0 i
  directeResp := fun _ => petrusViator.personId < paulusViator.personId

/-- Non-bijective `Disputatio` witness for `II-II.q123.a9` (`0 RES`; `respondeo` directly resolves `OBJ_1..3`). -/
private def witnessDisp_q123_a9 : SchemaDisputatio 3 1 0 where
  obiectum    := fun _ => paulusViator = petrusViator
  sedContra   := fun _ => paulusViator.statusViae = .inVia
  responsio   := fun i => Fin.elim0 i
  directeResp := fun _ => petrusViator.personId < paulusViator.personId

/-- Non-bijective `Disputatio` witness for `II-II.q123.a12` (`RES_3` concedes `OBJ_3` *secundum quid*; `RES_4` qualifies `SC_2`). -/
private def witnessDisp_q123_a12 : SchemaDisputatio 3 2 4 where
  obiectum
    | ⟨0, _⟩ => CardinalVirtue.fortitudo = CardinalVirtue.prudentia
    | ⟨1, _⟩ => CardinalVirtue.fortitudo = CardinalVirtue.iustitia
    | ⟨2, _⟩ => petrusViator.statusViae = .inVia
  sedContra
    | ⟨0, _⟩ => petrusViator.graceAndHabits.acquiredJustice = true
    | ⟨1, _⟩ => paulusViator.graceAndHabits.synderesis = true
  responsio   := fun _ => petrusViator ≠ paulusViator
  directeResp := fun _ => petrusViator = paulusViator

/-- Non-bijective `Disputatio` witness for `II-II.q125.a4` (`RES_1->OBJ_1`; `RES_2` refutes `OBJ_1..3`; `RES_3->OBJ_3`). -/
private def witnessDisp_q125_a4 : SchemaDisputatio 3 1 3 where
  obiectum
    | ⟨0, _⟩ => petrusViator = paulusViator
    | ⟨1, _⟩ => StatusViae.inVia = StatusViae.comprehensorBeatus
    | ⟨2, _⟩ => omega0Ontologia.esseIdemCumEssentia .angelusMichael
  sedContra   := fun _ => petrusViator.statusViae = .inVia
  responsio   := fun _ => petrusViator ≠ paulusViator
  directeResp := fun _ => petrusViator = paulusViator

/--
Concrete witness state for `ST II-II, qq. 123-127` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, `omega0Ontologia`, and `defaultIP`.
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.II_II_Q123_Q127_DeFortitudineState where
  ip                 := defaultIP
  regestum           := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  mediumFortitudinis := MediumVirtutis.mediumRationis
  ordoCardinalium    := canonicalOrdo

  fortitudoEstVirtus :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧ petrusViator.statusViae = .inVia
  fortitudoGeneralisEtSpecialis :=
    CardinalVirtue.fortitudo ≠ CardinalVirtue.prudentia ∧ petrusViator.graceAndHabits.infusedVirtues = true
  fortitudoCircaTimoresEtAudacias :=
    ActusFortitudinis.sustinere ≠ ActusFortitudinis.aggredi ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  fortitudoCircaPericulaMortis :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧ petrusViator.personId ≠ paulusViator.personId
  fortitudoInRebusBellicisEtAnalogis :=
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis ∧
    petrusViator.ecclesialBonds.jurisdiction = true
  sustinereEstPraecipuusActus :=
    ActusFortitudinis.sustinere ≠ ActusFortitudinis.aggredi ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  duplexFinisActusFortitudinis :=
    (stepActus petrusViator true false).personId = petrusViator.personId ∧
    petrusViator.graceAndHabits.charity = true
  delectatioSpiritualisCumTristitiaSensibili :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    paulusViator.graceAndHabits.sanctifyingGrace = false
  repentinaManifestantHabitumCumPraemeditatione :=
    petrusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.synderesis = true
  iraModerataInstrumentalisInAggredi :=
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true ∧
    ActusFortitudinis.aggredi ≠ ActusFortitudinis.sustinere
  fortitudoEstVirtusCardinalis :=
    CardinalVirtue.fortitudo ≠ CardinalVirtue.temperantia ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  fortitudoExcellitSecundumQuidNonSimpliciter :=
    CardinalVirtue.prudentia ≠ CardinalVirtue.fortitudo ∧
    CardinalVirtue.iustitia ≠ CardinalVirtue.fortitudo

  martyriumEstActusVirtutis :=
    (stepMors petrusViator .comprehensorBeatus).personId = petrusViator.personId ∧
    petrusViator.characters.baptism = true
  martyriumElicitumAFortitudineImperatumACaritate :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  martyriumMaximaPerfectioSecundumQuid :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  morsActualisDeRationeMartyrii :=
    (stepMors petrusViator .comprehensorBeatus).statusViae ≠ petrusViator.statusViae
  fidesCausaPropriaMartyriiEtBonumAdDeum :=
    petrusViator.characters = (stepMors petrusViator .comprehensorBeatus).characters ∧
    petrusViator.ecclesialBonds.vows = true

  timorEstPeccatumIffInordinatus :=
    paulusViator.statusViae = .inVia ∧ paulusViator.graceAndHabits.synderesis = true
  timorInordinatusOpponiturFortitudini :=
    (stepActus petrusViator false true).graceAndHabits.charity = false ∧
    petrusViator.graceAndHabits.charity = true
  timorPeccatumMortaleVelVeniale :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false ∧
    (stepActus petrusViator false false).graceAndHabits.sanctifyingGrace = true
  timorNonExcusatSimpliciterDiminuitPeccatum :=
    (stepActus paulusViator false true).characters = paulusViator.characters ∧
    paulusViator.personId = 2

  intimiditasPeccatumExDefectuAmorisNonSpe :=
    petrusViator.graceAndHabits.charity ≠ paulusViator.graceAndHabits.charity ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  intimiditasOpponiturFortitudini :=
    Ω₀.agents.length = 2 ∧ omega0Ontologia.habetPotentiamPass (.homo paulusViator)

  audaciaIndifferensSecundumSePeccatumExExcessu :=
    (stepGratia paulusViator).personId = paulusViator.personId ∧
    (stepGratia paulusViator).graceAndHabits.charity = true
  audaciaInordinataOpponiturFortitudini :=
    (stepActus petrusViator false true).characters = petrusViator.characters ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei

  vincula_q123_a3  := disputatio_II_II_q123_a3
  vincula_q123_a7  := disputatio_II_II_q123_a7
  vincula_q123_a9  := disputatio_II_II_q123_a9
  vincula_q123_a12 := disputatio_II_II_q123_a12
  vincula_q125_a4  := disputatio_II_II_q125_a4

  disp_q123_a3  := witnessDisp_q123_a3
  disp_q123_a7  := witnessDisp_q123_a7
  disp_q123_a9  := witnessDisp_q123_a9
  disp_q123_a12 := witnessDisp_q123_a12
  disp_q125_a4  := witnessDisp_q125_a4

/--
@non_trivial_witness
Proves that `witnessState`, grounded in `Ω₀` (`petrusViator ≠ paulusViator`) and
`omega0Ontologia`, satisfies the full restrictive `RespondeoBody` of `II_II_Q123_Q127_DeFortitudine`.
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- IPBody
    exact defaultIP_all_hold
  · -- MetaBody
    refine ⟨rfl, rfl, ?_, ?_, ?_⟩ <;> decide
  · -- Q123Body
    refine ⟨⟨rfl, rfl⟩,
            ⟨by decide, rfl⟩,
            ⟨by decide, fun h => MediumVirtutis.noConfusion h⟩,
            ⟨fun h => StatusViae.noConfusion h, by decide⟩,
            ⟨rfl, rfl⟩,
            ⟨by decide, fun h => GenusActus.noConfusion h⟩,
            ⟨rfl, rfl⟩,
            ⟨rfl, rfl⟩,
            ⟨rfl, rfl⟩,
            ⟨rfl, by decide⟩,
            ⟨by decide, rfl⟩,
            ⟨by decide, by decide⟩⟩
  · -- Q124Body
    refine ⟨⟨rfl, rfl⟩,
            ⟨rfl, rfl⟩,
            ⟨rfl, by intro h; cases h⟩,
            fun h => StatusViae.noConfusion h,
            ⟨rfl, rfl⟩⟩
  · -- Q125Body
    refine ⟨⟨rfl, rfl⟩,
            ⟨rfl, rfl⟩,
            ⟨rfl, rfl⟩,
            ⟨rfl, rfl⟩⟩
  · -- Q126Body
    exact ⟨⟨by decide, rfl⟩, ⟨rfl, by intro h; cases h⟩⟩
  · -- Q127Body
    exact ⟨⟨rfl, rfl⟩, ⟨rfl, fun h => MediumVirtutis.noConfusion h⟩⟩
  · -- DisputatioBody
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · -- disputatioSound_q123_a3
      refine ⟨rfl, ?_, ?_, ?_⟩
      · intro _
        refine ⟨?_, ?_, ?_⟩
        · intro h; cases h
        · exact fun h => MediumVirtutis.noConfusion h
        · exact fun h => ActusFortitudinis.noConfusion h
      · intro _ h
        exact MediumVirtutis.noConfusion h
      · intro _ h
        exact ActusFortitudinis.noConfusion h
    · -- disputatioSound_q123_a7
      refine ⟨rfl, ?_, ?_, ?_⟩ <;> (show petrusViator.personId < paulusViator.personId; decide)
    · -- disputatioSound_q123_a9
      refine ⟨rfl, ?_, ?_, ?_⟩ <;> (show petrusViator.personId < paulusViator.personId; decide)
    · -- disputatioSound_q123_a12
      refine ⟨rfl, ?_, ?_, ?_, ?_⟩
      · intro _ h; exact CardinalVirtue.noConfusion h
      · intro _ h; exact CardinalVirtue.noConfusion h
      · intro _; rfl
      · intro _; rfl
    · -- disputatioSound_q125_a4
      refine ⟨rfl, ?_, ?_, ?_⟩
      · intro _ h; cases h
      · intro _
        refine ⟨?_, ?_, ?_⟩
        · intro h; cases h
        · exact fun h => StatusViae.noConfusion h
        · intro h; cases h
      · intro _ h; cases h

/-- End-to-end witness confirming `witnessUniverse = Ω₀`, `|agents| > 1`, and `RespondeoBody witnessState`. -/
theorem witness_sound_and_non_trivial :
    witnessUniverse = Ω₀ ∧
    petrusViator ≠ paulusViator ∧
    FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody witnessState :=
  ⟨witnessUniverse_eq_omega0, witness_distinct_agents, witness_satisfies_body⟩

end FormalSumma.Models.II_II_Q123_Q127_DeFortitudineModel
