import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "ObiectumMorale", "FinisOperantis", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis", "MediumRationis", "MediumRei", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Phase-5 D3_FIRST_ORDER_DEEP structural mutant suite for ST II-II qq. 110-114 (De Iustitia), grounded directly in Ω₀ (omega0OrdoModalis, omega0Ontologia, petrusViator, paulusViator) with zero *Model import and zero single bare-Prop flips. All 8 mutants construct genuine structural countermodels overriding ActusCorridorSpec, HabitusCorridorSpec, QualifiedPred, OrdoModalis, relational predicates, and Option Disputatio maps."
-/
namespace FormalSumma.Mutants.II_II_Q110_Q114_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia
open FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

/-- Independent carrier extending `EntitasUniversi` with communicative act/habit tokens for structural countermodels. -/
inductive LocusMutantis where
  | entitas (e : EntitasUniversi)
  | actFalsitasMaterialis
  | actMendaciumPerniciosum
  | actMendaciumOfficiosum
  | actMendaciumIocosum
  | actOccultatioPrudens
  | actSimulatioVana
  | actHypocrisisMortalis
  | actIactantiaContraCaritatem
  | actIactantiaVana
  | actIroniaVana
  | actTaciturnitasModesta
  | actConvictusAffabilis
  | habAffabilitasPerfecta
  | habAffabilitasAcquisita
  | habIustitiaLegalis
  deriving DecidableEq, Repr

/-- Modal collapse operator identifying `conveniens` with `necessariumAbsolute` (`q114.a2 ad 3` mutant). -/
private def collapsedOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

private def baseQualitasObiecti : ObiectumManifestationis → QualitasMoralis
  | .enuntiatioContraMentem
  | .significatioFactiContraMentem
  | .simulatioPersonaeSanctitatis
  | .extollentiaVerborumSupraSe
  | .deiectioVerborumFalsaSubSe => .malum
  | .enuntiatioFalsaPutataVera => .indifferensInSpecie
  | .occultatioVeritatisPrudens
  | .taciturnitasModestaMaiorum
  | .convictusVerborumEtFactorumDecens => .bonum

private def baseObiectumOf : LocusMutantis → ObiectumManifestationis
  | .actFalsitasMaterialis       => .enuntiatioFalsaPutataVera
  | .actMendaciumPerniciosum     => .enuntiatioContraMentem
  | .actMendaciumOfficiosum      => .enuntiatioContraMentem
  | .actMendaciumIocosum         => .enuntiatioContraMentem
  | .actOccultatioPrudens        => .occultatioVeritatisPrudens
  | .actSimulatioVana            => .significatioFactiContraMentem
  | .actHypocrisisMortalis       => .simulatioPersonaeSanctitatis
  | .actIactantiaContraCaritatem => .extollentiaVerborumSupraSe
  | .actIactantiaVana            => .extollentiaVerborumSupraSe
  | .actIroniaVana               => .deiectioVerborumFalsaSubSe
  | .actTaciturnitasModesta      => .taciturnitasModestaMaiorum
  | _                            => .convictusVerborumEtFactorumDecens

private def baseFinisOf : LocusMutantis → FinisManifestationis
  | .actMendaciumPerniciosum     => .nocumentumContraCaritatem
  | .actMendaciumOfficiosum      => .liberatioProximiAPericulo
  | .actMendaciumIocosum         => .delectatioIocosaLevis
  | .actOccultatioPrudens        => .liberatioProximiAPericulo
  | .actSimulatioVana            => .vanitasOstentationisSineContemptu
  | .actHypocrisisMortalis       => .inanisGloriaVelLucrum
  | .actIactantiaContraCaritatem => .nocumentumContraCaritatem
  | .actIactantiaVana            => .vanitasOstentationisSineContemptu
  | .actIroniaVana               => .fugaMolestiaeSocialis
  | _                            => .rectitudoVeritatisEtAmicitiae

private def baseEstActus : LocusMutantis → Prop
  | .entitas _
  | .habAffabilitasPerfecta | .habAffabilitasAcquisita | .habIustitiaLegalis => False
  | _ => petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

/-- Self-contained `Ω₀`-grounded baseline state for structural countermodel construction (zero `*Model` import). -/
private def baseCounterState : II_II_Q110_Q114_DeIustitiaState LocusMutantis where
  ip          := defaultIP
  ordoModalis := omega0OrdoModalis

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo

  estActusManifestativus := baseEstActus
  actusCorridor := fun x => {
    agens                := .entitas (.homo paulusViator)
    genus                := .actusHumanus
    obiectumExterius     := baseObiectumOf x
    finisOperantis       := baseFinisOf x
    qualObiecti          := baseQualitasObiecti (baseObiectumOf x)
    qualCircumstantiae   := .bonum
    qualFinis            := match baseFinisOf x with
                            | .nocumentumContraCaritatem | .inanisGloriaVelLucrum | .deceptioCallidaProximi => .malum
                            | _ => .bonum
    modusEffectus        := .perSeIntentum
    conscientia          := .recta
    sequiturConscientiam := true
    proportioDebita      := true
  }
  fertInMateriamIndebitam := fun o => baseQualitasObiecti o = .malum
  qualitasObiecti := baseQualitasObiecti
  causalitasMalitiaeObiecti := fun o =>
    if baseQualitasObiecti o == .malum then .perSe else .perAccidens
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
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }

  estMendacium := fun x =>
    baseEstActus x ∧ baseObiectumOf x = .enuntiatioContraMentem
  actusFalsitatisMaterialis := .actFalsitasMaterialis
  exemplarMendaciiTeleologici := fun s =>
    match s with
    | .perniciosum => .actMendaciumPerniciosum
    | .officiosum  => .actMendaciumOfficiosum
    | .iocosum     => .actMendaciumIocosum
  exemplarMendaciiEssentialis := fun s =>
    match s with
    | .iactantia => .actIactantiaVana
    | .ironia    => .actIroniaVana
  classificatioTeleologica := fun f =>
    match f with
    | .nocumentumContraCaritatem => some .perniciosum
    | .liberatioProximiAPericulo => some .officiosum
    | .delectatioIocosaLevis     => some .iocosum
    | _                          => none
  actusOccultationisPrudentis := .actOccultatioPrudens
  opponiturCaritati := fun x =>
    x = .actMendaciumPerniciosum ∨ x = .actHypocrisisMortalis ∨ x = .actIactantiaContraCaritatem
  estPeccatumMortaleQual := {
    simpliciter := fun x =>
      baseEstActus x ∧
      (x = .actMendaciumPerniciosum ∨ x = .actHypocrisisMortalis ∨ x = .actIactantiaContraCaritatem)
    secundumQuid := fun r x =>
      (r = .perAccidensExScandaloVelFineContraCaritatem ∧
        (x = .actMendaciumOfficiosum ∨ x = .actMendaciumIocosum)) ∨
      (r = .exFineContraCaritatemInSimulatione ∧ x = .actSimulatioVana) ∨
      (r = .exContemptuDeiVelNocumentoProximi ∧ x = .actIactantiaVana) ∨
      (r = .exDeceptioneCallidaInIronia ∧ x = .actIroniaVana)
  }

  estSimulatio := fun x =>
    baseEstActus x ∧
    (baseObiectumOf x = .significatioFactiContraMentem ∨
     baseObiectumOf x = .simulatioPersonaeSanctitatis)
  estHypocrisis := fun x =>
    baseEstActus x ∧ baseObiectumOf x = .simulatioPersonaeSanctitatis
  actusSimulationisCommunisVanae    := .actSimulatioVana
  actusHypocrisisSineCuraSanctitatis := .actHypocrisisMortalis
  ordoOppositionisVeritati          := fun _ => .perSe
  ordoHypocrisisAdSuperbiam         := fun _ => .perAccidens

  mensuraPrimariaVeritatis       := fun m => m == .secundumRemInSe
  actusIactantiaeContraCaritatem := .actIactantiaContraCaritatem
  actusIactantiaeExSolaVanitate  := .actIactantiaVana
  actusIroniaeExFugaMolestiae    := .actIroniaVana
  actusTaciturnitatisModestae    := .actTaciturnitasModesta
  graviusInterIactantiamEtIroniam := {
    simpliciter  := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
    secundumQuid := fun ax x =>
      (ax = .exMotivoOrdinarioPerSe ∧ x = .actIactantiaVana) ∨
      (ax = .exDeceptioneCallidaPerAccidens ∧ x = .actIroniaVana)
  }
  modusComparataeGravitatis := fun ax =>
    match ax with
    | .exMotivoOrdinarioPerSe        => .perSe
    | .exDeceptioneCallidaPerAccidens => .perAccidens

  estHabitusAffabilitatis := fun h =>
    h = .habAffabilitasPerfecta ∨ h = .habAffabilitasAcquisita
  habitusPerfectusAffabilitatis             := .habAffabilitasPerfecta
  habitusAcquisitusAffabilitatisSineCaritate := .habAffabilitasAcquisita
  habitusIustitiaeLegalis                   := .habIustitiaLegalis
  habitusCorridor := fun h => {
    subiectum       := .entitas (.homo petrusViator)
    facultas        := .voluntasAdAlterum
    ratioFormalis   := if h == .habIustitiaLegalis then ⟨"debitumLegaleAequale"⟩ else ratioAffabilitasDecens
    origo           := if h == .habAffabilitasPerfecta then .infususADeo else .acquisitusPerActus
    medium          := if h == .habIustitiaLegalis then .mediumRei else .mediumRationis
    habetCaritatem  := h == .habAffabilitasPerfecta
    habetPrudentiam := h == .habAffabilitasPerfecta
  }
  genusPartisIustitiae := fun h =>
    if h == .habIustitiaLegalis then .cardinalisPrincipalis else .parsPotentialisAnnexa
  debitumRedditum := fun h =>
    if h == .habIustitiaLegalis then .debitumLegaleStrictum else .debitumHonestatisMorale
  ceditPropterMaiusBonumCorrectionis := fun h =>
    h = .habAffabilitasPerfecta ∨ h = .habAffabilitasAcquisita
  lexConvictusSocialis := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune       := Ω₀.agents.length > 1
    aCuraCommunitatis    := petrusViator ∈ Ω₀.agents
    promulgatio          := paulusViator ∈ Ω₀.agents
    praecipit            := fun x => x = .actConvictusAffabilis
  }
  actusConvictusAffabilis := .actConvictusAffabilis

/-! ### Mutant 1 (`II-II.q110.a1, obj. 1-2`): Conflating Material Falsehood with Formal Lying -/

def OBJ_q110_a1_MaterialFalsehoodIsLying {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  M.estMendacium M.actusFalsitatisMaterialis ∧
  M.distManifestationis.idemRe M.actusFalsitatisMaterialis (M.exemplarMendaciiTeleologici .officiosum)

theorem OBJ_q110_a1_MaterialFalsehoodIsLying_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q110_a1_MaterialFalsehoodIsLying M := by
  intro M hB hMut
  exact (thm_II_II_q110_a1 M hB).2.1 hMut.1

theorem OBJ_q110_a1_MaterialFalsehoodIsLying_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      OBJ_q110_a1_MaterialFalsehoodIsLying M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    estMendacium := fun x =>
      baseEstActus x ∧
      (baseObiectumOf x = .enuntiatioContraMentem ∨ baseObiectumOf x = .enuntiatioFalsaPutataVera)
    distManifestationis := {
      idemRe           := fun _ _ => petrusViator ≠ paulusViator
      differensRatione := fun _ _ => False
    }
  }
  have hM : OBJ_q110_a1_MaterialFalsehoodIsLying M_counter :=
    ⟨⟨⟨rfl, omega0_non_trivial_agents⟩, Or.inr rfl⟩, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hM, fun hB => OBJ_q110_a1_MaterialFalsehoodIsLying_refuted M_counter hB hM⟩

/-! ### Mutant 2 (`II-II.q110.a3, obj. 4 & ad 4`): Consequentialist Corridor Override Making Officious Rescue Lie Good -/

def OBJ_q110_a3_ad4_OfficiousLieToRescueIsGoodAct {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).finisOperantis = .liberatioProximiAPericulo ∧
  estActusBonusSimpliciter (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum))

theorem OBJ_q110_a3_ad4_OfficiousLieToRescueIsGoodAct_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q110_a3_ad4_OfficiousLieToRescueIsGoodAct M := by
  intro M hB hMut
  exact (thm_II_II_q110_a3 M hB).2.1.2.2.2 hMut.2

theorem OBJ_q110_a3_ad4_OfficiousLieToRescueIsGoodAct_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      OBJ_q110_a3_ad4_OfficiousLieToRescueIsGoodAct M_counter ∧ ¬ RespondeoBody M_counter := by
  let permissiveQual : ObiectumManifestationis → QualitasMoralis := fun o =>
    match o with
    | .enuntiatioContraMentem => .indifferensInSpecie
    | _                       => baseQualitasObiecti o
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    fertInMateriamIndebitam := fun o => permissiveQual o = .malum
    qualitasObiecti         := permissiveQual
    actusCorridor := fun x => {
      (baseCounterState.actusCorridor x) with
      qualObiecti := permissiveQual (baseObiectumOf x)
    }
  }
  have hBon : estActusBonusSimpliciter
      (M_counter.actusCorridor (M_counter.exemplarMendaciiTeleologici .officiosum)) :=
    ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h,
     rfl, rfl, Or.inl rfl⟩
  have hM : OBJ_q110_a3_ad4_OfficiousLieToRescueIsGoodAct M_counter := ⟨rfl, hBon⟩
  exact ⟨M_counter, hM, fun hB => OBJ_q110_a3_ad4_OfficiousLieToRescueIsGoodAct_refuted M_counter hB hM⟩

/-! ### Mutant 3 (`II-II.q110.a4, obj. 1-5`): Rigorist Collapse Making Every Lie Mortal *Simpliciter* -/

def OBJ_q110_a4_EveryLieMortalSimpliciter {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  ∀ s : SpeciesMendaciiTeleologica,
    M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici s)

theorem OBJ_q110_a4_EveryLieMortalSimpliciter_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q110_a4_EveryLieMortalSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q110_a4 M hB).2.1 (hMut .officiosum)

theorem OBJ_q110_a4_EveryLieMortalSimpliciter_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      OBJ_q110_a4_EveryLieMortalSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    opponiturCaritati := fun x => baseCounterState.estMendacium x
    estPeccatumMortaleQual := {
      baseCounterState.estPeccatumMortaleQual with
      simpliciter := fun x => baseCounterState.estMendacium x
    }
  }
  have hM : OBJ_q110_a4_EveryLieMortalSimpliciter M_counter := by
    intro s; cases s <;> exact ⟨⟨rfl, omega0_non_trivial_agents⟩, rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_q110_a4_EveryLieMortalSimpliciter_refuted M_counter hB hM⟩

/-! ### Mutant 4 (`II-II.q111.a2, obj. 1-3`): Genus/Species Collapse Identifying All Dissimulation with Hypocrisy -/

def OBJ_q111_a2_AllSimulationIsHypocrisy {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  ∀ x : U, M.estSimulatio x → M.estHypocrisis x

theorem OBJ_q111_a2_AllSimulationIsHypocrisy_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q111_a2_AllSimulationIsHypocrisy M := by
  intro M hB hMut
  have hSim := (thm_II_II_q111_a2 M hB).2.1
  have hNHyp := (thm_II_II_q111_a2 M hB).2.2.1
  exact hNHyp (hMut M.actusSimulationisCommunisVanae hSim)

theorem OBJ_q111_a2_AllSimulationIsHypocrisy_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      OBJ_q111_a2_AllSimulationIsHypocrisy M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    estHypocrisis := baseCounterState.estSimulatio
  }
  have hM : OBJ_q111_a2_AllSimulationIsHypocrisy M_counter := fun _ h => h
  exact ⟨M_counter, hM, fun hB => OBJ_q111_a2_AllSimulationIsHypocrisy_refuted M_counter hB hM⟩

/-! ### Mutant 5 (`II-II.q111.a4`): Structural `Option` *Disputatio* & `3-SC` Bijective Collapse -/

def MUT_q111_a4_BijectiveDisputatioCollapse {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  M.numSedContra .q111_a4 = 1 ∧
  M.numResponsiones .q111_a4 = 3 ∧
  M.disputatioEdge .q111_a4 1 1 = some .refutedPremise ∧
  M.directRespondeo .q111_a4 1 = none

theorem MUT_q111_a4_BijectiveDisputatioCollapse_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q111_a4_BijectiveDisputatioCollapse M := by
  intro M hB hMut
  have hNone := (thm_II_II_q111_a4 M hB).2.2.2.2.2.2.2.2.2.2.2
  have hSome := hMut.2.2.1
  rw [hNone] at hSome
  cases hSome

theorem MUT_q111_a4_BijectiveDisputatioCollapse_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      MUT_q111_a4_BijectiveDisputatioCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    numSedContra    := fun a => if a == .q111_a4 then 1 else canonNumSedContra a
    numResponsiones := fun a => if a == .q111_a4 then 3 else canonNumResponsiones a
    disputatioEdge  := fun a r o =>
      if a == .q111_a4 then
        match r, o with
        | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
        | _, _ => none
      else canonDisputatioEdge a r o
    directRespondeo := fun a o =>
      if a == .q111_a4 then none else canonDirectRespondeo a o
  }
  have hM : MUT_q111_a4_BijectiveDisputatioCollapse M_counter := ⟨rfl, rfl, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => MUT_q111_a4_BijectiveDisputatioCollapse_refuted M_counter hB hM⟩

/-! ### Mutant 6 (`II-II.q112.a1, obj. 2`): Reputational Truth-Measure Excusing Boasting -/

def OBJ_q112_a1_BoastingMeasuredByHumanOpinion {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  M.mensuraPrimariaVeritatis .secundumOpinionemHumanam = true ∧
  M.ordoAdVeritatem .extollentiaVerborumSupraSe = .adaequatioSigniEtVeri

theorem OBJ_q112_a1_BoastingMeasuredByHumanOpinion_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q112_a1_BoastingMeasuredByHumanOpinion M := by
  intro M hB hMut
  have hFalse := (thm_II_II_q112_a1 M hB).2.1
  have hTrue := hMut.1
  rw [hFalse] at hTrue
  exact Bool.noConfusion hTrue

theorem OBJ_q112_a1_BoastingMeasuredByHumanOpinion_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      OBJ_q112_a1_BoastingMeasuredByHumanOpinion M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    mensuraPrimariaVeritatis := fun m => m == .secundumOpinionemHumanam
    ordoAdVeritatem := fun o =>
      match o with
      | .extollentiaVerborumSupraSe => .adaequatioSigniEtVeri
      | _                           => baseCounterState.ordoAdVeritatem o
  }
  have hM : OBJ_q112_a1_BoastingMeasuredByHumanOpinion M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_q112_a1_BoastingMeasuredByHumanOpinion_refuted M_counter hB hM⟩

/-! ### Mutant 7 (`II-II.q113.a2`): Motive-Ordering Inversion Making Irony Graver *Per Se* Than Boasting -/

def MUT_q113_a2_IronyGraverPerSeThanBoasting {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  M.graviusInterIactantiamEtIroniam.secundumQuid .exMotivoOrdinarioPerSe M.actusIroniaeExFugaMolestiae ∧
  ¬ M.graviusInterIactantiamEtIroniam.secundumQuid .exMotivoOrdinarioPerSe M.actusIactantiaeExSolaVanitate

theorem MUT_q113_a2_IronyGraverPerSeThanBoasting_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q113_a2_IronyGraverPerSeThanBoasting M := by
  intro M hB hMut
  exact (thm_II_II_q113_a2 M hB).2.2.1 hMut.1

theorem MUT_q113_a2_IronyGraverPerSeThanBoasting_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      MUT_q113_a2_IronyGraverPerSeThanBoasting M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    graviusInterIactantiamEtIroniam := {
      simpliciter  := fun _ => False
      secundumQuid := fun ax x => ax = .exMotivoOrdinarioPerSe ∧ x = .actIroniaVana
    }
  }
  have hM : MUT_q113_a2_IronyGraverPerSeThanBoasting M_counter :=
    ⟨⟨rfl, rfl⟩, fun h => LocusMutantis.noConfusion h.2⟩
  exact ⟨M_counter, hM, fun hB => MUT_q113_a2_IronyGraverPerSeThanBoasting_refuted M_counter hB hM⟩

/-! ### Mutant 8 (`II-II.q114.aa.1-2`): Collapsing Friendliness into Strict Legal Justice (`mediumRei`, `debitumLegaleStrictum`, `necessariumAbsolute`) -/

def OBJ_q114_a2_AffabilitasStrictLegalDebtAndMediumRei {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  ∃ h : U,
    M.estHabitusAffabilitatis h ∧
    (M.habitusCorridor h).medium = .mediumRei ∧
    M.debitumRedditum h = .debitumLegaleStrictum ∧
    M.ordoModalis.necessariumAbsolute (M.ceditPropterMaiusBonumCorrectionis h)

theorem OBJ_q114_a2_AffabilitasStrictLegalDebtAndMediumRei_refuted {U : Type} :
    ∀ (M : II_II_Q110_Q114_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q114_a2_AffabilitasStrictLegalDebtAndMediumRei M := by
  intro M hB ⟨h, hh, hMed, _, _⟩
  exact ((thm_II_II_q114_a1 M hB).1 h hh).2.2.2 hMed

theorem OBJ_q114_a2_AffabilitasStrictLegalDebtAndMediumRei_counterfeit_sat :
    ∃ (M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis),
      OBJ_q114_a2_AffabilitasStrictLegalDebtAndMediumRei M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q110_Q114_DeIustitiaState LocusMutantis := {
    baseCounterState with
    ordoModalis     := collapsedOrdoModalis
    habitusCorridor := fun h => { (baseCounterState.habitusCorridor h) with medium := .mediumRei }
    debitumRedditum := fun _ => .debitumLegaleStrictum
  }
  have hM : OBJ_q114_a2_AffabilitasStrictLegalDebtAndMediumRei M_counter :=
    ⟨.habAffabilitasPerfecta, Or.inl rfl, rfl, rfl, Or.inl rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_q114_a2_AffabilitasStrictLegalDebtAndMediumRei_refuted M_counter hB hM⟩

end FormalSumma.Mutants.II_II_Q110_Q114_DeIustitiaMutants
