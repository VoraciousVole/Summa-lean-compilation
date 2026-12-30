import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q115_Q119_DeIustitia

/-!
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Vitium", "MediumRei", "MediumRationis", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "BonumCommune", "Beatitudo", "UltimusFinis", "Ratio"]
@english_summary "Adjudicated formalization for ST II-II qq. 115-119 (De adulatione, litigio, liberalitate, avaritia, et prodigalitate, 21 articles), integrating explicit ImplicitPremises (IP-1151..IP-1155) without PhysicalCosmology leakage and explicitly representing the non-bijective Disputatio article II-II.q118.a7."
-/
namespace FormalSumma.Adjudicated.II_II_Q115_Q119_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q115_Q119_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Opposite vices against affability (`amicitia` in social intercourse) (`II-II.q115` – `q116`). -/
inductive VitiumContraAffabilitatem where
  | adulatio
  | litigium
  | contentio
  deriving DecidableEq, Repr

/-- Matter and acts of liberality (`liberalitas`) (`II-II.q117.a2` – `a4`). -/
inductive MateriaEtActusLiberalitatis where
  | passioInterior
  | pecuniaExterior
  | datioEtSumptus
  | acquisitioEtCustodia
  deriving DecidableEq, Repr

/-- Twofold species of covetousness (`avaritia`) (`II-II.q118.a3` – `a4`). -/
inductive SpeciesAvaritiae where
  | avaritiaContraIustitiam
  | avaritiaContraLiberalitatem
  deriving DecidableEq, Repr

/-- Hierarchy of goods corrupted by sin (`II-II.q118.a5`, `q.117.a6`). -/
inductive OrdoBonorumCorruptorum where
  | bonumDivinum
  | bonumCommuneEtPersonae
  | bonumCorporis
  | bonumExternumUtile
  deriving DecidableEq, Repr

/-- The Seven Daughters of Covetousness (`II-II.q118.a8`). -/
inductive FiliaAvaritiae where
  | obduratioContraMisericordiam
  | inquietudo
  | violentia
  | fallacia
  | periurium
  | fraus
  | proditio
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q115_a1 : ArticulusId := ⟨"II-II.q115.a1"⟩
def id_II_II_q115_a2 : ArticulusId := ⟨"II-II.q115.a2"⟩
def id_II_II_q116_a1 : ArticulusId := ⟨"II-II.q116.a1"⟩
def id_II_II_q116_a2 : ArticulusId := ⟨"II-II.q116.a2"⟩
def id_II_II_q117_a1 : ArticulusId := ⟨"II-II.q117.a1"⟩
def id_II_II_q117_a2 : ArticulusId := ⟨"II-II.q117.a2"⟩
def id_II_II_q117_a3 : ArticulusId := ⟨"II-II.q117.a3"⟩
def id_II_II_q117_a4 : ArticulusId := ⟨"II-II.q117.a4"⟩
def id_II_II_q117_a5 : ArticulusId := ⟨"II-II.q117.a5"⟩
def id_II_II_q117_a6 : ArticulusId := ⟨"II-II.q117.a6"⟩
def id_II_II_q118_a1 : ArticulusId := ⟨"II-II.q118.a1"⟩
def id_II_II_q118_a2 : ArticulusId := ⟨"II-II.q118.a2"⟩
def id_II_II_q118_a3 : ArticulusId := ⟨"II-II.q118.a3"⟩
def id_II_II_q118_a4 : ArticulusId := ⟨"II-II.q118.a4"⟩
def id_II_II_q118_a5 : ArticulusId := ⟨"II-II.q118.a5"⟩
def id_II_II_q118_a6 : ArticulusId := ⟨"II-II.q118.a6"⟩
def id_II_II_q118_a7 : ArticulusId := ⟨"II-II.q118.a7"⟩
def id_II_II_q118_a8 : ArticulusId := ⟨"II-II.q118.a8"⟩
def id_II_II_q119_a1 : ArticulusId := ⟨"II-II.q119.a1"⟩
def id_II_II_q119_a2 : ArticulusId := ⟨"II-II.q119.a2"⟩
def id_II_II_q119_a3 : ArticulusId := ⟨"II-II.q119.a3"⟩

def ratio_AdulatioContraCaritatem     : Ratio := ⟨"adulatio contra caritatem vel cum fraude nociva"⟩
def ratio_AdulatioExSoloPlacendiStudio : Ratio := ⟨"adulatio ex levi placendi studio sine nocumento"⟩
def ratio_AdulatioGraviusLitigio      : Ratio := ⟨"adulatioGraviusLitigio"⟩
def ratio_AvaritiaContraIustitiam     : Ratio := ⟨"avaritia contra iustitiam"⟩
def ratio_AvaritiaContraLiberalitatem : Ratio := ⟨"avaritia contra liberalitatem in solo affectu"⟩
def ratio_AvaritiaServitusIdolorum    : Ratio := ⟨"avaritia ut servitus idolorum per similitudinem"⟩
def ratio_LiberalitasMaximaVirtutum   : Ratio := ⟨"liberalitas maxima virtutum"⟩

/-! ### Canonical Domain State (`II_II_Q115_Q119_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "MediumRei", "MediumRationis", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Beatitudo", "UltimusFinis"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 115-119 unifying explicit ImplicitPremises (IP-1151..IP-1155), Kernel interfaces, doctrinal propositions for all 21 articles, and the many-to-many Disputatio graph (with non-bijective article II-II.q118.a7). Individual Prop fields can be flipped for mutant verification."
-/
structure II_II_Q115_Q119_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-1151..IP-1155; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q115_Q119_DeIustitia

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  qualAdulatioMortale       : QualifiedPred Ratio CausalitasModus
  qualAdulatioVsLitigium    : QualifiedPred Ratio CausalitasModus
  qualLiberalitasMaxima     : QualifiedPred Ratio CausalitasModus
  qualAvaritiaMortale       : QualifiedPred Ratio CausalitasModus
  distMateriaLiberalitatis  : DistinctioReEtRatione MateriaEtActusLiberalitatis
  mediumAffabilitatis       : MediumVirtutis
  mediumLiberalitatis       : MediumVirtutis
  mediumIustitiae           : MediumVirtutis
  analogiaIdololatriae      : AnalogiaEntis
  gradusBeatitudinis        : GradusEntis

  -- Quaestio 115: De adulatione (aa. 1-2)
  adulatioEstPeccatum                    : Prop
  adulatioExceditInDelectando            : Prop
  adulatioOpponiturAffabilitati          : Prop
  adulatioSemperEstMortale               : Prop
  adulatioContraCaritatemMortale         : Prop
  adulatioExPlacendiStudioVeniale        : Prop

  -- Quaestio 116: De litigio (aa. 1-2)
  litigiumConsistitInVerbisContradicendi : Prop
  litigiumOpponiturAffabilitati          : Prop
  litigiumDiffertAContentione            : Prop
  litigiumGraviusAdulationeSimpliciter   : Prop
  adulatioTurpiorLitigio                 : Prop
  adulatioGraviusLitigioSimpliciter      : Prop

  -- Quaestio 117: De liberalitate (aa. 1-6)
  liberalitasEstVirtus                   : Prop
  liberalitasBeneUtiturExternis          : Prop
  liberalitasCircaPecuniamEtPretioAestimabilia : Prop
  passioInteriorProximusMateria          : Prop
  ususPecuniaeEstActusProprius           : Prop
  acquisitioEtCustodiaSolumDispositiva   : Prop
  propriumEstLiberalisMaximeDare         : Prop
  liberalitasEstSpeciesIustitiae         : Prop
  liberalitasEstParsPotentialisIustitiae : Prop
  liberalitasOrdoAdAlterumDebitoMorali   : Prop
  liberalitasEstMaximaVirtutumSimpliciter : Prop
  theologicaeEtIustitiaPraecelluntLiberalitatem : Prop
  liberalitasUtilisExConsequenti         : Prop

  -- Quaestio 118: De avaritia (aa. 1-8)
  avaritiaEstPeccatum                    : Prop
  bonaUtiliaHabentMensuramExFine         : Prop
  avaritiaEstSpecialePeccatum            : Prop
  avaritiaHabetSpecialeObiectumPecuniae  : Prop
  avaritiaOpponiturIustitiaeEtLiberalitati : Prop
  avaritiaDuplexSpecies                  : Prop
  avaritiaSemperEstPeccatumMortale       : Prop
  avaritiaContraIustitiamExGenereMortale : Prop
  avaritiaInAffectuContraLiberalitatemVenialeNisiPraeferatur : Prop
  avaritiaEstGravissimumPeccatorum       : Prop
  gravitasPeccatiExBonoCorrupto          : Prop
  avaritiaEstPeccatumSpirituale          : Prop
  avaritiaEstPeccatumCarnale             : Prop
  avaritiaEstVitiumCapitale              : Prop
  pecuniaVirtualiterContinetOmniaTemporalia : Prop
  filiaeAvaritiaeSeptemExRetinendoEtAcquirendo : Prop
  filiaeAvaritiaeDifferuntASpeciebusAristotelis : Prop

  -- Quaestio 119: De prodigalitate (aa. 1-3)
  prodigalitasOpponiturAvaritiae          : Prop
  prodigalitasExceditInDandoEtDeficitInRetinendo : Prop
  prodigalitasEstPeccatum                : Prop
  prodigalitasVirtusEst                  : Prop
  prodigalitasGraviorAvaritia            : Prop
  prodigalitasSecundumSeMinusGravisAvaritia : Prop
  prodigalitasFaciliusSanabilis          : Prop

  -- Many-to-many Disputatio resolution topology (1 non-bijective article: II-II.q118.a7)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (20 Bijective, 1 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q115.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q115_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q115_a1 ∧
  M.numObiectiones id_II_II_q115_a1 = 3 ∧
  M.numSedContra id_II_II_q115_a1 = 1 ∧
  M.numResponsiones id_II_II_q115_a1 = 3 ∧
  M.resolvit id_II_II_q115_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q115_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q115_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q115.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q115_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q115_a2 ∧
  M.numObiectiones id_II_II_q115_a2 = 3 ∧
  M.numSedContra id_II_II_q115_a2 = 1 ∧
  M.numResponsiones id_II_II_q115_a2 = 3 ∧
  M.resolvit id_II_II_q115_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q115_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q115_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q116.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q116_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q116_a1 ∧
  M.numObiectiones id_II_II_q116_a1 = 3 ∧
  M.numSedContra id_II_II_q116_a1 = 1 ∧
  M.numResponsiones id_II_II_q116_a1 = 3 ∧
  M.resolvit id_II_II_q116_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q116_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q116_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q116.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q116_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q116_a2 ∧
  M.numObiectiones id_II_II_q116_a2 = 3 ∧
  M.numSedContra id_II_II_q116_a2 = 1 ∧
  M.numResponsiones id_II_II_q116_a2 = 3 ∧
  M.resolvit id_II_II_q116_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q116_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q116_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q117.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q117_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q117_a1 ∧
  M.numObiectiones id_II_II_q117_a1 = 3 ∧
  M.numSedContra id_II_II_q117_a1 = 1 ∧
  M.numResponsiones id_II_II_q117_a1 = 3 ∧
  M.resolvit id_II_II_q117_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q117_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q117_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q117.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q117_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q117_a2 ∧
  M.numObiectiones id_II_II_q117_a2 = 3 ∧
  M.numSedContra id_II_II_q117_a2 = 1 ∧
  M.numResponsiones id_II_II_q117_a2 = 3 ∧
  M.resolvit id_II_II_q117_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q117_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q117_a2 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q117.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q117_a3 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q117_a3 ∧
  M.numObiectiones id_II_II_q117_a3 = 3 ∧
  M.numSedContra id_II_II_q117_a3 = 1 ∧
  M.numResponsiones id_II_II_q117_a3 = 3 ∧
  M.resolvit id_II_II_q117_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q117_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q117_a3 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q117.a4` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q117_a4 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q117_a4 ∧
  M.numObiectiones id_II_II_q117_a4 = 4 ∧
  M.numSedContra id_II_II_q117_a4 = 1 ∧
  M.numResponsiones id_II_II_q117_a4 = 4 ∧
  M.resolvit id_II_II_q117_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q117_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q117_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q117_a4 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q117.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q117_a5 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q117_a5 ∧
  M.numObiectiones id_II_II_q117_a5 = 3 ∧
  M.numSedContra id_II_II_q117_a5 = 1 ∧
  M.numResponsiones id_II_II_q117_a5 = 3 ∧
  M.resolvit id_II_II_q117_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q117_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q117_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q117.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q117_a6 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q117_a6 ∧
  M.numObiectiones id_II_II_q117_a6 = 3 ∧
  M.numSedContra id_II_II_q117_a6 = 1 ∧
  M.numResponsiones id_II_II_q117_a6 = 3 ∧
  M.resolvit id_II_II_q117_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q117_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q117_a6 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q118.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q118_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a1 ∧
  M.numObiectiones id_II_II_q118_a1 = 3 ∧
  M.numSedContra id_II_II_q118_a1 = 1 ∧
  M.numResponsiones id_II_II_q118_a1 = 3 ∧
  M.resolvit id_II_II_q118_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q118_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q118.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q118_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a2 ∧
  M.numObiectiones id_II_II_q118_a2 = 3 ∧
  M.numSedContra id_II_II_q118_a2 = 1 ∧
  M.numResponsiones id_II_II_q118_a2 = 3 ∧
  M.resolvit id_II_II_q118_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q118_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q118.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q118_a3 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a3 ∧
  M.numObiectiones id_II_II_q118_a3 = 3 ∧
  M.numSedContra id_II_II_q118_a3 = 1 ∧
  M.numResponsiones id_II_II_q118_a3 = 3 ∧
  M.resolvit id_II_II_q118_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q118_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q118.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q118_a4 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a4 ∧
  M.numObiectiones id_II_II_q118_a4 = 3 ∧
  M.numSedContra id_II_II_q118_a4 = 1 ∧
  M.numResponsiones id_II_II_q118_a4 = 3 ∧
  M.resolvit id_II_II_q118_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q118_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q118.a5` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q118_a5 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a5 ∧
  M.numObiectiones id_II_II_q118_a5 = 4 ∧
  M.numSedContra id_II_II_q118_a5 = 1 ∧
  M.numResponsiones id_II_II_q118_a5 = 4 ∧
  M.resolvit id_II_II_q118_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q118_a5 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q118_a5 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q118.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q118_a6 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a6 ∧
  M.numObiectiones id_II_II_q118_a6 = 3 ∧
  M.numSedContra id_II_II_q118_a6 = 1 ∧
  M.numResponsiones id_II_II_q118_a6 = 3 ∧
  M.resolvit id_II_II_q118_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q118_a6 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q118.a7` (3 OBJ, 1 SC, 3 RES; `RES_2->OBJ_1,OBJ_2,OBJ_3`). -/
def disputatio_q118_a7 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q118_a7 ∧
  M.numObiectiones id_II_II_q118_a7 = 3 ∧
  M.numSedContra id_II_II_q118_a7 = 1 ∧
  M.numResponsiones id_II_II_q118_a7 = 3 ∧
  M.resolvit id_II_II_q118_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a7 2 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q118_a7 2 3 .refutedPremise ∧
  M.resolvit id_II_II_q118_a7 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q118.a8` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q118_a8 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a8 ∧
  M.numObiectiones id_II_II_q118_a8 = 5 ∧
  M.numSedContra id_II_II_q118_a8 = 1 ∧
  M.numResponsiones id_II_II_q118_a8 = 5 ∧
  M.resolvit id_II_II_q118_a8 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q118_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q118_a8 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q118_a8 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q118_a8 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q119.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q119_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q119_a1 ∧
  M.numObiectiones id_II_II_q119_a1 = 3 ∧
  M.numSedContra id_II_II_q119_a1 = 1 ∧
  M.numResponsiones id_II_II_q119_a1 = 3 ∧
  M.resolvit id_II_II_q119_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q119_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q119_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q119.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q119_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q119_a2 ∧
  M.numObiectiones id_II_II_q119_a2 = 3 ∧
  M.numSedContra id_II_II_q119_a2 = 1 ∧
  M.numResponsiones id_II_II_q119_a2 = 3 ∧
  M.resolvit id_II_II_q119_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q119_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q119_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q119.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q119_a3 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q119_a3 ∧
  M.numObiectiones id_II_II_q119_a3 = 3 ∧
  M.numSedContra id_II_II_q119_a3 = 1 ∧
  M.numResponsiones id_II_II_q119_a3 = 3 ∧
  M.resolvit id_II_II_q119_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q119_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q119_a3 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1151..IP-1155`). -/
def implicitPremisesBundle (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.ip.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
  M.ip.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis ∧
  M.ip.ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum ∧
  M.ip.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
  M.ip.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita

/-- `II-II.q115.a1` clause: flattery (*adulatio*) is a sin opposing affability by excess in pleasing. -/
def clause_q115_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.mediumAffabilitatis = .mediumRationis ∧
  M.adulatioEstPeccatum ∧
  M.adulatioExceditInDelectando ∧
  M.adulatioOpponiturAffabilitati ∧
  disputatio_q115_a1 M

/-- `II-II.q115.a2` clause: flattery is `PeccatumMortale` when contrary to charity, otherwise `PeccatumVeniale`. -/
def clause_q115_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.adulatioSemperEstMortale ∧
  M.adulatioContraCaritatemMortale ∧
  M.adulatioExPlacendiStudioVeniale ∧
  M.qualAdulatioMortale.simpliciter ratio_AdulatioContraCaritatem ∧
  ¬ M.qualAdulatioMortale.simpliciter ratio_AdulatioExSoloPlacendiStudio ∧
  M.qualAdulatioMortale.secundumQuid .perAccidens ratio_AdulatioExSoloPlacendiStudio ∧
  disputatio_q115_a2 M

/-- `II-II.q116.a1` clause: quarreling (*litigium*) opposes affability by contradictory words, distinct from *contentio*. -/
def clause_q116_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.litigiumConsistitInVerbisContradicendi ∧
  M.litigiumOpponiturAffabilitati ∧
  M.litigiumDiffertAContentione ∧
  disputatio_q116_a1 M

/-- `II-II.q116.a2` clause: quarreling is graver *simpliciter*, while flattery is viler *secundum quid*. -/
def clause_q116_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.litigiumGraviusAdulationeSimpliciter ∧
  M.adulatioTurpiorLitigio ∧
  ¬ M.adulatioGraviusLitigioSimpliciter ∧
  ¬ M.qualAdulatioVsLitigium.simpliciter ratio_AdulatioGraviusLitigio ∧
  M.qualAdulatioVsLitigium.secundumQuid .perAccidens ratio_AdulatioGraviusLitigio ∧
  disputatio_q116_a2 M

/-- `II-II.q117.a1` clause: liberality is a virtue governing good use of external useful goods under `MediumRationis`. -/
def clause_q117_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.mediumLiberalitatis = .mediumRationis ∧
  M.liberalitasEstVirtus ∧
  M.liberalitasBeneUtiturExternis ∧
  disputatio_q117_a1 M

/-- `II-II.q117.a2` clause: liberality concerns exterior money as object and interior passions as proximate matter. -/
def clause_q117_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.liberalitasCircaPecuniamEtPretioAestimabilia ∧
  M.passioInteriorProximusMateria ∧
  M.distMateriaLiberalitatis.idemRe .passioInterior .passioInterior ∧
  M.distMateriaLiberalitatis.differensRatione .passioInterior .pecuniaExterior ∧
  disputatio_q117_a2 M

/-- `II-II.q117.a3` clause: making fitting use of money (`datio` and `sumptus`) is liberality's proper act. -/
def clause_q117_a3 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.ususPecuniaeEstActusProprius ∧
  M.acquisitioEtCustodiaSolumDispositiva ∧
  disputatio_q117_a3 M

/-- `II-II.q117.a4` clause: it belongs chiefly to the liberal man to give (*dare*) rather than receive or keep. -/
def clause_q117_a4 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.propriumEstLiberalisMaximeDare ∧
  disputatio_q117_a4 M

/-- `II-II.q117.a5` clause: liberality is not a species of justice, yet is annexed as a potential part by *debitum morale*. -/
def clause_q117_a5 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.mediumIustitiae = .mediumRei ∧
  ¬ M.liberalitasEstSpeciesIustitiae ∧
  M.liberalitasEstParsPotentialisIustitiae ∧
  M.liberalitasOrdoAdAlterumDebitoMorali ∧
  disputatio_q117_a5 M

/-- `II-II.q117.a6` clause: liberality is not the greatest virtue *simpliciter*, though useful *ex consequenti*. -/
def clause_q117_a6 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.liberalitasEstMaximaVirtutumSimpliciter ∧
  M.theologicaeEtIustitiaPraecelluntLiberalitatem ∧
  M.liberalitasUtilisExConsequenti ∧
  ¬ M.qualLiberalitasMaxima.simpliciter ratio_LiberalitasMaximaVirtutum ∧
  M.qualLiberalitasMaxima.secundumQuid .perAccidens ratio_LiberalitasMaximaVirtutum ∧
  disputatio_q117_a6 M

/-- `II-II.q118.a1` clause: covetousness (*avaritia*) violates the end-commensurated measure of useful goods and is a sin. -/
def clause_q118_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaEstPeccatum ∧
  M.bonaUtiliaHabentMensuramExFine ∧
  disputatio_q118_a1 M

/-- `II-II.q118.a2` clause: covetousness is a special sin specified by immoderate pursuit of external riches. -/
def clause_q118_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaEstSpecialePeccatum ∧
  M.avaritiaHabetSpecialeObiectumPecuniae ∧
  disputatio_q118_a2 M

/-- `II-II.q118.a3` clause: covetousness opposes both justice (in external taking/retaining) and liberality (in interior affection). -/
def clause_q118_a3 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaOpponiturIustitiaeEtLiberalitati ∧
  M.avaritiaDuplexSpecies ∧
  disputatio_q118_a3 M

/-- `II-II.q118.a4` clause: covetousness against justice is *ex genere* mortal; in affection against liberality, venial unless preferred to charity. -/
def clause_q118_a4 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.avaritiaSemperEstPeccatumMortale ∧
  M.avaritiaContraIustitiamExGenereMortale ∧
  M.avaritiaInAffectuContraLiberalitatemVenialeNisiPraeferatur ∧
  M.qualAvaritiaMortale.simpliciter ratio_AvaritiaContraIustitiam ∧
  ¬ M.qualAvaritiaMortale.simpliciter ratio_AvaritiaContraLiberalitatem ∧
  M.qualAvaritiaMortale.secundumQuid .perAccidens ratio_AvaritiaContraLiberalitatem ∧
  disputatio_q118_a4 M

/-- `II-II.q118.a5` clause: covetousness is not the greatest sin, since gravity tracks the good corrupted and likeness to idolatry is analogical. -/
def clause_q118_a5 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.avaritiaEstGravissimumPeccatorum ∧
  M.gravitasPeccatiExBonoCorrupto ∧
  M.analogiaIdololatriae = .analogiaAttributionis ∧
  ¬ M.qualAvaritiaMortale.simpliciter ratio_AvaritiaServitusIdolorum ∧
  M.qualAvaritiaMortale.secundumQuid .perAccidens ratio_AvaritiaServitusIdolorum ∧
  disputatio_q118_a5 M

/-- `II-II.q118.a6` clause: covetousness is a spiritual sin seated in the soul's affective delight in possessing, not a carnal sin. -/
def clause_q118_a6 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaEstPeccatumSpirituale ∧
  ¬ M.avaritiaEstPeccatumCarnale ∧
  disputatio_q118_a6 M

/-- `II-II.q118.a7` clause (non-bijective): covetousness is a capital vice because money virtually simulates the sufficiency of `Beatitudo`. -/
def clause_q118_a7 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaEstVitiumCapitale ∧
  M.pecuniaVirtualiterContinetOmniaTemporalia ∧
  M.gradusBeatitudinis = .actusPurusDeus ∧
  disputatio_q118_a7 M

/-- `II-II.q118.a8` clause: the seven daughters arise from covetousness in retaining and acquiring, distinct from Aristotelian species. -/
def clause_q118_a8 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.filiaeAvaritiaeSeptemExRetinendoEtAcquirendo ∧
  M.filiaeAvaritiaeDifferuntASpeciebusAristotelis ∧
  disputatio_q118_a8 M

/-- `II-II.q119.a1` clause: prodigality opposes covetousness by excess in giving and defect in affection/retaining. -/
def clause_q119_a1 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.prodigalitasOpponiturAvaritiae ∧
  M.prodigalitasExceditInDandoEtDeficitInRetinendo ∧
  disputatio_q119_a1 M

/-- `II-II.q119.a2` clause: prodigality is a sin because it departs from due order and rational measure in spending. -/
def clause_q119_a2 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.prodigalitasEstPeccatum ∧
  ¬ M.prodigalitasVirtusEst ∧
  disputatio_q119_a2 M

/-- `II-II.q119.a3` clause: prodigality *secundum se* is less grievous than covetousness, nearer to liberality, and more easily cured. -/
def clause_q119_a3 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.prodigalitasGraviorAvaritia ∧
  M.prodigalitasSecundumSeMinusGravisAvaritia ∧
  M.prodigalitasFaciliusSanabilis ∧
  disputatio_q119_a3 M

/-- Question 115 sub-conjunction (`II-II.q115.a1` – `II-II.q115.a2`). -/
def RespondeoBodyQ115 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  clause_q115_a1 M ∧ clause_q115_a2 M

/-- Question 116 sub-conjunction (`II-II.q116.a1` – `II-II.q116.a2`). -/
def RespondeoBodyQ116 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  clause_q116_a1 M ∧ clause_q116_a2 M

/-- Question 117 sub-conjunction (`II-II.q117.a1` – `II-II.q117.a6`). -/
def RespondeoBodyQ117 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  clause_q117_a1 M ∧ clause_q117_a2 M ∧ clause_q117_a3 M ∧
  clause_q117_a4 M ∧ clause_q117_a5 M ∧ clause_q117_a6 M

/-- Question 118 sub-conjunction (`II-II.q118.a1` – `II-II.q118.a8`, including non-bijective `II-II.q118.a7`). -/
def RespondeoBodyQ118 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  clause_q118_a1 M ∧ clause_q118_a2 M ∧ clause_q118_a3 M ∧ clause_q118_a4 M ∧
  clause_q118_a5 M ∧ clause_q118_a6 M ∧ clause_q118_a7 M ∧ clause_q118_a8 M

/-- Question 119 sub-conjunction (`II-II.q119.a1` – `II-II.q119.a3`). -/
def RespondeoBodyQ119 (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  clause_q119_a1 M ∧ clause_q119_a2 M ∧ clause_q119_a3 M

/--
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Vitium", "MediumRationis", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive master conjunction encoding Aquinas's doctrinal theses across all 21 articles of ST II-II qq. 115-119 together with explicit ImplicitPremises (IP-1151..IP-1155) and complete Disputatio soundness (20 bijective + 1 non-bijective article II-II.q118.a7). Negating any conjunct yields a counterfeit-satisfiable mutant."
-/
def RespondeoBody (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  implicitPremisesBundle M ∧
  RespondeoBodyQ115 M ∧
  RespondeoBodyQ116 M ∧
  RespondeoBodyQ117 M ∧
  RespondeoBodyQ118 M ∧
  RespondeoBodyQ119 M

/-! ### Per-Article Adjudicated Theorems (All 21 Articles) -/

/--
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "MediumRationis", "MediumRei"]
@english_summary "Flattery (adulatio) is a sin opposed to the virtue of affability or friendship, because social intercourse observes the rational mean (mediumRationis) whereas flattery exceeds due measure in pleasing (IP-1151)."
-/
theorem thm_II_II_q115_a1 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
    M.mediumAffabilitatis = .mediumRationis ∧
    M.mediumAffabilitatis ≠ .mediumRei ∧
    M.adulatioEstPeccatum ∧
    M.adulatioExceditInDelectando ∧
    M.adulatioOpponiturAffabilitati ∧
    disputatio_q115_a1 M := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hMed, hPec, hExc, hOpp, hDisp⟩
  refine ⟨hIP1, hMed, ?_, hPec, hExc, hOpp, hDisp⟩
  rw [hMed]
  decide

/--
@provenance st_id="II-II.q115.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Flattery is not always a mortal sin: it is simpliciter mortal when contrary to charity (praising sin, harmful deceit, or scandal), and venial when arising merely from light desire to please without harm (IP-1151)."
-/
theorem thm_II_II_q115_a2 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
    ¬ M.adulatioSemperEstMortale ∧
    M.adulatioContraCaritatemMortale ∧
    M.adulatioExPlacendiStudioVeniale ∧
    M.qualAdulatioMortale.simpliciter ratio_AdulatioContraCaritatem ∧
    ¬ M.qualAdulatioMortale.simpliciter ratio_AdulatioExSoloPlacendiStudio ∧
    M.qualAdulatioMortale.secundumQuid .perAccidens ratio_AdulatioExSoloPlacendiStudio ∧
    disputatio_q115_a2 M := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨_, hA2⟩, _⟩
  rcases hA2 with ⟨hNonSemper, hMort, hVen, hSimp, hNonSimpV, hSecV, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualAdulatioMortale ratio_AdulatioExSoloPlacendiStudio .perAccidens hNonSimpV hSecV
  exact ⟨hIP1, hNonSemper, hMort, hVen, hSimp, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q116.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Ratio"]
@english_summary "Quarreling (litigium) consists in words contradicting another with intent to displease and is directly opposed to affability or friendship, distinct from contention (contentio) against concord (IP-1151)."
-/
theorem thm_II_II_q116_a1 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
    M.litigiumConsistitInVerbisContradicendi ∧
    M.litigiumOpponiturAffabilitati ∧
    M.litigiumDiffertAContentione ∧
    VitiumContraAffabilitatem.litigium ≠ VitiumContraAffabilitatem.contentio ∧
    disputatio_q116_a1 M := by
  rcases hB with ⟨⟨hIP1, _⟩, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hVerba, hOpp, hDiff, hDisp⟩
  refine ⟨hIP1, hVerba, hOpp, hDiff, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q116.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PerAccidens", "Ratio"]
@english_summary "Quarreling is a more grievous sin than flattery simpliciter by species (open opposition against affability's primary aim of pleasing), whereas flattery is viler secundum quid owing to deceitful weakness (IP-1151)."
-/
theorem thm_II_II_q116_a2 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
    M.litigiumGraviusAdulationeSimpliciter ∧
    M.adulatioTurpiorLitigio ∧
    ¬ M.adulatioGraviusLitigioSimpliciter ∧
    ¬ M.qualAdulatioVsLitigium.simpliciter ratio_AdulatioGraviusLitigio ∧
    M.qualAdulatioVsLitigium.secundumQuid .perAccidens ratio_AdulatioGraviusLitigio ∧
    disputatio_q116_a2 M := by
  rcases hB with ⟨⟨hIP1, _⟩, _, ⟨_, hA2⟩, _⟩
  rcases hA2 with ⟨hLitGrav, hAdTurp, hNonAdGrav, hNonSimp, hSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualAdulatioVsLitigium ratio_AdulatioGraviusLitigio .perAccidens hNonSimp hSec
  exact ⟨hIP1, hLitGrav, hAdTurp, hNonAdGrav, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "MediumRationis", "MediumRei"]
@english_summary "Liberality is a genuine moral virtue (virtus) because it enables man to use well external goods that can be used ill, following mediumRationis (IP-1152)."
-/
theorem thm_II_II_q117_a1 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis ∧
    M.mediumLiberalitatis = .mediumRationis ∧
    M.mediumLiberalitatis ≠ .mediumRei ∧
    M.liberalitasEstVirtus ∧
    M.liberalitasBeneUtiturExternis ∧
    disputatio_q117_a1 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hMed, hVirt, hBene, hDisp⟩
  refine ⟨hIP2, hMed, ?_, hVirt, hBene, hDisp⟩
  rw [hMed]
  decide

/--
@provenance st_id="II-II.q117.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Liberality is about money (pecunia) and all goods measurable by money as its exterior object, while interior passions regarding riches constitute its proximate matter (IP-1152)."
-/
theorem thm_II_II_q117_a2 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis ∧
    M.liberalitasCircaPecuniamEtPretioAestimabilia ∧
    M.passioInteriorProximusMateria ∧
    M.distMateriaLiberalitatis.idemRe .passioInterior .passioInterior ∧
    M.distMateriaLiberalitatis.differensRatione .passioInterior .pecuniaExterior ∧
    disputatio_q117_a2 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hPec, hPass, hIdem, hDiff, hDisp⟩
  exact ⟨hIP2, hPec, hPass, hIdem, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q117.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSe", "Ratio"]
@english_summary "Making fitting use of money (spending and giving) is the proper act of liberality, whereas acquisition and custody are merely dispositive and preparatory (IP-1152)."
-/
theorem thm_II_II_q117_a3 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis ∧
    M.ususPecuniaeEstActusProprius ∧
    M.acquisitioEtCustodiaSolumDispositiva ∧
    MateriaEtActusLiberalitatis.datioEtSumptus ≠ MateriaEtActusLiberalitatis.acquisitioEtCustodia ∧
    disputatio_q117_a3 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, _, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hUsus, hAcq, hDisp⟩
  refine ⟨hIP2, hUsus, hAcq, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q117.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSe", "Ratio"]
@english_summary "It belongs chiefly to the liberal man to give (dare) rather than to receive or keep, because virtue is a perfection manifest more in acting and giving forth than in receiving (IP-1152)."
-/
theorem thm_II_II_q117_a4 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis ∧
    M.propriumEstLiberalisMaximeDare ∧
    disputatio_q117_a4 M := by
  rcases hB with ⟨⟨_, hIP2, _⟩, _, _, ⟨_, _, _, hA4, _⟩, _⟩
  rcases hA4 with ⟨hDare, hDisp⟩
  exact ⟨hIP2, hDare, hDisp⟩

/--
@provenance st_id="II-II.q117.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "MediumRationis", "Virtus"]
@english_summary "Liberality is not a species of justice (which renders another's own under mediumRei and legal debt), yet it is annexed to justice as a potential part ordering external goods ad alterum under moral debt (IP-1153)."
-/
theorem thm_II_II_q117_a5 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum ∧
    M.mediumIustitiae = .mediumRei ∧
    M.mediumIustitiae ≠ M.mediumLiberalitatis ∧
    ¬ M.liberalitasEstSpeciesIustitiae ∧
    M.liberalitasEstParsPotentialisIustitiae ∧
    M.liberalitasOrdoAdAlterumDebitoMorali ∧
    disputatio_q117_a5 M := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, _, _, ⟨hA1, _, _, _, hA5, _⟩, _⟩
  rcases hA1 with ⟨hMedLib, _⟩
  rcases hA5 with ⟨hMedIust, hNonSpec, hParsPot, hOrdo, hDisp⟩
  refine ⟨hIP3, hMedIust, ?_, hNonSpec, hParsPot, hOrdo, hDisp⟩
  rw [hMedIust, hMedLib]
  decide

/--
@provenance st_id="II-II.q117.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "BonumCommune", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Liberality is not the greatest of the virtues simpliciter, because theological virtues and justice/fortitude aim at higher per se goods (divine good and bonum commune), though liberality excels in utility ex consequenti (IP-1153)."
-/
theorem thm_II_II_q117_a6 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum ∧
    ¬ M.liberalitasEstMaximaVirtutumSimpliciter ∧
    M.theologicaeEtIustitiaPraecelluntLiberalitatem ∧
    M.liberalitasUtilisExConsequenti ∧
    ¬ M.qualLiberalitasMaxima.simpliciter ratio_LiberalitasMaximaVirtutum ∧
    M.qualLiberalitasMaxima.secundumQuid .perAccidens ratio_LiberalitasMaximaVirtutum ∧
    OrdoBonorumCorruptorum.bonumDivinum ≠ OrdoBonorumCorruptorum.bonumExternumUtile ∧
    disputatio_q117_a6 M := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, _, _, ⟨_, _, _, _, _, hA6⟩, _⟩
  rcases hA6 with ⟨hNonMax, hPraec, hUtil, hNonSimp, hSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualLiberalitasMaxima ratio_LiberalitasMaximaVirtutum .perAccidens hNonSimp hSec
  refine ⟨hIP3, hNonMax, hPraec, hUtil, hDist.1, hDist.2, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q118.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "UltimusFinis"]
@english_summary "Covetousness (avaritia) is a sin because external useful goods derive their goodness from a due measure commensurated to their end, which covetousness exceeds (IP-1154)."
-/
theorem thm_II_II_q118_a1 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
    M.avaritiaEstPeccatum ∧
    M.bonaUtiliaHabentMensuramExFine ∧
    disputatio_q118_a1 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hPec, hMens, hDisp⟩
  exact ⟨hIP4, hPec, hMens, hDisp⟩

/--
@provenance st_id="II-II.q118.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "PerSe"]
@english_summary "Covetousness is a special sin because sins are specified by their objects, and covetousness has a special object in external riches insofar as possessed immoderately (IP-1154)."
-/
theorem thm_II_II_q118_a2 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
    M.avaritiaEstSpecialePeccatum ∧
    M.avaritiaHabetSpecialeObiectumPecuniae ∧
    disputatio_q118_a2 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hSpec, hOb, hDisp⟩
  exact ⟨hIP4, hSpec, hOb, hDisp⟩

/--
@provenance st_id="II-II.q118.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Vitium", "Ratio"]
@english_summary "Covetousness is twofold: in external taking and retaining it opposes justice, while in immoderate interior affection for riches it directly opposes liberality (IP-1154)."
-/
theorem thm_II_II_q118_a3 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
    M.avaritiaOpponiturIustitiaeEtLiberalitati ∧
    M.avaritiaDuplexSpecies ∧
    SpeciesAvaritiae.avaritiaContraIustitiam ≠ SpeciesAvaritiae.avaritiaContraLiberalitatem ∧
    disputatio_q118_a3 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, _, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hOpp, hDup, hDisp⟩
  refine ⟨hIP4, hOpp, hDup, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q118.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Covetousness is not always a mortal sin: against justice it is ex genere mortal, whereas in interior affection against liberality it is venial unless riches are preferred to charity (IP-1154)."
-/
theorem thm_II_II_q118_a4 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
    ¬ M.avaritiaSemperEstPeccatumMortale ∧
    M.avaritiaContraIustitiamExGenereMortale ∧
    M.avaritiaInAffectuContraLiberalitatemVenialeNisiPraeferatur ∧
    M.qualAvaritiaMortale.simpliciter ratio_AvaritiaContraIustitiam ∧
    ¬ M.qualAvaritiaMortale.simpliciter ratio_AvaritiaContraLiberalitatem ∧
    M.qualAvaritiaMortale.secundumQuid .perAccidens ratio_AvaritiaContraLiberalitatem ∧
    disputatio_q118_a4 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, _, ⟨_, _, _, hA4, _⟩, _⟩
  rcases hA4 with ⟨hNonSemper, hContraIust, hVen, hSimp, hNonSimpL, hSecL, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualAvaritiaMortale ratio_AvaritiaContraLiberalitatem .perAccidens hNonSimpL hSecL
  exact ⟨hIP4, hNonSemper, hContraIust, hVen, hSimp, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q118.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "Simpliciter", "SecundumQuid", "PeccatumMortale"]
@english_summary "Covetousness is not the greatest of sins, because sin gravity is measured formally by the good corrupted (God and person surpass external things), and likeness to idolatry is only analogical (IP-1154)."
-/
theorem thm_II_II_q118_a5 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
    ¬ M.avaritiaEstGravissimumPeccatorum ∧
    M.gravitasPeccatiExBonoCorrupto ∧
    M.analogiaIdololatriae = .analogiaAttributionis ∧
    M.analogiaIdololatriae ≠ .univocum ∧
    ¬ M.qualAvaritiaMortale.simpliciter ratio_AvaritiaServitusIdolorum ∧
    M.qualAvaritiaMortale.secundumQuid .perAccidens ratio_AvaritiaServitusIdolorum ∧
    disputatio_q118_a5 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, _, ⟨_, _, _, _, hA5, _⟩, _⟩
  rcases hA5 with ⟨hNonGrav, hBono, hAnalog, hNonSimpI, hSecI, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualAvaritiaMortale ratio_AvaritiaServitusIdolorum .perAccidens hNonSimpI hSecI
  refine ⟨hIP4, hNonGrav, hBono, hAnalog, ?_, hDist.1, hDist.2, hDisp⟩
  rw [hAnalog]
  decide

/--
@provenance st_id="II-II.q118.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "Esse"]
@english_summary "Covetousness is a spiritual sin rather than a carnal sin, because it seeks the soul's apprehensive and affective delight in possessing riches rather than bodily pleasure (IP-1154)."
-/
theorem thm_II_II_q118_a6 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
    M.avaritiaEstPeccatumSpirituale ∧
    ¬ M.avaritiaEstPeccatumCarnale ∧
    disputatio_q118_a6 M := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, _, _, _, ⟨_, _, _, _, _, hA6, _⟩, _⟩
  rcases hA6 with ⟨hSpir, hNonCarn, hDisp⟩
  exact ⟨hIP4, hSpir, hNonCarn, hDisp⟩

/--
@provenance st_id="II-II.q118.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Beatitudo", "UltimusFinis", "GradusEntis", "ActusPurus"]
@english_summary "Covetousness is a capital vice because money acts as a universal pledge virtually containing all temporal goods and mimicking the self-sufficiency of beatitudo; its Disputatio map is non-bijective (RES_2 resolves OBJ_1, OBJ_2, and OBJ_3) (IP-1155)."
-/
theorem thm_II_II_q118_a7 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita ∧
    M.avaritiaEstVitiumCapitale ∧
    M.pecuniaVirtualiterContinetOmniaTemporalia ∧
    M.gradusBeatitudinis = .actusPurusDeus ∧
    M.gradusBeatitudinis ≠ .substantiaCompositaRationalis ∧
    M.estArticulusNonBijectivus id_II_II_q118_a7 ∧
    M.resolvit id_II_II_q118_a7 2 1 .refutedPremise ∧
    M.resolvit id_II_II_q118_a7 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q118_a7 2 3 .refutedPremise ∧
    disputatio_q118_a7 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, ⟨_, _, _, _, _, _, hA7, _⟩, _⟩
  rcases hA7 with ⟨hCap, hVirt, hGrad, hDisp⟩
  rcases hDisp with ⟨hNonBij, hO, hSC, hR, hR1, hR21, hR22, hR23, hR3⟩
  refine ⟨hIP5, hCap, hVirt, hGrad, ?_, hNonBij, hR21, hR22, hR23,
          ⟨hNonBij, hO, hSC, hR, hR1, hR21, hR22, hR23, hR3⟩⟩
  rw [hGrad]
  decide

/--
@provenance st_id="II-II.q118.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio"]
@english_summary "Treachery, fraud, falsehood, perjury, restlessness, violence, and insensibility to mercy are the seven daughters of covetousness across excess in retaining and acquiring, distinct from Aristotelian species (IP-1155)."
-/
theorem thm_II_II_q118_a8 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita ∧
    M.filiaeAvaritiaeSeptemExRetinendoEtAcquirendo ∧
    M.filiaeAvaritiaeDifferuntASpeciebusAristotelis ∧
    FiliaAvaritiae.obduratioContraMisericordiam ≠ FiliaAvaritiae.fraus ∧
    disputatio_q118_a8 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, ⟨_, _, _, _, _, _, _, hA8⟩, _⟩
  rcases hA8 with ⟨hSept, hDiff, hDisp⟩
  refine ⟨hIP5, hSept, hDiff, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q119.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Ratio"]
@english_summary "Prodigality (prodigalitas) is directly opposite to covetousness in respect of excess and defect, exceeding in giving and falling short in affection and retaining (IP-1155)."
-/
theorem thm_II_II_q119_a1 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita ∧
    M.prodigalitasOpponiturAvaritiae ∧
    M.prodigalitasExceditInDandoEtDeficitInRetinendo ∧
    disputatio_q119_a1 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, _, ⟨hA1, _⟩⟩
  rcases hA1 with ⟨hOpp, hExc, hDisp⟩
  exact ⟨hIP5, hOpp, hExc, hDisp⟩

/--
@provenance st_id="II-II.q119.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "MediumRationis"]
@english_summary "Prodigality is a sin because it violates the rational mean of liberality by excessive giving and neglect of due measure and order (IP-1155)."
-/
theorem thm_II_II_q119_a2 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita ∧
    M.prodigalitasEstPeccatum ∧
    ¬ M.prodigalitasVirtusEst ∧
    disputatio_q119_a2 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, _, ⟨_, hA2, _⟩⟩
  rcases hA2 with ⟨hPec, hNonVirt, hDisp⟩
  exact ⟨hIP5, hPec, hNonVirt, hDisp⟩

/--
@provenance st_id="II-II.q119.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SecundumSe", "Vitium", "Virtus"]
@english_summary "Prodigality considered secundum se is a less grievous sin than covetousness, because giving is nearer to liberality, benefits others, and is more easily cured (IP-1155)."
-/
theorem thm_II_II_q119_a3 (M : II_II_Q115_Q119_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita ∧
    ¬ M.prodigalitasGraviorAvaritia ∧
    M.prodigalitasSecundumSeMinusGravisAvaritia ∧
    M.prodigalitasFaciliusSanabilis ∧
    disputatio_q119_a3 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, _, _, _, _, ⟨_, _, hA3⟩⟩
  rcases hA3 with ⟨hNonGrav, hMinus, hSan, hDisp⟩
  exact ⟨hIP5, hNonGrav, hMinus, hSan, hDisp⟩

/-! ### Constructive Consistency & Mutant-Refutation Witnesses -/

/-- Canonical Kernel-grounded state satisfying `RespondeoBody` (zero axioms, zero `PhysicalCosmology`). -/
def canonicalWitness : II_II_Q115_Q119_DeIustitiaState where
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
  qualAdulatioMortale := {
    simpliciter := fun r => r = ratio_AdulatioContraCaritatem
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioExSoloPlacendiStudio
  }
  qualAdulatioVsLitigium := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioGraviusLitigio
  }
  qualLiberalitasMaxima := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_LiberalitasMaximaVirtutum
  }
  qualAvaritiaMortale := {
    simpliciter := fun r => r = ratio_AvaritiaContraIustitiam
    secundumQuid := fun m r =>
      m = .perAccidens ∧
      (r = ratio_AvaritiaContraLiberalitatem ∨ r = ratio_AvaritiaServitusIdolorum)
  }
  distMateriaLiberalitatis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  mediumAffabilitatis := .mediumRationis
  mediumLiberalitatis := .mediumRationis
  mediumIustitiae := .mediumRei
  analogiaIdololatriae := .analogiaAttributionis
  gradusBeatitudinis := .actusPurusDeus
  adulatioEstPeccatum := True
  adulatioExceditInDelectando := True
  adulatioOpponiturAffabilitati := True
  adulatioSemperEstMortale := False
  adulatioContraCaritatemMortale := True
  adulatioExPlacendiStudioVeniale := True
  litigiumConsistitInVerbisContradicendi := True
  litigiumOpponiturAffabilitati := True
  litigiumDiffertAContentione := True
  litigiumGraviusAdulationeSimpliciter := True
  adulatioTurpiorLitigio := True
  adulatioGraviusLitigioSimpliciter := False
  liberalitasEstVirtus := True
  liberalitasBeneUtiturExternis := True
  liberalitasCircaPecuniamEtPretioAestimabilia := True
  passioInteriorProximusMateria := True
  ususPecuniaeEstActusProprius := True
  acquisitioEtCustodiaSolumDispositiva := True
  propriumEstLiberalisMaximeDare := True
  liberalitasEstSpeciesIustitiae := False
  liberalitasEstParsPotentialisIustitiae := True
  liberalitasOrdoAdAlterumDebitoMorali := True
  liberalitasEstMaximaVirtutumSimpliciter := False
  theologicaeEtIustitiaPraecelluntLiberalitatem := True
  liberalitasUtilisExConsequenti := True
  avaritiaEstPeccatum := True
  bonaUtiliaHabentMensuramExFine := True
  avaritiaEstSpecialePeccatum := True
  avaritiaHabetSpecialeObiectumPecuniae := True
  avaritiaOpponiturIustitiaeEtLiberalitati := True
  avaritiaDuplexSpecies := True
  avaritiaSemperEstPeccatumMortale := False
  avaritiaContraIustitiamExGenereMortale := True
  avaritiaInAffectuContraLiberalitatemVenialeNisiPraeferatur := True
  avaritiaEstGravissimumPeccatorum := False
  gravitasPeccatiExBonoCorrupto := True
  avaritiaEstPeccatumSpirituale := True
  avaritiaEstPeccatumCarnale := False
  avaritiaEstVitiumCapitale := True
  pecuniaVirtualiterContinetOmniaTemporalia := True
  filiaeAvaritiaeSeptemExRetinendoEtAcquirendo := True
  filiaeAvaritiaeDifferuntASpeciebusAristotelis := True
  prodigalitasOpponiturAvaritiae := True
  prodigalitasExceditInDandoEtDeficitInRetinendo := True
  prodigalitasEstPeccatum := True
  prodigalitasVirtusEst := False
  prodigalitasGraviorAvaritia := False
  prodigalitasSecundumSeMinusGravisAvaritia := True
  prodigalitasFaciliusSanabilis := True
  numObiectiones := fun aid =>
    if aid = id_II_II_q118_a8 then 5
    else if aid = id_II_II_q117_a4 ∨ aid = id_II_II_q118_a5 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q118_a8 then 5
    else if aid = id_II_II_q117_a4 ∨ aid = id_II_II_q118_a5 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q115_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q115_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q116_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q116_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q117_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q117_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q118_a7

/--
@provenance st_id="II-II.q119.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "PeccatumMortale", "SecundumSe"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q115_Q119_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_1151_holds, defaultIP_1152_holds, defaultIP_1153_holds,
           defaultIP_1154_holds, defaultIP_1155_holds⟩, ?_⟩
  simp [canonicalWitness, RespondeoBodyQ115, RespondeoBodyQ116, RespondeoBodyQ117,
        RespondeoBodyQ118, RespondeoBodyQ119,
        clause_q115_a1, clause_q115_a2,
        clause_q116_a1, clause_q116_a2,
        clause_q117_a1, clause_q117_a2, clause_q117_a3,
        clause_q117_a4, clause_q117_a5, clause_q117_a6,
        clause_q118_a1, clause_q118_a2, clause_q118_a3, clause_q118_a4,
        clause_q118_a5, clause_q118_a6, clause_q118_a7, clause_q118_a8,
        clause_q119_a1, clause_q119_a2, clause_q119_a3,
        disputatio_q115_a1, disputatio_q115_a2,
        disputatio_q116_a1, disputatio_q116_a2,
        disputatio_q117_a1, disputatio_q117_a2, disputatio_q117_a3,
        disputatio_q117_a4, disputatio_q117_a5, disputatio_q117_a6,
        disputatio_q118_a1, disputatio_q118_a2, disputatio_q118_a3, disputatio_q118_a4,
        disputatio_q118_a5, disputatio_q118_a6, disputatio_q118_a7, disputatio_q118_a8,
        disputatio_q119_a1, disputatio_q119_a2, disputatio_q119_a3,
        id_II_II_q115_a1, id_II_II_q115_a2,
        id_II_II_q116_a1, id_II_II_q116_a2,
        id_II_II_q117_a1, id_II_II_q117_a2, id_II_II_q117_a3,
        id_II_II_q117_a4, id_II_II_q117_a5, id_II_II_q117_a6,
        id_II_II_q118_a1, id_II_II_q118_a2, id_II_II_q118_a3, id_II_II_q118_a4,
        id_II_II_q118_a5, id_II_II_q118_a6, id_II_II_q118_a7, id_II_II_q118_a8,
        id_II_II_q119_a1, id_II_II_q119_a2, id_II_II_q119_a3,
        ratio_AdulatioContraCaritatem, ratio_AdulatioExSoloPlacendiStudio,
        ratio_AdulatioGraviusLitigio, ratio_AvaritiaContraIustitiam,
        ratio_AvaritiaContraLiberalitatem, ratio_AvaritiaServitusIdolorum,
        ratio_LiberalitasMaximaVirtutum]

/--
@provenance st_id="II-II.q118.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PeccatumMortale", "SecundumSe"]
@english_summary "Non-vacuity proof showing representative mutant states (flattery always mortal, liberality as species of justice, or prodigality graver than covetousness) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q115_Q119_DeIustitiaState, M.adulatioSemperEstMortale ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q115_Q119_DeIustitiaState, M.liberalitasEstSpeciesIustitiae ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q115_Q119_DeIustitiaState, M.prodigalitasGraviorAvaritia ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with adulatioSemperEstMortale := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with liberalitasEstSpeciesIustitiae := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with prodigalitasGraviorAvaritia := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q115_a2 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q117_a5 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q119_a3 _ hB).2.1 trivial

end FormalSumma.Adjudicated.II_II_Q115_Q119_DeIustitia
