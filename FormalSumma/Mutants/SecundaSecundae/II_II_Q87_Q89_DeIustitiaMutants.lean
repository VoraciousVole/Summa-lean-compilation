import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q87_Q89_DeIustitia

/-!
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "Determinatio", "Voluntarium", "Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Adversarial mutant suite for ST II-II qq. 87-89 (De decimis, de voto, de iuramento), independently refuting 6 objection and historical counter-position mutants against RespondeoBody and proving counterfeit satisfiability for each."
-/
namespace FormalSumma.Mutants.II_II_Q87_Q89_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia
open FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

/-- Self-contained `Ω₀`-grounded baseline state (no Model import) for counterfeit mutant construction. -/
private def baseCounterState : II_II_Q87_Q89_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  lexEcclesiasticaDecimarum := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := 1 < Ω₀.agents.length
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := paulusViator ∈ Ω₀.agents
    praecipit := fun g =>
      g = .fructusTerraeEtAnimalium ∨ g = .lucrumIndustriaeLicitae
  }
  qualPraeceptumDecimae := {
    simpliciter := fun r => r = ratio_DebitumSustentationisMinistrorum
    secundumQuid := fun d r =>
      d = .determinatio ∧ r = ratio_QuotaDecimaeDeterminata
  }
  qualVotumExpediens := {
    simpliciter := fun r => r = ratio_VotumUtPromissioDeo
    secundumQuid := fun c r =>
      c = .perAccidens ∧ r = ratio_VotumIndiscretumSecundumQuid
  }
  qualIuramentumPerCreaturas := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun c r =>
      c = .perAccidens ∧ r = ratio_IuramentumPerCreaturas
  }
  distVotumEtIuramentum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  sustentatioMinistrorumEstDebitumIustitiae := omega0Pos
  determinatioDecimaeExInstitutioneEcclesiae := omega0Pos
  decimaQuotaEstLexNaturalisSimpliciter := omega0Neg
  derivatioQuotaeDecimae := .determinatio
  tenenturAdDecimasExNecessitatePraecepti := omega0Pos
  decimaeDebenturDeFructibusTerraeEtIndustriaLicita := omega0Pos
  decimaeDebenturDeOmnibusSineExceptione := omega0Neg
  resIniusteAcquisitaeMateriaDecimaePropria := omega0Neg
  bonaSpiritualiaSubiectaDecimis := omega0Neg
  iusAccipiendiDecimasCompetitClericis := omega0Pos
  laiciHabentIusAccipiendiDecimasPerSe := omega0Neg
  decimaeDebenturPropterMinisteriumSacrum := omega0Pos
  causaDandiNonEstCausaAccipiendi := omega0Pos
  clericiExemptiADecimisDeBonisClericalibus := omega0Pos
  clericiTenenturADecimisDePatrimonioProprio := omega0Pos
  clericiAbsolutiAbOmniSolutioneDecimarum := omega0Neg
  votumConsistitInSoloPropositoVoluntatis := omega0Neg
  votumEstPromissioDeoFacta := omega0Pos
  votumRequiritDeliberationemPropositumEtPromissionem := omega0Pos
  genusActusVoti := .actusHumanus
  votumSemperDeMelioriBono := omega0Pos
  votumDeMaloVelIndifferentiValidum := omega0Neg
  votumDeNecessarioAdditBonitatemReligionis := omega0Pos
  omneVotumValidumObligat := omega0Pos
  fractioVotiEstInfidelitasErgaDeum := omega0Pos
  obligatioVotiEstNecessitasExSuppositione := omega0Pos
  obligatioVotiEstNecessitasAbsolute := omega0Neg
  expeditVovereSimpliciter := omega0Pos
  votumConfirmatVoluntatemInBono := omega0Pos
  votumIndiscretumPericulosumSecundumQuid := omega0Pos
  vovereEstSemperIllicitum := omega0Neg
  votumEstActusReligionisSiveLatriae := omega0Pos
  votumImperatActusAliarumVirtutum := omega0Pos
  votumEstActusSoliusIustitiaeCommutativae := omega0Neg
  facereExVotoMagisMeritoriumQuamSineVoto := omega0Pos
  votumOffertDeoRadicemEtFructum := omega0Pos
  facereSineVotoSemperMeliusQuamExVoto := omega0Neg
  votumSolemnizaturPerSacrumOrdinem := omega0Pos
  votumSolemnizaturPerProfessionemCertaeRegulae := omega0Pos
  solemnitasVotiRequiritConsecrationemSpiritualem := omega0Pos
  votumPrivatumHabetSolemnitatemConsecrationis := omega0Neg
  subiectiPotestatiAlteriusImpediunturInRebusSubiectis := omega0Pos
  subiectusPotestVovereAbsqueConsensuContraIusSuperioris := omega0Neg
  subiectusPotestVovereExtraPotestatemSuperioris := omega0Pos
  speciesIurisSubiectionisDomesticae := .iusPaternum
  pueriAnteDiscretionemNonObliganturPerpetuoSinePatre := omega0Pos
  pueriPostAetatemDiscretionisPossuntVovereReligionem := omega0Pos
  pueriAntePubertatemSolemniterProfessiObliganturIrrevocabiliter := omega0Neg
  votumEstDispensabileVelCommutabile := omega0Pos
  dispensatioVotiEstEpikeiaCircaParticularia := omega0Pos
  nullumVotumUmquamDispensabile := omega0Neg
  inSolemniVotoContinentiaePotestDispensari := omega0Neg
  votumSolemneContinentiaeEstResConsecrataDeo := omega0Pos
  votumSimplexContinentiaePotestExCausaDispensari := omega0Pos
  requiriturAuctoritasPraelatiInDispensationeVoti := omega0Pos
  homoPotestSeipsumDispensareAVotoPropriaAuctoritate := omega0Neg
  praelatusAgitViceDeiInDispensatione := omega0Pos
  iurareEstDeumTestemInvocare := omega0Pos
  testimoniumHumanumSemperSufficitSineDeo := omega0Neg
  divinaVeritasInfallibilisEstFundamentumIuramenti := omega0Pos
  iurareEstLicitumSecundumSe := omega0Pos
  omneIuramentumEstPeccatum := omega0Neg
  iuramentumFalsumVelIrreverensEstPeccatum := omega0Pos
  tresComitesIuramentiConvenientes := omega0Pos
  veritasIudiciumIustitiaNecessariaInIuramento := omega0Pos
  iuramentumSineIustitiaEtVeritateEstLicitum := omega0Neg
  iuramentumEstActusReligionisSiveLatriae := omega0Pos
  iuramentumExhibetReverentiamDivinaeVeritati := omega0Pos
  iuramentumNonPertinetAdReligionem := omega0Neg
  iuramentumEstRemediumDefectusIncredulitatis := omega0Pos
  iuramentumEstAppetendumEtFrequentandumPerSe := omega0Neg
  frequentiaIuramentiDucitAdIrreverentiamEtPeriurium := omega0Pos
  licitumIurarePerCreaturamSimpliciter := omega0Neg
  licitumIurarePerCreaturamSecundumQuidUtRelucetDeus := omega0Pos
  iurarePerCreaturamUtDeumEstIdolatria := omega0Pos
  iuramentumPromissoriumObligatPerSe := omega0Pos
  iuramentumDeIllicitoVelImpossibiliObligat := omega0Neg
  iuramentumLicitaeEtPossibilisReiEstVinculumObligationis := omega0Pos
  obligatioVotiMaiorSimpliciterExParteRei := omega0Pos
  obligatioIuramentiMaiorExParteTestisInvocati := omega0Pos
  iuramentumObligatSimpliciterPlusQuamVotum := omega0Neg
  votumEtIuramentumDifferuntRationeSubReligionis := omega0Pos
  inIuramentoPromissorioPotestDispensariExCausa := omega0Pos
  inIuramentoAssertorioDePraeteritoPotestDispensari := omega0Neg
  dispensatioIuramentiExigitCausamIustam := omega0Pos
  iuramentumEvacuaturPerConditionemPersonaeVelTemporis := omega0Pos
  invocatioDeiInSeLicitaOmniTemporeEtPersonae := omega0Pos
  conditioPersonaeVelTemporisNumquamImpeditIuramentum := omega0Neg
  numObiectiones := fun aid =>
    if aid = id_II_II_q87_a1 then 5
    else if aid = id_II_II_q87_a2 ∨ aid = id_II_II_q87_a4 ∨
            aid = id_II_II_q88_a8 ∨ aid = id_II_II_q88_a11 ∨
            aid = id_II_II_q89_a7 ∨ aid = id_II_II_q89_a10 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q88_a11 then 2 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q87_a1 then 4
    else if aid = id_II_II_q89_a6 then 2
    else if aid = id_II_II_q87_a2 ∨ aid = id_II_II_q87_a4 ∨
            aid = id_II_II_q88_a8 ∨ aid = id_II_II_q88_a11 ∨
            aid = id_II_II_q89_a7 ∨ aid = id_II_II_q89_a10 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q87_a1 ∧
      ((res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q87_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q87_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q87_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q88_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a4 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q88_a5 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a6 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a7 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a8 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a9 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a10 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q88_a11 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q88_a12 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q89_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a5 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a6 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q89_a7 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a8 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q89_a9 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q89_a10 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise)
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q87_a1 ∧ obj = 1) ∨
    (aid = id_II_II_q89_a6 ∧ obj = 2)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q87_a1 ∨ aid = id_II_II_q89_a6

/--
`OBJ_q87_a1_decimaEstLexNaturalisSimpliciter` (`ST II-II, q. 87, a. 1, obj. 1`):
Objection claiming the fixed tenth quota of tithes belongs to natural law *simpliciter* rather
than positive ecclesiastical *determinatio*.
-/
def OBJ_q87_a1_decimaEstLexNaturalisSimpliciter (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.decimaQuotaEstLexNaturalisSimpliciter

theorem OBJ_q87_a1_decimaEstLexNaturalisSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q87_a1_decimaEstLexNaturalisSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q87_a1 M hB).2.2.2.2.1 hMut

theorem OBJ_q87_a1_decimaEstLexNaturalisSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q87_a1_decimaEstLexNaturalisSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with decimaQuotaEstLexNaturalisSimpliciter := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact OBJ_q87_a1_decimaEstLexNaturalisSimpliciter_refuted _ hB rfl

/--
`MUT_q87_a1_quotaConclusioExPrincipiis` (`ST II-II, q. 87, a. 1` counter-position):
Counter-position deriving the tenth quota as a deductive *conclusio ex principiis* of natural law
rather than positive *determinatio*.
-/
def MUT_q87_a1_quotaConclusioExPrincipiis (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.derivatioQuotaeDecimae = .conclusioExPrincipiis

theorem MUT_q87_a1_quotaConclusioExPrincipiis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ MUT_q87_a1_quotaConclusioExPrincipiis M := by
  intro M hB hMut
  exact (thm_II_II_q87_a1 M hB).2.2.2.2.2.2.1 hMut

theorem MUT_q87_a1_quotaConclusioExPrincipiis_counterfeit_sat :
    ∃ M_counter, MUT_q87_a1_quotaConclusioExPrincipiis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with derivatioQuotaeDecimae := .conclusioExPrincipiis }, rfl, ?_⟩
  intro hB
  exact MUT_q87_a1_quotaConclusioExPrincipiis_refuted _ hB rfl

/--
`OBJ_q88_a1_votumSolumPropositum` (`ST II-II, q. 88, a. 1, obj. 1-2`):
Objection reducing a vow to a bare interior purpose of the will (*solum propositum voluntatis*)
without a deliberate promise made to God.
-/
def OBJ_q88_a1_votumSolumPropositum (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.votumConsistitInSoloPropositoVoluntatis

theorem OBJ_q88_a1_votumSolumPropositum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q88_a1_votumSolumPropositum M := by
  intro M hB hMut
  exact (thm_II_II_q88_a1 M hB).2.1 hMut

theorem OBJ_q88_a1_votumSolumPropositum_counterfeit_sat :
    ∃ M_counter, OBJ_q88_a1_votumSolumPropositum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with votumConsistitInSoloPropositoVoluntatis := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact OBJ_q88_a1_votumSolumPropositum_refuted _ hB rfl

/--
`MUT_q88_a11_dispensatioVotiSolemniContinentiae` (`ST II-II, q. 88, a. 11` historical counter-position):
Counter-position asserting that human authority can dispense from a solemn vow of continence.
-/
def MUT_q88_a11_dispensatioVotiSolemniContinentiae (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.inSolemniVotoContinentiaePotestDispensari

theorem MUT_q88_a11_dispensatioVotiSolemniContinentiae_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ MUT_q88_a11_dispensatioVotiSolemniContinentiae M := by
  intro M hB hMut
  exact (thm_II_II_q88_a11 M hB).2.1 hMut

theorem MUT_q88_a11_dispensatioVotiSolemniContinentiae_counterfeit_sat :
    ∃ M_counter, MUT_q88_a11_dispensatioVotiSolemniContinentiae M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with inSolemniVotoContinentiaePotestDispensari := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact MUT_q88_a11_dispensatioVotiSolemniContinentiae_refuted _ hB rfl

/--
`OBJ_q89_a2_omneIuramentumEstPeccatum` (`ST II-II, q. 89, a. 2, obj. 1-3`):
Rigorist objection claiming that every oath is intrinsically sinful rather than lawful *secundum se*.
-/
def OBJ_q89_a2_omneIuramentumEstPeccatum (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.omneIuramentumEstPeccatum

theorem OBJ_q89_a2_omneIuramentumEstPeccatum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q89_a2_omneIuramentumEstPeccatum M := by
  intro M hB hMut
  exact (thm_II_II_q89_a2 M hB).2.2.1 hMut

theorem OBJ_q89_a2_omneIuramentumEstPeccatum_counterfeit_sat :
    ∃ M_counter, OBJ_q89_a2_omneIuramentumEstPeccatum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with omneIuramentumEstPeccatum := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact OBJ_q89_a2_omneIuramentumEstPeccatum_refuted _ hB rfl

/--
`OBJ_q89_a6_iurarePerCreaturamSimpliciter` (`ST II-II, q. 89, a. 6, obj. 1-3`):
Objection claiming it is lawful *simpliciter* to swear by creatures rather than only *secundum quid*
insofar as divine truth shines forth in them.
-/
def OBJ_q89_a6_iurarePerCreaturamSimpliciter (M : II_II_Q87_Q89_DeIustitiaState) : Prop :=
  M.licitumIurarePerCreaturamSimpliciter

theorem OBJ_q89_a6_iurarePerCreaturamSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M →
      ¬ OBJ_q89_a6_iurarePerCreaturamSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q89_a6 M hB).2.1 hMut

theorem OBJ_q89_a6_iurarePerCreaturamSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q89_a6_iurarePerCreaturamSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with licitumIurarePerCreaturamSimpliciter := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact OBJ_q89_a6_iurarePerCreaturamSimpliciter_refuted _ hB rfl

end FormalSumma.Mutants.II_II_Q87_Q89_DeIustitiaMutants
