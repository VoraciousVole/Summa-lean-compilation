import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q79_Q81_DeEucharistia

/-!
@provenance st_id="III.q79.a3" locus="obiectio" authorship=ADVERSARIAL_MUTANT register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Sacramentum", "Conscientia", "Ius", "Concomitantia", "Substantia", "CorpusChristiVerum", "SanguisChristi"]
@english_summary "Counterfeit-satisfiable adversarial mutant suite for ST III, qq. 79-81 (DeEucharistia), proving both refutation under RespondeoBody and counterfeit satisfiability (∃ M, Mutant M ∧ ¬ RespondeoBody M) for 4 OBJ-* objection mutants and 4 MUT-* historical counter-positions."
-/

namespace FormalSumma.Mutants.III_Q79_Q81_DeEucharistiaMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q79_Q81_DeEucharistia
open FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia
open FormalSumma.Models

/-! ### Self-Contained Base Witness Over `Ω₀` (For Minimal Single-Field Mutations) -/

private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

private def baseStatus : StatusConsecrationis EntitasUniversi where
  substantiaPanisAnte      := True
  substantiaPanisPost      := False
  corpusChristiVerumPost   := True
  annihilatioPanis         := False
  accidentiaPanisRemanent  := True
  dimensioQuantitativaSust := True
  estConversioTotalis      := True

private def baseNexus : List NexusDisputationis :=
  [ ⟨id_III_q79_a1, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q79_a1, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q79_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q79_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q79_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a3, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q79_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a4, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q79_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a5, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q79_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a6, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q79_a7, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a7, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q79_a8, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q79_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a8, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a1, 3, some 3, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a3, 3, some 3, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a4, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a4, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q80_a4, 5, some 5, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a5, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a5, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a6, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a7, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a7, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a7, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q80_a7, 5, some 5, .refutedPremise⟩
  , ⟨id_III_q80_a8, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a8, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a8, 4, some 4, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a8, 5, some 5, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a8, 6, some 6, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a9, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a9, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a9, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a10, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a10, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a10, 3, some 3, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a10, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q80_a10, 5, some 5, .refutedPremise⟩
  , ⟨id_III_q80_a11, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a11, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a11, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a12, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a12, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a12, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q81_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a1, 3, some 3, .distinguishedSecundumQuid⟩
  , ⟨id_III_q81_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q81_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a3, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q81_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a4, 3, some 3, .refutedPremise⟩
  ]

private def baseState : III_Q79_Q81_DeEucharistiaState where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis := baseOrdoModalis
  statusPanis := baseStatus
  statusVini  := baseStatus
  eucharistia        := .speciesEucharisticaSineSubiecto
  corpusChristiVerum := .deusActusPurus
  sanguisChristi     := .deusActusPurus
  speciesPanis       := .speciesEucharisticaSineSubiecto
  speciesVini        := .speciesEucharisticaSineSubiecto
  homoViator         := .homo petrusViator
  angelus            := .angelusMichael
  animalIrrationale  := .panisSubstantia
  peccator           := .homo paulusViator
  iustus             := .homo petrusViator
  esseGratiae     := ⟨.speciesEucharisticaSineSubiecto⟩
  naturaHumana    := ⟨.homo petrusViator⟩
  ratioSacramenti := ⟨"SacramentumEucharistiae"⟩
  predCollatioGratiae :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadCausamInstrumentalem ∧ x = .speciesEucharisticaSineSubiecto }
  predNutrimentumVivorum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadNutrimentumSpiritualiterVivorum ∧ x = .speciesEucharisticaSineSubiecto }
  predImpedimentumVenialis :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadFervoremActualemDevotionis ∧ x = .speciesEucharisticaSineSubiecto }
  predManducatioSoliBoni :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadManducationemPerfectamCumEffectu ∧ x = .homo petrusViator }
  predManducatioSacr :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadManducationemSacramentalemTantum ∧ x = .homo paulusViator }
  predPeccatorPoena :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadRemotionemPerPoenitentiamPraecedentem ∧ x = .homo paulusViator }
  predGravitasSacrilegii :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadIrreverentiamInterSacramenta ∧ x = .homo paulusViator }
  predIeiunium :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .homo petrusViator ∧
        (r = .quoadDeterminatioPositivaEcclesiae ∨
         r = .quoadImpedimentumExIndevotioneVelMedicina ∨
         r = .quoadSumptionemNonCibalem) }
  predSumptioQuotidiana :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadFervoremEtReverentiamQuotidianam ∧ x = .homo petrusViator }
  predChristusSumens :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadExemplarEtDelectationemSpiritualem ∧ x = .deusActusPurus }
  confertGratiam                      := fun x => x = .speciesEucharisticaSineSubiecto
  passioChristiOperaturUt             := fun m => m = .causaInstrumentalis
  perModumNutrimentiSpiritualis       := True
  adeptioGloriaEstEffectus            := fun x => x = .speciesEucharisticaSineSubiecto
  ordinatInStatum                     := fun s => s = .comprehensorBeatus
  introducitStatimInGloriam           := False
  remittitPeccatumMortalePerSe        := False
  remittitPeccatumMortalePerAccidens  := True
  conscientiaPeccatiMortalisImpedit   := True
  remittitPeccatumVeniale             := True
  resSacramentiEstCaritas             := True
  fervorCaritatisExstinguitVeniale    := True
  remittitSemperTotamPoenam           := False
  sufficiensExSeAdTotamPoenam         := True
  remissioPoenaeSecundumDevotionem    := True
  praeservatAPeccatisFuturis          := True
  repellitDaemones                    := True
  tollitLiberumArbitriumDefectibile   := False
  habetAspectum                       := fun _ => True
  prodestAliisQuamSumentibus          := fun a => a = .utSacrificium
  impeditEffectumSimpliciter          := False
  impeditFervoremActualemSecundumQuid := True
  manducatChristum := fun u m =>
    (u = .homo petrusViator ∧ (m = .sacramentaliter ∨ m = .spiritualiter)) ∨
    (u = .angelusMichael ∧ m = .spiritualiter) ∨
    (u = .homo paulusViator ∧ m = .sacramentaliter)
  distinguiturManducatioDuplex         := True
  soliHominiConvenitManducareSpirit    := False
  peccatorManducansSacramentaliter     := True
  corpusChristiReceditAPeccatore       := False
  peccatorManducansPeccatGraviter      := True
  conscientiaPeccatiMortalisSacrilegium := True
  estGravissimumOmniumSimpliciter      := False
  graviorInficitIrreverentiaInterSacr  := True
  denegandumPeccatoriInForo            := fun f => f = .peccatorNotorius
  pollutioNocturnaImpeditExSe          := False
  pollutioImpeditExConsensusVelPerturb := True
  ieiuniumRequisitumExStatutoEcclesiae := True
  ieiuniumEstDeNecessitateDivina       := False
  dispensatioInNecessitateMortis       := True
  exhibendumNumquamHabentibusRationem  := False
  exhibendumHabentibusPriusDevotionem  := True
  licitumEstQuotidieSumere             := True
  licitumOmninoAbstinere               := False
  abstinereAdTempusExHumilitateLicitum := True
  sacerdosDebetSubUtraqueSpecieSumere  := True
  licitumPopuloSumereCorpusSineSang    := True
  praesentiaTotiusChristiPerConcomit   := True
  christusSumpsitCorpusEtSanguinemSuum := True
  christusSumpsitPropterAugmentumGrat  := False
  christusSumpsitUtExemplarEtDelectat  := True
  christusDeditCorpusSuumIudae         := True
  exemplumNonDenegandiOccultis         := True
  corpusChristiEratPassibileSecundumSe := True
  corpusDatumModo                      := fun m => m = .perModumSubstantiae
  datumImpassibiliter                  := True
  subSpecieInTriduoInStatuMortis       := True
  divinitasRemansissetUnitaInTriduo    := True
  animaChristiPerConcomitInTriduo      := False
  sanguisSubPanePerConcomitInTriduo    := False
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ _ => True
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun n => n ∈ baseNexus

/-! ### Objection Mutants (`OBJ-*`) -/

/-- `OBJ_EucharistiaRemittitMortalePerSe` (`III.q79.a3`):
Asserts that the Eucharist remits mortal sin *per se* even for one conscious of mortal sin. -/
def OBJ_EucharistiaRemittitMortalePerSe (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.remittitPeccatumMortalePerSe

theorem OBJ_EucharistiaRemittitMortalePerSe_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ OBJ_EucharistiaRemittitMortalePerSe M := by
  intro M hB hM
  exact (thm_III_q79_a3 M hB).2.2.1 hM

theorem OBJ_EucharistiaRemittitMortalePerSe_counterfeit_sat :
    ∃ M_counter, OBJ_EucharistiaRemittitMortalePerSe M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with remittitPeccatumMortalePerSe := True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_EucharistiaRemittitMortalePerSe_refuted M_c hB trivial

/-- `OBJ_EucharistiaBeneficitAliisUtSacramentum` (`III.q79.a7`):
Asserts that the Eucharist benefits others besides the recipient *ut sacramentum* rather than
specifically *ut sacrificium*. -/
def OBJ_EucharistiaBeneficitAliisUtSacramentum (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.prodestAliisQuamSumentibus AspectusEucharistiae.utSacramentum

theorem OBJ_EucharistiaBeneficitAliisUtSacramentum_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ OBJ_EucharistiaBeneficitAliisUtSacramentum M := by
  intro M hB hM
  exact (thm_III_q79_a7 M hB).2.2.2.1 hM

theorem OBJ_EucharistiaBeneficitAliisUtSacramentum_counterfeit_sat :
    ∃ M_counter, OBJ_EucharistiaBeneficitAliisUtSacramentum M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with prodestAliisQuamSumentibus := fun _ => True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_EucharistiaBeneficitAliisUtSacramentum_refuted M_c hB trivial

/-- `OBJ_IeiuniumEstDeNecessitateDivina` (`III.q80.a8`):
Asserts that the Eucharistic fast is of divine necessity rather than positive ecclesiastical *determinatio*. -/
def OBJ_IeiuniumEstDeNecessitateDivina (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.ieiuniumEstDeNecessitateDivina

theorem OBJ_IeiuniumEstDeNecessitateDivina_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ OBJ_IeiuniumEstDeNecessitateDivina M := by
  intro M hB hM
  exact (thm_III_q80_a8 M hB).2.2.2.1 hM

theorem OBJ_IeiuniumEstDeNecessitateDivina_counterfeit_sat :
    ∃ M_counter, OBJ_IeiuniumEstDeNecessitateDivina M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with ieiuniumEstDeNecessitateDivina := True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_IeiuniumEstDeNecessitateDivina_refuted M_c hB trivial

/-- `OBJ_CorpusChristiDatumPerModumQuantitatis` (`III.q81.a3`):
Asserts that Christ gave His body at the Last Supper *per modum quantitatis* rather than *per modum substantiae*. -/
def OBJ_CorpusChristiDatumPerModumQuantitatis (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.corpusDatumModo ModusCorporisChristi.perModumQuantitatis

theorem OBJ_CorpusChristiDatumPerModumQuantitatis_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ OBJ_CorpusChristiDatumPerModumQuantitatis M := by
  intro M hB hM
  exact (thm_III_q81_a3 M hB).2.2.2.2.1 hM

theorem OBJ_CorpusChristiDatumPerModumQuantitatis_counterfeit_sat :
    ∃ M_counter, OBJ_CorpusChristiDatumPerModumQuantitatis M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with corpusDatumModo := fun m => m = .perModumQuantitatis }
  refine ⟨M_c, rfl, ?_⟩
  intro hB
  exact OBJ_CorpusChristiDatumPerModumQuantitatis_refuted M_c hB rfl

/-! ### Historical Counter-Position Mutants (`MUT-*`) -/

/-- `MUT_Receptionism_ReceditAPeccatore` (`III.q80.a3`):
Claims Christ's body withdraws from unworthy communicants so that sinners do not eat Christ sacramentally. -/
def MUT_Receptionism_ReceditAPeccatore (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.corpusChristiReceditAPeccatore ∧
  ¬ M.manducatChristum M.peccator ModusManducandi.sacramentaliter

theorem MUT_Receptionism_ReceditAPeccatore_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ MUT_Receptionism_ReceditAPeccatore M := by
  intro M hB hM
  exact (thm_III_q80_a3 M hB).2.2.2.2.1 hM.1

theorem MUT_Receptionism_ReceditAPeccatore_counterfeit_sat :
    ∃ M_counter, MUT_Receptionism_ReceditAPeccatore M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with
      corpusChristiReceditAPeccatore := True
      manducatChristum := fun u m =>
        (u = .homo petrusViator ∧ (m = .sacramentaliter ∨ m = .spiritualiter)) ∨
        (u = .angelusMichael ∧ m = .spiritualiter) }
  have hMut : MUT_Receptionism_ReceditAPeccatore M_c := by
    refine ⟨trivial, ?_⟩
    intro h
    rcases h with ⟨h1, _⟩ | ⟨_, h2⟩
    · simp [M_c, baseState, petrusViator, paulusViator] at h1
    · cases h2
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_Receptionism_ReceditAPeccatore_refuted M_c hB hMut

/-- `MUT_DonatistPublicRefusalOfOccultSinners` (`III.q80.a6`, `III.q81.a2`):
Claims the minister must publicly deny communion even to occult sinners in the external forum. -/
def MUT_DonatistPublicRefusalOfOccultSinners (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.denegandumPeccatoriInForo ForumPeccatoris.peccatorOccultus

theorem MUT_DonatistPublicRefusalOfOccultSinners_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ MUT_DonatistPublicRefusalOfOccultSinners M := by
  intro M hB hM
  exact (thm_III_q80_a6 M hB).2.2.2.1 hM

theorem MUT_DonatistPublicRefusalOfOccultSinners_counterfeit_sat :
    ∃ M_counter, MUT_DonatistPublicRefusalOfOccultSinners M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with denegandumPeccatoriInForo := fun _ => True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact MUT_DonatistPublicRefusalOfOccultSinners_refuted M_c hB trivial

/-- `MUT_Utraquism_PopuloNonLicitumSubUnaSpecie` (`III.q80.a12`):
Denies that lay recipients may lawfully receive Christ's body under the host alone by concomitance. -/
def MUT_Utraquism_PopuloNonLicitumSubUnaSpecie (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  ¬ M.licitumPopuloSumereCorpusSineSang ∨
  ¬ M.praesentiaTotiusChristiPerConcomit

theorem MUT_Utraquism_PopuloNonLicitumSubUnaSpecie_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ MUT_Utraquism_PopuloNonLicitumSubUnaSpecie M := by
  intro M hB hM
  have h12 := thm_III_q80_a12 M hB
  rcases hM with hL | hP
  · exact hL h12.2.2.1
  · exact hP h12.2.2.2.1

theorem MUT_Utraquism_PopuloNonLicitumSubUnaSpecie_counterfeit_sat :
    ∃ M_counter, MUT_Utraquism_PopuloNonLicitumSubUnaSpecie M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with licitumPopuloSumereCorpusSineSang := False }
  have hMut : MUT_Utraquism_PopuloNonLicitumSubUnaSpecie M_c := Or.inl id
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_Utraquism_PopuloNonLicitumSubUnaSpecie_refuted M_c hB hMut

/-- `MUT_Triduum_AnimaEtSanguisPerConcomitantiam` (`III.q81.a4`):
Asserts that during the *triduum mortis*, Christ's soul or blood would remain under the host by
concomitance despite real separation in death. -/
def MUT_Triduum_AnimaEtSanguisPerConcomitantiam (M : III_Q79_Q81_DeEucharistiaState) : Prop :=
  M.animaChristiPerConcomitInTriduo ∨
  M.sanguisSubPanePerConcomitInTriduo

theorem MUT_Triduum_AnimaEtSanguisPerConcomitantiam_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M →
         ¬ MUT_Triduum_AnimaEtSanguisPerConcomitantiam M := by
  intro M hB hM
  have h4 := thm_III_q81_a4 M hB
  rcases hM with hA | hS
  · exact h4.2.2.2.1 hA
  · exact h4.2.2.2.2.1 hS

theorem MUT_Triduum_AnimaEtSanguisPerConcomitantiam_counterfeit_sat :
    ∃ M_counter, MUT_Triduum_AnimaEtSanguisPerConcomitantiam M_counter ∧
                 ¬ FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody M_counter := by
  let M_c : III_Q79_Q81_DeEucharistiaState :=
    { baseState with animaChristiPerConcomitInTriduo := True }
  have hMut : MUT_Triduum_AnimaEtSanguisPerConcomitantiam M_c := Or.inl trivial
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_Triduum_AnimaEtSanguisPerConcomitantiam_refuted M_c hB hMut

end FormalSumma.Mutants.III_Q79_Q81_DeEucharistiaMutants
