import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia

/-!
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "Accidens", "PerSe", "PerAccidens", "SecundumSe", "PeccatumMortale", "Determinatio"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 59-63 (De Iustitia: Injustice, Judgment, Parts of Justice, Restitution, and Respect of Persons), reconciling BlindA and BlindB across all 26 articles, integrating explicit ImplicitPremises (IP-0591..IP-0595) and PhysicalCosmology invariance (IP-PHYS-0591), and explicitly encoding all 6 non-bijective Disputatio structures (q59.a1, q60.a5, q61.a3, q62.a3, q62.a4, q63.a3)."
-/

namespace FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Species of justice distinguished across `ST II-II, qq. 58-63`. -/
inductive SpeciesIustitiae where
  | iustitiaLegalis
  | iustitiaCommutativa
  | iustitiaDistributiva
  deriving DecidableEq, Repr

/-- Twofold division of injustice (`ST II-II, q. 59, a. 1`). -/
inductive ModusIniustitiae where
  | vitiumSpeciale
  | vitiumGenerale
  deriving DecidableEq, Repr

/-- Proportionality mode defining the real mean (`mediumRei`) of particular justice (`ST II-II, q. 61, a. 2`). -/
inductive ModusProportionalitatis where
  | arithmetica
  | geometrica
  deriving DecidableEq, Repr

/-- Moral and jurisdictional status of a judicial act (`ST II-II, q. 60, aa. 2-3, 6`). -/
inductive StatusIudicii where
  | iudiciumRectum
  | iudiciumTemerarium
  | iudiciumUsurpatum
  | iudiciumIniquum
  deriving DecidableEq, Repr

/-- Measure of restitution separating exact commutative return from judicial multiplication (`ST II-II, q. 62, aa. 3-4`). -/
inductive ModusRestitutionis where
  | restitutioSimplex
  | restitutioMultiplicataPoenalis
  | compensatioAequivalens
  deriving DecidableEq, Repr

/-- Nine modes of cooperation in unjust taking or damage (`ST II-II, q. 62, a. 7`). -/
inductive ModusCooperationisRestitutio where
  | iussio
  | consilium
  | consensus
  | palpo
  | receptatio
  | participatio
  | mutus
  | nonObstans
  | nonManifestans
  deriving DecidableEq, Repr

/-- Conditions excusing immediate restitution (`ST II-II, q. 62, a. 8`). -/
inductive CondicioExcusansStatim where
  | impossibilitasPhysica
  | ignorantiaDomini
  | consensuDominiDilatio
  | periculumGrave
  deriving DecidableEq, Repr

/-- Category of good distributed or rendered in respect of persons (`ST II-II, q. 63`). -/
inductive SpeciesBoniDistributi where
  | bonumTemporale
  | bonumSpirituale
  | honor
  | sententiaIudicialis
  deriving DecidableEq, Repr

/-- Ground upon which a person is assigned a good in distribution, honor, or judgment (`ST II-II, q. 63`). -/
inductive CausaDignitatis where
  | meritumCausae
  | idoneitasSpiritualis
  | virtusEtOfficium
  | condicioIrrelevans
  deriving DecidableEq, Repr

/-- Scholastic respects (*respectus*) governing `simpliciter` vs. `secundum quid` distinctions across `qq. 59-63`. -/
inductive RespectusQualificatio where
  | exHabitu
  | exActuTantum
  | exIgnorantiaVelPassione
  | perAccidens
  | exParvitateMateriae
  | exImperfectioneActus
  | quoadEffectumExterius
  | inCasuNecessitatisExtremae
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q59_a1 : ArticulusId := ⟨"II-II.q59.a1"⟩
def id_II_II_q59_a2 : ArticulusId := ⟨"II-II.q59.a2"⟩
def id_II_II_q59_a3 : ArticulusId := ⟨"II-II.q59.a3"⟩
def id_II_II_q59_a4 : ArticulusId := ⟨"II-II.q59.a4"⟩
def id_II_II_q60_a1 : ArticulusId := ⟨"II-II.q60.a1"⟩
def id_II_II_q60_a2 : ArticulusId := ⟨"II-II.q60.a2"⟩
def id_II_II_q60_a3 : ArticulusId := ⟨"II-II.q60.a3"⟩
def id_II_II_q60_a4 : ArticulusId := ⟨"II-II.q60.a4"⟩
def id_II_II_q60_a5 : ArticulusId := ⟨"II-II.q60.a5"⟩
def id_II_II_q60_a6 : ArticulusId := ⟨"II-II.q60.a6"⟩
def id_II_II_q61_a1 : ArticulusId := ⟨"II-II.q61.a1"⟩
def id_II_II_q61_a2 : ArticulusId := ⟨"II-II.q61.a2"⟩
def id_II_II_q61_a3 : ArticulusId := ⟨"II-II.q61.a3"⟩
def id_II_II_q61_a4 : ArticulusId := ⟨"II-II.q61.a4"⟩
def id_II_II_q62_a1 : ArticulusId := ⟨"II-II.q62.a1"⟩
def id_II_II_q62_a2 : ArticulusId := ⟨"II-II.q62.a2"⟩
def id_II_II_q62_a3 : ArticulusId := ⟨"II-II.q62.a3"⟩
def id_II_II_q62_a4 : ArticulusId := ⟨"II-II.q62.a4"⟩
def id_II_II_q62_a5 : ArticulusId := ⟨"II-II.q62.a5"⟩
def id_II_II_q62_a6 : ArticulusId := ⟨"II-II.q62.a6"⟩
def id_II_II_q62_a7 : ArticulusId := ⟨"II-II.q62.a7"⟩
def id_II_II_q62_a8 : ArticulusId := ⟨"II-II.q62.a8"⟩
def id_II_II_q63_a1 : ArticulusId := ⟨"II-II.q63.a1"⟩
def id_II_II_q63_a2 : ArticulusId := ⟨"II-II.q63.a2"⟩
def id_II_II_q63_a3 : ArticulusId := ⟨"II-II.q63.a3"⟩
def id_II_II_q63_a4 : ArticulusId := ⟨"II-II.q63.a4"⟩

def ratioLegalis      : Ratio := ⟨"iniustitia legalis (illegalitas)"⟩
def ratioParticularis : Ratio := ⟨"iniustitia particularis"⟩

/-! ### Canonical Domain State (`II_II_Q59_Q63_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "PeccatumMortale", "Determinatio"]
@english_summary "Open, clean record state for ST II-II qq. 59-63 unifying explicit ImplicitPremises (IP-0591..IP-0595), Kernel structures, atomic doctrinal Prop fields for all 26 articles (so a Verifier can instantiate over Omega_0 and flip individual fields for counterfeit-satisfiable mutants), and the many-to-many Disputatio resolution graph."
-/
structure II_II_Q59_Q63_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0591..IP-0595; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia.ImplicitPremisesII_II_Q59_Q63_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                : OrdoModalis
  lexHumana                  : Lex Ratio
  distRatioIniustitiae       : DistinctioReEtRatione Ratio
  relatioIurisLegis          : RelatioIurisEtLegis Ratio Ratio
  derivatioLegisHumanae      : DerivatioLegis
  genusActusIudicii          : GenusActus
  genusActusIniustitiae      : GenusActus
  causalitasExHabitu         : CausalitasModus
  causalitasSineHabitu       : CausalitasModus
  mediumCommutativae         : MediumVirtutis
  mediumDistributivae        : MediumVirtutis
  proportionalitasComm       : ModusProportionalitatis
  proportionalitasDist       : ModusProportionalitatis
  qualIniusteAgere           : QualifiedPred Ratio RespectusQualificatio
  qualPatiVolens             : QualifiedPred Ratio RespectusQualificatio
  qualIniustitiaMortale      : QualifiedPred Ratio RespectusQualificatio
  qualContrapassum           : QualifiedPred Ratio RespectusQualificatio
  qualRestitutioImmediata    : QualifiedPred Ratio RespectusQualificatio

  -- Q59: De iniustitia (4 articles)
  q59_a1_iniustitiaEstVitiumAdAlterum                : Prop
  q59_a1_iniustitiaParticularisEstVitiumSpeciale     : Prop
  q59_a1_iniustitiaLegalisEstVitiumGenerale          : Prop
  q59_a1_iniustitiaLegalisContemnitBonumCommune      : Prop
  q59_a1_iniustitiaTantumGenerale                    : Prop
  q59_a1_modusParticularis                           : ModusIniustitiae
  q59_a1_modusLegalis                                : ModusIniustitiae

  q59_a2_voluntariumExElectioneEtHabituEstIniustusSimp : Prop
  q59_a2_sineElectioneVelHabituEstIniustusPerAccidens  : Prop
  q59_a2_omnisQuiAgitIniustumHabetHabitum              : Prop

  q59_a3_nemoPatiturIniustumVolensSimpliciter        : Prop
  q59_a3_patiNocumentumVolensEstPerAccidens          : Prop
  q59_a3_patiIniustumContraVoluntatem                : Prop
  q59_a3_aliquisPatiturIniustumVolensSimpliciter     : Prop

  q59_a4_iniustitiaExGenereEstPeccatumMortale        : Prop
  q59_a4_iniustitiaOpponiturCaritatiEtAequalitati    : Prop
  q59_a4_parvitasMateriaeRedditVeniale               : Prop
  q59_a4_imperfectioActusRedditVeniale               : Prop
  q59_a4_omnisIniustitiaSemperActuMortale            : Prop

  -- Q60: De iudicio (6 articles)
  q60_a1_iudiciumEstActusRationis                    : Prop
  q60_a1_iudiciumDeterminatIus                       : Prop
  q60_a1_iudiciumRectumExInclinationeIustitiae       : Prop
  q60_a1_iudiciumPropriePertinetAdIustitiam          : Prop

  q60_a2_iudiciumLicitumExTribusCondicionibus        : Prop
  q60_a2_defectusInclinationisFacitIniquum           : Prop
  q60_a2_defectusAuctoritatisFacitUsurpatum          : Prop
  q60_a2_defectusPrudentiaeFacitTemerarium           : Prop
  q60_a2_statusDefectusInclinationis                 : StatusIudicii
  q60_a2_statusDefectusAuctoritatis                  : StatusIudicii
  q60_a2_statusDefectusPrudentiae                    : StatusIudicii
  q60_a2_iudicareSemperIllicitum                     : Prop

  q60_a3_iudiciumExSuspicioneEstTemerarium           : Prop
  q60_a3_iudiciumExSuspicioneEstIllicitumEtIniustum  : Prop
  q60_a3_iudiciumRectumExigitIndiciaCerta            : Prop
  q60_a3_statusSuspicionis                           : StatusIudicii

  q60_a4_dubiaInMelioremPartemInterpretanda          : Prop
  q60_a4_sineIndiciisContrariisLaeditFamam           : Prop
  q60_a4_cautioPracticaNonEstIudiciumDefinitivum     : Prop

  q60_a5_secundumLegemScriptamIustamIudicandum       : Prop
  q60_a5_contraIusNaturaleNonEstLexVera              : Prop
  q60_a5_epikeiaInDefectuLegisUniversalis            : Prop
  q60_a5_semperSecundumLitteramEtiamContraIus        : Prop

  q60_a6_iudiciumUsurpatumEstPerversum               : Prop
  q60_a6_iudiciumUsurpatumCarensAuctoritatePublica   : Prop
  q60_a6_iudiciumUsurpatumNonObligatEtEstIniustum    : Prop
  q60_a6_etiamMaterialiterVerumEstIllicitum          : Prop

  -- Q61: De partibus iustitiae (4 articles)
  q61_a1_duaeSpeciesIustitiaeParticularis            : Prop
  q61_a1_commutativaOrdinatPartemAdPartem            : Prop
  q61_a1_distributivaOrdinatTotumAdPartem            : Prop
  q61_a1_speciesCommutativa                          : SpeciesIustitiae
  q61_a1_speciesDistributiva                         : SpeciesIustitiae

  q61_a2_commutativaAequalitasArithmetica            : Prop
  q61_a2_distributivaAequalitasGeometrica            : Prop
  q61_a2_utraqueObservatMediumRei                    : Prop

  q61_a3_materiaRemotaCommunisResPersonaeActus       : Prop
  q61_a3_materiaProximaCommutativaVoluntariaEtInvol  : Prop
  q61_a3_materiaProximaDistributivaBonaCommunia      : Prop
  q61_a3_materiaProximaEademOmnino                   : Prop

  q61_a4_iustumNonEstSimpliciterContrapassum         : Prop
  q61_a4_contrapassumNonHabetLocumInDistributiva     : Prop
  q61_a4_contrapassumAequivalensInCommutativaSecQuid : Prop
  q61_a4_iustumEstSimpliciterContrapassum            : Prop

  -- Q62: De restitutione (8 articles)
  q62_a1_restitutioEstActusCommutativae              : Prop
  q62_a1_restitutioReinstauratAequalitatemRei        : Prop
  q62_a1_restitutioEstActusDistributivae             : Prop
  q62_a1_actusPertinetAd                             : SpeciesIustitiae

  q62_a2_restitutioNecessariaAdSalutemExSuppositione : Prop
  q62_a2_remissioDominiTollitNecessitatem            : Prop
  q62_a2_inImpossibilitateSufficitVotumRestituendi   : Prop
  q62_a2_restitutioNecessariaAbsolute                : Prop

  q62_a3_restitutioSimplexSufficitIustitiae          : Prop
  q62_a3_restitutioMultiplicataEstPoenaIudicialis    : Prop
  q62_a3_multiplicatumSemperDebeturSineSententia     : Prop
  q62_a3_modusRestitutionisDebitae                   : ModusRestitutionis
  q62_a3_modusPoenaeIudicialis                       : ModusRestitutionis

  q62_a4_teneturQuiCausavitDamnumSineAcceptione      : Prop
  q62_a4_compensatioAequivalensExDamno               : Prop
  q62_a4_sineAcceptioneEtSineDamnoNonTenetur         : Prop
  q62_a4_modusCompensationis                         : ModusRestitutionis

  q62_a5_regulariterReddendumVeroDomino              : Prop
  q62_a5_inPericuloGraviRetinendumVelPiiUsus         : Prop

  q62_a6_ablatorEtPossessorTenenturRestituere        : Prop
  q62_a6_obligatioRationeReiVelAcceptionisIniustae   : Prop

  q62_a7_cooperatioPositivaObligat                   : ModusCooperationisRestitutio → Prop
  q62_a7_cooperatioNegativaExOfficioObligat          : ModusCooperationisRestitutio → Prop
  q62_a7_solaOmissioSineOfficioNonObligat            : Prop
  q62_a7_obligatioCooperatorisEstSubsidiaria         : Prop
  q62_a7_plenaRestitutioUniusLiberatAlios            : Prop

  q62_a8_restitutioDebeturStatim                     : Prop
  q62_a8_excusaturDilatioPerCondiciones              : CondicioExcusansStatim → Prop
  q62_a8_dilatioIniustaAggravatDamnum                : Prop

  -- Q63: De acceptione personarum (4 articles)
  q63_a1_acceptioPersonarumEstPeccatum               : Prop
  q63_a1_opponiturIustitiaeDistributivae             : Prop
  q63_a1_exCondicioneIrrelevanti                     : Prop
  q63_a1_liberalitasExPropriisNonEstAcceptio         : Prop
  q63_a1_causaAcceptionis                            : CausaDignitatis

  q63_a2_inSpiritualibusLocumHabetAcceptio           : Prop
  q63_a2_praeferreMinusDignumEstPeccatum             : Prop
  q63_a2_sacramentaIdoneoEtGratiaNonSuntAcceptio     : Prop
  q63_a2_speciesBoni                                 : SpeciesBoniDistributi

  q63_a3_honorRationeVirtutisAutOfficiiNonEstAcceptio : Prop
  q63_a3_honorExCondicioneExtrinsecaEstAcceptio       : Prop
  q63_a3_speciesBoni                                  : SpeciesBoniDistributi
  q63_a3_causaDebitaHonoris                           : CausaDignitatis

  q63_a4_inIudiciisLocumHabetAcceptio                : Prop
  q63_a4_praeterMeritaCausaeEstPeccatum              : Prop
  q63_a4_corrompitDistributivamEtCommutativam        : Prop
  q63_a4_sententiaAcceptaEstIniquaEtPerversa         : Prop
  q63_a4_speciesBoni                                 : SpeciesBoniDistributi
  q63_a4_statusSententiae                            : StatusIudicii

  -- Concrete carrier tokens used when instantiating IP-0591..IP-0595
  sampleToken                 : Ratio
  sampleLexToken              : Ratio
  estVoluntarium              : Ratio → Prop
  deficitInCasu               : Ratio → Ratio → Prop
  estCommutatio               : Ratio → Prop
  estDistributio              : Ratio → Prop
  aequalitasArithmetica       : Ratio → Prop
  aequalitasGeometrica        : Ratio → Prop
  mediumOf                    : Ratio → MediumVirtutis
  ablatumRetentum             : Ratio → Prop
  nonRemissum                 : Ratio → Prop
  restitutioAdSalutem         : Ratio → Prop

  -- Many-to-many Disputatio resolution topology & soundness
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop
  sedContraValida             : ArticulusId → Prop
  respondeoValida             : ArticulusId → Prop
  obiectioRefutata            : ArticulusId → Nat → Prop
  concessumSecundumQuid       : ArticulusId → Nat → Prop

/-! ### Disputatio Predicates (Exact Topology of All 26 Articles) -/

/-- Non-bijective Disputatio predicate for `II-II.q59.a1` (3 OBJ, 1 SC, 3 RES; 7 many-to-many links). -/
def disputatio_q59_a1 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q59_a1 ∧
  M.sedContraValida id_II_II_q59_a1 ∧
  M.respondeoValida id_II_II_q59_a1 ∧
  M.numObiectiones id_II_II_q59_a1 = 3 ∧
  M.numSedContra id_II_II_q59_a1 = 1 ∧
  M.numResponsiones id_II_II_q59_a1 = 3 ∧
  M.resolvit id_II_II_q59_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q59_a1 2 1 .refutedPremise ∧
  M.resolvit id_II_II_q59_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q59_a1 2 3 .refutedPremise ∧
  M.resolvit id_II_II_q59_a1 3 1 .refutedPremise ∧
  M.resolvit id_II_II_q59_a1 3 2 .refutedPremise ∧
  M.resolvit id_II_II_q59_a1 3 3 .refutedPremise ∧
  M.obiectioRefutata id_II_II_q59_a1 1 ∧
  M.obiectioRefutata id_II_II_q59_a1 2 ∧
  M.obiectioRefutata id_II_II_q59_a1 3

def disputatio_q59_a2 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q59_a2 ∧ M.respondeoValida id_II_II_q59_a2 ∧
  M.numObiectiones id_II_II_q59_a2 = 3 ∧ M.numSedContra id_II_II_q59_a2 = 1 ∧
  M.numResponsiones id_II_II_q59_a2 = 3 ∧
  M.resolvit id_II_II_q59_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q59_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q59_a2 3 3 .distinguishedSecundumQuid ∧
  M.concessumSecundumQuid id_II_II_q59_a2 1 ∧
  M.concessumSecundumQuid id_II_II_q59_a2 2 ∧
  M.concessumSecundumQuid id_II_II_q59_a2 3

def disputatio_q59_a3 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q59_a3 ∧ M.respondeoValida id_II_II_q59_a3 ∧
  M.numObiectiones id_II_II_q59_a3 = 3 ∧ M.numSedContra id_II_II_q59_a3 = 1 ∧
  M.numResponsiones id_II_II_q59_a3 = 3 ∧
  M.resolvit id_II_II_q59_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q59_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q59_a3 3 3 .distinguishedSecundumQuid

def disputatio_q59_a4 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q59_a4 ∧ M.respondeoValida id_II_II_q59_a4 ∧
  M.numObiectiones id_II_II_q59_a4 = 3 ∧ M.numSedContra id_II_II_q59_a4 = 1 ∧
  M.numResponsiones id_II_II_q59_a4 = 3 ∧
  M.resolvit id_II_II_q59_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q59_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q59_a4 3 3 .refutedPremise

def disputatio_q60_a1 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q60_a1 ∧ M.respondeoValida id_II_II_q60_a1 ∧
  M.numObiectiones id_II_II_q60_a1 = 4 ∧ M.numSedContra id_II_II_q60_a1 = 1 ∧
  M.numResponsiones id_II_II_q60_a1 = 4 ∧
  M.resolvit id_II_II_q60_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q60_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q60_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q60_a1 4 4 .refutedPremise

def disputatio_q60_a2 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q60_a2 ∧ M.respondeoValida id_II_II_q60_a2 ∧
  M.numObiectiones id_II_II_q60_a2 = 3 ∧ M.numSedContra id_II_II_q60_a2 = 1 ∧
  M.numResponsiones id_II_II_q60_a2 = 3 ∧
  M.resolvit id_II_II_q60_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q60_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q60_a2 3 3 .refutedPremise

def disputatio_q60_a3 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q60_a3 ∧ M.respondeoValida id_II_II_q60_a3 ∧
  M.numObiectiones id_II_II_q60_a3 = 3 ∧ M.numSedContra id_II_II_q60_a3 = 1 ∧
  M.numResponsiones id_II_II_q60_a3 = 3 ∧
  M.resolvit id_II_II_q60_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q60_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q60_a3 3 3 .refutedPremise

def disputatio_q60_a4 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q60_a4 ∧ M.respondeoValida id_II_II_q60_a4 ∧
  M.numObiectiones id_II_II_q60_a4 = 3 ∧ M.numSedContra id_II_II_q60_a4 = 1 ∧
  M.numResponsiones id_II_II_q60_a4 = 3 ∧
  M.resolvit id_II_II_q60_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q60_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q60_a4 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q60.a5` (3 OBJ, 1 SC, 2 RES; DirectResp OBJ_3). -/
def disputatio_q60_a5 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q60_a5 ∧
  M.sedContraValida id_II_II_q60_a5 ∧
  M.respondeoValida id_II_II_q60_a5 ∧
  M.numObiectiones id_II_II_q60_a5 = 3 ∧
  M.numSedContra id_II_II_q60_a5 = 1 ∧
  M.numResponsiones id_II_II_q60_a5 = 2 ∧
  M.directeResponsus id_II_II_q60_a5 3 ∧
  M.resolvit id_II_II_q60_a5 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q60_a5 2 2 .refutedPremise ∧
  M.obiectioRefutata id_II_II_q60_a5 3

def disputatio_q60_a6 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q60_a6 ∧ M.respondeoValida id_II_II_q60_a6 ∧
  M.numObiectiones id_II_II_q60_a6 = 4 ∧ M.numSedContra id_II_II_q60_a6 = 1 ∧
  M.numResponsiones id_II_II_q60_a6 = 4 ∧
  M.resolvit id_II_II_q60_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q60_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q60_a6 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q60_a6 4 4 .refutedPremise

def disputatio_q61_a1 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q61_a1 ∧ M.respondeoValida id_II_II_q61_a1 ∧
  M.numObiectiones id_II_II_q61_a1 = 5 ∧ M.numSedContra id_II_II_q61_a1 = 1 ∧
  M.numResponsiones id_II_II_q61_a1 = 5 ∧
  M.resolvit id_II_II_q61_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q61_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q61_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q61_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q61_a1 5 5 .distinguishedSecundumQuid

def disputatio_q61_a2 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q61_a2 ∧ M.respondeoValida id_II_II_q61_a2 ∧
  M.numObiectiones id_II_II_q61_a2 = 3 ∧ M.numSedContra id_II_II_q61_a2 = 1 ∧
  M.numResponsiones id_II_II_q61_a2 = 3 ∧
  M.resolvit id_II_II_q61_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q61_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q61_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q61.a3` (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1..3). -/
def disputatio_q61_a3 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q61_a3 ∧
  M.sedContraValida id_II_II_q61_a3 ∧
  M.respondeoValida id_II_II_q61_a3 ∧
  M.numObiectiones id_II_II_q61_a3 = 3 ∧
  M.numSedContra id_II_II_q61_a3 = 1 ∧
  M.numResponsiones id_II_II_q61_a3 = 0 ∧
  M.directeResponsus id_II_II_q61_a3 1 ∧
  M.directeResponsus id_II_II_q61_a3 2 ∧
  M.directeResponsus id_II_II_q61_a3 3 ∧
  M.obiectioRefutata id_II_II_q61_a3 1 ∧
  M.obiectioRefutata id_II_II_q61_a3 2 ∧
  M.obiectioRefutata id_II_II_q61_a3 3

def disputatio_q61_a4 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q61_a4 ∧ M.respondeoValida id_II_II_q61_a4 ∧
  M.numObiectiones id_II_II_q61_a4 = 3 ∧ M.numSedContra id_II_II_q61_a4 = 1 ∧
  M.numResponsiones id_II_II_q61_a4 = 3 ∧
  M.resolvit id_II_II_q61_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q61_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q61_a4 3 3 .distinguishedSecundumQuid

def disputatio_q62_a1 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q62_a1 ∧ M.respondeoValida id_II_II_q62_a1 ∧
  M.numObiectiones id_II_II_q62_a1 = 3 ∧ M.numSedContra id_II_II_q62_a1 = 1 ∧
  M.numResponsiones id_II_II_q62_a1 = 3 ∧
  M.resolvit id_II_II_q62_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q62_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q62_a1 3 3 .refutedPremise

def disputatio_q62_a2 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q62_a2 ∧ M.respondeoValida id_II_II_q62_a2 ∧
  M.numObiectiones id_II_II_q62_a2 = 4 ∧ M.numSedContra id_II_II_q62_a2 = 1 ∧
  M.numResponsiones id_II_II_q62_a2 = 4 ∧
  M.resolvit id_II_II_q62_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q62_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q62_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q62_a2 4 4 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q62.a3` (3 OBJ, 1 SC, 2 RES; RES_1→OBJ_2, RES_2→OBJ_3, DirectResp OBJ_1). -/
def disputatio_q62_a3 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q62_a3 ∧
  M.sedContraValida id_II_II_q62_a3 ∧
  M.respondeoValida id_II_II_q62_a3 ∧
  M.numObiectiones id_II_II_q62_a3 = 3 ∧
  M.numSedContra id_II_II_q62_a3 = 1 ∧
  M.numResponsiones id_II_II_q62_a3 = 2 ∧
  M.directeResponsus id_II_II_q62_a3 1 ∧
  M.resolvit id_II_II_q62_a3 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q62_a3 2 3 .refutedPremise ∧
  M.obiectioRefutata id_II_II_q62_a3 1

/-- Non-bijective Disputatio predicate for `II-II.q62.a4` (3 OBJ, 1 SC, 1 RES; RES_1→OBJ_3, DirectResp OBJ_1, OBJ_2). -/
def disputatio_q62_a4 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q62_a4 ∧
  M.sedContraValida id_II_II_q62_a4 ∧
  M.respondeoValida id_II_II_q62_a4 ∧
  M.numObiectiones id_II_II_q62_a4 = 3 ∧
  M.numSedContra id_II_II_q62_a4 = 1 ∧
  M.numResponsiones id_II_II_q62_a4 = 1 ∧
  M.directeResponsus id_II_II_q62_a4 1 ∧
  M.directeResponsus id_II_II_q62_a4 2 ∧
  M.resolvit id_II_II_q62_a4 1 3 .refutedPremise ∧
  M.obiectioRefutata id_II_II_q62_a4 1 ∧
  M.obiectioRefutata id_II_II_q62_a4 2

def disputatio_q62_a5 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q62_a5 ∧ M.respondeoValida id_II_II_q62_a5 ∧
  M.numObiectiones id_II_II_q62_a5 = 5 ∧ M.numSedContra id_II_II_q62_a5 = 1 ∧
  M.numResponsiones id_II_II_q62_a5 = 5 ∧
  M.resolvit id_II_II_q62_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q62_a5 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q62_a5 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q62_a5 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q62_a5 5 5 .distinguishedSecundumQuid

def disputatio_q62_a6 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q62_a6 ∧ M.respondeoValida id_II_II_q62_a6 ∧
  M.numObiectiones id_II_II_q62_a6 = 3 ∧ M.numSedContra id_II_II_q62_a6 = 1 ∧
  M.numResponsiones id_II_II_q62_a6 = 3 ∧
  M.resolvit id_II_II_q62_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q62_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q62_a6 3 3 .refutedPremise

def disputatio_q62_a7 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q62_a7 ∧ M.respondeoValida id_II_II_q62_a7 ∧
  M.numObiectiones id_II_II_q62_a7 = 3 ∧ M.numSedContra id_II_II_q62_a7 = 1 ∧
  M.numResponsiones id_II_II_q62_a7 = 3 ∧
  M.resolvit id_II_II_q62_a7 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q62_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q62_a7 3 3 .refutedPremise

def disputatio_q62_a8 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q62_a8 ∧ M.respondeoValida id_II_II_q62_a8 ∧
  M.numObiectiones id_II_II_q62_a8 = 3 ∧ M.numSedContra id_II_II_q62_a8 = 1 ∧
  M.numResponsiones id_II_II_q62_a8 = 3 ∧
  M.resolvit id_II_II_q62_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q62_a8 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q62_a8 3 3 .refutedPremise

def disputatio_q63_a1 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q63_a1 ∧ M.respondeoValida id_II_II_q63_a1 ∧
  M.numObiectiones id_II_II_q63_a1 = 3 ∧ M.numSedContra id_II_II_q63_a1 = 1 ∧
  M.numResponsiones id_II_II_q63_a1 = 3 ∧
  M.resolvit id_II_II_q63_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q63_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q63_a1 3 3 .distinguishedSecundumQuid

def disputatio_q63_a2 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q63_a2 ∧ M.respondeoValida id_II_II_q63_a2 ∧
  M.numObiectiones id_II_II_q63_a2 = 4 ∧ M.numSedContra id_II_II_q63_a2 = 1 ∧
  M.numResponsiones id_II_II_q63_a2 = 4 ∧
  M.resolvit id_II_II_q63_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q63_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q63_a2 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q63_a2 4 4 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q63.a3` (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1..3). -/
def disputatio_q63_a3 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q63_a3 ∧
  M.sedContraValida id_II_II_q63_a3 ∧
  M.respondeoValida id_II_II_q63_a3 ∧
  M.numObiectiones id_II_II_q63_a3 = 3 ∧
  M.numSedContra id_II_II_q63_a3 = 1 ∧
  M.numResponsiones id_II_II_q63_a3 = 0 ∧
  M.directeResponsus id_II_II_q63_a3 1 ∧
  M.directeResponsus id_II_II_q63_a3 2 ∧
  M.directeResponsus id_II_II_q63_a3 3 ∧
  M.obiectioRefutata id_II_II_q63_a3 1 ∧
  M.obiectioRefutata id_II_II_q63_a3 2 ∧
  M.obiectioRefutata id_II_II_q63_a3 3

def disputatio_q63_a4 (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.sedContraValida id_II_II_q63_a4 ∧ M.respondeoValida id_II_II_q63_a4 ∧
  M.numObiectiones id_II_II_q63_a4 = 3 ∧ M.numSedContra id_II_II_q63_a4 = 1 ∧
  M.numResponsiones id_II_II_q63_a4 = 3 ∧
  M.resolvit id_II_II_q63_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q63_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q63_a4 3 3 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Doctrinal conjunction for Quaestio 59 (*De iniustitia*). -/
def Q59Doctrine (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  estLexVera M.lexHumana ∧
  M.lexHumana.adBonumCommune ∧
  M.distRatioIniustitiae.differensRatione ratioLegalis ratioParticularis ∧
  M.q59_a1_iniustitiaEstVitiumAdAlterum ∧
  M.q59_a1_iniustitiaParticularisEstVitiumSpeciale ∧
  M.q59_a1_iniustitiaLegalisEstVitiumGenerale ∧
  M.q59_a1_iniustitiaLegalisContemnitBonumCommune ∧
  ¬ M.q59_a1_iniustitiaTantumGenerale ∧
  M.q59_a1_modusParticularis = .vitiumSpeciale ∧
  M.q59_a1_modusLegalis = .vitiumGenerale ∧
  M.q59_a2_voluntariumExElectioneEtHabituEstIniustusSimp ∧
  M.q59_a2_sineElectioneVelHabituEstIniustusPerAccidens ∧
  ¬ M.q59_a2_omnisQuiAgitIniustumHabetHabitum ∧
  M.causalitasExHabitu = .perSe ∧
  M.causalitasSineHabitu = .perAccidens ∧
  M.qualIniusteAgere.simpliciter M.sampleToken ∧
  M.qualIniusteAgere.secundumQuid .perAccidens M.sampleToken ∧
  M.q59_a3_nemoPatiturIniustumVolensSimpliciter ∧
  M.q59_a3_patiNocumentumVolensEstPerAccidens ∧
  M.q59_a3_patiIniustumContraVoluntatem ∧
  ¬ M.q59_a3_aliquisPatiturIniustumVolensSimpliciter ∧
  ¬ M.qualPatiVolens.simpliciter M.sampleToken ∧
  M.qualPatiVolens.secundumQuid .perAccidens M.sampleToken ∧
  M.q59_a4_iniustitiaExGenereEstPeccatumMortale ∧
  M.q59_a4_iniustitiaOpponiturCaritatiEtAequalitati ∧
  M.q59_a4_parvitasMateriaeRedditVeniale ∧
  M.q59_a4_imperfectioActusRedditVeniale ∧
  ¬ M.q59_a4_omnisIniustitiaSemperActuMortale ∧
  M.genusActusIniustitiae = .actusHumanus ∧
  M.qualIniustitiaMortale.simpliciter M.sampleToken ∧
  M.qualIniustitiaMortale.secundumQuid .exParvitateMateriae M.sampleToken ∧
  M.qualIniustitiaMortale.secundumQuid .exImperfectioneActus M.sampleToken

/-- Doctrinal conjunction for Quaestio 60 (*De iudicio*). -/
def Q60Doctrine (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.genusActusIudicii = .actusHumanus ∧
  M.q60_a1_iudiciumEstActusRationis ∧
  M.q60_a1_iudiciumDeterminatIus ∧
  M.q60_a1_iudiciumRectumExInclinationeIustitiae ∧
  M.q60_a1_iudiciumPropriePertinetAdIustitiam ∧
  M.q60_a2_iudiciumLicitumExTribusCondicionibus ∧
  M.q60_a2_defectusInclinationisFacitIniquum ∧
  M.q60_a2_defectusAuctoritatisFacitUsurpatum ∧
  M.q60_a2_defectusPrudentiaeFacitTemerarium ∧
  M.q60_a2_statusDefectusInclinationis = .iudiciumIniquum ∧
  M.q60_a2_statusDefectusAuctoritatis = .iudiciumUsurpatum ∧
  M.q60_a2_statusDefectusPrudentiae = .iudiciumTemerarium ∧
  ¬ M.q60_a2_iudicareSemperIllicitum ∧
  M.q60_a3_iudiciumExSuspicioneEstTemerarium ∧
  M.q60_a3_iudiciumExSuspicioneEstIllicitumEtIniustum ∧
  M.q60_a3_iudiciumRectumExigitIndiciaCerta ∧
  M.q60_a3_statusSuspicionis = .iudiciumTemerarium ∧
  M.q60_a4_dubiaInMelioremPartemInterpretanda ∧
  M.q60_a4_sineIndiciisContrariisLaeditFamam ∧
  M.q60_a4_cautioPracticaNonEstIudiciumDefinitivum ∧
  (M.derivatioLegisHumanae = .conclusioExPrincipiis ∨ M.derivatioLegisHumanae = .determinatio) ∧
  M.q60_a5_secundumLegemScriptamIustamIudicandum ∧
  M.q60_a5_contraIusNaturaleNonEstLexVera ∧
  M.q60_a5_epikeiaInDefectuLegisUniversalis ∧
  ¬ M.q60_a5_semperSecundumLitteramEtiamContraIus ∧
  M.q60_a6_iudiciumUsurpatumEstPerversum ∧
  M.q60_a6_iudiciumUsurpatumCarensAuctoritatePublica ∧
  M.q60_a6_iudiciumUsurpatumNonObligatEtEstIniustum ∧
  M.q60_a6_etiamMaterialiterVerumEstIllicitum

/-- Doctrinal conjunction for Quaestio 61 (*De partibus iustitiae*). -/
def Q61Doctrine (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q61_a1_duaeSpeciesIustitiaeParticularis ∧
  M.q61_a1_commutativaOrdinatPartemAdPartem ∧
  M.q61_a1_distributivaOrdinatTotumAdPartem ∧
  M.q61_a1_speciesCommutativa = .iustitiaCommutativa ∧
  M.q61_a1_speciesDistributiva = .iustitiaDistributiva ∧
  M.mediumCommutativae = .mediumRei ∧
  M.mediumDistributivae = .mediumRei ∧
  M.proportionalitasComm = .arithmetica ∧
  M.proportionalitasDist = .geometrica ∧
  M.q61_a2_commutativaAequalitasArithmetica ∧
  M.q61_a2_distributivaAequalitasGeometrica ∧
  M.q61_a2_utraqueObservatMediumRei ∧
  M.q61_a3_materiaRemotaCommunisResPersonaeActus ∧
  M.q61_a3_materiaProximaCommutativaVoluntariaEtInvol ∧
  M.q61_a3_materiaProximaDistributivaBonaCommunia ∧
  ¬ M.q61_a3_materiaProximaEademOmnino ∧
  M.q61_a4_iustumNonEstSimpliciterContrapassum ∧
  M.q61_a4_contrapassumNonHabetLocumInDistributiva ∧
  M.q61_a4_contrapassumAequivalensInCommutativaSecQuid ∧
  ¬ M.q61_a4_iustumEstSimpliciterContrapassum ∧
  ¬ M.qualContrapassum.simpliciter M.sampleToken ∧
  M.qualContrapassum.secundumQuid .quoadEffectumExterius M.sampleToken

/-- Doctrinal conjunction for Quaestio 62 (*De restitutione*). -/
def Q62Doctrine (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q62_a1_restitutioEstActusCommutativae ∧
  M.q62_a1_restitutioReinstauratAequalitatemRei ∧
  ¬ M.q62_a1_restitutioEstActusDistributivae ∧
  M.q62_a1_actusPertinetAd = .iustitiaCommutativa ∧
  M.q62_a2_restitutioNecessariaAdSalutemExSuppositione ∧
  M.q62_a2_remissioDominiTollitNecessitatem ∧
  M.q62_a2_inImpossibilitateSufficitVotumRestituendi ∧
  ¬ M.q62_a2_restitutioNecessariaAbsolute ∧
  M.ordoModalis.necessariumExSuppositione (M.restitutioAdSalutem M.sampleToken) ∧
  ¬ M.ordoModalis.necessariumAbsolute (M.restitutioAdSalutem M.sampleToken) ∧
  M.q62_a3_restitutioSimplexSufficitIustitiae ∧
  M.q62_a3_restitutioMultiplicataEstPoenaIudicialis ∧
  ¬ M.q62_a3_multiplicatumSemperDebeturSineSententia ∧
  M.q62_a3_modusRestitutionisDebitae = .restitutioSimplex ∧
  M.q62_a3_modusPoenaeIudicialis = .restitutioMultiplicataPoenalis ∧
  M.q62_a4_teneturQuiCausavitDamnumSineAcceptione ∧
  M.q62_a4_compensatioAequivalensExDamno ∧
  M.q62_a4_sineAcceptioneEtSineDamnoNonTenetur ∧
  M.q62_a4_modusCompensationis = .compensatioAequivalens ∧
  M.q62_a5_regulariterReddendumVeroDomino ∧
  M.q62_a5_inPericuloGraviRetinendumVelPiiUsus ∧
  M.q62_a6_ablatorEtPossessorTenenturRestituere ∧
  M.q62_a6_obligatioRationeReiVelAcceptionisIniustae ∧
  M.q62_a7_cooperatioPositivaObligat .iussio ∧
  M.q62_a7_cooperatioPositivaObligat .consilium ∧
  M.q62_a7_cooperatioPositivaObligat .consensus ∧
  M.q62_a7_cooperatioPositivaObligat .palpo ∧
  M.q62_a7_cooperatioPositivaObligat .receptatio ∧
  M.q62_a7_cooperatioPositivaObligat .participatio ∧
  M.q62_a7_cooperatioNegativaExOfficioObligat .mutus ∧
  M.q62_a7_cooperatioNegativaExOfficioObligat .nonObstans ∧
  M.q62_a7_cooperatioNegativaExOfficioObligat .nonManifestans ∧
  M.q62_a7_solaOmissioSineOfficioNonObligat ∧
  M.q62_a7_obligatioCooperatorisEstSubsidiaria ∧
  M.q62_a7_plenaRestitutioUniusLiberatAlios ∧
  M.q62_a8_restitutioDebeturStatim ∧
  M.q62_a8_excusaturDilatioPerCondiciones .impossibilitasPhysica ∧
  M.q62_a8_excusaturDilatioPerCondiciones .ignorantiaDomini ∧
  M.q62_a8_excusaturDilatioPerCondiciones .consensuDominiDilatio ∧
  M.q62_a8_excusaturDilatioPerCondiciones .periculumGrave ∧
  M.q62_a8_dilatioIniustaAggravatDamnum ∧
  M.qualRestitutioImmediata.simpliciter M.sampleToken ∧
  M.qualRestitutioImmediata.secundumQuid .inCasuNecessitatisExtremae M.sampleToken

/-- Doctrinal conjunction for Quaestio 63 (*De acceptione personarum*). -/
def Q63Doctrine (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q63_a1_acceptioPersonarumEstPeccatum ∧
  M.q63_a1_opponiturIustitiaeDistributivae ∧
  M.q63_a1_exCondicioneIrrelevanti ∧
  M.q63_a1_liberalitasExPropriisNonEstAcceptio ∧
  M.q63_a1_causaAcceptionis = .condicioIrrelevans ∧
  M.q63_a2_inSpiritualibusLocumHabetAcceptio ∧
  M.q63_a2_praeferreMinusDignumEstPeccatum ∧
  M.q63_a2_sacramentaIdoneoEtGratiaNonSuntAcceptio ∧
  M.q63_a2_speciesBoni = .bonumSpirituale ∧
  M.q63_a3_honorRationeVirtutisAutOfficiiNonEstAcceptio ∧
  M.q63_a3_honorExCondicioneExtrinsecaEstAcceptio ∧
  M.q63_a3_speciesBoni = .honor ∧
  M.q63_a3_causaDebitaHonoris = .virtusEtOfficium ∧
  M.q63_a4_inIudiciisLocumHabetAcceptio ∧
  M.q63_a4_praeterMeritaCausaeEstPeccatum ∧
  M.q63_a4_corrompitDistributivamEtCommutativam ∧
  M.q63_a4_sententiaAcceptaEstIniquaEtPerversa ∧
  M.q63_a4_speciesBoni = .sententiaIudicialis ∧
  M.q63_a4_statusSententiae = .iudiciumIniquum

/-- Conjunction of all 26 Disputatio resolution maps (explicitly including the 6 non-bijective graphs). -/
def DisputatioSoundness (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  disputatio_q59_a1 M ∧ disputatio_q59_a2 M ∧ disputatio_q59_a3 M ∧ disputatio_q59_a4 M ∧
  disputatio_q60_a1 M ∧ disputatio_q60_a2 M ∧ disputatio_q60_a3 M ∧ disputatio_q60_a4 M ∧
  disputatio_q60_a5 M ∧ disputatio_q60_a6 M ∧
  disputatio_q61_a1 M ∧ disputatio_q61_a2 M ∧ disputatio_q61_a3 M ∧ disputatio_q61_a4 M ∧
  disputatio_q62_a1 M ∧ disputatio_q62_a2 M ∧ disputatio_q62_a3 M ∧ disputatio_q62_a4 M ∧
  disputatio_q62_a5 M ∧ disputatio_q62_a6 M ∧ disputatio_q62_a7 M ∧ disputatio_q62_a8 M ∧
  disputatio_q63_a1 M ∧ disputatio_q63_a2 M ∧ disputatio_q63_a3 M ∧ disputatio_q63_a4 M

/-- Instantiated Scholastic bridge premises (`IP-0591` through `IP-0595`) applied to `M` directly via `M.ip`. -/
def ImplicitPremisesApplied (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.ip.ip0591_illegalitas_bonum_commune ∧
  M.ip.ip0592_volenti_non_fit_iniuria ∧
  M.ip.ip0593_epikeia_defectus_legis_universalis ∧
  M.ip.ip0594_commensurabilitas_medii_rei ∧
  M.ip.ip0595_restitutio_dominium_salus ∧
  (M.ip.ip0591_illegalitas_bonum_commune →
    estLexVera M.lexHumana → M.lexHumana.adBonumCommune →
    M.distRatioIniustitiae.differensRatione ratioLegalis ratioParticularis) ∧
  (M.ip.ip0592_volenti_non_fit_iniuria →
    M.estVoluntarium M.sampleToken → ¬ M.qualPatiVolens.simpliciter M.sampleToken) ∧
  (M.ip.ip0593_epikeia_defectus_legis_universalis →
    M.deficitInCasu M.sampleLexToken M.sampleToken →
    M.relatioIurisLegis.species M.sampleToken = .iusNaturale →
    M.relatioIurisLegis.ipsaResIusta M.sampleToken) ∧
  (M.ip.ip0594_commensurabilitas_medii_rei →
    (M.estCommutatio M.sampleToken →
      M.mediumOf M.sampleToken = .mediumRei ∧ M.aequalitasArithmetica M.sampleToken) ∧
    (M.estDistributio M.sampleToken →
      M.mediumOf M.sampleToken = .mediumRei ∧ M.aequalitasGeometrica M.sampleToken)) ∧
  (M.ip.ip0595_restitutio_dominium_salus →
    M.ablatumRetentum M.sampleToken → M.nonRemissum M.sampleToken →
    M.ordoModalis.necessariumExSuppositione (M.restitutioAdSalutem M.sampleToken))

/-- Restrictive cluster body conjoining all doctrinal theses (`qq. 59-63`), all 26 Disputatio maps
    (including the 6 non-bijective structures), and the applied `ImplicitPremises` (`IP-0591..IP-0595`). -/
def RespondeoBody (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  Q59Doctrine M ∧
  Q60Doctrine M ∧
  Q61Doctrine M ∧
  Q62Doctrine M ∧
  Q63Doctrine M ∧
  DisputatioSoundness M ∧
  ImplicitPremisesApplied M

/-- Helper exposing the five `ImplicitPremises` (`IP-0591..IP-0595`) bundled in `M.ip`. -/
theorem implicitPremises_apply_from_ip (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    ImplicitPremisesApplied M :=
  hB.2.2.2.2.2.2

private theorem resp_ip_0591 {M : II_II_Q59_Q63_DeIustitiaState} (hB : RespondeoBody M) :
    M.ip.ip0591_illegalitas_bonum_commune :=
  (implicitPremises_apply_from_ip M hB).1

private theorem resp_ip_0592 {M : II_II_Q59_Q63_DeIustitiaState} (hB : RespondeoBody M) :
    M.ip.ip0592_volenti_non_fit_iniuria :=
  (implicitPremises_apply_from_ip M hB).2.1

private theorem resp_ip_0593 {M : II_II_Q59_Q63_DeIustitiaState} (hB : RespondeoBody M) :
    M.ip.ip0593_epikeia_defectus_legis_universalis :=
  (implicitPremises_apply_from_ip M hB).2.2.1

private theorem resp_ip_0594 {M : II_II_Q59_Q63_DeIustitiaState} (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei :=
  (implicitPremises_apply_from_ip M hB).2.2.2.1

private theorem resp_ip_0595 {M : II_II_Q59_Q63_DeIustitiaState} (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus :=
  (implicitPremises_apply_from_ip M hB).2.2.2.2.1

/-! ### Quaestio 59: De Iniustitia (4 Articles) -/

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Iustitia", "IustitiaParticularis", "BonumCommune", "Ratio", "SecundumSe"]
@english_summary "Injustice is a vice ordered ad alterum: a special vice insofar as it opposes particular justice and a general vice (illegalitas) insofar as it contemns the common good, distinct ratione (IP-0591). Encodes the non-bijective many-to-many Disputatio (3 OBJ, 1 SC, 3 RES; RES_2 and RES_3 jointly refute OBJ_1..3)."
-/
theorem thm_II_II_q59_a1 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0591_illegalitas_bonum_commune ∧
    M.q59_a1_iniustitiaEstVitiumAdAlterum ∧
    M.q59_a1_iniustitiaParticularisEstVitiumSpeciale ∧
    M.q59_a1_iniustitiaLegalisEstVitiumGenerale ∧
    M.q59_a1_iniustitiaLegalisContemnitBonumCommune ∧
    ¬ M.q59_a1_iniustitiaTantumGenerale ∧
    M.q59_a1_modusParticularis ≠ M.q59_a1_modusLegalis ∧
    M.distRatioIniustitiae.differensRatione ratioLegalis ratioParticularis ∧
    (∃ D : DistinctioReEtRatione Ratio, D.differensRatione ratioLegalis ratioParticularis) ∧
    disputatio_q59_a1 M := by
  have hIP := resp_ip_0591 hB
  rcases hB with ⟨hQ59, _, _, _, _, hDisp, _⟩
  rcases hQ59 with ⟨_, _, hDist, h1, h2, h3, h4, hNot, hMP, hML, _⟩
  have hNe : M.q59_a1_modusParticularis ≠ M.q59_a1_modusLegalis := by
    rw [hMP, hML]
    intro h
    cases h
  exact ⟨hIP, h1, h2, h3, h4, hNot, hNe, hDist, M.ip.bridge_ip0591_illegalitas hIP, hDisp.1⟩

/--
@provenance st_id="II-II.q59.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Habitus", "Voluntarium", "PerSe", "PerAccidens", "Simpliciter"]
@english_summary "Doing an unjust act characterizes an unjust person simpliciter and per se only when done voluntarily by deliberate choice from habit; otherwise it is unjust only per accidens and does not prove the habit of injustice."
-/
theorem thm_II_II_q59_a2 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0592_volenti_non_fit_iniuria ∧
    M.q59_a2_voluntariumExElectioneEtHabituEstIniustusSimp ∧
    M.q59_a2_sineElectioneVelHabituEstIniustusPerAccidens ∧
    ¬ M.q59_a2_omnisQuiAgitIniustumHabetHabitum ∧
    M.causalitasExHabitu ≠ M.causalitasSineHabitu ∧
    M.qualIniusteAgere.simpliciter M.sampleToken ∧
    M.qualIniusteAgere.secundumQuid .perAccidens M.sampleToken ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q59_a2 M := by
  have hIP := resp_ip_0592 hB
  rcases hB with ⟨hQ59, _, _, _, _, hDisp, _⟩
  rcases hQ59 with ⟨_, _, _, _, _, _, _, _, _, _, h1, h2, h3, hCH, hCS, hSimp, hSec, _⟩
  have hNe : M.causalitasExHabitu ≠ M.causalitasSineHabitu := by
    rw [hCH, hCS]
    intro h
    cases h
  exact ⟨hIP, h1, h2, h3, hNe, hSimp, hSec, (M.ip.bridge_ip0592_volenti hIP).1, hDisp.2.1⟩

/--
@provenance st_id="II-II.q59.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "PerSe", "PerAccidens", "Simpliciter", "Iustitia"]
@english_summary "Volenti non fit iniuria (IP-0592): strictly speaking no one suffers injustice willingly because formal injustice opposes the sufferer's will; willingly endured harm is suffering injustice only per accidens."
-/
theorem thm_II_II_q59_a3 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0592_volenti_non_fit_iniuria ∧
    M.q59_a3_nemoPatiturIniustumVolensSimpliciter ∧
    M.q59_a3_patiNocumentumVolensEstPerAccidens ∧
    M.q59_a3_patiIniustumContraVoluntatem ∧
    ¬ M.q59_a3_aliquisPatiturIniustumVolensSimpliciter ∧
    ¬ M.qualPatiVolens.simpliciter M.sampleToken ∧
    M.qualPatiVolens.secundumQuid .perAccidens M.sampleToken ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q59_a3 M := by
  have hIP := resp_ip_0592 hB
  rcases hB with ⟨hQ59, _, _, _, _, hDisp, _⟩
  rcases hQ59 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, h4, hNS, hSec, _⟩
  exact ⟨hIP, h1, h2, h3, h4, hNS, hSec, (M.ip.bridge_ip0592_volenti hIP).1, hDisp.2.2.1⟩

/--
@provenance st_id="II-II.q59.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Vitium", "PerAccidens", "Simpliciter", "Iustitia"]
@english_summary "By its genus injustice is a mortal sin since it opposes charity toward one's neighbor and the equality of justice; per accidens it becomes venial through slightness of matter or imperfection of act."
-/
theorem thm_II_II_q59_a4 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0591_illegalitas_bonum_commune ∧
    M.q59_a4_iniustitiaExGenereEstPeccatumMortale ∧
    M.q59_a4_iniustitiaOpponiturCaritatiEtAequalitati ∧
    M.q59_a4_parvitasMateriaeRedditVeniale ∧
    M.q59_a4_imperfectioActusRedditVeniale ∧
    ¬ M.q59_a4_omnisIniustitiaSemperActuMortale ∧
    M.genusActusIniustitiae = .actusHumanus ∧
    M.qualIniustitiaMortale.simpliciter M.sampleToken ∧
    M.qualIniustitiaMortale.secundumQuid .exParvitateMateriae M.sampleToken ∧
    M.qualIniustitiaMortale.secundumQuid .exImperfectioneActus M.sampleToken ∧
    disputatio_q59_a4 M := by
  have hIP := resp_ip_0591 hB
  rcases hB with ⟨hQ59, _, _, _, _, hDisp, _⟩
  rcases hQ59 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, h4, h5, hG, hS, hPM, hIA⟩
  exact ⟨hIP, h1, h2, h3, h4, h5, hG, hS, hPM, hIA, hDisp.2.2.2.1⟩

/-! ### Quaestio 60: De Iudicio (6 Articles) -/

/--
@provenance st_id="II-II.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Ratio", "Virtus", "Habitus"]
@english_summary "Judgment is elicited as an act of reason determining what is right (ius), yet properly belongs to justice insofar as right judgment proceeds from the inclinative habit of justice."
-/
theorem thm_II_II_q60_a1 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0593_epikeia_defectus_legis_universalis ∧
    M.genusActusIudicii = .actusHumanus ∧
    M.q60_a1_iudiciumEstActusRationis ∧
    M.q60_a1_iudiciumDeterminatIus ∧
    M.q60_a1_iudiciumRectumExInclinationeIustitiae ∧
    M.q60_a1_iudiciumPropriePertinetAdIustitiam ∧
    disputatio_q60_a1 M := by
  have hIP := resp_ip_0593 hB
  rcases hB with ⟨_, hQ60, _, _, _, hDisp, _⟩
  rcases hQ60 with ⟨hG, h1, h2, h3, h4, _⟩
  exact ⟨hIP, hG, h1, h2, h3, h4, hDisp.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Virtus", "Vitium", "BonumCommune"]
@english_summary "Judgment is lawful when proceeding from the inclination of justice, public authority, and prudence; failing any condition renders judgment iniquitous, usurped, or rash (temerarium)."
-/
theorem thm_II_II_q60_a2 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0593_epikeia_defectus_legis_universalis ∧
    M.q60_a2_iudiciumLicitumExTribusCondicionibus ∧
    M.q60_a2_defectusInclinationisFacitIniquum ∧
    M.q60_a2_defectusAuctoritatisFacitUsurpatum ∧
    M.q60_a2_defectusPrudentiaeFacitTemerarium ∧
    M.q60_a2_statusDefectusInclinationis = .iudiciumIniquum ∧
    M.q60_a2_statusDefectusAuctoritatis = .iudiciumUsurpatum ∧
    M.q60_a2_statusDefectusPrudentiae = .iudiciumTemerarium ∧
    ¬ M.q60_a2_iudicareSemperIllicitum ∧
    disputatio_q60_a2 M := by
  have hIP := resp_ip_0593 hB
  rcases hB with ⟨_, hQ60, _, _, _, hDisp, _⟩
  rcases hQ60 with ⟨_, _, _, _, _, h1, h2, h3, h4, hS1, hS2, hS3, hNot, _⟩
  exact ⟨hIP, h1, h2, h3, h4, hS1, hS2, hS3, hNot, hDisp.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "Ratio", "Accidens"]
@english_summary "Forming a definitive judgment from mere suspicion based on slight or insufficient signs is rash (temerarium), unlawful, and unjust; sound judgment requires certain indications."
-/
theorem thm_II_II_q60_a3 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0593_epikeia_defectus_legis_universalis ∧
    M.q60_a3_iudiciumExSuspicioneEstTemerarium ∧
    M.q60_a3_iudiciumExSuspicioneEstIllicitumEtIniustum ∧
    M.q60_a3_iudiciumRectumExigitIndiciaCerta ∧
    M.q60_a3_statusSuspicionis = .iudiciumTemerarium ∧
    disputatio_q60_a3 M := by
  have hIP := resp_ip_0593 hB
  rcases hB with ⟨_, hQ60, _, _, _, hDisp, _⟩
  rcases hQ60 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, hS, _⟩
  exact ⟨hIP, h1, h2, h3, hS, hDisp.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Simpliciter", "Persona"]
@english_summary "Absent manifest contrary signs, doubtful matters concerning another must be interpreted for the best, preserving practical caution as distinct from inward definitive condemnation."
-/
theorem thm_II_II_q60_a4 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0593_epikeia_defectus_legis_universalis ∧
    M.q60_a4_dubiaInMelioremPartemInterpretanda ∧
    M.q60_a4_sineIndiciisContrariisLaeditFamam ∧
    M.q60_a4_cautioPracticaNonEstIudiciumDefinitivum ∧
    disputatio_q60_a4 M := by
  have hIP := resp_ip_0593 hB
  rcases hB with ⟨_, hQ60, _, _, _, hDisp, _⟩
  rcases hQ60 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, _⟩
  exact ⟨hIP, h1, h2, h3, hDisp.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "IusNaturale", "IusPositivum", "Determinatio", "BonumCommune", "Ratio"]
@english_summary "Judgment follows valid written laws derived from natural right, never statutes contrary to natural right, and applies epikeia (IP-0593) when universal written law fails in a particular case. Encodes the non-bijective Disputatio (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_3)."
-/
theorem thm_II_II_q60_a5 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0593_epikeia_defectus_legis_universalis ∧
    (M.derivatioLegisHumanae = .conclusioExPrincipiis ∨ M.derivatioLegisHumanae = .determinatio) ∧
    M.q60_a5_secundumLegemScriptamIustamIudicandum ∧
    M.q60_a5_contraIusNaturaleNonEstLexVera ∧
    M.q60_a5_epikeiaInDefectuLegisUniversalis ∧
    ¬ M.q60_a5_semperSecundumLitteramEtiamContraIus ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    disputatio_q60_a5 M := by
  have hIP := resp_ip_0593 hB
  rcases hB with ⟨_, hQ60, _, _, _, hDisp, _⟩
  rcases hQ60 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hDer, h1, h2, h3, hNot, _⟩
  have hBr := M.ip.bridge_ip0593_epikeia hIP
  exact ⟨hIP, hDer, h1, h2, h3, hNot, hBr.1, hBr.2, hDisp.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Lex", "Vitium", "Persona"]
@english_summary "Usurped judgment lacking public authority is perverse, unlawful, non-binding, and unjust, even when its sentence happens to be materially true."
-/
theorem thm_II_II_q60_a6 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0593_epikeia_defectus_legis_universalis ∧
    M.q60_a6_iudiciumUsurpatumEstPerversum ∧
    M.q60_a6_iudiciumUsurpatumCarensAuctoritatePublica ∧
    M.q60_a6_iudiciumUsurpatumNonObligatEtEstIniustum ∧
    M.q60_a6_etiamMaterialiterVerumEstIllicitum ∧
    disputatio_q60_a6 M := by
  have hIP := resp_ip_0593 hB
  rcases hB with ⟨_, hQ60, _, _, _, hDisp, _⟩
  rcases hQ60 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, h4⟩
  exact ⟨hIP, h1, h2, h3, h4, hDisp.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Quaestio 61: De Partibus Iustitiae (4 Articles) -/

/--
@provenance st_id="II-II.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "BonumCommune", "Virtus", "Persona"]
@english_summary "Particular justice has exactly two distinct species: commutative justice ordering part to part, and distributive justice ordering the whole to parts, each distinct from legal justice."
-/
theorem thm_II_II_q61_a1 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.q61_a1_duaeSpeciesIustitiaeParticularis ∧
    M.q61_a1_commutativaOrdinatPartemAdPartem ∧
    M.q61_a1_distributivaOrdinatTotumAdPartem ∧
    M.q61_a1_speciesCommutativa ≠ M.q61_a1_speciesDistributiva ∧
    M.q61_a1_speciesCommutativa ≠ .iustitiaLegalis ∧
    M.q61_a1_speciesDistributiva ≠ .iustitiaLegalis ∧
    disputatio_q61_a1 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, hQ61, _, _, hDisp, _⟩
  rcases hQ61 with ⟨h1, h2, h3, hSC, hSD, _⟩
  have hCD : M.q61_a1_speciesCommutativa ≠ M.q61_a1_speciesDistributiva := by
    rw [hSC, hSD]; intro h; cases h
  have hCL : M.q61_a1_speciesCommutativa ≠ .iustitiaLegalis := by
    rw [hSC]; intro h; cases h
  have hDL : M.q61_a1_speciesDistributiva ≠ .iustitiaLegalis := by
    rw [hSD]; intro h; cases h
  exact ⟨hIP, h1, h2, h3, hCD, hCL, hDL, hDisp.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Ratio", "Persona"]
@english_summary "Both commutative and distributive justice observe the objective real mean (mediumRei, IP-0594), using arithmetical equality in commutations and geometrical proportionality relative to persons in distributions."
-/
theorem thm_II_II_q61_a2 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.mediumCommutativae = .mediumRei ∧
    M.mediumDistributivae = .mediumRei ∧
    M.proportionalitasComm ≠ M.proportionalitasDist ∧
    M.q61_a2_commutativaAequalitasArithmetica ∧
    M.q61_a2_distributivaAequalitasGeometrica ∧
    M.q61_a2_utraqueObservatMediumRei ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    disputatio_q61_a2 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, hQ61, _, _, hDisp, _⟩
  rcases hQ61 with ⟨_, _, _, _, _, hMC, hMD, hPC, hPD, hA, hG, hU, _⟩
  have hNe : M.proportionalitasComm ≠ M.proportionalitasDist := by
    rw [hPC, hPD]; intro h; cases h
  exact ⟨hIP, hMC, hMD, hNe, hA, hG, hU, M.ip.bridge_ip0594_commensurabilitas hIP, hDisp.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Natura"]
@english_summary "Commutative and distributive justice share external things, persons, and actions as remote matter, yet differ formally in their proximate matter (exchanges vs. common goods). Encodes the non-bijective Disputatio (3 OBJ, 1 SC, 0 RES, DirectResp OBJ_1..3)."
-/
theorem thm_II_II_q61_a3 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.q61_a3_materiaRemotaCommunisResPersonaeActus ∧
    M.q61_a3_materiaProximaCommutativaVoluntariaEtInvol ∧
    M.q61_a3_materiaProximaDistributivaBonaCommunia ∧
    ¬ M.q61_a3_materiaProximaEademOmnino ∧
    disputatio_q61_a3 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, hQ61, _, _, hDisp, _⟩
  rcases hQ61 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, h4, _⟩
  exact ⟨hIP, h1, h2, h3, h4, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Simpliciter", "Ratio"]
@english_summary "The just is not simpliciter identical with retaliation (contrapassum): it has no place in distributive justice, and in commutative justice only equivalent proportional recompense expresses equality secundum quid."
-/
theorem thm_II_II_q61_a4 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.q61_a4_iustumNonEstSimpliciterContrapassum ∧
    M.q61_a4_contrapassumNonHabetLocumInDistributiva ∧
    M.q61_a4_contrapassumAequivalensInCommutativaSecQuid ∧
    ¬ M.q61_a4_iustumEstSimpliciterContrapassum ∧
    ¬ M.qualContrapassum.simpliciter M.sampleToken ∧
    M.qualContrapassum.secundumQuid .quoadEffectumExterius M.sampleToken ∧
    disputatio_q61_a4 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, hQ61, _, _, hDisp, _⟩
  rcases hQ61 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, h4, hNS, hSec⟩
  exact ⟨hIP, h1, h2, h3, h4, hNS, hSec, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Quaestio 62: De Restitutione (8 Articles) -/

/--
@provenance st_id="II-II.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Ius", "Virtus", "Ratio"]
@english_summary "Restitution is properly an act of commutative justice (not distributive justice), re-establishing the objective real equality (mediumRei) between thing and thing."
-/
theorem thm_II_II_q62_a1 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    M.q62_a1_restitutioEstActusCommutativae ∧
    M.q62_a1_restitutioReinstauratAequalitatemRei ∧
    ¬ M.q62_a1_restitutioEstActusDistributivae ∧
    M.q62_a1_actusPertinetAd = .iustitiaCommutativa ∧
    M.q62_a1_actusPertinetAd ≠ .iustitiaDistributiva ∧
    disputatio_q62_a1 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨h1, h2, h3, hA, _⟩
  have hNe : M.q62_a1_actusPertinetAd ≠ .iustitiaDistributiva := by
    rw [hA]; intro h; cases h
  exact ⟨hIP, h1, h2, h3, hA, hNe, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "PeccatumMortale", "Voluntarium", "Simpliciter"]
@english_summary "Restitution of what was unjustly taken is necessary for salvation by suppositional necessity (IP-0595), not absolute necessity (owner may remit); when actual execution is impossible, a firm intention to restore suffices."
-/
theorem thm_II_II_q62_a2 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    M.q62_a2_restitutioNecessariaAdSalutemExSuppositione ∧
    M.q62_a2_remissioDominiTollitNecessitatem ∧
    M.q62_a2_inImpossibilitateSufficitVotumRestituendi ∧
    ¬ M.q62_a2_restitutioNecessariaAbsolute ∧
    M.ordoModalis.necessariumExSuppositione (M.restitutioAdSalutem M.sampleToken) ∧
    M.ordoModalis.possibile (M.restitutioAdSalutem M.sampleToken) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.restitutioAdSalutem M.sampleToken) ∧
    disputatio_q62_a2 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨_, _, _, _, h1, h2, h3, h4, hSup, hNA, _⟩
  have hPoss := (M.ip.bridge_ip0595_restitutio hIP).1 M.ordoModalis (M.restitutioAdSalutem M.sampleToken) hSup
  exact ⟨hIP, h1, h2, h3, h4, hSup, hPoss, hNA, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Ius", "Ratio", "Lex"]
@english_summary "Simple restitution equal to the exact amount taken suffices for commutative justice; multiple restitution is a judicial penalty owed only by sentence. Encodes the non-bijective Disputatio (3 OBJ, 1 SC, 2 RES, RES_1→OBJ_2, RES_2→OBJ_3, DirectResp OBJ_1)."
-/
theorem thm_II_II_q62_a3 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    M.q62_a3_restitutioSimplexSufficitIustitiae ∧
    M.q62_a3_restitutioMultiplicataEstPoenaIudicialis ∧
    ¬ M.q62_a3_multiplicatumSemperDebeturSineSententia ∧
    M.q62_a3_modusRestitutionisDebitae ≠ M.q62_a3_modusPoenaeIudicialis ∧
    disputatio_q62_a3 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨_, _, _, _, _, _, _, _, _, _, h1, h2, h3, hMD, hMP, _⟩
  have hNe : M.q62_a3_modusRestitutionisDebitae ≠ M.q62_a3_modusPoenaeIudicialis := by
    rw [hMD, hMP]; intro h; cases h
  exact ⟨hIP, h1, h2, h3, hNe, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Accidens", "PerSe", "Ius"]
@english_summary "One is bound to restore even without having received the thing when unjustly causing loss (fulfilled by equivalent compensation); absent both receipt and unjust damage, no obligation arises. Encodes the non-bijective Disputatio (3 OBJ, 1 SC, 1 RES, RES_1→OBJ_3, DirectResp OBJ_1, OBJ_2)."
-/
theorem thm_II_II_q62_a4 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    M.q62_a4_teneturQuiCausavitDamnumSineAcceptione ∧
    M.q62_a4_compensatioAequivalensExDamno ∧
    M.q62_a4_sineAcceptioneEtSineDamnoNonTenetur ∧
    M.q62_a4_modusCompensationis = .compensatioAequivalens ∧
    disputatio_q62_a4 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, hMC, _⟩
  exact ⟨hIP, h1, h2, h3, hMC, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Persona", "Ratio"]
@english_summary "Restitution is normally directed to the rightful owner from whom the thing was taken; when direct return threatens grave harm to the owner or community, it is withheld for safekeeping or pious/common uses."
-/
theorem thm_II_II_q62_a5 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    M.q62_a5_regulariterReddendumVeroDomino ∧
    M.q62_a5_inPericuloGraviRetinendumVelPiiUsus ∧
    disputatio_q62_a5 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, _⟩
  exact ⟨hIP, h1, h2, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Persona", "PerSe"]
@english_summary "Whoever has unjustly taken or retains another's property (ratione rei or ratione acceptionis iniustae) is bound to restore it unless remitted by the true owner."
-/
theorem thm_II_II_q62_a6 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    M.q62_a6_ablatorEtPossessorTenenturRestituere ∧
    M.q62_a6_obligatioRationeReiVelAcceptionisIniustae ∧
    disputatio_q62_a6 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, _⟩
  exact ⟨hIP, h1, h2, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Consensus", "Participatio", "Iustitia", "Persona"]
@english_summary "Non-takers are bound to restitution via the 6 positive cooperation modes (iussio, consilium, consensus, palpo, receptatio, participatio) and via the 3 negative modes (mutus, nonObstans, nonManifestans) only when bound by office; the obligation is subsidiary and discharged once full restitution is made."
-/
theorem thm_II_II_q62_a7 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    (M.q62_a7_cooperatioPositivaObligat .iussio ∧
      M.q62_a7_cooperatioPositivaObligat .consilium ∧
      M.q62_a7_cooperatioPositivaObligat .consensus ∧
      M.q62_a7_cooperatioPositivaObligat .palpo ∧
      M.q62_a7_cooperatioPositivaObligat .receptatio ∧
      M.q62_a7_cooperatioPositivaObligat .participatio) ∧
    (M.q62_a7_cooperatioNegativaExOfficioObligat .mutus ∧
      M.q62_a7_cooperatioNegativaExOfficioObligat .nonObstans ∧
      M.q62_a7_cooperatioNegativaExOfficioObligat .nonManifestans) ∧
    M.q62_a7_solaOmissioSineOfficioNonObligat ∧
    M.q62_a7_obligatioCooperatorisEstSubsidiaria ∧
    M.q62_a7_plenaRestitutioUniusLiberatAlios ∧
    disputatio_q62_a7 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    p1, p2, p3, p4, p5, p6, n1, n2, n3, hSola, hSub, hLib, _⟩
  exact ⟨hIP, ⟨p1, p2, p3, p4, p5, p6⟩, ⟨n1, n2, n3⟩, hSola, hSub, hLib,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntarium", "Simpliciter", "Ratio"]
@english_summary "Because retaining another's property continues the injustice, restitution is owed immediately unless excused by impossibility, ignorance of the owner, owner's consent, or grave danger; unjustified delay aggravates the damage."
-/
theorem thm_II_II_q62_a8 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0595_restitutio_dominium_salus ∧
    M.q62_a8_restitutioDebeturStatim ∧
    (M.q62_a8_excusaturDilatioPerCondiciones .impossibilitasPhysica ∧
      M.q62_a8_excusaturDilatioPerCondiciones .ignorantiaDomini ∧
      M.q62_a8_excusaturDilatioPerCondiciones .consensuDominiDilatio ∧
      M.q62_a8_excusaturDilatioPerCondiciones .periculumGrave) ∧
    M.q62_a8_dilatioIniustaAggravatDamnum ∧
    M.qualRestitutioImmediata.simpliciter M.sampleToken ∧
    M.qualRestitutioImmediata.secundumQuid .inCasuNecessitatisExtremae M.sampleToken ∧
    disputatio_q62_a8 M := by
  have hIP := resp_ip_0595 hB
  rcases hB with ⟨_, _, _, hQ62, _, hDisp, _⟩
  rcases hQ62 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, hStat, e1, e2, e3, e4, hAgg, hS, hSec⟩
  exact ⟨hIP, hStat, ⟨e1, e2, e3, e4⟩, hAgg, hS, hSec,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Quaestio 63: De Acceptione Personarum (4 Articles) -/

/--
@provenance st_id="II-II.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "Vitium", "Ratio"]
@english_summary "Respect of persons is a sin opposed to distributive justice when a good is conferred for an irrelevant personal condition rather than due worthiness; giving freely from one's own goods out of liberality is not respect of persons."
-/
theorem thm_II_II_q63_a1 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.q63_a1_acceptioPersonarumEstPeccatum ∧
    M.q63_a1_opponiturIustitiaeDistributivae ∧
    M.q63_a1_exCondicioneIrrelevanti ∧
    M.q63_a1_liberalitasExPropriisNonEstAcceptio ∧
    M.q63_a1_causaAcceptionis = .condicioIrrelevans ∧
    disputatio_q63_a1 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, _, _, hQ63, hDisp, _⟩
  rcases hQ63 with ⟨h1, h2, h3, h4, hC, _⟩
  exact ⟨hIP, h1, h2, h3, h4, hC,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "BonumCommune", "Vitium"]
@english_summary "Respect of persons takes place in dispensing spiritual goods (e.g., ecclesiastical offices) when a less worthy candidate is preferred for an irrelevant condition, while sacraments given to the suitably disposed and gratuitous gifts incur no sin."
-/
theorem thm_II_II_q63_a2 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.q63_a2_inSpiritualibusLocumHabetAcceptio ∧
    M.q63_a2_praeferreMinusDignumEstPeccatum ∧
    M.q63_a2_sacramentaIdoneoEtGratiaNonSuntAcceptio ∧
    M.q63_a2_speciesBoni = .bonumSpirituale ∧
    disputatio_q63_a2 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, _, _, hQ63, hDisp, _⟩
  rcases hQ63 with ⟨_, _, _, _, _, h1, h2, h3, hSp, _⟩
  exact ⟨hIP, h1, h2, h3, hSp,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "Virtus", "Ratio"]
@english_summary "In showing honor, respect of persons occurs when honor is paid solely for an extrinsic irrelevant attribute rather than excellence of virtue or rightful office. Encodes the non-bijective Disputatio (3 OBJ, 1 SC, 0 RES, DirectResp OBJ_1..3)."
-/
theorem thm_II_II_q63_a3 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.q63_a3_honorRationeVirtutisAutOfficiiNonEstAcceptio ∧
    M.q63_a3_honorExCondicioneExtrinsecaEstAcceptio ∧
    M.q63_a3_speciesBoni = .honor ∧
    M.q63_a3_causaDebitaHonoris = .virtusEtOfficium ∧
    M.q63_a3_causaDebitaHonoris ≠ .condicioIrrelevans ∧
    disputatio_q63_a3 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, _, _, hQ63, hDisp, _⟩
  rcases hQ63 with ⟨_, _, _, _, _, _, _, _, _, h1, h2, hSp, hC, _⟩
  have hNe : M.q63_a3_causaDebitaHonoris ≠ .condicioIrrelevans := by
    rw [hC]; intro h; cases h
  exact ⟨hIP, h1, h2, hSp, hC, hNe,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "IustitiaParticularis", "Persona", "Ratio", "Vitium"]
@english_summary "Respect of persons occurs in judicial sentences when a judge departs from the merits of the cause to favor an irrelevant personal condition, corrupting both distributive and commutative justice and rendering the sentence iniquitous."
-/
theorem thm_II_II_q63_a4 (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    M.q63_a4_inIudiciisLocumHabetAcceptio ∧
    M.q63_a4_praeterMeritaCausaeEstPeccatum ∧
    M.q63_a4_corrompitDistributivamEtCommutativam ∧
    M.q63_a4_sententiaAcceptaEstIniquaEtPerversa ∧
    M.q63_a4_speciesBoni = .sententiaIudicialis ∧
    M.q63_a4_statusSententiae = .iudiciumIniquum ∧
    disputatio_q63_a4 M := by
  have hIP := resp_ip_0594 hB
  rcases hB with ⟨_, _, _, _, hQ63, hDisp, _⟩
  rcases hQ63 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h1, h2, h3, h4, hSp, hSt⟩
  exact ⟨hIP, h1, h2, h3, h4, hSp, hSt,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-! ### Non-Bijective Disputatio Landmark Theorems (6 Articles) -/

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "BonumCommune", "IustitiaParticularis"]
@english_summary "Certifies all 6 non-bijective Disputatio articles (q59.a1 many-to-many merged replies, q60.a5 DirectResp OBJ_3, q61.a3 0 RES DirectResp OBJ_1..3, q62.a3 shifted replies + DirectResp OBJ_1, q62.a4 shifted reply + DirectResp OBJ_1..2, q63.a3 0 RES DirectResp OBJ_1..3)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q59_a1 ∧
    M.estArticulusNonBijectivus id_II_II_q60_a5 ∧
    M.estArticulusNonBijectivus id_II_II_q61_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q62_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q62_a4 ∧
    M.estArticulusNonBijectivus id_II_II_q63_a3 ∧
    M.numResponsiones id_II_II_q60_a5 < M.numObiectiones id_II_II_q60_a5 ∧
    M.numResponsiones id_II_II_q61_a3 = 0 ∧
    M.numResponsiones id_II_II_q62_a3 < M.numObiectiones id_II_II_q62_a3 ∧
    M.numResponsiones id_II_II_q62_a4 < M.numObiectiones id_II_II_q62_a4 ∧
    M.numResponsiones id_II_II_q63_a3 = 0 := by
  have h59 := (thm_II_II_q59_a1 M hB).2.2.2.2.2.2.2.2.2
  have h60 := (thm_II_II_q60_a5 M hB).2.2.2.2.2.2.2.2
  have h61 := (thm_II_II_q61_a3 M hB).2.2.2.2.2
  have h62_3 := (thm_II_II_q62_a3 M hB).2.2.2.2.2
  have h62_4 := (thm_II_II_q62_a4 M hB).2.2.2.2.2
  have h63 := (thm_II_II_q63_a3 M hB).2.2.2.2.2.2
  refine ⟨h59.1, h60.1, h61.1, h62_3.1, h62_4.1, h63.1, ?_, h61.2.2.2.2.2.1, ?_, ?_, h63.2.2.2.2.2.1⟩
  · have := h60.2.2.2.1; have := h60.2.2.2.2.2.1; omega
  · have := h62_3.2.2.2.1; have := h62_3.2.2.2.2.2.1; omega
  · have := h62_4.2.2.2.1; have := h62_4.2.2.2.2.2.1; omega

/-! ### Mutant Refutation & Physics-Invariance Theorems -/

/--
@provenance st_id="II-II.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Simpliciter", "Vitium"]
@english_summary "Demonstrates that key doctrinal mutations (making injustice solely general, collapsing the just into retaliation simpliciter, or making restitution absolute necessity / distributive justice) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q59_Q63_DeIustitiaState) :
    (M.q59_a1_iniustitiaTantumGenerale → ¬ RespondeoBody M) ∧
    (M.q61_a4_iustumEstSimpliciterContrapassum → ¬ RespondeoBody M) ∧
    (M.q62_a1_restitutioEstActusDistributivae → ¬ RespondeoBody M) ∧
    (M.q62_a2_restitutioNecessariaAbsolute → ¬ RespondeoBody M) ∧
    (M.q60_a5_semperSecundumLitteramEtiamContraIus → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q59_a1 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q61_a4 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q62_a1 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q62_a2 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q60_a5 M hB).2.2.2.2.2.1 h

/--
@provenance st_id="II-II.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "IusNaturale", "Natura"]
@english_summary "Physics-invariance theorem (IP-PHYS-0591) certifying that any doctrinal proposition derived from RespondeoBody remains invariant under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q59_Q63_DeIustitiaState) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile → M.q62_a1_restitutioEstActusCommutativae) ∧
    (¬ C.corpusCaelesteIncorruptibile → M.q62_a1_restitutioEstActusCommutativae) ∧
    (C.motusOrbiumCaelestium → M.q62_a1_restitutioEstActusCommutativae) ∧
    (¬ C.motusOrbiumCaelestium → M.q62_a1_restitutioEstActusCommutativae) ∧
    (C.elementaQuattuorLocusNat → M.q62_a1_restitutioEstActusCommutativae) ∧
    (¬ C.elementaQuattuorLocusNat → M.q62_a1_restitutioEstActusCommutativae) :=
  (@invarians_cosmologia_de_iustitia C).ip_phys_0591_invarians_cosmologia
    M.q62_a1_restitutioEstActusCommutativae (thm_II_II_q62_a1 M hB).2.1

end FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia
