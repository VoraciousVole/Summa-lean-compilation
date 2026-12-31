import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Veritas", "Mendacium", "Intentio", "ObiectumMorale", "FinisOperantis", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "Amicitia", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "MediumRationis", "MediumRei"]
@english_summary "Constructive Ω₀ semantic model witness for ST II-II qq. 110-114 (De Iustitia: lying including q110.a3 ad 4, dissimulation, hypocrisy, boasting, irony, and friendliness/affability), grounding witnessState directly in CanonicalThomisticUniverse Ω₀, omega0OrdoModalis, omega0Ontologia, petrusViator, paulusViator, and CorridorProjection (omega0ActusMendaciumOfficiosum, omega0HabitusCaritas, omega0HabitusIustitiaAcquisitaSineCaritate) with rfl unification and full RespondeoBody proof."
-/
namespace FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia
open FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

/-- Canonical Thomistic universe `Ω₀` instantiating the model domain. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Accidental communicative acts and social-justice habits inhering in `Ω₀` rational agents. -/
inductive FibraVeritatis where
  | actFalsitasMaterialisPetri
  | actMendaciumPerniciosumPauli
  | actMendaciumOfficiosumPauli
  | actMendaciumIocosumPauli
  | actOccultatioPrudensPetri
  | actSimulatioVanaPauli
  | actHypocrisisSineSanctitatePauli
  | actIactantiaContraCaritatemPauli
  | actIactantiaVanaPauli
  | actIroniaVanaPauli
  | actTaciturnitasModestaPetri
  | actConvictusAffabilisPetri
  | habitusAffabilitasInfusaPetri
  | habitusAffabilitasAcquisitaPauli
  | habitusIustitiaLegalisPauli
  deriving DecidableEq, Repr

/-- First-order carrier extending `EntitasUniversi` with accidental act and habit fibers grounded in `Ω₀`. -/
inductive CarrierVeritatis where
  | univ (e : EntitasUniversi)
  | fibra (f : FibraVeritatis)
  deriving DecidableEq, Repr

/-- Civic state of `paulusViator` after acquiring natural civic justice/affability without infused charity (`ST II-II, q. 23, a. 7`). -/
def paulusCivicusSineCaritate : RationalAgentState := stepActus paulusViator true false

/--
@non_trivial_witness
Non-triviality of `witnessUniverse` (`|D| > 1`): `petrusViator` and `paulusViator` are distinct
rational agents in `witnessUniverse.agents`, `omega0Ontologia` separates distinct ontological grades,
and `CorridorProjection.omega0_corridor_separation` certifies cross-treatise corridor separation.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) ∧
    estActusMalusSimpliciter omega0ActusMendaciumOfficiosum ∧
    ¬ estActusBonusSimpliciter omega0ActusMendaciumOfficiosum := by
  refine ⟨omega0_non_trivial_agents, ?_, rfl, ?_,
    omega0_corridor_separation.2.1, omega0_corridor_separation.2.2.1⟩
  · decide
  · simp [omega0Ontologia]

private def modelQualitasObiecti : ObiectumManifestationis → QualitasMoralis
  | .enuntiatioContraMentem            => omega0ActusMendaciumOfficiosum.qualObiecti
  | .significatioFactiContraMentem     => .malum
  | .simulatioPersonaeSanctitatis      => .malum
  | .extollentiaVerborumSupraSe        => .malum
  | .deiectioVerborumFalsaSubSe        => .malum
  | .enuntiatioFalsaPutataVera         => .indifferensInSpecie
  | .occultatioVeritatisPrudens        => omega0ActusDefensioLicita.qualObiecti
  | .taciturnitasModestaMaiorum        => .bonum
  | .convictusVerborumEtFactorumDecens => .bonum

private def modelObiectumOf : CarrierVeritatis → ObiectumManifestationis
  | .fibra .actFalsitasMaterialisPetri       => .enuntiatioFalsaPutataVera
  | .fibra .actMendaciumPerniciosumPauli     => .enuntiatioContraMentem
  | .fibra .actMendaciumOfficiosumPauli      => .enuntiatioContraMentem
  | .fibra .actMendaciumIocosumPauli         => .enuntiatioContraMentem
  | .fibra .actOccultatioPrudensPetri        => .occultatioVeritatisPrudens
  | .fibra .actSimulatioVanaPauli            => .significatioFactiContraMentem
  | .fibra .actHypocrisisSineSanctitatePauli => .simulatioPersonaeSanctitatis
  | .fibra .actIactantiaContraCaritatemPauli => .extollentiaVerborumSupraSe
  | .fibra .actIactantiaVanaPauli            => .extollentiaVerborumSupraSe
  | .fibra .actIroniaVanaPauli               => .deiectioVerborumFalsaSubSe
  | .fibra .actTaciturnitasModestaPetri      => .taciturnitasModestaMaiorum
  | _                                        => .convictusVerborumEtFactorumDecens

private def modelFinisOf : CarrierVeritatis → FinisManifestationis
  | .fibra .actMendaciumPerniciosumPauli     => .nocumentumContraCaritatem
  | .fibra .actMendaciumOfficiosumPauli      => .liberatioProximiAPericulo
  | .fibra .actMendaciumIocosumPauli         => .delectatioIocosaLevis
  | .fibra .actOccultatioPrudensPetri        => .liberatioProximiAPericulo
  | .fibra .actSimulatioVanaPauli            => .vanitasOstentationisSineContemptu
  | .fibra .actHypocrisisSineSanctitatePauli => .inanisGloriaVelLucrum
  | .fibra .actIactantiaContraCaritatemPauli => .nocumentumContraCaritatem
  | .fibra .actIactantiaVanaPauli            => .vanitasOstentationisSineContemptu
  | .fibra .actIroniaVanaPauli               => .fugaMolestiaeSocialis
  | _                                        => .rectitudoVeritatisEtAmicitiae

private def modelAgensOf : CarrierVeritatis → CarrierVeritatis
  | .fibra .actFalsitasMaterialisPetri
  | .fibra .actOccultatioPrudensPetri
  | .fibra .actTaciturnitasModestaPetri
  | .fibra .actConvictusAffabilisPetri  => .univ (.homo petrusViator)
  | _                                   => .univ (.homo omega0ActusMendaciumOfficiosum.agens)

private def modelEstActus : CarrierVeritatis → Prop
  | .fibra .habitusAffabilitasInfusaPetri
  | .fibra .habitusAffabilitasAcquisitaPauli
  | .fibra .habitusIustitiaLegalisPauli => False
  | .fibra _ => petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  | .univ _  => False

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis"]
@english_summary "Constructive II_II_Q110_Q114_DeIustitiaState CarrierVeritatis grounded directly in Ω₀, omega0OrdoModalis, omega0Ontologia, petrusViator, paulusViator, and CorridorProjection."
-/
def witnessState : II_II_Q110_Q114_DeIustitiaState CarrierVeritatis where
  ip          := defaultIP
  ordoModalis := omega0OrdoModalis

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo

  estActusManifestativus := modelEstActus
  actusCorridor := fun x => {
    agens                := modelAgensOf x
    genus                := omega0ActusMendaciumOfficiosum.genus
    obiectumExterius     := modelObiectumOf x
    finisOperantis       := modelFinisOf x
    qualObiecti          := modelQualitasObiecti (modelObiectumOf x)
    qualCircumstantiae   := omega0ActusMendaciumOfficiosum.qualCircumstantiae
    qualFinis            := match modelFinisOf x with
                            | .nocumentumContraCaritatem | .inanisGloriaVelLucrum | .deceptioCallidaProximi => .malum
                            | _ => omega0ActusMendaciumOfficiosum.qualFinis
    modusEffectus        := omega0ActusMendaciumOfficiosum.modusEffectus
    conscientia          := omega0ActusMendaciumOfficiosum.conscientia
    sequiturConscientiam := omega0ActusMendaciumOfficiosum.sequiturConscientiam
    proportioDebita      := omega0ActusMendaciumOfficiosum.proportioDebita
  }
  fertInMateriamIndebitam := fun o => modelQualitasObiecti o = .malum
  qualitasObiecti := modelQualitasObiecti
  causalitasMalitiaeObiecti := fun o =>
    if modelQualitasObiecti o == .malum then .perSe else .perAccidens
  ratioFormalisObiecti := fun o =>
    match o with
    | .enuntiatioFalsaPutataVera         => ratioFalsitasMaterialis
    | .enuntiatioContraMentem            => ratioFalsitasFormalis
    | .significatioFactiContraMentem     => ratioSimulatioCommunis
    | .simulatioPersonaeSanctitatis      => ratioHypocrisis
    | .extollentiaVerborumSupraSe        => ratioIactantia
    | .deiectioVerborumFalsaSubSe        => ratioIronia
    | .occultatioVeritatisPrudens        => ratioOccultatioPrudens
    | .taciturnitasModestaMaiorum        => ratioOccultatioPrudens
    | .convictusVerborumEtFactorumDecens => ratioAffabilitasDecens
  ordoAdVeritatem := fun o =>
    match o with
    | .enuntiatioContraMentem
    | .significatioFactiContraMentem
    | .simulatioPersonaeSanctitatis      => .contrarietasSigniAdMentem
    | .extollentiaVerborumSupraSe        => .excessusSupraVerum
    | .deiectioVerborumFalsaSubSe        => .defectusCitraVerum
    | _                                  => .adaequatioSigniEtVeri
  distManifestationis := {
    idemRe           := fun a b => a = b ∧ omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
    differensRatione := fun a b => a ≠ b
  }

  estMendacium := fun x =>
    modelEstActus x ∧ modelObiectumOf x = .enuntiatioContraMentem
  actusFalsitatisMaterialis := .fibra .actFalsitasMaterialisPetri
  exemplarMendaciiTeleologici := fun s =>
    match s with
    | .perniciosum => .fibra .actMendaciumPerniciosumPauli
    | .officiosum  => .fibra .actMendaciumOfficiosumPauli
    | .iocosum     => .fibra .actMendaciumIocosumPauli
  exemplarMendaciiEssentialis := fun s =>
    match s with
    | .iactantia => .fibra .actIactantiaVanaPauli
    | .ironia    => .fibra .actIroniaVanaPauli
  classificatioTeleologica := fun f =>
    match f with
    | .nocumentumContraCaritatem => some .perniciosum
    | .liberatioProximiAPericulo => some .officiosum
    | .delectatioIocosaLevis     => some .iocosum
    | _                          => none
  actusOccultationisPrudentis := .fibra .actOccultatioPrudensPetri
  opponiturCaritati := fun x =>
    (x = .fibra .actMendaciumPerniciosumPauli ∨
     x = .fibra .actHypocrisisSineSanctitatePauli ∨
     x = .fibra .actIactantiaContraCaritatemPauli) ∧
    (stepActus petrusViator false true).graceAndHabits.charity = false
  estPeccatumMortaleQual := {
    simpliciter := fun x =>
      modelEstActus x ∧
      ((x = .fibra .actMendaciumPerniciosumPauli ∨
        x = .fibra .actHypocrisisSineSanctitatePauli ∨
        x = .fibra .actIactantiaContraCaritatemPauli) ∧
       (stepActus petrusViator false true).graceAndHabits.charity = false)
    secundumQuid := fun r x =>
      paulusViator.statusViae = .inVia ∧
      ((r = .perAccidensExScandaloVelFineContraCaritatem ∧
         (x = .fibra .actMendaciumOfficiosumPauli ∨ x = .fibra .actMendaciumIocosumPauli)) ∨
       (r = .exFineContraCaritatemInSimulatione ∧ x = .fibra .actSimulatioVanaPauli) ∨
       (r = .exContemptuDeiVelNocumentoProximi ∧ x = .fibra .actIactantiaVanaPauli) ∨
       (r = .exDeceptioneCallidaInIronia ∧ x = .fibra .actIroniaVanaPauli))
  }

  estSimulatio := fun x =>
    modelEstActus x ∧
    (modelObiectumOf x = .significatioFactiContraMentem ∨
     modelObiectumOf x = .simulatioPersonaeSanctitatis)
  estHypocrisis := fun x =>
    modelEstActus x ∧ modelObiectumOf x = .simulatioPersonaeSanctitatis
  actusSimulationisCommunisVanae    := .fibra .actSimulatioVanaPauli
  actusHypocrisisSineCuraSanctitatis := .fibra .actHypocrisisSineSanctitatePauli
  ordoOppositionisVeritati          := fun _ => .perSe
  ordoHypocrisisAdSuperbiam         := fun _ => .perAccidens

  mensuraPrimariaVeritatis       := fun m => m == .secundumRemInSe
  actusIactantiaeContraCaritatem := .fibra .actIactantiaContraCaritatemPauli
  actusIactantiaeExSolaVanitate  := .fibra .actIactantiaVanaPauli
  actusIroniaeExFugaMolestiae    := .fibra .actIroniaVanaPauli
  actusTaciturnitatisModestae    := .fibra .actTaciturnitasModestaPetri
  graviusInterIactantiamEtIroniam := {
    simpliciter  := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
    secundumQuid := fun ax x =>
      (ax = .exMotivoOrdinarioPerSe ∧ x = .fibra .actIactantiaVanaPauli) ∨
      (ax = .exDeceptioneCallidaPerAccidens ∧ x = .fibra .actIroniaVanaPauli)
  }
  modusComparataeGravitatis := fun ax =>
    match ax with
    | .exMotivoOrdinarioPerSe        => .perSe
    | .exDeceptioneCallidaPerAccidens => .perAccidens

  estHabitusAffabilitatis := fun h =>
    (h = .fibra .habitusAffabilitasInfusaPetri ∧ petrusViator.graceAndHabits.infusedVirtues = true) ∨
    (h = .fibra .habitusAffabilitasAcquisitaPauli ∧ paulusCivicusSineCaritate.graceAndHabits.acquiredJustice = true)
  habitusPerfectusAffabilitatis             := .fibra .habitusAffabilitasInfusaPetri
  habitusAcquisitusAffabilitatisSineCaritate := .fibra .habitusAffabilitasAcquisitaPauli
  habitusIustitiaeLegalis                   := .fibra .habitusIustitiaLegalisPauli
  habitusCorridor := fun h =>
    match h with
    | .fibra .habitusAffabilitasInfusaPetri => {
        subiectum       := .univ (.homo omega0HabitusCaritas.subiectum)
        facultas        := .voluntasAdAlterum
        ratioFormalis   := ratioAffabilitasDecens
        origo           := omega0HabitusCaritas.origo
        medium          := omega0HabitusCaritas.medium
        habetCaritatem  := omega0HabitusCaritas.habetCaritatem
        habetPrudentiam := omega0HabitusCaritas.habetPrudentiam
      }
    | .fibra .habitusAffabilitasAcquisitaPauli => {
        subiectum       := .univ (.homo omega0HabitusIustitiaAcquisitaSineCaritate.subiectum)
        facultas        := .voluntasAdAlterum
        ratioFormalis   := ratioAffabilitasDecens
        origo           := omega0HabitusIustitiaAcquisitaSineCaritate.origo
        medium          := .mediumRationis
        habetCaritatem  := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
        habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam
      }
    | _ => {
        subiectum       := .univ (.homo omega0HabitusIustitiaAcquisitaSineCaritate.subiectum)
        facultas        := .voluntasAdAlterum
        ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo           := omega0HabitusIustitiaAcquisitaSineCaritate.origo
        medium          := omega0HabitusIustitiaAcquisitaSineCaritate.medium
        habetCaritatem  := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
        habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam
      }
  genusPartisIustitiae := fun h =>
    if h == .fibra .habitusIustitiaLegalisPauli then .cardinalisPrincipalis else .parsPotentialisAnnexa
  debitumRedditum := fun h =>
    if h == .fibra .habitusIustitiaLegalisPauli then .debitumLegaleStrictum else .debitumHonestatisMorale
  ceditPropterMaiusBonumCorrectionis := fun h =>
    (h = .fibra .habitusAffabilitasInfusaPetri ∨ h = .fibra .habitusAffabilitasAcquisitaPauli) ∧
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  lexConvictusSocialis := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune       := witnessUniverse.agents.length > 1
    aCuraCommunitatis    := petrusViator ∈ witnessUniverse.agents
    promulgatio          := paulusViator ∈ witnessUniverse.agents
    praecipit            := fun x => x = .fibra .actConvictusAffabilisPetri
  }
  actusConvictusAffabilis := .fibra .actConvictusAffabilisPetri

/-- Definitional `rfl` unification between `witnessState`'s officious rescue lie and
    `CorridorProjection.omega0ActusMendaciumOfficiosum` across all `ActusCorridorSpec` moral axes. -/
theorem witness_officious_lie_eq_corridor_projection :
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).agens =
      .univ (.homo omega0ActusMendaciumOfficiosum.agens) ∧
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).genus =
      omega0ActusMendaciumOfficiosum.genus ∧
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).qualObiecti =
      omega0ActusMendaciumOfficiosum.qualObiecti ∧
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).qualCircumstantiae =
      omega0ActusMendaciumOfficiosum.qualCircumstantiae ∧
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).qualFinis =
      omega0ActusMendaciumOfficiosum.qualFinis ∧
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).modusEffectus =
      omega0ActusMendaciumOfficiosum.modusEffectus ∧
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).conscientia =
      omega0ActusMendaciumOfficiosum.conscientia ∧
    (witnessState.actusCorridor (witnessState.exemplarMendaciiTeleologici .officiosum)).sequiturConscientiam =
      omega0ActusMendaciumOfficiosum.sequiturConscientiam :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem witness_corridor : CorridorSemioticaSound witnessState := by
  refine ⟨fun _ _ => ⟨rfl, rfl⟩, ?_,
    rfl, rfl, rfl, rfl, rfl,
    fun h => QualitasMoralis.noConfusion h,
    fun h => QualitasMoralis.noConfusion h, rfl,
    fun h => QualitasMoralis.noConfusion h, rfl,
    fun h => QualitasMoralis.noConfusion h, rfl⟩
  intro o ho; cases o <;> first | exact ⟨rfl, rfl⟩ | exact QualitasMoralis.noConfusion ho

private theorem witness_q110 : Q110Doctrina witnessState := by
  dsimp only [Q110Doctrina, witnessState]
  refine ⟨⟨fun _ => Iff.rfl, ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl, ?_⟩,
    ⟨rfl, rfl, rfl, rfl, ?_, ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨fun _ => Iff.rfl, ⟨Or.inl rfl, rfl⟩, ?_, ?_,
      ⟨rfl, Or.inl ⟨rfl, Or.inl rfl⟩⟩, ⟨rfl, Or.inl ⟨rfl, Or.inr rfl⟩⟩⟩⟩
  · intro x hx
    refine ⟨⟨rfl, rfl⟩, ?_⟩
    intro hEq; rw [← hEq] at hx
    exact ObiectumManifestationis.noConfusion hx.2
  · intro s; cases s <;> exact ⟨⟨rfl, rfl⟩, rfl⟩
  · rintro ⟨h | h | h, _⟩ <;> injection h with hf <;> exact FibraVeritatis.noConfusion hf
  · rintro ⟨h | h | h, _⟩ <;> injection h with hf <;> exact FibraVeritatis.noConfusion hf

private theorem witness_q111 : Q111Doctrina witnessState := by
  dsimp only [Q111Doctrina, witnessState]
  refine ⟨⟨fun _ => Iff.rfl, rfl, rfl⟩,
    ⟨fun _ => Iff.rfl, ⟨rfl, rfl⟩, rfl, rfl, ⟨rfl, rfl⟩, rfl, rfl,
      ⟨rfl, rfl⟩, fun h => by injection h with hf; exact FibraVeritatis.noConfusion hf⟩,
    fun _ _ => ⟨rfl, rfl⟩,
    ⟨⟨Or.inr (Or.inl rfl), rfl⟩, ?_, ⟨rfl, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩⟩⟩
  rintro ⟨h | h | h, _⟩ <;> injection h with hf <;> exact FibraVeritatis.noConfusion hf

private theorem witness_q112_q113 : Q112EtQ113Doctrina witnessState := by
  dsimp only [Q112EtQ113Doctrina, witnessState]
  refine ⟨⟨rfl, rfl, rfl, rfl⟩,
    ⟨⟨rfl, rfl⟩, rfl, rfl, ⟨Or.inr (Or.inr rfl), rfl⟩, ⟨rfl, rfl⟩, rfl, rfl, rfl, ?_,
      ⟨rfl, Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))⟩⟩,
    ⟨⟨rfl, rfl⟩, rfl, rfl, rfl, ?_, ⟨rfl, Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))⟩,
      ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨⟨rfl, rfl⟩, fun h => by injection h with hf; exact FibraVeritatis.noConfusion hf,
      by simp [omega0Ontologia, gradusOf], Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, rfl⟩, rfl, rfl⟩⟩
  · rintro ⟨h | h | h, _⟩ <;> injection h with hf <;> exact FibraVeritatis.noConfusion hf
  · rintro ⟨h | h | h, _⟩ <;> injection h with hf <;> exact FibraVeritatis.noConfusion hf
  · rintro (⟨_, h⟩ | ⟨h, _⟩)
    · injection h with hf; exact FibraVeritatis.noConfusion hf
    · exact AxisGravitatisIactantiaeEtIroniae.noConfusion h

private theorem witness_q114 : Q114Doctrina witnessState := by
  dsimp only [Q114Doctrina, witnessState]
  refine ⟨⟨Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, ?_, ?_, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, ⟨rfl, by decide, by simp [witnessUniverse, Ω₀], by simp [witnessUniverse, Ω₀]⟩,
      rfl, ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> injection h with hf <;> exact FibraVeritatis.noConfusion hf
  · intro h hh
    rcases hh with ⟨rfl, _⟩ | ⟨rfl, _⟩
    · exact ⟨rfl, rfl, rfl, rfl, rfl, ⟨Or.inl rfl, rfl⟩, ⟨Or.inl rfl, rfl⟩, id⟩
    · exact ⟨rfl, rfl, rfl, rfl, rfl, ⟨Or.inr rfl, rfl⟩, ⟨Or.inr rfl, rfl⟩, id⟩

/--
@provenance st_id="II-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas"]
@english_summary "@non_trivial_witness: Proof that the Ω₀-grounded witnessState satisfies the full adjudicated RespondeoBody across ST II-II qq. 110-114."
-/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl⟩,
   defaultIP_all_hold,
   witness_corridor,
   witness_q110,
   witness_q111,
   witness_q112_q113,
   witness_q114⟩

end FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel
