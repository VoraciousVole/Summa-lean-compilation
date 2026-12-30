import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q160_Q164_DeTemperantia

/-!
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Humilitas", "Magnanimitas", "Superbia", "PeccatumMortale", "PeccatumVeniale", "Virtus", "Habitus", "Ratio", "Natura", "Iustitia", "Gratia", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 160-164 (De modestia, humilitate, superbia, peccato primi hominis, et poena peccati primi hominis; 22 articles), integrating explicit ImplicitPremises (IP-1601..IP-1641) with PhysicalCosmology invariance and non-bijective Disputatio soundness for II-II.q160.a2 and II-II.q162.a8."
-/
namespace FormalSumma.Adjudicated.II_II_Q160_Q164_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q160_Q164_DeTemperantia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Four residual domains assigned to modesty following Cicero (`ST II-II, q. 160, a. 2`). -/
inductive MateriaModestiae where
  | motusAdExcellentiamHumilitas
  | desideriumCognitionisStudiositas
  | motusCorporalesEtEutrapelia
  | ornatusExterior
  deriving DecidableEq, Repr

/-- Twofold appetitive virtue toward the arduous good (`ST II-II, q. 161, a. 1`). -/
inductive VirtusBoniArdui where
  | humilitasRefrenans
  | magnanimitasRoborans
  deriving DecidableEq, Repr

/-- Dual acceptation of the irascible faculty (`ST II-II, q. 162, a. 3`). -/
inductive SedesIrascibilis where
  | strictaAppetitusSensitivus
  | communisEtIntellectiva
  deriving DecidableEq, Repr

/-- Gregory's four species of pride (`ST II-II, q. 162, a. 4`). -/
inductive SpeciesSuperbiae where
  | aSeipsoExistimareBonumDei
  | suisMeritisExistimareDatum
  | iactareQuodNonHabet
  | despectisAliisSingulariterVideri
  deriving DecidableEq, Repr

/-- Twofold likeness of God and threefold spiritual participation (`ST II-II, q. 163, a. 2`). -/
inductive ModusSimilitudinisDivinae where
  | aequiparantiaAbsoluta
  | imitatioParticipataScientiae
  | imitatioParticipataPotestatis
  deriving DecidableEq, Repr

/-- Dual dimension of the gravity of the first sin (`ST II-II, q. 163, aa. 3-4`). -/
inductive DimensionesGravitatis where
  | exSpecieSuperbiae
  | exConditionePersonae
  deriving DecidableEq, Repr

/-- Twofold mode of Genesis punishments (`ST II-II, q. 164, a. 2`). -/
inductive ModusPoenaeGenesis where
  | privatioParadisiEtObstacula
  | poenaeCorporisEtAnimae
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers (22 Articles) and `Ratio` Tokens -/

def id_II_II_q160_a1 : ArticulusId := ⟨"II-II.q160.a1"⟩
def id_II_II_q160_a2 : ArticulusId := ⟨"II-II.q160.a2"⟩
def id_II_II_q161_a1 : ArticulusId := ⟨"II-II.q161.a1"⟩
def id_II_II_q161_a2 : ArticulusId := ⟨"II-II.q161.a2"⟩
def id_II_II_q161_a3 : ArticulusId := ⟨"II-II.q161.a3"⟩
def id_II_II_q161_a4 : ArticulusId := ⟨"II-II.q161.a4"⟩
def id_II_II_q161_a5 : ArticulusId := ⟨"II-II.q161.a5"⟩
def id_II_II_q161_a6 : ArticulusId := ⟨"II-II.q161.a6"⟩
def id_II_II_q162_a1 : ArticulusId := ⟨"II-II.q162.a1"⟩
def id_II_II_q162_a2 : ArticulusId := ⟨"II-II.q162.a2"⟩
def id_II_II_q162_a3 : ArticulusId := ⟨"II-II.q162.a3"⟩
def id_II_II_q162_a4 : ArticulusId := ⟨"II-II.q162.a4"⟩
def id_II_II_q162_a5 : ArticulusId := ⟨"II-II.q162.a5"⟩
def id_II_II_q162_a6 : ArticulusId := ⟨"II-II.q162.a6"⟩
def id_II_II_q162_a7 : ArticulusId := ⟨"II-II.q162.a7"⟩
def id_II_II_q162_a8 : ArticulusId := ⟨"II-II.q162.a8"⟩
def id_II_II_q163_a1 : ArticulusId := ⟨"II-II.q163.a1"⟩
def id_II_II_q163_a2 : ArticulusId := ⟨"II-II.q163.a2"⟩
def id_II_II_q163_a3 : ArticulusId := ⟨"II-II.q163.a3"⟩
def id_II_II_q163_a4 : ArticulusId := ⟨"II-II.q163.a4"⟩
def id_II_II_q164_a1 : ArticulusId := ⟨"II-II.q164.a1"⟩
def id_II_II_q164_a2 : ArticulusId := ⟨"II-II.q164.a2"⟩

def ratio_Moderatio                     : Ratio := ⟨"moderatio"⟩
def ratio_Temperantia                   : Ratio := ⟨"temperantia"⟩
def ratio_Modestia                      : Ratio := ⟨"modestia"⟩
def ratio_ModestiaMateriaMediocris      : Ratio := ⟨"modestiaMateriaMediocris"⟩
def ratio_BonumArduum                   : Ratio := ⟨"bonumArduum"⟩
def ratio_Humilitas                     : Ratio := ⟨"humilitas"⟩
def ratio_Magnanimitas                  : Ratio := ⟨"magnanimitas"⟩
def ratio_HumilitasFundamentum          : Ratio := ⟨"humilitasFundamentumRemovensProhibens"⟩
def ratio_AppetitusExcellentiae         : Ratio := ⟨"appetitusExcellentiae"⟩
def ratio_SuperbiaSpecialis             : Ratio := ⟨"superbiaSpecialis"⟩
def ratio_SuperbiaReginaVitiorum        : Ratio := ⟨"superbiaReginaVitiorum"⟩
def ratio_PeccatumPrimiHominis          : Ratio := ⟨"peccatumPrimiHominisGravissimum"⟩
def ratio_MorsHominis                   : Ratio := ⟨"morsHominis"⟩
def ratio_MorsNaturalisExMateria        : Ratio := ⟨"morsNaturalisExMateria"⟩
def ratio_MorsPoenalisExGratiaSublata   : Ratio := ⟨"morsPoenalisExGratiaSublata"⟩

/-! ### Canonical Domain State (`II_II_Q160_Q164_DeTemperantiaState`) -/

/--
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Humilitas", "Superbia", "PeccatumMortale", "Virtus", "Ratio", "Natura", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Open, clean record state for ST II-II qq. 160-164 unifying explicit ImplicitPremises (IP-1601..IP-1641), Kernel structural interfaces, atomic doctrinal Prop fields for all 22 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the non-bijective Disputatio resolution graph."
-/
structure II_II_Q160_Q164_DeTemperantiaState where
  -- Explicit unstated bridge premises (IP-1601..IP-1641; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q160_Q164_DeTemperantia.ImplicitPremisesII_II_Q160_Q164_DeTemperantia

  -- Kernel structural interfaces
  ordoModalis                    : OrdoModalis
  qualModestiaMateria            : QualifiedPred Ratio CausalitasModus
  distTemperantiaModestia        : DistinctioReEtRatione Ratio
  qualHumilitasPotissima         : QualifiedPred Ratio CausalitasModus
  distHumilitasMagnanimitas      : DistinctioReEtRatione Ratio
  distSuperbiaDuplex             : DistinctioReEtRatione Ratio
  qualPeccatumPrimiHominis       : QualifiedPred Ratio CausalitasModus
  distMorsDuplex                 : DistinctioReEtRatione Ratio
  mediumModestiae                : MediumVirtutis
  genusActusSuperbiae            : GenusActus
  analogiaSimilitudinisDivinae   : AnalogiaEntis
  causaAversionisSuperbiae       : CausalitasModus
  causaGenericaSuperbiae         : CausalitasModus
  gradusHominis                  : GradusEntis

  -- Quaestio 160: De modestia (2 articles)
  q160_a1_temperantiaCircaDifficillimaTactus     : Prop
  q160_a1_vitaHumanaRequiritVirtutesCircaMinora  : Prop
  q160_a1_modestiaModeratMinoraMinusDifficilia   : Prop
  q160_a1_annectiturTemperantiaeUtPrincipali     : Prop
  q160_a1_modestiaEstVirtusPrincipalisSeorsum    : Prop

  q160_a2_tulliusSeparatTemperantiamEtClementiam : Prop
  q160_a2_quattuorGeneraMateriaeModestiae        : Prop
  q160_a2_respicitTamInterioresQuamExteriores    : Prop
  q160_a2_materiaHumilitas                       : MateriaModestiae
  q160_a2_materiaStudiositas                     : MateriaModestiae
  q160_a2_materiaEutrapelia                      : MateriaModestiae
  q160_a2_materiaOrnatus                         : MateriaModestiae
  q160_a2_modestiaEstTantumCircaExterioresActus  : Prop

  -- Quaestio 161: De humilitate (6 articles)
  q161_a1_bonumArduumAllicitEtRetrahit           : Prop
  q161_a1_spesEtDesperatioCircaArduum            : Prop
  q161_a1_humilitasRefrenatNeTendatImmoderate    : Prop
  q161_a1_magnanimitasRoboratContraDesperationem : Prop
  q161_a1_humilitasEstVirtus                     : Prop
  q161_a1_virtusHumilitas                        : VirtusBoniArdui
  q161_a1_virtusMagnanimitas                     : VirtusBoniArdui
  q161_a1_humilitasOpponiturMagnanimitati        : Prop

  q161_a2_cognitioPropriiDefectusEstRegula       : Prop
  q161_a2_essentialiterConsistitInAppetitu       : Prop
  q161_a2_moderatMotumAppetitusAdArdua           : Prop
  q161_a2_humilitasConsistitTantumInIudicio      : Prop

  q161_a3_inHomineEstQuodDeiEtQuodHominis        : Prop
  q161_a3_defectusEstHominisSalusEstDei          : Prop
  q161_a3_reverentiaDeiFundamentumSubiectionis   : Prop
  q161_a3_subiicereQuodSuumEstEiQuodDeiInAlio    : Prop
  q161_a3_subiicereDonaDeiApparentiInAlio        : Prop

  q161_a4_partesAssignanturSecundumModumVirtutis : Prop
  q161_a4_modusTemperantiaeInRefrenatione        : Prop
  q161_a4_humilitasSupprimitMotumSpei            : Prop
  q161_a4_estParsTemperantiaeSubModestiaTulliana : Prop
  q161_a4_humilitasNonEstParsModestiaeVelTemp    : Prop

  q161_a5_ordoRationisAttenditurAdFinemEtMedia   : Prop
  q161_a5_theologicaeIntellectualesIustitiaPrior : Prop
  q161_a5_humilitasSubiicitHominemOmniOrdini     : Prop
  q161_a5_primaInterAliisMoralibusEtFundamentum  : Prop
  q161_a5_humilitasEstMaximaVirtutumSimpliciter  : Prop

  q161_a6_duodecimGradusBenedictiConvenientes    : Prop
  q161_a6_radixDuodecimusTimorDei                : Prop
  q161_a6_gradusAppetitusEtAestimationis         : Prop
  q161_a6_signaExterioraInFactisVerbisGestibus   : Prop
  q161_a6_gradusBenedictiInconvenientes          : Prop

  -- Quaestio 162: De superbia (8 articles)
  q162_a1_superbiaTenditSupraQuodEst             : Prop
  q162_a1_ratioRectaExigitTenditAdProportionatum : Prop
  q162_a1_contraRationemRectamHabetRationemCulpae: Prop
  q162_a1_superbiaEstPeccatum                    : Prop
  q162_a1_superbiaNonEstPeccatum                 : Prop

  q162_a2_specialePeccatumExObiectoProprio       : Prop
  q162_a2_influxusGeneralisPerSeEtPerAccidens    : Prop
  q162_a2_nonOmniaPeccataSemperExSuperbia        : Prop
  q162_a2_aliquaPeccataExIgnorantiaVelInfirmitate: Prop
  q162_a2_superbiaEstTantumGeneralePeccatum     : Prop

  q162_a3_subiectumAscisciturExObiectoProprio    : Prop
  q162_a3_obiectumArduumCommuneSensibilibusEtSpir: Prop
  q162_a3_irascibilisCommuniterSumptaInIntellectu: Prop
  q162_a3_etiamInDaemonibusInvenitur             : Prop
  q162_a3_sedesStricta                           : SedesIrascibilis
  q162_a3_sedesCommunis                          : SedesIrascibilis
  q162_a3_superbiaInSoloAppetituSensitivo        : Prop

  q162_a4_quattuorSpeciesGregoriiConvenientes    : Prop
  q162_a4_exBonoInSeCausisEtModoHabendi          : Prop
  q162_a4_speciesASeipso                         : SpeciesSuperbiae
  q162_a4_speciesExMeritis                       : SpeciesSuperbiae
  q162_a4_speciesIactantia                       : SpeciesSuperbiae
  q162_a4_speciesDespectus                       : SpeciesSuperbiae
  q162_a4_speciesGregoriiInconvenientes          : Prop

  q162_a5_opponiturSubiectioniDeiEtRegulae       : Prop
  q162_a5_nonSubiiciDeoEstAversioEtMortale       : Prop
  q162_a5_superbiaEstPeccatumMortaleExGenere     : Prop
  q162_a5_motusAnteConsensumRationisVeniales     : Prop
  q162_a5_superbiaEstSemperVenialeVelNunquamMort : Prop

  q162_a6_duplexParsPeccatiConversioEtAversio    : Prop
  q162_a6_exParteAversionisPerSeEstGravissimum   : Prop
  q162_a6_exParteConversionisNonEstMaximum       : Prop
  q162_a6_superbiaNonEstGravissimumExAversione   : Prop

  q162_a7_primumInGenereEstQuodEstPerSe          : Prop
  q162_a7_aversioPerSePertinetAdSuperbiam        : Prop
  q162_a7_initiumOmnisPeccatiExParteAversionis   : Prop
  q162_a7_superbiaNonEstPrimumPeccatum           : Prop

  q162_a8_reginaEtMaterOmniumVitiorumSecundumGreg: Prop
  q162_a8_influxusUniversalisExcluditANumeroSept : Prop
  q162_a8_utSpecialePotestNumerariInterCapitalia : Prop
  q162_a8_superbiaEstUnumTantumExSeptemCapitalibus: Prop

  -- Quaestio 163: De peccato primi hominis (4 articles)
  q163_a1_inordinatioPrimoInMotuInterioriAdFinem : Prop
  q163_a1_inInnocentiaNullaRebellioCarnis        : Prop
  q163_a1_primumPeccatumInAppetendoBonumSpirituale: Prop
  q163_a1_superbiaFuitPrimumPeccatumHominis      : Prop
  q163_a1_gulaVelInobedientiaFuitPrimumSimpliciter: Prop

  q163_a2_duplexSimilitudoAequiparantiaeEtImitat : Prop
  q163_a2_nonAppetiitAequiparantiamAbsolutam     : Prop
  q163_a2_appetiitSimilitudinemScientiaeEtPotest : Prop
  q163_a2_diabolusAppetiitPotestatemPropriam     : Prop
  q163_a2_modAequiparantia                       : ModusSimilitudinisDivinae
  q163_a2_modScientia                            : ModusSimilitudinisDivinae
  q163_a2_modPotestas                            : ModusSimilitudinisDivinae
  q163_a2_primusHomoAppetiitAequalitatemAbsolutam: Prop

  q163_a3_duplexGravitasExSpecieEtCircumstantia  : Prop
  q163_a3_exSpecieNonGraviusBlasphemiaEtNegatione: Prop
  q163_a3_exConditionePersonaeGravissimumSecQuid : Prop
  q163_a3_primumPeccatumGravissimumSimpliciter   : Prop

  q163_a4_exConditionePersonaeVirGraviusPeccavit : Prop
  q163_a4_exGenereSuperbiaePares                 : Prop
  q163_a4_exSpecieSuperbiaeMulierGraviusPeccavit : Prop
  q163_a4_mulierGraviusSimpliciterPropterSpeciem : Prop
  q163_a4_dimSpecie                              : DimensionesGravitatis
  q163_a4_dimPersona                             : DimensionesGravitatis
  q163_a4_adamGraviusPeccavitSimpliciter         : Prop

  -- Quaestio 164: De poena peccati primi hominis (2 articles)
  q164_a1_privatioFavorisProCulpaEstPoena        : Prop
  q164_a1_corpusSubjectumAnimaeInStatuInnocentiae: Prop
  q164_a1_subtractioFavorisCausavitMortemEtDefect: Prop
  q164_a1_morsNaturalisExMateriaEtPoenalisExGratia: Prop
  q164_a1_morsNonEstPoenaPeccatiPrimiHominis     : Prop

  q164_a2_duplexPoenaPrivatioParadisiEtDefectus  : Prop
  q164_a2_mulieriDolorPartusEtSubiectioViro      : Prop
  q164_a2_viroSterilitasTerraeEtLaborAnxius      : Prop
  q164_a2_animaeConfusioImproperiumEtRecordatio  : Prop
  q164_a2_modPrivatio                            : ModusPoenaeGenesis
  q164_a2_modPoenae                              : ModusPoenaeGenesis
  q164_a2_poenaeScripturaeInconvenientes         : Prop

  -- Many-to-many Disputatio resolution topology (20 bijective, 2 non-bijective: q160.a2, q162.a8)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (20 Bijective, 2 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q160.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q160_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q160_a1 ∧
  M.numObiectiones id_II_II_q160_a1 = 3 ∧
  M.numSedContra id_II_II_q160_a1 = 1 ∧
  M.numResponsiones id_II_II_q160_a1 = 3 ∧
  M.resolvit id_II_II_q160_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q160_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q160_a1 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q160.a2` (3 OBJ, 1 SC, 2 RES; `DirectResp: OBJ_3`). -/
def disputatio_q160_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q160_a2 ∧
  M.numObiectiones id_II_II_q160_a2 = 3 ∧
  M.numSedContra id_II_II_q160_a2 = 1 ∧
  M.numResponsiones id_II_II_q160_a2 = 2 ∧
  M.resolvit id_II_II_q160_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q160_a2 2 2 .refutedPremise ∧
  M.directeResponsus id_II_II_q160_a2 3

/-- Disputatio predicate for `II-II.q161.a1` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q161_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q161_a1 ∧
  M.numObiectiones id_II_II_q161_a1 = 5 ∧
  M.numSedContra id_II_II_q161_a1 = 1 ∧
  M.numResponsiones id_II_II_q161_a1 = 5 ∧
  M.resolvit id_II_II_q161_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q161_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q161_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q161_a1 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q161_a1 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q161.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q161_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q161_a2 ∧
  M.numObiectiones id_II_II_q161_a2 = 4 ∧
  M.numSedContra id_II_II_q161_a2 = 1 ∧
  M.numResponsiones id_II_II_q161_a2 = 4 ∧
  M.resolvit id_II_II_q161_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q161_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q161_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q161_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q161.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q161_a3 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q161_a3 ∧
  M.numObiectiones id_II_II_q161_a3 = 3 ∧
  M.numSedContra id_II_II_q161_a3 = 1 ∧
  M.numResponsiones id_II_II_q161_a3 = 3 ∧
  M.resolvit id_II_II_q161_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q161_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q161_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q161.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q161_a4 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q161_a4 ∧
  M.numObiectiones id_II_II_q161_a4 = 3 ∧
  M.numSedContra id_II_II_q161_a4 = 1 ∧
  M.numResponsiones id_II_II_q161_a4 = 3 ∧
  M.resolvit id_II_II_q161_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q161_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q161_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q161.a5` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q161_a5 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q161_a5 ∧
  M.numObiectiones id_II_II_q161_a5 = 4 ∧
  M.numSedContra id_II_II_q161_a5 = 1 ∧
  M.numResponsiones id_II_II_q161_a5 = 4 ∧
  M.resolvit id_II_II_q161_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q161_a5 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q161_a5 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q161_a5 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q161.a6` (5 OBJ, 0 SC, 5 RES; bijective). -/
def disputatio_q161_a6 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q161_a6 ∧
  M.numObiectiones id_II_II_q161_a6 = 5 ∧
  M.numSedContra id_II_II_q161_a6 = 0 ∧
  M.numResponsiones id_II_II_q161_a6 = 5 ∧
  M.resolvit id_II_II_q161_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q161_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q161_a6 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q161_a6 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q161_a6 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q162.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q162_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a1 ∧
  M.numObiectiones id_II_II_q162_a1 = 3 ∧
  M.numSedContra id_II_II_q162_a1 = 1 ∧
  M.numResponsiones id_II_II_q162_a1 = 3 ∧
  M.resolvit id_II_II_q162_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q162_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q162_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q162.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q162_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a2 ∧
  M.numObiectiones id_II_II_q162_a2 = 4 ∧
  M.numSedContra id_II_II_q162_a2 = 1 ∧
  M.numResponsiones id_II_II_q162_a2 = 4 ∧
  M.resolvit id_II_II_q162_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q162_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q162_a2 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q162_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q162.a3` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q162_a3 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a3 ∧
  M.numObiectiones id_II_II_q162_a3 = 4 ∧
  M.numSedContra id_II_II_q162_a3 = 1 ∧
  M.numResponsiones id_II_II_q162_a3 = 4 ∧
  M.resolvit id_II_II_q162_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q162_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q162_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q162_a3 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q162.a4` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q162_a4 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a4 ∧
  M.numObiectiones id_II_II_q162_a4 = 4 ∧
  M.numSedContra id_II_II_q162_a4 = 1 ∧
  M.numResponsiones id_II_II_q162_a4 = 4 ∧
  M.resolvit id_II_II_q162_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q162_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q162_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q162_a4 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q162.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q162_a5 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a5 ∧
  M.numObiectiones id_II_II_q162_a5 = 3 ∧
  M.numSedContra id_II_II_q162_a5 = 1 ∧
  M.numResponsiones id_II_II_q162_a5 = 3 ∧
  M.resolvit id_II_II_q162_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q162_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q162_a5 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q162.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q162_a6 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a6 ∧
  M.numObiectiones id_II_II_q162_a6 = 3 ∧
  M.numSedContra id_II_II_q162_a6 = 1 ∧
  M.numResponsiones id_II_II_q162_a6 = 3 ∧
  M.resolvit id_II_II_q162_a6 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q162_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q162_a6 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q162.a7` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q162_a7 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q162_a7 ∧
  M.numObiectiones id_II_II_q162_a7 = 5 ∧
  M.numSedContra id_II_II_q162_a7 = 1 ∧
  M.numResponsiones id_II_II_q162_a7 = 5 ∧
  M.resolvit id_II_II_q162_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q162_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q162_a7 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q162_a7 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q162_a7 5 5 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q162.a8` (3 OBJ, 1 SC, 2 RES; `RES_1 -> OBJ_2`, `RES_2 -> OBJ_3`, `DirectResp: OBJ_1`). -/
def disputatio_q162_a8 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q162_a8 ∧
  M.numObiectiones id_II_II_q162_a8 = 3 ∧
  M.numSedContra id_II_II_q162_a8 = 1 ∧
  M.numResponsiones id_II_II_q162_a8 = 2 ∧
  M.resolvit id_II_II_q162_a8 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q162_a8 2 3 .refutedPremise ∧
  M.directeResponsus id_II_II_q162_a8 1

/-- Disputatio predicate for `II-II.q163.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q163_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q163_a1 ∧
  M.numObiectiones id_II_II_q163_a1 = 4 ∧
  M.numSedContra id_II_II_q163_a1 = 1 ∧
  M.numResponsiones id_II_II_q163_a1 = 4 ∧
  M.resolvit id_II_II_q163_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q163_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q163_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q163_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q163.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q163_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q163_a2 ∧
  M.numObiectiones id_II_II_q163_a2 = 3 ∧
  M.numSedContra id_II_II_q163_a2 = 1 ∧
  M.numResponsiones id_II_II_q163_a2 = 3 ∧
  M.resolvit id_II_II_q163_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q163_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q163_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q163.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q163_a3 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q163_a3 ∧
  M.numObiectiones id_II_II_q163_a3 = 3 ∧
  M.numSedContra id_II_II_q163_a3 = 1 ∧
  M.numResponsiones id_II_II_q163_a3 = 3 ∧
  M.resolvit id_II_II_q163_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q163_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q163_a3 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q163.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q163_a4 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q163_a4 ∧
  M.numObiectiones id_II_II_q163_a4 = 3 ∧
  M.numSedContra id_II_II_q163_a4 = 1 ∧
  M.numResponsiones id_II_II_q163_a4 = 3 ∧
  M.resolvit id_II_II_q163_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q163_a4 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q163_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q164.a1` (8 OBJ, 1 SC, 8 RES; bijective). -/
def disputatio_q164_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q164_a1 ∧
  M.numObiectiones id_II_II_q164_a1 = 8 ∧
  M.numSedContra id_II_II_q164_a1 = 1 ∧
  M.numResponsiones id_II_II_q164_a1 = 8 ∧
  M.resolvit id_II_II_q164_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q164_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q164_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q164_a1 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q164_a1 5 5 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q164_a1 6 6 .refutedPremise ∧
  M.resolvit id_II_II_q164_a1 7 7 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q164_a1 8 8 .refutedPremise

/-- Disputatio predicate for `II-II.q164.a2` (9 OBJ, 1 SC, 9 RES; bijective). -/
def disputatio_q164_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q164_a2 ∧
  M.numObiectiones id_II_II_q164_a2 = 9 ∧
  M.numSedContra id_II_II_q164_a2 = 1 ∧
  M.numResponsiones id_II_II_q164_a2 = 9 ∧
  M.resolvit id_II_II_q164_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q164_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q164_a2 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q164_a2 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q164_a2 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q164_a2 6 6 .refutedPremise ∧
  M.resolvit id_II_II_q164_a2 7 7 .refutedPremise ∧
  M.resolvit id_II_II_q164_a2 8 8 .refutedPremise ∧
  M.resolvit id_II_II_q164_a2 9 9 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1601..IP-1641`). -/
def implicitPremisesBundle (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.ip.ip_1601_modestia_materia_mediocris_et_partitio_tulliana ∧
  M.ip.ip_1611_humilitas_appetitus_subiectio_et_gradus ∧
  M.ip.ip_1621_superbia_species_irascibilis_et_aversio_maxima ∧
  M.ip.ip_1631_primum_peccatum_similitudo_et_gravitas_duplex ∧
  M.ip.ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis

/-- `II-II.q160.a1` clause: modesty moderates ordinary lesser matters and is annexed to temperance. -/
def clause_q160_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q160_a1_temperantiaCircaDifficillimaTactus ∧
  M.q160_a1_vitaHumanaRequiritVirtutesCircaMinora ∧
  M.q160_a1_modestiaModeratMinoraMinusDifficilia ∧
  M.q160_a1_annectiturTemperantiaeUtPrincipali ∧
  ¬ M.q160_a1_modestiaEstVirtusPrincipalisSeorsum ∧
  ¬ M.qualModestiaMateria.simpliciter ratio_ModestiaMateriaMediocris ∧
  M.qualModestiaMateria.secundumQuid .perSe ratio_ModestiaMateriaMediocris ∧
  M.distTemperantiaModestia.idemRe ratio_Moderatio ratio_Moderatio ∧
  M.distTemperantiaModestia.differensRatione ratio_Temperantia ratio_Modestia ∧
  disputatio_q160_a1 M

/-- `II-II.q160.a2` clause [NON-BIJ]: Ciceronian modesty spans four residual domains, both inward and outward. -/
def clause_q160_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q160_a2_tulliusSeparatTemperantiamEtClementiam ∧
  M.q160_a2_quattuorGeneraMateriaeModestiae ∧
  M.q160_a2_respicitTamInterioresQuamExteriores ∧
  M.q160_a2_materiaHumilitas = .motusAdExcellentiamHumilitas ∧
  M.q160_a2_materiaStudiositas = .desideriumCognitionisStudiositas ∧
  M.q160_a2_materiaEutrapelia = .motusCorporalesEtEutrapelia ∧
  M.q160_a2_materiaOrnatus = .ornatusExterior ∧
  ¬ M.q160_a2_modestiaEstTantumCircaExterioresActus ∧
  disputatio_q160_a2 M

/-- `II-II.q161.a1` clause: humility restrains appetite toward arduous good alongside magnanimity and is a virtue. -/
def clause_q161_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q161_a1_bonumArduumAllicitEtRetrahit ∧
  M.q161_a1_spesEtDesperatioCircaArduum ∧
  M.q161_a1_humilitasRefrenatNeTendatImmoderate ∧
  M.q161_a1_magnanimitasRoboratContraDesperationem ∧
  M.q161_a1_humilitasEstVirtus ∧
  M.q161_a1_virtusHumilitas = .humilitasRefrenans ∧
  M.q161_a1_virtusMagnanimitas = .magnanimitasRoborans ∧
  ¬ M.q161_a1_humilitasOpponiturMagnanimitati ∧
  M.distHumilitasMagnanimitas.idemRe ratio_BonumArduum ratio_BonumArduum ∧
  M.distHumilitasMagnanimitas.differensRatione ratio_Humilitas ratio_Magnanimitas ∧
  disputatio_q161_a1 M

/-- `II-II.q161.a2` clause: humility is essentially in the appetite under cognitive self-knowledge as rule. -/
def clause_q161_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q161_a2_cognitioPropriiDefectusEstRegula ∧
  M.q161_a2_essentialiterConsistitInAppetitu ∧
  M.q161_a2_moderatMotumAppetitusAdArdua ∧
  ¬ M.q161_a2_humilitasConsistitTantumInIudicio ∧
  disputatio_q161_a2 M

/-- `II-II.q161.a3` clause: by reverence for God, man subjects his own defect to God's gifts in every neighbor. -/
def clause_q161_a3 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q161_a3_inHomineEstQuodDeiEtQuodHominis ∧
  M.q161_a3_defectusEstHominisSalusEstDei ∧
  M.q161_a3_reverentiaDeiFundamentumSubiectionis ∧
  M.q161_a3_subiicereQuodSuumEstEiQuodDeiInAlio ∧
  ¬ M.q161_a3_subiicereDonaDeiApparentiInAlio ∧
  disputatio_q161_a3 M

/-- `II-II.q161.a4` clause: humility suppresses hope's impetuosity and is part of temperance under modesty. -/
def clause_q161_a4 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q161_a4_partesAssignanturSecundumModumVirtutis ∧
  M.q161_a4_modusTemperantiaeInRefrenatione ∧
  M.q161_a4_humilitasSupprimitMotumSpei ∧
  M.q161_a4_estParsTemperantiaeSubModestiaTulliana ∧
  ¬ M.q161_a4_humilitasNonEstParsModestiaeVelTemp ∧
  M.mediumModestiae = .mediumRationis ∧
  disputatio_q161_a4 M

/-- `II-II.q161.a5` clause: humility stands below theological/intellectual virtues and legal justice *simpliciter*, yet first *secundum quid*. -/
def clause_q161_a5 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q161_a5_ordoRationisAttenditurAdFinemEtMedia ∧
  M.q161_a5_theologicaeIntellectualesIustitiaPrior ∧
  M.q161_a5_humilitasSubiicitHominemOmniOrdini ∧
  M.q161_a5_primaInterAliisMoralibusEtFundamentum ∧
  ¬ M.q161_a5_humilitasEstMaximaVirtutumSimpliciter ∧
  ¬ M.qualHumilitasPotissima.simpliciter ratio_HumilitasFundamentum ∧
  M.qualHumilitasPotissima.secundumQuid .perAccidens ratio_HumilitasFundamentum ∧
  disputatio_q161_a5 M

/-- `II-II.q161.a6` clause: Benedict's twelve degrees fittingly span root, appetite, cognition, and outward signs. -/
def clause_q161_a6 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q161_a6_duodecimGradusBenedictiConvenientes ∧
  M.q161_a6_radixDuodecimusTimorDei ∧
  M.q161_a6_gradusAppetitusEtAestimationis ∧
  M.q161_a6_signaExterioraInFactisVerbisGestibus ∧
  ¬ M.q161_a6_gradusBenedictiInconvenientes ∧
  disputatio_q161_a6 M

/-- `II-II.q162.a1` clause: pride aims above right reason's measure and therefore is a sin. -/
def clause_q162_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a1_superbiaTenditSupraQuodEst ∧
  M.q162_a1_ratioRectaExigitTenditAdProportionatum ∧
  M.q162_a1_contraRationemRectamHabetRationemCulpae ∧
  M.q162_a1_superbiaEstPeccatum ∧
  ¬ M.q162_a1_superbiaNonEstPeccatum ∧
  M.genusActusSuperbiae = .actusHumanus ∧
  disputatio_q162_a1 M

/-- `II-II.q162.a2` clause: pride is a special sin by proper object yet has a generic causal influence. -/
def clause_q162_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a2_specialePeccatumExObiectoProprio ∧
  M.q162_a2_influxusGeneralisPerSeEtPerAccidens ∧
  M.q162_a2_nonOmniaPeccataSemperExSuperbia ∧
  M.q162_a2_aliquaPeccataExIgnorantiaVelInfirmitate ∧
  ¬ M.q162_a2_superbiaEstTantumGeneralePeccatum ∧
  M.distSuperbiaDuplex.idemRe ratio_AppetitusExcellentiae ratio_AppetitusExcellentiae ∧
  M.distSuperbiaDuplex.differensRatione ratio_SuperbiaSpecialis ratio_SuperbiaReginaVitiorum ∧
  disputatio_q162_a2 M

/-- `II-II.q162.a3` clause: pride resides in the irascible power broadly taken across sensitive and intellective appetite. -/
def clause_q162_a3 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a3_subiectumAscisciturExObiectoProprio ∧
  M.q162_a3_obiectumArduumCommuneSensibilibusEtSpir ∧
  M.q162_a3_irascibilisCommuniterSumptaInIntellectu ∧
  M.q162_a3_etiamInDaemonibusInvenitur ∧
  M.q162_a3_sedesStricta = .strictaAppetitusSensitivus ∧
  M.q162_a3_sedesCommunis = .communisEtIntellectiva ∧
  ¬ M.q162_a3_superbiaInSoloAppetituSensitivo ∧
  disputatio_q162_a3 M

/-- `II-II.q162.a4` clause: Gregory's four species of pride divide by good in itself, efficient/meritorious cause, and singular mode. -/
def clause_q162_a4 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a4_quattuorSpeciesGregoriiConvenientes ∧
  M.q162_a4_exBonoInSeCausisEtModoHabendi ∧
  M.q162_a4_speciesASeipso = .aSeipsoExistimareBonumDei ∧
  M.q162_a4_speciesExMeritis = .suisMeritisExistimareDatum ∧
  M.q162_a4_speciesIactantia = .iactareQuodNonHabet ∧
  M.q162_a4_speciesDespectus = .despectisAliisSingulariterVideri ∧
  ¬ M.q162_a4_speciesGregoriiInconvenientes ∧
  disputatio_q162_a4 M

/-- `II-II.q162.a5` clause: deliberate refusal of divine subjection makes pride mortal *ex genere* (indeliberate motions venial). -/
def clause_q162_a5 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a5_opponiturSubiectioniDeiEtRegulae ∧
  M.q162_a5_nonSubiiciDeoEstAversioEtMortale ∧
  M.q162_a5_superbiaEstPeccatumMortaleExGenere ∧
  M.q162_a5_motusAnteConsensumRationisVeniales ∧
  ¬ M.q162_a5_superbiaEstSemperVenialeVelNunquamMort ∧
  disputatio_q162_a5 M

/-- `II-II.q162.a6` clause: on the formal side of aversion from God, pride is *ex genere* the most grievous sin. -/
def clause_q162_a6 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a6_duplexParsPeccatiConversioEtAversio ∧
  M.q162_a6_exParteAversionisPerSeEstGravissimum ∧
  M.q162_a6_exParteConversionisNonEstMaximum ∧
  ¬ M.q162_a6_superbiaNonEstGravissimumExAversione ∧
  M.causaAversionisSuperbiae = .perSe ∧
  M.causaGenericaSuperbiae = .perAccidens ∧
  disputatio_q162_a6 M

/-- `II-II.q162.a7` clause: since formal aversion belongs essentially to pride, pride is the first of all sins. -/
def clause_q162_a7 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a7_primumInGenereEstQuodEstPerSe ∧
  M.q162_a7_aversioPerSePertinetAdSuperbiam ∧
  M.q162_a7_initiumOmnisPeccatiExParteAversionis ∧
  ¬ M.q162_a7_superbiaNonEstPrimumPeccatum ∧
  disputatio_q162_a7 M

/-- `II-II.q162.a8` clause [NON-BIJ]: Gregory places pride above the seven capital vices as queen and mother of all vices. -/
def clause_q162_a8 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q162_a8_reginaEtMaterOmniumVitiorumSecundumGreg ∧
  M.q162_a8_influxusUniversalisExcluditANumeroSept ∧
  M.q162_a8_utSpecialePotestNumerariInterCapitalia ∧
  ¬ M.q162_a8_superbiaEstUnumTantumExSeptemCapitalibus ∧
  disputatio_q162_a8 M

/-- `II-II.q163.a1` clause: since innocence barred fleshly rebellion, man's first sin was spiritual pride. -/
def clause_q163_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q163_a1_inordinatioPrimoInMotuInterioriAdFinem ∧
  M.q163_a1_inInnocentiaNullaRebellioCarnis ∧
  M.q163_a1_primumPeccatumInAppetendoBonumSpirituale ∧
  M.q163_a1_superbiaFuitPrimumPeccatumHominis ∧
  ¬ M.q163_a1_gulaVelInobedientiaFuitPrimumSimpliciter ∧
  disputatio_q163_a1 M

/-- `II-II.q163.a2` clause: first parents coveted analogical likeness of imitation in knowledge and power, not absolute equality. -/
def clause_q163_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q163_a2_duplexSimilitudoAequiparantiaeEtImitat ∧
  M.q163_a2_nonAppetiitAequiparantiamAbsolutam ∧
  M.q163_a2_appetiitSimilitudinemScientiaeEtPotest ∧
  M.q163_a2_diabolusAppetiitPotestatemPropriam ∧
  M.q163_a2_modAequiparantia = .aequiparantiaAbsoluta ∧
  M.q163_a2_modScientia = .imitatioParticipataScientiae ∧
  M.q163_a2_modPotestas = .imitatioParticipataPotestatis ∧
  ¬ M.q163_a2_primusHomoAppetiitAequalitatemAbsolutam ∧
  M.analogiaSimilitudinisDivinae = .analogiaAttributionis ∧
  disputatio_q163_a2 M

/-- `II-II.q163.a3` clause: the first sin was most grievous *secundum quid* by state perfection, not *simpliciter* by species. -/
def clause_q163_a3 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q163_a3_duplexGravitasExSpecieEtCircumstantia ∧
  M.q163_a3_exSpecieNonGraviusBlasphemiaEtNegatione ∧
  M.q163_a3_exConditionePersonaeGravissimumSecQuid ∧
  ¬ M.q163_a3_primumPeccatumGravissimumSimpliciter ∧
  ¬ M.qualPeccatumPrimiHominis.simpliciter ratio_PeccatumPrimiHominis ∧
  M.qualPeccatumPrimiHominis.secundumQuid .perAccidens ratio_PeccatumPrimiHominis ∧
  disputatio_q163_a3 M

/-- `II-II.q163.a4` clause: Eve sinned more grievously *simpliciter* by species of pride, though Adam's personal condition was higher. -/
def clause_q163_a4 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q163_a4_exConditionePersonaeVirGraviusPeccavit ∧
  M.q163_a4_exGenereSuperbiaePares ∧
  M.q163_a4_exSpecieSuperbiaeMulierGraviusPeccavit ∧
  M.q163_a4_mulierGraviusSimpliciterPropterSpeciem ∧
  M.q163_a4_dimSpecie = .exSpecieSuperbiae ∧
  M.q163_a4_dimPersona = .exConditionePersonae ∧
  ¬ M.q163_a4_adamGraviusPeccavitSimpliciter ∧
  disputatio_q163_a4 M

/-- `II-II.q164.a1` clause: death is natural from material corruptibility yet genuinely penal from lost original integrity. -/
def clause_q164_a1 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q164_a1_privatioFavorisProCulpaEstPoena ∧
  M.q164_a1_corpusSubjectumAnimaeInStatuInnocentiae ∧
  M.q164_a1_subtractioFavorisCausavitMortemEtDefect ∧
  M.q164_a1_morsNaturalisExMateriaEtPoenalisExGratia ∧
  ¬ M.q164_a1_morsNonEstPoenaPeccatiPrimiHominis ∧
  M.distMorsDuplex.idemRe ratio_MorsHominis ratio_MorsHominis ∧
  M.distMorsDuplex.differensRatione ratio_MorsNaturalisExMateria ratio_MorsPoenalisExGratiaSublata ∧
  M.gradusHominis = .substantiaCompositaRationalis ∧
  M.ordoModalis.necessariumExSuppositione M.q164_a1_subtractioFavorisCausavitMortemEtDefect ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q164_a1_subtractioFavorisCausavitMortemEtDefect ∧
  disputatio_q164_a1 M

/-- `II-II.q164.a2` clause: Genesis fittingly appoints expulsion from paradise and sex-specific bodily and soul penalties. -/
def clause_q164_a2 (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  M.q164_a2_duplexPoenaPrivatioParadisiEtDefectus ∧
  M.q164_a2_mulieriDolorPartusEtSubiectioViro ∧
  M.q164_a2_viroSterilitasTerraeEtLaborAnxius ∧
  M.q164_a2_animaeConfusioImproperiumEtRecordatio ∧
  M.q164_a2_modPrivatio = .privatioParadisiEtObstacula ∧
  M.q164_a2_modPoenae = .poenaeCorporisEtAnimae ∧
  ¬ M.q164_a2_poenaeScripturaeInconvenientes ∧
  M.ordoModalis.conveniens M.q164_a2_duplexPoenaPrivatioParadisiEtDefectus ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q164_a2_duplexPoenaPrivatioParadisiEtDefectus ∧
  disputatio_q164_a2 M

/-- Conjunction of all 22 Disputatio resolution predicates (20 bijective, 2 non-bijective). -/
def DisputatioSoundness (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  disputatio_q160_a1 M ∧ disputatio_q160_a2 M ∧
  disputatio_q161_a1 M ∧ disputatio_q161_a2 M ∧ disputatio_q161_a3 M ∧
  disputatio_q161_a4 M ∧ disputatio_q161_a5 M ∧ disputatio_q161_a6 M ∧
  disputatio_q162_a1 M ∧ disputatio_q162_a2 M ∧ disputatio_q162_a3 M ∧
  disputatio_q162_a4 M ∧ disputatio_q162_a5 M ∧ disputatio_q162_a6 M ∧
  disputatio_q162_a7 M ∧ disputatio_q162_a8 M ∧
  disputatio_q163_a1 M ∧ disputatio_q163_a2 M ∧ disputatio_q163_a3 M ∧ disputatio_q163_a4 M ∧
  disputatio_q164_a1 M ∧ disputatio_q164_a2 M

/-- Restrictive adjudicated body for `II_II_Q160_Q164_DeTemperantia`, conjoining all 22 article
    doctrines, explicit `ImplicitPremises` (`IP-1601..IP-1641`), and full Disputatio soundness
    including non-bijective articles `II-II.q160.a2` and `II-II.q162.a8`. -/
def RespondeoBody (M : II_II_Q160_Q164_DeTemperantiaState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q160_a1 M ∧ clause_q160_a2 M ∧
  clause_q161_a1 M ∧ clause_q161_a2 M ∧ clause_q161_a3 M ∧
  clause_q161_a4 M ∧ clause_q161_a5 M ∧ clause_q161_a6 M ∧
  clause_q162_a1 M ∧ clause_q162_a2 M ∧ clause_q162_a3 M ∧
  clause_q162_a4 M ∧ clause_q162_a5 M ∧ clause_q162_a6 M ∧
  clause_q162_a7 M ∧ clause_q162_a8 M ∧
  clause_q163_a1 M ∧ clause_q163_a2 M ∧ clause_q163_a3 M ∧ clause_q163_a4 M ∧
  clause_q164_a1 M ∧ clause_q164_a2 M

/-! ### Quaestio 160: De Modestia (2 Articles) -/

/--
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Virtus", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "While temperance regulates the most difficult pleasures of touch, human life requires virtuous moderation in lesser matters of moderate difficulty; hence modesty is annexed to temperance as its principal virtue (IP-1601)."
-/
theorem thm_II_II_q160_a1 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q160_a1_temperantiaCircaDifficillimaTactus ∧
    M.q160_a1_vitaHumanaRequiritVirtutesCircaMinora ∧
    M.q160_a1_modestiaModeratMinoraMinusDifficilia ∧
    M.q160_a1_annectiturTemperantiaeUtPrincipali ∧
    ¬ M.q160_a1_modestiaEstVirtusPrincipalisSeorsum ∧
    ¬ M.qualModestiaMateria.simpliciter ratio_ModestiaMateriaMediocris ∧
    M.qualModestiaMateria.secundumQuid .perSe ratio_ModestiaMateriaMediocris ∧
    M.distTemperantiaModestia.idemRe ratio_Moderatio ratio_Moderatio ∧
    M.distTemperantiaModestia.differensRatione ratio_Temperantia ratio_Modestia ∧
    disputatio_q160_a1 M := by
  rcases hB with ⟨_, h160_1, _⟩
  exact h160_1

/--
@provenance st_id="II-II.q160.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Humilitas", "Ratio", "Virtus"]
@english_summary "Following Cicero's severance of temperance and clemency, modesty encompasses four residual domains—movement toward excellence (humility), desire for knowledge (studiousness), bodily carriage in seriousness and play (eutrapelia), and outward attire—and thus governs both inward and outward actions; non-bijective Disputatio (OBJ_3 answered directly in respondeo)."
-/
theorem thm_II_II_q160_a2 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q160_a2_tulliusSeparatTemperantiamEtClementiam ∧
    M.q160_a2_quattuorGeneraMateriaeModestiae ∧
    M.q160_a2_respicitTamInterioresQuamExteriores ∧
    M.q160_a2_materiaHumilitas ≠ M.q160_a2_materiaStudiositas ∧
    M.q160_a2_materiaEutrapelia ≠ M.q160_a2_materiaOrnatus ∧
    ¬ M.q160_a2_modestiaEstTantumCircaExterioresActus ∧
    M.estArticulusNonBijectivus id_II_II_q160_a2 ∧
    M.directeResponsus id_II_II_q160_a2 3 ∧
    disputatio_q160_a2 M := by
  rcases hB with ⟨_, _, h160_2, _⟩
  rcases h160_2 with ⟨h1, h2, h3, hMH, hMS, hME, hMO, hNot, hDisp⟩
  have hNe1 : M.q160_a2_materiaHumilitas ≠ M.q160_a2_materiaStudiositas := by
    rw [hMH, hMS]; intro h; cases h
  have hNe2 : M.q160_a2_materiaEutrapelia ≠ M.q160_a2_materiaOrnatus := by
    rw [hME, hMO]; intro h; cases h
  exact ⟨h1, h2, h3, hNe1, hNe2, hNot, hDisp.1, hDisp.2.2.2.2.2.2, hDisp⟩

/-! ### Quaestio 161: De Humilitate (6 Articles) -/

/--
@provenance st_id="II-II.q161.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Humilitas", "Magnanimitas", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "Because an arduous good attracts hope and repels via despair, two virtues are required: humility to restrain the mind lest it tend immoderately to high things, and magnanimity to strengthen it against despair; hence humility is a genuine virtue compatible with magnanimity (IP-1611)."
-/
theorem thm_II_II_q161_a1 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q161_a1_bonumArduumAllicitEtRetrahit ∧
    M.q161_a1_spesEtDesperatioCircaArduum ∧
    M.q161_a1_humilitasRefrenatNeTendatImmoderate ∧
    M.q161_a1_magnanimitasRoboratContraDesperationem ∧
    M.q161_a1_humilitasEstVirtus ∧
    M.q161_a1_virtusHumilitas ≠ M.q161_a1_virtusMagnanimitas ∧
    ¬ M.q161_a1_humilitasOpponiturMagnanimitati ∧
    M.distHumilitasMagnanimitas.idemRe ratio_BonumArduum ratio_BonumArduum ∧
    M.distHumilitasMagnanimitas.differensRatione ratio_Humilitas ratio_Magnanimitas ∧
    disputatio_q161_a1 M := by
  rcases hB with ⟨_, _, _, h161_1, _⟩
  rcases h161_1 with ⟨h1, h2, h3, h4, h5, hVH, hVM, hNot, hIdem, hDiff, hDisp⟩
  have hNe : M.q161_a1_virtusHumilitas ≠ M.q161_a1_virtusMagnanimitas := by
    rw [hVH, hVM]; intro h; cases h
  exact ⟨h1, h2, h3, h4, h5, hNe, hNot, hIdem, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q161.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Humilitas", "Ratio", "Virtus"]
@english_summary "Although cognitive self-knowledge of one's own deficiency serves humility as a rule guiding the appetite, humility itself resides essentially in the appetite, moderating its movement toward high things (IP-1611)."
-/
theorem thm_II_II_q161_a2 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q161_a2_cognitioPropriiDefectusEstRegula ∧
    M.q161_a2_essentialiterConsistitInAppetitu ∧
    M.q161_a2_moderatMotumAppetitusAdArdua ∧
    ¬ M.q161_a2_humilitasConsistitTantumInIudicio ∧
    disputatio_q161_a2 M := by
  rcases hB with ⟨_, _, _, _, h161_2, _⟩
  exact h161_2

/--
@provenance st_id="II-II.q161.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Humilitas", "Gratia", "Natura"]
@english_summary "Grounded in reverence for God, every man ought by humility to subject what is his own (defect) to what is God's in every neighbor, without subjecting God's gifts in himself to what merely seems God's in another or his own to another's defect (IP-1611)."
-/
theorem thm_II_II_q161_a3 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q161_a3_inHomineEstQuodDeiEtQuodHominis ∧
    M.q161_a3_defectusEstHominisSalusEstDei ∧
    M.q161_a3_reverentiaDeiFundamentumSubiectionis ∧
    M.q161_a3_subiicereQuodSuumEstEiQuodDeiInAlio ∧
    ¬ M.q161_a3_subiicereDonaDeiApparentiInAlio ∧
    disputatio_q161_a3 M := by
  rcases hB with ⟨_, _, _, _, _, h161_3, _⟩
  exact h161_3

/--
@provenance st_id="II-II.q161.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Humilitas", "Modestia", "Temperantia", "Virtus", "Ratio"]
@english_summary "Because parts of virtues are assigned by shared mode and temperance's mode is restraint of impetuous passion, humility—suppressing the movement of hope—is a potential part of temperance comprised under Ciceronian modesty (IP-1611)."
-/
theorem thm_II_II_q161_a4 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q161_a4_partesAssignanturSecundumModumVirtutis ∧
    M.q161_a4_modusTemperantiaeInRefrenatione ∧
    M.q161_a4_humilitasSupprimitMotumSpei ∧
    M.q161_a4_estParsTemperantiaeSubModestiaTulliana ∧
    ¬ M.q161_a4_humilitasNonEstParsModestiaeVelTemp ∧
    M.mediumModestiae = .mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    disputatio_q161_a4 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, h161_4, _⟩
  rcases h161_4 with ⟨h1, h2, h3, h4, hNot, hMed, hDisp⟩
  have hBridge := M.ip.bridge_ip_1611_humilitas_et_magnanimitas hIP.2.1
  exact ⟨h1, h2, h3, h4, hNot, hMed, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q161.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Humilitas", "Iustitia", "Virtus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Simpliciter, humility ranks below the theological virtues, intellectual virtues, and justice (especially legal justice), yet it stands first among remaining moral virtues and secundum quid as the universal disposition subjecting man to reason's order (IP-1611)."
-/
theorem thm_II_II_q161_a5 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q161_a5_ordoRationisAttenditurAdFinemEtMedia ∧
    M.q161_a5_theologicaeIntellectualesIustitiaPrior ∧
    M.q161_a5_humilitasSubiicitHominemOmniOrdini ∧
    M.q161_a5_primaInterAliisMoralibusEtFundamentum ∧
    ¬ M.q161_a5_humilitasEstMaximaVirtutumSimpliciter ∧
    ¬ M.qualHumilitasPotissima.simpliciter ratio_HumilitasFundamentum ∧
    M.qualHumilitasPotissima.secundumQuid .perAccidens ratio_HumilitasFundamentum ∧
    disputatio_q161_a5 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, h161_5, _⟩
  exact h161_5

/--
@provenance st_id="II-II.q161.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Humilitas", "Virtus", "Ratio"]
@english_summary "St. Benedict's twelve degrees of humility fittingly order humility from its root (twelfth degree: fear of God), through appetitive restraint (9-11) and cognitive self-estimation (6-8), to outward manifestations in deeds (5), words (2, 4), and gestures (1, 3) (IP-1611)."
-/
theorem thm_II_II_q161_a6 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q161_a6_duodecimGradusBenedictiConvenientes ∧
    M.q161_a6_radixDuodecimusTimorDei ∧
    M.q161_a6_gradusAppetitusEtAestimationis ∧
    M.q161_a6_signaExterioraInFactisVerbisGestibus ∧
    ¬ M.q161_a6_gradusBenedictiInconvenientes ∧
    disputatio_q161_a6 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, h161_6, _⟩
  exact h161_6

/-! ### Quaestio 162: De Superbia (8 Articles) -/

/--
@provenance st_id="II-II.q162.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Ratio", "Vitium"]
@english_summary "Pride (superbia) denotes aiming higher than one is; since right reason requires every will to tend to what is proportionate to it, pride is opposed to right reason and therefore is a sin (IP-1621)."
-/
theorem thm_II_II_q162_a1 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a1_superbiaTenditSupraQuodEst ∧
    M.q162_a1_ratioRectaExigitTenditAdProportionatum ∧
    M.q162_a1_contraRationemRectamHabetRationemCulpae ∧
    M.q162_a1_superbiaEstPeccatum ∧
    ¬ M.q162_a1_superbiaNonEstPeccatum ∧
    M.genusActusSuperbiae = .actusHumanus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q162_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, h162_1, _⟩
  rcases h162_1 with ⟨h1, h2, h3, h4, hNot, hGA, hDisp⟩
  have hBridge := M.ip.bridge_ip_1621_superbia_et_aversio hIP.2.2.1
  exact ⟨h1, h2, h3, h4, hNot, hGA, hBridge.2.2, hDisp⟩

/--
@provenance st_id="II-II.q162.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "By its proper object (inordinate desire of excellence), pride is a special sin; by its causal influence (per se as end, per accidens by despising divine law), it has a generic character, though not all sins always arise from pride since some stem from ignorance or weakness (IP-1621)."
-/
theorem thm_II_II_q162_a2 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a2_specialePeccatumExObiectoProprio ∧
    M.q162_a2_influxusGeneralisPerSeEtPerAccidens ∧
    M.q162_a2_nonOmniaPeccataSemperExSuperbia ∧
    M.q162_a2_aliquaPeccataExIgnorantiaVelInfirmitate ∧
    ¬ M.q162_a2_superbiaEstTantumGeneralePeccatum ∧
    M.distSuperbiaDuplex.idemRe ratio_AppetitusExcellentiae ratio_AppetitusExcellentiae ∧
    M.distSuperbiaDuplex.differensRatione ratio_SuperbiaSpecialis ratio_SuperbiaReginaVitiorum ∧
    disputatio_q162_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, h162_2, _⟩
  exact h162_2

/--
@provenance st_id="II-II.q162.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Ratio", "Vitium"]
@english_summary "Because pride's arduous object spans both sensible and spiritual goods, its subject is the irascible power taken broadly so as to include the intellective appetite, explaining why pride exists even in demons (IP-1621)."
-/
theorem thm_II_II_q162_a3 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a3_subiectumAscisciturExObiectoProprio ∧
    M.q162_a3_obiectumArduumCommuneSensibilibusEtSpir ∧
    M.q162_a3_irascibilisCommuniterSumptaInIntellectu ∧
    M.q162_a3_etiamInDaemonibusInvenitur ∧
    M.q162_a3_sedesStricta ≠ M.q162_a3_sedesCommunis ∧
    ¬ M.q162_a3_superbiaInSoloAppetituSensitivo ∧
    disputatio_q162_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, h162_3, _⟩
  rcases h162_3 with ⟨h1, h2, h3, h4, hSS, hSC, hNot, hDisp⟩
  have hNe : M.q162_a3_sedesStricta ≠ M.q162_a3_sedesCommunis := by
    rw [hSS, hSC]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hNe, hNot, hDisp⟩

/--
@provenance st_id="II-II.q162.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Vitium"]
@english_summary "Gregory fittingly assigns four species of pride from possessed good: thinking one has from oneself what is from God, thinking it is due to one's own merits, boasting of what one lacks, and despising others to appear singularly conspicuous (IP-1621)."
-/
theorem thm_II_II_q162_a4 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a4_quattuorSpeciesGregoriiConvenientes ∧
    M.q162_a4_exBonoInSeCausisEtModoHabendi ∧
    M.q162_a4_speciesASeipso ≠ M.q162_a4_speciesExMeritis ∧
    M.q162_a4_speciesIactantia ≠ M.q162_a4_speciesDespectus ∧
    ¬ M.q162_a4_speciesGregoriiInconvenientes ∧
    disputatio_q162_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, h162_4, _⟩
  rcases h162_4 with ⟨h1, h2, hS1, hS2, hS3, hS4, hNot, hDisp⟩
  have hNe1 : M.q162_a4_speciesASeipso ≠ M.q162_a4_speciesExMeritis := by
    rw [hS1, hS2]; intro h; cases h
  have hNe2 : M.q162_a4_speciesIactantia ≠ M.q162_a4_speciesDespectus := by
    rw [hS3, hS4]; intro h; cases h
  exact ⟨h1, h2, hNe1, hNe2, hNot, hDisp⟩

/--
@provenance st_id="II-II.q162.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "PeccatumMortale", "PeccatumVeniale", "Ratio"]
@english_summary "Because pride opposes subjection to God and His rule, turning away from God makes pride a mortal sin ex genere, though pre-deliberative motions without reason's consent remain venial (IP-1621)."
-/
theorem thm_II_II_q162_a5 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a5_opponiturSubiectioniDeiEtRegulae ∧
    M.q162_a5_nonSubiiciDeoEstAversioEtMortale ∧
    M.q162_a5_superbiaEstPeccatumMortaleExGenere ∧
    M.q162_a5_motusAnteConsensumRationisVeniales ∧
    ¬ M.q162_a5_superbiaEstSemperVenialeVelNunquamMort ∧
    disputatio_q162_a5 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h162_5, _⟩
  exact h162_5

/--
@provenance st_id="II-II.q162.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "PerSe", "PerAccidens", "PeccatumMortale"]
@english_summary "On the formal side of aversion from God—which belongs to pride per se through contempt of God rather than incidentally through weakness or ignorance—pride is ex genere the most grievous of sins (IP-1621)."
-/
theorem thm_II_II_q162_a6 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a6_duplexParsPeccatiConversioEtAversio ∧
    M.q162_a6_exParteAversionisPerSeEstGravissimum ∧
    M.q162_a6_exParteConversionisNonEstMaximum ∧
    ¬ M.q162_a6_superbiaNonEstGravissimumExAversione ∧
    M.causaAversionisSuperbiae = .perSe ∧
    M.causaGenericaSuperbiae = .perAccidens ∧
    M.causaAversionisSuperbiae ≠ M.causaGenericaSuperbiae ∧
    disputatio_q162_a6 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, h162_6, _⟩
  rcases h162_6 with ⟨h1, h2, h3, hNot, hCA, hCG, hDisp⟩
  have hBridge := M.ip.bridge_ip_1621_superbia_et_aversio hIP.2.2.1
  have hNe : M.causaAversionisSuperbiae ≠ M.causaGenericaSuperbiae := by
    rw [hCA, hCG]; exact hBridge.1
  exact ⟨h1, h2, h3, hNot, hCA, hCG, hNe, hDisp⟩

/--
@provenance st_id="II-II.q162.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "PerSe", "Vitium"]
@english_summary "Because what is essential in any genus is first and aversion from God belongs essentially to pride while belonging consequently to other sins, pride is the first sin and beginning of all sins on the part of aversion (IP-1621)."
-/
theorem thm_II_II_q162_a7 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a7_primumInGenereEstQuodEstPerSe ∧
    M.q162_a7_aversioPerSePertinetAdSuperbiam ∧
    M.q162_a7_initiumOmnisPeccatiExParteAversionis ∧
    ¬ M.q162_a7_superbiaNonEstPrimumPeccatum ∧
    disputatio_q162_a7 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h162_7, _⟩
  exact h162_7

/--
@provenance st_id="II-II.q162.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Vitium"]
@english_summary "While some numbered pride among capital vices as a special sin, Gregory—considering its universal causal influence over all vices—excluded it from the seven capital vices as queen and mother of all vices; non-bijective Disputatio (OBJ_1 answered directly in respondeo)."
-/
theorem thm_II_II_q162_a8 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q162_a8_reginaEtMaterOmniumVitiorumSecundumGreg ∧
    M.q162_a8_influxusUniversalisExcluditANumeroSept ∧
    M.q162_a8_utSpecialePotestNumerariInterCapitalia ∧
    ¬ M.q162_a8_superbiaEstUnumTantumExSeptemCapitalibus ∧
    M.estArticulusNonBijectivus id_II_II_q162_a8 ∧
    M.directeResponsus id_II_II_q162_a8 1 ∧
    disputatio_q162_a8 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h162_8, _⟩
  rcases h162_8 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp.1, hDisp.2.2.2.2.2.2, hDisp⟩

/-! ### Quaestio 163: De Peccato Primi Hominis (4 Articles) -/

/--
@provenance st_id="II-II.q163.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Ratio", "Natura"]
@english_summary "In composite acts, disorder begins in the soul's inward movement toward the end; since original innocence excluded rebellion of flesh against spirit, man's first sin could not arise from sensible concupiscence, and therefore consisted in spiritual pride (IP-1631)."
-/
theorem thm_II_II_q163_a1 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q163_a1_inordinatioPrimoInMotuInterioriAdFinem ∧
    M.q163_a1_inInnocentiaNullaRebellioCarnis ∧
    M.q163_a1_primumPeccatumInAppetendoBonumSpirituale ∧
    M.q163_a1_superbiaFuitPrimumPeccatumHominis ∧
    ¬ M.q163_a1_gulaVelInobedientiaFuitPrimumSimpliciter ∧
    disputatio_q163_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h163_1, _⟩
  exact h163_1

/--
@provenance st_id="II-II.q163.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Natura", "Esse"]
@english_summary "Our first parents did not covet absolute equality with God (unthinkable to a wise mind) nor already-possessed natural likeness, but inordinately coveted likeness of imitation chiefly in autonomous knowledge of good and evil and secondarily in operational power (IP-1631)."
-/
theorem thm_II_II_q163_a2 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q163_a2_duplexSimilitudoAequiparantiaeEtImitat ∧
    M.q163_a2_nonAppetiitAequiparantiamAbsolutam ∧
    M.q163_a2_appetiitSimilitudinemScientiaeEtPotest ∧
    M.q163_a2_diabolusAppetiitPotestatemPropriam ∧
    M.q163_a2_modAequiparantia ≠ M.q163_a2_modScientia ∧
    ¬ M.q163_a2_primusHomoAppetiitAequalitatemAbsolutam ∧
    M.analogiaSimilitudinisDivinae = .analogiaAttributionis ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    disputatio_q163_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h163_2, _⟩
  rcases h163_2 with ⟨h1, h2, h3, h4, hMA, hMS, hMP, hNot, hAn, hDisp⟩
  have hBridge := M.ip.bridge_ip_1631_primum_peccatum_et_similitudo hIP.2.2.2.1
  have hNe : M.q163_a2_modAequiparantia ≠ M.q163_a2_modScientia := by
    rw [hMA, hMS]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hNe, hNot, hAn, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q163.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Simpliciter", "SecundumQuid"]
@english_summary "By essential species, our first parents' sin was not simpliciter the greatest sin (since blasphemy and denial of God exceed coveting divine likeness), yet by the perfection of their state it was most grievous secundum quid (IP-1631)."
-/
theorem thm_II_II_q163_a3 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q163_a3_duplexGravitasExSpecieEtCircumstantia ∧
    M.q163_a3_exSpecieNonGraviusBlasphemiaEtNegatione ∧
    M.q163_a3_exConditionePersonaeGravissimumSecQuid ∧
    ¬ M.q163_a3_primumPeccatumGravissimumSimpliciter ∧
    ¬ M.qualPeccatumPrimiHominis.simpliciter ratio_PeccatumPrimiHominis ∧
    M.qualPeccatumPrimiHominis.secundumQuid .perAccidens ratio_PeccatumPrimiHominis ∧
    disputatio_q163_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h163_3, _⟩
  exact h163_3

/--
@provenance st_id="II-II.q163.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Simpliciter", "SecundumQuid"]
@english_summary "Although Adam's personal condition was more perfect and both shared the genus of pride, Eve sinned more grievously simpliciter by the species of pride—believing the serpent against God's will and inducing Adam, who consented out of friendly goodwill (IP-1631)."
-/
theorem thm_II_II_q163_a4 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q163_a4_exConditionePersonaeVirGraviusPeccavit ∧
    M.q163_a4_exGenereSuperbiaePares ∧
    M.q163_a4_exSpecieSuperbiaeMulierGraviusPeccavit ∧
    M.q163_a4_mulierGraviusSimpliciterPropterSpeciem ∧
    M.q163_a4_dimSpecie ≠ M.q163_a4_dimPersona ∧
    ¬ M.q163_a4_adamGraviusPeccavitSimpliciter ∧
    disputatio_q163_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h163_4, _⟩
  rcases h163_4 with ⟨h1, h2, h3, h4, hDS, hDP, hNot, hDisp⟩
  have hNe : M.q163_a4_dimSpecie ≠ M.q163_a4_dimPersona := by
    rw [hDS, hDP]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hNe, hNot, hDisp⟩

/-! ### Quaestio 164: De Poena Peccati Primi Hominis (2 Articles) -/

/--
@provenance st_id="II-II.q164.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Gratia", "IdemRe", "DifferensRatione", "NecessariumExSuppositione", "NecessariumAbsolute"]
@english_summary "Because man in innocence received the divine favor subjecting lower powers to reason and body to soul, sin's withdrawal of that favor caused death and bodily defects; thus death is natural from matter yet genuinely penal from lost original integrity (IP-1641)."
-/
theorem thm_II_II_q164_a1 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q164_a1_privatioFavorisProCulpaEstPoena ∧
    M.q164_a1_corpusSubjectumAnimaeInStatuInnocentiae ∧
    M.q164_a1_subtractioFavorisCausavitMortemEtDefect ∧
    M.q164_a1_morsNaturalisExMateriaEtPoenalisExGratia ∧
    ¬ M.q164_a1_morsNonEstPoenaPeccatiPrimiHominis ∧
    M.distMorsDuplex.idemRe ratio_MorsHominis ratio_MorsHominis ∧
    M.distMorsDuplex.differensRatione ratio_MorsNaturalisExMateria ratio_MorsPoenalisExGratiaSublata ∧
    M.gradusHominis = .substantiaCompositaRationalis ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    M.ordoModalis.necessariumExSuppositione M.q164_a1_subtractioFavorisCausavitMortemEtDefect ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q164_a1_subtractioFavorisCausavitMortemEtDefect ∧
    disputatio_q164_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h164_1, _⟩
  rcases h164_1 with ⟨h1, h2, h3, h4, hNot, hIdem, hDiff, hGr, hSup, hNAbs, hDisp⟩
  have hBridge := M.ip.bridge_ip_1641_mors_et_poena_genesis hIP.2.2.2.2
  exact ⟨h1, h2, h3, h4, hNot, hIdem, hDiff, hGr, hBridge.2.1, hSup, hNAbs, hDisp⟩

/--
@provenance st_id="II-II.q164.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Conveniens", "NecessariumAbsolute"]
@english_summary "Scripture fittingly appoints the particular punishments of our first parents: deprivation of paradise with obstacles to return, bodily penalties suited to woman (childbearing pain and marital subjection) and man (toil and barren earth), and soul penalties of shame, reproach, and mortality's reminder (IP-1641)."
-/
theorem thm_II_II_q164_a2 (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q164_a2_duplexPoenaPrivatioParadisiEtDefectus ∧
    M.q164_a2_mulieriDolorPartusEtSubiectioViro ∧
    M.q164_a2_viroSterilitasTerraeEtLaborAnxius ∧
    M.q164_a2_animaeConfusioImproperiumEtRecordatio ∧
    M.q164_a2_modPrivatio ≠ M.q164_a2_modPoenae ∧
    ¬ M.q164_a2_poenaeScripturaeInconvenientes ∧
    M.ordoModalis.conveniens M.q164_a2_duplexPoenaPrivatioParadisiEtDefectus ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q164_a2_duplexPoenaPrivatioParadisiEtDefectus ∧
    disputatio_q164_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h164_2⟩
  rcases h164_2 with ⟨h1, h2, h3, h4, hMP, hMPo, hNot, hConv, hNAbs, hDisp⟩
  have hNe : M.q164_a2_modPrivatio ≠ M.q164_a2_modPoenae := by
    rw [hMP, hMPo]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hNe, hNot, hConv, hNAbs, hDisp⟩

/-! ### Non-Bijective Disputatio Soundness, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q160.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Superbia", "Humilitas", "Natura"]
@english_summary "Certifies full DisputatioSoundness across all 22 articles in ST II-II qq. 160-164, explicitly distinguishing the 20 bijective articles from the 2 non-bijective DirectResp articles (II-II.q160.a2 with OBJ_3 and II-II.q162.a8 with OBJ_1)."
-/
theorem disputatio_soundness_verified
    (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    DisputatioSoundness M ∧
    M.estArticulusNonBijectivus id_II_II_q160_a2 ∧
    M.directeResponsus id_II_II_q160_a2 3 ∧
    M.estArticulusNonBijectivus id_II_II_q162_a8 ∧
    M.directeResponsus id_II_II_q162_a8 1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q160_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q161_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q163_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q164_a1 := by
  have d160_1 := (thm_II_II_q160_a1 M hB).2.2.2.2.2.2.2.2.2
  have d160_2 := (thm_II_II_q160_a2 M hB).2.2.2.2.2.2.2.2
  have d161_1 := (thm_II_II_q161_a1 M hB).2.2.2.2.2.2.2.2.2
  have d161_2 := (thm_II_II_q161_a2 M hB).2.2.2.2
  have d161_3 := (thm_II_II_q161_a3 M hB).2.2.2.2.2
  have d161_4 := (thm_II_II_q161_a4 M hB).2.2.2.2.2.2.2
  have d161_5 := (thm_II_II_q161_a5 M hB).2.2.2.2.2.2.2
  have d161_6 := (thm_II_II_q161_a6 M hB).2.2.2.2.2
  have d162_1 := (thm_II_II_q162_a1 M hB).2.2.2.2.2.2.2
  have d162_2 := (thm_II_II_q162_a2 M hB).2.2.2.2.2.2.2
  have d162_3 := (thm_II_II_q162_a3 M hB).2.2.2.2.2.2
  have d162_4 := (thm_II_II_q162_a4 M hB).2.2.2.2.2
  have d162_5 := (thm_II_II_q162_a5 M hB).2.2.2.2.2
  have d162_6 := (thm_II_II_q162_a6 M hB).2.2.2.2.2.2.2
  have d162_7 := (thm_II_II_q162_a7 M hB).2.2.2.2
  have d162_8 := (thm_II_II_q162_a8 M hB).2.2.2.2.2.2
  have d163_1 := (thm_II_II_q163_a1 M hB).2.2.2.2.2
  have d163_2 := (thm_II_II_q163_a2 M hB).2.2.2.2.2.2.2.2
  have d163_3 := (thm_II_II_q163_a3 M hB).2.2.2.2.2.2
  have d163_4 := (thm_II_II_q163_a4 M hB).2.2.2.2.2.2
  have d164_1 := (thm_II_II_q164_a1 M hB).2.2.2.2.2.2.2.2.2.2.2
  have d164_2 := (thm_II_II_q164_a2 M hB).2.2.2.2.2.2.2.2
  refine ⟨⟨d160_1, d160_2, d161_1, d161_2, d161_3, d161_4, d161_5, d161_6,
           d162_1, d162_2, d162_3, d162_4, d162_5, d162_6, d162_7, d162_8,
           d163_1, d163_2, d163_3, d163_4, d164_1, d164_2⟩,
          d160_2.1, d160_2.2.2.2.2.2.2, d162_8.1, d162_8.2.2.2.2.2.2,
          d160_1.1, d161_1.1, d163_1.1, d164_1.1⟩

/--
@provenance st_id="II-II.q162.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Humilitas", "Superbia", "PeccatumMortale", "Natura"]
@english_summary "Demonstrates that key doctrinal mutations across qq. 160-164 (confining modesty to outward acts, restricting humility to judgment, restricting pride to sensitive appetite, ranking pride merely as a capital vice, claiming Adam sinned worse than Eve simpliciter, or denying death as penal) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q160_Q164_DeTemperantiaState) :
    (M.q160_a2_modestiaEstTantumCircaExterioresActus → ¬ RespondeoBody M) ∧
    (M.q161_a2_humilitasConsistitTantumInIudicio → ¬ RespondeoBody M) ∧
    (M.q162_a3_superbiaInSoloAppetituSensitivo → ¬ RespondeoBody M) ∧
    (M.q162_a8_superbiaEstUnumTantumExSeptemCapitalibus → ¬ RespondeoBody M) ∧
    (M.q163_a4_adamGraviusPeccavitSimpliciter → ¬ RespondeoBody M) ∧
    (M.q164_a1_morsNonEstPoenaPeccatiPrimiHominis → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q160_a2 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q161_a2 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q162_a3 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q162_a8 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q163_a4 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q164_a1 M hB).2.2.2.2.1 h

/--
@provenance st_id="II-II.q164.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Humilitas", "Superbia", "Natura", "Gratia"]
@english_summary "Physics-invariance witness (IP-PHYS-1601) confirming that all core moral, psychological, and hamartiological doctrines derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q160_Q164_DeTemperantiaState) (hB : RespondeoBody M) :
    (C.elementaQuattuorLocusNat →
      M.q160_a2_respicitTamInterioresQuamExteriores ∧
      M.q161_a2_essentialiterConsistitInAppetitu ∧
      M.q162_a5_superbiaEstPeccatumMortaleExGenere ∧
      M.q163_a1_superbiaFuitPrimumPeccatumHominis ∧
      M.q164_a1_morsNaturalisExMateriaEtPoenalisExGratia) ∧
    (¬ C.elementaQuattuorLocusNat →
      M.q160_a2_respicitTamInterioresQuamExteriores ∧
      M.q161_a2_essentialiterConsistitInAppetitu ∧
      M.q162_a5_superbiaEstPeccatumMortaleExGenere ∧
      M.q163_a1_superbiaFuitPrimumPeccatumHominis ∧
      M.q164_a1_morsNaturalisExMateriaEtPoenalisExGratia) := by
  have h160 := (thm_II_II_q160_a2 M hB).2.2.1
  have h161 := (thm_II_II_q161_a2 M hB).2.1
  have h162 := (thm_II_II_q162_a5 M hB).2.2.1
  have h163 := (thm_II_II_q163_a1 M hB).2.2.2.1
  have h164 := (thm_II_II_q164_a1 M hB).2.2.2.1
  exact ⟨fun _ => ⟨h160, h161, h162, h163, h164⟩, fun _ => ⟨h160, h161, h162, h163, h164⟩⟩

end FormalSumma.Adjudicated.II_II_Q160_Q164_DeTemperantia
