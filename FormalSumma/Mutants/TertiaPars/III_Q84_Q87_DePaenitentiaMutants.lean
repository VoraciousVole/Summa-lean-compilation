import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q84_Q87_DePaenitentia

/-!
@provenance st_id="III.q84.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PeccatumMortale", "PeccatumVeniale", "NecessariumAbsolute", "NecessariumExSuppositione", "Gratia", "Habitus"]
@english_summary "Adversarial mutant suite for III_Q84_Q87_DePaenitentia defining five distinct doctrinal and modal counter-positions (merely deprecative absolution form, absolute necessity of Penance for the innocent, Novatianist denial of repeatable Penance, partial remission of one mortal sin without others, and remission of venial sin while mortal sin remains), each proven refuted by RespondeoBody and counterfeit-satisfiable."
-/

namespace FormalSumma.Mutants.III_Q84_Q87_DePaenitentiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q84_Q87_DePaenitentia
open FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia

private def baseOrdoModalis : OrdoModalis := omega0OrdoModalis

private def baseCounterfeitState :
    FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.III_Q84_Q87_DePaenitentiaState where
  ip := defaultIP
  U := EntitasUniversi
  ordoModalis := baseOrdoModalis
  distinctioConceptualis :=
    { idemRe := fun _ _ => Ω₀.eucharistia = true
      differensRatione := fun a b => a ≠ b }
  triplexPaenitentia :=
    ⟨⟨"actus_paenitentis_et_absolutio"⟩,
     ⟨"poenitentia_interior"⟩,
     ⟨"remissio_peccati"⟩⟩
  paenitens := EntitasUniversi.homo paulusViator
  statusPaenitentis := paulusViator.statusViae
  predOccultatioPeccati :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadOccultationemInActuPeccati⟩
  predFundamentumPoenit :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadFundamentumSecundaeAedificationis⟩
  predGaudiumEtTristitia :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadActumVoluntatisDiversisRespectibus⟩
  predActusCaritatis :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadActumImperatumACaritate⟩
  predIustumPaenitentiae :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadIustumInterInaequales⟩
  predPrioritasVirtutis :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadOrdinemTemporisActus⟩
  predRemissioSinePoenit :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadRemissionemSineSacramento⟩
  predMaculaAnimae :=
    ⟨fun _ => petrusViator = paulusViator, fun r _ => r = RespectusPaenitentiae.quoadMaculamInordinataeAffectionis⟩
  poenitentiaEstSacramentum := Ω₀.eucharistia = true
  actusPaenitentisProMateriaSensibili := Ω₀.dimensioSust = true
  absolutioSacerdotisCompletaForma := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  sacramentumTantumActusExterni := petrusViator.characters.baptism = true
  resEtSacramentumPoenitentiaInterior := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  resTantumRemissioPeccati := (stepGratia paulusViator).graceAndHabits.charity = true
  actusPaenitentisMateriaProxima := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  peccataMateriaRemotaDetestanda := paulusViator.graceAndHabits.synderesis = true
  respicitPrincipaliter := fun s => s = SpeciesPeccati.mortaleActuale
  poenitentiaAdProbandumPeccata := paulusViator.graceAndHabits.sanctifyingGrace = true
  formaSacramentiEgoTeAbsolvo := petrusViator.ecclesialBonds.jurisdiction = true
  sacerdosAbsolvitMinisterialiter := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  formaMereDeprecativaSufficit := paulusViator.graceAndHabits.charity = true
  requiriturSpecialisRevelatioSacerdoti := paulusViator.graceAndHabits.infusedVirtues = true
  impositioManusSignificatAbundantiam := petrusViator.characters.confirmation = true
  impositioManusNecessariaInPoenitentia := paulusViator.characters.confirmation = true
  verbaAbsolutionisPerficiuntSacramentum := petrusViator ≠ paulusViator
  necessariaExSuppositionePostPeccatum := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  necessariaAbsoluteProInnocentibus := christusComprehensorHumanitas.statusViae = .inVia
  christusPotuitSineSacramentoAbsolvere := christusComprehensorHumanitas.ecclesialBonds.jurisdiction = true
  sinePoenitentiaInternaRemissioAdulti := petrusViator = paulusViator
  sacramentaPerSePraeceduntPerAccidens := Ω₀.eucharistia = true
  poenitentiaSecundaTabulaPostNaufragium := paulusViator.characters.baptism = true
  occultatioPeccatiPostFactumEstTabula := omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
  materiaExPrincipioNaturaliRationis := petrusViator.graceAndHabits.synderesis = true
  determinatioClaviumExChristiPassione := christusComprehensorHumanitas.graceAndHabits.charity = true
  convenienterInstitutaInNovaLege := Ω₀.dimensioSust = true
  christusDebuitIpsaUtendoPeccare := omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens
  poenitentiaInternaDuratUsqueAdFinem := (stepMors paulusViator .inVia).statusViae = .inVia
  poenitentiaExternaAdCertumTempus := petrusViator.ecclesialBonds.vows = true
  licetUnquamDePeccatoPraeteritoComplacere := omega0Ontologia.inhaerentiaActualis .deusActusPurus
  poenitentiaActualisContinuaPossibilis := paulusViator.ecclesialBonds.vows = true
  poenitentiaHabitualisContinuaDebita := omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  dolorSensitivusEtGaudiumSensitivumSimul := paulusViator.ecclesialBonds.jurisdiction = true
  dolorModerationeVirtutisRegulatur := petrusViator.graceAndHabits.infusedVirtues = true
  poenitentiaIterariPotestIndefinite := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  novatianiErraveruntNegandoIterationem := petrusViator ∈ Ω₀.agents
  caritasInViaAmittiPotest := (stepActus petrusViator false true).graceAndHabits.charity = false
  misericordiaDeiSuperatNumerumPeccatorum := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  poenitentiaSolemnisSemperIteratur := petrusViator = paulusViator
  poenitentiaEstVirtusElectiva := omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  poenitentiaUtPassioEstVirtus := omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens
  intentioRemovendiOffensamDeiRationabilis := petrusViator.graceAndHabits.acquiredJustice = true
  poenitentiaEstVirtusSpecialis := petrusViator.graceAndHabits.sanctifyingGrace = true
  destruitPeccatumUtOffensamDei := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  poenitentiaEstVirtusGeneralisUtCaritas := paulusViator.graceAndHabits.sanctifyingGrace = true
  poenitentiaEstSpeciesIustitiae := petrusViator.graceAndHabits.acquiredJustice = true
  poenitentiaEstIustitiaCommutativa := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  poenitentiaEstVirtusTheologica := paulusViator.graceAndHabits.acquiredJustice = true
  participatPrudentiamTemperantiamFortitudinem := christusComprehensorHumanitas.graceAndHabits.infusedVirtues = true
  poenitentiaVirtusInVoluntateSubiectatur := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  poenitentiaPassioInConcupiscibili := omega0Ontologia.materiaPrima .corpusNaturaleLapideum
  poenitentiaInMemoriaSubiectatur := omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
  voluntasMovetOmnesPotentiasAnimae := petrusViator.graceAndHabits.synderesis = true
  principiumActusEstConversioDei := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  oriturExTimore := fun _ => Ω₀.eucharistia = true
  timorFilialisImmediatumPrincipium := petrusViator.graceAndHabits.charity = true
  oriturExSoloHomineSineDeo := omega0Ontologia.inhaerentiaActualis .deusActusPurus
  virtutesConnectunturSimulInInfusione := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  theologicaePraeceduntNaturaPoenitentiam := christusComprehensorHumanitas.graceAndHabits.charity = true
  poenitentiaSimpliciterPrimaVirtutum := christusComprehensorHumanitas.statusViae = .inVia
  omnePeccatumInViaRemissibile := paulusViator.statusViae = .inVia
  peccatumDamnatorumEtDaemonumRemissibile := (stepMors paulusViator .damnatus).statusViae = .inVia
  blasphemiaInSpiritumSanctumImpaenitentiaFinalis := (stepMors paulusViator .damnatus).statusViae = .damnatus
  sineVirtutePoenitentiaeRemissibileAdulti := paulusViator.graceAndHabits.sanctifyingGrace = true
  gratiaDeiCausatBonumInGrato := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  inParvulisSineActuProprioPerGratiam := (stepSacramentum paulusViator none).characters.baptism = true
  unumMortaleSineAlioRemittiPotest := paulusViator.graceAndHabits.charity = true
  omniaMortaliaHabentAversionemADeo := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  misericordiaDeiPerfecteRemittit := (stepGratia paulusViator).graceAndHabits.charity = true
  remissaCulpaRemittiturPoenaAeterna := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  reatusPoenaeTemporalisRemanerePotest := omega0Ontologia.habetPotentiamPass .corpusNaturaleLapideum
  gratiaOperansTollitCulpamEtAeternam := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  gratiaCooperansTollitTemporalem := christusComprehensorHumanitas.graceAndHabits.infusedVirtues = true
  reliquiaeDispositionesRemanerePossunt := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  reliquiaeSuntDebilitataeNonDominantes := (stepGratia paulusViator).graceAndHabits.charity = true
  reliquiaeSemperAequaliterInstantaneoTolluntur := petrusViator = paulusViator
  remissioPrincipaliterPerClavesSacramenti := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  remissioSecundarioPerActusVirtutis := petrusViator.graceAndHabits.acquiredJustice = true
  virtusPoenitentiaeSolaSineGratiaRemittit := paulusViator.graceAndHabits.infusedVirtues = true
  venialeSinePoenitentiaSaltemVirtualiRemittitur := paulusViator.ecclesialBonds.vows = true
  displicentiaHabitualisSolaSufficitProVeniali := paulusViator.ecclesialBonds.jurisdiction = true
  requiriturPropositumMinusPeccandiVenialiter := petrusViator.graceAndHabits.synderesis = true
  venialeContrariaturHabituiCaritatis := paulusViator.graceAndHabits.charity = true
  venialeImpeditFervoremCaritatis := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  requiriturNovaInfusioHabitualisProVeniali := omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
  sufficitMotusGratiaeVelCaritatis := petrusViator.graceAndHabits.charity = true
  remittunturVenialiaPer := fun _ => Ω₀.dimensioSust = true
  aspersioneAquaeBenedictaeExcitaturFervor := Ω₀.eucharistia = true
  tunsioPectorisSemperTollitTotamPoenam := christusComprehensorHumanitas.statusViae = .inVia
  venialeSineMortaliRemittiPotest := petrusViator = paulusViator
  peccatumMortaleExcluditHabitumGratiae := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  obiectioHold := fun _ _ => petrusViator = paulusViator
  sedContraHold := fun _ n => n = 1
  respondeoHold := fun _ => Ω₀.eucharistia = true
  responsioHold := fun _ _ => Ω₀.dimensioSust = true
  nexusResolvit := fun n => match n.target with
    | .obj _ => Ω₀.eucharistia = true
    | .sc _ => petrusViator = paulusViator

/-! ### Mutant 1 (`III.q84.a3`): Merely Deprecative Absolution Form (`OBJ_III_q84_a3_forma_deprecativa`) -/

/-- Objection counter-position claiming a merely deprecative prayer suffices as the sacramental
form of Penance instead of the indicative `"Ego te absolvo"`. -/
def OBJ_III_q84_a3_forma_deprecativa (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.formaMereDeprecativaSufficit ∧ ¬ M.formaSacramentiEgoTeAbsolvo

theorem OBJ_III_q84_a3_forma_deprecativa_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M →
      ¬ OBJ_III_q84_a3_forma_deprecativa M := by
  intro M hB hMut
  exact (thm_III_q84_a3 M hB).2.2.2.1 hMut.1

theorem OBJ_III_q84_a3_forma_deprecativa_counterfeit_sat :
    ∃ M_counter, OBJ_III_q84_a3_forma_deprecativa M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M_counter := by
  let M_counter : III_Q84_Q87_DePaenitentiaState :=
    { baseCounterfeitState with
      formaMereDeprecativaSufficit := Ω₀.eucharistia = true
      formaSacramentiEgoTeAbsolvo := petrusViator = paulusViator }
  refine ⟨M_counter, ⟨rfl, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_III_q84_a3 M_counter hB).2.2.2.1 rfl

/-! ### Mutant 2 (`III.q84.a5`): Modal Collapse of Penance Necessity (`MUT_III_q84_a5_necessitas_absoluta`) -/

/-- Modal-collapse counter-position elevating Penance from suppositional necessity post-sin to
absolute necessity even for the innocent. -/
def MUT_III_q84_a5_necessitas_absoluta (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.necessariaAbsoluteProInnocentibus ∧
  M.ordoModalis.necessariumAbsolute M.necessariaAbsoluteProInnocentibus

theorem MUT_III_q84_a5_necessitas_absoluta_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M →
      ¬ MUT_III_q84_a5_necessitas_absoluta M := by
  intro M hB hMut
  exact (thm_III_q84_a5 M hB).2.2.2.1 hMut.1

theorem MUT_III_q84_a5_necessitas_absoluta_counterfeit_sat :
    ∃ M_counter, MUT_III_q84_a5_necessitas_absoluta M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M_counter := by
  let collapseModalis : OrdoModalis :=
    { necessariumAbsolute := fun _ => Ω₀.eucharistia = true
      necessariumExSuppositione := fun _ => Ω₀.eucharistia = true
      conveniens := fun _ => Ω₀.eucharistia = true
      possibile := fun _ => Ω₀.eucharistia = true
      abs_impl_supp := fun _ h => h
      supp_impl_poss := fun _ h => h
      conv_impl_poss := fun _ h => h }
  let M_counter : III_Q84_Q87_DePaenitentiaState :=
    { baseCounterfeitState with
      ordoModalis := collapseModalis
      necessariaAbsoluteProInnocentibus := Ω₀.dimensioSust = true }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_III_q84_a5 M_counter hB).2.2.2.1 rfl

/-! ### Mutant 3 (`III.q84.a10`): Novatianist Denial of Iteration (`MUT_Novatianismus_negat_iterationem`) -/

/-- Historical Novatianist counter-position denying that Penance can be repeated indefinitely
for post-baptismal sins. -/
def MUT_Novatianismus_negat_iterationem (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  ¬ M.poenitentiaIterariPotestIndefinite ∧ ¬ M.novatianiErraveruntNegandoIterationem

theorem MUT_Novatianismus_negat_iterationem_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M →
      ¬ MUT_Novatianismus_negat_iterationem M := by
  intro M hB hMut
  exact hMut.1 (thm_III_q84_a10 M hB).2.1

theorem MUT_Novatianismus_negat_iterationem_counterfeit_sat :
    ∃ M_counter, MUT_Novatianismus_negat_iterationem M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M_counter := by
  let M_counter : III_Q84_Q87_DePaenitentiaState :=
    { baseCounterfeitState with
      poenitentiaIterariPotestIndefinite := petrusViator = paulusViator
      novatianiErraveruntNegandoIterationem := christusComprehensorHumanitas.statusViae = .inVia }
  refine ⟨M_counter, ⟨omega0_non_trivial_agents, by decide⟩, ?_⟩
  intro hB
  exact omega0_non_trivial_agents (thm_III_q84_a10 M_counter hB).2.1

/-! ### Mutant 4 (`III.q86.a3`): Partial Remission of Mortal Sins (`OBJ_III_q86_a3_remissio_unius_sine_alio`) -/

/-- Counter-position claiming one mortal sin can be pardoned while another mortal sin remains
unforgiven. -/
def OBJ_III_q86_a3_remissio_unius_sine_alio (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.unumMortaleSineAlioRemittiPotest

theorem OBJ_III_q86_a3_remissio_unius_sine_alio_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M →
      ¬ OBJ_III_q86_a3_remissio_unius_sine_alio M := by
  intro M hB hMut
  exact (thm_III_q86_a3 M hB).2.1 hMut

theorem OBJ_III_q86_a3_remissio_unius_sine_alio_counterfeit_sat :
    ∃ M_counter, OBJ_III_q86_a3_remissio_unius_sine_alio M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M_counter := by
  let M_counter : III_Q84_Q87_DePaenitentiaState :=
    { baseCounterfeitState with unumMortaleSineAlioRemittiPotest := Ω₀.eucharistia = true }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_III_q86_a3 M_counter hB).2.1 rfl

/-! ### Mutant 5 (`III.q87.a4`): Venial Remission While Mortal Remains (`OBJ_III_q87_a4_veniale_sine_mortali_remittitur`) -/

/-- Counter-position claiming venial sin can be remitted without the remission of coexisting
mortal sin. -/
def OBJ_III_q87_a4_veniale_sine_mortali_remittitur (M : III_Q84_Q87_DePaenitentiaState) : Prop :=
  M.venialeSineMortaliRemittiPotest ∧ ¬ M.peccatumMortaleExcluditHabitumGratiae

theorem OBJ_III_q87_a4_veniale_sine_mortali_remittitur_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M →
      ¬ OBJ_III_q87_a4_veniale_sine_mortali_remittitur M := by
  intro M hB hMut
  exact (thm_III_q87_a4 M hB).2.1 hMut.1

theorem OBJ_III_q87_a4_veniale_sine_mortali_remittitur_counterfeit_sat :
    ∃ M_counter, OBJ_III_q87_a4_veniale_sine_mortali_remittitur M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody M_counter := by
  let M_counter : III_Q84_Q87_DePaenitentiaState :=
    { baseCounterfeitState with
      venialeSineMortaliRemittiPotest := Ω₀.dimensioSust = true
      peccatumMortaleExcluditHabitumGratiae := petrusViator = paulusViator }
  refine ⟨M_counter, ⟨rfl, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_III_q87_a4 M_counter hB).2.1 rfl

end FormalSumma.Mutants.III_Q84_Q87_DePaenitentiaMutants
