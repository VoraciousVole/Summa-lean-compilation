import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q155_Q159_DeTemperantia

/-!
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Temperantia", "Clementia", "Mansuetudo", "Ira", "Crudelitas", "Saevitia", "Electio", "Habitus", "Virtus", "Vitium", "PeccatumMortale", "PeccatumVeniale", "Iustitia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Ratio", "Esse"]
@english_summary "Non-trivial Ω₀-grounded model witness for ST II-II qq. 155-159 (De temperantia: continentia, incontinentia, clementia, mansuetudo, ira, crudelitas) proving RespondeoBody consistency across all 22 bijective articles without hidden axioms."
-/
namespace FormalSumma.Models.II_II_Q155_Q159_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q155_Q159_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Virtus", "Ratio", "Esse"]
@english_summary "Non-triviality witness showing Ω₀ has at least two distinct rational agents (|D| > 1) and distinct ontological grades."
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .panisSubstantia := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · intro h; cases h

private def omega0PositiveProp : Prop :=
  petrusViator ∈ witnessUniverse.agents ∧
  petrusViator ≠ paulusViator ∧
  omega0Ontologia.habetPotentiamPass (.homo paulusViator)

private theorem omega0PositiveProp_holds : omega0PositiveProp := by
  refine ⟨?_, omega0_non_trivial_agents, fun h => EntitasUniversi.noConfusion h⟩
  simp [witnessUniverse, Ω₀]

private def omega0RefutedProp : Prop :=
  petrusViator = paulusViator

private theorem omega0RefutedProp_false : ¬ omega0RefutedProp :=
  omega0_non_trivial_agents

/-- Ω₀-grounded witness state satisfying every clause of `II_II_Q155_Q159_DeTemperantia.RespondeoBody`. -/
def witnessState :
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

  -- Quaestio 155
  q155_a1_duplexSignificatioContinentiae := omega0PositiveProp
  q155_a1_perfectaVirginitasEtViduitasEstVirtus := omega0PositiveProp
  q155_a1_aristotelicaResistentiaMixtumEst := omega0PositiveProp
  q155_a1_largiusPrincipiumLaudabiliumVirtusEst := omega0PositiveProp
  q155_a1_sigPerfecta := .abstinentiaVenereaPerfecta
  q155_a1_sigResistentia := .resistentiaConcupiscentiisPravis
  q155_a1_resistentiaEstVirtusMoralisPerfecta := omega0RefutedProp

  q155_a2_refrenatPassionesImpellentes := omega0PositiveProp
  q155_a2_inclinationesNaturalesPrincipia := omega0PositiveProp
  q155_a2_materiaPropriaDelectationesTactus := omega0PositiveProp
  q155_a2_conservatioIndividuiEtSpeciei := omega0PositiveProp
  q155_a2_circatimoremetDivitiasSecundumQuid := omega0PositiveProp
  q155_a2_timorEtDivitiaeMateriaPropria := omega0RefutedProp

  q155_a3_concupiscibilisSimilisInUtroque := omega0PositiveProp
  q155_a3_ratioRectaInUtroqueExtraPassionem := omega0PositiveProp
  q155_a3_differentiaPrimaInElectione := omega0PositiveProp
  q155_a3_subiectumEstVoluntas := omega0PositiveProp
  q155_a3_subiectumContinentiae := .voluntasPerElectionem
  q155_a3_subiectumEstVisConcupiscibilis := omega0RefutedProp

  q155_a4_cessatioVenereaPotiorTemperantiaSimpliciter := omega0PositiveProp
  q155_a4_temperantiaPotiorResistentia := omega0PositiveProp
  q155_a4_appetitusSensitivusEdomitusInTemperato := omega0PositiveProp
  q155_a4_continentiaAdTemperantiamUtImperfectum := omega0PositiveProp
  q155_a4_resistentiaPotiorTemperantia := omega0RefutedProp

  -- Quaestio 156
  q156_a1_corpusSolamOccasionemPraestat := omega0PositiveProp
  q156_a1_duranteUsuRationisPotestResistere := omega0PositiveProp
  q156_a1_amentiaTollitRationemIncontinentiae := omega0PositiveProp
  q156_a1_causaPerSeExParteAnimae := omega0PositiveProp
  q156_a1_impetuositasEtDebilitasModi := omega0PositiveProp
  q156_a1_modusImpetuositas := .impetuositasPraevolatio
  q156_a1_modusDebilitas := .debilitasPostConsilium
  q156_a1_corpusEstCausaPerSeIncontinentiae := omega0RefutedProp

  q156_a2_proprieEtSimpliciterEstPeccatum := omega0PositiveProp
  q156_a2_recessusARationeEtTurpesDelectationes := omega0PositiveProp
  q156_a2_secundumQuidHonorumEtDivitiarumPeccatum := omega0PositiveProp
  q156_a2_secundumSimilitudinemVirtutumNonPeccatum := omega0PositiveProp
  q156_a2_gradusSimpliciter := .proprieEtSimpliciterTactus
  q156_a2_gradusSecundumQuid := .proprieSedSecundumQuidBona
  q156_a2_gradusSimilitudinis := .secundumSimilitudinemVirtutes
  q156_a2_incontinentiaVirtutumEstPeccatum := omega0RefutedProp

  q156_a3_peccatumPraecipueInVoluntate := omega0PositiveProp
  q156_a3_intemperatusEligitExHabituNonPoenitet := omega0PositiveProp
  q156_a3_incontinensExPassioneTranseuntePoenitet := omega0PositiveProp
  q156_a3_intemperatusMultoPeiorIncontinente := omega0PositiveProp
  q156_a3_incontinensGraviusPeccatIntemperato := omega0RefutedProp

  q156_a4_exPartePassionisConcupiscentiaTurpior := omega0PositiveProp
  q156_a4_iraParticipatAliqualiterRatione := omega0PositiveProp
  q156_a4_iraOperaturManifesteEtExTristitia := omega0PositiveProp
  q156_a4_exParteMaliConsequentisIraPlerumqueGravior := omega0PositiveProp
  q156_a4_incontinensIraeTurpiorExPartePassionis := omega0RefutedProp

  -- Quaestio 157
  q157_a1_virtutesPassionumEtActionumConcurrunt := omega0PositiveProp
  q157_a1_mansuetudoMitigatPassionemIrae := omega0PositiveProp
  q157_a1_clementiaModeratExterioremPunitionem := omega0PositiveProp
  q157_a1_differuntSpecieClementiaEtMansuetudo := omega0PositiveProp
  q157_a1_clementiaEtMansuetudoPenitusIdem := omega0RefutedProp

  q157_a2_ratioVirtutisSubjectioAppetitusRationi := omega0PositiveProp
  q157_a2_clementiaEtMansuetudoSubdunturRationi := omega0PositiveProp
  q157_a2_utraqueEstVirtusMoralis := omega0PositiveProp
  q157_a2_compatibilisCumSeveritateRationali := omega0PositiveProp
  q157_a2_nequeClementiaNequeMansuetudoVirtus := omega0RefutedProp

  q157_a3_partesAssignanturSecundumModumVirtutis := omega0PositiveProp
  q157_a3_modusTemperantiaeInRefrenatione := omega0PositiveProp
  q157_a3_utraqueEstParsPotentialisTemperantiae := omega0PositiveProp
  q157_a3_clementiaDiffertAbEpieikeia := omega0PositiveProp
  q157_a3_nonSuntPartesTemperantiae := omega0RefutedProp

  q157_a4_nonSuntPotissimaeSimpliciter := omega0PositiveProp
  q157_a4_meliusConsequiBonumQuamCarereMalo := omega0PositiveProp
  q157_a4_mansuetudoFacitHominemCompotemSui := omega0PositiveProp
  q157_a4_clementiaAcceditAdCaritatem := omega0PositiveProp
  q157_a4_clementiaEtMansuetudoPotissimaeSimpliciter := omega0RefutedProp

  -- Quaestio 158
  q158_a1_iraEstPassioAppetitusSensitivi := omega0PositiveProp
  q158_a1_malumInPassioneExSpecieVelQuantitate := omega0PositiveProp
  q158_a1_vindictaPotestBeneEtMaleAppeti := omega0PositiveProp
  q158_a1_irasciSecundumRationemRectamLaudabile := omega0PositiveProp
  q158_a1_irasciSemperIllicitumEtMalum := omega0RefutedProp

  q158_a2_iraPerZelumSecundumOrdinemRationis := omega0PositiveProp
  q158_a2_iraPerVitiumContraOrdinemInObiecto := omega0PositiveProp
  q158_a2_immoderatusModusNonAbsquePeccato := omega0PositiveProp
  q158_a2_iraNunquamEstPeccatum := omega0RefutedProp

  q158_a3_iniustaVindictaMortaleExGenere := omega0PositiveProp
  q158_a3_venialePropterImperfectionemActus := omega0PositiveProp
  q158_a3_inordinatioModiVenialisExGenere := omega0PositiveProp
  q158_a3_mortalisSiExcidatADilectioneDeiEtProximi := omega0PositiveProp
  q158_a3_omnisIraEstPeccatumMortale := omega0RefutedProp

  q158_a4_odiumEtInvidiaGravioraQuamIraInObiecto := omega0PositiveProp
  q158_a4_concupiscentiaGraviorQuamIraAbsolute := omega0PositiveProp
  q158_a4_iraHabetExcellentiamInVehementiaModi := omega0PositiveProp
  q158_a4_iraEstGravissimumPeccatorumSimpliciter := omega0RefutedProp

  q158_a5_acutiExOrigineCitoIrascuntur := omega0PositiveProp
  q158_a5_amariExDiuturnaMemoriaIniuriae := omega0PositiveProp
  q158_a5_difficilesObstinatoAppetituVindictae := omega0PositiveProp
  q158_a5_speciesAcuti := .acutiCitoIrascentes
  q158_a5_speciesAmari := .amariMemoriaIniuriae
  q158_a5_speciesDifficiles := .difficilesObstinatiInVindicta
  q158_a5_amariEtDifficilesSuntIdem := omega0RefutedProp

  q158_a6_vitiumCapitaleExQuoMultaVitiaOriuntur := omega0PositiveProp
  q158_a6_obiectumAllicitSubRationeIustiEtHonesti := omega0PositiveProp
  q158_a6_impetusPraecipitatMentemAdInordinata := omega0PositiveProp
  q158_a6_iraEstVitiumCapitale := omega0PositiveProp
  q158_a6_iraNonEstVitiumCapitale := omega0RefutedProp

  q158_a7_inCordeIndignatioEtTumorMentis := omega0PositiveProp
  q158_a7_inOreClamorBlasphemiaEtContumelia := omega0PositiveProp
  q158_a7_inFactoRixaeOmniaNocumenta := omega0PositiveProp
  q158_a7_sedesCordis := .inCorde
  q158_a7_sedesOris := .inOre
  q158_a7_sedesFacti := .inFacto
  q158_a7_filiaIndignatio := .indignatio
  q158_a7_filiaRixae := .rixae
  q158_a7_sexFiliaeInconvenienterAssignantur := omega0RefutedProp

  q158_a8_defectusSimplicisMotusVoluntatisPeccatum := omega0PositiveProp
  q158_a8_motusSensitivusConsequiturVoluntarium := omega0PositiveProp
  q158_a8_defectusPassionisIraeExConsequentiVitiosus := omega0PositiveProp
  q158_a8_defectusIraeNunquamEstVitiosus := omega0RefutedProp

  -- Quaestio 159
  q159_a1_crudelitasACruditateContraDulcedinem := omega0PositiveProp
  q159_a1_atrocitasAnimiInExigendisPoenis := omega0PositiveProp
  q159_a1_directeOpponiturClementiae := omega0PositiveProp
  q159_a1_differtAbImmisericordiaEtIniustitia := omega0PositiveProp
  q159_a1_crudelitasNonOpponiturClementiae := omega0RefutedProp

  q159_a2_saevitiaNonConsideratCulpamSedCruciatum := omega0PositiveProp
  q159_a2_saevitiaContineturSubBestialitate := omega0PositiveProp
  q159_a2_crudelitasAttenditCulpamSedExceditModum := omega0PositiveProp
  q159_a2_differuntUtMalitiaHumanaABestialitate := omega0PositiveProp
  q159_a2_crudelitasEtSaevitiaSuntIdem := omega0RefutedProp

  -- Disputatio topology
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

/--
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Clementia", "Mansuetudo", "Ira", "Crudelitas", "Saevitia"]
@english_summary "Model existence theorem proving witnessState satisfies RespondeoBody across all 22 articles and IP-1551..IP-1555."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia.RespondeoBody witnessState := by
  have hp := omega0PositiveProp_holds
  have hf := omega0RefutedProp_false
  have hDiff1 : witnessState.distContinentiaDuplex.differensRatione
      ratio_ContinentiaPerfectaVirginalis ratio_ContinentiaAristotelica := by
    dsimp [witnessState]; decide
  have hDiff2 : witnessState.distClementiaMansuetudo.differensRatione
      ratio_Clementia ratio_Mansuetudo := by
    dsimp [witnessState]; decide
  have hDiff3 : witnessState.distCrudelitasSaevitia.differensRatione
      ratio_CrudelitasHumana ratio_SaevitiaBestialis := by
    dsimp [witnessState]; decide
  refine ⟨defaultIP_all_hold, ?_⟩
  refine ⟨⟨rfl, hp, hp, hp, hp, rfl, rfl, hf, rfl, hDiff1,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hp, hf, id, rfl,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, rfl, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨rfl, rfl, hp, hp, hp, hp, hp, rfl, rfl, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, rfl, rfl, rfl, hf, id, rfl,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf, rfl, hDiff2,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf, rfl,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf, id, rfl,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf, id, rfl, hp, id,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hf, trivial, trivial,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, rfl, rfl, rfl, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, rfl, rfl, rfl, rfl, rfl, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨hp, hp, hp, hp, hf,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩,
    ⟨hp, hp, hp, hp, hf, rfl, rfl, rfl, hDiff3,
    ⟨id, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩⟩

end FormalSumma.Models.II_II_Q155_Q159_DeTemperantiaModel
