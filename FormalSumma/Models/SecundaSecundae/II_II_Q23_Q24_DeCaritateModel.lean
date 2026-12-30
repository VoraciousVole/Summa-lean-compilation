import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q23_Q24_DeCaritate

/-!
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorAmicitiae", "AliquidCreatum", "HabitusInhaerens", "VirtusTheologica", "FormaVirtutum", "Voluntas", "Infusio", "Intensio", "StatusViae", "ComprehensorBeatus", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Canonical model instantiation verifying satisfiability of ST II-II, qq. 23-24 (De Caritate) within the orthogonal Thomistic product-state universe Ω₀, with distinct rational agents petrusViator and paulusViator and full omega0Ontologia grounding."
-/

namespace FormalSumma.Models.II_II_Q23_Q24_DeCaritateModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate
open FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate

/-- Canonical witness universe fixed to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity pinning `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Domain non-triviality witness showing `|D| > 1` in `Ω₀`: `petrusViator` and `paulusViator`
are distinct rational agents belonging to `witnessUniverse.agents`, separated by `personId`
and charity state, alongside distinct ontological grades in `omega0Ontologia`.
-/
theorem non_trivial_witness_distinct_agents :
    petrusViator ≠ paulusViator ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .albedoInhaerens := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]
  · decide
  · decide

/--
@non_trivial_witness
Concrete `II_II_Q23_Q24_DeCaritateState` grounded directly in `Ω₀`, `petrusViator`,
`paulusViator`, `omega0Ontologia`, the state transitions `stepGratia`, `stepActus`,
`stepMors`, and the Kernel-grounded bridge premises `defaultIP`.
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.II_II_Q23_Q24_DeCaritateState where
  ip := defaultIP
  -- q23.a1: Charity as analogical friendship
  caritasSpeciesAmoris := .amorAmicitiae
  habetBenevolentiam := petrusViator.graceAndHabits.charity = true ∧ petrusViator ∈ Ω₀.agents
  habetRedamationem :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  fundaturInCommunicationeBeatitudinis :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    petrusViator.graceAndHabits.charity = true
  estAmicitiaSimpliciter :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  estAmicitiaSecundumQuid := fun r =>
    match r with
    | .communicatioBeatitudinisDivinae => petrusViator.graceAndHabits.charity = true
    | .conversatioSensibilis => omega0Ontologia.materiaPrima .deusActusPurus
    | .aequalitasNaturae =>
        omega0Ontologia.gradus .deusActusPurus = omega0Ontologia.gradus (.homo petrusViator)
  analogiaAmicitiae := AnalogiaEntis.analogiaAttributionis
  requiritAequalitatemNaturae :=
    omega0Ontologia.gradus .deusActusPurus = omega0Ontologia.gradus (.homo petrusViator)
  -- q23.a2: Charity as created inherent habit
  gradusSpiritusSancti := omega0Ontologia.gradus .deusActusPurus
  gradusCaritatis := omega0Ontologia.gradus .albedoInhaerens
  caritasEstAliquidCreatumInAnima :=
    omega0Ontologia.habetPotentiamPass .albedoInhaerens ∧
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  caritasDistinctaASpirituSancto :=
    omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus .deusActusPurus
  caritasHabitusInhaerens :=
    omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens
  caritasAptitudoAdSubiectum := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  caritasInhaerentiaActualis := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  actusEstVoluntarius :=
    petrusViator.statusViae = StatusViae.inVia ∧
    petrusViator.graceAndHabits.charity = true
  actusEstMeritorius :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.charity = true
  motioSpiritusSanctiEffective := (stepGratia paulusViator).graceAndHabits.charity = true
  principiumIntrinsecumActus :=
    omega0Ontologia.inhaerentiaActualis .albedoInhaerens ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  -- q23.a3: Charity as theological virtue
  estHabitusOperativusBonus :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  regulaturRegulaDebita :=
    petrusViator.graceAndHabits.synderesis = true ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  regulaSupremaEstDeus := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  attingitIpsumDeum :=
    petrusViator.graceAndHabits.charity = true ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  estVirtus :=
    petrusViator.graceAndHabits.infusedVirtues = true ∧
    petrusViator.graceAndHabits.charity = true
  genusVirtutisCaritatis := .theologica
  actusCaritatisGenus := GenusActus.actusHumanus
  -- q23.a4: Charity as special virtue
  obiectumPropriumCaritatis := .bonumDivinumBeatificum
  habetPropriamRationemBoni :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  estVirtusSpecialis :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  caritasDistinctaAFideEtSpe :=
    petrusViator.graceAndHabits.charity = true ∧
    GenusVirtutis.theologica ≠ GenusVirtutis.intellectualis
  fidesEtSpesSuntTheologicae :=
    petrusViator.graceAndHabits.infusedVirtues = true ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  -- q23.a5: Charity as one single virtue
  estVirtusUna := petrusViator.graceAndHabits.charity = true ∧ paulusViator ∈ Ω₀.agents
  diligitDeumPropterSe :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    petrusViator.graceAndHabits.charity = true
  diligitProximumPropterDeum :=
    petrusViator ≠ paulusViator ∧ petrusViator.graceAndHabits.charity = true
  ratioFormalisProObiecto := fun _ => ⟨"bonumDivinumBeatificum"⟩
  ratioFormalisCaritatis := ⟨"bonumDivinumBeatificum"⟩
  idemReInRationeFormali := (⟨"bonumDivinumBeatificum"⟩ : Ratio) = ⟨"bonumDivinumBeatificum"⟩
  differensRationeInObiectoMateriali :=
    ObiectumMaterialeCaritatis.deusIpse ≠ ObiectumMaterialeCaritatis.proximus
  -- q23.a6: Charity as most excellent virtue
  attingitDeumSecundumSeEtSistat :=
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus ∧
    petrusViator.graceAndHabits.charity = true
  caritasPermanetInPatria :=
    (stepMors petrusViator .comprehensorBeatus).graceAndHabits.charity = true
  fidesEtSpesUtAccipiendo :=
    petrusViator.statusViae = StatusViae.inVia ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  fidesEtSpesPermanetInPatria :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.inVia
  caritasExcellentiorFideEtSpe :=
    petrusViator.graceAndHabits.charity = true ∧
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.comprehensorBeatus
  caritasExcellentiorAliisVirtutibus :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  -- q23.a7: True virtue with vs. without charity
  veraVirtusSimpliciterRequiritCaritatem :=
    petrusViator.graceAndHabits.charity = true ∧ paulusViator.graceAndHabits.charity = false
  veraVirtusAdFinemUltimumRequiritCaritatem :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    paulusViator.graceAndHabits.sanctifyingGrace = false
  veraVirtusSecundumQuidSineCaritate :=
    paulusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.charity = false
  veraVirtusSecundumQuidBonumParticulare :=
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true ∧
    (stepActus paulusViator true false).graceAndHabits.charity = false
  ordinataAdFinemMalumExcluditVeramVirtutem :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  -- q23.a8: Charity as extrinsic commanding form of virtues
  ordinatActusAdFinemUltimum :=
    petrusViator.graceAndHabits.charity = true ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  estFormaVirtutumSimpliciter :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  estFormaVirtutumModus := fun m =>
    match m with
    | .formaExtrinsecaImperans => petrusViator.graceAndHabits.charity = true
    | .formaEssentialisIntrinseca => omega0Ontologia.formaSubstantialis .albedoInhaerens
    | .formaExemplaris => omega0Ontologia.esseIdemCumEssentia .albedoInhaerens
  estMaterEtRadixVirtutum :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  conservatSpeciemPropriamAliarum :=
    (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true ∧
    (stepActus petrusViator true false).graceAndHabits.charity = true
  -- q24.a1: Will as proper subject of charity
  obiectumEstBonumDivinumIntelligibile :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    ¬ omega0Ontologia.materiaPrima .deusActusPurus
  voluntasEstAppetitusIntellectivus :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator) ∧
    petrusViator.graceAndHabits.synderesis = true
  subiectumCaritatis := .voluntas
  -- q24.a2: Charity caused solely by divine infusion
  superatProportionemNaturae :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  causaHabitualisCaritatis := .infusioDivina
  causaturExNaturalibus := (stepActus paulusViator true false).graceAndHabits.charity = true
  causaturPerActusAcquisita := paulusViator.graceAndHabits.charity = true
  -- q24.a3: Measure of infusion
  mensuraInfusionisCaritatis := .voluntasSpiritusSancti
  proportionalisCapacitatiSimpliciter := paulusViator.graceAndHabits.charity = true
  proportionalisCapacitatiSecundumQuid := fun r =>
    match r with
    | .dispositioMaterialisPerGratiamPraeparata =>
        (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
    | .mensuraCausalisSimpliciter =>
        omega0Ontologia.gradus (.homo paulusViator) = omega0Ontologia.gradus .deusActusPurus
  -- q24.a4: Increase of wayfarer's charity
  statusViatoris := petrusViator.statusViae
  statusBeati := (stepMors petrusViator .comprehensorBeatus).statusViae
  augeturInViaPossibile :=
    petrusViator.statusViae = StatusViae.inVia ∧
    (stepGratia paulusViator).graceAndHabits.charity = true
  appropinquatSpiritualiterAdDeum :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.statusViae = StatusViae.inVia
  augeturInViaNecessariumAbsolute :=
    petrusViator.graceAndHabits.charity = paulusViator.graceAndHabits.charity
  augeturInPatriaPossibile :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.inVia
  -- q24.a5: Increase by intension
  modusAugmentiCaritatis := .intensioRadicationis
  augeturPerAdditionemSimpliciter := omega0Ontologia.materiaPrima .albedoInhaerens
  augeturPerAdditionemSecundumQuid := fun r =>
    match r with
    | .secundumIntensionemEtRadicationem => omega0Ontologia.inhaerentiaActualis .albedoInhaerens
    | .additioPropriaPartium => omega0Ontologia.materiaPrima .albedoInhaerens
  -- q24.a6: Every act disposes; fervid/equal increases; remiss does not immediately
  omnisActusDisponitAdAugmentum :=
    (stepActus petrusViator true false).graceAndHabits.charity = true
  omnisActusMereturAugmentumDeCondigno :=
    (stepActus petrusViator true false).graceAndHabits.sanctifyingGrace = true
  actusFervidusVelAequalisAugetActualiter :=
    (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true ∧
    (stepActus petrusViator true false).graceAndHabits.charity = true
  actusRemissusAugetStatim := (stepActus paulusViator false false).graceAndHabits.charity = true
  fervorExcluditRemissionem :=
    petrusViator.graceAndHabits.charity ≠ paulusViator.graceAndHabits.charity
  -- q24.a7: Indefinite potential increase, never actual infinity
  habetTerminumAugmenti := fun p =>
    match p with
    | .exParteFormae => omega0Ontologia.materiaPrima .albedoInhaerens
    | .exParteAgentis => omega0Ontologia.habetPotentiamPass .deusActusPurus
    | .exParteSubiectiInVia => petrusViator.statusViae = StatusViae.comprehensorBeatus
  potestEsseActuInfinitaInCreatura :=
    omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  admittitGradumSuperioremFinitumInVia := fun n => ∃ m : Nat, n < m
  omnisGradusInViaEstFinitus := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  -- q24.a8: Perfection in this life vs. glory
  perfectioPossibilisInCreatura := fun m =>
    match m with
    | .quantumDiligibilis => omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
    | .semperActuInDeum =>
        (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.comprehensorBeatus
    | .exclusioContrarii => (stepActus petrusViator true false).graceAndHabits.charity = true
    | .exclusioImpedimenti => petrusViator.graceAndHabits.sanctifyingGrace = true
  perfectioPossibilisInVia := fun m =>
    match m with
    | .quantumDiligibilis => omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
    | .semperActuInDeum => petrusViator.statusViae = StatusViae.comprehensorBeatus
    | .exclusioContrarii => (stepActus petrusViator true false).graceAndHabits.charity = true
    | .exclusioImpedimenti => petrusViator.graceAndHabits.sanctifyingGrace = true
  comprehensorHabetSemperActu :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.comprehensorBeatus
  -- q24.a9: Three degrees of charity
  divisioTresGradusConveniens := Ω₀.agents.length > 1 ∧ petrusViator.graceAndHabits.charity = true
  divisioTresGradusNecessariaAbsolute := petrusViator.personId = paulusViator.personId
  studiumDefinitumProGradu := fun g =>
    match g with
    | .incipientes => studiumProGradu .incipientes = .resisterePeccato
    | .proficientes => studiumProGradu .proficientes = .proficereInBono
    | .perfecti => studiumProGradu .perfecti = .inhaerereDeoEtFrui
  omnisViatorCumCaritateInAliquoGradu :=
    ∀ a ∈ Ω₀.agents, a.graceAndHabits.charity = true → a.statusViae = StatusViae.inVia
  -- q24.a10: Diminution
  minuiturModusPossibilis := fun c =>
    match c with
    | CausalitasModus.perSe => omega0Ontologia.materiaPrima .albedoInhaerens
    | CausalitasModus.perAccidens => petrusViator.statusViae = StatusViae.inVia
  minuiturPerSeSimpliciter := omega0Ontologia.materiaPrima .albedoInhaerens
  minuiturSecundumQuid := fun r =>
    match r with
    | .diminutioDirectaHabitus => omega0Ontologia.materiaPrima .albedoInhaerens
    | .dispositivePerVenialeVelCessationem => petrusViator.statusViae = StatusViae.inVia
  venialeMinuitHabitualiter := (stepActus petrusViator false false).graceAndHabits.charity = false
  venialeRelatioAdLegem := .praeterLegem
  cessatioVelVenialeDisponitInVia :=
    petrusViator.statusViae = StatusViae.inVia ∧
    (stepActus petrusViator false false).graceAndHabits.charity = true
  -- q24.a11: Loss of charity
  amittiturExParteSpiritusSancti := omega0Ontologia.habetPotentiamPass .deusActusPurus
  deusSubtrahitSineCulpa := (stepActus petrusViator false false).graceAndHabits.charity = false
  amittiturExParteNaturaeCaritatis := omega0Ontologia.esseIdemCumEssentia .albedoInhaerens
  comprehensorVidetEssentiamDivinam :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.comprehensorBeatus
  amittiturInPatriaPossibile :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = StatusViae.inVia
  viatorHabetLiberumArbitriumMutabile :=
    petrusViator.graceAndHabits.charity = true ∧
    (stepActus petrusViator false true).graceAndHabits.charity = false
  viatorVidetEssentiamDivinam := petrusViator.statusViae = StatusViae.comprehensorBeatus
  amittiturInViaPossibile :=
    petrusViator.statusViae = StatusViae.inVia ∧
    (stepActus petrusViator false true).graceAndHabits.charity = false
  -- q24.a12: Single mortal sin destroys charity + non-bijective Disputatio hook
  peccatumMortaleRelatioAdLegem := .contraLegem
  peccatumMortaleContrariumCaritati :=
    (stepActus petrusViator false true).graceAndHabits.charity ≠ petrusViator.graceAndHabits.charity
  peccatumMortaleDistinctumAVeniali := RelatioAdLegem.contraLegem ≠ RelatioAdLegem.praeterLegem
  unumPeccatumMortaleTollitCaritatemTotaliter :=
    (stepActus petrusViator false true).graceAndHabits.charity = false ∧
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  requiritPluraPeccataMortalia :=
    (stepActus petrusViator false true).graceAndHabits.charity = true
  peccatumVenialeContrariumCaritati :=
    (stepActus petrusViator false false).graceAndHabits.charity ≠ petrusViator.graceAndHabits.charity
  peccatumVenialeTollitCaritatem :=
    (stepActus petrusViator false false).graceAndHabits.charity = false
  habitusAcquisitusResistitUniContrario :=
    (stepActus petrusViator false true).graceAndHabits.acquiredJustice = true
  q24a12SedContra :=
    Ω₀.eucharistia = true ∧ (stepActus petrusViator false true).graceAndHabits.charity = false
  q24a12Articulus := ⟨"II-II.q24.a12"⟩
  q24a12Regestum := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  q24a12Ledger := disputatioMapQ24A12

/-- Proof that the canonical `Ω₀`-grounded `witnessState` satisfies every conjunct of
    `RespondeoBody` for `ST II-II, qq. 23-24 (De Caritate)`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- q23.a1
  · refine ⟨rfl, ?_, ?_, ?_, ?_, rfl, ?_, ?_, rfl, ?_⟩
    · exact ⟨rfl, by simp [Ω₀]⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl⟩
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, omega0Ontologia, gradusOf]
    · simp [witnessState, omega0Ontologia, gradusOf]
  -- q23.a2
  · refine ⟨rfl, rfl, ?_, ?_, rfl, ?_, rfl, ?_, ?_, rfl, ?_⟩
    · simp [witnessState, omega0Ontologia, petrusViator]
    · simp [witnessState, omega0Ontologia, gradusOf]
    · simp [witnessState, omega0Ontologia]
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl⟩
  -- q23.a3
  · exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩
  -- q23.a4
  · refine ⟨rfl, ?_, ⟨rfl, rfl⟩, ?_, ⟨rfl, rfl⟩⟩
    · exact ⟨rfl, by simp [omega0Ontologia]⟩
    · exact ⟨rfl, by decide⟩
  -- q23.a5
  · refine ⟨?_, ⟨rfl, rfl⟩, ⟨omega0_non_trivial_agents, rfl⟩, ?_, rfl, ?_⟩
    · exact ⟨rfl, by simp [Ω₀]⟩
    · intro _m; rfl
    · simp [witnessState]
  -- q23.a6
  · refine ⟨⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
    · simp [witnessState, stepMors]
  -- q23.a7
  · exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl⟩
  -- q23.a8
  · refine ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, ?_, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, omega0Ontologia]
  -- q24.a1
  · exact ⟨⟨rfl, by simp [omega0Ontologia]⟩, ⟨by simp [omega0Ontologia], rfl⟩, rfl⟩
  -- q24.a2
  · refine ⟨by simp [witnessState, omega0Ontologia, gradusOf], rfl, ?_, ?_⟩
    · simp [witnessState, stepActus, paulusViator]
    · simp [witnessState, paulusViator]
  -- q24.a3
  · refine ⟨rfl, ?_, ?_, rfl⟩
    · simp [witnessState, paulusViator]
    · simp [witnessState, omega0Ontologia, gradusOf]
  -- q24.a4
  · refine ⟨rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ?_, ?_⟩
    · simp [witnessState, petrusViator, paulusViator]
    · simp [witnessState, stepMors]
  -- q24.a5
  · refine ⟨rfl, ?_, ?_, rfl⟩
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, omega0Ontologia]
  -- q24.a6
  · refine ⟨rfl, rfl, ⟨rfl, rfl⟩, ?_, by simp [witnessState, petrusViator, paulusViator]⟩
    · simp [witnessState, stepActus, paulusViator]
  -- q24.a7
  · refine ⟨?_, ?_, ?_, ?_⟩
    · intro p
      cases p <;> simp [witnessState, omega0Ontologia, petrusViator]
    · simp [witnessState, omega0Ontologia]
    · intro n; exact ⟨n + 1, Nat.lt_succ_self n⟩
    · simp [witnessState, omega0Ontologia]
  -- q24.a8
  · refine ⟨?_, ?_, rfl, rfl, rfl⟩
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, petrusViator]
  -- q24.a9
  · refine ⟨⟨by decide, rfl⟩, by simp [witnessState, petrusViator, paulusViator], ?_, ?_⟩
    · intro g
      cases g <;> rfl
    · intro a ha hch
      simp [Ω₀] at ha
      rcases ha with rfl | rfl
      · rfl
      · simp [paulusViator] at hch
  -- q24.a10
  · refine ⟨?_, rfl, ?_, ?_, rfl, ?_, rfl, ⟨rfl, rfl⟩⟩
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, stepActus, petrusViator]
  -- q24.a11
  · refine ⟨?_, ?_, ?_, rfl, ?_, ⟨rfl, rfl⟩, ?_, ⟨rfl, rfl⟩⟩
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, stepActus, petrusViator]
    · simp [witnessState, omega0Ontologia]
    · simp [witnessState, stepMors]
    · simp [witnessState, petrusViator]
  -- q24.a12
  · refine ⟨rfl, by simp [witnessState, stepActus, petrusViator], by simp [witnessState], ⟨rfl, rfl⟩, ?_, ?_, ?_, rfl, ?_⟩
    · simp [witnessState, stepActus, petrusViator]
    · simp [witnessState, stepActus, petrusViator]
    · simp [witnessState, stepActus, petrusViator]
    · exact ⟨⟨rfl, rfl⟩, rfl, rfl, fun _ => rfl⟩

end FormalSumma.Models.II_II_Q23_Q24_DeCaritateModel
