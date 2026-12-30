import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q21_Q22_DeSpe

/-!
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "Timor", "TimorServilis", "TimorFilialis", "Virtus", "Peccatum", "InanisGloria", "Superbia", "Desperatio", "Praeceptum", "Lex", "BonumArduumPossibile", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Possibile", "NecessariumExSuppositione", "ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Adjudicated formalization for ST II-II, qq. 21-22 (II_II_Q21_Q22_DeSpe, 6 articles): De praesumptione (q. 21, aa. 1-4) and De praeceptis ad spem et timorem pertinentibus (q. 22, aa. 1-2). Integrates ImplicitPremisesII_II_Q21_Q22_DeSpe (IP-0211..IP-0215), explicitly models non-bijective Disputatio article II-II.q21.a4, and exposes open Prop fields for Ω₀ instantiation and counterfactual mutant refutation."
-/

namespace FormalSumma.Adjudicated.II_II_Q21_Q22_DeSpe

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q21_Q22_DeSpe

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting `Respondeo ad` or `Respondeo` directly to objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold source of possibility in which hope and presumption trust (`II-II.q21.a1`, `II-II.q21.a4`). -/
inductive FundamentumPraesumptionis where
  | propriaVirtus
  | solaDeiVirtusEtMisericordia
  deriving DecidableEq, Repr

/-- Candidate motivating origins of presumption evaluated in `II-II.q21.a4`. -/
inductive OrigoVitiiPraesumptionis where
  | inanisGloria
  | superbia
  | ignorantia
  | delectatioCarnalis
  deriving DecidableEq, Repr

/-- Twofold division of fear (`II-II.q22.a2`): servile fear of punishment vs. filial reverence. -/
inductive GenusTimoris where
  | timorServilis
  | timorFilialis
  deriving DecidableEq, Repr

/-- Manner in which divine law induces hope and fear (`II-II.q22.a1-a2`). -/
inductive ModusPromulgationisPraecepti where
  | perModumPraeceptiProprie
  | perModumPromissionis
  | perModumComminationisPoenae
  | perModumMonitionisPostLegem
  deriving DecidableEq, Repr

/-- Finite carrier of virtues, vices, and acts appearing across `ST II-II, qq. 21-22`. -/
inductive LocusSpeiEtTimoris where
  | spes
  | praesumptioPropriaeVirtutis
  | praesumptioInDeiMisericordia
  | desperatio
  | timorServilis
  | timorFilialis
  | caritas
  | magnanimitas
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q21_a1 : ArticulusId := ⟨"II-II.q21.a1"⟩
def id_II_II_q21_a2 : ArticulusId := ⟨"II-II.q21.a2"⟩
def id_II_II_q21_a3 : ArticulusId := ⟨"II-II.q21.a3"⟩
def id_II_II_q21_a4 : ArticulusId := ⟨"II-II.q21.a4"⟩
def id_II_II_q22_a1 : ArticulusId := ⟨"II-II.q22.a1"⟩
def id_II_II_q22_a2 : ArticulusId := ⟨"II-II.q22.a2"⟩

def ratio_SecundumAmoremSui     : Ratio := ⟨"secundum conversionem ad bonum proprium"⟩
def ratio_QuoadModumPromissionis : Ratio := ⟨"per modum promissionis in prima promulgatione"⟩
def ratio_QuoadDifferentiationem : Ratio := ⟨"secundum differentiam specificam ordinis"⟩

/-! ### Open Adjudicated Domain State (`II_II_Q21_Q22_DeSpeState`) -/

/--
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "TimorServilis", "TimorFilialis", "Peccatum", "InanisGloria", "Superbia", "Lex", "Praeceptum"]
@english_summary "Open, universe-free carrier state for ST II-II, qq. 21-22 unifying explicit ImplicitPremises (IP-0211..IP-0215), Kernel modal/legal/distinction interfaces, independent Prop fields for all 6 articles, and the Disputatio resolution graph."
-/
structure II_II_Q21_Q22_DeSpeState where
  /-- Explicit unstated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0211`..`IP-0215`). -/
  ip : ImplicitPremisesII_II_Q21_Q22_DeSpe

  /-- Kernel structural interfaces. -/
  ordoModalis             : OrdoModalis
  lexDivina               : Lex ModusPromulgationisPraecepti
  qualPraesumptio         : QualifiedPred LocusSpeiEtTimoris Ratio
  distSpesEtPraesumptio   : DistinctioReEtRatione LocusSpeiEtTimoris

  -- II-II.q21.a1: Whether presumption trusts in God or in our own power
  obiectumSpeiBonumArduumPossibile           : Prop
  duplexPossibilitasPropriaEtDivina          : Prop
  praesumptioPropriaContraMagnanimitatem     : Prop
  praesumptioInDeumSinePaenitentiaVelMeritis : Prop
  praesumptioInDeumEstPeccatumInSpiritumSanctum : Prop
  praesumptioInDeumGraviorQuamInSeipsum      : Prop
  praesumptioInDeumIncluditAmoremSuiInordinatum : Prop

  -- II-II.q21.a2: Whether presumption is a sin
  appetitusConformisIntellectuiFalsoEstMalus : Prop
  praesumptioEstPeccatum                     : Prop
  genusActusPraesumptionis                   : GenusActus
  praesumptioMinusPeccatumQuamDesperatio     : Prop
  magisPropriumDeoMisereriQuamPunire         : Prop
  peccareCumPropositoPerseverandiAggravat    : Prop
  peccareCumPropositoPaenitendiDiminuit      : Prop

  -- II-II.q21.a3: Whether presumption is more opposed to fear than to hope
  praesumptioOpponiturSpeiPerSe              : Prop
  praesumptioOpponiturTimoriPerAccidens      : Prop
  praesumptioExcluditTimoremGenerice         : Prop
  praesumptioNonExcluditSpemTotaliterSedRectitudinem : Prop
  modusOppositionisAdSpem                    : CausalitasModus
  modusOppositionisAdTimorem                 : CausalitasModus

  -- II-II.q21.a4: Whether presumption arises from vainglory
  praesumptioPropriaOriturExInaniGloria      : Prop
  praesumptioInDeumOriturExSuperbia          : Prop
  praesumptioOriturExIgnorantiaTantum        : Prop
  praesumptioOriturExDelectationeCarnali     : Prop
  origoPraesumptionis                        : FundamentumPraesumptionis → OrigoVitiiPraesumptionis → Prop

  -- II-II.q22.a1: Whether there should be a precept of hope
  spesEstPraeambulumAdLegem                  : Prop
  lexDivinaEstVera                           : Prop
  lexDivinaVeraImplicaKernel                 : lexDivinaEstVera → estLexVera lexDivina
  praeceptumSpeiInPrimaPromulgationePerPromissionem : Prop
  praeceptumSpeiPostLegemPerMonitionemEtPraeceptum  : Prop
  necessitasSuppositionisPraeambuliSpei      : Prop
  praeceptumAffirmativumSpeiProhibetDesperationem   : Prop

  -- II-II.q22.a2: Whether there should have been given a precept of fear
  timorDuplexServilisEtFilialis              : Prop
  timorServilisInduciturPerComminationemPoenae : Prop
  timorFilialisEstPrincipiumReverentiaeEtExCaritate : Prop
  praeceptumTimorisFilialisInLegeCumCaritate : Prop
  inductioAdTimoremExcluditPraesumptionem    : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones                             : ArticulusId → Nat
  numSedContra                               : ArticulusId → Nat
  numResponsiones                            : ArticulusId → Nat
  resolvit                                   : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus                           : ArticulusId → Nat → Prop
  estArticulusNonBijectivus                  : ArticulusId → Prop

/-! ### Per-Article *Disputatio* Predicates & Doctrinal Clauses -/

/-- Disputatio predicate for `II-II.q21.a1` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q21_a1 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.numObiectiones id_II_II_q21_a1 = 3 ∧
  M.numSedContra id_II_II_q21_a1 = 1 ∧
  M.numResponsiones id_II_II_q21_a1 = 3 ∧
  M.resolvit id_II_II_q21_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q21_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q21_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q21.a2` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q21_a2 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.numObiectiones id_II_II_q21_a2 = 3 ∧
  M.numSedContra id_II_II_q21_a2 = 1 ∧
  M.numResponsiones id_II_II_q21_a2 = 3 ∧
  M.resolvit id_II_II_q21_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q21_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q21_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q21.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q21_a3 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.numObiectiones id_II_II_q21_a3 = 3 ∧
  M.numSedContra id_II_II_q21_a3 = 1 ∧
  M.numResponsiones id_II_II_q21_a3 = 3 ∧
  M.resolvit id_II_II_q21_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q21_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q21_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q21.a4` (3 OBJ, 1 SC, 0 RES; DirectResp on OBJ_1, OBJ_2, OBJ_3). -/
def disputatio_q21_a4 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q21_a4 ∧
  M.numObiectiones id_II_II_q21_a4 = 3 ∧
  M.numSedContra id_II_II_q21_a4 = 1 ∧
  M.numResponsiones id_II_II_q21_a4 = 0 ∧
  M.directeResponsus id_II_II_q21_a4 1 ∧
  M.directeResponsus id_II_II_q21_a4 2 ∧
  M.directeResponsus id_II_II_q21_a4 3

/-- Disputatio predicate for `II-II.q22.a1` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q22_a1 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.numObiectiones id_II_II_q22_a1 = 3 ∧
  M.numSedContra id_II_II_q22_a1 = 1 ∧
  M.numResponsiones id_II_II_q22_a1 = 3 ∧
  M.resolvit id_II_II_q22_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q22_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q22_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q22.a2` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q22_a2 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.numObiectiones id_II_II_q22_a2 = 3 ∧
  M.numSedContra id_II_II_q22_a2 = 1 ∧
  M.numResponsiones id_II_II_q22_a2 = 3 ∧
  M.resolvit id_II_II_q22_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q22_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q22_a2 3 3 .refutedPremise

/-- `II-II.q21.a1` doctrinal clause: twofold presumption and the sin against the Holy Ghost (`IP-0211`). -/
def clause_q21_a1 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  (M.ip.ip_0211_obiectum_spei_et_duplex_possibilitas →
    M.obiectumSpeiBonumArduumPossibile ∧
    M.duplexPossibilitasPropriaEtDivina ∧
    M.praesumptioPropriaContraMagnanimitatem ∧
    M.praesumptioInDeumSinePaenitentiaVelMeritis ∧
    M.praesumptioInDeumEstPeccatumInSpiritumSanctum ∧
    M.praesumptioInDeumGraviorQuamInSeipsum ∧
    M.praesumptioInDeumIncluditAmoremSuiInordinatum ∧
    M.ordoModalis.conveniens M.praesumptioInDeumGraviorQuamInSeipsum ∧
    ¬ M.qualPraesumptio.simpliciter .praesumptioInDeiMisericordia ∧
    M.qualPraesumptio.secundumQuid ratio_SecundumAmoremSui .praesumptioInDeiMisericordia) ∧
  disputatio_q21_a1 M

/-- `II-II.q21.a2` doctrinal clause: presumption is a sin, though less grave than despair (`IP-0212`). -/
def clause_q21_a2 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  (M.ip.ip_0212_conformitas_appetitus_intellectui_falso →
    M.appetitusConformisIntellectuiFalsoEstMalus ∧
    M.praesumptioEstPeccatum ∧
    M.genusActusPraesumptionis = .actusHumanus ∧
    M.praesumptioMinusPeccatumQuamDesperatio ∧
    M.magisPropriumDeoMisereriQuamPunire ∧
    M.peccareCumPropositoPerseverandiAggravat ∧
    M.peccareCumPropositoPaenitendiDiminuit) ∧
  disputatio_q21_a2 M

/-- `II-II.q21.a3` doctrinal clause: presumption is opposed *per se* to hope and *per accidens* to fear (`IP-0213`). -/
def clause_q21_a3 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  (M.ip.ip_0213_vitium_affine_contra_medium_spei →
    M.praesumptioOpponiturSpeiPerSe ∧
    M.praesumptioOpponiturTimoriPerAccidens ∧
    M.praesumptioExcluditTimoremGenerice ∧
    M.praesumptioNonExcluditSpemTotaliterSedRectitudinem ∧
    M.modusOppositionisAdSpem = .perSe ∧
    M.modusOppositionisAdTimorem = .perAccidens ∧
    M.distSpesEtPraesumptio.idemRe .spes .praesumptioInDeiMisericordia ∧
    M.distSpesEtPraesumptio.differensRatione .spes .praesumptioInDeiMisericordia) ∧
  disputatio_q21_a3 M

/-- `II-II.q21.a4` doctrinal clause: twofold origin from vainglory (own power) and pride (divine mercy) (`IP-0214`). -/
def clause_q21_a4 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  (M.ip.ip_0214_ordo_causalis_superbiae_et_inanis_gloriae →
    M.praesumptioPropriaOriturExInaniGloria ∧
    M.praesumptioInDeumOriturExSuperbia ∧
    ¬ M.praesumptioOriturExIgnorantiaTantum ∧
    ¬ M.praesumptioOriturExDelectationeCarnali ∧
    M.origoPraesumptionis .propriaVirtus .inanisGloria ∧
    M.origoPraesumptionis .solaDeiVirtusEtMisericordia .superbia ∧
    ¬ M.origoPraesumptionis .propriaVirtus .ignorantia ∧
    ¬ M.origoPraesumptionis .solaDeiVirtusEtMisericordia .delectatioCarnalis) ∧
  disputatio_q21_a4 M

/-- `II-II.q22.a1` doctrinal clause: hope as preamble of law induced by promise and later command (`IP-0215`). -/
def clause_q22_a1 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  (M.ip.ip_0215_praeambula_legis_et_duplex_timor →
    M.spesEstPraeambulumAdLegem ∧
    M.lexDivinaEstVera ∧
    M.praeceptumSpeiInPrimaPromulgationePerPromissionem ∧
    M.praeceptumSpeiPostLegemPerMonitionemEtPraeceptum ∧
    M.ordoModalis.necessariumExSuppositione M.necessitasSuppositionisPraeambuliSpei ∧
    M.necessitasSuppositionisPraeambuliSpei ∧
    M.praeceptumAffirmativumSpeiProhibetDesperationem ∧
    ¬ M.qualPraesumptio.simpliciter .spes ∧
    M.qualPraesumptio.secundumQuid ratio_QuoadModumPromissionis .spes) ∧
  disputatio_q22_a1 M

/-- `II-II.q22.a2` doctrinal clause: servile fear by threat of punishment vs. filial fear by precept with charity (`IP-0215`). -/
def clause_q22_a2 (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  (M.ip.ip_0215_praeambula_legis_et_duplex_timor →
    M.timorDuplexServilisEtFilialis ∧
    M.timorServilisInduciturPerComminationemPoenae ∧
    M.timorFilialisEstPrincipiumReverentiaeEtExCaritate ∧
    M.praeceptumTimorisFilialisInLegeCumCaritate ∧
    M.inductioAdTimoremExcluditPraesumptionem) ∧
  disputatio_q22_a2 M

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/--
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "Timor", "TimorServilis", "TimorFilialis", "InanisGloria", "Superbia", "Lex", "Praeceptum"]
@english_summary "Restrictive conjunction encoding Aquinas's core doctrines across all 6 articles of ST II-II, qq. 21-22 together with explicit ImplicitPremises (IP-0211..IP-0215) and Disputatio soundness (including non-bijective II-II.q21.a4)."
-/
def RespondeoBody (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  allNonPhysicalIP M.ip ∧
  clause_q21_a1 M ∧
  clause_q21_a2 M ∧
  clause_q21_a3 M ∧
  clause_q21_a4 M ∧
  clause_q22_a1 M ∧
  clause_q22_a2 M

/-! ### Per-Article Adjudicated Theorems (All 6 Articles) -/

/--
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "BonumArduumPossibile", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Presumption implies immoderate hope regarding either one's own power (against magnanimity) or God's power/mercy (hoping for pardon without repentance or glory without merits); the latter is properly the sin against the Holy Ghost and is graver in its genus (IP-0211). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q21_a1 (M : II_II_Q21_Q22_DeSpeState) (hB : RespondeoBody M) :
    M.obiectumSpeiBonumArduumPossibile ∧
    M.duplexPossibilitasPropriaEtDivina ∧
    M.praesumptioPropriaContraMagnanimitatem ∧
    M.praesumptioInDeumSinePaenitentiaVelMeritis ∧
    M.praesumptioInDeumEstPeccatumInSpiritumSanctum ∧
    M.praesumptioInDeumGraviorQuamInSeipsum ∧
    M.praesumptioInDeumIncluditAmoremSuiInordinatum ∧
    M.ordoModalis.possibile M.praesumptioInDeumGraviorQuamInSeipsum ∧
    ¬ M.qualPraesumptio.simpliciter .praesumptioInDeiMisericordia ∧
    M.qualPraesumptio.secundumQuid ratio_SecundumAmoremSui .praesumptioInDeiMisericordia ∧
    disputatio_q21_a1 M := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1
  have ⟨hObj, hDup, hMag, hSine, hSpir, hGrav, hAmor, hConv, hNSimp, hSec⟩ := hCore hIP
  have hBridge := M.ip.bridge_ip_0211_modalitas_et_possibilitas hIP
  have hPoss := hBridge.1 M.ordoModalis M.praesumptioInDeumGraviorQuamInSeipsum hConv
  have hQual := hBridge.2 M.qualPraesumptio .praesumptioInDeiMisericordia ratio_SecundumAmoremSui hNSimp hSec
  exact ⟨hObj, hDup, hMag, hSine, hSpir, hGrav, hAmor, hPoss, hQual.1, hQual.2, hDisp⟩

/--
@provenance st_id="II-II.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "Peccatum", "Desperatio", "ActusHumanus"]
@english_summary "Presumption is an appetitive movement (ActusHumanus) conformed to a false estimate of practical intellect concerning pardon without repentance or glory without merit, and is therefore a sin, though less grave than despair since mercy is more proper to God per se than punishment (IP-0212). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q21_a2 (M : II_II_Q21_Q22_DeSpeState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.appetitusConformisIntellectuiFalsoEstMalus ∧
    M.praesumptioEstPeccatum ∧
    M.genusActusPraesumptionis = .actusHumanus ∧
    M.genusActusPraesumptionis ≠ .actusHominis ∧
    M.praesumptioMinusPeccatumQuamDesperatio ∧
    M.magisPropriumDeoMisereriQuamPunire ∧
    M.peccareCumPropositoPerseverandiAggravat ∧
    M.peccareCumPropositoPaenitendiDiminuit ∧
    disputatio_q21_a2 M := by
  have hIP := hB.1.2.1
  have hActSep := M.ip.bridge_ip_0212_actus_humanus_et_intellectus hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.1
  have ⟨hApp, hPec, hGen, hMin, hMag, hAgg, hDim⟩ := hCore hIP
  refine ⟨hActSep, hApp, hPec, hGen, ?_, hMin, hMag, hAgg, hDim, hDisp⟩
  rw [hGen]
  exact hActSep

/--
@provenance st_id="II-II.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "Spes", "Timor", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Presumption appears manifestly opposed to servile fear (excluding fear generically), yet as a counterfeit kindred vice sharing the same generic movement and object as hope, it is opposed per se and more directly to hope by specific difference of inordinateness (IP-0213). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q21_a3 (M : II_II_Q21_Q22_DeSpeState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.praesumptioOpponiturSpeiPerSe ∧
    M.praesumptioOpponiturTimoriPerAccidens ∧
    M.praesumptioExcluditTimoremGenerice ∧
    M.praesumptioNonExcluditSpemTotaliterSedRectitudinem ∧
    M.modusOppositionisAdSpem = .perSe ∧
    M.modusOppositionisAdTimorem = .perAccidens ∧
    M.modusOppositionisAdSpem ≠ M.modusOppositionisAdTimorem ∧
    M.distSpesEtPraesumptio.idemRe .spes .praesumptioInDeiMisericordia ∧
    M.distSpesEtPraesumptio.differensRatione .spes .praesumptioInDeiMisericordia ∧
    disputatio_q21_a3 M := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0213_oppositio_per_se_et_affine hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1
  have ⟨hSpe, hTim, hExT, hExS, hMS, hMT, hId, hDiff⟩ := hCore hIP
  have hDist := hBridge.2 M.distSpesEtPraesumptio .spes .praesumptioInDeiMisericordia hId hDiff
  refine ⟨hBridge.1, hSpe, hTim, hExT, hExS, hMS, hMT, ?_, hDist.1, hDist.2, hDisp⟩
  rw [hMS, hMT]
  exact hBridge.1

/--
@provenance st_id="II-II.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "InanisGloria", "Superbia", "IdemRe", "DifferensRatione"]
@english_summary "Presumption relying on one's own power arises from vainglory (inanis gloria), whereas presumption upon divine mercy without conversion arises directly from pride (superbia), rather than from ignorance or carnal pleasure (IP-0214). Non-bijective Disputatio: 3 OBJ, 1 SC, 0 RES with DirectResp addressing OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_II_II_q21_a4 (M : II_II_Q21_Q22_DeSpeState) (hB : RespondeoBody M) :
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS) ∧
    M.praesumptioPropriaOriturExInaniGloria ∧
    M.praesumptioInDeumOriturExSuperbia ∧
    ¬ M.praesumptioOriturExIgnorantiaTantum ∧
    ¬ M.praesumptioOriturExDelectationeCarnali ∧
    M.origoPraesumptionis .propriaVirtus .inanisGloria ∧
    M.origoPraesumptionis .solaDeiVirtusEtMisericordia .superbia ∧
    ¬ M.origoPraesumptionis .propriaVirtus .ignorantia ∧
    ¬ M.origoPraesumptionis .solaDeiVirtusEtMisericordia .delectatioCarnalis ∧
    disputatio_q21_a4 M := by
  have hIP := hB.1.2.2.2.1
  have hDist := M.ip.bridge_ip_0214_origo_duplex_praesumptionis hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hIG, hSup, hNIgn, hNDel, hO1, hO2, hNO1, hNO2⟩ := hCore hIP
  exact ⟨hDist, hIG, hSup, hNIgn, hNDel, hO1, hO2, hNO1, hNO2, hDisp⟩

/--
@provenance st_id="II-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praeceptum", "Lex", "Desperatio", "NecessariumExSuppositione", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Hope is a preamble to the Law without which obedience is impossible; therefore in the first promulgation of the Law hope was induced by promise rather than bare command, and afterward by admonition and precept, implicitly forbidding despair (IP-0215). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q22_a1 (M : II_II_Q21_Q22_DeSpeState) (hB : RespondeoBody M) :
    M.spesEstPraeambulumAdLegem ∧
    M.lexDivinaEstVera ∧
    M.lexDivina.estOrdinatioRationis ∧
    M.lexDivina.adBonumCommune ∧
    M.praeceptumSpeiInPrimaPromulgationePerPromissionem ∧
    M.praeceptumSpeiPostLegemPerMonitionemEtPraeceptum ∧
    M.ordoModalis.necessariumExSuppositione M.necessitasSuppositionisPraeambuliSpei ∧
    M.ordoModalis.possibile M.necessitasSuppositionisPraeambuliSpei ∧
    M.necessitasSuppositionisPraeambuliSpei ∧
    M.praeceptumAffirmativumSpeiProhibetDesperationem ∧
    ¬ M.qualPraesumptio.simpliciter .spes ∧
    M.qualPraesumptio.secundumQuid ratio_QuoadModumPromissionis .spes ∧
    disputatio_q22_a1 M := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_0215_praeambula_et_lex hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.1
  have ⟨hPre, hVera, hProm, hPost, hSupp, hNec, hProh, hNSimp, hSec⟩ := hCore hIP
  have hLex := hBridge.1 M.lexDivina (M.lexDivinaVeraImplicaKernel hVera)
  have hPoss := hBridge.2 M.ordoModalis M.necessitasSuppositionisPraeambuliSpei hSupp
  exact ⟨hPre, hVera, hLex.1, hLex.2, hProm, hPost, hSupp, hPoss, hNec, hProh, hNSimp, hSec, hDisp⟩

/--
@provenance st_id="II-II.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TimorServilis", "TimorFilialis", "Praeceptum", "Lex", "Praesumptio"]
@english_summary "Fear is twofold: servile fear of punishment is induced in the Law by threat of punishment (and later admonition), whereas filial fear is the principle of divine reverence proceeding from charity and is directly commanded alongside charity; inducement to fear excludes presumption (IP-0215). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q22_a2 (M : II_II_Q21_Q22_DeSpeState) (hB : RespondeoBody M) :
    (GenusTimoris.timorServilis ≠ GenusTimoris.timorFilialis) ∧
    M.timorDuplexServilisEtFilialis ∧
    M.timorServilisInduciturPerComminationemPoenae ∧
    M.timorFilialisEstPrincipiumReverentiaeEtExCaritate ∧
    M.praeceptumTimorisFilialisInLegeCumCaritate ∧
    M.inductioAdTimoremExcluditPraesumptionem ∧
    disputatio_q22_a2 M := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2
  have ⟨hDup, hServ, hFil, hPrae, hExcl⟩ := hCore hIP
  refine ⟨?_, hDup, hServ, hFil, hPrae, hExcl, hDisp⟩
  decide

/-! ### Explicit Non-Bijective *Disputatio* Landmark (`II-II.q21.a4`) -/

/--
@provenance st_id="II-II.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "InanisGloria", "Superbia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q21.a4 certifying 3 OBJ, 1 SC, 0 RES (numResponsiones < numObiectiones), and DirectRespondeo addressing OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q21_a4_non_bijective
    (M : II_II_Q21_Q22_DeSpeState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q21_a4 ∧
    M.numObiectiones id_II_II_q21_a4 = 3 ∧
    M.numSedContra id_II_II_q21_a4 = 1 ∧
    M.numResponsiones id_II_II_q21_a4 = 0 ∧
    M.numResponsiones id_II_II_q21_a4 < M.numObiectiones id_II_II_q21_a4 ∧
    M.directeResponsus id_II_II_q21_a4 1 ∧
    M.directeResponsus id_II_II_q21_a4 2 ∧
    M.directeResponsus id_II_II_q21_a4 3 := by
  have hDisp := (thm_II_II_q21_a4 M hB).2.2.2.2.2.2.2.2.2
  rcases hDisp with ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/-! ### Constructive Consistency & Mutant-Refutation Witnesses -/

private def canonicalWitness : II_II_Q21_Q22_DeSpeState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexDivina := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun m => m = .perModumPraeceptiProprie ∨ m = .perModumPromissionis
  }
  qualPraesumptio := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      (r = ratio_SecundumAmoremSui ∧ x = .praesumptioInDeiMisericordia) ∨
      (r = ratio_QuoadModumPromissionis ∧ x = .spes)
  }
  distSpesEtPraesumptio := {
    idemRe := fun a b =>
      (a = .spes ∧ b = .praesumptioInDeiMisericordia) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  obiectumSpeiBonumArduumPossibile := True
  duplexPossibilitasPropriaEtDivina := True
  praesumptioPropriaContraMagnanimitatem := True
  praesumptioInDeumSinePaenitentiaVelMeritis := True
  praesumptioInDeumEstPeccatumInSpiritumSanctum := True
  praesumptioInDeumGraviorQuamInSeipsum := True
  praesumptioInDeumIncluditAmoremSuiInordinatum := True
  appetitusConformisIntellectuiFalsoEstMalus := True
  praesumptioEstPeccatum := True
  genusActusPraesumptionis := .actusHumanus
  praesumptioMinusPeccatumQuamDesperatio := True
  magisPropriumDeoMisereriQuamPunire := True
  peccareCumPropositoPerseverandiAggravat := True
  peccareCumPropositoPaenitendiDiminuit := True
  praesumptioOpponiturSpeiPerSe := True
  praesumptioOpponiturTimoriPerAccidens := True
  praesumptioExcluditTimoremGenerice := True
  praesumptioNonExcluditSpemTotaliterSedRectitudinem := True
  modusOppositionisAdSpem := .perSe
  modusOppositionisAdTimorem := .perAccidens
  praesumptioPropriaOriturExInaniGloria := True
  praesumptioInDeumOriturExSuperbia := True
  praesumptioOriturExIgnorantiaTantum := False
  praesumptioOriturExDelectationeCarnali := False
  origoPraesumptionis := fun f o =>
    (f = .propriaVirtus ∧ o = .inanisGloria) ∨
    (f = .solaDeiVirtusEtMisericordia ∧ o = .superbia)
  spesEstPraeambulumAdLegem := True
  lexDivinaEstVera := True
  lexDivinaVeraImplicaKernel := fun _ => ⟨trivial, trivial, trivial, trivial⟩
  praeceptumSpeiInPrimaPromulgationePerPromissionem := True
  praeceptumSpeiPostLegemPerMonitionemEtPraeceptum := True
  necessitasSuppositionisPraeambuliSpei := True
  praeceptumAffirmativumSpeiProhibetDesperationem := True
  timorDuplexServilisEtFilialis := True
  timorServilisInduciturPerComminationemPoenae := True
  timorFilialisEstPrincipiumReverentiaeEtExCaritate := True
  praeceptumTimorisFilialisInLegeCumCaritate := True
  inductioAdTimoremExcluditPraesumptionem := True
  numObiectiones := fun _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid => if aid = id_II_II_q21_a4 then 0 else 3
  resolvit := fun aid res obj mode =>
    aid ≠ id_II_II_q21_a4 ∧
    ((res = 1 ∧ obj = 1) ∨ (res = 2 ∧ obj = 2) ∨ (res = 3 ∧ obj = 3)) ∧
    mode = .refutedPremise
  directeResponsus := fun aid obj =>
    aid = id_II_II_q21_a4 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q21_a4

/--
@provenance st_id="II-II.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "TimorServilis", "TimorFilialis"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q21_Q22_DeSpeState, RespondeoBody M := by
  refine ⟨canonicalWitness, defaultIP_all_hold, ?_⟩
  simp [canonicalWitness, clause_q21_a1, clause_q21_a2, clause_q21_a3,
        clause_q21_a4, clause_q22_a1, clause_q22_a2,
        disputatio_q21_a1, disputatio_q21_a2, disputatio_q21_a3,
        disputatio_q21_a4, disputatio_q22_a1, disputatio_q22_a2,
        id_II_II_q21_a1, id_II_II_q21_a2, id_II_II_q21_a3,
        id_II_II_q21_a4, id_II_II_q22_a1, id_II_II_q22_a2,
        ratio_SecundumAmoremSui, ratio_QuoadModumPromissionis]

/--
@provenance st_id="II-II.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "Peccatum", "Spes", "Timor", "Superbia"]
@english_summary "Non-vacuity witness demonstrating representative counterfeit mutants (denying presumption is a sin, inverting per se opposition from hope to fear, or denying superbia origin) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q21_Q22_DeSpeState, ¬ M.praesumptioEstPeccatum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q21_Q22_DeSpeState, M.modusOppositionisAdSpem = .perAccidens ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q21_Q22_DeSpeState, M.praesumptioOriturExIgnorantiaTantum ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with praesumptioEstPeccatum := False }, id, ?_⟩,
          ⟨{ canonicalWitness with modusOppositionisAdSpem := .perAccidens }, rfl, ?_⟩,
          ⟨{ canonicalWitness with praesumptioOriturExIgnorantiaTantum := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q21_a2 _ hB).2.2.1
  · intro hB
    have h := (thm_II_II_q21_a3 _ hB).2.2.2.2.2.1
    cases h
  · intro hB
    exact (thm_II_II_q21_a4 _ hB).2.2.2.1 trivial

end FormalSumma.Adjudicated.II_II_Q21_Q22_DeSpe
