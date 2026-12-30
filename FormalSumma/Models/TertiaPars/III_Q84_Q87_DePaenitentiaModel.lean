import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q84_Q87_DePaenitentia

/-!
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "Virtus", "Iustitia", "Gratia", "PeccatumMortale", "PeccatumVeniale", "NecessariumExSuppositione", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "Canonical witness model instantiating III_Q84_Q87_DePaenitentiaState over the orthogonal Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia, defaultIP) and proving satisfaction of RespondeoBody across all 26 articles of ST III, qq. 84-87."
-/

namespace FormalSumma.Models.III_Q84_Q87_DePaenitentiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q84_Q87_DePaenitentia
open FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia

/-- Canonical Thomistic universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: Domain `|D| > 1` witness proving `petrusViator` and `paulusViator`
in `witnessUniverse` are distinct rational agents, alongside distinct ontological grades. -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo paulusViator := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_⟩
  · decide
  · intro h
    cases h
  · intro h
    cases h

private def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

private def paenitensStatusDamnatus : RationalAgentState :=
  stepMors paulusViator StatusViae.damnatus

/-- Canonical model state instantiating `III_Q84_Q87_DePaenitentiaState` over `EntitasUniversi`,
grounded in `Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState :
    FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.III_Q84_Q87_DePaenitentiaState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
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
  -- Question 84, Article 1
  poenitentiaEstSacramentum := True
  actusPaenitentisProMateriaSensibili := True
  absolutioSacerdotisCompletaForma := True
  sacramentumTantumActusExterni := True
  resEtSacramentumPoenitentiaInterior := True
  resTantumRemissioPeccati := True
  -- Question 84, Article 2
  actusPaenitentisMateriaProxima := True
  peccataMateriaRemotaDetestanda := True
  respicitPrincipaliter := fun s => s = SpeciesPeccati.mortaleActuale
  poenitentiaAdProbandumPeccata := False
  -- Question 84, Article 3
  formaSacramentiEgoTeAbsolvo := True
  sacerdosAbsolvitMinisterialiter := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  formaMereDeprecativaSufficit := False
  requiriturSpecialisRevelatioSacerdoti := False
  -- Question 84, Article 4
  impositioManusSignificatAbundantiam := True
  impositioManusNecessariaInPoenitentia := False
  verbaAbsolutionisPerficiuntSacramentum := True
  -- Question 84, Article 5
  necessariaExSuppositionePostPeccatum := True
  necessariaAbsoluteProInnocentibus := False
  christusPotuitSineSacramentoAbsolvere := True
  sinePoenitentiaInternaRemissioAdulti := False
  -- Question 84, Article 6
  sacramentaPerSePraeceduntPerAccidens := True
  poenitentiaSecundaTabulaPostNaufragium := True
  occultatioPeccatiPostFactumEstTabula := False
  -- Question 84, Article 7
  materiaExPrincipioNaturaliRationis := True
  determinatioClaviumExChristiPassione := True
  convenienterInstitutaInNovaLege := True
  christusDebuitIpsaUtendoPeccare := False
  -- Question 84, Article 8
  poenitentiaInternaDuratUsqueAdFinem := True
  poenitentiaExternaAdCertumTempus := True
  licetUnquamDePeccatoPraeteritoComplacere := False
  -- Question 84, Article 9
  poenitentiaActualisContinuaPossibilis := False
  poenitentiaHabitualisContinuaDebita := True
  dolorSensitivusEtGaudiumSensitivumSimul := False
  dolorModerationeVirtutisRegulatur := True
  -- Question 84, Article 10
  poenitentiaIterariPotestIndefinite := True
  novatianiErraveruntNegandoIterationem := True
  caritasInViaAmittiPotest := True
  misericordiaDeiSuperatNumerumPeccatorum := True
  poenitentiaSolemnisSemperIteratur := False
  -- Question 85, Article 1
  poenitentiaEstVirtusElectiva := True
  poenitentiaUtPassioEstVirtus := False
  intentioRemovendiOffensamDeiRationabilis := True
  -- Question 85, Article 2
  poenitentiaEstVirtusSpecialis := True
  destruitPeccatumUtOffensamDei := True
  poenitentiaEstVirtusGeneralisUtCaritas := False
  -- Question 85, Article 3
  poenitentiaEstSpeciesIustitiae := True
  poenitentiaEstIustitiaCommutativa := True
  poenitentiaEstVirtusTheologica := False
  participatPrudentiamTemperantiamFortitudinem := True
  -- Question 85, Article 4
  poenitentiaVirtusInVoluntateSubiectatur := True
  poenitentiaPassioInConcupiscibili := True
  poenitentiaInMemoriaSubiectatur := False
  voluntasMovetOmnesPotentiasAnimae := True
  -- Question 85, Article 5
  principiumActusEstConversioDei := True
  oriturExTimore := fun _ => True
  timorFilialisImmediatumPrincipium := True
  oriturExSoloHomineSineDeo := False
  -- Question 85, Article 6
  virtutesConnectunturSimulInInfusione := True
  theologicaePraeceduntNaturaPoenitentiam := True
  poenitentiaSimpliciterPrimaVirtutum := False
  -- Question 86, Article 1
  omnePeccatumInViaRemissibile := True
  peccatumDamnatorumEtDaemonumRemissibile := False
  blasphemiaInSpiritumSanctumImpaenitentiaFinalis := True
  -- Question 86, Article 2
  sineVirtutePoenitentiaeRemissibileAdulti := False
  gratiaDeiCausatBonumInGrato := True
  inParvulisSineActuProprioPerGratiam := True
  -- Question 86, Article 3
  unumMortaleSineAlioRemittiPotest := False
  omniaMortaliaHabentAversionemADeo := True
  misericordiaDeiPerfecteRemittit := True
  -- Question 86, Article 4
  remissaCulpaRemittiturPoenaAeterna := True
  reatusPoenaeTemporalisRemanerePotest := True
  gratiaOperansTollitCulpamEtAeternam := True
  gratiaCooperansTollitTemporalem := True
  -- Question 86, Article 5
  reliquiaeDispositionesRemanerePossunt := True
  reliquiaeSuntDebilitataeNonDominantes := True
  reliquiaeSemperAequaliterInstantaneoTolluntur := False
  -- Question 86, Article 6
  remissioPrincipaliterPerClavesSacramenti := True
  remissioSecundarioPerActusVirtutis := True
  virtusPoenitentiaeSolaSineGratiaRemittit := False
  -- Question 87, Article 1
  venialeSinePoenitentiaSaltemVirtualiRemittitur := False
  displicentiaHabitualisSolaSufficitProVeniali := False
  requiriturPropositumMinusPeccandiVenialiter := True
  -- Question 87, Article 2
  venialeContrariaturHabituiCaritatis := False
  venialeImpeditFervoremCaritatis := True
  requiriturNovaInfusioHabitualisProVeniali := False
  sufficitMotusGratiaeVelCaritatis := True
  -- Question 87, Article 3
  remittunturVenialiaPer := fun _ => True
  aspersioneAquaeBenedictaeExcitaturFervor := True
  tunsioPectorisSemperTollitTotamPoenam := False
  -- Question 87, Article 4
  venialeSineMortaliRemittiPotest := False
  peccatumMortaleExcluditHabitumGratiae := True
  -- Disputatio predicates
  obiectioHold := fun _ _ => False
  sedContraHold := fun _ n => n = 1
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun n => match n.target with
    | .obj _ => True
    | .sc _ => False

/-- Semantic soundness theorem proving `witnessState` satisfies `RespondeoBody` across all 26 articles. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q84_Q87_DePaenitentia.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioSound
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro _ _ _ _; exact ⟨trivial, id⟩
    · intro _ _ _ _; exact ⟨trivial, id⟩
    · intro _ _ _; exact ⟨trivial, id⟩
    · intro _ _ _ h; exact False.elim h
  · -- Body_III_q84_a1
    exact ⟨trivial, trivial, trivial, trivial, trivial, trivial,
      by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
      trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q84_a2
    exact ⟨trivial, trivial, rfl,
      by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, id,
      trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q84_a3
    exact ⟨trivial, rfl, id, id, trivial, rfl,
      trivial, trivial, trivial, trivial, trivial⟩
  · -- Body_III_q84_a4
    exact ⟨trivial, id, trivial, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q84_a5
    exact ⟨trivial, trivial, id, trivial, id, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q84_a6
    exact ⟨trivial, trivial, id, id, rfl, id, rfl, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q84_a7
    exact ⟨trivial, trivial, trivial, trivial, id, trivial, rfl,
      trivial, trivial, trivial, trivial⟩
  · -- Body_III_q84_a8
    exact ⟨trivial, trivial, id, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q84_a9
    exact ⟨id, trivial, id, trivial, id, rfl, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q84_a10
    exact ⟨trivial, trivial, trivial, trivial, id, trivial, rfl,
      trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- Body_III_q85_a1
    exact ⟨trivial, id, trivial, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q85_a2
    exact ⟨trivial, trivial, id, id, rfl, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q85_a3 (NON-BIJ)
    exact ⟨trivial, trivial, id, trivial, id, rfl, trivial, rfl,
      trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- Body_III_q85_a4
    exact ⟨trivial, trivial, id, trivial, trivial, rfl,
      trivial, trivial, trivial, trivial⟩
  · -- Body_III_q85_a5
    exact ⟨trivial, trivial, trivial, trivial, id, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q85_a6
    exact ⟨trivial, trivial, id, id, rfl, by dsimp [witnessState]; decide,
      trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q86_a1
    exact ⟨rfl, trivial, id, trivial, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q86_a2
    exact ⟨id, trivial, trivial, id, rfl, by dsimp [witnessState]; decide,
      trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q86_a3
    exact ⟨id, trivial, trivial, trivial, rfl,
      trivial, trivial, trivial, trivial, trivial⟩
  · -- Body_III_q86_a4
    exact ⟨trivial, trivial, trivial, trivial, by dsimp [witnessState]; decide,
      trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q86_a5
    exact ⟨trivial, trivial, id, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q86_a6
    exact ⟨trivial, trivial, id, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q87_a1
    exact ⟨id, id, trivial, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q87_a2
    exact ⟨id, trivial, id, trivial, id, rfl, by dsimp [witnessState]; decide,
      trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q87_a3
    exact ⟨trivial, trivial, trivial, trivial, id, trivial, rfl, trivial, trivial, trivial⟩
  · -- Body_III_q87_a4
    exact ⟨id, trivial, trivial, rfl, trivial, trivial, trivial⟩

end FormalSumma.Models.III_Q84_Q87_DePaenitentiaModel
