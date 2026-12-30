import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q155_Q159_DeTemperantia

/-!
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Temperantia", "Clementia", "Mansuetudo", "Ira", "Crudelitas", "Saevitia", "Electio", "Habitus", "Virtus", "Vitium", "PeccatumMortale", "PeccatumVeniale", "Iustitia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Ratio", "Esse"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 155-159 (De continentia, incontinentia, clementia, mansuetudine, ira, et crudelitate; 22 articles), integrating explicit ImplicitPremises (IP-1551..IP-1555) with PhysicalCosmology invariance and bijective Disputatio soundness across all 22 articles."
-/
namespace FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q155_Q159_DeTemperantia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold signification of continence (`ST II-II, q. 155, aa. 1, 4`). -/
inductive SignificatioContinentiae where
  | abstinentiaVenereaPerfecta
  | resistentiaConcupiscentiisPravis
  deriving DecidableEq, Repr

/-- Candidate psychological subjects for continence (`ST II-II, q. 155, a. 3`). -/
inductive SubiectumContinentiae where
  | voluntasPerElectionem
  | visConcupiscibilis
  | ratioSpeculativa
  deriving DecidableEq, Repr

/-- Two modes of incontinence (`ST II-II, q. 156, a. 1`): impetuosity vs. weakness. -/
inductive ModusIncontinentiae where
  | impetuositasPraevolatio
  | debilitasPostConsilium
  deriving DecidableEq, Repr

/-- Threefold predication of incontinence (`ST II-II, q. 156, a. 2`). -/
inductive GradusIncontinentiae where
  | proprieEtSimpliciterTactus
  | proprieSedSecundumQuidBona
  | secundumSimilitudinemVirtutes
  deriving DecidableEq, Repr

/-- Three species of the sin of anger (`ST II-II, q. 158, a. 5`). -/
inductive SpeciesIrae where
  | acutiCitoIrascentes
  | amariMemoriaIniuriae
  | difficilesObstinatiInVindicta
  deriving DecidableEq, Repr

/-- Six daughters of the capital vice of anger (`ST II-II, q. 158, a. 7`). -/
inductive FiliaIrae where
  | indignatio
  | tumorMentis
  | clamor
  | blasphemia
  | contumelia
  | rixae
  deriving DecidableEq, Repr

/-- Tripartite manifestation locus of the daughters of anger (`ST II-II, q. 158, a. 7`). -/
inductive SedesFiliaeIrae where
  | inCorde
  | inOre
  | inFacto
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers (22 Articles) and `Ratio` Tokens -/

def id_II_II_q155_a1 : ArticulusId := ⟨"II-II.q155.a1"⟩
def id_II_II_q155_a2 : ArticulusId := ⟨"II-II.q155.a2"⟩
def id_II_II_q155_a3 : ArticulusId := ⟨"II-II.q155.a3"⟩
def id_II_II_q155_a4 : ArticulusId := ⟨"II-II.q155.a4"⟩
def id_II_II_q156_a1 : ArticulusId := ⟨"II-II.q156.a1"⟩
def id_II_II_q156_a2 : ArticulusId := ⟨"II-II.q156.a2"⟩
def id_II_II_q156_a3 : ArticulusId := ⟨"II-II.q156.a3"⟩
def id_II_II_q156_a4 : ArticulusId := ⟨"II-II.q156.a4"⟩
def id_II_II_q157_a1 : ArticulusId := ⟨"II-II.q157.a1"⟩
def id_II_II_q157_a2 : ArticulusId := ⟨"II-II.q157.a2"⟩
def id_II_II_q157_a3 : ArticulusId := ⟨"II-II.q157.a3"⟩
def id_II_II_q157_a4 : ArticulusId := ⟨"II-II.q157.a4"⟩
def id_II_II_q158_a1 : ArticulusId := ⟨"II-II.q158.a1"⟩
def id_II_II_q158_a2 : ArticulusId := ⟨"II-II.q158.a2"⟩
def id_II_II_q158_a3 : ArticulusId := ⟨"II-II.q158.a3"⟩
def id_II_II_q158_a4 : ArticulusId := ⟨"II-II.q158.a4"⟩
def id_II_II_q158_a5 : ArticulusId := ⟨"II-II.q158.a5"⟩
def id_II_II_q158_a6 : ArticulusId := ⟨"II-II.q158.a6"⟩
def id_II_II_q158_a7 : ArticulusId := ⟨"II-II.q158.a7"⟩
def id_II_II_q158_a8 : ArticulusId := ⟨"II-II.q158.a8"⟩
def id_II_II_q159_a1 : ArticulusId := ⟨"II-II.q159.a1"⟩
def id_II_II_q159_a2 : ArticulusId := ⟨"II-II.q159.a2"⟩

def ratio_Continentia                    : Ratio := ⟨"continentia"⟩
def ratio_ContinentiaPerfectaVirginalis  : Ratio := ⟨"continentiaPerfectaVirginalis"⟩
def ratio_ContinentiaAristotelica        : Ratio := ⟨"continentiaResistentiaeAristotelica"⟩
def ratio_ContinentiaIraeEtDivitiarum    : Ratio := ⟨"continentiaIraeEtDivitiarum"⟩
def ratio_IncontinentiaSimilitudinis     : Ratio := ⟨"incontinentiaSecundumSimilitudinem"⟩
def ratio_Refrenatio                     : Ratio := ⟨"refrenatio"⟩
def ratio_Clementia                      : Ratio := ⟨"clementia"⟩
def ratio_Mansuetudo                     : Ratio := ⟨"mansuetudo"⟩
def ratio_PraecellentiaMansuetudinis     : Ratio := ⟨"praecellentiaMansuetudinis"⟩
def ratio_IraUtMalum                     : Ratio := ⟨"iraUtMalum"⟩
def ratio_IustaVindicta                  : Ratio := ⟨"iustaVindicta"⟩
def ratio_ExcessusPoenae                 : Ratio := ⟨"excessusPoenae"⟩
def ratio_CrudelitasHumana               : Ratio := ⟨"crudelitasHumana"⟩
def ratio_SaevitiaBestialis              : Ratio := ⟨"saevitiaBestialis"⟩

/-! ### Canonical Domain State (`II_II_Q155_Q159_DeTemperantiaState`) -/

/--
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Temperantia", "Clementia", "Mansuetudo", "Ira", "Crudelitas", "Saevitia", "Electio", "Habitus", "Virtus", "Vitium", "PeccatumMortale", "PeccatumVeniale", "Iustitia"]
@english_summary "Open, clean record state for ST II-II qq. 155-159 unifying explicit ImplicitPremises (IP-1551..IP-1555), Kernel structural interfaces, atomic doctrinal Prop fields for all 22 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the bijective Disputatio resolution graph."
-/
structure II_II_Q155_Q159_DeTemperantiaState where
  -- Explicit unstated bridge premises (IP-1551..IP-1555; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q155_Q159_DeTemperantia.ImplicitPremisesII_II_Q155_Q159_DeTemperantia

  -- Kernel structural interfaces
  ordoModalis                    : OrdoModalis
  qualContinentiaSecundumQuid    : QualifiedPred Ratio CausalitasModus
  distContinentiaDuplex          : DistinctioReEtRatione Ratio
  qualIncontinentiaSimilitudinis : QualifiedPred Ratio CausalitasModus
  distClementiaMansuetudo        : DistinctioReEtRatione Ratio
  qualPraecellentiaMansuetudinis : QualifiedPred Ratio MediumVirtutis
  qualIraUtMalum                 : QualifiedPred Ratio CausalitasModus
  relIustaVindicta               : RelatioIurisEtLegis Ratio Ratio
  distCrudelitasSaevitia         : DistinctioReEtRatione Ratio
  genusActusContinentiae         : GenusActus
  causaIncontinentiaeAnima       : CausalitasModus
  causaIncontinentiaeCorpus      : CausalitasModus
  mediumMansuetudinis            : MediumVirtutis
  gradusCrudelitatis             : GradusEntis
  gradusSaevitiae                : GradusEntis

  -- Quaestio 155: De continentia (4 articles)
  q155_a1_duplexSignificatioContinentiae            : Prop
  q155_a1_perfectaVirginitasEtViduitasEstVirtus     : Prop
  q155_a1_aristotelicaResistentiaMixtumEst          : Prop
  q155_a1_largiusPrincipiumLaudabiliumVirtusEst     : Prop
  q155_a1_sigPerfecta                               : SignificatioContinentiae
  q155_a1_sigResistentia                            : SignificatioContinentiae
  q155_a1_resistentiaEstVirtusMoralisPerfecta       : Prop

  q155_a2_refrenatPassionesImpellentes              : Prop
  q155_a2_inclinationesNaturalesPrincipia           : Prop
  q155_a2_materiaPropriaDelectationesTactus         : Prop
  q155_a2_conservatioIndividuiEtSpeciei             : Prop
  q155_a2_circatimoremetDivitiasSecundumQuid        : Prop
  q155_a2_timorEtDivitiaeMateriaPropria             : Prop

  q155_a3_concupiscibilisSimilisInUtroque           : Prop
  q155_a3_ratioRectaInUtroqueExtraPassionem         : Prop
  q155_a3_differentiaPrimaInElectione               : Prop
  q155_a3_subiectumEstVoluntas                      : Prop
  q155_a3_subiectumContinentiae                     : SubiectumContinentiae
  q155_a3_subiectumEstVisConcupiscibilis            : Prop

  q155_a4_cessatioVenereaPotiorTemperantiaSimpliciter : Prop
  q155_a4_temperantiaPotiorResistentia              : Prop
  q155_a4_appetitusSensitivusEdomitusInTemperato    : Prop
  q155_a4_continentiaAdTemperantiamUtImperfectum    : Prop
  q155_a4_resistentiaPotiorTemperantia              : Prop

  -- Quaestio 156: De incontinentia (4 articles)
  q156_a1_corpusSolamOccasionemPraestat             : Prop
  q156_a1_duranteUsuRationisPotestResistere         : Prop
  q156_a1_amentiaTollitRationemIncontinentiae       : Prop
  q156_a1_causaPerSeExParteAnimae                   : Prop
  q156_a1_impetuositasEtDebilitasModi               : Prop
  q156_a1_modusImpetuositas                         : ModusIncontinentiae
  q156_a1_modusDebilitas                            : ModusIncontinentiae
  q156_a1_corpusEstCausaPerSeIncontinentiae         : Prop

  q156_a2_proprieEtSimpliciterEstPeccatum           : Prop
  q156_a2_recessusARationeEtTurpesDelectationes     : Prop
  q156_a2_secundumQuidHonorumEtDivitiarumPeccatum   : Prop
  q156_a2_secundumSimilitudinemVirtutumNonPeccatum  : Prop
  q156_a2_gradusSimpliciter                         : GradusIncontinentiae
  q156_a2_gradusSecundumQuid                        : GradusIncontinentiae
  q156_a2_gradusSimilitudinis                       : GradusIncontinentiae
  q156_a2_incontinentiaVirtutumEstPeccatum          : Prop

  q156_a3_peccatumPraecipueInVoluntate              : Prop
  q156_a3_intemperatusEligitExHabituNonPoenitet     : Prop
  q156_a3_incontinensExPassioneTranseuntePoenitet   : Prop
  q156_a3_intemperatusMultoPeiorIncontinente        : Prop
  q156_a3_incontinensGraviusPeccatIntemperato       : Prop

  q156_a4_exPartePassionisConcupiscentiaTurpior     : Prop
  q156_a4_iraParticipatAliqualiterRatione           : Prop
  q156_a4_iraOperaturManifesteEtExTristitia         : Prop
  q156_a4_exParteMaliConsequentisIraPlerumqueGravior : Prop
  q156_a4_incontinensIraeTurpiorExPartePassionis    : Prop

  -- Quaestio 157: De clementia et mansuetudine (4 articles)
  q157_a1_virtutesPassionumEtActionumConcurrunt     : Prop
  q157_a1_mansuetudoMitigatPassionemIrae            : Prop
  q157_a1_clementiaModeratExterioremPunitionem      : Prop
  q157_a1_differuntSpecieClementiaEtMansuetudo      : Prop
  q157_a1_clementiaEtMansuetudoPenitusIdem          : Prop

  q157_a2_ratioVirtutisSubjectioAppetitusRationi    : Prop
  q157_a2_clementiaEtMansuetudoSubdunturRationi     : Prop
  q157_a2_utraqueEstVirtusMoralis                   : Prop
  q157_a2_compatibilisCumSeveritateRationali        : Prop
  q157_a2_nequeClementiaNequeMansuetudoVirtus       : Prop

  q157_a3_partesAssignanturSecundumModumVirtutis    : Prop
  q157_a3_modusTemperantiaeInRefrenatione           : Prop
  q157_a3_utraqueEstParsPotentialisTemperantiae     : Prop
  q157_a3_clementiaDiffertAbEpieikeia               : Prop
  q157_a3_nonSuntPartesTemperantiae                : Prop

  q157_a4_nonSuntPotissimaeSimpliciter              : Prop
  q157_a4_meliusConsequiBonumQuamCarereMalo         : Prop
  q157_a4_mansuetudoFacitHominemCompotemSui         : Prop
  q157_a4_clementiaAcceditAdCaritatem               : Prop
  q157_a4_clementiaEtMansuetudoPotissimaeSimpliciter : Prop

  -- Quaestio 158: De ira (8 articles)
  q158_a1_iraEstPassioAppetitusSensitivi            : Prop
  q158_a1_malumInPassioneExSpecieVelQuantitate      : Prop
  q158_a1_vindictaPotestBeneEtMaleAppeti            : Prop
  q158_a1_irasciSecundumRationemRectamLaudabile     : Prop
  q158_a1_irasciSemperIllicitumEtMalum              : Prop

  q158_a2_iraPerZelumSecundumOrdinemRationis        : Prop
  q158_a2_iraPerVitiumContraOrdinemInObiecto        : Prop
  q158_a2_immoderatusModusNonAbsquePeccato          : Prop
  q158_a2_iraNunquamEstPeccatum                     : Prop

  q158_a3_iniustaVindictaMortaleExGenere            : Prop
  q158_a3_venialePropterImperfectionemActus         : Prop
  q158_a3_inordinatioModiVenialisExGenere           : Prop
  q158_a3_mortalisSiExcidatADilectioneDeiEtProximi  : Prop
  q158_a3_omnisIraEstPeccatumMortale                : Prop

  q158_a4_odiumEtInvidiaGravioraQuamIraInObiecto    : Prop
  q158_a4_concupiscentiaGraviorQuamIraAbsolute      : Prop
  q158_a4_iraHabetExcellentiamInVehementiaModi      : Prop
  q158_a4_iraEstGravissimumPeccatorumSimpliciter    : Prop

  q158_a5_acutiExOrigineCitoIrascuntur              : Prop
  q158_a5_amariExDiuturnaMemoriaIniuriae            : Prop
  q158_a5_difficilesObstinatoAppetituVindictae      : Prop
  q158_a5_speciesAcuti                               : SpeciesIrae
  q158_a5_speciesAmari                              : SpeciesIrae
  q158_a5_speciesDifficiles                         : SpeciesIrae
  q158_a5_amariEtDifficilesSuntIdem                 : Prop

  q158_a6_vitiumCapitaleExQuoMultaVitiaOriuntur     : Prop
  q158_a6_obiectumAllicitSubRationeIustiEtHonesti   : Prop
  q158_a6_impetusPraecipitatMentemAdInordinata      : Prop
  q158_a6_iraEstVitiumCapitale                      : Prop
  q158_a6_iraNonEstVitiumCapitale                   : Prop

  q158_a7_inCordeIndignatioEtTumorMentis            : Prop
  q158_a7_inOreClamorBlasphemiaEtContumelia         : Prop
  q158_a7_inFactoRixaeOmniaNocumenta                : Prop
  q158_a7_sedesCordis                               : SedesFiliaeIrae
  q158_a7_sedesOris                                 : SedesFiliaeIrae
  q158_a7_sedesFacti                                : SedesFiliaeIrae
  q158_a7_filiaIndignatio                           : FiliaIrae
  q158_a7_filiaRixae                                : FiliaIrae
  q158_a7_sexFiliaeInconvenienterAssignantur        : Prop

  q158_a8_defectusSimplicisMotusVoluntatisPeccatum  : Prop
  q158_a8_motusSensitivusConsequiturVoluntarium     : Prop
  q158_a8_defectusPassionisIraeExConsequentiVitiosus : Prop
  q158_a8_defectusIraeNunquamEstVitiosus            : Prop

  -- Quaestio 159: De crudelitate (2 articles)
  q159_a1_crudelitasACruditateContraDulcedinem      : Prop
  q159_a1_atrocitasAnimiInExigendisPoenis           : Prop
  q159_a1_directeOpponiturClementiae                : Prop
  q159_a1_differtAbImmisericordiaEtIniustitia       : Prop
  q159_a1_crudelitasNonOpponiturClementiae          : Prop

  q159_a2_saevitiaNonConsideratCulpamSedCruciatum   : Prop
  q159_a2_saevitiaContineturSubBestialitate         : Prop
  q159_a2_crudelitasAttenditCulpamSedExceditModum   : Prop
  q159_a2_differuntUtMalitiaHumanaABestialitate     : Prop
  q159_a2_crudelitasEtSaevitiaSuntIdem              : Prop

  -- Many-to-many Disputatio resolution topology (all 22 articles bijective; 0 non-bijective)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (All 22 Bijective) -/

/-- Disputatio predicate for `II-II.q155.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q155_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q155_a1 ∧
  M.numObiectiones id_II_II_q155_a1 = 3 ∧
  M.numSedContra id_II_II_q155_a1 = 1 ∧
  M.numResponsiones id_II_II_q155_a1 = 3 ∧
  M.resolvit id_II_II_q155_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q155_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q155_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q155.a2` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q155_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q155_a2 ∧
  M.numObiectiones id_II_II_q155_a2 = 5 ∧
  M.numSedContra id_II_II_q155_a2 = 1 ∧
  M.numResponsiones id_II_II_q155_a2 = 5 ∧
  M.resolvit id_II_II_q155_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q155_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q155_a2 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q155_a2 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q155_a2 5 5 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q155.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q155_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q155_a3 ∧
  M.numObiectiones id_II_II_q155_a3 = 3 ∧
  M.numSedContra id_II_II_q155_a3 = 1 ∧
  M.numResponsiones id_II_II_q155_a3 = 3 ∧
  M.resolvit id_II_II_q155_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q155_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q155_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q155.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q155_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q155_a4 ∧
  M.numObiectiones id_II_II_q155_a4 = 3 ∧
  M.numSedContra id_II_II_q155_a4 = 1 ∧
  M.numResponsiones id_II_II_q155_a4 = 3 ∧
  M.resolvit id_II_II_q155_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q155_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q155_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q156.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q156_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q156_a1 ∧
  M.numObiectiones id_II_II_q156_a1 = 3 ∧
  M.numSedContra id_II_II_q156_a1 = 1 ∧
  M.numResponsiones id_II_II_q156_a1 = 3 ∧
  M.resolvit id_II_II_q156_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q156_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q156_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q156.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q156_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q156_a2 ∧
  M.numObiectiones id_II_II_q156_a2 = 3 ∧
  M.numSedContra id_II_II_q156_a2 = 1 ∧
  M.numResponsiones id_II_II_q156_a2 = 3 ∧
  M.resolvit id_II_II_q156_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q156_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q156_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q156.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q156_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q156_a3 ∧
  M.numObiectiones id_II_II_q156_a3 = 3 ∧
  M.numSedContra id_II_II_q156_a3 = 1 ∧
  M.numResponsiones id_II_II_q156_a3 = 3 ∧
  M.resolvit id_II_II_q156_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q156_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q156_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q156.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q156_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q156_a4 ∧
  M.numObiectiones id_II_II_q156_a4 = 3 ∧
  M.numSedContra id_II_II_q156_a4 = 1 ∧
  M.numResponsiones id_II_II_q156_a4 = 3 ∧
  M.resolvit id_II_II_q156_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q156_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q156_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q157.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q157_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q157_a1 ∧
  M.numObiectiones id_II_II_q157_a1 = 3 ∧
  M.numSedContra id_II_II_q157_a1 = 1 ∧
  M.numResponsiones id_II_II_q157_a1 = 3 ∧
  M.resolvit id_II_II_q157_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q157_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q157_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q157.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q157_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q157_a2 ∧
  M.numObiectiones id_II_II_q157_a2 = 3 ∧
  M.numSedContra id_II_II_q157_a2 = 1 ∧
  M.numResponsiones id_II_II_q157_a2 = 3 ∧
  M.resolvit id_II_II_q157_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q157_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q157_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q157.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q157_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q157_a3 ∧
  M.numObiectiones id_II_II_q157_a3 = 3 ∧
  M.numSedContra id_II_II_q157_a3 = 1 ∧
  M.numResponsiones id_II_II_q157_a3 = 3 ∧
  M.resolvit id_II_II_q157_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q157_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q157_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q157.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q157_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q157_a4 ∧
  M.numObiectiones id_II_II_q157_a4 = 3 ∧
  M.numSedContra id_II_II_q157_a4 = 1 ∧
  M.numResponsiones id_II_II_q157_a4 = 3 ∧
  M.resolvit id_II_II_q157_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q157_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q157_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q158.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q158_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a1 ∧
  M.numObiectiones id_II_II_q158_a1 = 4 ∧
  M.numSedContra id_II_II_q158_a1 = 1 ∧
  M.numResponsiones id_II_II_q158_a1 = 4 ∧
  M.resolvit id_II_II_q158_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q158_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q158_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q158_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q158.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q158_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a2 ∧
  M.numObiectiones id_II_II_q158_a2 = 4 ∧
  M.numSedContra id_II_II_q158_a2 = 1 ∧
  M.numResponsiones id_II_II_q158_a2 = 4 ∧
  M.resolvit id_II_II_q158_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q158_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q158_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q158_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q158.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q158_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a3 ∧
  M.numObiectiones id_II_II_q158_a3 = 3 ∧
  M.numSedContra id_II_II_q158_a3 = 1 ∧
  M.numResponsiones id_II_II_q158_a3 = 3 ∧
  M.resolvit id_II_II_q158_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q158_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q158_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q158.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q158_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a4 ∧
  M.numObiectiones id_II_II_q158_a4 = 3 ∧
  M.numSedContra id_II_II_q158_a4 = 1 ∧
  M.numResponsiones id_II_II_q158_a4 = 3 ∧
  M.resolvit id_II_II_q158_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q158_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q158_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q158.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q158_a5 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a5 ∧
  M.numObiectiones id_II_II_q158_a5 = 3 ∧
  M.numSedContra id_II_II_q158_a5 = 1 ∧
  M.numResponsiones id_II_II_q158_a5 = 3 ∧
  M.resolvit id_II_II_q158_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q158_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q158_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q158.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q158_a6 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a6 ∧
  M.numObiectiones id_II_II_q158_a6 = 3 ∧
  M.numSedContra id_II_II_q158_a6 = 1 ∧
  M.numResponsiones id_II_II_q158_a6 = 3 ∧
  M.resolvit id_II_II_q158_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q158_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q158_a6 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q158.a7` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q158_a7 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a7 ∧
  M.numObiectiones id_II_II_q158_a7 = 3 ∧
  M.numSedContra id_II_II_q158_a7 = 1 ∧
  M.numResponsiones id_II_II_q158_a7 = 3 ∧
  M.resolvit id_II_II_q158_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q158_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q158_a7 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q158.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q158_a8 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q158_a8 ∧
  M.numObiectiones id_II_II_q158_a8 = 3 ∧
  M.numSedContra id_II_II_q158_a8 = 1 ∧
  M.numResponsiones id_II_II_q158_a8 = 3 ∧
  M.resolvit id_II_II_q158_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q158_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q158_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q159.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q159_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q159_a1 ∧
  M.numObiectiones id_II_II_q159_a1 = 3 ∧
  M.numSedContra id_II_II_q159_a1 = 1 ∧
  M.numResponsiones id_II_II_q159_a1 = 3 ∧
  M.resolvit id_II_II_q159_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q159_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q159_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q159.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q159_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q159_a2 ∧
  M.numObiectiones id_II_II_q159_a2 = 3 ∧
  M.numSedContra id_II_II_q159_a2 = 1 ∧
  M.numResponsiones id_II_II_q159_a2 = 3 ∧
  M.resolvit id_II_II_q159_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q159_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q159_a2 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1551..IP-1555`). -/
def implicitPremisesBundle (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.ip.ip_1551_continentia_duplex_electio_voluntatis_et_natura ∧
  M.ip.ip_1552_incontinentia_causa_per_se_habitus_et_rationis ∧
  M.ip.ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia ∧
  M.ip.ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale ∧
  M.ip.ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis

/-- `II-II.q155.a1` clause: continence is twofold—total venereal abstention (true virtue) and Aristotelian resistance (imperfect *mixtum*). -/
def clause_q155_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.genusActusContinentiae = .actusHumanus ∧
  M.q155_a1_duplexSignificatioContinentiae ∧
  M.q155_a1_perfectaVirginitasEtViduitasEstVirtus ∧
  M.q155_a1_aristotelicaResistentiaMixtumEst ∧
  M.q155_a1_largiusPrincipiumLaudabiliumVirtusEst ∧
  M.q155_a1_sigPerfecta = .abstinentiaVenereaPerfecta ∧
  M.q155_a1_sigResistentia = .resistentiaConcupiscentiisPravis ∧
  ¬ M.q155_a1_resistentiaEstVirtusMoralisPerfecta ∧
  M.distContinentiaDuplex.idemRe ratio_Continentia ratio_Continentia ∧
  M.distContinentiaDuplex.differensRatione ratio_ContinentiaPerfectaVirginalis ratio_ContinentiaAristotelica ∧
  disputatio_q155_a1 M

/-- `II-II.q155.a2` clause: continence properly concerns desires for pleasures of touch preserving individual and species. -/
def clause_q155_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q155_a2_refrenatPassionesImpellentes ∧
  M.q155_a2_inclinationesNaturalesPrincipia ∧
  M.q155_a2_materiaPropriaDelectationesTactus ∧
  M.q155_a2_conservatioIndividuiEtSpeciei ∧
  M.q155_a2_circatimoremetDivitiasSecundumQuid ∧
  ¬ M.q155_a2_timorEtDivitiaeMateriaPropria ∧
  ¬ M.qualContinentiaSecundumQuid.simpliciter ratio_ContinentiaIraeEtDivitiarum ∧
  M.qualContinentiaSecundumQuid.secundumQuid .perAccidens ratio_ContinentiaIraeEtDivitiarum ∧
  disputatio_q155_a2 M

/-- `II-II.q155.a3` clause: continence resides in the will (*voluntas*) whose act is *electio*, not in the concupiscible power. -/
def clause_q155_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q155_a3_concupiscibilisSimilisInUtroque ∧
  M.q155_a3_ratioRectaInUtroqueExtraPassionem ∧
  M.q155_a3_differentiaPrimaInElectione ∧
  M.q155_a3_subiectumEstVoluntas ∧
  M.q155_a3_subiectumContinentiae = .voluntasPerElectionem ∧
  ¬ M.q155_a3_subiectumEstVisConcupiscibilis ∧
  disputatio_q155_a3 M

/-- `II-II.q155.a4` clause: continence as total venereal abstention excels temperance *simpliciter*, whereas temperance excels Aristotelian continence. -/
def clause_q155_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q155_a4_cessatioVenereaPotiorTemperantiaSimpliciter ∧
  M.q155_a4_temperantiaPotiorResistentia ∧
  M.q155_a4_appetitusSensitivusEdomitusInTemperato ∧
  M.q155_a4_continentiaAdTemperantiamUtImperfectum ∧
  ¬ M.q155_a4_resistentiaPotiorTemperantia ∧
  disputatio_q155_a4 M

/-- `II-II.q156.a1` clause: incontinence belongs *per se* to the soul failing to resist passion (impetuosity or weakness), and *per accidens* to bodily temperament. -/
def clause_q156_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.causaIncontinentiaeAnima = .perSe ∧
  M.causaIncontinentiaeCorpus = .perAccidens ∧
  M.q156_a1_corpusSolamOccasionemPraestat ∧
  M.q156_a1_duranteUsuRationisPotestResistere ∧
  M.q156_a1_amentiaTollitRationemIncontinentiae ∧
  M.q156_a1_causaPerSeExParteAnimae ∧
  M.q156_a1_impetuositasEtDebilitasModi ∧
  M.q156_a1_modusImpetuositas = .impetuositasPraevolatio ∧
  M.q156_a1_modusDebilitas = .debilitasPostConsilium ∧
  ¬ M.q156_a1_corpusEstCausaPerSeIncontinentiae ∧
  disputatio_q156_a1 M

/-- `II-II.q156.a2` clause: incontinence is a sin *proprie et simpliciter* (touch) and *secundum quid* (honors/riches), but virtuous *secundum similitudinem*. -/
def clause_q156_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q156_a2_proprieEtSimpliciterEstPeccatum ∧
  M.q156_a2_recessusARationeEtTurpesDelectationes ∧
  M.q156_a2_secundumQuidHonorumEtDivitiarumPeccatum ∧
  M.q156_a2_secundumSimilitudinemVirtutumNonPeccatum ∧
  M.q156_a2_gradusSimpliciter = .proprieEtSimpliciterTactus ∧
  M.q156_a2_gradusSecundumQuid = .proprieSedSecundumQuidBona ∧
  M.q156_a2_gradusSimilitudinis = .secundumSimilitudinemVirtutes ∧
  ¬ M.q156_a2_incontinentiaVirtutumEstPeccatum ∧
  ¬ M.qualIncontinentiaSimilitudinis.simpliciter ratio_IncontinentiaSimilitudinis ∧
  M.qualIncontinentiaSimilitudinis.secundumQuid .perAccidens ratio_IncontinentiaSimilitudinis ∧
  disputatio_q156_a2 M

/-- `II-II.q156.a3` clause: the intemperate man sins much more gravely than the incontinent (habit-rooted choice vs. transient passion). -/
def clause_q156_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q156_a3_peccatumPraecipueInVoluntate ∧
  M.q156_a3_intemperatusEligitExHabituNonPoenitet ∧
  M.q156_a3_incontinensExPassioneTranseuntePoenitet ∧
  M.q156_a3_intemperatusMultoPeiorIncontinente ∧
  ¬ M.q156_a3_incontinensGraviusPeccatIntemperato ∧
  disputatio_q156_a3 M

/-- `II-II.q156.a4` clause: incontinence of desire is more disgraceful *ex parte passionis*, though incontinence of anger is mostly graver in harm to neighbor. -/
def clause_q156_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q156_a4_exPartePassionisConcupiscentiaTurpior ∧
  M.q156_a4_iraParticipatAliqualiterRatione ∧
  M.q156_a4_iraOperaturManifesteEtExTristitia ∧
  M.q156_a4_exParteMaliConsequentisIraPlerumqueGravior ∧
  ¬ M.q156_a4_incontinensIraeTurpiorExPartePassionis ∧
  disputatio_q156_a4 M

/-- `II-II.q157.a1` clause: clemency (moderating external punishment) and meekness (mitigating passion of anger) concur in effect yet differ specifically. -/
def clause_q157_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q157_a1_virtutesPassionumEtActionumConcurrunt ∧
  M.q157_a1_mansuetudoMitigatPassionemIrae ∧
  M.q157_a1_clementiaModeratExterioremPunitionem ∧
  M.q157_a1_differuntSpecieClementiaEtMansuetudo ∧
  ¬ M.q157_a1_clementiaEtMansuetudoPenitusIdem ∧
  M.distClementiaMansuetudo.idemRe ratio_Refrenatio ratio_Refrenatio ∧
  M.distClementiaMansuetudo.differensRatione ratio_Clementia ratio_Mansuetudo ∧
  disputatio_q157_a1 M

/-- `II-II.q157.a2` clause: both clemency and meekness are genuine moral virtues subjecting appetite to right reason. -/
def clause_q157_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q157_a2_ratioVirtutisSubjectioAppetitusRationi ∧
  M.q157_a2_clementiaEtMansuetudoSubdunturRationi ∧
  M.q157_a2_utraqueEstVirtusMoralis ∧
  M.q157_a2_compatibilisCumSeveritateRationali ∧
  ¬ M.q157_a2_nequeClementiaNequeMansuetudoVirtus ∧
  M.mediumMansuetudinis = .mediumRationis ∧
  disputatio_q157_a2 M

/-- `II-II.q157.a3` clause: clemency and meekness are annexed as potential parts to temperance by shared *modus refrenationis*. -/
def clause_q157_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q157_a3_partesAssignanturSecundumModumVirtutis ∧
  M.q157_a3_modusTemperantiaeInRefrenatione ∧
  M.q157_a3_utraqueEstParsPotentialisTemperantiae ∧
  M.q157_a3_clementiaDiffertAbEpieikeia ∧
  ¬ M.q157_a3_nonSuntPartesTemperantiae ∧
  disputatio_q157_a3 M

/-- `II-II.q157.a4` clause: not greatest *simpliciter*, yet meekness excels *secundum quid* in self-possession and clemency approaches charity. -/
def clause_q157_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q157_a4_nonSuntPotissimaeSimpliciter ∧
  M.q157_a4_meliusConsequiBonumQuamCarereMalo ∧
  M.q157_a4_mansuetudoFacitHominemCompotemSui ∧
  M.q157_a4_clementiaAcceditAdCaritatem ∧
  ¬ M.q157_a4_clementiaEtMansuetudoPotissimaeSimpliciter ∧
  ¬ M.qualPraecellentiaMansuetudinis.simpliciter ratio_PraecellentiaMansuetudinis ∧
  M.qualPraecellentiaMansuetudinis.secundumQuid .mediumRationis ratio_PraecellentiaMansuetudinis ∧
  disputatio_q157_a4 M

/-- `II-II.q158.a1` clause: anger as desire for vengeance is not evil by species; ordered by right reason it is praiseworthy and lawful. -/
def clause_q158_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a1_iraEstPassioAppetitusSensitivi ∧
  M.q158_a1_malumInPassioneExSpecieVelQuantitate ∧
  M.q158_a1_vindictaPotestBeneEtMaleAppeti ∧
  M.q158_a1_irasciSecundumRationemRectamLaudabile ∧
  ¬ M.q158_a1_irasciSemperIllicitumEtMalum ∧
  ¬ M.qualIraUtMalum.simpliciter ratio_IraUtMalum ∧
  M.qualIraUtMalum.secundumQuid .perAccidens ratio_IraUtMalum ∧
  M.ordoModalis.conveniens M.q158_a1_irasciSecundumRationemRectamLaudabile ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q158_a1_irasciSecundumRationemRectamLaudabile ∧
  disputatio_q158_a1 M

/-- `II-II.q158.a2` clause: *ira per zelum* serves justice; *ira per vitium* sins against reason in object or immoderate mode. -/
def clause_q158_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a2_iraPerZelumSecundumOrdinemRationis ∧
  M.q158_a2_iraPerVitiumContraOrdinemInObiecto ∧
  M.q158_a2_immoderatusModusNonAbsquePeccato ∧
  ¬ M.q158_a2_iraNunquamEstPeccatum ∧
  M.relIustaVindicta.ipsaResIusta ratio_IustaVindicta ∧
  M.relIustaVindicta.estAlteritas ratio_IustaVindicta ∧
  disputatio_q158_a2 M

/-- `II-II.q158.a3` clause: anger toward unjust vengeance is mortal *ex genere* (venial only by imperfection); immoderate mode alone is venial *ex genere*. -/
def clause_q158_a3 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a3_iniustaVindictaMortaleExGenere ∧
  M.q158_a3_venialePropterImperfectionemActus ∧
  M.q158_a3_inordinatioModiVenialisExGenere ∧
  M.q158_a3_mortalisSiExcidatADilectioneDeiEtProximi ∧
  ¬ M.q158_a3_omnisIraEstPeccatumMortale ∧
  disputatio_q158_a3 M

/-- `II-II.q158.a4` clause: hatred, envy, and concupiscence are objectively graver than anger; anger excels only in vehemence and speed of mode. -/
def clause_q158_a4 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a4_odiumEtInvidiaGravioraQuamIraInObiecto ∧
  M.q158_a4_concupiscentiaGraviorQuamIraAbsolute ∧
  M.q158_a4_iraHabetExcellentiamInVehementiaModi ∧
  ¬ M.q158_a4_iraEstGravissimumPeccatorumSimpliciter ∧
  disputatio_q158_a4 M

/-- `II-II.q158.a5` clause: Aristotle's three species of sinful anger—*acuti* (origin), *amari* (memory of injury), and *difficiles* (stubbornness for vengeance). -/
def clause_q158_a5 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a5_acutiExOrigineCitoIrascuntur ∧
  M.q158_a5_amariExDiuturnaMemoriaIniuriae ∧
  M.q158_a5_difficilesObstinatoAppetituVindictae ∧
  M.q158_a5_speciesAcuti = .acutiCitoIrascentes ∧
  M.q158_a5_speciesAmari = .amariMemoriaIniuriae ∧
  M.q158_a5_speciesDifficiles = .difficilesObstinatiInVindicta ∧
  ¬ M.q158_a5_amariEtDifficilesSuntIdem ∧
  disputatio_q158_a5 M

/-- `II-II.q158.a6` clause: anger is a capital vice both by desirability of just/honest vengeance and by impetuous precipitation of the mind. -/
def clause_q158_a6 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a6_vitiumCapitaleExQuoMultaVitiaOriuntur ∧
  M.q158_a6_obiectumAllicitSubRationeIustiEtHonesti ∧
  M.q158_a6_impetusPraecipitatMentemAdInordinata ∧
  M.q158_a6_iraEstVitiumCapitale ∧
  ¬ M.q158_a6_iraNonEstVitiumCapitale ∧
  disputatio_q158_a6 M

/-- `II-II.q158.a7` clause: six daughters of anger across heart (*indignatio*, *tumor mentis*), mouth (*clamor*, *blasphemia*, *contumelia*), and deed (*rixae*). -/
def clause_q158_a7 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a7_inCordeIndignatioEtTumorMentis ∧
  M.q158_a7_inOreClamorBlasphemiaEtContumelia ∧
  M.q158_a7_inFactoRixaeOmniaNocumenta ∧
  M.q158_a7_sedesCordis = .inCorde ∧
  M.q158_a7_sedesOris = .inOre ∧
  M.q158_a7_sedesFacti = .inFacto ∧
  M.q158_a7_filiaIndignatio = .indignatio ∧
  M.q158_a7_filiaRixae = .rixae ∧
  ¬ M.q158_a7_sexFiliaeInconvenienterAssignantur ∧
  disputatio_q158_a7 M

/-- `II-II.q158.a8` clause: lack of voluntary rational judgment-anger is a sin, and total lack of consequent sensitive anger is vicious *ex consequenti*. -/
def clause_q158_a8 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q158_a8_defectusSimplicisMotusVoluntatisPeccatum ∧
  M.q158_a8_motusSensitivusConsequiturVoluntarium ∧
  M.q158_a8_defectusPassionisIraeExConsequentiVitiosus ∧
  ¬ M.q158_a8_defectusIraeNunquamEstVitiosus ∧
  disputatio_q158_a8 M

/-- `II-II.q159.a1` clause: cruelty (*crudelitas*, hardness of heart in exacting punishment) directly opposes clemency's *dulcedo animi*. -/
def clause_q159_a1 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q159_a1_crudelitasACruditateContraDulcedinem ∧
  M.q159_a1_atrocitasAnimiInExigendisPoenis ∧
  M.q159_a1_directeOpponiturClementiae ∧
  M.q159_a1_differtAbImmisericordiaEtIniustitia ∧
  ¬ M.q159_a1_crudelitasNonOpponiturClementiae ∧
  disputatio_q159_a1 M

/-- `II-II.q159.a2` clause: cruelty (regarding fault but exceeding measure) differs from bestial savagery (delighting in torture without regard to fault). -/
def clause_q159_a2 (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  M.q159_a2_saevitiaNonConsideratCulpamSedCruciatum ∧
  M.q159_a2_saevitiaContineturSubBestialitate ∧
  M.q159_a2_crudelitasAttenditCulpamSedExceditModum ∧
  M.q159_a2_differuntUtMalitiaHumanaABestialitate ∧
  ¬ M.q159_a2_crudelitasEtSaevitiaSuntIdem ∧
  M.gradusCrudelitatis = .substantiaCompositaRationalis ∧
  M.gradusSaevitiae = .substantiaCorporeaBruta ∧
  M.distCrudelitasSaevitia.idemRe ratio_ExcessusPoenae ratio_ExcessusPoenae ∧
  M.distCrudelitasSaevitia.differensRatione ratio_CrudelitasHumana ratio_SaevitiaBestialis ∧
  disputatio_q159_a2 M

/-- Conjunction of all 22 Disputatio resolution predicates (all 22 bijective; 0 non-bijective). -/
def DisputatioSoundness (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  disputatio_q155_a1 M ∧ disputatio_q155_a2 M ∧ disputatio_q155_a3 M ∧ disputatio_q155_a4 M ∧
  disputatio_q156_a1 M ∧ disputatio_q156_a2 M ∧ disputatio_q156_a3 M ∧ disputatio_q156_a4 M ∧
  disputatio_q157_a1 M ∧ disputatio_q157_a2 M ∧ disputatio_q157_a3 M ∧ disputatio_q157_a4 M ∧
  disputatio_q158_a1 M ∧ disputatio_q158_a2 M ∧ disputatio_q158_a3 M ∧ disputatio_q158_a4 M ∧
  disputatio_q158_a5 M ∧ disputatio_q158_a6 M ∧ disputatio_q158_a7 M ∧ disputatio_q158_a8 M ∧
  disputatio_q159_a1 M ∧ disputatio_q159_a2 M

/-- Restrictive adjudicated body for `II_II_Q155_Q159_DeTemperantia`, conjoining all 22 article
    doctrines, explicit `ImplicitPremises` (`IP-1551..IP-1555`), and full bijective `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q155_Q159_DeTemperantiaState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q155_a1 M ∧ clause_q155_a2 M ∧ clause_q155_a3 M ∧ clause_q155_a4 M ∧
  clause_q156_a1 M ∧ clause_q156_a2 M ∧ clause_q156_a3 M ∧ clause_q156_a4 M ∧
  clause_q157_a1 M ∧ clause_q157_a2 M ∧ clause_q157_a3 M ∧ clause_q157_a4 M ∧
  clause_q158_a1 M ∧ clause_q158_a2 M ∧ clause_q158_a3 M ∧ clause_q158_a4 M ∧
  clause_q158_a5 M ∧ clause_q158_a6 M ∧ clause_q158_a7 M ∧ clause_q158_a8 M ∧
  clause_q159_a1 M ∧ clause_q159_a2 M

/-! ### Quaestio 155: De Continentia (4 Articles) -/

/--
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Virtus", "Ratio", "IdemRe", "DifferensRatione"]
@english_summary "Continence is taken in two ways: as complete abstention from venereal pleasure (virginity/widowhood), it is a true virtue; as Aristotelian resistance of reason to vehement evil desires, it is an imperfect mixture falling short of perfect moral virtue because sensitive appetite still resists (IP-1551)."
-/
theorem thm_II_II_q155_a1 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.genusActusContinentiae = .actusHumanus ∧
    M.q155_a1_duplexSignificatioContinentiae ∧
    M.q155_a1_perfectaVirginitasEtViduitasEstVirtus ∧
    M.q155_a1_aristotelicaResistentiaMixtumEst ∧
    M.q155_a1_largiusPrincipiumLaudabiliumVirtusEst ∧
    M.q155_a1_sigPerfecta ≠ M.q155_a1_sigResistentia ∧
    ¬ M.q155_a1_resistentiaEstVirtusMoralisPerfecta ∧
    M.distContinentiaDuplex.idemRe ratio_Continentia ratio_Continentia ∧
    M.distContinentiaDuplex.differensRatione ratio_ContinentiaPerfectaVirginalis ratio_ContinentiaAristotelica ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q155_a1 M := by
  rcases hB with ⟨hIP, h155_1, _⟩
  rcases h155_1 with ⟨hGA, h1, h2, h3, h4, hSP, hSR, hNot, hIdem, hDiff, hDisp⟩
  have hBridge := M.ip.bridge_ip_1551_continentia_et_electio hIP.1
  have hNe : M.q155_a1_sigPerfecta ≠ M.q155_a1_sigResistentia := by
    rw [hSP, hSR]; intro h; cases h
  exact ⟨hGA, h1, h2, h3, h4, hNe, hNot, hIdem, hDiff, hBridge.2.2, hDisp⟩

/--
@provenance st_id="II-II.q155.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Simpliciter", "SecundumQuid", "PerAccidens", "Ratio"]
@english_summary "Because natural inclinations are the principles of all supervening impulses, continence properly concerns desires for pleasures of touch necessary for preserving the individual and the species, and applies to fear, anger, or riches only secundum quid (IP-1551)."
-/
theorem thm_II_II_q155_a2 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q155_a2_refrenatPassionesImpellentes ∧
    M.q155_a2_inclinationesNaturalesPrincipia ∧
    M.q155_a2_materiaPropriaDelectationesTactus ∧
    M.q155_a2_conservatioIndividuiEtSpeciei ∧
    M.q155_a2_circatimoremetDivitiasSecundumQuid ∧
    ¬ M.q155_a2_timorEtDivitiaeMateriaPropria ∧
    ¬ M.qualContinentiaSecundumQuid.simpliciter ratio_ContinentiaIraeEtDivitiarum ∧
    M.qualContinentiaSecundumQuid.secundumQuid .perAccidens ratio_ContinentiaIraeEtDivitiarum ∧
    disputatio_q155_a2 M := by
  rcases hB with ⟨_, _, h155_2, _⟩
  rcases h155_2 with ⟨h1, h2, h3, h4, h5, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, h4, h5, hNot, hNS, hSec, hDisp⟩

/--
@provenance st_id="II-II.q155.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Electio", "Ratio", "Virtus"]
@english_summary "Since both continent and incontinent share vehement evil desires in the concupiscible power and right reason outside passion, their primary difference lies in choice (electio); hence continence resides in the will as its subject (IP-1551)."
-/
theorem thm_II_II_q155_a3 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q155_a3_concupiscibilisSimilisInUtroque ∧
    M.q155_a3_ratioRectaInUtroqueExtraPassionem ∧
    M.q155_a3_differentiaPrimaInElectione ∧
    M.q155_a3_subiectumEstVoluntas ∧
    M.q155_a3_subiectumContinentiae = .voluntasPerElectionem ∧
    M.q155_a3_subiectumContinentiae ≠ .visConcupiscibilis ∧
    ¬ M.q155_a3_subiectumEstVisConcupiscibilis ∧
    disputatio_q155_a3 M := by
  rcases hB with ⟨_, _, _, h155_3, _⟩
  rcases h155_3 with ⟨h1, h2, h3, h4, hSub, hNot, hDisp⟩
  have hNe : M.q155_a3_subiectumContinentiae ≠ .visConcupiscibilis := by
    rw [hSub]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hSub, hNe, hNot, hDisp⟩

/--
@provenance st_id="II-II.q155.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Temperantia", "Ratio", "Virtus", "Simpliciter"]
@english_summary "Taken as total venereal abstention, continence excels temperance simpliciter; taken as Aristotelian resistance to vehement desires, temperance is far greater because the good of reason flourishes even in the tamed sensitive appetite (IP-1551)."
-/
theorem thm_II_II_q155_a4 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q155_a4_cessatioVenereaPotiorTemperantiaSimpliciter ∧
    M.q155_a4_temperantiaPotiorResistentia ∧
    M.q155_a4_appetitusSensitivusEdomitusInTemperato ∧
    M.q155_a4_continentiaAdTemperantiamUtImperfectum ∧
    ¬ M.q155_a4_resistentiaPotiorTemperantia ∧
    disputatio_q155_a4 M := by
  rcases hB with ⟨_, _, _, _, h155_4, _⟩
  rcases h155_4 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/-! ### Quaestio 156: De Incontinentia (4 Articles) -/

/--
@provenance st_id="II-II.q156.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Incontinentia", "PerSe", "PerAccidens", "Ratio"]
@english_summary "Incontinence belongs per se to the soul failing to resist passion (by impetuosity before counsel or weakness after counsel), while bodily temperament provides only an occasional cause per accidens because man can always resist while the use of reason remains (IP-1552)."
-/
theorem thm_II_II_q156_a1 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.causaIncontinentiaeAnima = .perSe ∧
    M.causaIncontinentiaeCorpus = .perAccidens ∧
    M.causaIncontinentiaeAnima ≠ M.causaIncontinentiaeCorpus ∧
    M.q156_a1_corpusSolamOccasionemPraestat ∧
    M.q156_a1_duranteUsuRationisPotestResistere ∧
    M.q156_a1_amentiaTollitRationemIncontinentiae ∧
    M.q156_a1_causaPerSeExParteAnimae ∧
    M.q156_a1_impetuositasEtDebilitasModi ∧
    M.q156_a1_modusImpetuositas ≠ M.q156_a1_modusDebilitas ∧
    ¬ M.q156_a1_corpusEstCausaPerSeIncontinentiae ∧
    disputatio_q156_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, h156_1, _⟩
  rcases h156_1 with ⟨hCA, hCC, h1, h2, h3, h4, h5, hMI, hMD, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1552_incontinentia_et_intemperantia hIP.2.1
  have hNeC : M.causaIncontinentiaeAnima ≠ M.causaIncontinentiaeCorpus := by
    rw [hCA, hCC]; exact hBridge.1
  have hNeM : M.q156_a1_modusImpetuositas ≠ M.q156_a1_modusDebilitas := by
    rw [hMI, hMD]; intro h; cases h
  exact ⟨hCA, hCC, hNeC, h1, h2, h3, h4, h5, hNeM, hNot, hDisp⟩

/--
@provenance st_id="II-II.q156.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Incontinentia", "Vitium", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Considered properly and simpliciter (touch) or secundum quid (honors/riches), incontinence is a sin by departing from reason; considered metaphorically as being wholly led by desire for virtue, it is no sin but pertains to perfection of virtue (IP-1552)."
-/
theorem thm_II_II_q156_a2 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q156_a2_proprieEtSimpliciterEstPeccatum ∧
    M.q156_a2_recessusARationeEtTurpesDelectationes ∧
    M.q156_a2_secundumQuidHonorumEtDivitiarumPeccatum ∧
    M.q156_a2_secundumSimilitudinemVirtutumNonPeccatum ∧
    M.q156_a2_gradusSimpliciter ≠ M.q156_a2_gradusSimilitudinis ∧
    ¬ M.q156_a2_incontinentiaVirtutumEstPeccatum ∧
    ¬ M.qualIncontinentiaSimilitudinis.simpliciter ratio_IncontinentiaSimilitudinis ∧
    M.qualIncontinentiaSimilitudinis.secundumQuid .perAccidens ratio_IncontinentiaSimilitudinis ∧
    disputatio_q156_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, h156_2, _⟩
  rcases h156_2 with ⟨h1, h2, h3, h4, hGS, _, hGSim, hNot, hNS, hSec, hDisp⟩
  have hNe : M.q156_a2_gradusSimpliciter ≠ M.q156_a2_gradusSimilitudinis := by
    rw [hGS, hGSim]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hNe, hNot, hNS, hSec, hDisp⟩

/--
@provenance st_id="II-II.q156.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Incontinentia", "Electio", "Habitus", "Vitium"]
@english_summary "Because sin consists chiefly in the will, the intemperate man sins much more gravely than the incontinent: he chooses sin from an acquired habit and rejoices without repentance, whereas the incontinent yields to passing passion and repents at once (IP-1552)."
-/
theorem thm_II_II_q156_a3 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q156_a3_peccatumPraecipueInVoluntate ∧
    M.q156_a3_intemperatusEligitExHabituNonPoenitet ∧
    M.q156_a3_incontinensExPassioneTranseuntePoenitet ∧
    M.q156_a3_intemperatusMultoPeiorIncontinente ∧
    ¬ M.q156_a3_incontinensGraviusPeccatIntemperato ∧
    disputatio_q156_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, h156_3, _⟩
  rcases h156_3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q156.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Incontinentia", "Ira", "Ratio", "Vitium"]
@english_summary "On the part of the passion, incontinence of desire is more disgraceful than incontinence of anger because anger partakes somewhat of reason, acts openly, and stems from displeasure; yet on the part of resulting harm to neighbor, incontinence of anger is mostly graver (IP-1552)."
-/
theorem thm_II_II_q156_a4 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q156_a4_exPartePassionisConcupiscentiaTurpior ∧
    M.q156_a4_iraParticipatAliqualiterRatione ∧
    M.q156_a4_iraOperaturManifesteEtExTristitia ∧
    M.q156_a4_exParteMaliConsequentisIraPlerumqueGravior ∧
    ¬ M.q156_a4_incontinensIraeTurpiorExPartePassionis ∧
    disputatio_q156_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, h156_4, _⟩
  rcases h156_4 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/-! ### Quaestio 157: De Clementia et Mansuetudine (4 Articles) -/

/--
@provenance st_id="II-II.q157.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Clementia", "Mansuetudo", "IdemRe", "DifferensRatione", "Ira"]
@english_summary "Clemency and meekness concur toward mitigating punishment insofar as anger provokes excessive severity, yet they differ specifically: clemency moderates external punishment whereas meekness properly mitigates the internal passion of anger (IP-1553)."
-/
theorem thm_II_II_q157_a1 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q157_a1_virtutesPassionumEtActionumConcurrunt ∧
    M.q157_a1_mansuetudoMitigatPassionemIrae ∧
    M.q157_a1_clementiaModeratExterioremPunitionem ∧
    M.q157_a1_differuntSpecieClementiaEtMansuetudo ∧
    ¬ M.q157_a1_clementiaEtMansuetudoPenitusIdem ∧
    M.distClementiaMansuetudo.idemRe ratio_Refrenatio ratio_Refrenatio ∧
    M.distClementiaMansuetudo.differensRatione ratio_Clementia ratio_Mansuetudo ∧
    disputatio_q157_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, h157_1, _⟩
  rcases h157_1 with ⟨h1, h2, h3, h4, hNot, hIdem, hDiff, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hIdem, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q157.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Clementia", "Mansuetudo", "Virtus", "Ratio"]
@english_summary "Because moral virtue consists in subjecting appetite to reason, both clemency (guided by reason in mitigating punishment) and meekness (moderating anger by right reason) are genuine moral virtues compatible with rational severity (IP-1553)."
-/
theorem thm_II_II_q157_a2 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q157_a2_ratioVirtutisSubjectioAppetitusRationi ∧
    M.q157_a2_clementiaEtMansuetudoSubdunturRationi ∧
    M.q157_a2_utraqueEstVirtusMoralis ∧
    M.q157_a2_compatibilisCumSeveritateRationali ∧
    ¬ M.q157_a2_nequeClementiaNequeMansuetudoVirtus ∧
    M.mediumMansuetudinis = .mediumRationis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    disputatio_q157_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, h157_2, _⟩
  rcases h157_2 with ⟨h1, h2, h3, h4, hNot, hMed, hDisp⟩
  have hBridge := M.ip.bridge_ip_1553_clementia_et_mansuetudo hIP.2.2.1
  exact ⟨h1, h2, h3, h4, hNot, hMed, hBridge.2.1, hDisp⟩

/--
@provenance st_id="II-II.q157.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Clementia", "Mansuetudo", "Temperantia", "Virtus"]
@english_summary "Clemency and meekness are annexed as potential parts to temperance as principal virtue because they imitate its characteristic mode of restraint (refrenatio), while clemency remains distinct from epieikeia (IP-1553)."
-/
theorem thm_II_II_q157_a3 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q157_a3_partesAssignanturSecundumModumVirtutis ∧
    M.q157_a3_modusTemperantiaeInRefrenatione ∧
    M.q157_a3_utraqueEstParsPotentialisTemperantiae ∧
    M.q157_a3_clementiaDiffertAbEpieikeia ∧
    ¬ M.q157_a3_nonSuntPartesTemperantiae ∧
    disputatio_q157_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, h157_3, _⟩
  rcases h157_3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q157.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Clementia", "Mansuetudo", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Clemency and meekness are not the greatest virtues simpliciter—since ordering directly to good surpasses restraining evil—yet secundum quid meekness excels by keeping man self-possessed for truth and clemency approaches charity (IP-1553)."
-/
theorem thm_II_II_q157_a4 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q157_a4_nonSuntPotissimaeSimpliciter ∧
    M.q157_a4_meliusConsequiBonumQuamCarereMalo ∧
    M.q157_a4_mansuetudoFacitHominemCompotemSui ∧
    M.q157_a4_clementiaAcceditAdCaritatem ∧
    ¬ M.q157_a4_clementiaEtMansuetudoPotissimaeSimpliciter ∧
    ¬ M.qualPraecellentiaMansuetudinis.simpliciter ratio_PraecellentiaMansuetudinis ∧
    M.qualPraecellentiaMansuetudinis.secundumQuid .mediumRationis ratio_PraecellentiaMansuetudinis ∧
    disputatio_q157_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, h157_4, _⟩
  rcases h157_4 with ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩

/-! ### Quaestio 158: De Ira (8 Articles) -/

/--
@provenance st_id="II-II.q158.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Ratio", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Anger as a passion desiring revenge is not evil by species (unlike envy), since revenge may be desired well or ill; when regulated according to right reason, being angry is lawful and praiseworthy (IP-1554)."
-/
theorem thm_II_II_q158_a1 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a1_iraEstPassioAppetitusSensitivi ∧
    M.q158_a1_malumInPassioneExSpecieVelQuantitate ∧
    M.q158_a1_vindictaPotestBeneEtMaleAppeti ∧
    M.q158_a1_irasciSecundumRationemRectamLaudabile ∧
    ¬ M.q158_a1_irasciSemperIllicitumEtMalum ∧
    ¬ M.qualIraUtMalum.simpliciter ratio_IraUtMalum ∧
    M.qualIraUtMalum.secundumQuid .perAccidens ratio_IraUtMalum ∧
    M.ordoModalis.conveniens M.q158_a1_irasciSecundumRationemRectamLaudabile ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q158_a1_irasciSecundumRationemRectamLaudabile ∧
    disputatio_q158_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h158_1, _⟩
  rcases h158_1 with ⟨h1, h2, h3, h4, hNot, hNS, hSec, hConv, hNAbs, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hNS, hSec, hConv, hNAbs, hDisp⟩

/--
@provenance st_id="II-II.q158.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Iustitia", "Ratio", "Vitium"]
@english_summary "Anger ordered to just revenge (ira per zelum) is praiseworthy, whereas anger is a sin when it departs from reason's order either in its object (unjust vengeance) or in an immoderate inward or outward mode (IP-1554)."
-/
theorem thm_II_II_q158_a2 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a2_iraPerZelumSecundumOrdinemRationis ∧
    M.q158_a2_iraPerVitiumContraOrdinemInObiecto ∧
    M.q158_a2_immoderatusModusNonAbsquePeccato ∧
    ¬ M.q158_a2_iraNunquamEstPeccatum ∧
    M.relIustaVindicta.ipsaResIusta ratio_IustaVindicta ∧
    M.relIustaVindicta.estAlteritas ratio_IustaVindicta ∧
    disputatio_q158_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h158_2, _⟩
  rcases h158_2 with ⟨h1, h2, h3, hNot, hIus, hAlt, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hIus, hAlt, hDisp⟩

/--
@provenance st_id="II-II.q158.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "PeccatumMortale", "PeccatumVeniale", "Iustitia"]
@english_summary "Not all anger is mortal sin: desiring unjust revenge is mortal ex genere (unless venial by pre-deliberative impulse or trifling matter), whereas immoderation solely in mode is venial ex genere unless it breaks charity (IP-1554)."
-/
theorem thm_II_II_q158_a3 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a3_iniustaVindictaMortaleExGenere ∧
    M.q158_a3_venialePropterImperfectionemActus ∧
    M.q158_a3_inordinatioModiVenialisExGenere ∧
    M.q158_a3_mortalisSiExcidatADilectioneDeiEtProximi ∧
    ¬ M.q158_a3_omnisIraEstPeccatumMortale ∧
    disputatio_q158_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h158_3, _⟩
  rcases h158_3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q158.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Iustitia", "Vitium", "Ratio"]
@english_summary "Anger is not the most grievous sin: objectively, hatred and envy (seeking evil as such or for glory) and concupiscence (pleasurable/useful good vs. justice) exceed anger, which has pre-eminence only in vehemence and speed of movement (IP-1554)."
-/
theorem thm_II_II_q158_a4 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a4_odiumEtInvidiaGravioraQuamIraInObiecto ∧
    M.q158_a4_concupiscentiaGraviorQuamIraAbsolute ∧
    M.q158_a4_iraHabetExcellentiamInVehementiaModi ∧
    ¬ M.q158_a4_iraEstGravissimumPeccatorumSimpliciter ∧
    disputatio_q158_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h158_4, _⟩
  rcases h158_4 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp⟩

/--
@provenance st_id="II-II.q158.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Vitium", "Ratio"]
@english_summary "The Philosopher suitably assigns three species of sinful anger: choleric (acuti) from hasty origin, sullen (amari) from long memory of injury, and ill-tempered (difficiles) from stubborn insistence on punishment (IP-1554)."
-/
theorem thm_II_II_q158_a5 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a5_acutiExOrigineCitoIrascuntur ∧
    M.q158_a5_amariExDiuturnaMemoriaIniuriae ∧
    M.q158_a5_difficilesObstinatoAppetituVindictae ∧
    M.q158_a5_speciesAcuti ≠ M.q158_a5_speciesAmari ∧
    M.q158_a5_speciesAmari ≠ M.q158_a5_speciesDifficiles ∧
    ¬ M.q158_a5_amariEtDifficilesSuntIdem ∧
    disputatio_q158_a5 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h158_5, _⟩
  rcases h158_5 with ⟨h1, h2, h3, hAc, hAm, hDif, hNot, hDisp⟩
  have hNe1 : M.q158_a5_speciesAcuti ≠ M.q158_a5_speciesAmari := by
    rw [hAc, hAm]; intro h; cases h
  have hNe2 : M.q158_a5_speciesAmari ≠ M.q158_a5_speciesDifficiles := by
    rw [hAm, hDif]; intro h; cases h
  exact ⟨h1, h2, h3, hNe1, hNe2, hNot, hDisp⟩

/--
@provenance st_id="II-II.q158.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Vitium", "Iustitia"]
@english_summary "Anger is a capital vice from which many vices arise, both because revenge under the aspect of just and honest goodness strongly attracts the appetite and because its impetuosity precipitates the mind into all manner of disorder (IP-1554)."
-/
theorem thm_II_II_q158_a6 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a6_vitiumCapitaleExQuoMultaVitiaOriuntur ∧
    M.q158_a6_obiectumAllicitSubRationeIustiEtHonesti ∧
    M.q158_a6_impetusPraecipitatMentemAdInordinata ∧
    M.q158_a6_iraEstVitiumCapitale ∧
    ¬ M.q158_a6_iraNonEstVitiumCapitale ∧
    disputatio_q158_a6 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h158_6, _⟩
  rcases h158_6 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q158.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Vitium", "Ratio"]
@english_summary "Six daughters are fittingly assigned to anger across three stages: indignation and swelling of the mind in thought, clamor, blasphemy, and contumely in speech, and quarrels (rixae) in injurious deeds (IP-1554)."
-/
theorem thm_II_II_q158_a7 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a7_inCordeIndignatioEtTumorMentis ∧
    M.q158_a7_inOreClamorBlasphemiaEtContumelia ∧
    M.q158_a7_inFactoRixaeOmniaNocumenta ∧
    M.q158_a7_sedesCordis ≠ M.q158_a7_sedesOris ∧
    M.q158_a7_sedesOris ≠ M.q158_a7_sedesFacti ∧
    M.q158_a7_filiaIndignatio ≠ M.q158_a7_filiaRixae ∧
    ¬ M.q158_a7_sexFiliaeInconvenienterAssignantur ∧
    disputatio_q158_a7 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h158_7, _⟩
  rcases h158_7 with ⟨h1, h2, h3, hSC, hSO, hSF, hFI, hFR, hNot, hDisp⟩
  have hNe1 : M.q158_a7_sedesCordis ≠ M.q158_a7_sedesOris := by
    rw [hSC, hSO]; intro h; cases h
  have hNe2 : M.q158_a7_sedesOris ≠ M.q158_a7_sedesFacti := by
    rw [hSO, hSF]; intro h; cases h
  have hNe3 : M.q158_a7_filiaIndignatio ≠ M.q158_a7_filiaRixae := by
    rw [hFI, hFR]; intro h; cases h
  exact ⟨h1, h2, h3, hNe1, hNe2, hNe3, hNot, hDisp⟩

/--
@provenance st_id="II-II.q158.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Vitium", "Ratio"]
@english_summary "Lack of the simple voluntary movement of will to punish by reason's judgment is a sin, and total lack of the consequent passion of anger in the sensitive appetite is also vicious ex consequenti as manifesting a weak or absent rational will (IP-1554)."
-/
theorem thm_II_II_q158_a8 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q158_a8_defectusSimplicisMotusVoluntatisPeccatum ∧
    M.q158_a8_motusSensitivusConsequiturVoluntarium ∧
    M.q158_a8_defectusPassionisIraeExConsequentiVitiosus ∧
    ¬ M.q158_a8_defectusIraeNunquamEstVitiosus ∧
    disputatio_q158_a8 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h158_8, _⟩
  rcases h158_8 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp⟩

/-! ### Quaestio 159: De Crudelitate (2 Articles) -/

/--
@provenance st_id="II-II.q159.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Crudelitas", "Clementia", "Iustitia", "Vitium"]
@english_summary "Cruelty, named from rawness (cruditas) as opposed to clemency's sweetness of soul, is hardness of heart in exacting punishment and is directly opposed to clemency, distinct from mercilessness and external injustice (IP-1555)."
-/
theorem thm_II_II_q159_a1 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q159_a1_crudelitasACruditateContraDulcedinem ∧
    M.q159_a1_atrocitasAnimiInExigendisPoenis ∧
    M.q159_a1_directeOpponiturClementiae ∧
    M.q159_a1_differtAbImmisericordiaEtIniustitia ∧
    ¬ M.q159_a1_crudelitasNonOpponiturClementiae ∧
    disputatio_q159_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h159_1, _⟩
  rcases h159_1 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q159.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Crudelitas", "Saevitia", "IdemRe", "DifferensRatione", "Vitium"]
@english_summary "Cruelty regards a fault in the one punished while exceeding due measure, whereas savagery or brutality disregards fault altogether to delight in human torture; hence cruelty differs from savagery as human malice differs from bestiality (IP-1555)."
-/
theorem thm_II_II_q159_a2 (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q159_a2_saevitiaNonConsideratCulpamSedCruciatum ∧
    M.q159_a2_saevitiaContineturSubBestialitate ∧
    M.q159_a2_crudelitasAttenditCulpamSedExceditModum ∧
    M.q159_a2_differuntUtMalitiaHumanaABestialitate ∧
    ¬ M.q159_a2_crudelitasEtSaevitiaSuntIdem ∧
    M.gradusCrudelitatis ≠ M.gradusSaevitiae ∧
    M.distCrudelitasSaevitia.idemRe ratio_ExcessusPoenae ratio_ExcessusPoenae ∧
    M.distCrudelitasSaevitia.differensRatione ratio_CrudelitasHumana ratio_SaevitiaBestialis ∧
    disputatio_q159_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h159_2⟩
  rcases h159_2 with ⟨h1, h2, h3, h4, hNot, hGC, hGS, hIdem, hDiff, hDisp⟩
  have hBridge := M.ip.bridge_ip_1555_crudelitas_et_saevitia hIP.2.2.2.2
  have hNe : M.gradusCrudelitatis ≠ M.gradusSaevitiae := by
    rw [hGC, hGS]; exact hBridge.2.2
  exact ⟨h1, h2, h3, h4, hNot, hNe, hIdem, hDiff, hDisp⟩

/-! ### Bijective Disputatio Verification, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Clementia", "Ira", "Crudelitas"]
@english_summary "Certifies full DisputatioSoundness across all 22 bijective articles in ST II-II qq. 155-159 (non-bijective Disputatio articles: none)."
-/
theorem disputatio_all_bijective
    (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    DisputatioSoundness M ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q155_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q156_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q157_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q158_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q159_a2 := by
  have d155_1 := (thm_II_II_q155_a1 M hB).2.2.2.2.2.2.2.2.2.2
  have d155_2 := (thm_II_II_q155_a2 M hB).2.2.2.2.2.2.2.2
  have d155_3 := (thm_II_II_q155_a3 M hB).2.2.2.2.2.2.2
  have d155_4 := (thm_II_II_q155_a4 M hB).2.2.2.2.2
  have d156_1 := (thm_II_II_q156_a1 M hB).2.2.2.2.2.2.2.2.2.2
  have d156_2 := (thm_II_II_q156_a2 M hB).2.2.2.2.2.2.2.2
  have d156_3 := (thm_II_II_q156_a3 M hB).2.2.2.2.2
  have d156_4 := (thm_II_II_q156_a4 M hB).2.2.2.2.2
  have d157_1 := (thm_II_II_q157_a1 M hB).2.2.2.2.2.2.2
  have d157_2 := (thm_II_II_q157_a2 M hB).2.2.2.2.2.2.2
  have d157_3 := (thm_II_II_q157_a3 M hB).2.2.2.2.2
  have d157_4 := (thm_II_II_q157_a4 M hB).2.2.2.2.2.2.2
  have d158_1 := (thm_II_II_q158_a1 M hB).2.2.2.2.2.2.2.2.2
  have d158_2 := (thm_II_II_q158_a2 M hB).2.2.2.2.2.2
  have d158_3 := (thm_II_II_q158_a3 M hB).2.2.2.2.2
  have d158_4 := (thm_II_II_q158_a4 M hB).2.2.2.2
  have d158_5 := (thm_II_II_q158_a5 M hB).2.2.2.2.2.2
  have d158_6 := (thm_II_II_q158_a6 M hB).2.2.2.2.2
  have d158_7 := (thm_II_II_q158_a7 M hB).2.2.2.2.2.2.2
  have d158_8 := (thm_II_II_q158_a8 M hB).2.2.2.2
  have d159_1 := (thm_II_II_q159_a1 M hB).2.2.2.2.2
  have d159_2 := (thm_II_II_q159_a2 M hB).2.2.2.2.2.2.2.2
  refine ⟨⟨d155_1, d155_2, d155_3, d155_4, d156_1, d156_2, d156_3, d156_4,
           d157_1, d157_2, d157_3, d157_4, d158_1, d158_2, d158_3, d158_4,
           d158_5, d158_6, d158_7, d158_8, d159_1, d159_2⟩,
          d155_1.1, d156_1.1, d157_1.1, d158_1.1, d159_2.1⟩

/--
@provenance st_id="II-II.q158.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Clementia", "Ira", "Crudelitas", "Saevitia"]
@english_summary "Demonstrates that key doctrinal mutations across qq. 155-159 (seating continence in the concupiscible, equating incontinent with intemperate gravity, identifying clemency and meekness, Stoic prohibition of all anger, treating all anger as mortal, or collapsing cruelty into bestial savagery) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q155_Q159_DeTemperantiaState) :
    (M.q155_a3_subiectumEstVisConcupiscibilis → ¬ RespondeoBody M) ∧
    (M.q156_a3_incontinensGraviusPeccatIntemperato → ¬ RespondeoBody M) ∧
    (M.q157_a1_clementiaEtMansuetudoPenitusIdem → ¬ RespondeoBody M) ∧
    (M.q158_a1_irasciSemperIllicitumEtMalum → ¬ RespondeoBody M) ∧
    (M.q158_a3_omnisIraEstPeccatumMortale → ¬ RespondeoBody M) ∧
    (M.q159_a2_crudelitasEtSaevitiaSuntIdem → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q155_a3 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q156_a3 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q157_a1 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q158_a1 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q158_a3 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q159_a2 M hB).2.2.2.2.1 h

/--
@provenance st_id="II-II.q156.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Clementia", "Ira", "Crudelitas"]
@english_summary "Physics-invariance witness (IP-PHYS-1551) confirming that all core moral-psychological doctrines derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q155_Q159_DeTemperantiaState) (hB : RespondeoBody M) :
    (C.elementaQuattuorLocusNat →
      M.q155_a3_subiectumEstVoluntas ∧ M.q156_a1_causaPerSeExParteAnimae ∧
      M.q158_a1_irasciSecundumRationemRectamLaudabile ∧ M.q159_a1_directeOpponiturClementiae) ∧
    (¬ C.elementaQuattuorLocusNat →
      M.q155_a3_subiectumEstVoluntas ∧ M.q156_a1_causaPerSeExParteAnimae ∧
      M.q158_a1_irasciSecundumRationemRectamLaudabile ∧ M.q159_a1_directeOpponiturClementiae) := by
  have h155 := (thm_II_II_q155_a3 M hB).2.2.2.1
  have h156 := (thm_II_II_q156_a1 M hB).2.2.2.2.2.2.1
  have h158 := (thm_II_II_q158_a1 M hB).2.2.2.1
  have h159 := (thm_II_II_q159_a1 M hB).2.2.1
  exact ⟨fun _ => ⟨h155, h156, h158, h159⟩, fun _ => ⟨h155, h156, h158, h159⟩⟩

end FormalSumma.Adjudicated.II_II_Q155_Q159_DeTemperantia
