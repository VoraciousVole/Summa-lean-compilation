import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q87_Q89_DeIustitia

/-!
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Imperium", "Persona", "PerSe", "Possibile", "Simpliciter", "SecundumSe", "Ratio", "Esse"]
@english_summary "Explicit non-trivial model witness for ST II-II qq. 87-89 (De decimis, de voto, de iuramento) grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving joint satisfiability of RespondeoBody without axioms."
-/
namespace FormalSumma.Models.II_II_Q87_Q89_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q87_Q89_DeIustitia
open FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia

/-- Canonical Thomistic universe alias anchoring the `II_II_Q87_Q89_DeIustitia` witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of `witnessUniverse` (`Ω₀`): domain cardinality `|D| > 1` with distinct rational
agents (`petrusViator ≠ paulusViator`, clergy vs. married layperson) and distinct ontological
grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo paulusViator) := by
  decide

/--
@non_trivial_witness
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Persona", "Esse"]
@english_summary "Constructive witness state for II_II_Q87_Q89_DeIustitiaState grounded in Ω₀ (petrusViator as ordained presbyter under vows and jurisdiction, paulusViator as married layperson without orders, and omega0Ontologia separating ActusPurus from created substances)."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.II_II_Q87_Q89_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  lexEcclesiasticaDecimarum := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := 1 < witnessUniverse.agents.length
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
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
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun c r =>
      c = .perAccidens ∧ r = ratio_IuramentumPerCreaturas
  }
  distVotumEtIuramentum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }

  -- Quaestio 87
  sustentatioMinistrorumEstDebitumIustitiae := petrusViator.graceAndHabits.acquiredJustice = true
  determinatioDecimaeExInstitutioneEcclesiae := petrusViator.ecclesialBonds.jurisdiction = true
  decimaQuotaEstLexNaturalisSimpliciter := petrusViator = paulusViator
  derivatioQuotaeDecimae := .determinatio
  tenenturAdDecimasExNecessitatePraecepti := paulusViator ∈ witnessUniverse.agents
  decimaeDebenturDeFructibusTerraeEtIndustriaLicita :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  decimaeDebenturDeOmnibusSineExceptione := petrusViator = paulusViator
  resIniusteAcquisitaeMateriaDecimaePropria := petrusViator = paulusViator
  bonaSpiritualiaSubiectaDecimis := petrusViator = paulusViator
  iusAccipiendiDecimasCompetitClericis :=
    petrusViator ∈ witnessUniverse.agents ∧ petrusViator.characters.orders = some .presbyter
  laiciHabentIusAccipiendiDecimasPerSe :=
    paulusViator.characters.orders = some .presbyter
  decimaeDebenturPropterMinisteriumSacrum := petrusViator.characters.orders = some .presbyter
  causaDandiNonEstCausaAccipiendi := petrusViator ≠ paulusViator
  clericiExemptiADecimisDeBonisClericalibus :=
    petrusViator.characters.orders.isSome = true ∧ petrusViator.ecclesialBonds.jurisdiction = true
  clericiTenenturADecimisDePatrimonioProprio := petrusViator.characters.baptism = true
  clericiAbsolutiAbOmniSolutioneDecimarum :=
    petrusViator = paulusViator

  -- Quaestio 88
  votumConsistitInSoloPropositoVoluntatis := petrusViator = paulusViator
  votumEstPromissioDeoFacta := petrusViator.ecclesialBonds.vows = true
  votumRequiritDeliberationemPropositumEtPromissionem := petrusViator.graceAndHabits.synderesis = true
  genusActusVoti := .actusHumanus
  votumSemperDeMelioriBono := petrusViator.graceAndHabits.charity = true
  votumDeMaloVelIndifferentiValidum := petrusViator = paulusViator
  votumDeNecessarioAdditBonitatemReligionis := petrusViator.graceAndHabits.infusedVirtues = true
  omneVotumValidumObligat := petrusViator.ecclesialBonds.vows = true
  fractioVotiEstInfidelitasErgaDeum := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  obligatioVotiEstNecessitasExSuppositione := petrusViator.statusViae = .inVia
  obligatioVotiEstNecessitasAbsolute := petrusViator = paulusViator
  expeditVovereSimpliciter := petrusViator.ecclesialBonds.vows = true
  votumConfirmatVoluntatemInBono := petrusViator.graceAndHabits.charity = true
  votumIndiscretumPericulosumSecundumQuid := paulusViator.graceAndHabits.infusedVirtues = false
  vovereEstSemperIllicitum := petrusViator = paulusViator
  votumEstActusReligionisSiveLatriae := petrusViator.characters.baptism = true
  votumImperatActusAliarumVirtutum := petrusViator.graceAndHabits.charity = true
  votumEstActusSoliusIustitiaeCommutativae := petrusViator = paulusViator
  facereExVotoMagisMeritoriumQuamSineVoto := petrusViator.graceAndHabits.sanctifyingGrace = true
  votumOffertDeoRadicemEtFructum := petrusViator.ecclesialBonds.vows = true
  facereSineVotoSemperMeliusQuamExVoto := petrusViator = paulusViator
  votumSolemnizaturPerSacrumOrdinem :=
    petrusViator.characters.orders.isSome = true ∧ petrusViator.ecclesialBonds.vows = true
  votumSolemnizaturPerProfessionemCertaeRegulae := petrusViator.ecclesialBonds.vows = true
  solemnitasVotiRequiritConsecrationemSpiritualem := petrusViator.characters.confirmation = true
  votumPrivatumHabetSolemnitatemConsecrationis :=
    paulusViator.characters.orders.isSome = true
  subiectiPotestatiAlteriusImpediunturInRebusSubiectis :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.ecclesialBonds.matrimony = true
  subiectusPotestVovereAbsqueConsensuContraIusSuperioris := petrusViator = paulusViator
  subiectusPotestVovereExtraPotestatemSuperioris := paulusViator.statusViae = .inVia
  speciesIurisSubiectionisDomesticae := .iusPaternum
  pueriAnteDiscretionemNonObliganturPerpetuoSinePatre := paulusViator.ecclesialBonds.matrimony = true
  pueriPostAetatemDiscretionisPossuntVovereReligionem := petrusViator.graceAndHabits.synderesis = true
  pueriAntePubertatemSolemniterProfessiObliganturIrrevocabiliter := petrusViator = paulusViator
  votumEstDispensabileVelCommutabile := petrusViator.ecclesialBonds.jurisdiction = true
  dispensatioVotiEstEpikeiaCircaParticularia := petrusViator.graceAndHabits.acquiredJustice = true
  nullumVotumUmquamDispensabile := petrusViator = paulusViator
  inSolemniVotoContinentiaePotestDispensari := petrusViator = paulusViator
  votumSolemneContinentiaeEstResConsecrataDeo := petrusViator.characters.orders = some .presbyter
  votumSimplexContinentiaePotestExCausaDispensari := paulusViator.characters.orders = none
  requiriturAuctoritasPraelatiInDispensationeVoti := petrusViator.ecclesialBonds.jurisdiction = true
  homoPotestSeipsumDispensareAVotoPropriaAuctoritate := petrusViator = paulusViator
  praelatusAgitViceDeiInDispensatione := petrusViator.characters.orders = some .presbyter

  -- Quaestio 89
  iurareEstDeumTestemInvocare := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  testimoniumHumanumSemperSufficitSineDeo := petrusViator = paulusViator
  divinaVeritasInfallibilisEstFundamentumIuramenti :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  iurareEstLicitumSecundumSe := petrusViator.statusViae = .inVia
  omneIuramentumEstPeccatum :=
    omega0Ontologia.gradus (.homo petrusViator) = .actusPurusDeus
  iuramentumFalsumVelIrreverensEstPeccatum := (stepActus petrusViator false true).graceAndHabits.charity = false
  tresComitesIuramentiConvenientes := petrusViator.graceAndHabits.synderesis = true
  veritasIudiciumIustitiaNecessariaInIuramento := petrusViator.graceAndHabits.acquiredJustice = true
  iuramentumSineIustitiaEtVeritateEstLicitum := petrusViator = paulusViator
  iuramentumEstActusReligionisSiveLatriae := petrusViator.characters.baptism = true
  iuramentumExhibetReverentiamDivinaeVeritati := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  iuramentumNonPertinetAdReligionem := petrusViator = paulusViator
  iuramentumEstRemediumDefectusIncredulitatis := paulusViator.graceAndHabits.infusedVirtues = false
  iuramentumEstAppetendumEtFrequentandumPerSe := petrusViator = paulusViator
  frequentiaIuramentiDucitAdIrreverentiamEtPeriurium := paulusViator.statusViae = .inVia
  licitumIurarePerCreaturamSimpliciter :=
    omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  licitumIurarePerCreaturamSecundumQuidUtRelucetDeus := omega0Ontologia.formaSubstantialis .panisSubstantia
  iurarePerCreaturamUtDeumEstIdolatria :=
    omega0Ontologia.gradus .panisSubstantia ≠ omega0Ontologia.gradus .deusActusPurus
  iuramentumPromissoriumObligatPerSe := petrusViator.graceAndHabits.acquiredJustice = true
  iuramentumDeIllicitoVelImpossibiliObligat := petrusViator = paulusViator
  iuramentumLicitaeEtPossibilisReiEstVinculumObligationis := petrusViator.graceAndHabits.synderesis = true
  obligatioVotiMaiorSimpliciterExParteRei := petrusViator.ecclesialBonds.vows = true
  obligatioIuramentiMaiorExParteTestisInvocati := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  iuramentumObligatSimpliciterPlusQuamVotum := petrusViator = paulusViator
  votumEtIuramentumDifferuntRationeSubReligionis := petrusViator ≠ paulusViator
  inIuramentoPromissorioPotestDispensariExCausa := petrusViator.ecclesialBonds.jurisdiction = true
  inIuramentoAssertorioDePraeteritoPotestDispensari := petrusViator = paulusViator
  dispensatioIuramentiExigitCausamIustam := petrusViator.graceAndHabits.acquiredJustice = true
  iuramentumEvacuaturPerConditionemPersonaeVelTemporis := paulusViator.ecclesialBonds.matrimony = true
  invocatioDeiInSeLicitaOmniTemporeEtPersonae := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conditioPersonaeVelTemporisNumquamImpeditIuramentum := petrusViator = paulusViator

  -- Disputatio topology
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
@provenance st_id="II-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Determinatio", "Voluntarium", "Simpliciter", "SecundumSe"]
@english_summary "Proof that the Ω₀-grounded witnessState jointly satisfies RespondeoBody across all 26 articles of ST II-II qq. 87-89 and IP-0871..IP-0875."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q87_Q89_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_0871_holds, defaultIP_0872_holds, defaultIP_0873_holds,
           defaultIP_0874_holds, defaultIP_0875_holds⟩, ?_, ?_, ?_⟩
  · simp [witnessState, witnessUniverse, Ω₀,
          petrusViator, paulusViator, omega0Ontologia, gradusOf,
          q87Bundle,
          clause_q87_a1, clause_q87_a2, clause_q87_a3, clause_q87_a4,
          disputatio_q87_a1, disputatio_q87_a2, disputatio_q87_a3, disputatio_q87_a4,
          estLexVera, ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a3, id_II_II_q87_a4,
          id_II_II_q88_a8, id_II_II_q88_a11, id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a10,
          ratio_DebitumSustentationisMinistrorum, ratio_QuotaDecimaeDeterminata] <;> decide
  · simp [witnessState, witnessUniverse, Ω₀,
          petrusViator, paulusViator, omega0OrdoModalis, stepActus,
          q88Bundle,
          clause_q88_a1, clause_q88_a2, clause_q88_a3, clause_q88_a4,
          clause_q88_a5, clause_q88_a6, clause_q88_a7, clause_q88_a8,
          clause_q88_a9, clause_q88_a10, clause_q88_a11, clause_q88_a12,
          disputatio_q88_a1, disputatio_q88_a2, disputatio_q88_a3, disputatio_q88_a4,
          disputatio_q88_a5, disputatio_q88_a6, disputatio_q88_a7, disputatio_q88_a8,
          disputatio_q88_a9, disputatio_q88_a10, disputatio_q88_a11, disputatio_q88_a12,
          ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a4,
          id_II_II_q88_a1, id_II_II_q88_a2, id_II_II_q88_a3, id_II_II_q88_a4,
          id_II_II_q88_a5, id_II_II_q88_a6, id_II_II_q88_a7, id_II_II_q88_a8,
          id_II_II_q88_a9, id_II_II_q88_a10, id_II_II_q88_a11, id_II_II_q88_a12,
          id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a10,
          ratio_VotumUtPromissioDeo, ratio_VotumIndiscretumSecundumQuid] <;> decide
  · simp [witnessState, omega0Ontologia, gradusOf, omega0OrdoModalis, stepActus,
          petrusViator, paulusViator,
          q89Bundle,
          clause_q89_a1, clause_q89_a2, clause_q89_a3, clause_q89_a4,
          clause_q89_a5, clause_q89_a6, clause_q89_a7, clause_q89_a8,
          clause_q89_a9, clause_q89_a10,
          disputatio_q89_a1, disputatio_q89_a2, disputatio_q89_a3, disputatio_q89_a4,
          disputatio_q89_a5, disputatio_q89_a6, disputatio_q89_a7, disputatio_q89_a8,
          disputatio_q89_a9, disputatio_q89_a10,
          ArticulusId.mk.injEq,
          id_II_II_q87_a1, id_II_II_q87_a2, id_II_II_q87_a4,
          id_II_II_q88_a8, id_II_II_q88_a11,
          id_II_II_q89_a1, id_II_II_q89_a2, id_II_II_q89_a3, id_II_II_q89_a4,
          id_II_II_q89_a5, id_II_II_q89_a6, id_II_II_q89_a7, id_II_II_q89_a8,
          id_II_II_q89_a9, id_II_II_q89_a10,
          ratio_IuramentumPerCreaturas, ratio_VotumUtPromissioDeo,
          ratio_IuramentumUtTestimoniumDivinum] <;> decide

end FormalSumma.Models.II_II_Q87_Q89_DeIustitiaModel
