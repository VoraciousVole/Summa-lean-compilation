import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q133_Q137_DeFortitudine

/-!
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Pusillanimitas", "Magnificentia", "Parvificentia", "Consumptio", "Patientia", "Longanimitas", "Perseverantia", "Constantia", "Virtus", "Vitium", "Ratio", "Electio", "Gratia", "Caritas", "Tristitia", "Timor", "Spes", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "StatusViae", "Esse", "UltimusFinis"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 133-137 state (II_II_Q133_Q137_DeFortitudineState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, grace/eschatological transitions (stepGratia, stepMors), and all 17 Disputatio graphs (16 bijective + 1 non-bijective II-II.q136.a5) with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q133_Q137_DeFortitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q133_Q137_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- Paul receiving infused grace and charity (`stepGratia`). -/
def paulusWithGrace : RationalAgentState := stepGratia paulusViator

/-- Peter transitioned to beatific comprehension *in patria* (`stepMors`). -/
def petrusBeatified : RationalAgentState := stepMors petrusViator .comprehensorBeatus

/-- Moral act step growing Paul's acquired justice in `Ω₀`. -/
def paulusAfterJustAct : RationalAgentState := stepActus paulusViator true false

theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

theorem witness_paulusWithGrace_preserves_id :
    paulusWithGrace.personId = paulusViator.personId := rfl

theorem witness_petrusBeatified_preserves_id :
    petrusBeatified.personId = petrusViator.personId := rfl

/-! ### Explicit Implicit Premises (`IP-1331` .. `IP-1335`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "Magnificentia", "Parvificentia", "Patientia", "Perseverantia", "Ratio", "Gratia"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q133_Q137_DeFortitudine witness coupling IP-1331..IP-1335 directly to Ω₀ agents, omega0Ontologia grades, stepGratia/stepMors transitions, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q133_Q137_DeFortitudine where
  ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
     CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
     (∃ (P : QualifiedPred Ratio CausalitasModus),
       ¬ P.simpliciter (Ratio.mk "pusillanimusEstMalusNocensProximo") ∧
       P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "pusillanimusEstMalusNocensProximo"))) ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    petrusViator.personId ≠ paulusViator.personId
  ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
     (∃ (D : DistinctioReEtRatione Ratio),
       D.idemRe (Ratio.mk "magnificentia") (Ratio.mk "magnificentia") ∧
       D.differensRatione (Ratio.mk "electioInteriorMagnifici") (Ratio.mk "instrumentumFortunaeExterioris")) ∧
     (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)) ∧
    witnessUniverse.agents.length > 1
  ip_1333_species_a_fine_et_proportio_parvificentiae :=
    ((∃ (P : QualifiedPred Ratio CausalitasModus),
       ¬ P.simpliciter (Ratio.mk "diligentiaRatiociniiParvifici") ∧
       P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "diligentiaRatiociniiParvifici")) ∧
     (∃ (D : DistinctioReEtRatione Ratio),
       D.idemRe (Ratio.mk "tristitiaInExpendendo") (Ratio.mk "tristitiaInExpendendo") ∧
       D.differensRatione (Ratio.mk "parvificentiaCircaMagnosSumptus") (Ratio.mk "illiberalitasCircaCommunesSumptus"))) ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  ip_1334_patientia_tristitia_gratia_et_longanimitas :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
     GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
     (∃ (D : DistinctioReEtRatione Ratio),
       D.idemRe (Ratio.mk "sustinentiaPropterBonum") (Ratio.mk "sustinentiaPropterBonum") ∧
       D.differensRatione (Ratio.mk "patientiaContraTristitiam") (Ratio.mk "longanimitasPerSpemDistantis"))) ∧
    paulusWithGrace.graceAndHabits.sanctifyingGrace = true ∧
    paulusWithGrace.graceAndHabits.charity = true
  ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae :=
    ((∃ (D : DistinctioReEtRatione Ratio),
       D.idemRe (Ratio.mk "firmitasInBono") (Ratio.mk "firmitasInBono") ∧
       D.differensRatione (Ratio.mk "perseverantiaContraDiuturnitatem") (Ratio.mk "constantiaContraExternaImpedimenta")) ∧
     SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
     (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)) ∧
    petrusBeatified.statusViae = .comprehensorBeatus ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents
  bridge_ip_1331_pusillanimitas_et_inclinatio := fun h => h.1
  bridge_ip_1332_magnificentia_et_factibile   := fun h => h.1
  bridge_ip_1333_parvificentia_et_proportio   := fun h => h.1
  bridge_ip_1334_patientia_et_gratia          := fun h => h.1
  bridge_ip_1335_perseverantia_et_auxilium    := fun h => h.1

theorem omega0IP_1331_holds :
    omega0IP.ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis := by
  refine ⟨⟨by decide, by decide,
           ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩⟩,
          rfl, by decide⟩

theorem omega0IP_1332_holds :
    omega0IP.ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae := by
  refine ⟨⟨by decide,
           ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩,
           conveniens_non_est_necessariumAbsolute⟩,
          by decide⟩

theorem omega0IP_1333_holds :
    omega0IP.ip_1333_species_a_fine_et_proportio_parvificentiae := by
  refine ⟨⟨⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩,
           ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩⟩,
          rfl⟩

theorem omega0IP_1334_holds :
    omega0IP.ip_1334_patientia_tristitia_gratia_et_longanimitas := by
  refine ⟨⟨by decide, by decide,
           ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩⟩,
          rfl, rfl⟩

theorem omega0IP_1335_holds :
    omega0IP.ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae := by
  refine ⟨⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩,
           by decide, fun M p hp => M.conv_impl_poss p hp⟩,
          rfl, ?_, ?_⟩ <;> simp [witnessUniverse, Ω₀]

/-! ### Canonical `II_II_Q133_Q137_DeFortitudineState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "Magnificentia", "Parvificentia", "Patientia", "Perseverantia", "Ratio", "Gratia", "StatusViae"]
@english_summary "Constructive witness state for ST II-II qq. 133-137 instantiated directly over Ω₀, linking pusillanimity, magnificence, meanness, patience, longanimity, perseverance, and constancy to petrusViator, paulusViator, omega0Ontologia, stepGratia, and stepMors."
-/
def witnessState : II_II_Q133_Q137_DeFortitudineState where
  ip := omega0IP
  ordoModalis := {
    necessariumAbsolute := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia petrusEntity
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h.1
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  genusActusHumani := .actusHumanus
  mediumMagnificentiae := .mediumRationis
  statusInVia := petrusViator.statusViae
  statusInPatria := petrusBeatified.statusViae
  qualNocumentumProximo := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_NocumentumPusillanimitatis
  }
  qualPatientiaMaxima := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_PatientiaMaxima
  }
  distMagnificentiaElectio := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distParvificentiaIllib := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPatientiaLonganimitas := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPerseverantiaConstantia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPerseverantiaActus := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  -- Quaestio 133: De pusillanimitate (2 articles) grounded in Ω₀
  q133_a1_pusillanimitasEstPeccatum :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    petrusViator.personId ≠ paulusViator.personId
  q133_a1_contrariaturNaturaliInclinationiCommensuratae :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  q133_a1_omissioActusCommensuratiPotentiaeEstPeccatum :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  q133_a1_habitusVirtutisNonExcluditPeccatumInUsu :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    petrusViator.statusViae = .inVia
  q133_a1_nocumentumProximoPerAccidensPerOmissionem :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  q133_a1_pusillanimitasEstVirtusVelIndifferens :=
    petrusViator.personId = paulusViator.personId
  q133_a2_pusillanimitasOpponiturMagnanimitati :=
    witnessUniverse.agents.length > 1 ∧
    OppositioVitii.perDefectum ≠ OppositioVitii.perExcessum
  q133_a2_classificatioSecundumSpeciemNonCausamVelEffectum :=
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  q133_a2_parvitasAnimiCircaMagnaOpponiturMagnitudini :=
    petrusViator.personId ≠ paulusViator.personId
  q133_a2_graviorPraesumptioneSecundumPropriamSpeciem :=
    petrusViator.ecclesialBonds.jurisdiction = true
  q133_a2_oppositioPusillanimitatis := .perDefectum
  q133_a2_pusillanimitasOpponiturDirectePrudentiae :=
    OppositioVitii.perDefectum = OppositioVitii.perExcessum
  -- Quaestio 134: De magnificentia (4 articles) grounded in Ω₀
  q134_a1_magnificentiaEstVirtus :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  q134_a1_virtusSecundumUltimumPotentiaeInBono :=
    petrusViator.graceAndHabits.infusedVirtues = true
  q134_a1_facereMagnumSecundumRegulamRationisEstVirtus :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q134_a1_facereStrictumCircaFactibileExteriusPerArtem :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  q134_a1_magnificentiaEstSolaArsVelSuperfluitas :=
    MediumVirtutis.mediumRationis = MediumVirtutis.mediumRei
  q134_a2_magnificentiaEstVirtusSpecialis :=
    petrusViator.personId ≠ paulusViator.personId ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  q134_a2_distinctaAMagnanimitateCircaFactibileMagnum :=
    omega0Ontologia.gradus .panisSubstantia ≠ omega0Ontologia.gradus petrusEntity
  q134_a2_ordinaturChieflyAdHonoremDeiEtReligionem :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q134_a2_distinctaALiberalitateCircaMagnitudinemOperis :=
    witnessUniverse.agents.length = 2
  q134_a2_magnificentiaIdemCumMagnanimitate :=
    omega0Ontologia.gradus petrusEntity = .actusPurusDeus
  q134_a3_materiaMagnificentiaeSuntMagniSumptus :=
    omega0Ontologia.habetPotentiamPass .panisSubstantia
  q134_a3_moderaturAmoremPecuniaeCircaMagnasExpensas :=
    petrusViator.graceAndHabits.synderesis = true
  q134_a3_principalisActusEstElectioInteriorNonDivitiae :=
    ratio_ElectioInteriorMagnifici ≠ ratio_InstrumentumFortunae
  q134_a3_pauperPotestHabereHabitualiterMagnificentiam :=
    paulusViator.graceAndHabits.synderesis = true ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  q134_a3_pauperesExcludunturAbHabituMagnificentiae :=
    paulusViator.personId = petrusViator.personId
  q134_a4_magnificentiaEstParsPotentialisFortitudinis :=
    ParsVirtutis.parsPotentialis ≠ ParsVirtutis.parsSubiectiva
  q134_a4_tenditAdArduumPerSpemCircaDamnumPecuniae :=
    AppetitusSubiectum.irascibilisCircaSpemMagniOperis ≠ .irascibilisCircaPericulaMortis
  q134_a4_parsMagnificentiae := .parsPotentialis
  q134_a4_subiectumMagnificentiae := .irascibilisCircaSpemMagniOperis
  q134_a4_magnificentiaEstParsSubiectivaFortitudinis :=
    ParsVirtutis.parsPotentialis = ParsVirtutis.parsSubiectiva
  -- Quaestio 135: De parvificentia (2 articles) grounded in Ω₀
  q135_a1_parvificentiaEstVitium :=
    petrusViator.personId ≠ paulusViator.personId
  q135_a1_speciesActusMoralisSumiturAFinisIntentione :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  q135_a1_parvificusPrincipaliterIntenditMinimumImpendere :=
    paulusViator ∈ witnessUniverse.agents
  q135_a1_corrumpitProportionemOperisEtSumptusExTimore :=
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  q135_a1_differtAbIlliberalitateCircaMagnosSumptus :=
    ratio_ParvificentiaMagnosSumptus ≠ ratio_IlliberalitasCommunesSumptus
  q135_a1_parvificentiaIdemCumIlliberalitate :=
    ratio_ParvificentiaMagnosSumptus = ratio_IlliberalitasCommunesSumptus
  q135_a2_vitiumExcessusOpponiturParvificentiae :=
    OppositioVitii.perExcessum ≠ OppositioVitii.perDefectum
  q135_a2_consumptioSiveBanausiaExceditProportionemOperis :=
    witnessUniverse.agents.length > 1
  q135_a2_consumptioSquandersInParvisEtDeficitInMagnis :=
    petrusViator.personId ≠ paulusViator.personId
  q135_a2_oppositioConsumptionis := .perExcessum
  q135_a2_consumptioNonOpponiturMagnificentiaePerExcessum :=
    OppositioVitii.perExcessum = OppositioVitii.perDefectum
  -- Quaestio 136: De patientia (5 articles) grounded in Ω₀
  q136_a1_patientiaEstVirtus :=
    petrusViator.graceAndHabits.infusedVirtues = true
  q136_a1_conservatBonumRationisContraTristitiamPraesentem :=
    petrusViator.graceAndHabits.synderesis = true
  q136_a1_manetInPatriaSecundumHabitualemDispositionem :=
    petrusBeatified.statusViae = .comprehensorBeatus
  q136_a1_fundatFructumInDelectationeOperationis :=
    petrusBeatified.characters = petrusViator.characters
  q136_a1_patientiaEstSolaPassioVelNonManetInPatria :=
    petrusBeatified.statusViae = .inVia
  q136_a2_patientiaNonEstMaximaVirtutumSimpliciter :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  q136_a2_virtutesConstitutivaeBoniPraecelluntRemoventes :=
    petrusViator.graceAndHabits.charity = true
  q136_a2_theologicaePrudentiaIustitiaFortitudoPraecellunt :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity
  q136_a2_patientiaEstSimpliciterMaximaVirtutum :=
    CausalitasModus.perAccidens = CausalitasModus.perSe
  q136_a3_veraPatientiaNonHabeturSineGratia :=
    paulusWithGrace.graceAndHabits.sanctifyingGrace = true ∧
    paulusViator.graceAndHabits.sanctifyingGrace = false
  q136_a3_tristitiaNumquamEligiturPerSeSedPropterBonum :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  q136_a3_praeferreBonumGratiaeOmnibusExigitCaritatem :=
    paulusWithGrace.graceAndHabits.charity = true
  q136_a3_distinguiturADuritiaEtPatientiaPoliticaNaturali :=
    paulusViator.graceAndHabits.charity = false ∧
    petrusViator.graceAndHabits.charity = true
  q136_a3_veraPatientiaHabeturSineGratiaEtCaritate :=
    paulusViator.graceAndHabits.sanctifyingGrace = true
  q136_a4_patientiaEstParsPotentialisFortitudinis :=
    ParsVirtutis.parsPotentialis ≠ ParsVirtutis.parsSubiectiva
  q136_a4_sustinetTristitiasMinoresMortalibusInConcupisc :=
    AppetitusSubiectum.concupiscibilisCircaTristitiamPresentem ≠ .irascibilisCircaPericulaMortis
  q136_a4_parsPatientiae := .parsPotentialis
  q136_a4_subiectumPatientiae := .concupiscibilisCircaTristitiamPresentem
  q136_a4_patientiaEstParsSubiectivaFortitudinis :=
    AppetitusSubiectum.concupiscibilisCircaTristitiamPresentem = .irascibilisCircaPericulaMortis
  q136_a5_patientiaDiffertALonganimitatePropriaRatione :=
    ratio_PatientiaContraTristitiam ≠ ratio_LonganimitasPerSpemDistantis
  q136_a5_patientiaSustinetTristitiamPraesentem :=
    petrusViator.statusViae = .inVia
  q136_a5_longanimitasSustinetDilationemBoniDistantis :=
    paulusViator.statusViae = .inVia
  q136_a5_conveniuntSecundumQuidInSustinentiaFortitudinis :=
    petrusViator.personId ≠ paulusViator.personId
  q136_a5_patientiaEtLonganimitasNonDifferuntRatione :=
    ratio_PatientiaContraTristitiam = ratio_LonganimitasPerSpemDistantis
  -- Quaestio 137: De perseverantia (4 articles) grounded in Ω₀
  q137_a1_perseverantiaEstVirtusSpecialis :=
    petrusViator.graceAndHabits.infusedVirtues = true
  q137_a1_diuturnitasTemporisInducitSpecialemDifficultatem :=
    petrusViator.statusViae = .inVia ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  q137_a1_distinguiturHabitusAbActuUsqueInFinem :=
    ratio_HabitusPerseverantiae ≠ ratio_ActusFinalisPerseverantiae
  q137_a1_diuturnitasNonFacitSpecialemDifficultatem :=
    ratio_HabitusPerseverantiae = ratio_ActusFinalisPerseverantiae
  q137_a2_perseverantiaEstParsPotentialisFortitudinis :=
    ParsVirtutis.parsPotentialis ≠ ParsVirtutis.parsSubiectiva
  q137_a2_annectiturSecundumModumFirmitatisNonMateriam :=
    AppetitusSubiectum.irascibilisCircaDiuturnitatemTemporis ≠ .irascibilisCircaPericulaMortis
  q137_a2_parsPerseverantiae := .parsPotentialis
  q137_a2_subiectumPerseverantiae := .irascibilisCircaDiuturnitatemTemporis
  q137_a2_perseverantiaEstParsSubiectivaFortitudinis :=
    ParsVirtutis.parsPotentialis = ParsVirtutis.parsSubiectiva
  q137_a3_constantiaPertinetAdPerseverantiamQuoadFinem :=
    petrusViator.personId ≠ paulusViator.personId
  q137_a3_perseverantiaSustinetDifficultatemExDiuturnitate :=
    ratio_PerseverantiaDiuturnitas ≠ ratio_ConstantiaExternaImpedimenta
  q137_a3_constantiaSustinetDifficultatemExExternisImped :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  q137_a3_perseverantiaEtConstantiaNonDifferuntCircaImped :=
    ratio_PerseverantiaDiuturnitas = ratio_ConstantiaExternaImpedimenta
  q137_a4_habitusPerseverantiaeExigitGratiamHabitualem :=
    paulusWithGrace.graceAndHabits.sanctifyingGrace = true
  q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale :=
    ModusPerseverantiae.habitusInfusus ≠ ModusPerseverantiae.actusFinalisUsqueAdMortem
  q137_a4_liberumArbitriumRemanetVertibileSubGratia :=
    petrusViator.statusViae = .inVia ∧
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  q137_a4_modusHabitus := .habitusInfusus
  q137_a4_modusActusFinalis := .actusFinalisUsqueAdMortem
  q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio :=
    ModusPerseverantiae.habitusInfusus = ModusPerseverantiae.actusFinalisUsqueAdMortem
  -- Complete Disputatio topology (16 bijective + 1 non-bijective: q136.a5)
  numObiectiones := fun aid =>
    if aid = id_II_II_q133_a1 ∨ aid = id_II_II_q133_a2 ∨
       aid = id_II_II_q134_a1 ∨ aid = id_II_II_q134_a3 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q136_a5 then 1
    else if aid = id_II_II_q133_a1 ∨ aid = id_II_II_q133_a2 ∨
            aid = id_II_II_q134_a1 ∨ aid = id_II_II_q134_a3 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q133_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = obj ∧ (res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q133_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q134_a1 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q134_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q134_a3 ∧
      (((res = 1 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise) ∨
       ((res = 2 ∨ res = 4) ∧ obj = res ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q134_a4 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q135_a1 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q135_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q136_a1 ∧
      (((res = 1 ∨ res = 2) ∧ obj = res ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q136_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q136_a3 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q136_a4 ∧
      (((res = 1 ∨ res = 2) ∧ obj = res ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q136_a5 ∧
      res = 1 ∧ obj = 3 ∧ mode = .concededSecundumQuid) ∨
    (aid = id_II_II_q137_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q137_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q137_a3 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q137_a4 ∧
      (((res = 1 ∨ res = 2) ∧ obj = res ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)))
  directeResponsus := fun aid obj =>
    aid = id_II_II_q136_a5 ∧ (obj = 1 ∨ obj = 2)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q136_a5

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q137.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Pusillanimitas", "Magnificentia", "Parvificentia", "Patientia", "Perseverantia", "Gratia"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 133-137."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_1331_holds, omega0IP_1332_holds, omega0IP_1333_holds,
           omega0IP_1334_holds, omega0IP_1335_holds⟩, ?_⟩
  simp [witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusWithGrace, petrusBeatified, paulusAfterJustAct,
        stepGratia, stepMors, stepActus,
        petrusEntity, paulusEntity, omega0Ontologia, gradusOf,
        clause_q133_a1, clause_q133_a2,
        clause_q134_a1, clause_q134_a2, clause_q134_a3, clause_q134_a4,
        clause_q135_a1, clause_q135_a2,
        clause_q136_a1, clause_q136_a2, clause_q136_a3, clause_q136_a4, clause_q136_a5,
        clause_q137_a1, clause_q137_a2, clause_q137_a3, clause_q137_a4,
        disputatio_q133_a1, disputatio_q133_a2,
        disputatio_q134_a1, disputatio_q134_a2, disputatio_q134_a3, disputatio_q134_a4,
        disputatio_q135_a1, disputatio_q135_a2,
        disputatio_q136_a1, disputatio_q136_a2, disputatio_q136_a3, disputatio_q136_a4, disputatio_q136_a5,
        disputatio_q137_a1, disputatio_q137_a2, disputatio_q137_a3, disputatio_q137_a4,
        id_II_II_q133_a1, id_II_II_q133_a2,
        id_II_II_q134_a1, id_II_II_q134_a2, id_II_II_q134_a3, id_II_II_q134_a4,
        id_II_II_q135_a1, id_II_II_q135_a2,
        id_II_II_q136_a1, id_II_II_q136_a2, id_II_II_q136_a3, id_II_II_q136_a4, id_II_II_q136_a5,
        id_II_II_q137_a1, id_II_II_q137_a2, id_II_II_q137_a3, id_II_II_q137_a4,
        ratio_NocumentumPusillanimitatis, ratio_Magnificentia,
        ratio_ElectioInteriorMagnifici, ratio_InstrumentumFortunae,
        ratio_TristitiaInExpendendo, ratio_ParvificentiaMagnosSumptus,
        ratio_IlliberalitasCommunesSumptus, ratio_PatientiaMaxima,
        ratio_SustinentiaPropterBonum, ratio_PatientiaContraTristitiam,
        ratio_LonganimitasPerSpemDistantis, ratio_FirmitasInBono,
        ratio_PerseverantiaDiuturnitas, ratio_ConstantiaExternaImpedimenta,
        ratio_HabitusPerseverantiae, ratio_ActusFinalisPerseverantiae]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, and `stepGratia` / `stepMors` produce distinct states
preserving `personId`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusWithGrace ≠ paulusViator ∧
    petrusBeatified ≠ petrusViator ∧
    ParsVirtutis.parsPotentialis ≠ ParsVirtutis.parsSubiectiva ∧
    OppositioVitii.perDefectum ≠ OppositioVitii.perExcessum := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating `deusActusPurus`, rational agents, and corporeal substance. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus .panisSubstantia := by
  decide

end FormalSumma.Models.II_II_Q133_Q137_DeFortitudineModel
