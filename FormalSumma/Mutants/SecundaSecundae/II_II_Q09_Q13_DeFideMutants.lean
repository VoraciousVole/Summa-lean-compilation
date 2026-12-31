import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q09_Q13_DeFide

/-!
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Vitium", "Voluntarium", "IusNaturale", "IusPaternum", "PeccatumMortale", "Gratia", "StatusViae"]
@english_summary "Adversarial mutant verification suite for cluster II_II_Q09_Q13_DeFide (ST II-II, qq. 9-13). Defines 6 distinct objection and historical counter-position mutants without importing the Model file, proving both refutation under RespondeoBody and counterfeit satisfiability for every mutant."
-/

namespace FormalSumma.Mutants.II_II_Q09_Q13_DeFideMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide
open FormalSumma.Adjudicated.II_II_Q09_Q13_DeFide

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

private def embedCounterObiectum : ObiectumScientiae → EntitasUniversi
  | .resDivinaeEtAeternae => .deusActusPurus
  | .resCreataeEtHumanae  => .homo petrusViator

private def counterfeitOntologia : OntologiaPrima ObiectumScientiae where
  gradus x := omega0Ontologia.gradus (embedCounterObiectum x)
  esseIdemCumEssentia x := omega0Ontologia.esseIdemCumEssentia (embedCounterObiectum x)
  habetPotentiamPass x := omega0Ontologia.habetPotentiamPass (embedCounterObiectum x)
  materiaPrima x := omega0Ontologia.materiaPrima (embedCounterObiectum x)
  formaSubstantialis x := omega0Ontologia.formaSubstantialis (embedCounterObiectum x)
  aptitudoAdSubiectum x := omega0Ontologia.aptitudoAdSubiectum (embedCounterObiectum x)
  inhaerentiaActualis x := omega0Ontologia.inhaerentiaActualis (embedCounterObiectum x)
  actusPurus_simplicitas x hx := omega0Ontologia.actusPurus_simplicitas (embedCounterObiectum x) hx
  accidens_aptitudo x hx := omega0Ontologia.accidens_aptitudo (embedCounterObiectum x) hx
  inhaerens_actualis x hx := omega0Ontologia.inhaerens_actualis (embedCounterObiectum x) hx
  species_sine_subiecto x hx := omega0Ontologia.species_sine_subiecto (embedCounterObiectum x) hx

/-- Self-contained `Ω₀`-grounded baseline state (no Model import) for counterfeit mutant construction. -/
private def baseCounterState : II_II_Q09_Q13_DeFideState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  lexEcclesiastica := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := 1 < Ω₀.agents.length
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := paulusViator ∈ Ω₀.agents
    praecipit := fun l => l = .blasphemia
  }
  relatioIurisPaterni := {
    ipsaResIusta := fun s => s = .iusNaturale ∨ s = .iusPaternum
    ratioIuris := fun l s => l.adBonumCommune ∧ (s = .iusNaturale ∨ s = .iusPaternum)
    species := fun s => s
    estAlteritas := fun s => s = .iusNaturale ∨ s = .iusPaternum
  }
  distSpeculativaEtPract := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  ontologiaDivina := counterfeitOntologia
  disputatioEdge := fun aid res obj mode =>
    (aid = ⟨"II-II.q9.a1"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q9.a3"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a5"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a8"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise) ∨ (res = .res4 ∧ obj = .obj4 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a10"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ (obj = .obj1 ∨ obj = .obj2 ∨ obj = .obj3) ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q10.a12"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise) ∨ (res = .res4 ∧ obj = .obj4 ∧ mode = .refutedPremise) ∨ (res = .res5 ∧ obj = .obj5 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q13.a2"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q13.a3"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    ((aid = ⟨"II-II.q9.a2"⟩ ∨ aid = ⟨"II-II.q9.a4"⟩ ∨ aid = ⟨"II-II.q10.a1"⟩ ∨ aid = ⟨"II-II.q10.a2"⟩ ∨ aid = ⟨"II-II.q10.a3"⟩ ∨ aid = ⟨"II-II.q10.a4"⟩ ∨ aid = ⟨"II-II.q10.a7"⟩ ∨ aid = ⟨"II-II.q10.a9"⟩ ∨ aid = ⟨"II-II.q11.a1"⟩ ∨ aid = ⟨"II-II.q11.a2"⟩ ∨ aid = ⟨"II-II.q11.a3"⟩ ∨ aid = ⟨"II-II.q11.a4"⟩ ∨ aid = ⟨"II-II.q12.a1"⟩ ∨ aid = ⟨"II-II.q12.a2"⟩ ∨ aid = ⟨"II-II.q13.a1"⟩ ∨ aid = ⟨"II-II.q13.a4"⟩) ∧
      ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise)))
  directeRespondeo := fun aid obj =>
    (aid = ⟨"II-II.q9.a3"⟩ ∧ obj = .obj2) ∨
    ((aid = ⟨"II-II.q10.a6"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩) ∧ (obj = .obj1 ∨ obj = .obj2 ∨ obj = .obj3))
  numObiectiones := fun aid =>
    if aid = ⟨"II-II.q10.a8"⟩ then 4
    else if aid = ⟨"II-II.q10.a12"⟩ then 5
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = ⟨"II-II.q9.a3"⟩ then 2
    else if aid = ⟨"II-II.q10.a6"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩ then 0
    else if aid = ⟨"II-II.q10.a8"⟩ then 4
    else if aid = ⟨"II-II.q10.a12"⟩ then 5
    else 3
  estArticulusNonBijectivus := fun aid =>
    aid = ⟨"II-II.q9.a3"⟩ ∨ aid = ⟨"II-II.q10.a6"⟩ ∨
    aid = ⟨"II-II.q10.a10"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩
  scientiaEstDonumSpiritusSancti := omega0Pos
  scientiaDonumSimplexParticipatioIntuitusDivini := omega0Pos
  scientiaDistinguendaAGratiaGratisData := {
    simpliciter := fun x => x = .resCreataeEtHumanae
    secundumQuid := fun r x => r = ratio_GratiaGratisData ∧ x = .resCreataeEtHumanae
  }
  donaOrdinanturAdVirtutesTheologicas := omega0Pos
  scientiaDonumCircaResCreatasFormaliter := omega0Pos
  sapientiaCircaResDivinasPerCausamAltissimam := omega0Pos
  obiectumFormaleScientiaePraevaletMateriali := omega0Pos
  scientiaEstDeDivinis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x => r = ratio_MaterialiterPerCreaturas ∧ x = .resDivinaeEtAeternae
  }
  scientiaDonumPrincipaliterSpeculativa := omega0Pos
  scientiaDonumSecundarioPractica := omega0Pos
  scientiaDonumTantumPractica := omega0Neg
  scientiaDonumPerGratiamNonErratInIustitia := omega0Pos
  tertiaBeatitudoLuctusRespondetScientiae := omega0Pos
  luctusMeritumConsolatioPraemium := omega0Pos
  beatitudoLuctusSecundumSpeculationemTantum := omega0Neg
  infidelitasPerOppositionemEstPeccatum := omega0Pos
  infidelitasPuraNegatioEstPeccatum := omega0Neg
  infidelitasPuraNegatioHabetRationemPoenae := omega0Pos
  infidelitasExSuperbiaContraNaturamMentis := omega0Pos
  infidelitasInIntellectuUtSubiectoProximo := omega0Pos
  infidelitasInVoluntateUtPrimoMovente := omega0Pos
  infidelitasInVoluntateUtSubiectoProximo := omega0Neg
  infidelitasGravissimaInterMoraliaExGenere := omega0Pos
  infidelitasGravissimaOmniCircumstantia := omega0Neg
  fidelisPeccansInAliisGraviusPeccatCeterisParibus := omega0Pos
  omnisActioInfidelisEstPeccatum := omega0Neg
  infidelisSineGratiaNonMeretur := omega0Pos
  infidelisPotestBonaConnaturaliaExRatione := omega0Pos
  actioExInfidelitateEstPeccatum := omega0Pos
  speciesInfidelitatisPerHabitudinemAdFidem := fun _ => omega0Pos
  erroresMaterialesInfidelitatisInfiniti := omega0Pos
  obiectumFormaleSpeciesExSententiaFalsa := omega0Pos
  infidelitasPaganorumGravissimaSimpliciter := omega0Neg
  infidelitasHaereticorumGravissimaSimpliciter := omega0Pos
  qualGravitasInfidelitatis := {
    simpliciter := fun s => s = .haeretici
    secundumQuid := fun r s => r = .exParteMultitudinisErrorum ∧ s = .paganiSiveGentiles
  }
  disputatioDeFideExDubitationeEstPeccatum := omega0Pos
  disputatioPublicaLicitProCondicione := fun c =>
    match c with
    | .instructiEtFirmi => omega0Pos
    | .simplicesMolestati => omega0Pos
    | .simplicesNonMolestati => omega0Neg
  disputatioPublicaSemperProhibita := omega0Neg
  nonAcceptantesFidemNonCogendiAdCredendum := omega0Pos
  infidelesQuiNonSusceperuntCogendiAdCredendum := omega0Neg
  nonAcceptantesCoercendiNeImpediantFidem := omega0Pos
  haereticiEtApostataeCompellendiUtImpleantVotum := omega0Pos
  ecclesiaNonExcommunicatQuiNonSusceperuntFidem := omega0Pos
  ecclesiaExcommunicatHaereticosEtApostatas := omega0Pos
  communicatioFideliumProFirmitateDistinguenda := omega0Pos
  omnisCommunicatioCumInfidelibusIllicita := omega0Neg
  novumDominiumInfideliumProhibendum := omega0Pos
  iusDivinumGratiaeNonTollitIusHumanum := omega0Pos
  iusDivinumTollitPerSeIusHumanum := omega0Neg
  ecclesiaPotestTollereDominiumSubiectorum := omega0Pos
  regimenHumanumImitaturDivinumInTolerando := omega0Pos
  ritusIudaeorumTolerandiPropterTestimonium := omega0Pos
  ritusAliorumTolerandiTantumAdVitandumMaiusMalum := omega0Pos
  ritusInfideliumNulloModoTolerandi := omega0Neg
  pueriInfideliumInvitisParentibusBaptizandi := omega0Neg
  consuetudoEcclesiaeEtIusNaturaleProhibent := omega0Pos
  postUsumRationisFiliusSuiIurisConsentit := omega0Pos
  haeresisEstSpeciesInfidelitatis := omega0Pos
  haeresisElectioDogmatisProprioArbitrio := omega0Pos
  haeresisExProximoFineAdhaesioFalsaeSententiae := omega0Pos
  haeresisEstSpeciesInfidelitatisPagani := omega0Neg
  haeresisProprieCircaEaQuaeSuntFidei := omega0Pos
  haeresisCircaGeometriamVelExtraFidem := omega0Neg
  haeresisRequiritPertinaciamContraEcclesiam := omega0Pos
  haereticiPostAdmonitionemExcommunicandiEtTradendi := omega0Pos
  ecclesiaSineAdmonitioneStatimCondemnat := omega0Neg
  ecclesiaSemperAdmittitRedeuntesAdPaenitentiam := omega0Pos
  relapsiNonSeruanturAPoenaMortis := omega0Pos
  relapsiEtiamAPaenitentiaExcluduntur := omega0Neg
  apostasiaPerfidiaeEstRecessusAFide := omega0Pos
  apostasiaPerfidiaeCircumstantiaAggravans := omega0Pos
  apostasiaEstQuartaSpeciesDistincta := omega0Neg
  apostasiaInoboedientiaeTollitFidemPerSe := omega0Neg
  dominiumExIureGentiumNonTolliturPerSe := omega0Pos
  sententiaExcommunicationisAbsolvitSubditos := omega0Pos
  ecclesiaIudicatNonAcceptantesAdPoenamDominii := omega0Neg
  subditiSemperOboediuntPrincipiExcommunicato := omega0Neg
  blasphemiaDerogatDivinaeBonitati := omega0Pos
  blasphemiaOrisOpponiturConfessioniFidei := omega0Pos
  blasphemiaInSanctosNonRedundatInDeum := omega0Neg
  blasphemiaExGenereEstPeccatumMortale := omega0Pos
  blasphemiaExSubreptioneSineAdvertentiaVenialis := omega0Pos
  blasphemiaCumAdvertentiaExcusaturAMortali := omega0Neg
  blasphemiaGravissimaSimpliciterQuoadObiectum := omega0Pos
  homicidiumGraviusQuoadEffectumNocendi := omega0Pos
  blasphemiaPeiorQuamPeriurium := omega0Pos
  qualGravitasBlasphemiae := {
    simpliciter := fun l => l = .blasphemia
    secundumQuid := fun r l => r = .secundumEffectumNocendi ∧ l = .homicidium
  }
  damnatiBlasphemantCordeEtPostResurrectionemOre := omega0Pos
  blasphemiaDamnatorumEstDemeritoria := omega0Neg
  blasphemiaDamnatorumPertinetAdPoenam := omega0Pos

/-! ## Mutant 1: `OBJ_q9_a2_scientia_de_divinis_simpliciter` -/

/--
Objection mutant (`II-II.q9.a2` objs. 1–3): collapses the gift of knowledge into wisdom by
claiming the gift of knowledge is *simpliciter* about divine and eternal things rather than
formally specified by created things.
-/
def OBJ_q9_a2_scientia_de_divinis_simpliciter (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.scientiaEstDeDivinis.simpliciter .resDivinaeEtAeternae

theorem OBJ_q9_a2_scientia_de_divinis_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q9_a2_scientia_de_divinis_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q9_a2 M hB).2.2.2.1 hMut

theorem OBJ_q9_a2_scientia_de_divinis_simpliciter_counterfeit_sat :
    ∃ M_counter,
      OBJ_q9_a2_scientia_de_divinis_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            scientiaEstDeDivinis :=
              { baseCounterState.scientiaEstDeDivinis with
                simpliciter := fun x => x = .resDivinaeEtAeternae } },
          rfl, ?_⟩
  intro hB
  exact OBJ_q9_a2_scientia_de_divinis_simpliciter_refuted _ hB rfl

/-! ## Mutant 2: `MUT_q10_a1_pura_negatio_peccatum` -/

/--
Counter-position mutant (`II-II.q10.a1`): treats unbelief as pure negation (*pura negatio*) in
those who have never heard the faith as a formal sin rather than a condition bearing the
character of punishment (*poena*).
-/
def MUT_q10_a1_pura_negatio_peccatum (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.infidelitasPuraNegatioEstPeccatum

theorem MUT_q10_a1_pura_negatio_peccatum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q10_a1_pura_negatio_peccatum M := by
  intro M hB hMut
  exact (thm_II_II_q10_a1 M hB).2.1 hMut

theorem MUT_q10_a1_pura_negatio_peccatum_counterfeit_sat :
    ∃ M_counter,
      MUT_q10_a1_pura_negatio_peccatum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with infidelitasPuraNegatioEstPeccatum := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact MUT_q10_a1_pura_negatio_peccatum_refuted _ hB rfl

/-! ## Mutant 3: `MUT_q10_a8_coactio_infidelium` -/

/--
Historical coercionist mutant (`II-II.q10.a8`): asserts that unbelievers who have never
received the faith (pagans and Jews) should be compelled to believe.
-/
def MUT_q10_a8_coactio_infidelium (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.infidelesQuiNonSusceperuntCogendiAdCredendum

theorem MUT_q10_a8_coactio_infidelium_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q10_a8_coactio_infidelium M := by
  intro M hB hMut
  exact (thm_II_II_q10_a8 M hB).2.1 hMut

theorem MUT_q10_a8_coactio_infidelium_counterfeit_sat :
    ∃ M_counter,
      MUT_q10_a8_coactio_infidelium M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with infidelesQuiNonSusceperuntCogendiAdCredendum := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact MUT_q10_a8_coactio_infidelium_refuted _ hB rfl

/-! ## Mutant 4: `MUT_q10_a12_baptismus_invitis_parentibus` -/

/--
Historical Scotist counter-position mutant (`II-II.q10.a12`): overrides `ius paternum` and
universal Church custom by permitting forced baptism of unbelievers' children against their
parents' will before `usus rationis`.
-/
def MUT_q10_a12_baptismus_invitis_parentibus (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.pueriInfideliumInvitisParentibusBaptizandi

theorem MUT_q10_a12_baptismus_invitis_parentibus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q10_a12_baptismus_invitis_parentibus M := by
  intro M hB hMut
  exact (thm_II_II_q10_a12 M hB).2.1 hMut

theorem MUT_q10_a12_baptismus_invitis_parentibus_counterfeit_sat :
    ∃ M_counter,
      MUT_q10_a12_baptismus_invitis_parentibus M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with pueriInfideliumInvitisParentibusBaptizandi := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact MUT_q10_a12_baptismus_invitis_parentibus_refuted _ hB rfl

/-! ## Mutant 5: `OBJ_q11_a4_relapsi_a_paenitentia_exclusi` -/

/--
Rigorist objection mutant (`II-II.q11.a4` objs. 1–3): excludes relapsed heretics even from
sacramental Penance upon repentance.
-/
def OBJ_q11_a4_relapsi_a_paenitentia_exclusi (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.relapsiEtiamAPaenitentiaExcluduntur

theorem OBJ_q11_a4_relapsi_a_paenitentia_exclusi_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q11_a4_relapsi_a_paenitentia_exclusi M := by
  intro M hB hMut
  exact (thm_II_II_q11_a4 M hB).2.2.2.1 hMut

theorem OBJ_q11_a4_relapsi_a_paenitentia_exclusi_counterfeit_sat :
    ∃ M_counter,
      OBJ_q11_a4_relapsi_a_paenitentia_exclusi M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with relapsiEtiamAPaenitentiaExcluduntur := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact OBJ_q11_a4_relapsi_a_paenitentia_exclusi_refuted _ hB rfl

/-! ## Mutant 6: `MUT_q13_a3_homicidium_gravius_simpliciter` -/

/--
External-harm counter-position mutant (`II-II.q13.a3` obj. 1): treats murder as graver than
blasphemy *simpliciter* rather than only *secundum quid* in external harm (`secundumEffectumNocendi`).
-/
def MUT_q13_a3_homicidium_gravius_simpliciter (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.qualGravitasBlasphemiae.simpliciter .homicidium

theorem MUT_q13_a3_homicidium_gravius_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q13_a3_homicidium_gravius_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q13_a3 M hB).2.2.2.2.1 hMut

theorem MUT_q13_a3_homicidium_gravius_simpliciter_counterfeit_sat :
    ∃ M_counter,
      MUT_q13_a3_homicidium_gravius_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            qualGravitasBlasphemiae :=
              { baseCounterState.qualGravitasBlasphemiae with simpliciter := fun l => l = .homicidium } },
          rfl, ?_⟩
  intro hB
  exact MUT_q13_a3_homicidium_gravius_simpliciter_refuted _ hB rfl

end FormalSumma.Mutants.II_II_Q09_Q13_DeFideMutants
