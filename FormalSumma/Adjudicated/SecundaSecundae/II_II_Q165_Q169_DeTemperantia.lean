import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q165_Q169_DeTemperantia

/-!
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Natura", "Virtus", "Vitium", "Motus", "Imperium", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRationis", "ActusHumanus", "UltimusFinis"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 165-169 (De tentatione primorum parentum, de studiositate, de curiositate, de modestia in exterioribus motibus et ludo, et de modestia in exteriori apparatu; 12 articles), integrating explicit ImplicitPremises (IP-1651..IP-1655) with PhysicalCosmology invariance and explicitly representing the 2 non-bijective Disputatio articles (II-II.q168.a3, II-II.q169.a2)."
-/
namespace FormalSumma.Adjudicated.II_II_Q165_Q169_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q165_Q169_DeTemperantia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or the `Sed Contra`. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Tripartite division of the parts of a moral virtue (`ST II-II, q. 48`; `q. 166, a. 2`). -/
inductive ParsVirtutis where
  | parsSubiectiva
  | parsIntegralis
  | parsPotentialis
  deriving DecidableEq, Repr

/-- Dual ordering of sensitive cognition (`ST II-II, q. 167, a. 2`). -/
inductive OrdinatioSensus where
  | adSustentationemCorporis
  | adCognitionemIntellectivam
  | adCuriositatemInordinatam
  deriving DecidableEq, Repr

/-- Moral severity of excess or defect in play and outward apparel (`ST II-II, q. 168, aa. 3-4`; `q. 169, a. 2`). -/
inductive GravitasPeccati where
  | licitumSecundumOrdinem
  | peccatumVeniale
  | peccatumMortale
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q165_a1 : ArticulusId := ⟨"II-II.q165.a1"⟩
def id_II_II_q165_a2 : ArticulusId := ⟨"II-II.q165.a2"⟩
def id_II_II_q166_a1 : ArticulusId := ⟨"II-II.q166.a1"⟩
def id_II_II_q166_a2 : ArticulusId := ⟨"II-II.q166.a2"⟩
def id_II_II_q167_a1 : ArticulusId := ⟨"II-II.q167.a1"⟩
def id_II_II_q167_a2 : ArticulusId := ⟨"II-II.q167.a2"⟩
def id_II_II_q168_a1 : ArticulusId := ⟨"II-II.q168.a1"⟩
def id_II_II_q168_a2 : ArticulusId := ⟨"II-II.q168.a2"⟩
def id_II_II_q168_a3 : ArticulusId := ⟨"II-II.q168.a3"⟩
def id_II_II_q168_a4 : ArticulusId := ⟨"II-II.q168.a4"⟩
def id_II_II_q169_a1 : ArticulusId := ⟨"II-II.q169.a1"⟩
def id_II_II_q169_a2 : ArticulusId := ⟨"II-II.q169.a2"⟩

def ratio_PrioritasTentationisSensibilis : Ratio := ⟨"prioritasTentationisSensibilis"⟩
def ratio_Studiositas                    : Ratio := ⟨"studiositas"⟩
def ratio_CognitioIpsa                   : Ratio := ⟨"cognitioIpsa"⟩
def ratio_AppetitusCognitionis           : Ratio := ⟨"appetitusCognitionis"⟩
def ratio_StudiositasCircaTactum         : Ratio := ⟨"studiositasCircaDelectationesTactus"⟩
def ratio_CognitioVeritatis              : Ratio := ⟨"cognitioVeritatis"⟩
def ratio_OrnatusMulierumPeccatumMortale : Ratio := ⟨"ornatusMulierumPeccatumMortale"⟩

/-! ### Canonical Domain State (`II_II_Q165_Q169_DeTemperantiaState`) -/

/--
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Natura", "Virtus", "Vitium", "Motus", "Imperium", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "MediumRationis", "ActusHumanus"]
@english_summary "Open, clean record state for ST II-II qq. 165-169 unifying explicit ImplicitPremises (IP-1651..IP-1655), Kernel contracts, atomic doctrinal Prop fields for all 12 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the many-to-many Disputatio resolution graph including Sed Contra qualification."
-/
structure II_II_Q165_Q169_DeTemperantiaState where
  -- Explicit unstated bridge premises (IP-1651..IP-1655; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q165_Q169_DeTemperantia.ImplicitPremisesII_II_Q165_Q169_DeTemperantia

  -- Kernel structural interfaces
  ordoModalis                : OrdoModalis
  qualPrioritasTentationis   : QualifiedPred Ratio CausalitasModus
  distStudiositasCognitio    : DistinctioReEtRatione Ratio
  qualStudiositasTactus      : QualifiedPred Ratio CausalitasModus
  qualCuriositasVeritatis    : QualifiedPred Ratio CausalitasModus
  qualOrnatusMulierum        : QualifiedPred Ratio CausalitasModus
  mediumStudiositatis        : MediumVirtutis
  mediumEutrapeliae          : MediumVirtutis
  mediumApparatus            : MediumVirtutis
  genusActusTentati          : GenusActus
  genusActusMotuum           : GenusActus
  gradusTentatoris           : GradusEntis
  gradusHominis              : GradusEntis
  gradusBrutorum             : GradusEntis

  -- Quaestio 165: De tentatione primorum parentum (2 articles)
  q165_a1_conveniensPermittereTentationem       : Prop
  q165_a1_sapientiaDivinaDisponitOmniaSuaviter  : Prop
  q165_a1_persuasioExternaSineCoactione         : Prop
  q165_a1_ordinaturAdMeritumVictoriaeEtProbationem : Prop
  q165_a1_diabolusCogitVoluntatemHominis        : Prop

  q165_a2_modusEtOrdoTentationisConveniens      : Prop
  q165_a2_homoCompositusExDupliciNatura         : Prop
  q165_a2_duplexIncitamentumSensibileEtIntelligibile : Prop
  q165_a2_ordoAMuliereAdVirumSecundumExecutionem : Prop
  q165_a2_tentatioSineDupliciNaturaEtPersuasione : Prop

  -- Quaestio 166: De studiositate (2 articles)
  q166_a1_materiaPropriaEstAppetitusCognitionis : Prop
  q166_a1_studiumEstVehemensApplicatioMentis    : Prop
  q166_a1_appetitusMovetPotentiamCognitivam     : Prop
  q166_a1_studiositasCircaIpsamSpeculationem    : Prop

  q166_a2_studiositasEstParsTemperantiae        : Prop
  q166_a2_moderaturMotusAppetitusNaturalisSciendi : Prop
  q166_a2_annectiturUtParsPotentialisModestia   : Prop
  q166_a2_parsStudiositatis                     : ParsVirtutis
  q166_a2_studiositasEstParsIustitiaeVelNullaPars : Prop

  -- Quaestio 167: De curiositate (2 articles)
  q167_a1_curiositasInCognitioneIntellectiva    : Prop
  q167_a1_cognitioVeritatisPerSeBona            : Prop
  q167_a1_vitiumEstPerAccidensExInordinatoAppetitu : Prop
  q167_a1_superbiaNegligentiaIllicitaEtNonRelatioAdDeum : Prop
  q167_a1_cognitioVeritatisEstPerSeMala         : Prop

  q167_a2_curiositasInCognitioneSensitiva       : Prop
  q167_a2_sensitivaOrdinaturAdSustentationemEtVeritatem : Prop
  q167_a2_vitiosaQuandoNonReferturAdFinemHonestum : Prop
  q167_a2_ordinatioSustentationis               : OrdinatioSensus
  q167_a2_ordinatioVeritatis                    : OrdinatioSensus
  q167_a2_curiositasSensitivaImpossibilis       : Prop

  -- Quaestio 168: De modestia in exterioribus motibus corporis et ludo (4 articles)
  q168_a1_virtusEtVitiumInMotibusExterioribus   : Prop
  q168_a1_motusExterioresSubImperioRationis     : Prop
  q168_a1_signaInteriorisDispositionisEtDecorum : Prop
  q168_a1_motusCorporisExtraOrdinationemRationis : Prop

  q168_a2_virtusEutrapeliaCircaActionesLudi     : Prop
  q168_a2_animaIndigetQuietePropterFinitamVirtutem : Prop
  q168_a2_ludusModeraturSecundumCircumstantiasEtRationem : Prop
  q168_a2_omnisLudusEstIllicitusEtSineVirtute   : Prop

  q168_a3_peccatumExExcessuLudi                 : Prop
  q168_a3_superfluumExceditRegulamRationis      : Prop
  q168_a3_excessusMortalisQuandoContraCaritatem : Prop
  q168_a3_excessusVenialisSineGraveDamno        : Prop
  q168_a3_gravitasExcessusInordinatiLudi        : GravitasPeccati
  q168_a3_gravitasExcessusContraCaritatem       : GravitasPeccati
  q168_a3_nullumPeccatumInExcessuLudi           : Prop

  q168_a4_peccatumExDefectuLudiDuritia          : Prop
  q168_a4_contraRationemEsseOnerosumAliis       : Prop
  q168_a4_defectusMinusGravisSimpliciterExcessu : Prop
  q168_a4_defectusLudiNunquamEstPeccatum        : Prop

  -- Quaestio 169: De modestia in exteriori apparatu (2 articles)
  q169_a1_virtusEtVitiumCircaExterioremApparatum : Prop
  q169_a1_inRebusExterioribusNullumVitiumSedInUsu : Prop
  q169_a1_moderatioSecundumConditionemEtConsuetudinem : Prop
  q169_a1_defectusPerNegligentiamAutVanaGloriaSqualoris : Prop
  q169_a1_resExterioresHabentVitiumInSeipsis    : Prop

  q169_a2_ornatusMulierumNonSemperPeccatumMortale : Prop
  q169_a2_licitusOrdinatusAdStatumEtModestamConsuetudinem : Prop
  q169_a2_mortalisExIntentioneProvocandiLibidinemAutSuperbia : Prop
  q169_a2_venialisExLeuitateSineGraviInordinatione : Prop
  q169_a2_gravitasOrdnatusOrdinati            : GravitasPeccati
  q169_a2_gravitasOrdnatusExLeuitate            : GravitasPeccati
  q169_a2_gravitasOrdnatusProvocantisLibidinem : GravitasPeccati
  q169_a2_ornatusMulierumSemperPeccatumMortale  : Prop

  -- Many-to-many Disputatio resolution topology (2 non-bijective articles: q168.a3, q169.a2)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra           : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (10 Bijective, 2 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q165.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q165_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q165_a1 ∧
  M.numObiectiones id_II_II_q165_a1 = 3 ∧
  M.numSedContra id_II_II_q165_a1 = 1 ∧
  M.numResponsiones id_II_II_q165_a1 = 3 ∧
  M.resolvit id_II_II_q165_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q165_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q165_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q165.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q165_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q165_a2 ∧
  M.numObiectiones id_II_II_q165_a2 = 4 ∧
  M.numSedContra id_II_II_q165_a2 = 1 ∧
  M.numResponsiones id_II_II_q165_a2 = 4 ∧
  M.resolvit id_II_II_q165_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q165_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q165_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q165_a2 4 4 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q166.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q166_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q166_a1 ∧
  M.numObiectiones id_II_II_q166_a1 = 3 ∧
  M.numSedContra id_II_II_q166_a1 = 1 ∧
  M.numResponsiones id_II_II_q166_a1 = 3 ∧
  M.resolvit id_II_II_q166_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q166_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q166_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q166.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q166_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q166_a2 ∧
  M.numObiectiones id_II_II_q166_a2 = 3 ∧
  M.numSedContra id_II_II_q166_a2 = 1 ∧
  M.numResponsiones id_II_II_q166_a2 = 3 ∧
  M.resolvit id_II_II_q166_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q166_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q166_a2 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q167.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q167_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q167_a1 ∧
  M.numObiectiones id_II_II_q167_a1 = 3 ∧
  M.numSedContra id_II_II_q167_a1 = 1 ∧
  M.numResponsiones id_II_II_q167_a1 = 3 ∧
  M.resolvit id_II_II_q167_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q167_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q167_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q167.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q167_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q167_a2 ∧
  M.numObiectiones id_II_II_q167_a2 = 3 ∧
  M.numSedContra id_II_II_q167_a2 = 1 ∧
  M.numResponsiones id_II_II_q167_a2 = 3 ∧
  M.resolvit id_II_II_q167_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q167_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q167_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q168.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q168_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q168_a1 ∧
  M.numObiectiones id_II_II_q168_a1 = 4 ∧
  M.numSedContra id_II_II_q168_a1 = 1 ∧
  M.numResponsiones id_II_II_q168_a1 = 4 ∧
  M.resolvit id_II_II_q168_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q168_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q168_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q168_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q168.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q168_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q168_a2 ∧
  M.numObiectiones id_II_II_q168_a2 = 3 ∧
  M.numSedContra id_II_II_q168_a2 = 1 ∧
  M.numResponsiones id_II_II_q168_a2 = 3 ∧
  M.resolvit id_II_II_q168_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q168_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q168_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q168.a3` (3 OBJ, 1 SC, 3 RES; `RES_3` resolves `OBJ_1`, `OBJ_2`, and `OBJ_3`). -/
def disputatio_q168_a3 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q168_a3 ∧
  M.numObiectiones id_II_II_q168_a3 = 3 ∧
  M.numSedContra id_II_II_q168_a3 = 1 ∧
  M.numResponsiones id_II_II_q168_a3 = 3 ∧
  M.resolvit id_II_II_q168_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q168_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q168_a3 3 1 .refutedPremise ∧
  M.resolvit id_II_II_q168_a3 3 2 .refutedPremise ∧
  M.resolvit id_II_II_q168_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q168.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q168_a4 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q168_a4 ∧
  M.numObiectiones id_II_II_q168_a4 = 3 ∧
  M.numSedContra id_II_II_q168_a4 = 1 ∧
  M.numResponsiones id_II_II_q168_a4 = 3 ∧
  M.resolvit id_II_II_q168_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q168_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q168_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q169.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q169_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q169_a1 ∧
  M.numObiectiones id_II_II_q169_a1 = 3 ∧
  M.numSedContra id_II_II_q169_a1 = 1 ∧
  M.numResponsiones id_II_II_q169_a1 = 3 ∧
  M.resolvit id_II_II_q169_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q169_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q169_a1 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q169.a2` (3 OBJ, 1 SC, 4 RES; `RES_4` qualifies `SC_1` via `QUALIFIED_SED_CONTRA`). -/
def disputatio_q169_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q169_a2 ∧
  M.numObiectiones id_II_II_q169_a2 = 3 ∧
  M.numSedContra id_II_II_q169_a2 = 1 ∧
  M.numResponsiones id_II_II_q169_a2 = 4 ∧
  M.resolvit id_II_II_q169_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q169_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q169_a2 3 3 .refutedPremise ∧
  M.resolvitSedContra id_II_II_q169_a2 4 1 .qualifiedSedContra

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1651..IP-1655`). -/
def implicitPremisesBundle (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.ip.ip_1651_providentia_tentationis_et_natura_duplex ∧
  M.ip.ip_1652_appetitus_cognitionis_et_annexio_temperantiae ∧
  M.ip.ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae ∧
  M.ip.ip_1654_imperium_motuum_quies_animae_et_eutrapelia ∧
  M.ip.ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio

/-- `II-II.q165.a1` clause: God's wisdom fittingly permitted the devil to tempt man externally by persuasion without compulsion. -/
def clause_q165_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.gradusTentatoris = .substantiaSeparataAngelus ∧
  M.gradusHominis = .substantiaCompositaRationalis ∧
  M.genusActusTentati = .actusHumanus ∧
  M.q165_a1_conveniensPermittereTentationem ∧
  M.q165_a1_sapientiaDivinaDisponitOmniaSuaviter ∧
  M.q165_a1_persuasioExternaSineCoactione ∧
  M.q165_a1_ordinaturAdMeritumVictoriaeEtProbationem ∧
  ¬ M.q165_a1_diabolusCogitVoluntatemHominis ∧
  M.ordoModalis.conveniens M.q165_a1_conveniensPermittereTentationem ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q165_a1_conveniensPermittereTentationem ∧
  disputatio_q165_a1 M

/-- `II-II.q165.a2` clause: man's twofold intellective and sensitive nature grounds the twofold order of the first temptation. -/
def clause_q165_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q165_a2_modusEtOrdoTentationisConveniens ∧
  M.q165_a2_homoCompositusExDupliciNatura ∧
  M.q165_a2_duplexIncitamentumSensibileEtIntelligibile ∧
  M.q165_a2_ordoAMuliereAdVirumSecundumExecutionem ∧
  ¬ M.q165_a2_tentatioSineDupliciNaturaEtPersuasione ∧
  ¬ M.qualPrioritasTentationis.simpliciter ratio_PrioritasTentationisSensibilis ∧
  M.qualPrioritasTentationis.secundumQuid .perAccidens ratio_PrioritasTentationisSensibilis ∧
  disputatio_q165_a2 M

/-- `II-II.q166.a1` clause: *studiositas* has as its proper matter not knowledge itself, but the desire and *motus appetitus* toward knowledge. -/
def clause_q166_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q166_a1_materiaPropriaEstAppetitusCognitionis ∧
  M.q166_a1_studiumEstVehemensApplicatioMentis ∧
  M.q166_a1_appetitusMovetPotentiamCognitivam ∧
  ¬ M.q166_a1_studiositasCircaIpsamSpeculationem ∧
  M.distStudiositasCognitio.idemRe ratio_Studiositas ratio_Studiositas ∧
  M.distStudiositasCognitio.differensRatione ratio_CognitioIpsa ratio_AppetitusCognitionis ∧
  disputatio_q166_a1 M

/-- `II-II.q166.a2` clause: *studiositas* is a potential part (*modestia*) of `Temperantia` moderating the natural desire to know by `MediumRationis`. -/
def clause_q166_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q166_a2_studiositasEstParsTemperantiae ∧
  M.q166_a2_moderaturMotusAppetitusNaturalisSciendi ∧
  M.q166_a2_annectiturUtParsPotentialisModestia ∧
  M.q166_a2_parsStudiositatis = .parsPotentialis ∧
  M.mediumStudiositatis = .mediumRationis ∧
  ¬ M.q166_a2_studiositasEstParsIustitiaeVelNullaPars ∧
  ¬ M.qualStudiositasTactus.simpliciter ratio_StudiositasCircaTactum ∧
  M.qualStudiositasTactus.secundumQuid .perAccidens ratio_StudiositasCircaTactum ∧
  disputatio_q166_a2 M

/-- `II-II.q167.a1` clause: intellective *curiositas* is vicious not *per se* in truth itself, but *per accidens* through inordinate appetite or circumstance. -/
def clause_q167_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q167_a1_curiositasInCognitioneIntellectiva ∧
  M.q167_a1_cognitioVeritatisPerSeBona ∧
  M.q167_a1_vitiumEstPerAccidensExInordinatoAppetitu ∧
  M.q167_a1_superbiaNegligentiaIllicitaEtNonRelatioAdDeum ∧
  ¬ M.q167_a1_cognitioVeritatisEstPerSeMala ∧
  ¬ M.qualCuriositasVeritatis.simpliciter ratio_CognitioVeritatis ∧
  M.qualCuriositasVeritatis.secundumQuid .perAccidens ratio_CognitioVeritatis ∧
  disputatio_q167_a1 M

/-- `II-II.q167.a2` clause: sensitive cognition is ordered to bodily sustenance (common to brutes) and intellective truth (proper to rational man), becoming curious when unreferred to an honest end. -/
def clause_q167_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.gradusBrutorum = .substantiaCorporeaBruta ∧
  M.q167_a2_curiositasInCognitioneSensitiva ∧
  M.q167_a2_sensitivaOrdinaturAdSustentationemEtVeritatem ∧
  M.q167_a2_vitiosaQuandoNonReferturAdFinemHonestum ∧
  M.q167_a2_ordinatioSustentationis = .adSustentationemCorporis ∧
  M.q167_a2_ordinatioVeritatis = .adCognitionemIntellectivam ∧
  ¬ M.q167_a2_curiositasSensitivaImpossibilis ∧
  disputatio_q167_a2 M

/-- `II-II.q168.a1` clause: outward bodily movements commanded by `Ratio` admit moral virtue and vice as signs of interior disposition. -/
def clause_q168_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.genusActusMotuum = .actusHumanus ∧
  M.q168_a1_virtusEtVitiumInMotibusExterioribus ∧
  M.q168_a1_motusExterioresSubImperioRationis ∧
  M.q168_a1_signaInteriorisDispositionisEtDecorum ∧
  ¬ M.q168_a1_motusCorporisExtraOrdinationemRationis ∧
  disputatio_q168_a1 M

/-- `II-II.q168.a2` clause: because finite human power requires psychical relaxation (*quies animae*), the virtue of *eutrapelia* governs play according to `MediumRationis`. -/
def clause_q168_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.mediumEutrapeliae = .mediumRationis ∧
  M.q168_a2_virtusEutrapeliaCircaActionesLudi ∧
  M.q168_a2_animaIndigetQuietePropterFinitamVirtutem ∧
  M.q168_a2_ludusModeraturSecundumCircumstantiasEtRationem ∧
  ¬ M.q168_a2_omnisLudusEstIllicitusEtSineVirtute ∧
  M.ordoModalis.conveniens M.q168_a2_virtusEutrapeliaCircaActionesLudi ∧
  M.ordoModalis.possibile M.q168_a2_virtusEutrapeliaCircaActionesLudi ∧
  disputatio_q168_a2 M

/-- `II-II.q168.a3` clause: excess in play deviates from `MediumRationis`, remaining venial in mere levity and becoming mortal when contrary to charity. -/
def clause_q168_a3 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q168_a3_peccatumExExcessuLudi ∧
  M.q168_a3_superfluumExceditRegulamRationis ∧
  M.q168_a3_excessusMortalisQuandoContraCaritatem ∧
  M.q168_a3_excessusVenialisSineGraveDamno ∧
  M.q168_a3_gravitasExcessusInordinatiLudi = .peccatumVeniale ∧
  M.q168_a3_gravitasExcessusContraCaritatem = .peccatumMortale ∧
  ¬ M.q168_a3_nullumPeccatumInExcessuLudi ∧
  disputatio_q168_a3 M

/-- `II-II.q168.a4` clause: defect of mirth (*duritia*) sins against reason by making a man burdensome to others, though less gravely *simpliciter* than excess. -/
def clause_q168_a4 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q168_a4_peccatumExDefectuLudiDuritia ∧
  M.q168_a4_contraRationemEsseOnerosumAliis ∧
  M.q168_a4_defectusMinusGravisSimpliciterExcessu ∧
  ¬ M.q168_a4_defectusLudiNunquamEstPeccatum ∧
  disputatio_q168_a4 M

/-- `II-II.q169.a1` clause: outward apparel has no vice in itself; virtue and vice arise from ordinate or immoderate human use by excess or defect. -/
def clause_q169_a1 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.mediumApparatus = .mediumRationis ∧
  M.q169_a1_virtusEtVitiumCircaExterioremApparatum ∧
  M.q169_a1_inRebusExterioribusNullumVitiumSedInUsu ∧
  M.q169_a1_moderatioSecundumConditionemEtConsuetudinem ∧
  M.q169_a1_defectusPerNegligentiamAutVanaGloriaSqualoris ∧
  ¬ M.q169_a1_resExterioresHabentVitiumInSeipsis ∧
  disputatio_q169_a1 M

/-- `II-II.q169.a2` clause: female adornment is not *simpliciter* mortal sin, distinguishing ordinate state-appropriate use, venial levity, and mortal provocation of lust or pride. -/
def clause_q169_a2 (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  M.q169_a2_ornatusMulierumNonSemperPeccatumMortale ∧
  M.q169_a2_licitusOrdinatusAdStatumEtModestamConsuetudinem ∧
  M.q169_a2_mortalisExIntentioneProvocandiLibidinemAutSuperbia ∧
  M.q169_a2_venialisExLeuitateSineGraviInordinatione ∧
  M.q169_a2_gravitasOrdnatusOrdinati = .licitumSecundumOrdinem ∧
  M.q169_a2_gravitasOrdnatusExLeuitate = .peccatumVeniale ∧
  M.q169_a2_gravitasOrdnatusProvocantisLibidinem = .peccatumMortale ∧
  ¬ M.q169_a2_ornatusMulierumSemperPeccatumMortale ∧
  ¬ M.qualOrnatusMulierum.simpliciter ratio_OrnatusMulierumPeccatumMortale ∧
  M.qualOrnatusMulierum.secundumQuid .perAccidens ratio_OrnatusMulierumPeccatumMortale ∧
  disputatio_q169_a2 M

/-- Conjunction of all 12 Disputatio resolution predicates (10 bijective, 2 non-bijective). -/
def DisputatioSoundness (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  disputatio_q165_a1 M ∧ disputatio_q165_a2 M ∧
  disputatio_q166_a1 M ∧ disputatio_q166_a2 M ∧
  disputatio_q167_a1 M ∧ disputatio_q167_a2 M ∧
  disputatio_q168_a1 M ∧ disputatio_q168_a2 M ∧
  disputatio_q168_a3 M ∧ disputatio_q168_a4 M ∧
  disputatio_q169_a1 M ∧ disputatio_q169_a2 M

/-- Restrictive adjudicated body for `II_II_Q165_Q169_DeTemperantia`, conjoining all 12 article
    doctrines, explicit `ImplicitPremises` (`IP-1651..IP-1655`), and full `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q165_Q169_DeTemperantiaState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q165_a1 M ∧
  clause_q165_a2 M ∧
  clause_q166_a1 M ∧
  clause_q166_a2 M ∧
  clause_q167_a1 M ∧
  clause_q167_a2 M ∧
  clause_q168_a1 M ∧
  clause_q168_a2 M ∧
  clause_q168_a3 M ∧
  clause_q168_a4 M ∧
  clause_q169_a1 M ∧
  clause_q169_a2 M

/-! ### Quaestio 165: De Tentatione Primorum Parentum (2 Articles) -/

/--
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Natura", "Virtus", "ActusHumanus"]
@english_summary "Divine wisdom orders all things sweetly according to each creature's nature; hence it was fittingly permitted (conveniens without absolute necessity) for the devil to tempt man externally by persuasion without coercing free will, for the merit of victory and trial of virtue (IP-1651)."
-/
theorem thm_II_II_q165_a1 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.gradusTentatoris = .substantiaSeparataAngelus ∧
    M.gradusHominis = .substantiaCompositaRationalis ∧
    M.gradusTentatoris ≠ M.gradusHominis ∧
    M.genusActusTentati = .actusHumanus ∧
    M.q165_a1_conveniensPermittereTentationem ∧
    M.q165_a1_sapientiaDivinaDisponitOmniaSuaviter ∧
    M.q165_a1_persuasioExternaSineCoactione ∧
    M.q165_a1_ordinaturAdMeritumVictoriaeEtProbationem ∧
    ¬ M.q165_a1_diabolusCogitVoluntatemHominis ∧
    M.ordoModalis.conveniens M.q165_a1_conveniensPermittereTentationem ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q165_a1_conveniensPermittereTentationem ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q165_a1 M := by
  rcases hB with ⟨hIP, hQ165_1, _⟩
  rcases hQ165_1 with ⟨hGT, hGH, hGA, h1, h2, h3, h4, hNot, hConv, hNAbs, hDisp⟩
  have hBridge := M.ip.bridge_ip_1651_providentia_et_natura hIP.1
  have hNeGrad : M.gradusTentatoris ≠ M.gradusHominis := by
    rw [hGT, hGH]
    exact hBridge.2.1
  exact ⟨hGT, hGH, hNeGrad, hGA, h1, h2, h3, h4, hNot, hConv, hNAbs, hBridge.2.2, hDisp⟩

/--
@provenance st_id="II-II.q165.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Conveniens", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Because man is composed of a twofold nature, intellective and sensitive, the devil fittingly employed a twofold incentive in the first temptation, proceeding in execution from external sensible inducement and woman to inward rational consent (prior secundum quid in execution, though pride is prior simpliciter in intention) (IP-1651)."
-/
theorem thm_II_II_q165_a2 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q165_a2_modusEtOrdoTentationisConveniens ∧
    M.q165_a2_homoCompositusExDupliciNatura ∧
    M.q165_a2_duplexIncitamentumSensibileEtIntelligibile ∧
    M.q165_a2_ordoAMuliereAdVirumSecundumExecutionem ∧
    ¬ M.q165_a2_tentatioSineDupliciNaturaEtPersuasione ∧
    ¬ M.qualPrioritasTentationis.simpliciter ratio_PrioritasTentationisSensibilis ∧
    M.qualPrioritasTentationis.secundumQuid .perAccidens ratio_PrioritasTentationisSensibilis ∧
    disputatio_q165_a2 M := by
  rcases hB with ⟨_, _, hQ165_2, _⟩
  rcases hQ165_2 with ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩

/-! ### Quaestio 166: De Studiositate (2 Articles) -/

/--
@provenance st_id="II-II.q166.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "IdemRe", "DifferensRatione"]
@english_summary "Study denotes keen application of the mind moved by appetite; hence the proper matter of studiousness is not the cognitive act of knowledge itself, but the desire and movement of appetite toward acquiring knowledge (IP-1652)."
-/
theorem thm_II_II_q166_a1 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q166_a1_materiaPropriaEstAppetitusCognitionis ∧
    M.q166_a1_studiumEstVehemensApplicatioMentis ∧
    M.q166_a1_appetitusMovetPotentiamCognitivam ∧
    ¬ M.q166_a1_studiositasCircaIpsamSpeculationem ∧
    M.distStudiositasCognitio.idemRe ratio_Studiositas ratio_Studiositas ∧
    M.distStudiositasCognitio.differensRatione ratio_CognitioIpsa ratio_AppetitusCognitionis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    disputatio_q166_a1 M := by
  rcases hB with ⟨hIP, _, _, hQ166_1, _⟩
  rcases hQ166_1 with ⟨h1, h2, h3, hNot, hIdem, hDiff, hDisp⟩
  have hBridge := M.ip.bridge_ip_1652_studiositas_et_temperantia hIP.2.1
  exact ⟨h1, h2, h3, hNot, hIdem, hDiff, hBridge.2.1, hDisp⟩

/--
@provenance st_id="II-II.q166.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Motus", "MediumRationis", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Studiousness is annexed to temperance as a potential part (under modesty), moderating by a rational mean the natural human desire to know against excessive curiosity and bodily sluggishness, though differing secundum quid from temperance's principal matter in pleasures of touch (IP-1652)."
-/
theorem thm_II_II_q166_a2 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q166_a2_studiositasEstParsTemperantiae ∧
    M.q166_a2_moderaturMotusAppetitusNaturalisSciendi ∧
    M.q166_a2_annectiturUtParsPotentialisModestia ∧
    M.q166_a2_parsStudiositatis = .parsPotentialis ∧
    M.q166_a2_parsStudiositatis ≠ .parsSubiectiva ∧
    M.mediumStudiositatis = .mediumRationis ∧
    M.mediumStudiositatis ≠ .mediumRei ∧
    ¬ M.q166_a2_studiositasEstParsIustitiaeVelNullaPars ∧
    ¬ M.qualStudiositasTactus.simpliciter ratio_StudiositasCircaTactum ∧
    M.qualStudiositasTactus.secundumQuid .perAccidens ratio_StudiositasCircaTactum ∧
    disputatio_q166_a2 M := by
  rcases hB with ⟨hIP, _, _, _, hQ166_2, _⟩
  rcases hQ166_2 with ⟨h1, h2, h3, hPart, hMed, hNot, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1652_studiositas_et_temperantia hIP.2.1
  have hNePart : M.q166_a2_parsStudiositatis ≠ .parsSubiectiva := by
    rw [hPart]; intro h; cases h
  have hNeMed : M.mediumStudiositatis ≠ .mediumRei := by
    rw [hMed]
    exact fun h => hBridge.2.1 h.symm
  exact ⟨h1, h2, h3, hPart, hNePart, hMed, hNeMed, hNot, hNS, hSec, hDisp⟩

/-! ### Quaestio 167: De Curiositate (2 Articles) -/

/--
@provenance st_id="II-II.q167.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "UltimusFinis"]
@english_summary "Knowledge of truth is per se good; hence the vice of curiosity in intellective cognition lies per accidens in an inordinate appetite or circumstance—pride, neglecting obligatory study, illicit sources, or failing to refer creatures to God (IP-1653)."
-/
theorem thm_II_II_q167_a1 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q167_a1_curiositasInCognitioneIntellectiva ∧
    M.q167_a1_cognitioVeritatisPerSeBona ∧
    M.q167_a1_vitiumEstPerAccidensExInordinatoAppetitu ∧
    M.q167_a1_superbiaNegligentiaIllicitaEtNonRelatioAdDeum ∧
    ¬ M.q167_a1_cognitioVeritatisEstPerSeMala ∧
    ¬ M.qualCuriositasVeritatis.simpliciter ratio_CognitioVeritatis ∧
    M.qualCuriositasVeritatis.secundumQuid .perAccidens ratio_CognitioVeritatis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q167_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, hQ167_1, _⟩
  rcases hQ167_1 with ⟨h1, h2, h3, h4, hNot, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1653_curiositas_et_sensus hIP.2.2.1
  exact ⟨h1, h2, h3, h4, hNot, hNS, hSec, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q167.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Natura", "Ratio"]
@english_summary "Sensitive knowledge is ordered both to bodily sustenance (common to brutes) and to intellective truth (proper to rational man); hence sensitive curiosity is a vice when unreferred to a useful or honest end, ministering to lust, vanity, or distraction (IP-1653)."
-/
theorem thm_II_II_q167_a2 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.gradusBrutorum = .substantiaCorporeaBruta ∧
    M.gradusHominis ≠ M.gradusBrutorum ∧
    M.q167_a2_curiositasInCognitioneSensitiva ∧
    M.q167_a2_sensitivaOrdinaturAdSustentationemEtVeritatem ∧
    M.q167_a2_vitiosaQuandoNonReferturAdFinemHonestum ∧
    M.q167_a2_ordinatioSustentationis ≠ M.q167_a2_ordinatioVeritatis ∧
    ¬ M.q167_a2_curiositasSensitivaImpossibilis ∧
    disputatio_q167_a2 M := by
  rcases hB with ⟨hIP, hQ165_1, _, _, _, _, hQ167_2, _⟩
  rcases hQ167_2 with ⟨hGB, h1, h2, h3, hOS, hOV, hNot, hDisp⟩
  have hGH := hQ165_1.2.1
  have hBridge := M.ip.bridge_ip_1653_curiositas_et_sensus hIP.2.2.1
  have hNeGrad : M.gradusHominis ≠ M.gradusBrutorum := by
    rw [hGH, hGB]
    exact hBridge.2
  have hNeOrd : M.q167_a2_ordinatioSustentationis ≠ M.q167_a2_ordinatioVeritatis := by
    rw [hOS, hOV]; intro h; cases h
  exact ⟨hGB, hNeGrad, h1, h2, h3, hNeOrd, hNot, hDisp⟩

/-! ### Quaestio 168: De Modestia in Exterioribus Motibus et Ludo (4 Articles) -/

/--
@provenance st_id="II-II.q168.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "Motus", "Imperium", "Ratio", "ActusHumanus"]
@english_summary "Moral virtue orders human things through reason; because outward bodily movements are commanded by reason (actus humanus) and signify interior disposition, they admit both virtue and vice (IP-1654)."
-/
theorem thm_II_II_q168_a1 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.genusActusMotuum = .actusHumanus ∧
    M.q168_a1_virtusEtVitiumInMotibusExterioribus ∧
    M.q168_a1_motusExterioresSubImperioRationis ∧
    M.q168_a1_signaInteriorisDispositionisEtDecorum ∧
    ¬ M.q168_a1_motusCorporisExtraOrdinationemRationis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q168_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, hQ168_1, _⟩
  rcases hQ168_1 with ⟨hGA, h1, h2, h3, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1654_eutrapelia_et_motus hIP.2.2.2.1
  exact ⟨hGA, h1, h2, h3, hNot, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q168.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "MediumRationis", "Conveniens"]
@english_summary "Because finite human power cannot sustain continuous labor, the soul needs psychical rest (quies animae) through becoming play moderated by reason under the virtue of eutrapelia (IP-1654)."
-/
theorem thm_II_II_q168_a2 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.mediumEutrapeliae = .mediumRationis ∧
    M.mediumEutrapeliae ≠ .mediumRei ∧
    M.q168_a2_virtusEutrapeliaCircaActionesLudi ∧
    M.q168_a2_animaIndigetQuietePropterFinitamVirtutem ∧
    M.q168_a2_ludusModeraturSecundumCircumstantiasEtRationem ∧
    ¬ M.q168_a2_omnisLudusEstIllicitusEtSineVirtute ∧
    M.ordoModalis.conveniens M.q168_a2_virtusEutrapeliaCircaActionesLudi ∧
    M.ordoModalis.possibile M.q168_a2_virtusEutrapeliaCircaActionesLudi ∧
    disputatio_q168_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, hQ168_2, _⟩
  rcases hQ168_2 with ⟨hMed, h1, h2, h3, hNot, hConv, hPoss, hDisp⟩
  have hBridge := M.ip.bridge_ip_1654_eutrapelia_et_motus hIP.2.2.2.1
  have hNeMed : M.mediumEutrapeliae ≠ .mediumRei := by
    rw [hMed]
    exact fun h => hBridge.2.1 h.symm
  exact ⟨hMed, hNeMed, h1, h2, h3, hNot, hConv, hPoss, hDisp⟩

/--
@provenance st_id="II-II.q168.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "MediumRationis", "PeccatumVeniale", "PeccatumMortale"]
@english_summary "In things dirigible by reason, excess goes beyond the rule of reason; excess in play is sinful—venial when merely inordinate without grave harm, and mortal when contrary to charity by indecent species or grave neglect of duty (IP-1654). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 3 RES; RES_3 resolves OBJ_1, OBJ_2, and OBJ_3)."
-/
theorem thm_II_II_q168_a3 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q168_a3_peccatumExExcessuLudi ∧
    M.q168_a3_superfluumExceditRegulamRationis ∧
    M.q168_a3_excessusMortalisQuandoContraCaritatem ∧
    M.q168_a3_excessusVenialisSineGraveDamno ∧
    M.q168_a3_gravitasExcessusInordinatiLudi = .peccatumVeniale ∧
    M.q168_a3_gravitasExcessusContraCaritatem = .peccatumMortale ∧
    M.q168_a3_gravitasExcessusInordinatiLudi ≠ M.q168_a3_gravitasExcessusContraCaritatem ∧
    ¬ M.q168_a3_nullumPeccatumInExcessuLudi ∧
    M.estArticulusNonBijectivus id_II_II_q168_a3 ∧
    disputatio_q168_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, hQ168_3, _⟩
  rcases hQ168_3 with ⟨h1, h2, h3, h4, hGV, hGM, hNot, hDisp⟩
  have hNeGrav : M.q168_a3_gravitasExcessusInordinatiLudi ≠ M.q168_a3_gravitasExcessusContraCaritatem := by
    rw [hGV, hGM]; intro h; cases h
  exact ⟨h1, h2, h3, h4, hGV, hGM, hNeGrav, hNot, hDisp.1, hDisp⟩

/--
@provenance st_id="II-II.q168.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Vitium", "Simpliciter"]
@english_summary "Whatever is against reason in human affairs is vicious; hence lack of mirth (duritia), which makes a man burdensome to others and hinders due refreshment, is a sin, though less grave simpliciter than excess since play is merely medicinal (IP-1654)."
-/
theorem thm_II_II_q168_a4 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q168_a4_peccatumExDefectuLudiDuritia ∧
    M.q168_a4_contraRationemEsseOnerosumAliis ∧
    M.q168_a4_defectusMinusGravisSimpliciterExcessu ∧
    ¬ M.q168_a4_defectusLudiNunquamEstPeccatum ∧
    disputatio_q168_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, hQ168_4, _⟩
  rcases hQ168_4 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp⟩

/-! ### Quaestio 169: De Modestia in Exteriori Apparatu (2 Articles) -/

/--
@provenance st_id="II-II.q169.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "Ratio", "MediumRationis"]
@english_summary "Vice does not lie in outward apparel themselves, but on the part of man using them immoderately beyond reason, social condition, and custom—either by excess (superfluity, softness, vainglory) or by defect (negligence or vainglorious squalor) (IP-1655)."
-/
theorem thm_II_II_q169_a1 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.mediumApparatus = .mediumRationis ∧
    M.q169_a1_virtusEtVitiumCircaExterioremApparatum ∧
    M.q169_a1_inRebusExterioribusNullumVitiumSedInUsu ∧
    M.q169_a1_moderatioSecundumConditionemEtConsuetudinem ∧
    M.q169_a1_defectusPerNegligentiamAutVanaGloriaSqualoris ∧
    ¬ M.q169_a1_resExterioresHabentVitiumInSeipsis ∧
    disputatio_q169_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, hQ169_1, _⟩
  rcases hQ169_1 with ⟨hMed, h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨hMed, h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q169.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Female adornment is not simpliciter a mortal sin: it can be licit when ordered to one's state and modest custom, venial when from levity without grave disorder, and mortal when intended to provoke lust or grounded in pride/superstition (IP-1655). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 4 RES; RES_4 qualifies SC_1 via QUALIFIED_SED_CONTRA)."
-/
theorem thm_II_II_q169_a2 (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.q169_a2_ornatusMulierumNonSemperPeccatumMortale ∧
    M.q169_a2_licitusOrdinatusAdStatumEtModestamConsuetudinem ∧
    M.q169_a2_mortalisExIntentioneProvocandiLibidinemAutSuperbia ∧
    M.q169_a2_venialisExLeuitateSineGraviInordinatione ∧
    M.q169_a2_gravitasOrdnatusOrdinati = .licitumSecundumOrdinem ∧
    M.q169_a2_gravitasOrdnatusExLeuitate = .peccatumVeniale ∧
    M.q169_a2_gravitasOrdnatusProvocantisLibidinem = .peccatumMortale ∧
    M.q169_a2_gravitasOrdnatusOrdinati ≠ M.q169_a2_gravitasOrdnatusProvocantisLibidinem ∧
    ¬ M.q169_a2_ornatusMulierumSemperPeccatumMortale ∧
    ¬ M.qualOrnatusMulierum.simpliciter ratio_OrnatusMulierumPeccatumMortale ∧
    M.qualOrnatusMulierum.secundumQuid .perAccidens ratio_OrnatusMulierumPeccatumMortale ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.numObiectiones id_II_II_q169_a2 < M.numResponsiones id_II_II_q169_a2 ∧
    disputatio_q169_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, hQ169_2⟩
  rcases hQ169_2 with ⟨h1, h2, h3, h4, hGO, hGV, hGM, hNot, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1655_apparatus_et_ornatus hIP.2.2.2.2
  have hNeGrav : M.q169_a2_gravitasOrdnatusOrdinati ≠ M.q169_a2_gravitasOrdnatusProvocantisLibidinem := by
    rw [hGO, hGM]; intro h; cases h
  have hLt : M.numObiectiones id_II_II_q169_a2 < M.numResponsiones id_II_II_q169_a2 := by
    have hO := hDisp.2.1
    have hR := hDisp.2.2.2.1
    omega
  exact ⟨h1, h2, h3, h4, hGO, hGV, hGM, hNeGrav, hNot, hNS, hSec, hBridge.1, hLt, hDisp⟩

/-! ### Non-Bijective Disputatio Landmarks, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q168.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Certifies both non-bijective Disputatio structures in qq. 165-169: II-II.q168.a3 (RES_3 jointly refuting OBJ_1, OBJ_2, and OBJ_3) and II-II.q169.a2 (4 RES > 3 OBJ with RES_4 qualifying SC_1 via QUALIFIED_SED_CONTRA)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q168_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q169_a2 ∧
    M.resolvit id_II_II_q168_a3 3 1 .refutedPremise ∧
    M.resolvit id_II_II_q168_a3 3 2 .refutedPremise ∧
    M.resolvit id_II_II_q168_a3 3 3 .refutedPremise ∧
    M.resolvitSedContra id_II_II_q169_a2 4 1 .qualifiedSedContra ∧
    M.numObiectiones id_II_II_q169_a2 < M.numResponsiones id_II_II_q169_a2 := by
  rcases thm_II_II_q168_a3 M hB with ⟨_, _, _, _, _, _, _, _, hNB1, hDisp1⟩
  rcases hDisp1 with ⟨_, _, _, _, _, _, h31, h32, h33⟩
  rcases thm_II_II_q169_a2 M hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hLt, hDisp2⟩
  rcases hDisp2 with ⟨hNB2, _, _, _, _, _, _, hSC⟩
  exact ⟨hNB1, hNB2, h31, h32, h33, hSC, hLt⟩

/--
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "PerSe", "PeccatumMortale"]
@english_summary "Demonstrates that key doctrinal mutations (diabolic coercion of free will, denial of studiousness as part of temperance, treating truth-knowledge as per se evil, denying virtue in play or sin in excess/defect of play, or declaring female adornment always mortal sin) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q165_Q169_DeTemperantiaState) :
    (M.q165_a1_diabolusCogitVoluntatemHominis → ¬ RespondeoBody M) ∧
    (M.q166_a2_studiositasEstParsIustitiaeVelNullaPars → ¬ RespondeoBody M) ∧
    (M.q167_a1_cognitioVeritatisEstPerSeMala → ¬ RespondeoBody M) ∧
    (M.q168_a2_omnisLudusEstIllicitusEtSineVirtute → ¬ RespondeoBody M) ∧
    (M.q168_a3_nullumPeccatumInExcessuLudi → ¬ RespondeoBody M) ∧
    (M.q168_a4_defectusLudiNunquamEstPeccatum → ¬ RespondeoBody M) ∧
    (M.q169_a2_ornatusMulierumSemperPeccatumMortale → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q165_a1 M hB).2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q166_a2 M hB).2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q167_a1 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q168_a2 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q168_a3 M hB).2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q168_a4 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q169_a2 M hB).2.2.2.2.2.2.2.2.1 h

/--
@provenance st_id="II-II.q168.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Motus", "Natura"]
@english_summary "Physics-invariance witness (IP-PHYS-1651) showing that all core moral and virtue theorems derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q165_Q169_DeTemperantiaState) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile → M.q165_a1_conveniensPermittereTentationem ∧ M.q168_a2_virtusEutrapeliaCircaActionesLudi) ∧
    (¬ C.corpusCaelesteIncorruptibile → M.q165_a1_conveniensPermittereTentationem ∧ M.q168_a2_virtusEutrapeliaCircaActionesLudi) ∧
    (C.elementaQuattuorLocusNat → M.q166_a2_studiositasEstParsTemperantiae ∧ M.q169_a2_ornatusMulierumNonSemperPeccatumMortale) ∧
    (¬ C.elementaQuattuorLocusNat → M.q166_a2_studiositasEstParsTemperantiae ∧ M.q169_a2_ornatusMulierumNonSemperPeccatumMortale) := by
  have h165 := (thm_II_II_q165_a1 M hB).2.2.2.2.1
  have h166 := (thm_II_II_q166_a2 M hB).1
  have h168 := (thm_II_II_q168_a2 M hB).2.2.1
  have h169 := (thm_II_II_q169_a2 M hB).1
  exact ⟨fun _ => ⟨h165, h168⟩, fun _ => ⟨h165, h168⟩,
    fun _ => ⟨h166, h169⟩, fun _ => ⟨h166, h169⟩⟩

end FormalSumma.Adjudicated.II_II_Q165_Q169_DeTemperantia
