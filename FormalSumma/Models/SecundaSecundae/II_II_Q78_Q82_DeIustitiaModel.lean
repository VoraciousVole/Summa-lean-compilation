import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q78_Q82_DeIustitia

/-!
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "MediumRationis", "Usura", "Mutuum", "Transgressio", "Omissio", "Virtus", "Religio", "Sanctitas", "Devotio", "VirtusTheologica", "UltimusFinis", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 78-82 state (II_II_Q78_Q82_DeIustitiaState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), grounding rational agents (petrusViator, paulusViator), omega0Ontologia, explicit ImplicitPremises (IP-0781..IP-0785), and all 21 Disputatio topologies (including non-bijective II-II.q79.a3 and II-II.q81.a1)."
-/
namespace FormalSumma.Models.II_II_Q78_Q82_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q78_Q82_DeIustitia
open FormalSumma.Adjudicated.II_II_Q78_Q82_DeIustitia

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional unification between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- Corporeal bread substance in `Ω₀` representing non-rational external goods. -/
def panisEntity : EntitasUniversi := .panisSubstantia

/-- Moral act step growing Paul's acquired justice while preserving his identity in `Ω₀`. -/
def paulusAfterJustAct : RationalAgentState :=
  stepActus paulusViator true false

theorem witness_agents_eq_omega0 : witnessUniverse.agents = [petrusViator, paulusViator] := rfl
theorem witness_petrus_personId : petrusViator.personId = 1 := rfl
theorem witness_paulus_personId : paulusViator.personId = 2 := rfl
theorem witness_stepActus_preserves_paulus_id :
    paulusAfterJustAct.personId = paulusViator.personId := rfl

/-! ### Explicit Implicit Premises (`IP-0781` .. `IP-0785`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Iustitia", "Usura", "Religio", "Sanctitas", "Devotio"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q78_Q82_DeIustitia witness coupling IP-0781..IP-0785 directly to Ω₀ agents, omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q78_Q82_DeIustitia where
  ip_0781_consumptibilium_usus_et_pecuniae_teleologia :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta ∧
    petrusViator.personId ≠ paulusViator.personId
  ip_0782_partes_integrales_omissio_et_cooperatio :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter ratio_MutuumSubUsura ∧
      P.secundumQuid .perAccidens ratio_MutuumSubUsura) ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti :=
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusDominativum ∧
    witnessUniverse.agents.length > 1
  ip_0784_religio_cultus_obiectum_et_sanctitas_ratione :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ratio_Religio ratio_Sanctitas ∧
      D.differensRatione ratio_Religio ratio_Sanctitas) ∧
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  ip_0785_mediatio_sensibilis_et_devotio_voluntatis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens

theorem omega0IP_0781_holds : omega0IP.ip_0781_consumptibilium_usus_et_pecuniae_teleologia := by
  refine ⟨by decide, rfl, by decide⟩

theorem omega0IP_0782_holds : omega0IP.ip_0782_partes_integrales_omissio_et_cooperatio := by
  refine ⟨⟨⟨fun _ => False, fun m r => m = .perAccidens ∧ r = ratio_MutuumSubUsura⟩, id, ⟨rfl, rfl⟩⟩, rfl⟩

theorem omega0IP_0783_holds : omega0IP.ip_0783_partes_potentiales_defectus_aequalitatis_et_debiti := by
  refine ⟨by decide, by decide, by decide⟩

theorem omega0IP_0784_holds : omega0IP.ip_0784_religio_cultus_obiectum_et_sanctitas_ratione := by
  refine ⟨⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, ?_⟩, rfl⟩
  decide

theorem omega0IP_0785_holds : omega0IP.ip_0785_mediatio_sensibilis_et_devotio_voluntatis := by
  refine ⟨by decide, by decide, ?_⟩
  simp [omega0Ontologia]

/-! ### Canonical `II_II_Q78_Q82_DeIustitiaState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Usura", "Mutuum", "Transgressio", "Omissio", "Religio", "Sanctitas", "Devotio"]
@english_summary "Constructive witness state for ST II-II qq. 78-82 instantiated directly over Ω₀, linking rational alteritas to petrusViator ≠ paulusViator, supreme divine worship to omega0Ontologia.gradus .deusActusPurus, and sensible mediation to omega0Ontologia.aptitudoAdSubiectum."
-/
def witnessState : II_II_Q78_Q82_DeIustitiaState where
  ip := omega0IP
  ordoModalis := {
    necessariumAbsolute := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h.1
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexPraecepti := {
    estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    adBonumCommune :=
      petrusViator.statusViae = .inVia ∧
      paulusViator.statusViae = .inVia ∧
      petrusViator.personId ≠ paulusViator.personId
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := witnessUniverse.agents.length = 2
    praecipit := fun r => r = ratio_PraeceptumNegativum
  }
  qualMutuumSubUsura := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_MutuumSubUsura
  }
  qualGraviorTransgressio := {
    simpliciter := fun r => r = ratio_TransgressioVsOmissio
    secundumQuid := fun c r => c = ratio_CasusGraviorParticularis ∧ r = ratio_OmissioParticularis
  }
  distReligioEtSanctitas := {
    idemRe := fun a b => (a = ratio_Religio ∧ b = ratio_Sanctitas) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }

  -- Quaestio 78 (De peccato usurae, aa. 1-4) grounded in Ω₀
  usuraEstSecundumSeIniusta :=
    petrusViator.personId ≠ paulusViator.personId ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis
  ususConsumptibiliumEstIpsorumConsumptio :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  ususPecuniaePrincipalisEstInCommutatione :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  ususEtDominiumConsumptibiliumSeparabilia :=
    GenusReiMutuatae.resConsumptibilisUsu = GenusReiMutuatae.resNonConsumptibilisUsu
  mediumUsuraeViolatMediumRei :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  mediumIustitiaeInUsura := .mediumRei
  genusReiPecuniae := .resConsumptibilisUsu
  genusReiDomus := .resNonConsumptibilisUsu
  teneturRestituereUsuram := paulusAfterJustAct.graceAndHabits.acquiredJustice = true

  recompensatioMensurabilisExPactoIllicita :=
    petrusViator.personId ≠ paulusViator.personId ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  donumGratuitumSineObligationeLicitum := paulusViator.graceAndHabits.synderesis = true
  recompensatioBenevolentiaeLicita := petrusViator.graceAndHabits.charity = true
  licetExigerePretiumPecuniaeExPacto := petrusViator.personId = paulusViator.personId
  recompensatioMutuiLicita := fun m =>
    match m with
    | .pretiumPecuniaMensurabileExPacto  => False
    | .donumGratuitumSineObligatione     => True
    | .benevolentiaNonMensurabilisPecunia => True
  compensatioDamniEmergentisLicita := petrusViator.graceAndHabits.acquiredJustice = true
  pactumDeLucroCessanteLicitum := petrusViator.personId = paulusViator.personId

  teneturRestituereSortemUsurariam := petrusViator.graceAndHabits.acquiredJustice = true
  lucrumExPecuniaEstFructusIndustriae :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  teneturRestituereLucrumIndustriaeDePecunia :=
    petrusEntity = paulusEntity
  teneturRestituereFructusReiNonConsumptibilis :=
    omega0Ontologia.formaSubstantialis panisEntity

  inducereAdUsuramLicitum := petrusViator = paulusViator
  utiMalitiaUsurariiAdBonumFinemLicitum :=
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis ∧
    paulusViator.statusViae = .inVia
  mutuumSubUsuraLicitumSimpliciter :=
    CausalitasModus.perAccidens = CausalitasModus.perSe
  mutuumSubUsuraLicitumPerAccidens :=
    witnessUniverse.agents.length > 1
  causalitasCooperatioMutuumSubUsura := .perAccidens

  -- Quaestio 79 (De partibus quasi integralibus iustitiae, aa. 1-4) grounded in Ω₀
  declinareEtFacereSuntPartesQuasiIntegrales :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  facereBonumConstituitAequalitatem := petrusViator.personId ≠ paulusViator.personId
  declinareAMaloConservatAequalitatem := paulusViator.graceAndHabits.synderesis = true
  declinareEtFacereSuntPartesSubiectivae := petrusViator.personId = paulusViator.personId

  transgressioEstContraPraeceptumNegativum :=
    petrusViator.ecclesialBonds.jurisdiction = true
  transgressioFormaliterEstSpecialePeccatum :=
    ModusOppositionisAdVirtutem.contrarietasActuiVirtutis ≠ ModusOppositionisAdVirtutem.negatioActusVirtutis
  transgressioMaterialiterCommunisPeccatis :=
    paulusViator.statusViae = .inVia
  transgressioOpponiturPraeceptoAffirmativo :=
    witnessUniverse.agents.length = 0

  omissioEstPraetermissioBoniDebiti :=
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  omissioEstSpecialePeccatumOppositumIustitiae :=
    petrusViator.personId ≠ paulusViator.personId
  omissioDistinctaATransgressione :=
    ModusOppositionisAdVirtutem.negatioActusVirtutis ≠ ModusOppositionisAdVirtutem.contrarietasActuiVirtutis
  omissioRequiratActumEssentialem := petrusViator = paulusViator
  omissioSemperPeccatumSineVoluntate :=
    GenusActus.actusHumanus = GenusActus.actusHominis

  modusOppositionisTransgressionis := .contrarietasActuiVirtutis
  modusOppositionisOmissionis := .negatioActusVirtutis
  transgressioSimpliciterGraviorOmissione :=
    petrusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.synderesis = true
  omissioSimpliciterGraviorTransgressione :=
    ModusOppositionisAdVirtutem.negatioActusVirtutis = ModusOppositionisAdVirtutem.contrarietasActuiVirtutis
  aliquaOmissioGraviorAliquaTransgressione :=
    witnessUniverse.agents.length > 1

  -- Quaestio 80 (De partibus potentialibus iustitiae, a. 1) grounded in Ω₀
  virtutesAnnexaeConveniuntAdAlterum :=
    petrusViator.personId ≠ paulusViator.personId
  virtutesAnnexaeDeficiuntAPerfectaIustitia :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity
  enumeratioTulliiConveniens := witnessUniverse.agents.length = 2
  causaDefectusAnnexae := fun v =>
    match v with
    | .religio     => .defectusAequalitatis
    | .pietas      => .defectusAequalitatis
    | .observantia => .defectusAequalitatis
    | .veritas     => .defectusDebitiLegalisNecessariumHonestati
    | .gratia      => .defectusDebitiLegalisNecessariumHonestati
    | .vindicatio  => .defectusDebitiLegalisNecessariumHonestati
    | .liberalitas => .defectusDebitiLegalisAdMaioremHonestatem
    | .affabilitas => .defectusDebitiLegalisAdMaioremHonestatem
  religioPietasObservantiaDeficiuntAequalitate :=
    omega0Ontologia.habetPotentiamPass petrusEntity
  veritasGratiaVindicatioDeficiuntDebitoLegali :=
    petrusViator.ecclesialBonds.vows = true
  virtutesAnnexaeAequanturPerfectaeIustitiae :=
    omega0Ontologia.esseIdemCumEssentia petrusEntity

  -- Quaestio 81 (De religione, aa. 1-8) grounded in Ω₀
  religioProprieOrdinatAdSolumDeum :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  actusAliarumVirtutumImperanturAReligione :=
    petrusViator.graceAndHabits.charity = true
  religioElicitActusAdCreaturamUtFinem :=
    omega0Ontologia.esseIdemCumEssentia panisEntity

  religioEstVirtus :=
    petrusViator.graceAndHabits.infusedVirtues = true
  reddereDeoDebitumHonoremHabetRationemBoni :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  religioEstPassioSineHabituVirtutis :=
    petrusEntity = .deusActusPurus

  religioEstUnaVirtus :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  ratioObiectiReligionisEstUnica :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  diversitasActuumMultiplicatReligionem :=
    GenusActusReligionis.actusInteriorPrincipalis = GenusActusReligionis.actusExteriorSecundariusSignum

  religioEstSpecialisVirtusDistincta :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .angelusMichael
  singularisExcellentiaDeiExigitSpecialemHonorem :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  religioEstVirtusGeneralisPerPraedicationem :=
    omega0Ontologia.gradus petrusEntity = .actusPurusDeus

  religioEstVirtusMoralis :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  religioEstVirtusTheologica :=
    omega0Ontologia.gradus .deusActusPurus = .substantiaCompositaRationalis
  deusEstFinisReligionisNonObiectumMateriale :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  obiectumReligionisEstCultusDei :=
    petrusViator.characters.baptism = true
  religioObservatMediumSecundumFacultatem :=
    petrusViator.statusViae = .inVia

  religioPraeeminetInterVirtutesMorales :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  religioPropinquiusAcceditAdDeum :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  religioEstInferiorAliisVirtutibusMoralibus :=
    omega0Ontologia.gradus .deusActusPurus = .substantiaCorporeaBruta

  religioHabetActusInterioresPrincipales :=
    omega0Ontologia.formaSubstantialis petrusEntity
  religioHabetActusExterioresSecundarios :=
    omega0Ontologia.materiaPrima petrusEntity
  mensHumanaIndigetSensibiliumManuductione :=
    omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens ∧
    omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  actusExterioresSuntPrincipalesInReligione :=
    GenusActusReligionis.actusExteriorSecundariusSignum = GenusActusReligionis.actusInteriorPrincipalis
  ordoActusReligionis := fun _ => True

  religioEtSanctitasSuntIdemRe :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  religioEtSanctitasDifferuntRatione :=
    ratio_Religio ≠ ratio_Sanctitas
  religioEtSanctitasDifferuntEssentialiter :=
    ratio_Religio = ratio_Sanctitas

  -- Quaestio 82 (De devotione, aa. 1-4) grounded in Ω₀
  devotioEstSpecialisActusVoluntatis :=
    petrusViator.graceAndHabits.charity = true
  devotioEstPromptaVoluntasAdServitiumDei :=
    petrusViator.statusViae = .inVia
  genusActusDevotionis := .actusHumanus
  devotioEstPassioSineVoluntate :=
    GenusActus.actusHumanus = GenusActus.actusHominis

  devotioEstActusReligionis :=
    petrusViator.characters.orders = some .presbyter
  eiusdemVirtutisEstVelleEtPrompteVelle :=
    petrusViator.graceAndHabits.infusedVirtues = true
  devotioPertinetAdCaritatemNonReligionem :=
    petrusViator.personId = paulusViator.personId

  deusEstCausaExtrinsecaPrincipalisDevotionis :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  meditatioEstCausaIntrinsecaDevotionis :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  duplexConsideratioExcitatDevotionem :=
    witnessUniverse.agents.length = 2
  meditatioSolaSineDeoSufficitAdDevotionem :=
    omega0Ontologia.esseIdemCumEssentia paulusEntity

  gaudiumSpiritualeEstEffectusPrincipalisPerSe :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  tristitiaSecundumDeumEstEffectusPerAccidens :=
    paulusViator.statusViae = .inVia
  modusEffectusGaudiiDevotionis := .perSe
  modusEffectusTristitiaeDevotionis := .perAccidens
  tristitiaEstEffectusPrincipalisPerSe :=
    CausalitasModus.perAccidens = CausalitasModus.perSe

  -- Many-to-many Disputatio resolution topology (all 21 articles; non-bijective q79.a3 and q81.a1)
  numObiectiones := fun aid =>
    if aid = id_II_II_q78_a1 ∨ aid = id_II_II_q78_a2 then 7
    else if aid = id_II_II_q80_a1 ∨ aid = id_II_II_q81_a1 then 5
    else if aid = id_II_II_q79_a3 ∨ aid = id_II_II_q79_a4 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q80_a1 then 0 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q78_a1 ∨ aid = id_II_II_q78_a2 then 7
    else if aid = id_II_II_q80_a1 ∨ aid = id_II_II_q81_a1 then 5
    else if aid = id_II_II_q79_a3 ∨ aid = id_II_II_q79_a4 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q78_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
       (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
       (res = 7 ∧ obj = 7 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q78_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
       (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
       (res = 7 ∧ obj = 7 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q78_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q78_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a3 ∧
      ((res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q79_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q80_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4 ∨ res = 5) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3 ∨ obj = 4 ∨ obj = 5) ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q81_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a5 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a6 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a7 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .distinguishedSecundumQuid) ∨
    (aid = id_II_II_q81_a8 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise)
  directeResponsus := fun aid obj => aid = id_II_II_q79_a3 ∧ obj = 1
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q79_a3 ∨ aid = id_II_II_q81_a1

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Usura", "Religio", "Devotio"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 78-82."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q78_Q82_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_0781_holds, omega0IP_0782_holds, omega0IP_0783_holds,
           omega0IP_0784_holds, omega0IP_0785_holds⟩, ?_⟩
  simp [RespondeoBodyQ78, RespondeoBodyQ79, RespondeoBodyQ80, RespondeoBodyQ81, RespondeoBodyQ82,
        clause_q78_a1, clause_q78_a2, clause_q78_a3, clause_q78_a4,
        clause_q79_a1, clause_q79_a2, clause_q79_a3, clause_q79_a4,
        clause_q80_a1,
        clause_q81_a1, clause_q81_a2, clause_q81_a3, clause_q81_a4,
        clause_q81_a5, clause_q81_a6, clause_q81_a7, clause_q81_a8,
        clause_q82_a1, clause_q82_a2, clause_q82_a3, clause_q82_a4,
        disputatio_q78_a1, disputatio_q78_a2, disputatio_q78_a3, disputatio_q78_a4,
        disputatio_q79_a1, disputatio_q79_a2, disputatio_q79_a3, disputatio_q79_a4,
        disputatio_q80_a1,
        disputatio_q81_a1, disputatio_q81_a2, disputatio_q81_a3, disputatio_q81_a4,
        disputatio_q81_a5, disputatio_q81_a6, disputatio_q81_a7, disputatio_q81_a8,
        disputatio_q82_a1, disputatio_q82_a2, disputatio_q82_a3, disputatio_q82_a4,
        witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusAfterJustAct, stepActus,
        petrusEntity, paulusEntity, panisEntity,
        omega0Ontologia, gradusOf, estLexVera,
        id_II_II_q78_a1, id_II_II_q78_a2, id_II_II_q78_a3, id_II_II_q78_a4,
        id_II_II_q79_a1, id_II_II_q79_a2, id_II_II_q79_a3, id_II_II_q79_a4,
        id_II_II_q80_a1,
        id_II_II_q81_a1, id_II_II_q81_a2, id_II_II_q81_a3, id_II_II_q81_a4,
        id_II_II_q81_a5, id_II_II_q81_a6, id_II_II_q81_a7, id_II_II_q81_a8,
        id_II_II_q82_a1, id_II_II_q82_a2, id_II_II_q82_a3, id_II_II_q82_a4,
        ratio_MutuumSubUsura, ratio_TransgressioVsOmissio, ratio_OmissioParticularis,
        ratio_CasusGraviorParticularis, ratio_Religio, ratio_Sanctitas,
        ratio_PraeceptumNegativum]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Certifies that the canonical model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents (`personId` 1 vs. 2),
`witnessUniverse.agents.length > 1`, `petrusEntity ≠ paulusEntity`, `paulusAfterJustAct ≠ paulusViator`,
and `omega0Ontologia` separates `deusActusPurus`, rational humans, corporeal bread, and accidental whiteness.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusAfterJustAct ≠ paulusViator ∧
    GenusReiMutuatae.resConsumptibilisUsu ≠ GenusReiMutuatae.resNonConsumptibilisUsu ∧
    ratio_Religio ≠ ratio_Sanctitas := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades in `omega0Ontologia` separating God, humans, and corporeal consumables. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q78_Q82_DeIustitiaModel
