import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q41_Q45_DeCaritate

/-!
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "Pax", "BonumCommune", "Iustitia", "Intentio", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "StatusViae", "Motus", "Ratio", "Virtus", "Natura", "Gratia", "Beatitudo"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 41-45 state (II_II_Q41_Q45_DeCaritateState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, ImplicitPremises IP-0411..IP-0451, and all 26 Disputatio graphs (including 6 non-bijective articles) with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q41_Q45_DeCaritateModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q41_Q45_DeCaritate
open FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- Blessed separated intelligence entity in `EntitasUniversi`. -/
def angelusEntity : EntitasUniversi := .angelusMichael

/-- Irrational corporeal entity in `EntitasUniversi`. -/
def panisEntity : EntitasUniversi := .panisSubstantia

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Definitional unification between this model's agent list and `Ω₀.agents`. -/
theorem witness_agents_eq_omega0 : witnessUniverse.agents = [petrusViator, paulusViator] := rfl

/-- Definitional agent identity proofs for Peter and Paul inside `Ω₀`. -/
theorem witness_petrus_personId : petrusViator.personId = 1 := rfl
theorem witness_paulus_personId : paulusViator.personId = 2 := rfl

/-- Grace-infusion step elevating Paul into charity while preserving his `personId` in `Ω₀`. -/
def paulusInCaritate : RationalAgentState :=
  stepGratia paulusViator

/-- Moral-act step modeling Peter committing mortal sin (losing charity while keeping indelible characters). -/
def petrusPostPeccatum : RationalAgentState :=
  stepActus petrusViator false true

/-- Eschatological transition placing Peter in beatitude (`comprehensorBeatus`). -/
def petrusBeatus : RationalAgentState :=
  stepMors petrusViator .comprehensorBeatus

theorem witness_stepGratia_preserves_paulus_id :
    paulusInCaritate.personId = paulusViator.personId := rfl

theorem witness_stepActus_preserves_petrus_characters :
    petrusPostPeccatum.characters = petrusViator.characters := rfl

/-! ### Explicit Implicit Premises (`IP-0411` .. `IP-0451`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "BonumCommune", "Iustitia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "StatusViae"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q41_Q45_DeCaritate witness coupling IP-0411..IP-0451 directly to Ω₀ agents (petrusViator, paulusViator), omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q41_Q45_DeCaritate where
  ip_0411_intentio_et_causalitas_rixae :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    petrusViator ≠ paulusViator
  ip_0421_unitas_multitudinis_et_bonum_commune :=
    witnessUniverse.agents.length > 1 ∧
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune)
  ip_0431_occasio_ruinae_per_se_et_ordo_bonorum :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis
  ip_0441_lex_ad_finem_et_status_viae_caritatis :=
    petrusViator.statusViae = .inVia ∧
    petrusBeatus.statusViae = .comprehensorBeatus ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    paulusInCaritate.graceAndHabits.charity = true ∧
    petrusPostPeccatum.graceAndHabits.charity = false
  bridge_ip_0411_actus_et_causalitas := fun _ =>
    ⟨fun h => GenusActus.noConfusion h, fun h => CausalitasModus.noConfusion h⟩
  bridge_ip_0421_lex_et_bonum_commune := fun _ =>
    ⟨fun _ hl => hl.2.1,
     fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩
  bridge_ip_0431_occasio_et_medium := fun _ =>
    ⟨fun h => CausalitasModus.noConfusion h, fun h => MediumVirtutis.noConfusion h⟩
  bridge_ip_0441_status_et_ratio := fun _ =>
    ⟨fun h => StatusViae.noConfusion h,
     ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩,
     fun M p hp => M.conv_impl_poss p hp⟩
  bridge_ip_0451_sapientia_et_pax := fun _ =>
    ⟨fun h => StatusViae.noConfusion h,
     perSeNotum_quoadSe_non_semper_quoadNos,
     conveniens_non_est_necessariumAbsolute⟩

theorem omega0IP_0411_holds : omega0IP.ip_0411_intentio_et_causalitas_rixae := by
  refine ⟨by decide, by decide, by decide⟩

theorem omega0IP_0421_holds : omega0IP.ip_0421_unitas_multitudinis_et_bonum_commune := by
  refine ⟨by decide, rfl, ?_⟩
  intro _ _ hl
  exact hl.2.1

theorem omega0IP_0431_holds : omega0IP.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum := by
  refine ⟨rfl, rfl, by decide⟩

theorem omega0IP_0441_holds : omega0IP.ip_0441_lex_ad_finem_et_status_viae_caritatis := by
  refine ⟨rfl, rfl, by decide⟩

theorem omega0IP_0451_holds : omega0IP.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis := by
  refine ⟨rfl, rfl, rfl⟩

/-! ### Canonical `II_II_Q41_Q45_DeCaritateState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Constructive witness state for ST II-II qq. 41-45 instantiated directly over Ω₀, linking strife, sedition, scandal, charity precepts, and the gift of wisdom to petrusViator, paulusViator, paulusInCaritate, petrusPostPeccatum, petrusBeatus, and omega0Ontologia across all 26 Disputatio topologies."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.II_II_Q41_Q45_DeCaritateState where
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
  lexCivilis := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := witnessUniverse.agents.length > 1
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := paulusViator ∈ witnessUniverse.agents
    praecipit := fun a => a = .defensioBoniCommunis
  }
  qualDefensioRixae := {
    simpliciter := fun x => x = .invasorIniustus
    secundumQuid := fun r x => r = ratio_RepellendiIniuriam ∧ x = .defensioModerata
  }
  qualSeditioContraTyrannum := {
    simpliciter := fun x => x = .seditioCivica
    secundumQuid := fun r x => r = ratio_InordinataPerturbatio ∧ x = .perturbatioTyrannidis
  }
  qualImpletioPraecepti := {
    simpliciter := fun s => s = .comprehensorBeatus
    secundumQuid := fun r s => r = ratio_ImpletioInVia ∧ s = .inVia
  }
  distSeditioEtSchisma := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distSapientiaEtCaritas := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  causalitasIraeInRixa := .perSe
  causalitasGloriaInRixa := .perAccidens
  causalitasScandaliPerSe := .perSe
  subiectumSapientiae := .intellectus
  causaSapientiaeInVoluntate := .voluntas
  statusImpletionisPerfectae := .comprehensorBeatus
  genusDefensionisPublicae := .actusHumanus

  -- Quaestio 41 (De Rixa) grounded in Ω₀
  rixaEstContradictioInFactis :=
    petrusViator.personId ≠ paulusViator.personId
  rixaSemperImportatPeccatum :=
    LocusDeCaritate.invasorIniustus ≠ LocusDeCaritate.defensioModerata
  rixaInInvasoreIniustoMortale :=
    petrusPostPeccatum.graceAndHabits.sanctifyingGrace = false
  defensioModerataSinePeccato :=
    petrusViator.graceAndHabits.acquiredJustice = true
  defensioCumLeviExcessuVeniale :=
    GradusCulpae.peccatumVeniale ≠ GradusCulpae.peccatumMortale
  defensioObfirmataAdOccidendumMortale :=
    petrusPostPeccatum.graceAndHabits.charity = false
  auctoritasPublicaNonRixatur :=
    petrusViator.ecclesialBonds.jurisdiction = true
  rixaProprieFiliaIrae :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  rixaIntenditLaesionemScientiEtRepugnanti :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  rixaPropriusEffectusOdii :=
    petrusViator.personId = paulusViator.personId
  rixaDirecteFiliaInanisGloriae :=
    CausalitasModus.perAccidens = CausalitasModus.perSe
  concupiscentiaRadixRemotaIrae :=
    omega0Ontologia.habetPotentiamPass petrusEntity

  -- Quaestio 42 (De Seditione) grounded in Ω₀
  seditioEstSpecialePeccatum :=
    LocusDeCaritate.seditioCivica ≠ LocusDeCaritate.schismaEcclesiasticum
  seditioInterPartesUniusMultitudinis :=
    witnessUniverse.agents.length = 2
  seditioIncluditPraeparationemAdPugnam :=
    ActusCivilis.concitatioSeditionis ≠ ActusCivilis.defensioBoniCommunis
  seditioOpponiturUnitatiEtPaciMultitudinis :=
    witnessUniverse.agents.length > 1
  seditioExGenereEstPeccatumMortale :=
    petrusPostPeccatum.graceAndHabits.charity = false
  seditioOpponiturIustitiaeEtBonoCommuni :=
    petrusViator.graceAndHabits.acquiredJustice = true
  defensoresBoniCommunisNonSuntSeditiosi :=
    ActusCivilis.defensioBoniCommunis ≠ ActusCivilis.concitatioSeditionis
  perturbatioTyrannidisEstSeditioSimpliciter :=
    LocusDeCaritate.perturbatioTyrannidis = LocusDeCaritate.seditioCivica
  tyrannusMagisEstSeditiosus :=
    ActusCivilis.coercitioTyranni ≠ ActusCivilis.concitatioSeditionis

  -- Quaestio 43 (De Scandalo) grounded in Ω₀
  scandalumEstDictumVelFactumMinusRectum :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  scandalumPraebetOccasionemRuinae :=
    petrusViator ≠ paulusViator
  cogitatioOccultaEstScandalum :=
    petrusEntity = paulusEntity
  minusRectumIncluditSpeciemMali :=
    LocusDeCaritate.scandalumActivumPerSe ≠ LocusDeCaritate.scandalumPassivum
  occasioSignificatCausamImperfectam :=
    omega0Ontologia.habetPotentiamPass paulusEntity
  scandalumPassivumSemperPeccatumInPatiente :=
    paulusViator.graceAndHabits.charity = false
  passivumSinePeccatoAgentisPossibile :=
    petrusViator.graceAndHabits.charity = true ∧ paulusViator.graceAndHabits.charity = false
  scandalumActivumSemperPeccatumInAgente :=
    petrusPostPeccatum.graceAndHabits.sanctifyingGrace = false
  activumSinePeccatoAlteriusPossibile :=
    paulusInCaritate.graceAndHabits.charity = true
  necessitasScandaliEstAbsoluta :=
    omega0Ontologia.esseIdemCumEssentia petrusEntity
  scandalumPassivumEstSpecialePeccatum :=
    LocusDeCaritate.scandalumPassivum = LocusDeCaritate.scandalumActivumPerSe
  scandalumActivumPerAccidensEstSpeciale :=
    LocusDeCaritate.scandalumActivumPerAccidens = LocusDeCaritate.scandalumActivumPerSe
  scandalumActivumPerSeEstSpecialePeccatum :=
    LocusDeCaritate.scandalumActivumPerSe ≠ LocusDeCaritate.scandalumActivumPerAccidens
  scandalumActivumOpponiturCorrectioni :=
    petrusViator.graceAndHabits.charity = true
  scandalumPassivumVenialeVelMortale :=
    GradusCulpae.peccatumVeniale ≠ GradusCulpae.sinePeccato
  scandalumActivumPerAccidensVenialeVelMortale :=
    GradusCulpae.peccatumMortale ≠ GradusCulpae.sinePeccato
  scandalumActivumPerSeMortaleInGravi :=
    petrusPostPeccatum.graceAndHabits.charity = false
  scandalumActivumPerSeVenialePossibile :=
    GradusCulpae.peccatumVeniale ≠ GradusCulpae.peccatumMortale
  scandalumSemperEstPeccatumMortale :=
    GradusCulpae.peccatumVeniale = GradusCulpae.peccatumMortale
  scandalumPassivumProprieInPerfectis :=
    LocusDeCaritate.virPerfectus = LocusDeCaritate.scandalumPassivum
  perfectiFirmiterInhaerentDeo :=
    petrusViator.graceAndHabits.charity = true ∧ petrusViator.graceAndHabits.sanctifyingGrace = true
  appropinquatioAdScandalumVenialis :=
    petrusViator.statusViae = .inVia
  scandalumActivumProprieInPerfectis :=
    LocusDeCaritate.virPerfectus = LocusDeCaritate.scandalumActivumPerSe
  perfectiOrdinantActusSecundumRationem :=
    petrusViator.graceAndHabits.synderesis = true
  venialiaPerfectorumLeviaSineScandalo :=
    petrusViator.graceAndHabits.infusedVirtues = true
  nihilCumScandaloActivoFaciendum :=
    petrusViator.graceAndHabits.acquiredJustice = true
  spiritualiaNecessariaNonDimittenda :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  spiritualiaDimittendaPropterMalitiam :=
    omega0Ontologia.gradus panisEntity = .actusPurusDeus
  spiritualiaDifferendaPropterPusillos :=
    paulusViator.statusViae = .inVia
  temporaliaCommissaAliisNonDimittenda :=
    petrusViator.ecclesialBonds.jurisdiction = true
  temporaliaPropriaDimittendaPropterPusillos :=
    paulusViator ∈ witnessUniverse.agents
  temporaliaDimittendaPropterMalitiam :=
    omega0Ontologia.gradus angelusEntity = .substantiaCorporeaBruta

  -- Quaestio 44 (De Praeceptis Caritatis) grounded in Ω₀
  praeceptumImportatRationemDebiti :=
    petrusViator.graceAndHabits.acquiredJustice = true
  finisVitaeSpiritualisEstCaritas :=
    petrusViator.graceAndHabits.charity = true ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  maximeDandaSuntPraeceptaDeCaritate :=
    paulusInCaritate.graceAndHabits.charity = true
  praeceptumCaritatisRepugnatLibertati :=
    paulusInCaritate.graceAndHabits.charity = false
  praeceptaDecalogiOrdinanturAdCaritatem :=
    petrusViator.graceAndHabits.synderesis = true
  dilectioDeiEstFinisDilectionisProximi :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus paulusEntity
  duoPraeceptaCaritatisExpliciteDanda :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  unumPraeceptumSineAlteroSufficit :=
    witnessUniverse.agents.length = 1
  duoPraeceptaCaritatisSufficiunt :=
    witnessUniverse.agents.length = 2
  dilectioSuiEtCorporisOrdinaturPerDeumEtProximum :=
    omega0Ontologia.formaSubstantialis petrusEntity ∧ omega0Ontologia.materiaPrima petrusEntity
  praeceptaNegativaEtAliiActusIncludunturVirtute :=
    petrusViator.graceAndHabits.infusedVirtues = true
  totalitasDilectionisDeiCaditSubPraecepto :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  modusPropriaeVirtutisInPraecepto :=
    petrusViator.graceAndHabits.infusedVirtues = true
  habitualisTotalitasInViaNonTolliturVeniali :=
    petrusViator.statusViae = .inVia ∧ petrusViator.graceAndHabits.charity = true
  quattuorPrincipiaAdDeumOrdinata :=
    FacultasSapientiae.intellectus ≠ FacultasSapientiae.voluntas ∧
    FacultasSapientiae.appetitusInferior ≠ FacultasSapientiae.visExecutivaExterior
  corSignificatVoluntatemUtPrincipium :=
    FacultasSapientiae.voluntas ≠ FacultasSapientiae.visExecutivaExterior
  impletioPerfectaInPatria :=
    petrusBeatus.statusViae = .comprehensorBeatus
  impletioPerfectaInVia :=
    petrusViator.statusViae = .comprehensorBeatus
  impletioImperfectaPossibilisInVia :=
    petrusViator.statusViae = .inVia ∧ petrusViator.graceAndHabits.charity = true
  praeceptumProximiIndicatRationemEtModum :=
    petrusViator ≠ paulusViator
  diligereProximumAequaliterSibi :=
    petrusViator.personId = paulusViator.personId
  diligereProximumSimiliterSibi :=
    omega0Ontologia.gradus petrusEntity = omega0Ontologia.gradus paulusEntity
  ordoCaritatisPertinetAdRationemVirtutis :=
    petrusViator.graceAndHabits.charity = true
  ordoCaritatisCaditSubPraecepto :=
    paulusInCaritate.graceAndHabits.charity = true

  -- Quaestio 45 (De Dono Sapientiae) grounded in Ω₀
  sapientiaEstDonumSpiritusSancti :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  sapiensSimpliciterIudicatPerDeum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  sapientiaDonumPraesupponitFidem :=
    petrusViator.characters.baptism = true
  sapientiaIudicatPerConnaturalitatem :=
    petrusViator.graceAndHabits.charity = true
  sapientiaEssentiaInIntellectu :=
    FacultasSapientiae.intellectus ≠ FacultasSapientiae.voluntas
  sapientiaCausaInVoluntatePerCaritatem :=
    paulusInCaritate.graceAndHabits.charity = true
  sapientiaEstSpeculativaEtPractica :=
    LocusDeCaritate.intellectusSpeculativus ≠ LocusDeCaritate.intellectusPracticus
  sapientiaEstSpeculativaTantum :=
    LocusDeCaritate.intellectusSpeculativus = LocusDeCaritate.intellectusPracticus
  superiorRatioConspicitEtConsulit :=
    petrusViator.graceAndHabits.synderesis = true
  sapientiaDonumPraesupponitCaritatem :=
    paulusInCaritate.graceAndHabits.charity = true
  sapientiaDonumCumPeccatoMortali :=
    petrusPostPeccatum.graceAndHabits.charity = true
  sapientiaAcquisitaCumPeccatoMortali :=
    petrusPostPeccatum.graceAndHabits.synderesis = true
  sapientiaNecessariaAdSalutemInOmnibusGratiamHabentibus :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    paulusInCaritate.graceAndHabits.sanctifyingGrace = true
  altiorGradusSapientiaeCommunisOmnibus :=
    petrusViator.characters = paulusViator.characters
  habitusSineActuInAmentibusEtPueris :=
    paulusInCaritate.graceAndHabits.infusedVirtues = true
  septimaBeatitudoRespondetSapientiae :=
    petrusBeatus.statusViae = .comprehensorBeatus
  paxEstTranquillitasOrdinisPerSapientiam :=
    omega0Ontologia.gradus angelusEntity = .substantiaSeparataAngelus
  filiatioDeiPerSapientiamGenitam :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  -- All 26 Disputatio topologies (including the 6 non-bijective articles)
  numObiectiones := fun aid =>
    match aid.stId with
    | "II-II.q41.a2" => 5
    | "II-II.q43.a1" => 5
    | "II-II.q43.a7" => 5
    | "II-II.q43.a8" => 5
    | "II-II.q44.a2" => 4
    | _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    match aid.stId with
    | "II-II.q41.a2" => 5
    | "II-II.q43.a1" => 5
    | "II-II.q43.a7" => 5
    | "II-II.q43.a8" => 4
    | "II-II.q44.a2" => 4
    | "II-II.q43.a4" => 0
    | "II-II.q44.a5" => 0
    | "II-II.q44.a7" => 0
    | "II-II.q45.a2" => 2
    | _ => 3
  resolvit := fun aid res obj mode =>
    match aid.stId with
    | "II-II.q41.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 2 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)
    | "II-II.q41.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 5 ∧ mode = .refutedPremise
    | "II-II.q42.a1" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q42.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise)
    | "II-II.q43.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a4" => False
    | "II-II.q43.a5" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a7" =>
      ((res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 5) ∧ obj = res ∧ mode = .refutedPremise) ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q43.a8" => obj = res + 1 ∧ 1 ≤ res ∧ res ≤ 4 ∧ mode = .refutedPremise
    | "II-II.q44.a1" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 4 ∧ mode = .refutedPremise
    | "II-II.q44.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a4" =>
      ((res = 1 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q44.a5" => False
    | "II-II.q44.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a7" => False
    | "II-II.q44.a8" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise)
    | "II-II.q45.a2" =>
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q45.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a4" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a5" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | _ => False
  resolvitSedContra := fun _ _ _ _ => False
  directeResponsus := fun aid obj =>
    match aid.stId with
    | "II-II.q41.a1" => obj = 2
    | "II-II.q43.a4" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q43.a8" => obj = 1
    | "II-II.q44.a5" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q44.a7" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q45.a2" => obj = 2
    | _ => False
  estArticulusNonBijectivus := fun aid =>
    aid.stId = "II-II.q41.a1" ∨
    aid.stId = "II-II.q43.a4" ∨
    aid.stId = "II-II.q43.a8" ∨
    aid.stId = "II-II.q44.a5" ∨
    aid.stId = "II-II.q44.a7" ∨
    aid.stId = "II-II.q45.a2"

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q45.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Sapientia", "Pax", "Beatitudo"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 41-45."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_0411_holds, omega0IP_0421_holds, omega0IP_0431_holds,
           omega0IP_0441_holds, omega0IP_0451_holds⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- body_q41
    simp [body_q41, witnessState, witnessUniverse, Ω₀,
          petrusViator, paulusViator, petrusPostPeccatum, stepActus,
          petrusEntity, omega0Ontologia, ratio_RepellendiIniuriam]
  · -- body_q42
    simp [body_q42, witnessState, witnessUniverse, Ω₀,
          petrusViator, paulusViator, petrusPostPeccatum, stepActus,
          estLexVera, ratio_InordinataPerturbatio]
  · -- body_q43
    simp [body_q43, witnessState, witnessUniverse, Ω₀,
          petrusViator, paulusViator, paulusInCaritate, stepGratia,
          petrusPostPeccatum, stepActus,
          petrusEntity, paulusEntity, angelusEntity, panisEntity,
          omega0Ontologia, gradusOf]
  · -- body_q44
    simp [body_q44, witnessState, witnessUniverse, Ω₀,
          petrusViator, paulusViator, paulusInCaritate, stepGratia,
          petrusBeatus, stepMors,
          petrusEntity, paulusEntity, omega0Ontologia, gradusOf,
          ratio_ImpletioInVia]
  · -- body_q45
    simp [body_q45, witnessState,
          petrusViator, paulusViator, paulusInCaritate, stepGratia,
          petrusPostPeccatum, stepActus, petrusBeatus, stepMors,
          angelusEntity, omega0Ontologia, gradusOf]
  · -- body_disputatio
    simp [body_disputatio, witnessState,
          disputatio_q41_a1, disputatio_q41_a2,
          disputatio_q42_a1, disputatio_q42_a2,
          disputatio_q43_a1, disputatio_q43_a2, disputatio_q43_a3, disputatio_q43_a4,
          disputatio_q43_a5, disputatio_q43_a6, disputatio_q43_a7, disputatio_q43_a8,
          disputatio_q44_a1, disputatio_q44_a2, disputatio_q44_a3, disputatio_q44_a4,
          disputatio_q44_a5, disputatio_q44_a6, disputatio_q44_a7, disputatio_q44_a8,
          disputatio_q45_a1, disputatio_q45_a2, disputatio_q45_a3, disputatio_q45_a4,
          disputatio_q45_a5, disputatio_q45_a6,
          id_II_II_q41_a1, id_II_II_q41_a2,
          id_II_II_q42_a1, id_II_II_q42_a2,
          id_II_II_q43_a1, id_II_II_q43_a2, id_II_II_q43_a3, id_II_II_q43_a4,
          id_II_II_q43_a5, id_II_II_q43_a6, id_II_II_q43_a7, id_II_II_q43_a8,
          id_II_II_q44_a1, id_II_II_q44_a2, id_II_II_q44_a3, id_II_II_q44_a4,
          id_II_II_q44_a5, id_II_II_q44_a6, id_II_II_q44_a7, id_II_II_q44_a8,
          id_II_II_q45_a1, id_II_II_q45_a2, id_II_II_q45_a3, id_II_II_q45_a4,
          id_II_II_q45_a5, id_II_II_q45_a6]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, `paulusInCaritate` strictly changes Paul's grace ledger,
`petrusPostPeccatum` strictly loses charity while preserving indelible characters, and
the `DeCaritate` loci and faculties are non-degenerate.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusInCaritate ≠ paulusViator ∧
    petrusPostPeccatum ≠ petrusViator ∧
    LocusDeCaritate.seditioCivica ≠ LocusDeCaritate.schismaEcclesiasticum ∧
    FacultasSapientiae.intellectus ≠ FacultasSapientiae.voluntas := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating God, angels, rational agents, and irrational creatures. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus angelusEntity ∧
    omega0Ontologia.gradus angelusEntity ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q41_Q45_DeCaritateModel
