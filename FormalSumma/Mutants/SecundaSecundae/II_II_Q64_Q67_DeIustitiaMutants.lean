import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q64_Q67_DeIustitia

/-!
@provenance st_id="II-II.q64.a3" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "PerSe", "PerAccidens", "IusNaturale", "IusPositivum", "PeccatumMortale", "Persona"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 64-67 comprising 4 OBJ-* objection mutants and 4 MUT-* historical counter-positions. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid Ω₀-grounded baseline state (without importing the Model module)."
-/
namespace FormalSumma.Mutants.II_II_Q64_Q67_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia
open FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia

/-! ### Local `Ω₀`-Grounded Baseline Counterfeit State (No Model Import) -/

private def counterfeitResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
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

private def baselineCounterState : II_II_Q64_Q67_DeIustitiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
    necessariumExSuppositione := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => False.elim (omega0_non_trivial_agents h.2)
    supp_impl_poss            := fun _ h => h.1
    conv_impl_poss            := fun _ h => h
  }
  lexCivilis := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune       := Ω₀.agents.length = 2
    aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio          := Ω₀.dimensioSust = true
    praecipit            := fun a => a = .auctoritasPublicaPrincipum
  }
  qualOccisioHominis := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r s =>
      r = ratio_OccisioPerComparationemAdBonum ∧ s = .peccatorPericulosusCommunitati
  }
  qualCasualeVoluntarium := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r m =>
      r = ratio_VoluntariumPerAccidens ∧ m = .casualisInReIllicitaVelSineDiligentia
  }
  distPersonaIudicis := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  imperfectaPropterPerfectiora               := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  gradusHominisEstRationalis                 := .substantiaCompositaRationalis
  gradusBrutorumEstCorporeus                 := .substantiaCorporeaBruta
  licitumOcciderePlantasEtBrutaProUsu        := omega0Ontologia.formaSubstantialis .panisSubstantia
  occidereBrutaEstPeccatum                   := petrusViator = paulusViator
  parsOrdinaturAdTotum                       := Ω₀.agents.length = 2
  personaEstParsCommunitatis                 := paulusViator ∈ Ω₀.agents
  licitumOcciderePeccatoremPropterBonumCommune := petrusViator.ecclesialBonds.jurisdiction = true
  soliAuctoritatiPublicaeLicetOccidere       := petrusViator.ecclesialBonds.jurisdiction = true
  licetPrivataePersonaeOccidereMalefactorem  := paulusViator.ecclesialBonds.jurisdiction = true
  clericiMinistriAltarisRepraesentantChristum := petrusViator.characters.orders = some .presbyter
  ministeriumNovaeLegisSinePoenaMortis       := Ω₀.eucharistia = true
  licetClericoOccidere                       := paulusViator.characters.orders = some .presbyter
  licetOccidereSeipsum                       := petrusViator.personId = paulusViator.personId
  occisioSuiSemperPeccatumMortale            := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  contraInclinationemNaturalemEtCaritatem    := petrusViator.graceAndHabits.charity = true
  iniuriaCommunitatiPerSuicidium             := Ω₀.agents.length > 1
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
  casusEstCausaPraeterIntentionem            := EntitasUniversi.deusActusPurus ≠ .panisSubstantia
  causaPerAccidensRemovensProhibens         := .perAccidens
  omneHomicidiumCasualeEstPeccatum           := Ω₀.agents.length = 1
  homicidiumCasualeInReLicitaCumDiligentiaNonReatus := petrusViator.statusViae = .inVia
  homicidiumCasualeInReIllicitaVelNegligensReatus   := paulusViator.graceAndHabits.synderesis = true
  membrumEstParsTotiusCorporis               := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  licetMutilarePrivatoConsensuSanum          := petrusViator.ecclesialBonds.matrimony = true
  licetMutilarePerPublicamPotestatemInPoenam := petrusViator.ecclesialBonds.jurisdiction = true
  licetPraescindereMembrumPutridumProSalute  := Ω₀.dimensioSust = true
  verberatioNonTollitIntegritatem            := paulusViator.characters.baptism = true
  punitioExigitSubiectionemPotestati         := petrusViator.ecclesialBonds.jurisdiction = true
  speciesIurisPatris                         := .iusPaternum
  speciesIurisDomini                         := .iusDominativum
  licetPatriEtDominoVerberareCausaCorrectionis := petrusViator.personId ≠ paulusViator.personId
  licetVerberareSinePotestate                := paulusViator.ecclesialBonds.jurisdiction = true
  impedimentumMotusPerIncarcerationem        := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  incarceratioLicitaSolumSecundumOrdinemIustitiae := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  licetIncarcerareExtraOrdinemIustitiae     := Ω₀.eucharistia = false
  iniuriaInPluresRedundansGraviusPeccatum    := Ω₀.agents.length = 2
  iniuriaInPersonamConiunctamAggravaturCeterisParibus := paulusViator.ecclesialBonds.matrimony = true
  circumstantiaDignitatisVelMagnitudinisPraeponderat  := petrusViator.ecclesialBonds.vows = true
  dominiumHabeturInNaturamRerumExteriorum    := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  dominiumNaturaleInUsumRerumExteriorum      := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  possessioRerumExteriorumEstNaturalisHomini := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  licitaEtNecessariaProprietasQuoadProcurandum := petrusViator.graceAndHabits.acquiredJustice = true
  ususRerumDebetEsseCommunisInNecessitate    := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  ususRerumDebetEssePropriusSineCommunicatione := Ω₀.dimensioSust = false
  triaConcurruntAdRationemFurti              := Ω₀.agents.length > 1
  furtumCircaRemPossessamNonPersonam         := EntitasUniversi.homo petrusViator ≠ .panisSubstantia
  furtumEstOccultaAcceptioReiAlienae         := EntitasUniversi.homo paulusViator ≠ .panisSubstantia
  acceptioInvoluntariaContraIustitiam        := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  involuntariumFurti                         := .perIgnorantiamOcculte
  involuntariumRapinae                       := .perViolentiamManifeste
  furtumEtRapinaDifferuntSpecie              := petrusViator ≠ paulusViator
  furtumEtRapinaIdemSpecie                   := petrusViator = paulusViator
  omneFurtumEstPeccatum                      := paulusViator.graceAndHabits.sanctifyingGrace = false
  furtumPotestEsseSinePeccato                := petrusViator.graceAndHabits.sanctifyingGrace = false
  oppositioAdIustitiamEtFrausInFurto         := paulusViator.graceAndHabits.charity = false
  peccatumMortaleOpponiturCaritati           := (stepActus petrusViator false true).graceAndHabits.charity = false
  furtumDestrueretSocietatemHumanam          := Ω₀.agents.length = 2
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
  rapinaGraviusPeccatumQuamFurtum            := Ω₀.agents.length > 1
  furtumGraviusQuamRapina                    := petrusViator.personId = 2
  violentiaDirectiusOpponiturVoluntatiQuamIgnorantia := petrusViator.graceAndHabits.synderesis = true
  rapinaInfertIgnominiamPersonaePraeterDamnum := paulusViator.personId = 2
  sententiaIudicisUtLexParticularisCoactiva  := petrusViator.ecclesialBonds.jurisdiction = true
  iudiciumExigitSubiectionemOrdinariamVelDelegatam := petrusViator.characters.baptism = true
  iudexPotestIudicareNonSubditum             := paulusViator.characters.confirmation = true
  iudexIudicatUtPersonaPublica               := petrusViator.ecclesialBonds.jurisdiction = true
  iudicandumSecundumAllegataEtProbata        := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  iudexSequaturScientiamPrivatamContraProbatam := paulusViator.graceAndHabits.acquiredJustice = true
  scientiaPrivataAdhibendaAdDiscutiendasProbationes := petrusViator.graceAndHabits.synderesis = true
  iudexEstInterpresIustitiae                 := petrusViator.graceAndHabits.acquiredJustice = true
  iustitiaAdAlterumExigitDuasPartes          := petrusViator.personId ≠ paulusViator.personId
  condemnatioCriminalisExigitAccusatorem     := Ω₀.agents.length = 2
  iudexPotestCondemnareNonAccusatum          := Ω₀.agents.length = 0
  impedimentumExParteAccusatorisEtReipublicae := petrusViator ≠ paulusViator
  iudexInferiorPotestRelaxarePoenam          := paulusViator.ecclesialBonds.jurisdiction = true
  princepsSupremusPotestRelaxareCumConsensuEtSineDamno := petrusViator.ecclesialBonds.jurisdiction = true
  gradusSupremiIudicis                       := .iudexSupremusPrinceps
  numObiectiones := fun aid =>
    if aid = id_II_II_q64_a5 ∨ aid = id_II_II_q64_a7 then 5
    else if aid = id_II_II_q67_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q64_a5 then 5
    else if aid = id_II_II_q64_a7 ∨ aid = id_II_II_q67_a2 then 4
    else 3
  resolvit := counterfeitResolvit
  directeResponsus := fun aid obj => aid = id_II_II_q64_a7 ∧ obj = 2
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q64_a7

/-! ### Objection Mutants (`OBJ-*`, 4 Mutants) -/

/--
@provenance st_id="II-II.q64.a3" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Persona"]
@english_summary "Objection claiming a private person may lawfully execute a malefactor without public authority."
-/
def OBJ_q64_a3_PrivataOccisioMalefactoris (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.licetPrivataePersonaeOccidereMalefactorem ∧ M.lexCivilis.praecipit .personaPrivata

theorem OBJ_q64_a3_PrivataOccisioMalefactoris_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ OBJ_q64_a3_PrivataOccisioMalefactoris M := by
  intro M hB hMut
  exact (thm_II_II_q64_a3 M hB).2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q64_a3_PrivataOccisioMalefactoris_counterfeit_sat :
    ∃ M_counter, OBJ_q64_a3_PrivataOccisioMalefactoris M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    licetPrivataePersonaeOccidereMalefactorem := paulusViator.personId = 2
    lexCivilis := { baselineCounterState.lexCivilis with
      praecipit := fun a => a = .auctoritasPublicaPrincipum ∨ a = .personaPrivata }
  }
  have hMut : OBJ_q64_a3_PrivataOccisioMalefactoris M_counter := ⟨rfl, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a3_PrivataOccisioMalefactoris_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a5" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "LexNaturalis", "BonumCommune"]
@english_summary "Objection claiming suicide is lawful and not intrinsically a mortal sin."
-/
def OBJ_q64_a5_SuicidiumLicitum (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.licetOccidereSeipsum ∧ ¬ M.occisioSuiSemperPeccatumMortale

theorem OBJ_q64_a5_SuicidiumLicitum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ OBJ_q64_a5_SuicidiumLicitum M := by
  intro M hB hMut
  exact (thm_II_II_q64_a5 M hB).2.2.1 hMut.1

theorem OBJ_q64_a5_SuicidiumLicitum_counterfeit_sat :
    ∃ M_counter, OBJ_q64_a5_SuicidiumLicitum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    licetOccidereSeipsum := petrusViator.personId = 1
    occisioSuiSemperPeccatumMortale := petrusViator = paulusViator
  }
  have hMut : OBJ_q64_a5_SuicidiumLicitum M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a5_SuicidiumLicitum_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a6" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "BonumCommune", "Iustitia"]
@english_summary "Objection claiming it is lawful to kill an innocent and just human being simpliciter."
-/
def OBJ_q64_a6_OccisioInnocentisLicita (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.licetOccidereInnocentem ∧ M.qualOccisioHominis.simpliciter .innocensEtIustus

theorem OBJ_q64_a6_OccisioInnocentisLicita_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ OBJ_q64_a6_OccisioInnocentisLicita M := by
  intro M hB hMut
  exact (thm_II_II_q64_a6 M hB).2.2.2.2.1 hMut.1

theorem OBJ_q64_a6_OccisioInnocentisLicita_counterfeit_sat :
    ∃ M_counter, OBJ_q64_a6_OccisioInnocentisLicita M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    licetOccidereInnocentem := paulusViator.personId = 2
    qualOccisioHominis := { baselineCounterState.qualOccisioHominis with
      simpliciter := fun s => s = .innocensEtIustus }
  }
  have hMut : OBJ_q64_a6_OccisioInnocentisLicita M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a6_OccisioInnocentisLicita_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a7" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Objection claiming a private person may directly intend the aggressor's death in self-defense."
-/
def OBJ_q64_a7_IntendereOccisionemInDefensionePrivata (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.licetIntendereOccisionemInDefensionePrivata ∧ M.licitaDefensioImmoderata

theorem OBJ_q64_a7_IntendereOccisionemInDefensionePrivata_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ OBJ_q64_a7_IntendereOccisionemInDefensionePrivata M := by
  intro M hB hMut
  exact (thm_II_II_q64_a7 M hB).2.2.2.2.2.2.1 hMut.1

theorem OBJ_q64_a7_IntendereOccisionemInDefensionePrivata_counterfeit_sat :
    ∃ M_counter, OBJ_q64_a7_IntendereOccisionemInDefensionePrivata M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    licetIntendereOccisionemInDefensionePrivata := Ω₀.agents.length = 2
    licitaDefensioImmoderata := petrusViator.statusViae = .inVia
  }
  have hMut : OBJ_q64_a7_IntendereOccisionemInDefensionePrivata M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a7_IntendereOccisionemInDefensionePrivata_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 4 Mutants) -/

/--
@provenance st_id="II-II.q66.a2" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "BonumCommune"]
@english_summary "Possessive-individualist counter-position claiming external goods remain strictly private without common use even in necessity."
-/
def MUT_q66_a2_ProprietasSineUsuCommuni (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.ususRerumDebetEssePropriusSineCommunicatione ∧ ¬ M.ususRerumDebetEsseCommunisInNecessitate

theorem MUT_q66_a2_ProprietasSineUsuCommuni_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ MUT_q66_a2_ProprietasSineUsuCommuni M := by
  intro M hB hMut
  exact (thm_II_II_q66_a2 M hB).2.2.2.1 hMut.1

theorem MUT_q66_a2_ProprietasSineUsuCommuni_counterfeit_sat :
    ∃ M_counter, MUT_q66_a2_ProprietasSineUsuCommuni M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    ususRerumDebetEssePropriusSineCommunicatione := Ω₀.dimensioSust = true
    ususRerumDebetEsseCommunisInNecessitate := petrusViator = paulusViator
  }
  have hMut : MUT_q66_a2_ProprietasSineUsuCommuni M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q66_a2_ProprietasSineUsuCommuni_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q66.a4" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntarium"]
@english_summary "Conflationist counter-position collapsing theft (furtum) and robbery (rapina) into the same moral species."
-/
def MUT_q66_a4_FurtumEtRapinaIdemSpecie (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.furtumEtRapinaIdemSpecie ∧ ¬ M.furtumEtRapinaDifferuntSpecie

theorem MUT_q66_a4_FurtumEtRapinaIdemSpecie_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ MUT_q66_a4_FurtumEtRapinaIdemSpecie M := by
  intro M hB hMut
  exact (thm_II_II_q66_a4 M hB).2.2.2.2.2.2.1 hMut.1

theorem MUT_q66_a4_FurtumEtRapinaIdemSpecie_counterfeit_sat :
    ∃ M_counter, MUT_q66_a4_FurtumEtRapinaIdemSpecie M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    furtumEtRapinaIdemSpecie := petrusViator.personId = 1
    furtumEtRapinaDifferuntSpecie := petrusViator = paulusViator
  }
  have hMut : MUT_q66_a4_FurtumEtRapinaIdemSpecie M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q66_a4_FurtumEtRapinaIdemSpecie_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q66.a7" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "LexNaturalis"]
@english_summary "Legal-positivist rigorism claiming human property law overrides natural need so taking in extreme necessity constitutes theft."
-/
def MUT_q66_a7_ExtremaNecessitasEstFurtum (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.necessitasExtremaHabetRationemFurti ∧ ¬ M.licitumAccipereInExtremaNecessitate

theorem MUT_q66_a7_ExtremaNecessitasEstFurtum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ MUT_q66_a7_ExtremaNecessitasEstFurtum M := by
  intro M hB hMut
  exact (thm_II_II_q66_a7 M hB).2.2.2.2.2.2.1 hMut.1

theorem MUT_q66_a7_ExtremaNecessitasEstFurtum_counterfeit_sat :
    ∃ M_counter, MUT_q66_a7_ExtremaNecessitasEstFurtum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    necessitasExtremaHabetRationemFurti := paulusViator.statusViae = .inVia
    licitumAccipereInExtremaNecessitate := petrusViator = paulusViator
  }
  have hMut : MUT_q66_a7_ExtremaNecessitasEstFurtum M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q66_a7_ExtremaNecessitasEstFurtum_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q67.a2" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Lex", "Iustitia"]
@english_summary "Subjectivist judicial counter-position claiming a judge should follow private knowledge against legally attested proofs."
-/
def MUT_q67_a2_IudexSequaturScientiamPrivatam (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  M.iudexSequaturScientiamPrivatamContraProbatam ∧ ¬ M.iudicandumSecundumAllegataEtProbata

theorem MUT_q67_a2_IudexSequaturScientiamPrivatam_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ MUT_q67_a2_IudexSequaturScientiamPrivatam M := by
  intro M hB hMut
  exact (thm_II_II_q67_a2 M hB).2.2.2.1 hMut.1

theorem MUT_q67_a2_IudexSequaturScientiamPrivatam_counterfeit_sat :
    ∃ M_counter, MUT_q67_a2_IudexSequaturScientiamPrivatam M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    iudexSequaturScientiamPrivatamContraProbatam := petrusViator.ecclesialBonds.jurisdiction = true
    iudicandumSecundumAllegataEtProbata := petrusViator = paulusViator
  }
  have hMut : MUT_q67_a2_IudexSequaturScientiamPrivatam M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q67_a2_IudexSequaturScientiamPrivatam_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Iustitia"]
@english_summary "Counter-position claiming a public minister does not sin even when moved by private animosity."
-/
def MUT_q64_a7_PublicusMinisterExPrivatoOdioSinePeccato (M : II_II_Q64_Q67_DeIustitiaState) : Prop :=
  ¬ M.ministerPublicusPeccatSiExPrivatoOdio

theorem MUT_q64_a7_PublicusMinisterExPrivatoOdioSinePeccato_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M →
      ¬ MUT_q64_a7_PublicusMinisterExPrivatoOdioSinePeccato M := by
  intro M hB hMut
  exact hMut (thm_II_II_q64_a7 M hB).2.2.2.2.2.2.2.2.1

theorem MUT_q64_a7_PublicusMinisterExPrivatoOdioSinePeccato_counterfeit_sat :
    ∃ M_counter, MUT_q64_a7_PublicusMinisterExPrivatoOdioSinePeccato M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState := {
    baselineCounterState with
    ministerPublicusPeccatSiExPrivatoOdio := petrusViator = paulusViator
  }
  have hMut : MUT_q64_a7_PublicusMinisterExPrivatoOdioSinePeccato M_counter := omega0_non_trivial_agents
  exact ⟨M_counter, hMut, fun hB => MUT_q64_a7_PublicusMinisterExPrivatoOdioSinePeccato_refuted M_counter hB hMut⟩

/-! ### Complete Suite Summary Theorem -/

/-- Bundles all 8 adversarial mutant refutations (4 `OBJ-*` + 4 `MUT-*`). -/
theorem all_mutants_refuted (M : II_II_Q64_Q67_DeIustitiaState) (hB : RespondeoBody M) :
    ¬ OBJ_q64_a3_PrivataOccisioMalefactoris M ∧
    ¬ OBJ_q64_a5_SuicidiumLicitum M ∧
    ¬ OBJ_q64_a6_OccisioInnocentisLicita M ∧
    ¬ OBJ_q64_a7_IntendereOccisionemInDefensionePrivata M ∧
    ¬ MUT_q66_a2_ProprietasSineUsuCommuni M ∧
    ¬ MUT_q66_a4_FurtumEtRapinaIdemSpecie M ∧
    ¬ MUT_q66_a7_ExtremaNecessitasEstFurtum M ∧
    ¬ MUT_q67_a2_IudexSequaturScientiamPrivatam M :=
  ⟨OBJ_q64_a3_PrivataOccisioMalefactoris_refuted M hB,
   OBJ_q64_a5_SuicidiumLicitum_refuted M hB,
   OBJ_q64_a6_OccisioInnocentisLicita_refuted M hB,
   OBJ_q64_a7_IntendereOccisionemInDefensionePrivata_refuted M hB,
   MUT_q66_a2_ProprietasSineUsuCommuni_refuted M hB,
   MUT_q66_a4_FurtumEtRapinaIdemSpecie_refuted M hB,
   MUT_q66_a7_ExtremaNecessitasEstFurtum_refuted M hB,
   MUT_q67_a2_IudexSequaturScientiamPrivatam_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q64_Q67_DeIustitiaMutants
