import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q155_Q159_DeTemperantia

/-!
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Clementia", "Mansuetudo", "Ira", "Crudelitas", "Saevitia", "Electio", "Habitus", "Virtus", "Vitium", "PeccatumMortale"]
@english_summary "Independent adversarial verifier for ST II-II qq. 155-159 defining 6 objection and historical counter-position mutants (OBJ_*/MUT_*) with dual refutation and counterfeit-satisfiability proofs without importing the Model."
-/
namespace FormalSumma.Mutants.II_II_Q155_Q159_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q155_Q159_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia

/-- Local counterfeit baseline state grounded in `Ω₀` (independent of the Model file). -/
private def counterfeitBase :
    FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.II_II_Q155_Q159_DeTemperantiaState where
  ip := defaultIP
  ordoModalis :=
    { necessariumAbsolute := fun _ => False
      necessariumExSuppositione := fun _ => False
      conveniens := fun p => p
      possibile := fun p => p
      abs_impl_supp := fun _ h => h
      supp_impl_poss := fun _ h => False.elim h
      conv_impl_poss := fun _ h => h }
  qualContinentiaSecundumQuid :=
    { simpliciter := fun _ => False
      secundumQuid := fun c _ => c = CausalitasModus.perAccidens }
  distContinentiaDuplex :=
    { idemRe := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  qualIncontinentiaSimilitudinis :=
    { simpliciter := fun _ => False
      secundumQuid := fun c _ => c = CausalitasModus.perAccidens }
  distClementiaMansuetudo :=
    { idemRe := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  qualPraecellentiaMansuetudinis :=
    { simpliciter := fun _ => False
      secundumQuid := fun m _ => m = MediumVirtutis.mediumRationis }
  qualIraUtMalum :=
    { simpliciter := fun _ => False
      secundumQuid := fun c _ => c = CausalitasModus.perAccidens }
  relIustaVindicta :=
    { ipsaResIusta := fun _ => True
      ratioIuris := fun _ _ => True
      species := fun _ => SpeciesIuris.iusNaturale
      estAlteritas := fun _ => True }
  distCrudelitasSaevitia :=
    { idemRe := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  genusActusContinentiae := .actusHumanus
  causaIncontinentiaeAnima := .perSe
  causaIncontinentiaeCorpus := .perAccidens
  mediumMansuetudinis := .mediumRationis
  gradusCrudelitatis := omega0Ontologia.gradus (.homo petrusViator)
  gradusSaevitiae := omega0Ontologia.gradus .panisSubstantia

  q155_a1_duplexSignificatioContinentiae := True
  q155_a1_perfectaVirginitasEtViduitasEstVirtus := True
  q155_a1_aristotelicaResistentiaMixtumEst := True
  q155_a1_largiusPrincipiumLaudabiliumVirtusEst := True
  q155_a1_sigPerfecta := .abstinentiaVenereaPerfecta
  q155_a1_sigResistentia := .resistentiaConcupiscentiisPravis
  q155_a1_resistentiaEstVirtusMoralisPerfecta := False

  q155_a2_refrenatPassionesImpellentes := True
  q155_a2_inclinationesNaturalesPrincipia := True
  q155_a2_materiaPropriaDelectationesTactus := True
  q155_a2_conservatioIndividuiEtSpeciei := True
  q155_a2_circatimoremetDivitiasSecundumQuid := True
  q155_a2_timorEtDivitiaeMateriaPropria := False

  q155_a3_concupiscibilisSimilisInUtroque := True
  q155_a3_ratioRectaInUtroqueExtraPassionem := True
  q155_a3_differentiaPrimaInElectione := True
  q155_a3_subiectumEstVoluntas := True
  q155_a3_subiectumContinentiae := .voluntasPerElectionem
  q155_a3_subiectumEstVisConcupiscibilis := False

  q155_a4_cessatioVenereaPotiorTemperantiaSimpliciter := True
  q155_a4_temperantiaPotiorResistentia := True
  q155_a4_appetitusSensitivusEdomitusInTemperato := True
  q155_a4_continentiaAdTemperantiamUtImperfectum := True
  q155_a4_resistentiaPotiorTemperantia := False

  q156_a1_corpusSolamOccasionemPraestat := True
  q156_a1_duranteUsuRationisPotestResistere := True
  q156_a1_amentiaTollitRationemIncontinentiae := True
  q156_a1_causaPerSeExParteAnimae := True
  q156_a1_impetuositasEtDebilitasModi := True
  q156_a1_modusImpetuositas := .impetuositasPraevolatio
  q156_a1_modusDebilitas := .debilitasPostConsilium
  q156_a1_corpusEstCausaPerSeIncontinentiae := False

  q156_a2_proprieEtSimpliciterEstPeccatum := True
  q156_a2_recessusARationeEtTurpesDelectationes := True
  q156_a2_secundumQuidHonorumEtDivitiarumPeccatum := True
  q156_a2_secundumSimilitudinemVirtutumNonPeccatum := True
  q156_a2_gradusSimpliciter := .proprieEtSimpliciterTactus
  q156_a2_gradusSecundumQuid := .proprieSedSecundumQuidBona
  q156_a2_gradusSimilitudinis := .secundumSimilitudinemVirtutes
  q156_a2_incontinentiaVirtutumEstPeccatum := False

  q156_a3_peccatumPraecipueInVoluntate := True
  q156_a3_intemperatusEligitExHabituNonPoenitet := True
  q156_a3_incontinensExPassioneTranseuntePoenitet := True
  q156_a3_intemperatusMultoPeiorIncontinente := True
  q156_a3_incontinensGraviusPeccatIntemperato := False

  q156_a4_exPartePassionisConcupiscentiaTurpior := True
  q156_a4_iraParticipatAliqualiterRatione := True
  q156_a4_iraOperaturManifesteEtExTristitia := True
  q156_a4_exParteMaliConsequentisIraPlerumqueGravior := True
  q156_a4_incontinensIraeTurpiorExPartePassionis := False

  q157_a1_virtutesPassionumEtActionumConcurrunt := True
  q157_a1_mansuetudoMitigatPassionemIrae := True
  q157_a1_clementiaModeratExterioremPunitionem := True
  q157_a1_differuntSpecieClementiaEtMansuetudo := True
  q157_a1_clementiaEtMansuetudoPenitusIdem := False

  q157_a2_ratioVirtutisSubjectioAppetitusRationi := True
  q157_a2_clementiaEtMansuetudoSubdunturRationi := True
  q157_a2_utraqueEstVirtusMoralis := True
  q157_a2_compatibilisCumSeveritateRationali := True
  q157_a2_nequeClementiaNequeMansuetudoVirtus := False

  q157_a3_partesAssignanturSecundumModumVirtutis := True
  q157_a3_modusTemperantiaeInRefrenatione := True
  q157_a3_utraqueEstParsPotentialisTemperantiae := True
  q157_a3_clementiaDiffertAbEpieikeia := True
  q157_a3_nonSuntPartesTemperantiae := False

  q157_a4_nonSuntPotissimaeSimpliciter := True
  q157_a4_meliusConsequiBonumQuamCarereMalo := True
  q157_a4_mansuetudoFacitHominemCompotemSui := True
  q157_a4_clementiaAcceditAdCaritatem := True
  q157_a4_clementiaEtMansuetudoPotissimaeSimpliciter := False

  q158_a1_iraEstPassioAppetitusSensitivi := True
  q158_a1_malumInPassioneExSpecieVelQuantitate := True
  q158_a1_vindictaPotestBeneEtMaleAppeti := True
  q158_a1_irasciSecundumRationemRectamLaudabile := True
  q158_a1_irasciSemperIllicitumEtMalum := False

  q158_a2_iraPerZelumSecundumOrdinemRationis := True
  q158_a2_iraPerVitiumContraOrdinemInObiecto := True
  q158_a2_immoderatusModusNonAbsquePeccato := True
  q158_a2_iraNunquamEstPeccatum := False

  q158_a3_iniustaVindictaMortaleExGenere := True
  q158_a3_venialePropterImperfectionemActus := True
  q158_a3_inordinatioModiVenialisExGenere := True
  q158_a3_mortalisSiExcidatADilectioneDeiEtProximi := True
  q158_a3_omnisIraEstPeccatumMortale := False

  q158_a4_odiumEtInvidiaGravioraQuamIraInObiecto := True
  q158_a4_concupiscentiaGraviorQuamIraAbsolute := True
  q158_a4_iraHabetExcellentiamInVehementiaModi := True
  q158_a4_iraEstGravissimumPeccatorumSimpliciter := False

  q158_a5_acutiExOrigineCitoIrascuntur := True
  q158_a5_amariExDiuturnaMemoriaIniuriae := True
  q158_a5_difficilesObstinatoAppetituVindictae := True
  q158_a5_speciesAcuti := .acutiCitoIrascentes
  q158_a5_speciesAmari := .amariMemoriaIniuriae
  q158_a5_speciesDifficiles := .difficilesObstinatiInVindicta
  q158_a5_amariEtDifficilesSuntIdem := False

  q158_a6_vitiumCapitaleExQuoMultaVitiaOriuntur := True
  q158_a6_obiectumAllicitSubRationeIustiEtHonesti := True
  q158_a6_impetusPraecipitatMentemAdInordinata := True
  q158_a6_iraEstVitiumCapitale := True
  q158_a6_iraNonEstVitiumCapitale := False

  q158_a7_inCordeIndignatioEtTumorMentis := True
  q158_a7_inOreClamorBlasphemiaEtContumelia := True
  q158_a7_inFactoRixaeOmniaNocumenta := True
  q158_a7_sedesCordis := .inCorde
  q158_a7_sedesOris := .inOre
  q158_a7_sedesFacti := .inFacto
  q158_a7_filiaIndignatio := .indignatio
  q158_a7_filiaRixae := .rixae
  q158_a7_sexFiliaeInconvenienterAssignantur := False

  q158_a8_defectusSimplicisMotusVoluntatisPeccatum := True
  q158_a8_motusSensitivusConsequiturVoluntarium := True
  q158_a8_defectusPassionisIraeExConsequentiVitiosus := True
  q158_a8_defectusIraeNunquamEstVitiosus := False

  q159_a1_crudelitasACruditateContraDulcedinem := True
  q159_a1_atrocitasAnimiInExigendisPoenis := True
  q159_a1_directeOpponiturClementiae := True
  q159_a1_differtAbImmisericordiaEtIniustitia := True
  q159_a1_crudelitasNonOpponiturClementiae := False

  q159_a2_saevitiaNonConsideratCulpamSedCruciatum := True
  q159_a2_saevitiaContineturSubBestialitate := True
  q159_a2_crudelitasAttenditCulpamSedExceditModum := True
  q159_a2_differuntUtMalitiaHumanaABestialitate := True
  q159_a2_crudelitasEtSaevitiaSuntIdem := False

  numObiectiones := fun a =>
    if a.stId == "II-II.q155.a2" then 5
    else if a.stId == "II-II.q158.a1" || a.stId == "II-II.q158.a2" then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun a =>
    if a.stId == "II-II.q155.a2" then 5
    else if a.stId == "II-II.q158.a1" || a.stId == "II-II.q158.a2" then 4
    else 3
  resolvit := fun _ i j _ => i = j
  directeResponsus := fun _ _ => True
  estArticulusNonBijectivus := fun _ => False

/-! ### Adversarial Objection & Counter-Position Mutants (`OBJ_*` / `MUT_*`) -/

/-- `ST II-II, q. 155, a. 3` objection mutant: claims continence resides in the concupiscible power rather than the will. -/
def OBJ_q155_a3_ContinentiaInConcupiscibili
    (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q155_a3_subiectumContinentiae = .visConcupiscibilis ∧
  M.q155_a3_subiectumEstVisConcupiscibilis

theorem OBJ_q155_a3_ContinentiaInConcupiscibili_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M →
      ¬ OBJ_q155_a3_ContinentiaInConcupiscibili M := by
  intro M hB hM
  exact (thm_II_II_q155_a3 M hB).2.2.2.2.2.2.1 hM.2

theorem OBJ_q155_a3_ContinentiaInConcupiscibili_counterfeit_sat :
    ∃ M_counter, OBJ_q155_a3_ContinentiaInConcupiscibili M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M_counter := by
  let Mc : II_II_Q155_Q159_DeTemperantiaState :=
    { counterfeitBase with
      q155_a3_subiectumContinentiae := .visConcupiscibilis
      q155_a3_subiectumEstVisConcupiscibilis := True }
  have hM : OBJ_q155_a3_ContinentiaInConcupiscibili Mc := ⟨rfl, trivial⟩
  exact ⟨Mc, hM, fun hB => OBJ_q155_a3_ContinentiaInConcupiscibili_refuted Mc hB hM⟩

/-- `ST II-II, q. 156, a. 3` objection mutant: claims the incontinent sins more gravely than the intemperate. -/
def OBJ_q156_a3_IncontinensGraviusIntemperato
    (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q156_a3_incontinensGraviusPeccatIntemperato

theorem OBJ_q156_a3_IncontinensGraviusIntemperato_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M →
      ¬ OBJ_q156_a3_IncontinensGraviusIntemperato M := by
  intro M hB hM
  exact (thm_II_II_q156_a3 M hB).2.2.2.2.1 hM

theorem OBJ_q156_a3_IncontinensGraviusIntemperato_counterfeit_sat :
    ∃ M_counter, OBJ_q156_a3_IncontinensGraviusIntemperato M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M_counter := by
  let Mc : II_II_Q155_Q159_DeTemperantiaState :=
    { counterfeitBase with q156_a3_incontinensGraviusPeccatIntemperato := True }
  exact ⟨Mc, trivial, fun hB => OBJ_q156_a3_IncontinensGraviusIntemperato_refuted Mc hB trivial⟩

/-- `ST II-II, q. 157, a. 1` objection mutant: collapses clemency and meekness as wholly identical. -/
def OBJ_q157_a1_ClementiaEtMansuetudoIdem
    (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q157_a1_clementiaEtMansuetudoPenitusIdem

theorem OBJ_q157_a1_ClementiaEtMansuetudoIdem_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M →
      ¬ OBJ_q157_a1_ClementiaEtMansuetudoIdem M := by
  intro M hB hM
  exact (thm_II_II_q157_a1 M hB).2.2.2.2.1 hM

theorem OBJ_q157_a1_ClementiaEtMansuetudoIdem_counterfeit_sat :
    ∃ M_counter, OBJ_q157_a1_ClementiaEtMansuetudoIdem M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M_counter := by
  let Mc : II_II_Q155_Q159_DeTemperantiaState :=
    { counterfeitBase with q157_a1_clementiaEtMansuetudoPenitusIdem := True }
  exact ⟨Mc, trivial, fun hB => OBJ_q157_a1_ClementiaEtMansuetudoIdem_refuted Mc hB trivial⟩

/-- `ST II-II, q. 158, a. 1` historical counter-position (Stoics): claims being angry is always unlawful and evil. -/
def MUT_q158_a1_StoicIrasciSemperMalum
    (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a1_irasciSemperIllicitumEtMalum

theorem MUT_q158_a1_StoicIrasciSemperMalum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M →
      ¬ MUT_q158_a1_StoicIrasciSemperMalum M := by
  intro M hB hM
  exact (thm_II_II_q158_a1 M hB).2.2.2.2.1 hM

theorem MUT_q158_a1_StoicIrasciSemperMalum_counterfeit_sat :
    ∃ M_counter, MUT_q158_a1_StoicIrasciSemperMalum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M_counter := by
  let Mc : II_II_Q155_Q159_DeTemperantiaState :=
    { counterfeitBase with q158_a1_irasciSemperIllicitumEtMalum := True }
  exact ⟨Mc, trivial, fun hB => MUT_q158_a1_StoicIrasciSemperMalum_refuted Mc hB trivial⟩

/-- `ST II-II, q. 158, a. 3` rigorist counter-position: claims every movement of anger is a mortal sin. -/
def MUT_q158_a3_OmnisIraMortalis
    (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a3_omnisIraEstPeccatumMortale

theorem MUT_q158_a3_OmnisIraMortalis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M →
      ¬ MUT_q158_a3_OmnisIraMortalis M := by
  intro M hB hM
  exact (thm_II_II_q158_a3 M hB).2.2.2.2.1 hM

theorem MUT_q158_a3_OmnisIraMortalis_counterfeit_sat :
    ∃ M_counter, MUT_q158_a3_OmnisIraMortalis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M_counter := by
  let Mc : II_II_Q155_Q159_DeTemperantiaState :=
    { counterfeitBase with q158_a3_omnisIraEstPeccatumMortale := True }
  exact ⟨Mc, trivial, fun hB => MUT_q158_a3_OmnisIraMortalis_refuted Mc hB trivial⟩

/-- `ST II-II, q. 159, a. 2` objection mutant: collapses human cruelty and bestial savagery into the same vice. -/
def OBJ_q159_a2_CrudelitasEtSaevitiaIdem
    (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q159_a2_crudelitasEtSaevitiaSuntIdem

theorem OBJ_q159_a2_CrudelitasEtSaevitiaIdem_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M →
      ¬ OBJ_q159_a2_CrudelitasEtSaevitiaIdem M := by
  intro M hB hM
  exact (thm_II_II_q159_a2 M hB).2.2.2.2.1 hM

theorem OBJ_q159_a2_CrudelitasEtSaevitiaIdem_counterfeit_sat :
    ∃ M_counter, OBJ_q159_a2_CrudelitasEtSaevitiaIdem M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody M_counter := by
  let Mc : II_II_Q155_Q159_DeTemperantiaState :=
    { counterfeitBase with q159_a2_crudelitasEtSaevitiaSuntIdem := True }
  exact ⟨Mc, trivial, fun hB => OBJ_q159_a2_CrudelitasEtSaevitiaIdem_refuted Mc hB trivial⟩

end FormalSumma.Mutants.II_II_Q155_Q159_DeTemperantiaMutants
