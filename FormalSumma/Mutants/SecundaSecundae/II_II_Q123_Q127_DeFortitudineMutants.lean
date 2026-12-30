import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q123_Q127_DeFortitudine

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Habitualiter", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia", "Esse", "Essentia", "Motus", "Persona"]
@english_summary "Adversarial mutant suite (6 distinct OBJ/MUT counter-positions) independently verifying FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody without importing the Model file; each mutant is proven both refuted by RespondeoBody and counterfeit-satisfiable."
-/
namespace FormalSumma.Mutants.II_II_Q123_Q127_DeFortitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine

/-! ### Self-Contained Counterfeit Base State (No Model Import) -/

private def baseOrdo : CardinalVirtue → Nat
  | .prudentia   => 1
  | .iustitia    => 2
  | .fortitudo   => 3
  | .temperantia => 4

private def baseDisp_q123_a3 : SchemaDisputatio 3 1 3 where
  obiectum
    | ⟨0, _⟩ => petrusViator = paulusViator
    | ⟨1, _⟩ => MediumVirtutis.mediumRationis = MediumVirtutis.mediumRei
    | ⟨2, _⟩ => ActusFortitudinis.sustinere = ActusFortitudinis.aggredi
  sedContra   := fun _ => petrusViator.statusViae = .inVia
  responsio   := fun _ => petrusViator ≠ paulusViator
  directeResp := fun _ => petrusViator = paulusViator

private def baseDisp_q123_a7 : SchemaDisputatio 3 1 0 where
  obiectum    := fun _ => petrusViator = paulusViator
  sedContra   := fun _ => petrusViator.statusViae = .inVia
  responsio   := fun i => Fin.elim0 i
  directeResp := fun _ => petrusViator.personId < paulusViator.personId

private def baseDisp_q123_a9 : SchemaDisputatio 3 1 0 where
  obiectum    := fun _ => paulusViator = petrusViator
  sedContra   := fun _ => paulusViator.statusViae = .inVia
  responsio   := fun i => Fin.elim0 i
  directeResp := fun _ => petrusViator.personId < paulusViator.personId

private def baseDisp_q123_a12 : SchemaDisputatio 3 2 4 where
  obiectum
    | ⟨0, _⟩ => CardinalVirtue.fortitudo = CardinalVirtue.prudentia
    | ⟨1, _⟩ => CardinalVirtue.fortitudo = CardinalVirtue.iustitia
    | ⟨2, _⟩ => petrusViator.statusViae = .inVia
  sedContra
    | ⟨0, _⟩ => petrusViator.graceAndHabits.acquiredJustice = true
    | ⟨1, _⟩ => paulusViator.graceAndHabits.synderesis = true
  responsio   := fun _ => petrusViator ≠ paulusViator
  directeResp := fun _ => petrusViator = paulusViator

private def baseDisp_q125_a4 : SchemaDisputatio 3 1 3 where
  obiectum
    | ⟨0, _⟩ => petrusViator = paulusViator
    | ⟨1, _⟩ => StatusViae.inVia = StatusViae.comprehensorBeatus
    | ⟨2, _⟩ => omega0Ontologia.esseIdemCumEssentia .angelusMichael
  sedContra   := fun _ => petrusViator.statusViae = .inVia
  responsio   := fun _ => petrusViator ≠ paulusViator
  directeResp := fun _ => petrusViator = paulusViator

private def counterBase : II_II_Q123_Q127_DeFortitudineState where
  ip                 := defaultIP
  regestum           := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  mediumFortitudinis := MediumVirtutis.mediumRationis
  ordoCardinalium    := baseOrdo

  fortitudoEstVirtus                            := petrusViator.graceAndHabits.acquiredJustice = true
  fortitudoGeneralisEtSpecialis                 := CardinalVirtue.fortitudo ≠ CardinalVirtue.prudentia
  fortitudoCircaTimoresEtAudacias               := ActusFortitudinis.sustinere ≠ ActusFortitudinis.aggredi
  fortitudoCircaPericulaMortis                  := StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  fortitudoInRebusBellicisEtAnalogis            := omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  sustinereEstPraecipuusActus                   := ActusFortitudinis.sustinere ≠ ActusFortitudinis.aggredi
  duplexFinisActusFortitudinis                  := petrusViator.graceAndHabits.charity = true
  delectatioSpiritualisCumTristitiaSensibili    := petrusViator.graceAndHabits.sanctifyingGrace = true
  repentinaManifestantHabitumCumPraemeditatione := petrusViator.graceAndHabits.synderesis = true
  iraModerataInstrumentalisInAggredi            := ActusFortitudinis.aggredi ≠ ActusFortitudinis.sustinere
  fortitudoEstVirtusCardinalis                  := CardinalVirtue.fortitudo ≠ CardinalVirtue.temperantia
  fortitudoExcellitSecundumQuidNonSimpliciter   := CardinalVirtue.iustitia ≠ CardinalVirtue.fortitudo

  martyriumEstActusVirtutis                       := petrusViator.characters.baptism = true
  martyriumElicitumAFortitudineImperatumACaritate := petrusViator.graceAndHabits.infusedVirtues = true
  martyriumMaximaPerfectioSecundumQuid            := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  morsActualisDeRationeMartyrii                   := (stepMors petrusViator .comprehensorBeatus).statusViae ≠ petrusViator.statusViae
  fidesCausaPropriaMartyriiEtBonumAdDeum          := petrusViator.ecclesialBonds.vows = true

  timorEstPeccatumIffInordinatus             := paulusViator.statusViae = .inVia
  timorInordinatusOpponiturFortitudini       := petrusViator.graceAndHabits.charity = true
  timorPeccatumMortaleVelVeniale             := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  timorNonExcusatSimpliciterDiminuitPeccatum := paulusViator.personId = 2

  intimiditasPeccatumExDefectuAmorisNonSpe := petrusViator.graceAndHabits.charity ≠ paulusViator.graceAndHabits.charity
  intimiditasOpponiturFortitudini          := Ω₀.agents.length = 2

  audaciaIndifferensSecundumSePeccatumExExcessu := (stepGratia paulusViator).graceAndHabits.charity = true
  audaciaInordinataOpponiturFortitudini         := MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei

  vincula_q123_a3  := disputatio_II_II_q123_a3
  vincula_q123_a7  := disputatio_II_II_q123_a7
  vincula_q123_a9  := disputatio_II_II_q123_a9
  vincula_q123_a12 := disputatio_II_II_q123_a12
  vincula_q125_a4  := disputatio_II_II_q125_a4

  disp_q123_a3  := baseDisp_q123_a3
  disp_q123_a7  := baseDisp_q123_a7
  disp_q123_a9  := baseDisp_q123_a9
  disp_q123_a12 := baseDisp_q123_a12
  disp_q125_a4  := baseDisp_q125_a4

/-! ### Mutant 1: `OBJ_q123_a1_fortitudo_non_est_virtus` -/

/-- `II-II.q123.a1` objection position: fortitude is not a virtue. -/
def OBJ_q123_a1_fortitudo_non_est_virtus (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  ¬ M.fortitudoEstVirtus

theorem OBJ_q123_a1_fortitudo_non_est_virtus_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M →
      ¬ OBJ_q123_a1_fortitudo_non_est_virtus M := by
  intro M hB hMut
  exact hMut hB.2.2.1.1

theorem OBJ_q123_a1_fortitudo_non_est_virtus_counterfeit_sat :
    ∃ M_counter, OBJ_q123_a1_fortitudo_non_est_virtus M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M_counter := by
  let M_c : II_II_Q123_Q127_DeFortitudineState :=
    { counterBase with fortitudoEstVirtus := petrusViator = paulusViator }
  have hMut : OBJ_q123_a1_fortitudo_non_est_virtus M_c := by
    intro h; cases h
  exact ⟨M_c, hMut, fun hB => OBJ_q123_a1_fortitudo_non_est_virtus_refuted M_c hB hMut⟩

/-! ### Mutant 2: `OBJ_q123_a6_aggredi_praecipuus_quam_sustinere` -/

/-- `II-II.q123.a6` objection position: endurance is not the chief act of fortitude. -/
def OBJ_q123_a6_aggredi_praecipuus_quam_sustinere (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  ¬ M.sustinereEstPraecipuusActus

theorem OBJ_q123_a6_aggredi_praecipuus_quam_sustinere_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M →
      ¬ OBJ_q123_a6_aggredi_praecipuus_quam_sustinere M := by
  intro M hB hMut
  exact hMut hB.2.2.1.2.2.2.2.2.1

theorem OBJ_q123_a6_aggredi_praecipuus_quam_sustinere_counterfeit_sat :
    ∃ M_counter, OBJ_q123_a6_aggredi_praecipuus_quam_sustinere M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M_counter := by
  let M_c : II_II_Q123_Q127_DeFortitudineState :=
    { counterBase with sustinereEstPraecipuusActus := ActusFortitudinis.sustinere = ActusFortitudinis.aggredi }
  have hMut : OBJ_q123_a6_aggredi_praecipuus_quam_sustinere M_c := by
    intro h; cases h
  exact ⟨M_c, hMut, fun hB => OBJ_q123_a6_aggredi_praecipuus_quam_sustinere_refuted M_c hB hMut⟩

/-! ### Mutant 3: `OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter` -/

/-- `II-II.q123.a12` objection position: fortitude ranks equal to or above justice *simpliciter*. -/
def OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.ordoCardinalium .fortitudo ≤ M.ordoCardinalium .iustitia

theorem OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M →
      ¬ OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter M := by
  intro M hB hMut
  have hlt : M.ordoCardinalium .iustitia < M.ordoCardinalium .fortitudo := hB.2.1.2.2.2.1
  change M.ordoCardinalium .fortitudo ≤ M.ordoCardinalium .iustitia at hMut
  omega

theorem OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M_counter := by
  let flippedOrdo : CardinalVirtue → Nat
    | .prudentia   => 1
    | .fortitudo   => 2
    | .iustitia    => 3
    | .temperantia => 4
  let M_c : II_II_Q123_Q127_DeFortitudineState :=
    { counterBase with ordoCardinalium := flippedOrdo }
  have hMut : OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter M_c := by
    change 2 ≤ 3
    omega
  exact ⟨M_c, hMut, fun hB => OBJ_q123_a12_fortitudo_praestat_iustitiae_simpliciter_refuted M_c hB hMut⟩

/-! ### Mutant 4: `OBJ_q124_a4_martyrium_sine_morte` -/

/-- `II-II.q124.a4` objection position: actual death is not essential to martyrdom *simpliciter*. -/
def OBJ_q124_a4_martyrium_sine_morte (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  ¬ M.morsActualisDeRationeMartyrii

theorem OBJ_q124_a4_martyrium_sine_morte_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M →
      ¬ OBJ_q124_a4_martyrium_sine_morte M := by
  intro M hB hMut
  exact hMut hB.2.2.2.1.2.2.2.1

theorem OBJ_q124_a4_martyrium_sine_morte_counterfeit_sat :
    ∃ M_counter, OBJ_q124_a4_martyrium_sine_morte M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M_counter := by
  let M_c : II_II_Q123_Q127_DeFortitudineState :=
    { counterBase with morsActualisDeRationeMartyrii := StatusViae.inVia = StatusViae.comprehensorBeatus }
  have hMut : OBJ_q124_a4_martyrium_sine_morte M_c := by
    intro h; cases h
  exact ⟨M_c, hMut, fun hB => OBJ_q124_a4_martyrium_sine_morte_refuted M_c hB hMut⟩

/-! ### Mutant 5: `OBJ_q125_a4_timor_excusat_simpliciter` -/

/-- `II-II.q125.a4` objection position: fear excuses from sin *simpliciter*. -/
def OBJ_q125_a4_timor_excusat_simpliciter (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  ¬ M.timorNonExcusatSimpliciterDiminuitPeccatum

theorem OBJ_q125_a4_timor_excusat_simpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M →
      ¬ OBJ_q125_a4_timor_excusat_simpliciter M := by
  intro M hB hMut
  exact hMut hB.2.2.2.2.1.2.2.2

theorem OBJ_q125_a4_timor_excusat_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q125_a4_timor_excusat_simpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M_counter := by
  let M_c : II_II_Q123_Q127_DeFortitudineState :=
    { counterBase with timorNonExcusatSimpliciterDiminuitPeccatum := petrusViator.personId = paulusViator.personId }
  have hMut : OBJ_q125_a4_timor_excusat_simpliciter M_c := by
    intro h; cases h
  exact ⟨M_c, hMut, fun hB => OBJ_q125_a4_timor_excusat_simpliciter_refuted M_c hB hMut⟩

/-! ### Mutant 6: `MUT_medium_rei_pro_rationis` -/

/-- Historical/conceptual error confusing fortitude's rational mean with justice's real mean (`mediumRei`). -/
def MUT_medium_rei_pro_rationis (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.mediumFortitudinis = MediumVirtutis.mediumRei

theorem MUT_medium_rei_pro_rationis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M →
      ¬ MUT_medium_rei_pro_rationis M := by
  intro M hB hMut
  have hRat : M.mediumFortitudinis = MediumVirtutis.mediumRationis := hB.2.1.2.1
  change M.mediumFortitudinis = MediumVirtutis.mediumRei at hMut
  rw [hRat] at hMut
  exact MediumVirtutis.noConfusion hMut

theorem MUT_medium_rei_pro_rationis_counterfeit_sat :
    ∃ M_counter, MUT_medium_rei_pro_rationis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody M_counter := by
  let M_c : II_II_Q123_Q127_DeFortitudineState :=
    { counterBase with mediumFortitudinis := MediumVirtutis.mediumRei }
  have hMut : MUT_medium_rei_pro_rationis M_c := rfl
  exact ⟨M_c, hMut, fun hB => MUT_medium_rei_pro_rationis_refuted M_c hB hMut⟩

end FormalSumma.Mutants.II_II_Q123_Q127_DeFortitudineMutants
