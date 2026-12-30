import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q32_Q35_DeCaritate

/-!
@provenance st_id="II-II.q32.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "Misericordia", "Superfluum", "Necessarium", "Iustitia", "Restitutio", "CorrectioFraterna", "Correptio", "Fama", "Odium", "Invidia", "Acedia", "Tristitia", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "StatusViae"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 32-35 (De Caritate: eleemosyna, correctio fraterna, odium, acedia), covering all 28 articles, explicit ImplicitPremises (IP-0321..IP-0351) integration without PhysicalCosmology leakage, and many-to-many Disputatio resolution theorems."
-/
namespace FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q32_Q35_DeCaritate

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Distinction between spiritual and corporal almsdeeds (`II-II.q32.a2-a4`). -/
inductive GenusEleemosynae where
  | spiritualis
  | corporalis
  deriving DecidableEq, Repr

/-- Twofold necessity regulating the precept of almsgiving (`II-II.q32.a6`). -/
inductive ModusNecessarii where
  | necessariumNaturae
  | necessariumStatus
  | superfluum
  deriving DecidableEq, Repr

/-- Distinction between charitable fraternal correction and judicial/punitive correction (`II-II.q33.a1, a3-a4`). -/
inductive ModusCorrectionis where
  | correctioFraternaCaritatis
  | correptioPraelatiIustitiae
  deriving DecidableEq, Repr

/-- Canonical finite carrier of moral/spiritual referents across `II-II` qq. 32-35. -/
inductive LocusCaritatis where
  | deusIpse
  | proximusPersona
  | proximusCulpa
  | peccator
  | praelatus
  | subditus
  | eleemosynaSpiritualis
  | eleemosynaCorporalis
  | acediaConsensa
  | acediaSensualitatis
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q32_a1  : ArticulusId := ⟨"II-II.q32.a1"⟩
def id_II_II_q32_a2  : ArticulusId := ⟨"II-II.q32.a2"⟩
def id_II_II_q32_a3  : ArticulusId := ⟨"II-II.q32.a3"⟩
def id_II_II_q32_a4  : ArticulusId := ⟨"II-II.q32.a4"⟩
def id_II_II_q32_a5  : ArticulusId := ⟨"II-II.q32.a5"⟩
def id_II_II_q32_a6  : ArticulusId := ⟨"II-II.q32.a6"⟩
def id_II_II_q32_a7  : ArticulusId := ⟨"II-II.q32.a7"⟩
def id_II_II_q32_a8  : ArticulusId := ⟨"II-II.q32.a8"⟩
def id_II_II_q32_a9  : ArticulusId := ⟨"II-II.q32.a9"⟩
def id_II_II_q32_a10 : ArticulusId := ⟨"II-II.q32.a10"⟩

def id_II_II_q33_a1  : ArticulusId := ⟨"II-II.q33.a1"⟩
def id_II_II_q33_a2  : ArticulusId := ⟨"II-II.q33.a2"⟩
def id_II_II_q33_a3  : ArticulusId := ⟨"II-II.q33.a3"⟩
def id_II_II_q33_a4  : ArticulusId := ⟨"II-II.q33.a4"⟩
def id_II_II_q33_a5  : ArticulusId := ⟨"II-II.q33.a5"⟩
def id_II_II_q33_a6  : ArticulusId := ⟨"II-II.q33.a6"⟩
def id_II_II_q33_a7  : ArticulusId := ⟨"II-II.q33.a7"⟩
def id_II_II_q33_a8  : ArticulusId := ⟨"II-II.q33.a8"⟩

def id_II_II_q34_a1  : ArticulusId := ⟨"II-II.q34.a1"⟩
def id_II_II_q34_a2  : ArticulusId := ⟨"II-II.q34.a2"⟩
def id_II_II_q34_a3  : ArticulusId := ⟨"II-II.q34.a3"⟩
def id_II_II_q34_a4  : ArticulusId := ⟨"II-II.q34.a4"⟩
def id_II_II_q34_a5  : ArticulusId := ⟨"II-II.q34.a5"⟩
def id_II_II_q34_a6  : ArticulusId := ⟨"II-II.q34.a6"⟩

def id_II_II_q35_a1  : ArticulusId := ⟨"II-II.q35.a1"⟩
def id_II_II_q35_a2  : ArticulusId := ⟨"II-II.q35.a2"⟩
def id_II_II_q35_a3  : ArticulusId := ⟨"II-II.q35.a3"⟩
def id_II_II_q35_a4  : ArticulusId := ⟨"II-II.q35.a4"⟩

def ratio_MedianteMisericordia       : Ratio := ⟨"mediante misericordia"⟩
def ratio_ExExtremaNecessitate       : Ratio := ⟨"in casu extremae necessitatis"⟩
def ratio_ExRadiceCaritatis          : Ratio := ⟨"secundum quod procedit ex caritate"⟩
def ratio_AdmonitioneReverenti       : Ratio := ⟨"per admonitionem privatam et reverentem"⟩
def ratio_ExParteAversionisInternae  : Ratio := ⟨"ex parte interioris aversionis a bono"⟩
def ratio_SineConsensuRationis       : Ratio := ⟨"in sensualitate sine consensu rationis"⟩

/-! ### Canonical Domain State (`II_II_Q32_Q35_DeCaritateState`) -/

/--
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "CorrectioFraterna", "Odium", "Acedia", "Simpliciter", "SecundumQuid", "Iustitia"]
@english_summary "Open record state for ST II-II qq. 32-35 unifying explicit ImplicitPremises (IP-0321..IP-0351), Kernel interfaces, doctrinal propositions for all 28 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q32_Q35_DeCaritateState where
  -- Explicit unstated bridge premises (IP-0321..IP-0351; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q32_Q35_DeCaritate.ImplicitPremisesII_II_Q32_Q35_DeCaritate

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  distNaturaEtCulpa         : DistinctioReEtRatione LocusCaritatis
  qualEleemosynaCaritatis   : QualifiedPred LocusCaritatis Ratio
  qualPrimatusCorporalis    : QualifiedPred LocusCaritatis Ratio
  qualEffectusSpiritualis   : QualifiedPred LocusCaritatis Ratio
  qualCorrectioPraelati     : QualifiedPred LocusCaritatis Ratio
  qualGravitasOdiiProximi   : QualifiedPred LocusCaritatis Ratio
  qualAcediaMortalis        : QualifiedPred LocusCaritatis Ratio
  statusOdiiDei             : PerSeNotumStatus
  mediumEleemosynae         : MediumVirtutis
  mediumRestitutionis       : MediumVirtutis
  causalitasOdiiDei         : CausalitasModus
  statusViaAcediae          : StatusViae

  -- Core doctrinal state: Quaestio 32 (De Eleemosyna, aa. 1-10)
  -- a1: Almsgiving as act of charity via mercy
  eleemosynaEstActusCaritatisMedianteMisericordia : Prop
  eleemosynaEstActusElicitusCaritatisImmediate    : Prop
  -- a2: Enumeration of seven corporal and seven spiritual works
  enumeratioSeptemEtSeptemEleemosynarumConveniens : Prop
  corporalesEtSpiritualesRespondantDefectibus    : Prop
  -- a3: Spiritual vs. corporal alms
  eleemosynaSpiritualisPotiorSimpliciter          : Prop
  eleemosynaCorporalisPotiorSimpliciter           : Prop
  -- a4: Spiritual effect of corporal alms
  eleemosynaCorporalisHabetEffectumSpiritualemExCaritate : Prop
  eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola : Prop
  -- a5: Almsgiving as matter of precept
  eleemosynaSubPraeceptoAffirmativo               : Prop
  praeceptumObligatExSuperfluoEtExtremaNecessitate : Prop
  -- a6: Giving from what is necessary
  dandumDeNecessarioStatusExConsilio              : Prop
  dandumDeNecessarioNaturaeRegulariter            : Prop
  -- a7: Ill-gotten goods and restitution
  iniusteAcquisitumCumDebitoRestitutionisNonDandum : Prop
  restitutioIustitiaePraeceditEleemosynam         : Prop
  -- a8: Giving by one under another's power
  subditusPotestDareDePeculioVelExtremaNecessitate : Prop
  subditusPotestDareBonaDominiSineLicentiaRegulariter : Prop
  -- a9: Order of giving to those more closely united
  magisConiunctisPerSePotiusDandaEleemosyna       : Prop
  ordoProximitatisCeditExtremaeNecessitati        : Prop
  -- a10: Mode of giving abundantly
  eleemosynaDandaAbundanterSecundumRationem       : Prop
  prodigalitasInEleemosynaEstLaudabilis           : Prop

  -- Core doctrinal state: Quaestio 33 (De Correctione Fraterna, aa. 1-8)
  -- a1: Fraternal correction as act of charity
  correctioFraternaEstActusCaritatis              : Prop
  correctioFraternaIdemCumCorreptioIustitiae      : Prop
  -- a2: Fraternal correction as matter of precept
  correctioFraternaEstSubPraeceptoAffirmativo     : Prop
  obligatSemperEtAdSemperSineOpportunitate        : Prop
  -- a3: Belongs to all vs. prelates
  correctioCaritativaOmniumEst                    : Prop
  correptioCoactivaSolorumPraelatorum             : Prop
  -- a4: Correcting one's prelate
  subditusDebetCorrigerePraelatumCumReverentia    : Prop
  subditusHabetCoactionemSuperPraelatum           : Prop
  -- a5: Whether a sinner can correct
  peccatorPotestCorrigereCumHumilitate            : Prop
  peccatorFitMinusIdoneusPropterScandalum         : Prop
  peccatumTollitOmnemPotestatemCorrigendi         : Prop
  -- a6: Forbearing when offender becomes worse
  omittendaCorrectioSiProbabiliterFitDeterior     : Prop
  semperCorrigendumEtiamCumCertaDeterioratione    : Prop
  -- a7: Secret admonition before denunciation
  secretaAdmonitioPraeceditDenuntiationemInOccultis : Prop
  famaProximiCustodiendaQuantumPossibile          : Prop
  -- a8: Witnesses before public denunciation
  testiumInductioPraeceditDenuntiationemPublicam  : Prop
  denuntiatioPublicaStatimSineTestibusInOccultis  : Prop

  -- Core doctrinal state: Quaestio 34 (De Odio, aa. 1-6)
  -- a1: Possibility of hating God
  deusOdioHaberiPotestPerAccidensInVia            : Prop
  deusOdioHaberiPotestAbIntuentibusEssentiam      : Prop
  -- a2: Hatred of God as greatest sin
  odiumDeiEstMaximumPeccatorum                    : Prop
  odiumDeiEstMinusInfidelitate                    : Prop
  -- a3: Hatred of neighbor
  odiumNaturaeProximiSemperEstPeccatum            : Prop
  odiumCulpaeProximiEstVirtuosum                 : Prop
  -- a4: Hatred of neighbor vs. other sins against neighbor
  odiumProximiNonEstMaximumQuoadNocumentumExternum : Prop
  odiumProximiEstMaximumExParteAversionisInternae : Prop
  -- a5: Whether hatred is a capital sin
  odiumEstVitiumCapitale                          : Prop
  odiumEstUltimaParsAversionisNonPrincipium       : Prop
  -- a6: Origin of hatred from envy
  odiumProximiOriturExInvidia                     : Prop
  invidiaApprehenditBonumProximiUtMalumProprium   : Prop

  -- Core doctrinal state: Quaestio 35 (De Acedia, aa. 1-4)
  -- a1: Sloth as a sin
  acediaEstTristitiaVoluntariaDeBonoDivino        : Prop
  acediaEstPeccatum                               : Prop
  -- a2: Sloth as a special vice
  acediaEstSpecialeVitium                         : Prop
  acediaOpponiturGaudioCaritatis                  : Prop
  -- a3: Sloth as a mortal sin
  acediaEstMortaleExGenereSuo                     : Prop
  acediaSineConsensuRationisEstVenialis           : Prop
  -- a4: Sloth as a capital vice
  acediaEstVitiumCapitale                         : Prop
  fugaTristitiaeGeneratMultaPeccata               : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 28 Articles) -/

/-- Non-bijective Disputatio predicate for `II-II.q32.a1` (4 OBJ, 1 SC, 3 RES; DirectResp OBJ_3). -/
def disputatio_q32_a1 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q32_a1 ∧
  M.numObiectiones id_II_II_q32_a1 = 4 ∧
  M.numSedContra id_II_II_q32_a1 = 1 ∧
  M.numResponsiones id_II_II_q32_a1 = 3 ∧
  M.directeResponsus id_II_II_q32_a1 3 ∧
  M.resolvit id_II_II_q32_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q32_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q32_a1 3 4 .refutedPremise

def disputatio_q32_a2 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q32_a2 = 4 ∧
  M.numSedContra id_II_II_q32_a2 = 1 ∧
  M.numResponsiones id_II_II_q32_a2 = 4 ∧
  M.resolvit id_II_II_q32_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q32_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q32_a2 4 4 .refutedPremise

def disputatio_q32_a3 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q32_a3 = 3 ∧
  M.numSedContra id_II_II_q32_a3 = 1 ∧
  M.numResponsiones id_II_II_q32_a3 = 3 ∧
  M.resolvit id_II_II_q32_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q32_a3 3 3 .refutedPremise

def disputatio_q32_a4 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q32_a4 = 3 ∧
  M.numSedContra id_II_II_q32_a4 = 1 ∧
  M.numResponsiones id_II_II_q32_a4 = 3 ∧
  M.resolvit id_II_II_q32_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q32_a4 3 3 .refutedPremise

def disputatio_q32_a5 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q32_a5 = 4 ∧
  M.numSedContra id_II_II_q32_a5 = 1 ∧
  M.numResponsiones id_II_II_q32_a5 = 4 ∧
  M.resolvit id_II_II_q32_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q32_a5 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q32_a5 4 4 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q32.a6` (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1..3). -/
def disputatio_q32_a6 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q32_a6 ∧
  M.numObiectiones id_II_II_q32_a6 = 3 ∧
  M.numSedContra id_II_II_q32_a6 = 1 ∧
  M.numResponsiones id_II_II_q32_a6 = 0 ∧
  M.directeResponsus id_II_II_q32_a6 1 ∧
  M.directeResponsus id_II_II_q32_a6 2 ∧
  M.directeResponsus id_II_II_q32_a6 3

def disputatio_q32_a7 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q32_a7 = 3 ∧
  M.numSedContra id_II_II_q32_a7 = 1 ∧
  M.numResponsiones id_II_II_q32_a7 = 3 ∧
  M.resolvit id_II_II_q32_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q32_a7 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q32.a8` (4 OBJ, 1 SC, 3 RES; DirectResp OBJ_4). -/
def disputatio_q32_a8 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q32_a8 ∧
  M.numObiectiones id_II_II_q32_a8 = 4 ∧
  M.numSedContra id_II_II_q32_a8 = 1 ∧
  M.numResponsiones id_II_II_q32_a8 = 3 ∧
  M.directeResponsus id_II_II_q32_a8 4 ∧
  M.resolvit id_II_II_q32_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a8 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q32_a8 3 3 .refutedPremise

def disputatio_q32_a9 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q32_a9 = 3 ∧
  M.numSedContra id_II_II_q32_a9 = 1 ∧
  M.numResponsiones id_II_II_q32_a9 = 3 ∧
  M.resolvit id_II_II_q32_a9 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a9 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q32_a9 3 3 .refutedPremise

def disputatio_q32_a10 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q32_a10 = 3 ∧
  M.numSedContra id_II_II_q32_a10 = 1 ∧
  M.numResponsiones id_II_II_q32_a10 = 3 ∧
  M.resolvit id_II_II_q32_a10 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q32_a10 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q32_a10 3 3 .refutedPremise

def disputatio_q33_a1 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q33_a1 = 3 ∧
  M.numSedContra id_II_II_q33_a1 = 1 ∧
  M.numResponsiones id_II_II_q33_a1 = 3 ∧
  M.resolvit id_II_II_q33_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q33_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a1 3 3 .refutedPremise

def disputatio_q33_a2 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q33_a2 = 4 ∧
  M.numSedContra id_II_II_q33_a2 = 1 ∧
  M.numResponsiones id_II_II_q33_a2 = 4 ∧
  M.resolvit id_II_II_q33_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q33_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a2 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q33_a2 4 4 .refutedPremise

/-- Non-bijective many-to-many Disputatio predicate for `II-II.q33.a3` (`RES_1 -> OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q33_a3 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q33_a3 ∧
  M.numObiectiones id_II_II_q33_a3 = 3 ∧
  M.numSedContra id_II_II_q33_a3 = 1 ∧
  M.numResponsiones id_II_II_q33_a3 = 3 ∧
  M.resolvit id_II_II_q33_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q33_a3 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a3 1 3 .refutedPremise ∧
  M.resolvit id_II_II_q33_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a3 3 3 .distinguishedSecundumQuid

def disputatio_q33_a4 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q33_a4 = 3 ∧
  M.numSedContra id_II_II_q33_a4 = 1 ∧
  M.numResponsiones id_II_II_q33_a4 = 3 ∧
  M.resolvit id_II_II_q33_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q33_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a4 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q33.a5` (3 OBJ, 1 SC, 1 RES; DirectResp OBJ_2, OBJ_3). -/
def disputatio_q33_a5 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q33_a5 ∧
  M.numObiectiones id_II_II_q33_a5 = 3 ∧
  M.numSedContra id_II_II_q33_a5 = 1 ∧
  M.numResponsiones id_II_II_q33_a5 = 1 ∧
  M.directeResponsus id_II_II_q33_a5 2 ∧
  M.directeResponsus id_II_II_q33_a5 3 ∧
  M.resolvit id_II_II_q33_a5 1 1 .refutedPremise

def disputatio_q33_a6 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q33_a6 = 3 ∧
  M.numSedContra id_II_II_q33_a6 = 1 ∧
  M.numResponsiones id_II_II_q33_a6 = 3 ∧
  M.resolvit id_II_II_q33_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q33_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a6 3 3 .refutedPremise

def disputatio_q33_a7 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q33_a7 = 5 ∧
  M.numSedContra id_II_II_q33_a7 = 1 ∧
  M.numResponsiones id_II_II_q33_a7 = 5 ∧
  M.resolvit id_II_II_q33_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q33_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a7 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q33_a7 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q33_a7 5 5 .refutedPremise

def disputatio_q33_a8 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q33_a8 = 4 ∧
  M.numSedContra id_II_II_q33_a8 = 1 ∧
  M.numResponsiones id_II_II_q33_a8 = 4 ∧
  M.resolvit id_II_II_q33_a8 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q33_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q33_a8 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q33_a8 4 4 .refutedPremise

def disputatio_q34_a1 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q34_a1 = 3 ∧
  M.numSedContra id_II_II_q34_a1 = 1 ∧
  M.numResponsiones id_II_II_q34_a1 = 3 ∧
  M.resolvit id_II_II_q34_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q34_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q34_a1 3 3 .refutedPremise

def disputatio_q34_a2 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q34_a2 = 3 ∧
  M.numSedContra id_II_II_q34_a2 = 1 ∧
  M.numResponsiones id_II_II_q34_a2 = 3 ∧
  M.resolvit id_II_II_q34_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q34_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q34_a2 3 3 .refutedPremise

def disputatio_q34_a3 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q34_a3 = 3 ∧
  M.numSedContra id_II_II_q34_a3 = 1 ∧
  M.numResponsiones id_II_II_q34_a3 = 3 ∧
  M.resolvit id_II_II_q34_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q34_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q34_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q34.a4` (2 OBJ, 2 SC, 0 RES; DirectResp OBJ_1, OBJ_2). -/
def disputatio_q34_a4 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q34_a4 ∧
  M.numObiectiones id_II_II_q34_a4 = 2 ∧
  M.numSedContra id_II_II_q34_a4 = 2 ∧
  M.numResponsiones id_II_II_q34_a4 = 0 ∧
  M.directeResponsus id_II_II_q34_a4 1 ∧
  M.directeResponsus id_II_II_q34_a4 2

def disputatio_q34_a5 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q34_a5 = 3 ∧
  M.numSedContra id_II_II_q34_a5 = 1 ∧
  M.numResponsiones id_II_II_q34_a5 = 3 ∧
  M.resolvit id_II_II_q34_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q34_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q34_a5 3 3 .distinguishedSecundumQuid

def disputatio_q34_a6 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q34_a6 = 3 ∧
  M.numSedContra id_II_II_q34_a6 = 1 ∧
  M.numResponsiones id_II_II_q34_a6 = 3 ∧
  M.resolvit id_II_II_q34_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q34_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q34_a6 3 3 .distinguishedSecundumQuid

def disputatio_q35_a1 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q35_a1 = 4 ∧
  M.numSedContra id_II_II_q35_a1 = 1 ∧
  M.numResponsiones id_II_II_q35_a1 = 4 ∧
  M.resolvit id_II_II_q35_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q35_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q35_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q35_a1 4 4 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q35.a2` (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1..3). -/
def disputatio_q35_a2 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q35_a2 ∧
  M.numObiectiones id_II_II_q35_a2 = 3 ∧
  M.numSedContra id_II_II_q35_a2 = 1 ∧
  M.numResponsiones id_II_II_q35_a2 = 0 ∧
  M.directeResponsus id_II_II_q35_a2 1 ∧
  M.directeResponsus id_II_II_q35_a2 2 ∧
  M.directeResponsus id_II_II_q35_a2 3

def disputatio_q35_a3 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q35_a3 = 3 ∧
  M.numSedContra id_II_II_q35_a3 = 1 ∧
  M.numResponsiones id_II_II_q35_a3 = 3 ∧
  M.resolvit id_II_II_q35_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q35_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q35_a3 3 3 .refutedPremise

def disputatio_q35_a4 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q35_a4 = 3 ∧
  M.numSedContra id_II_II_q35_a4 = 1 ∧
  M.numResponsiones id_II_II_q35_a4 = 3 ∧
  M.resolvit id_II_II_q35_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q35_a4 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q35_a4 3 3 .refutedPremise

/-! ### Restrictive `RespondeoBody` Conjoining Implicit Premises, Doctrine, and Disputatio -/

/-- Explicit conjunction of the five Scholastic bridge premises (`IP-0321..IP-0351`). -/
def body_implicit_premises (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  M.ip.ip_0321_caritas_elicita_et_primatus_boni_spiritualis ∧
  M.ip.ip_0322_praeceptum_affirmativum_superflua_et_iustitia ∧
  M.ip.ip_0331_correctio_fraterna_ordo_et_prudentia ∧
  M.ip.ip_0341_odium_per_accidens_et_ratio_boni ∧
  M.ip.ip_0351_acedia_tristitia_de_bono_divino

/-- Core doctrinal conjunction for `ST II-II, q. 32` (aa. 1-10). -/
def body_q32 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  -- q32.a1: Almsgiving as act of charity commanded via mercy
  (M.eleemosynaEstActusCaritatisMedianteMisericordia ∧
   ¬ M.eleemosynaEstActusElicitusCaritatisImmediate ∧
   ¬ M.qualEleemosynaCaritatis.simpliciter .eleemosynaCorporalis ∧
   M.qualEleemosynaCaritatis.secundumQuid ratio_MedianteMisericordia .eleemosynaCorporalis) ∧
  -- q32.a2: Seven corporal and seven spiritual works of mercy
  (M.enumeratioSeptemEtSeptemEleemosynarumConveniens ∧
   M.corporalesEtSpiritualesRespondantDefectibus ∧
   M.ordoModalis.conveniens M.enumeratioSeptemEtSeptemEleemosynarumConveniens) ∧
  -- q32.a3: Spiritual alms superior simpliciter; corporal alms secundum quid
  (M.eleemosynaSpiritualisPotiorSimpliciter ∧
   ¬ M.eleemosynaCorporalisPotiorSimpliciter ∧
   ¬ M.qualPrimatusCorporalis.simpliciter .eleemosynaCorporalis ∧
   M.qualPrimatusCorporalis.secundumQuid ratio_ExExtremaNecessitate .eleemosynaCorporalis) ∧
  -- q32.a4: Corporal alms have spiritual effect insofar as grounded in charity
  (M.eleemosynaCorporalisHabetEffectumSpiritualemExCaritate ∧
   ¬ M.eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola ∧
   ¬ M.qualEffectusSpiritualis.simpliciter .eleemosynaCorporalis ∧
   M.qualEffectusSpiritualis.secundumQuid ratio_ExRadiceCaritatis .eleemosynaCorporalis) ∧
  -- q32.a5: Almsgiving falls under affirmative precept for superflua & extreme need
  (M.eleemosynaSubPraeceptoAffirmativo ∧
   M.praeceptumObligatExSuperfluoEtExtremaNecessitate) ∧
  -- q32.a6: Giving from necessarium status belongs to counsel, not regular precept
  (M.dandumDeNecessarioStatusExConsilio ∧
   ¬ M.dandumDeNecessarioNaturaeRegulariter ∧
   M.ordoModalis.conveniens M.dandumDeNecessarioStatusExConsilio) ∧
  -- q32.a7: Commutative justice restitution precedes almsgiving
  (M.iniusteAcquisitumCumDebitoRestitutionisNonDandum ∧
   M.restitutioIustitiaePraeceditEleemosynam ∧
   M.mediumRestitutionis = .mediumRei ∧
   M.mediumEleemosynae = .mediumRationis) ∧
  -- q32.a8: Subordinates give from peculium or in extreme necessity
  (M.subditusPotestDareDePeculioVelExtremaNecessitate ∧
   ¬ M.subditusPotestDareBonaDominiSineLicentiaRegulariter) ∧
  -- q32.a9: Order of proximity tempered by urgency of need
  (M.magisConiunctisPerSePotiusDandaEleemosyna ∧
   M.ordoProximitatisCeditExtremaeNecessitati) ∧
  -- q32.a10: Giving abundantly according to rational measure
  (M.eleemosynaDandaAbundanterSecundumRationem ∧
   ¬ M.prodigalitasInEleemosynaEstLaudabilis)

/-- Core doctrinal conjunction for `ST II-II, q. 33` (aa. 1-8). -/
def body_q33 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  -- q33.a1: Fraternal correction as act of charity
  (M.correctioFraternaEstActusCaritatis ∧
   ¬ M.correctioFraternaIdemCumCorreptioIustitiae) ∧
  -- q33.a2: Affirmative precept binding opportunely
  (M.correctioFraternaEstSubPraeceptoAffirmativo ∧
   ¬ M.obligatSemperEtAdSemperSineOpportunitate) ∧
  -- q33.a3: Charitable correction for all vs. coercive for prelates
  (M.correctioCaritativaOmniumEst ∧
   M.correptioCoactivaSolorumPraelatorum) ∧
  -- q33.a4: Subjects admonish prelates with reverence, without coercion
  (M.subditusDebetCorrigerePraelatumCumReverentia ∧
   ¬ M.subditusHabetCoactionemSuperPraelatum ∧
   ¬ M.qualCorrectioPraelati.simpliciter .praelatus ∧
   M.qualCorrectioPraelati.secundumQuid ratio_AdmonitioneReverenti .praelatus) ∧
  -- q33.a5: Sinner can correct, though scandal lessens fitness
  (M.peccatorPotestCorrigereCumHumilitate ∧
   M.peccatorFitMinusIdoneusPropterScandalum ∧
   ¬ M.peccatumTollitOmnemPotestatemCorrigendi) ∧
  -- q33.a6: Forbearing correction when foreseen to harden the sinner
  (M.omittendaCorrectioSiProbabiliterFitDeterior ∧
   ¬ M.semperCorrigendumEtiamCumCertaDeterioratione) ∧
  -- q33.a7: Secret admonition before denunciation to guard fama
  (M.secretaAdmonitioPraeceditDenuntiationemInOccultis ∧
   M.famaProximiCustodiendaQuantumPossibile) ∧
  -- q33.a8: Bringing witnesses before public denunciation
  (M.testiumInductioPraeceditDenuntiationemPublicam ∧
   ¬ M.denuntiatioPublicaStatimSineTestibusInOccultis)

/-- Core doctrinal conjunction for `ST II-II, q. 34` (aa. 1-6). -/
def body_q34 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  -- q34.a1: Hatred of God per accidens in via, impossible in beatific vision
  (M.deusOdioHaberiPotestPerAccidensInVia ∧
   ¬ M.deusOdioHaberiPotestAbIntuentibusEssentiam ∧
   M.causalitasOdiiDei = .perAccidens ∧
   M.statusOdiiDei.quoadSe ∧
   ¬ M.statusOdiiDei.quoadNos) ∧
  -- q34.a2: Hatred of God is the greatest sin
  (M.odiumDeiEstMaximumPeccatorum ∧
   ¬ M.odiumDeiEstMinusInfidelitate) ∧
  -- q34.a3: Hatred of neighbor's nature vs. culpa
  (M.odiumNaturaeProximiSemperEstPeccatum ∧
   M.odiumCulpaeProximiEstVirtuosum ∧
   ¬ M.distNaturaEtCulpa.idemRe .proximusPersona .proximusCulpa ∧
   M.distNaturaEtCulpa.differensRatione .proximusPersona .proximusCulpa) ∧
  -- q34.a4: Hatred of neighbor vs. other sins against neighbor
  (M.odiumProximiNonEstMaximumQuoadNocumentumExternum ∧
   M.odiumProximiEstMaximumExParteAversionisInternae ∧
   ¬ M.qualGravitasOdiiProximi.simpliciter .proximusPersona ∧
   M.qualGravitasOdiiProximi.secundumQuid ratio_ExParteAversionisInternae .proximusPersona) ∧
  -- q34.a5: Hatred is not a capital sin
  (¬ M.odiumEstVitiumCapitale ∧
   M.odiumEstUltimaParsAversionisNonPrincipium) ∧
  -- q34.a6: Hatred arises from envy
  (M.odiumProximiOriturExInvidia ∧
   M.invidiaApprehenditBonumProximiUtMalumProprium)

/-- Core doctrinal conjunction for `ST II-II, q. 35` (aa. 1-4). -/
def body_q35 (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  -- q35.a1: Sloth as voluntary sorrow over divine good
  (M.acediaEstTristitiaVoluntariaDeBonoDivino ∧
   M.acediaEstPeccatum ∧
   M.statusViaAcediae = .inVia) ∧
  -- q35.a2: Sloth as a special vice opposed to charity's joy
  (M.acediaEstSpecialeVitium ∧
   M.acediaOpponiturGaudioCaritatis) ∧
  -- q35.a3: Sloth mortal ex genere suo, venial without rational consent
  (M.acediaEstMortaleExGenereSuo ∧
   M.acediaSineConsensuRationisEstVenialis ∧
   M.qualAcediaMortalis.simpliciter .acediaConsensa ∧
   ¬ M.qualAcediaMortalis.simpliciter .acediaSensualitatis ∧
   M.qualAcediaMortalis.secundumQuid ratio_SineConsensuRationis .acediaSensualitatis) ∧
  -- q35.a4: Sloth as a capital vice
  (M.acediaEstVitiumCapitale ∧
   M.fugaTristitiaeGeneratMultaPeccata)

/-- Conjunction of all 28 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  disputatio_q32_a1 M ∧ disputatio_q32_a2 M ∧ disputatio_q32_a3 M ∧
  disputatio_q32_a4 M ∧ disputatio_q32_a5 M ∧ disputatio_q32_a6 M ∧
  disputatio_q32_a7 M ∧ disputatio_q32_a8 M ∧ disputatio_q32_a9 M ∧
  disputatio_q32_a10 M ∧
  disputatio_q33_a1 M ∧ disputatio_q33_a2 M ∧ disputatio_q33_a3 M ∧
  disputatio_q33_a4 M ∧ disputatio_q33_a5 M ∧ disputatio_q33_a6 M ∧
  disputatio_q33_a7 M ∧ disputatio_q33_a8 M ∧
  disputatio_q34_a1 M ∧ disputatio_q34_a2 M ∧ disputatio_q34_a3 M ∧
  disputatio_q34_a4 M ∧ disputatio_q34_a5 M ∧ disputatio_q34_a6 M ∧
  disputatio_q35_a1 M ∧ disputatio_q35_a2 M ∧ disputatio_q35_a3 M ∧
  disputatio_q35_a4 M

/--
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "CorrectioFraterna", "Odium", "Acedia", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 32-35, explicitly integrating ImplicitPremises IP-0321..IP-0351 and all 28 Disputatio graphs (including 7 non-bijective articles) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q32_Q35_DeCaritateState) : Prop :=
  body_implicit_premises M ∧
  body_q32 M ∧
  body_q33 M ∧
  body_q34 M ∧
  body_q35 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 28 Articles) -/

/--
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Caritas", "Misericordia", "Simpliciter", "SecundumQuid"]
@english_summary "Almsgiving is an act of charity not elicited immediately by charity, but commanded by charity through the mediation of mercy (IP-0321)."
-/
theorem thm_II_II_q32_a1 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0321_caritas_elicita_et_primatus_boni_spiritualis ∧
    M.eleemosynaEstActusCaritatisMedianteMisericordia ∧
    ¬ M.eleemosynaEstActusElicitusCaritatisImmediate ∧
    ¬ M.qualEleemosynaCaritatis.simpliciter .eleemosynaCorporalis ∧
    M.qualEleemosynaCaritatis.secundumQuid ratio_MedianteMisericordia .eleemosynaCorporalis := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨ha1, _⟩, _⟩
  exact ⟨hip1, ha1.1, ha1.2.1, ha1.2.2.1, ha1.2.2.2⟩

/--
@provenance st_id="II-II.q32.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Misericordia", "Conveniens"]
@english_summary "The seven corporal and seven spiritual works of mercy are fittingly distinguished according to the diverse bodily and spiritual needs of our neighbor."
-/
theorem thm_II_II_q32_a2 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.enumeratioSeptemEtSeptemEleemosynarumConveniens ∧
    M.corporalesEtSpiritualesRespondantDefectibus ∧
    M.ordoModalis.conveniens M.enumeratioSeptemEtSeptemEleemosynarumConveniens := by
  rcases hB with ⟨_, ⟨_, ha2, _⟩, _⟩
  exact ha2

/--
@provenance st_id="II-II.q32.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Simpliciter", "SecundumQuid"]
@english_summary "Spiritual almsdeeds surpass corporal almsdeeds simpliciter by reason of the nobler gift and recipient soul, though corporal alms take precedence secundum quid in extreme bodily need (IP-0321)."
-/
theorem thm_II_II_q32_a3 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0321_caritas_elicita_et_primatus_boni_spiritualis ∧
    M.eleemosynaSpiritualisPotiorSimpliciter ∧
    ¬ M.eleemosynaCorporalisPotiorSimpliciter ∧
    ¬ M.qualPrimatusCorporalis.simpliciter .eleemosynaCorporalis ∧
    M.qualPrimatusCorporalis.secundumQuid ratio_ExExtremaNecessitate .eleemosynaCorporalis := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, ha3, _⟩, _⟩
  exact ⟨hip1, ha3.1, ha3.2.1, ha3.2.2.1, ha3.2.2.2⟩

/--
@provenance st_id="II-II.q32.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "Corporal almsdeeds produce a spiritual meritorious effect secundum quid insofar as they proceed from charity, though not simpliciter from the outward material gift alone (IP-0321)."
-/
theorem thm_II_II_q32_a4 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0321_caritas_elicita_et_primatus_boni_spiritualis ∧
    M.eleemosynaCorporalisHabetEffectumSpiritualemExCaritate ∧
    ¬ M.eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola ∧
    ¬ M.qualEffectusSpiritualis.simpliciter .eleemosynaCorporalis ∧
    M.qualEffectusSpiritualis.secundumQuid ratio_ExRadiceCaritatis .eleemosynaCorporalis := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, ha4, _⟩, _⟩
  exact ⟨hip1, ha4.1, ha4.2.1, ha4.2.2.1, ha4.2.2.2⟩

/--
@provenance st_id="II-II.q32.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Superfluum", "Necessarium", "Lex"]
@english_summary "Almsgiving falls under an affirmative precept of charity binding in actual duty when the giver has superflua and the neighbor suffers evident or extreme necessity (IP-0322)."
-/
theorem thm_II_II_q32_a5 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0322_praeceptum_affirmativum_superflua_et_iustitia ∧
    M.eleemosynaSubPraeceptoAffirmativo ∧
    M.praeceptumObligatExSuperfluoEtExtremaNecessitate := by
  rcases hB with ⟨⟨_, hip2, _⟩, ⟨_, _, _, _, ha5, _⟩, _⟩
  exact ⟨hip2, ha5.1, ha5.2⟩

/--
@provenance st_id="II-II.q32.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Necessarium", "Consilium", "Conveniens"]
@english_summary "Giving alms out of what is necessary for one's state (necessarium status) is laudable counsel (conveniens), whereas giving out of what is necessary to sustain life (necessarium naturae) is not regularly required."
-/
theorem thm_II_II_q32_a6 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.dandumDeNecessarioStatusExConsilio ∧
    ¬ M.dandumDeNecessarioNaturaeRegulariter ∧
    M.ordoModalis.conveniens M.dandumDeNecessarioStatusExConsilio := by
  rcases hB with ⟨_, ⟨_, _, _, _, _, ha6, _⟩, _⟩
  exact ha6

/--
@provenance st_id="II-II.q32.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Iustitia", "Restitutio", "MediumRei", "MediumRationis"]
@english_summary "Ill-gotten goods subject to restitution cannot lawfully be diverted to almsgiving, because commutative justice (mediumRei) takes precedence over charitable liberality (mediumRationis) (IP-0322)."
-/
theorem thm_II_II_q32_a7 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0322_praeceptum_affirmativum_superflua_et_iustitia ∧
    M.iniusteAcquisitumCumDebitoRestitutionisNonDandum ∧
    M.restitutioIustitiaePraeceditEleemosynam ∧
    M.mediumRestitutionis = .mediumRei ∧
    M.mediumEleemosynae = .mediumRationis ∧
    M.mediumRestitutionis ≠ M.mediumEleemosynae := by
  rcases hB with ⟨⟨_, hip2, _⟩, ⟨_, _, _, _, _, _, ha7, _⟩, _⟩
  refine ⟨hip2, ha7.1, ha7.2.1, ha7.2.2.1, ha7.2.2.2, ?_⟩
  rw [ha7.2.2.1, ha7.2.2.2]
  decide

/--
@provenance st_id="II-II.q32.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Iustitia", "Necessarium"]
@english_summary "One under another's power cannot regularly give alms from the superior's property without consent, yet may give from personal peculium or in extreme necessity."
-/
theorem thm_II_II_q32_a8 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.subditusPotestDareDePeculioVelExtremaNecessitate ∧
    ¬ M.subditusPotestDareBonaDominiSineLicentiaRegulariter := by
  rcases hB with ⟨_, ⟨_, _, _, _, _, _, _, ha8, _⟩, _⟩
  exact ha8

/--
@provenance st_id="II-II.q32.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Caritas", "PerSe"]
@english_summary "Alms should be given per se first to those more closely united to us according to the order of charity, unless greater urgency of extreme need requires aiding another (IP-0322)."
-/
theorem thm_II_II_q32_a9 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0322_praeceptum_affirmativum_superflua_et_iustitia ∧
    M.magisConiunctisPerSePotiusDandaEleemosyna ∧
    M.ordoProximitatisCeditExtremaeNecessitati := by
  rcases hB with ⟨⟨_, hip2, _⟩, ⟨_, _, _, _, _, _, _, _, ha9, _⟩, _⟩
  exact ⟨hip2, ha9.1, ha9.2⟩

/--
@provenance st_id="II-II.q32.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "MediumRationis", "Virtus"]
@english_summary "Alms ought to be given abundantly according to right reason measuring both the recipient's need and the giver's resources, avoiding destructive prodigality."
-/
theorem thm_II_II_q32_a10 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.eleemosynaDandaAbundanterSecundumRationem ∧
    ¬ M.prodigalitasInEleemosynaEstLaudabilis := by
  rcases hB with ⟨_, ⟨_, _, _, _, _, _, _, _, _, ha10⟩, _⟩
  exact ha10

/--
@provenance st_id="II-II.q33.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Caritas", "Iustitia"]
@english_summary "Fraternal correction directed to removing a brother's moral fault (culpa) is an act of charity, distinct from punitive correction ordered by justice to the common good (IP-0331)."
-/
theorem thm_II_II_q33_a1 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0331_correctio_fraterna_ordo_et_prudentia ∧
    M.correctioFraternaEstActusCaritatis ∧
    ¬ M.correctioFraternaIdemCumCorreptioIustitiae := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨ha1, _⟩, _⟩
  exact ⟨hip3, ha1.1, ha1.2⟩

/--
@provenance st_id="II-II.q33.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Lex", "Caritas"]
@english_summary "Fraternal correction falls under an affirmative precept binding always in habitual readiness, and in act according to fitting circumstances of place, time, and probable fruitfulness (IP-0331)."
-/
theorem thm_II_II_q33_a2 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0331_correctio_fraterna_ordo_et_prudentia ∧
    M.correctioFraternaEstSubPraeceptoAffirmativo ∧
    ¬ M.obligatSemperEtAdSemperSineOpportunitate := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨_, ha2, _⟩, _⟩
  exact ⟨hip3, ha2.1, ha2.2⟩

/--
@provenance st_id="II-II.q33.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Correptio", "Caritas", "Iustitia"]
@english_summary "Fraternal correction as an act of charity belongs to all who possess charity, whereas coercive punitive correction belongs properly to prelates exercising authority."
-/
theorem thm_II_II_q33_a3 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.correctioCaritativaOmniumEst ∧
    M.correptioCoactivaSolorumPraelatorum := by
  rcases hB with ⟨_, _, ⟨_, _, ha3, _⟩, _⟩
  exact ha3

/--
@provenance st_id="II-II.q33.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Simpliciter", "SecundumQuid"]
@english_summary "Subjects lack coercive jurisdiction over prelates simpliciter, yet are bound secundum quid to admonish erring prelates privately and reverently (or publicly if faith is endangered)."
-/
theorem thm_II_II_q33_a4 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.subditusDebetCorrigerePraelatumCumReverentia ∧
    ¬ M.subditusHabetCoactionemSuperPraelatum ∧
    ¬ M.qualCorrectioPraelati.simpliciter .praelatus ∧
    M.qualCorrectioPraelati.secundumQuid ratio_AdmonitioneReverenti .praelatus := by
  rcases hB with ⟨_, _, ⟨_, _, _, ha4, _⟩, _⟩
  exact ha4

/--
@provenance st_id="II-II.q33.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "PeccatumMortale"]
@english_summary "Prior sin does not destroy all capacity or duty to correct an offender, though it renders the sinner less fitting because of scandal unless done with humility."
-/
theorem thm_II_II_q33_a5 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.peccatorPotestCorrigereCumHumilitate ∧
    M.peccatorFitMinusIdoneusPropterScandalum ∧
    ¬ M.peccatumTollitOmnemPotestatemCorrigendi := by
  rcases hB with ⟨_, _, ⟨_, _, _, _, ha5, _⟩, _⟩
  exact ha5

/--
@provenance st_id="II-II.q33.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Conveniens", "NecessariumAbsolute"]
@english_summary "One ought to forbear from fraternal correction when it is prudently foreseen to make the wrongdoer worse without serving the common good (IP-0331)."
-/
theorem thm_II_II_q33_a6 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0331_correctio_fraterna_ordo_et_prudentia ∧
    M.omittendaCorrectioSiProbabiliterFitDeterior ∧
    ¬ M.semperCorrigendumEtiamCumCertaDeterioratione := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨_, _, _, _, _, ha6, _⟩, _⟩
  exact ⟨hip3, ha6.1, ha6.2⟩

/--
@provenance st_id="II-II.q33.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Fama", "Caritas"]
@english_summary "For secret sins not endangering third parties or the common good, private admonition must precede denunciation in order to safeguard the brother's good name (fama) (IP-0331)."
-/
theorem thm_II_II_q33_a7 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0331_correctio_fraterna_ordo_et_prudentia ∧
    M.secretaAdmonitioPraeceditDenuntiationemInOccultis ∧
    M.famaProximiCustodiendaQuantumPossibile := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, ⟨_, _, _, _, _, _, ha7, _⟩, _⟩
  exact ⟨hip3, ha7.1, ha7.2⟩

/--
@provenance st_id="II-II.q33.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Fama"]
@english_summary "Between secret admonition and public denunciation to the Church, bringing one or two witnesses ought to precede public denunciation in occult offenses."
-/
theorem thm_II_II_q33_a8 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.testiumInductioPraeceditDenuntiationemPublicam ∧
    ¬ M.denuntiatioPublicaStatimSineTestibusInOccultis := by
  rcases hB with ⟨_, _, ⟨_, _, _, _, _, _, _, ha8⟩, _⟩
  exact ha8

/--
@provenance st_id="II-II.q34.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Odium", "PerAccidens", "QuoadSe", "QuoadNos"]
@english_summary "God is absolute goodness quoad se and cannot be hated by those seeing His essence, yet can be hated per accidens quoad nos in via insofar as His justice or prohibitions oppose a disordered will (IP-0341)."
-/
theorem thm_II_II_q34_a1 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0341_odium_per_accidens_et_ratio_boni ∧
    M.deusOdioHaberiPotestPerAccidensInVia ∧
    ¬ M.deusOdioHaberiPotestAbIntuentibusEssentiam ∧
    M.causalitasOdiiDei = .perAccidens ∧
    M.statusOdiiDei.quoadSe ∧
    ¬ M.statusOdiiDei.quoadNos := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, ⟨ha1, _⟩, _⟩
  exact ⟨hip4, ha1.1, ha1.2.1, ha1.2.2.1, ha1.2.2.2.1, ha1.2.2.2.2⟩

/--
@provenance st_id="II-II.q34.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Odium", "PeccatumMortale", "Caritas"]
@english_summary "Hatred of God is the greatest of sins because it directly turns the will away from God Himself, the ultimate end and principle of charity."
-/
theorem thm_II_II_q34_a2 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.odiumDeiEstMaximumPeccatorum ∧
    ¬ M.odiumDeiEstMinusInfidelitate := by
  rcases hB with ⟨_, _, _, ⟨_, ha2, _⟩, _⟩
  exact ha2

/--
@provenance st_id="II-II.q34.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Odium", "Natura", "DifferensRatione"]
@english_summary "Hatred of our neighbor's nature is always a sin contrary to charity, whereas hatred of the neighbor's moral fault (culpa, distinguished ratione from the person) is virtuous (IP-0341)."
-/
theorem thm_II_II_q34_a3 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0341_odium_per_accidens_et_ratio_boni ∧
    M.odiumNaturaeProximiSemperEstPeccatum ∧
    M.odiumCulpaeProximiEstVirtuosum ∧
    ¬ M.distNaturaEtCulpa.idemRe .proximusPersona .proximusCulpa ∧
    M.distNaturaEtCulpa.differensRatione .proximusPersona .proximusCulpa := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, ⟨_, _, ha3, _⟩, _⟩
  exact ⟨hip4, ha3.1, ha3.2.1, ha3.2.2.1, ha3.2.2.2⟩

/--
@provenance st_id="II-II.q34.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Odium", "Simpliciter", "SecundumQuid"]
@english_summary "Hatred of neighbor is not simpliciter the greatest sin against one's neighbor in external harm inflicted, though it is greatest secundum quid as the internal aversion of will from love."
-/
theorem thm_II_II_q34_a4 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.odiumProximiNonEstMaximumQuoadNocumentumExternum ∧
    M.odiumProximiEstMaximumExParteAversionisInternae ∧
    ¬ M.qualGravitasOdiiProximi.simpliciter .proximusPersona ∧
    M.qualGravitasOdiiProximi.secundumQuid ratio_ExParteAversionisInternae .proximusPersona := by
  rcases hB with ⟨_, _, _, ⟨_, _, _, ha4, _⟩, _⟩
  exact ha4

/--
@provenance st_id="II-II.q34.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Odium", "Vitium"]
@english_summary "Hatred is not a capital vice, because a capital sin acts as an end-seeking principle of other sins, whereas hatred is the terminal stage of aversion from evil."
-/
theorem thm_II_II_q34_a5 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    ¬ M.odiumEstVitiumCapitale ∧
    M.odiumEstUltimaParsAversionisNonPrincipium := by
  rcases hB with ⟨_, _, _, ⟨_, _, _, _, ha5, _⟩, _⟩
  exact ha5

/--
@provenance st_id="II-II.q34.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Odium", "Invidia", "Vitium"]
@english_summary "Hatred of one's neighbor arises directly from envy (invidia), which apprehends the neighbor's good as a diminution of one's own excellence (IP-0341)."
-/
theorem thm_II_II_q34_a6 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0341_odium_per_accidens_et_ratio_boni ∧
    M.odiumProximiOriturExInvidia ∧
    M.invidiaApprehenditBonumProximiUtMalumProprium := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, ⟨_, _, _, _, _, ha6⟩, _⟩
  exact ⟨hip4, ha6.1, ha6.2⟩

/--
@provenance st_id="II-II.q35.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Acedia", "Tristitia", "StatusViae"]
@english_summary "Sloth (acedia) is a sin insofar as it is a voluntary sorrow (tristitia) over the divine spiritual good in the status viae (IP-0351)."
-/
theorem thm_II_II_q35_a1 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0351_acedia_tristitia_de_bono_divino ∧
    M.acediaEstTristitiaVoluntariaDeBonoDivino ∧
    M.acediaEstPeccatum ∧
    M.statusViaAcediae = .inVia := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, ⟨ha1, _⟩, _⟩
  exact ⟨hip5, ha1.1, ha1.2.1, ha1.2.2⟩

/--
@provenance st_id="II-II.q35.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Acedia", "Vitium", "Caritas"]
@english_summary "Sloth is a special vice specified by its proper object—sorrow over the internal divine spiritual good—directly opposed to charity's spiritual joy."
-/
theorem thm_II_II_q35_a2 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.acediaEstSpecialeVitium ∧
    M.acediaOpponiturGaudioCaritatis := by
  rcases hB with ⟨_, _, _, _, ⟨_, ha2, _⟩, _⟩
  exact ha2

/--
@provenance st_id="II-II.q35.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Acedia", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Sloth is a mortal sin ex genere suo when reason consents to aversion from the divine good, and venial secundum quid when remaining in sensuality without rational consent (IP-0351)."
-/
theorem thm_II_II_q35_a3 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0351_acedia_tristitia_de_bono_divino ∧
    M.acediaEstMortaleExGenereSuo ∧
    M.acediaSineConsensuRationisEstVenialis ∧
    M.qualAcediaMortalis.simpliciter .acediaConsensa ∧
    ¬ M.qualAcediaMortalis.simpliciter .acediaSensualitatis ∧
    M.qualAcediaMortalis.secundumQuid ratio_SineConsensuRationis .acediaSensualitatis := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, ⟨_, _, ha3, _⟩, _⟩
  exact ⟨hip5, ha3.1, ha3.2.1, ha3.2.2.1, ha3.2.2.2.1, ha3.2.2.2.2⟩

/--
@provenance st_id="II-II.q35.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Acedia", "Vitium", "Tristitia"]
@english_summary "Sloth is rightly accounted a capital vice because men commit many sins in fleeing the spiritual sorrow attached to divine goods."
-/
theorem thm_II_II_q35_a4 (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.acediaEstVitiumCapitale ∧
    M.fugaTristitiaeGeneratMultaPeccata := by
  rcases hB with ⟨_, _, _, _, ⟨_, _, _, ha4⟩, _⟩
  exact ha4

/-! ### Non-Bijective *Disputatio* Landmark Theorems (All 7 Flagged Articles) -/

/--
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Caritas", "Misericordia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q32.a1 certifying 4 OBJ, 1 SC, 3 RES, DirectRespondeo on OBJ_3, RES_1->OBJ_1 distinguishedSecundumQuid, RES_2->OBJ_2, and RES_3->OBJ_4."
-/
theorem disputatio_II_II_q32_a1_non_bijective
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q32_a1 ∧
    M.numObiectiones id_II_II_q32_a1 = 4 ∧
    M.numResponsiones id_II_II_q32_a1 = 3 ∧
    M.numResponsiones id_II_II_q32_a1 < M.numObiectiones id_II_II_q32_a1 ∧
    M.directeResponsus id_II_II_q32_a1 3 ∧
    M.resolvit id_II_II_q32_a1 1 1 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q32_a1 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q32_a1 3 4 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, ⟨h1, _⟩⟩
  rcases h1 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2, hR3⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2, hR3⟩
  omega

/--
@provenance st_id="II-II.q32.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Necessarium"]
@english_summary "Non-bijective Disputatio theorem for II-II.q32.a6 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q32_a6_non_bijective
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q32_a6 ∧
    M.numObiectiones id_II_II_q32_a6 = 3 ∧
    M.numResponsiones id_II_II_q32_a6 = 0 ∧
    M.directeResponsus id_II_II_q32_a6 1 ∧
    M.directeResponsus id_II_II_q32_a6 2 ∧
    M.directeResponsus id_II_II_q32_a6 3 := by
  rcases hB with ⟨_, _, _, _, _, ⟨_, _, _, _, _, h6, _⟩⟩
  rcases h6 with ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q32.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Iustitia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q32.a8 certifying 4 OBJ, 1 SC, 3 RES, DirectRespondeo on OBJ_4, RES_1->OBJ_1, RES_2->OBJ_2 distinguishedSecundumQuid, and RES_3->OBJ_3."
-/
theorem disputatio_II_II_q32_a8_non_bijective
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q32_a8 ∧
    M.numObiectiones id_II_II_q32_a8 = 4 ∧
    M.numResponsiones id_II_II_q32_a8 = 3 ∧
    M.numResponsiones id_II_II_q32_a8 < M.numObiectiones id_II_II_q32_a8 ∧
    M.directeResponsus id_II_II_q32_a8 4 ∧
    M.resolvit id_II_II_q32_a8 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q32_a8 2 2 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q32_a8 3 3 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, ⟨_, _, _, _, _, _, _, h8, _⟩⟩
  rcases h8 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2, hR3⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2, hR3⟩
  omega

/--
@provenance st_id="II-II.q33.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "Correptio"]
@english_summary "Non-bijective many-to-many Disputatio theorem for II-II.q33.a3 certifying 3 OBJ, 1 SC, 3 RES where RES_1 simultaneously resolves OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q33_a3_non_bijective
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q33_a3 ∧
    M.numObiectiones id_II_II_q33_a3 = 3 ∧
    M.numResponsiones id_II_II_q33_a3 = 3 ∧
    M.resolvit id_II_II_q33_a3 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q33_a3 1 2 .refutedPremise ∧
    M.resolvit id_II_II_q33_a3 1 3 .refutedPremise ∧
    M.resolvit id_II_II_q33_a3 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q33_a3 3 3 .distinguishedSecundumQuid := by
  rcases hB with ⟨_, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, _, h33_3, _⟩⟩
  rcases h33_3 with ⟨hNB, hObj, _, hRes, h11, h12, h13, h22, h33⟩
  exact ⟨hNB, hObj, hRes, h11, h12, h13, h22, h33⟩

/--
@provenance st_id="II-II.q33.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorrectioFraterna", "PeccatumMortale"]
@english_summary "Non-bijective Disputatio theorem for II-II.q33.a5 certifying 3 OBJ, 1 SC, 1 RES, DirectRespondeo on OBJ_2 and OBJ_3, and RES_1->OBJ_1."
-/
theorem disputatio_II_II_q33_a5_non_bijective
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q33_a5 ∧
    M.numObiectiones id_II_II_q33_a5 = 3 ∧
    M.numResponsiones id_II_II_q33_a5 = 1 ∧
    M.numResponsiones id_II_II_q33_a5 < M.numObiectiones id_II_II_q33_a5 ∧
    M.directeResponsus id_II_II_q33_a5 2 ∧
    M.directeResponsus id_II_II_q33_a5 3 ∧
    M.resolvit id_II_II_q33_a5 1 1 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h33_5, _⟩⟩
  rcases h33_5 with ⟨hNB, hObj, _, hRes, hD2, hD3, hR1⟩
  refine ⟨hNB, hObj, hRes, ?_, hD2, hD3, hR1⟩
  omega

/--
@provenance st_id="II-II.q34.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Odium", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q34.a4 certifying 2 OBJ, 2 SC, 0 RES with DirectRespondeo covering OBJ_1 and OBJ_2."
-/
theorem disputatio_II_II_q34_a4_non_bijective
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q34_a4 ∧
    M.numObiectiones id_II_II_q34_a4 = 2 ∧
    M.numSedContra id_II_II_q34_a4 = 2 ∧
    M.numResponsiones id_II_II_q34_a4 = 0 ∧
    M.directeResponsus id_II_II_q34_a4 1 ∧
    M.directeResponsus id_II_II_q34_a4 2 := by
  rcases hB with ⟨_, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h34_4, _⟩⟩
  rcases h34_4 with ⟨hNB, hObj, hSC, hRes, hD1, hD2⟩
  exact ⟨hNB, hObj, hSC, hRes, hD1, hD2⟩

/--
@provenance st_id="II-II.q35.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Acedia", "Vitium", "Caritas"]
@english_summary "Non-bijective Disputatio theorem for II-II.q35.a2 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q35_a2_non_bijective
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q35_a2 ∧
    M.numObiectiones id_II_II_q35_a2 = 3 ∧
    M.numResponsiones id_II_II_q35_a2 = 0 ∧
    M.directeResponsus id_II_II_q35_a2 1 ∧
    M.directeResponsus id_II_II_q35_a2 2 ∧
    M.directeResponsus id_II_II_q35_a2 3 := by
  rcases hB with ⟨_, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h35_2, _⟩⟩
  rcases h35_2 with ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩
  exact ⟨hNB, hObj, hRes, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q35.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "CorrectioFraterna", "Odium", "Acedia"]
@english_summary "Summary theorem certifying all 7 non-bijective Disputatio articles across II_II_Q32_Q35_DeCaritate (q32.a1, q32.a6, q32.a8, q33.a3, q33.a5, q34.a4, q35.a2)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q32_Q35_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q32_a1 ∧
    M.estArticulusNonBijectivus id_II_II_q32_a6 ∧
    M.estArticulusNonBijectivus id_II_II_q32_a8 ∧
    M.estArticulusNonBijectivus id_II_II_q33_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q33_a5 ∧
    M.estArticulusNonBijectivus id_II_II_q34_a4 ∧
    M.estArticulusNonBijectivus id_II_II_q35_a2 :=
  ⟨(disputatio_II_II_q32_a1_non_bijective M hB).1,
   (disputatio_II_II_q32_a6_non_bijective M hB).1,
   (disputatio_II_II_q32_a8_non_bijective M hB).1,
   (disputatio_II_II_q33_a3_non_bijective M hB).1,
   (disputatio_II_II_q33_a5_non_bijective M hB).1,
   (disputatio_II_II_q34_a4_non_bijective M hB).1,
   (disputatio_II_II_q35_a2_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

private def canonicalWitness : II_II_Q32_Q35_DeCaritateState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  distNaturaEtCulpa := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualEleemosynaCaritatis := {
    simpliciter := fun x => x = .deusIpse
    secundumQuid := fun r x =>
      r = ratio_MedianteMisericordia ∧ x = .eleemosynaCorporalis
  }
  qualPrimatusCorporalis := {
    simpliciter := fun x => x = .eleemosynaSpiritualis
    secundumQuid := fun r x =>
      r = ratio_ExExtremaNecessitate ∧ x = .eleemosynaCorporalis
  }
  qualEffectusSpiritualis := {
    simpliciter := fun x => x = .eleemosynaSpiritualis
    secundumQuid := fun r x =>
      r = ratio_ExRadiceCaritatis ∧ x = .eleemosynaCorporalis
  }
  qualCorrectioPraelati := {
    simpliciter := fun x => x = .subditus
    secundumQuid := fun r x =>
      r = ratio_AdmonitioneReverenti ∧ x = .praelatus
  }
  qualGravitasOdiiProximi := {
    simpliciter := fun x => x = .deusIpse
    secundumQuid := fun r x =>
      r = ratio_ExParteAversionisInternae ∧ x = .proximusPersona
  }
  qualAcediaMortalis := {
    simpliciter := fun x => x = .acediaConsensa
    secundumQuid := fun r x =>
      r = ratio_SineConsensuRationis ∧ x = .acediaSensualitatis
  }
  statusOdiiDei := {
    quoadSe := True
    quoadNos := False
  }
  mediumEleemosynae := .mediumRationis
  mediumRestitutionis := .mediumRei
  causalitasOdiiDei := .perAccidens
  statusViaAcediae := .inVia
  eleemosynaEstActusCaritatisMedianteMisericordia := True
  eleemosynaEstActusElicitusCaritatisImmediate := False
  enumeratioSeptemEtSeptemEleemosynarumConveniens := True
  corporalesEtSpiritualesRespondantDefectibus := True
  eleemosynaSpiritualisPotiorSimpliciter := True
  eleemosynaCorporalisPotiorSimpliciter := False
  eleemosynaCorporalisHabetEffectumSpiritualemExCaritate := True
  eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola := False
  eleemosynaSubPraeceptoAffirmativo := True
  praeceptumObligatExSuperfluoEtExtremaNecessitate := True
  dandumDeNecessarioStatusExConsilio := True
  dandumDeNecessarioNaturaeRegulariter := False
  iniusteAcquisitumCumDebitoRestitutionisNonDandum := True
  restitutioIustitiaePraeceditEleemosynam := True
  subditusPotestDareDePeculioVelExtremaNecessitate := True
  subditusPotestDareBonaDominiSineLicentiaRegulariter := False
  magisConiunctisPerSePotiusDandaEleemosyna := True
  ordoProximitatisCeditExtremaeNecessitati := True
  eleemosynaDandaAbundanterSecundumRationem := True
  prodigalitasInEleemosynaEstLaudabilis := False
  correctioFraternaEstActusCaritatis := True
  correctioFraternaIdemCumCorreptioIustitiae := False
  correctioFraternaEstSubPraeceptoAffirmativo := True
  obligatSemperEtAdSemperSineOpportunitate := False
  correctioCaritativaOmniumEst := True
  correptioCoactivaSolorumPraelatorum := True
  subditusDebetCorrigerePraelatumCumReverentia := True
  subditusHabetCoactionemSuperPraelatum := False
  peccatorPotestCorrigereCumHumilitate := True
  peccatorFitMinusIdoneusPropterScandalum := True
  peccatumTollitOmnemPotestatemCorrigendi := False
  omittendaCorrectioSiProbabiliterFitDeterior := True
  semperCorrigendumEtiamCumCertaDeterioratione := False
  secretaAdmonitioPraeceditDenuntiationemInOccultis := True
  famaProximiCustodiendaQuantumPossibile := True
  testiumInductioPraeceditDenuntiationemPublicam := True
  denuntiatioPublicaStatimSineTestibusInOccultis := False
  deusOdioHaberiPotestPerAccidensInVia := True
  deusOdioHaberiPotestAbIntuentibusEssentiam := False
  odiumDeiEstMaximumPeccatorum := True
  odiumDeiEstMinusInfidelitate := False
  odiumNaturaeProximiSemperEstPeccatum := True
  odiumCulpaeProximiEstVirtuosum := True
  odiumProximiNonEstMaximumQuoadNocumentumExternum := True
  odiumProximiEstMaximumExParteAversionisInternae := True
  odiumEstVitiumCapitale := False
  odiumEstUltimaParsAversionisNonPrincipium := True
  odiumProximiOriturExInvidia := True
  invidiaApprehenditBonumProximiUtMalumProprium := True
  acediaEstTristitiaVoluntariaDeBonoDivino := True
  acediaEstPeccatum := True
  acediaEstSpecialeVitium := True
  acediaOpponiturGaudioCaritatis := True
  acediaEstMortaleExGenereSuo := True
  acediaSineConsensuRationisEstVenialis := True
  acediaEstVitiumCapitale := True
  fugaTristitiaeGeneratMultaPeccata := True
  numObiectiones := fun aid =>
    if aid = id_II_II_q33_a7 then 5
    else if aid = id_II_II_q32_a1 ∨ aid = id_II_II_q32_a2 ∨ aid = id_II_II_q32_a5 ∨
            aid = id_II_II_q32_a8 ∨ aid = id_II_II_q33_a2 ∨ aid = id_II_II_q33_a8 ∨
            aid = id_II_II_q35_a1 then 4
    else if aid = id_II_II_q34_a4 then 2
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q34_a4 then 2 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q33_a7 then 5
    else if aid = id_II_II_q32_a2 ∨ aid = id_II_II_q32_a5 ∨ aid = id_II_II_q33_a2 ∨
            aid = id_II_II_q33_a8 ∨ aid = id_II_II_q35_a1 then 4
    else if aid = id_II_II_q33_a5 then 1
    else if aid = id_II_II_q32_a6 ∨ aid = id_II_II_q34_a4 ∨ aid = id_II_II_q35_a2 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q32_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q33_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q33_a5 ∧ (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise)) ∨
    (aid = id_II_II_q33_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q34_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q35_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q35_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q35_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q32_a1 ∧ obj = 3) ∨
    (aid = id_II_II_q32_a6 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q32_a8 ∧ obj = 4) ∨
    (aid = id_II_II_q33_a5 ∧ (obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q34_a4 ∧ (obj = 1 ∨ obj = 2)) ∨
    (aid = id_II_II_q35_a2 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q32_a1 ∨ aid = id_II_II_q32_a6 ∨ aid = id_II_II_q32_a8 ∨
    aid = id_II_II_q33_a3 ∨ aid = id_II_II_q33_a5 ∨ aid = id_II_II_q34_a4 ∨
    aid = id_II_II_q35_a2

/--
@provenance st_id="II-II.q35.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "CorrectioFraterna", "Odium", "Acedia"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q32_Q35_DeCaritateState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0321_holds, defaultIP_0322_holds, defaultIP_0331_holds,
           defaultIP_0341_holds, defaultIP_0351_holds⟩, ?_⟩
  simp [body_q32, body_q33, body_q34, body_q35, body_disputatio, canonicalWitness,
        disputatio_q32_a1, disputatio_q32_a2, disputatio_q32_a3,
        disputatio_q32_a4, disputatio_q32_a5, disputatio_q32_a6,
        disputatio_q32_a7, disputatio_q32_a8, disputatio_q32_a9,
        disputatio_q32_a10,
        disputatio_q33_a1, disputatio_q33_a2, disputatio_q33_a3,
        disputatio_q33_a4, disputatio_q33_a5, disputatio_q33_a6,
        disputatio_q33_a7, disputatio_q33_a8,
        disputatio_q34_a1, disputatio_q34_a2, disputatio_q34_a3,
        disputatio_q34_a4, disputatio_q34_a5, disputatio_q34_a6,
        disputatio_q35_a1, disputatio_q35_a2, disputatio_q35_a3,
        disputatio_q35_a4,
        id_II_II_q32_a1, id_II_II_q32_a2, id_II_II_q32_a3,
        id_II_II_q32_a4, id_II_II_q32_a5, id_II_II_q32_a6,
        id_II_II_q32_a7, id_II_II_q32_a8, id_II_II_q32_a9,
        id_II_II_q32_a10,
        id_II_II_q33_a1, id_II_II_q33_a2, id_II_II_q33_a3,
        id_II_II_q33_a4, id_II_II_q33_a5, id_II_II_q33_a6,
        id_II_II_q33_a7, id_II_II_q33_a8,
        id_II_II_q34_a1, id_II_II_q34_a2, id_II_II_q34_a3,
        id_II_II_q34_a4, id_II_II_q34_a5, id_II_II_q34_a6,
        id_II_II_q35_a1, id_II_II_q35_a2, id_II_II_q35_a3,
        id_II_II_q35_a4,
        ratio_MedianteMisericordia, ratio_ExExtremaNecessitate,
        ratio_ExRadiceCaritatis, ratio_AdmonitioneReverenti,
        ratio_ExParteAversionisInternae, ratio_SineConsensuRationis]

/--
@provenance st_id="II-II.q34.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eleemosyna", "Odium", "Acedia"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (corporal alms superior simpliciter, hatred as a capital vice, or sloth absent from sin) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q32_Q35_DeCaritateState, M.eleemosynaCorporalisPotiorSimpliciter ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q32_Q35_DeCaritateState, M.odiumEstVitiumCapitale ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q32_Q35_DeCaritateState, ¬ M.acediaEstPeccatum ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with eleemosynaCorporalisPotiorSimpliciter := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with odiumEstVitiumCapitale := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with acediaEstPeccatum := False }, id, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q32_a3 _ hB).2.2.1 trivial
  · intro hB
    exact (thm_II_II_q34_a5 _ hB).1 trivial
  · intro hB
    exact (thm_II_II_q35_a1 _ hB).2.2.1

/--
@provenance st_id="II-II.q35.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Acedia", "StatusViae"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0321) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q32_Q35_DeCaritateState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate.ip_phys_0321_incidental_somatic_cosmological_framing
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0321_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate
