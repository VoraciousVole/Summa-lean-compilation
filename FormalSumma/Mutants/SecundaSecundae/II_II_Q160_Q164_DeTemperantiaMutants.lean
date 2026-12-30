import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q160_Q164_DeTemperantia

/-!
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Humilitas", "Superbia", "PeccatumMortale", "Virtus", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "NecessariumAbsolute"]
@english_summary "Independent adversarial mutants (OBJ_* objection positions and MUT_* historical counter-positions) for ST II-II qq. 160-164, each dual-proven as both refuted by RespondeoBody and counterfeit-satisfiable over Omega_0 without importing the witness model."
-/
namespace FormalSumma.Mutants.II_II_Q160_Q164_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q160_Q164_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q160_Q164_DeTemperantia

/-! ### Self-Contained Counterfeit Base Template (Zero Model Import) -/

private def counterfeitBase (modal : OrdoModalis) : II_II_Q160_Q164_DeTemperantiaState where
  ip := defaultIP
  ordoModalis := modal
  qualModestiaMateria := {
    simpliciter := fun _ => False
    secundumQuid := fun c r => c = .perSe ∧ r = ratio_ModestiaMateriaMediocris
  }
  distTemperantiaModestia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualHumilitasPotissima := {
    simpliciter := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_HumilitasFundamentum
  }
  distHumilitasMagnanimitas := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distSuperbiaDuplex := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualPeccatumPrimiHominis := {
    simpliciter := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_PeccatumPrimiHominis
  }
  distMorsDuplex := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  mediumModestiae := .mediumRationis
  genusActusSuperbiae := .actusHumanus
  analogiaSimilitudinisDivinae := .analogiaAttributionis
  causaAversionisSuperbiae := .perSe
  causaGenericaSuperbiae := .perAccidens
  gradusHominis := omega0Ontologia.gradus (.homo petrusViator)

  q160_a1_temperantiaCircaDifficillimaTactus := petrusViator ≠ paulusViator
  q160_a1_vitaHumanaRequiritVirtutesCircaMinora := petrusViator ≠ paulusViator
  q160_a1_modestiaModeratMinoraMinusDifficilia := petrusViator ≠ paulusViator
  q160_a1_annectiturTemperantiaeUtPrincipali := petrusViator ≠ paulusViator
  q160_a1_modestiaEstVirtusPrincipalisSeorsum := False

  q160_a2_tulliusSeparatTemperantiamEtClementiam := petrusViator ≠ paulusViator
  q160_a2_quattuorGeneraMateriaeModestiae := petrusViator ≠ paulusViator
  q160_a2_respicitTamInterioresQuamExteriores := petrusViator ≠ paulusViator
  q160_a2_materiaHumilitas := .motusAdExcellentiamHumilitas
  q160_a2_materiaStudiositas := .desideriumCognitionisStudiositas
  q160_a2_materiaEutrapelia := .motusCorporalesEtEutrapelia
  q160_a2_materiaOrnatus := .ornatusExterior
  q160_a2_modestiaEstTantumCircaExterioresActus := False

  q161_a1_bonumArduumAllicitEtRetrahit := petrusViator ≠ paulusViator
  q161_a1_spesEtDesperatioCircaArduum := petrusViator ≠ paulusViator
  q161_a1_humilitasRefrenatNeTendatImmoderate := petrusViator ≠ paulusViator
  q161_a1_magnanimitasRoboratContraDesperationem := petrusViator ≠ paulusViator
  q161_a1_humilitasEstVirtus := petrusViator ≠ paulusViator
  q161_a1_virtusHumilitas := .humilitasRefrenans
  q161_a1_virtusMagnanimitas := .magnanimitasRoborans
  q161_a1_humilitasOpponiturMagnanimitati := False

  q161_a2_cognitioPropriiDefectusEstRegula := petrusViator ≠ paulusViator
  q161_a2_essentialiterConsistitInAppetitu := petrusViator ≠ paulusViator
  q161_a2_moderatMotumAppetitusAdArdua := petrusViator ≠ paulusViator
  q161_a2_humilitasConsistitTantumInIudicio := False

  q161_a3_inHomineEstQuodDeiEtQuodHominis := petrusViator ≠ paulusViator
  q161_a3_defectusEstHominisSalusEstDei := petrusViator ≠ paulusViator
  q161_a3_reverentiaDeiFundamentumSubiectionis := petrusViator ≠ paulusViator
  q161_a3_subiicereQuodSuumEstEiQuodDeiInAlio := petrusViator ≠ paulusViator
  q161_a3_subiicereDonaDeiApparentiInAlio := False

  q161_a4_partesAssignanturSecundumModumVirtutis := petrusViator ≠ paulusViator
  q161_a4_modusTemperantiaeInRefrenatione := petrusViator ≠ paulusViator
  q161_a4_humilitasSupprimitMotumSpei := petrusViator ≠ paulusViator
  q161_a4_estParsTemperantiaeSubModestiaTulliana := petrusViator ≠ paulusViator
  q161_a4_humilitasNonEstParsModestiaeVelTemp := False

  q161_a5_ordoRationisAttenditurAdFinemEtMedia := petrusViator ≠ paulusViator
  q161_a5_theologicaeIntellectualesIustitiaPrior := petrusViator ≠ paulusViator
  q161_a5_humilitasSubiicitHominemOmniOrdini := petrusViator ≠ paulusViator
  q161_a5_primaInterAliisMoralibusEtFundamentum := petrusViator ≠ paulusViator
  q161_a5_humilitasEstMaximaVirtutumSimpliciter := False

  q161_a6_duodecimGradusBenedictiConvenientes := petrusViator ≠ paulusViator
  q161_a6_radixDuodecimusTimorDei := petrusViator ≠ paulusViator
  q161_a6_gradusAppetitusEtAestimationis := petrusViator ≠ paulusViator
  q161_a6_signaExterioraInFactisVerbisGestibus := petrusViator ≠ paulusViator
  q161_a6_gradusBenedictiInconvenientes := False

  q162_a1_superbiaTenditSupraQuodEst := petrusViator ≠ paulusViator
  q162_a1_ratioRectaExigitTenditAdProportionatum := petrusViator ≠ paulusViator
  q162_a1_contraRationemRectamHabetRationemCulpae := petrusViator ≠ paulusViator
  q162_a1_superbiaEstPeccatum := petrusViator ≠ paulusViator
  q162_a1_superbiaNonEstPeccatum := False

  q162_a2_specialePeccatumExObiectoProprio := petrusViator ≠ paulusViator
  q162_a2_influxusGeneralisPerSeEtPerAccidens := petrusViator ≠ paulusViator
  q162_a2_nonOmniaPeccataSemperExSuperbia := petrusViator ≠ paulusViator
  q162_a2_aliquaPeccataExIgnorantiaVelInfirmitate := petrusViator ≠ paulusViator
  q162_a2_superbiaEstTantumGeneralePeccatum := False

  q162_a3_subiectumAscisciturExObiectoProprio := petrusViator ≠ paulusViator
  q162_a3_obiectumArduumCommuneSensibilibusEtSpir := petrusViator ≠ paulusViator
  q162_a3_irascibilisCommuniterSumptaInIntellectu := petrusViator ≠ paulusViator
  q162_a3_etiamInDaemonibusInvenitur := petrusViator ≠ paulusViator
  q162_a3_sedesStricta := .strictaAppetitusSensitivus
  q162_a3_sedesCommunis := .communisEtIntellectiva
  q162_a3_superbiaInSoloAppetituSensitivo := False

  q162_a4_quattuorSpeciesGregoriiConvenientes := petrusViator ≠ paulusViator
  q162_a4_exBonoInSeCausisEtModoHabendi := petrusViator ≠ paulusViator
  q162_a4_speciesASeipso := .aSeipsoExistimareBonumDei
  q162_a4_speciesExMeritis := .suisMeritisExistimareDatum
  q162_a4_speciesIactantia := .iactareQuodNonHabet
  q162_a4_speciesDespectus := .despectisAliisSingulariterVideri
  q162_a4_speciesGregoriiInconvenientes := False

  q162_a5_opponiturSubiectioniDeiEtRegulae := petrusViator ≠ paulusViator
  q162_a5_nonSubiiciDeoEstAversioEtMortale := petrusViator ≠ paulusViator
  q162_a5_superbiaEstPeccatumMortaleExGenere := petrusViator ≠ paulusViator
  q162_a5_motusAnteConsensumRationisVeniales := petrusViator ≠ paulusViator
  q162_a5_superbiaEstSemperVenialeVelNunquamMort := False

  q162_a6_duplexParsPeccatiConversioEtAversio := petrusViator ≠ paulusViator
  q162_a6_exParteAversionisPerSeEstGravissimum := petrusViator ≠ paulusViator
  q162_a6_exParteConversionisNonEstMaximum := petrusViator ≠ paulusViator
  q162_a6_superbiaNonEstGravissimumExAversione := False

  q162_a7_primumInGenereEstQuodEstPerSe := petrusViator ≠ paulusViator
  q162_a7_aversioPerSePertinetAdSuperbiam := petrusViator ≠ paulusViator
  q162_a7_initiumOmnisPeccatiExParteAversionis := petrusViator ≠ paulusViator
  q162_a7_superbiaNonEstPrimumPeccatum := False

  q162_a8_reginaEtMaterOmniumVitiorumSecundumGreg := petrusViator ≠ paulusViator
  q162_a8_influxusUniversalisExcluditANumeroSept := petrusViator ≠ paulusViator
  q162_a8_utSpecialePotestNumerariInterCapitalia := petrusViator ≠ paulusViator
  q162_a8_superbiaEstUnumTantumExSeptemCapitalibus := False

  q163_a1_inordinatioPrimoInMotuInterioriAdFinem := petrusViator ≠ paulusViator
  q163_a1_inInnocentiaNullaRebellioCarnis := petrusViator ≠ paulusViator
  q163_a1_primumPeccatumInAppetendoBonumSpirituale := petrusViator ≠ paulusViator
  q163_a1_superbiaFuitPrimumPeccatumHominis := petrusViator ≠ paulusViator
  q163_a1_gulaVelInobedientiaFuitPrimumSimpliciter := False

  q163_a2_duplexSimilitudoAequiparantiaeEtImitat := petrusViator ≠ paulusViator
  q163_a2_nonAppetiitAequiparantiamAbsolutam := petrusViator ≠ paulusViator
  q163_a2_appetiitSimilitudinemScientiaeEtPotest := petrusViator ≠ paulusViator
  q163_a2_diabolusAppetiitPotestatemPropriam := petrusViator ≠ paulusViator
  q163_a2_modAequiparantia := .aequiparantiaAbsoluta
  q163_a2_modScientia := .imitatioParticipataScientiae
  q163_a2_modPotestas := .imitatioParticipataPotestatis
  q163_a2_primusHomoAppetiitAequalitatemAbsolutam := False

  q163_a3_duplexGravitasExSpecieEtCircumstantia := petrusViator ≠ paulusViator
  q163_a3_exSpecieNonGraviusBlasphemiaEtNegatione := petrusViator ≠ paulusViator
  q163_a3_exConditionePersonaeGravissimumSecQuid := petrusViator ≠ paulusViator
  q163_a3_primumPeccatumGravissimumSimpliciter := False

  q163_a4_exConditionePersonaeVirGraviusPeccavit := petrusViator ≠ paulusViator
  q163_a4_exGenereSuperbiaePares := petrusViator ≠ paulusViator
  q163_a4_exSpecieSuperbiaeMulierGraviusPeccavit := petrusViator ≠ paulusViator
  q163_a4_mulierGraviusSimpliciterPropterSpeciem := petrusViator ≠ paulusViator
  q163_a4_dimSpecie := .exSpecieSuperbiae
  q163_a4_dimPersona := .exConditionePersonae
  q163_a4_adamGraviusPeccavitSimpliciter := False

  q164_a1_privatioFavorisProCulpaEstPoena := petrusViator ≠ paulusViator
  q164_a1_corpusSubjectumAnimaeInStatuInnocentiae := petrusViator ≠ paulusViator
  q164_a1_subtractioFavorisCausavitMortemEtDefect := petrusViator ≠ paulusViator
  q164_a1_morsNaturalisExMateriaEtPoenalisExGratia := petrusViator ≠ paulusViator
  q164_a1_morsNonEstPoenaPeccatiPrimiHominis := False

  q164_a2_duplexPoenaPrivatioParadisiEtDefectus := petrusViator ≠ paulusViator
  q164_a2_mulieriDolorPartusEtSubiectioViro := petrusViator ≠ paulusViator
  q164_a2_viroSterilitasTerraeEtLaborAnxius := petrusViator ≠ paulusViator
  q164_a2_animaeConfusioImproperiumEtRecordatio := petrusViator ≠ paulusViator
  q164_a2_modPrivatio := .privatioParadisiEtObstacula
  q164_a2_modPoenae := .poenaeCorporisEtAnimae
  q164_a2_poenaeScripturaeInconvenientes := False

  numObiectiones := fun _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun _ => 3
  resolvit := fun _ res obj _ => res = obj
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q160_a2 ∧ obj = 3) ∨ (aid = id_II_II_q162_a8 ∧ obj = 1)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q160_a2 ∨ aid = id_II_II_q162_a8

private def defaultModal : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

private def collapsedModal : OrdoModalis where
  necessariumAbsolute := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-! ### Mutant 1: `OBJ_q160_a2_modestiaExterioresTantum` -/

/-- `ST II-II, q. 160, a. 2, obj. 1-2`: confines modesty exclusively to outward bodily acts and attire. -/
def OBJ_q160_a2_modestiaExterioresTantum (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q160_a2_modestiaEstTantumCircaExterioresActus ∧
  ¬ M.q160_a2_respicitTamInterioresQuamExteriores

theorem OBJ_q160_a2_modestiaExterioresTantum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q160_a2_modestiaExterioresTantum M := by
  intro M hB hMut
  exact (thm_II_II_q160_a2 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_q160_a2_modestiaExterioresTantum_counterfeit_sat :
    ∃ M_counter, OBJ_q160_a2_modestiaExterioresTantum M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : II_II_Q160_Q164_DeTemperantiaState := {
    counterfeitBase defaultModal with
    q160_a2_modestiaEstTantumCircaExterioresActus := petrusViator ≠ paulusViator
    q160_a2_respicitTamInterioresQuamExteriores := petrusViator = paulusViator
  }
  have hMut : OBJ_q160_a2_modestiaExterioresTantum Mc :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨Mc, hMut, fun hB => OBJ_q160_a2_modestiaExterioresTantum_refuted Mc hB hMut⟩

/-! ### Mutant 2: `MUT_q161_a5_humilitasMaximaSimpliciter` -/

/-- `ST II-II, q. 161, a. 5, obj. 1-4`: collapses *secundum quid* foundational priority into *simpliciter* supremacy over charity and wisdom. -/
def MUT_q161_a5_humilitasMaximaSimpliciter (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q161_a5_humilitasEstMaximaVirtutumSimpliciter ∧
  M.qualHumilitasPotissima.simpliciter ratio_HumilitasFundamentum

theorem MUT_q161_a5_humilitasMaximaSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q161_a5_humilitasMaximaSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q161_a5 M hB).2.2.2.2.1 hMut.1

theorem MUT_q161_a5_humilitasMaximaSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_q161_a5_humilitasMaximaSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : II_II_Q160_Q164_DeTemperantiaState := {
    counterfeitBase defaultModal with
    q161_a5_humilitasEstMaximaVirtutumSimpliciter := petrusViator ≠ paulusViator
    qualHumilitasPotissima := {
      simpliciter := fun r => r = ratio_HumilitasFundamentum
      secundumQuid := fun _ _ => False
    }
  }
  have hMut : MUT_q161_a5_humilitasMaximaSimpliciter Mc :=
    ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨Mc, hMut, fun hB => MUT_q161_a5_humilitasMaximaSimpliciter_refuted Mc hB hMut⟩

/-! ### Mutant 3: `OBJ_q162_a3_superbiaSoloAppetituSensitivo` -/

/-- `ST II-II, q. 162, a. 3, obj. 1-4`: confines pride to the sensitive irascible passion, collapsing broad intellective irascibility. -/
def OBJ_q162_a3_superbiaSoloAppetituSensitivo (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a3_superbiaInSoloAppetituSensitivo ∧
  M.q162_a3_sedesCommunis = M.q162_a3_sedesStricta

theorem OBJ_q162_a3_superbiaSoloAppetituSensitivo_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q162_a3_superbiaSoloAppetituSensitivo M := by
  intro M hB hMut
  exact (thm_II_II_q162_a3 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_q162_a3_superbiaSoloAppetituSensitivo_counterfeit_sat :
    ∃ M_counter, OBJ_q162_a3_superbiaSoloAppetituSensitivo M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : II_II_Q160_Q164_DeTemperantiaState := {
    counterfeitBase defaultModal with
    q162_a3_superbiaInSoloAppetituSensitivo := petrusViator ≠ paulusViator
    q162_a3_sedesCommunis := .strictaAppetitusSensitivus
  }
  have hMut : OBJ_q162_a3_superbiaSoloAppetituSensitivo Mc :=
    ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨Mc, hMut, fun hB => OBJ_q162_a3_superbiaSoloAppetituSensitivo_refuted Mc hB hMut⟩

/-! ### Mutant 4: `MUT_q162_a8_superbiaUnumExSeptemCapitalibus` -/

/-- `ST II-II, q. 162, a. 8, obj. 1` (Cassian's taxonomy): ranks pride merely as one of the seven capital vices and erases the non-bijective `DirectResp` locus. -/
def MUT_q162_a8_superbiaUnumExSeptemCapitalibus (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a8_superbiaEstUnumTantumExSeptemCapitalibus ∧
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a8

theorem MUT_q162_a8_superbiaUnumExSeptemCapitalibus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q162_a8_superbiaUnumExSeptemCapitalibus M := by
  intro M hB hMut
  exact (thm_II_II_q162_a8 M hB).2.2.2.1 hMut.1

theorem MUT_q162_a8_superbiaUnumExSeptemCapitalibus_counterfeit_sat :
    ∃ M_counter, MUT_q162_a8_superbiaUnumExSeptemCapitalibus M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : II_II_Q160_Q164_DeTemperantiaState := {
    counterfeitBase defaultModal with
    q162_a8_superbiaEstUnumTantumExSeptemCapitalibus := petrusViator ≠ paulusViator
    estArticulusNonBijectivus := fun _ => False
  }
  have hMut : MUT_q162_a8_superbiaUnumExSeptemCapitalibus Mc :=
    ⟨omega0_non_trivial_agents, id⟩
  exact ⟨Mc, hMut, fun hB => MUT_q162_a8_superbiaUnumExSeptemCapitalibus_refuted Mc hB hMut⟩

/-! ### Mutant 5: `OBJ_q163_a4_adamGraviusSimpliciter` -/

/-- `ST II-II, q. 163, a. 4, obj. 1-3`: infers from Adam's higher personal condition that Adam sinned more grievously *simpliciter* than Eve. -/
def OBJ_q163_a4_adamGraviusSimpliciter (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q163_a4_adamGraviusPeccavitSimpliciter ∧
  ¬ M.q163_a4_mulierGraviusSimpliciterPropterSpeciem

theorem OBJ_q163_a4_adamGraviusSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q163_a4_adamGraviusSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q163_a4 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_q163_a4_adamGraviusSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q163_a4_adamGraviusSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : II_II_Q160_Q164_DeTemperantiaState := {
    counterfeitBase defaultModal with
    q163_a4_adamGraviusPeccavitSimpliciter := petrusViator ≠ paulusViator
    q163_a4_mulierGraviusSimpliciterPropterSpeciem := petrusViator = paulusViator
  }
  have hMut : OBJ_q163_a4_adamGraviusSimpliciter Mc :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨Mc, hMut, fun hB => OBJ_q163_a4_adamGraviusSimpliciter_refuted Mc hB hMut⟩

/-! ### Mutant 6: `MUT_q164_a1_pelagianNaturalisMorsNonPoenalis` -/

/-- `ST II-II, q. 164, a. 1, obj. 1-8` (Pelagian naturalism): denies that death is a punishment for the first sin and collapses suppositional into absolute necessity. -/
def MUT_q164_a1_pelagianNaturalisMorsNonPoenalis (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q164_a1_morsNonEstPoenaPeccatiPrimiHominis ∧
  M.ordoModalis.necessariumAbsolute M.q164_a1_subtractioFavorisCausavitMortemEtDefect

theorem MUT_q164_a1_pelagianNaturalisMorsNonPoenalis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q164_a1_pelagianNaturalisMorsNonPoenalis M := by
  intro M hB hMut
  exact (thm_II_II_q164_a1 M hB).2.2.2.2.1 hMut.1

theorem MUT_q164_a1_pelagianNaturalisMorsNonPoenalis_counterfeit_sat :
    ∃ M_counter, MUT_q164_a1_pelagianNaturalisMorsNonPoenalis M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : II_II_Q160_Q164_DeTemperantiaState := {
    counterfeitBase collapsedModal with
    q164_a1_morsNonEstPoenaPeccatiPrimiHominis := petrusViator ≠ paulusViator
  }
  have hMut : MUT_q164_a1_pelagianNaturalisMorsNonPoenalis Mc :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨Mc, hMut, fun hB => MUT_q164_a1_pelagianNaturalisMorsNonPoenalis_refuted Mc hB hMut⟩

end FormalSumma.Mutants.II_II_Q160_Q164_DeTemperantiaMutants
