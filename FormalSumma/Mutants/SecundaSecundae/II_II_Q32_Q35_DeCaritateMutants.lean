import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q32_Q35_DeCaritate

/-!
@provenance st_id="II-II.q32.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "Misericordia", "Iustitia", "Restitutio", "CorrectioFraterna", "Fama", "Odium", "Acedia", "Simpliciter", "SecundumQuid", "MediumRei", "MediumRationis"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 32-35 comprising 5 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via surgical mutation of a base state grounded in Ω₀ without importing the Model module."
-/
namespace FormalSumma.Mutants.II_II_Q32_Q35_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q32_Q35_DeCaritate
open FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

private def baseState : II_II_Q32_Q35_DeCaritateState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  distNaturaEtCulpa := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualEleemosynaCaritatis := {
    simpliciter := fun x => x = .deusIpse
    secundumQuid := fun r x =>
      r = ratio_MedianteMisericordia ∧ x = .eleemosynaCorporalis
  }
  qualPrimatusCorporalis := {
    simpliciter := fun x => x = .eleemosynaSpiritualis
    secundumQuid := fun r x =>
      r = ratio_ExExtremaNecessitate ∧ x = .eleemosynaCorporalis
  }
  qualEffectusSpiritualis := {
    simpliciter := fun x => x = .eleemosynaSpiritualis
    secundumQuid := fun r x =>
      r = ratio_ExRadiceCaritatis ∧ x = .eleemosynaCorporalis
  }
  qualCorrectioPraelati := {
    simpliciter := fun x => x = .subditus
    secundumQuid := fun r x =>
      r = ratio_AdmonitioneReverenti ∧ x = .praelatus
  }
  qualGravitasOdiiProximi := {
    simpliciter := fun x => x = .deusIpse
    secundumQuid := fun r x =>
      r = ratio_ExParteAversionisInternae ∧ x = .proximusPersona
  }
  qualAcediaMortalis := {
    simpliciter := fun x => x = .acediaConsensa
    secundumQuid := fun r x =>
      r = ratio_SineConsensuRationis ∧ x = .acediaSensualitatis
  }
  statusOdiiDei := {
    quoadSe := omega0Pos
    quoadNos := omega0Neg
  }
  mediumEleemosynae := .mediumRationis
  mediumRestitutionis := .mediumRei
  causalitasOdiiDei := .perAccidens
  statusViaAcediae := .inVia
  eleemosynaEstActusCaritatisMedianteMisericordia := omega0Pos
  eleemosynaEstActusElicitusCaritatisImmediate := omega0Neg
  enumeratioSeptemEtSeptemEleemosynarumConveniens := omega0Pos
  corporalesEtSpiritualesRespondantDefectibus := omega0Pos
  eleemosynaSpiritualisPotiorSimpliciter := omega0Pos
  eleemosynaCorporalisPotiorSimpliciter := omega0Neg
  eleemosynaCorporalisHabetEffectumSpiritualemExCaritate := omega0Pos
  eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola := omega0Neg
  eleemosynaSubPraeceptoAffirmativo := omega0Pos
  praeceptumObligatExSuperfluoEtExtremaNecessitate := omega0Pos
  dandumDeNecessarioStatusExConsilio := omega0Pos
  dandumDeNecessarioNaturaeRegulariter := omega0Neg
  iniusteAcquisitumCumDebitoRestitutionisNonDandum := omega0Pos
  restitutioIustitiaePraeceditEleemosynam := omega0Pos
  subditusPotestDareDePeculioVelExtremaNecessitate := omega0Pos
  subditusPotestDareBonaDominiSineLicentiaRegulariter := omega0Neg
  magisConiunctisPerSePotiusDandaEleemosyna := omega0Pos
  ordoProximitatisCeditExtremaeNecessitati := omega0Pos
  eleemosynaDandaAbundanterSecundumRationem := omega0Pos
  prodigalitasInEleemosynaEstLaudabilis := omega0Neg
  correctioFraternaEstActusCaritatis := omega0Pos
  correctioFraternaIdemCumCorreptioIustitiae := omega0Neg
  correctioFraternaEstSubPraeceptoAffirmativo := omega0Pos
  obligatSemperEtAdSemperSineOpportunitate := omega0Neg
  correctioCaritativaOmniumEst := omega0Pos
  correptioCoactivaSolorumPraelatorum := omega0Pos
  subditusDebetCorrigerePraelatumCumReverentia := omega0Pos
  subditusHabetCoactionemSuperPraelatum := omega0Neg
  peccatorPotestCorrigereCumHumilitate := omega0Pos
  peccatorFitMinusIdoneusPropterScandalum := omega0Pos
  peccatumTollitOmnemPotestatemCorrigendi := omega0Neg
  omittendaCorrectioSiProbabiliterFitDeterior := omega0Pos
  semperCorrigendumEtiamCumCertaDeterioratione := omega0Neg
  secretaAdmonitioPraeceditDenuntiationemInOccultis := omega0Pos
  famaProximiCustodiendaQuantumPossibile := omega0Pos
  testiumInductioPraeceditDenuntiationemPublicam := omega0Pos
  denuntiatioPublicaStatimSineTestibusInOccultis := omega0Neg
  deusOdioHaberiPotestPerAccidensInVia := omega0Pos
  deusOdioHaberiPotestAbIntuentibusEssentiam := omega0Neg
  odiumDeiEstMaximumPeccatorum := omega0Pos
  odiumDeiEstMinusInfidelitate := omega0Neg
  odiumNaturaeProximiSemperEstPeccatum := omega0Pos
  odiumCulpaeProximiEstVirtuosum := omega0Pos
  odiumProximiNonEstMaximumQuoadNocumentumExternum := omega0Pos
  odiumProximiEstMaximumExParteAversionisInternae := omega0Pos
  odiumEstVitiumCapitale := omega0Neg
  odiumEstUltimaParsAversionisNonPrincipium := omega0Pos
  odiumProximiOriturExInvidia := omega0Pos
  invidiaApprehenditBonumProximiUtMalumProprium := omega0Pos
  acediaEstTristitiaVoluntariaDeBonoDivino := omega0Pos
  acediaEstPeccatum := omega0Pos
  acediaEstSpecialeVitium := omega0Pos
  acediaOpponiturGaudioCaritatis := omega0Pos
  acediaEstMortaleExGenereSuo := omega0Pos
  acediaSineConsensuRationisEstVenialis := omega0Pos
  acediaEstVitiumCapitale := omega0Pos
  fugaTristitiaeGeneratMultaPeccata := omega0Pos
  numObiectiones := fun aid =>
    if aid = id_II_II_q33_a7 then 5
    else if aid = id_II_II_q32_a1 ∨ aid = id_II_II_q32_a2 ∨ aid = id_II_II_q32_a5 ∨
            aid = id_II_II_q32_a8 ∨ aid = id_II_II_q33_a2 ∨ aid = id_II_II_q33_a8 ∨
            aid = id_II_II_q35_a1 then 4
    else if aid = id_II_II_q34_a4 then 2
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q34_a4 then 2 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q33_a7 then 5
    else if aid = id_II_II_q32_a2 ∨ aid = id_II_II_q32_a5 ∨ aid = id_II_II_q33_a2 ∨
            aid = id_II_II_q33_a8 ∨ aid = id_II_II_q35_a1 then 4
    else if aid = id_II_II_q33_a5 then 1
    else if aid = id_II_II_q32_a6 ∨ aid = id_II_II_q34_a4 ∨ aid = id_II_II_q35_a2 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q32_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q33_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q33_a5 ∧ (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise)) ∨
    (aid = id_II_II_q33_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q34_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q35_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q35_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q35_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q32_a1 ∧ obj = 3) ∨
    (aid = id_II_II_q32_a6 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q32_a8 ∧ obj = 4) ∨
    (aid = id_II_II_q33_a5 ∧ (obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q34_a4 ∧ (obj = 1 ∨ obj = 2)) ∨
    (aid = id_II_II_q35_a2 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q32_a1 ∨ aid = id_II_II_q32_a6 ∨ aid = id_II_II_q32_a8 ∨
    aid = id_II_II_q33_a3 ∨ aid = id_II_II_q33_a5 ∨ aid = id_II_II_q34_a4 ∨
    aid = id_II_II_q35_a2

/-! ### Objection Mutants (`OBJ-*`, 5 Mutants) -/

/-- `ST II-II, q. 32, a. 1, obj. 1-3`: Claims almsgiving is an act elicited immediately by charity without the mediation of mercy. -/
def OBJ_Q32A1_EleemosynaImmediateCaritatis (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.eleemosynaEstActusElicitusCaritatisImmediate ∧
  M.qualEleemosynaCaritatis.simpliciter .eleemosynaCorporalis

theorem OBJ_Q32A1_EleemosynaImmediateCaritatis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q32A1_EleemosynaImmediateCaritatis M := by
  intro M hB hM
  exact (thm_II_II_q32_a1 M hB).2.2.1 hM.1

theorem OBJ_Q32A1_EleemosynaImmediateCaritatis_counterfeit_sat :
    ∃ M_counter, OBJ_Q32A1_EleemosynaImmediateCaritatis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    eleemosynaEstActusElicitusCaritatisImmediate := petrusViator.graceAndHabits.charity = true
    qualEleemosynaCaritatis := {
      baseState.qualEleemosynaCaritatis with
      simpliciter := fun x => x = .eleemosynaCorporalis
    }
  }
  have hMut : OBJ_Q32A1_EleemosynaImmediateCaritatis M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q32A1_EleemosynaImmediateCaritatis_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 32, a. 3, obj. 1-3`: Asserts corporal almsgiving is superior simpliciter to spiritual almsgiving. -/
def OBJ_Q32A3_CorporalisPotiorSimpliciter (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.eleemosynaCorporalisPotiorSimpliciter ∧
  M.qualPrimatusCorporalis.simpliciter .eleemosynaCorporalis

theorem OBJ_Q32A3_CorporalisPotiorSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q32A3_CorporalisPotiorSimpliciter M := by
  intro M hB hM
  exact (thm_II_II_q32_a3 M hB).2.2.1 hM.1

theorem OBJ_Q32A3_CorporalisPotiorSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_Q32A3_CorporalisPotiorSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    eleemosynaCorporalisPotiorSimpliciter := petrusViator.statusViae = .inVia
    qualPrimatusCorporalis := {
      baseState.qualPrimatusCorporalis with
      simpliciter := fun x => x = .eleemosynaCorporalis
    }
  }
  have hMut : OBJ_Q32A3_CorporalisPotiorSimpliciter M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q32A3_CorporalisPotiorSimpliciter_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 32, a. 7, obj. 1-3`: Permits almsgiving out of ill-gotten goods without prior restitution, collapsing justice's `mediumRei` into `mediumRationis`. -/
def OBJ_Q32A7_EleemosynaExRapinaSineRestitutione (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  ¬ M.iniusteAcquisitumCumDebitoRestitutionisNonDandum ∧
  M.mediumRestitutionis = M.mediumEleemosynae

theorem OBJ_Q32A7_EleemosynaExRapinaSineRestitutione_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q32A7_EleemosynaExRapinaSineRestitutione M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q32_a7 M hB).2.1

theorem OBJ_Q32A7_EleemosynaExRapinaSineRestitutione_counterfeit_sat :
    ∃ M_counter, OBJ_Q32A7_EleemosynaExRapinaSineRestitutione M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    iniusteAcquisitumCumDebitoRestitutionisNonDandum := petrusViator = paulusViator
    mediumRestitutionis := .mediumRationis
    mediumEleemosynae := .mediumRationis
  }
  have hMut : OBJ_Q32A7_EleemosynaExRapinaSineRestitutione M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q32A7_EleemosynaExRapinaSineRestitutione_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 33, a. 4, obj. 1-3`: Claims subjects possess coercive correction over their prelates simpliciter. -/
def OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.subditusHabetCoactionemSuperPraelatum ∧
  M.qualCorrectioPraelati.simpliciter .praelatus

theorem OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum M := by
  intro M hB hM
  exact (thm_II_II_q33_a4 M hB).2.1 hM.1

theorem OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum_counterfeit_sat :
    ∃ M_counter, OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    subditusHabetCoactionemSuperPraelatum := petrusViator.statusViae = .inVia
    qualCorrectioPraelati := {
      baseState.qualCorrectioPraelati with
      simpliciter := fun x => x = .praelatus
    }
  }
  have hMut : OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 34, a. 5, obj. 1-3`: Classifies hatred as a capital vice rather than the terminal stage of aversion. -/
def OBJ_Q34A5_OdiumVitiumCapitale (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.odiumEstVitiumCapitale ∧
  ¬ M.odiumEstUltimaParsAversionisNonPrincipium

theorem OBJ_Q34A5_OdiumVitiumCapitale_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ OBJ_Q34A5_OdiumVitiumCapitale M := by
  intro M hB hM
  exact (thm_II_II_q34_a5 M hB).1 hM.1

theorem OBJ_Q34A5_OdiumVitiumCapitale_counterfeit_sat :
    ∃ M_counter, OBJ_Q34A5_OdiumVitiumCapitale M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    odiumEstVitiumCapitale := petrusViator.statusViae = .inVia
    odiumEstUltimaParsAversionisNonPrincipium := petrusViator = paulusViator
  }
  have hMut : OBJ_Q34A5_OdiumVitiumCapitale M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q34A5_OdiumVitiumCapitale_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 3 Mutants) -/

/-- Counter-position attributing meritorious spiritual efficacy to the outward material alms alone without charity (`q. 32, a. 4`). -/
def MUT_MaterialisticAlmsgiving (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola ∧
  M.qualEffectusSpiritualis.simpliciter .eleemosynaCorporalis

theorem MUT_MaterialisticAlmsgiving_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ MUT_MaterialisticAlmsgiving M := by
  intro M hB hM
  exact (thm_II_II_q32_a4 M hB).2.2.1 hM.1

theorem MUT_MaterialisticAlmsgiving_counterfeit_sat :
    ∃ M_counter, MUT_MaterialisticAlmsgiving M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola := petrusViator.statusViae = .inVia
    qualEffectusSpiritualis := {
      baseState.qualEffectusSpiritualis with
      simpliciter := fun x => x = .eleemosynaCorporalis
    }
  }
  have hMut : MUT_MaterialisticAlmsgiving M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_MaterialisticAlmsgiving_refuted M_counter hB hMut⟩

/-- Rigorist counter-position requiring immediate public denunciation without private admonition or witnesses (`q. 33, aa. 6-8`). -/
def MUT_RigoristIndiscriminateDenunciation (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.denuntiatioPublicaStatimSineTestibusInOccultis ∧
  M.semperCorrigendumEtiamCumCertaDeterioratione ∧
  ¬ M.secretaAdmonitioPraeceditDenuntiationemInOccultis

theorem MUT_RigoristIndiscriminateDenunciation_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ MUT_RigoristIndiscriminateDenunciation M := by
  intro M hB hM
  exact (thm_II_II_q33_a8 M hB).2 hM.1

theorem MUT_RigoristIndiscriminateDenunciation_counterfeit_sat :
    ∃ M_counter, MUT_RigoristIndiscriminateDenunciation M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    denuntiatioPublicaStatimSineTestibusInOccultis := petrusViator.statusViae = .inVia
    semperCorrigendumEtiamCumCertaDeterioratione := paulusViator.statusViae = .inVia
    secretaAdmonitioPraeceditDenuntiationemInOccultis := petrusViator = paulusViator
  }
  have hMut : MUT_RigoristIndiscriminateDenunciation M_counter := ⟨rfl, rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_RigoristIndiscriminateDenunciation_refuted M_counter hB hMut⟩

/-- Laxist counter-position denying that acedia is a sin and a mortal sin ex genere suo (`q. 35, aa. 1, 3`). -/
def MUT_AcediaNonPeccatumNecMortale (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  ¬ M.acediaEstPeccatum ∧
  ¬ M.acediaEstMortaleExGenereSuo ∧
  ¬ M.qualAcediaMortalis.simpliciter .acediaConsensa

theorem MUT_AcediaNonPeccatumNecMortale_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M →
      ¬ MUT_AcediaNonPeccatumNecMortale M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q35_a1 M hB).2.2.1

theorem MUT_AcediaNonPeccatumNecMortale_counterfeit_sat :
    ∃ M_counter, MUT_AcediaNonPeccatumNecMortale M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q32_Q35_DeCaritateState := {
    baseState with
    acediaEstPeccatum := petrusViator = paulusViator
    acediaEstMortaleExGenereSuo := petrusViator = paulusViator
    qualAcediaMortalis := {
      baseState.qualAcediaMortalis with
      simpliciter := fun _ => petrusViator = paulusViator
    }
  }
  have hMut : MUT_AcediaNonPeccatumNecMortale M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_AcediaNonPeccatumNecMortale_refuted M_counter hB hMut⟩

/-! ### Complete Suite Summary Theorem -/

/-- Bundles all 8 adversarial mutant refutations (5 `OBJ-*` + 3 `MUT-*`). -/
theorem all_mutants_refuted
    (M : II_II_Q32_Q35_DeCaritateState)
    (hB : FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody M) :
    ¬ OBJ_Q32A1_EleemosynaImmediateCaritatis M ∧
    ¬ OBJ_Q32A3_CorporalisPotiorSimpliciter M ∧
    ¬ OBJ_Q32A7_EleemosynaExRapinaSineRestitutione M ∧
    ¬ OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum M ∧
    ¬ OBJ_Q34A5_OdiumVitiumCapitale M ∧
    ¬ MUT_MaterialisticAlmsgiving M ∧
    ¬ MUT_RigoristIndiscriminateDenunciation M ∧
    ¬ MUT_AcediaNonPeccatumNecMortale M :=
  ⟨OBJ_Q32A1_EleemosynaImmediateCaritatis_refuted M hB,
   OBJ_Q32A3_CorporalisPotiorSimpliciter_refuted M hB,
   OBJ_Q32A7_EleemosynaExRapinaSineRestitutione_refuted M hB,
   OBJ_Q33A4_SubditusCoactiveCorrigitPraelatum_refuted M hB,
   OBJ_Q34A5_OdiumVitiumCapitale_refuted M hB,
   MUT_MaterialisticAlmsgiving_refuted M hB,
   MUT_RigoristIndiscriminateDenunciation_refuted M hB,
   MUT_AcediaNonPeccatumNecMortale_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q32_Q35_DeCaritateMutants
