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

private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

private def paenitensStatusDamnatus : RationalAgentState :=
  stepMors paulusViator StatusViae.damnatus

private def baseCounterfeitState :
    FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.III_Q84_Q87_DePaenitentiaState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := baseOrdoModalis
  distinctioConceptualis :=
    { idemRe := fun _ _ => True
      differensRatione := fun a b => a ≠ b }
  triplexPaenitentia :=
    ⟨⟨"actus_paenitentis_et_absolutio"⟩,
     ⟨"poenitentia_interior"⟩,
     ⟨"remissio_peccati"⟩⟩
  deus := EntitasUniversi.deusActusPurus
  paenitens := EntitasUniversi.homo paulusViator
  sacerdos := EntitasUniversi.homo petrusViator
  viator := EntitasUniversi.homo paulusViator
  damnatus := EntitasUniversi.homo paenitensStatusDamnatus
  ratioSacramenti := ⟨"sacramentum_paenitentiae"⟩
  ratioVirtutis := ⟨"virtus_paenitentiae"⟩
  statusPaenitentis := paulusViator.statusViae
  predOccultatioPeccati :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadOccultationemInActuPeccati⟩
  predFundamentumPoenit :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadFundamentumSecundaeAedificationis⟩
  predGaudiumEtTristitia :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadActumVoluntatisDiversisRespectibus⟩
  predActusCaritatis :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadActumImperatumACaritate⟩
  predIustumPaenitentiae :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadIustumInterInaequales⟩
  predPrioritasVirtutis :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadOrdinemTemporisActus⟩
  predRemissioSinePoenit :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadRemissionemSineSacramento⟩
  predMaculaAnimae :=
    ⟨fun _ => False, fun r _ => r = RespectusPaenitentiae.quoadMaculamInordinataeAffectionis⟩
  poenitentiaEstSacramentum := True
  actusPaenitentisProMateriaSensibili := True
  absolutioSacerdotisCompletaForma := True
  sacramentumTantumActusExterni := True
  resEtSacramentumPoenitentiaInterior := True
  resTantumRemissioPeccati := True
  actusPaenitentisMateriaProxima := True
  peccataMateriaRemotaDetestanda := True
  respicitPrincipaliter := fun s => s = SpeciesPeccati.mortaleActuale
  poenitentiaAdProbandumPeccata := False
  formaSacramentiEgoTeAbsolvo := True
  sacerdosAbsolvitMinisterialiter := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  formaMereDeprecativaSufficit := False
  requiriturSpecialisRevelatioSacerdoti := False
  impositioManusSignificatAbundantiam := True
  impositioManusNecessariaInPoenitentia := False
  verbaAbsolutionisPerficiuntSacramentum := True
  necessariaExSuppositionePostPeccatum := True
  necessariaAbsoluteProInnocentibus := False
  christusPotuitSineSacramentoAbsolvere := True
  sinePoenitentiaInternaRemissioAdulti := False
  sacramentaPerSePraeceduntPerAccidens := True
  poenitentiaSecundaTabulaPostNaufragium := True
  occultatioPeccatiPostFactumEstTabula := False
  materiaExPrincipioNaturaliRationis := True
  determinatioClaviumExChristiPassione := True
  convenienterInstitutaInNovaLege := True
  christusDebuitIpsaUtendoPeccare := False
  poenitentiaInternaDuratUsqueAdFinem := True
  poenitentiaExternaAdCertumTempus := True
  licetUnquamDePeccatoPraeteritoComplacere := False
  poenitentiaActualisContinuaPossibilis := False
  poenitentiaHabitualisContinuaDebita := True
  dolorSensitivusEtGaudiumSensitivumSimul := False
  dolorModerationeVirtutisRegulatur := True
  poenitentiaIterariPotestIndefinite := True
  novatianiErraveruntNegandoIterationem := True
  caritasInViaAmittiPotest := True
  misericordiaDeiSuperatNumerumPeccatorum := True
  poenitentiaSolemnisSemperIteratur := False
  poenitentiaEstVirtusElectiva := True
  poenitentiaUtPassioEstVirtus := False
  intentioRemovendiOffensamDeiRationabilis := True
  poenitentiaEstVirtusSpecialis := True
  destruitPeccatumUtOffensamDei := True
  poenitentiaEstVirtusGeneralisUtCaritas := False
  poenitentiaEstSpeciesIustitiae := True
  poenitentiaEstIustitiaCommutativa := True
  poenitentiaEstVirtusTheologica := False
  participatPrudentiamTemperantiamFortitudinem := True
  poenitentiaVirtusInVoluntateSubiectatur := True
  poenitentiaPassioInConcupiscibili := True
  poenitentiaInMemoriaSubiectatur := False
  voluntasMovetOmnesPotentiasAnimae := True
  principiumActusEstConversioDei := True
  oriturExTimore := fun _ => True
  timorFilialisImmediatumPrincipium := True
  oriturExSoloHomineSineDeo := False
  virtutesConnectunturSimulInInfusione := True
  theologicaePraeceduntNaturaPoenitentiam := True
  poenitentiaSimpliciterPrimaVirtutum := False
  omnePeccatumInViaRemissibile := True
  peccatumDamnatorumEtDaemonumRemissibile := False
  blasphemiaInSpiritumSanctumImpaenitentiaFinalis := True
  sineVirtutePoenitentiaeRemissibileAdulti := False
  gratiaDeiCausatBonumInGrato := True
  inParvulisSineActuProprioPerGratiam := True
  unumMortaleSineAlioRemittiPotest := False
  omniaMortaliaHabentAversionemADeo := True
  misericordiaDeiPerfecteRemittit := True
  remissaCulpaRemittiturPoenaAeterna := True
  reatusPoenaeTemporalisRemanerePotest := True
  gratiaOperansTollitCulpamEtAeternam := True
  gratiaCooperansTollitTemporalem := True
  reliquiaeDispositionesRemanerePossunt := True
  reliquiaeSuntDebilitataeNonDominantes := True
  reliquiaeSemperAequaliterInstantaneoTolluntur := False
  remissioPrincipaliterPerClavesSacramenti := True
  remissioSecundarioPerActusVirtutis := True
  virtusPoenitentiaeSolaSineGratiaRemittit := False
  venialeSinePoenitentiaSaltemVirtualiRemittitur := False
  displicentiaHabitualisSolaSufficitProVeniali := False
  requiriturPropositumMinusPeccandiVenialiter := True
  venialeContrariaturHabituiCaritatis := False
  venialeImpeditFervoremCaritatis := True
  requiriturNovaInfusioHabitualisProVeniali := False
  sufficitMotusGratiaeVelCaritatis := True
  remittunturVenialiaPer := fun _ => True
  aspersioneAquaeBenedictaeExcitaturFervor := True
  tunsioPectorisSemperTollitTotamPoenam := False
  venialeSineMortaliRemittiPotest := False
  peccatumMortaleExcluditHabitumGratiae := True
  obiectioHold := fun _ _ => False
  sedContraHold := fun _ n => n = 1
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun n => match n.target with
    | .obj _ => True
    | .sc _ => False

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
      formaMereDeprecativaSufficit := True
      formaSacramentiEgoTeAbsolvo := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact (thm_III_q84_a3 M_counter hB).2.2.2.1 trivial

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
    { necessariumAbsolute := fun _ => True
      necessariumExSuppositione := fun _ => True
      conveniens := fun _ => True
      possibile := fun _ => True
      abs_impl_supp := fun _ _ => trivial
      supp_impl_poss := fun _ _ => trivial
      conv_impl_poss := fun _ _ => trivial }
  let M_counter : III_Q84_Q87_DePaenitentiaState :=
    { baseCounterfeitState with
      ordoModalis := collapseModalis
      necessariaAbsoluteProInnocentibus := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_III_q84_a5 M_counter hB).2.2.2.1 trivial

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
      poenitentiaIterariPotestIndefinite := False
      novatianiErraveruntNegandoIterationem := False }
  refine ⟨M_counter, ⟨id, id⟩, ?_⟩
  intro hB
  exact (thm_III_q84_a10 M_counter hB).2.1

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
    { baseCounterfeitState with unumMortaleSineAlioRemittiPotest := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact (thm_III_q86_a3 M_counter hB).2.1 trivial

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
      venialeSineMortaliRemittiPotest := True
      peccatumMortaleExcluditHabitumGratiae := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact (thm_III_q87_a4 M_counter hB).2.1 trivial

end FormalSumma.Mutants.III_Q84_Q87_DePaenitentiaMutants
