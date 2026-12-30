import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q27_Q31_DeCaritate

/-!
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Amari", "Benevolentia", "UnioAffectuum", "Gaudium", "Tristitia", "Pax", "Concordia", "Misericordia", "Beneficentia", "Virtus", "Habitus", "Ratio", "Natura", "Gratia", "StatusViae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRei", "MediumRationis", "Conveniens"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 27-31 (De Caritate: actus interior dilectionis et effectus interiores ac exteriores — gaudium, pax, misericordia, beneficentia), covering all 24 articles, explicit ImplicitPremises (IP-0271..IP-0275) integration without PhysicalCosmology leakage, and many-to-many Disputatio resolution theorems."
-/
namespace FormalSumma.Adjudicated.II_II_Q27_Q31_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q27_Q31_DeCaritate

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Direction of charity's primary act vs. passive reception (`II-II.q27.a1`). -/
inductive ModusActusCaritatis where
  | amareActivum
  | amariPassivum
  deriving DecidableEq, Repr

/-- Fourfold Aristotelian causal sense of *propter* (`II-II.q27.a3`). -/
inductive GenusCausaePropter where
  | causaFinalisEtFormalis
  | causaMaterialisDispositiva
  deriving DecidableEq, Repr

/-- Cognitive vs. volitional immediacy toward God *in via* (`II-II.q27.a4`). -/
inductive ModusAttingendiDeum where
  | immediatePerVoluntatem
  | mediatePerSpeciesIntellectus
  deriving DecidableEq, Repr

/-- Canonical finite carrier of charity-act and effect referents across `II-II` qq. 27-31. -/
inductive LocusActusCaritatis where
  | deusIpse
  | amorDei
  | amorAmici
  | amorInimici
  | amorProximi
  | gaudiumSpirituale
  | paxInternaEtExterna
  | misericordiaVirtus
  | beneficentiaActus
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q27_a1 : ArticulusId := ⟨"II-II.q27.a1"⟩
def id_II_II_q27_a2 : ArticulusId := ⟨"II-II.q27.a2"⟩
def id_II_II_q27_a3 : ArticulusId := ⟨"II-II.q27.a3"⟩
def id_II_II_q27_a4 : ArticulusId := ⟨"II-II.q27.a4"⟩
def id_II_II_q27_a5 : ArticulusId := ⟨"II-II.q27.a5"⟩
def id_II_II_q27_a6 : ArticulusId := ⟨"II-II.q27.a6"⟩
def id_II_II_q27_a7 : ArticulusId := ⟨"II-II.q27.a7"⟩
def id_II_II_q27_a8 : ArticulusId := ⟨"II-II.q27.a8"⟩

def id_II_II_q28_a1 : ArticulusId := ⟨"II-II.q28.a1"⟩
def id_II_II_q28_a2 : ArticulusId := ⟨"II-II.q28.a2"⟩
def id_II_II_q28_a3 : ArticulusId := ⟨"II-II.q28.a3"⟩
def id_II_II_q28_a4 : ArticulusId := ⟨"II-II.q28.a4"⟩

def id_II_II_q29_a1 : ArticulusId := ⟨"II-II.q29.a1"⟩
def id_II_II_q29_a2 : ArticulusId := ⟨"II-II.q29.a2"⟩
def id_II_II_q29_a3 : ArticulusId := ⟨"II-II.q29.a3"⟩
def id_II_II_q29_a4 : ArticulusId := ⟨"II-II.q29.a4"⟩

def id_II_II_q30_a1 : ArticulusId := ⟨"II-II.q30.a1"⟩
def id_II_II_q30_a2 : ArticulusId := ⟨"II-II.q30.a2"⟩
def id_II_II_q30_a3 : ArticulusId := ⟨"II-II.q30.a3"⟩
def id_II_II_q30_a4 : ArticulusId := ⟨"II-II.q30.a4"⟩

def id_II_II_q31_a1 : ArticulusId := ⟨"II-II.q31.a1"⟩
def id_II_II_q31_a2 : ArticulusId := ⟨"II-II.q31.a2"⟩
def id_II_II_q31_a3 : ArticulusId := ⟨"II-II.q31.a3"⟩
def id_II_II_q31_a4 : ArticulusId := ⟨"II-II.q31.a4"⟩

def ratio_QuoadTotumPosseAmantis     : Ratio := ⟨"quoad totum posse amantis et obiectum"⟩
def ratio_ExParteDiligentis          : Ratio := ⟨"ex parte diligentis"⟩
def ratio_PropterSuperationemArdoris : Ratio := ⟨"secundum quid propter arduitatem"⟩
def ratio_InViaExDefectu             : Ratio := ⟨"in via cum tristitia ex defectu"⟩
def ratio_ExParteSubiectiInPatria    : Ratio := ⟨"ex parte subiecti in patria"⟩
def ratio_PaxApparensEtImperfecta    : Ratio := ⟨"pax apparens secundum quid"⟩
def ratio_QuoadNosInOperibus         : Ratio := ⟨"quoad nos in operibus exterioribus"⟩
def ratio_PraeparatioAnimi           : Ratio := ⟨"secundum praeparationem animi"⟩

/-! ### Canonical Domain State (`II_II_Q27_Q31_DeCaritateState`) -/

/--
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Benevolentia", "Gaudium", "Pax", "Misericordia", "Beneficentia", "Virtus", "Habitus", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "Open record state for ST II-II qq. 27-31 unifying explicit ImplicitPremises (IP-0271..IP-0275), Kernel interfaces, doctrinal propositions for all 24 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q27_Q31_DeCaritateState where
  -- Explicit unstated bridge premises (IP-0271..IP-0275; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q27_Q31_DeCaritate

  -- Kernel structural interfaces
  actusCaritatisPrior           : ModusActusCaritatis
  genusActusCaritatis           : GenusActus
  causaPropterDeum              : GenusCausaePropter
  modusAttingendiDeumVoluntate  : ModusAttingendiDeum
  modusAttingendiDeumIntellectu : ModusAttingendiDeum
  distAmareEtBenevolentia       : DistinctioReEtRatione LocusActusCaritatis
  qualDiligereTotaliter         : QualifiedPred LocusActusCaritatis Ratio
  qualModusInAmandoDeum         : QualifiedPred LocusActusCaritatis Ratio
  qualMeritumInimici            : QualifiedPred LocusActusCaritatis Ratio
  causalitasAmorisInimici       : CausalitasModus
  qualGaudiumCumTristitia       : QualifiedPred LocusActusCaritatis Ratio
  qualPlenitudoGaudii           : QualifiedPred LocusActusCaritatis Ratio
  statusPatriae                 : StatusViae
  statusViaePraesens            : StatusViae
  distPaxEtConcordia            : DistinctioReEtRatione LocusActusCaritatis
  qualPaxOmnium                 : QualifiedPred LocusActusCaritatis Ratio
  qualMaximaVirtutum            : QualifiedPred LocusActusCaritatis Ratio
  qualBeneficentiaOmnibus       : QualifiedPred LocusActusCaritatis Ratio
  mediumBeneficentiae           : MediumVirtutis
  ordoModalis                   : OrdoModalis

  -- Core doctrinal state: Quaestio 27 (De principali actu caritatis, qui est dilectio)
  -- a1: Amare vs. amari
  amareMagisPropriumCaritatisQuamAmari   : Prop
  amariMagisPropriumCaritatisQuamAmare   : Prop
  virtusPerficiturPerPropriumActum      : Prop
  -- a2: Amare vs. benevolentia
  amareCaritatisIdemQuodSolaBenevolentia : Prop
  amareAdditUnionemAffectuumEtHabitualem : Prop
  -- a3: Loving God propter seipsum
  deusPropterSeipsumAmandus              : Prop
  deusAmandusPropterAliudUtFinisUltimus  : Prop
  mercesMaterialiterVelDispositiveMovet  : Prop
  -- a4: Loving God immediately in this life
  deusInHacVitaImmediateAmariPotest      : Prop
  voluntasTenditImmediateInRemDei        : Prop
  intellectusInViaCognoscitMediate       : Prop
  -- a5: Loving God totaliter
  deusAmariPotestTotaliterQuoadAequalitatem : Prop
  deusAmariPotestTotaliterQuoadObiectumEtPosse : Prop
  -- a6: Mode in loving God
  dilectioDeiHabetModumExParteObiecti    : Prop
  dilectioDeiSineModoExParteObiecti      : Prop
  dilectioDeiHabetModumExParteDiligentis : Prop
  -- a7: Loving friend vs. loving enemy
  diligereInimicumMeliusSimpliciter      : Prop
  diligereAmicumMeliusSimpliciter        : Prop
  diligereInimicumManifestatArdoremSecundumQuid : Prop
  -- a8: Loving God vs. loving neighbor
  diligereProximumMeliusQuamDeum         : Prop
  diligereDeumMeliusEtMeritoriusQuamProximum : Prop
  dilectioDeiIncluditDilectionemProximi  : Prop

  -- Core doctrinal state: Quaestio 28 (De gaudio)
  -- a1: Joy as effect of charity
  gaudiumEstEffectusCaritatis            : Prop
  gaudiumExPraesentiaDeiAmati            : Prop
  -- a2: Joy compatible with sorrow
  gaudiumCaritatisCompatiturTristitiamInVia : Prop
  gaudiumInPatriaCompatiturTristitiam    : Prop
  -- a3: Fullness of spiritual joy
  gaudiumPlenumExParteObiectiPossibile   : Prop
  gaudiumPlenumExParteSubiectiInPatria   : Prop
  -- a4: Whether joy is a virtue
  gaudiumEstVirtusDistincta              : Prop
  gaudiumEstActusProcedensACaritate      : Prop

  -- Core doctrinal state: Quaestio 29 (De pace)
  -- a1: Peace vs. concord
  paxEstIdemAdaequateQuodConcordia       : Prop
  paxIncluditConcordiamEtQuietemAppetitus : Prop
  -- a2: Whether all things desire peace
  omniaAppetuntPacem                     : Prop
  maliAppetuntVeramPacemSimpliciter      : Prop
  -- a3: Peace as proper effect of charity
  paxEstPropriusEffectusCaritatis        : Prop
  iustitiaDisponitAdPacemPerAccidens     : Prop
  -- a4: Whether peace is a virtue
  paxEstVirtusSpecialis                  : Prop
  paxEstEffectusEtActusCaritatis         : Prop

  -- Core doctrinal state: Quaestio 30 (De misericordia)
  -- a1: Evil as motive of mercy
  malumPoenaeInvoluntariumCausaMisericordiae : Prop
  malumSolumBonumCausaMisericordiae      : Prop
  -- a2: Defect as reason for pitying
  unioAffectivaEtRealisRatioMiserendi    : Prop
  deusMisertusEstCumPassioneTristitiae   : Prop
  -- a3: Whether mercy is a virtue
  misericordiaRegulataRationeEstVirtus   : Prop
  misericordiaEstPassioSineElectione     : Prop
  -- a4: Whether mercy is the greatest virtue
  misericordiaMaximaSimpliciterQuoadDeum : Prop
  caritasMaximaSimpliciterSecundumSe     : Prop
  misericordiaMaximaQuoadNosInOperibus   : Prop

  -- Core doctrinal state: Quaestio 31 (De beneficentia)
  -- a1: Beneficence as an act of charity
  beneficentiaEstActusCaritatis          : Prop
  beneficentiaEstExSolaIustitiaDebiti    : Prop
  -- a2: Doing good to all
  omnibusBenefaciendumSecundumPraeparationem : Prop
  singulisInActuBenefaciendumSimpliciter : Prop
  -- a3: Doing good more to those more closely united
  magisConiunctisMagisBenefaciendumCeterisParibus : Prop
  gratiaEtVirtusImitanturOrdinemNaturae  : Prop
  -- a4: Whether beneficence is a special virtue
  beneficentiaEstVirtusSpecialis         : Prop
  beneficentiaNonHabetNovamRationemObiecti : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra         : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 24 Articles) -/

def disputatio_q27_a1 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q27_a1 = 3 ∧
  M.numSedContra id_II_II_q27_a1 = 1 ∧
  M.numResponsiones id_II_II_q27_a1 = 3 ∧
  M.resolvit id_II_II_q27_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q27_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q27_a1 3 3 .refutedPremise

def disputatio_q27_a2 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q27_a2 = 3 ∧
  M.numSedContra id_II_II_q27_a2 = 1 ∧
  M.numResponsiones id_II_II_q27_a2 = 3 ∧
  M.resolvit id_II_II_q27_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q27_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q27_a2 3 3 .refutedPremise

def disputatio_q27_a3 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q27_a3 = 3 ∧
  M.numSedContra id_II_II_q27_a3 = 1 ∧
  M.numResponsiones id_II_II_q27_a3 = 3 ∧
  M.resolvit id_II_II_q27_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q27_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q27_a3 3 3 .refutedPremise

def disputatio_q27_a4 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q27_a4 = 3 ∧
  M.numSedContra id_II_II_q27_a4 = 1 ∧
  M.numResponsiones id_II_II_q27_a4 = 3 ∧
  M.resolvit id_II_II_q27_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q27_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q27_a4 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q27.a5` (3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1, OBJ_2, OBJ_3). -/
def disputatio_q27_a5 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q27_a5 ∧
  M.numObiectiones id_II_II_q27_a5 = 3 ∧
  M.numSedContra id_II_II_q27_a5 = 1 ∧
  M.numResponsiones id_II_II_q27_a5 = 0 ∧
  M.directeResponsus id_II_II_q27_a5 1 ∧
  M.directeResponsus id_II_II_q27_a5 2 ∧
  M.directeResponsus id_II_II_q27_a5 3

def disputatio_q27_a6 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q27_a6 = 3 ∧
  M.numSedContra id_II_II_q27_a6 = 1 ∧
  M.numResponsiones id_II_II_q27_a6 = 3 ∧
  M.resolvit id_II_II_q27_a6 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q27_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q27_a6 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q27.a7` (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_3). -/
def disputatio_q27_a7 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q27_a7 ∧
  M.numObiectiones id_II_II_q27_a7 = 3 ∧
  M.numSedContra id_II_II_q27_a7 = 1 ∧
  M.numResponsiones id_II_II_q27_a7 = 2 ∧
  M.directeResponsus id_II_II_q27_a7 3 ∧
  M.resolvit id_II_II_q27_a7 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q27_a7 2 2 .refutedPremise

def disputatio_q27_a8 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q27_a8 = 3 ∧
  M.numSedContra id_II_II_q27_a8 = 1 ∧
  M.numResponsiones id_II_II_q27_a8 = 3 ∧
  M.resolvit id_II_II_q27_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q27_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q27_a8 3 3 .refutedPremise

def disputatio_q28_a1 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q28_a1 = 3 ∧
  M.numSedContra id_II_II_q28_a1 = 1 ∧
  M.numResponsiones id_II_II_q28_a1 = 3 ∧
  M.resolvit id_II_II_q28_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q28_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q28_a1 3 3 .distinguishedSecundumQuid

def disputatio_q28_a2 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q28_a2 = 3 ∧
  M.numSedContra id_II_II_q28_a2 = 1 ∧
  M.numResponsiones id_II_II_q28_a2 = 3 ∧
  M.resolvit id_II_II_q28_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q28_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q28_a2 3 3 .refutedPremise

def disputatio_q28_a3 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q28_a3 = 3 ∧
  M.numSedContra id_II_II_q28_a3 = 1 ∧
  M.numResponsiones id_II_II_q28_a3 = 3 ∧
  M.resolvit id_II_II_q28_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q28_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q28_a3 3 3 .refutedPremise

def disputatio_q28_a4 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q28_a4 = 3 ∧
  M.numSedContra id_II_II_q28_a4 = 1 ∧
  M.numResponsiones id_II_II_q28_a4 = 3 ∧
  M.resolvit id_II_II_q28_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q28_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q28_a4 3 3 .refutedPremise

def disputatio_q29_a1 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q29_a1 = 3 ∧
  M.numSedContra id_II_II_q29_a1 = 1 ∧
  M.numResponsiones id_II_II_q29_a1 = 3 ∧
  M.resolvit id_II_II_q29_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q29_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q29_a1 3 3 .distinguishedSecundumQuid

def disputatio_q29_a2 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q29_a2 = 4 ∧
  M.numSedContra id_II_II_q29_a2 = 1 ∧
  M.numResponsiones id_II_II_q29_a2 = 4 ∧
  M.resolvit id_II_II_q29_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q29_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q29_a2 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q29_a2 4 4 .distinguishedSecundumQuid

def disputatio_q29_a3 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q29_a3 = 3 ∧
  M.numSedContra id_II_II_q29_a3 = 1 ∧
  M.numResponsiones id_II_II_q29_a3 = 3 ∧
  M.resolvit id_II_II_q29_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q29_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q29_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q29.a4` (3 OBJ, 1 SC, 2 RES with `RES_2 -> OBJ_3` and DirectResp `OBJ_2`). -/
def disputatio_q29_a4 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q29_a4 ∧
  M.numObiectiones id_II_II_q29_a4 = 3 ∧
  M.numSedContra id_II_II_q29_a4 = 1 ∧
  M.numResponsiones id_II_II_q29_a4 = 2 ∧
  M.directeResponsus id_II_II_q29_a4 2 ∧
  M.resolvit id_II_II_q29_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q29_a4 2 3 .refutedPremise

def disputatio_q30_a1 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q30_a1 = 3 ∧
  M.numSedContra id_II_II_q30_a1 = 1 ∧
  M.numResponsiones id_II_II_q30_a1 = 3 ∧
  M.resolvit id_II_II_q30_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q30_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q30_a1 3 3 .refutedPremise

def disputatio_q30_a2 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q30_a2 = 3 ∧
  M.numSedContra id_II_II_q30_a2 = 1 ∧
  M.numResponsiones id_II_II_q30_a2 = 3 ∧
  M.resolvit id_II_II_q30_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q30_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q30_a2 3 3 .refutedPremise

def disputatio_q30_a3 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q30_a3 = 4 ∧
  M.numSedContra id_II_II_q30_a3 = 1 ∧
  M.numResponsiones id_II_II_q30_a3 = 4 ∧
  M.resolvit id_II_II_q30_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q30_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q30_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q30_a3 4 4 .refutedPremise

def disputatio_q30_a4 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q30_a4 = 3 ∧
  M.numSedContra id_II_II_q30_a4 = 1 ∧
  M.numResponsiones id_II_II_q30_a4 = 3 ∧
  M.resolvit id_II_II_q30_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q30_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q30_a4 3 3 .refutedPremise

def disputatio_q31_a1 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q31_a1 = 3 ∧
  M.numSedContra id_II_II_q31_a1 = 1 ∧
  M.numResponsiones id_II_II_q31_a1 = 3 ∧
  M.resolvit id_II_II_q31_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q31_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q31_a1 3 3 .refutedPremise

def disputatio_q31_a2 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q31_a2 = 3 ∧
  M.numSedContra id_II_II_q31_a2 = 1 ∧
  M.numResponsiones id_II_II_q31_a2 = 3 ∧
  M.resolvit id_II_II_q31_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q31_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q31_a2 3 3 .refutedPremise

def disputatio_q31_a3 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q31_a3 = 4 ∧
  M.numSedContra id_II_II_q31_a3 = 1 ∧
  M.numResponsiones id_II_II_q31_a3 = 4 ∧
  M.resolvit id_II_II_q31_a3 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q31_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q31_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q31_a3 4 4 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q31.a4` (3 OBJ, 1 SC, 2 RES, DirectResp OBJ_3). -/
def disputatio_q31_a4 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q31_a4 ∧
  M.numObiectiones id_II_II_q31_a4 = 3 ∧
  M.numSedContra id_II_II_q31_a4 = 1 ∧
  M.numResponsiones id_II_II_q31_a4 = 2 ∧
  M.directeResponsus id_II_II_q31_a4 3 ∧
  M.resolvit id_II_II_q31_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q31_a4 2 2 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-0271..IP-0275 conjunction for `II_II_Q27_Q31_DeCaritate`. -/
def body_implicit_premises (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.ip.ip_0271_prioritas_actus_causae_et_immediatio_voluntatis ∧
  M.ip.ip_0272_mensura_finis_ultimi_et_prioritas_causae ∧
  M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
  M.ip.ip_0274_unio_misericordiae_et_ordo_virtutum ∧
  M.ip.ip_0275_ordo_naturae_et_unitas_beneficentiae

/-- Core doctrinal conjunction for `ST II-II, q. 27` (aa. 1-8). -/
def body_q27 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  -- q27.a1: Loving (amare) is more proper to charity than being loved (amari)
  (M.amareMagisPropriumCaritatisQuamAmari ∧
   ¬ M.amariMagisPropriumCaritatisQuamAmare ∧
   M.virtusPerficiturPerPropriumActum ∧
   M.actusCaritatisPrior = .amareActivum ∧
   M.genusActusCaritatis = .actusHumanus) ∧
  -- q27.a2: Love as an act of charity adds affective union to goodwill
  (¬ M.amareCaritatisIdemQuodSolaBenevolentia ∧
   M.amareAdditUnionemAffectuumEtHabitualem ∧
   ¬ M.distAmareEtBenevolentia.idemRe .amorAmici .amorDei ∧
   M.distAmareEtBenevolentia.differensRatione .amorAmici .amorDei) ∧
  -- q27.a3: God loved for Himself (final and formal cause)
  (M.deusPropterSeipsumAmandus ∧
   ¬ M.deusAmandusPropterAliudUtFinisUltimus ∧
   M.mercesMaterialiterVelDispositiveMovet ∧
   M.causaPropterDeum = .causaFinalisEtFormalis) ∧
  -- q27.a4: God loved immediately by the will in this life
  (M.deusInHacVitaImmediateAmariPotest ∧
   M.voluntasTenditImmediateInRemDei ∧
   M.intellectusInViaCognoscitMediate ∧
   M.modusAttingendiDeumVoluntate = .immediatePerVoluntatem ∧
   M.modusAttingendiDeumIntellectu = .mediatePerSpeciesIntellectus) ∧
  -- q27.a5: Loving God totaliter (quoad obiectum et posse, not aequalitas)
  (¬ M.deusAmariPotestTotaliterQuoadAequalitatem ∧
   M.deusAmariPotestTotaliterQuoadObiectumEtPosse ∧
   ¬ M.qualDiligereTotaliter.simpliciter .amorDei ∧
   M.qualDiligereTotaliter.secundumQuid ratio_QuoadTotumPosseAmantis .amorDei) ∧
  -- q27.a6: Measureless on the part of God, mode ex parte diligentis
  (¬ M.dilectioDeiHabetModumExParteObiecti ∧
   M.dilectioDeiSineModoExParteObiecti ∧
   M.dilectioDeiHabetModumExParteDiligentis ∧
   ¬ M.qualModusInAmandoDeum.simpliciter .amorDei ∧
   M.qualModusInAmandoDeum.secundumQuid ratio_ExParteDiligentis .amorDei) ∧
  -- q27.a7: Loving friend better simpliciter; loving enemy shows ardor secundum quid
  (¬ M.diligereInimicumMeliusSimpliciter ∧
   M.diligereAmicumMeliusSimpliciter ∧
   M.diligereInimicumManifestatArdoremSecundumQuid ∧
   ¬ M.qualMeritumInimici.simpliciter .amorInimici ∧
   M.qualMeritumInimici.secundumQuid ratio_PropterSuperationemArdoris .amorInimici ∧
   M.causalitasAmorisInimici = .perAccidens) ∧
  -- q27.a8: Loving God more meritorious than loving neighbor
  (¬ M.diligereProximumMeliusQuamDeum ∧
   M.diligereDeumMeliusEtMeritoriusQuamProximum ∧
   M.dilectioDeiIncluditDilectionemProximi)

/-- Core doctrinal conjunction for `ST II-II, q. 28` (aa. 1-4). -/
def body_q28 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  -- q28.a1: Spiritual joy as effect of charity
  (M.gaudiumEstEffectusCaritatis ∧
   M.gaudiumExPraesentiaDeiAmati) ∧
  -- q28.a2: Joy compatible with sorrow in via, excluded in patria
  (M.gaudiumCaritatisCompatiturTristitiamInVia ∧
   ¬ M.gaudiumInPatriaCompatiturTristitiam ∧
   ¬ M.qualGaudiumCumTristitia.simpliciter .gaudiumSpirituale ∧
   M.qualGaudiumCumTristitia.secundumQuid ratio_InViaExDefectu .gaudiumSpirituale ∧
   M.statusViaePraesens = .inVia ∧
   M.statusPatriae = .comprehensorBeatus) ∧
  -- q28.a3: Fullness of joy ex parte subiecti in patria, not ex parte obiecti
  (¬ M.gaudiumPlenumExParteObiectiPossibile ∧
   M.gaudiumPlenumExParteSubiectiInPatria ∧
   ¬ M.qualPlenitudoGaudii.simpliciter .gaudiumSpirituale ∧
   M.qualPlenitudoGaudii.secundumQuid ratio_ExParteSubiectiInPatria .gaudiumSpirituale) ∧
  -- q28.a4: Joy is an act/effect of charity, not a distinct virtue
  (¬ M.gaudiumEstVirtusDistincta ∧
   M.gaudiumEstActusProcedensACaritate)

/-- Core doctrinal conjunction for `ST II-II, q. 29` (aa. 1-4). -/
def body_q29 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  -- q29.a1: Peace includes concord and adds internal appetite order
  (¬ M.paxEstIdemAdaequateQuodConcordia ∧
   M.paxIncluditConcordiamEtQuietemAppetitus ∧
   ¬ M.distPaxEtConcordia.idemRe .paxInternaEtExterna .amorProximi ∧
   M.distPaxEtConcordia.differensRatione .paxInternaEtExterna .amorProximi) ∧
  -- q29.a2: All things desire peace (implicitly); wicked seek apparent peace secundum quid
  (M.omniaAppetuntPacem ∧
   ¬ M.maliAppetuntVeramPacemSimpliciter ∧
   ¬ M.qualPaxOmnium.simpliciter .paxInternaEtExterna ∧
   M.qualPaxOmnium.secundumQuid ratio_PaxApparensEtImperfecta .paxInternaEtExterna) ∧
  -- q29.a3: Peace is the proper effect of charity
  (M.paxEstPropriusEffectusCaritatis ∧
   M.iustitiaDisponitAdPacemPerAccidens) ∧
  -- q29.a4: Peace is an effect/act of charity, not a distinct special virtue
  (¬ M.paxEstVirtusSpecialis ∧
   M.paxEstEffectusEtActusCaritatis)

/-- Core doctrinal conjunction for `ST II-II, q. 30` (aa. 1-4). -/
def body_q30 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  -- q30.a1: Involuntary evil of penalty as proper motive of mercy
  (M.malumPoenaeInvoluntariumCausaMisericordiae ∧
   ¬ M.malumSolumBonumCausaMisericordiae) ∧
  -- q30.a2: Affective or real union explains taking pity; God pities without passion
  (M.unioAffectivaEtRealisRatioMiserendi ∧
   ¬ M.deusMisertusEstCumPassioneTristitiae) ∧
  -- q30.a3: Mercy regulated by rational choice is a genuine virtue
  (M.misericordiaRegulataRationeEstVirtus ∧
   ¬ M.misericordiaEstPassioSineElectione) ∧
  -- q30.a4: Charity greatest simpliciter; mercy greatest quoad nos in outward works
  (¬ M.misericordiaMaximaSimpliciterQuoadDeum ∧
   M.caritasMaximaSimpliciterSecundumSe ∧
   M.misericordiaMaximaQuoadNosInOperibus ∧
   ¬ M.qualMaximaVirtutum.simpliciter .misericordiaVirtus ∧
   M.qualMaximaVirtutum.secundumQuid ratio_QuoadNosInOperibus .misericordiaVirtus)

/-- Core doctrinal conjunction for `ST II-II, q. 31` (aa. 1-4). -/
def body_q31 (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  -- q31.a1: Beneficence is an act of charity
  (M.beneficentiaEstActusCaritatis ∧
   ¬ M.beneficentiaEstExSolaIustitiaDebiti) ∧
  -- q31.a2: Doing good to all in praeparatio animi, not to every single person in act
  (M.omnibusBenefaciendumSecundumPraeparationem ∧
   ¬ M.singulisInActuBenefaciendumSimpliciter ∧
   ¬ M.qualBeneficentiaOmnibus.simpliciter .beneficentiaActus ∧
   M.qualBeneficentiaOmnibus.secundumQuid ratio_PraeparatioAnimi .beneficentiaActus) ∧
  -- q31.a3: Doing good preferentially to those more closely united (ceteris paribus)
  (M.magisConiunctisMagisBenefaciendumCeterisParibus ∧
   M.gratiaEtVirtusImitanturOrdinemNaturae ∧
   M.ordoModalis.conveniens M.magisConiunctisMagisBenefaciendumCeterisParibus) ∧
  -- q31.a4: Beneficence is not a special virtue distinct from charity
  (¬ M.beneficentiaEstVirtusSpecialis ∧
   M.beneficentiaNonHabetNovamRationemObiecti ∧
   M.mediumBeneficentiae = .mediumRationis)

/-- Conjunction of all 24 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  disputatio_q27_a1 M ∧ disputatio_q27_a2 M ∧ disputatio_q27_a3 M ∧ disputatio_q27_a4 M ∧
  disputatio_q27_a5 M ∧ disputatio_q27_a6 M ∧ disputatio_q27_a7 M ∧ disputatio_q27_a8 M ∧
  disputatio_q28_a1 M ∧ disputatio_q28_a2 M ∧ disputatio_q28_a3 M ∧ disputatio_q28_a4 M ∧
  disputatio_q29_a1 M ∧ disputatio_q29_a2 M ∧ disputatio_q29_a3 M ∧ disputatio_q29_a4 M ∧
  disputatio_q30_a1 M ∧ disputatio_q30_a2 M ∧ disputatio_q30_a3 M ∧ disputatio_q30_a4 M ∧
  disputatio_q31_a1 M ∧ disputatio_q31_a2 M ∧ disputatio_q31_a3 M ∧ disputatio_q31_a4 M

/--
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Gaudium", "Pax", "Misericordia", "Beneficentia", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 27-31, explicitly integrating ImplicitPremises IP-0271..IP-0275 and all 24 Disputatio graphs (including all 4 non-bijective articles) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  body_implicit_premises M ∧
  body_q27 M ∧
  body_q28 M ∧
  body_q29 M ∧
  body_q30 M ∧
  body_q31 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 24 Articles) -/

/--
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Amari", "Virtus", "ActusHumanus"]
@english_summary "To love (amare) is more proper to charity than to be loved (amari), because every virtue is perfected by its own active operation rather than by passive reception (IP-0271)."
-/
theorem thm_II_II_q27_a1 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0271_prioritas_actus_causae_et_immediatio_voluntatis ∧
    M.amareMagisPropriumCaritatisQuamAmari ∧
    ¬ M.amariMagisPropriumCaritatisQuamAmare ∧
    M.virtusPerficiturPerPropriumActum ∧
    M.actusCaritatisPrior = .amareActivum ∧
    M.actusCaritatisPrior ≠ .amariPassivum ∧
    M.genusActusCaritatis = .actusHumanus := by
  rcases hB with ⟨⟨h271, _⟩, ⟨ha1, _⟩, _⟩
  rcases ha1 with ⟨h1, h2, h3, h4, h5⟩
  refine ⟨h271, h1, h2, h3, h4, ?_, h5⟩
  rw [h4]
  decide

/--
@provenance st_id="II-II.q27.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Benevolentia", "UnioAffectuum", "DifferensRatione"]
@english_summary "To love as an act of charity is not identical with bare goodwill (benevolentia), because charity's love adds an affective union regarding the beloved as another self (IP-0271)."
-/
theorem thm_II_II_q27_a2 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0271_prioritas_actus_causae_et_immediatio_voluntatis ∧
    ¬ M.amareCaritatisIdemQuodSolaBenevolentia ∧
    M.amareAdditUnionemAffectuumEtHabitualem ∧
    ¬ M.distAmareEtBenevolentia.idemRe .amorAmici .amorDei ∧
    M.distAmareEtBenevolentia.differensRatione .amorAmici .amorDei := by
  rcases hB with ⟨⟨h271, _⟩, ⟨_, ha2, _⟩, _⟩
  exact ⟨h271, ha2.1, ha2.2.1, ha2.2.2.1, ha2.2.2.2⟩

/--
@provenance st_id="II-II.q27.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Ratio", "SecundumQuid"]
@english_summary "Out of charity God must be loved for Himself (propter seipsum) as final and formal cause of love, while reward serves only secundum quid as a dispositive or material incentive (IP-0271)."
-/
theorem thm_II_II_q27_a3 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0271_prioritas_actus_causae_et_immediatio_voluntatis ∧
    M.deusPropterSeipsumAmandus ∧
    ¬ M.deusAmandusPropterAliudUtFinisUltimus ∧
    M.mercesMaterialiterVelDispositiveMovet ∧
    M.causaPropterDeum = .causaFinalisEtFormalis ∧
    M.causaPropterDeum ≠ .causaMaterialisDispositiva := by
  rcases hB with ⟨⟨h271, _⟩, ⟨_, _, ha3, _⟩, _⟩
  rcases ha3 with ⟨h1, h2, h3, h4⟩
  refine ⟨h271, h1, h2, h3, h4, ?_⟩
  rw [h4]
  decide

/--
@provenance st_id="II-II.q27.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "StatusViae"]
@english_summary "Although the intellect knows God mediately through creatures in this life, the will tends immediately to God Himself, so God can be loved immediately in via (IP-0271)."
-/
theorem thm_II_II_q27_a4 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0271_prioritas_actus_causae_et_immediatio_voluntatis ∧
    M.deusInHacVitaImmediateAmariPotest ∧
    M.voluntasTenditImmediateInRemDei ∧
    M.intellectusInViaCognoscitMediate ∧
    M.modusAttingendiDeumVoluntate = .immediatePerVoluntatem ∧
    M.modusAttingendiDeumIntellectu = .mediatePerSpeciesIntellectus ∧
    M.modusAttingendiDeumVoluntate ≠ M.modusAttingendiDeumIntellectu := by
  rcases hB with ⟨⟨h271, _⟩, ⟨_, _, _, ha4, _⟩, _⟩
  rcases ha4 with ⟨h1, h2, h3, h4, h5⟩
  refine ⟨h271, h1, h2, h3, h4, h5, ?_⟩
  rw [h4, h5]
  decide

/--
@provenance st_id="II-II.q27.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "God cannot be loved wholly by an equality matching His infinite lovability (modus aequalitatis), yet He is loved wholly secundum quid as to the whole divine object and the lover's full capacity (IP-0272)."
-/
theorem thm_II_II_q27_a5 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0272_mensura_finis_ultimi_et_prioritas_causae ∧
    ¬ M.deusAmariPotestTotaliterQuoadAequalitatem ∧
    M.deusAmariPotestTotaliterQuoadObiectumEtPosse ∧
    ¬ M.qualDiligereTotaliter.simpliciter .amorDei ∧
    M.qualDiligereTotaliter.secundumQuid ratio_QuoadTotumPosseAmantis .amorDei := by
  rcases hB with ⟨⟨_, h272, _⟩, ⟨_, _, _, _, ha5, _⟩, _⟩
  exact ⟨h272, ha5.1, ha5.2.1, ha5.2.2.1, ha5.2.2.2⟩

/--
@provenance st_id="II-II.q27.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "Loving God as ultimate end admits no measure or limit on the part of the object (sine modo), though secundum quid the lover's finite condition admits a mode ex parte diligentis (IP-0272)."
-/
theorem thm_II_II_q27_a6 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0272_mensura_finis_ultimi_et_prioritas_causae ∧
    ¬ M.dilectioDeiHabetModumExParteObiecti ∧
    M.dilectioDeiSineModoExParteObiecti ∧
    M.dilectioDeiHabetModumExParteDiligentis ∧
    ¬ M.qualModusInAmandoDeum.simpliciter .amorDei ∧
    M.qualModusInAmandoDeum.secundumQuid ratio_ExParteDiligentis .amorDei := by
  rcases hB with ⟨⟨_, h272, _⟩, ⟨_, _, _, _, _, ha6, _⟩, _⟩
  exact ⟨h272, ha6.1, ha6.2.1, ha6.2.2.1, ha6.2.2.2.1, ha6.2.2.2.2⟩

/--
@provenance st_id="II-II.q27.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Loving a friend is better and more meritorious simpliciter because of the higher object closer to God, whereas loving an enemy manifests greater ardor secundum quid and per accidens by overcoming difficulty (IP-0272)."
-/
theorem thm_II_II_q27_a7 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0272_mensura_finis_ultimi_et_prioritas_causae ∧
    ¬ M.diligereInimicumMeliusSimpliciter ∧
    M.diligereAmicumMeliusSimpliciter ∧
    M.diligereInimicumManifestatArdoremSecundumQuid ∧
    ¬ M.qualMeritumInimici.simpliciter .amorInimici ∧
    M.qualMeritumInimici.secundumQuid ratio_PropterSuperationemArdoris .amorInimici ∧
    M.causalitasAmorisInimici = .perAccidens ∧
    M.causalitasAmorisInimici ≠ .perSe := by
  rcases hB with ⟨⟨_, h272, _⟩, ⟨_, _, _, _, _, _, ha7, _⟩, _⟩
  rcases ha7 with ⟨h1, h2, h3, h4, h5, h6⟩
  refine ⟨h272, h1, h2, h3, h4, h5, h6, ?_⟩
  rw [h6]
  decide

/--
@provenance st_id="II-II.q27.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "PerSe"]
@english_summary "Loving God is better and more meritorious than loving one's neighbor, because God is the formal cause for whose sake the neighbor is loved and love of God contains love of neighbor (IP-0272)."
-/
theorem thm_II_II_q27_a8 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0272_mensura_finis_ultimi_et_prioritas_causae ∧
    ¬ M.diligereProximumMeliusQuamDeum ∧
    M.diligereDeumMeliusEtMeritoriusQuamProximum ∧
    M.dilectioDeiIncluditDilectionemProximi := by
  rcases hB with ⟨⟨_, h272, _⟩, ⟨_, _, _, _, _, _, _, ha8⟩, _⟩
  exact ⟨h272, ha8.1, ha8.2.1, ha8.2.2⟩

/--
@provenance st_id="II-II.q28.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium"]
@english_summary "Spiritual joy (gaudium) is a proper interior effect of charity resulting from the presence of the beloved God in Himself or through grace (IP-0273)."
-/
theorem thm_II_II_q28_a1 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    M.gaudiumEstEffectusCaritatis ∧
    M.gaudiumExPraesentiaDeiAmati := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, ⟨ha1, _⟩, _⟩
  exact ⟨h273, ha1.1, ha1.2⟩

/--
@provenance st_id="II-II.q28.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium", "Tristitia", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "In via spiritual joy from charity coexists secundum quid with sorrow over defect or sin, whereas in patria beatitude excludes sorrow simpliciter (IP-0273)."
-/
theorem thm_II_II_q28_a2 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    M.gaudiumCaritatisCompatiturTristitiamInVia ∧
    ¬ M.gaudiumInPatriaCompatiturTristitiam ∧
    ¬ M.qualGaudiumCumTristitia.simpliciter .gaudiumSpirituale ∧
    M.qualGaudiumCumTristitia.secundumQuid ratio_InViaExDefectu .gaudiumSpirituale ∧
    M.statusViaePraesens = .inVia ∧
    M.statusPatriae = .comprehensorBeatus ∧
    M.statusViaePraesens ≠ M.statusPatriae := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, ⟨_, ha2, _⟩, _⟩
  rcases ha2 with ⟨h1, h2, h3, h4, h5, h6⟩
  refine ⟨h273, h1, h2, h3, h4, h5, h6, ?_⟩
  rw [h5, h6]
  decide

/--
@provenance st_id="II-II.q28.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "Spiritual joy cannot be filled by comprehending God's infinite joyfulness (ex parte obiecti), yet it can be filled ex parte subiecti according to the full capacity of the blessed in patria (IP-0273)."
-/
theorem thm_II_II_q28_a3 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    ¬ M.gaudiumPlenumExParteObiectiPossibile ∧
    M.gaudiumPlenumExParteSubiectiInPatria ∧
    ¬ M.qualPlenitudoGaudii.simpliciter .gaudiumSpirituale ∧
    M.qualPlenitudoGaudii.secundumQuid ratio_ExParteSubiectiInPatria .gaudiumSpirituale := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, ⟨_, _, ha3, _⟩, _⟩
  exact ⟨h273, ha3.1, ha3.2.1, ha3.2.2.1, ha3.2.2.2⟩

/--
@provenance st_id="II-II.q28.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium", "Virtus", "Habitus"]
@english_summary "Joy is not a distinct virtue because a virtue is an operative habitus specified by its own object, whereas joy is an act and effect proceeding from the habitus of charity (IP-0273)."
-/
theorem thm_II_II_q28_a4 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    ¬ M.gaudiumEstVirtusDistincta ∧
    M.gaudiumEstActusProcedensACaritate := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, ⟨_, _, _, ha4⟩, _⟩
  exact ⟨h273, ha4.1, ha4.2⟩

/--
@provenance st_id="II-II.q29.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pax", "Concordia", "DifferensRatione"]
@english_summary "Peace is not adequately identical with concord: peace includes concord among diverse wills and adds the internal ordering and tranquility of a single person's appetites (IP-0273)."
-/
theorem thm_II_II_q29_a1 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    ¬ M.paxEstIdemAdaequateQuodConcordia ∧
    M.paxIncluditConcordiamEtQuietemAppetitus ∧
    ¬ M.distPaxEtConcordia.idemRe .paxInternaEtExterna .amorProximi ∧
    M.distPaxEtConcordia.differensRatione .paxInternaEtExterna .amorProximi := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, _, ⟨ha1, _⟩, _⟩
  exact ⟨h273, ha1.1, ha1.2.1, ha1.2.2.1, ha1.2.2.2⟩

/--
@provenance st_id="II-II.q29.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pax", "Simpliciter", "SecundumQuid"]
@english_summary "All appetitive agents desire peace implicitly insofar as every desire seeks unimpeded attainment of its sought good, though the wicked seek only an imperfect apparent peace secundum quid (IP-0273)."
-/
theorem thm_II_II_q29_a2 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    M.omniaAppetuntPacem ∧
    ¬ M.maliAppetuntVeramPacemSimpliciter ∧
    ¬ M.qualPaxOmnium.simpliciter .paxInternaEtExterna ∧
    M.qualPaxOmnium.secundumQuid ratio_PaxApparensEtImperfecta .paxInternaEtExterna := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, _, ⟨_, ha2, _⟩, _⟩
  exact ⟨h273, ha2.1, ha2.2.1, ha2.2.2.1, ha2.2.2.2⟩

/--
@provenance st_id="II-II.q29.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pax", "Caritas", "PerAccidens"]
@english_summary "Peace is the proper effect of charity, which unites both internal appetites in God and neighborly wills in concord, whereas justice disposes to peace indirectly by removing obstacles (IP-0273)."
-/
theorem thm_II_II_q29_a3 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    M.paxEstPropriusEffectusCaritatis ∧
    M.iustitiaDisponitAdPacemPerAccidens := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, _, ⟨_, _, ha3, _⟩, _⟩
  exact ⟨h273, ha3.1, ha3.2⟩

/--
@provenance st_id="II-II.q29.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pax", "Caritas", "Virtus"]
@english_summary "Peace is not a distinct special virtue because it lacks a separate formal object and proceeds directly from charity as an act and effect (IP-0273)."
-/
theorem thm_II_II_q29_a4 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
    ¬ M.paxEstVirtusSpecialis ∧
    M.paxEstEffectusEtActusCaritatis := by
  rcases hB with ⟨⟨_, _, h273, _⟩, _, _, ⟨_, _, _, ha4⟩, _⟩
  exact ⟨h273, ha4.1, ha4.2⟩

/--
@provenance st_id="II-II.q30.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Misericordia", "Ratio"]
@english_summary "Involuntary evil of distress (malum poenae) suffered contrary to the victim's will is properly the motive of mercy (IP-0274)."
-/
theorem thm_II_II_q30_a1 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0274_unio_misericordiae_et_ordo_virtutum ∧
    M.malumPoenaeInvoluntariumCausaMisericordiae ∧
    ¬ M.malumSolumBonumCausaMisericordiae := by
  rcases hB with ⟨⟨_, _, _, h274, _⟩, _, _, _, ⟨ha1, _⟩, _⟩
  exact ⟨h274, ha1.1, ha1.2⟩

/--
@provenance st_id="II-II.q30.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Misericordia", "UnioAffectuum"]
@english_summary "The reason for taking pity lies in union—either affective union through love or real union through shared vulnerability to defect—whereas God pities without passion of sorrow (IP-0274)."
-/
theorem thm_II_II_q30_a2 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0274_unio_misericordiae_et_ordo_virtutum ∧
    M.unioAffectivaEtRealisRatioMiserendi ∧
    ¬ M.deusMisertusEstCumPassioneTristitiae := by
  rcases hB with ⟨⟨_, _, _, h274, _⟩, _, _, _, ⟨_, ha2, _⟩, _⟩
  exact ⟨h274, ha2.1, ha2.2⟩

/--
@provenance st_id="II-II.q30.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Misericordia", "Virtus", "Ratio"]
@english_summary "Insofar as sorrow for another's distress is regulated by rational choice (electio rationis) to relieve misery, mercy is a genuine moral virtue rather than a bare passion (IP-0274)."
-/
theorem thm_II_II_q30_a3 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0274_unio_misericordiae_et_ordo_virtutum ∧
    M.misericordiaRegulataRationeEstVirtus ∧
    ¬ M.misericordiaEstPassioSineElectione := by
  rcases hB with ⟨⟨_, _, _, h274, _⟩, _, _, _, ⟨_, _, ha3, _⟩, _⟩
  exact ⟨h274, ha3.1, ha3.2⟩

/--
@provenance st_id="II-II.q30.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Misericordia", "Caritas", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Charity is the greatest virtue simpliciter and secundum se by uniting us to God, whereas mercy is the greatest virtue quoad nos in outward works directed to our neighbor (IP-0274)."
-/
theorem thm_II_II_q30_a4 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0274_unio_misericordiae_et_ordo_virtutum ∧
    ¬ M.misericordiaMaximaSimpliciterQuoadDeum ∧
    M.caritasMaximaSimpliciterSecundumSe ∧
    M.misericordiaMaximaQuoadNosInOperibus ∧
    ¬ M.qualMaximaVirtutum.simpliciter .misericordiaVirtus ∧
    M.qualMaximaVirtutum.secundumQuid ratio_QuoadNosInOperibus .misericordiaVirtus := by
  rcases hB with ⟨⟨_, _, _, h274, _⟩, _, _, _, ⟨_, _, _, ha4⟩, _⟩
  exact ⟨h274, ha4.1, ha4.2.1, ha4.2.2.1, ha4.2.2.2.1, ha4.2.2.2.2⟩

/--
@provenance st_id="II-II.q31.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beneficentia", "Caritas"]
@english_summary "Beneficence, understood as doing good to someone out of love and friendship rather than strict legal debt, is an act of charity (IP-0275)."
-/
theorem thm_II_II_q31_a1 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0275_ordo_naturae_et_unitas_beneficentiae ∧
    M.beneficentiaEstActusCaritatis ∧
    ¬ M.beneficentiaEstExSolaIustitiaDebiti := by
  rcases hB with ⟨⟨_, _, _, _, h275⟩, _, _, _, _, ⟨ha1, _⟩, _⟩
  exact ⟨h275, ha1.1, ha1.2⟩

/--
@provenance st_id="II-II.q31.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beneficentia", "Simpliciter", "SecundumQuid"]
@english_summary "We are bound to do good to all according to readiness of mind (praeparatio animi), though finite human capacity cannot benefit every single person in actual execution (IP-0275)."
-/
theorem thm_II_II_q31_a2 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0275_ordo_naturae_et_unitas_beneficentiae ∧
    M.omnibusBenefaciendumSecundumPraeparationem ∧
    ¬ M.singulisInActuBenefaciendumSimpliciter ∧
    ¬ M.qualBeneficentiaOmnibus.simpliciter .beneficentiaActus ∧
    M.qualBeneficentiaOmnibus.secundumQuid ratio_PraeparatioAnimi .beneficentiaActus := by
  rcases hB with ⟨⟨_, _, _, _, h275⟩, _, _, _, _, ⟨_, ha2, _⟩, _⟩
  exact ⟨h275, ha2.1, ha2.2.1, ha2.2.2.1, ha2.2.2.2⟩

/--
@provenance st_id="II-II.q31.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beneficentia", "Natura", "Gratia", "Conveniens"]
@english_summary "Because grace and virtue imitate the order of nature, ceteris paribus we ought to do good more to those who are more closely united to us (IP-0275)."
-/
theorem thm_II_II_q31_a3 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0275_ordo_naturae_et_unitas_beneficentiae ∧
    M.magisConiunctisMagisBenefaciendumCeterisParibus ∧
    M.gratiaEtVirtusImitanturOrdinemNaturae ∧
    M.ordoModalis.conveniens M.magisConiunctisMagisBenefaciendumCeterisParibus := by
  rcases hB with ⟨⟨_, _, _, _, h275⟩, _, _, _, _, ⟨_, _, ha3, _⟩, _⟩
  exact ⟨h275, ha3.1, ha3.2.1, ha3.2.2⟩

/--
@provenance st_id="II-II.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beneficentia", "Virtus", "Ratio", "MediumRationis", "MediumRei"]
@english_summary "Beneficence is not a special virtue distinct from charity, because it introduces no separate formal object or objective mediumRei debt apart from charity's common aspect of loving good (IP-0275)."
-/
theorem thm_II_II_q31_a4 (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.ip.ip_0275_ordo_naturae_et_unitas_beneficentiae ∧
    ¬ M.beneficentiaEstVirtusSpecialis ∧
    M.beneficentiaNonHabetNovamRationemObiecti ∧
    M.mediumBeneficentiae = .mediumRationis ∧
    M.mediumBeneficentiae ≠ .mediumRei := by
  rcases hB with ⟨⟨_, _, _, _, h275⟩, _, _, _, _, ⟨_, _, _, ha4⟩, _⟩
  rcases ha4 with ⟨h1, h2, h3⟩
  refine ⟨h275, h1, h2, h3, ?_⟩
  rw [h3]
  decide

/-! ### Non-Bijective *Disputatio* Landmark Theorems (All 4 Flagged Articles) -/

/--
@provenance st_id="II-II.q27.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q27.a5 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q27_a5_non_bijective
    (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q27_a5 ∧
    M.numObiectiones id_II_II_q27_a5 = 3 ∧
    M.numResponsiones id_II_II_q27_a5 = 0 ∧
    M.numResponsiones id_II_II_q27_a5 < M.numObiectiones id_II_II_q27_a5 ∧
    M.directeResponsus id_II_II_q27_a5 1 ∧
    M.directeResponsus id_II_II_q27_a5 2 ∧
    M.directeResponsus id_II_II_q27_a5 3 := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, hq27_a5, _⟩
  rcases hq27_a5 with ⟨hNB, hObj, _, hRes, hD1, hD2, hD3⟩
  refine ⟨hNB, hObj, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q27.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q27.a7 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_3, RES_1->OBJ_1 distinguishedSecundumQuid, and RES_2->OBJ_2 refutedPremise."
-/
theorem disputatio_II_II_q27_a7_non_bijective
    (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q27_a7 ∧
    M.numObiectiones id_II_II_q27_a7 = 3 ∧
    M.numResponsiones id_II_II_q27_a7 = 2 ∧
    M.numResponsiones id_II_II_q27_a7 < M.numObiectiones id_II_II_q27_a7 ∧
    M.directeResponsus id_II_II_q27_a7 3 ∧
    M.resolvit id_II_II_q27_a7 1 1 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q27_a7 2 2 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hq27_a7, _⟩
  rcases hq27_a7 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q29.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pax", "Caritas", "Virtus"]
@english_summary "Non-bijective Disputatio theorem for II-II.q29.a4 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_2, RES_1->OBJ_1, and crossed reply RES_2->OBJ_3."
-/
theorem disputatio_II_II_q29_a4_non_bijective
    (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q29_a4 ∧
    M.numObiectiones id_II_II_q29_a4 = 3 ∧
    M.numResponsiones id_II_II_q29_a4 = 2 ∧
    M.numResponsiones id_II_II_q29_a4 < M.numObiectiones id_II_II_q29_a4 ∧
    M.directeResponsus id_II_II_q29_a4 2 ∧
    M.resolvit id_II_II_q29_a4 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q29_a4 2 3 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, hDisp⟩
  rcases hDisp with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hq29_a4, _⟩
  rcases hq29_a4 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beneficentia", "Virtus", "Ratio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q31.a4 certifying 3 OBJ, 1 SC, 2 RES, DirectRespondeo on OBJ_3, RES_1->OBJ_1, and RES_2->OBJ_2."
-/
theorem disputatio_II_II_q31_a4_non_bijective
    (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q31_a4 ∧
    M.numObiectiones id_II_II_q31_a4 = 3 ∧
    M.numResponsiones id_II_II_q31_a4 = 2 ∧
    M.numResponsiones id_II_II_q31_a4 < M.numObiectiones id_II_II_q31_a4 ∧
    M.directeResponsus id_II_II_q31_a4 3 ∧
    M.resolvit id_II_II_q31_a4 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q31_a4 2 2 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, hDisp⟩
  rcases hDisp with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hq31_a4⟩
  rcases hq31_a4 with ⟨hNB, hObj, _, hRes, hDir, hR1, hR2⟩
  refine ⟨hNB, hObj, hRes, ?_, hDir, hR1, hR2⟩
  omega

/--
@provenance st_id="II-II.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Pax", "Beneficentia"]
@english_summary "Summary theorem certifying all 4 non-bijective Disputatio articles across II_II_Q27_Q31_DeCaritate (q27.a5, q27.a7, q29.a4, q31.a4)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q27_Q31_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q27_a5 ∧
    M.estArticulusNonBijectivus id_II_II_q27_a7 ∧
    M.estArticulusNonBijectivus id_II_II_q29_a4 ∧
    M.estArticulusNonBijectivus id_II_II_q31_a4 :=
  ⟨(disputatio_II_II_q27_a5_non_bijective M hB).1,
   (disputatio_II_II_q27_a7_non_bijective M hB).1,
   (disputatio_II_II_q29_a4_non_bijective M hB).1,
   (disputatio_II_II_q31_a4_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical Ω₀ witness state satisfying `RespondeoBody` without `PhysicalCosmology`. -/
def canonicalWitness : II_II_Q27_Q31_DeCaritateState where
  ip := defaultIP
  actusCaritatisPrior := .amareActivum
  genusActusCaritatis := .actusHumanus
  causaPropterDeum := .causaFinalisEtFormalis
  modusAttingendiDeumVoluntate := .immediatePerVoluntatem
  modusAttingendiDeumIntellectu := .mediatePerSpeciesIntellectus
  distAmareEtBenevolentia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualDiligereTotaliter := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_QuoadTotumPosseAmantis ∧ x = .amorDei
  }
  qualModusInAmandoDeum := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_ExParteDiligentis ∧ x = .amorDei
  }
  qualMeritumInimici := {
    simpliciter := fun x => x = .amorAmici
    secundumQuid := fun r x => r = ratio_PropterSuperationemArdoris ∧ x = .amorInimici
  }
  causalitasAmorisInimici := .perAccidens
  qualGaudiumCumTristitia := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_InViaExDefectu ∧ x = .gaudiumSpirituale
  }
  qualPlenitudoGaudii := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_ExParteSubiectiInPatria ∧ x = .gaudiumSpirituale
  }
  statusPatriae := .comprehensorBeatus
  statusViaePraesens := .inVia
  distPaxEtConcordia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualPaxOmnium := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_PaxApparensEtImperfecta ∧ x = .paxInternaEtExterna
  }
  qualMaximaVirtutum := {
    simpliciter := fun x => x = .amorDei
    secundumQuid := fun r x => r = ratio_QuoadNosInOperibus ∧ x = .misericordiaVirtus
  }
  qualBeneficentiaOmnibus := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_PraeparatioAnimi ∧ x = .beneficentiaActus
  }
  mediumBeneficentiae := .mediumRationis
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  amareMagisPropriumCaritatisQuamAmari := True
  amariMagisPropriumCaritatisQuamAmare := False
  virtusPerficiturPerPropriumActum := True
  amareCaritatisIdemQuodSolaBenevolentia := False
  amareAdditUnionemAffectuumEtHabitualem := True
  deusPropterSeipsumAmandus := True
  deusAmandusPropterAliudUtFinisUltimus := False
  mercesMaterialiterVelDispositiveMovet := True
  deusInHacVitaImmediateAmariPotest := True
  voluntasTenditImmediateInRemDei := True
  intellectusInViaCognoscitMediate := True
  deusAmariPotestTotaliterQuoadAequalitatem := False
  deusAmariPotestTotaliterQuoadObiectumEtPosse := True
  dilectioDeiHabetModumExParteObiecti := False
  dilectioDeiSineModoExParteObiecti := True
  dilectioDeiHabetModumExParteDiligentis := True
  diligereInimicumMeliusSimpliciter := False
  diligereAmicumMeliusSimpliciter := True
  diligereInimicumManifestatArdoremSecundumQuid := True
  diligereProximumMeliusQuamDeum := False
  diligereDeumMeliusEtMeritoriusQuamProximum := True
  dilectioDeiIncluditDilectionemProximi := True
  gaudiumEstEffectusCaritatis := True
  gaudiumExPraesentiaDeiAmati := True
  gaudiumCaritatisCompatiturTristitiamInVia := True
  gaudiumInPatriaCompatiturTristitiam := False
  gaudiumPlenumExParteObiectiPossibile := False
  gaudiumPlenumExParteSubiectiInPatria := True
  gaudiumEstVirtusDistincta := False
  gaudiumEstActusProcedensACaritate := True
  paxEstIdemAdaequateQuodConcordia := False
  paxIncluditConcordiamEtQuietemAppetitus := True
  omniaAppetuntPacem := True
  maliAppetuntVeramPacemSimpliciter := False
  paxEstPropriusEffectusCaritatis := True
  iustitiaDisponitAdPacemPerAccidens := True
  paxEstVirtusSpecialis := False
  paxEstEffectusEtActusCaritatis := True
  malumPoenaeInvoluntariumCausaMisericordiae := True
  malumSolumBonumCausaMisericordiae := False
  unioAffectivaEtRealisRatioMiserendi := True
  deusMisertusEstCumPassioneTristitiae := False
  misericordiaRegulataRationeEstVirtus := True
  misericordiaEstPassioSineElectione := False
  misericordiaMaximaSimpliciterQuoadDeum := False
  caritasMaximaSimpliciterSecundumSe := True
  misericordiaMaximaQuoadNosInOperibus := True
  beneficentiaEstActusCaritatis := True
  beneficentiaEstExSolaIustitiaDebiti := False
  omnibusBenefaciendumSecundumPraeparationem := True
  singulisInActuBenefaciendumSimpliciter := False
  magisConiunctisMagisBenefaciendumCeterisParibus := True
  gratiaEtVirtusImitanturOrdinemNaturae := True
  beneficentiaEstVirtusSpecialis := False
  beneficentiaNonHabetNovamRationemObiecti := True
  numObiectiones := fun aid =>
    if aid = id_II_II_q29_a2 ∨ aid = id_II_II_q30_a3 ∨ aid = id_II_II_q31_a3 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q29_a2 ∨ aid = id_II_II_q30_a3 ∨ aid = id_II_II_q31_a3 then 4
    else if aid = id_II_II_q27_a7 ∨ aid = id_II_II_q29_a4 ∨ aid = id_II_II_q31_a4 then 2
    else if aid = id_II_II_q27_a5 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q27_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q28_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q29_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q29_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q29_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q29_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise)))
  resolvitSedContra := fun _ _ _ _ => False
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q27_a5 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q27_a7 ∧ obj = 3) ∨
    (aid = id_II_II_q29_a4 ∧ obj = 2) ∨
    (aid = id_II_II_q31_a4 ∧ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q27_a5 ∨ aid = id_II_II_q27_a7 ∨
    aid = id_II_II_q29_a4 ∨ aid = id_II_II_q31_a4

/--
@provenance st_id="II-II.q27.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium", "Pax", "Misericordia", "Beneficentia"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q27_Q31_DeCaritateState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0271_holds, defaultIP_0272_holds, defaultIP_0273_holds,
           defaultIP_0274_holds, defaultIP_0275_holds⟩, ?_⟩
  simp [body_q27, body_q28, body_q29, body_q30, body_q31, body_disputatio,
        canonicalWitness,
        disputatio_q27_a1, disputatio_q27_a2, disputatio_q27_a3, disputatio_q27_a4,
        disputatio_q27_a5, disputatio_q27_a6, disputatio_q27_a7, disputatio_q27_a8,
        disputatio_q28_a1, disputatio_q28_a2, disputatio_q28_a3, disputatio_q28_a4,
        disputatio_q29_a1, disputatio_q29_a2, disputatio_q29_a3, disputatio_q29_a4,
        disputatio_q30_a1, disputatio_q30_a2, disputatio_q30_a3, disputatio_q30_a4,
        disputatio_q31_a1, disputatio_q31_a2, disputatio_q31_a3, disputatio_q31_a4,
        id_II_II_q27_a1, id_II_II_q27_a2, id_II_II_q27_a3, id_II_II_q27_a4,
        id_II_II_q27_a5, id_II_II_q27_a6, id_II_II_q27_a7, id_II_II_q27_a8,
        id_II_II_q28_a1, id_II_II_q28_a2, id_II_II_q28_a3, id_II_II_q28_a4,
        id_II_II_q29_a1, id_II_II_q29_a2, id_II_II_q29_a3, id_II_II_q29_a4,
        id_II_II_q30_a1, id_II_II_q30_a2, id_II_II_q30_a3, id_II_II_q30_a4,
        id_II_II_q31_a1, id_II_II_q31_a2, id_II_II_q31_a3, id_II_II_q31_a4,
        ratio_QuoadTotumPosseAmantis, ratio_ExParteDiligentis,
        ratio_PropterSuperationemArdoris, ratio_InViaExDefectu,
        ratio_ExParteSubiectiInPatria, ratio_PaxApparensEtImperfecta,
        ratio_QuoadNosInOperibus, ratio_PraeparatioAnimi]

/--
@provenance st_id="II-II.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium", "Pax", "Beneficentia", "Virtus"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (claiming amari exceeds amare, joy or peace is a distinct virtue, or beneficence is a special virtue) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q27_Q31_DeCaritateState, M.amariMagisPropriumCaritatisQuamAmare ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q27_Q31_DeCaritateState, M.gaudiumEstVirtusDistincta ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q27_Q31_DeCaritateState, M.paxEstVirtusSpecialis ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q27_Q31_DeCaritateState, M.beneficentiaEstVirtusSpecialis ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with amariMagisPropriumCaritatisQuamAmare := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with gaudiumEstVirtusDistincta := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with paxEstVirtusSpecialis := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with beneficentiaEstVirtusSpecialis := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q27_a1 _ hB).2.2.1 trivial
  · intro hB
    exact (thm_II_II_q28_a4 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q29_a4 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q31_a4 _ hB).2.1 trivial

/--
@provenance st_id="II-II.q28.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium", "Natura"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0271) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q27_Q31_DeCaritateState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate.ip_phys_0271_analogiae_elementares_caritatis
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0271_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q27_Q31_DeCaritate
