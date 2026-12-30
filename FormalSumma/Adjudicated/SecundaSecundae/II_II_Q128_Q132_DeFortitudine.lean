import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q128_Q132_DeFortitudine

/-!
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Fiducia", "Securitas", "Praesumptio", "Ambitio", "Gloria", "InanisGloria", "Virtus", "Vitium", "PeccatumMortale", "MediumRationis", "Habitus", "Esse", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "ActusHumanus", "Conveniens", "UltimusFinis"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 128-132 (De partibus fortitudinis, magnanimitate, fiducia, securitate, bonis fortunae, praesumptione, ambitione, et inani gloria, 18 articles), integrating explicit ImplicitPremises (IP-1281..IP-1285) with PhysicalCosmology invariance and explicitly representing the non-bijective Disputatio article II-II.q129.a5."
-/
namespace FormalSumma.Adjudicated.II_II_Q128_Q132_DeFortitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q128_Q132_DeFortitudine

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Tripartite division of the parts of a moral virtue (`ST II-II, q. 48`; `q. 128, a. 1`; `q. 129, a. 5`). -/
inductive ParsVirtutis where
  | parsSubiectiva
  | parsIntegralis
  | parsPotentialis
  deriving DecidableEq, Repr

/-- Mode of opposition to the rational mean of magnanimity (`ST II-II, q. 130, a. 2`; `q. 131, a. 2`). -/
inductive ModusOppositionis where
  | perExcessum
  | perDefectum
  deriving DecidableEq, Repr

/-- The Seven Daughters of Vainglory (`ST II-II, q. 132, a. 5`). -/
inductive FiliaInanisGloriae where
  | inobedientia
  | iactantia
  | hypocrisis
  | contentio
  | pertinacia
  | discordia
  | praesumptioNovitatum
  deriving DecidableEq, Repr

/-- Mode by which a daughter of vainglory seeks ostentation of excellence (`ST II-II, q. 132, a. 5`). -/
inductive ModusOstentationis where
  | directeInVerbisVelFactis
  | indirectePerNonCessionem
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q128_a1 : ArticulusId := ⟨"II-II.q128.a1"⟩
def id_II_II_q129_a1 : ArticulusId := ⟨"II-II.q129.a1"⟩
def id_II_II_q129_a2 : ArticulusId := ⟨"II-II.q129.a2"⟩
def id_II_II_q129_a3 : ArticulusId := ⟨"II-II.q129.a3"⟩
def id_II_II_q129_a4 : ArticulusId := ⟨"II-II.q129.a4"⟩
def id_II_II_q129_a5 : ArticulusId := ⟨"II-II.q129.a5"⟩
def id_II_II_q129_a6 : ArticulusId := ⟨"II-II.q129.a6"⟩
def id_II_II_q129_a7 : ArticulusId := ⟨"II-II.q129.a7"⟩
def id_II_II_q129_a8 : ArticulusId := ⟨"II-II.q129.a8"⟩
def id_II_II_q130_a1 : ArticulusId := ⟨"II-II.q130.a1"⟩
def id_II_II_q130_a2 : ArticulusId := ⟨"II-II.q130.a2"⟩
def id_II_II_q131_a1 : ArticulusId := ⟨"II-II.q131.a1"⟩
def id_II_II_q131_a2 : ArticulusId := ⟨"II-II.q131.a2"⟩
def id_II_II_q132_a1 : ArticulusId := ⟨"II-II.q132.a1"⟩
def id_II_II_q132_a2 : ArticulusId := ⟨"II-II.q132.a2"⟩
def id_II_II_q132_a3 : ArticulusId := ⟨"II-II.q132.a3"⟩
def id_II_II_q132_a4 : ArticulusId := ⟨"II-II.q132.a4"⟩
def id_II_II_q132_a5 : ArticulusId := ⟨"II-II.q132.a5"⟩

def ratio_QuinqueModiAristotelis      : Ratio := ⟨"quinqueModiFortitudinisAristotelis"⟩
def ratio_MagnanimitasCircaHonores    : Ratio := ⟨"magnanimitasCircaMagnosHonores"⟩
def ratio_FirmitasAnimiInArduis       : Ratio := ⟨"firmitasAnimiInArduis"⟩
def ratio_ObiectumFortitudinis        : Ratio := ⟨"obiectumFortitudinisPericulumMortis"⟩
def ratio_ObiectumMagnanimitatis      : Ratio := ⟨"obiectumMagnanimitatisMagnusHonor"⟩
def ratio_BonaFortunaeAdMagnanimitatem : Ratio := ⟨"bonaFortunaeAdMagnanimitatem"⟩
def ratio_AppetitusGloriaeOrdinatus   : Ratio := ⟨"appetitusGloriaeOrdinatusAdDeumEtProximum"⟩
def ratio_InanisGloriaExGenere        : Ratio := ⟨"inanisGloriaExGenereSineAversioneAFine"⟩

/-! ### Canonical Domain State (`II_II_Q128_Q132_DeFortitudineState`) -/

/--
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Fiducia", "Securitas", "Praesumptio", "Ambitio", "Gloria", "InanisGloria", "Virtus", "Vitium", "PeccatumMortale", "MediumRationis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "UltimusFinis"]
@english_summary "Open, clean record state for ST II-II qq. 128-132 unifying explicit ImplicitPremises (IP-1281..IP-1285), Kernel contracts, atomic doctrinal Prop fields for all 18 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the many-to-many Disputatio resolution graph."
-/
structure II_II_Q128_Q132_DeFortitudineState where
  -- Explicit unstated bridge premises (IP-1281..IP-1285; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q128_Q132_DeFortitudine.ImplicitPremisesII_II_Q128_Q132_DeFortitudine

  -- Kernel structural interfaces
  ordoModalis                  : OrdoModalis
  genusActusFortitudinis       : GenusActus
  mediumMagnanimitatis         : MediumVirtutis
  causalitasBonorumFortunae    : CausalitasModus
  analogiaMensuraeDivinae      : AnalogiaEntis
  gradusUltimiFinis            : GradusEntis
  qualQuinqueModiAristotelis   : QualifiedPred Ratio CausalitasModus
  qualMagnanimitasHonores      : QualifiedPred Ratio CausalitasModus
  qualBonaFortunae             : QualifiedPred Ratio CausalitasModus
  qualAppetitusGloriae         : QualifiedPred Ratio CausalitasModus
  qualInanisGloriaMortale      : QualifiedPred Ratio CausalitasModus
  distFortitudoMagnanimitas    : DistinctioReEtRatione Ratio

  -- Quaestio 128: De partibus fortitudinis (1 article)
  q128_a1_partesFortitudinisIntegralesEtPotentiales : Prop
  q128_a1_nullaePartesSubiectivaeObMateriamMortis   : Prop
  q128_a1_aggrediPerFiduciamEtMagnificentiam        : Prop
  q128_a1_sustinerePerPatientiamEtPerseverantiam    : Prop
  q128_a1_quinqueModiAristotelisDeficiuntAVirtute   : Prop
  q128_a1_fortitudoHabetPartesSubiectivas           : Prop
  q128_a1_quinqueModiAristotelisSuntVeraVirtusSimpliciter : Prop

  -- Quaestio 129: De magnanimitate (8 articles)
  q129_a1_magnanimitasImportatExtensionemAdMagna    : Prop
  q129_a1_honorEstMaximumBonorumExteriorum          : Prop
  q129_a1_magnanimitasEstCircaHonores               : Prop
  q129_a1_magnanimitasNonEstCircaHonores            : Prop

  q129_a2_virtusEstPerfectioTendensInMaximum        : Prop
  q129_a2_magnanimitasPrincipaliterCircaMagnosHonores : Prop
  q129_a2_utiturModeratisHonoribusExConsequenti     : Prop
  q129_a2_magnanimitasTenditAdParvosHonoresUtFinemProprium : Prop

  q129_a3_virtusHumanaServatBonumRationis           : Prop
  q129_a3_magnanimitasEstVirtusMoralis              : Prop
  q129_a3_magnanimitasCompatibilisCumHumilitate     : Prop
  q129_a3_magnanimitasOpponiturHumilitati           : Prop

  q129_a4_virtusSpecialisPonitModumInDeterminataMateria : Prop
  q129_a4_magnanimitasEstVirtusSpecialis            : Prop
  q129_a4_distinguiturAVirtuteCircaHonoresMediocres : Prop
  q129_a4_magnanimitasEstVirtusGeneralisSineMateriaPropria : Prop

  q129_a5_principalisVirtusHabetPraecipuamDifficultatem : Prop
  q129_a5_magnanimitasEstParsPotentialisFortitudinis : Prop
  q129_a5_communicatInFirmitateAnimiInArduis        : Prop
  q129_a5_parsMagnanimitatis                        : ParsVirtutis
  q129_a5_magnanimitasEstParsSubiectivaFortitudinis : Prop

  q129_a6_fiduciaAssumiturExFide                    : Prop
  q129_a6_fiduciaImportatRoburSpeiInArduis          : Prop
  q129_a6_fiduciaPertinetAdMagnanimitatem           : Prop
  q129_a6_fiduciaEstIdemQuodFidesTheologica         : Prop

  q129_a7_timorFacitConsiliativosSecundumRhetoricam : Prop
  q129_a7_securitasExcluditTimoremPerturbantem      : Prop
  q129_a7_securitasPertinetAdMagnanimitatem         : Prop
  q129_a7_securitasExcluditOmnemPrudentiamConsilii  : Prop

  q129_a8_magnanimitasRespicitHonoremEtMagnaOpera   : Prop
  q129_a8_bonaFortunaeConferuntOrganicePerAccidens  : Prop
  q129_a8_virtuosusSineFortunaManetMagnanimus       : Prop
  q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis  : Prop

  -- Quaestio 130: De praesumptione (2 articles)
  q130_a1_naturaOrdinaturARationeDivina             : Prop
  q130_a1_actusDebetProportionariVirtutiAgentis     : Prop
  q130_a1_praesumptioEstPeccatum                    : Prop
  q130_a1_praesumptioEstActusVirtuosusMagnanimitatis : Prop

  q130_a2_magnanimitasObservatMediumRationis        : Prop
  q130_a2_praesumptioExceditProportionemPropriaeVirtutis : Prop
  q130_a2_praesumptioOpponiturMagnanimitatiPerExcessum : Prop
  q130_a2_modusOppositionisPraesumptionis           : ModusOppositionis
  q130_a2_praesumptioOpponiturPerDefectum           : Prop

  -- Quaestio 131: De ambitione (2 articles)
  q131_a1_honorTestificaturExcellentiam             : Prop
  q131_a1_ambitioEstInordinatusAppetitusHonoris     : Prop
  q131_a1_ambitioEstPeccatum                        : Prop
  q131_a1_ambitioEstSemperLicita                    : Prop

  q131_a2_ambitioOpponiturMagnanimitatiPerExcessum  : Prop
  q131_a2_pusillanimitasOpponiturPerDefectum        : Prop
  q131_a2_modusOppositionisAmbitionis               : ModusOppositionis
  q131_a2_ambitioOpponiturPerDefectum               : Prop

  -- Quaestio 132: De inani gloria (5 articles)
  q132_a1_gloriaSignificatClaritatemNotitiae        : Prop
  q132_a1_appetitusGloriaeOrdinatusAdDeumVelProximumLicitus : Prop
  q132_a1_inanisGloriaEstPeccatum                   : Prop
  q132_a1_omnisAppetitusGloriaeEstPeccatum          : Prop

  q132_a2_gloriaEstEffectusHonorisEtLaudis          : Prop
  q132_a2_inanisGloriaOpponiturIndirecteMagnanimitati : Prop
  q132_a2_inanisGloriaNulloModoOpponiturMagnanimitati : Prop

  q132_a3_peccatumMortaleExGenereOpponiturCaritati  : Prop
  q132_a3_inanisGloriaNonSemperEstMortale           : Prop
  q132_a3_inanisGloriaFitMortaleQuandoPraeferturDeo : Prop
  q132_a3_inanisGloriaSemperEstPeccatumMortale      : Prop

  q132_a4_inanisGloriaEstVitiumCapitale             : Prop
  q132_a4_distinguiturASuperbiaSecundumGregorium    : Prop
  q132_a4_ordinatAliosActusAdOstentationem          : Prop
  q132_a4_inanisGloriaNonEstVitiumCapitale          : Prop

  q132_a5_filiaeOriunturExFineOstentationis        : Prop
  q132_a5_septemFiliaeConvenienterAssignantur       : Prop
  q132_a5_modusOstentationisIactantiae              : ModusOstentationis
  q132_a5_modusOstentationisPertinaciae             : ModusOstentationis
  q132_a5_filiaeInanisGloriaeNonRedundantesAdOstentationem : Prop

  -- Many-to-many Disputatio resolution topology (1 non-bijective article: II-II.q129.a5)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (17 Bijective, 1 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q128.a1` (7 OBJ, 0 SC, 7 RES; bijective). -/
def disputatio_q128_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q128_a1 ∧
  M.numObiectiones id_II_II_q128_a1 = 7 ∧
  M.numSedContra id_II_II_q128_a1 = 0 ∧
  M.numResponsiones id_II_II_q128_a1 = 7 ∧
  M.resolvit id_II_II_q128_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q128_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q128_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q128_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q128_a1 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q128_a1 6 6 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q128_a1 7 7 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q129.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q129_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q129_a1 ∧
  M.numObiectiones id_II_II_q129_a1 = 3 ∧
  M.numSedContra id_II_II_q129_a1 = 1 ∧
  M.numResponsiones id_II_II_q129_a1 = 3 ∧
  M.resolvit id_II_II_q129_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q129_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q129_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q129.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q129_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q129_a2 ∧
  M.numObiectiones id_II_II_q129_a2 = 3 ∧
  M.numSedContra id_II_II_q129_a2 = 1 ∧
  M.numResponsiones id_II_II_q129_a2 = 3 ∧
  M.resolvit id_II_II_q129_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q129_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q129_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q129.a3` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q129_a3 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q129_a3 ∧
  M.numObiectiones id_II_II_q129_a3 = 5 ∧
  M.numSedContra id_II_II_q129_a3 = 1 ∧
  M.numResponsiones id_II_II_q129_a3 = 5 ∧
  M.resolvit id_II_II_q129_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q129_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q129_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q129_a3 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q129_a3 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q129.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q129_a4 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q129_a4 ∧
  M.numObiectiones id_II_II_q129_a4 = 3 ∧
  M.numSedContra id_II_II_q129_a4 = 1 ∧
  M.numResponsiones id_II_II_q129_a4 = 3 ∧
  M.resolvit id_II_II_q129_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q129_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q129_a4 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q129.a5` (3 OBJ, 1 SC, 3 RES; `RES_2` resolves `OBJ_1`, `OBJ_2`, and `OBJ_3`). -/
def disputatio_q129_a5 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q129_a5 ∧
  M.numObiectiones id_II_II_q129_a5 = 3 ∧
  M.numSedContra id_II_II_q129_a5 = 1 ∧
  M.numResponsiones id_II_II_q129_a5 = 3 ∧
  M.resolvit id_II_II_q129_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q129_a5 2 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q129_a5 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q129_a5 2 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q129_a5 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q129.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q129_a6 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q129_a6 ∧
  M.numObiectiones id_II_II_q129_a6 = 3 ∧
  M.numSedContra id_II_II_q129_a6 = 1 ∧
  M.numResponsiones id_II_II_q129_a6 = 3 ∧
  M.resolvit id_II_II_q129_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q129_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q129_a6 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q129.a7` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q129_a7 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q129_a7 ∧
  M.numObiectiones id_II_II_q129_a7 = 3 ∧
  M.numSedContra id_II_II_q129_a7 = 1 ∧
  M.numResponsiones id_II_II_q129_a7 = 3 ∧
  M.resolvit id_II_II_q129_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q129_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q129_a7 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q129.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q129_a8 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q129_a8 ∧
  M.numObiectiones id_II_II_q129_a8 = 3 ∧
  M.numSedContra id_II_II_q129_a8 = 1 ∧
  M.numResponsiones id_II_II_q129_a8 = 3 ∧
  M.resolvit id_II_II_q129_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q129_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q129_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q130.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q130_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q130_a1 ∧
  M.numObiectiones id_II_II_q130_a1 = 3 ∧
  M.numSedContra id_II_II_q130_a1 = 1 ∧
  M.numResponsiones id_II_II_q130_a1 = 3 ∧
  M.resolvit id_II_II_q130_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q130_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q130_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q130.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q130_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q130_a2 ∧
  M.numObiectiones id_II_II_q130_a2 = 3 ∧
  M.numSedContra id_II_II_q130_a2 = 1 ∧
  M.numResponsiones id_II_II_q130_a2 = 3 ∧
  M.resolvit id_II_II_q130_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q130_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q130_a2 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q131.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q131_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q131_a1 ∧
  M.numObiectiones id_II_II_q131_a1 = 3 ∧
  M.numSedContra id_II_II_q131_a1 = 1 ∧
  M.numResponsiones id_II_II_q131_a1 = 3 ∧
  M.resolvit id_II_II_q131_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q131_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q131_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q131.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q131_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q131_a2 ∧
  M.numObiectiones id_II_II_q131_a2 = 3 ∧
  M.numSedContra id_II_II_q131_a2 = 1 ∧
  M.numResponsiones id_II_II_q131_a2 = 3 ∧
  M.resolvit id_II_II_q131_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q131_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q131_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q132.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q132_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q132_a1 ∧
  M.numObiectiones id_II_II_q132_a1 = 3 ∧
  M.numSedContra id_II_II_q132_a1 = 1 ∧
  M.numResponsiones id_II_II_q132_a1 = 3 ∧
  M.resolvit id_II_II_q132_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q132_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q132_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q132.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q132_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q132_a2 ∧
  M.numObiectiones id_II_II_q132_a2 = 3 ∧
  M.numSedContra id_II_II_q132_a2 = 1 ∧
  M.numResponsiones id_II_II_q132_a2 = 3 ∧
  M.resolvit id_II_II_q132_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q132_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q132_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q132.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q132_a3 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q132_a3 ∧
  M.numObiectiones id_II_II_q132_a3 = 3 ∧
  M.numSedContra id_II_II_q132_a3 = 1 ∧
  M.numResponsiones id_II_II_q132_a3 = 3 ∧
  M.resolvit id_II_II_q132_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q132_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q132_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q132.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q132_a4 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q132_a4 ∧
  M.numObiectiones id_II_II_q132_a4 = 3 ∧
  M.numSedContra id_II_II_q132_a4 = 1 ∧
  M.numResponsiones id_II_II_q132_a4 = 3 ∧
  M.resolvit id_II_II_q132_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q132_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q132_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q132.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q132_a5 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q132_a5 ∧
  M.numObiectiones id_II_II_q132_a5 = 3 ∧
  M.numSedContra id_II_II_q132_a5 = 1 ∧
  M.numResponsiones id_II_II_q132_a5 = 3 ∧
  M.resolvit id_II_II_q132_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q132_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q132_a5 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1281..IP-1285`). -/
def implicitPremisesBundle (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.ip.ip_1281_partes_fortitudinis_et_vera_ratio_virtutis ∧
  M.ip.ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini ∧
  M.ip.ip_1283_fiducia_securitas_et_organica_bona_fortunae ∧
  M.ip.ip_1284_mensura_naturalis_et_oppositio_per_excessum ∧
  M.ip.ip_1285_gloria_inanis_peccatum_mortale_et_filiae

/-- `II-II.q128.a1` clause: parts of fortitude are integral and potential (not subjective), and Aristotle's five modes fall short of true virtue *simpliciter*. -/
def clause_q128_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.genusActusFortitudinis = .actusHumanus ∧
  M.q128_a1_partesFortitudinisIntegralesEtPotentiales ∧
  M.q128_a1_nullaePartesSubiectivaeObMateriamMortis ∧
  M.q128_a1_aggrediPerFiduciamEtMagnificentiam ∧
  M.q128_a1_sustinerePerPatientiamEtPerseverantiam ∧
  M.q128_a1_quinqueModiAristotelisDeficiuntAVirtute ∧
  ¬ M.q128_a1_fortitudoHabetPartesSubiectivas ∧
  ¬ M.q128_a1_quinqueModiAristotelisSuntVeraVirtusSimpliciter ∧
  ¬ M.qualQuinqueModiAristotelis.simpliciter ratio_QuinqueModiAristotelis ∧
  M.qualQuinqueModiAristotelis.secundumQuid .perAccidens ratio_QuinqueModiAristotelis ∧
  disputatio_q128_a1 M

/-- `II-II.q129.a1` clause: magnanimity stretches the mind to great things and takes great honors as its proper matter. -/
def clause_q129_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a1_magnanimitasImportatExtensionemAdMagna ∧
  M.q129_a1_honorEstMaximumBonorumExteriorum ∧
  M.q129_a1_magnanimitasEstCircaHonores ∧
  ¬ M.q129_a1_magnanimitasNonEstCircaHonores ∧
  disputatio_q129_a1 M

/-- `II-II.q129.a2` clause: as a perfection tending to the maximum, magnanimity is essentially about great honors while using lesser honors moderately. -/
def clause_q129_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a2_virtusEstPerfectioTendensInMaximum ∧
  M.q129_a2_magnanimitasPrincipaliterCircaMagnosHonores ∧
  M.q129_a2_utiturModeratisHonoribusExConsequenti ∧
  ¬ M.q129_a2_magnanimitasTenditAdParvosHonoresUtFinemProprium ∧
  ¬ M.qualMagnanimitasHonores.simpliciter ratio_MagnanimitasCircaHonores ∧
  M.qualMagnanimitasHonores.secundumQuid .perSe ratio_MagnanimitasCircaHonores ∧
  disputatio_q129_a2 M

/-- `II-II.q129.a3` clause: magnanimity is a moral virtue establishing reason's mean regarding great honors, compatible with humility. -/
def clause_q129_a3 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a3_virtusHumanaServatBonumRationis ∧
  M.q129_a3_magnanimitasEstVirtusMoralis ∧
  M.q129_a3_magnanimitasCompatibilisCumHumilitate ∧
  ¬ M.q129_a3_magnanimitasOpponiturHumilitati ∧
  M.mediumMagnanimitatis = .mediumRationis ∧
  M.ordoModalis.conveniens M.q129_a3_magnanimitasEstVirtusMoralis ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q129_a3_magnanimitasEstVirtusMoralis ∧
  disputatio_q129_a3 M

/-- `II-II.q129.a4` clause: magnanimity is a special virtue establishing reason's mode in a determinate special matter (great honors). -/
def clause_q129_a4 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a4_virtusSpecialisPonitModumInDeterminataMateria ∧
  M.q129_a4_magnanimitasEstVirtusSpecialis ∧
  M.q129_a4_distinguiturAVirtuteCircaHonoresMediocres ∧
  ¬ M.q129_a4_magnanimitasEstVirtusGeneralisSineMateriaPropria ∧
  disputatio_q129_a4 M

/-- `II-II.q129.a5` clause (non-bijective Disputatio): magnanimity is annexed to fortitude as a potential part sharing firmness of mind in arduous things. -/
def clause_q129_a5 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a5_principalisVirtusHabetPraecipuamDifficultatem ∧
  M.q129_a5_magnanimitasEstParsPotentialisFortitudinis ∧
  M.q129_a5_communicatInFirmitateAnimiInArduis ∧
  M.q129_a5_parsMagnanimitatis = .parsPotentialis ∧
  ¬ M.q129_a5_magnanimitasEstParsSubiectivaFortitudinis ∧
  M.distFortitudoMagnanimitas.idemRe ratio_FirmitasAnimiInArduis ratio_FirmitasAnimiInArduis ∧
  M.distFortitudoMagnanimitas.differensRatione ratio_ObiectumFortitudinis ratio_ObiectumMagnanimitatis ∧
  disputatio_q129_a5 M

/-- `II-II.q129.a6` clause: confidence (*fiducia*), named from *fides*, belongs to magnanimity as firmness of hope in arduous execution. -/
def clause_q129_a6 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a6_fiduciaAssumiturExFide ∧
  M.q129_a6_fiduciaImportatRoburSpeiInArduis ∧
  M.q129_a6_fiduciaPertinetAdMagnanimitatem ∧
  ¬ M.q129_a6_fiduciaEstIdemQuodFidesTheologica ∧
  disputatio_q129_a6 M

/-- `II-II.q129.a7` clause: security (*securitas*), excluding disturbing dread while preserving rational counsel, belongs to magnanimity. -/
def clause_q129_a7 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a7_timorFacitConsiliativosSecundumRhetoricam ∧
  M.q129_a7_securitasExcluditTimoremPerturbantem ∧
  M.q129_a7_securitasPertinetAdMagnanimitatem ∧
  ¬ M.q129_a7_securitasExcluditOmnemPrudentiamConsilii ∧
  disputatio_q129_a7 M

/-- `II-II.q129.a8` clause: goods of fortune conduce to magnanimity instrumentally (*organice*, *per accidens*), not as its essence *simpliciter*. -/
def clause_q129_a8 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a8_magnanimitasRespicitHonoremEtMagnaOpera ∧
  M.q129_a8_bonaFortunaeConferuntOrganicePerAccidens ∧
  M.q129_a8_virtuosusSineFortunaManetMagnanimus ∧
  ¬ M.q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis ∧
  M.causalitasBonorumFortunae = .perAccidens ∧
  ¬ M.qualBonaFortunae.simpliciter ratio_BonaFortunaeAdMagnanimitatem ∧
  M.qualBonaFortunae.secundumQuid .perAccidens ratio_BonaFortunaeAdMagnanimitatem ∧
  disputatio_q129_a8 M

/-- `II-II.q130.a1` clause: presumption is a sin because attempting things beyond one's due power violates natural order imitating Divine Reason. -/
def clause_q130_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q130_a1_naturaOrdinaturARationeDivina ∧
  M.q130_a1_actusDebetProportionariVirtutiAgentis ∧
  M.q130_a1_praesumptioEstPeccatum ∧
  ¬ M.q130_a1_praesumptioEstActusVirtuosusMagnanimitatis ∧
  M.analogiaMensuraeDivinae = .analogiaAttributionis ∧
  disputatio_q130_a1 M

/-- `II-II.q130.a2` clause: presumption opposes magnanimity by excess (*per excessum*) in exceeding the measure of right reason and personal capacity. -/
def clause_q130_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q130_a2_magnanimitasObservatMediumRationis ∧
  M.q130_a2_praesumptioExceditProportionemPropriaeVirtutis ∧
  M.q130_a2_praesumptioOpponiturMagnanimitatiPerExcessum ∧
  M.q130_a2_modusOppositionisPraesumptionis = .perExcessum ∧
  ¬ M.q130_a2_praesumptioOpponiturPerDefectum ∧
  disputatio_q130_a2 M

/-- `II-II.q131.a1` clause: ambition is a sin as inordinate appetite for honor unmoored from virtue, God's glory, and neighbor's utility. -/
def clause_q131_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q131_a1_honorTestificaturExcellentiam ∧
  M.q131_a1_ambitioEstInordinatusAppetitusHonoris ∧
  M.q131_a1_ambitioEstPeccatum ∧
  ¬ M.q131_a1_ambitioEstSemperLicita ∧
  disputatio_q131_a1 M

/-- `II-II.q131.a2` clause: ambition opposes magnanimity by excess, whereas pusillanimity opposes it by defect. -/
def clause_q131_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q131_a2_ambitioOpponiturMagnanimitatiPerExcessum ∧
  M.q131_a2_pusillanimitasOpponiturPerDefectum ∧
  M.q131_a2_modusOppositionisAmbitionis = .perExcessum ∧
  ¬ M.q131_a2_ambitioOpponiturPerDefectum ∧
  disputatio_q131_a2 M

/-- `II-II.q132.a1` clause: desire of glory is lawful when ordered to God's honor or neighbor's good, and sinful when vain (*inanis gloria*). -/
def clause_q132_a1 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q132_a1_gloriaSignificatClaritatemNotitiae ∧
  M.q132_a1_appetitusGloriaeOrdinatusAdDeumVelProximumLicitus ∧
  M.q132_a1_inanisGloriaEstPeccatum ∧
  ¬ M.q132_a1_omnisAppetitusGloriaeEstPeccatum ∧
  ¬ M.qualAppetitusGloriae.simpliciter ratio_AppetitusGloriaeOrdinatus ∧
  M.qualAppetitusGloriae.secundumQuid .perAccidens ratio_AppetitusGloriaeOrdinatus ∧
  disputatio_q132_a1 M

/-- `II-II.q132.a2` clause: vainglory indirectly opposes magnanimity as an inordinate appetite for the effect of honor and praise. -/
def clause_q132_a2 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q132_a2_gloriaEstEffectusHonorisEtLaudis ∧
  M.q132_a2_inanisGloriaOpponiturIndirecteMagnanimitati ∧
  ¬ M.q132_a2_inanisGloriaNulloModoOpponiturMagnanimitati ∧
  disputatio_q132_a2 M

/-- `II-II.q132.a3` clause: vainglory is not *ex genere* a mortal sin, becoming mortal only when preferred to God as *ultimus finis*. -/
def clause_q132_a3 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q132_a3_peccatumMortaleExGenereOpponiturCaritati ∧
  M.q132_a3_inanisGloriaNonSemperEstMortale ∧
  M.q132_a3_inanisGloriaFitMortaleQuandoPraeferturDeo ∧
  ¬ M.q132_a3_inanisGloriaSemperEstPeccatumMortale ∧
  M.gradusUltimiFinis = .actusPurusDeus ∧
  ¬ M.qualInanisGloriaMortale.simpliciter ratio_InanisGloriaExGenere ∧
  M.qualInanisGloriaMortale.secundumQuid .perAccidens ratio_InanisGloriaExGenere ∧
  disputatio_q132_a3 M

/-- `II-II.q132.a4` clause: vainglory is a capital vice distinct from pride (following Gregory's enumeration), ordering other sins toward ostentation. -/
def clause_q132_a4 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q132_a4_inanisGloriaEstVitiumCapitale ∧
  M.q132_a4_distinguiturASuperbiaSecundumGregorium ∧
  M.q132_a4_ordinatAliosActusAdOstentationem ∧
  ¬ M.q132_a4_inanisGloriaNonEstVitiumCapitale ∧
  disputatio_q132_a4 M

/-- `II-II.q132.a5` clause: the seven daughters of vainglory are suitably reckoned via direct ostentation (boastfulness, hypocrisy, novelty) and indirect refusal to yield (disobedience, pertinacity, contention, discord). -/
def clause_q132_a5 (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q132_a5_filiaeOriunturExFineOstentationis ∧
  M.q132_a5_septemFiliaeConvenienterAssignantur ∧
  M.q132_a5_modusOstentationisIactantiae = .directeInVerbisVelFactis ∧
  M.q132_a5_modusOstentationisPertinaciae = .indirectePerNonCessionem ∧
  ¬ M.q132_a5_filiaeInanisGloriaeNonRedundantesAdOstentationem ∧
  disputatio_q132_a5 M

/-- Conjunction of all 18 Disputatio resolution predicates (17 bijective, 1 non-bijective). -/
def DisputatioSoundness (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  disputatio_q128_a1 M ∧
  disputatio_q129_a1 M ∧ disputatio_q129_a2 M ∧ disputatio_q129_a3 M ∧ disputatio_q129_a4 M ∧
  disputatio_q129_a5 M ∧ disputatio_q129_a6 M ∧ disputatio_q129_a7 M ∧ disputatio_q129_a8 M ∧
  disputatio_q130_a1 M ∧ disputatio_q130_a2 M ∧
  disputatio_q131_a1 M ∧ disputatio_q131_a2 M ∧
  disputatio_q132_a1 M ∧ disputatio_q132_a2 M ∧ disputatio_q132_a3 M ∧ disputatio_q132_a4 M ∧
  disputatio_q132_a5 M

/-- Restrictive adjudicated body for `II_II_Q128_Q132_DeFortitudine`, conjoining explicit
    `ImplicitPremises` (`IP-1281..IP-1285`), all 18 article clauses, and full `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q128_a1 M ∧
  clause_q129_a1 M ∧
  clause_q129_a2 M ∧
  clause_q129_a3 M ∧
  clause_q129_a4 M ∧
  clause_q129_a5 M ∧
  clause_q129_a6 M ∧
  clause_q129_a7 M ∧
  clause_q129_a8 M ∧
  clause_q130_a1 M ∧
  clause_q130_a2 M ∧
  clause_q131_a1 M ∧
  clause_q131_a2 M ∧
  clause_q132_a1 M ∧
  clause_q132_a2 M ∧
  clause_q132_a3 M ∧
  clause_q132_a4 M ∧
  clause_q132_a5 M

/-! ### Quaestio 128: De Partibus Fortitudinis (1 Article) -/

/--
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "The parts of fortitude are suitably assigned as integral and potential (with no subjective parts since its specific matter is mortal danger), encompassing aggredi (fiducia, magnificentia) and sustinere (patientia, perseverantia), while Aristotle's five modes fall short of true virtue simpliciter (IP-1281)."
-/
theorem thm_II_II_q128_a1 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.genusActusFortitudinis = .actusHumanus ∧
    M.q128_a1_partesFortitudinisIntegralesEtPotentiales ∧
    M.q128_a1_nullaePartesSubiectivaeObMateriamMortis ∧
    M.q128_a1_aggrediPerFiduciamEtMagnificentiam ∧
    M.q128_a1_sustinerePerPatientiamEtPerseverantiam ∧
    M.q128_a1_quinqueModiAristotelisDeficiuntAVirtute ∧
    ¬ M.q128_a1_fortitudoHabetPartesSubiectivas ∧
    ¬ M.q128_a1_quinqueModiAristotelisSuntVeraVirtusSimpliciter ∧
    ¬ M.qualQuinqueModiAristotelis.simpliciter ratio_QuinqueModiAristotelis ∧
    M.qualQuinqueModiAristotelis.secundumQuid .perAccidens ratio_QuinqueModiAristotelis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q128_a1 M := by
  rcases hB with ⟨hIP, hQ128, _⟩
  rcases hQ128 with ⟨hGen, h1, h2, h3, h4, h5, hNot1, hNot2, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1281_partes_et_similitudo hIP.1
  exact ⟨hGen, h1, h2, h3, h4, h5, hNot1, hNot2, hNS, hSec, hBridge.1, hDisp⟩

/-! ### Quaestio 129: De Magnanimitate (8 Articles) -/

/--
@provenance st_id="II-II.q129.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnanimitas", "Virtus", "Ratio"]
@english_summary "Magnanimity by name denotes stretching forth the mind to great things; since honor is the greatest of external goods and the proper external reward of virtue, magnanimity is properly about honors (IP-1282)."
-/
theorem thm_II_II_q129_a1 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a1_magnanimitasImportatExtensionemAdMagna ∧
    M.q129_a1_honorEstMaximumBonorumExteriorum ∧
    M.q129_a1_magnanimitasEstCircaHonores ∧
    ¬ M.q129_a1_magnanimitasNonEstCircaHonores ∧
    disputatio_q129_a1 M := by
  rcases hB with ⟨_, _, hQ129_1, _⟩
  exact hQ129_1

/--
@provenance st_id="II-II.q129.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnanimitas", "Virtus", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Because virtue is a perfection tending toward the maximum, magnanimity is essentially and principally about great honors, while using moderate or lesser honors moderately ex consequenti (IP-1282)."
-/
theorem thm_II_II_q129_a2 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a2_virtusEstPerfectioTendensInMaximum ∧
    M.q129_a2_magnanimitasPrincipaliterCircaMagnosHonores ∧
    M.q129_a2_utiturModeratisHonoribusExConsequenti ∧
    ¬ M.q129_a2_magnanimitasTenditAdParvosHonoresUtFinemProprium ∧
    ¬ M.qualMagnanimitasHonores.simpliciter ratio_MagnanimitasCircaHonores ∧
    M.qualMagnanimitasHonores.secundumQuid .perSe ratio_MagnanimitasCircaHonores ∧
    disputatio_q129_a2 M := by
  rcases hB with ⟨_, _, _, hQ129_2, _⟩
  exact hQ129_2

/--
@provenance st_id="II-II.q129.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnanimitas", "Virtus", "MediumRationis", "Conveniens"]
@english_summary "Magnanimity is a moral virtue because it safeguards the good of reason (medium rationis) in human affairs regarding great honors and arduous works, remaining fully compatible with humility (IP-1282)."
-/
theorem thm_II_II_q129_a3 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a3_virtusHumanaServatBonumRationis ∧
    M.q129_a3_magnanimitasEstVirtusMoralis ∧
    M.q129_a3_magnanimitasCompatibilisCumHumilitate ∧
    ¬ M.q129_a3_magnanimitasOpponiturHumilitati ∧
    M.mediumMagnanimitatis = .mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    M.ordoModalis.conveniens M.q129_a3_magnanimitasEstVirtusMoralis ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q129_a3_magnanimitasEstVirtusMoralis ∧
    disputatio_q129_a3 M := by
  rcases hB with ⟨hIP, _, _, _, hQ129_3, _⟩
  rcases hQ129_3 with ⟨h1, h2, h3, hNot, hMed, hConv, hNAbs, hDisp⟩
  have hBridge := M.ip.bridge_ip_1282_magnanimitas_et_fortitudo hIP.2.1
  exact ⟨h1, h2, h3, hNot, hMed, hBridge.1, hConv, hNAbs, hDisp⟩

/--
@provenance st_id="II-II.q129.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnanimitas", "Virtus", "MediumRationis", "Ratio"]
@english_summary "Magnanimity is a special virtue because establishing the mode of reason in a determinate arduous matter (great honors) introduces a special difficulty distinct from moderation of ordinary honors (IP-1282)."
-/
theorem thm_II_II_q129_a4 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a4_virtusSpecialisPonitModumInDeterminataMateria ∧
    M.q129_a4_magnanimitasEstVirtusSpecialis ∧
    M.q129_a4_distinguiturAVirtuteCircaHonoresMediocres ∧
    ¬ M.q129_a4_magnanimitasEstVirtusGeneralisSineMateriaPropria ∧
    disputatio_q129_a4 M := by
  rcases hB with ⟨_, _, _, _, _, hQ129_4, _⟩
  exact hQ129_4

/--
@provenance st_id="II-II.q129.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnanimitas", "Fortitudo", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "Magnanimity is annexed to fortitude as a potential part because it shares firmness of soul in arduous undertakings while differing in formal object from perils of death (IP-1282). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 3 RES; RES_2 jointly distinguishes OBJ_1, OBJ_2, and OBJ_3)."
-/
theorem thm_II_II_q129_a5 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a5_principalisVirtusHabetPraecipuamDifficultatem ∧
    M.q129_a5_magnanimitasEstParsPotentialisFortitudinis ∧
    M.q129_a5_communicatInFirmitateAnimiInArduis ∧
    M.q129_a5_parsMagnanimitatis = .parsPotentialis ∧
    M.q129_a5_parsMagnanimitatis ≠ .parsSubiectiva ∧
    ¬ M.q129_a5_magnanimitasEstParsSubiectivaFortitudinis ∧
    M.distFortitudoMagnanimitas.idemRe ratio_FirmitasAnimiInArduis ratio_FirmitasAnimiInArduis ∧
    M.distFortitudoMagnanimitas.differensRatione ratio_ObiectumFortitudinis ratio_ObiectumMagnanimitatis ∧
    disputatio_q129_a5 M := by
  rcases hB with ⟨_, _, _, _, _, _, hQ129_5, _⟩
  rcases hQ129_5 with ⟨h1, h2, h3, hPart, hNot, hIdem, hDiff, hDisp⟩
  have hNe : M.q129_a5_parsMagnanimitatis ≠ .parsSubiectiva := by
    rw [hPart]; intro h; cases h
  exact ⟨h1, h2, h3, hPart, hNe, hNot, hIdem, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q129.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fiducia", "Magnanimitas", "Virtus"]
@english_summary "Confidence (fiducia), taking its name from fides, signifies firmness and strength of hope in executing arduous great works and therefore belongs properly to magnanimity (IP-1283)."
-/
theorem thm_II_II_q129_a6 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a6_fiduciaAssumiturExFide ∧
    M.q129_a6_fiduciaImportatRoburSpeiInArduis ∧
    M.q129_a6_fiduciaPertinetAdMagnanimitatem ∧
    ¬ M.q129_a6_fiduciaEstIdemQuodFidesTheologica ∧
    disputatio_q129_a6 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, hQ129_6, _⟩
  exact hQ129_6

/--
@provenance st_id="II-II.q129.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Securitas", "Magnanimitas", "Virtus"]
@english_summary "Security (securitas) excludes disturbing dread that paralyzes execution without excluding prudent counsel, and therefore belongs to magnanimity as firmness of hope (IP-1283)."
-/
theorem thm_II_II_q129_a7 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a7_timorFacitConsiliativosSecundumRhetoricam ∧
    M.q129_a7_securitasExcluditTimoremPerturbantem ∧
    M.q129_a7_securitasPertinetAdMagnanimitatem ∧
    ¬ M.q129_a7_securitasExcluditOmnemPrudentiamConsilii ∧
    disputatio_q129_a7 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, hQ129_7, _⟩
  exact hQ129_7

/--
@provenance st_id="II-II.q129.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnanimitas", "PerAccidens", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Goods of fortune (wealth, power, friends) conduce to magnanimity instrumentally and per accidens for executing great works, without belonging to the essence of magnanimity simpliciter (IP-1283)."
-/
theorem thm_II_II_q129_a8 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q129_a8_magnanimitasRespicitHonoremEtMagnaOpera ∧
    M.q129_a8_bonaFortunaeConferuntOrganicePerAccidens ∧
    M.q129_a8_virtuosusSineFortunaManetMagnanimus ∧
    ¬ M.q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis ∧
    M.causalitasBonorumFortunae = .perAccidens ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ¬ M.qualBonaFortunae.simpliciter ratio_BonaFortunaeAdMagnanimitatem ∧
    M.qualBonaFortunae.secundumQuid .perAccidens ratio_BonaFortunaeAdMagnanimitatem ∧
    disputatio_q129_a8 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, hQ129_8, _⟩
  rcases hQ129_8 with ⟨h1, h2, h3, hNot, hCaus, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1283_organica_et_securitas hIP.2.2.1
  exact ⟨h1, h2, h3, hNot, hCaus, hBridge.1, hNS, hSec, hDisp⟩

/-! ### Quaestio 130: De Praesumptione (2 Articles) -/

/--
@provenance st_id="II-II.q130.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "Vitium", "Ratio", "AnalogiaEntis"]
@english_summary "Because natural things are ordered by Divine Reason which human reason ought to imitate by proportioning action to power, presumption—attempting great things beyond one's capacity—is a sin (IP-1284)."
-/
theorem thm_II_II_q130_a1 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q130_a1_naturaOrdinaturARationeDivina ∧
    M.q130_a1_actusDebetProportionariVirtutiAgentis ∧
    M.q130_a1_praesumptioEstPeccatum ∧
    ¬ M.q130_a1_praesumptioEstActusVirtuosusMagnanimitatis ∧
    M.analogiaMensuraeDivinae = .analogiaAttributionis ∧
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
    disputatio_q130_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, hQ130_1, _⟩
  rcases hQ130_1 with ⟨h1, h2, h3, hNot, hAna, hDisp⟩
  have hBridge := M.ip.bridge_ip_1284_mensura_et_excessus hIP.2.2.2.1
  exact ⟨h1, h2, h3, hNot, hAna, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q130.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "Magnanimitas", "MediumRationis", "Vitium"]
@english_summary "Although magnanimity tends to maximum greatness, it observes the medium rationis by proportioning deeds to capacity and right reason; hence presumption opposes magnanimity by excess (IP-1284)."
-/
theorem thm_II_II_q130_a2 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q130_a2_magnanimitasObservatMediumRationis ∧
    M.q130_a2_praesumptioExceditProportionemPropriaeVirtutis ∧
    M.q130_a2_praesumptioOpponiturMagnanimitatiPerExcessum ∧
    M.q130_a2_modusOppositionisPraesumptionis = .perExcessum ∧
    M.q130_a2_modusOppositionisPraesumptionis ≠ .perDefectum ∧
    ¬ M.q130_a2_praesumptioOpponiturPerDefectum ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    disputatio_q130_a2 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, hQ130_2, _⟩
  rcases hQ130_2 with ⟨h1, h2, h3, hMod, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1284_mensura_et_excessus hIP.2.2.2.1
  have hNe : M.q130_a2_modusOppositionisPraesumptionis ≠ .perDefectum := by
    rw [hMod]; intro h; cases h
  exact ⟨h1, h2, h3, hMod, hNe, hNot, hBridge.2, hDisp⟩

/-! ### Quaestio 131: De Ambitione (2 Articles) -/

/--
@provenance st_id="II-II.q131.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ambitio", "Vitium", "Ratio"]
@english_summary "Because honor testifies to excellence derived from God for the service of God and neighbor, inordinate desire of honor (ambition) is intrinsically a sin (IP-1284)."
-/
theorem thm_II_II_q131_a1 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q131_a1_honorTestificaturExcellentiam ∧
    M.q131_a1_ambitioEstInordinatusAppetitusHonoris ∧
    M.q131_a1_ambitioEstPeccatum ∧
    ¬ M.q131_a1_ambitioEstSemperLicita ∧
    disputatio_q131_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hQ131_1, _⟩
  exact hQ131_1

/--
@provenance st_id="II-II.q131.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ambitio", "Magnanimitas", "MediumRationis", "Vitium"]
@english_summary "Ambition opposes magnanimity by excess in seeking honor beyond the measure of right reason, whereas pusillanimity opposes magnanimity by defect (IP-1284)."
-/
theorem thm_II_II_q131_a2 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q131_a2_ambitioOpponiturMagnanimitatiPerExcessum ∧
    M.q131_a2_pusillanimitasOpponiturPerDefectum ∧
    M.q131_a2_modusOppositionisAmbitionis = .perExcessum ∧
    M.q131_a2_modusOppositionisAmbitionis ≠ .perDefectum ∧
    ¬ M.q131_a2_ambitioOpponiturPerDefectum ∧
    disputatio_q131_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hQ131_2, _⟩
  rcases hQ131_2 with ⟨h1, h2, hMod, hNot, hDisp⟩
  have hNe : M.q131_a2_modusOppositionisAmbitionis ≠ .perDefectum := by
    rw [hMod]; intro h; cases h
  exact ⟨h1, h2, hMod, hNe, hNot, hDisp⟩

/-! ### Quaestio 132: De Inani Gloria (5 Articles) -/

/--
@provenance st_id="II-II.q132.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gloria", "InanisGloria", "Simpliciter", "SecundumQuid", "Vitium"]
@english_summary "Glory signifies manifest clarity of knowledge; desiring glory ordered to God's honor or the neighbor's utility is lawful, whereas desiring vain, empty, or self-terminated glory is sinful (IP-1285)."
-/
theorem thm_II_II_q132_a1 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q132_a1_gloriaSignificatClaritatemNotitiae ∧
    M.q132_a1_appetitusGloriaeOrdinatusAdDeumVelProximumLicitus ∧
    M.q132_a1_inanisGloriaEstPeccatum ∧
    ¬ M.q132_a1_omnisAppetitusGloriaeEstPeccatum ∧
    ¬ M.qualAppetitusGloriae.simpliciter ratio_AppetitusGloriaeOrdinatus ∧
    M.qualAppetitusGloriae.secundumQuid .perAccidens ratio_AppetitusGloriaeOrdinatus ∧
    disputatio_q132_a1 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ132_1, _⟩
  exact hQ132_1

/--
@provenance st_id="II-II.q132.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["InanisGloria", "Magnanimitas", "Vitium"]
@english_summary "Because glory is an effect of honor and praise, vainglory indirectly opposes magnanimity by pursuing empty display rather than genuinely great virtuous deeds worthy of honor (IP-1285)."
-/
theorem thm_II_II_q132_a2 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q132_a2_gloriaEstEffectusHonorisEtLaudis ∧
    M.q132_a2_inanisGloriaOpponiturIndirecteMagnanimitati ∧
    ¬ M.q132_a2_inanisGloriaNulloModoOpponiturMagnanimitati ∧
    disputatio_q132_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ132_2, _⟩
  exact hQ132_2

/--
@provenance st_id="II-II.q132.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["InanisGloria", "PeccatumMortale", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Vainglory is not ex genere a mortal sin since it does not directly oppose charity, becoming PeccatumMortale only when preferred to God as UltimusFinis (IP-1285)."
-/
theorem thm_II_II_q132_a3 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q132_a3_peccatumMortaleExGenereOpponiturCaritati ∧
    M.q132_a3_inanisGloriaNonSemperEstMortale ∧
    M.q132_a3_inanisGloriaFitMortaleQuandoPraeferturDeo ∧
    ¬ M.q132_a3_inanisGloriaSemperEstPeccatumMortale ∧
    M.gradusUltimiFinis = .actusPurusDeus ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    ¬ M.qualInanisGloriaMortale.simpliciter ratio_InanisGloriaExGenere ∧
    M.qualInanisGloriaMortale.secundumQuid .perAccidens ratio_InanisGloriaExGenere ∧
    disputatio_q132_a3 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ132_3, _⟩
  rcases hQ132_3 with ⟨h1, h2, h3, hNot, hGrad, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1285_gloria_et_ultimus_finis hIP.2.2.2.2
  exact ⟨h1, h2, h3, hNot, hGrad, hBridge.1, hNS, hSec, hDisp⟩

/--
@provenance st_id="II-II.q132.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["InanisGloria", "Vitium", "Ratio"]
@english_summary "Following Gregory's enumeration that sets pride apart as root of all vices, vainglory is a distinct capital vice because it proposes a prominent desirable end—ostentation of excellence—toward which many other sins are ordered (IP-1285)."
-/
theorem thm_II_II_q132_a4 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q132_a4_inanisGloriaEstVitiumCapitale ∧
    M.q132_a4_distinguiturASuperbiaSecundumGregorium ∧
    M.q132_a4_ordinatAliosActusAdOstentationem ∧
    ¬ M.q132_a4_inanisGloriaNonEstVitiumCapitale ∧
    disputatio_q132_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ132_4, _⟩
  exact hQ132_4

/--
@provenance st_id="II-II.q132.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["InanisGloria", "Vitium", "Ratio"]
@english_summary "The seven daughters of vainglory—disobedience, boastfulness, hypocrisy, contention, obstinacy, discord, and love of novelties—are suitably assigned via direct ostentation or indirect refusal to yield to superiors or equals (IP-1285)."
-/
theorem thm_II_II_q132_a5 (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.q132_a5_filiaeOriunturExFineOstentationis ∧
    M.q132_a5_septemFiliaeConvenienterAssignantur ∧
    M.q132_a5_modusOstentationisIactantiae ≠ M.q132_a5_modusOstentationisPertinaciae ∧
    ¬ M.q132_a5_filiaeInanisGloriaeNonRedundantesAdOstentationem ∧
    disputatio_q132_a5 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ132_5⟩
  rcases hQ132_5 with ⟨h1, h2, hMI, hMP, hNot, hDisp⟩
  have hNe : M.q132_a5_modusOstentationisIactantiae ≠ M.q132_a5_modusOstentationisPertinaciae := by
    rw [hMI, hMP]; intro h; cases h
  exact ⟨h1, h2, hNe, hNot, hDisp⟩

/-! ### Non-Bijective Disputatio Landmark, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q129.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnanimitas", "Fortitudo", "SecundumQuid"]
@english_summary "Certifies the non-bijective Disputatio topology of II-II.q129.a5 (3 OBJ, 1 SC, 3 RES; RES_2 simultaneously distinguishes OBJ_1, OBJ_2, and OBJ_3 secundum quid)."
-/
theorem disputatio_non_bijective_q129_a5
    (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q129_a5 ∧
    M.numObiectiones id_II_II_q129_a5 = 3 ∧
    M.numResponsiones id_II_II_q129_a5 = 3 ∧
    M.resolvit id_II_II_q129_a5 2 1 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q129_a5 2 2 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q129_a5 2 3 .distinguishedSecundumQuid := by
  rcases (thm_II_II_q129_a5 M hB).2.2.2.2.2.2.2.2 with ⟨hNB, hObj, _, hRes, _, h21, h22, h23, _⟩
  exact ⟨hNB, hObj, hRes, h21, h22, h23⟩

/--
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Praesumptio", "Ambitio", "InanisGloria", "PeccatumMortale"]
@english_summary "Demonstrates that key doctrinal mutations across qq. 128-132 (assigning subjective parts to fortitude, making magnanimity oppose humility or be a subjective part of fortitude, treating goods of fortune as essential, reversing excess opposition of presumption/ambition, or making vainglory always mortal) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q128_Q132_DeFortitudineState) :
    (M.q128_a1_fortitudoHabetPartesSubiectivas → ¬ RespondeoBody M) ∧
    (M.q129_a3_magnanimitasOpponiturHumilitati → ¬ RespondeoBody M) ∧
    (M.q129_a5_magnanimitasEstParsSubiectivaFortitudinis → ¬ RespondeoBody M) ∧
    (M.q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis → ¬ RespondeoBody M) ∧
    (M.q130_a2_praesumptioOpponiturPerDefectum → ¬ RespondeoBody M) ∧
    (M.q131_a2_ambitioOpponiturPerDefectum → ¬ RespondeoBody M) ∧
    (M.q132_a3_inanisGloriaSemperEstPeccatumMortale → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q128_a1 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q129_a3 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q129_a5 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q129_a8 M hB).2.2.2.1 h
  · intro h hB; exact (thm_II_II_q130_a2 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q131_a2 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q132_a3 M hB).2.2.2.1 h

/--
@provenance st_id="II-II.q130.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Praesumptio", "InanisGloria", "Natura"]
@english_summary "Physics-invariance witness (IP-PHYS-1281) showing that all core moral theorems derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q128_Q132_DeFortitudineState) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile → M.q129_a3_magnanimitasEstVirtusMoralis ∧ M.q130_a1_praesumptioEstPeccatum) ∧
    (¬ C.corpusCaelesteIncorruptibile → M.q129_a3_magnanimitasEstVirtusMoralis ∧ M.q130_a1_praesumptioEstPeccatum) ∧
    (C.elementaQuattuorLocusNat → M.q129_a8_virtuosusSineFortunaManetMagnanimus ∧ M.q132_a3_inanisGloriaNonSemperEstMortale) ∧
    (¬ C.elementaQuattuorLocusNat → M.q129_a8_virtuosusSineFortunaManetMagnanimus ∧ M.q132_a3_inanisGloriaNonSemperEstMortale) := by
  have h129_3 := (thm_II_II_q129_a3 M hB).2.1
  have h129_8 := (thm_II_II_q129_a8 M hB).2.2.1
  have h130_1 := (thm_II_II_q130_a1 M hB).2.2.1
  have h132_3 := (thm_II_II_q132_a3 M hB).2.1
  exact ⟨fun _ => ⟨h129_3, h130_1⟩, fun _ => ⟨h129_3, h130_1⟩,
    fun _ => ⟨h129_8, h132_3⟩, fun _ => ⟨h129_8, h132_3⟩⟩

end FormalSumma.Adjudicated.II_II_Q128_Q132_DeFortitudine
