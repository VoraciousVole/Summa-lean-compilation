import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q23_Q24_DeCaritate

/-!
@provenance st_id="II-II.q23.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "SpiritusSanctus", "Amicitia", "Univocum", "Infusio", "CapacitasNaturalis", "Intensio", "PeccatumMortale"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II, qq. 23-24 (De Caritate), grounded in Ω₀ (omega0Ontologia, omega0OrdoModalis) without importing the Model module, each dual-proven refuted by RespondeoBody and counterfeit-satisfiable."
-/

namespace FormalSumma.Mutants.II_II_Q23_Q24_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate
open FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate

/-- Neutral baseline state over `EntitasUniversi` grounded in `Ω₀`, `omega0Ontologia`,
    and `omega0OrdoModalis` without importing `II_II_Q23_Q24_DeCaritateModel`. -/
private def baseCounterState : II_II_Q23_Q24_DeCaritateState EntitasUniversi where
  ip          := defaultIP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  directRespondeo := canonDirectRespondeo
  disputatioEdge  := canonDisputatioEdge
  q24a12Articulus := ⟨"II-II.q24.a12"⟩
  q24a12Regestum  := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  q24a12Ledger    := disputatioMapQ24A12

  estCaritas        := fun c => c = .habitusQualitasInhaerens
  speciesAmoris     := fun _ => .amorAmicitiae
  habetNotamAmoris  := fun _ n => n ≠ .aequalitasNaturaeUnivoca
  estAmicitia := {
    simpliciter  := fun c => c = .habitusQualitasInhaerens
    secundumQuid := fun r c => c = .habitusQualitasInhaerens ∧ r = .communicatioBeatitudinisDivinae
  }
  analogiaAmicitiae := .analogiaAttributionis

  spiritusSanctus              := .deusActusPurus
  habetCaritatem               := fun x c => x = .homo petrusViator ∧ c = .habitusQualitasInhaerens
  estCreatumInAnima            := fun c => omega0Ontologia.habetPotentiamPass c
  inhaeretInAnima              := fun x c => x = .homo petrusViator ∧ c = .habitusQualitasInhaerens
  estHabitus                   := fun c => omega0Ontologia.inhaerentiaActualis c
  principiumIntrinsecumActus   := fun c => omega0Ontologia.inhaerentiaActualis c
  actusEstVoluntarius          := fun x c => x = .homo petrusViator ∧ c = .habitusQualitasInhaerens
  actusEstMeritorius           := fun x c => x = .homo petrusViator ∧ c = .habitusQualitasInhaerens
  motioSpiritusSanctiEffective := fun x c => x = .homo petrusViator ∧ c = .habitusQualitasInhaerens

  estVirtus                 := fun c => omega0Ontologia.inhaerentiaActualis c
  estHabitusOperativusBonus := fun c => omega0Ontologia.inhaerentiaActualis c
  regulaturRegulaSupremaDeo := fun c => c = .habitusQualitasInhaerens
  genusVirtutis             := fun _ => .theologica
  genusActusVirtutis        := fun _ => .actusHumanus
  obiectumProprium          := fun _ => .bonumDivinumBeatificum
  estVirtusSpecialis        := fun c => omega0Ontologia.inhaerentiaActualis c

  bonumDivinum               := ⟨"bonumDivinumBeatificum"⟩
  ratioFormalisAmandi        := fun _ => ⟨"bonumDivinumBeatificum"⟩
  ratioFormalisObiecti       := fun _ => ⟨"bonumDivinumBeatificum"⟩
  diligitDeumPropterSe       := fun c => c = .habitusQualitasInhaerens
  diligitProximumPropterDeum := fun c => c = .habitusQualitasInhaerens
  diligitObiectumPropterSe   := fun m => m = .deusIpse
  distinctioMaterialis := {
    idemRe           := fun _ _ => petrusViator.graceAndHabits.charity = true
    differensRatione := fun m1 m2 => m1 ≠ m2
  }

  fides                      := .albedoInhaerens
  spes                       := .panisSubstantia
  attingitDeumUtInIpsoSistat := fun c => c = .habitusQualitasInhaerens
  attigitDeumUtAccipiendo    := fun v => v = .albedoInhaerens
  permanetInPatria           := fun c => c = .habitusQualitasInhaerens
  excellentior               := fun c v => c = .habitusQualitasInhaerens ∧ v ≠ .habitusQualitasInhaerens

  possidetHabitum            := fun x c => x = .homo petrusViator ∧ c = .habitusQualitasInhaerens
  estVeraVirtus := {
    simpliciter  := fun c => c = .habitusQualitasInhaerens
    secundumQuid := fun _ c => c = .habitusQualitasInhaerens
  }
  ordinataAdBonumParticulare := fun v => v = .albedoInhaerens
  ordinataAdFinemMalum       := fun v => v = .panisSubstantia

  ordinatAdFinemUltimum    := fun c _ => c = .habitusQualitasInhaerens
  formaVirtutum := {
    simpliciter  := fun c => c = .habitusQualitasInhaerens
    secundumQuid := fun m c => c = .habitusQualitasInhaerens ∧ m = .formaExtrinsecaImperans
  }
  estMaterEtRadixVirtutum  := fun c => c = .habitusQualitasInhaerens
  conservatSpeciemPropriam := fun c _ => c = .habitusQualitasInhaerens

  subiectumPotentiae                  := fun _ => .voluntas
  estAppetitusIntellectivusBoniDivini := fun p => p = .voluntas
  causaHabitualis                     := fun _ => .infusioDivina
  superatProportionemNaturae          := fun c => c = .habitusQualitasInhaerens
  mensuraInfusionis                   := fun _ => .voluntasSpiritusSancti
  proportionalisCapacitati := {
    simpliciter  := fun _ => paulusViator.graceAndHabits.charity = true
    secundumQuid := fun r c =>
      c = .habitusQualitasInhaerens ∧ r = .dispositioMaterialisPerGratiamPraeparata
  }

  statusSubiecti               := fun _ => .inVia
  augeturSecundumStatum        := fun st => st = .inVia
  appropinquatSpiritualiterDeo := fun x => x = .homo petrusViator
  modusAugmenti                := fun _ => .intensioRadicationis
  augeturPerAdditionem := {
    simpliciter  := fun c => omega0Ontologia.materiaPrima c
    secundumQuid := fun r c =>
      c = .habitusQualitasInhaerens ∧ r = .secundumIntensionemEtRadicationem
  }

  estActusCaritatis           := fun a => a = .habitusQualitasInhaerens ∨ a = .albedoInhaerens
  estActusFervidusVelAequalis := fun a => a = .habitusQualitasInhaerens
  estActusRemissus            := fun a => a = .albedoInhaerens
  augetActualiterStatim       := fun a => a = .habitusQualitasInhaerens
  disponitAdAugmentum         := fun a => a = .habitusQualitasInhaerens ∨ a = .albedoInhaerens
  mereturAugmentumDeCondigno  := fun a => a = .habitusQualitasInhaerens ∨ a = .albedoInhaerens

  habetTerminumAugmenti     := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  estActuInfinitaInCreatura := fun c => omega0Ontologia.esseIdemCumEssentia c
  estGradusFinitusInVia     := fun g => g = .albedoInhaerens
  intensior                 := fun g2 g1 => g2 = .habitusQualitasInhaerens ∧ g1 = .albedoInhaerens

  perfectioPossibilis := fun st m =>
    st = .inVia ∧ (m = .exclusioContrarii ∨ m = .exclusioImpedimenti)
  gradusViatoris := fun _ => some .proficientes
  studiumGradus  := studiumProGradu

  minuiturPerCausam := fun _ m => m = .perAccidens
  minuiturQualificata := {
    simpliciter  := fun c => omega0Ontologia.materiaPrima c
    secundumQuid := fun r _ => r = .dispositivePerVenialeVelCessationem
  }
  venialeMinuitHabitualiter := fun _ => paulusViator.graceAndHabits.charity = true
  amittiturExCausaExclusa   := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  videtEssentiamDivinam     := fun x => x = .homo christusComprehensorHumanitas
  liberumArbitriumMutabile  := fun x => x = .homo petrusViator
  potestAmittiInStatu       := fun st => st = .inVia

  estHabitusAcquisitus           := fun h => h = .albedoInhaerens
  habitusAcquisitusResistitUni   := fun h => h = .albedoInhaerens
  relatioPeccatiAdLegem          := fun p => match p with | .mortale => .contraLegem | .veniale => .praeterLegem
  contrariumCaritati             := fun p => p = .mortale
  unusActusTollitTotaliter       := fun p => p = .mortale
  requiritPluresActusAdTollendum := fun _ => paulusViator.graceAndHabits.charity = true

/-! ### Mutant 1: Peter Lombard's Uncreated Charity (`ST II-II, q. 23, a. 2`) -/

/-- Historical counter-position (Peter Lombard, *Sent.* I, d. 17) identifying charity
    with the uncreated Holy Spirit (`c = spiritusSanctus`, `gradus = actusPurusDeus`). -/
def MUT_LOMBARD_UNCREATED_CHARITY {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  ∃ x c, M.habetCaritatem x c ∧ c = M.spiritusSanctus ∧ M.ontologia.gradus c = .actusPurusDeus

theorem MUT_LOMBARD_UNCREATED_CHARITY_refuted {U : Type} :
    ∀ (M : II_II_Q23_Q24_DeCaritateState U), RespondeoBody M → ¬ MUT_LOMBARD_UNCREATED_CHARITY M := by
  intro M hB ⟨x, c, hxc, hEq, _⟩
  exact ((thm_II_II_q23_a2 M hB).2.2.1 x c hxc).1 hEq

theorem MUT_LOMBARD_UNCREATED_CHARITY_counterfeit_sat :
    ∃ (M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi),
      MUT_LOMBARD_UNCREATED_CHARITY M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi :=
    { baseCounterState with
      habetCaritatem := fun x c => x = .homo petrusViator ∧ c = .deusActusPurus }
  have hM : MUT_LOMBARD_UNCREATED_CHARITY M_counter :=
    ⟨.homo petrusViator, .deusActusPurus, ⟨rfl, rfl⟩, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => MUT_LOMBARD_UNCREATED_CHARITY_refuted M_counter hB hM⟩

/-! ### Mutant 2: Univocal Friendship Requiring Equality of Nature (`ST II-II, q. 23, a. 1, obj. 1`) -/

def OBJ_Q23A1_UNIVOCAL_FRIENDSHIP {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  M.analogiaAmicitiae = .univocum ∧
  ∃ c, M.estCaritas c ∧ M.habetNotamAmoris c .aequalitasNaturaeUnivoca

theorem OBJ_Q23A1_UNIVOCAL_FRIENDSHIP_refuted {U : Type} :
    ∀ (M : II_II_Q23_Q24_DeCaritateState U), RespondeoBody M → ¬ OBJ_Q23A1_UNIVOCAL_FRIENDSHIP M := by
  intro M hB ⟨hUniv, _⟩
  exact (thm_II_II_q23_a1 M hB).2.1 hUniv

theorem OBJ_Q23A1_UNIVOCAL_FRIENDSHIP_counterfeit_sat :
    ∃ (M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi),
      OBJ_Q23A1_UNIVOCAL_FRIENDSHIP M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi :=
    { baseCounterState with
      analogiaAmicitiae := .univocum
      habetNotamAmoris := fun _ _ => petrusViator.graceAndHabits.charity = true }
  have hM : OBJ_Q23A1_UNIVOCAL_FRIENDSHIP M_counter :=
    ⟨rfl, .habitusQualitasInhaerens, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_Q23A1_UNIVOCAL_FRIENDSHIP_refuted M_counter hB hM⟩

/-! ### Mutant 3: Pelagian Acquired Charity (`ST II-II, q. 24, a. 2`) -/

def MUT_PELAGIAN_ACQUIRED_CHARITY {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  (∃ c, M.estCaritas c) ∧ ∀ c, M.estCaritas c → M.causaHabitualis c = .acquisitioPerActus

theorem MUT_PELAGIAN_ACQUIRED_CHARITY_refuted {U : Type} :
    ∀ (M : II_II_Q23_Q24_DeCaritateState U), RespondeoBody M → ¬ MUT_PELAGIAN_ACQUIRED_CHARITY M := by
  intro M hB ⟨⟨c, hc⟩, hAcq⟩
  exact ((thm_II_II_q24_a2 M hB).1 c hc).2.2.1 (hAcq c hc)

theorem MUT_PELAGIAN_ACQUIRED_CHARITY_counterfeit_sat :
    ∃ (M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi),
      MUT_PELAGIAN_ACQUIRED_CHARITY M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi :=
    { baseCounterState with causaHabitualis := fun _ => .acquisitioPerActus }
  have hM : MUT_PELAGIAN_ACQUIRED_CHARITY M_counter :=
    ⟨⟨.habitusQualitasInhaerens, rfl⟩, fun _ _ => rfl⟩
  exact ⟨M_counter, hM, fun hB => MUT_PELAGIAN_ACQUIRED_CHARITY_refuted M_counter hB hM⟩

/-! ### Mutant 4: Remiss Act Immediately Increases Charity (`ST II-II, q. 24, a. 6, obj. 1`) -/

def OBJ_Q24A6_REMISS_ACT_INCREASES_STATIM {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  ∀ a, M.estActusCaritatis a → M.estActusRemissus a → M.augetActualiterStatim a

theorem OBJ_Q24A6_REMISS_ACT_INCREASES_STATIM_refuted {U : Type} :
    ∀ (M : II_II_Q23_Q24_DeCaritateState U), RespondeoBody M → ¬ OBJ_Q24A6_REMISS_ACT_INCREASES_STATIM M := by
  intro M hB hM
  rcases (thm_II_II_q24_a6 M hB).2.1 with ⟨ar, hAr, hRem, hNotAug⟩
  exact hNotAug (hM ar hAr hRem)

theorem OBJ_Q24A6_REMISS_ACT_INCREASES_STATIM_counterfeit_sat :
    ∃ (M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi),
      OBJ_Q24A6_REMISS_ACT_INCREASES_STATIM M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi :=
    { baseCounterState with
      augetActualiterStatim := fun a => a = .habitusQualitasInhaerens ∨ a = .albedoInhaerens }
  have hM : OBJ_Q24A6_REMISS_ACT_INCREASES_STATIM M_counter :=
    fun _ _ hRem => Or.inr hRem
  exact ⟨M_counter, hM, fun hB => OBJ_Q24A6_REMISS_ACT_INCREASES_STATIM_refuted M_counter hB hM⟩

/-! ### Mutant 5: Terminal Wayfarer Ceiling on Charity (`ST II-II, q. 24, a. 7, obj. 1-3`) -/

def OBJ_Q24A7_FIXED_TERMINUS_SUBIECTI {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  M.habetTerminumAugmenti .exParteSubiecti

theorem OBJ_Q24A7_FIXED_TERMINUS_SUBIECTI_refuted {U : Type} :
    ∀ (M : II_II_Q23_Q24_DeCaritateState U), RespondeoBody M → ¬ OBJ_Q24A7_FIXED_TERMINUS_SUBIECTI M := by
  intro M hB hM
  exact (thm_II_II_q24_a7 M hB).2.2.1 hM

theorem OBJ_Q24A7_FIXED_TERMINUS_SUBIECTI_counterfeit_sat :
    ∃ (M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi),
      OBJ_Q24A7_FIXED_TERMINUS_SUBIECTI M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi :=
    { baseCounterState with habetTerminumAugmenti := fun t => t = .exParteSubiecti }
  have hM : OBJ_Q24A7_FIXED_TERMINUS_SUBIECTI M_counter := rfl
  exact ⟨M_counter, hM, fun hB => OBJ_Q24A7_FIXED_TERMINUS_SUBIECTI_refuted M_counter hB hM⟩

/-! ### Mutant 6: Multiple Mortal Sins Required & Spurious Bijective `q24.a12` Reply (`ST II-II, q. 24, a. 12`) -/

def OBJ_Q24A12_MULTIPLE_MORTAL_SINS_AND_BIJECTIVE {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  ¬ M.unusActusTollitTotaliter .mortale ∧
  M.requiritPluresActusAdTollendum .mortale ∧
  M.disputatioEdge .q24_a12 3 3 = some .refutedPremise

theorem OBJ_Q24A12_MULTIPLE_MORTAL_SINS_AND_BIJECTIVE_refuted {U : Type} :
    ∀ (M : II_II_Q23_Q24_DeCaritateState U), RespondeoBody M →
      ¬ OBJ_Q24A12_MULTIPLE_MORTAL_SINS_AND_BIJECTIVE M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q24_a12 M hB).2.2.2.2.1

theorem OBJ_Q24A12_MULTIPLE_MORTAL_SINS_AND_BIJECTIVE_counterfeit_sat :
    ∃ (M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi),
      OBJ_Q24A12_MULTIPLE_MORTAL_SINS_AND_BIJECTIVE M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q23_Q24_DeCaritateState EntitasUniversi :=
    { baseCounterState with
      unusActusTollitTotaliter := fun _ => (stepActus petrusViator false true).graceAndHabits.charity = true
      requiritPluresActusAdTollendum := fun p => p = .mortale
      disputatioEdge := fun a r o =>
        if a == .q24_a12 && r == 3 && o == 3 then some .refutedPremise else canonDisputatioEdge a r o }
  have hM : OBJ_Q24A12_MULTIPLE_MORTAL_SINS_AND_BIJECTIVE M_counter :=
    ⟨fun h => Bool.noConfusion h, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_Q24A12_MULTIPLE_MORTAL_SINS_AND_BIJECTIVE_refuted M_counter hB hM⟩

end FormalSumma.Mutants.II_II_Q23_Q24_DeCaritateMutants
