import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q151_Q154_DeTemperantia

/-!
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ratio", "Virtus", "Vitium", "Natura", "Motus", "Persona", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "Conveniens", "BonumCommune", "Consilium", "Circumstantia", "PeccatumMortale", "Determinatio", "Consensus", "Castitas", "Pudicitia", "Virginitas", "Luxuria"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 151-154 (De Temperantia: chastity, purity, virginity, lust, and the species of lust across 26 articles), integrating explicit ImplicitPremises (IP-1511..IP-1515), PhysicalCosmology invariance, and full bijective Disputatio soundness."
-/
namespace FormalSumma.Adjudicated.II_II_Q151_Q154_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q151_Q154_DeTemperantia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Proper vs. metaphorical sense of chastity (`ST II-II, q. 151, a. 2`). -/
inductive SensusCastitatis where
  | proprieDictaVenerea
  | metaphoriceSpiritualis
  deriving DecidableEq, Repr

/-- Formal, material, and accidental constituents of virginity (`ST II-II, q. 152, a. 1`). -/
inductive ElementumVirginitatis where
  | formalePropositumPerpetuum
  | materialeImmunitasADelectatione
  | accidentaleIntegritasOrgani
  deriving DecidableEq, Repr

/-- Twofold mode of excellence: within a specific genus vs. unqualifiedly across all virtues (`ST II-II, q. 152, a. 5`). -/
inductive ModusExcellentiae where
  | inGenereCastitatis
  | simpliciterOmniumVirtutum
  deriving DecidableEq, Repr

/-- Species of lust assigned according to formal object and matter (`ST II-II, q. 154, aa. 1, 6-11`). -/
inductive SpeciesLuxuriae where
  | fornicatioSimplex
  | stuprum
  | raptus
  | adulterium
  | incestus
  | sacrilegium
  | vitiumContraNaturam
  deriving DecidableEq, Repr

/-- Subdivisions of the unnatural vice ordered by gravity (`ST II-II, q. 154, a. 11; a. 12, ad 4`). -/
inductive SpeciesContraNaturam where
  | mollitiesImmunda
  | inordinatusModusConcubitus
  | vitiumSodomiticum
  | bestialitas
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q151_a1  : ArticulusId := ⟨"II-II.q151.a1"⟩
def id_II_II_q151_a2  : ArticulusId := ⟨"II-II.q151.a2"⟩
def id_II_II_q151_a3  : ArticulusId := ⟨"II-II.q151.a3"⟩
def id_II_II_q151_a4  : ArticulusId := ⟨"II-II.q151.a4"⟩
def id_II_II_q152_a1  : ArticulusId := ⟨"II-II.q152.a1"⟩
def id_II_II_q152_a2  : ArticulusId := ⟨"II-II.q152.a2"⟩
def id_II_II_q152_a3  : ArticulusId := ⟨"II-II.q152.a3"⟩
def id_II_II_q152_a4  : ArticulusId := ⟨"II-II.q152.a4"⟩
def id_II_II_q152_a5  : ArticulusId := ⟨"II-II.q152.a5"⟩
def id_II_II_q153_a1  : ArticulusId := ⟨"II-II.q153.a1"⟩
def id_II_II_q153_a2  : ArticulusId := ⟨"II-II.q153.a2"⟩
def id_II_II_q153_a3  : ArticulusId := ⟨"II-II.q153.a3"⟩
def id_II_II_q153_a4  : ArticulusId := ⟨"II-II.q153.a4"⟩
def id_II_II_q153_a5  : ArticulusId := ⟨"II-II.q153.a5"⟩
def id_II_II_q154_a1  : ArticulusId := ⟨"II-II.q154.a1"⟩
def id_II_II_q154_a2  : ArticulusId := ⟨"II-II.q154.a2"⟩
def id_II_II_q154_a3  : ArticulusId := ⟨"II-II.q154.a3"⟩
def id_II_II_q154_a4  : ArticulusId := ⟨"II-II.q154.a4"⟩
def id_II_II_q154_a5  : ArticulusId := ⟨"II-II.q154.a5"⟩
def id_II_II_q154_a6  : ArticulusId := ⟨"II-II.q154.a6"⟩
def id_II_II_q154_a7  : ArticulusId := ⟨"II-II.q154.a7"⟩
def id_II_II_q154_a8  : ArticulusId := ⟨"II-II.q154.a8"⟩
def id_II_II_q154_a9  : ArticulusId := ⟨"II-II.q154.a9"⟩
def id_II_II_q154_a10 : ArticulusId := ⟨"II-II.q154.a10"⟩
def id_II_II_q154_a11 : ArticulusId := ⟨"II-II.q154.a11"⟩
def id_II_II_q154_a12 : ArticulusId := ⟨"II-II.q154.a12"⟩

def ratio_Castitas           : Ratio := ⟨"castitasModeratrixVenereorum"⟩
def ratio_CastitasSpiritualis: Ratio := ⟨"castitasSpiritualisMetaphorice"⟩
def ratio_Abstinentia        : Ratio := ⟨"abstinentiaCircaCibos"⟩
def ratio_Pudicitia          : Ratio := ⟨"pudicitiaCircaSignaVenereorum"⟩
def ratio_Virginitas         : Ratio := ⟨"virginitasPerpetuoAbstinens"⟩
def ratio_Matrimonium        : Ratio := ⟨"matrimoniumDeterminatumAdProlem"⟩
def ratio_TactusEtOscula     : Ratio := ⟨"tactusEtOscula"⟩
def ratio_NocturnaPollutio   : Ratio := ⟨"nocturnaPollutioInSomno"⟩

/-! ### Canonical Domain State (`II_II_Q151_Q154_DeTemperantiaState`) -/

/--
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Castitas", "Pudicitia", "Virginitas", "Luxuria", "Virtus", "Vitium", "Ratio", "Natura", "PeccatumMortale", "BonumCommune", "Consensus", "Simpliciter", "SecundumQuid"]
@english_summary "Open, clean record state for ST II-II qq. 151-154 unifying explicit ImplicitPremises (IP-1511..IP-1515), Kernel contracts, atomic doctrinal Prop fields for all 26 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the Disputatio resolution graph."
-/
structure II_II_Q151_Q154_DeTemperantiaState where
  -- Explicit unstated bridge premises (IP-1511..IP-1515; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q151_Q154_DeTemperantia.ImplicitPremisesII_II_Q151_Q154_DeTemperantia

  -- Kernel structural interfaces
  ordoModalis             : OrdoModalis
  lexMatrimonii           : Lex Ratio
  mediumCastitatis        : MediumVirtutis
  distCastitasPudicitia   : DistinctioReEtRatione Ratio
  distVirginitasCastitas  : DistinctioReEtRatione Ratio
  qualCastitasGenerale    : QualifiedPred Ratio SensusCastitatis
  qualVirginitasMaxime    : QualifiedPred Ratio ModusExcellentiae
  qualTactusEtOscula      : QualifiedPred Ratio CausalitasModus
  qualNocturnaPollutio    : QualifiedPred Ratio CausalitasModus
  genusActusCastitatis    : GenusActus
  genusActusPollutioSomno : GenusActus
  speciesIurisMatrimonii  : SpeciesIuris

  -- Quaestio 151: De castitate (4 articles)
  q151_a1_castitasEstVirtus                                : Prop
  q151_a1_ratioCastigatConcupiscentiamUtPuerum             : Prop
  q151_a1_subiectumInAnimaMateriaInCorpore                 : Prop
  q151_a1_virtusModerataSecundumRationem                   : Prop
  q151_a1_castitasEstMeraDispositioCorporisSineAnima       : Prop

  q151_a2_proprieEstSpecialisVirtusCircaVenerea            : Prop
  q151_a2_metaphoriceEstVirtusGeneralisUtCastitasSpiritualis : Prop
  q151_a2_spiritualisPrincipaliterInCaritateEtTheologicis  : Prop
  q151_a2_antonomasticeDeConcupiscentiisVenereis           : Prop
  q151_a2_proprieEstVirtusGeneralis                        : Prop

  q151_a3_castitasDistinguiturAbAbstinentia                : Prop
  q151_a3_delectationesProportionanturOperationibus        : Prop
  q151_a3_abstinentiaConservatNaturamIndividui             : Prop
  q151_a3_castitasConservatNaturamSpeciei                  : Prop
  q151_a3_unaVirtusSufficitQuiaUnusSensusTactus            : Prop

  q151_a4_pudicitiaSpecialiterPertinetAdCastitatem         : Prop
  q151_a4_pudicitiaAPudoreCircaSignaVenereorum             : Prop
  q151_a4_exprimitCircumstantiamCastitatisNonVirtusDistincta : Prop
  q151_a4_motusGenitaliumNonSubditurImperioRationis        : Prop
  q151_a4_pudicitiaEstVirtusOmninoDistinctaACastitate      : Prop

  -- Quaestio 152: De virginitate (5 articles)
  q152_a1_propositumPerpetuumEstFormaleEtCompletivum       : Prop
  q152_a1_immunitasADelectationeResolutionisEstMateriale   : Prop
  q152_a1_integritasMembriCorporalisEstAccidentalis        : Prop
  q152_a1_corruptioSineConsensuVelInSomnoNonTollit         : Prop
  q152_a1_elementumFormale                                 : ElementumVirginitatis
  q152_a1_elementumMateriale                               : ElementumVirginitatis
  q152_a1_elementumAccidentale                             : ElementumVirginitatis
  q152_a1_integritasMembriEstFormaleVirginitatis           : Prop

  q152_a2_virginitasEstLicitaEtLaudabilis                  : Prop
  q152_a2_abstinentiaPropterContemplationemVeritatis       : Prop
  q152_a2_praeceptumGenerationisObligatMultitudinemNonSingulos : Prop
  q152_a2_mediumVirtutisSecundumRectamRationemNonQuantitatem : Prop
  q152_a2_virginitasEstIllicitaContraPraeceptumNaturae     : Prop

  q152_a3_virginitasEstSpecialisVirtus                     : Prop
  q152_a3_comparaturAdCastitatemSicutMagnificentiaAdLiberalitatem : Prop
  q152_a3_propositumConsecratumDeoPerVotum                 : Prop
  q152_a3_recuperaturPerPaenitentiamQuoadFormaleNonMateriale : Prop
  q152_a3_virginitasEstNaturalisANativitateSineVirtute     : Prop

  q152_a4_virginitasEstPotiorMatrimonio                    : Prop
  q152_a4_bonumDivinumEtAnimaeEtContemplationisPraecellit  : Prop
  q152_a4_matrimoniumOrdinaturAdBonumCorporisEtActivaeVitae : Prop
  q152_a4_bonumPrivatumMeliorisGenerisPraeferturBonoCommuniInferiori : Prop
  q152_a4_matrimoniumPotiusVelAequaleVirginitateSimpliciter : Prop

  q152_a5_maximaInGenereCastitatis                         : Prop
  q152_a5_nonEstMaximaVirtutumSimpliciter                  : Prop
  q152_a5_theologicaeEtReligioEtMartyriumPraecellunt       : Prop
  q152_a5_finisSemperPraecellitEaQuaeSuntAdFinem           : Prop
  q152_a5_virginitasEstMaximaVirtutumSimpliciter           : Prop

  -- Quaestio 153: De vitio luxuriae (5 articles)
  q153_a1_luxuriaPrincipaliterCircaConcupiscentiasVenereas : Prop
  q153_a1_venereaMaximeSolvuntAnimumHominis                : Prop
  q153_a1_secundarioPerSimilitudinemAdAliosExcessus        : Prop
  q153_a1_luxuriaAequaliterRespicitOmnemExcessum           : Prop

  q153_a2_actusVenereusPotestEsseSinePeccato               : Prop
  q153_a2_ordinatusSecundumRationemAdConservationemSpeciei : Prop
  q153_a2_excessusDelectationisNonOpponiturMedioVirtutisSiOrdinatus : Prop
  q153_a2_inobedientiaConcupiscentiaeEstPoenaPrimiPeccati  : Prop
  q153_a2_omnisConcubitusEstIntrinsecePeccatum             : Prop

  q153_a3_luxuriaEstPeccatum                               : Prop
  q153_a3_quantoNecessariumTantoObservandusOrdoRationis    : Prop
  q153_a3_semenEstSuperfluumNecessariumAdGenerationem      : Prop
  q153_a3_iniuriaFitDeoSupremoDominoCorporisNostri         : Prop
  q153_a3_emissioSeminisIndifferensSicutAliaeSuperfluitates : Prop

  q153_a4_luxuriaEstVitiumCapitale                         : Prop
  q153_a4_finisMaximeAppetibilisMovetAdMultaPeccata         : Prop
  q153_a4_gulaAdministratMateriamNonFinaliterUtCapitalis   : Prop
  q153_a4_luxuriaNonEstVitiumCapitale                      : Prop

  q153_a5_filiaeLuxuriaeConvenienterAssignantur            : Prop
  q153_a5_vehementiaConcupiscentiaeImpeditQuattuorActusRationis : Prop
  q153_a5_caecitasMentisPraecipitatioInconsideratioInconstantia : Prop
  q153_a5_amorSuiOdiumDeiAffectusPraesentisDesperatioFuturi : Prop
  q153_a5_filiaeDebentConvenireInMateriaCumLuxuria         : Prop

  -- Quaestio 154: De speciebus luxuriae (12 articles)
  q154_a1_sexSpeciesLuxuriaeConvenienterAssignantur        : Prop
  q154_a1_speciesSumunturExObiectoEtMateriaNonCircumstantia : Prop
  q154_a1_repugnantiaAdFinemGenerationisEtEducationis      : Prop
  q154_a1_repugnantiaAdAliamPersonamEtPotestatem           : Prop
  q154_a1_speciesDifferuntTantumPerCircumstantiam          : Prop

  q154_a2_fornicatioSimplexEstPeccatumMortale              : Prop
  q154_a2_indeterminatusConcubitusLaeditEducationemProlis  : Prop
  q154_a2_matrimoniumEstDeLegeNaturaliEtDeterminaturLege   : Prop
  q154_a2_exGenereActusNonExcusaturInCasuParticulari       : Prop
  q154_a2_fornicatioSimplexEstVenialeVelLicitaSiProlesNutriatur : Prop

  q154_a3_fornicatioNonEstMaximumPeccatorum                : Prop
  q154_a3_graviorPeccatisContraBonaExterioraUtFurto        : Prop
  q154_a3_leviorPeccatisDirecteContraDeumEtHomicidio       : Prop
  q154_a3_vehementiaPassionisInSensitivoAppetituMinuitCulpam : Prop
  q154_a3_fornicatioEstGraviorHomicidioEtPeccatisContraDeum : Prop

  q154_a4_tactusEtOsculaNonSuntMortaleExSpecie             : Prop
  q154_a4_suntMortaleExCausaConsentienteDelectationiLibidinosae : Prop
  q154_a4_consensusInDelectationemPeccatiMortalisEstMortale : Prop
  q154_a4_omnisTactusEtOsculumEstMortaleExSpecie           : Prop

  q154_a5_nocturnaPollutioSecundumSeNonEstPeccatum         : Prop
  q154_a5_inSomnoNonEstLiberumIudiciumRationis             : Prop
  q154_a5_potestHabereRationemPeccatiExCausaPraecedenti    : Prop
  q154_a5_triplexCausaCorporalisAnimalisSpiritualitas      : Prop
  q154_a5_nocturnaPollutioSecundumSeEstPeccatumMortale     : Prop

  q154_a6_stuprumEstDeterminataSpeciesLuxuriae             : Prop
  q154_a6_illicitaDefloratioVirginisSubPatrisCustodia      : Prop
  q154_a6_specialisDeformitasCumDupliciIniustitia          : Prop
  q154_a6_stuprumNonDistinguiturAFornicationeSimplici      : Prop

  q154_a7_raptusEstSpeciesLuxuriaeDistinctaAStupre         : Prop
  q154_a7_importatViolentiamInAbductioneMulieris           : Prop
  q154_a7_potestEsseRaptusSineStupreEtStuprumSineRaptu     : Prop
  q154_a7_nonCommittiturRaptusInSponsamDePraesenti         : Prop
  q154_a7_raptusEtStuprumSemperCoinciduntSineDistinctione  : Prop

  q154_a8_adulteriumEstDeterminataSpeciesLuxuriae          : Prop
  q154_a8_accessusAdAlienumTorumContraFidemMatrimonii      : Prop
  q154_a8_duplexDeformitasContraBonumPropriaeEtAlienorumProlis : Prop
  q154_a8_distinguiturAStupreQuiaUxorSubPotestateViri      : Prop
  q154_a8_adulteriumNonDistinguiturAStupre                 : Prop

  q154_a9_incestusEstDeterminataSpeciesLuxuriae            : Prop
  q154_a9_concubitusCumConsanguineisVelAffinibus           : Prop
  q154_a9_triplexIndecentiaReverentiaeCohabitationisAmicitiae : Prop
  q154_a9_directeParentesContraRationemNaturalemSecundumSe : Prop
  q154_a9_incestusNonDiffertSpecieAbAliisSpeciebus         : Prop

  q154_a10_sacrilegiumPotestEsseSpeciesLuxuriae            : Prop
  q154_a10_actusOrdinatusAdFinemAlteriusVitiiTransitInSpeciemEius : Prop
  q154_a10_violatioPersonaeDeoConsecrataeEstAdulteriumSpirituale : Prop
  q154_a10_sacrilegiumNunquamConcurritCumLuxuria           : Prop

  q154_a11_vitiumContraNaturamEstSpeciesLuxuriae           : Prop
  q154_a11_repugnatOrdiniNaturaliVenereiActus              : Prop
  q154_a11_quattuorModiMollitiesBestialitasSodomiaInordinatus : Prop
  q154_a11_speciesContraNaturamExemplar                  : SpeciesContraNaturam
  q154_a11_vitiumContraNaturamExcluditurALuxuria           : Prop

  q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae : Prop
  q154_a12_corruptioPrincipiiInUnoquoqueGenereEstPessima   : Prop
  q154_a12_ordoGravitatisContraNaturamUsqueAdFornicationem : Prop
  q154_a12_gradatioInterContraNaturamBestialitasMaxime     : Prop
  q154_a12_iniuriaFitDeoAuctoriNaturae                     : Prop
  q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam : Prop

  -- Disputatio resolution topology (all 26 articles bijective; 0 non-bijective)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (All 26 Bijective) -/

/-- Disputatio predicate for `II-II.q151.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q151_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q151_a1 ∧
  M.numObiectiones id_II_II_q151_a1 = 4 ∧
  M.numSedContra id_II_II_q151_a1 = 1 ∧
  M.numResponsiones id_II_II_q151_a1 = 4 ∧
  M.resolvit id_II_II_q151_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q151_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q151_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q151_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q151.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q151_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q151_a2 ∧
  M.numObiectiones id_II_II_q151_a2 = 3 ∧
  M.numSedContra id_II_II_q151_a2 = 1 ∧
  M.numResponsiones id_II_II_q151_a2 = 3 ∧
  M.resolvit id_II_II_q151_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q151_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q151_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q151.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q151_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q151_a3 ∧
  M.numObiectiones id_II_II_q151_a3 = 3 ∧
  M.numSedContra id_II_II_q151_a3 = 1 ∧
  M.numResponsiones id_II_II_q151_a3 = 3 ∧
  M.resolvit id_II_II_q151_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q151_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q151_a3 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q151.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q151_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q151_a4 ∧
  M.numObiectiones id_II_II_q151_a4 = 3 ∧
  M.numSedContra id_II_II_q151_a4 = 1 ∧
  M.numResponsiones id_II_II_q151_a4 = 3 ∧
  M.resolvit id_II_II_q151_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q151_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q151_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q152.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q152_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q152_a1 ∧
  M.numObiectiones id_II_II_q152_a1 = 4 ∧
  M.numSedContra id_II_II_q152_a1 = 1 ∧
  M.numResponsiones id_II_II_q152_a1 = 4 ∧
  M.resolvit id_II_II_q152_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q152_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q152_a1 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q152_a1 4 4 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q152.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q152_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q152_a2 ∧
  M.numObiectiones id_II_II_q152_a2 = 3 ∧
  M.numSedContra id_II_II_q152_a2 = 1 ∧
  M.numResponsiones id_II_II_q152_a2 = 3 ∧
  M.resolvit id_II_II_q152_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q152_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q152_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q152.a3` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q152_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q152_a3 ∧
  M.numObiectiones id_II_II_q152_a3 = 5 ∧
  M.numSedContra id_II_II_q152_a3 = 1 ∧
  M.numResponsiones id_II_II_q152_a3 = 5 ∧
  M.resolvit id_II_II_q152_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q152_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q152_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q152_a3 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q152_a3 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q152.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q152_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q152_a4 ∧
  M.numObiectiones id_II_II_q152_a4 = 3 ∧
  M.numSedContra id_II_II_q152_a4 = 1 ∧
  M.numResponsiones id_II_II_q152_a4 = 3 ∧
  M.resolvit id_II_II_q152_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q152_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q152_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q152.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q152_a5 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q152_a5 ∧
  M.numObiectiones id_II_II_q152_a5 = 3 ∧
  M.numSedContra id_II_II_q152_a5 = 1 ∧
  M.numResponsiones id_II_II_q152_a5 = 3 ∧
  M.resolvit id_II_II_q152_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q152_a5 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q152_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q153.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q153_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q153_a1 ∧
  M.numObiectiones id_II_II_q153_a1 = 3 ∧
  M.numSedContra id_II_II_q153_a1 = 1 ∧
  M.numResponsiones id_II_II_q153_a1 = 3 ∧
  M.resolvit id_II_II_q153_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q153_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q153_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q153.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q153_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q153_a2 ∧
  M.numObiectiones id_II_II_q153_a2 = 3 ∧
  M.numSedContra id_II_II_q153_a2 = 1 ∧
  M.numResponsiones id_II_II_q153_a2 = 3 ∧
  M.resolvit id_II_II_q153_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q153_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q153_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q153.a3` (3 OBJ, 2 SC, 3 RES; bijective). -/
def disputatio_q153_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q153_a3 ∧
  M.numObiectiones id_II_II_q153_a3 = 3 ∧
  M.numSedContra id_II_II_q153_a3 = 2 ∧
  M.numResponsiones id_II_II_q153_a3 = 3 ∧
  M.resolvit id_II_II_q153_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q153_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q153_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q153.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q153_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q153_a4 ∧
  M.numObiectiones id_II_II_q153_a4 = 3 ∧
  M.numSedContra id_II_II_q153_a4 = 1 ∧
  M.numResponsiones id_II_II_q153_a4 = 3 ∧
  M.resolvit id_II_II_q153_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q153_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q153_a4 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q153.a5` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q153_a5 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q153_a5 ∧
  M.numObiectiones id_II_II_q153_a5 = 4 ∧
  M.numSedContra id_II_II_q153_a5 = 1 ∧
  M.numResponsiones id_II_II_q153_a5 = 4 ∧
  M.resolvit id_II_II_q153_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q153_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q153_a5 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q153_a5 4 4 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q154.a1` (6 OBJ, 1 SC, 6 RES; bijective). -/
def disputatio_q154_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a1 ∧
  M.numObiectiones id_II_II_q154_a1 = 6 ∧
  M.numSedContra id_II_II_q154_a1 = 1 ∧
  M.numResponsiones id_II_II_q154_a1 = 6 ∧
  M.resolvit id_II_II_q154_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q154_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q154_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q154_a1 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q154_a1 6 6 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a2` (6 OBJ, 3 SC, 6 RES; bijective). -/
def disputatio_q154_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a2 ∧
  M.numObiectiones id_II_II_q154_a2 = 6 ∧
  M.numSedContra id_II_II_q154_a2 = 3 ∧
  M.numResponsiones id_II_II_q154_a2 = 6 ∧
  M.resolvit id_II_II_q154_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q154_a2 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q154_a2 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q154_a2 6 6 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q154_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a3 ∧
  M.numObiectiones id_II_II_q154_a3 = 3 ∧
  M.numSedContra id_II_II_q154_a3 = 1 ∧
  M.numResponsiones id_II_II_q154_a3 = 3 ∧
  M.resolvit id_II_II_q154_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a4` (3 OBJ, 2 SC, 3 RES; bijective). -/
def disputatio_q154_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a4 ∧
  M.numObiectiones id_II_II_q154_a4 = 3 ∧
  M.numSedContra id_II_II_q154_a4 = 2 ∧
  M.numResponsiones id_II_II_q154_a4 = 3 ∧
  M.resolvit id_II_II_q154_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q154_a5 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a5 ∧
  M.numObiectiones id_II_II_q154_a5 = 3 ∧
  M.numSedContra id_II_II_q154_a5 = 1 ∧
  M.numResponsiones id_II_II_q154_a5 = 3 ∧
  M.resolvit id_II_II_q154_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q154_a6 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a6 ∧
  M.numObiectiones id_II_II_q154_a6 = 3 ∧
  M.numSedContra id_II_II_q154_a6 = 1 ∧
  M.numResponsiones id_II_II_q154_a6 = 3 ∧
  M.resolvit id_II_II_q154_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a6 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q154.a7` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q154_a7 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a7 ∧
  M.numObiectiones id_II_II_q154_a7 = 4 ∧
  M.numSedContra id_II_II_q154_a7 = 1 ∧
  M.numResponsiones id_II_II_q154_a7 = 4 ∧
  M.resolvit id_II_II_q154_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a7 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q154_a7 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q154_a8 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a8 ∧
  M.numObiectiones id_II_II_q154_a8 = 3 ∧
  M.numSedContra id_II_II_q154_a8 = 1 ∧
  M.numResponsiones id_II_II_q154_a8 = 3 ∧
  M.resolvit id_II_II_q154_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a8 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q154.a9` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q154_a9 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a9 ∧
  M.numObiectiones id_II_II_q154_a9 = 3 ∧
  M.numSedContra id_II_II_q154_a9 = 1 ∧
  M.numResponsiones id_II_II_q154_a9 = 3 ∧
  M.resolvit id_II_II_q154_a9 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a9 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a9 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q154.a10` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q154_a10 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a10 ∧
  M.numObiectiones id_II_II_q154_a10 = 3 ∧
  M.numSedContra id_II_II_q154_a10 = 1 ∧
  M.numResponsiones id_II_II_q154_a10 = 3 ∧
  M.resolvit id_II_II_q154_a10 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a10 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a10 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a11` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q154_a11 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a11 ∧
  M.numObiectiones id_II_II_q154_a11 = 3 ∧
  M.numSedContra id_II_II_q154_a11 = 1 ∧
  M.numResponsiones id_II_II_q154_a11 = 3 ∧
  M.resolvit id_II_II_q154_a11 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a11 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a11 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q154.a12` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q154_a12 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q154_a12 ∧
  M.numObiectiones id_II_II_q154_a12 = 4 ∧
  M.numSedContra id_II_II_q154_a12 = 1 ∧
  M.numResponsiones id_II_II_q154_a12 = 4 ∧
  M.resolvit id_II_II_q154_a12 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q154_a12 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q154_a12 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q154_a12 4 4 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1511..IP-1515`). -/
def implicitPremisesBundle (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.ip.ip_1511_faculty_psychology_touch_species_preservation ∧
  M.ip.ip_1512_spiritual_contemplative_primacy_collective_precept ∧
  M.ip.ip_1513_generative_teleology_and_educatio_prolis ∧
  M.ip.ip_1514_voluntary_consensus_and_appetite_interference ∧
  M.ip.ip_1515_ordo_naturae_and_principle_corruption_gravity

/-- `II-II.q151.a1` clause: chastity is a virtue residing in the soul with venereal bodily matter, curbing concupiscence by reason. -/
def clause_q151_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.genusActusCastitatis = .actusHumanus ∧
  M.mediumCastitatis = .mediumRationis ∧
  M.q151_a1_castitasEstVirtus ∧
  M.q151_a1_ratioCastigatConcupiscentiamUtPuerum ∧
  M.q151_a1_subiectumInAnimaMateriaInCorpore ∧
  M.q151_a1_virtusModerataSecundumRationem ∧
  ¬ M.q151_a1_castitasEstMeraDispositioCorporisSineAnima ∧
  disputatio_q151_a1 M

/-- `II-II.q151.a2` clause: chastity properly is a special virtue about venereal pleasures, metaphorically a general virtue as spiritual chastity. -/
def clause_q151_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q151_a2_proprieEstSpecialisVirtusCircaVenerea ∧
  M.q151_a2_metaphoriceEstVirtusGeneralisUtCastitasSpiritualis ∧
  M.q151_a2_spiritualisPrincipaliterInCaritateEtTheologicis ∧
  M.q151_a2_antonomasticeDeConcupiscentiisVenereis ∧
  ¬ M.q151_a2_proprieEstVirtusGeneralis ∧
  ¬ M.qualCastitasGenerale.simpliciter ratio_Castitas ∧
  M.qualCastitasGenerale.secundumQuid .metaphoriceSpiritualis ratio_CastitasSpiritualis ∧
  disputatio_q151_a2 M

/-- `II-II.q151.a3` clause: chastity is distinct from abstinence because species preservation differs generically from individual preservation. -/
def clause_q151_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q151_a3_castitasDistinguiturAbAbstinentia ∧
  M.q151_a3_delectationesProportionanturOperationibus ∧
  M.q151_a3_abstinentiaConservatNaturamIndividui ∧
  M.q151_a3_castitasConservatNaturamSpeciei ∧
  ¬ M.q151_a3_unaVirtusSufficitQuiaUnusSensusTactus ∧
  disputatio_q151_a3 M

/-- `II-II.q151.a4` clause: purity (*pudicitia*) belongs especially to chastity as expressing a circumstance regarding external signs of venereal acts. -/
def clause_q151_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q151_a4_pudicitiaSpecialiterPertinetAdCastitatem ∧
  M.q151_a4_pudicitiaAPudoreCircaSignaVenereorum ∧
  M.q151_a4_exprimitCircumstantiamCastitatisNonVirtusDistincta ∧
  M.q151_a4_motusGenitaliumNonSubditurImperioRationis ∧
  ¬ M.q151_a4_pudicitiaEstVirtusOmninoDistinctaACastitate ∧
  M.distCastitasPudicitia.idemRe ratio_Castitas ratio_Castitas ∧
  M.distCastitasPudicitia.differensRatione ratio_Castitas ratio_Pudicitia ∧
  disputatio_q151_a4 M

/-- `II-II.q152.a1` clause: virginity has perpetual purpose formally, freedom from resolution-pleasure materially, and organ integrity accidentally. -/
def clause_q152_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q152_a1_propositumPerpetuumEstFormaleEtCompletivum ∧
  M.q152_a1_immunitasADelectationeResolutionisEstMateriale ∧
  M.q152_a1_integritasMembriCorporalisEstAccidentalis ∧
  M.q152_a1_corruptioSineConsensuVelInSomnoNonTollit ∧
  M.q152_a1_elementumFormale = .formalePropositumPerpetuum ∧
  M.q152_a1_elementumMateriale = .materialeImmunitasADelectatione ∧
  M.q152_a1_elementumAccidentale = .accidentaleIntegritasOrgani ∧
  ¬ M.q152_a1_integritasMembriEstFormaleVirginitatis ∧
  disputatio_q152_a1 M

/-- `II-II.q152.a2` clause: virginity is lawful and praiseworthy because the precept of procreation binds the multitude, not each individual. -/
def clause_q152_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q152_a2_virginitasEstLicitaEtLaudabilis ∧
  M.q152_a2_abstinentiaPropterContemplationemVeritatis ∧
  M.q152_a2_praeceptumGenerationisObligatMultitudinemNonSingulos ∧
  M.q152_a2_mediumVirtutisSecundumRectamRationemNonQuantitatem ∧
  ¬ M.q152_a2_virginitasEstIllicitaContraPraeceptumNaturae ∧
  disputatio_q152_a2 M

/-- `II-II.q152.a3` clause: virginity is a special virtue related to chastity as magnificence to liberality by reason of its vowed excellence. -/
def clause_q152_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q152_a3_virginitasEstSpecialisVirtus ∧
  M.q152_a3_comparaturAdCastitatemSicutMagnificentiaAdLiberalitatem ∧
  M.q152_a3_propositumConsecratumDeoPerVotum ∧
  M.q152_a3_recuperaturPerPaenitentiamQuoadFormaleNonMateriale ∧
  ¬ M.q152_a3_virginitasEstNaturalisANativitateSineVirtute ∧
  M.distVirginitasCastitas.differensRatione ratio_Virginitas ratio_Castitas ∧
  disputatio_q152_a3 M

/-- `II-II.q152.a4` clause: virginity is more excellent than marriage because divine and contemplative soul-goods excel bodily active goods. -/
def clause_q152_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q152_a4_virginitasEstPotiorMatrimonio ∧
  M.q152_a4_bonumDivinumEtAnimaeEtContemplationisPraecellit ∧
  M.q152_a4_matrimoniumOrdinaturAdBonumCorporisEtActivaeVitae ∧
  M.q152_a4_bonumPrivatumMeliorisGenerisPraeferturBonoCommuniInferiori ∧
  ¬ M.q152_a4_matrimoniumPotiusVelAequaleVirginitateSimpliciter ∧
  M.ordoModalis.conveniens M.q152_a4_virginitasEstPotiorMatrimonio ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q152_a4_virginitasEstPotiorMatrimonio ∧
  disputatio_q152_a4 M

/-- `II-II.q152.a5` clause: virginity is greatest within the genus of chastity, not greatest of all virtues *simpliciter*. -/
def clause_q152_a5 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q152_a5_maximaInGenereCastitatis ∧
  M.q152_a5_nonEstMaximaVirtutumSimpliciter ∧
  M.q152_a5_theologicaeEtReligioEtMartyriumPraecellunt ∧
  M.q152_a5_finisSemperPraecellitEaQuaeSuntAdFinem ∧
  ¬ M.q152_a5_virginitasEstMaximaVirtutumSimpliciter ∧
  ¬ M.qualVirginitasMaxime.simpliciter ratio_Virginitas ∧
  M.qualVirginitasMaxime.secundumQuid .inGenereCastitatis ratio_Virginitas ∧
  disputatio_q152_a5 M

/-- `II-II.q153.a1` clause: the matter of lust is principally venereal desires and pleasures, and other excesses only secondarily. -/
def clause_q153_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q153_a1_luxuriaPrincipaliterCircaConcupiscentiasVenereas ∧
  M.q153_a1_venereaMaximeSolvuntAnimumHominis ∧
  M.q153_a1_secundarioPerSimilitudinemAdAliosExcessus ∧
  ¬ M.q153_a1_luxuriaAequaliterRespicitOmnemExcessum ∧
  disputatio_q153_a1 M

/-- `II-II.q153.a2` clause: a venereal act ordered according to right reason toward human procreation can be without sin. -/
def clause_q153_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q153_a2_actusVenereusPotestEsseSinePeccato ∧
  M.q153_a2_ordinatusSecundumRationemAdConservationemSpeciei ∧
  M.q153_a2_excessusDelectationisNonOpponiturMedioVirtutisSiOrdinatus ∧
  M.q153_a2_inobedientiaConcupiscentiaeEstPoenaPrimiPeccati ∧
  ¬ M.q153_a2_omnisConcubitusEstIntrinsecePeccatum ∧
  disputatio_q153_a2 M

/-- `II-II.q153.a3` clause: lust exceeding the order of reason in venereal acts is a sin because of the necessity of procreation for the common good. -/
def clause_q153_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q153_a3_luxuriaEstPeccatum ∧
  M.q153_a3_quantoNecessariumTantoObservandusOrdoRationis ∧
  M.q153_a3_semenEstSuperfluumNecessariumAdGenerationem ∧
  M.q153_a3_iniuriaFitDeoSupremoDominoCorporisNostri ∧
  ¬ M.q153_a3_emissioSeminisIndifferensSicutAliaeSuperfluitates ∧
  disputatio_q153_a3 M

/-- `II-II.q153.a4` clause: lust is a capital vice because its intensely desirable end moves the appetite to commit many other sins. -/
def clause_q153_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q153_a4_luxuriaEstVitiumCapitale ∧
  M.q153_a4_finisMaximeAppetibilisMovetAdMultaPeccata ∧
  M.q153_a4_gulaAdministratMateriamNonFinaliterUtCapitalis ∧
  ¬ M.q153_a4_luxuriaNonEstVitiumCapitale ∧
  disputatio_q153_a4 M

/-- `II-II.q153.a5` clause: the eight daughters of lust follow from disordered reason (4 acts) and disordered will (4 acts). -/
def clause_q153_a5 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q153_a5_filiaeLuxuriaeConvenienterAssignantur ∧
  M.q153_a5_vehementiaConcupiscentiaeImpeditQuattuorActusRationis ∧
  M.q153_a5_caecitasMentisPraecipitatioInconsideratioInconstantia ∧
  M.q153_a5_amorSuiOdiumDeiAffectusPraesentisDesperatioFuturi ∧
  ¬ M.q153_a5_filiaeDebentConvenireInMateriaCumLuxuria ∧
  disputatio_q153_a5 M

/-- `II-II.q154.a1` clause: six species of lust are fittingly assigned according to formal opposition of the matter/object to right reason. -/
def clause_q154_a1 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a1_sexSpeciesLuxuriaeConvenienterAssignantur ∧
  M.q154_a1_speciesSumunturExObiectoEtMateriaNonCircumstantia ∧
  M.q154_a1_repugnantiaAdFinemGenerationisEtEducationis ∧
  M.q154_a1_repugnantiaAdAliamPersonamEtPotestatem ∧
  ¬ M.q154_a1_speciesDifferuntTantumPerCircumstantiam ∧
  disputatio_q154_a1 M

/-- `II-II.q154.a2` clause: simple fornication is a mortal sin *ex genere actus* because indeterminate union harms the upbringing of offspring. -/
def clause_q154_a2 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  estLexVera M.lexMatrimonii ∧
  M.speciesIurisMatrimonii = .iusNaturale ∧
  M.q154_a2_fornicatioSimplexEstPeccatumMortale ∧
  M.q154_a2_indeterminatusConcubitusLaeditEducationemProlis ∧
  M.q154_a2_matrimoniumEstDeLegeNaturaliEtDeterminaturLege ∧
  M.q154_a2_exGenereActusNonExcusaturInCasuParticulari ∧
  ¬ M.q154_a2_fornicatioSimplexEstVenialeVelLicitaSiProlesNutriatur ∧
  disputatio_q154_a2 M

/-- `II-II.q154.a3` clause: fornication is graver than sins against external goods (theft) but less grave than sins directly against God or murder. -/
def clause_q154_a3 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a3_fornicatioNonEstMaximumPeccatorum ∧
  M.q154_a3_graviorPeccatisContraBonaExterioraUtFurto ∧
  M.q154_a3_leviorPeccatisDirecteContraDeumEtHomicidio ∧
  M.q154_a3_vehementiaPassionisInSensitivoAppetituMinuitCulpam ∧
  ¬ M.q154_a3_fornicatioEstGraviorHomicidioEtPeccatisContraDeum ∧
  disputatio_q154_a3 M

/-- `II-II.q154.a4` clause: touches and kisses are not mortal sins by species, but become mortal when done with consent to lustful pleasure. -/
def clause_q154_a4 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a4_tactusEtOsculaNonSuntMortaleExSpecie ∧
  M.q154_a4_suntMortaleExCausaConsentienteDelectationiLibidinosae ∧
  M.q154_a4_consensusInDelectationemPeccatiMortalisEstMortale ∧
  ¬ M.q154_a4_omnisTactusEtOsculumEstMortaleExSpecie ∧
  ¬ M.qualTactusEtOscula.simpliciter ratio_TactusEtOscula ∧
  M.qualTactusEtOscula.secundumQuid .perAccidens ratio_TactusEtOscula ∧
  disputatio_q154_a4 M

/-- `II-II.q154.a5` clause: nocturnal pollution is never a sin in itself (lacking free judgment of reason), though it can be sinful from an antecedent cause. -/
def clause_q154_a5 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.genusActusPollutioSomno = .actusHominis ∧
  M.q154_a5_nocturnaPollutioSecundumSeNonEstPeccatum ∧
  M.q154_a5_inSomnoNonEstLiberumIudiciumRationis ∧
  M.q154_a5_potestHabereRationemPeccatiExCausaPraecedenti ∧
  M.q154_a5_triplexCausaCorporalisAnimalisSpiritualitas ∧
  ¬ M.q154_a5_nocturnaPollutioSecundumSeEstPeccatumMortale ∧
  ¬ M.qualNocturnaPollutio.simpliciter ratio_NocturnaPollutio ∧
  M.qualNocturnaPollutio.secundumQuid .perAccidens ratio_NocturnaPollutio ∧
  disputatio_q154_a5 M

/-- `II-II.q154.a6` clause: seduction (*stuprum*) is a determinate species of lust violating a virgin under paternal guardianship. -/
def clause_q154_a6 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a6_stuprumEstDeterminataSpeciesLuxuriae ∧
  M.q154_a6_illicitaDefloratioVirginisSubPatrisCustodia ∧
  M.q154_a6_specialisDeformitasCumDupliciIniustitia ∧
  ¬ M.q154_a6_stuprumNonDistinguiturAFornicationeSimplici ∧
  disputatio_q154_a6 M

/-- `II-II.q154.a7` clause: rape (*raptus*) is a species of lust distinct from seduction by employing violence in abduction. -/
def clause_q154_a7 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a7_raptusEstSpeciesLuxuriaeDistinctaAStupre ∧
  M.q154_a7_importatViolentiamInAbductioneMulieris ∧
  M.q154_a7_potestEsseRaptusSineStupreEtStuprumSineRaptu ∧
  M.q154_a7_nonCommittiturRaptusInSponsamDePraesenti ∧
  ¬ M.q154_a7_raptusEtStuprumSemperCoinciduntSineDistinctione ∧
  disputatio_q154_a7 M

/-- `II-II.q154.a8` clause: adultery is a determinate species of lust violating another's marriage bed and harming both one's own and another's offspring. -/
def clause_q154_a8 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a8_adulteriumEstDeterminataSpeciesLuxuriae ∧
  M.q154_a8_accessusAdAlienumTorumContraFidemMatrimonii ∧
  M.q154_a8_duplexDeformitasContraBonumPropriaeEtAlienorumProlis ∧
  M.q154_a8_distinguiturAStupreQuiaUxorSubPotestateViri ∧
  ¬ M.q154_a8_adulteriumNonDistinguiturAStupre ∧
  disputatio_q154_a8 M

/-- `II-II.q154.a9` clause: incest is a determinate species of lust violating natural reverence, household modesty, and charity's expansion of friendship. -/
def clause_q154_a9 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a9_incestusEstDeterminataSpeciesLuxuriae ∧
  M.q154_a9_concubitusCumConsanguineisVelAffinibus ∧
  M.q154_a9_triplexIndecentiaReverentiaeCohabitationisAmicitiae ∧
  M.q154_a9_directeParentesContraRationemNaturalemSecundumSe ∧
  ¬ M.q154_a9_incestusNonDiffertSpecieAbAliisSpeciebus ∧
  disputatio_q154_a9 M

/-- `II-II.q154.a10` clause: sacrilege can be a species of lust when lustful acts violate a person consecrated to God. -/
def clause_q154_a10 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a10_sacrilegiumPotestEsseSpeciesLuxuriae ∧
  M.q154_a10_actusOrdinatusAdFinemAlteriusVitiiTransitInSpeciemEius ∧
  M.q154_a10_violatioPersonaeDeoConsecrataeEstAdulteriumSpirituale ∧
  ¬ M.q154_a10_sacrilegiumNunquamConcurritCumLuxuria ∧
  disputatio_q154_a10 M

/-- `II-II.q154.a11` clause: the unnatural vice is a determinate species of lust violating the natural order of the venereal act (in four modes). -/
def clause_q154_a11 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a11_vitiumContraNaturamEstSpeciesLuxuriae ∧
  M.q154_a11_repugnatOrdiniNaturaliVenereiActus ∧
  M.q154_a11_quattuorModiMollitiesBestialitasSodomiaInordinatus ∧
  ¬ M.q154_a11_vitiumContraNaturamExcluditurALuxuria ∧
  disputatio_q154_a11 M

/-- `II-II.q154.a12` clause: the unnatural vice is the gravest sin among the species of lust because it corrupts the natural principle prior to reason's determinations. -/
def clause_q154_a12 (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae ∧
  M.q154_a12_corruptioPrincipiiInUnoquoqueGenereEstPessima ∧
  M.q154_a12_ordoGravitatisContraNaturamUsqueAdFornicationem ∧
  M.q154_a12_gradatioInterContraNaturamBestialitasMaxime ∧
  M.q154_a12_iniuriaFitDeoAuctoriNaturae ∧
  ¬ M.q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam ∧
  disputatio_q154_a12 M

/-- Conjunction of all 26 bijective Disputatio resolution predicates (0 non-bijective articles). -/
def DisputatioSoundness (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  disputatio_q151_a1 M ∧ disputatio_q151_a2 M ∧ disputatio_q151_a3 M ∧ disputatio_q151_a4 M ∧
  disputatio_q152_a1 M ∧ disputatio_q152_a2 M ∧ disputatio_q152_a3 M ∧ disputatio_q152_a4 M ∧ disputatio_q152_a5 M ∧
  disputatio_q153_a1 M ∧ disputatio_q153_a2 M ∧ disputatio_q153_a3 M ∧ disputatio_q153_a4 M ∧ disputatio_q153_a5 M ∧
  disputatio_q154_a1 M ∧ disputatio_q154_a2 M ∧ disputatio_q154_a3 M ∧ disputatio_q154_a4 M ∧
  disputatio_q154_a5 M ∧ disputatio_q154_a6 M ∧ disputatio_q154_a7 M ∧ disputatio_q154_a8 M ∧
  disputatio_q154_a9 M ∧ disputatio_q154_a10 M ∧ disputatio_q154_a11 M ∧ disputatio_q154_a12 M

/-- Restrictive adjudicated body for `II_II_Q151_Q154_DeTemperantia`, conjoining all 26 article
    doctrines, explicit `ImplicitPremises` (`IP-1511..IP-1515`), and full bijective `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q151_a1 M ∧ clause_q151_a2 M ∧ clause_q151_a3 M ∧ clause_q151_a4 M ∧
  clause_q152_a1 M ∧ clause_q152_a2 M ∧ clause_q152_a3 M ∧ clause_q152_a4 M ∧ clause_q152_a5 M ∧
  clause_q153_a1 M ∧ clause_q153_a2 M ∧ clause_q153_a3 M ∧ clause_q153_a4 M ∧ clause_q153_a5 M ∧
  clause_q154_a1 M ∧ clause_q154_a2 M ∧ clause_q154_a3 M ∧ clause_q154_a4 M ∧
  clause_q154_a5 M ∧ clause_q154_a6 M ∧ clause_q154_a7 M ∧ clause_q154_a8 M ∧
  clause_q154_a9 M ∧ clause_q154_a10 M ∧ clause_q154_a11 M ∧ clause_q154_a12 M

/-! ### Quaestio 151: De Castitate (4 Articles) -/

/--
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Castitas", "Virtus", "Ratio", "Esse", "Motus"]
@english_summary "Chastity is a virtue: reason chastises concupiscence like a child, residing in the soul as its subject while moderating venereal bodily acts according to the rational mean (IP-1511)."
-/
theorem thm_II_II_q151_a1 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q151_a1_castitasEstVirtus ∧
    M.q151_a1_ratioCastigatConcupiscentiamUtPuerum ∧
    M.q151_a1_subiectumInAnimaMateriaInCorpore ∧
    M.q151_a1_virtusModerataSecundumRationem ∧
    ¬ M.q151_a1_castitasEstMeraDispositioCorporisSineAnima ∧
    M.genusActusCastitatis = .actusHumanus ∧
    M.mediumCastitatis = .mediumRationis ∧
    M.ip.ip_1511_faculty_psychology_touch_species_preservation ∧
    disputatio_q151_a1 M := by
  rcases hB with ⟨hIP, hQ151_1, _⟩
  rcases hQ151_1 with ⟨hGen, hMed, h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hGen, hMed, hIP.1, hDisp⟩

/--
@provenance st_id="II-II.q151.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Castitas", "Virtus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Properly speaking, chastity is a special virtue concerning venereal pleasures; only metaphorically, as spiritual chastity uniting the mind to God through charity and the theological virtues, is it a general virtue."
-/
theorem thm_II_II_q151_a2 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q151_a2_proprieEstSpecialisVirtusCircaVenerea ∧
    M.q151_a2_metaphoriceEstVirtusGeneralisUtCastitasSpiritualis ∧
    M.q151_a2_spiritualisPrincipaliterInCaritateEtTheologicis ∧
    M.q151_a2_antonomasticeDeConcupiscentiisVenereis ∧
    ¬ M.q151_a2_proprieEstVirtusGeneralis ∧
    ¬ M.qualCastitasGenerale.simpliciter ratio_Castitas ∧
    M.qualCastitasGenerale.secundumQuid .metaphoriceSpiritualis ratio_CastitasSpiritualis ∧
    disputatio_q151_a2 M := by
  rcases hB with ⟨_, _, hQ151_2, _⟩
  rcases hQ151_2 with ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩

/--
@provenance st_id="II-II.q151.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Castitas", "Virtus", "Natura", "PerSe"]
@english_summary "Chastity is a virtue distinct from abstinence: pleasures are proportioned to operations, and operations of food preserving individual nature differ generically from venereal operations preserving the nature of the species (IP-1511)."
-/
theorem thm_II_II_q151_a3 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q151_a3_castitasDistinguiturAbAbstinentia ∧
    M.q151_a3_delectationesProportionanturOperationibus ∧
    M.q151_a3_abstinentiaConservatNaturamIndividui ∧
    M.q151_a3_castitasConservatNaturamSpeciei ∧
    ¬ M.q151_a3_unaVirtusSufficitQuiaUnusSensusTactus ∧
    M.ip.ip_1511_faculty_psychology_touch_species_preservation ∧
    disputatio_q151_a3 M := by
  rcases hB with ⟨hIP, _, _, hQ151_3, _⟩
  rcases hQ151_3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hIP.1, hDisp⟩

/--
@provenance st_id="II-II.q151.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pudicitia", "Castitas", "Circumstantia", "Motus", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "Purity (pudicitia) belongs especially to chastity, not as a distinct virtue, but as expressing a circumstance of chastity concerning shame and the external signs of venereal acts (looks, kisses, touches)."
-/
theorem thm_II_II_q151_a4 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q151_a4_pudicitiaSpecialiterPertinetAdCastitatem ∧
    M.q151_a4_pudicitiaAPudoreCircaSignaVenereorum ∧
    M.q151_a4_exprimitCircumstantiamCastitatisNonVirtusDistincta ∧
    M.q151_a4_motusGenitaliumNonSubditurImperioRationis ∧
    ¬ M.q151_a4_pudicitiaEstVirtusOmninoDistinctaACastitate ∧
    M.distCastitasPudicitia.idemRe ratio_Castitas ratio_Castitas ∧
    M.distCastitasPudicitia.differensRatione ratio_Castitas ratio_Pudicitia ∧
    disputatio_q151_a4 M := by
  rcases hB with ⟨_, _, _, _, hQ151_4, _⟩
  rcases hQ151_4 with ⟨h1, h2, h3, h4, hNot, hIdem, hDiff, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hIdem, hDiff, hDisp⟩

/-! ### Quaestio 152: De Virginitate (5 Articles) -/

/--
@provenance st_id="II-II.q152.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virginitas", "Persona", "Ratio", "Accidens", "PerAccidens", "Consensus"]
@english_summary "Virginity consists formally and completively in the rational purpose of perpetually abstaining from venereal pleasure, materially in freedom from pleasure in seminal resolution, and only accidentally in bodily organ integrity."
-/
theorem thm_II_II_q152_a1 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q152_a1_propositumPerpetuumEstFormaleEtCompletivum ∧
    M.q152_a1_immunitasADelectationeResolutionisEstMateriale ∧
    M.q152_a1_integritasMembriCorporalisEstAccidentalis ∧
    M.q152_a1_corruptioSineConsensuVelInSomnoNonTollit ∧
    M.q152_a1_elementumFormale ≠ M.q152_a1_elementumAccidentale ∧
    M.q152_a1_elementumMateriale ≠ M.q152_a1_elementumAccidentale ∧
    ¬ M.q152_a1_integritasMembriEstFormaleVirginitatis ∧
    disputatio_q152_a1 M := by
  rcases hB with ⟨_, _, _, _, _, hQ152_1, _⟩
  rcases hQ152_1 with ⟨h1, h2, h3, h4, hF, hM, hA, hNot, hDisp⟩
  have hNe1 : M.q152_a1_elementumFormale ≠ M.q152_a1_elementumAccidentale := by
    rw [hF, hA]; intro h; cases h
  have hNe2 : M.q152_a1_elementumMateriale ≠ M.q152_a1_elementumAccidentale := by
    rw [hM, hA]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hNe1, hNe2, hNot, hDisp⟩

/--
@provenance st_id="II-II.q152.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virginitas", "Ratio", "Natura", "BonumCommune", "Persona"]
@english_summary "Virginity is lawful and praiseworthy: refraining from venereal pleasure for divine contemplation accords with right reason, and the natural precept of procreation binds the human multitude collectively rather than each individual (IP-1512)."
-/
theorem thm_II_II_q152_a2 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q152_a2_virginitasEstLicitaEtLaudabilis ∧
    M.q152_a2_abstinentiaPropterContemplationemVeritatis ∧
    M.q152_a2_praeceptumGenerationisObligatMultitudinemNonSingulos ∧
    M.q152_a2_mediumVirtutisSecundumRectamRationemNonQuantitatem ∧
    ¬ M.q152_a2_virginitasEstIllicitaContraPraeceptumNaturae ∧
    M.ip.ip_1512_spiritual_contemplative_primacy_collective_precept ∧
    disputatio_q152_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, hQ152_2, _⟩
  rcases hQ152_2 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hIP.2.1, hDisp⟩

/--
@provenance st_id="II-II.q152.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virginitas", "Virtus", "Castitas", "DifferensRatione"]
@english_summary "Virginity is a special virtue related to chastity as magnificence to liberality, possessing a distinct excellence through its vowed purpose of perpetual integrity consecrated to God."
-/
theorem thm_II_II_q152_a3 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q152_a3_virginitasEstSpecialisVirtus ∧
    M.q152_a3_comparaturAdCastitatemSicutMagnificentiaAdLiberalitatem ∧
    M.q152_a3_propositumConsecratumDeoPerVotum ∧
    M.q152_a3_recuperaturPerPaenitentiamQuoadFormaleNonMateriale ∧
    ¬ M.q152_a3_virginitasEstNaturalisANativitateSineVirtute ∧
    M.distVirginitasCastitas.differensRatione ratio_Virginitas ratio_Castitas ∧
    disputatio_q152_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, hQ152_3, _⟩
  rcases hQ152_3 with ⟨h1, h2, h3, h4, hNot, hDiff, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q152.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virginitas", "Conveniens", "BonumCommune", "Virtus"]
@english_summary "Consecrated virginity is more excellent than marriage because divine and contemplative soul-goods excel bodily active goods, fittingly preferred without implying absolute necessity for every individual (IP-1512)."
-/
theorem thm_II_II_q152_a4 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q152_a4_virginitasEstPotiorMatrimonio ∧
    M.q152_a4_bonumDivinumEtAnimaeEtContemplationisPraecellit ∧
    M.q152_a4_matrimoniumOrdinaturAdBonumCorporisEtActivaeVitae ∧
    M.q152_a4_bonumPrivatumMeliorisGenerisPraeferturBonoCommuniInferiori ∧
    ¬ M.q152_a4_matrimoniumPotiusVelAequaleVirginitateSimpliciter ∧
    M.ordoModalis.conveniens M.q152_a4_virginitasEstPotiorMatrimonio ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q152_a4_virginitasEstPotiorMatrimonio ∧
    M.ip.ip_1512_spiritual_contemplative_primacy_collective_precept ∧
    disputatio_q152_a4 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, hQ152_4, _⟩
  rcases hQ152_4 with ⟨h1, h2, h3, h4, hNot, hConv, hNAbs, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hConv, hNAbs, hIP.2.1, hDisp⟩

/--
@provenance st_id="II-II.q152.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virginitas", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Virginity is the greatest virtue within the genus of chastity (secundum quid), but is not simply (simpliciter) the greatest of all virtues, since theological virtues, religion, and martyrdom exceed it."
-/
theorem thm_II_II_q152_a5 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q152_a5_maximaInGenereCastitatis ∧
    M.q152_a5_nonEstMaximaVirtutumSimpliciter ∧
    M.q152_a5_theologicaeEtReligioEtMartyriumPraecellunt ∧
    M.q152_a5_finisSemperPraecellitEaQuaeSuntAdFinem ∧
    ¬ M.q152_a5_virginitasEstMaximaVirtutumSimpliciter ∧
    ¬ M.qualVirginitasMaxime.simpliciter ratio_Virginitas ∧
    M.qualVirginitasMaxime.secundumQuid .inGenereCastitatis ratio_Virginitas ∧
    disputatio_q152_a5 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, hQ152_5, _⟩
  rcases hQ152_5 with ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩

/-! ### Quaestio 153: De Vitio Luxuriae (5 Articles) -/

/--
@provenance st_id="II-II.q153.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Vitium", "Ratio"]
@english_summary "The proper matter of lust (luxuria) is principally venereal desires and pleasures, which above all dissolve the mind, while other excesses belong to lust only secondarily by likeness."
-/
theorem thm_II_II_q153_a1 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q153_a1_luxuriaPrincipaliterCircaConcupiscentiasVenereas ∧
    M.q153_a1_venereaMaximeSolvuntAnimumHominis ∧
    M.q153_a1_secundarioPerSimilitudinemAdAliosExcessus ∧
    ¬ M.q153_a1_luxuriaAequaliterRespicitOmnemExcessum ∧
    disputatio_q153_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, hQ153_1, _⟩
  rcases hQ153_1 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp⟩

/--
@provenance st_id="II-II.q153.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Natura", "Virtus", "Vitium"]
@english_summary "A venereal act can be without sin when performed in due manner and order according to right reason for the good of human procreation; intense sensible pleasure does not destroy the rational mean when ordered (IP-1513)."
-/
theorem thm_II_II_q153_a2 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q153_a2_actusVenereusPotestEsseSinePeccato ∧
    M.q153_a2_ordinatusSecundumRationemAdConservationemSpeciei ∧
    M.q153_a2_excessusDelectationisNonOpponiturMedioVirtutisSiOrdinatus ∧
    M.q153_a2_inobedientiaConcupiscentiaeEstPoenaPrimiPeccati ∧
    ¬ M.q153_a2_omnisConcubitusEstIntrinsecePeccatum ∧
    M.ip.ip_1513_generative_teleology_and_educatio_prolis ∧
    disputatio_q153_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, hQ153_2, _⟩
  rcases hQ153_2 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hIP.2.2.1, hDisp⟩

/--
@provenance st_id="II-II.q153.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Vitium", "Ratio", "BonumCommune", "Natura"]
@english_summary "Lust about venereal acts is undoubtedly a sin: the more necessary an act is for the common good of preserving the human race, the more strictly the order of reason must be observed (IP-1513)."
-/
theorem thm_II_II_q153_a3 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q153_a3_luxuriaEstPeccatum ∧
    M.q153_a3_quantoNecessariumTantoObservandusOrdoRationis ∧
    M.q153_a3_semenEstSuperfluumNecessariumAdGenerationem ∧
    M.q153_a3_iniuriaFitDeoSupremoDominoCorporisNostri ∧
    ¬ M.q153_a3_emissioSeminisIndifferensSicutAliaeSuperfluitates ∧
    M.ip.ip_1513_generative_teleology_and_educatio_prolis ∧
    disputatio_q153_a3 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, hQ153_3, _⟩
  rcases hQ153_3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hIP.2.2.1, hDisp⟩

/--
@provenance st_id="II-II.q153.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Vitium", "Ratio"]
@english_summary "Lust is a capital vice because venereal pleasure is intensely desirable to the sensitive appetite, moving a person to commit many other sins as a principal final-cause vice."
-/
theorem thm_II_II_q153_a4 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q153_a4_luxuriaEstVitiumCapitale ∧
    M.q153_a4_finisMaximeAppetibilisMovetAdMultaPeccata ∧
    M.q153_a4_gulaAdministratMateriamNonFinaliterUtCapitalis ∧
    ¬ M.q153_a4_luxuriaNonEstVitiumCapitale ∧
    disputatio_q153_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hQ153_4, _⟩
  rcases hQ153_4 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp⟩

/--
@provenance st_id="II-II.q153.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Ratio", "Consilium", "Vitium"]
@english_summary "The eight daughters of lust are fittingly assigned: vehement concupiscence blinds reason's four acts (blindness of mind, rashness, thoughtlessness, inconstancy) and disorders the will's four acts (self-love, hatred of God, love of this world, despair of a future world) (IP-1514)."
-/
theorem thm_II_II_q153_a5 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q153_a5_filiaeLuxuriaeConvenienterAssignantur ∧
    M.q153_a5_vehementiaConcupiscentiaeImpeditQuattuorActusRationis ∧
    M.q153_a5_caecitasMentisPraecipitatioInconsideratioInconstantia ∧
    M.q153_a5_amorSuiOdiumDeiAffectusPraesentisDesperatioFuturi ∧
    ¬ M.q153_a5_filiaeDebentConvenireInMateriaCumLuxuria ∧
    M.ip.ip_1514_voluntary_consensus_and_appetite_interference ∧
    disputatio_q153_a5 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ153_5, _⟩
  rcases hQ153_5 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hIP.2.2.2.1, hDisp⟩

/-! ### Quaestio 154: De Speciebus Luxuriae (12 Articles) -/

/--
@provenance st_id="II-II.q154.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Ratio", "Circumstantia", "Persona", "Vitium"]
@english_summary "Six species of lust (simple fornication, adultery, incest, seduction, rape, and the unnatural vice) are fittingly assigned according to formal diversity of object and matter discordant with right reason."
-/
theorem thm_II_II_q154_a1 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a1_sexSpeciesLuxuriaeConvenienterAssignantur ∧
    M.q154_a1_speciesSumunturExObiectoEtMateriaNonCircumstantia ∧
    M.q154_a1_repugnantiaAdFinemGenerationisEtEducationis ∧
    M.q154_a1_repugnantiaAdAliamPersonamEtPotestatem ∧
    ¬ M.q154_a1_speciesDifferuntTantumPerCircumstantiam ∧
    disputatio_q154_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_1, _⟩
  rcases hQ154_1 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q154.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Natura", "BonumCommune", "Determinatio", "Ratio"]
@english_summary "Simple fornication is a mortal sin by its very genus: because human upbringing requires determinate parental care in marriage under natural and positive law, indeterminate union harms the good of the future child (IP-1513)."
-/
theorem thm_II_II_q154_a2 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a2_fornicatioSimplexEstPeccatumMortale ∧
    M.q154_a2_indeterminatusConcubitusLaeditEducationemProlis ∧
    M.q154_a2_matrimoniumEstDeLegeNaturaliEtDeterminaturLege ∧
    M.q154_a2_exGenereActusNonExcusaturInCasuParticulari ∧
    ¬ M.q154_a2_fornicatioSimplexEstVenialeVelLicitaSiProlesNutriatur ∧
    estLexVera M.lexMatrimonii ∧
    M.speciesIurisMatrimonii = .iusNaturale ∧
    M.ip.ip_1513_generative_teleology_and_educatio_prolis ∧
    disputatio_q154_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_2, _⟩
  rcases hQ154_2 with ⟨hLex, hIus, h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hLex, hIus, hIP.2.2.1, hDisp⟩

/--
@provenance st_id="II-II.q154.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Ratio", "Vitium"]
@english_summary "Fornication is not the most grievous of sins: by its species it is graver than sins against external goods such as theft, yet less grave than sins directly against God or murder against actual human life."
-/
theorem thm_II_II_q154_a3 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a3_fornicatioNonEstMaximumPeccatorum ∧
    M.q154_a3_graviorPeccatisContraBonaExterioraUtFurto ∧
    M.q154_a3_leviorPeccatisDirecteContraDeumEtHomicidio ∧
    M.q154_a3_vehementiaPassionisInSensitivoAppetituMinuitCulpam ∧
    ¬ M.q154_a3_fornicatioEstGraviorHomicidioEtPeccatisContraDeum ∧
    disputatio_q154_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_3, _⟩
  rcases hQ154_3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q154.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Consensus", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Touches and kisses do not imply mortal sin by their species (simpliciter), but become mortal sins by their cause (secundum quid) when done with consent to lustful pleasure (IP-1514)."
-/
theorem thm_II_II_q154_a4 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a4_tactusEtOsculaNonSuntMortaleExSpecie ∧
    M.q154_a4_suntMortaleExCausaConsentienteDelectationiLibidinosae ∧
    M.q154_a4_consensusInDelectationemPeccatiMortalisEstMortale ∧
    ¬ M.q154_a4_omnisTactusEtOsculumEstMortaleExSpecie ∧
    ¬ M.qualTactusEtOscula.simpliciter ratio_TactusEtOscula ∧
    M.qualTactusEtOscula.secundumQuid .perAccidens ratio_TactusEtOscula ∧
    M.ip.ip_1514_voluntary_consensus_and_appetite_interference ∧
    disputatio_q154_a4 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_4, _⟩
  rcases hQ154_4 with ⟨h1, h2, h3, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hNS, hSec, hIP.2.2.2.1, hDisp⟩

/--
@provenance st_id="II-II.q154.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SecundumSe", "PerAccidens", "Consensus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Nocturnal pollution is never a sin in itself (secundum se) because free judgment of reason is suspended in sleep (actus hominis), though it may have the character of sin accidentally from an antecedent waking cause (IP-1514)."
-/
theorem thm_II_II_q154_a5 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a5_nocturnaPollutioSecundumSeNonEstPeccatum ∧
    M.q154_a5_inSomnoNonEstLiberumIudiciumRationis ∧
    M.q154_a5_potestHabereRationemPeccatiExCausaPraecedenti ∧
    M.q154_a5_triplexCausaCorporalisAnimalisSpiritualitas ∧
    ¬ M.q154_a5_nocturnaPollutioSecundumSeEstPeccatumMortale ∧
    M.genusActusPollutioSomno = .actusHominis ∧
    ¬ M.qualNocturnaPollutio.simpliciter ratio_NocturnaPollutio ∧
    M.qualNocturnaPollutio.secundumQuid .perAccidens ratio_NocturnaPollutio ∧
    M.ip.ip_1514_voluntary_consensus_and_appetite_interference ∧
    disputatio_q154_a5 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_5, _⟩
  rcases hQ154_5 with ⟨hGen, h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hGen, hNS, hSec, hIP.2.2.2.1, hDisp⟩

/--
@provenance st_id="II-II.q154.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Vitium", "Persona"]
@english_summary "Seduction (stuprum) is a determinate species of lust involving the unlawful defloration of a virgin under her father's guardianship, adding a twofold injustice toward both the maid and her father (IP-1515)."
-/
theorem thm_II_II_q154_a6 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a6_stuprumEstDeterminataSpeciesLuxuriae ∧
    M.q154_a6_illicitaDefloratioVirginisSubPatrisCustodia ∧
    M.q154_a6_specialisDeformitasCumDupliciIniustitia ∧
    ¬ M.q154_a6_stuprumNonDistinguiturAFornicationeSimplici ∧
    M.ip.ip_1515_ordo_naturae_and_principle_corruption_gravity ∧
    disputatio_q154_a6 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_6, _⟩
  rcases hQ154_6 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hIP.2.2.2.2, hDisp⟩

/--
@provenance st_id="II-II.q154.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Vitium", "Persona", "Consensus"]
@english_summary "Rape (raptus) is a species of lust distinct from seduction by employing violence in abducting a woman: rape can occur without seduction (as of a widow) and seduction without rape (without violence)."
-/
theorem thm_II_II_q154_a7 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a7_raptusEstSpeciesLuxuriaeDistinctaAStupre ∧
    M.q154_a7_importatViolentiamInAbductioneMulieris ∧
    M.q154_a7_potestEsseRaptusSineStupreEtStuprumSineRaptu ∧
    M.q154_a7_nonCommittiturRaptusInSponsamDePraesenti ∧
    ¬ M.q154_a7_raptusEtStuprumSemperCoinciduntSineDistinctione ∧
    disputatio_q154_a7 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_7, _⟩
  rcases hQ154_7 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q154.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Vitium", "Persona", "Determinatio"]
@english_summary "Adultery is a determinate species of lust (access to another's marriage bed), bearing a twofold deformity against marriage fidelity and the good of both one's own and another's offspring."
-/
theorem thm_II_II_q154_a8 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a8_adulteriumEstDeterminataSpeciesLuxuriae ∧
    M.q154_a8_accessusAdAlienumTorumContraFidemMatrimonii ∧
    M.q154_a8_duplexDeformitasContraBonumPropriaeEtAlienorumProlis ∧
    M.q154_a8_distinguiturAStupreQuiaUxorSubPotestateViri ∧
    ¬ M.q154_a8_adulteriumNonDistinguiturAStupre ∧
    disputatio_q154_a8 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_8, _⟩
  rcases hQ154_8 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q154.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Natura", "Ratio", "SecundumSe", "Persona"]
@english_summary "Incest is a determinate species of lust involving consanguineous or affinal relations: unbecoming by violating natural reverence, multiplying opportunities in cohabitation, and hindering charity's expansion of friendship."
-/
theorem thm_II_II_q154_a9 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a9_incestusEstDeterminataSpeciesLuxuriae ∧
    M.q154_a9_concubitusCumConsanguineisVelAffinibus ∧
    M.q154_a9_triplexIndecentiaReverentiaeCohabitationisAmicitiae ∧
    M.q154_a9_directeParentesContraRationemNaturalemSecundumSe ∧
    ¬ M.q154_a9_incestusNonDiffertSpecieAbAliisSpeciebus ∧
    disputatio_q154_a9 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_9, _⟩
  rcases hQ154_9 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q154.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Vitium", "Virtus", "Persona"]
@english_summary "Sacrilege can be accounted a species of lust when a lustful act violates a person consecrated to God, passing into the species of irreligion as spiritual adultery or spiritual incest."
-/
theorem thm_II_II_q154_a10 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a10_sacrilegiumPotestEsseSpeciesLuxuriae ∧
    M.q154_a10_actusOrdinatusAdFinemAlteriusVitiiTransitInSpeciemEius ∧
    M.q154_a10_violatioPersonaeDeoConsecrataeEstAdulteriumSpirituale ∧
    ¬ M.q154_a10_sacrilegiumNunquamConcurritCumLuxuria ∧
    disputatio_q154_a10 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_10, _⟩
  rcases hQ154_10 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp⟩

/--
@provenance st_id="II-II.q154.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Natura", "Vitium", "Ratio"]
@english_summary "The unnatural vice is a determinate species of lust whenever the venereal act violates not only right reason but the natural order of generation becoming to the human race (mollities, bestiality, sodomy, unnatural manner) (IP-1515)."
-/
theorem thm_II_II_q154_a11 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a11_vitiumContraNaturamEstSpeciesLuxuriae ∧
    M.q154_a11_repugnatOrdiniNaturaliVenereiActus ∧
    M.q154_a11_quattuorModiMollitiesBestialitasSodomiaInordinatus ∧
    ¬ M.q154_a11_vitiumContraNaturamExcluditurALuxuria ∧
    M.ip.ip_1515_ordo_naturae_and_principle_corruption_gravity ∧
    disputatio_q154_a11 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_11, _⟩
  rcases hQ154_11 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hIP.2.2.2.2, hDisp⟩

/--
@provenance st_id="II-II.q154.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Luxuria", "Natura", "Ratio", "Vitium", "PeccatumMortale"]
@english_summary "The unnatural vice is the gravest sin among the species of lust: because corruption of the principle is worst in every genus and natural order is prior to rational determinations, violating nature's venereal order directly injures God, Author of nature (IP-1515)."
-/
theorem thm_II_II_q154_a12 (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae ∧
    M.q154_a12_corruptioPrincipiiInUnoquoqueGenereEstPessima ∧
    M.q154_a12_ordoGravitatisContraNaturamUsqueAdFornicationem ∧
    M.q154_a12_gradatioInterContraNaturamBestialitasMaxime ∧
    M.q154_a12_iniuriaFitDeoAuctoriNaturae ∧
    ¬ M.q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam ∧
    M.ip.ip_1515_ordo_naturae_and_principle_corruption_gravity ∧
    disputatio_q154_a12 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ154_12⟩
  rcases hQ154_12 with ⟨h1, h2, h3, h4, h5, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, h5, hNot, hIP.2.2.2.2, hDisp⟩

/-! ### Bijective Disputatio Certification, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Virtus", "Luxuria"]
@english_summary "Certifies full DisputatioSoundness across all 26 articles of ST II-II qq. 151-154 with explicitly zero non-bijective Disputatio articles."
-/
theorem disputatio_all_bijective_certified
    (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    DisputatioSoundness M ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q151_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q152_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q153_a3 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q154_a2 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q154_a12 := by
  have d151_1 := (thm_II_II_q151_a1 M hB).2.2.2.2.2.2.2.2
  have d151_2 := (thm_II_II_q151_a2 M hB).2.2.2.2.2.2.2
  have d151_3 := (thm_II_II_q151_a3 M hB).2.2.2.2.2.2
  have d151_4 := (thm_II_II_q151_a4 M hB).2.2.2.2.2.2.2
  have d152_1 := (thm_II_II_q152_a1 M hB).2.2.2.2.2.2.2
  have d152_2 := (thm_II_II_q152_a2 M hB).2.2.2.2.2.2
  have d152_3 := (thm_II_II_q152_a3 M hB).2.2.2.2.2.2
  have d152_4 := (thm_II_II_q152_a4 M hB).2.2.2.2.2.2.2.2
  have d152_5 := (thm_II_II_q152_a5 M hB).2.2.2.2.2.2.2
  have d153_1 := (thm_II_II_q153_a1 M hB).2.2.2.2
  have d153_2 := (thm_II_II_q153_a2 M hB).2.2.2.2.2.2
  have d153_3 := (thm_II_II_q153_a3 M hB).2.2.2.2.2.2
  have d153_4 := (thm_II_II_q153_a4 M hB).2.2.2.2
  have d153_5 := (thm_II_II_q153_a5 M hB).2.2.2.2.2.2
  have d154_1 := (thm_II_II_q154_a1 M hB).2.2.2.2.2
  have d154_2 := (thm_II_II_q154_a2 M hB).2.2.2.2.2.2.2.2
  have d154_3 := (thm_II_II_q154_a3 M hB).2.2.2.2.2
  have d154_4 := (thm_II_II_q154_a4 M hB).2.2.2.2.2.2.2
  have d154_5 := (thm_II_II_q154_a5 M hB).2.2.2.2.2.2.2.2.2
  have d154_6 := (thm_II_II_q154_a6 M hB).2.2.2.2.2
  have d154_7 := (thm_II_II_q154_a7 M hB).2.2.2.2.2
  have d154_8 := (thm_II_II_q154_a8 M hB).2.2.2.2.2
  have d154_9 := (thm_II_II_q154_a9 M hB).2.2.2.2.2
  have d154_10 := (thm_II_II_q154_a10 M hB).2.2.2.2
  have d154_11 := (thm_II_II_q154_a11 M hB).2.2.2.2.2
  have d154_12 := (thm_II_II_q154_a12 M hB).2.2.2.2.2.2.2
  have hSound : DisputatioSoundness M :=
    ⟨d151_1, d151_2, d151_3, d151_4,
     d152_1, d152_2, d152_3, d152_4, d152_5,
     d153_1, d153_2, d153_3, d153_4, d153_5,
     d154_1, d154_2, d154_3, d154_4, d154_5, d154_6, d154_7, d154_8, d154_9, d154_10, d154_11, d154_12⟩
  exact ⟨hSound, d151_1.1, d152_1.1, d153_3.1, d154_2.1, d154_12.1⟩

/--
@provenance st_id="II-II.q154.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Castitas", "Virginitas", "Luxuria", "PeccatumMortale"]
@english_summary "Demonstrates that key doctrinal mutations across qq. 151-154 (reducing chastity to bodily disposition, equating virginity with physical organ integrity, declaring virginity greatest simpliciter, claiming all intercourse is sinful, excusing simple fornication as venial, imputing sleep pollution as mortal sin in itself, or ranking fornication/sacrilege above unnatural vice) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q151_Q154_DeTemperantiaState) :
    (M.q151_a1_castitasEstMeraDispositioCorporisSineAnima → ¬ RespondeoBody M) ∧
    (M.q152_a1_integritasMembriEstFormaleVirginitatis → ¬ RespondeoBody M) ∧
    (M.q152_a5_virginitasEstMaximaVirtutumSimpliciter → ¬ RespondeoBody M) ∧
    (M.q153_a2_omnisConcubitusEstIntrinsecePeccatum → ¬ RespondeoBody M) ∧
    (M.q154_a2_fornicatioSimplexEstVenialeVelLicitaSiProlesNutriatur → ¬ RespondeoBody M) ∧
    (M.q154_a5_nocturnaPollutioSecundumSeEstPeccatumMortale → ¬ RespondeoBody M) ∧
    (M.q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q151_a1 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q152_a1 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q152_a5 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q153_a2 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q154_a2 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q154_a5 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q154_a12 M hB).2.2.2.2.2.1 h

/--
@provenance st_id="II-II.q154.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Castitas", "Virginitas", "Luxuria"]
@english_summary "Physics-invariance witness showing that core moral doctrines derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q151_Q154_DeTemperantiaState) (hB : RespondeoBody M) :
    (C.animatioSuccessivaEmbryonis → M.q151_a1_castitasEstVirtus ∧ M.q154_a2_fornicatioSimplexEstPeccatumMortale) ∧
    (¬ C.animatioSuccessivaEmbryonis → M.q151_a1_castitasEstVirtus ∧ M.q154_a2_fornicatioSimplexEstPeccatumMortale) ∧
    (C.elementaQuattuorLocusNat → M.q152_a4_virginitasEstPotiorMatrimonio ∧ M.q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae) ∧
    (¬ C.elementaQuattuorLocusNat → M.q152_a4_virginitasEstPotiorMatrimonio ∧ M.q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae) := by
  have h151 := (thm_II_II_q151_a1 M hB).1
  have h152 := (thm_II_II_q152_a4 M hB).1
  have h154_2 := (thm_II_II_q154_a2 M hB).1
  have h154_12 := (thm_II_II_q154_a12 M hB).1
  exact ⟨fun _ => ⟨h151, h154_2⟩, fun _ => ⟨h151, h154_2⟩,
    fun _ => ⟨h152, h154_12⟩, fun _ => ⟨h152, h154_12⟩⟩

end FormalSumma.Adjudicated.II_II_Q151_Q154_DeTemperantia
