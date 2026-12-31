import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q18_Q22_DeIncarnatione

/-!
@provenance st_id="III.q18.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Ratio", "Voluntas", "Subiectio", "Oratio", "Sacerdotium", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant verifier for ST III, qq. 18-22 proving both refutation under RespondeoBody and counterfeit satisfiability over Ω₀ for Monothelitism, Monenergism, alleged contrariety of wills, Arian subjection secundum divinam, unheard prayer, and temporary priesthood."
-/

namespace FormalSumma.Mutants.III_Q18_Q22_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q18_Q22_DeIncarnatione
open FormalSumma.Adjudicated.III_Q18_Q22_DeIncarnatione

private def mutantOrdoModalis : OrdoModalis := omega0OrdoModalis

private def mutantTrinitas : SystemaTrinitarium EntitasUniversi where
  essentiaUnica     := EntitasUniversi.deusActusPurus
  essentiaPersonae  := fun _ => EntitasUniversi.deusActusPurus
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> simp_all

/-- Baseline `III_Q18_Q22_DeIncarnationeState` over `Ω₀` used to construct counterfeit models by field mutation. -/
private def counterfeitBase : III_Q18_Q22_DeIncarnationeState where
  ip               := defaultIP
  U                := EntitasUniversi
  EssentiaDivina   := EntitasUniversi
  ordoModalis      := mutantOrdoModalis
  trinitas         := mutantTrinitas
  christus              := EntitasUniversi.homo christusComprehensorHumanitas
  pater                 := EntitasUniversi.deusActusPurus
  suppositumVerbi       := ⟨EntitasUniversi.deusActusPurus⟩
  naturaDivina          := ⟨EntitasUniversi.deusActusPurus⟩
  naturaHumana          := ⟨EntitasUniversi.homo christusComprehensorHumanitas⟩
  voluntasDivina        := EntitasUniversi.deusActusPurus
  voluntasHumana        := EntitasUniversi.homo christusComprehensorHumanitas
  voluntasSensualitatis := EntitasUniversi.homo paulusViator
  predSensualitasVoluntas := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predVoluntasPluralis    := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predLiberumArbitrium    := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predConformitasVoliti   := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predContrarietas        := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predSubiectioPatri      := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predSubiectioSibi       := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predOratio              := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predHostia              := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  predEffectusSacerdotii  := ⟨fun _ => petrusViator = paulusViator, fun _ _ => Ω₀.eucharistia = true⟩
  duaeVoluntatesInChristo             := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  unaTantumVoluntasInChristo          := petrusViator = paulusViator
  voluntasPertinetAdNaturam           := fun _ _ => Ω₀.eucharistia = true
  actioPertinetAdSuppositum           := fun _ => Ω₀.eucharistia = true
  instrumentumConiunctumDivinitatis   := fun _ _ => Ω₀.eucharistia = true
  voluntasSensualitatisInChristo      := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  voluntasRationisInChristo           := christusComprehensorHumanitas.graceAndHabits.charity = true
  sensualitasSubiectaRationi          := christusComprehensorHumanitas.graceAndHabits.infusedVirtues = true
  unaPotentiaVoluntatisRationis       := petrusViator.characters.baptism = true
  voluntasUtNaturaInChristo           := petrusViator.characters.confirmation = true
  voluntasUtRatioInChristo            := petrusViator.graceAndHabits.sanctifyingGrace = true
  liberumArbitriumInChristo           := petrusViator.graceAndHabits.charity = true
  electioInChristo                    := petrusViator.graceAndHabits.infusedVirtues = true
  impeccabilitasChristi               := christusComprehensorHumanitas.graceAndHabits.synderesis = true
  impeccabilitasDestruitLibertatem    := paulusViator.graceAndHabits.sanctifyingGrace = true
  voluntasUtRatioConformisDivinae     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  voluntasUtNaturaRefugitPoenam       := omega0Ontologia.habetPotentiamPass .corpusNaturaleLapideum
  voluntasSensualitatisRefugitPoenam  := omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  deusVoluitNaturalemMotumHumanitatis := omega0Ontologia.formaSubstantialis .corpusNaturaleLapideum
  contrarietasVoluntatumInChristo     := omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
  oppositioInEodemEtSecundumIdem      := omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens
  diversitasAbsqueContrarietate       := petrusViator ≠ paulusViator
  duaeOperationesDivinitatisEtHumanitatis := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  unaTantumOperatioInChristo              := petrusViator = paulusViator
  operatioPropriaSecundumNaturam          := fun _ => Ω₀.eucharistia = true
  operatioTheandricaConcurrens            := Ω₀.dimensioSust = true
  unaOperatioProprieHumanaExRatione       := petrusViator.graceAndHabits.acquiredJustice = true
  pluresOperationesSecundumPotentias      := petrusViator.graceAndHabits.synderesis = true
  imperiumRationisUnitOrdinem             := petrusViator.ecclesialBonds.vows = true
  christusSibiMeruitGloriamCorporis       := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  christusSibiMeruitGratiamVelBeatitudinem := paulusViator.graceAndHabits.charity = true
  christusSimulViatorEtComprehensor       := christusComprehensorHumanitas ≠ petrusViator
  statusCorporisChristiInPassionisTempore := StatusViae.inVia
  statusAnimaeChristi                     := StatusViae.comprehensorBeatus
  christusNobisMeruitSalutem              := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  gratiaCapitisInChristo                  := christusComprehensorHumanitas.graceAndHabits.charity = true
  solidaritasCorporisMystici              := petrusViator ∈ Ω₀.agents
  christusSubiectusPatriSecundumHumanam       := omega0Ontologia.habetPotentiamPass (.homo christusComprehensorHumanitas)
  christusSubiectusPatriSecundumDivinam       := omega0Ontologia.inhaerentiaActualis .deusActusPurus
  christusSubiectusSibiSecundumHumanamDivinae := christusComprehensorHumanitas.ecclesialBonds.jurisdiction = true
  subiectioEtDominiumInSuppositoRationeNaturae := petrusViator.ecclesialBonds.jurisdiction = true
  christusSubiectusSibiSecundumEandemNaturam  := christusComprehensorHumanitas.statusViae = .inVia
  convenitChristoOrare                         := Ω₀.eucharistia = true
  oratioEstExplicatioVoluntatisApudDeum        := Ω₀.dimensioSust = true
  christusOratSecundumHumanamNaturam           := omega0Ontologia.materiaPrima (.homo christusComprehensorHumanitas)
  sensualitasElicitOrationem                   := paulusViator.graceAndHabits.infusedVirtues = true
  ratioOratProSensualitate                     := (stepGratia paulusViator).graceAndHabits.charity = true
  convenitChristoOrareProSeipso                := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  christusOratProGloriaResurrectionis          := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  christusExprimitAffectumSensualitatisSubord  := paulusViator.graceAndHabits.synderesis = true
  omnisOratioChristiExaudita                   := (stepActus petrusViator false true).characters = petrusViator.characters
  oratioProprieExprimitVoluntatemUtRatio       := petrusViator.characters.baptism = true
  voluntasUtRatioSemperConcordatDeo            := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  convenitChristoEsseSacerdotem                := Ω₀.eucharistia = true
  sacerdosEstMediatorDeiEtPopuli               := petrusViator.characters.orders = some .presbyter
  christusSacerdosSecundumHumanamNaturam       := omega0Ontologia.formaSubstantialis (.homo christusComprehensorHumanitas)
  christusIdemSacerdosEtHostia                 := christusComprehensorHumanitas.graceAndHabits.charity = true
  sacrificiumVisibileSignumInvisibilis         := omega0Ontologia.aptitudoAdSubiectum .habitusQualitasInhaerens
  hostiaImmaculataSinePeccato                  := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  effectusSacerdotiiExpiatioPeccatorum         := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  deletioMaculaeCulpaePerGratiam               := (stepGratia paulusViator).graceAndHabits.charity = true
  remissioReatusPoenaePerSatisfactionem        := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  effectusSacerdotiiPertinetPrimarioAdAlios    := paulusViator ∈ Ω₀.agents
  christusNullumHabuitPeccatumExpiandum        := christusComprehensorHumanitas.graceAndHabits.synderesis = true
  sacerdotiumChristiInAeternum                 := (stepMors christusComprehensorHumanitas .comprehensorBeatus).statusViae = .comprehensorBeatus
  oblatioSacrificiiSemelTransiens              := Ω₀.dimensioSust = true
  consummatioSacrificiiAeterna                 := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  sacerdotiumSecundumOrdinemMelchisedech       := Ω₀.eucharistia = true
  sacerdotiumLegisVeterisFiguraChristi         := omega0Ontologia.materiaPrima .corpusNaturaleLapideum
  melchisedechFiguraEucharistiaeEtAeternitatis := omega0Ontologia.formaSubstantialis .corpusNaturaleLapideum
  obiectioHold       := fun _ _ => petrusViator = paulusViator
  sedContraHold      := fun _ _ => Ω₀.eucharistia = true
  sedContraQualified := fun _ _ => Ω₀.dimensioSust = true
  respondeoHold      := fun _ => petrusViator ≠ paulusViator
  responsioHold      := fun _ _ => Ω₀.eucharistia = true
  nexusResolvit      := fun n =>
    match n.target, n.resIndex with
    | .obiectio 3, some _ =>
      n.articulus ≠ id_III_q19_a2 ∧
      n.articulus ≠ id_III_q21_a4 ∧
      n.articulus ≠ id_III_q22_a5
    | _, _ => Ω₀.eucharistia = true

/-! ### Mutant 1: Monothelitism (`III.q18.a1` `OBJ_1..3`) -/

/-- Counter-position (Monothelitism): Christ has only one will (`unaTantumVoluntasInChristo`),
denying two wills (`duaeVoluntatesInChristo`). -/
def MUT_Monothelitism_UnaVoluntas (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.unaTantumVoluntasInChristo ∧ ¬ M.duaeVoluntatesInChristo

theorem MUT_Monothelitism_UnaVoluntas_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Monothelitism_UnaVoluntas M := by
  intro M hB hMut
  exact hMut.2 (doctrina_III_Q18_Q22_completa M hB).1

theorem MUT_Monothelitism_UnaVoluntas_counterfeit_sat :
    ∃ M_counter, MUT_Monothelitism_UnaVoluntas M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              duaeVoluntatesInChristo := petrusViator = paulusViator
              unaTantumVoluntasInChristo := christusComprehensorHumanitas.statusViae = .comprehensorBeatus },
          ⟨rfl, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact omega0_non_trivial_agents (doctrina_III_Q18_Q22_completa _ hB).1

/-! ### Mutant 2: Monenergism (`III.q19.a1` `OBJ_1..5`) -/

/-- Counter-position (Monenergism): Christ has only one operation (`unaTantumOperatioInChristo`),
denying distinct divine and human operations. -/
def MUT_Monenergism_UnaOperatio (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.unaTantumOperatioInChristo ∧ ¬ M.duaeOperationesDivinitatisEtHumanitatis

theorem MUT_Monenergism_UnaOperatio_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Monenergism_UnaOperatio M := by
  intro M hB hMut
  exact hMut.2 (doctrina_III_Q18_Q22_completa M hB).2.2.1

theorem MUT_Monenergism_UnaOperatio_counterfeit_sat :
    ∃ M_counter, MUT_Monenergism_UnaOperatio M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              duaeOperationesDivinitatisEtHumanitatis := petrusViator = paulusViator
              unaTantumOperatioInChristo := christusComprehensorHumanitas.statusViae = .comprehensorBeatus },
          ⟨rfl, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact omega0_non_trivial_agents (doctrina_III_Q18_Q22_completa _ hB).2.2.1

/-! ### Mutant 3: Objection of Contrariety of Wills (`III.q18.a6` `OBJ_1..3`) -/

/-- Objection (`III.q18.a6`): Alleged contrariety of wills (`contrarietasVoluntatumInChristo`)
and opposition in the same power and respect. -/
def OBJ_Q18_A6_ContrarietasVoluntatum (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.contrarietasVoluntatumInChristo ∧ M.oppositioInEodemEtSecundumIdem

theorem OBJ_Q18_A6_ContrarietasVoluntatum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q18_A6_ContrarietasVoluntatum M := by
  intro M hB hMut
  exact (doctrina_III_Q18_Q22_completa M hB).2.1 hMut.1

theorem OBJ_Q18_A6_ContrarietasVoluntatum_counterfeit_sat :
    ∃ M_counter, OBJ_Q18_A6_ContrarietasVoluntatum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              contrarietasVoluntatumInChristo := Ω₀.eucharistia = true
              oppositioInEodemEtSecundumIdem := Ω₀.dimensioSust = true }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (doctrina_III_Q18_Q22_completa _ hB).2.1 rfl

/-! ### Mutant 4: Arian Subordinationism (`III.q20.a1` `OBJ_1..3`) -/

/-- Counter-position (Arian subordinationism): Christ is subject to the Father according to
His divine nature (`christusSubiectusPatriSecundumDivinam`) and `simpliciter`. -/
def MUT_Arianism_SubiectioDivina (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.christusSubiectusPatriSecundumDivinam ∧ M.predSubiectioPatri.simpliciter M.christus

theorem MUT_Arianism_SubiectioDivina_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Arianism_SubiectioDivina M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, _, hQ20, _, _⟩
  exact hQ20.1.2.1 hMut.1

theorem MUT_Arianism_SubiectioDivina_counterfeit_sat :
    ∃ M_counter, MUT_Arianism_SubiectioDivina M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              christusSubiectusPatriSecundumDivinam := Ω₀.eucharistia = true
              predSubiectioPatri := ⟨fun _ => Ω₀.dimensioSust = true, fun _ _ => Ω₀.eucharistia = true⟩ },
          ⟨rfl, rfl⟩, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, _, hQ20, _, _⟩
  exact hQ20.1.2.1 rfl

/-! ### Mutant 5: Objection Against Eternal Priesthood (`III.q22.a5` `OBJ_1..3`) -/

/-- Objection (`III.q22.a5`): Christ's priesthood is merely temporal because the sacrifice
of the Cross was offered once, denying `sacerdotiumChristiInAeternum`. -/
def OBJ_Q22_A5_SacerdotiumTemporarium (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  ¬ M.sacerdotiumChristiInAeternum ∧ M.oblatioSacrificiiSemelTransiens

theorem OBJ_Q22_A5_SacerdotiumTemporarium_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q22_A5_SacerdotiumTemporarium M := by
  intro M hB hMut
  exact hMut.1 (doctrina_III_Q18_Q22_completa M hB).2.2.2.2.2.2.2.1

theorem OBJ_Q22_A5_SacerdotiumTemporarium_counterfeit_sat :
    ∃ M_counter, OBJ_Q22_A5_SacerdotiumTemporarium M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              sacerdotiumChristiInAeternum := petrusViator = paulusViator
              oblatioSacrificiiSemelTransiens := Ω₀.dimensioSust = true },
          ⟨omega0_non_trivial_agents, rfl⟩, ?_⟩
  intro hB
  exact omega0_non_trivial_agents (doctrina_III_Q18_Q22_completa _ hB).2.2.2.2.2.2.2.1

/-! ### Mutant 6: Objection Against Unfailing Efficacy of Christ's Prayer (`III.q21.a4` `OBJ_1..4`) -/

/-- Objection (`III.q21.a4`): Christ's prayer was not always heard (`¬ omnisOratioChristiExaudita`). -/
def OBJ_Q21_A4_OratioNonExaudita (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  ¬ M.omnisOratioChristiExaudita

theorem OBJ_Q21_A4_OratioNonExaudita_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q21_A4_OratioNonExaudita M := by
  intro M hB hMut
  exact hMut (doctrina_III_Q18_Q22_completa M hB).2.2.2.2.2.1

theorem OBJ_Q21_A4_OratioNonExaudita_counterfeit_sat :
    ∃ M_counter, OBJ_Q21_A4_OratioNonExaudita M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with omnisOratioChristiExaudita := petrusViator = paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact omega0_non_trivial_agents (doctrina_III_Q18_Q22_completa _ hB).2.2.2.2.2.1

end FormalSumma.Mutants.III_Q18_Q22_DeIncarnationeMutants
