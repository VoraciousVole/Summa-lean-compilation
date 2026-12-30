import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

/-!
@provenance st_id="III.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Concomitantia", "Sacramentum", "SanguisChristi", "Accidens", "PerSe", "PerAccidens", "Virtus", "CausaInstrumentalis", "Conveniens"]
@english_summary "Independent adversarial mutant suite (7 OBJ_/MUT_ counter-positions) for III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae (ST III, qq. 76 and 78), proving both refutation by RespondeoBody and counterfeit satisfiability without importing the canonical Model file."
-/

namespace FormalSumma.Mutants.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
open FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

/-- Local baseline modal structure independent of the Model file, used solely to build counterfeit
carrier states for `*_counterfeit_sat` witnesses. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ Ω₀.dimensioSust = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

private def counterfeitStatusConsecrationis : StatusConsecrationis EntitasUniversi where
  substantiaPanisAnte      := False
  substantiaPanisPost      := False
  corpusChristiVerumPost   := False
  annihilatioPanis         := False
  accidentiaPanisRemanent  := False
  dimensioQuantitativaSust := False
  estConversioTotalis      := False

/-- Local neutral carrier state grounded in `Ω₀` (intentionally NOT claimed to satisfy
`RespondeoBody`) from which each mutant flips its targeted field to exhibit a counterfeit model. -/
private def counterfeitBase :
    FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState where
  ip               := suspendedIP
  U                := EntitasUniversi
  ontologia        := omega0Ontologia
  ordoModalis      := counterfeitOrdoModalis
  statusPanis      := counterfeitStatusConsecrationis
  statusVini       := counterfeitStatusConsecrationis
  mediumCognitivum := ⟨.speciesEucharisticaSineSubiecto, .speciesEucharisticaSineSubiecto⟩

  corpusChristiVerum      := .panisSubstantia
  sanguisChristi          := .albedoInhaerens
  animaChristi            := .angelusMichael
  divinitasChristi        := .deusActusPurus
  dimensioCorporisChristi := .albedoInhaerens
  speciesPanis            := .speciesEucharisticaSineSubiecto
  speciesVini             := .speciesEucharisticaSineSubiecto
  formaPanis              := .panisSubstantia
  formaVini               := .panisSubstantia
  sacramentum             := .speciesEucharisticaSineSubiecto

  esseChristi         := ⟨.deusActusPurus⟩
  naturaHumanaChristi := ⟨.homo petrusViator⟩
  suppositumChristi   := ⟨.deusActusPurus⟩

  predConcomitantiaSanguinis := ⟨fun _ => False, fun _ _ => False⟩
  predDimensioChristi        := ⟨fun _ => False, fun _ _ => False⟩
  predMotusChristi           := ⟨fun _ => False, fun _ _ => False⟩
  predApparitioMiraculosa    := ⟨fun _ => False, fun _ _ => False⟩
  predFormaCalicis           := ⟨fun _ => False, fun _ _ => False⟩
  predClausulaeVini          := ⟨fun _ => False, fun _ _ => False⟩
  predEffectusPriorPanis     := ⟨fun _ => False, fun _ _ => False⟩

  parsSpecieiConsecrata := fun _ => False

  totusChristusSubSacramento   := False
  unioHypostaticaInseparabilis := False
  praesentiaSubSpecie          := fun _ _ _ => False

  totusChristusSubUtraqueSpecie := fun _ => False
  distinctioViEtConcomitantia   := False

  totusChristusSubQualibetParteSpecierum     := False
  totusChristusInParte                       := fun _ => False
  conversionisTerminusEstSubstantiaNonDimensio := False
  corpusChristiInPartibusPerModumQuantitatis   := False
  anteFractionemInPartibusPotentiaNonActu      := False

  dimensioCorporisChristiTotaInSacramento := False
  praesentiaDimensionisChristi            := fun _ => False

  corpusChristiInSacramentoLocaliter           := False
  corpusChristiInSacramentoPerModumSubstantiae := False
  commensuratioLociEtDimensionumChristi        := False
  corpusChristiInCaeloLocaliter                := False
  pluraLocaCircumscriptiveSimul                := fun _ => False

  corpusChristiMoveturPerSe                   := False
  corpusChristiMoveturPerAccidensSecundumSpecies := False
  modusMotusSacramentalis                     := CausalitasModus.perSe
  corpusChristiImmobileInCaelo                := False

  corpusChristiSubSacramentoVideturOculoCorporali   := False
  corpusChristiSubSacramentoVideturOculoGlorificato := False
  corpusChristiSubSacramentoVideturOculoIntellectivo := False
  oculusCorporalisVidetTantumAccidentiaExteriora    := False

  verumCorpusChristiRemanetInApparitioneMiraculosa   := False
  modusApparitionisValet                             := fun _ => False
  speciesSacramentalesPropriaeTollunturInApparitione := False

  formaEucharistiaeEstVerbaConsecrationis             := False
  formaConsecrationisPanisEstHocEstCorpusMeum         := False
  formaConsecrationisViniEstHicEstCalixSanguinisMei   := False
  sacramentumPerficiturInConsecrationeNonTantumInUsu  := False
  verbaProferunturExPersonaChristi                    := False

  formaPanisConveniens                     := False
  significatioConversionisPanisCompleta    := False
  particulaEnimDeEssentiaFormaePanis       := False
  verbumSubstantivumEstSignificatPraesens := False

  formaViniConveniens                       := False
  calixSignificatContentumPerMetonymiam     := False
  parsEssentialisFormaeVini                 := False
  clausulaeAdditaeExplicantEffectumPassionis := False

  virtusCreataInstrumentalisInVerbisFormae  := False
  virtusVerborumModus                       := ModusCausalitatisSacramentalis.causaPrincipalis
  virtusInVerbisDerivaturADivinitateChristi := False
  verbaSuntTantumSignaNudaSineVirtute       := False
  virtusInVerbisTransitCumProlatione        := False

  locutionesConsecrationisSuntVerae             := False
  modusLocutionisEst                            := fun _ => False
  pronomenHocDemonstratSubstantiamIndeterminate := False
  veritasLocutionisPraeceditUltimumInstans      := False
  veritasEfficiturInUltimoInstantiProlationis   := False

  formaPanisConsecratAnteFormamVini            := False
  unaquaequeFormaHabetPropriamVirtutemInstantaneam := False
  formaPanisExpectatFormamViniAdSuumEffectum   := False
  ambaeFormaePertinentAdIntegritatemSacrificii := False

  obiectioHold  := fun _ _ => petrusViator ≠ paulusViator
  sedContraHold := fun _ _ => False
  respondeoHold := fun _ => False
  responsioHold := fun _ _ => False
  nexusResolvit := fun _ => False

/-! ### Mutant 1: Blood under Bread Species *ex vi sacramenti* (`ST III, q. 76, a. 2`) -/

/-- Counter-position claiming Christ's blood is present under the species of bread
*ex vi sacramenti* rather than *ex naturali concomitantia*. -/
def OBJ_SanguisSubPaneExViSacramenti
    (M : FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) :
    Prop :=
  M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.sanguisChristi
    ModusExistentiaeInSacramento.exViSacramenti

theorem OBJ_SanguisSubPaneExViSacramenti_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M →
      ¬ OBJ_SanguisSubPaneExViSacramenti M := by
  intro M hB hMut
  have hThm := thm_III_q76_a2 M hB
  exact hThm.2.2.2.2.2.2.1 hMut

theorem OBJ_SanguisSubPaneExViSacramenti_counterfeit_sat :
    ∃ M_counter, OBJ_SanguisSubPaneExViSacramenti M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M_counter := by
  let M_counter :=
    { counterfeitBase with
      praesentiaSubSpecie := fun sp ent mod =>
        sp = SpeciesEucharistica.speciesPanis ∧
        ent = EntitasUniversi.albedoInhaerens ∧
        mod = ModusExistentiaeInSacramento.exViSacramenti }
  have hSat : OBJ_SanguisSubPaneExViSacramenti M_counter := ⟨rfl, rfl, rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_SanguisSubPaneExViSacramenti_refuted M_counter hB hSat⟩

/-! ### Mutant 2: Circumscriptive Local Presence & Multilocation (`ST III, q. 76, a. 5`) -/

/-- Counter-position claiming Christ's body is present *localiter* in the sacrament
by spatial commensuration and occupies multiple places circumscriptively at once. -/
def MUT_Ubiquitarianism_LocalPresence
    (M : FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) :
    Prop :=
  M.corpusChristiInSacramentoLocaliter ∧ M.pluraLocaCircumscriptiveSimul M.corpusChristiVerum

theorem MUT_Ubiquitarianism_LocalPresence_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M →
      ¬ MUT_Ubiquitarianism_LocalPresence M := by
  intro M hB hMut
  have hThm := thm_III_q76_a5 M hB
  exact hThm.2.1 hMut.1

theorem MUT_Ubiquitarianism_LocalPresence_counterfeit_sat :
    ∃ M_counter, MUT_Ubiquitarianism_LocalPresence M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M_counter := by
  let M_counter :=
    { counterfeitBase with
      corpusChristiInSacramentoLocaliter := Ω₀.eucharistia = true
      pluraLocaCircumscriptiveSimul := fun _ => petrusViator ≠ paulusViator }
  have hSat : MUT_Ubiquitarianism_LocalPresence M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hSat, fun hB => MUT_Ubiquitarianism_LocalPresence_refuted M_counter hB hSat⟩

/-! ### Mutant 3: Visibility to a Glorified Bodily Eye (`ST III, q. 76, a. 7`) -/

/-- Objection counter-position (`III.q76.a7`) claiming Christ's body as present in the
sacrament can be seen by a glorified bodily eye. -/
def OBJ_OculusGlorificatus_VidetChristum
    (M : FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) :
    Prop :=
  M.corpusChristiSubSacramentoVideturOculoGlorificato

theorem OBJ_OculusGlorificatus_VidetChristum_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M →
      ¬ OBJ_OculusGlorificatus_VidetChristum M := by
  intro M hB hMut
  have hThm := thm_III_q76_a7 M hB
  exact hThm.2.2.1 hMut

theorem OBJ_OculusGlorificatus_VidetChristum_counterfeit_sat :
    ∃ M_counter, OBJ_OculusGlorificatus_VidetChristum M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M_counter := by
  let M_counter :=
    { counterfeitBase with
      corpusChristiSubSacramentoVideturOculoGlorificato := Ω₀.dimensioSust = true }
  have hSat : OBJ_OculusGlorificatus_VidetChristum M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_OculusGlorificatus_VidetChristum_refuted M_counter hB hSat⟩

/-! ### Mutant 4: Conversion of Christ's Substance in Apparitions (`ST III, q. 76, a. 8`) -/

/-- Counter-position claiming a miraculous apparition of flesh occurs by converting Christ's
sacramental substance into flesh rather than by ocular immutation or exterior species. -/
def MUT_Apparitio_ConversioInCarnem
    (M : FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) :
    Prop :=
  M.modusApparitionisValet ModusApparitionisMiraculosae.conversioSubstantiaeChristiInCarnem

theorem MUT_Apparitio_ConversioInCarnem_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M →
      ¬ MUT_Apparitio_ConversioInCarnem M := by
  intro M hB hMut
  have hThm := thm_III_q76_a8 M hB
  exact hThm.2.2.2.1 hMut

theorem MUT_Apparitio_ConversioInCarnem_counterfeit_sat :
    ∃ M_counter, MUT_Apparitio_ConversioInCarnem M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M_counter := by
  let M_counter :=
    { counterfeitBase with
      modusApparitionisValet := fun m =>
        m = ModusApparitionisMiraculosae.conversioSubstantiaeChristiInCarnem }
  have hSat : MUT_Apparitio_ConversioInCarnem M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_Apparitio_ConversioInCarnem_refuted M_counter hB hSat⟩

/-! ### Mutant 5: Consecratory Words as Bare Signs (`ST III, q. 78, a. 4`) -/

/-- Counter-position claiming the words of consecration are merely bare signs devoid of any
created transient instrumental power. -/
def MUT_SignaNuda_SineVirtute
    (M : FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) :
    Prop :=
  M.verbaSuntTantumSignaNudaSineVirtute

theorem MUT_SignaNuda_SineVirtute_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M →
      ¬ MUT_SignaNuda_SineVirtute M := by
  intro M hB hMut
  have hThm := thm_III_q78_a4 M hB
  exact hThm.2.2.2.2.1 hMut

theorem MUT_SignaNuda_SineVirtute_counterfeit_sat :
    ∃ M_counter, MUT_SignaNuda_SineVirtute M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M_counter := by
  let M_counter :=
    { counterfeitBase with
      verbaSuntTantumSignaNudaSineVirtute := Ω₀.eucharistia = true }
  have hSat : MUT_SignaNuda_SineVirtute M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_SignaNuda_SineVirtute_refuted M_counter hB hSat⟩

/-! ### Mutant 6: Consecratory Locutions as Mere Tropes (`ST III, q. 78, a. 5`) -/

/-- Objection counter-position (`III.q78.a5`) interpreting "This is My body" merely as a
figurative trope rather than a factitive utterance effecting conversion. -/
def OBJ_Tropus_LocutioConsecrationis
    (M : FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) :
    Prop :=
  M.modusLocutionisEst ModusLocutionisVeritatis.figuraAutTropusTantum

theorem OBJ_Tropus_LocutioConsecrationis_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M →
      ¬ OBJ_Tropus_LocutioConsecrationis M := by
  intro M hB hMut
  have hThm := thm_III_q78_a5 M hB
  exact hThm.2.2.2.1 hMut

theorem OBJ_Tropus_LocutioConsecrationis_counterfeit_sat :
    ∃ M_counter, OBJ_Tropus_LocutioConsecrationis M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M_counter := by
  let M_counter :=
    { counterfeitBase with
      modusLocutionisEst := fun m => m = ModusLocutionisVeritatis.figuraAutTropusTantum }
  have hSat : OBJ_Tropus_LocutioConsecrationis M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_Tropus_LocutioConsecrationis_refuted M_counter hB hSat⟩

/-! ### Mutant 7: Bread Form Awaiting Wine Form (`ST III, q. 78, a. 6`) -/

/-- Objection counter-position (`III.q78.a6`) claiming the form for consecrating the bread
must await the consecration of the wine before accomplishing its own conversion. -/
def OBJ_FormaPanisExpectatFormamVini
    (M : FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) :
    Prop :=
  M.formaPanisExpectatFormamViniAdSuumEffectum

theorem OBJ_FormaPanisExpectatFormamVini_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M →
      ¬ OBJ_FormaPanisExpectatFormamVini M := by
  intro M hB hMut
  have hThm := thm_III_q78_a6 M hB
  exact hThm.2.2.2.1 hMut

theorem OBJ_FormaPanisExpectatFormamVini_counterfeit_sat :
    ∃ M_counter, OBJ_FormaPanisExpectatFormamVini M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody M_counter := by
  let M_counter :=
    { counterfeitBase with
      formaPanisExpectatFormamViniAdSuumEffectum := petrusViator ≠ paulusViator }
  have hSat : OBJ_FormaPanisExpectatFormamVini M_counter := omega0_non_trivial_agents
  exact ⟨M_counter, hSat, fun hB => OBJ_FormaPanisExpectatFormamVini_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeMutants
