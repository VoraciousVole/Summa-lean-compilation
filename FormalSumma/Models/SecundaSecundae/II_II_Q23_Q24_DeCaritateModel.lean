import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q23_Q24_DeCaritate

/-!
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorAmicitiae", "AliquidCreatum", "HabitusInhaerens", "VirtusTheologica", "FormaVirtutum", "Voluntas", "Infusio", "Intensio", "StatusViae", "ComprehensorBeatus", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Canonical Ω₀-grounded model instantiation verifying satisfiability of ST II-II, qq. 23-24 (De Caritate) using omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, and christusComprehensorHumanitas."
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

/-- Distinct accidental qualities (habits, acts, and finite degrees of intension) inhering in `Ω₀` agents. -/
inductive AccidensCaritatisFibra where
  | caritasPetri
  | caritasBeati
  | fidesPetri
  | spesPetri
  | iustitiaAcquisitaPauli
  | habitusMalusInordinatus
  | actusCaritatisFervidus
  | actusCaritatisRemissus
  | gradusIntensivus (n : Nat)
  deriving DecidableEq, Repr

/-- Sigma-fibered carrier extending `EntitasUniversi` with accidental habit/act fibers mapped to
    `omega0Ontologia` at `.habitusQualitasInhaerens` (`GradusEntis.accidensInhaerens`). -/
inductive CarrierCaritatis where
  | univ (e : EntitasUniversi)
  | fibra (a : AccidensCaritatisFibra)
  deriving DecidableEq, Repr

/-- Projection from `CarrierCaritatis` onto `EntitasUniversi` preserving all six ontological grades. -/
def toEntitasUniversi : CarrierCaritatis → EntitasUniversi
  | .univ e  => e
  | .fibra _ => .habitusQualitasInhaerens

/-- Canonical `OntologiaPrima` over `CarrierCaritatis` induced directly by `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierCaritatis where
  gradus              := fun x => omega0Ontologia.gradus (toEntitasUniversi x)
  esseIdemCumEssentia := fun x => omega0Ontologia.esseIdemCumEssentia (toEntitasUniversi x)
  habetPotentiamPass  := fun x => omega0Ontologia.habetPotentiamPass (toEntitasUniversi x)
  materiaPrima        := fun x => omega0Ontologia.materiaPrima (toEntitasUniversi x)
  formaSubstantialis  := fun x => omega0Ontologia.formaSubstantialis (toEntitasUniversi x)
  aptitudoAdSubiectum := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntitasUniversi x)
  inhaerentiaActualis := fun x => omega0Ontologia.inhaerentiaActualis (toEntitasUniversi x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntitasUniversi x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntitasUniversi x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntitasUniversi x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntitasUniversi x) hx

/-- Wayfarer state of `paulusViator` after acquiring natural civic justice without infused charity. -/
def paulusAcquisitus : RationalAgentState := stepActus paulusViator true false

/--
@non_trivial_witness
Domain non-triviality witness certifying `|D| > 1` in `Ω₀` (`petrusViator ≠ paulusViator`)
and distinct ontological grades in `omega0Ontologia`.
-/
theorem non_trivial_witness_distinct_agents :
    petrusViator ≠ paulusViator ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    witnessUniverse.agents.length > 1 ∧
    carrierOntologia.gradus (.univ .deusActusPurus) ≠ carrierOntologia.gradus (.fibra .caritasPetri) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, by decide, by decide⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]

/-- Predicate characterizing charity habit instances grounded in `Ω₀` agent charity flags. -/
def isCharityInstance : CarrierCaritatis → Prop
  | .fibra .caritasPetri => petrusViator.graceAndHabits.charity = true
  | .fibra .caritasBeati => christusComprehensorHumanitas.graceAndHabits.charity = true
  | _                    => False

/-- Relation linking rational subjects in `Ω₀` to their inherent charity habit instance. -/
def agentHasCharity : CarrierCaritatis → CarrierCaritatis → Prop
  | .univ (.homo s), .fibra .caritasPetri =>
      s = petrusViator ∧ petrusViator.graceAndHabits.charity = true
  | .univ (.homo s), .fibra .caritasBeati =>
      s = christusComprehensorHumanitas ∧ christusComprehensorHumanitas.graceAndHabits.charity = true
  | _, _ => False

/-- Relation linking rational subjects in `Ω₀` to any possessed habit (theological or acquired). -/
def agentPossessesHabit : CarrierCaritatis → CarrierCaritatis → Prop
  | .univ (.homo s), .fibra .caritasPetri =>
      s = petrusViator ∧ petrusViator.graceAndHabits.charity = true
  | .univ (.homo s), .fibra .caritasBeati =>
      s = christusComprehensorHumanitas ∧ christusComprehensorHumanitas.graceAndHabits.charity = true
  | .univ (.homo s), .fibra .fidesPetri =>
      s = petrusViator ∧ petrusViator.graceAndHabits.infusedVirtues = true
  | .univ (.homo s), .fibra .spesPetri =>
      s = petrusViator ∧ petrusViator.graceAndHabits.infusedVirtues = true
  | .univ (.homo s), .fibra .iustitiaAcquisitaPauli =>
      s = paulusAcquisitus ∧ paulusAcquisitus.graceAndHabits.acquiredJustice = true
  | _, _ => False

/-- Predicate characterizing genuine virtues (charity, faith, hope, and acquired particular virtue). -/
def isVirtueHabit : CarrierCaritatis → Prop
  | .fibra .caritasPetri           => petrusViator.graceAndHabits.charity = true
  | .fibra .caritasBeati           => christusComprehensorHumanitas.graceAndHabits.charity = true
  | .fibra .fidesPetri             => petrusViator.graceAndHabits.infusedVirtues = true
  | .fibra .spesPetri              => petrusViator.graceAndHabits.infusedVirtues = true
  | .fibra .iustitiaAcquisitaPauli => paulusAcquisitus.graceAndHabits.acquiredJustice = true
  | _                              => False

/--
@non_trivial_witness
Concrete `II_II_Q23_Q24_DeCaritateState CarrierCaritatis` grounded semantically in `Ω₀`,
`omega0Ontologia`, `omega0OrdoModalis`, `petrusViator`, `paulusViator`,
`christusComprehensorHumanitas`, `stepActus`, `stepGratia`, and `defaultIP`.
-/
def witnessState : II_II_Q23_Q24_DeCaritateState CarrierCaritatis where
  ip          := defaultIP
  ontologia   := carrierOntologia
  ordoModalis := omega0OrdoModalis

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  directRespondeo := canonDirectRespondeo
  disputatioEdge  := canonDisputatioEdge
  q24a12Articulus := ⟨"II-II.q24.a12"⟩
  q24a12Regestum  := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  q24a12Ledger    := disputatioMapQ24A12

  estCaritas := isCharityInstance
  speciesAmoris := fun x =>
    match x with
    | .fibra .caritasPetri | .fibra .caritasBeati => .amorAmicitiae
    | _ => .amorConcupiscentiae
  habetNotamAmoris := fun x n =>
    isCharityInstance x ∧
    match n with
    | .benevolentia             => petrusViator.graceAndHabits.charity = true
    | .redamatio                => petrusViator.graceAndHabits.sanctifyingGrace = true
    | .communicatioBeatitudinis => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    | .aequalitasNaturaeUnivoca =>
        omega0Ontologia.gradus .deusActusPurus = omega0Ontologia.gradus (.homo petrusViator)
  estAmicitia := {
    simpliciter  := isCharityInstance
    secundumQuid := fun r x =>
      isCharityInstance x ∧ r = .communicatioBeatitudinisDivinae
  }
  analogiaAmicitiae := .analogiaAttributionis

  spiritusSanctus              := .univ .deusActusPurus
  habetCaritatem               := agentHasCharity
  estCreatumInAnima            := fun c => carrierOntologia.habetPotentiamPass c
  inhaeretInAnima              := agentHasCharity
  estHabitus                   := isVirtueHabit
  principiumIntrinsecumActus   := fun c => carrierOntologia.inhaerentiaActualis c
  actusEstVoluntarius          := agentHasCharity
  actusEstMeritorius           := agentHasCharity
  motioSpiritusSanctiEffective := agentHasCharity

  estVirtus                 := isVirtueHabit
  estHabitusOperativusBonus := isVirtueHabit
  regulaturRegulaSupremaDeo := isCharityInstance
  genusVirtutis := fun v =>
    match v with
    | .fibra .caritasPetri | .fibra .caritasBeati
    | .fibra .fidesPetri   | .fibra .spesPetri => .theologica
    | _ => .moralis
  genusActusVirtutis := fun _ => .actusHumanus
  obiectumProprium := fun v =>
    match v with
    | .fibra .caritasPetri | .fibra .caritasBeati => .bonumDivinumBeatificum
    | .fibra .fidesPetri                          => .verumDivinumPrimarium
    | .fibra .spesPetri                           => .arduumDivinumFuturum
    | _                                           => .bonumParticulareRationis
  estVirtusSpecialis := isVirtueHabit

  bonumDivinum               := ⟨"bonumDivinumBeatificum"⟩
  ratioFormalisAmandi        := fun _ => ⟨"bonumDivinumBeatificum"⟩
  ratioFormalisObiecti       := fun _ => ⟨"bonumDivinumBeatificum"⟩
  diligitDeumPropterSe       := isCharityInstance
  diligitProximumPropterDeum := isCharityInstance
  diligitObiectumPropterSe   := fun m => m = .deusIpse
  distinctioMaterialis := {
    idemRe           := fun _ _ => petrusViator.graceAndHabits.charity = true
    differensRatione := fun m1 m2 => m1 ≠ m2
  }

  fides                      := .fibra .fidesPetri
  spes                       := .fibra .spesPetri
  attingitDeumUtInIpsoSistat := isCharityInstance
  attigitDeumUtAccipiendo    := fun v => v = .fibra .fidesPetri ∨ v = .fibra .spesPetri
  permanetInPatria           := isCharityInstance
  excellentior               := fun c v => isCharityInstance c ∧ isVirtueHabit v ∧ ¬ isCharityInstance v

  possidetHabitum := agentPossessesHabit
  estVeraVirtus := {
    simpliciter := fun v =>
      v = .fibra .caritasPetri ∨ v = .fibra .caritasBeati ∨
      v = .fibra .fidesPetri ∨ v = .fibra .spesPetri
    secundumQuid := fun r v =>
      match r with
      | .adFinemUltimumVerum =>
          v = .fibra .caritasPetri ∨ v = .fibra .caritasBeati ∨
          v = .fibra .fidesPetri ∨ v = .fibra .spesPetri
      | .adBonumParticulare =>
          isVirtueHabit v
  }
  ordinataAdBonumParticulare := fun v => v = .fibra .iustitiaAcquisitaPauli
  ordinataAdFinemMalum       := fun v => v = .fibra .habitusMalusInordinatus

  ordinatAdFinemUltimum    := fun c v => isCharityInstance c ∧ isVirtueHabit v
  formaVirtutum := {
    simpliciter  := isCharityInstance
    secundumQuid := fun m c => isCharityInstance c ∧ m = .formaExtrinsecaImperans
  }
  estMaterEtRadixVirtutum  := isCharityInstance
  conservatSpeciemPropriam := fun c v => isCharityInstance c ∧ isVirtueHabit v

  subiectumPotentiae                  := fun _ => .voluntas
  estAppetitusIntellectivusBoniDivini := fun p => p = .voluntas
  causaHabitualis := fun v =>
    match v with
    | .fibra .iustitiaAcquisitaPauli => .acquisitioPerActus
    | _                              => .infusioDivina
  superatProportionemNaturae := isCharityInstance
  mensuraInfusionis          := fun _ => .voluntasSpiritusSancti
  proportionalisCapacitati := {
    simpliciter  := fun _ => paulusViator.graceAndHabits.charity = true
    secundumQuid := fun r c =>
      isCharityInstance c ∧ r = .dispositioMaterialisPerGratiamPraeparata
  }

  statusSubiecti := fun x =>
    match x with
    | .univ (.homo s) => s.statusViae
    | _               => .inVia
  augeturSecundumStatum        := fun st => st = .inVia ∧ (stepGratia paulusViator).graceAndHabits.charity = true
  appropinquatSpiritualiterDeo := fun x =>
    match x with
    | .univ (.homo s) => s.statusViae = .inVia ∧ s.graceAndHabits.charity = true
    | _               => False
  modusAugmenti := fun _ => .intensioRadicationis
  augeturPerAdditionem := {
    simpliciter  := fun c => carrierOntologia.materiaPrima c
    secundumQuid := fun r c => isCharityInstance c ∧ r = .secundumIntensionemEtRadicationem
  }

  estActusCaritatis           := fun a => a = .fibra .actusCaritatisFervidus ∨ a = .fibra .actusCaritatisRemissus
  estActusFervidusVelAequalis := fun a => a = .fibra .actusCaritatisFervidus
  estActusRemissus            := fun a => a = .fibra .actusCaritatisRemissus
  augetActualiterStatim       := fun a => a = .fibra .actusCaritatisFervidus
  disponitAdAugmentum         := fun a => a = .fibra .actusCaritatisFervidus ∨ a = .fibra .actusCaritatisRemissus
  mereturAugmentumDeCondigno  := fun a => a = .fibra .actusCaritatisFervidus ∨ a = .fibra .actusCaritatisRemissus

  habetTerminumAugmenti     := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  estActuInfinitaInCreatura := fun c => carrierOntologia.esseIdemCumEssentia c
  estGradusFinitusInVia     := fun g => ∃ n : Nat, g = .fibra (.gradusIntensivus n)
  intensior := fun g2 g1 =>
    match g2, g1 with
    | .fibra (.gradusIntensivus n2), .fibra (.gradusIntensivus n1) => n1 < n2
    | _, _ => False

  perfectioPossibilis := fun st m =>
    match st, m with
    | _, .quantumDiligibilis                => omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
    | .inVia, .semperActuInDeum             => petrusViator.statusViae = .comprehensorBeatus
    | .inVia, .exclusioContrarii            => (stepActus petrusViator true false).graceAndHabits.charity = true
    | .inVia, .exclusioImpedimenti          => petrusViator.graceAndHabits.sanctifyingGrace = true
    | .comprehensorBeatus, .semperActuInDeum => christusComprehensorHumanitas.statusViae = .comprehensorBeatus
    | _, _                                  => petrusViator.graceAndHabits.charity = true
  gradusViatoris := fun x =>
    match x with
    | .univ (.homo s) =>
        if s.statusViae == .inVia then some .proficientes else none
    | _ => none
  studiumGradus := studiumProGradu

  minuiturPerCausam := fun c m => isCharityInstance c ∧ m = .perAccidens
  minuiturQualificata := {
    simpliciter  := fun c => carrierOntologia.materiaPrima c
    secundumQuid := fun r c => isCharityInstance c ∧ r = .dispositivePerVenialeVelCessationem
  }
  venialeMinuitHabitualiter := fun _ => (stepActus petrusViator false false).graceAndHabits.charity = false
  amittiturExCausaExclusa   := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  videtEssentiamDivinam := fun x =>
    match x with
    | .univ (.homo s) => s.statusViae = .comprehensorBeatus
    | _               => False
  liberumArbitriumMutabile := fun x =>
    match x with
    | .univ (.homo s) => s.statusViae ≠ .comprehensorBeatus
    | _               => True
  potestAmittiInStatu := fun st =>
    st = .inVia ∧ (stepActus petrusViator false true).graceAndHabits.charity = false

  estHabitusAcquisitus           := fun h => h = .fibra .iustitiaAcquisitaPauli
  habitusAcquisitusResistitUni   := fun h =>
    h = .fibra .iustitiaAcquisitaPauli ∧ (stepActus petrusViator false true).graceAndHabits.acquiredJustice = true
  relatioPeccatiAdLegem := fun p =>
    match p with
    | .mortale => .contraLegem
    | .veniale => .praeterLegem
  contrariumCaritati := fun p => p = .mortale
  unusActusTollitTotaliter := fun p =>
    p = .mortale ∧ (stepActus petrusViator false true).graceAndHabits.charity = false
  requiritPluresActusAdTollendum := fun _ =>
    (stepActus petrusViator false true).graceAndHabits.charity = true

private theorem isCharityInstance_cases (c : CarrierCaritatis) (hc : isCharityInstance c) :
    c = .fibra .caritasPetri ∨ c = .fibra .caritasBeati := by
  cases c with
  | univ _ => exact False.elim hc
  | fibra f =>
    cases f with
    | caritasPetri => exact Or.inl rfl
    | caritasBeati => exact Or.inr rfl
    | fidesPetri | spesPetri | iustitiaAcquisitaPauli | habitusMalusInordinatus
    | actusCaritatisFervidus | actusCaritatisRemissus | gradusIntensivus _ =>
      exact False.elim hc

private theorem agentHasCharity_cases (x c : CarrierCaritatis) (hxc : agentHasCharity x c) :
    (x = .univ (.homo petrusViator) ∧ c = .fibra .caritasPetri) ∨
    (x = .univ (.homo christusComprehensorHumanitas) ∧ c = .fibra .caritasBeati) := by
  cases x with
  | fibra _ => exact False.elim hxc
  | univ ex =>
    cases ex with
    | homo s =>
      cases c with
      | univ _ => exact False.elim hxc
      | fibra fc =>
        cases fc with
        | caritasPetri =>
          exact Or.inl ⟨congrArg (fun z => CarrierCaritatis.univ (EntitasUniversi.homo z)) hxc.1, rfl⟩
        | caritasBeati =>
          exact Or.inr ⟨congrArg (fun z => CarrierCaritatis.univ (EntitasUniversi.homo z)) hxc.1, rfl⟩
        | fidesPetri | spesPetri | iustitiaAcquisitaPauli | habitusMalusInordinatus
        | actusCaritatisFervidus | actusCaritatisRemissus | gradusIntensivus _ =>
          exact False.elim hxc
    | _ => exact False.elim hxc

private theorem doct_q23_holds : DoctrinaQ23 witnessState := by
  dsimp only [DoctrinaQ23, witnessState]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q23.a1
    refine ⟨?_, rfl⟩
    intro c hc
    rcases isCharityInstance_cases c hc with rfl | rfl
    all_goals
      refine ⟨rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ?_, rfl, ⟨rfl, rfl⟩, ?_, ?_⟩
      · intro h; exact GradusEntis.noConfusion h.2
      · intro h; exact RespectusAmicitiae.noConfusion h.2
      · intro h; exact RespectusAmicitiae.noConfusion h.2
  · -- q23.a2
    refine ⟨rfl, ⟨.univ (.homo petrusViator), .fibra .caritasPetri, rfl, rfl⟩, ?_, ?_⟩
    · intro c
      constructor
      · intro hc
        rcases isCharityInstance_cases c hc with rfl | rfl
        · exact ⟨.univ (.homo petrusViator), rfl, rfl⟩
        · exact ⟨.univ (.homo christusComprehensorHumanitas), rfl, rfl⟩
      · rintro ⟨x, hxc⟩
        rcases agentHasCharity_cases x c hxc with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> rfl
    · intro x c hxc
      rcases agentHasCharity_cases x c hxc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      all_goals
        refine ⟨fun h => CarrierCaritatis.noConfusion h, rfl, rfl, ?_, ⟨rfl, rfl⟩,
          rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
        intro h; exact EntitasUniversi.noConfusion h
  · -- q23.a3
    intro c hc
    rcases isCharityInstance_cases c hc with rfl | rfl <;> exact ⟨rfl, rfl, rfl, rfl, rfl⟩
  · -- q23.a4
    refine ⟨?_, rfl, rfl, rfl, rfl⟩
    intro c hc
    rcases isCharityInstance_cases c hc with rfl | rfl <;> exact ⟨rfl, rfl⟩
  · -- q23.a5
    refine ⟨fun _ => rfl, ?_, fun _ _ _ _ => rfl, rfl, fun _ hm h => hm h, fun _ _ => rfl, fun _ _ h => h⟩
    intro c hc
    exact ⟨rfl, hc, hc⟩
  · -- q23.a6
    refine ⟨rfl, rfl, by decide, id, id, Or.inl rfl, Or.inr rfl, id, id, ?_, ?_, ?_⟩
    · intro c hc
      refine ⟨hc, ?_, hc⟩
      rintro (rfl | rfl) <;> exact hc
    · intro _ _ hnc hs; exact hnc hs
    · intro _ _ hc hv hnc; exact ⟨hc, hv, hnc⟩
  · -- q23.a7
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ⟨.fibra .habitusMalusInordinatus, rfl⟩⟩
    · intro x c hxc
      rcases agentHasCharity_cases x c hxc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      all_goals exact ⟨⟨rfl, rfl⟩, by decide⟩
    · intro x v hxv hNoC
      cases x with
      | fibra _ => exact False.elim hxv
      | univ ex =>
        cases ex with
        | homo s =>
          cases v with
          | univ _ => exact False.elim hxv
          | fibra fv =>
            cases fv with
            | caritasPetri =>
              rw [hxv.1] at hNoC
              exact False.elim (hNoC ⟨.fibra .caritasPetri, rfl, rfl⟩)
            | caritasBeati =>
              rw [hxv.1] at hNoC
              exact False.elim (hNoC ⟨.fibra .caritasBeati, rfl, rfl⟩)
            | fidesPetri =>
              rw [hxv.1] at hNoC
              exact False.elim (hNoC ⟨.fibra .caritasPetri, rfl, rfl⟩)
            | spesPetri =>
              rw [hxv.1] at hNoC
              exact False.elim (hNoC ⟨.fibra .caritasPetri, rfl, rfl⟩)
            | iustitiaAcquisitaPauli =>
              refine ⟨?_, ?_⟩ <;> (rintro (h | h | h | h) <;> cases h)
            | habitusMalusInordinatus | actusCaritatisFervidus
            | actusCaritatisRemissus | gradusIntensivus _ =>
              exact False.elim hxv
        | _ => exact False.elim hxv
    · intro x v hxv hHasC _
      cases x with
      | fibra _ => exact False.elim hxv
      | univ ex =>
        cases ex with
        | homo s =>
          cases v with
          | univ _ => exact False.elim hxv
          | fibra fv =>
            cases fv with
            | caritasPetri => exact ⟨Or.inl rfl, Or.inl rfl⟩
            | caritasBeati => exact ⟨Or.inr (Or.inl rfl), Or.inr (Or.inl rfl)⟩
            | fidesPetri   => exact ⟨Or.inr (Or.inr (Or.inl rfl)), Or.inr (Or.inr (Or.inl rfl))⟩
            | spesPetri    => exact ⟨Or.inr (Or.inr (Or.inr rfl)), Or.inr (Or.inr (Or.inr rfl))⟩
            | iustitiaAcquisitaPauli =>
              rcases hHasC with ⟨c, hxc⟩
              rcases agentHasCharity_cases (.univ (.homo s)) c hxc with ⟨hEq, _⟩ | ⟨hEq, _⟩
              · injection hEq with hHomo
                injection hHomo with hs
                rw [hxv.1] at hs
                exact absurd hs (by decide)
              · injection hEq with hHomo
                injection hHomo with hs
                rw [hxv.1] at hs
                exact absurd hs (by decide)
            | habitusMalusInordinatus | actusCaritatisFervidus
            | actusCaritatisRemissus | gradusIntensivus _ =>
              exact False.elim hxv
        | _ => exact False.elim hxv
    · intro v hv _
      rw [hv]; rfl
    · refine ⟨.univ (.homo paulusAcquisitus), .fibra .iustitiaAcquisitaPauli, ⟨rfl, rfl⟩, ?_,
        rfl, by decide⟩
      rintro ⟨c, hxc⟩
      rcases agentHasCharity_cases (.univ (.homo paulusAcquisitus)) c hxc with ⟨hEq, _⟩ | ⟨hEq, _⟩
      · injection hEq with hH; injection hH with hs; exact absurd hs (by decide)
      · injection hEq with hH; injection hH with hs; exact absurd hs (by decide)
    · intro v hv
      rw [hv]
      refine ⟨?_, ?_, id⟩ <;> (rintro (h | h | h | h) <;> cases h)
  · -- q23.a8
    intro c hc
    refine ⟨hc, ⟨hc, rfl⟩, ?_, ?_, hc, fun _ hv => ⟨⟨hc, hv⟩, ⟨hc, hv⟩⟩⟩
    · intro h; exact ModusFormaeVirtutis.noConfusion h.2
    · intro h; exact ModusFormaeVirtutis.noConfusion h.2

private theorem doct_q24_holds : DoctrinaQ24 witnessState := by
  dsimp only [DoctrinaQ24, witnessState]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q24.a1
    exact ⟨fun _ _ => rfl, rfl, fun _ hp h => hp h⟩
  · -- q24.a2
    intro c hc
    rcases isCharityInstance_cases c hc with rfl | rfl <;> exact ⟨rfl, rfl⟩
  · -- q24.a3
    intro c hc
    refine ⟨rfl, fun h => Bool.noConfusion h, ?_, ⟨hc, rfl⟩⟩
    intro h; exact RespectusCapacitatis.noConfusion h.2
  · -- q24.a4
    refine ⟨⟨.univ (.homo petrusViator), .fibra .caritasPetri, ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩⟩,
      ⟨.univ (.homo christusComprehensorHumanitas), .fibra .caritasBeati, ⟨rfl, rfl⟩, rfl⟩,
      ⟨rfl, rfl⟩, id, ?_⟩
    intro h; exact StatusViae.noConfusion h.1
  · -- q24.a5
    intro c hc
    rcases isCharityInstance_cases c hc with rfl | rfl
    all_goals
      refine ⟨rfl, id, ?_, ⟨rfl, rfl⟩⟩
      intro h; exact RespectusAugmenti.noConfusion h.2
  · -- q24.a6
    refine ⟨⟨.fibra .actusCaritatisFervidus, Or.inl rfl, rfl⟩,
      ⟨.fibra .actusCaritatisRemissus, Or.inr rfl, rfl⟩, ?_, ?_, ?_, ?_⟩
    · intro a ha
      rcases ha with rfl | rfl
      · exact ⟨fun _ => by decide, fun _ => rfl⟩
      · exact ⟨fun h => absurd h (by decide), fun h => False.elim (h rfl)⟩
    · intro _ ha; exact ⟨ha, ha⟩
    · intro _ _ hf; exact hf
    · intro _ _ hr hf; rw [hr] at hf; exact absurd hf (by decide)
  · -- q24.a7
    refine ⟨?_, ?_, ⟨.fibra (.gradusIntensivus 0), 0, rfl⟩, ?_, ?_, ?_⟩
    · intro _ h; exact h rfl
    · intro c hc hInf
      rcases isCharityInstance_cases c hc with rfl | rfl <;> exact EntitasUniversi.noConfusion hInf
    · intro g
      cases g with
      | univ _ => exact id
      | fibra f =>
        cases f with
        | gradusIntensivus n => exact Nat.lt_irrefl n
        | _ => exact id
    · intro g1 g2 g3
      cases g1 with
      | univ _ => exact fun h _ => False.elim h
      | fibra f1 =>
        cases f1 with
        | gradusIntensivus n1 =>
          cases g2 with
          | univ _ => exact fun h _ => False.elim h
          | fibra f2 =>
            cases f2 with
            | gradusIntensivus n2 =>
              cases g3 with
              | univ _ => exact fun _ h => False.elim h
              | fibra f3 =>
                cases f3 with
                | gradusIntensivus n3 => exact fun h12 h23 => Nat.lt_trans h23 h12
                | _ => exact fun _ h => False.elim h
            | _ => exact fun h _ => False.elim h
        | _ => exact fun h _ => False.elim h
    · intro _ _ g _ _ ⟨n, hn⟩
      rw [hn]
      exact ⟨.fibra (.gradusIntensivus (n + 1)), ⟨n + 1, rfl⟩, Nat.lt_succ_self n⟩
  · -- q24.a8
    refine ⟨?_, fun h => StatusViae.noConfusion h, rfl, rfl, rfl⟩
    intro st
    cases st <;> exact fun h => EntitasUniversi.noConfusion h
  · -- q24.a9
    refine ⟨fun _ => rfl, id, fun _ => rfl, ?_⟩
    intro x c hxc hVia
    rcases agentHasCharity_cases x c hxc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact ⟨.proficientes, rfl⟩
    · exact StatusViae.noConfusion hVia
  · -- q24.a10
    refine ⟨?_, rfl⟩
    intro c hc
    rcases isCharityInstance_cases c hc with rfl | rfl
    all_goals
      refine ⟨?_, ⟨rfl, rfl⟩, id, ?_, ⟨rfl, rfl⟩, fun h => Bool.noConfusion h⟩
      · intro h; exact CausalitasModus.noConfusion h.2
      · intro h; exact RespectusDiminutionis.noConfusion h.2
  · -- q24.a11
    refine ⟨fun _ h => h rfl, ?_, ?_, ⟨rfl, rfl⟩, ?_⟩
    · intro x
      cases x with
      | fibra _ => exact fun hx => StatusViae.noConfusion hx
      | univ e =>
        cases e with
        | homo s => exact fun hx => ⟨hx, fun h => h hx⟩
        | _ => exact fun hx => StatusViae.noConfusion hx
    · intro x
      cases x with
      | fibra _ => exact fun _ => ⟨id, trivial⟩
      | univ e =>
        cases e with
        | homo s =>
          intro hx
          change s.statusViae = .inVia at hx
          refine ⟨fun h => ?_, fun h => ?_⟩
          · change s.statusViae = .comprehensorBeatus at h
            rw [hx] at h
            exact StatusViae.noConfusion h
          · change s.statusViae = .comprehensorBeatus at h
            rw [hx] at h
            exact StatusViae.noConfusion h
        | _ => exact fun _ => ⟨id, trivial⟩
    · intro h; exact StatusViae.noConfusion h.1
  · -- q24.a12
    refine ⟨rfl, rfl, fun h => SpeciesPeccati.noConfusion h, ⟨rfl, rfl⟩, ?_,
      fun h => Bool.noConfusion h, fun h => Bool.noConfusion h,
      ⟨.fibra .iustitiaAcquisitaPauli, rfl⟩, fun _ hh => ⟨hh, rfl⟩⟩
    intro h; exact SpeciesPeccati.noConfusion h.1

/-- Proof that the canonical `Ω₀`-grounded `witnessState` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate.RespondeoBody witnessState :=
  ⟨defaultIP_all_hold,
   ⟨fun _ => rfl, fun _ => rfl, fun _ _ => rfl, fun _ _ _ => rfl, rfl, rfl, fun _ => rfl⟩,
   doct_q23_holds,
   doct_q24_holds⟩

end FormalSumma.Models.II_II_Q23_Q24_DeCaritateModel
