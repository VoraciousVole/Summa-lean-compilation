import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q88_Q90_DePaenitentia

/-!
@provenance st_id="III.q88.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "PeccatumMortale", "Gratia", "Virtus", "Sacramentum", "Ratio", "Circumstantia"]
@english_summary "Adversarial mutant suite for III_Q88_Q90_DePaenitentia defining five distinct doctrinal counter-positions across qq. 88-90 (return of forgiven sins simpliciter, mechanical equality of reatus, restoration of grace without infused virtues, non-revival of deadened meritorious works, and classification of contrition/confession/satisfaction as subjective rather than integral parts), each proven refuted by RespondeoBody and counterfeit-satisfiable."
-/

namespace FormalSumma.Mutants.III_Q88_Q90_DePaenitentiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q88_Q90_DePaenitentia
open FormalSumma.Adjudicated.III_Q88_Q90_DePaenitentia

private def baseOrdoModalis : OrdoModalis := omega0OrdoModalis

private def baseCounterfeitState : III_Q88_Q90_DePaenitentiaState where
  ip := defaultIP
  ordoModalis := baseOrdoModalis
  qualReditusPeccatorum :=
    ⟨fun _ => petrusViator = paulusViator, fun m r => m = CausalitasModus.perAccidens ∧ r = ratio_ReditusPeccatorum⟩
  qualIngratitudo :=
    ⟨fun _ => petrusViator = paulusViator, fun _ r => r = ratio_IngratitudoPeccatoris⟩
  qualRestitutioDignitatis :=
    ⟨fun _ => petrusViator = paulusViator, fun d r => d = SpeciesDignitatis.dignitasGratiaeCoramDeo ∧ r = ratio_RestitutioDignitatis⟩
  distOperaMeritoria :=
    ⟨fun a b => a = b, fun a b => a ≠ b⟩
  triplexPaenitentia :=
    ⟨ratio_MateriaPaenitentiae, ratio_FormaPaenitentiae, ratio_ResTantumPaenitentiae⟩
  mediumIustitiae := MediumVirtutis.mediumRei
  genusActusPaenitentiae := GenusActus.actusHumanus
  modusCausaeAbsolutionis := ModusCausalitatisSacramentalis.causaInstrumentalis

  q88_a1_peccataDimissaNonRedeuntSimpliciter := petrusViator ≠ paulusViator
  q88_a1_actusPraeteritusNonFitIterumInEsse := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q88_a1_remissioExParteDeiIrrevocabilis := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  q88_a1_redeuntSecundumQuidPerNovumReatum := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  q88_a1_peccataDimissaRedeuntSimpliciter := petrusViator = paulusViator

  q88_a2_redeuntPerIngratitudinemSecundumQuid := Ω₀.eucharistia = true
  q88_a2_specialiusInQuattuorGeneribusPeccati := fun _ => Ω₀.dimensioSust = true
  q88_a2_contemptusBeneficiiJustificationis := petrusViator.graceAndHabits.charity = true
  q88_a2_nullaIngratitudoInSequentiPeccato := paulusViator.graceAndHabits.charity = true

  q88_a3_reatusProportionalisGravitatiSequentis := petrusViator.graceAndHabits.acquiredJustice = true
  q88_a3_poenaAeternaSecundumDurationem := (stepMors paulusViator .damnatus).statusViae = .damnatus
  q88_a3_distinctioIntensivaSecundumSpecies := omega0Ontologia.habetPotentiamPass .corpusNaturaleLapideum
  q88_a3_reatusSemperMechaniceAequalisPrioribus := omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum

  q88_a4_ingratitudoQuandoqueSpecialePeccatum := petrusViator.graceAndHabits.synderesis = true
  q88_a4_ingratitudoQuandoqueCircumstantia := paulusViator.graceAndHabits.synderesis = true
  q88_a4_specialisExContemptuDirectoBeneficii := christusComprehensorHumanitas.graceAndHabits.charity = true
  q88_a4_ingratitudoSemperEtSolumSpeciale := paulusViator.graceAndHabits.sanctifyingGrace = true

  q89_a1_virtutesInfusaeRestituuntur := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  q89_a1_gratiaEtCaritasConnectuntVirtutes := (stepGratia paulusViator).graceAndHabits.charity = true
  q89_a1_sanguisChristiMeritoriusGratiae := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  q89_a1_gratiaRestituiturSineVirtutibus := paulusViator.graceAndHabits.infusedVirtues = true

  q89_a2_restitutioNonSemperInAequaliQuantitate := petrusViator ≠ paulusViator
  q89_a2_mensuraSecundumMotumLiberiArbitrii := fun _ => Ω₀.eucharistia = true
  q89_a2_cooperatioGratiaeEtFervorisCaritatis := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  q89_a2_virtutesSemperAequaliterRestituuntur := christusComprehensorHumanitas.statusViae = .inVia

  q89_a3_duplexDignitasAmissaPerPeccatum := (stepActus petrusViator false true).graceAndHabits.charity = false
  q89_a3_dignitasGratiaeCoramDeoRestituibilis := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  q89_a3_dignitasInnocentiaeNonRestituiturSimp := omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  q89_a3_totaDignitasInnocentiaeSemperRedit := omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens

  q89_a4_operaVirtutumPerPeccatumMortificantur := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  q89_a4_amissioCaritatisImpeditFructumVitae := (stepActus petrusViator false true).graceAndHabits.charity = false
  q89_a4_operaManentInAcceptanceDivinaRadiciter := (stepActus petrusViator true true).graceAndHabits.acquiredJustice = true
  q89_a4_operaInCaritateImpossibiliterMortif := omega0Ontologia.inhaerentiaActualis .deusActusPurus

  q89_a5_operaMortificataReviviscunt := (stepGratia paulusViator).graceAndHabits.charity = true
  q89_a5_restitutaCaritasTollitImpedimentum := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  q89_a5_praemiumSecundumMensuramCaritatis := christusComprehensorHumanitas.graceAndHabits.infusedVirtues = true
  q89_a5_operaMortificataNunquamReviviscunt := paulusViator.ecclesialBonds.vows = true

  q89_a6_operaMortuaNonVivificantur := paulusViator.graceAndHabits.sanctifyingGrace = false
  q89_a6_operaMortuaSineCaritateAbInitio := paulusViator.graceAndHabits.charity = false
  q89_a6_duplexSensumOperisMortui := petrusViator ∈ Ω₀.agents
  q89_a6_operaMortuaPerPaenitentiamVivificantur := paulusViator.ecclesialBonds.jurisdiction = true

  q90_a1_sacramentumPaenitentiaeHabetPartes := Ω₀.eucharistia = true
  q90_a1_actusPaenitentisUtQuasiMateria := omega0Ontologia.materiaPrima .corpusNaturaleLapideum
  q90_a1_virtusHabitusSimplexSinePartibusQuant := omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  q90_a1_paenitentiaNullasPartesHabet := petrusViator = paulusViator

  q90_a2_tresPartesConvenienterAssignantur := fun _ => Ω₀.dimensioSust = true
  q90_a2_satisfactioOffensaeCordisOrisEtOperis := petrusViator.characters.baptism = true
  q90_a2_recompensatioIustitiaeSecundumTriplex := petrusViator.graceAndHabits.acquiredJustice = true
  q90_a2_partesAssignataeSuntInconvenientes := christusComprehensorHumanitas.statusViae = .inVia

  q90_a3_triaSuntPartesIntegrales := fun _ => Ω₀.eucharistia = true
  q90_a3_parsIntegralisRequiriturAdPerfectionem := petrusViator.characters.confirmation = true
  q90_a3_genusPartisIntegralis := GenusPartis.parsIntegralis
  q90_a3_triaSuntPartesSubiectivaeNonIntegrales := omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum

  q90_a4_divisioVirtutisInPartesSubiectivas := fun _ => Ω₀.dimensioSust = true
  q90_a4_distinctioSecundumObiectaPeccatorum := petrusViator.ecclesialBonds.vows = true
  q90_a4_genusPartisSubiectivae := GenusPartis.parsSubiectiva
  q90_a4_divisioInTresSpeciesInconveniens := omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens

  numObiectiones := fun a =>
    if a = id_III_q88_a1 ∨ a = id_III_q90_a2 then 4 else 3
  numSedContra := fun a =>
    if a = id_III_q88_a1 then 2 else 1
  numResponsiones := fun a =>
    if a = id_III_q88_a1 ∨ a = id_III_q89_a2 ∨ a = id_III_q90_a2 then 4
    else if a = id_III_q88_a4 then 0
    else 3
  obiectioHold := fun _ _ => petrusViator = paulusViator
  sedContraHold := fun a n =>
    if a = id_III_q88_a1 then (n = 1 ∨ n = 2) else n = 1
  respondeoHold := fun _ => Ω₀.eucharistia = true
  responsioHold := fun a _ => a ≠ id_III_q88_a4
  resolvit := fun a j i m =>
    a ≠ id_III_q88_a4 ∧ j = i ∧
    (m = ModusResolutionis.refutedPremise ∨ m = ModusResolutionis.distinguishedSecundumQuid)
  resolvitDirectResp := fun a i =>
    a = id_III_q88_a4 ∧ (i = 1 ∨ i = 2 ∨ i = 3)
  resolvitSedContra := fun a j k m =>
    a = id_III_q89_a2 ∧ j = 4 ∧ k = 1 ∧ m = ModusResolutionis.qualifiedSedContra
  estArticulusNonBijectivus := fun a =>
    a = id_III_q88_a4 ∨ a = id_III_q89_a2

/-! ### Mutant 1 (`III.q88.a1`): Return of Forgiven Sins Simpliciter (`OBJ_III_q88_a1_peccata_redeunt_simpliciter`) -/

/-- Objection counter-position claiming that forgiven sins return *simpliciter* upon subsequent mortal sin. -/
def OBJ_III_q88_a1_peccata_redeunt_simpliciter (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q88_a1_peccataDimissaRedeuntSimpliciter ∧
  M.qualReditusPeccatorum.simpliciter ratio_ReditusPeccatorum

theorem OBJ_III_q88_a1_peccata_redeunt_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q88_a1_peccata_redeunt_simpliciter M := by
  intro M hB hMut
  exact (thm_III_q88_a1 M hB).2.2.2.2.1 hMut.1

theorem OBJ_III_q88_a1_peccata_redeunt_simpliciter_counterfeit_sat :
    ∃ M_counter,
      OBJ_III_q88_a1_peccata_redeunt_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q88_Q90_DePaenitentiaState :=
    { baseCounterfeitState with
      q88_a1_peccataDimissaRedeuntSimpliciter := Ω₀.eucharistia = true
      qualReditusPeccatorum := ⟨fun _ => Ω₀.dimensioSust = true, fun _ _ => Ω₀.eucharistia = true⟩ }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_III_q88_a1 M_counter hB).2.2.2.2.1 rfl

/-! ### Mutant 2 (`III.q88.a3`): Mechanical Equality of Reatus (`MUT_III_q88_a3_reatus_mechanice_aequalis`) -/

/-- Counter-position claiming the debt added by ingratitude is always mechanically equal to all prior forgiven sins. -/
def MUT_III_q88_a3_reatus_mechanice_aequalis (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q88_a3_reatusSemperMechaniceAequalisPrioribus

theorem MUT_III_q88_a3_reatus_mechanice_aequalis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_III_q88_a3_reatus_mechanice_aequalis M := by
  intro M hB hMut
  exact (thm_III_q88_a3 M hB).2.2.2.1 hMut

theorem MUT_III_q88_a3_reatus_mechanice_aequalis_counterfeit_sat :
    ∃ M_counter,
      MUT_III_q88_a3_reatus_mechanice_aequalis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q88_Q90_DePaenitentiaState :=
    { baseCounterfeitState with q88_a3_reatusSemperMechaniceAequalisPrioribus := Ω₀.eucharistia = true }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_III_q88_a3 M_counter hB).2.2.2.1 rfl

/-! ### Mutant 3 (`III.q89.a1`): Grace Restored Without Infused Virtues (`OBJ_III_q89_a1_gratia_sine_virtutibus`) -/

/-- Objection counter-position claiming sanctifying grace is restored in Penance without the infused moral virtues. -/
def OBJ_III_q89_a1_gratia_sine_virtutibus (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a1_gratiaRestituiturSineVirtutibus ∧
  ¬ M.q89_a1_virtutesInfusaeRestituuntur

theorem OBJ_III_q89_a1_gratia_sine_virtutibus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q89_a1_gratia_sine_virtutibus M := by
  intro M hB hMut
  exact (thm_III_q89_a1 M hB).2.2.2.1 hMut.1

theorem OBJ_III_q89_a1_gratia_sine_virtutibus_counterfeit_sat :
    ∃ M_counter,
      OBJ_III_q89_a1_gratia_sine_virtutibus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q88_Q90_DePaenitentiaState :=
    { baseCounterfeitState with
      q89_a1_gratiaRestituiturSineVirtutibus := Ω₀.eucharistia = true
      q89_a1_virtutesInfusaeRestituuntur := petrusViator = paulusViator }
  refine ⟨M_counter, ⟨rfl, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_III_q89_a1 M_counter hB).2.2.2.1 rfl

/-! ### Mutant 4 (`III.q89.a5`): Non-Revival of Deadened Works (`MUT_III_q89_a5_opera_mortificata_nunquam_reviviscunt`) -/

/-- Historical counter-position denying that meritorious works deadened by mortal sin revive upon Penance. -/
def MUT_III_q89_a5_opera_mortificata_nunquam_reviviscunt (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q89_a5_operaMortificataNunquamReviviscunt ∧
  ¬ M.q89_a5_operaMortificataReviviscunt

theorem MUT_III_q89_a5_opera_mortificata_nunquam_reviviscunt_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_III_q89_a5_opera_mortificata_nunquam_reviviscunt M := by
  intro M hB hMut
  exact (thm_III_q89_a5 M hB).2.2.2.1 hMut.1

theorem MUT_III_q89_a5_opera_mortificata_nunquam_reviviscunt_counterfeit_sat :
    ∃ M_counter,
      MUT_III_q89_a5_opera_mortificata_nunquam_reviviscunt M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q88_Q90_DePaenitentiaState :=
    { baseCounterfeitState with
      q89_a5_operaMortificataNunquamReviviscunt := Ω₀.dimensioSust = true
      q89_a5_operaMortificataReviviscunt := christusComprehensorHumanitas.statusViae = .inVia }
  refine ⟨M_counter, ⟨rfl, by decide⟩, ?_⟩
  intro hB
  exact (thm_III_q89_a5 M_counter hB).2.2.2.1 rfl

/-! ### Mutant 5 (`III.q90.a3`): Subjective vs. Integral Parts (`OBJ_III_q90_a3_partes_subiectivae_non_integrales`) -/

/-- Objection counter-position classifying contrition, confession, and satisfaction as subjective species rather than integral parts. -/
def OBJ_III_q90_a3_partes_subiectivae_non_integrales (M : III_Q88_Q90_DePaenitentiaState) : Prop :=
  M.q90_a3_triaSuntPartesSubiectivaeNonIntegrales ∧
  M.q90_a3_genusPartisIntegralis = GenusPartis.parsSubiectiva

theorem OBJ_III_q90_a3_partes_subiectivae_non_integrales_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q90_a3_partes_subiectivae_non_integrales M := by
  intro M hB hMut
  exact (thm_III_q90_a3 M hB).2.2.2.2.2.2.1 hMut.1

theorem OBJ_III_q90_a3_partes_subiectivae_non_integrales_counterfeit_sat :
    ∃ M_counter,
      OBJ_III_q90_a3_partes_subiectivae_non_integrales M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q88_Q90_DePaenitentiaState :=
    { baseCounterfeitState with
      q90_a3_triaSuntPartesSubiectivaeNonIntegrales := Ω₀.eucharistia = true
      q90_a3_genusPartisIntegralis := GenusPartis.parsSubiectiva }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_III_q90_a3 M_counter hB).2.2.2.2.2.2.1 rfl

end FormalSumma.Mutants.III_Q88_Q90_DePaenitentiaMutants
