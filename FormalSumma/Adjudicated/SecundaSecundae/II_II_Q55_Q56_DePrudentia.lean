import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q55_Q56_DePrudentia

/-!
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "UltimusFinis", "PeccatumMortale", "PeccatumVeniale", "Ratio", "Iustitia", "Simpliciter", "SecundumQuid", "Conveniens", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated formalization for ST II-II qq. 55-56 (De vitiis oppositis prudentiae et de praeceptis ad prudentiam pertinentibus, 10 articles), integrating explicit ImplicitPremises (IP-0551..IP-0555), Kernel distinctions and modalities without PhysicalCosmology leakage, and bijective Disputatio topologies across all 10 articles."
-/
namespace FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q55_Q56_DePrudentia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Respectus distinguishing *prudentia carnis* as ultimate end (`simpliciter`) vs. particular disorder (`secundum quid`) (`II-II.q55.a1-a2`). -/
inductive RespectusPrudentiaeCarnis where
  | finisUltimusTotiusVitae
  | finisParticularisSineAversioneADeo
  deriving DecidableEq, Repr

/-- Modes of execution of *astutia* (`II-II.q55.a4-a5`): general guile in words or deeds vs. fraud specifically in deeds. -/
inductive ModusExecutionisAstutiae where
  | astutiaExcogitatio
  | dolusInVerbisVelFactis
  | frausInFactisProprie
  deriving DecidableEq, Repr

/-- Modes of temporal and future solicitude (`II-II.q55.a6-a7`). -/
inductive ModusSollicitudinis where
  | moderataInstrumentalis
  | inDebitoTempore
  | inordinataUtFinisUltimus
  | cumTimoreSuperfluoVelIntempestiva
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q55_a1 : ArticulusId := ⟨"II-II.q55.a1"⟩
def id_II_II_q55_a2 : ArticulusId := ⟨"II-II.q55.a2"⟩
def id_II_II_q55_a3 : ArticulusId := ⟨"II-II.q55.a3"⟩
def id_II_II_q55_a4 : ArticulusId := ⟨"II-II.q55.a4"⟩
def id_II_II_q55_a5 : ArticulusId := ⟨"II-II.q55.a5"⟩
def id_II_II_q55_a6 : ArticulusId := ⟨"II-II.q55.a6"⟩
def id_II_II_q55_a7 : ArticulusId := ⟨"II-II.q55.a7"⟩
def id_II_II_q55_a8 : ArticulusId := ⟨"II-II.q55.a8"⟩
def id_II_II_q56_a1 : ArticulusId := ⟨"II-II.q56.a1"⟩
def id_II_II_q56_a2 : ArticulusId := ⟨"II-II.q56.a2"⟩

def ratio_PrudentiaCarnisSimpliciter  : Ratio := ⟨"prudentia carnis simpliciter"⟩
def ratio_PrudentiaCarnisSecundumQuid : Ratio := ⟨"prudentia carnis secundum quid"⟩
def ratio_BonaCarnaliaSecundumQuid    : Ratio := ⟨"bona carnalia ordinata ad finem"⟩

/-! ### Canonical Domain State (`II_II_Q55_Q56_DePrudentiaState`) -/

/--
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "UltimusFinis", "PeccatumMortale", "PeccatumVeniale", "Iustitia"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 55-56 unifying explicit ImplicitPremises (IP-0551..IP-0555), Kernel interfaces, doctrinal propositions for all 10 articles, and the bijective Disputatio graph (0 non-bijective articles). Individual Prop fields can be flipped for mutant verification."
-/
structure II_II_Q55_Q56_DePrudentiaState where
  -- Explicit unstated bridge premises (IP-0551..IP-0555; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q55_Q56_DePrudentia

  -- Kernel structural interfaces
  ordoModalis                  : OrdoModalis
  lexVetus                     : Lex ModusExecutionisAstutiae
  qualPrudentiaCarnisMortale   : QualifiedPred Ratio RespectusPrudentiaeCarnis
  distDolusEtFraus             : DistinctioReEtRatione ModusExecutionisAstutiae

  -- Quaestio 55, aa. 1-2: Prudentia carnis
  prudentiaCarnisEstPeccatum                : Prop
  prudentiaCarnisPonitFinemUltimumInCarne   : Prop
  bonaCarnaliaInSeMala                      : Prop
  prudentiaCarnisSimpliciterEstMortale      : Prop
  prudentiaCarnisSecundumQuidEstVeniale     : Prop
  omnisPrudentiaCarnisEstMortale            : Prop

  -- Quaestio 55, aa. 3-5: Astutia, dolus, fraus
  prudentiaEstRectaRatioAgibilium           : Prop
  astutiaEstPeccatumSpeciale                : Prop
  astutiaAssumitViasSimulatas               : Prop
  astutiaOpponiturPrudentiae                : Prop
  genusActusAstutiae                        : GenusActus
  dolusPertinetAdAstutiam                   : Prop
  dolusConsistitInExecutioneAstutiae        : Prop
  dolusOperaturPerVerbaEtFacta              : Prop
  frausPertinetAdAstutiam                   : Prop
  frausConsistitInExecutioneAstutiae        : Prop
  frausProprieInFactis                      : Prop
  dolusEtFrausSuntIdemPropriaRatione        : Prop

  -- Quaestio 55, aa. 6-7: Sollicitudo de temporalibus et de futuro
  sollicitudoTemporalisLicita               : ModusSollicitudinis → Prop
  sollicitudoTemporalisUtFinisUltimusIllicita : Prop
  sollicitudoTemporalisSuperfluaIllicita    : Prop
  sollicitudoTemporalisExTimoreIllicita     : Prop
  opusVirtuosumExigitDebitasCircumstantias  : Prop
  debitumTempusEstCircumstantiaDebita       : Prop
  sollicitudoFuturorumInDebitoTemporeLicita : Prop
  sollicitudoFuturorumIntempestivaIllicita  : Prop

  -- Quaestio 55, a. 8: Origo ex avaritia
  vitiaSimilitudinemHabentCumPrudentia      : Prop
  pecuniaEstInstrumentumUniversale          : Prop
  causaPrincipalisVitiorumExAvaritia        : CausalitasModus
  causaSecundariaExAliisVitiis              : CausalitasModus
  vitiaPrudentiaeOriunturPerSeExAvaritia    : Prop
  vitiaPrudentiaeSemperEtSolumExAvaritia    : Prop

  -- Quaestio 56, aa. 1-2: Praecepta Decalogi et Veteris Legis
  praeceptaDecalogiExiguntRationemDebiti    : Prop
  iustitiaMaximeRespicitRationemDebiti      : Prop
  praeceptumSpecialeDePrudentiaInDecalogo   : Prop
  prudentiaIncluditurDirectiveInPraeceptis  : Prop
  omissioPraeceptiPrudentiaeConveniens      : Prop
  praeceptaProhibitivaVetusLexConveniens    : Prop
  praeceptaProhibitivaRespiciuntIniustitiam : Prop
  dolusEtFrausProhibenturQuatenusIniusta   : Prop
  astutiaSineIniuriaNonProhibeturUtIniustitia : Prop

  -- Disputatio topology (0 non-bijective articles in II_II_Q55_Q56_DePrudentia)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (All 10 Articles, 0 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q55.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a1 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a1 ∧
  M.numObiectiones id_II_II_q55_a1 = 3 ∧
  M.numSedContra id_II_II_q55_a1 = 1 ∧
  M.numResponsiones id_II_II_q55_a1 = 3 ∧
  M.resolvit id_II_II_q55_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q55_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q55.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a2 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a2 ∧
  M.numObiectiones id_II_II_q55_a2 = 3 ∧
  M.numSedContra id_II_II_q55_a2 = 1 ∧
  M.numResponsiones id_II_II_q55_a2 = 3 ∧
  M.resolvit id_II_II_q55_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q55_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q55.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a3 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a3 ∧
  M.numObiectiones id_II_II_q55_a3 = 3 ∧
  M.numSedContra id_II_II_q55_a3 = 1 ∧
  M.numResponsiones id_II_II_q55_a3 = 3 ∧
  M.resolvit id_II_II_q55_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q55_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q55.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a4 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a4 ∧
  M.numObiectiones id_II_II_q55_a4 = 3 ∧
  M.numSedContra id_II_II_q55_a4 = 1 ∧
  M.numResponsiones id_II_II_q55_a4 = 3 ∧
  M.resolvit id_II_II_q55_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q55_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q55.a5` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a5 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a5 ∧
  M.numObiectiones id_II_II_q55_a5 = 3 ∧
  M.numSedContra id_II_II_q55_a5 = 1 ∧
  M.numResponsiones id_II_II_q55_a5 = 3 ∧
  M.resolvit id_II_II_q55_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q55_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q55.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a6 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a6 ∧
  M.numObiectiones id_II_II_q55_a6 = 3 ∧
  M.numSedContra id_II_II_q55_a6 = 1 ∧
  M.numResponsiones id_II_II_q55_a6 = 3 ∧
  M.resolvit id_II_II_q55_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q55_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a6 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q55.a7` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a7 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a7 ∧
  M.numObiectiones id_II_II_q55_a7 = 3 ∧
  M.numSedContra id_II_II_q55_a7 = 1 ∧
  M.numResponsiones id_II_II_q55_a7 = 3 ∧
  M.resolvit id_II_II_q55_a7 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q55_a7 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a7 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q55.a8` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q55_a8 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q55_a8 ∧
  M.numObiectiones id_II_II_q55_a8 = 3 ∧
  M.numSedContra id_II_II_q55_a8 = 1 ∧
  M.numResponsiones id_II_II_q55_a8 = 3 ∧
  M.resolvit id_II_II_q55_a8 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q55_a8 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q55_a8 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q56.a1` (3 OBJ, 0 SC, 3 RES; bijective). -/
def disputatio_q56_a1 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q56_a1 ∧
  M.numObiectiones id_II_II_q56_a1 = 3 ∧
  M.numSedContra id_II_II_q56_a1 = 0 ∧
  M.numResponsiones id_II_II_q56_a1 = 3 ∧
  M.resolvit id_II_II_q56_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q56_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q56_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q56.a2` (3 OBJ, 0 SC, 3 RES; bijective). -/
def disputatio_q56_a2 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q56_a2 ∧
  M.numObiectiones id_II_II_q56_a2 = 3 ∧
  M.numSedContra id_II_II_q56_a2 = 0 ∧
  M.numResponsiones id_II_II_q56_a2 = 3 ∧
  M.resolvit id_II_II_q56_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q56_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q56_a2 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-0551..IP-0555`). -/
def implicitPremisesBundle (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.ip.ip_0551_teleologia_prudentiae_carnis ∧
  M.ip.ip_0552_parallelismus_rectae_rationis_et_executio ∧
  M.ip.ip_0553_circumstantiae_temporis_et_sollicitudo ∧
  M.ip.ip_0554_avaritia_radix_vitiorum_prudentiae ∧
  M.ip.ip_0555_ratio_debiti_praeceptorum_decalogi

/-- `II-II.q55.a1` clause: *prudentia carnis* is a sin by setting carnal goods as `UltimusFinis`. -/
def clause_q55_a1 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.prudentiaCarnisEstPeccatum ∧
  M.prudentiaCarnisPonitFinemUltimumInCarne ∧
  ¬ M.bonaCarnaliaInSeMala ∧
  disputatio_q55_a1 M

/-- `II-II.q55.a2` clause: *prudentia carnis* is `PeccatumMortale` *simpliciter*, `PeccatumVeniale` *secundum quid*. -/
def clause_q55_a2 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.prudentiaCarnisSimpliciterEstMortale ∧
  M.prudentiaCarnisSecundumQuidEstVeniale ∧
  ¬ M.omnisPrudentiaCarnisEstMortale ∧
  M.qualPrudentiaCarnisMortale.simpliciter ratio_PrudentiaCarnisSimpliciter ∧
  ¬ M.qualPrudentiaCarnisMortale.simpliciter ratio_PrudentiaCarnisSecundumQuid ∧
  M.qualPrudentiaCarnisMortale.secundumQuid
    .finisParticularisSineAversioneADeo ratio_PrudentiaCarnisSecundumQuid ∧
  disputatio_q55_a2 M

/-- `II-II.q55.a3` clause: *astutia* is a special sin devising simulated means against prudence. -/
def clause_q55_a3 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.prudentiaEstRectaRatioAgibilium ∧
  M.astutiaEstPeccatumSpeciale ∧
  M.astutiaAssumitViasSimulatas ∧
  M.astutiaOpponiturPrudentiae ∧
  M.genusActusAstutiae = .actusHumanus ∧
  disputatio_q55_a3 M

/-- `II-II.q55.a4` clause: *dolus* pertains to the execution of *astutia* in words or deeds. -/
def clause_q55_a4 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.dolusPertinetAdAstutiam ∧
  M.dolusConsistitInExecutioneAstutiae ∧
  M.dolusOperaturPerVerbaEtFacta ∧
  disputatio_q55_a4 M

/-- `II-II.q55.a5` clause: *fraus* executes *astutia* specifically in deeds, distinct *ratione* from *dolus*. -/
def clause_q55_a5 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.frausPertinetAdAstutiam ∧
  M.frausConsistitInExecutioneAstutiae ∧
  M.frausProprieInFactis ∧
  ¬ M.dolusEtFrausSuntIdemPropriaRatione ∧
  M.distDolusEtFraus.idemRe .dolusInVerbisVelFactis .frausInFactisProprie ∧
  M.distDolusEtFraus.differensRatione .dolusInVerbisVelFactis .frausInFactisProprie ∧
  disputatio_q55_a5 M

/-- `II-II.q55.a6` clause: moderate instrumental solicitude about temporal things is lawful; inordinate solicitude is unlawful. -/
def clause_q55_a6 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.sollicitudoTemporalisLicita .moderataInstrumentalis ∧
  ¬ M.sollicitudoTemporalisLicita .inordinataUtFinisUltimus ∧
  M.sollicitudoTemporalisUtFinisUltimusIllicita ∧
  M.sollicitudoTemporalisSuperfluaIllicita ∧
  M.sollicitudoTemporalisExTimoreIllicita ∧
  disputatio_q55_a6 M

/-- `II-II.q55.a7` clause: solicitude about the future is lawful in due season (`debitum tempus`), unlawful if untimely. -/
def clause_q55_a7 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.opusVirtuosumExigitDebitasCircumstantias ∧
  M.debitumTempusEstCircumstantiaDebita ∧
  M.sollicitudoFuturorumInDebitoTemporeLicita ∧
  M.sollicitudoFuturorumIntempestivaIllicita ∧
  M.sollicitudoTemporalisLicita .inDebitoTempore ∧
  ¬ M.sollicitudoTemporalisLicita .cumTimoreSuperfluoVelIntempestiva ∧
  disputatio_q55_a7 M

/-- `II-II.q55.a8` clause: prudence-counterfeiting vices arise *per se* from covetousness (`avaritia`). -/
def clause_q55_a8 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.vitiaSimilitudinemHabentCumPrudentia ∧
  M.pecuniaEstInstrumentumUniversale ∧
  M.causaPrincipalisVitiorumExAvaritia = .perSe ∧
  M.causaSecundariaExAliisVitiis = .perAccidens ∧
  M.vitiaPrudentiaeOriunturPerSeExAvaritia ∧
  ¬ M.vitiaPrudentiaeSemperEtSolumExAvaritia ∧
  disputatio_q55_a8 M

/-- `II-II.q56.a1` clause: no separate precept of prudence is placed in the Decalogue; prudence directs all precepts. -/
def clause_q56_a1 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.praeceptaDecalogiExiguntRationemDebiti ∧
  M.iustitiaMaximeRespicitRationemDebiti ∧
  ¬ M.praeceptumSpecialeDePrudentiaInDecalogo ∧
  M.prudentiaIncluditurDirectiveInPraeceptis ∧
  M.ordoModalis.conveniens M.omissioPraeceptiPrudentiaeConveniens ∧
  M.omissioPraeceptiPrudentiaeConveniens ∧
  disputatio_q56_a1 M

/-- `II-II.q56.a2` clause: Old Law prohibitive precepts against *dolus* and *fraus* are fittingly propounded insofar as they violate *iustitia*. -/
def clause_q56_a2 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  estLexVera M.lexVetus ∧
  M.ordoModalis.conveniens M.praeceptaProhibitivaVetusLexConveniens ∧
  M.praeceptaProhibitivaVetusLexConveniens ∧
  M.praeceptaProhibitivaRespiciuntIniustitiam ∧
  M.dolusEtFrausProhibenturQuatenusIniusta ∧
  M.astutiaSineIniuriaNonProhibeturUtIniustitia ∧
  disputatio_q56_a2 M

/-- Question 55 sub-conjunction (`II-II.q55.a1` – `II-II.q55.a8`). -/
def RespondeoBodyQ55 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  clause_q55_a1 M ∧
  clause_q55_a2 M ∧
  clause_q55_a3 M ∧
  clause_q55_a4 M ∧
  clause_q55_a5 M ∧
  clause_q55_a6 M ∧
  clause_q55_a7 M ∧
  clause_q55_a8 M

/-- Question 56 sub-conjunction (`II-II.q56.a1` – `II-II.q56.a2`). -/
def RespondeoBodyQ56 (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  clause_q56_a1 M ∧
  clause_q56_a2 M

/--
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "Iustitia", "UltimusFinis"]
@english_summary "Restrictive conjunction encoding Aquinas's core doctrinal theses across all 10 articles of ST II-II qq. 55-56 together with explicit ImplicitPremises (IP-0551..IP-0555) and full bijective Disputatio soundness (0 non-bijective articles). Negating any single conjunct yields a counterfeit-satisfiable mutant."
-/
def RespondeoBody (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  implicitPremisesBundle M ∧
  RespondeoBodyQ55 M ∧
  RespondeoBodyQ56 M

/-! ### Per-Article Adjudicated Theorems (All 10 Articles) -/

/--
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaCarnis", "UltimusFinis", "SecundumQuid"]
@english_summary "Prudence of the flesh (prudentia carnis) is a sin because it treats bodily goods—though not evil in themselves—as the ultimate end of life (ultimus finis), subverting true prudence (IP-0551)."
-/
theorem thm_II_II_q55_a1 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0551_teleologia_prudentiae_carnis ∧
    M.prudentiaCarnisEstPeccatum ∧
    M.prudentiaCarnisPonitFinemUltimumInCarne ∧
    ¬ M.bonaCarnaliaInSeMala ∧
    disputatio_q55_a1 M := by
  rcases hB with ⟨⟨hIP551, _⟩, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hPec, hFin, hNonMala, hDisp⟩
  exact ⟨hIP551, hPec, hFin, hNonMala, hDisp⟩

/--
@provenance st_id="II-II.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaCarnis", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence of the flesh is a mortal sin simpliciter when one places one's ultimate end in carnal goods (turning from God), whereas disordered attachment to carnal things secundum quid without aversion from God is only a venial sin (IP-0551)."
-/
theorem thm_II_II_q55_a2 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0551_teleologia_prudentiae_carnis ∧
    M.prudentiaCarnisSimpliciterEstMortale ∧
    M.prudentiaCarnisSecundumQuidEstVeniale ∧
    ¬ M.omnisPrudentiaCarnisEstMortale ∧
    M.qualPrudentiaCarnisMortale.simpliciter ratio_PrudentiaCarnisSimpliciter ∧
    ¬ M.qualPrudentiaCarnisMortale.simpliciter ratio_PrudentiaCarnisSecundumQuid ∧
    M.qualPrudentiaCarnisMortale.secundumQuid
      .finisParticularisSineAversioneADeo ratio_PrudentiaCarnisSecundumQuid ∧
    disputatio_q55_a2 M := by
  rcases hB with ⟨⟨hIP551, _⟩, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hSimpM, hSecV, hNonOmnis, hQualS, hNonQualS, hQualSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualPrudentiaCarnisMortale
    ratio_PrudentiaCarnisSecundumQuid
    .finisParticularisSineAversioneADeo
    hNonQualS hQualSec
  exact ⟨hIP551, hSimpM, hSecV, hNonOmnis, hQualS, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q55.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Astutia", "Prudentia", "Ratio", "ActusHumanus"]
@english_summary "Craftiness (astutia) is a special sin directly opposed to prudence (right reason in action, recta ratio agibilium), because it devises simulated and counterfeit means to attain an end (IP-0552)."
-/
theorem thm_II_II_q55_a3 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0552_parallelismus_rectae_rationis_et_executio ∧
    M.prudentiaEstRectaRatioAgibilium ∧
    M.astutiaEstPeccatumSpeciale ∧
    M.astutiaAssumitViasSimulatas ∧
    M.astutiaOpponiturPrudentiae ∧
    M.genusActusAstutiae = .actusHumanus ∧
    M.genusActusAstutiae ≠ .actusHominis ∧
    disputatio_q55_a3 M := by
  rcases hB with ⟨⟨_, hIP552, _⟩, ⟨_, _, hA3, _⟩, _⟩
  rcases hA3 with ⟨hRect, hSpec, hSim, hOpp, hAct, hDisp⟩
  refine ⟨hIP552, hRect, hSpec, hSim, hOpp, hAct, ?_, hDisp⟩
  rw [hAct]
  decide

/--
@provenance st_id="II-II.q55.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Dolus", "Astutia", "Ratio"]
@english_summary "Guile (dolus) is a sin pertaining to craftiness (astutia), consisting in the execution of simulated ways through either words or deeds (IP-0552)."
-/
theorem thm_II_II_q55_a4 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0552_parallelismus_rectae_rationis_et_executio ∧
    M.dolusPertinetAdAstutiam ∧
    M.dolusConsistitInExecutioneAstutiae ∧
    M.dolusOperaturPerVerbaEtFacta ∧
    disputatio_q55_a4 M := by
  rcases hB with ⟨⟨_, hIP552, _⟩, ⟨_, _, _, hA4, _⟩, _⟩
  rcases hA4 with ⟨hPert, hExec, hVF, hDisp⟩
  exact ⟨hIP552, hPert, hExec, hVF, hDisp⟩

/--
@provenance st_id="II-II.q55.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fraus", "Dolus", "Astutia", "IdemRe", "DifferensRatione"]
@english_summary "Fraud (fraus) pertains to the execution of craftiness (astutia) specifically in deeds, agreeing with guile (dolus) in executing craftiness (idemRe) while differing conceptually (differensRatione) from general guile in words or deeds (IP-0552)."
-/
theorem thm_II_II_q55_a5 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0552_parallelismus_rectae_rationis_et_executio ∧
    M.frausPertinetAdAstutiam ∧
    M.frausConsistitInExecutioneAstutiae ∧
    M.frausProprieInFactis ∧
    ¬ M.dolusEtFrausSuntIdemPropriaRatione ∧
    M.distDolusEtFraus.idemRe .dolusInVerbisVelFactis .frausInFactisProprie ∧
    M.distDolusEtFraus.differensRatione .dolusInVerbisVelFactis .frausInFactisProprie ∧
    ModusExecutionisAstutiae.dolusInVerbisVelFactis ≠ ModusExecutionisAstutiae.frausInFactisProprie ∧
    disputatio_q55_a5 M := by
  rcases hB with ⟨⟨_, hIP552, _⟩, ⟨_, _, _, _, hA5, _⟩, _⟩
  rcases hA5 with ⟨hPert, hExec, hFact, hNonIdem, hIdemRe, hDiff, hDisp⟩
  refine ⟨hIP552, hPert, hExec, hFact, hNonIdem, hIdemRe, hDiff, ?_, hDisp⟩
  decide

/--
@provenance st_id="II-II.q55.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sollicitudo", "UltimusFinis", "Ratio"]
@english_summary "Moderate instrumental solicitude about temporal matters is lawful, whereas solicitude becomes unlawful when temporal goods are sought as the ultimate end, with excessive distraction from spiritual goods, or with undue fear distrusting Providence (IP-0553)."
-/
theorem thm_II_II_q55_a6 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0553_circumstantiae_temporis_et_sollicitudo ∧
    M.sollicitudoTemporalisLicita .moderataInstrumentalis ∧
    ¬ M.sollicitudoTemporalisLicita .inordinataUtFinisUltimus ∧
    M.sollicitudoTemporalisUtFinisUltimusIllicita ∧
    M.sollicitudoTemporalisSuperfluaIllicita ∧
    M.sollicitudoTemporalisExTimoreIllicita ∧
    disputatio_q55_a6 M := by
  rcases hB with ⟨⟨_, _, hIP553, _⟩, ⟨_, _, _, _, _, hA6, _⟩, _⟩
  rcases hA6 with ⟨hMod, hNonFin, hUtFin, hSup, hTim, hDisp⟩
  exact ⟨hIP553, hMod, hNonFin, hUtFin, hSup, hTim, hDisp⟩

/--
@provenance st_id="II-II.q55.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sollicitudo", "Ratio", "Prudentia"]
@english_summary "Because virtuous action requires due circumstances including due time (debitum tempus), prudent foresight for the future at the proper time is lawful, whereas untimely anxious solicitude for tomorrow is unlawful (IP-0553)."
-/
theorem thm_II_II_q55_a7 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0553_circumstantiae_temporis_et_sollicitudo ∧
    M.opusVirtuosumExigitDebitasCircumstantias ∧
    M.debitumTempusEstCircumstantiaDebita ∧
    M.sollicitudoFuturorumInDebitoTemporeLicita ∧
    M.sollicitudoFuturorumIntempestivaIllicita ∧
    M.sollicitudoTemporalisLicita .inDebitoTempore ∧
    ¬ M.sollicitudoTemporalisLicita .cumTimoreSuperfluoVelIntempestiva ∧
    disputatio_q55_a7 M := by
  rcases hB with ⟨⟨_, _, hIP553, _⟩, ⟨_, _, _, _, _, _, hA7, _⟩, _⟩
  rcases hA7 with ⟨hCirc, hTemp, hLic, hIll, hModT, hNonInt, hDisp⟩
  exact ⟨hIP553, hCirc, hTemp, hLic, hIll, hModT, hNonInt, hDisp⟩

/--
@provenance st_id="II-II.q55.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Avaritia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "PerSe", "PerAccidens"]
@english_summary "Carnal prudence, craftiness, guile, and fraud arise principally per se from covetousness (avaritia) because money is the universal instrument for worldly goods, though per accidens they may serve other vices (IP-0554)."
-/
theorem thm_II_II_q55_a8 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0554_avaritia_radix_vitiorum_prudentiae ∧
    M.vitiaSimilitudinemHabentCumPrudentia ∧
    M.pecuniaEstInstrumentumUniversale ∧
    M.causaPrincipalisVitiorumExAvaritia = .perSe ∧
    M.causaSecundariaExAliisVitiis = .perAccidens ∧
    M.causaPrincipalisVitiorumExAvaritia ≠ M.causaSecundariaExAliisVitiis ∧
    M.vitiaPrudentiaeOriunturPerSeExAvaritia ∧
    ¬ M.vitiaPrudentiaeSemperEtSolumExAvaritia ∧
    disputatio_q55_a8 M := by
  rcases hB with ⟨⟨_, _, _, hIP554, _⟩, ⟨_, _, _, _, _, _, _, hA8⟩, _⟩
  rcases hA8 with ⟨hSim, hPec, hPrinc, hSec, hPerSe, hNonSolum, hDisp⟩
  refine ⟨hIP554, hSim, hPec, hPrinc, hSec, ?_, hPerSe, hNonSolum, hDisp⟩
  rw [hPrinc, hSec]
  decide

/--
@provenance st_id="II-II.q56.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Iustitia", "Ratio", "Conveniens"]
@english_summary "No separate affirmative precept of prudence is fittingly (conveniens) included in the Decalogue, because Decalogue precepts require an external debt (ratio debiti) proper to justice, whereas prudence is presupposed as directive reason in all precepts (IP-0555)."
-/
theorem thm_II_II_q56_a1 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0555_ratio_debiti_praeceptorum_decalogi ∧
    M.praeceptaDecalogiExiguntRationemDebiti ∧
    M.iustitiaMaximeRespicitRationemDebiti ∧
    ¬ M.praeceptumSpecialeDePrudentiaInDecalogo ∧
    M.prudentiaIncluditurDirectiveInPraeceptis ∧
    M.ordoModalis.conveniens M.omissioPraeceptiPrudentiaeConveniens ∧
    M.omissioPraeceptiPrudentiaeConveniens ∧
    disputatio_q56_a1 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP555⟩, _, ⟨hA1, _⟩⟩
  rcases hA1 with ⟨hDeb, hIust, hNonP, hDir, hConvM, hConv, hDisp⟩
  exact ⟨hIP555, hDeb, hIust, hNonP, hDir, hConvM, hConv, hDisp⟩

/--
@provenance st_id="II-II.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Dolus", "Fraus", "Astutia", "Lex", "Conveniens"]
@english_summary "The prohibitive precepts of the Old Law concerning vices opposed to prudence are fittingly (conveniens) propounded precisely insofar as guile (dolus) and fraud (fraus) violate justice toward a neighbor (ad alterum) (IP-0555)."
-/
theorem thm_II_II_q56_a2 (M : II_II_Q55_Q56_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0555_ratio_debiti_praeceptorum_decalogi ∧
    estLexVera M.lexVetus ∧
    M.lexVetus.estOrdinatioRationis ∧
    M.lexVetus.adBonumCommune ∧
    M.ordoModalis.conveniens M.praeceptaProhibitivaVetusLexConveniens ∧
    M.praeceptaProhibitivaVetusLexConveniens ∧
    M.praeceptaProhibitivaRespiciuntIniustitiam ∧
    M.dolusEtFrausProhibenturQuatenusIniusta ∧
    M.astutiaSineIniuriaNonProhibeturUtIniustitia ∧
    disputatio_q56_a2 M := by
  rcases hB with ⟨⟨_, _, _, _, hIP555⟩, _, ⟨_, hA2⟩⟩
  rcases hA2 with ⟨hLex, hConvM, hConv, hIniust, hDF, hAst, hDisp⟩
  exact ⟨hIP555, hLex, hLex.1, hLex.2.1, hConvM, hConv, hIniust, hDF, hAst, hDisp⟩

end FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia
