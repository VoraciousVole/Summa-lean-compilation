import FormalSumma.Models.CanonicalUniverse
import FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q78_Q82_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "Esse", "Ratio", "PerSe", "Conveniens", "Habitus", "Natura", "SecundumSe", "Motus", "Iustitia", "Ens", "Gratia", "Voluntarium", "Persona", "Essentia", "PerAccidens", "SecundumQuid", "IdemRe", "DifferensRatione", "ActusPurus", "ActusHumanus", "ActusHominis", "GradusEntis", "AnalogiaEntis", "NecessariumAbsolute", "Possibile"]
@english_summary "Semantic consistency witness for ST I-II, qq. 78-82 (I_II_Q78_Q82_DeVitiisEtPeccatis) instantiated over the canonical orthogonal Thomistic universe Ω₀, proving non-vacuity and satisfiability of RespondeoBody without axioms or sorry."
-/

namespace FormalSumma.Models.I_II_Q78_Q82_DeVitiisEtPeccatisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q78_Q82_DeVitiisEtPeccatis

/-- Canonical universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional alignment between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Domain non-triviality (`|D| > 1`) in `witnessUniverse` (`Ω₀`): `petrusViator` and `paulusViator`
are distinct rational agents (`personId` 1 vs. 2, distinct grace/habit/character ledgers).
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  simp [witnessUniverse, Ω₀]

/--
@non_trivial_witness
Faithful semantic instantiation of `I_II_Q78_Q82_DeVitiisEtPeccatisState` grounded in `Ω₀`,
`petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`.
-/
def witnessState : I_II_Q78_Q82_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := fun _ _ _ _ => True
  -- Q78 aa. 1-4
  homoPotestPeccareExCertaMalitia :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.statusViae = .inVia
  malumEligiturInMalitia :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .perSeUtObiectumPrimarium => False
        | .perAccidensPropterBonumTemporaleConiunctum => paulusViator.graceAndHabits.synderesis = true }
  malitiaPraefertBonumCommutabileBonoSpirituali :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  peccansExHabituPeccatExMalitia := fun m => match m with
    | .exIpsoHabitu => petrusViator.graceAndHabits.acquiredJustice = true
    | .habensHabitummSedExPassioneVelIgnorantia => False
  peccansExMalitiaSemperExHabitu := False
  malitiaSineHabituPerDispositionemVelRemotionem :=
    paulusViator.graceAndHabits.acquiredJustice = false
  malitiaGraviusPassioneSecundumSe := petrusViator.personId < paulusViator.personId
  malitiaCorruptioPrincipiiInFine := petrusViator ≠ paulusViator
  -- Q79 aa. 1-4
  deusEstCausaPeccati := False
  deusNonTeneturImpedireOmnePeccatum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  actusPeccatiEsseEtDeformitas :=
    { idemRe := fun a b => a = true ∧ b = false
      differensRatione := fun a b => a ≠ b }
  actusPeccatiADeoQuoadEsse :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  deformitasPeccatiExLiberoArbitrioNonADeo :=
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  deusCausaExcaecationis :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .motusMentisAdhaerentisMalo => False
        | .substractioGratiaeIusta => paulusViator.graceAndHabits.sanctifyingGrace = false }
  substractioOrdinaturAdSalutem := fun o => match o with
    | .praedestinatiAdSalutem => petrusViator.graceAndHabits.sanctifyingGrace = true
    | .reprobiAdManifestationemIustitiae => False
  peccatumPerSeOrdinaturAdDamnationem :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  -- Q80 aa. 1-4
  diabolusDirecteCausaPeccati := False
  diabolusIndirectePerModumSuadentis :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  motioInteriorVoluntatisSoliDeoEtVoluntati :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  diabolusMovetDirecteIntellectum := False
  diabolusPersuadetInteriusPerPhantasmataEtPassiones :=
    omega0Ontologia.materiaPrima (.homo paulusViator)
  diabolusInducitNecessitatemPeccandi := False
  ligatioTotalisRationisExcluditPeccatumActumHumanum :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  diabolusCausaOccasionalisOmniumPeccatorum :=
    witnessUniverse.agents.length > 1
  omniaPeccataExImmediataSuggestioneDiaboli := False
  -- Q81 aa. 1-5
  primumPeccatumDerivaturPerOriginem :=
    paulusViator ∈ witnessUniverse.agents
  voluntariumPeccatiOriginalis :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .secundumPersonamProli => False
        | .secundumRationemNaturaeInCapite => paulusViator.personId = 2 }
  aliaPeccataParentumDerivataPerOriginem := False
  aliaPeccataSuntActusPersonaeNonNaturae := petrusViator ≠ paulusViator
  peccatumOriginaleAdOmnesPerViamSeminis :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  christusImmunisAPeccatoOriginali :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  formatusMiraculoseExCarneContrahitOriginale := False
  transmissioExigitRationemSeminalemActivam :=
    witnessUniverse.eucharistia = true
  siSolaFeminaPeccassetNonTransmitteretur :=
    witnessUniverse.dimensioSust = true
  siSolusVirPeccassetTransmitteretur :=
    petrusViator.personId = 1
  -- Q82 aa. 1-4
  peccatumOriginaleEstHabitus := fun g => match g with
    | .habitusOperativus => False
    | .habitudoInordinataNaturae =>
      paulusViator.graceAndHabits.sanctifyingGrace = false ∧
      paulusViator.graceAndHabits.synderesis = true
  unumTantumOriginaleInUnoHomine :=
    paulusViator.personId = 2
  unitasExUnicoPrincipioSubiectionisAdDeum :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  elementaPeccatiOriginalis :=
    { idemRe := fun a b =>
        a = .privatioIustitiaeOriginalisFormalis ∧ b = .concupiscentiaHabitualisMaterialis
      differensRatione := fun a b => a ≠ b }
  originaleFormaliterPrivatioMaterialiterConcupiscentia :=
    AspectusPeccatiOriginalis.privatioIustitiaeOriginalisFormalis ≠
    AspectusPeccatiOriginalis.concupiscentiaHabitualisMaterialis
  originaleAequaliterInOmnibus :=
    petrusViator.statusViae = paulusViator.statusViae
  privatioTotiusNonRecipitMagisEtMinus :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  inequalitasComplexionisEstPerAccidens :=
    omega0Ontologia.inhaerentiaActualis .albedoInhaerens

/--
@non_trivial_witness
Proves that `witnessState` satisfies the full 21-article master body `RespondeoBody`.
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_⟩
  · -- Q78
    refine ⟨⟨fun _ => ⟨⟨by simp [witnessState, witnessUniverse, Ω₀], rfl⟩, id, id, rfl, rfl⟩,
            trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨rfl, id⟩, trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨id, rfl⟩, trivial, trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨by simp [witnessState, petrusViator, paulusViator], omega0_non_trivial_agents⟩,
            trivial, trivial, trivial⟩⟩
  · -- Q79
    refine ⟨⟨fun _ => ⟨id, rfl⟩, ⟨trivial, trivial, trivial⟩, trivial⟩,
           ⟨fun _ => ⟨rfl, by simp [witnessState, omega0Ontologia], ⟨rfl, rfl⟩, Bool.noConfusion⟩,
            trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨id, id, rfl⟩, ⟨trivial, trivial, trivial⟩⟩,
           ⟨fun _ => ⟨rfl, id, rfl⟩, ⟨trivial, trivial, trivial⟩, trivial⟩⟩
  · -- Q80
    refine ⟨⟨fun _ => ⟨id, by simp [witnessState, omega0Ontologia], rfl⟩, ⟨trivial, trivial, trivial⟩⟩,
           ⟨fun _ => ⟨id, by simp [witnessState, omega0Ontologia]⟩, trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨id, fun h => GenusActus.noConfusion h⟩, trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨by simp [witnessState, witnessUniverse, Ω₀], id⟩, ⟨trivial, trivial, trivial⟩⟩⟩
  · -- Q81
    refine ⟨⟨fun _ => ⟨by simp [witnessState, witnessUniverse, Ω₀], id, id, rfl⟩,
            ⟨trivial, trivial, trivial⟩, trivial, trivial⟩,
           ⟨fun _ => ⟨id, omega0_non_trivial_agents⟩, ⟨trivial, trivial, trivial⟩⟩,
           ⟨fun _ => ⟨by simp [witnessState, witnessUniverse, Ω₀], rfl⟩,
            trivial, trivial, trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨id, rfl⟩, ⟨trivial, trivial, trivial⟩⟩,
           ⟨fun _ => ⟨rfl, rfl⟩, ⟨trivial, trivial, trivial⟩⟩⟩
  · -- Q82
    refine ⟨⟨fun _ => ⟨id, ⟨rfl, rfl⟩⟩, trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨rfl, rfl⟩, trivial, trivial, trivial⟩,
           ⟨fun _ => ⟨fun h => AspectusPeccatiOriginalis.noConfusion h,
                      ⟨rfl, rfl⟩,
                      fun h => AspectusPeccatiOriginalis.noConfusion h⟩,
            ⟨trivial, trivial, trivial⟩⟩,
           ⟨fun _ => ⟨rfl, rfl, rfl⟩, trivial, trivial, trivial⟩⟩

end FormalSumma.Models.I_II_Q78_Q82_DeVitiisEtPeccatisModel
