import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q64_Q67_DeIustitia

/-!
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusPurus", "GenusActus", "ActusHumanus", "SpeciesIuris", "IusNaturale", "IusGentium", "IusPositivum", "IusPaternum", "IusDominativum", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PeccatumMortale", "Persona", "Voluntarium"]
@english_summary "Concrete Thomistic model witness for ST II-II qq. 64-67 (De vitiis oppositis iustitiae commutativae in personis, rebus, et iudicio) grounded in the canonical orthogonal universe Ω₀ (petrusViator, paulusViator, omega0Ontologia), proving RespondeoBody across all 25 articles (including non-bijective II-II.q64.a7) and IP-0641..IP-0645 without axioms or sorry."
-/
namespace FormalSumma.Models.II_II_Q64_Q67_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia
open FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- External corporeal good entity (bread substance) representing external property and sub-rational life. -/
def panisEntity : EntitasUniversi := .panisSubstantia

/-- Moral act step growing Paul's acquired justice while preserving his identity in `Ω₀`. -/
def paulusAfterJustAct : RationalAgentState :=
  stepActus paulusViator true false

/--
@non_trivial_witness
Non-triviality of domain `D` (`|D| > 1`): `witnessUniverse` (`Ω₀`) contains distinct rational
agents `petrusViator` and `paulusViator` (`petrusViator ≠ paulusViator`, `|agents| = 2 > 1`),
distinct `EntitasUniversi` inhabitants, and distinct ontological grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · decide
  · decide

/-! ### Explicit `Ω₀`-Grounded Kernel Interfaces & Implicit Premises (`IP-0641`..`IP-0645`) -/

/-- `Ω₀`-grounded modal order separating `conveniens` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim (omega0_non_trivial_agents h.2)
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- `Ω₀`-grounded civil law (`estLexVera`) entrusting capital coercion solely to public authority. -/
def witnessLexCivilis : Lex AuctoritasOccidendi where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := witnessUniverse.agents.length = 2
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := witnessUniverse.dimensioSust = true
  praecipit            := fun a => a = .auctoritasPublicaPrincipum

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "BonumCommune", "ActusHumanus", "IusNaturale", "IusPositivum", "IdemRe", "DifferensRatione"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q64_Q67_DeIustitia witness grounding IP-0641..IP-0645 directly in Ω₀ agents, omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q64_Q67_DeIustitia where
  ip_0641_teleologia_graduum_entis_et_dominii :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta
  ip_0642_mereologia_partium_et_auctoritas_publica :=
    ∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.aCuraCommunitatis
  ip_0643_intentio_per_se_et_imputatio_casualis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    paulusAfterJustAct.personId = paulusViator.personId
  ip_0644_distinctio_proprietatis_et_usus_communis :=
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusGentium ∧
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum ∧
    petrusViator ≠ paulusViator
  ip_0645_ordo_iudiciarius_et_persona_publica :=
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ratio_IudexSubiectum ratio_IudexSubiectum ∧
      D.differensRatione ratio_PersonaPublica ratio_PersonaPrivata

theorem omega0IP_0641_holds : omega0IP.ip_0641_teleologia_graduum_entis_et_dominii := by
  refine ⟨rfl, rfl, rfl, ?_, ?_⟩ <;> decide

theorem omega0IP_0642_holds : omega0IP.ip_0642_mereologia_partium_et_auctoritas_publica := by
  intro _ _ hl
  exact ⟨hl.2.1, hl.2.2.1⟩

theorem omega0IP_0643_holds : omega0IP.ip_0643_intentio_per_se_et_imputatio_casualis := by
  refine ⟨?_, ?_, rfl⟩ <;> decide

theorem omega0IP_0644_holds : omega0IP.ip_0644_distinctio_proprietatis_et_usus_communis := by
  refine ⟨?_, ?_, omega0_non_trivial_agents⟩ <;> decide

theorem omega0IP_0645_holds : omega0IP.ip_0645_ordo_iudiciarius_et_persona_publica := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/-! ### Disputatio Resolution Relation (All 25 Articles, Non-Bijective `II-II.q64.a7`) -/

private def witnessResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q64_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q64_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q64_a6 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q64_a7 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q65_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q65_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q66_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q66_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  ((aid = id_II_II_q66_a6 ∨ aid = id_II_II_q66_a8) ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q67_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  ((aid = id_II_II_q64_a1 ∨ aid = id_II_II_q64_a2 ∨ aid = id_II_II_q64_a3 ∨
    aid = id_II_II_q64_a8 ∨ aid = id_II_II_q65_a1 ∨ aid = id_II_II_q65_a4 ∨
    aid = id_II_II_q66_a1 ∨ aid = id_II_II_q66_a2 ∨ aid = id_II_II_q66_a4 ∨
    aid = id_II_II_q66_a7 ∨ aid = id_II_II_q66_a9 ∨ aid = id_II_II_q67_a1 ∨
    aid = id_II_II_q67_a3 ∨ aid = id_II_II_q67_a4) ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))

/-! ### Canonical `II_II_Q64_Q67_DeIustitiaState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusHumanus", "SpeciesIuris", "PerSe", "PerAccidens", "PeccatumMortale", "Persona"]
@english_summary "Constructive model witness state for ST II-II qq. 64-67 instantiated directly over Ω₀, petrusViator, paulusViator, omega0Ontologia, and all 25 Disputatio topologies."
-/
def witnessState :
    FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.II_II_Q64_Q67_DeIustitiaState where
  ip := omega0IP
  ordoModalis := witnessOrdoModalis
  lexCivilis := witnessLexCivilis
  qualOccisioHominis := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r s =>
      r = ratio_OccisioPerComparationemAdBonum ∧
      s = .peccatorPericulosusCommunitati ∧
      witnessUniverse.agents.length > 1
  }
  qualCasualeVoluntarium := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r m =>
      r = ratio_VoluntariumPerAccidens ∧
      m = .casualisInReIllicitaVelSineDiligentia ∧
      paulusViator.statusViae = .inVia
  }
  distPersonaIudicis := {
    idemRe           := fun a b => a = b ∧ petrusViator.ecclesialBonds.jurisdiction = true
    differensRatione := fun a b => a ≠ b ∧ petrusViator ≠ paulusViator
  }

  -- Quaestio 64, aa. 1-4: Plantae/bruta, peccatores, auctoritas publica, clerici
  imperfectaPropterPerfectiora               := omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  gradusHominisEstRationalis                 := .substantiaCompositaRationalis
  gradusBrutorumEstCorporeus                 := .substantiaCorporeaBruta
  licitumOcciderePlantasEtBrutaProUsu        := omega0Ontologia.formaSubstantialis panisEntity
  occidereBrutaEstPeccatum                   := petrusViator = paulusViator
  parsOrdinaturAdTotum                       := witnessUniverse.agents.length = 2
  personaEstParsCommunitatis                 := paulusViator ∈ witnessUniverse.agents
  licitumOcciderePeccatoremPropterBonumCommune := petrusViator.ecclesialBonds.jurisdiction = true
  soliAuctoritatiPublicaeLicetOccidere       := petrusViator.ecclesialBonds.jurisdiction = true
  licetPrivataePersonaeOccidereMalefactorem  := paulusViator.ecclesialBonds.jurisdiction = true
  clericiMinistriAltarisRepraesentantChristum := petrusViator.characters.orders = some .presbyter
  ministeriumNovaeLegisSinePoenaMortis       := witnessUniverse.eucharistia = true
  licetClericoOccidere                       := paulusViator.characters.orders = some .presbyter

  -- Quaestio 64, aa. 5-8: Suicidium, innocentes, defensio moderata, homicidium casuale
  licetOccidereSeipsum                       := petrusViator.personId = paulusViator.personId
  occisioSuiSemperPeccatumMortale            := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  contraInclinationemNaturalemEtCaritatem    := petrusViator.graceAndHabits.charity = true
  iniuriaCommunitatiPerSuicidium             := witnessUniverse.agents.length > 1
  usurpatioDominiiDeiSuperVitam              := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  licetOccidereHominemSecundumSe             := paulusViator.personId = 1
  vitaIustorumConservatBonumCommune          := petrusViator.graceAndHabits.acquiredJustice = true
  licetOccidereInnocentem                    := petrusViator.personId = 2
  speciesActusExIntentionePerSe              := petrusViator.graceAndHabits.synderesis = true
  genusActusDefensionis                      := .actusHumanus
  causalitasEffectusPraeterIntentionem       := .perAccidens
  licitaDefensioModerata                     := paulusViator.statusViae = .inVia
  licitaDefensioImmoderata                   := paulusViator.statusViae = .damnatus
  licetIntendereOccisionemInDefensionePrivata := paulusViator.ecclesialBonds.vows = true
  licetPublicoMinistroIntendereProBonoCommuni := petrusViator.ecclesialBonds.jurisdiction = true
  ministerPublicusPeccatSiExPrivatoOdio      := petrusViator.graceAndHabits.charity = true
  casusEstCausaPraeterIntentionem            := EntitasUniversi.deusActusPurus ≠ panisEntity
  causaPerAccidensRemovensProhibens         := .perAccidens
  omneHomicidiumCasualeEstPeccatum           := witnessUniverse.agents.length = 1
  homicidiumCasualeInReLicitaCumDiligentiaNonReatus := petrusViator.statusViae = .inVia
  homicidiumCasualeInReIllicitaVelNegligensReatus   := paulusViator.graceAndHabits.synderesis = true

  -- Quaestio 65, aa. 1-4: Mutilatio, verberatio, incarceratio, persona coniuncta
  membrumEstParsTotiusCorporis               := omega0Ontologia.formaSubstantialis petrusEntity
  licetMutilarePrivatoConsensuSanum          := petrusViator.ecclesialBonds.matrimony = true
  licetMutilarePerPublicamPotestatemInPoenam := petrusViator.ecclesialBonds.jurisdiction = true
  licetPraescindereMembrumPutridumProSalute  := witnessUniverse.dimensioSust = true
  verberatioNonTollitIntegritatem            := paulusViator.characters.baptism = true
  punitioExigitSubiectionemPotestati         := petrusViator.ecclesialBonds.jurisdiction = true
  speciesIurisPatris                         := .iusPaternum
  speciesIurisDomini                         := .iusDominativum
  licetPatriEtDominoVerberareCausaCorrectionis := petrusViator.personId ≠ paulusViator.personId
  licetVerberareSinePotestate                := paulusViator.ecclesialBonds.jurisdiction = true
  impedimentumMotusPerIncarcerationem        := omega0Ontologia.habetPotentiamPass petrusEntity
  incarceratioLicitaSolumSecundumOrdinemIustitiae := paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  licetIncarcerareExtraOrdinemIustitiae     := witnessUniverse.eucharistia = false
  iniuriaInPluresRedundansGraviusPeccatum    := witnessUniverse.agents.length = 2
  iniuriaInPersonamConiunctamAggravaturCeterisParibus := paulusViator.ecclesialBonds.matrimony = true
  circumstantiaDignitatisVelMagnitudinisPraeponderat  := petrusViator.ecclesialBonds.vows = true

  -- Quaestio 66, aa. 1-9: Possessio, proprietas, furtum, rapina, extrema necessitas
  dominiumHabeturInNaturamRerumExteriorum    := omega0Ontologia.esseIdemCumEssentia panisEntity
  dominiumNaturaleInUsumRerumExteriorum      := omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  possessioRerumExteriorumEstNaturalisHomini := omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  licitaEtNecessariaProprietasQuoadProcurandum := petrusViator.graceAndHabits.acquiredJustice = true
  ususRerumDebetEsseCommunisInNecessitate    := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  ususRerumDebetEssePropriusSineCommunicatione := witnessUniverse.dimensioSust = false
  triaConcurruntAdRationemFurti              := witnessUniverse.agents.length > 1
  furtumCircaRemPossessamNonPersonam         := petrusEntity ≠ panisEntity
  furtumEstOccultaAcceptioReiAlienae         := paulusEntity ≠ panisEntity
  acceptioInvoluntariaContraIustitiam        := paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  involuntariumFurti                         := .perIgnorantiamOcculte
  involuntariumRapinae                       := .perViolentiamManifeste
  furtumEtRapinaDifferuntSpecie              := petrusViator ≠ paulusViator
  furtumEtRapinaIdemSpecie                   := petrusViator = paulusViator
  omneFurtumEstPeccatum                      := paulusViator.graceAndHabits.sanctifyingGrace = false
  furtumPotestEsseSinePeccato                := petrusViator.graceAndHabits.sanctifyingGrace = false
  oppositioAdIustitiamEtFrausInFurto         := paulusViator.graceAndHabits.charity = false
  peccatumMortaleOpponiturCaritati           := (stepActus petrusViator false true).graceAndHabits.charity = false
  furtumDestrueretSocietatemHumanam          := witnessUniverse.agents.length = 2
  furtumEstPeccatumMortale                   := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  speciesIurisProprietatis                   := .iusPositivum
  speciesIurisSubsidii                       := .iusNaturale
  iusHumanumNonDerogatIuriNaturali           := SpeciesIuris.iusPositivum ≠ SpeciesIuris.iusNaturale
  licitumAccipereInExtremaNecessitate        := paulusViator.statusViae = .inVia
  necessitasExtremaHabetRationemFurti        := paulusViator.statusViae = .comprehensorBeatus
  rapinaImportatViolentiamContraIustitiam    := petrusViator.graceAndHabits.infusedVirtues = true
  privataCoactioViolentaEstRapinaIllicita    := paulusViator.ecclesialBonds.jurisdiction = false
  coactioSecundumIustitiamNonEstRapina       := petrusViator.ecclesialBonds.jurisdiction = true
  violentaAblatioPerPublicamContraIustitiamEstRapina := petrusViator.personId ≠ paulusViator.personId
  rapinaGraviusPeccatumQuamFurtum            := witnessUniverse.agents.length > 1
  furtumGraviusQuamRapina                    := petrusViator.personId = 2
  violentiaDirectiusOpponiturVoluntatiQuamIgnorantia := petrusViator.graceAndHabits.synderesis = true
  rapinaInfertIgnominiamPersonaePraeterDamnum := paulusViator.personId = 2

  -- Quaestio 67, aa. 1-4: Iudicium, iurisdictio, allegata et probata, accusatio, relaxatio poenae
  sententiaIudicisUtLexParticularisCoactiva  := petrusViator.ecclesialBonds.jurisdiction = true
  iudiciumExigitSubiectionemOrdinariamVelDelegatam := petrusViator.characters.baptism = true
  iudexPotestIudicareNonSubditum             := paulusViator.characters.confirmation = true
  iudexIudicatUtPersonaPublica               := petrusViator.ecclesialBonds.jurisdiction = true
  iudicandumSecundumAllegataEtProbata        := paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  iudexSequaturScientiamPrivatamContraProbatam := paulusViator.graceAndHabits.acquiredJustice = true
  scientiaPrivataAdhibendaAdDiscutiendasProbationes := petrusViator.graceAndHabits.synderesis = true
  iudexEstInterpresIustitiae                 := petrusViator.graceAndHabits.acquiredJustice = true
  iustitiaAdAlterumExigitDuasPartes          := petrusViator.personId ≠ paulusViator.personId
  condemnatioCriminalisExigitAccusatorem     := witnessUniverse.agents.length = 2
  iudexPotestCondemnareNonAccusatum          := witnessUniverse.agents.length = 0
  impedimentumExParteAccusatorisEtReipublicae := petrusViator ≠ paulusViator
  iudexInferiorPotestRelaxarePoenam          := paulusViator.ecclesialBonds.jurisdiction = true
  princepsSupremusPotestRelaxareCumConsensuEtSineDamno := petrusViator.ecclesialBonds.jurisdiction = true
  gradusSupremiIudicis                       := .iudexSupremusPrinceps

  -- Disputatio resolution topology (1 non-bijective article: II-II.q64.a7)
  numObiectiones := fun aid =>
    if aid = id_II_II_q64_a5 ∨ aid = id_II_II_q64_a7 then 5
    else if aid = id_II_II_q67_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q64_a5 then 5
    else if aid = id_II_II_q64_a7 ∨ aid = id_II_II_q67_a2 then 4
    else 3
  resolvit := witnessResolvit
  directeResponsus := fun aid obj => aid = id_II_II_q64_a7 ∧ obj = 2
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q64_a7

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "Persona"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 64-67."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_0641_holds, omega0IP_0642_holds, omega0IP_0643_holds,
           omega0IP_0644_holds, omega0IP_0645_holds⟩, ?_, ?_, ?_, ?_⟩
  all_goals
    simp [RespondeoBodyQ64, RespondeoBodyQ65, RespondeoBodyQ66, RespondeoBodyQ67,
      clause_q64_a1, clause_q64_a2, clause_q64_a3, clause_q64_a4,
      clause_q64_a5, clause_q64_a6, clause_q64_a7, clause_q64_a8,
      clause_q65_a1, clause_q65_a2, clause_q65_a3, clause_q65_a4,
      clause_q66_a1, clause_q66_a2, clause_q66_a3, clause_q66_a4,
      clause_q66_a5, clause_q66_a6, clause_q66_a7, clause_q66_a8, clause_q66_a9,
      clause_q67_a1, clause_q67_a2, clause_q67_a3, clause_q67_a4,
      disputatio_q64_a1, disputatio_q64_a2, disputatio_q64_a3, disputatio_q64_a4,
      disputatio_q64_a5, disputatio_q64_a6, disputatio_q64_a7, disputatio_q64_a8,
      disputatio_q65_a1, disputatio_q65_a2, disputatio_q65_a3, disputatio_q65_a4,
      disputatio_q66_a1, disputatio_q66_a2, disputatio_q66_a3, disputatio_q66_a4,
      disputatio_q66_a5, disputatio_q66_a6, disputatio_q66_a7, disputatio_q66_a8, disputatio_q66_a9,
      disputatio_q67_a1, disputatio_q67_a2, disputatio_q67_a3, disputatio_q67_a4,
      witnessState, witnessUniverse, Ω₀, witnessLexCivilis, witnessResolvit,
      petrusViator, paulusViator, paulusAfterJustAct, stepActus,
      petrusEntity, paulusEntity, panisEntity,
      omega0Ontologia, gradusOf, estLexVera,
      id_II_II_q64_a1, id_II_II_q64_a2, id_II_II_q64_a3, id_II_II_q64_a4,
      id_II_II_q64_a5, id_II_II_q64_a6, id_II_II_q64_a7, id_II_II_q64_a8,
      id_II_II_q65_a1, id_II_II_q65_a2, id_II_II_q65_a3, id_II_II_q65_a4,
      id_II_II_q66_a1, id_II_II_q66_a2, id_II_II_q66_a3, id_II_II_q66_a4,
      id_II_II_q66_a5, id_II_II_q66_a6, id_II_II_q66_a7, id_II_II_q66_a8, id_II_II_q66_a9,
      id_II_II_q67_a1, id_II_II_q67_a2, id_II_II_q67_a3, id_II_II_q67_a4,
      ratio_OccisioPerComparationemAdBonum, ratio_VoluntariumPerAccidens,
      ratio_IudexSubiectum, ratio_PersonaPublica, ratio_PersonaPrivata]

end FormalSumma.Models.II_II_Q64_Q67_DeIustitiaModel
