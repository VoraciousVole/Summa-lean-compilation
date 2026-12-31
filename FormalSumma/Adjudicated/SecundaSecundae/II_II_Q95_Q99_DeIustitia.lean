import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia

/-!
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Sortilegium", "ArsMagica", "TentatioDei", "Periurium", "Sacrilegium", "ActusPurus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "AnalogiaEntis", "MediumRei", "MediumRationis", "Consilium", "Virtus", "Vitium", "PeccatumMortale", "Persona", "Sacramentum", "Lex"]
@english_summary "Adjudicated formalization for ST II-II qq. 95-99 (De Iustitia / religio vices: divination, superstitious observances and magic, tempting God, perjury, and sacrilege), covering all 24 articles, explicit ImplicitPremises (IP-0951..IP-0955) integration without PhysicalCosmology dependence, and many-to-many Disputatio resolution theorems including all five non-bijective articles (II-II.q95.a5, II-II.q95.a6, II-II.q95.a8, II-II.q96.a4, II-II.q98.a4)."
-/
namespace FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Three general modes of divination distinguished by Aquinas (`II-II.q95.a3`). -/
inductive SpeciesDivinationisPrincipales where
  | invocatioDaemonum
  | observatioPassivaRerum
  | sortilegiumActivum
  deriving DecidableEq, Repr

/-- Threefold division of sortilege (`II-II.q95.a8`): divisive, consultative, and divinatory. -/
inductive GenusSortilegii where
  | divisivum
  | consultorium
  | divinatorium
  deriving DecidableEq, Repr

/-- Hierarchy of sacred things determining species and gravity of sacrilege (`II-II.q99.a3`). -/
inductive OrdoSacrorum where
  | personaSacra
  | locusSacer
  | resSacraSacramentum
  | resSacraVasaEtBona
  deriving DecidableEq, Repr

/-- Canonical locus carrier across `ST II-II, qq. 95-99`. -/
inductive LocusSuperstitionisEtIrreligionis where
  | praescientiaFuturorumContingentium
  | pactumDaemonumInSignisVanis
  | arsNotoriaEtObservantiae
  | suspensioVerborumSacrorum
  | tentatioDeiExplicitaEtImplicita
  | periuriumContemptusDei
  | officiumIudicisPublici
  | sacrilegiumContraRemSacram
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q95_a1 : ArticulusId := ⟨"II-II.q95.a1"⟩
def id_II_II_q95_a2 : ArticulusId := ⟨"II-II.q95.a2"⟩
def id_II_II_q95_a3 : ArticulusId := ⟨"II-II.q95.a3"⟩
def id_II_II_q95_a4 : ArticulusId := ⟨"II-II.q95.a4"⟩
def id_II_II_q95_a5 : ArticulusId := ⟨"II-II.q95.a5"⟩
def id_II_II_q95_a6 : ArticulusId := ⟨"II-II.q95.a6"⟩
def id_II_II_q95_a7 : ArticulusId := ⟨"II-II.q95.a7"⟩
def id_II_II_q95_a8 : ArticulusId := ⟨"II-II.q95.a8"⟩

def id_II_II_q96_a1 : ArticulusId := ⟨"II-II.q96.a1"⟩
def id_II_II_q96_a2 : ArticulusId := ⟨"II-II.q96.a2"⟩
def id_II_II_q96_a3 : ArticulusId := ⟨"II-II.q96.a3"⟩
def id_II_II_q96_a4 : ArticulusId := ⟨"II-II.q96.a4"⟩

def id_II_II_q97_a1 : ArticulusId := ⟨"II-II.q97.a1"⟩
def id_II_II_q97_a2 : ArticulusId := ⟨"II-II.q97.a2"⟩
def id_II_II_q97_a3 : ArticulusId := ⟨"II-II.q97.a3"⟩
def id_II_II_q97_a4 : ArticulusId := ⟨"II-II.q97.a4"⟩

def id_II_II_q98_a1 : ArticulusId := ⟨"II-II.q98.a1"⟩
def id_II_II_q98_a2 : ArticulusId := ⟨"II-II.q98.a2"⟩
def id_II_II_q98_a3 : ArticulusId := ⟨"II-II.q98.a3"⟩
def id_II_II_q98_a4 : ArticulusId := ⟨"II-II.q98.a4"⟩

def id_II_II_q99_a1 : ArticulusId := ⟨"II-II.q99.a1"⟩
def id_II_II_q99_a2 : ArticulusId := ⟨"II-II.q99.a2"⟩
def id_II_II_q99_a3 : ArticulusId := ⟨"II-II.q99.a3"⟩
def id_II_II_q99_a4 : ArticulusId := ⟨"II-II.q99.a4"⟩

def ratio_SuspensioVerborumExPietate : Ratio := ⟨"ex sola devotione et reverentia Dei sine vanitate"⟩
def ratio_ExOfficioIudicisPublici    : Ratio := ⟨"secundum officium personae publicae iudicis"⟩
def ratio_PersonaPrivata             : Ratio := ⟨"personaPrivata"⟩
def ratio_PersonaPublica             : Ratio := ⟨"personaPublica"⟩
def ratio_ExactorIuramenti           : Ratio := ⟨"exactorIuramenti"⟩

/-! ### Canonical Domain State (`II_II_Q95_Q99_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Sortilegium", "ArsMagica", "TentatioDei", "Periurium", "Sacrilegium"]
@english_summary "Open record state for ST II-II qq. 95-99 unifying explicit ImplicitPremises (IP-0951..IP-0955), Kernel interfaces, doctrinal propositions for all 24 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q95_Q99_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0951..IP-0955; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia.ImplicitPremisesII_II_Q95_Q99_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                    : OrdoModalis
  gradusPraescientiaePropriae    : GradusEntis
  causalitasSignorumDivinationis : CausalitasModus
  causalitasSacramentalis        : ModusCausalitatisSacramentalis
  qualSuspensioVerborum          : QualifiedPred LocusSuperstitionisEtIrreligionis Ratio
  statusTentantisDeum            : PerSeNotumStatus
  actusPeriurii                  : GenusActus
  distExactorIuramenti           : DistinctioReEtRatione Ratio
  lexOrdinisIudiciarii           : Lex LocusSuperstitionisEtIrreligionis
  analogiaSacrilegii             : AnalogiaEntis
  mediumPoenaeSacrilegii         : MediumVirtutis

  -- Core doctrinal state: Quaestio 95 (De Divinatione, aa. 1-8)
  -- a1: Whether divination is a sin
  divinatioEstPeccatum                       : Prop
  praescientiaFuturorumInSeipsisSoliDeo      : Prop
  coniecturaExCausisNaturalibusNonEstDivinatio : Prop
  omnisPraescientiaFuturiEstDivinatioIllicita : Prop
  -- a2: Whether divination is a species of superstition
  divinatioEstSpeciesSuperstitionis          : Prop
  usurpatioPraescientiaeDivinaePerPactum     : Prop
  divinatioNulloModoPertinetAdSuperstitionem : Prop
  -- a3: Species of divination
  divinatioHabetPluresSpecies                : Prop
  speciesDivinationisDistinctae              : SpeciesDivinationisPrincipales → Prop
  divinatioEstSpeciesIndivisibilis           : Prop
  -- a4: Divination by invoking demons
  divinatioPerInvocationemDaemonumIllicita   : Prop
  pactumEtFinisPerditionisInInvocatione      : Prop
  invocatioDaemonumProUtilitateLicita        : Prop
  -- a5 [NON-BIJ]: Divination by the stars
  praenotioEffectuumCorporeorumExAstrisLicita : Prop
  divinatioPerAstraCircaActusLiberosIllicita  : Prop
  corporaNonNecessitantLiberumArbitrium       : Prop
  astraNecessitantVoluntatemHumanam           : Prop
  -- a6 [NON-BIJ]: Divination by dreams
  divinatioPerSomniaExDaemoneVelVanaIllicita : Prop
  coniecturaMedicaEtRevelatioInSomniisLicita : Prop
  omnisObservatioSomniorumEstLicita          : Prop
  -- a7: Divination by auguries and omens
  auguriaEtOminaUtSignaFuturorumIllicita     : Prop
  signaNaturaliaExInstinctuAnimaliumLicita   : Prop
  auguriaSuntCausaePerSeFuturorum            : Prop
  -- a8 [NON-BIJ]: Divination by lots (sortilege)
  sortilegiumDivinatoriumEtEcclesiasticumIllicitum : Prop
  sortilegiumDivisivumInNecessitateLicitum   : Prop
  generaSortilegiiDistincta                  : GenusSortilegii → Prop
  sortilegiumSemperSimpliciterLicitum        : Prop

  -- Core doctrinal state: Quaestio 96 (De Observantiis Superstitiosis, aa. 1-4)
  -- a1: Magic art (ars notoria)
  arsNotoriaIllicitaEtInanis                 : Prop
  daemonesNonIlluminantIntellectumHumanum    : Prop
  arsNotoriaEstViaLicitaAdScientiam          : Prop
  -- a2: Observances directed to bodily alteration
  mediaNaturaliaEtSacramentaliaLicita        : Prop
  observantiaeSineVirtuteNaturaliIllicitae   : Prop
  characteresIgnotiHabentVirtutemNaturalem   : Prop
  -- a3: Observances for fortune-telling
  observantiaeFortuniorumIllicitae           : Prop
  electioTemporumExCausisNaturalibusLicita   : Prop
  observantiaeFortuniorumSuntScientiaNaturalis : Prop
  -- a4 [NON-BIJ]: Wearing sacred words at the neck
  suspensioVerborumCumVanitateIllicita       : Prop
  suspensioVerborumExPietateLicitaSecundumQuid : Prop
  suspensioVerborumCumCharacteribusVanisLicita : Prop

  -- Core doctrinal state: Quaestio 97 (De Tentatione Dei, aa. 1-4)
  -- a1: In what tempting God consists
  tentatioDeiExplicitaEtImplicita            : Prop
  tentareEstExperimentumSumere               : Prop
  tentatioDeiNonConsistitInFactis            : Prop
  -- a2: Whether tempting God is a sin
  tentareDeumEstPeccatum                     : Prop
  tentatioPresupponitDubitationem            : Prop
  probatioAdInstructionemAliorumLicita       : Prop
  tentareDeumExDubitationeEstLicitum         : Prop
  -- a3: Opposed to the virtue of religion
  tentatioDeiOpponiturVirtutiReligionis      : Prop
  finisReligionisEstReverentiaDei            : Prop
  tentatioDeiNulloModoOpponiturReligioni     : Prop
  -- a4: Comparison with superstition
  superstitioPerSeGraviorTentationeDei       : Prop
  errorProfexusContrarieDeoGraviorDubitatione : Prop
  tentatioDeiEstSemperGraviorSuperstitione   : Prop

  -- Core doctrinal state: Quaestio 98 (De Periurio, aa. 1-4)
  -- a1: Falsity required for perjury
  falsitasEstEssentialisPeriurio             : Prop
  actusMoralisSpeciemCapitAFinibus           : Prop
  periuriumPossibileSineFalsitate            : Prop
  -- a2: Whether all perjury is a sin
  periuriumSemperEstPeccatum                 : Prop
  periuriumImplicatContemptumDei             : Prop
  periuriumProBonoFideiLicet                 : Prop
  -- a3: Whether all perjury is a mortal sin
  periuriumExGenereSuoPeccatumMortale        : Prop
  ignorantiaInculpabilisExcusatAPeccatoMortali : Prop
  periuriumInReLevisSemperVeniale            : Prop
  -- a4 [NON-BIJ]: Demanding an oath of a perjurer
  personaPrivataSciensPeriuriumPeccat        : Prop
  personaPrivataIgnoransNonPeccat            : Prop
  personaPublicaExOfficioNonPeccat           : Prop
  personaPublicaExOfficioSemperPeccat        : Prop

  -- Core doctrinal state: Quaestio 99 (De Sacrilegio, aa. 1-4)
  -- a1: What sacrilege is
  sacrilegiumEstViolatioReiSacrae             : Prop
  sacrumEstDeputatumCultuiDivino             : Prop
  sacrilegiumNonEstViolatioReiSacrae          : Prop
  -- a2: Whether sacrilege is a special sin
  sacrilegiumEstSpecialePeccatumContraReligionem : Prop
  specialisRatioDeformitatisFacitSpecialePeccatum : Prop
  sacrilegiumNonEstSpecialePeccatum          : Prop
  -- a3: Species of sacrilege
  speciesSacrilegiiExRebusSacris             : Prop
  hierarchiaSacrorumDistincta                : OrdoSacrorum → Prop
  eucharistiaSupremaInterResSacras           : Prop
  sacrilegiumNonDividiturPerResSacras        : Prop
  -- a4: Punishment of sacrilege
  poenaSacrilegiiExAequalitateEtUtilitate    : Prop
  excommunicatioEtPoenaPecuniariaMedicina    : Prop
  poenaPecuniariaInSacrilegioSemperIniqua    : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra         : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 24 Articles) -/

def disputatio_q95_a1 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q95_a1 ∧
  M.numObiectiones id_II_II_q95_a1 = 3 ∧ M.numSedContra id_II_II_q95_a1 = 1 ∧ M.numResponsiones id_II_II_q95_a1 = 3 ∧
  M.resolvit id_II_II_q95_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q95_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q95_a1 3 3 .refutedPremise

def disputatio_q95_a2 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q95_a2 ∧
  M.numObiectiones id_II_II_q95_a2 = 3 ∧ M.numSedContra id_II_II_q95_a2 = 1 ∧ M.numResponsiones id_II_II_q95_a2 = 3 ∧
  M.resolvit id_II_II_q95_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q95_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q95_a2 3 3 .refutedPremise

def disputatio_q95_a3 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q95_a3 ∧
  M.numObiectiones id_II_II_q95_a3 = 3 ∧ M.numSedContra id_II_II_q95_a3 = 1 ∧ M.numResponsiones id_II_II_q95_a3 = 3 ∧
  M.resolvit id_II_II_q95_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q95_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q95_a3 3 3 .refutedPremise

def disputatio_q95_a4 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q95_a4 ∧
  M.numObiectiones id_II_II_q95_a4 = 3 ∧ M.numSedContra id_II_II_q95_a4 = 1 ∧ M.numResponsiones id_II_II_q95_a4 = 3 ∧
  M.resolvit id_II_II_q95_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q95_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q95_a4 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q95.a5` (3 OBJ, 1 SC, 1 RES; `RES_1 -> OBJ_2`, `DirectResp: OBJ_1, OBJ_3`). -/
def disputatio_q95_a5 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q95_a5 ∧
  M.numObiectiones id_II_II_q95_a5 = 3 ∧ M.numSedContra id_II_II_q95_a5 = 1 ∧ M.numResponsiones id_II_II_q95_a5 = 1 ∧
  M.resolvit id_II_II_q95_a5 1 2 .distinguishedSecundumQuid ∧
  M.directeResponsus id_II_II_q95_a5 1 ∧
  M.directeResponsus id_II_II_q95_a5 3

/-- Non-bijective Disputatio predicate for `II-II.q95.a6` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q95_a6 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q95_a6 ∧
  M.numObiectiones id_II_II_q95_a6 = 3 ∧ M.numSedContra id_II_II_q95_a6 = 1 ∧ M.numResponsiones id_II_II_q95_a6 = 0 ∧
  M.directeResponsus id_II_II_q95_a6 1 ∧
  M.directeResponsus id_II_II_q95_a6 2 ∧
  M.directeResponsus id_II_II_q95_a6 3

def disputatio_q95_a7 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q95_a7 ∧
  M.numObiectiones id_II_II_q95_a7 = 3 ∧ M.numSedContra id_II_II_q95_a7 = 1 ∧ M.numResponsiones id_II_II_q95_a7 = 3 ∧
  M.resolvit id_II_II_q95_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q95_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q95_a7 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q95.a8` (3 OBJ, 1 SC, 1 RES; `RES_1 -> OBJ_3`, `DirectResp: OBJ_1, OBJ_2`). -/
def disputatio_q95_a8 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q95_a8 ∧
  M.numObiectiones id_II_II_q95_a8 = 3 ∧ M.numSedContra id_II_II_q95_a8 = 1 ∧ M.numResponsiones id_II_II_q95_a8 = 1 ∧
  M.resolvit id_II_II_q95_a8 1 3 .refutedPremise ∧
  M.directeResponsus id_II_II_q95_a8 1 ∧
  M.directeResponsus id_II_II_q95_a8 2

def disputatio_q96_a1 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q96_a1 ∧
  M.numObiectiones id_II_II_q96_a1 = 3 ∧ M.numSedContra id_II_II_q96_a1 = 1 ∧ M.numResponsiones id_II_II_q96_a1 = 3 ∧
  M.resolvit id_II_II_q96_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q96_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q96_a1 3 3 .refutedPremise

def disputatio_q96_a2 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q96_a2 ∧
  M.numObiectiones id_II_II_q96_a2 = 3 ∧ M.numSedContra id_II_II_q96_a2 = 1 ∧ M.numResponsiones id_II_II_q96_a2 = 3 ∧
  M.resolvit id_II_II_q96_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q96_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q96_a2 3 3 .refutedPremise

def disputatio_q96_a3 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q96_a3 ∧
  M.numObiectiones id_II_II_q96_a3 = 3 ∧ M.numSedContra id_II_II_q96_a3 = 1 ∧ M.numResponsiones id_II_II_q96_a3 = 3 ∧
  M.resolvit id_II_II_q96_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q96_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q96_a3 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q96.a4` (3 OBJ, 1 SC, 4 RES; `RES_4 -> SC_1 : QUALIFIED_SED_CONTRA`). -/
def disputatio_q96_a4 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q96_a4 ∧
  M.numObiectiones id_II_II_q96_a4 = 3 ∧ M.numSedContra id_II_II_q96_a4 = 1 ∧ M.numResponsiones id_II_II_q96_a4 = 4 ∧
  M.resolvit id_II_II_q96_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q96_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q96_a4 3 3 .refutedPremise ∧
  M.resolvitSedContra id_II_II_q96_a4 4 1 .qualifiedSedContra

def disputatio_q97_a1 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q97_a1 ∧
  M.numObiectiones id_II_II_q97_a1 = 3 ∧ M.numSedContra id_II_II_q97_a1 = 1 ∧ M.numResponsiones id_II_II_q97_a1 = 3 ∧
  M.resolvit id_II_II_q97_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q97_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q97_a1 3 3 .refutedPremise

def disputatio_q97_a2 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q97_a2 ∧
  M.numObiectiones id_II_II_q97_a2 = 3 ∧ M.numSedContra id_II_II_q97_a2 = 1 ∧ M.numResponsiones id_II_II_q97_a2 = 3 ∧
  M.resolvit id_II_II_q97_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q97_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q97_a2 3 3 .distinguishedSecundumQuid

def disputatio_q97_a3 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q97_a3 ∧
  M.numObiectiones id_II_II_q97_a3 = 3 ∧ M.numSedContra id_II_II_q97_a3 = 1 ∧ M.numResponsiones id_II_II_q97_a3 = 3 ∧
  M.resolvit id_II_II_q97_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q97_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q97_a3 3 3 .distinguishedSecundumQuid

def disputatio_q97_a4 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q97_a4 ∧
  M.numObiectiones id_II_II_q97_a4 = 3 ∧ M.numSedContra id_II_II_q97_a4 = 1 ∧ M.numResponsiones id_II_II_q97_a4 = 3 ∧
  M.resolvit id_II_II_q97_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q97_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q97_a4 3 3 .refutedPremise

def disputatio_q98_a1 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q98_a1 ∧
  M.numObiectiones id_II_II_q98_a1 = 3 ∧ M.numSedContra id_II_II_q98_a1 = 1 ∧ M.numResponsiones id_II_II_q98_a1 = 3 ∧
  M.resolvit id_II_II_q98_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q98_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q98_a1 3 3 .refutedPremise

def disputatio_q98_a2 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q98_a2 ∧
  M.numObiectiones id_II_II_q98_a2 = 4 ∧ M.numSedContra id_II_II_q98_a2 = 1 ∧ M.numResponsiones id_II_II_q98_a2 = 4 ∧
  M.resolvit id_II_II_q98_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q98_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q98_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q98_a2 4 4 .refutedPremise

def disputatio_q98_a3 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q98_a3 ∧
  M.numObiectiones id_II_II_q98_a3 = 3 ∧ M.numSedContra id_II_II_q98_a3 = 1 ∧ M.numResponsiones id_II_II_q98_a3 = 3 ∧
  M.resolvit id_II_II_q98_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q98_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q98_a3 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q98.a4` (3 OBJ, 1 SC, 4 RES; `RES_4 -> SC_1 : QUALIFIED_SED_CONTRA`). -/
def disputatio_q98_a4 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q98_a4 ∧
  M.numObiectiones id_II_II_q98_a4 = 3 ∧ M.numSedContra id_II_II_q98_a4 = 1 ∧ M.numResponsiones id_II_II_q98_a4 = 4 ∧
  M.resolvit id_II_II_q98_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q98_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q98_a4 3 3 .refutedPremise ∧
  M.resolvitSedContra id_II_II_q98_a4 4 1 .qualifiedSedContra

def disputatio_q99_a1 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q99_a1 ∧
  M.numObiectiones id_II_II_q99_a1 = 3 ∧ M.numSedContra id_II_II_q99_a1 = 1 ∧ M.numResponsiones id_II_II_q99_a1 = 3 ∧
  M.resolvit id_II_II_q99_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q99_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q99_a1 3 3 .refutedPremise

def disputatio_q99_a2 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q99_a2 ∧
  M.numObiectiones id_II_II_q99_a2 = 3 ∧ M.numSedContra id_II_II_q99_a2 = 1 ∧ M.numResponsiones id_II_II_q99_a2 = 3 ∧
  M.resolvit id_II_II_q99_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q99_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q99_a2 3 3 .refutedPremise

def disputatio_q99_a3 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q99_a3 ∧
  M.numObiectiones id_II_II_q99_a3 = 3 ∧ M.numSedContra id_II_II_q99_a3 = 1 ∧ M.numResponsiones id_II_II_q99_a3 = 3 ∧
  M.resolvit id_II_II_q99_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q99_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q99_a3 3 3 .distinguishedSecundumQuid

def disputatio_q99_a4 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q99_a4 ∧
  M.numObiectiones id_II_II_q99_a4 = 3 ∧ M.numSedContra id_II_II_q99_a4 = 1 ∧ M.numResponsiones id_II_II_q99_a4 = 3 ∧
  M.resolvit id_II_II_q99_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q99_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q99_a4 3 3 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-0951..IP-0955 conjunction for `II_II_Q95_Q99_DeIustitia`. -/
def body_implicit_premises (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
  M.ip.ip_0952_causalitas_naturalis_et_pactum_significationum ∧
  M.ip.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis ∧
  M.ip.ip_0954_periurium_contemptus_Dei_et_officium_publicum ∧
  M.ip.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis

/-- Core doctrinal conjunction for `ST II-II, q. 95` (aa. 1-8: De Divinatione). -/
def body_q95 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  -- q95.a1: Divination is a sin
  (M.divinatioEstPeccatum ∧
   M.praescientiaFuturorumInSeipsisSoliDeo ∧
   M.coniecturaExCausisNaturalibusNonEstDivinatio ∧
   ¬ M.omnisPraescientiaFuturiEstDivinatioIllicita ∧
   M.gradusPraescientiaePropriae = .actusPurusDeus ∧
   M.causalitasSignorumDivinationis = .perAccidens) ∧
  -- q95.a2: Divination is a species of superstition
  (M.divinatioEstSpeciesSuperstitionis ∧
   M.usurpatioPraescientiaeDivinaePerPactum ∧
   ¬ M.divinatioNulloModoPertinetAdSuperstitionem) ∧
  -- q95.a3: Three principal species of divination
  (M.divinatioHabetPluresSpecies ∧
   M.speciesDivinationisDistinctae .invocatioDaemonum ∧
   M.speciesDivinationisDistinctae .observatioPassivaRerum ∧
   M.speciesDivinationisDistinctae .sortilegiumActivum ∧
   ¬ M.divinatioEstSpeciesIndivisibilis) ∧
  -- q95.a4: Divination by invoking demons is unlawful
  (M.divinatioPerInvocationemDaemonumIllicita ∧
   M.pactumEtFinisPerditionisInInvocatione ∧
   ¬ M.invocatioDaemonumProUtilitateLicita) ∧
  -- q95.a5 [NON-BIJ]: Divination by the stars
  (M.praenotioEffectuumCorporeorumExAstrisLicita ∧
   M.divinatioPerAstraCircaActusLiberosIllicita ∧
   M.corporaNonNecessitantLiberumArbitrium ∧
   ¬ M.astraNecessitantVoluntatemHumanam) ∧
  -- q95.a6 [NON-BIJ]: Divination by dreams
  (M.divinatioPerSomniaExDaemoneVelVanaIllicita ∧
   M.coniecturaMedicaEtRevelatioInSomniisLicita ∧
   ¬ M.omnisObservatioSomniorumEstLicita) ∧
  -- q95.a7: Divination by auguries and omens
  (M.auguriaEtOminaUtSignaFuturorumIllicita ∧
   M.signaNaturaliaExInstinctuAnimaliumLicita ∧
   ¬ M.auguriaSuntCausaePerSeFuturorum) ∧
  -- q95.a8 [NON-BIJ]: Divination by drawing lots
  (M.sortilegiumDivinatoriumEtEcclesiasticumIllicitum ∧
   M.sortilegiumDivisivumInNecessitateLicitum ∧
   M.generaSortilegiiDistincta .divisivum ∧
   M.generaSortilegiiDistincta .consultorium ∧
   M.generaSortilegiiDistincta .divinatorium ∧
   ¬ M.sortilegiumSemperSimpliciterLicitum)

/-- Core doctrinal conjunction for `ST II-II, q. 96` (aa. 1-4: De Observantiis Superstitiosis). -/
def body_q96 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  -- q96.a1: Magic art (ars notoria)
  (M.arsNotoriaIllicitaEtInanis ∧
   M.daemonesNonIlluminantIntellectumHumanum ∧
   ¬ M.arsNotoriaEstViaLicitaAdScientiam) ∧
  -- q96.a2: Observances directed to bodily alteration
  (M.mediaNaturaliaEtSacramentaliaLicita ∧
   M.observantiaeSineVirtuteNaturaliIllicitae ∧
   ¬ M.characteresIgnotiHabentVirtutemNaturalem ∧
   M.causalitasSacramentalis = .causaInstrumentalis) ∧
  -- q96.a3: Observances for fortune-telling
  (M.observantiaeFortuniorumIllicitae ∧
   M.electioTemporumExCausisNaturalibusLicita ∧
   ¬ M.observantiaeFortuniorumSuntScientiaNaturalis) ∧
  -- q96.a4 [NON-BIJ]: Wearing sacred words at the neck
  (M.suspensioVerborumCumVanitateIllicita ∧
   M.suspensioVerborumExPietateLicitaSecundumQuid ∧
   ¬ M.suspensioVerborumCumCharacteribusVanisLicita ∧
   ¬ M.qualSuspensioVerborum.simpliciter .suspensioVerborumSacrorum ∧
   M.qualSuspensioVerborum.secundumQuid ratio_SuspensioVerborumExPietate .suspensioVerborumSacrorum)

/-- Core doctrinal conjunction for `ST II-II, q. 97` (aa. 1-4: De Tentatione Dei). -/
def body_q97 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  -- q97.a1: What tempting God consists in
  (M.tentatioDeiExplicitaEtImplicita ∧
   M.tentareEstExperimentumSumere ∧
   ¬ M.tentatioDeiNonConsistitInFactis) ∧
  -- q97.a2: Whether tempting God is a sin
  (M.tentareDeumEstPeccatum ∧
   M.tentatioPresupponitDubitationem ∧
   M.probatioAdInstructionemAliorumLicita ∧
   ¬ M.tentareDeumExDubitationeEstLicitum ∧
   M.statusTentantisDeum.quoadSe ∧
   ¬ M.statusTentantisDeum.quoadNos ∧
   M.ordoModalis.conveniens M.probatioAdInstructionemAliorumLicita ∧
   ¬ M.ordoModalis.necessariumAbsolute M.probatioAdInstructionemAliorumLicita) ∧
  -- q97.a3: Opposed to the virtue of religion
  (M.tentatioDeiOpponiturVirtutiReligionis ∧
   M.finisReligionisEstReverentiaDei ∧
   ¬ M.tentatioDeiNulloModoOpponiturReligioni) ∧
  -- q97.a4: Graver sin comparison with superstition
  (M.superstitioPerSeGraviorTentationeDei ∧
   M.errorProfexusContrarieDeoGraviorDubitatione ∧
   ¬ M.tentatioDeiEstSemperGraviorSuperstitione)

/-- Core doctrinal conjunction for `ST II-II, q. 98` (aa. 1-4: De Periurio). -/
def body_q98 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  -- q98.a1: Falsity required for perjury
  (M.falsitasEstEssentialisPeriurio ∧
   M.actusMoralisSpeciemCapitAFinibus ∧
   ¬ M.periuriumPossibileSineFalsitate) ∧
  -- q98.a2: All perjury is sinful
  (M.periuriumSemperEstPeccatum ∧
   M.periuriumImplicatContemptumDei ∧
   ¬ M.periuriumProBonoFideiLicet) ∧
  -- q98.a3: Perjury is a mortal sin ex genere suo
  (M.periuriumExGenereSuoPeccatumMortale ∧
   M.ignorantiaInculpabilisExcusatAPeccatoMortali ∧
   ¬ M.periuriumInReLevisSemperVeniale ∧
   M.actusPeriurii = .actusHumanus) ∧
  -- q98.a4 [NON-BIJ]: Demanding an oath of a perjurer
  (M.personaPrivataSciensPeriuriumPeccat ∧
   M.personaPrivataIgnoransNonPeccat ∧
   M.personaPublicaExOfficioNonPeccat ∧
   ¬ M.personaPublicaExOfficioSemperPeccat ∧
   M.distExactorIuramenti.idemRe ratio_ExactorIuramenti ratio_ExactorIuramenti ∧
   M.distExactorIuramenti.differensRatione ratio_PersonaPrivata ratio_PersonaPublica ∧
   estLexVera M.lexOrdinisIudiciarii ∧
   M.lexOrdinisIudiciarii.praecipit .officiumIudicisPublici)

/-- Core doctrinal conjunction for `ST II-II, q. 99` (aa. 1-4: De Sacrilegio). -/
def body_q99 (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  -- q99.a1: What sacrilege is
  (M.sacrilegiumEstViolatioReiSacrae ∧
   M.sacrumEstDeputatumCultuiDivino ∧
   ¬ M.sacrilegiumNonEstViolatioReiSacrae ∧
   M.analogiaSacrilegii = .analogiaAttributionis) ∧
  -- q99.a2: Sacrilege is a special sin
  (M.sacrilegiumEstSpecialePeccatumContraReligionem ∧
   M.specialisRatioDeformitatisFacitSpecialePeccatum ∧
   ¬ M.sacrilegiumNonEstSpecialePeccatum) ∧
  -- q99.a3: Species of sacrilege
  (M.speciesSacrilegiiExRebusSacris ∧
   M.hierarchiaSacrorumDistincta .personaSacra ∧
   M.hierarchiaSacrorumDistincta .locusSacer ∧
   M.hierarchiaSacrorumDistincta .resSacraSacramentum ∧
   M.hierarchiaSacrorumDistincta .resSacraVasaEtBona ∧
   M.eucharistiaSupremaInterResSacras ∧
   ¬ M.sacrilegiumNonDividiturPerResSacras) ∧
  -- q99.a4: Punishment of sacrilege
  (M.poenaSacrilegiiExAequalitateEtUtilitate ∧
   M.excommunicatioEtPoenaPecuniariaMedicina ∧
   ¬ M.poenaPecuniariaInSacrilegioSemperIniqua ∧
   M.mediumPoenaeSacrilegii = .mediumRei)

/-- Conjunction of all 24 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  disputatio_q95_a1 M ∧ disputatio_q95_a2 M ∧ disputatio_q95_a3 M ∧ disputatio_q95_a4 M ∧
  disputatio_q95_a5 M ∧ disputatio_q95_a6 M ∧ disputatio_q95_a7 M ∧ disputatio_q95_a8 M ∧
  disputatio_q96_a1 M ∧ disputatio_q96_a2 M ∧ disputatio_q96_a3 M ∧ disputatio_q96_a4 M ∧
  disputatio_q97_a1 M ∧ disputatio_q97_a2 M ∧ disputatio_q97_a3 M ∧ disputatio_q97_a4 M ∧
  disputatio_q98_a1 M ∧ disputatio_q98_a2 M ∧ disputatio_q98_a3 M ∧ disputatio_q98_a4 M ∧
  disputatio_q99_a1 M ∧ disputatio_q99_a2 M ∧ disputatio_q99_a3 M ∧ disputatio_q99_a4 M

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 95-99, explicitly integrating ImplicitPremises IP-0951..IP-0955 and all 24 Disputatio graphs (including all five non-bijective articles II-II.q95.a5, II-II.q95.a6, II-II.q95.a8, II-II.q96.a4, II-II.q98.a4) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  body_implicit_premises M ∧
  body_q95 M ∧
  body_q96 M ∧
  body_q97 M ∧
  body_q98 M ∧
  body_q99 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 24 Articles) -/

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "ActusPurus", "PerSe", "PerAccidens"]
@english_summary "Divination is a sin because foreknowledge of unactualized future contingents in themselves belongs exclusively to God (ActusPurus), whereas lawful conjecture from natural causes is not divination (IP-0951)."
-/
theorem thm_II_II_q95_a1 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.divinatioEstPeccatum ∧
    M.praescientiaFuturorumInSeipsisSoliDeo ∧
    M.coniecturaExCausisNaturalibusNonEstDivinatio ∧
    ¬ M.omnisPraescientiaFuturiEstDivinatioIllicita ∧
    M.gradusPraescientiaePropriae = .actusPurusDeus ∧
    M.causalitasSignorumDivinationis = .perAccidens ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, h5, h6, (M.ip.bridge_ip_0951_praescientia_et_causalitas hip1).2⟩

/--
@provenance st_id="II-II.q95.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Vitium"]
@english_summary "Divination is a species of superstition because it usurps divine foreknowledge by explicit or implicit demonic pact, thereby offering divine honor to a creature (IP-0951)."
-/
theorem thm_II_II_q95_a2 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.divinatioEstSpeciesSuperstitionis ∧
    M.usurpatioPraescientiaeDivinaePerPactum ∧
    ¬ M.divinatioNulloModoPertinetAdSuperstitionem := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3⟩

/--
@provenance st_id="II-II.q95.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Sortilegium", "Superstitio"]
@english_summary "Divination divides into three principal kinds according to how demonic foreknowledge is sought: open invocation of demons, passive observation of things, and active inquiry by sortilege (IP-0951)."
-/
theorem thm_II_II_q95_a3 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.divinatioHabetPluresSpecies ∧
    M.speciesDivinationisDistinctae .invocatioDaemonum ∧
    M.speciesDivinationisDistinctae .observatioPassivaRerum ∧
    M.speciesDivinationisDistinctae .sortilegiumActivum ∧
    ¬ M.divinatioEstSpeciesIndivisibilis := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q95.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Vitium"]
@english_summary "All divination by invoking demons is unlawful both from its evil principle (demonic compact and fellowship) and its evil end (the demon's intention of human perdition) (IP-0951)."
-/
theorem thm_II_II_q95_a4 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.divinatioPerInvocationemDaemonumIllicita ∧
    M.pactumEtFinisPerditionisInInvocatione ∧
    ¬ M.invocatioDaemonumProUtilitateLicita := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3⟩

/--
@provenance st_id="II-II.q95.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "CorpusCaeleste", "PerSe", "PerAccidens"]
@english_summary "Non-bijective Disputatio theorem for II-II.q95.a5: predicting bodily or meteorological effects from natural observation of stars is lawful, whereas astrological divination of free human acts or fortuitous events is superstitious and unlawful because bodies cannot necessitate free will (IP-0951, PhysicalCosmology-invariant)."
-/
theorem thm_II_II_q95_a5 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.praenotioEffectuumCorporeorumExAstrisLicita ∧
    M.divinatioPerAstraCircaActusLiberosIllicita ∧
    M.corporaNonNecessitantLiberumArbitrium ∧
    ¬ M.astraNecessitantVoluntatemHumanam := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, _, ⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4⟩

/--
@provenance st_id="II-II.q95.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "PerAccidens"]
@english_summary "Non-bijective Disputatio theorem for II-II.q95.a6: using dreams caused by demons or vain observation to foretell future contingents is superstitious and unlawful, whereas medical conjecture from bodily dispositions and authentic divine revelation are lawful (IP-0951, PhysicalCosmology-invariant)."
-/
theorem thm_II_II_q95_a6 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.divinatioPerSomniaExDaemoneVelVanaIllicita ∧
    M.coniecturaMedicaEtRevelatioInSomniisLicita ∧
    ¬ M.omnisObservatioSomniorumEstLicita := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, _, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3⟩

/--
@provenance st_id="II-II.q95.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "PerSe", "PerAccidens"]
@english_summary "Observing auguries, omens, sneezes, or chance encounters as signs of future human contingents is superstitious and unlawful since they are not per se causes, whereas reading natural animal instincts for weather is lawful (IP-0951)."
-/
theorem thm_II_II_q95_a7 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.auguriaEtOminaUtSignaFuturorumIllicita ∧
    M.signaNaturaliaExInstinctuAnimaliumLicita ∧
    ¬ M.auguriaSuntCausaePerSeFuturorum := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, _, _, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3⟩

/--
@provenance st_id="II-II.q95.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sortilegium", "Divinatio", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q95.a8: divinatory sortilege and ecclesiastical lot-casting are unlawful, while divisive sortilege for dividing goods is lawful only in urgent necessity with due reverence (IP-0951)."
-/
theorem thm_II_II_q95_a8 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0951_praescientia_contingentium_et_signa_vana ∧
    M.sortilegiumDivinatoriumEtEcclesiasticumIllicitum ∧
    M.sortilegiumDivisivumInNecessitateLicitum ∧
    M.generaSortilegiiDistincta .divisivum ∧
    M.generaSortilegiiDistincta .consultorium ∧
    M.generaSortilegiiDistincta .divinatorium ∧
    ¬ M.sortilegiumSemperSimpliciterLicitum := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, _, _, _, _, ⟨h1, h2, h3, h4, h5, h6⟩⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, h5, h6⟩

/--
@provenance st_id="II-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArsMagica", "Superstitio", "Ratio"]
@english_summary "The observances of the magic art (ars notoria) are both unlawful—as relying on vain signs functioning by demonic compact—and futile, since demons cannot directly enlighten the human intellect (IP-0952)."
-/
theorem thm_II_II_q96_a1 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0952_causalitas_naturalis_et_pactum_significationum ∧
    M.arsNotoriaIllicitaEtInanis ∧
    M.daemonesNonIlluminantIntellectumHumanum ∧
    ¬ M.arsNotoriaEstViaLicitaAdScientiam := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q96.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArsMagica", "Sacramentum", "CausaInstrumentalis", "PerSe"]
@english_summary "Observances directed to altering bodies (such as healing) are lawful when using connatural physical causes or divinely instituted sacraments, whereas unknown characters and vain words lacking natural or divine efficacy are unlawful (IP-0952)."
-/
theorem thm_II_II_q96_a2 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0952_causalitas_naturalis_et_pactum_significationum ∧
    M.mediaNaturaliaEtSacramentaliaLicita ∧
    M.observantiaeSineVirtuteNaturaliIllicitae ∧
    ¬ M.characteresIgnotiHabentVirtutemNaturalem ∧
    M.causalitasSacramentalis = .causaInstrumentalis ∧
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis) := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, ⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4, (M.ip.bridge_ip_0952_signa_sacra_et_magia hip2).1⟩

/--
@provenance st_id="II-II.q96.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superstitio", "PerAccidens", "Ratio"]
@english_summary "Observances used to prognosticate good or ill fortune (such as lucky days or chance encounters) are vain and superstitious signs grounded in demonic compact, unlike choosing times for physical natural causes (IP-0952)."
-/
theorem thm_II_II_q96_a3 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0952_causalitas_naturalis_et_pactum_significationum ∧
    M.observantiaeFortuniorumIllicitae ∧
    M.electioTemporumExCausisNaturalibusLicita ∧
    ¬ M.observantiaeFortuniorumSuntScientiaNaturalis := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q96.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Non-bijective Disputatio theorem for II-II.q96.a4 (with RES_4 qualifying SC_1): wearing divine words at the neck is unlawful when mixed with unknown names, vain characters, or superstitious trust, but lawful secundum quid out of pure pious reverence for God (IP-0952)."
-/
theorem thm_II_II_q96_a4 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0952_causalitas_naturalis_et_pactum_significationum ∧
    M.suspensioVerborumCumVanitateIllicita ∧
    M.suspensioVerborumExPietateLicitaSecundumQuid ∧
    ¬ M.suspensioVerborumCumCharacteribusVanisLicita ∧
    ¬ M.qualSuspensioVerborum.simpliciter .suspensioVerborumSacrorum ∧
    M.qualSuspensioVerborum.secundumQuid ratio_SuspensioVerborumExPietate .suspensioVerborumSacrorum ∧
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter (Ratio.mk "suspensioVerborumSacrorum") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "suspensioVerborumSacrorum")) := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5⟩⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4, h5, (M.ip.bridge_ip_0952_signa_sacra_et_magia hip2).2⟩

/--
@provenance st_id="II-II.q97.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TentatioDei", "Consilium", "Ratio"]
@english_summary "To tempt is to put someone to the test; man tempts God either explicitly by words or deeds intended to test divine power, wisdom, or goodness, or implicitly by neglecting ordinary prudential means (IP-0953)."
-/
theorem thm_II_II_q97_a1 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis ∧
    M.tentatioDeiExplicitaEtImplicita ∧
    M.tentareEstExperimentumSumere ∧
    ¬ M.tentatioDeiNonConsistitInFactis := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q97.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TentatioDei", "QuoadSe", "QuoadNos", "Conveniens"]
@english_summary "Tempting God is always a sin insofar as it presupposes ignorance or doubt of divine perfection, whereas requesting a divine sign purely for the instruction of others by pious inspiration is lawful (IP-0953)."
-/
theorem thm_II_II_q97_a2 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis ∧
    M.tentareDeumEstPeccatum ∧
    M.tentatioPresupponitDubitationem ∧
    M.probatioAdInstructionemAliorumLicita ∧
    ¬ M.tentareDeumExDubitationeEstLicitum ∧
    M.statusTentantisDeum.quoadSe ∧
    ¬ M.statusTentantisDeum.quoadNos ∧
    M.ordoModalis.conveniens M.probatioAdInstructionemAliorumLicita ∧
    M.ordoModalis.possibile M.probatioAdInstructionemAliorumLicita ∧
    ¬ M.ordoModalis.necessariumAbsolute M.probatioAdInstructionemAliorumLicita := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3, h4, h5, h6, h7, M.ordoModalis.conv_impl_poss _ h7, h8⟩

/--
@provenance st_id="II-II.q97.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TentatioDei", "Virtus", "Vitium"]
@english_summary "Tempting God is directly opposed to the virtue of religion as a species of irreligion, because the end of religion is reverence toward God, which testing God out of doubt directly violates (IP-0953)."
-/
theorem thm_II_II_q97_a3 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis ∧
    M.tentatioDeiOpponiturVirtutiReligionis ∧
    M.finisReligionisEstReverentiaDei ∧
    ¬ M.tentatioDeiNulloModoOpponiturReligioni := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q97.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TentatioDei", "Superstitio", "PerSe"]
@english_summary "Superstition is per se a graver sin than tempting God, because superstition professes an error contrary to divine excellence by deed whereas tempting God expresses doubt of divine excellence (IP-0953)."
-/
theorem thm_II_II_q97_a4 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0953_tentatio_ex_dubitatione_et_gradus_irreligionis ∧
    M.superstitioPerSeGraviorTentationeDei ∧
    M.errorProfexusContrarieDeoGraviorDubitatione ∧
    ¬ M.tentatioDeiEstSemperGraviorSuperstitione := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, _, _, ⟨h1, h2, h3⟩⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "Ratio", "Vitium"]
@english_summary "Falsity is essential to perjury because moral acts take their species from their end, and the end of an oath is confirming a true assertion by divine witness (IP-0954)."
-/
theorem thm_II_II_q98_a1 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0954_periurium_contemptus_Dei_et_officium_publicum ∧
    M.falsitasEstEssentialisPeriurio ∧
    M.actusMoralisSpeciemCapitAFinibus ∧
    ¬ M.periuriumPossibileSineFalsitate := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q98.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "Vitium", "PeccatumMortale"]
@english_summary "All perjury is sinful because calling God to witness a falsehood implies contempt of God, imputing either ignorance or complicity in untruth to divine truth (IP-0954)."
-/
theorem thm_II_II_q98_a2 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0954_periurium_contemptus_Dei_et_officium_publicum ∧
    M.periuriumSemperEstPeccatum ∧
    M.periuriumImplicatContemptumDei ∧
    ¬ M.periuriumProBonoFideiLicet := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q98.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "PeccatumMortale", "ActusHumanus", "ActusHominis"]
@english_summary "Deliberate perjury is of its genus (ex genere suo) a mortal sin because it implies contempt of God, even in trivial or jocose matters, though inculpable lack of advertence excuses from mortal guilt per accidens (IP-0954)."
-/
theorem thm_II_II_q98_a3 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0954_periurium_contemptus_Dei_et_officium_publicum ∧
    M.periuriumExGenereSuoPeccatumMortale ∧
    M.ignorantiaInculpabilisExcusatAPeccatoMortali ∧
    ¬ M.periuriumInReLevisSemperVeniale ∧
    M.actusPeriurii = .actusHumanus ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, _, ⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3, h4, (M.ip.bridge_ip_0954_periurium_et_officium hip4).1⟩

/--
@provenance st_id="II-II.q98.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "Persona", "Lex", "IdemRe", "DifferensRatione"]
@english_summary "Non-bijective Disputatio theorem for II-II.q98.a4 (with RES_4 qualifying SC_1): a private person demanding an oath sins if knowing the swearer will perjure himself and is excused if ignorant, whereas a public judge acting ex officio at legal instance does not sin (IP-0954)."
-/
theorem thm_II_II_q98_a4 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0954_periurium_contemptus_Dei_et_officium_publicum ∧
    M.personaPrivataSciensPeriuriumPeccat ∧
    M.personaPrivataIgnoransNonPeccat ∧
    M.personaPublicaExOfficioNonPeccat ∧
    ¬ M.personaPublicaExOfficioSemperPeccat ∧
    M.distExactorIuramenti.idemRe ratio_ExactorIuramenti ratio_ExactorIuramenti ∧
    M.distExactorIuramenti.differensRatione ratio_PersonaPrivata ratio_PersonaPublica ∧
    M.lexOrdinisIudiciarii.estOrdinatioRationis ∧
    M.lexOrdinisIudiciarii.adBonumCommune ∧
    M.lexOrdinisIudiciarii.aCuraCommunitatis ∧
    M.lexOrdinisIudiciarii.promulgatio ∧
    M.lexOrdinisIudiciarii.praecipit .officiumIudicisPublici := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩⟩, _⟩
  have hLex := (M.ip.bridge_ip_0954_periurium_et_officium hip4).2.2 M.lexOrdinisIudiciarii h7
  exact ⟨hip4, h1, h2, h3, h4, h5, h6, hLex.1, hLex.2.1, hLex.2.2.1, hLex.2.2.2, h8⟩

/--
@provenance st_id="II-II.q99.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrilegium", "AnalogiaEntis", "Virtus"]
@english_summary "Sacrilege is the violation of a sacred thing: things become sacred by deputation to divine worship (analogia attributionis), so irreverence toward them redounds as injury to God (IP-0955)."
-/
theorem thm_II_II_q99_a1 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis ∧
    M.sacrilegiumEstViolatioReiSacrae ∧
    M.sacrumEstDeputatumCultuiDivino ∧
    ¬ M.sacrilegiumNonEstViolatioReiSacrae ∧
    M.analogiaSacrilegii = .analogiaAttributionis ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, (M.ip.bridge_ip_0955_sacrilegium_et_analogia hip5).1⟩

/--
@provenance st_id="II-II.q99.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrilegium", "Vitium", "Ratio"]
@english_summary "Sacrilege is a special sin opposed to religion because violating a thing deputed to divine worship introduces a special deformity of irreverence toward God (IP-0955)."
-/
theorem thm_II_II_q99_a2 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis ∧
    M.sacrilegiumEstSpecialePeccatumContraReligionem ∧
    M.specialisRatioDeformitatisFacitSpecialePeccatum ∧
    ¬ M.sacrilegiumNonEstSpecialePeccatum := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3⟩

/--
@provenance st_id="II-II.q99.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrilegium", "Persona", "Sacramentum"]
@english_summary "The species of sacrilege are distinguished according to the hierarchy of sacred things: sacred persons outrank sacred places, and among sacred things the sacraments (chiefly the Eucharist) rank supreme above vessels and goods (IP-0955)."
-/
theorem thm_II_II_q99_a3 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis ∧
    M.speciesSacrilegiiExRebusSacris ∧
    M.hierarchiaSacrorumDistincta .personaSacra ∧
    M.hierarchiaSacrorumDistincta .locusSacer ∧
    M.hierarchiaSacrorumDistincta .resSacraSacramentum ∧
    M.hierarchiaSacrorumDistincta .resSacraVasaEtBona ∧
    M.eucharistiaSupremaInterResSacras ∧
    ¬ M.sacrilegiumNonDividiturPerResSacras := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, ⟨h1, h2, h3, h4, h5, h6, h7⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, h5, h6, h7⟩

/--
@provenance st_id="II-II.q99.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrilegium", "MediumRei", "MediumRationis", "Conveniens"]
@english_summary "Just punishment for sacrilege balances retributive equality (excommunication withholding sacred things) with medicinal deterrence, rendering pecuniary fines and secular penalties lawful (IP-0955)."
-/
theorem thm_II_II_q99_a4 (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0955_sacrilegium_deputatio_cultus_et_poena_medicinalis ∧
    M.poenaSacrilegiiExAequalitateEtUtilitate ∧
    M.excommunicatioEtPoenaPecuniariaMedicina ∧
    ¬ M.poenaPecuniariaInSacrilegioSemperIniqua ∧
    M.mediumPoenaeSacrilegii = .mediumRei ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, _, ⟨h1, h2, h3, h4⟩⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, (M.ip.bridge_ip_0955_sacrilegium_et_analogia hip5).2.1⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (All 5 Flagged Articles) -/

/--
@provenance st_id="II-II.q95.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "CorpusCaeleste"]
@english_summary "Non-bijective Disputatio theorem for II-II.q95.a5 certifying 3 OBJ, 1 SC, 1 RES (RES_1 -> OBJ_2 DISTINGUISHED_SECUNDUM_QUID) with DirectRespondeo covering OBJ_1 and OBJ_3."
-/
theorem disputatio_II_II_q95_a5_non_bijective
    (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q95_a5 ∧
    M.numObiectiones id_II_II_q95_a5 = 3 ∧
    M.numSedContra id_II_II_q95_a5 = 1 ∧
    M.numResponsiones id_II_II_q95_a5 = 1 ∧
    M.numResponsiones id_II_II_q95_a5 < M.numObiectiones id_II_II_q95_a5 ∧
    M.resolvit id_II_II_q95_a5 1 2 .distinguishedSecundumQuid ∧
    M.directeResponsus id_II_II_q95_a5 1 ∧
    M.directeResponsus id_II_II_q95_a5 3 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, ⟨hNB, hObj, hSC, hRes, hR, hD1, hD3⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hR, hD1, hD3⟩
  omega

/--
@provenance st_id="II-II.q95.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q95.a6 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q95_a6_non_bijective
    (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q95_a6 ∧
    M.numObiectiones id_II_II_q95_a6 = 3 ∧
    M.numSedContra id_II_II_q95_a6 = 1 ∧
    M.numResponsiones id_II_II_q95_a6 = 0 ∧
    M.numResponsiones id_II_II_q95_a6 < M.numObiectiones id_II_II_q95_a6 ∧
    M.directeResponsus id_II_II_q95_a6 1 ∧
    M.directeResponsus id_II_II_q95_a6 2 ∧
    M.directeResponsus id_II_II_q95_a6 3 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q95.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sortilegium", "Divinatio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q95.a8 certifying 3 OBJ, 1 SC, 1 RES (RES_1 -> OBJ_3 REFUTED_PREMISE) with DirectRespondeo covering OBJ_1 and OBJ_2."
-/
theorem disputatio_II_II_q95_a8_non_bijective
    (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q95_a8 ∧
    M.numObiectiones id_II_II_q95_a8 = 3 ∧
    M.numSedContra id_II_II_q95_a8 = 1 ∧
    M.numResponsiones id_II_II_q95_a8 = 1 ∧
    M.numResponsiones id_II_II_q95_a8 < M.numObiectiones id_II_II_q95_a8 ∧
    M.resolvit id_II_II_q95_a8 1 3 .refutedPremise ∧
    M.directeResponsus id_II_II_q95_a8 1 ∧
    M.directeResponsus id_II_II_q95_a8 2 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, ⟨hNB, hObj, hSC, hRes, hR, hD1, hD2⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hR, hD1, hD2⟩
  omega

/--
@provenance st_id="II-II.q96.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q96.a4 certifying 3 OBJ, 1 SC, 4 RES where RES_1..3 refute OBJ_1..3 and RES_4 qualifies SC_1 (QUALIFIED_SED_CONTRA)."
-/
theorem disputatio_II_II_q96_a4_non_bijective
    (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q96_a4 ∧
    M.numObiectiones id_II_II_q96_a4 = 3 ∧
    M.numSedContra id_II_II_q96_a4 = 1 ∧
    M.numResponsiones id_II_II_q96_a4 = 4 ∧
    M.numObiectiones id_II_II_q96_a4 < M.numResponsiones id_II_II_q96_a4 ∧
    M.resolvit id_II_II_q96_a4 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q96_a4 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q96_a4 3 3 .refutedPremise ∧
    M.resolvitSedContra id_II_II_q96_a4 4 1 .qualifiedSedContra := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, hSC, hRes, h1, h2, h3, h4⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, h1, h2, h3, h4⟩
  omega

/--
@provenance st_id="II-II.q98.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "Persona"]
@english_summary "Non-bijective Disputatio theorem for II-II.q98.a4 certifying 3 OBJ, 1 SC, 4 RES where RES_1..3 refute OBJ_1..3 and RES_4 qualifies SC_1 (QUALIFIED_SED_CONTRA)."
-/
theorem disputatio_II_II_q98_a4_non_bijective
    (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q98_a4 ∧
    M.numObiectiones id_II_II_q98_a4 = 3 ∧
    M.numSedContra id_II_II_q98_a4 = 1 ∧
    M.numResponsiones id_II_II_q98_a4 = 4 ∧
    M.numObiectiones id_II_II_q98_a4 < M.numResponsiones id_II_II_q98_a4 ∧
    M.resolvit id_II_II_q98_a4 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q98_a4 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q98_a4 3 3 .refutedPremise ∧
    M.resolvitSedContra id_II_II_q98_a4 4 1 .qualifiedSedContra := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, hSC, hRes, h1, h2, h3, h4⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, h1, h2, h3, h4⟩
  omega

/--
@provenance st_id="II-II.q98.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Sortilegium", "Periurium"]
@english_summary "Summary theorem certifying all five non-bijective Disputatio articles across II_II_Q95_Q99_DeIustitia (II-II.q95.a5, II-II.q95.a6, II-II.q95.a8, II-II.q96.a4, II-II.q98.a4)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q95_Q99_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q95_a5 ∧
    M.estArticulusNonBijectivus id_II_II_q95_a6 ∧
    M.estArticulusNonBijectivus id_II_II_q95_a8 ∧
    M.estArticulusNonBijectivus id_II_II_q96_a4 ∧
    M.estArticulusNonBijectivus id_II_II_q98_a4 :=
  ⟨(disputatio_II_II_q95_a5_non_bijective M hB).1,
   (disputatio_II_II_q95_a6_non_bijective M hB).1,
   (disputatio_II_II_q95_a8_non_bijective M hB).1,
   (disputatio_II_II_q96_a4_non_bijective M hB).1,
   (disputatio_II_II_q98_a4_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

private def canonicalNumObiectiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q98_a2 then 4 else 3

private def canonicalNumResponsiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a8 then 1
  else if aid = id_II_II_q95_a6 then 0
  else if aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a2 ∨ aid = id_II_II_q98_a4 then 4
  else 3

private def canonicalResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q95_a5 ∧ res = 1 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
  (aid = id_II_II_q95_a8 ∧ res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
  (aid = id_II_II_q96_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q96_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q97_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q97_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q98_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q98_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q99_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  ((aid = id_II_II_q95_a1 ∨ aid = id_II_II_q95_a2 ∨ aid = id_II_II_q95_a3 ∨ aid = id_II_II_q95_a4 ∨
    aid = id_II_II_q95_a7 ∨ aid = id_II_II_q96_a3 ∨ aid = id_II_II_q96_a4 ∨ aid = id_II_II_q97_a1 ∨
    aid = id_II_II_q97_a4 ∨ aid = id_II_II_q98_a1 ∨ aid = id_II_II_q98_a4 ∨ aid = id_II_II_q99_a1 ∨
    aid = id_II_II_q99_a2 ∨ aid = id_II_II_q99_a4) ∧
   ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))

private def canonicalResolvitSedContra (aid : ArticulusId) (res sc : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4) ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra

private def canonicalDirecteResponsus (aid : ArticulusId) (obj : Nat) : Prop :=
  (aid = id_II_II_q95_a5 ∧ (obj = 1 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a6 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a8 ∧ (obj = 1 ∨ obj = 2))

private def canonicalNonBijectivus (aid : ArticulusId) : Prop :=
  aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a6 ∨ aid = id_II_II_q95_a8 ∨
  aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4

/-- Canonical Ω₀ witness satisfying `RespondeoBody` for Verifier instantiation and mutant flipping. -/
private def canonicalWitness : II_II_Q95_Q99_DeIustitiaState where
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
  gradusPraescientiaePropriae := .actusPurusDeus
  causalitasSignorumDivinationis := .perAccidens
  causalitasSacramentalis := .causaInstrumentalis
  qualSuspensioVerborum := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_SuspensioVerborumExPietate ∧ x = .suspensioVerborumSacrorum
  }
  statusTentantisDeum := {
    quoadSe := True
    quoadNos := False
  }
  actusPeriurii := .actusHumanus
  distExactorIuramenti := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  lexOrdinisIudiciarii := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .officiumIudicisPublici
  }
  analogiaSacrilegii := .analogiaAttributionis
  mediumPoenaeSacrilegii := .mediumRei

  divinatioEstPeccatum := True
  praescientiaFuturorumInSeipsisSoliDeo := True
  coniecturaExCausisNaturalibusNonEstDivinatio := True
  omnisPraescientiaFuturiEstDivinatioIllicita := False
  divinatioEstSpeciesSuperstitionis := True
  usurpatioPraescientiaeDivinaePerPactum := True
  divinatioNulloModoPertinetAdSuperstitionem := False
  divinatioHabetPluresSpecies := True
  speciesDivinationisDistinctae := fun _ => True
  divinatioEstSpeciesIndivisibilis := False
  divinatioPerInvocationemDaemonumIllicita := True
  pactumEtFinisPerditionisInInvocatione := True
  invocatioDaemonumProUtilitateLicita := False
  praenotioEffectuumCorporeorumExAstrisLicita := True
  divinatioPerAstraCircaActusLiberosIllicita := True
  corporaNonNecessitantLiberumArbitrium := True
  astraNecessitantVoluntatemHumanam := False
  divinatioPerSomniaExDaemoneVelVanaIllicita := True
  coniecturaMedicaEtRevelatioInSomniisLicita := True
  omnisObservatioSomniorumEstLicita := False
  auguriaEtOminaUtSignaFuturorumIllicita := True
  signaNaturaliaExInstinctuAnimaliumLicita := True
  auguriaSuntCausaePerSeFuturorum := False
  sortilegiumDivinatoriumEtEcclesiasticumIllicitum := True
  sortilegiumDivisivumInNecessitateLicitum := True
  generaSortilegiiDistincta := fun _ => True
  sortilegiumSemperSimpliciterLicitum := False

  arsNotoriaIllicitaEtInanis := True
  daemonesNonIlluminantIntellectumHumanum := True
  arsNotoriaEstViaLicitaAdScientiam := False
  mediaNaturaliaEtSacramentaliaLicita := True
  observantiaeSineVirtuteNaturaliIllicitae := True
  characteresIgnotiHabentVirtutemNaturalem := False
  observantiaeFortuniorumIllicitae := True
  electioTemporumExCausisNaturalibusLicita := True
  observantiaeFortuniorumSuntScientiaNaturalis := False
  suspensioVerborumCumVanitateIllicita := True
  suspensioVerborumExPietateLicitaSecundumQuid := True
  suspensioVerborumCumCharacteribusVanisLicita := False

  tentatioDeiExplicitaEtImplicita := True
  tentareEstExperimentumSumere := True
  tentatioDeiNonConsistitInFactis := False
  tentareDeumEstPeccatum := True
  tentatioPresupponitDubitationem := True
  probatioAdInstructionemAliorumLicita := True
  tentareDeumExDubitationeEstLicitum := False
  tentatioDeiOpponiturVirtutiReligionis := True
  finisReligionisEstReverentiaDei := True
  tentatioDeiNulloModoOpponiturReligioni := False
  superstitioPerSeGraviorTentationeDei := True
  errorProfexusContrarieDeoGraviorDubitatione := True
  tentatioDeiEstSemperGraviorSuperstitione := False

  falsitasEstEssentialisPeriurio := True
  actusMoralisSpeciemCapitAFinibus := True
  periuriumPossibileSineFalsitate := False
  periuriumSemperEstPeccatum := True
  periuriumImplicatContemptumDei := True
  periuriumProBonoFideiLicet := False
  periuriumExGenereSuoPeccatumMortale := True
  ignorantiaInculpabilisExcusatAPeccatoMortali := True
  periuriumInReLevisSemperVeniale := False
  personaPrivataSciensPeriuriumPeccat := True
  personaPrivataIgnoransNonPeccat := True
  personaPublicaExOfficioNonPeccat := True
  personaPublicaExOfficioSemperPeccat := False

  sacrilegiumEstViolatioReiSacrae := True
  sacrumEstDeputatumCultuiDivino := True
  sacrilegiumNonEstViolatioReiSacrae := False
  sacrilegiumEstSpecialePeccatumContraReligionem := True
  specialisRatioDeformitatisFacitSpecialePeccatum := True
  sacrilegiumNonEstSpecialePeccatum := False
  speciesSacrilegiiExRebusSacris := True
  hierarchiaSacrorumDistincta := fun _ => True
  eucharistiaSupremaInterResSacras := True
  sacrilegiumNonDividiturPerResSacras := False
  poenaSacrilegiiExAequalitateEtUtilitate := True
  excommunicatioEtPoenaPecuniariaMedicina := True
  poenaPecuniariaInSacrilegioSemperIniqua := False

  numObiectiones := canonicalNumObiectiones
  numSedContra := fun _ => 1
  numResponsiones := canonicalNumResponsiones
  resolvit := canonicalResolvit
  resolvitSedContra := canonicalResolvitSedContra
  directeResponsus := canonicalDirecteResponsus
  estArticulusNonBijectivus := canonicalNonBijectivus

/--
@provenance st_id="II-II.q99.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q95_Q99_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0951_holds, defaultIP_0952_holds, defaultIP_0953_holds,
           defaultIP_0954_holds, defaultIP_0955_holds⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [body_q95, canonicalWitness]
  · simp [body_q96, canonicalWitness, ratio_SuspensioVerborumExPietate]
  · simp [body_q97, canonicalWitness]
  · simp [body_q98, canonicalWitness, estLexVera,
          ratio_ExactorIuramenti, ratio_PersonaPrivata, ratio_PersonaPublica]
  · simp [body_q99, canonicalWitness]
  · simp [body_disputatio, canonicalWitness,
          canonicalNumObiectiones, canonicalNumResponsiones,
          canonicalResolvit, canonicalResolvitSedContra,
          canonicalDirecteResponsus, canonicalNonBijectivus,
          disputatio_q95_a1, disputatio_q95_a2, disputatio_q95_a3, disputatio_q95_a4,
          disputatio_q95_a5, disputatio_q95_a6, disputatio_q95_a7, disputatio_q95_a8,
          disputatio_q96_a1, disputatio_q96_a2, disputatio_q96_a3, disputatio_q96_a4,
          disputatio_q97_a1, disputatio_q97_a2, disputatio_q97_a3, disputatio_q97_a4,
          disputatio_q98_a1, disputatio_q98_a2, disputatio_q98_a3, disputatio_q98_a4,
          disputatio_q99_a1, disputatio_q99_a2, disputatio_q99_a3, disputatio_q99_a4,
          id_II_II_q95_a1, id_II_II_q95_a2, id_II_II_q95_a3, id_II_II_q95_a4,
          id_II_II_q95_a5, id_II_II_q95_a6, id_II_II_q95_a7, id_II_II_q95_a8,
          id_II_II_q96_a1, id_II_II_q96_a2, id_II_II_q96_a3, id_II_II_q96_a4,
          id_II_II_q97_a1, id_II_II_q97_a2, id_II_II_q97_a3, id_II_II_q97_a4,
          id_II_II_q98_a1, id_II_II_q98_a2, id_II_II_q98_a3, id_II_II_q98_a4,
          id_II_II_q99_a1, id_II_II_q99_a2, id_II_II_q99_a3, id_II_II_q99_a4]

/--
@provenance st_id="II-II.q98.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "ArsMagica", "TentatioDei", "Periurium", "Sacrilegium"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (claiming invoking demons for utility is lawful, ars notoria is a lawful path to science, tempting God out of doubt is lawful, perjury in minor matters is always venial, or public judges always sin by administering oaths) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q95_Q99_DeIustitiaState, M.invocatioDaemonumProUtilitateLicita ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q95_Q99_DeIustitiaState, M.arsNotoriaEstViaLicitaAdScientiam ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q95_Q99_DeIustitiaState, M.tentareDeumExDubitationeEstLicitum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q95_Q99_DeIustitiaState, M.periuriumInReLevisSemperVeniale ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q95_Q99_DeIustitiaState, M.personaPublicaExOfficioSemperPeccat ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with invocatioDaemonumProUtilitateLicita := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with arsNotoriaEstViaLicitaAdScientiam := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with tentareDeumExDubitationeEstLicitum := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with periuriumInReLevisSemperVeniale := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with personaPublicaExOfficioSemperPeccat := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q95_a4 _ hB).2.2.2 trivial
  · intro hB
    exact (thm_II_II_q96_a1 _ hB).2.2.2 trivial
  · intro hB
    exact (thm_II_II_q97_a2 _ hB).2.2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q98_a3 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q98_a4 _ hB).2.2.2.2.1 trivial

/--
@provenance st_id="II-II.q95.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "CorpusCaeleste"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0951) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q95_Q99_DeIustitiaState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q95_Q99_DeIustitia.ip_phys_0951_astronomia_et_somnia_corporalia
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0951_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia
