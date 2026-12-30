import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q165_Q169_DeTemperantia

/-!
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "PerSe", "PerAccidens", "PeccatumMortale", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Adversarial mutant verification suite for II_II_Q165_Q169_DeTemperantia (ST II-II, qq. 165-169) defining 6 distinct doctrinal objection and historical counter-position mutants and proving both refutation by RespondeoBody and counterfeit satisfiability without importing the Model."
-/
namespace FormalSumma.Mutants.II_II_Q165_Q169_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q165_Q169_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q165_Q169_DeTemperantia

/-! ### Grounded Counterfeit Baseline State Over `Ω₀` -/

private def counterfeitOrdo : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => False.elim h
  conv_impl_poss := fun _ h => h

private def counterfeitQual : QualifiedPred Ratio CausalitasModus where
  simpliciter := fun _ => False
  secundumQuid := fun m _ => m = .perAccidens

private def counterfeitDist : DistinctioReEtRatione Ratio where
  idemRe := fun a b => a = b
  differensRatione := fun a b => a ≠ b

/-- Minimal baseline state grounded in `Ω₀` from which targeted doctrinal mutations are constructed. -/
private def counterfeitBaseState : II_II_Q165_Q169_DeTemperantiaState where
  ip := defaultIP
  ordoModalis := counterfeitOrdo
  qualPrioritasTentationis := counterfeitQual
  distStudiositasCognitio := counterfeitDist
  qualStudiositasTactus := counterfeitQual
  qualCuriositasVeritatis := counterfeitQual
  qualOrnatusMulierum := counterfeitQual
  mediumStudiositatis := .mediumRationis
  mediumEutrapeliae := .mediumRationis
  mediumApparatus := .mediumRationis
  genusActusTentati := .actusHumanus
  genusActusMotuum := .actusHumanus
  gradusTentatoris := omega0Ontologia.gradus .angelusMichael
  gradusHominis := omega0Ontologia.gradus (.homo petrusViator)
  gradusBrutorum := omega0Ontologia.gradus .panisSubstantia
  q165_a1_conveniensPermittereTentationem := petrusViator ≠ paulusViator
  q165_a1_sapientiaDivinaDisponitOmniaSuaviter := petrusViator ≠ paulusViator
  q165_a1_persuasioExternaSineCoactione := petrusViator ≠ paulusViator
  q165_a1_ordinaturAdMeritumVictoriaeEtProbationem := petrusViator ≠ paulusViator
  q165_a1_diabolusCogitVoluntatemHominis := petrusViator = paulusViator
  q165_a2_modusEtOrdoTentationisConveniens := petrusViator ≠ paulusViator
  q165_a2_homoCompositusExDupliciNatura := petrusViator ≠ paulusViator
  q165_a2_duplexIncitamentumSensibileEtIntelligibile := petrusViator ≠ paulusViator
  q165_a2_ordoAMuliereAdVirumSecundumExecutionem := petrusViator ≠ paulusViator
  q165_a2_tentatioSineDupliciNaturaEtPersuasione := petrusViator = paulusViator
  q166_a1_materiaPropriaEstAppetitusCognitionis := petrusViator ≠ paulusViator
  q166_a1_studiumEstVehemensApplicatioMentis := petrusViator ≠ paulusViator
  q166_a1_appetitusMovetPotentiamCognitivam := petrusViator ≠ paulusViator
  q166_a1_studiositasCircaIpsamSpeculationem := petrusViator = paulusViator
  q166_a2_studiositasEstParsTemperantiae := petrusViator ≠ paulusViator
  q166_a2_moderaturMotusAppetitusNaturalisSciendi := petrusViator ≠ paulusViator
  q166_a2_annectiturUtParsPotentialisModestia := petrusViator ≠ paulusViator
  q166_a2_parsStudiositatis := .parsPotentialis
  q166_a2_studiositasEstParsIustitiaeVelNullaPars := petrusViator = paulusViator
  q167_a1_curiositasInCognitioneIntellectiva := petrusViator ≠ paulusViator
  q167_a1_cognitioVeritatisPerSeBona := petrusViator ≠ paulusViator
  q167_a1_vitiumEstPerAccidensExInordinatoAppetitu := petrusViator ≠ paulusViator
  q167_a1_superbiaNegligentiaIllicitaEtNonRelatioAdDeum := petrusViator ≠ paulusViator
  q167_a1_cognitioVeritatisEstPerSeMala := petrusViator = paulusViator
  q167_a2_curiositasInCognitioneSensitiva := petrusViator ≠ paulusViator
  q167_a2_sensitivaOrdinaturAdSustentationemEtVeritatem := petrusViator ≠ paulusViator
  q167_a2_vitiosaQuandoNonReferturAdFinemHonestum := petrusViator ≠ paulusViator
  q167_a2_ordinatioSustentationis := .adSustentationemCorporis
  q167_a2_ordinatioVeritatis := .adCognitionemIntellectivam
  q167_a2_curiositasSensitivaImpossibilis := petrusViator = paulusViator
  q168_a1_virtusEtVitiumInMotibusExterioribus := petrusViator ≠ paulusViator
  q168_a1_motusExterioresSubImperioRationis := petrusViator ≠ paulusViator
  q168_a1_signaInteriorisDispositionisEtDecorum := petrusViator ≠ paulusViator
  q168_a1_motusCorporisExtraOrdinationemRationis := petrusViator = paulusViator
  q168_a2_virtusEutrapeliaCircaActionesLudi := petrusViator ≠ paulusViator
  q168_a2_animaIndigetQuietePropterFinitamVirtutem := petrusViator ≠ paulusViator
  q168_a2_ludusModeraturSecundumCircumstantiasEtRationem := petrusViator ≠ paulusViator
  q168_a2_omnisLudusEstIllicitusEtSineVirtute := petrusViator = paulusViator
  q168_a3_peccatumExExcessuLudi := petrusViator ≠ paulusViator
  q168_a3_superfluumExceditRegulamRationis := petrusViator ≠ paulusViator
  q168_a3_excessusMortalisQuandoContraCaritatem := petrusViator ≠ paulusViator
  q168_a3_excessusVenialisSineGraveDamno := petrusViator ≠ paulusViator
  q168_a3_gravitasExcessusInordinatiLudi := .peccatumVeniale
  q168_a3_gravitasExcessusContraCaritatem := .peccatumMortale
  q168_a3_nullumPeccatumInExcessuLudi := petrusViator = paulusViator
  q168_a4_peccatumExDefectuLudiDuritia := petrusViator ≠ paulusViator
  q168_a4_contraRationemEsseOnerosumAliis := petrusViator ≠ paulusViator
  q168_a4_defectusMinusGravisSimpliciterExcessu := petrusViator ≠ paulusViator
  q168_a4_defectusLudiNunquamEstPeccatum := petrusViator = paulusViator
  q169_a1_virtusEtVitiumCircaExterioremApparatum := petrusViator ≠ paulusViator
  q169_a1_inRebusExterioribusNullumVitiumSedInUsu := petrusViator ≠ paulusViator
  q169_a1_moderatioSecundumConditionemEtConsuetudinem := petrusViator ≠ paulusViator
  q169_a1_defectusPerNegligentiamAutVanaGloriaSqualoris := petrusViator ≠ paulusViator
  q169_a1_resExterioresHabentVitiumInSeipsis := petrusViator = paulusViator
  q169_a2_ornatusMulierumNonSemperPeccatumMortale := petrusViator ≠ paulusViator
  q169_a2_licitusOrdinatusAdStatumEtModestamConsuetudinem := petrusViator ≠ paulusViator
  q169_a2_mortalisExIntentioneProvocandiLibidinemAutSuperbia := petrusViator ≠ paulusViator
  q169_a2_venialisExLeuitateSineGraviInordinatione := petrusViator ≠ paulusViator
  q169_a2_gravitasOrdnatusOrdinati := .licitumSecundumOrdinem
  q169_a2_gravitasOrdnatusExLeuitate := .peccatumVeniale
  q169_a2_gravitasOrdnatusProvocantisLibidinem := .peccatumMortale
  q169_a2_ornatusMulierumSemperPeccatumMortale := petrusViator = paulusViator
  numObiectiones := fun _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun _ => 3
  resolvit := fun _ _ _ _ => petrusViator ≠ paulusViator
  resolvitSedContra := fun _ _ _ _ => petrusViator ≠ paulusViator
  estArticulusNonBijectivus := fun a => a = id_II_II_q168_a3 ∨ a = id_II_II_q169_a2

/-! ### Mutant 1: Diabolic Coercion of Free Will (`ST II-II, q. 165, a. 1`) -/

/-- Counter-position claiming the devil coerces the human will in temptation rather than persuading externally. -/
def OBJ_q165_a1_DiabolicCoercion (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q165_a1_diabolusCogitVoluntatemHominis ∧
  ¬ M.q165_a1_persuasioExternaSineCoactione

theorem OBJ_q165_a1_DiabolicCoercion_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q165_a1_DiabolicCoercion M := by
  intro M hB hMut
  exact (thm_II_II_q165_a1 M hB).2.2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q165_a1_DiabolicCoercion_counterfeit_sat :
    ∃ M_counter, OBJ_q165_a1_DiabolicCoercion M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q165_Q169_DeTemperantiaState :=
    { counterfeitBaseState with
      q165_a1_diabolusCogitVoluntatemHominis := petrusViator ≠ paulusViator
      q165_a1_persuasioExternaSineCoactione := petrusViator = paulusViator }
  have hMut : OBJ_q165_a1_DiabolicCoercion M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q165_a1_DiabolicCoercion_refuted M_counter hB hMut⟩

/-! ### Mutant 2: Studiousness Not a Potential Part of Temperance (`ST II-II, q. 166, a. 2`) -/

/-- Objection mutant claiming *studiositas* belongs to justice or no part of temperance (`parsSubiectiva`). -/
def OBJ_q166_a2_StudiositasNotTemperantia (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q166_a2_studiositasEstParsIustitiaeVelNullaPars ∧
  M.q166_a2_parsStudiositatis = .parsSubiectiva

theorem OBJ_q166_a2_StudiositasNotTemperantia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q166_a2_StudiositasNotTemperantia M := by
  intro M hB hMut
  exact (thm_II_II_q166_a2 M hB).2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q166_a2_StudiositasNotTemperantia_counterfeit_sat :
    ∃ M_counter, OBJ_q166_a2_StudiositasNotTemperantia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q165_Q169_DeTemperantiaState :=
    { counterfeitBaseState with
      q166_a2_studiositasEstParsIustitiaeVelNullaPars := petrusViator ≠ paulusViator
      q166_a2_parsStudiositatis := .parsSubiectiva }
  have hMut : OBJ_q166_a2_StudiositasNotTemperantia M_counter :=
    ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q166_a2_StudiositasNotTemperantia_refuted M_counter hB hMut⟩

/-! ### Mutant 3: Knowledge of Truth Per Se Evil (`ST II-II, q. 167, a. 1`) -/

/-- Counter-position declaring knowledge of truth *per se* evil rather than *per accidens* vicious in curiosity. -/
def MUT_q167_a1_TruthPerSeEvil (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q167_a1_cognitioVeritatisEstPerSeMala ∧
  M.qualCuriositasVeritatis.simpliciter ratio_CognitioVeritatis

theorem MUT_q167_a1_TruthPerSeEvil_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q167_a1_TruthPerSeEvil M := by
  intro M hB hMut
  exact (thm_II_II_q167_a1 M hB).2.2.2.2.1 hMut.1

theorem MUT_q167_a1_TruthPerSeEvil_counterfeit_sat :
    ∃ M_counter, MUT_q167_a1_TruthPerSeEvil M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q165_Q169_DeTemperantiaState :=
    { counterfeitBaseState with
      q167_a1_cognitioVeritatisEstPerSeMala := petrusViator ≠ paulusViator
      qualCuriositasVeritatis :=
        { simpliciter := fun r => r = ratio_CognitioVeritatis
          secundumQuid := fun _ _ => petrusViator = paulusViator } }
  have hMut : MUT_q167_a1_TruthPerSeEvil M_counter :=
    ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q167_a1_TruthPerSeEvil_refuted M_counter hB hMut⟩

/-! ### Mutant 4: Rigorist Prohibition of All Play (`ST II-II, q. 168, a. 2`) -/

/-- Rigorist objection claiming all play (*ludus*) is illicit and cannot fall under moral virtue. -/
def OBJ_q168_a2_AllPlayIllicit (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q168_a2_omnisLudusEstIllicitusEtSineVirtute ∧
  ¬ M.q168_a2_virtusEutrapeliaCircaActionesLudi

theorem OBJ_q168_a2_AllPlayIllicit_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q168_a2_AllPlayIllicit M := by
  intro M hB hMut
  exact (thm_II_II_q168_a2 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_q168_a2_AllPlayIllicit_counterfeit_sat :
    ∃ M_counter, OBJ_q168_a2_AllPlayIllicit M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q165_Q169_DeTemperantiaState :=
    { counterfeitBaseState with
      q168_a2_omnisLudusEstIllicitusEtSineVirtute := petrusViator ≠ paulusViator
      q168_a2_virtusEutrapeliaCircaActionesLudi := petrusViator = paulusViator }
  have hMut : OBJ_q168_a2_AllPlayIllicit M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q168_a2_AllPlayIllicit_refuted M_counter hB hMut⟩

/-! ### Mutant 5: Defect of Mirth Never Sinful (`ST II-II, q. 168, a. 4`) -/

/-- Counter-position claiming defect of play (*duritia*) is never a sin against reason. -/
def MUT_q168_a4_DefectOfMirthSinless (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q168_a4_defectusLudiNunquamEstPeccatum ∧
  ¬ M.q168_a4_peccatumExDefectuLudiDuritia

theorem MUT_q168_a4_DefectOfMirthSinless_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q168_a4_DefectOfMirthSinless M := by
  intro M hB hMut
  exact (thm_II_II_q168_a4 M hB).2.2.2.1 hMut.1

theorem MUT_q168_a4_DefectOfMirthSinless_counterfeit_sat :
    ∃ M_counter, MUT_q168_a4_DefectOfMirthSinless M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q165_Q169_DeTemperantiaState :=
    { counterfeitBaseState with
      q168_a4_defectusLudiNunquamEstPeccatum := petrusViator ≠ paulusViator
      q168_a4_peccatumExDefectuLudiDuritia := petrusViator = paulusViator }
  have hMut : MUT_q168_a4_DefectOfMirthSinless M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q168_a4_DefectOfMirthSinless_refuted M_counter hB hMut⟩

/-! ### Mutant 6: Unqualified Mortal Sin in Female Adornment (`ST II-II, q. 169, a. 2`) -/

/-- Rigorist counter-position collapsing `secundumQuid` into `simpliciter` mortal sin for female adornment. -/
def OBJ_q169_a2_AdornmentAlwaysMortal (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q169_a2_ornatusMulierumSemperPeccatumMortale ∧
  M.q169_a2_gravitasOrdnatusOrdinati = .peccatumMortale ∧
  M.qualOrnatusMulierum.simpliciter ratio_OrnatusMulierumPeccatumMortale

theorem OBJ_q169_a2_AdornmentAlwaysMortal_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q169_a2_AdornmentAlwaysMortal M := by
  intro M hB hMut
  exact (thm_II_II_q169_a2 M hB).2.2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q169_a2_AdornmentAlwaysMortal_counterfeit_sat :
    ∃ M_counter, OBJ_q169_a2_AdornmentAlwaysMortal M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q165_Q169_DeTemperantiaState :=
    { counterfeitBaseState with
      q169_a2_ornatusMulierumSemperPeccatumMortale := petrusViator ≠ paulusViator
      q169_a2_gravitasOrdnatusOrdinati := .peccatumMortale
      qualOrnatusMulierum :=
        { simpliciter := fun r => r = ratio_OrnatusMulierumPeccatumMortale
          secundumQuid := fun _ _ => petrusViator = paulusViator } }
  have hMut : OBJ_q169_a2_AdornmentAlwaysMortal M_counter :=
    ⟨omega0_non_trivial_agents, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q169_a2_AdornmentAlwaysMortal_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q165_Q169_DeTemperantiaMutants
