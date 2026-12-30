import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q79_Q81_DeEucharistia

/-!
@provenance st_id="III.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Virtus", "Concomitantia", "PeccatumMortale", "PeccatumVeniale", "Conscientia", "SanguisChristi", "CorpusChristiVerum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CausaPrincipalis", "CausaInstrumentalis", "Conveniens", "SecundumSe", "PerSe", "PerAccidens", "Ius", "Consensus", "ActusHumanus", "Substantia", "Accidens", "Ratio", "Natura", "Esse"]
@english_summary "Concrete, non-trivial model witness for ST III, qq. 79-81 (24 articles on the effects of the Eucharist, modes and conditions of reception, and Christ's own use of the sacrament) instantiated directly over the canonical Thomistic universe Ω₀, proving RespondeoBody witnessState, exact Ω₀ unification theorems by rfl, and |D| > 1 distinctness."
-/

namespace FormalSumma.Models.III_Q79_Q81_DeEucharistiaModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q79_Q81_DeEucharistia
open FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia
open FormalSumma.Models

/-! ### Canonical Universe Anchor & Non-Collapsing Modality -/

/-- Direct link to the shared canonical Thomistic universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact `rfl` unification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Non-collapsing Thomistic modality separating `conveniens` from `necessariumAbsolute`
(`ST III, q. 1, a. 2`), preventing trivial modal collapse in the model witness. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Consecration status witnessing authentic `Transsubstantiatio` without annihilation
and with dimensive quantity sustained *sine subiecto* (`ST III, q. 80, a. 12`). -/
def witnessStatus : StatusConsecrationis EntitasUniversi where
  substantiaPanisAnte      := True
  substantiaPanisPost      := False
  corpusChristiVerumPost   := True
  annihilatioPanis         := False
  accidentiaPanisRemanent  := True
  dimensioQuantitativaSust := True
  estConversioTotalis      := True

theorem witnessStatus_is_transsubstantiatio :
    estTranssubstantiatioVera witnessStatus :=
  ⟨trivial, id, trivial, id, trivial, trivial, trivial⟩

/-! ### Exact 81-Edge *Disputatio* Graph (`III.q79.a1`–`III.q81.a4`) -/

/-- Complete list of the 81 directed resolution edges matching `censusCluster`. -/
def canonicalNexus : List NexusDisputationis :=
  [ -- III.q79.a1 (OBJ_1..2 distinguished, OBJ_3 refuted)
    ⟨id_III_q79_a1, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q79_a1, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q79_a1, 3, some 3, .refutedPremise⟩
    -- III.q79.a2 (3 OBJ refuted)
  , ⟨id_III_q79_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a2, 3, some 3, .refutedPremise⟩
    -- III.q79.a3 (3 OBJ refuted)
  , ⟨id_III_q79_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a3, 3, some 3, .refutedPremise⟩
    -- III.q79.a4 (3 OBJ refuted)
  , ⟨id_III_q79_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a4, 3, some 3, .refutedPremise⟩
    -- III.q79.a5 (3 OBJ refuted)
  , ⟨id_III_q79_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a5, 3, some 3, .refutedPremise⟩
    -- III.q79.a6 (3 OBJ refuted)
  , ⟨id_III_q79_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a6, 3, some 3, .refutedPremise⟩
    -- III.q79.a7 (3 OBJ refuted)
  , ⟨id_III_q79_a7, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q79_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a7, 3, some 3, .refutedPremise⟩
    -- III.q79.a8 (OBJ_1 distinguished, OBJ_2..3 refuted)
  , ⟨id_III_q79_a8, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q79_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q79_a8, 3, some 3, .refutedPremise⟩
    -- III.q80.a1 (OBJ_1..2 refuted, OBJ_3 distinguished)
  , ⟨id_III_q80_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a1, 3, some 3, .distinguishedSecundumQuid⟩
    -- III.q80.a2 (3 OBJ refuted)
  , ⟨id_III_q80_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a2, 3, some 3, .refutedPremise⟩
    -- III.q80.a3 (OBJ_1..2 refuted, OBJ_3 distinguished)
  , ⟨id_III_q80_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a3, 3, some 3, .distinguishedSecundumQuid⟩
    -- III.q80.a4 (OBJ_1..4 refuted, OBJ_5 distinguished)
  , ⟨id_III_q80_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a4, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a4, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q80_a4, 5, some 5, .distinguishedSecundumQuid⟩
    -- III.q80.a5 (OBJ_1 refuted, OBJ_2 distinguished, OBJ_3 refuted)
  , ⟨id_III_q80_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a5, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a5, 3, some 3, .refutedPremise⟩
    -- III.q80.a6 (3 OBJ refuted)
  , ⟨id_III_q80_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a6, 3, some 3, .refutedPremise⟩
    -- III.q80.a7 (5 OBJ refuted)
  , ⟨id_III_q80_a7, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a7, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a7, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q80_a7, 5, some 5, .refutedPremise⟩
    -- III.q80.a8 (OBJ_1..3 refuted, OBJ_4..6 distinguished)
  , ⟨id_III_q80_a8, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a8, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q80_a8, 4, some 4, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a8, 5, some 5, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a8, 6, some 6, .distinguishedSecundumQuid⟩
    -- III.q80.a9 (3 OBJ refuted)
  , ⟨id_III_q80_a9, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a9, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a9, 3, some 3, .refutedPremise⟩
    -- III.q80.a10 (OBJ_1..2 refuted, OBJ_3 distinguished, OBJ_4..5 refuted)
  , ⟨id_III_q80_a10, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a10, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a10, 3, some 3, .distinguishedSecundumQuid⟩
  , ⟨id_III_q80_a10, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q80_a10, 5, some 5, .refutedPremise⟩
    -- III.q80.a11 (3 OBJ refuted)
  , ⟨id_III_q80_a11, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a11, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a11, 3, some 3, .refutedPremise⟩
    -- III.q80.a12 (3 OBJ refuted)
  , ⟨id_III_q80_a12, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q80_a12, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q80_a12, 3, some 3, .refutedPremise⟩
    -- III.q81.a1 (OBJ_1..2 refuted, OBJ_3 distinguished)
  , ⟨id_III_q81_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a1, 3, some 3, .distinguishedSecundumQuid⟩
    -- III.q81.a2 (3 OBJ refuted)
  , ⟨id_III_q81_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a2, 3, some 3, .refutedPremise⟩
    -- III.q81.a3 (3 OBJ refuted)
  , ⟨id_III_q81_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a3, 3, some 3, .refutedPremise⟩
    -- III.q81.a4 (3 OBJ refuted)
  , ⟨id_III_q81_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q81_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q81_a4, 3, some 3, .refutedPremise⟩
  ]

theorem canonicalNexus_length : canonicalNexus.length = 81 := by decide

/-! ### Canonical Witness State Over `Ω₀` (`witnessState`) -/

/-- Canonical instantiation of `III_Q79_Q81_DeEucharistiaState` directly over
`EntitasUniversi` and `omega0Ontologia` from `CanonicalUniverse`, anchoring `iustus`
to `petrusViator` (who holds sanctifying grace and charity) and `peccator` to
`paulusViator` (who lacks sanctifying grace). -/
def witnessState : III_Q79_Q81_DeEucharistiaState where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  statusPanis := witnessStatus
  statusVini  := witnessStatus
  -- Designated subjects & sacramental entities in `Ω₀`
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
  -- Concept-locked Lexicon witnesses
  esseGratiae     := ⟨.speciesEucharisticaSineSubiecto⟩
  naturaHumana    := ⟨.homo petrusViator⟩
  ratioSacramenti := ⟨"SacramentumEucharistiae"⟩
  -- Qualified predicates for Scholastic `distinguo` resolutions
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
  -- Q79: Effects of the Eucharist (aa. 1-8)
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
  -- Q80: Reception & Use of the Eucharist (aa. 1-12)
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
  -- Q81: Christ's Use of the Eucharist (aa. 1-4)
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
  -- *Disputatio* predicates
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ _ => True
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun n => n ∈ canonicalNexus

/-! ### `rfl` Unification Theorems With `Ω₀` -/

theorem witness_unifies_carrier : witnessState.U = EntitasUniversi := rfl

theorem witness_unifies_ontologia : witnessState.ontologia = omega0Ontologia := rfl

theorem witness_speciesPanis_gradus :
    witnessState.ontologia.gradus witnessState.speciesPanis =
      GradusEntis.speciesSacramentalisSineSubiecto := rfl

theorem witness_petrus_personId : petrusViator.personId = 1 := rfl

theorem witness_paulus_personId : paulusViator.personId = 2 := rfl

theorem witness_omega0_eucharistia_active : witnessUniverse.eucharistia = true := rfl

/-! ### `@non_trivial_witness` & Distinctness Theorems (`|D| > 1`) -/

/--
@non_trivial_witness: The witness domain `EntitasUniversi` over `Ω₀` is strictly non-trivial
(`|D| > 1`), separating distinct rational agents (`petrusViator ≠ paulusViator`, modeling
`iustus` vs. `peccator`), angelic intelligence (`angelusMichael`), irrational substance
(`panisSubstantia`), and Eucharistic species sustained *sine subiecto*.
-/
theorem witness_domain_nontrivial_agents : petrusViator ≠ paulusViator := by decide

theorem witness_domain_nontrivial_subjects :
    witnessState.iustus ≠ witnessState.peccator ∧
    witnessState.homoViator ≠ witnessState.angelus ∧
    witnessState.angelus ≠ witnessState.animalIrrationale ∧
    witnessState.eucharistia ≠ witnessState.corpusChristiVerum := by
  simp [witnessState, petrusViator, paulusViator]

/-! ### Main Model Satisfaction Proof (`RespondeoBody witnessState`) -/

theorem witness_implicit_premises : ImplicitPremisesActive witnessState :=
  defaultIP_all_hold

theorem witness_disputatio_sound : DisputatioSound witnessState :=
  ⟨fun _ _ _ _ => ⟨trivial, id⟩,
   fun _ _ _ _ => ⟨trivial, id⟩,
   fun _ _ _   => ⟨trivial, id⟩⟩

theorem witness_body_q79_a1 : Body_III_q79_a1 witnessState := by
  refine ⟨rfl, rfl, trivial, rfl, id, ⟨rfl, rfl⟩, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79_a2 : Body_III_q79_a2 witnessState := by
  refine ⟨rfl, rfl, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79_a3 : Body_III_q79_a3 witnessState := by
  refine ⟨id, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79_a4 : Body_III_q79_a4 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79_a5 : Body_III_q79_a5 witnessState := by
  refine ⟨id, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79_a6 : Body_III_q79_a6 witnessState := by
  refine ⟨trivial, trivial, id, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79_a7 : Body_III_q79_a7 witnessState := by
  refine ⟨trivial, trivial, ?_, rfl, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79_a8 : Body_III_q79_a8 witnessState := by
  refine ⟨id, trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q79 : Body_III_Q79 witnessState :=
  ⟨witness_body_q79_a1, witness_body_q79_a2, witness_body_q79_a3, witness_body_q79_a4,
   witness_body_q79_a5, witness_body_q79_a6, witness_body_q79_a7, witness_body_q79_a8⟩

theorem witness_body_q80_a1 : Body_III_q80_a1 witnessState := by
  refine ⟨trivial, Or.inl ⟨rfl, Or.inl rfl⟩, Or.inl ⟨rfl, Or.inr rfl⟩, id, ⟨rfl, rfl⟩,
          trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a2 : Body_III_q80_a2 witnessState := by
  refine ⟨id, Or.inr (Or.inl ⟨rfl, rfl⟩), ?_, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; simp [witnessState] at h
  · intro h; simp [witnessState] at h
  · intro h; simp [witnessState] at h
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a3 : Body_III_q80_a3 witnessState := by
  refine ⟨trivial, Or.inr (Or.inr ⟨rfl, rfl⟩), ?_, id, id, ⟨rfl, rfl⟩,
          trivial, trivial, ?_, ?_, ?_⟩
  · intro h
    rcases h with ⟨h1, _⟩ | ⟨h2, _⟩ | ⟨_, h3⟩
    · cases h1
    · cases h2
    · cases h3
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a4 : Body_III_q80_a4 witnessState := by
  refine ⟨trivial, trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a5 : Body_III_q80_a5 witnessState := by
  refine ⟨id, trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a6 : Body_III_q80_a6 witnessState := by
  refine ⟨rfl, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a7 : Body_III_q80_a7 witnessState := by
  refine ⟨id, trivial, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a8 : Body_III_q80_a8 witnessState := by
  refine ⟨trivial, id, trivial, id,
          ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inr (Or.inr rfl)⟩,
          trivial, trivial, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a9 : Body_III_q80_a9 witnessState := by
  refine ⟨id, trivial, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a10 : Body_III_q80_a10 witnessState := by
  refine ⟨trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a11 : Body_III_q80_a11 witnessState := by
  refine ⟨id, trivial, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80_a12 : Body_III_q80_a12 witnessState := by
  refine ⟨trivial, trivial, trivial,
          witnessStatus_is_transsubstantiatio, witnessStatus_is_transsubstantiatio,
          trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q80 : Body_III_Q80 witnessState :=
  ⟨witness_body_q80_a1, witness_body_q80_a2, witness_body_q80_a3, witness_body_q80_a4,
   witness_body_q80_a5, witness_body_q80_a6, witness_body_q80_a7, witness_body_q80_a8,
   witness_body_q80_a9, witness_body_q80_a10, witness_body_q80_a11, witness_body_q80_a12⟩

theorem witness_body_q81_a1 : Body_III_q81_a1 witnessState := by
  refine ⟨trivial, id, trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q81_a2 : Body_III_q81_a2 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q81_a3 : Body_III_q81_a3 witnessState := by
  refine ⟨trivial, trivial, rfl, ?_, rfl, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q81_a4 : Body_III_q81_a4 witnessState := by
  refine ⟨trivial, trivial, id, id, trivial, trivial, ?_, ?_, ?_⟩
  all_goals simp [witnessState, canonicalNexus]

theorem witness_body_q81 : Body_III_Q81 witnessState :=
  ⟨witness_body_q81_a1, witness_body_q81_a2, witness_body_q81_a3, witness_body_q81_a4⟩

/-- Master soundness witness proving that `witnessState` over `Ω₀` satisfies the full
restrictive doctrine `RespondeoBody` across all 24 articles of `III_Q79_Q81_DeEucharistia`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q79_Q81_DeEucharistia.RespondeoBody witnessState := by
  exact ⟨witness_implicit_premises,
         witness_disputatio_sound,
         witness_body_q79,
         witness_body_q80,
         witness_body_q81⟩

/-- Smoke-test instantiation of the adjudicated full-cluster synthesis theorem on `witnessState`. -/
theorem witness_satisfies_completa :
    witnessState.confertGratiam witnessState.eucharistia ∧
    witnessState.adeptioGloriaEstEffectus witnessState.eucharistia ∧
    ¬ witnessState.remittitPeccatumMortalePerSe ∧
    witnessState.remittitPeccatumVeniale ∧
    witnessState.prodestAliisQuamSumentibus AspectusEucharistiae.utSacrificium ∧
    witnessState.distinguiturManducatioDuplex ∧
    witnessState.peccatorManducansSacramentaliter ∧
    witnessState.peccatorManducansPeccatGraviter ∧
    witnessState.licitumPopuloSumereCorpusSineSang ∧
    witnessState.praesentiaTotiusChristiPerConcomit ∧
    witnessState.christusSumpsitCorpusEtSanguinemSuum ∧
    witnessState.christusDeditCorpusSuumIudae ∧
    witnessState.corpusDatumModo ModusCorporisChristi.perModumSubstantiae ∧
    ImplicitPremisesActive witnessState :=
  doctrina_III_Q79_Q81_completa witnessState witness_satisfies_body

end FormalSumma.Models.III_Q79_Q81_DeEucharistiaModel
