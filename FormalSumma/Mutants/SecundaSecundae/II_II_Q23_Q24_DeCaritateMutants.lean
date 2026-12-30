import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q23_Q24_DeCaritate

/-!
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "SpiritusSanctus", "Amicitia", "Univocum", "Infusio", "CapacitasNaturalis", "Intensio", "PeccatumMortale"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II, qq. 23-24 (De Caritate), each proven refuted by RespondeoBody and counterfeit-satisfiable by an explicit state record without importing the Model file."
-/

namespace FormalSumma.Mutants.II_II_Q23_Q24_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate
open FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate

/-- Neutral baseline state grounded in `Ω₀` / `petrusViator` / `paulusViator` / `omega0Ontologia`
    from which individual doctrinal fields are flipped to construct counterfeit-satisfiable mutants. -/
def baseCounterState : II_II_Q23_Q24_DeCaritateState where
  ip := defaultIP
  caritasSpeciesAmoris := .amorAmicitiae
  habetBenevolentiam := petrusViator.graceAndHabits.charity = true
  habetRedamationem := petrusViator.graceAndHabits.sanctifyingGrace = true
  fundaturInCommunicationeBeatitudinis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  estAmicitiaSimpliciter := petrusViator.graceAndHabits.charity = true
  estAmicitiaSecundumQuid := fun r => r = .communicatioBeatitudinisDivinae
  analogiaAmicitiae := AnalogiaEntis.analogiaAttributionis
  requiritAequalitatemNaturae := petrusViator = paulusViator
  gradusSpiritusSancti := omega0Ontologia.gradus .deusActusPurus
  gradusCaritatis := omega0Ontologia.gradus .albedoInhaerens
  caritasEstAliquidCreatumInAnima := omega0Ontologia.habetPotentiamPass .albedoInhaerens
  caritasDistinctaASpirituSancto :=
    omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus .deusActusPurus
  caritasHabitusInhaerens :=
    omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens
  caritasAptitudoAdSubiectum := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  caritasInhaerentiaActualis := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  actusEstVoluntarius := petrusViator.statusViae = StatusViae.inVia
  actusEstMeritorius := petrusViator.graceAndHabits.sanctifyingGrace = true
  motioSpiritusSanctiEffective := (stepGratia paulusViator).graceAndHabits.charity = true
  principiumIntrinsecumActus := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  estHabitusOperativusBonus := petrusViator.graceAndHabits.infusedVirtues = true
  regulaturRegulaDebita := petrusViator.graceAndHabits.synderesis = true
  regulaSupremaEstDeus := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  attingitIpsumDeum := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  estVirtus := petrusViator.graceAndHabits.infusedVirtues = true
  genusVirtutisCaritatis := .theologica
  actusCaritatisGenus := GenusActus.actusHumanus
  obiectumPropriumCaritatis := .bonumDivinumBeatificum
  habetPropriamRationemBoni := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  estVirtusSpecialis := petrusViator.graceAndHabits.acquiredJustice = true
  caritasDistinctaAFideEtSpe := GenusVirtutis.theologica ≠ GenusVirtutis.intellectualis
  fidesEtSpesSuntTheologicae := petrusViator.graceAndHabits.infusedVirtues = true
  estVirtusUna := petrusViator.graceAndHabits.charity = true
  diligitDeumPropterSe := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  diligitProximumPropterDeum := petrusViator ≠ paulusViator
  ratioFormalisProObiecto := fun _ => ⟨"bonumDivinumBeatificum"⟩
  ratioFormalisCaritatis := ⟨"bonumDivinumBeatificum"⟩
  idemReInRationeFormali := (⟨"bonumDivinumBeatificum"⟩ : Ratio) = ⟨"bonumDivinumBeatificum"⟩
  differensRationeInObiectoMateriali :=
    ObiectumMaterialeCaritatis.deusIpse ≠ ObiectumMaterialeCaritatis.proximus
  attingitDeumSecundumSeEtSistat := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  caritasPermanetInPatria :=
    (stepMors petrusViator .comprehensorBeatus).graceAndHabits.charity = true
  fidesEtSpesUtAccipiendo := petrusViator.statusViae = StatusViae.inVia
  fidesEtSpesPermanetInPatria :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.inVia
  caritasExcellentiorFideEtSpe := petrusViator.graceAndHabits.charity = true
  caritasExcellentiorAliisVirtutibus := petrusViator.graceAndHabits.acquiredJustice = true
  veraVirtusSimpliciterRequiritCaritatem := paulusViator.graceAndHabits.charity = false
  veraVirtusAdFinemUltimumRequiritCaritatem := paulusViator.graceAndHabits.sanctifyingGrace = false
  veraVirtusSecundumQuidSineCaritate := paulusViator.graceAndHabits.synderesis = true
  veraVirtusSecundumQuidBonumParticulare :=
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  ordinataAdFinemMalumExcluditVeramVirtutem :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  ordinatActusAdFinemUltimum := petrusViator.graceAndHabits.charity = true
  estFormaVirtutumSimpliciter := petrusViator.graceAndHabits.infusedVirtues = true
  estFormaVirtutumModus := fun m => m = .formaExtrinsecaImperans
  estMaterEtRadixVirtutum := petrusViator.graceAndHabits.sanctifyingGrace = true
  conservatSpeciemPropriamAliarum :=
    (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true
  obiectumEstBonumDivinumIntelligibile := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  voluntasEstAppetitusIntellectivus := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  subiectumCaritatis := .voluntas
  superatProportionemNaturae :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  causaHabitualisCaritatis := .infusioDivina
  causaturExNaturalibus := paulusViator.graceAndHabits.charity = true
  causaturPerActusAcquisita := (stepActus paulusViator true false).graceAndHabits.charity = true
  mensuraInfusionisCaritatis := .voluntasSpiritusSancti
  proportionalisCapacitatiSimpliciter := paulusViator.graceAndHabits.charity = true
  proportionalisCapacitatiSecundumQuid := fun r => r = .dispositioMaterialisPerGratiamPraeparata
  statusViatoris := petrusViator.statusViae
  statusBeati := (stepMors petrusViator .comprehensorBeatus).statusViae
  augeturInViaPossibile := petrusViator.statusViae = StatusViae.inVia
  appropinquatSpiritualiterAdDeum := petrusViator.graceAndHabits.charity = true
  augeturInViaNecessariumAbsolute := petrusViator = paulusViator
  augeturInPatriaPossibile :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.inVia
  modusAugmentiCaritatis := .intensioRadicationis
  augeturPerAdditionemSimpliciter := omega0Ontologia.materiaPrima .albedoInhaerens
  augeturPerAdditionemSecundumQuid := fun r => r = .secundumIntensionemEtRadicationem
  omnisActusDisponitAdAugmentum :=
    (stepActus petrusViator true false).graceAndHabits.charity = true
  omnisActusMereturAugmentumDeCondigno :=
    (stepActus petrusViator true false).graceAndHabits.sanctifyingGrace = true
  actusFervidusVelAequalisAugetActualiter :=
    (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true
  actusRemissusAugetStatim := (stepActus paulusViator false false).graceAndHabits.charity = true
  fervorExcluditRemissionem :=
    petrusViator.graceAndHabits.charity ≠ paulusViator.graceAndHabits.charity
  habetTerminumAugmenti := fun _ => petrusViator = paulusViator
  potestEsseActuInfinitaInCreatura := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  admittitGradumSuperioremFinitumInVia := fun n => ∃ m : Nat, n < m
  omnisGradusInViaEstFinitus := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  perfectioPossibilisInCreatura := fun m => m ≠ .quantumDiligibilis
  perfectioPossibilisInVia := fun m =>
    m = .exclusioContrarii ∨ m = .exclusioImpedimenti
  comprehensorHabetSemperActu :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.comprehensorBeatus
  divisioTresGradusConveniens := Ω₀.agents.length > 1
  divisioTresGradusNecessariaAbsolute := petrusViator.personId = paulusViator.personId
  studiumDefinitumProGradu := fun g => studiumProGradu g = studiumProGradu g
  omnisViatorCumCaritateInAliquoGradu :=
    ∀ a ∈ Ω₀.agents, a.graceAndHabits.charity = true → a.statusViae = StatusViae.inVia
  minuiturModusPossibilis := fun c => c = CausalitasModus.perAccidens
  minuiturPerSeSimpliciter := omega0Ontologia.materiaPrima .albedoInhaerens
  minuiturSecundumQuid := fun r => r = .dispositivePerVenialeVelCessationem
  venialeMinuitHabitualiter := (stepActus petrusViator false false).graceAndHabits.charity = false
  venialeRelatioAdLegem := .praeterLegem
  cessatioVelVenialeDisponitInVia := petrusViator.statusViae = StatusViae.inVia
  amittiturExParteSpiritusSancti := omega0Ontologia.habetPotentiamPass .deusActusPurus
  deusSubtrahitSineCulpa := (stepActus petrusViator false false).graceAndHabits.charity = false
  amittiturExParteNaturaeCaritatis := omega0Ontologia.esseIdemCumEssentia .albedoInhaerens
  comprehensorVidetEssentiamDivinam :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.comprehensorBeatus
  amittiturInPatriaPossibile :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.inVia
  viatorHabetLiberumArbitriumMutabile :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  viatorVidetEssentiamDivinam := petrusViator.statusViae = StatusViae.comprehensorBeatus
  amittiturInViaPossibile :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  peccatumMortaleRelatioAdLegem := .contraLegem
  peccatumMortaleContrariumCaritati :=
    (stepActus petrusViator false true).graceAndHabits.charity ≠ petrusViator.graceAndHabits.charity
  peccatumMortaleDistinctumAVeniali := RelatioAdLegem.contraLegem ≠ RelatioAdLegem.praeterLegem
  unumPeccatumMortaleTollitCaritatemTotaliter :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  requiritPluraPeccataMortalia :=
    (stepActus petrusViator false true).graceAndHabits.charity = true
  peccatumVenialeContrariumCaritati :=
    (stepActus petrusViator false false).graceAndHabits.charity ≠ petrusViator.graceAndHabits.charity
  peccatumVenialeTollitCaritatem :=
    (stepActus petrusViator false false).graceAndHabits.charity = false
  habitusAcquisitusResistitUniContrario :=
    (stepActus petrusViator false true).graceAndHabits.acquiredJustice = true
  q24a12SedContra := Ω₀.eucharistia = true
  q24a12Articulus := ⟨"II-II.q24.a12"⟩
  q24a12Regestum := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  q24a12Ledger := disputatioMapQ24A12

/-! ### Mutant 1: Peter Lombard's Uncreated Charity (`ST II-II, q. 23, a. 2`) -/

/-- Historical counter-position (Peter Lombard, *Sent.* I, d. 17) identifying charity
    solely with the uncreated Holy Spirit (`actusPurusDeus`) rather than a created
    inherent accidental habit. -/
def MUT_LOMBARD_UNCREATED_CHARITY (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  M.gradusCaritatis = GradusEntis.actusPurusDeus ∧
  ¬ M.caritasEstAliquidCreatumInAnima ∧
  ¬ M.caritasDistinctaASpirituSancto

theorem MUT_LOMBARD_UNCREATED_CHARITY_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M →
      ¬ MUT_LOMBARD_UNCREATED_CHARITY M := by
  intro M hB hM
  exact hM.2.1 hB.2.2.1.2.2.1

theorem MUT_LOMBARD_UNCREATED_CHARITY_counterfeit_sat :
    ∃ M_counter, MUT_LOMBARD_UNCREATED_CHARITY M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
      gradusCaritatis := GradusEntis.actusPurusDeus
      caritasEstAliquidCreatumInAnima :=
        omega0Ontologia.habetPotentiamPass .deusActusPurus
      caritasDistinctaASpirituSancto :=
        omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .deusActusPurus }, ?_, ?_⟩
  · exact ⟨rfl, by simp [omega0Ontologia], by simp⟩
  · intro hB
    exact (by simp [omega0Ontologia] : ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus)
      hB.2.2.1.2.2.1

/-! ### Mutant 2: Univocal Friendship Requiring Equality of Nature (`ST II-II, q. 23, a. 1, obj. 1`) -/

/-- Objection mutant asserting that friendship requires univocal predication and
    equality of nature between man and God. -/
def OBJ_Q23A1_UNIVOCAL_FRIENDSHIP (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  M.analogiaAmicitiae = AnalogiaEntis.univocum ∧
  M.requiritAequalitatemNaturae

theorem OBJ_Q23A1_UNIVOCAL_FRIENDSHIP_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q23A1_UNIVOCAL_FRIENDSHIP M := by
  intro M hB hM
  exact hB.2.1.2.2.2.2.2.2.2.2.2 hM.2

theorem OBJ_Q23A1_UNIVOCAL_FRIENDSHIP_counterfeit_sat :
    ∃ M_counter, OBJ_Q23A1_UNIVOCAL_FRIENDSHIP M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
      analogiaAmicitiae := AnalogiaEntis.univocum
      requiritAequalitatemNaturae := petrusViator.personId = petrusViator.personId }, ?_, ?_⟩
  · exact ⟨rfl, rfl⟩
  · intro hB
    exact hB.2.1.2.2.2.2.2.2.2.2.2 rfl

/-! ### Mutant 3: Pelagian Acquired Charity (`ST II-II, q. 24, a. 2`) -/

/-- Historical counter-position claiming charity is acquired through repeated human acts
    and natural principles rather than infused solely by God. -/
def MUT_PELAGIAN_ACQUIRED_CHARITY (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  M.causaHabitualisCaritatis = .acquisitioPerActus ∧
  M.causaturExNaturalibus ∧
  M.causaturPerActusAcquisita

theorem MUT_PELAGIAN_ACQUIRED_CHARITY_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M →
      ¬ MUT_PELAGIAN_ACQUIRED_CHARITY M := by
  intro M hB hM
  exact hB.2.2.2.2.2.2.2.2.2.2.1.2.2.1 hM.2.1

theorem MUT_PELAGIAN_ACQUIRED_CHARITY_counterfeit_sat :
    ∃ M_counter, MUT_PELAGIAN_ACQUIRED_CHARITY M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
      causaHabitualisCaritatis := .acquisitioPerActus
      causaturExNaturalibus := petrusViator.graceAndHabits.acquiredJustice = true
      causaturPerActusAcquisita :=
        (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true }, ?_, ?_⟩
  · exact ⟨rfl, rfl, rfl⟩
  · intro hB
    exact hB.2.2.2.2.2.2.2.2.2.2.1.2.2.1 rfl

/-! ### Mutant 4: Natural Capacity as Causal Measure of Infusion (`ST II-II, q. 24, a. 3, obj. 3`) -/

/-- Objection mutant asserting that infused charity is measured simpliciter by natural
    capacity as its causal measure. -/
def OBJ_Q24A3_NATURAL_CAPACITY_MEASURE (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  M.mensuraInfusionisCaritatis = .capacitasNaturalis ∧
  M.proportionalisCapacitatiSimpliciter ∧
  M.proportionalisCapacitatiSecundumQuid .mensuraCausalisSimpliciter

theorem OBJ_Q24A3_NATURAL_CAPACITY_MEASURE_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q24A3_NATURAL_CAPACITY_MEASURE M := by
  intro M hB hM
  exact hB.2.2.2.2.2.2.2.2.2.2.2.1.2.1 hM.2.1

theorem OBJ_Q24A3_NATURAL_CAPACITY_MEASURE_counterfeit_sat :
    ∃ M_counter, OBJ_Q24A3_NATURAL_CAPACITY_MEASURE M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
      mensuraInfusionisCaritatis := .capacitasNaturalis
      proportionalisCapacitatiSimpliciter := petrusViator.graceAndHabits.synderesis = true
      proportionalisCapacitatiSecundumQuid := fun r => r = .mensuraCausalisSimpliciter }, ?_, ?_⟩
  · exact ⟨rfl, rfl, rfl⟩
  · intro hB
    exact hB.2.2.2.2.2.2.2.2.2.2.2.1.2.1 rfl

/-! ### Mutant 5: Extensive Part-to-Part Addition (`ST II-II, q. 24, a. 5, obj. 1`) -/

/-- Objection mutant claiming charity increases simpliciter by extensive addition of parts
    rather than qualitative intension and radication. -/
def OBJ_Q24A5_EXTENSIVE_ADDITION (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  M.modusAugmentiCaritatis = .additioExtensivaPartium ∧
  M.augeturPerAdditionemSimpliciter ∧
  M.augeturPerAdditionemSecundumQuid .additioPropriaPartium

theorem OBJ_Q24A5_EXTENSIVE_ADDITION_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q24A5_EXTENSIVE_ADDITION M := by
  intro M hB hM
  exact hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1.2.1 hM.2.1

theorem OBJ_Q24A5_EXTENSIVE_ADDITION_counterfeit_sat :
    ∃ M_counter, OBJ_Q24A5_EXTENSIVE_ADDITION M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
      modusAugmentiCaritatis := .additioExtensivaPartium
      augeturPerAdditionemSimpliciter := omega0Ontologia.materiaPrima (.homo petrusViator)
      augeturPerAdditionemSecundumQuid := fun r => r = .additioPropriaPartium }, ?_, ?_⟩
  · exact ⟨rfl, by simp [omega0Ontologia], rfl⟩
  · intro hB
    exact hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1.2.1 (by simp [omega0Ontologia])

/-! ### Mutant 6: Multiple Mortal Sins Required to Lose Charity (`ST II-II, q. 24, a. 12, obj. 2 & 4`) -/

/-- Objection mutant claiming one mortal sin leaves charity intact and that multiple
    mortal acts are required to expel it, assimilating infused charity to acquired habits. -/
def OBJ_Q24A12_MULTIPLE_MORTAL_SINS (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  ¬ M.unumPeccatumMortaleTollitCaritatemTotaliter ∧
  M.requiritPluraPeccataMortalia

theorem OBJ_Q24A12_MULTIPLE_MORTAL_SINS_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q24A12_MULTIPLE_MORTAL_SINS M := by
  intro M hB hM
  exact hM.1 hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

theorem OBJ_Q24A12_MULTIPLE_MORTAL_SINS_counterfeit_sat :
    ∃ M_counter, OBJ_Q24A12_MULTIPLE_MORTAL_SINS M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
      unumPeccatumMortaleTollitCaritatemTotaliter :=
        (stepActus petrusViator false true).graceAndHabits.charity = true
      requiritPluraPeccataMortalia :=
        (stepActus petrusViator false true).graceAndHabits.acquiredJustice = true }, ?_, ?_⟩
  · exact ⟨by simp [stepActus, petrusViator], rfl⟩
  · intro hB
    exact (by simp [stepActus, petrusViator] :
        (stepActus petrusViator false true).graceAndHabits.charity ≠ true)
      hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

end FormalSumma.Mutants.II_II_Q23_Q24_DeCaritateMutants
