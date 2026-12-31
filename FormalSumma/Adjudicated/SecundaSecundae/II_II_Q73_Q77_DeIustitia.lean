import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q73_Q77_DeIustitia

/-!
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Intentio", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Vitium", "Ratio"]
@english_summary "Adjudicated formalization for ST II-II qq. 73-77 (De detractione, susurratione, derisione, maledictione, et fraudulentia in emptionibus et venditionibus, 16 articles), integrating explicit ImplicitPremises (IP-0731..IP-0735) without PhysicalCosmology leakage and explicitly representing the 3 non-bijective Disputatio articles (II-II.q76.a1, II-II.q76.a2, II-II.q76.a3)."
-/
namespace FormalSumma.Adjudicated.II_II_Q73_Q77_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q73_Q77_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Hierarchy of human goods harmed by sins against one's neighbor (`II-II.q73.a3`). -/
inductive OrdoBonorumHominis where
  | bonumAnimae
  | bonumCorporis
  | famaExterna
  | resPecuniariaExterna
  deriving DecidableEq, Repr

/-- Species of injurious verbal sins distinguished by speaker `Intentio` (`II-II.q73` – `q75`). -/
inductive SpeciesPeccatiVerbi where
  | convicium
  | detractio
  | susurratio
  | derisio
  | maledictio
  deriving DecidableEq, Repr

/-- Threefold mode of speaking evil (`maledicere`) (`II-II.q76.a1`). -/
inductive ModusLocutionisMaledictionis where
  | enunciativeIndicative
  | imperativeCausaliter
  | optativeDesiderative
  deriving DecidableEq, Repr

/-- Twofold metaphysical division of evil (`II-II.q76.a4`, *ST I, q. 48, a. 5*). -/
inductive SpeciesMali where
  | malumCulpae
  | malumPoenae
  deriving DecidableEq, Repr

/-- Threefold defect in a thing sold (`II-II.q77.a2`). -/
inductive GenusDefectusRei where
  | defectusSubstantiaeSpeciei
  | defectusQuantitatisMensurae
  | defectusQualitatis
  deriving DecidableEq, Repr

/-- Twofold Aristotelian exchange (`II-II.q77.a4`, *Politics* I). -/
inductive SpeciesCommutationis where
  | commutatioNaturalisOeconomica
  | negotiatioLucrativa
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q73_a1 : ArticulusId := ⟨"II-II.q73.a1"⟩
def id_II_II_q73_a2 : ArticulusId := ⟨"II-II.q73.a2"⟩
def id_II_II_q73_a3 : ArticulusId := ⟨"II-II.q73.a3"⟩
def id_II_II_q73_a4 : ArticulusId := ⟨"II-II.q73.a4"⟩
def id_II_II_q74_a1 : ArticulusId := ⟨"II-II.q74.a1"⟩
def id_II_II_q74_a2 : ArticulusId := ⟨"II-II.q74.a2"⟩
def id_II_II_q75_a1 : ArticulusId := ⟨"II-II.q75.a1"⟩
def id_II_II_q75_a2 : ArticulusId := ⟨"II-II.q75.a2"⟩
def id_II_II_q76_a1 : ArticulusId := ⟨"II-II.q76.a1"⟩
def id_II_II_q76_a2 : ArticulusId := ⟨"II-II.q76.a2"⟩
def id_II_II_q76_a3 : ArticulusId := ⟨"II-II.q76.a3"⟩
def id_II_II_q76_a4 : ArticulusId := ⟨"II-II.q76.a4"⟩
def id_II_II_q77_a1 : ArticulusId := ⟨"II-II.q77.a1"⟩
def id_II_II_q77_a2 : ArticulusId := ⟨"II-II.q77.a2"⟩
def id_II_II_q77_a3 : ArticulusId := ⟨"II-II.q77.a3"⟩
def id_II_II_q77_a4 : ArticulusId := ⟨"II-II.q77.a4"⟩

def ratio_DetractioExIntentione   : Ratio := ⟨"detractio ex intentione denigrandi famam"⟩
def ratio_DetractioMateriaLevis   : Ratio := ⟨"detractio ex levitate vel materia parva"⟩
def ratio_MaledictioSubRationeMali : Ratio := ⟨"maledictio sub ratione mali"⟩
def ratio_MaledictioSubRationeBoni : Ratio := ⟨"maledictio sub ratione boni iustitiae"⟩
def ratio_MaledictioIrrationalis  : Ratio := ⟨"maledictio creaturae irrationalis in ordine ad hominem"⟩
def ratio_VenditioPlusDamnoEmergente : Ratio := ⟨"venditio plus pretio propter damnum proprium"⟩

/-- Distinct subject carrier for moral qualification of cursing (`II-II.q76.a1-a2`). -/
inductive SubiectumMaledictionis where
  | maledictioSubRationeMali
  | maledictioSubRationeBoni
  | maledictioCreaturaeIrrationalis
  deriving DecidableEq, Repr

/-! ### Canonical Domain State (`II_II_Q73_Q77_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Intentio", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 73-77 unifying explicit ImplicitPremises (IP-0731..IP-0735), Kernel interfaces, doctrinal propositions for all 16 articles, and the many-to-many Disputatio graph (with 3 non-bijective articles: q76.a1, q76.a2, q76.a3). Individual Prop fields can be flipped for mutant verification."
-/
structure II_II_Q73_Q77_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0731..IP-0735; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q73_Q77_DeIustitia

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  lexJustaeCommutationis     : Lex SpeciesCommutationis
  qualDetractioMortale      : QualifiedPred Ratio CausalitasModus
  qualMaledictioIllicita    : QualifiedPred SubiectumMaledictionis Ratio
  qualVenditioPlusLicita    : QualifiedPred Ratio CausalitasModus
  distSusurratioEtDetractio : DistinctioReEtRatione SpeciesPeccatiVerbi
  distCommutatioEtNegotiatio : DistinctioReEtRatione SpeciesCommutationis

  -- Quaestio 73: De detractione (aa. 1-4)
  definitioDetractionisConveniens          : Prop
  detractioDenigratFamamOccultisVerbis     : Prop
  detractioDiffertAConvicioOccultoModo     : Prop
  detractioEstPeccatumMortaleExGenere      : Prop
  detractioVenialisExLevitateVelMateriaParva : Prop
  omnisDetractioSemperEstMortalis          : Prop
  famaEstPraecipuumBonorumExternorum       : Prop
  bonumAnimaeEtCorporisPraecelluntFamam    : Prop
  detractioGravissimaOmniumInProximum      : Prop
  detractioGraviorFurto                    : Prop
  audiensDetractionemConsentiensPeccat     : Prop
  audiensResistereNonValensAbsqueScandaloPeccat : Prop
  genusActusConsentientis                  : GenusActus

  -- Quaestio 74: De susurratione (aa. 1-2)
  susurratioEtDetractioConveniuntInMateria : Prop
  susurratioIntenditDissolvereAmicitiam    : Prop
  detractioIntenditDenigrareFamam          : Prop
  susurratioEstPeccatumDistinctumADetractione : Prop
  amicitiaPraecellitHonoremEtFamam         : Prop
  susurratioPerSeGraviorDetractione        : Prop
  detractioPerSeGraviorSusurratione        : Prop

  -- Quaestio 75: De derisione (aa. 1-2)
  derisioIntenditErubescentiamExDefectu    : Prop
  derisioEstPeccatumSpecialeDistinctum     : Prop
  derisioInRebusGravibusVelCumContemptuMortale : Prop
  derisioLevisSineContemptuVeniale         : Prop
  omnisDerisioSemperEstMortalis            : Prop
  derisioCumContemptuGraviorConvicio       : Prop

  -- Quaestio 76: De maledictione (aa. 1-4)
  maledicereProprieImperativeVelOptative   : Prop
  maledicereHominiSubRationeMaliIllicitum  : Prop
  maledicereHominiSubRationeBoniIustitiaeLicitum : Prop
  creaturaIrrationalisSubiectaBenedictioniPerSe : Prop
  maledicereIrrationaliUtCreaturaeDeiBlasphemia : Prop
  maledicereIrrationaliInOrdineAdHominemLicitum : Prop
  maledictioExGenereEstPeccatumMortale     : Prop
  maledictioOpponiturCaritati              : Prop
  maledictioLevisExSubitaPassioneVenialis  : Prop
  malumCulpaeGraviorMaloPoenae             : Prop
  detractioSemperGraviorOmniMaledictione   : Prop
  maledictioCulpaeVelCumAuctoritateGravior : Prop
  detractioEffectivoDamnoGraviorNudaOptatione : Prop

  -- Quaestio 77: De fraudulentia in emptionibus et venditionibus (aa. 1-4)
  mediumCommutationis                      : MediumVirtutis
  frausInVenditioneOmninoPeccatum          : Prop
  venditioPlusValoreSecundumSeIniusta      : Prop
  venditioPlusLicitaPerAccidensPropterDamnumProprium : Prop
  venditioPlusLicitaPropterSolamUtilitatemEmentis : Prop
  defectusInSubstantiaMensuraQualitateIllicitum : Prop
  venditorSciensDefectumSineSubtractionePeccat : Prop
  obligatioRestitutionisExDefectuEtFraude  : Prop
  vitiumOccultumNocivumTeneturVenditorDicere : Prop
  vitiumManifestumCumMinutoPretioNonTeneturDicere : Prop
  negotiatioSecundumSeTenditAdLucrum       : Prop
  lucrumMercatorisIntrinseceMalum          : Prop
  negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium : Prop
  augmentumPretiiExLaboreImproveVelPericuloLicitum : Prop

  -- Many-to-many Disputatio resolution topology (3 non-bijective articles: q76.a1, q76.a2, q76.a3)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (13 Bijective, 3 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q73.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q73_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q73_a1 ∧
  M.numObiectiones id_II_II_q73_a1 = 3 ∧
  M.numSedContra id_II_II_q73_a1 = 1 ∧
  M.numResponsiones id_II_II_q73_a1 = 3 ∧
  M.resolvit id_II_II_q73_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q73_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q73_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q73.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q73_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q73_a2 ∧
  M.numObiectiones id_II_II_q73_a2 = 3 ∧
  M.numSedContra id_II_II_q73_a2 = 1 ∧
  M.numResponsiones id_II_II_q73_a2 = 3 ∧
  M.resolvit id_II_II_q73_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q73_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q73_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q73.a3` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q73_a3 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q73_a3 ∧
  M.numObiectiones id_II_II_q73_a3 = 4 ∧
  M.numSedContra id_II_II_q73_a3 = 1 ∧
  M.numResponsiones id_II_II_q73_a3 = 4 ∧
  M.resolvit id_II_II_q73_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q73_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q73_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q73_a3 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q73.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q73_a4 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q73_a4 ∧
  M.numObiectiones id_II_II_q73_a4 = 3 ∧
  M.numSedContra id_II_II_q73_a4 = 1 ∧
  M.numResponsiones id_II_II_q73_a4 = 3 ∧
  M.resolvit id_II_II_q73_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q73_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q73_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q74.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q74_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q74_a1 ∧
  M.numObiectiones id_II_II_q74_a1 = 3 ∧
  M.numSedContra id_II_II_q74_a1 = 1 ∧
  M.numResponsiones id_II_II_q74_a1 = 3 ∧
  M.resolvit id_II_II_q74_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q74_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q74_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q74.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q74_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q74_a2 ∧
  M.numObiectiones id_II_II_q74_a2 = 3 ∧
  M.numSedContra id_II_II_q74_a2 = 1 ∧
  M.numResponsiones id_II_II_q74_a2 = 3 ∧
  M.resolvit id_II_II_q74_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q74_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q74_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q75.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q75_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q75_a1 ∧
  M.numObiectiones id_II_II_q75_a1 = 3 ∧
  M.numSedContra id_II_II_q75_a1 = 1 ∧
  M.numResponsiones id_II_II_q75_a1 = 3 ∧
  M.resolvit id_II_II_q75_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q75_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q75_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q75.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q75_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q75_a2 ∧
  M.numObiectiones id_II_II_q75_a2 = 3 ∧
  M.numSedContra id_II_II_q75_a2 = 1 ∧
  M.numResponsiones id_II_II_q75_a2 = 3 ∧
  M.resolvit id_II_II_q75_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q75_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q75_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q76.a1` (5 OBJ, 1 SC, 4 RES; `DirectResp:OBJ_2`). -/
def disputatio_q76_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q76_a1 ∧
  M.numObiectiones id_II_II_q76_a1 = 5 ∧
  M.numSedContra id_II_II_q76_a1 = 1 ∧
  M.numResponsiones id_II_II_q76_a1 = 4 ∧
  M.directeResponsus id_II_II_q76_a1 2 ∧
  M.resolvit id_II_II_q76_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q76_a1 2 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q76_a1 3 4 .refutedPremise ∧
  M.resolvit id_II_II_q76_a1 4 5 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q76.a2` (3 OBJ, 1 SC, 0 RES; `DirectResp:OBJ_1,OBJ_2,OBJ_3`). -/
def disputatio_q76_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q76_a2 ∧
  M.numObiectiones id_II_II_q76_a2 = 3 ∧
  M.numSedContra id_II_II_q76_a2 = 1 ∧
  M.numResponsiones id_II_II_q76_a2 = 0 ∧
  M.directeResponsus id_II_II_q76_a2 1 ∧
  M.directeResponsus id_II_II_q76_a2 2 ∧
  M.directeResponsus id_II_II_q76_a2 3

/-- Non-bijective Disputatio predicate for `II-II.q76.a3` (3 OBJ, 1 SC, 0 RES; `DirectResp:OBJ_1,OBJ_2,OBJ_3`). -/
def disputatio_q76_a3 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q76_a3 ∧
  M.numObiectiones id_II_II_q76_a3 = 3 ∧
  M.numSedContra id_II_II_q76_a3 = 1 ∧
  M.numResponsiones id_II_II_q76_a3 = 0 ∧
  M.directeResponsus id_II_II_q76_a3 1 ∧
  M.directeResponsus id_II_II_q76_a3 2 ∧
  M.directeResponsus id_II_II_q76_a3 3

/-- Disputatio predicate for `II-II.q76.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q76_a4 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q76_a4 ∧
  M.numObiectiones id_II_II_q76_a4 = 3 ∧
  M.numSedContra id_II_II_q76_a4 = 1 ∧
  M.numResponsiones id_II_II_q76_a4 = 3 ∧
  M.resolvit id_II_II_q76_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q76_a4 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q76_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q77.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q77_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q77_a1 ∧
  M.numObiectiones id_II_II_q77_a1 = 3 ∧
  M.numSedContra id_II_II_q77_a1 = 1 ∧
  M.numResponsiones id_II_II_q77_a1 = 3 ∧
  M.resolvit id_II_II_q77_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q77_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q77_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q77.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q77_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q77_a2 ∧
  M.numObiectiones id_II_II_q77_a2 = 3 ∧
  M.numSedContra id_II_II_q77_a2 = 1 ∧
  M.numResponsiones id_II_II_q77_a2 = 3 ∧
  M.resolvit id_II_II_q77_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q77_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q77_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q77.a3` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q77_a3 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q77_a3 ∧
  M.numObiectiones id_II_II_q77_a3 = 4 ∧
  M.numSedContra id_II_II_q77_a3 = 1 ∧
  M.numResponsiones id_II_II_q77_a3 = 4 ∧
  M.resolvit id_II_II_q77_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q77_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q77_a3 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q77_a3 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q77.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q77_a4 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q77_a4 ∧
  M.numObiectiones id_II_II_q77_a4 = 3 ∧
  M.numSedContra id_II_II_q77_a4 = 1 ∧
  M.numResponsiones id_II_II_q77_a4 = 3 ∧
  M.resolvit id_II_II_q77_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q77_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q77_a4 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-0731..IP-0735`). -/
def implicitPremisesBundle (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.ip.ip_0731_hierarchia_bonorum_et_primatus_famae ∧
  M.ip.ip_0732_intentio_verborum_et_ontologia_amicitiae ∧
  M.ip.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae ∧
  M.ip.ip_0734_aequalitas_commutativa_et_occasio_damni ∧
  M.ip.ip_0735_dichotomia_commutationis_et_ordinatio_lucri

/-- `II-II.q73.a1` clause: *detractio* is fittingly defined as blackening another's good name by secret words. -/
def clause_q73_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.ordoModalis.conveniens M.definitioDetractionisConveniens ∧
  M.definitioDetractionisConveniens ∧
  M.detractioDenigratFamamOccultisVerbis ∧
  M.detractioDiffertAConvicioOccultoModo ∧
  disputatio_q73_a1 M

/-- `II-II.q73.a2` clause: *detractio* is `PeccatumMortale` *per se* (*ex genere*), `PeccatumVeniale` *per accidens*. -/
def clause_q73_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.detractioEstPeccatumMortaleExGenere ∧
  M.detractioVenialisExLevitateVelMateriaParva ∧
  ¬ M.omnisDetractioSemperEstMortalis ∧
  M.qualDetractioMortale.simpliciter ratio_DetractioExIntentione ∧
  ¬ M.qualDetractioMortale.simpliciter ratio_DetractioMateriaLevis ∧
  M.qualDetractioMortale.secundumQuid .perAccidens ratio_DetractioMateriaLevis ∧
  disputatio_q73_a2 M

/-- `II-II.q73.a3` clause: *detractio* is graver than theft, though less grave than sins against soul or body. -/
def clause_q73_a3 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.famaEstPraecipuumBonorumExternorum ∧
  M.bonumAnimaeEtCorporisPraecelluntFamam ∧
  ¬ M.detractioGravissimaOmniumInProximum ∧
  M.detractioGraviorFurto ∧
  disputatio_q73_a3 M

/-- `II-II.q73.a4` clause: the consenting or culpably negligent listener sins, whereas one unable to resist without scandal does not. -/
def clause_q73_a4 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.audiensDetractionemConsentiensPeccat ∧
  ¬ M.audiensResistereNonValensAbsqueScandaloPeccat ∧
  M.genusActusConsentientis = .actusHumanus ∧
  disputatio_q73_a4 M

/-- `II-II.q74.a1` clause: *susurratio* and *detractio* agree in matter (*idemRe*) yet differ in species (*differensRatione*) by *intentio*. -/
def clause_q74_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.susurratioEtDetractioConveniuntInMateria ∧
  M.susurratioIntenditDissolvereAmicitiam ∧
  M.detractioIntenditDenigrareFamam ∧
  M.susurratioEstPeccatumDistinctumADetractione ∧
  M.distSusurratioEtDetractio.idemRe .susurratio .detractio ∧
  M.distSusurratioEtDetractio.differensRatione .susurratio .detractio ∧
  disputatio_q74_a1 M

/-- `II-II.q74.a2` clause: *susurratio* is *per se* graver than *detractio* because friendship surpasses honor and *fama*. -/
def clause_q74_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.amicitiaPraecellitHonoremEtFamam ∧
  M.susurratioPerSeGraviorDetractione ∧
  ¬ M.detractioPerSeGraviorSusurratione ∧
  disputatio_q74_a2 M

/-- `II-II.q75.a1` clause: *derisio* is a special sin distinct by its intention of shaming another's defect. -/
def clause_q75_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.derisioIntenditErubescentiamExDefectu ∧
  M.derisioEstPeccatumSpecialeDistinctum ∧
  disputatio_q75_a1 M

/-- `II-II.q75.a2` clause: *derisio* is `PeccatumMortale` when mocking great evil with contempt, `PeccatumVeniale` in light jest without contempt. -/
def clause_q75_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.derisioInRebusGravibusVelCumContemptuMortale ∧
  M.derisioLevisSineContemptuVeniale ∧
  ¬ M.omnisDerisioSemperEstMortalis ∧
  M.derisioCumContemptuGraviorConvicio ∧
  disputatio_q75_a2 M

/-- `II-II.q76.a1` clause: cursing *sub ratione mali* is unlawful *simpliciter*, yet lawful *secundum quid* *sub ratione boni* (justice). -/
def clause_q76_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.maledicereProprieImperativeVelOptative ∧
  M.maledicereHominiSubRationeMaliIllicitum ∧
  M.maledicereHominiSubRationeBoniIustitiaeLicitum ∧
  M.qualMaledictioIllicita.simpliciter .maledictioSubRationeMali ∧
  ¬ M.qualMaledictioIllicita.simpliciter .maledictioSubRationeBoni ∧
  M.qualMaledictioIllicita.secundumQuid ratio_MaledictioSubRationeBoni .maledictioSubRationeBoni ∧
  disputatio_q76_a1 M

/-- `II-II.q76.a2` clause: irrational creatures cannot be cursed *per se*, only *secundum quid* in relation to man or by signification. -/
def clause_q76_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.creaturaIrrationalisSubiectaBenedictioniPerSe ∧
  M.maledicereIrrationaliUtCreaturaeDeiBlasphemia ∧
  M.maledicereIrrationaliInOrdineAdHominemLicitum ∧
  ¬ M.qualMaledictioIllicita.simpliciter .maledictioCreaturaeIrrationalis ∧
  M.qualMaledictioIllicita.secundumQuid ratio_MaledictioSubRationeBoni .maledictioCreaturaeIrrationalis ∧
  disputatio_q76_a2 M

/-- `II-II.q76.a3` clause: cursing *per se* (*ex genere*) is `PeccatumMortale` against charity, venial only *per accidens*. -/
def clause_q76_a3 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.maledictioExGenereEstPeccatumMortale ∧
  M.maledictioOpponiturCaritati ∧
  M.maledictioLevisExSubitaPassioneVenialis ∧
  disputatio_q76_a3 M

/-- `II-II.q76.a4` clause: comparative gravity of *maledictio* vs *detractio* turns on *malum culpae* vs *malum poenae* and actual harm vs mere wish. -/
def clause_q76_a4 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.malumCulpaeGraviorMaloPoenae ∧
  ¬ M.detractioSemperGraviorOmniMaledictione ∧
  M.maledictioCulpaeVelCumAuctoritateGravior ∧
  M.detractioEffectivoDamnoGraviorNudaOptatione ∧
  disputatio_q76_a4 M

/-- `II-II.q77.a1` clause: selling above just price (`MediumRei`) is *secundum se* unlawful, permitted *per accidens* only for the seller's own loss. -/
def clause_q77_a1 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.mediumCommutationis = .mediumRei ∧
  M.frausInVenditioneOmninoPeccatum ∧
  M.venditioPlusValoreSecundumSeIniusta ∧
  M.venditioPlusLicitaPerAccidensPropterDamnumProprium ∧
  ¬ M.venditioPlusLicitaPropterSolamUtilitatemEmentis ∧
  ¬ M.qualVenditioPlusLicita.simpliciter ratio_VenditioPlusDamnoEmergente ∧
  M.qualVenditioPlusLicita.secundumQuid .perAccidens ratio_VenditioPlusDamnoEmergente ∧
  disputatio_q77_a1 M

/-- `II-II.q77.a2` clause: defects in substance, measure, or quality knowingly concealed render a sale fraudulent and obligate restitution. -/
def clause_q77_a2 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.defectusInSubstantiaMensuraQualitateIllicitum ∧
  M.venditorSciensDefectumSineSubtractionePeccat ∧
  M.obligatioRestitutionisExDefectuEtFraude ∧
  disputatio_q77_a2 M

/-- `II-II.q77.a3` clause: the seller must disclose hidden harmful defects (*vitium occultum*), though not manifest ones already reflected in price. -/
def clause_q77_a3 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.vitiumOccultumNocivumTeneturVenditorDicere ∧
  M.vitiumManifestumCumMinutoPretioNonTeneturDicere ∧
  disputatio_q77_a3 M

/-- `II-II.q77.a4` clause: trading (*negotiatio*) is lawful when profit is ordered to an honorable/necessary end or compensates labor, improvement, or risk. -/
def clause_q77_a4 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  estLexVera M.lexJustaeCommutationis ∧
  M.negotiatioSecundumSeTenditAdLucrum ∧
  ¬ M.lucrumMercatorisIntrinseceMalum ∧
  M.negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium ∧
  M.augmentumPretiiExLaboreImproveVelPericuloLicitum ∧
  M.distCommutatioEtNegotiatio.idemRe .commutatioNaturalisOeconomica .negotiatioLucrativa ∧
  M.distCommutatioEtNegotiatio.differensRatione .commutatioNaturalisOeconomica .negotiatioLucrativa ∧
  disputatio_q77_a4 M

/-- Question 73 sub-conjunction (`II-II.q73.a1` – `II-II.q73.a4`). -/
def RespondeoBodyQ73 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  clause_q73_a1 M ∧ clause_q73_a2 M ∧ clause_q73_a3 M ∧ clause_q73_a4 M

/-- Question 74 sub-conjunction (`II-II.q74.a1` – `II-II.q74.a2`). -/
def RespondeoBodyQ74 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  clause_q74_a1 M ∧ clause_q74_a2 M

/-- Question 75 sub-conjunction (`II-II.q75.a1` – `II-II.q75.a2`). -/
def RespondeoBodyQ75 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  clause_q75_a1 M ∧ clause_q75_a2 M

/-- Question 76 sub-conjunction (`II-II.q76.a1` – `II-II.q76.a4`, including 3 non-bijective articles). -/
def RespondeoBodyQ76 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  clause_q76_a1 M ∧ clause_q76_a2 M ∧ clause_q76_a3 M ∧ clause_q76_a4 M

/-- Question 77 sub-conjunction (`II-II.q77.a1` – `II-II.q77.a4`). -/
def RespondeoBodyQ77 (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  clause_q77_a1 M ∧ clause_q77_a2 M ∧ clause_q77_a3 M ∧ clause_q77_a4 M

/--
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Intentio", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive master conjunction encoding Aquinas's doctrinal theses across all 16 articles of ST II-II qq. 73-77 together with explicit ImplicitPremises (IP-0731..IP-0735) and complete Disputatio soundness (13 bijective + 3 non-bijective articles). Negating any conjunct yields a counterfeit-satisfiable mutant."
-/
def RespondeoBody (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  implicitPremisesBundle M ∧
  RespondeoBodyQ73 M ∧
  RespondeoBodyQ74 M ∧
  RespondeoBodyQ75 M ∧
  RespondeoBodyQ76 M ∧
  RespondeoBodyQ77 M

/-! ### Per-Article Adjudicated Theorems (All 16 Articles) -/

/--
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Ratio", "Intentio"]
@english_summary "Backbiting (detractio) is fittingly (conveniens) defined as the blackening of another's good name (fama) by secret words, distinguished from open reviling (convicium) by its hidden manner of injury (IP-0731)."
-/
theorem thm_II_II_q73_a1 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0731_hierarchia_bonorum_et_primatus_famae ∧
    M.ordoModalis.conveniens M.definitioDetractionisConveniens ∧
    M.definitioDetractionisConveniens ∧
    M.detractioDenigratFamamOccultisVerbis ∧
    M.detractioDiffertAConvicioOccultoModo ∧
    SpeciesPeccatiVerbi.detractio ≠ SpeciesPeccatiVerbi.convicium ∧
    disputatio_q73_a1 M := by
  rcases hB with ⟨⟨hIP731, _⟩, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hConvM, hConv, hDenig, hDiff, hDisp⟩
  refine ⟨hIP731, hConvM, hConv, hDenig, hDiff, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Backbiting (detractio) is a mortal sin by its kind (ex genere / per se) insofar as it intends to destroy a neighbor's good name (fama), though per accidens it may be venial through levity or slight matter (IP-0731)."
-/
theorem thm_II_II_q73_a2 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0731_hierarchia_bonorum_et_primatus_famae ∧
    M.detractioEstPeccatumMortaleExGenere ∧
    M.detractioVenialisExLevitateVelMateriaParva ∧
    ¬ M.omnisDetractioSemperEstMortalis ∧
    M.qualDetractioMortale.simpliciter ratio_DetractioExIntentione ∧
    ¬ M.qualDetractioMortale.simpliciter ratio_DetractioMateriaLevis ∧
    M.qualDetractioMortale.secundumQuid .perAccidens ratio_DetractioMateriaLevis ∧
    disputatio_q73_a2 M := by
  rcases hB with ⟨⟨hIP731, _⟩, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hMort, hVen, hNonOmnis, hSimp, hNonSimpL, hSecL, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualDetractioMortale ratio_DetractioMateriaLevis .perAccidens hNonSimpL hSecL
  exact ⟨hIP731, hMort, hVen, hNonOmnis, hSimp, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "SecundumSe", "PerSe", "Ratio"]
@english_summary "Backbiting (detractio) is not the gravest of all sins against one's neighbor, because spiritual goods of the soul and bodily goods surpass external fama; yet among sins against external goods, backbiting is graver than theft (IP-0731)."
-/
theorem thm_II_II_q73_a3 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0731_hierarchia_bonorum_et_primatus_famae ∧
    M.famaEstPraecipuumBonorumExternorum ∧
    M.bonumAnimaeEtCorporisPraecelluntFamam ∧
    ¬ M.detractioGravissimaOmniumInProximum ∧
    M.detractioGraviorFurto ∧
    OrdoBonorumHominis.famaExterna ≠ OrdoBonorumHominis.resPecuniariaExterna ∧
    disputatio_q73_a3 M := by
  rcases hB with ⟨⟨hIP731, _⟩, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hFama, hPraec, hNonGrav, hFurt, hDisp⟩
  refine ⟨hIP731, hFama, hPraec, hNonGrav, hFurt, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q73.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "PeccatumMortale", "Intentio"]
@english_summary "A listener who consents to or negligently fails to resist backbiting commits a sin (actusHumanus when consenting), whereas one who hears unwillingly and cannot resist without scandal does not sin (IP-0731)."
-/
theorem thm_II_II_q73_a4 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0731_hierarchia_bonorum_et_primatus_famae ∧
    M.audiensDetractionemConsentiensPeccat ∧
    ¬ M.audiensResistereNonValensAbsqueScandaloPeccat ∧
    M.genusActusConsentientis = .actusHumanus ∧
    M.genusActusConsentientis ≠ .actusHominis ∧
    disputatio_q73_a4 M := by
  rcases hB with ⟨⟨hIP731, _⟩, ⟨_, _, _, hA4⟩, _⟩
  rcases hA4 with ⟨hCons, hNonVal, hAct, hDisp⟩
  refine ⟨hIP731, hCons, hNonVal, hAct, ?_, hDisp⟩
  rw [hAct]
  exact (M.ip.bridge_ip_0731_fama_et_audiens hIP731).2

/--
@provenance st_id="II-II.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Tale-bearing (susurratio) and backbiting (detractio) agree in matter and secret mode (idemRe), yet constitute distinct sins (differensRatione) because tale-bearing intends to sever friendship whereas backbiting intends to blacken good name (IP-0732)."
-/
theorem thm_II_II_q74_a1 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0732_intentio_verborum_et_ontologia_amicitiae ∧
    M.susurratioEtDetractioConveniuntInMateria ∧
    M.susurratioIntenditDissolvereAmicitiam ∧
    M.detractioIntenditDenigrareFamam ∧
    M.susurratioEstPeccatumDistinctumADetractione ∧
    M.distSusurratioEtDetractio.idemRe .susurratio .detractio ∧
    M.distSusurratioEtDetractio.differensRatione .susurratio .detractio ∧
    SpeciesPeccatiVerbi.susurratio ≠ SpeciesPeccatiVerbi.detractio ∧
    disputatio_q74_a1 M := by
  rcases hB with ⟨⟨_, hIP732, _⟩, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hMat, hSus, hDet, hDist, hIdem, hDiff, hDisp⟩
  refine ⟨hIP732, hMat, hSus, hDet, hDist, hIdem, hDiff, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q74.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "Intentio", "Ratio"]
@english_summary "Tale-bearing (susurratio) is per se a graver sin than backbiting (detractio), because a friend is a greater good than honor and good name (fama) (IP-0732)."
-/
theorem thm_II_II_q74_a2 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0732_intentio_verborum_et_ontologia_amicitiae ∧
    M.amicitiaPraecellitHonoremEtFamam ∧
    M.susurratioPerSeGraviorDetractione ∧
    ¬ M.detractioPerSeGraviorSusurratione ∧
    disputatio_q74_a2 M := by
  rcases hB with ⟨⟨_, hIP732, _⟩, _, ⟨_, hA2⟩, _⟩
  rcases hA2 with ⟨hAmic, hSusG, hNonDetG, hDisp⟩
  exact ⟨hIP732, hAmic, hSusG, hNonDetG, hDisp⟩

/--
@provenance st_id="II-II.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Vitium", "Ratio"]
@english_summary "Derision (derisio) is a special sin distinct from reviling, backbiting, and tale-bearing because it specifically intends to put another to shame (erubescentia) by mocking a defect (IP-0732)."
-/
theorem thm_II_II_q75_a1 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0732_intentio_verborum_et_ontologia_amicitiae ∧
    M.derisioIntenditErubescentiamExDefectu ∧
    M.derisioEstPeccatumSpecialeDistinctum ∧
    SpeciesPeccatiVerbi.derisio ≠ SpeciesPeccatiVerbi.detractio ∧
    SpeciesPeccatiVerbi.derisio ≠ SpeciesPeccatiVerbi.susurratio ∧
    disputatio_q75_a1 M := by
  rcases hB with ⟨⟨_, hIP732, _⟩, _, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hErub, hSpec, hDisp⟩
  refine ⟨hIP732, hErub, hSpec, ?_, ?_, hDisp⟩ <;> decide

/--
@provenance st_id="II-II.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "SecundumQuid", "Ratio"]
@english_summary "Derision is a mortal sin when directed in contempt against grave evils, sacred things, or God—being then graver than open reviling—whereas light jesting without contempt is venial (IP-0732)."
-/
theorem thm_II_II_q75_a2 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0732_intentio_verborum_et_ontologia_amicitiae ∧
    M.derisioInRebusGravibusVelCumContemptuMortale ∧
    M.derisioLevisSineContemptuVeniale ∧
    ¬ M.omnisDerisioSemperEstMortalis ∧
    M.derisioCumContemptuGraviorConvicio ∧
    disputatio_q75_a2 M := by
  rcases hB with ⟨⟨_, hIP732, _⟩, _, _, ⟨_, hA2⟩, _⟩
  rcases hA2 with ⟨hMort, hVen, hNonOmnis, hGrav, hDisp⟩
  exact ⟨hIP732, hMort, hVen, hNonOmnis, hGrav, hDisp⟩

/--
@provenance st_id="II-II.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Iustitia", "Ratio"]
@english_summary "Cursing (maledicere, commanding or wishing evil) is unlawful simpliciter when directed under the aspect of evil (sub ratione mali), yet lawful secundum quid under the aspect of justice or medicinal good (sub ratione boni) — with non-bijective Disputatio (5 OBJ, 1 SC, 4 RES, DirectResp OBJ_2) (IP-0733)."
-/
theorem thm_II_II_q76_a1 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae ∧
    M.maledicereProprieImperativeVelOptative ∧
    M.maledicereHominiSubRationeMaliIllicitum ∧
    M.maledicereHominiSubRationeBoniIustitiaeLicitum ∧
    M.qualMaledictioIllicita.simpliciter .maledictioSubRationeMali ∧
    ¬ M.qualMaledictioIllicita.simpliciter .maledictioSubRationeBoni ∧
    M.qualMaledictioIllicita.secundumQuid ratio_MaledictioSubRationeBoni .maledictioSubRationeBoni ∧
    disputatio_q76_a1 M := by
  rcases hB with ⟨⟨_, _, hIP733, _⟩, _, _, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hProp, hMali, hBoni, hSimpM, hNonSimpB, hSecB, hDisp⟩
  have hDist := (M.ip.bridge_ip_0733_maledictio_et_ratio_boni hIP733).2
    M.qualMaledictioIllicita .maledictioSubRationeBoni ratio_MaledictioSubRationeBoni
    hNonSimpB hSecB
  exact ⟨hIP733, hProp, hMali, hBoni, hSimpM, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "SecundumQuid", "Simpliciter", "Ratio"]
@english_summary "Irrational creatures are not proper subjects of blessing or cursing per se; cursing them as God's creatures is blasphemy, while cursing them secundum quid in relation to human discipline or signification is lawful — with non-bijective Disputatio (3 OBJ, 1 SC, 0 RES, DirectResp OBJ_1..3) (IP-0733)."
-/
theorem thm_II_II_q76_a2 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae ∧
    ¬ M.creaturaIrrationalisSubiectaBenedictioniPerSe ∧
    M.maledicereIrrationaliUtCreaturaeDeiBlasphemia ∧
    M.maledicereIrrationaliInOrdineAdHominemLicitum ∧
    ¬ M.qualMaledictioIllicita.simpliciter .maledictioCreaturaeIrrationalis ∧
    M.qualMaledictioIllicita.secundumQuid ratio_MaledictioSubRationeBoni .maledictioCreaturaeIrrationalis ∧
    disputatio_q76_a2 M := by
  rcases hB with ⟨⟨_, _, hIP733, _⟩, _, _, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hNonPerSe, hBlasp, hOrd, hNonSimpI, hSecI, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualMaledictioIllicita .maledictioCreaturaeIrrationalis ratio_MaledictioSubRationeBoni
    hNonSimpI hSecI
  exact ⟨hIP733, hNonPerSe, hBlasp, hOrd, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens"]
@english_summary "Cursing properly so called (uttering evil against another) is per se (ex genere) a mortal sin directly opposed to charity, becoming venial per accidens only through slightness of evil or sudden unreflective passion — with non-bijective Disputatio (3 OBJ, 1 SC, 0 RES, DirectResp OBJ_1..3) (IP-0733)."
-/
theorem thm_II_II_q76_a3 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae ∧
    M.maledictioExGenereEstPeccatumMortale ∧
    M.maledictioOpponiturCaritati ∧
    M.maledictioLevisExSubitaPassioneVenialis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q76_a3 M := by
  rcases hB with ⟨⟨_, _, hIP733, _⟩, _, _, _, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hMort, hCar, hVen, hDisp⟩
  exact ⟨hIP733, hMort, hCar, hVen, (M.ip.bridge_ip_0733_maledictio_et_ratio_boni hIP733).1, hDisp⟩

/--
@provenance st_id="II-II.q76.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SecundumSe", "SecundumQuid", "Ratio"]
@english_summary "Comparing cursing and backbiting turns on the priority of malum culpae over malum poenae and actual injury over mere desire: backbiting is not unconditionally graver than every curse, since cursing moral fault or cursing with authority is graver, whereas backbiting's effective harm exceeds bare optative cursing (IP-0733)."
-/
theorem thm_II_II_q76_a4 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae ∧
    M.malumCulpaeGraviorMaloPoenae ∧
    ¬ M.detractioSemperGraviorOmniMaledictione ∧
    M.maledictioCulpaeVelCumAuctoritateGravior ∧
    M.detractioEffectivoDamnoGraviorNudaOptatione ∧
    SpeciesMali.malumCulpae ≠ SpeciesMali.malumPoenae ∧
    disputatio_q76_a4 M := by
  rcases hB with ⟨⟨_, _, hIP733, _⟩, _, _, _, ⟨_, _, _, hA4⟩, _⟩
  rcases hA4 with ⟨hCulpa, hNonSemper, hMalG, hDetG, hDisp⟩
  refine ⟨hIP733, hCulpa, hNonSemper, hMalG, hDetG, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "SecundumSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Fraud in selling is altogether sinful, and selling above a thing's worth (mediumRei) is secundum se unjust; per accidens a seller may charge more only to compensate his own loss, never merely for the buyer's advantage (IP-0734)."
-/
theorem thm_II_II_q77_a1 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_aequalitas_commutativa_et_occasio_damni ∧
    M.mediumCommutationis = .mediumRei ∧
    M.mediumCommutationis ≠ .mediumRationis ∧
    M.frausInVenditioneOmninoPeccatum ∧
    M.venditioPlusValoreSecundumSeIniusta ∧
    M.venditioPlusLicitaPerAccidensPropterDamnumProprium ∧
    ¬ M.venditioPlusLicitaPropterSolamUtilitatemEmentis ∧
    ¬ M.qualVenditioPlusLicita.simpliciter ratio_VenditioPlusDamnoEmergente ∧
    M.qualVenditioPlusLicita.secundumQuid .perAccidens ratio_VenditioPlusDamnoEmergente ∧
    disputatio_q77_a1 M := by
  rcases hB with ⟨⟨_, _, _, hIP734, _⟩, _, _, _, _, ⟨hA1, _⟩⟩
  rcases hA1 with ⟨hMed, hFraus, hIniust, hDamnum, hNonUtil, hNonSimp, hSec, hDisp⟩
  have hMedNeq := (M.ip.bridge_ip_0734_medium_rei_commutativum hIP734).1
  rw [← hMed] at hMedNeq
  exact ⟨hIP734, hMed, hMedNeq, hFraus, hIniust, hDamnum, hNonUtil, hNonSimp, hSec, hDisp⟩

/--
@provenance st_id="II-II.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Vitium"]
@english_summary "A defect in substance (species), measure (quantity), or quality knowingly sold without price reduction renders the sale fraudulent and unlawful, obligating the seller to restitution (IP-0734)."
-/
theorem thm_II_II_q77_a2 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_aequalitas_commutativa_et_occasio_damni ∧
    M.defectusInSubstantiaMensuraQualitateIllicitum ∧
    M.venditorSciensDefectumSineSubtractionePeccat ∧
    M.obligatioRestitutionisExDefectuEtFraude ∧
    GenusDefectusRei.defectusSubstantiaeSpeciei ≠ GenusDefectusRei.defectusQualitatis ∧
    disputatio_q77_a2 M := by
  rcases hB with ⟨⟨_, _, _, hIP734, _⟩, _, _, _, _, ⟨_, hA2, _⟩⟩
  rcases hA2 with ⟨hDef, hSciens, hRest, hDisp⟩
  refine ⟨hIP734, hDef, hSciens, hRest, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "SecundumQuid"]
@english_summary "Giving occasion of danger or loss is always unlawful: the seller must disclose hidden harmful defects (vitium occultum), though not manifest defects already reflected in a reduced price (IP-0734)."
-/
theorem thm_II_II_q77_a3 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_aequalitas_commutativa_et_occasio_damni ∧
    M.vitiumOccultumNocivumTeneturVenditorDicere ∧
    M.vitiumManifestumCumMinutoPretioNonTeneturDicere ∧
    disputatio_q77_a3 M := by
  rcases hB with ⟨⟨_, _, _, hIP734, _⟩, _, _, _, _, ⟨_, _, hA3, _⟩⟩
  rcases hA3 with ⟨hOcc, hMan, hDisp⟩
  exact ⟨hIP734, hOcc, hMan, hDisp⟩

/--
@provenance st_id="II-II.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "IdemRe", "DifferensRatione", "Lex"]
@english_summary "Profit-seeking trading (negotiatio), distinct in ratio from natural household exchange, is not intrinsically evil; when ordered to a necessary or honorable end or compensating labor, improvement, or risk, selling at a higher price is lawful (IP-0735)."
-/
theorem thm_II_II_q77_a4 (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0735_dichotomia_commutationis_et_ordinatio_lucri ∧
    estLexVera M.lexJustaeCommutationis ∧
    M.lexJustaeCommutationis.adBonumCommune ∧
    M.negotiatioSecundumSeTenditAdLucrum ∧
    ¬ M.lucrumMercatorisIntrinseceMalum ∧
    M.negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium ∧
    M.augmentumPretiiExLaboreImproveVelPericuloLicitum ∧
    M.distCommutatioEtNegotiatio.idemRe .commutatioNaturalisOeconomica .negotiatioLucrativa ∧
    M.distCommutatioEtNegotiatio.differensRatione .commutatioNaturalisOeconomica .negotiatioLucrativa ∧
    disputatio_q77_a4 M := by
  rcases hB with ⟨⟨_, _, _, hIP734, hIP735⟩, _, _, _, _, ⟨_, _, _, hA4⟩⟩
  rcases hA4 with ⟨hLex, hTend, hNonMal, hOrd, hAug, hIdem, hDiff, hDisp⟩
  have hCommune := (M.ip.bridge_ip_0734_medium_rei_commutativum hIP734).2 M.lexJustaeCommutationis hLex
  exact ⟨hIP735, hLex, hCommune, hTend, hNonMal, hOrd, hAug, hIdem, hDiff, hDisp⟩

/-! ### Explicit Non-Bijective Disputatio Theorems (`II-II.q76.a1`, `II-II.q76.a2`, `II-II.q76.a3`) -/

/--
@provenance st_id="II-II.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Iustitia"]
@english_summary "Explicit non-bijective Disputatio theorem for II-II.q76.a1 certifying 5 OBJ, 1 SC, 4 RES (numResponsiones < numObiectiones), DirectRespondeo on OBJ_2, and shifted mappings RES_2->OBJ_3, RES_3->OBJ_4, RES_4->OBJ_5."
-/
theorem disputatio_II_II_q76_a1_non_bijective
    (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q76_a1 ∧
    M.numObiectiones id_II_II_q76_a1 = 5 ∧
    M.numSedContra id_II_II_q76_a1 = 1 ∧
    M.numResponsiones id_II_II_q76_a1 = 4 ∧
    M.numResponsiones id_II_II_q76_a1 < M.numObiectiones id_II_II_q76_a1 ∧
    M.directeResponsus id_II_II_q76_a1 2 ∧
    M.resolvit id_II_II_q76_a1 1 1 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q76_a1 2 3 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q76_a1 3 4 .refutedPremise ∧
    M.resolvit id_II_II_q76_a1 4 5 .refutedPremise := by
  have hD := (thm_II_II_q76_a1 M hB).2.2.2.2.2.2.2
  rcases hD with ⟨hNB, hObj, hSC, hRes, hDir, hR1, hR2, hR3, hR4⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hDir, hR1, hR2, hR3, hR4⟩
  omega

/--
@provenance st_id="II-II.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SecundumQuid", "Ratio"]
@english_summary "Explicit non-bijective Disputatio theorem for II-II.q76.a2 certifying 3 OBJ, 1 SC, 0 RES (numResponsiones < numObiectiones), with all three objections (OBJ_1, OBJ_2, OBJ_3) answered directly in Respondeo."
-/
theorem disputatio_II_II_q76_a2_non_bijective
    (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q76_a2 ∧
    M.numObiectiones id_II_II_q76_a2 = 3 ∧
    M.numSedContra id_II_II_q76_a2 = 1 ∧
    M.numResponsiones id_II_II_q76_a2 = 0 ∧
    M.numResponsiones id_II_II_q76_a2 < M.numObiectiones id_II_II_q76_a2 ∧
    M.directeResponsus id_II_II_q76_a2 1 ∧
    M.directeResponsus id_II_II_q76_a2 2 ∧
    M.directeResponsus id_II_II_q76_a2 3 := by
  have hD := (thm_II_II_q76_a2 M hB).2.2.2.2.2.2
  rcases hD with ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale"]
@english_summary "Explicit non-bijective Disputatio theorem for II-II.q76.a3 certifying 3 OBJ, 1 SC, 0 RES (numResponsiones < numObiectiones), with all three objections (OBJ_1, OBJ_2, OBJ_3) answered directly in Respondeo."
-/
theorem disputatio_II_II_q76_a3_non_bijective
    (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q76_a3 ∧
    M.numObiectiones id_II_II_q76_a3 = 3 ∧
    M.numSedContra id_II_II_q76_a3 = 1 ∧
    M.numResponsiones id_II_II_q76_a3 = 0 ∧
    M.numResponsiones id_II_II_q76_a3 < M.numObiectiones id_II_II_q76_a3 ∧
    M.directeResponsus id_II_II_q76_a3 1 ∧
    M.directeResponsus id_II_II_q76_a3 2 ∧
    M.directeResponsus id_II_II_q76_a3 3 := by
  have hD := (thm_II_II_q76_a3 M hB).2.2.2.2.2
  rcases hD with ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/-! ### Constructive Consistency and Mutant-Refutation Checks -/

private def canonicalWitness : II_II_Q73_Q77_DeIustitiaState where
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
  lexJustaeCommutationis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .commutatioNaturalisOeconomica
  }
  qualDetractioMortale := {
    simpliciter := fun r => r = ratio_DetractioExIntentione
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_DetractioMateriaLevis
  }
  qualMaledictioIllicita := {
    simpliciter := fun s => s = .maledictioSubRationeMali
    secundumQuid := fun r x =>
      r = ratio_MaledictioSubRationeBoni ∧
      (x = .maledictioSubRationeBoni ∨ x = .maledictioCreaturaeIrrationalis)
  }
  qualVenditioPlusLicita := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_VenditioPlusDamnoEmergente
  }
  distSusurratioEtDetractio := {
    idemRe := fun a b =>
      (a = .susurratio ∧ b = .detractio) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  distCommutatioEtNegotiatio := {
    idemRe := fun a b =>
      (a = .commutatioNaturalisOeconomica ∧ b = .negotiatioLucrativa) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  definitioDetractionisConveniens := True
  detractioDenigratFamamOccultisVerbis := True
  detractioDiffertAConvicioOccultoModo := True
  detractioEstPeccatumMortaleExGenere := True
  detractioVenialisExLevitateVelMateriaParva := True
  omnisDetractioSemperEstMortalis := False
  famaEstPraecipuumBonorumExternorum := True
  bonumAnimaeEtCorporisPraecelluntFamam := True
  detractioGravissimaOmniumInProximum := False
  detractioGraviorFurto := True
  audiensDetractionemConsentiensPeccat := True
  audiensResistereNonValensAbsqueScandaloPeccat := False
  genusActusConsentientis := .actusHumanus
  susurratioEtDetractioConveniuntInMateria := True
  susurratioIntenditDissolvereAmicitiam := True
  detractioIntenditDenigrareFamam := True
  susurratioEstPeccatumDistinctumADetractione := True
  amicitiaPraecellitHonoremEtFamam := True
  susurratioPerSeGraviorDetractione := True
  detractioPerSeGraviorSusurratione := False
  derisioIntenditErubescentiamExDefectu := True
  derisioEstPeccatumSpecialeDistinctum := True
  derisioInRebusGravibusVelCumContemptuMortale := True
  derisioLevisSineContemptuVeniale := True
  omnisDerisioSemperEstMortalis := False
  derisioCumContemptuGraviorConvicio := True
  maledicereProprieImperativeVelOptative := True
  maledicereHominiSubRationeMaliIllicitum := True
  maledicereHominiSubRationeBoniIustitiaeLicitum := True
  creaturaIrrationalisSubiectaBenedictioniPerSe := False
  maledicereIrrationaliUtCreaturaeDeiBlasphemia := True
  maledicereIrrationaliInOrdineAdHominemLicitum := True
  maledictioExGenereEstPeccatumMortale := True
  maledictioOpponiturCaritati := True
  maledictioLevisExSubitaPassioneVenialis := True
  malumCulpaeGraviorMaloPoenae := True
  detractioSemperGraviorOmniMaledictione := False
  maledictioCulpaeVelCumAuctoritateGravior := True
  detractioEffectivoDamnoGraviorNudaOptatione := True
  mediumCommutationis := .mediumRei
  frausInVenditioneOmninoPeccatum := True
  venditioPlusValoreSecundumSeIniusta := True
  venditioPlusLicitaPerAccidensPropterDamnumProprium := True
  venditioPlusLicitaPropterSolamUtilitatemEmentis := False
  defectusInSubstantiaMensuraQualitateIllicitum := True
  venditorSciensDefectumSineSubtractionePeccat := True
  obligatioRestitutionisExDefectuEtFraude := True
  vitiumOccultumNocivumTeneturVenditorDicere := True
  vitiumManifestumCumMinutoPretioNonTeneturDicere := True
  negotiatioSecundumSeTenditAdLucrum := True
  lucrumMercatorisIntrinseceMalum := False
  negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium := True
  augmentumPretiiExLaboreImproveVelPericuloLicitum := True
  numObiectiones := fun aid =>
    if aid = id_II_II_q76_a1 then 5
    else if aid = id_II_II_q73_a3 ∨ aid = id_II_II_q77_a3 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q76_a1 then 4
    else if aid = id_II_II_q76_a2 ∨ aid = id_II_II_q76_a3 then 0
    else if aid = id_II_II_q73_a3 ∨ aid = id_II_II_q77_a3 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q73_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q73_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q73_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q73_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q74_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q74_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q75_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q75_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q76_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q76_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q76_a1 ∧ obj = 2) ∨
    (aid = id_II_II_q76_a2 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q76_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q76_a1 ∨ aid = id_II_II_q76_a2 ∨ aid = id_II_II_q76_a3

/--
@provenance st_id="II-II.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "PeccatumMortale", "SecundumQuid"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q73_Q77_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0731_holds, defaultIP_0732_holds, defaultIP_0733_holds,
           defaultIP_0734_holds, defaultIP_0735_holds⟩, ?_⟩
  simp [canonicalWitness, RespondeoBodyQ73, RespondeoBodyQ74, RespondeoBodyQ75,
        RespondeoBodyQ76, RespondeoBodyQ77,
        clause_q73_a1, clause_q73_a2, clause_q73_a3, clause_q73_a4,
        clause_q74_a1, clause_q74_a2,
        clause_q75_a1, clause_q75_a2,
        clause_q76_a1, clause_q76_a2, clause_q76_a3, clause_q76_a4,
        clause_q77_a1, clause_q77_a2, clause_q77_a3, clause_q77_a4,
        disputatio_q73_a1, disputatio_q73_a2, disputatio_q73_a3, disputatio_q73_a4,
        disputatio_q74_a1, disputatio_q74_a2,
        disputatio_q75_a1, disputatio_q75_a2,
        disputatio_q76_a1, disputatio_q76_a2, disputatio_q76_a3, disputatio_q76_a4,
        disputatio_q77_a1, disputatio_q77_a2, disputatio_q77_a3, disputatio_q77_a4,
        id_II_II_q73_a1, id_II_II_q73_a2, id_II_II_q73_a3, id_II_II_q73_a4,
        id_II_II_q74_a1, id_II_II_q74_a2,
        id_II_II_q75_a1, id_II_II_q75_a2,
        id_II_II_q76_a1, id_II_II_q76_a2, id_II_II_q76_a3, id_II_II_q76_a4,
        id_II_II_q77_a1, id_II_II_q77_a2, id_II_II_q77_a3, id_II_II_q77_a4,
        ratio_DetractioExIntentione, ratio_DetractioMateriaLevis,
        ratio_MaledictioSubRationeBoni,
        ratio_VenditioPlusDamnoEmergente,
        estLexVera]

/--
@provenance st_id="II-II.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "PeccatumMortale"]
@english_summary "Non-vacuity proof showing representative mutant states (collapsing detractio graver than susurratio, rational mean for commutative justice, or intrinsically evil trading) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q73_Q77_DeIustitiaState, M.detractioPerSeGraviorSusurratione ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q73_Q77_DeIustitiaState, M.mediumCommutationis = .mediumRationis ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q73_Q77_DeIustitiaState, M.lucrumMercatorisIntrinseceMalum ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with detractioPerSeGraviorSusurratione := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with mediumCommutationis := .mediumRationis }, rfl, ?_⟩,
          ⟨{ canonicalWitness with lucrumMercatorisIntrinseceMalum := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q74_a2 _ hB).2.2.2.1 trivial
  · intro hB
    have h := (thm_II_II_q77_a1 _ hB).2.1
    cases h
  · intro hB
    exact (thm_II_II_q77_a4 _ hB).2.2.2.2.1 trivial

end FormalSumma.Adjudicated.II_II_Q73_Q77_DeIustitia
