import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q146_Q150_DeTemperantia

/-!
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas", "Temperantia", "Virtus", "Habitus", "Ratio", "MediumRationis", "MediumRei", "Lex", "LexNaturalis", "Determinatio", "BonumCommune", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "UltimusFinis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Conveniens", "GenusActus"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 146-150 (De abstinentia, de ieiunio, de gula, de sobrietate, et de ebrietate, 24 articles), integrating explicit ImplicitPremises (IP-1461..IP-1465) with PhysicalCosmology invariance and explicitly representing the 3 non-bijective Disputatio articles (II-II.q147.a4, II-II.q148.a2, II-II.q149.a4)."
-/
namespace FormalSumma.Adjudicated.II_II_Q146_Q150_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q146_Q150_DeTemperantia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or `Sed Contra`. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Tripartite division of the parts of temperance (`ST II-II, q. 143`; `q. 146, a. 1 ad 3`). -/
inductive ParsTemperantiae where
  | parsSubiectivaTemperantiae
  | parsIntegralisTemperantiae
  | parsPotentialisTemperantiae
  deriving DecidableEq, Repr

/-- Species of fasting (`ST II-II, q. 147, aa. 1, 3, 5, 6`): natural negation vs. Church fast vs. spiritual joy. -/
inductive SpeciesIeiunii where
  | ieiuniumNaturae
  | ieiuniumEcclesiae
  | ieiuniumExultationis
  deriving DecidableEq, Repr

/-- Gregory's five species of gluttony (`ST II-II, q. 148, a. 4`). -/
inductive SpeciesGulae where
  | praepropere
  | laute
  | nimis
  | ardenter
  | studiose
  deriving DecidableEq, Repr

/-- Daughters of gluttony on the part of the soul and body (`ST II-II, q. 148, a. 6`). -/
inductive FiliaGulae where
  | hebetudoSensusCircaIntelligentiam
  | ineptaLaetitia
  | multiloquium
  | scurrilitas
  | immunditia
  deriving DecidableEq, Repr

/-- Moral imputability tiers of drunkenness (`ST II-II, q. 150, aa. 1-2, 4`). -/
inductive GradusImputabilitatisEbrietatis where
  | defectusPoenalisSineCulpa
  | peccatumVenialeExImmoderantiaPraeterScientiamEbrietatis
  | peccatumMortaleExScientiaEtVoluntateEbrietatis
  deriving DecidableEq, Repr

/-- Twofold reason why sobriety is specially requisite in certain persons (`ST II-II, q. 149, a. 4`). -/
inductive ModusRationisInSobrietate where
  | pronitasAdConcupiscentiam
  | necessitasAdPropriamOperationem
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q146_a1 : ArticulusId := ⟨"II-II.q146.a1"⟩
def id_II_II_q146_a2 : ArticulusId := ⟨"II-II.q146.a2"⟩
def id_II_II_q147_a1 : ArticulusId := ⟨"II-II.q147.a1"⟩
def id_II_II_q147_a2 : ArticulusId := ⟨"II-II.q147.a2"⟩
def id_II_II_q147_a3 : ArticulusId := ⟨"II-II.q147.a3"⟩
def id_II_II_q147_a4 : ArticulusId := ⟨"II-II.q147.a4"⟩
def id_II_II_q147_a5 : ArticulusId := ⟨"II-II.q147.a5"⟩
def id_II_II_q147_a6 : ArticulusId := ⟨"II-II.q147.a6"⟩
def id_II_II_q147_a7 : ArticulusId := ⟨"II-II.q147.a7"⟩
def id_II_II_q147_a8 : ArticulusId := ⟨"II-II.q147.a8"⟩
def id_II_II_q148_a1 : ArticulusId := ⟨"II-II.q148.a1"⟩
def id_II_II_q148_a2 : ArticulusId := ⟨"II-II.q148.a2"⟩
def id_II_II_q148_a3 : ArticulusId := ⟨"II-II.q148.a3"⟩
def id_II_II_q148_a4 : ArticulusId := ⟨"II-II.q148.a4"⟩
def id_II_II_q148_a5 : ArticulusId := ⟨"II-II.q148.a5"⟩
def id_II_II_q148_a6 : ArticulusId := ⟨"II-II.q148.a6"⟩
def id_II_II_q149_a1 : ArticulusId := ⟨"II-II.q149.a1"⟩
def id_II_II_q149_a2 : ArticulusId := ⟨"II-II.q149.a2"⟩
def id_II_II_q149_a3 : ArticulusId := ⟨"II-II.q149.a3"⟩
def id_II_II_q149_a4 : ArticulusId := ⟨"II-II.q149.a4"⟩
def id_II_II_q150_a1 : ArticulusId := ⟨"II-II.q150.a1"⟩
def id_II_II_q150_a2 : ArticulusId := ⟨"II-II.q150.a2"⟩
def id_II_II_q150_a3 : ArticulusId := ⟨"II-II.q150.a3"⟩
def id_II_II_q150_a4 : ArticulusId := ⟨"II-II.q150.a4"⟩

def ratio_SubtractioCibiAbsolute        : Ratio := ⟨"subtractioCibiAbsolute"⟩
def ratio_AbstinentiaSecundumRationem   : Ratio := ⟨"abstinentiaSecundumRationem"⟩
def ratio_GulaCircaEaQuaeSuntAdFinem    : Ratio := ⟨"gulaCircaEaQuaeSuntAdFinem"⟩
def ratio_GulaExAversioneAFineUltimo    : Ratio := ⟨"gulaExAversioneAFineUltimo"⟩
def ratio_VitiumGulae                   : Ratio := ⟨"vitiumGulae"⟩
def ratio_AversioGravitatis             : Ratio := ⟨"aversioGravitatis"⟩
def ratio_ConversioCapitalis            : Ratio := ⟨"conversioCapitalis"⟩
def ratio_UsusViniSecundumSe            : Ratio := ⟨"ususViniSecundumSe"⟩
def ratio_UsusViniIllicitusExCircumstantia : Ratio := ⟨"ususViniIllicitusExCircumstantia"⟩
def ratio_ImpedimentumRationis          : Ratio := ⟨"impedimentumRationis"⟩
def ratio_AbstinentiaCibiEtPotus        : Ratio := ⟨"abstinentiaCibiEtPotus"⟩
def ratio_SobrietasContraPotumInebriantem : Ratio := ⟨"sobrietasContraPotumInebriantem"⟩
def ratio_DefectusEbrietatisInvoluntarius : Ratio := ⟨"defectusEbrietatisInvoluntarius"⟩
def ratio_ActusImmoderatusInCausaVoluntarius : Ratio := ⟨"actusImmoderatusInCausaVoluntarius"⟩

/-! ### Canonical Domain State (`II_II_Q146_Q150_DeTemperantiaState`) -/

/--
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas", "Temperantia", "Virtus", "MediumRationis", "Lex", "Determinatio", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "Simpliciter", "SecundumQuid"]
@english_summary "Open, clean record state for ST II-II qq. 146-150 unifying explicit ImplicitPremises (IP-1461..IP-1465), Kernel contracts, atomic doctrinal Prop fields for all 24 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the many-to-many Disputatio resolution graph."
-/
structure II_II_Q146_Q150_DeTemperantiaState where
  -- Explicit unstated bridge premises (IP-1461..IP-1465; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q146_Q150_DeTemperantia.ImplicitPremisesII_II_Q146_Q150_DeTemperantia

  -- Kernel structural interfaces
  ordoModalis                : OrdoModalis
  lexEcclesiasticaIeiunii    : Lex Ratio
  qualAbstinentia            : QualifiedPred Ratio MediumVirtutis
  qualGula                   : QualifiedPred Ratio CausalitasModus
  distGulaAversioConversio   : DistinctioReEtRatione Ratio
  qualUsusVini               : QualifiedPred Ratio CausalitasModus
  distAbstinentiaSobrietas   : DistinctioReEtRatione Ratio
  qualEbrietas               : QualifiedPred Ratio GenusActus
  mediumAbstinentiae         : MediumVirtutis
  derivatioIeiuniiEcclesiae  : DerivatioLegis
  genusActusEbrietatisCulposae : GenusActus

  -- Quaestio 146: De abstinentia (2 articles)
  q146_a1_subtractioCibiAbsoluteIndifferens                    : Prop
  q146_a1_abstinentiaRationeRegulataEstVirtusVelActus          : Prop
  q146_a1_proCongruentiaHominumPersonaeEtValetudinis           : Prop
  q146_a1_parsTemperantiaeDenominataADefectuCumMedioRationis   : Prop
  q146_a1_parsAbstinentiae                                     : ParsTemperantiae
  q146_a1_subtractioCibiAbsoluteEstVirtus                      : Prop

  q146_a2_abstinentiaEstVirtusSpecialis                        : Prop
  q146_a2_specialisRatioAbstrahendiABonoRationis               : Prop
  q146_a2_delectationesCiborumMagnaeEtAdVitamNecessariae       : Prop
  q146_a2_distinctaACastitateEtModerationeVestium              : Prop
  q146_a2_abstinentiaNonEstSpecialisVirtus                     : Prop

  -- Quaestio 147: De ieiunio (8 articles)
  q147_a1_ieiuniumEstActusVirtutis                             : Prop
  q147_a1_ordinaturAdConcupiscentiasComprimendas               : Prop
  q147_a1_ordinaturAdMentisElevationemInContemplationem        : Prop
  q147_a1_ordinaturAdSatisfaciendumProPeccatis                 : Prop
  q147_a1_ieiuniumNaturaePuraNegatioNonVirtuosum               : Prop
  q147_a1_nonDestruitNaturamNecImpeditDebitaOpera              : Prop
  q147_a1_ieiuniumNaturaeEstActusVirtutis                      : Prop

  q147_a2_ieiuniumEstActusAbstinentiae                         : Prop
  q147_a2_eademMateriaHabitusEtActus                           : Prop
  q147_a2_sustinetMolestiasExDefectuTactusNonMortis            : Prop
  q147_a2_potestImperariAbAliaVirtuteUtReligioneEtCastitate    : Prop
  q147_a2_ieiuniumEstActusFortitudinisSpecialiter              : Prop

  q147_a3_ieiuniumInCommuniCaditSubLegeNaturali                : Prop
  q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae   : Prop
  q147_a3_praelatiEcclesiasticiStatuuntAdBonumCommuneSpirituale : Prop
  q147_a3_transgressioExContemptuVelFrustrationeFinisMortalis  : Prop
  q147_a3_omnisNonIeiunansPeccatMortaliter                     : Prop

  q147_a4_statutaCommuniaAttenduntQuodInPluribusAccidit        : Prop
  q147_a4_impedimentumEvidensLicitePraeteritStatutum           : Prop
  q147_a4_impedimentumDubiumRequiritRecursumAdSuperiorem       : Prop
  q147_a4_excusanturPueriOperariiNecessitatiEtMendicantesFrustatim : Prop
  q147_a4_nullusExcusaturAbIeiunioEcclesiae                    : Prop

  q147_a5_temporaIeiuniiConvenienterDeterminantur              : Prop
  q147_a5_quadragesimaEtVigiliaeAntePaschaEtFesta              : Prop
  q147_a5_quattuorTemporaPraeparantAdSacrosOrdines             : Prop
  q147_a5_nonIndiciturInTemporePaschaliVelDominicis            : Prop
  q147_a5_ieiuniumExultationisCaditSubPraecepto                : Prop

  q147_a6_unicaComestioInDieStatuitur                          : Prop
  q147_a6_bridlatConcupiscentiamSalvataNatura                  : Prop
  q147_a6_potusEtElectuariaMedicinaliaNonSolvuntIeiuniumEcclesiae : Prop
  q147_a6_potusAquaeSolvitIeiuniumNaturaeAdEucharistiam        : Prop
  q147_a6_speciesIeiuniiNaturae                                : SpeciesIeiunii
  q147_a6_speciesIeiuniiEcclesiae                              : SpeciesIeiunii
  q147_a6_potusEtElectuariaSolvuntIeiuniumEcclesiaePerSe       : Prop

  q147_a7_horaNonaConvenienterTaxatur                          : Prop
  q147_a7_additAfflictionemModeratamSupraConsuetudinem         : Prop
  q147_a7_conformitasPassioniChristiHoraNona                   : Prop
  q147_a7_sufficitGrossaAestimatioEtDispensaturPropterInfirmitatem : Prop
  q147_a7_ieiuniumNovaeLegisUsqueAdVesperamNecessario          : Prop

  q147_a8_interdicunturCarnesOvaEtLacticinia                   : Prop
  q147_a8_maximeDelectantEtAdVenereaProvocant                  : Prop
  q147_a8_prohibitioCarniumPrincipaliorQuamOvorumEtLacticiniorum : Prop
  q147_a8_nonInterdicunturPiscesVelVinumModicum                : Prop
  q147_a8_piscesSimiliterInterdicunturInIeiunio                : Prop

  -- Quaestio 148: De gula (6 articles)
  q148_a1_gulaEstPeccatum                                      : Prop
  q148_a1_inordinataConcupiscentiaEdendiEtBibendiContraRationem : Prop
  q148_a1_inAppetituSensitivoNonVegetabili                     : Prop
  q148_a1_cibusSecundumSubstantiamNonCoinquinat                : Prop
  q148_a1_esuriesEtSitisInVegetabiliSuntPeccata                : Prop

  q148_a2_gulaExAversioneAFineUltimoEstMortalis                : Prop
  q148_a2_gulaCircaEaQuaeSuntAdFinemEstVenialis                : Prop
  q148_a2_mortalisPerReductionemContrariaturDilectioniDeiEtSabbato : Prop
  q148_a2_omnisGulaEstPeccatumMortale                          : Prop

  q148_a3_gulaNonEstMaximumPeccatorum                          : Prop
  q148_a3_peccataCircaResDivinasSuntMaxima                     : Prop
  q148_a3_alleviaturExPartePeccantisPropterNecessitatemEtDifficultatem : Prop
  q148_a3_gravisTantumPerOccasionemEtEffectumConsequentem      : Prop
  q148_a3_gulaEstCausaPerSeOmniumPeccatorum                    : Prop

  q148_a4_quinqueSpeciesGulaeConvenienterDistinguuntur         : Prop
  q148_a4_distinctioCircaCibumEtCircaSumptionemCibi            : Prop
  q148_a4_diversaMotivaDiversificantSpeciemMoralem             : Prop
  q148_a4_speciesPraepropere                                   : SpeciesGulae
  q148_a4_speciesLaute                                         : SpeciesGulae
  q148_a4_speciesNimis                                         : SpeciesGulae
  q148_a4_speciesArdenter                                      : SpeciesGulae
  q148_a4_speciesStudiose                                      : SpeciesGulae
  q148_a4_circumstantiaLociFacitAliamSpeciemGulae              : Prop

  q148_a5_gulaEstVitiumCapitale                                : Prop
  q148_a5_habetFinemMaximeAppetibilemExDelectationeTactus      : Prop
  q148_a5_capitalitasExConversioneGravitasExAversione          : Prop
  q148_a5_duoCapitaliaCircaDelectabileUnumCircaUtile           : Prop
  q148_a5_vitiumCapitaleSemperEstGravissimumPeccatum           : Prop

  q148_a6_filiaeGulaeConvenienterAssignantur                   : Prop
  q148_a6_exParteAnimaeHebetudoIneptaLaetitiaMultiloquiumScurrilitas : Prop
  q148_a6_exParteCorporisImmunditia                            : Prop
  q148_a6_filiaRationis                                        : FiliaGulae
  q148_a6_filiaAppetitus                                       : FiliaGulae
  q148_a6_filiaVerbi                                           : FiliaGulae
  q148_a6_filiaActus                                           : FiliaGulae
  q148_a6_filiaCorporis                                        : FiliaGulae
  q148_a6_vomitusExConsilioMedicinaeEstPeccatum                : Prop

  -- Quaestio 149: De sobrietate (4 articles)
  q149_a1_potusInebriansEstPropriaMateriaSobrietatis           : Prop
  q149_a1_denominatioABriaIdEstMensura                         : Prop
  q149_a1_modicusExcessusMaximeImpeditRationem                 : Prop
  q149_a1_communiterDiciPotestDeOmnibus                        : Prop
  q149_a1_quilibetPotusIndifferenterEstPropriaMateria          : Prop

  q149_a2_sobrietasEstSpecialisVirtus                          : Prop
  q149_a2_specialeImpedimentumRationisPerFumositatem           : Prop
  q149_a2_diversitasPotuumInebriantiumPerAccidensSeHabet       : Prop
  q149_a2_singulaeSpeciesPotusHabentSingulasVirtutes           : Prop

  q149_a3_ususViniSecundumSeEstLicitus                         : Prop
  q149_a3_illicitusPerAccidensExConditioneModoVelScandalo      : Prop
  q149_a3_abstinentiaTotalisProPerfectioneNonProSaluteCommuni  : Prop
  q149_a3_ususViniSecundumSeEstIllicitus                       : Prop

  q149_a4_duplexRatioNecessitatisSobrietatis                  : Prop
  q149_a4_maximeRequiraturInIuvenibusEtMulieribusPropterPronitatem : Prop
  q149_a4_specialiterIndiciturSenibusEpiscopisEtRegibusPropterOperationem : Prop
  q149_a4_ratioPronitatis                                      : ModusRationisInSobrietate
  q149_a4_ratioOperationis                                     : ModusRationisInSobrietate
  q149_a4_solaPronitasDeterminatNecessitatemSobrietatis       : Prop

  -- Quaestio 150: De ebrietate (4 articles)
  q150_a1_defectusPoenalisNonNominatCulpam                     : Prop
  q150_a1_sineCulpaExIgnorantiaFortitudinisViniAbsqueNegligentia : Prop
  q150_a1_actusExInordinataConcupiscentiaEtUsuViniEstPeccatum  : Prop
  q150_a1_contineturSubGulaUtSpeciesSubGenere                  : Prop
  q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe        : Prop

  q150_a2_sciensEtVolensPrivatioUsuRationisEstMortale          : Prop
  q150_a2_percipiensImmoderantiamNonAestimansInebriareVeniale  : Prop
  q150_a2_assiduitasOstenditScientiamEtVoluntatem              : Prop
  q150_a2_gradusMortalis                                       : GradusImputabilitatisEbrietatis
  q150_a2_gradusVenialis                                       : GradusImputabilitatisEbrietatis
  q150_a2_omnisEbrietasEtiamIgnoransEstMortalis                : Prop

  q150_a3_ebrietasNonEstGravissimumPeccatorum                  : Prop
  q150_a3_peccataDirecteContraDeumSuntGraviora                 : Prop
  q150_a3_contrariumRationiGraviusQuamAblatioUsusRationisAdHoram : Prop
  q150_a3_ebrietasEstGraviorPeccatisContraDeum                 : Prop

  q150_a4_exParteDefectusCausatInvoluntariumPerIgnorantiam     : Prop
  q150_a4_siPraecedensSineCulpaPeccatumSequensTotaliterExcusatur : Prop
  q150_a4_siPraecedensCulpabilisSequensDiminuiturSedNonTotaliterExcusatur : Prop
  q150_a4_voluntariumInCausaImputatSequens                     : Prop
  q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato   : Prop

  -- Many-to-many Disputatio resolution topology (3 non-bijective articles: q147.a4, q148.a2, q149.a4)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra           : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (21 Bijective, 3 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q146.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q146_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q146_a1 ∧
  M.numObiectiones id_II_II_q146_a1 = 4 ∧
  M.numSedContra id_II_II_q146_a1 = 1 ∧
  M.numResponsiones id_II_II_q146_a1 = 4 ∧
  M.resolvit id_II_II_q146_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q146_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q146_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q146_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q146.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q146_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q146_a2 ∧
  M.numObiectiones id_II_II_q146_a2 = 3 ∧
  M.numSedContra id_II_II_q146_a2 = 1 ∧
  M.numResponsiones id_II_II_q146_a2 = 3 ∧
  M.resolvit id_II_II_q146_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q146_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q146_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q147.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q147_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q147_a1 ∧
  M.numObiectiones id_II_II_q147_a1 = 3 ∧
  M.numSedContra id_II_II_q147_a1 = 1 ∧
  M.numResponsiones id_II_II_q147_a1 = 3 ∧
  M.resolvit id_II_II_q147_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q147_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q147.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q147_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q147_a2 ∧
  M.numObiectiones id_II_II_q147_a2 = 3 ∧
  M.numSedContra id_II_II_q147_a2 = 1 ∧
  M.numResponsiones id_II_II_q147_a2 = 3 ∧
  M.resolvit id_II_II_q147_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q147_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q147.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q147_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q147_a3 ∧
  M.numObiectiones id_II_II_q147_a3 = 3 ∧
  M.numSedContra id_II_II_q147_a3 = 1 ∧
  M.numResponsiones id_II_II_q147_a3 = 3 ∧
  M.resolvit id_II_II_q147_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q147_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q147.a4` (4 OBJ, 1 SC, 5 RES; `RES_5 -> SC_1 : QUALIFIED_SED_CONTRA`). -/
def disputatio_q147_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q147_a4 ∧
  M.numObiectiones id_II_II_q147_a4 = 4 ∧
  M.numSedContra id_II_II_q147_a4 = 1 ∧
  M.numResponsiones id_II_II_q147_a4 = 5 ∧
  M.resolvit id_II_II_q147_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q147_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a4 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q147_a4 4 4 .refutedPremise ∧
  M.resolvitSedContra id_II_II_q147_a4 5 1 .qualifiedSedContra

/-- Disputatio predicate for `II-II.q147.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q147_a5 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q147_a5 ∧
  M.numObiectiones id_II_II_q147_a5 = 3 ∧
  M.numSedContra id_II_II_q147_a5 = 1 ∧
  M.numResponsiones id_II_II_q147_a5 = 3 ∧
  M.resolvit id_II_II_q147_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q147_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q147.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q147_a6 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q147_a6 ∧
  M.numObiectiones id_II_II_q147_a6 = 3 ∧
  M.numSedContra id_II_II_q147_a6 = 1 ∧
  M.numResponsiones id_II_II_q147_a6 = 3 ∧
  M.resolvit id_II_II_q147_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q147_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a6 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q147.a7` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q147_a7 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q147_a7 ∧
  M.numObiectiones id_II_II_q147_a7 = 3 ∧
  M.numSedContra id_II_II_q147_a7 = 1 ∧
  M.numResponsiones id_II_II_q147_a7 = 3 ∧
  M.resolvit id_II_II_q147_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q147_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a7 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q147.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q147_a8 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q147_a8 ∧
  M.numObiectiones id_II_II_q147_a8 = 3 ∧
  M.numSedContra id_II_II_q147_a8 = 1 ∧
  M.numResponsiones id_II_II_q147_a8 = 3 ∧
  M.resolvit id_II_II_q147_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q147_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q147_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q148.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q148_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q148_a1 ∧
  M.numObiectiones id_II_II_q148_a1 = 3 ∧
  M.numSedContra id_II_II_q148_a1 = 1 ∧
  M.numResponsiones id_II_II_q148_a1 = 3 ∧
  M.resolvit id_II_II_q148_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q148_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q148_a1 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q148.a2` (3 OBJ, 1 SC, 4 RES; `RES_4 -> SC_1 : QUALIFIED_SED_CONTRA`). -/
def disputatio_q148_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q148_a2 ∧
  M.numObiectiones id_II_II_q148_a2 = 3 ∧
  M.numSedContra id_II_II_q148_a2 = 1 ∧
  M.numResponsiones id_II_II_q148_a2 = 4 ∧
  M.resolvit id_II_II_q148_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q148_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q148_a2 3 3 .refutedPremise ∧
  M.resolvitSedContra id_II_II_q148_a2 4 1 .qualifiedSedContra

/-- Disputatio predicate for `II-II.q148.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q148_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q148_a3 ∧
  M.numObiectiones id_II_II_q148_a3 = 3 ∧
  M.numSedContra id_II_II_q148_a3 = 1 ∧
  M.numResponsiones id_II_II_q148_a3 = 3 ∧
  M.resolvit id_II_II_q148_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q148_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q148_a3 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q148.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q148_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q148_a4 ∧
  M.numObiectiones id_II_II_q148_a4 = 3 ∧
  M.numSedContra id_II_II_q148_a4 = 1 ∧
  M.numResponsiones id_II_II_q148_a4 = 3 ∧
  M.resolvit id_II_II_q148_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q148_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q148_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q148.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q148_a5 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q148_a5 ∧
  M.numObiectiones id_II_II_q148_a5 = 3 ∧
  M.numSedContra id_II_II_q148_a5 = 1 ∧
  M.numResponsiones id_II_II_q148_a5 = 3 ∧
  M.resolvit id_II_II_q148_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q148_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q148_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q148.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q148_a6 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q148_a6 ∧
  M.numObiectiones id_II_II_q148_a6 = 3 ∧
  M.numSedContra id_II_II_q148_a6 = 1 ∧
  M.numResponsiones id_II_II_q148_a6 = 3 ∧
  M.resolvit id_II_II_q148_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q148_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q148_a6 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q149.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q149_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q149_a1 ∧
  M.numObiectiones id_II_II_q149_a1 = 3 ∧
  M.numSedContra id_II_II_q149_a1 = 1 ∧
  M.numResponsiones id_II_II_q149_a1 = 3 ∧
  M.resolvit id_II_II_q149_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q149_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q149_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q149.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q149_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q149_a2 ∧
  M.numObiectiones id_II_II_q149_a2 = 3 ∧
  M.numSedContra id_II_II_q149_a2 = 1 ∧
  M.numResponsiones id_II_II_q149_a2 = 3 ∧
  M.resolvit id_II_II_q149_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q149_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q149_a2 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q149.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q149_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q149_a3 ∧
  M.numObiectiones id_II_II_q149_a3 = 3 ∧
  M.numSedContra id_II_II_q149_a3 = 1 ∧
  M.numResponsiones id_II_II_q149_a3 = 3 ∧
  M.resolvit id_II_II_q149_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q149_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q149_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q149.a4` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q149_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q149_a4 ∧
  M.numObiectiones id_II_II_q149_a4 = 3 ∧
  M.numSedContra id_II_II_q149_a4 = 1 ∧
  M.numResponsiones id_II_II_q149_a4 = 0 ∧
  M.directeResponsus id_II_II_q149_a4 1 ∧
  M.directeResponsus id_II_II_q149_a4 2 ∧
  M.directeResponsus id_II_II_q149_a4 3

/-- Disputatio predicate for `II-II.q150.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q150_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q150_a1 ∧
  M.numObiectiones id_II_II_q150_a1 = 4 ∧
  M.numSedContra id_II_II_q150_a1 = 1 ∧
  M.numResponsiones id_II_II_q150_a1 = 4 ∧
  M.resolvit id_II_II_q150_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q150_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q150_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q150_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q150.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q150_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q150_a2 ∧
  M.numObiectiones id_II_II_q150_a2 = 3 ∧
  M.numSedContra id_II_II_q150_a2 = 1 ∧
  M.numResponsiones id_II_II_q150_a2 = 3 ∧
  M.resolvit id_II_II_q150_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q150_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q150_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q150.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q150_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q150_a3 ∧
  M.numObiectiones id_II_II_q150_a3 = 3 ∧
  M.numSedContra id_II_II_q150_a3 = 1 ∧
  M.numResponsiones id_II_II_q150_a3 = 3 ∧
  M.resolvit id_II_II_q150_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q150_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q150_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q150.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q150_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q150_a4 ∧
  M.numObiectiones id_II_II_q150_a4 = 3 ∧
  M.numSedContra id_II_II_q150_a4 = 1 ∧
  M.numResponsiones id_II_II_q150_a4 = 3 ∧
  M.resolvit id_II_II_q150_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q150_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q150_a4 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1461..IP-1465`). -/
def implicitPremisesBundle (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.ip.ip_1461_mensura_rationis_abstinentiae_et_ieiunii ∧
  M.ip.ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio ∧
  M.ip.ip_1463_appetitus_gulae_aversio_et_filiae ∧
  M.ip.ip_1464_sobrietas_et_licitudo_vini_per_accidens ∧
  M.ip.ip_1465_ebrietas_voluntarium_et_excusatio

/-- `II-II.q146.a1` clause: bare retrenchment of food is indifferent, whereas abstinence regulated by right reason is a virtue observing `mediumRationis`. -/
def clause_q146_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.mediumAbstinentiae = .mediumRationis ∧
  M.q146_a1_parsAbstinentiae = .parsSubiectivaTemperantiae ∧
  M.q146_a1_subtractioCibiAbsoluteIndifferens ∧
  M.q146_a1_abstinentiaRationeRegulataEstVirtusVelActus ∧
  M.q146_a1_proCongruentiaHominumPersonaeEtValetudinis ∧
  M.q146_a1_parsTemperantiaeDenominataADefectuCumMedioRationis ∧
  ¬ M.q146_a1_subtractioCibiAbsoluteEstVirtus ∧
  ¬ M.qualAbstinentia.simpliciter ratio_SubtractioCibiAbsolute ∧
  M.qualAbstinentia.secundumQuid .mediumRationis ratio_AbstinentiaSecundumRationem ∧
  disputatio_q146_a1 M

/-- `II-II.q146.a2` clause: abstinence is a special virtue because food pleasures are uniquely vehement and bound to life-preservation. -/
def clause_q146_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q146_a2_abstinentiaEstVirtusSpecialis ∧
  M.q146_a2_specialisRatioAbstrahendiABonoRationis ∧
  M.q146_a2_delectationesCiborumMagnaeEtAdVitamNecessariae ∧
  M.q146_a2_distinctaACastitateEtModerationeVestium ∧
  ¬ M.q146_a2_abstinentiaNonEstSpecialisVirtus ∧
  disputatio_q146_a2 M

/-- `II-II.q147.a1` clause: purposeful fasting is an act of virtue directed to curbing lust, elevating the mind, and satisfying for sin, unlike mere natural negation. -/
def clause_q147_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a1_ieiuniumEstActusVirtutis ∧
  M.q147_a1_ordinaturAdConcupiscentiasComprimendas ∧
  M.q147_a1_ordinaturAdMentisElevationemInContemplationem ∧
  M.q147_a1_ordinaturAdSatisfaciendumProPeccatis ∧
  M.q147_a1_ieiuniumNaturaePuraNegatioNonVirtuosum ∧
  M.q147_a1_nonDestruitNaturamNecImpeditDebitaOpera ∧
  ¬ M.q147_a1_ieiuniumNaturaeEstActusVirtutis ∧
  disputatio_q147_a1 M

/-- `II-II.q147.a2` clause: since habit and act share the same matter, fasting is an act of abstinence (enduring privation of touch-pleasures, not mortal danger). -/
def clause_q147_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a2_ieiuniumEstActusAbstinentiae ∧
  M.q147_a2_eademMateriaHabitusEtActus ∧
  M.q147_a2_sustinetMolestiasExDefectuTactusNonMortis ∧
  M.q147_a2_potestImperariAbAliaVirtuteUtReligioneEtCastitate ∧
  ¬ M.q147_a2_ieiuniumEstActusFortitudinisSpecialiter ∧
  disputatio_q147_a2 M

/-- `II-II.q147.a3` clause: fasting in general falls under natural law, while specific seasons and modes belong to positive ecclesiastical precept. -/
def clause_q147_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  estLexVera M.lexEcclesiasticaIeiunii ∧
  M.derivatioIeiuniiEcclesiae = .determinatio ∧
  M.q147_a3_ieiuniumInCommuniCaditSubLegeNaturali ∧
  M.q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae ∧
  M.q147_a3_praelatiEcclesiasticiStatuuntAdBonumCommuneSpirituale ∧
  M.q147_a3_transgressioExContemptuVelFrustrationeFinisMortalis ∧
  ¬ M.q147_a3_omnisNonIeiunansPeccatMortaliter ∧
  M.ordoModalis.conveniens M.q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae ∧
  disputatio_q147_a3 M

/-- `II-II.q147.a4` clause: general fasts bind *ut in pluribus*, admitting self-omission for evident impediments and superior dispensation in doubtful cases. -/
def clause_q147_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a4_statutaCommuniaAttenduntQuodInPluribusAccidit ∧
  M.q147_a4_impedimentumEvidensLicitePraeteritStatutum ∧
  M.q147_a4_impedimentumDubiumRequiritRecursumAdSuperiorem ∧
  M.q147_a4_excusanturPueriOperariiNecessitatiEtMendicantesFrustatim ∧
  ¬ M.q147_a4_nullusExcusaturAbIeiunioEcclesiae ∧
  disputatio_q147_a4 M

/-- `II-II.q147.a5` clause: fasting seasons (Lent, vigils, Ember days) fittingly precede feasts and ordinations, excluding Paschal joy and Sundays. -/
def clause_q147_a5 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a5_temporaIeiuniiConvenienterDeterminantur ∧
  M.q147_a5_quadragesimaEtVigiliaeAntePaschaEtFesta ∧
  M.q147_a5_quattuorTemporaPraeparantAdSacrosOrdines ∧
  M.q147_a5_nonIndiciturInTemporePaschaliVelDominicis ∧
  ¬ M.q147_a5_ieiuniumExultationisCaditSubPraecepto ∧
  disputatio_q147_a5 M

/-- `II-II.q147.a6` clause: eating one daily meal bridles concupiscence while safeguarding nature; non-fraudulent drink or digestives do not break the Church fast. -/
def clause_q147_a6 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a6_unicaComestioInDieStatuitur ∧
  M.q147_a6_bridlatConcupiscentiamSalvataNatura ∧
  M.q147_a6_potusEtElectuariaMedicinaliaNonSolvuntIeiuniumEcclesiae ∧
  M.q147_a6_potusAquaeSolvitIeiuniumNaturaeAdEucharistiam ∧
  M.q147_a6_speciesIeiuniiNaturae = .ieiuniumNaturae ∧
  M.q147_a6_speciesIeiuniiEcclesiae = .ieiuniumEcclesiae ∧
  ¬ M.q147_a6_potusEtElectuariaSolvuntIeiuniumEcclesiaePerSe ∧
  disputatio_q147_a6 M

/-- `II-II.q147.a7` clause: the ninth hour adds moderate penitential affliction above the common sixth-hour meal and conforms to Christ's Passion, subject to rough estimate and dispensation. -/
def clause_q147_a7 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a7_horaNonaConvenienterTaxatur ∧
  M.q147_a7_additAfflictionemModeratamSupraConsuetudinem ∧
  M.q147_a7_conformitasPassioniChristiHoraNona ∧
  M.q147_a7_sufficitGrossaAestimatioEtDispensaturPropterInfirmitatem ∧
  ¬ M.q147_a7_ieiuniumNovaeLegisUsqueAdVesperamNecessario ∧
  disputatio_q147_a7 M

/-- `II-II.q147.a8` clause: the Church forbids flesh meat (and in Lent eggs and milk foods) as most palatable and lust-inciting, rather than fish or moderate wine. -/
def clause_q147_a8 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a8_interdicunturCarnesOvaEtLacticinia ∧
  M.q147_a8_maximeDelectantEtAdVenereaProvocant ∧
  M.q147_a8_prohibitioCarniumPrincipaliorQuamOvorumEtLacticiniorum ∧
  M.q147_a8_nonInterdicunturPiscesVelVinumModicum ∧
  ¬ M.q147_a8_piscesSimiliterInterdicunturInIeiunio ∧
  disputatio_q147_a8 M

/-- `II-II.q148.a1` clause: gluttony is a sin consisting in inordinate sensitive concupiscence of food and drink contrary to reason, distinct from vegetal hunger and thirst. -/
def clause_q148_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q148_a1_gulaEstPeccatum ∧
  M.q148_a1_inordinataConcupiscentiaEdendiEtBibendiContraRationem ∧
  M.q148_a1_inAppetituSensitivoNonVegetabili ∧
  M.q148_a1_cibusSecundumSubstantiamNonCoinquinat ∧
  ¬ M.q148_a1_esuriesEtSitisInVegetabiliSuntPeccata ∧
  disputatio_q148_a1 M

/-- `II-II.q148.a2` clause: gluttony is mortal only by aversion from the ultimate end, and venial when disordered only in means toward the end. -/
def clause_q148_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q148_a2_gulaExAversioneAFineUltimoEstMortalis ∧
  M.q148_a2_gulaCircaEaQuaeSuntAdFinemEstVenialis ∧
  M.q148_a2_mortalisPerReductionemContrariaturDilectioniDeiEtSabbato ∧
  ¬ M.q148_a2_omnisGulaEstPeccatumMortale ∧
  ¬ M.qualGula.simpliciter ratio_GulaCircaEaQuaeSuntAdFinem ∧
  M.qualGula.secundumQuid .perAccidens ratio_GulaExAversioneAFineUltimo ∧
  disputatio_q148_a2 M

/-- `II-II.q148.a3` clause: gluttony is not the greatest sin, being diminished by natural necessity and causing other vices only *per accidens* by occasion. -/
def clause_q148_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q148_a3_gulaNonEstMaximumPeccatorum ∧
  M.q148_a3_peccataCircaResDivinasSuntMaxima ∧
  M.q148_a3_alleviaturExPartePeccantisPropterNecessitatemEtDifficultatem ∧
  M.q148_a3_gravisTantumPerOccasionemEtEffectumConsequentem ∧
  ¬ M.q148_a3_gulaEstCausaPerSeOmniumPeccatorum ∧
  disputatio_q148_a3 M

/-- `II-II.q148.a4` clause: Gregory's five species of gluttony (*laute, studiose, nimis, praepropere, ardenter*) differ morally by distinct motives. -/
def clause_q148_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q148_a4_quinqueSpeciesGulaeConvenienterDistinguuntur ∧
  M.q148_a4_distinctioCircaCibumEtCircaSumptionemCibi ∧
  M.q148_a4_diversaMotivaDiversificantSpeciemMoralem ∧
  M.q148_a4_speciesPraepropere = .praepropere ∧
  M.q148_a4_speciesLaute = .laute ∧
  M.q148_a4_speciesNimis = .nimis ∧
  M.q148_a4_speciesArdenter = .ardenter ∧
  M.q148_a4_speciesStudiose = .studiose ∧
  ¬ M.q148_a4_circumstantiaLociFacitAliamSpeciemGulae ∧
  disputatio_q148_a4 M

/-- `II-II.q148.a5` clause: gluttony is a capital vice by *conversio* toward touch-pleasure as a desirable end, distinct from *aversio* gravity. -/
def clause_q148_a5 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q148_a5_gulaEstVitiumCapitale ∧
  M.q148_a5_habetFinemMaximeAppetibilemExDelectationeTactus ∧
  M.q148_a5_capitalitasExConversioneGravitasExAversione ∧
  M.q148_a5_duoCapitaliaCircaDelectabileUnumCircaUtile ∧
  M.distGulaAversioConversio.idemRe ratio_VitiumGulae ratio_VitiumGulae ∧
  M.distGulaAversioConversio.differensRatione ratio_AversioGravitatis ratio_ConversioCapitalis ∧
  ¬ M.q148_a5_vitiumCapitaleSemperEstGravissimumPeccatum ∧
  disputatio_q148_a5 M

/-- `II-II.q148.a6` clause: gluttony's daughters comprise dullness of understanding, unseemly joy, loquaciousness, scurrility, and bodily uncleanness. -/
def clause_q148_a6 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q148_a6_filiaeGulaeConvenienterAssignantur ∧
  M.q148_a6_exParteAnimaeHebetudoIneptaLaetitiaMultiloquiumScurrilitas ∧
  M.q148_a6_exParteCorporisImmunditia ∧
  M.q148_a6_filiaRationis = .hebetudoSensusCircaIntelligentiam ∧
  M.q148_a6_filiaAppetitus = .ineptaLaetitia ∧
  M.q148_a6_filiaVerbi = .multiloquium ∧
  M.q148_a6_filiaActus = .scurrilitas ∧
  M.q148_a6_filiaCorporis = .immunditia ∧
  ¬ M.q148_a6_vomitusExConsilioMedicinaeEstPeccatum ∧
  disputatio_q148_a6 M

/-- `II-II.q149.a1` clause: sobriety (from *bria*, measure) claims intoxicating drink as its proper matter where excess most harms reason. -/
def clause_q149_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q149_a1_potusInebriansEstPropriaMateriaSobrietatis ∧
  M.q149_a1_denominatioABriaIdEstMensura ∧
  M.q149_a1_modicusExcessusMaximeImpeditRationem ∧
  M.q149_a1_communiterDiciPotestDeOmnibus ∧
  ¬ M.q149_a1_quilibetPotusIndifferenterEstPropriaMateria ∧
  disputatio_q149_a1 M

/-- `II-II.q149.a2` clause: sobriety is a special virtue distinct from food-abstinence because intoxicating drink presents a special fume-hindrance to reason. -/
def clause_q149_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q149_a2_sobrietasEstSpecialisVirtus ∧
  M.q149_a2_specialeImpedimentumRationisPerFumositatem ∧
  M.q149_a2_diversitasPotuumInebriantiumPerAccidensSeHabet ∧
  M.distAbstinentiaSobrietas.idemRe ratio_ImpedimentumRationis ratio_ImpedimentumRationis ∧
  M.distAbstinentiaSobrietas.differensRatione ratio_AbstinentiaCibiEtPotus ratio_SobrietasContraPotumInebriantem ∧
  ¬ M.q149_a2_singulaeSpeciesPotusHabentSingulasVirtutes ∧
  disputatio_q149_a2 M

/-- `II-II.q149.a3` clause: drinking wine is lawful *secundum se* and becomes unlawful only *per accidens* by personal condition, vow, excess, or scandal. -/
def clause_q149_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q149_a3_ususViniSecundumSeEstLicitus ∧
  M.q149_a3_illicitusPerAccidensExConditioneModoVelScandalo ∧
  M.q149_a3_abstinentiaTotalisProPerfectioneNonProSaluteCommuni ∧
  ¬ M.q149_a3_ususViniSecundumSeEstIllicitus ∧
  ¬ M.qualUsusVini.simpliciter ratio_UsusViniSecundumSe ∧
  M.qualUsusVini.secundumQuid .perAccidens ratio_UsusViniIllicitusExCircumstantia ∧
  disputatio_q149_a3 M

/-- `II-II.q149.a4` clause: sobriety is requisite both for proneness to concupiscence (youth, women) and for proper rational/sacred/governing operations (elders, bishops, kings). -/
def clause_q149_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q149_a4_duplexRatioNecessitatisSobrietatis ∧
  M.q149_a4_maximeRequiraturInIuvenibusEtMulieribusPropterPronitatem ∧
  M.q149_a4_specialiterIndiciturSenibusEpiscopisEtRegibusPropterOperationem ∧
  M.q149_a4_ratioPronitatis = .pronitasAdConcupiscentiam ∧
  M.q149_a4_ratioOperationis = .necessitasAdPropriamOperationem ∧
  ¬ M.q149_a4_solaPronitasDeterminatNecessitatemSobrietatis ∧
  disputatio_q149_a4 M

/-- `II-II.q150.a1` clause: drunkenness as penal defect is not a sin, nor is inculpable ignorance of strength; voluntary immoderate drinking is a sin under gluttony. -/
def clause_q150_a1 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.genusActusEbrietatisCulposae = .actusHumanus ∧
  M.q150_a1_defectusPoenalisNonNominatCulpam ∧
  M.q150_a1_sineCulpaExIgnorantiaFortitudinisViniAbsqueNegligentia ∧
  M.q150_a1_actusExInordinataConcupiscentiaEtUsuViniEstPeccatum ∧
  M.q150_a1_contineturSubGulaUtSpeciesSubGenere ∧
  ¬ M.q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe ∧
  ¬ M.qualEbrietas.simpliciter ratio_DefectusEbrietatisInvoluntarius ∧
  M.qualEbrietas.secundumQuid .actusHumanus ratio_ActusImmoderatusInCausaVoluntarius ∧
  disputatio_q150_a1 M

/-- `II-II.q150.a2` clause: knowingly and willingly depriving oneself of reason's use is a mortal sin, whereas perceiving immoderation without foreseeing intoxication is venial. -/
def clause_q150_a2 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q150_a2_sciensEtVolensPrivatioUsuRationisEstMortale ∧
  M.q150_a2_percipiensImmoderantiamNonAestimansInebriareVeniale ∧
  M.q150_a2_assiduitasOstenditScientiamEtVoluntatem ∧
  M.q150_a2_gradusMortalis = .peccatumMortaleExScientiaEtVoluntateEbrietatis ∧
  M.q150_a2_gradusVenialis = .peccatumVenialeExImmoderantiaPraeterScientiamEbrietatis ∧
  ¬ M.q150_a2_omnisEbrietasEtiamIgnoransEstMortalis ∧
  disputatio_q150_a2 M

/-- `II-II.q150.a3` clause: drunkenness is not the gravest sin because sins directly against God remove a divine good and things contrary to reason exceed temporary loss of reason's use. -/
def clause_q150_a3 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q150_a3_ebrietasNonEstGravissimumPeccatorum ∧
  M.q150_a3_peccataDirecteContraDeumSuntGraviora ∧
  M.q150_a3_contrariumRationiGraviusQuamAblatioUsusRationisAdHoram ∧
  ¬ M.q150_a3_ebrietasEstGraviorPeccatisContraDeum ∧
  disputatio_q150_a3 M

/-- `II-II.q150.a4` clause: drunkenness wholly excuses subsequent sins when antecedent drinking was inculpable, and only diminishes them when culpable (*voluntarium in causa*). -/
def clause_q150_a4 (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q150_a4_exParteDefectusCausatInvoluntariumPerIgnorantiam ∧
  M.q150_a4_siPraecedensSineCulpaPeccatumSequensTotaliterExcusatur ∧
  M.q150_a4_siPraecedensCulpabilisSequensDiminuiturSedNonTotaliterExcusatur ∧
  M.q150_a4_voluntariumInCausaImputatSequens ∧
  ¬ M.q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato ∧
  disputatio_q150_a4 M

/-- Conjunction of all 24 Disputatio resolution predicates (21 bijective, 3 non-bijective). -/
def DisputatioSoundness (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  disputatio_q146_a1 M ∧ disputatio_q146_a2 M ∧
  disputatio_q147_a1 M ∧ disputatio_q147_a2 M ∧ disputatio_q147_a3 M ∧ disputatio_q147_a4 M ∧
  disputatio_q147_a5 M ∧ disputatio_q147_a6 M ∧ disputatio_q147_a7 M ∧ disputatio_q147_a8 M ∧
  disputatio_q148_a1 M ∧ disputatio_q148_a2 M ∧ disputatio_q148_a3 M ∧
  disputatio_q148_a4 M ∧ disputatio_q148_a5 M ∧ disputatio_q148_a6 M ∧
  disputatio_q149_a1 M ∧ disputatio_q149_a2 M ∧ disputatio_q149_a3 M ∧ disputatio_q149_a4 M ∧
  disputatio_q150_a1 M ∧ disputatio_q150_a2 M ∧ disputatio_q150_a3 M ∧ disputatio_q150_a4 M

/-- Restrictive adjudicated body for `II_II_Q146_Q150_DeTemperantia`, conjoining all 24 article
    doctrines, explicit `ImplicitPremises` (`IP-1461..IP-1465`), and full `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  implicitPremisesBundle M ∧
  (clause_q146_a1 M ∧ clause_q146_a2 M) ∧
  (clause_q147_a1 M ∧ clause_q147_a2 M ∧ clause_q147_a3 M ∧ clause_q147_a4 M ∧
   clause_q147_a5 M ∧ clause_q147_a6 M ∧ clause_q147_a7 M ∧ clause_q147_a8 M) ∧
  (clause_q148_a1 M ∧ clause_q148_a2 M ∧ clause_q148_a3 M ∧
   clause_q148_a4 M ∧ clause_q148_a5 M ∧ clause_q148_a6 M) ∧
  (clause_q149_a1 M ∧ clause_q149_a2 M ∧ clause_q149_a3 M ∧ clause_q149_a4 M) ∧
  (clause_q150_a1 M ∧ clause_q150_a2 M ∧ clause_q150_a3 M ∧ clause_q150_a4 M)

/-! ### Quaestio 146: De Abstinentia (2 Articles) -/

/--
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Virtus", "Ratio", "MediumRationis", "MediumRei", "Simpliciter", "SecundumQuid"]
@english_summary "Abstinence taken as bare retrenchment of food is morally indifferent, whereas abstinence regulated by right reason according to companions, person, and health is a virtue (or virtuous act) observing mediumRationis (IP-1461)."
-/
theorem thm_II_II_q146_a1 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.mediumAbstinentiae = .mediumRationis ∧
    M.q146_a1_parsAbstinentiae = .parsSubiectivaTemperantiae ∧
    M.q146_a1_subtractioCibiAbsoluteIndifferens ∧
    M.q146_a1_abstinentiaRationeRegulataEstVirtusVelActus ∧
    M.q146_a1_proCongruentiaHominumPersonaeEtValetudinis ∧
    M.q146_a1_parsTemperantiaeDenominataADefectuCumMedioRationis ∧
    ¬ M.q146_a1_subtractioCibiAbsoluteEstVirtus ∧
    ¬ M.qualAbstinentia.simpliciter ratio_SubtractioCibiAbsolute ∧
    M.qualAbstinentia.secundumQuid .mediumRationis ratio_AbstinentiaSecundumRationem ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    disputatio_q146_a1 M := by
  rcases hB with ⟨hIP, hQ146, _⟩
  rcases hQ146 with ⟨hC1, _⟩
  rcases hC1 with ⟨hMed, hPart, h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1461_abstinentia_et_ieiunium hIP.1
  exact ⟨hMed, hPart, h1, h2, h3, h4, hNot, hNS, hSec, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q146.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Virtus", "Ratio", "Natura"]
@english_summary "Abstinence is a special moral virtue because pleasures of food have a special motive for drawing man away from the good of reason—both by their vehemence and by food's necessity for preserving life (IP-1461)."
-/
theorem thm_II_II_q146_a2 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q146_a2_abstinentiaEstVirtusSpecialis ∧
    M.q146_a2_specialisRatioAbstrahendiABonoRationis ∧
    M.q146_a2_delectationesCiborumMagnaeEtAdVitamNecessariae ∧
    M.q146_a2_distinctaACastitateEtModerationeVestium ∧
    ¬ M.q146_a2_abstinentiaNonEstSpecialisVirtus ∧
    disputatio_q146_a2 M := by
  rcases hB with ⟨_, hQ146, _⟩
  rcases hQ146 with ⟨_, hC2⟩
  rcases hC2 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/-! ### Quaestio 147: De Ieiunio (8 Articles, incl. Non-Bijective `II-II.q147.a4`) -/

/--
@provenance st_id="II-II.q147.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Virtus", "Ratio", "Natura"]
@english_summary "Fasting is an act of virtue when directed by right reason to bridling fleshly lust, raising the mind freely to contemplation, and satisfying for sin, without destroying nature or impeding duty—distinct from natural fasting prior to eating (IP-1461)."
-/
theorem thm_II_II_q147_a1 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q147_a1_ieiuniumEstActusVirtutis ∧
    M.q147_a1_ordinaturAdConcupiscentiasComprimendas ∧
    M.q147_a1_ordinaturAdMentisElevationemInContemplationem ∧
    M.q147_a1_ordinaturAdSatisfaciendumProPeccatis ∧
    M.q147_a1_ieiuniumNaturaePuraNegatioNonVirtuosum ∧
    M.q147_a1_nonDestruitNaturamNecImpeditDebitaOpera ∧
    ¬ M.q147_a1_ieiuniumNaturaeEstActusVirtutis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q147_a1 M := by
  rcases hB with ⟨hIP, _, hQ147, _⟩
  rcases hQ147 with ⟨hC1, _⟩
  rcases hC1 with ⟨h1, h2, h3, h4, h5, h6, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1461_abstinentia_et_ieiunium hIP.1
  exact ⟨h1, h2, h3, h4, h5, h6, hNot, hBridge.2.1, hDisp⟩

/--
@provenance st_id="II-II.q147.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Abstinentia", "Virtus", "Habitus"]
@english_summary "Because habit and act share the same matter, fasting is an act of abstinence (enduring privation of touch-pleasures rather than mortal danger as in fortitude), though it may be commanded by religion or chastity (IP-1461)."
-/
theorem thm_II_II_q147_a2 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q147_a2_ieiuniumEstActusAbstinentiae ∧
    M.q147_a2_eademMateriaHabitusEtActus ∧
    M.q147_a2_sustinetMolestiasExDefectuTactusNonMortis ∧
    M.q147_a2_potestImperariAbAliaVirtuteUtReligioneEtCastitate ∧
    ¬ M.q147_a2_ieiuniumEstActusFortitudinisSpecialiter ∧
    disputatio_q147_a2 M := by
  rcases hB with ⟨_, _, hQ147, _⟩
  rcases hQ147 with ⟨_, hC2, _⟩
  rcases hC2 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q147.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Lex", "LexNaturalis", "Determinatio", "BonumCommune", "Conveniens", "PeccatumMortale"]
@english_summary "Fasting in general falls under natural law as a needed remedy, while ecclesiastical prelates fix the time and mode by positive determinatio for the spiritual common good; transgression is mortal when done from contempt or frustration of the lawgiver's end (IP-1462)."
-/
theorem thm_II_II_q147_a3 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    estLexVera M.lexEcclesiasticaIeiunii ∧
    M.derivatioIeiuniiEcclesiae = .determinatio ∧
    M.q147_a3_ieiuniumInCommuniCaditSubLegeNaturali ∧
    M.q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae ∧
    M.q147_a3_praelatiEcclesiasticiStatuuntAdBonumCommuneSpirituale ∧
    M.q147_a3_transgressioExContemptuVelFrustrationeFinisMortalis ∧
    ¬ M.q147_a3_omnisNonIeiunansPeccatMortaliter ∧
    M.ordoModalis.conveniens M.q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    disputatio_q147_a3 M := by
  rcases hB with ⟨hIP, _, hQ147, _⟩
  rcases hQ147 with ⟨_, _, hC3, _⟩
  rcases hC3 with ⟨hLex, hDet, h1, h2, h3, h4, hNot, hConv, hNAbs, hDisp⟩
  have hBridge := M.ip.bridge_ip_1462_praeceptum_et_dispensatio hIP.2.1
  exact ⟨hLex, hDet, h1, h2, h3, h4, hNot, hConv, hNAbs, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q147.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Lex", "Determinatio", "Ratio"]
@english_summary "General fasting precepts look to what holds for the most part (ut in pluribus): evident bodily impediments (growing children, necessary laborers, piecemeal beggars) lawfully excuse without recourse, whereas doubtful cases require superior dispensation (IP-1462). Explicitly encodes the non-bijective Disputatio (4 OBJ, 1 SC, 5 RES; RES_5->SC_1 QUALIFIED_SED_CONTRA)."
-/
theorem thm_II_II_q147_a4 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q147_a4_statutaCommuniaAttenduntQuodInPluribusAccidit ∧
    M.q147_a4_impedimentumEvidensLicitePraeteritStatutum ∧
    M.q147_a4_impedimentumDubiumRequiritRecursumAdSuperiorem ∧
    M.q147_a4_excusanturPueriOperariiNecessitatiEtMendicantesFrustatim ∧
    ¬ M.q147_a4_nullusExcusaturAbIeiunioEcclesiae ∧
    M.estArticulusNonBijectivus id_II_II_q147_a4 ∧
    M.numObiectiones id_II_II_q147_a4 < M.numResponsiones id_II_II_q147_a4 ∧
    M.resolvitSedContra id_II_II_q147_a4 5 1 .qualifiedSedContra ∧
    disputatio_q147_a4 M := by
  rcases hB with ⟨_, _, hQ147, _⟩
  rcases hQ147 with ⟨_, _, _, hC4, _⟩
  rcases hC4 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  have hNB := hDisp.1
  have hLt : M.numObiectiones id_II_II_q147_a4 < M.numResponsiones id_II_II_q147_a4 := by
    have hO := hDisp.2.1
    have hR := hDisp.2.2.2.1
    omega
  have hSC := hDisp.2.2.2.2.2.2.2.2
  exact ⟨h1, h2, h3, h4, hNot, hNB, hLt, hSC, hDisp⟩

/--
@provenance st_id="II-II.q147.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Conveniens", "Determinatio"]
@english_summary "Church fast seasons are fittingly appointed prior to Easter, major feasts, and Ember-day ordinations for cleansing sin and lifting the mind, while excluding Paschal joy and Sundays (IP-1462)."
-/
theorem thm_II_II_q147_a5 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q147_a5_temporaIeiuniiConvenienterDeterminantur ∧
    M.q147_a5_quadragesimaEtVigiliaeAntePaschaEtFesta ∧
    M.q147_a5_quattuorTemporaPraeparantAdSacrosOrdines ∧
    M.q147_a5_nonIndiciturInTemporePaschaliVelDominicis ∧
    ¬ M.q147_a5_ieiuniumExultationisCaditSubPraecepto ∧
    disputatio_q147_a5 M := by
  rcases hB with ⟨_, _, hQ147, _⟩
  rcases hQ147 with ⟨_, _, _, _, hC5, _⟩
  rcases hC5 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q147.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Natura", "Determinatio"]
@english_summary "Eating one meal daily is fittingly appointed to bridle concupiscence while preserving nature; non-fraudulent drinking and medicinal digestives do not break the Church fast, unlike the natural Eucharistic fast broken by any drink (IP-1462)."
-/
theorem thm_II_II_q147_a6 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q147_a6_unicaComestioInDieStatuitur ∧
    M.q147_a6_bridlatConcupiscentiamSalvataNatura ∧
    M.q147_a6_potusEtElectuariaMedicinaliaNonSolvuntIeiuniumEcclesiae ∧
    M.q147_a6_potusAquaeSolvitIeiuniumNaturaeAdEucharistiam ∧
    M.q147_a6_speciesIeiuniiNaturae ≠ M.q147_a6_speciesIeiuniiEcclesiae ∧
    ¬ M.q147_a6_potusEtElectuariaSolvuntIeiuniumEcclesiaePerSe ∧
    disputatio_q147_a6 M := by
  rcases hB with ⟨_, _, hQ147, _⟩
  rcases hQ147 with ⟨_, _, _, _, _, hC6, _⟩
  rcases hC6 with ⟨h1, h2, h3, h4, hSN, hSE, hNot, hDisp⟩
  have hNe : M.q147_a6_speciesIeiuniiNaturae ≠ M.q147_a6_speciesIeiuniiEcclesiae := by
    rw [hSN, hSE]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hNe, hNot, hDisp⟩

/--
@provenance st_id="II-II.q147.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Conveniens", "Natura"]
@english_summary "The ninth hour is suitably fixed for the faster's meal, adding moderate penitential affliction beyond common custom without severe burden and conforming to Christ's Passion, subject to rough estimation and dispensation (core moral/theological thesis invariant under PhysicalCosmology)."
-/
theorem thm_II_II_q147_a7 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q147_a7_horaNonaConvenienterTaxatur ∧
    M.q147_a7_additAfflictionemModeratamSupraConsuetudinem ∧
    M.q147_a7_conformitasPassioniChristiHoraNona ∧
    M.q147_a7_sufficitGrossaAestimatioEtDispensaturPropterInfirmitatem ∧
    ¬ M.q147_a7_ieiuniumNovaeLegisUsqueAdVesperamNecessario ∧
    disputatio_q147_a7 M := by
  rcases hB with ⟨_, _, hQ147, _⟩
  rcases hQ147 with ⟨_, _, _, _, _, _, hC7, _⟩
  rcases hC7 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q147.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Abstinentia", "Determinatio"]
@english_summary "The Church fittingly forbids flesh meat (and universally in Lent eggs and milk foods) as affording greater palate-pleasure and incitement to lust, rather than forbidding fish or moderate wine (IP-1462)."
-/
theorem thm_II_II_q147_a8 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q147_a8_interdicunturCarnesOvaEtLacticinia ∧
    M.q147_a8_maximeDelectantEtAdVenereaProvocant ∧
    M.q147_a8_prohibitioCarniumPrincipaliorQuamOvorumEtLacticiniorum ∧
    M.q147_a8_nonInterdicunturPiscesVelVinumModicum ∧
    ¬ M.q147_a8_piscesSimiliterInterdicunturInIeiunio ∧
    disputatio_q147_a8 M := by
  rcases hB with ⟨_, _, hQ147, _⟩
  rcases hQ147 with ⟨_, _, _, _, _, _, _, hC8⟩
  rcases hC8 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/-! ### Quaestio 148: De Gula (6 Articles, incl. Non-Bijective `II-II.q148.a2`) -/

/--
@provenance st_id="II-II.q148.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "Vitium", "Ratio"]
@english_summary "Gluttony is a sin consisting in an inordinate sensitive desire for eating and drinking contrary to reason—not in the substance of food itself nor in natural hunger and thirst of the vegetal soul (IP-1463)."
-/
theorem thm_II_II_q148_a1 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q148_a1_gulaEstPeccatum ∧
    M.q148_a1_inordinataConcupiscentiaEdendiEtBibendiContraRationem ∧
    M.q148_a1_inAppetituSensitivoNonVegetabili ∧
    M.q148_a1_cibusSecundumSubstantiamNonCoinquinat ∧
    ¬ M.q148_a1_esuriesEtSitisInVegetabiliSuntPeccata ∧
    disputatio_q148_a1 M := by
  rcases hB with ⟨_, _, _, hQ148, _⟩
  rcases hQ148 with ⟨hC1, _⟩
  rcases hC1 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q148.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "PeccatumMortale", "PeccatumVeniale", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Gluttony is a mortal sin only when inordinate concupiscence turns man away from the ultimate end in contempt of God's law, and a venial sin when affecting only means toward the end (IP-1463). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 4 RES; RES_4->SC_1 QUALIFIED_SED_CONTRA)."
-/
theorem thm_II_II_q148_a2 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q148_a2_gulaExAversioneAFineUltimoEstMortalis ∧
    M.q148_a2_gulaCircaEaQuaeSuntAdFinemEstVenialis ∧
    M.q148_a2_mortalisPerReductionemContrariaturDilectioniDeiEtSabbato ∧
    ¬ M.q148_a2_omnisGulaEstPeccatumMortale ∧
    ¬ M.qualGula.simpliciter ratio_GulaCircaEaQuaeSuntAdFinem ∧
    M.qualGula.secundumQuid .perAccidens ratio_GulaExAversioneAFineUltimo ∧
    M.estArticulusNonBijectivus id_II_II_q148_a2 ∧
    M.numObiectiones id_II_II_q148_a2 < M.numResponsiones id_II_II_q148_a2 ∧
    M.resolvitSedContra id_II_II_q148_a2 4 1 .qualifiedSedContra ∧
    disputatio_q148_a2 M := by
  rcases hB with ⟨_, _, _, hQ148, _⟩
  rcases hQ148 with ⟨_, hC2, _⟩
  rcases hC2 with ⟨h1, h2, h3, hNot, hNS, hSec, hDisp⟩
  have hNB := hDisp.1
  have hLt : M.numObiectiones id_II_II_q148_a2 < M.numResponsiones id_II_II_q148_a2 := by
    have hO := hDisp.2.1
    have hR := hDisp.2.2.2.1
    omega
  have hSC := hDisp.2.2.2.2.2.2.2
  exact ⟨h1, h2, h3, hNot, hNS, hSec, hNB, hLt, hSC, hDisp⟩

/--
@provenance st_id="II-II.q148.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "PerSe", "PerAccidens", "Vitium"]
@english_summary "Gluttony is not the greatest sin: sins about divine things are greatest by matter, gluttony is diminished by food's necessity and difficulty of measure, and it occasions other sins only per accidens (IP-1463)."
-/
theorem thm_II_II_q148_a3 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q148_a3_gulaNonEstMaximumPeccatorum ∧
    M.q148_a3_peccataCircaResDivinasSuntMaxima ∧
    M.q148_a3_alleviaturExPartePeccantisPropterNecessitatemEtDifficultatem ∧
    M.q148_a3_gravisTantumPerOccasionemEtEffectumConsequentem ∧
    ¬ M.q148_a3_gulaEstCausaPerSeOmniumPeccatorum ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q148_a3 M := by
  rcases hB with ⟨hIP, _, _, hQ148, _⟩
  rcases hQ148 with ⟨_, _, hC3, _⟩
  rcases hC3 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1463_gula_et_capitalitas hIP.2.2.1
  exact ⟨h1, h2, h3, h4, hNot, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q148.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "Vitium", "Accidens"]
@english_summary "Gregory's five species of gluttony—laute (substance), studiose (quality), nimis (quantity), praepropere (time), and ardenter (manner)—are fittingly distinguished by distinct moral motives (IP-1463)."
-/
theorem thm_II_II_q148_a4 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q148_a4_quinqueSpeciesGulaeConvenienterDistinguuntur ∧
    M.q148_a4_distinctioCircaCibumEtCircaSumptionemCibi ∧
    M.q148_a4_diversaMotivaDiversificantSpeciemMoralem ∧
    M.q148_a4_speciesPraepropere ≠ M.q148_a4_speciesLaute ∧
    M.q148_a4_speciesNimis ≠ M.q148_a4_speciesArdenter ∧
    M.q148_a4_speciesStudiose = .studiose ∧
    ¬ M.q148_a4_circumstantiaLociFacitAliamSpeciemGulae ∧
    disputatio_q148_a4 M := by
  rcases hB with ⟨_, _, _, hQ148, _⟩
  rcases hQ148 with ⟨_, _, _, hC4, _⟩
  rcases hC4 with ⟨h1, h2, h3, hP, hL, hN, hA, hS, hNot, hDisp⟩
  have hNe1 : M.q148_a4_speciesPraepropere ≠ M.q148_a4_speciesLaute := by
    rw [hP, hL]; intro h; cases h
  have hNe2 : M.q148_a4_speciesNimis ≠ M.q148_a4_speciesArdenter := by
    rw [hN, hA]; intro h; cases h
  exact ⟨h1, h2, h3, hNe1, hNe2, hS, hNot, hDisp⟩

/--
@provenance st_id="II-II.q148.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "Vitium", "IdemRe", "DifferensRatione"]
@english_summary "Gluttony is a capital vice because touch-pleasure shares happiness's condition of delight and acts as a most desirable final cause inciting other sins (conversio), conceptually distinct from gravity by aversio (IP-1463)."
-/
theorem thm_II_II_q148_a5 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q148_a5_gulaEstVitiumCapitale ∧
    M.q148_a5_habetFinemMaximeAppetibilemExDelectationeTactus ∧
    M.q148_a5_capitalitasExConversioneGravitasExAversione ∧
    M.q148_a5_duoCapitaliaCircaDelectabileUnumCircaUtile ∧
    M.distGulaAversioConversio.idemRe ratio_VitiumGulae ratio_VitiumGulae ∧
    M.distGulaAversioConversio.differensRatione ratio_AversioGravitatis ratio_ConversioCapitalis ∧
    ¬ M.q148_a5_vitiumCapitaleSemperEstGravissimumPeccatum ∧
    disputatio_q148_a5 M := by
  rcases hB with ⟨_, _, _, hQ148, _⟩
  rcases hQ148 with ⟨_, _, _, _, hC5, _⟩
  rcases hC5 with ⟨h1, h2, h3, h4, hIdem, hDiff, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hIdem, hDiff, hNot, hDisp⟩

/--
@provenance st_id="II-II.q148.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "Vitium", "Ratio"]
@english_summary "The daughters of gluttony are fittingly assigned on the part of the soul (dullness of understanding, unseemly joy, loquaciousness, scurrility) and on the part of the body (uncleanness), while medicinal vomiting is not a sin (IP-1463)."
-/
theorem thm_II_II_q148_a6 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q148_a6_filiaeGulaeConvenienterAssignantur ∧
    M.q148_a6_exParteAnimaeHebetudoIneptaLaetitiaMultiloquiumScurrilitas ∧
    M.q148_a6_exParteCorporisImmunditia ∧
    M.q148_a6_filiaRationis ≠ M.q148_a6_filiaAppetitus ∧
    M.q148_a6_filiaVerbi ≠ M.q148_a6_filiaActus ∧
    M.q148_a6_filiaCorporis = .immunditia ∧
    ¬ M.q148_a6_vomitusExConsilioMedicinaeEstPeccatum ∧
    disputatio_q148_a6 M := by
  rcases hB with ⟨_, _, _, hQ148, _⟩
  rcases hQ148 with ⟨_, _, _, _, _, hC6⟩
  rcases hC6 with ⟨h1, h2, h3, hR, hAp, hV, hAc, hCo, hNot, hDisp⟩
  have hNe1 : M.q148_a6_filiaRationis ≠ M.q148_a6_filiaAppetitus := by
    rw [hR, hAp]; intro h; cases h
  have hNe2 : M.q148_a6_filiaVerbi ≠ M.q148_a6_filiaActus := by
    rw [hV, hAc]; intro h; cases h
  exact ⟨h1, h2, h3, hNe1, hNe2, hCo, hNot, hDisp⟩

/-! ### Quaestio 149: De Sobrietate (4 Articles, incl. Non-Bijective `II-II.q149.a4`) -/

/--
@provenance st_id="II-II.q149.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sobrietas", "Virtus", "Ratio"]
@english_summary "Named from observing the measure (bria), sobriety claims intoxicating drink as its proper matter because slight excess in volatile intoxicants harms reason even more than excessive food (IP-1464)."
-/
theorem thm_II_II_q149_a1 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q149_a1_potusInebriansEstPropriaMateriaSobrietatis ∧
    M.q149_a1_denominatioABriaIdEstMensura ∧
    M.q149_a1_modicusExcessusMaximeImpeditRationem ∧
    M.q149_a1_communiterDiciPotestDeOmnibus ∧
    ¬ M.q149_a1_quilibetPotusIndifferenterEstPropriaMateria ∧
    disputatio_q149_a1 M := by
  rcases hB with ⟨_, _, _, _, hQ149, _⟩
  rcases hQ149 with ⟨hC1, _⟩
  rcases hC1 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q149.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sobrietas", "Abstinentia", "Virtus", "IdemRe", "DifferensRatione", "PerAccidens"]
@english_summary "Sobriety is a special virtue distinct in ratio from general abstinence because intoxicating drink hinders the use of reason in a special way by disturbing the brain with its fumes, whereas differences among drinks are per accidens (IP-1464)."
-/
theorem thm_II_II_q149_a2 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q149_a2_sobrietasEstSpecialisVirtus ∧
    M.q149_a2_specialeImpedimentumRationisPerFumositatem ∧
    M.q149_a2_diversitasPotuumInebriantiumPerAccidensSeHabet ∧
    M.distAbstinentiaSobrietas.idemRe ratio_ImpedimentumRationis ratio_ImpedimentumRationis ∧
    M.distAbstinentiaSobrietas.differensRatione ratio_AbstinentiaCibiEtPotus ratio_SobrietasContraPotumInebriantem ∧
    ¬ M.q149_a2_singulaeSpeciesPotusHabentSingulasVirtutes ∧
    disputatio_q149_a2 M := by
  rcases hB with ⟨_, _, _, _, hQ149, _⟩
  rcases hQ149 with ⟨_, hC2, _⟩
  rcases hC2 with ⟨h1, h2, h3, hIdem, hDiff, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hIdem, hDiff, hNot, hDisp⟩

/--
@provenance st_id="II-II.q149.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sobrietas", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "No meat or drink is unlawful secundum se; drinking wine is lawful in itself and becomes unlawful only per accidens through the drinker's condition or vow, immoderate measure, or scandal to others (IP-1464)."
-/
theorem thm_II_II_q149_a3 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q149_a3_ususViniSecundumSeEstLicitus ∧
    M.q149_a3_illicitusPerAccidensExConditioneModoVelScandalo ∧
    M.q149_a3_abstinentiaTotalisProPerfectioneNonProSaluteCommuni ∧
    ¬ M.q149_a3_ususViniSecundumSeEstIllicitus ∧
    ¬ M.qualUsusVini.simpliciter ratio_UsusViniSecundumSe ∧
    M.qualUsusVini.secundumQuid .perAccidens ratio_UsusViniIllicitusExCircumstantia ∧
    disputatio_q149_a3 M := by
  rcases hB with ⟨_, _, _, _, hQ149, _⟩
  rcases hQ149 with ⟨_, _, hC3, _⟩
  rcases hC3 with ⟨h1, h2, h3, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hNS, hSec, hDisp⟩

/--
@provenance st_id="II-II.q149.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sobrietas", "Virtus", "Ratio"]
@english_summary "Sobriety is requisite for two reasons: proneness to concupiscence (youth and women) and necessity for proper rational, sacred, or governing operations (elders, bishops, kings) (IP-1464). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1..OBJ_3)."
-/
theorem thm_II_II_q149_a4 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q149_a4_duplexRatioNecessitatisSobrietatis ∧
    M.q149_a4_maximeRequiraturInIuvenibusEtMulieribusPropterPronitatem ∧
    M.q149_a4_specialiterIndiciturSenibusEpiscopisEtRegibusPropterOperationem ∧
    M.q149_a4_ratioPronitatis ≠ M.q149_a4_ratioOperationis ∧
    ¬ M.q149_a4_solaPronitasDeterminatNecessitatemSobrietatis ∧
    M.estArticulusNonBijectivus id_II_II_q149_a4 ∧
    M.numResponsiones id_II_II_q149_a4 < M.numObiectiones id_II_II_q149_a4 ∧
    M.directeResponsus id_II_II_q149_a4 1 ∧
    M.directeResponsus id_II_II_q149_a4 2 ∧
    M.directeResponsus id_II_II_q149_a4 3 ∧
    disputatio_q149_a4 M := by
  rcases hB with ⟨_, _, _, _, hQ149, _⟩
  rcases hQ149 with ⟨_, _, _, hC4⟩
  rcases hC4 with ⟨h1, h2, h3, hRP, hRO, hNot, hDisp⟩
  have hNe : M.q149_a4_ratioPronitatis ≠ M.q149_a4_ratioOperationis := by
    rw [hRP, hRO]; intro h; cases h
  have hNB := hDisp.1
  have hLt : M.numResponsiones id_II_II_q149_a4 < M.numObiectiones id_II_II_q149_a4 := by
    have hO := hDisp.2.1
    have hR := hDisp.2.2.2.1
    omega
  have hD1 := hDisp.2.2.2.2.1
  have hD2 := hDisp.2.2.2.2.2.1
  have hD3 := hDisp.2.2.2.2.2.2
  exact ⟨h1, h2, h3, hNe, hNot, hNB, hLt, hD1, hD2, hD3, hDisp⟩

/-! ### Quaestio 150: De Ebrietate (4 Articles) -/

/--
@provenance st_id="II-II.q150.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ebrietas", "Gula", "Voluntarium", "GenusActus", "Simpliciter", "SecundumQuid"]
@english_summary "Drunkenness signifies either the resulting penal loss of reason (not a sin in itself) or the act of drinking—inculpable if ignorant of the wine's strength without negligence, sinful under gluttony when driven by inordinate concupiscence (IP-1465)."
-/
theorem thm_II_II_q150_a1 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.genusActusEbrietatisCulposae = .actusHumanus ∧
    M.q150_a1_defectusPoenalisNonNominatCulpam ∧
    M.q150_a1_sineCulpaExIgnorantiaFortitudinisViniAbsqueNegligentia ∧
    M.q150_a1_actusExInordinataConcupiscentiaEtUsuViniEstPeccatum ∧
    M.q150_a1_contineturSubGulaUtSpeciesSubGenere ∧
    ¬ M.q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe ∧
    ¬ M.qualEbrietas.simpliciter ratio_DefectusEbrietatisInvoluntarius ∧
    M.qualEbrietas.secundumQuid .actusHumanus ratio_ActusImmoderatusInCausaVoluntarius ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q150_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, hQ150⟩
  rcases hQ150 with ⟨hC1, _⟩
  rcases hC1 with ⟨hGen, h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1465_ebrietas_et_imputatio hIP.2.2.2.2
  exact ⟨hGen, h1, h2, h3, h4, hNot, hNS, hSec, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q150.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ebrietas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "Ratio"]
@english_summary "Drunkenness properly speaking is a mortal sin when one knowingly and willingly chooses intoxication over abstaining, thereby depriving oneself of reason's use; perceiving excess without foreseeing intoxication is venial, while assiduity manifests culpable knowledge (IP-1465)."
-/
theorem thm_II_II_q150_a2 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q150_a2_sciensEtVolensPrivatioUsuRationisEstMortale ∧
    M.q150_a2_percipiensImmoderantiamNonAestimansInebriareVeniale ∧
    M.q150_a2_assiduitasOstenditScientiamEtVoluntatem ∧
    M.q150_a2_gradusMortalis ≠ M.q150_a2_gradusVenialis ∧
    ¬ M.q150_a2_omnisEbrietasEtiamIgnoransEstMortalis ∧
    disputatio_q150_a2 M := by
  rcases hB with ⟨_, _, _, _, _, hQ150⟩
  rcases hQ150 with ⟨_, hC2, _⟩
  rcases hC2 with ⟨h1, h2, h3, hGM, hGV, hNot, hDisp⟩
  have hNe : M.q150_a2_gradusMortalis ≠ M.q150_a2_gradusVenialis := by
    rw [hGM, hGV]; intro h; cases h
  exact ⟨h1, h2, h3, hNe, hNot, hDisp⟩

/--
@provenance st_id="II-II.q150.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ebrietas", "Ratio", "Vitium"]
@english_summary "Drunkenness is not the gravest of sins: sins directly against God deprive a divine good greater than human reason, and things directly contrary to reason have more evil than taking away reason's use for an hour (IP-1465)."
-/
theorem thm_II_II_q150_a3 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q150_a3_ebrietasNonEstGravissimumPeccatorum ∧
    M.q150_a3_peccataDirecteContraDeumSuntGraviora ∧
    M.q150_a3_contrariumRationiGraviusQuamAblatioUsusRationisAdHoram ∧
    ¬ M.q150_a3_ebrietasEstGraviorPeccatisContraDeum ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    disputatio_q150_a3 M := by
  rcases hB with ⟨hIP, _, _, _, _, hQ150⟩
  rcases hQ150 with ⟨_, _, hC3, _⟩
  rcases hC3 with ⟨h1, h2, h3, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1465_ebrietas_et_imputatio hIP.2.2.2.2
  exact ⟨h1, h2, h3, hNot, hBridge.2.1, hDisp⟩

/--
@provenance st_id="II-II.q150.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ebrietas", "Voluntarium", "Ratio"]
@english_summary "On the part of the resulting defect, drunkenness causes involuntariness through ignorance: if the antecedent drinking was inculpable, subsequent sin is totally excused; if culpable, subsequent sin is voluntary in its cause—diminished, not excused (IP-1465)."
-/
theorem thm_II_II_q150_a4 (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q150_a4_exParteDefectusCausatInvoluntariumPerIgnorantiam ∧
    M.q150_a4_siPraecedensSineCulpaPeccatumSequensTotaliterExcusatur ∧
    M.q150_a4_siPraecedensCulpabilisSequensDiminuiturSedNonTotaliterExcusatur ∧
    M.q150_a4_voluntariumInCausaImputatSequens ∧
    ¬ M.q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato ∧
    disputatio_q150_a4 M := by
  rcases hB with ⟨_, _, _, _, _, hQ150⟩
  rcases hQ150 with ⟨_, _, _, hC4⟩
  rcases hC4 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/-! ### Non-Bijective Disputatio Landmarks, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q147.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Gula", "Sobrietas"]
@english_summary "Certifies all three non-bijective Disputatio structures in qq. 146-150: II-II.q147.a4 (5 RES > 4 OBJ, RES_5->SC_1 QUALIFIED_SED_CONTRA), II-II.q148.a2 (4 RES > 3 OBJ, RES_4->SC_1 QUALIFIED_SED_CONTRA), and II-II.q149.a4 (0 RES < 3 OBJ, DirectResp OBJ_1..OBJ_3)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q147_a4 ∧
    M.estArticulusNonBijectivus id_II_II_q148_a2 ∧
    M.estArticulusNonBijectivus id_II_II_q149_a4 ∧
    M.resolvitSedContra id_II_II_q147_a4 5 1 .qualifiedSedContra ∧
    M.resolvitSedContra id_II_II_q148_a2 4 1 .qualifiedSedContra ∧
    M.directeResponsus id_II_II_q149_a4 1 ∧
    M.directeResponsus id_II_II_q149_a4 2 ∧
    M.directeResponsus id_II_II_q149_a4 3 ∧
    M.numResponsiones id_II_II_q149_a4 < M.numObiectiones id_II_II_q149_a4 := by
  rcases thm_II_II_q147_a4 M hB with ⟨_, _, _, _, _, hNB1, _, hSC1, _⟩
  rcases thm_II_II_q148_a2 M hB with ⟨_, _, _, _, _, _, hNB2, _, hSC2, _⟩
  rcases thm_II_II_q149_a4 M hB with ⟨_, _, _, _, _, hNB3, hLt, hD1, hD2, hD3, _⟩
  exact ⟨hNB1, hNB2, hNB3, hSC1, hSC2, hD1, hD2, hD3, hLt⟩

/--
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas"]
@english_summary "Demonstrates that key doctrinal mutations across qq. 146-150 (bare food retrenchment as virtue, universal mortal sin for non-fasting, unmitigated mortal gluttony, per se unlawfulness of wine, culpable drunkenness totally excusing subsequent sin) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q146_Q150_DeTemperantiaState) :
    (M.q146_a1_subtractioCibiAbsoluteEstVirtus → ¬ RespondeoBody M) ∧
    (M.q147_a3_omnisNonIeiunansPeccatMortaliter → ¬ RespondeoBody M) ∧
    (M.q147_a4_nullusExcusaturAbIeiunioEcclesiae → ¬ RespondeoBody M) ∧
    (M.q148_a2_omnisGulaEstPeccatumMortale → ¬ RespondeoBody M) ∧
    (M.q149_a3_ususViniSecundumSeEstIllicitus → ¬ RespondeoBody M) ∧
    (M.q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q146_a1 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q147_a3 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q147_a4 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q148_a2 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q149_a3 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q150_a4 M hB).2.2.2.2.1 h

/--
@provenance st_id="II-II.q147.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas", "Natura"]
@english_summary "Physics-invariance witness (IP-PHYS-1461) genuinely exercising PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia across AristotelianPtolemaicCosmology and ModernDetachedCosmology while proving RespondeoBody M and core moral/legal theorems across qq. 146-150 remain invariant."
-/
theorem respondeoBody_physics_invariant
    (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M) :
    (∀ [C : PhysicalCosmology],
      @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia C →
      RespondeoBody M ∧
      M.q146_a2_abstinentiaEstVirtusSpecialis ∧
      M.q147_a7_horaNonaConvenienterTaxatur ∧
      M.q148_a1_gulaEstPeccatum ∧
      M.q149_a3_ususViniSecundumSeEstLicitus ∧
      M.q150_a2_sciensEtVolensPrivatioUsuRationisEstMortale) ∧
    (@PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        AristotelianPtolemaicCosmology historicalPhysIP ∧
      RespondeoBody M) ∧
    (¬ @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        ModernDetachedCosmology detachedPhysIP ∧
      RespondeoBody M) := by
  have h146 := (thm_II_II_q146_a2 M hB).1
  have h147 := (thm_II_II_q147_a7 M hB).1
  have h148 := (thm_II_II_q148_a1 M hB).1
  have h149 := (thm_II_II_q149_a3 M hB).1
  have h150 := (thm_II_II_q150_a2 M hB).1
  exact ⟨fun [_] _ => ⟨hB, h146, h147, h148, h149, h150⟩,
    ⟨ip_phys_1461_cosmology_sensitive.1, hB⟩,
    ⟨ip_phys_1461_cosmology_sensitive.2, hB⟩⟩

/--
@provenance st_id="II-II.q147.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MotusOrbiumCaelestium", "ElementumQuattuor", "Natura"]
@english_summary "Companion cosmology-sensitivity theorem directly exercising IP-PHYS-1461's ip_phys_1461_iff_cosmology across AristotelianPtolemaicCosmology vs. ModernDetachedCosmology while confirming RespondeoBody M is invariant across the cosmology swap."
-/
theorem ip_phys_1461_cosmology_sensitivity_and_body_invariance
    (M : II_II_Q146_Q150_DeTemperantiaState) (hB : RespondeoBody M)
    (hHist : @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia AristotelianPtolemaicCosmology)
    (hMod : @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia ModernDetachedCosmology) :
    @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        AristotelianPtolemaicCosmology hHist ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        ModernDetachedCosmology hMod ∧
    (@PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        AristotelianPtolemaicCosmology hHist ≠
      @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        ModernDetachedCosmology hMod) ∧
    RespondeoBody M := by
  have hHistTrue :
      @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        AristotelianPtolemaicCosmology hHist :=
    (@PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_iff_cosmology
      AristotelianPtolemaicCosmology hHist).mpr ⟨trivial, trivial⟩
  have hModFalse :
      ¬ @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
        ModernDetachedCosmology hMod := by
    intro h
    exact ((@PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_iff_cosmology
      ModernDetachedCosmology hMod).mp h).1
  refine ⟨hHistTrue, hModFalse, ?_, hB⟩
  intro hEq
  rw [hEq] at hHistTrue
  exact hModFalse hHistTrue

end FormalSumma.Adjudicated.II_II_Q146_Q150_DeTemperantia
