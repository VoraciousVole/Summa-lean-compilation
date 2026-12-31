import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q50_Q54_DePrudentia

/-!
@provenance st_id="II-II.q50.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "Persona", "Esse", "Natura", "BonumCommune", "ActusHominis", "ActusHumanus", "Consilium", "Virtus", "Habitus", "Essentia", "Motus", "Beatitudo", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Vitium", "Electio", "Circumstantia", "Lex", "StatusViae", "Conveniens"]
@english_summary "Adjudicated formalization for ST II-II qq. 50-54 (De Prudentia: subjective parts, potential parts, the gift of counsel, imprudence, and negligence), covering all 21 articles, explicit ImplicitPremises (IP-0501..IP-0505) integration without PhysicalCosmology leakage, and the non-bijective Disputatio graph of II-II.q53.a5."
-/
namespace FormalSumma.Adjudicated.II_II_Q50_Q54_DePrudentia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q50_Q54_DePrudentia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Subjective parts (species) of prudence ordered by diversity of practical rule (`II-II.q50.a1-a4`). -/
inductive SpeciesPrudentiae where
  | regnativa
  | politica
  | oeconomica
  | militaris
  | monastica
  deriving DecidableEq, Repr

/-- Potential parts (annexed virtues) of prudence (`II-II.q51.a1-a4`). -/
inductive PartesPotentialesPrudentiae where
  | euboulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Triadic acts of practical reason (`II-II.q51.a2`, `II-II.q53.a3-a5`). -/
inductive ActusRationisPracticae where
  | consiliari
  | iudicare
  | praecipere
  deriving DecidableEq, Repr

/-- Descending species of imprudence opposed to the three acts of practical reason (`II-II.q53.a3-a5`). -/
inductive VitiumImprudentiae where
  | praecipitatio
  | inconsideratio
  | inconstantia
  deriving DecidableEq, Repr

/-- Moral gravity classification for negligence (`II-II.q54.a3`). -/
inductive GravitasNegligentiae where
  | peccatumMortale
  | peccatumVeniale
  deriving DecidableEq, Repr

/-- Distinct subject carrier for the generality vs. particularity of imprudence (`II-II.q53.a2`). -/
inductive SubiectumImprudentiae where
  | vitiumImprudentiae
  | actusPeccatiParticulares
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q50_a1 : ArticulusId := ⟨"II-II.q50.a1"⟩
def id_II_II_q50_a2 : ArticulusId := ⟨"II-II.q50.a2"⟩
def id_II_II_q50_a3 : ArticulusId := ⟨"II-II.q50.a3"⟩
def id_II_II_q50_a4 : ArticulusId := ⟨"II-II.q50.a4"⟩
def id_II_II_q51_a1 : ArticulusId := ⟨"II-II.q51.a1"⟩
def id_II_II_q51_a2 : ArticulusId := ⟨"II-II.q51.a2"⟩
def id_II_II_q51_a3 : ArticulusId := ⟨"II-II.q51.a3"⟩
def id_II_II_q51_a4 : ArticulusId := ⟨"II-II.q51.a4"⟩
def id_II_II_q52_a1 : ArticulusId := ⟨"II-II.q52.a1"⟩
def id_II_II_q52_a2 : ArticulusId := ⟨"II-II.q52.a2"⟩
def id_II_II_q52_a3 : ArticulusId := ⟨"II-II.q52.a3"⟩
def id_II_II_q52_a4 : ArticulusId := ⟨"II-II.q52.a4"⟩
def id_II_II_q53_a1 : ArticulusId := ⟨"II-II.q53.a1"⟩
def id_II_II_q53_a2 : ArticulusId := ⟨"II-II.q53.a2"⟩
def id_II_II_q53_a3 : ArticulusId := ⟨"II-II.q53.a3"⟩
def id_II_II_q53_a4 : ArticulusId := ⟨"II-II.q53.a4"⟩
def id_II_II_q53_a5 : ArticulusId := ⟨"II-II.q53.a5"⟩
def id_II_II_q53_a6 : ArticulusId := ⟨"II-II.q53.a6"⟩
def id_II_II_q54_a1 : ArticulusId := ⟨"II-II.q54.a1"⟩
def id_II_II_q54_a2 : ArticulusId := ⟨"II-II.q54.a2"⟩
def id_II_II_q54_a3 : ArticulusId := ⟨"II-II.q54.a3"⟩

def ratio_Prudentia                 : Ratio := ⟨"prudentia"⟩
def ratio_Regnativa                 : Ratio := ⟨"regnativa"⟩
def ratio_Politica                  : Ratio := ⟨"politica"⟩
def ratio_SecundumEssentiam         : Ratio := ⟨"secundum essentiam"⟩
def ratio_SecundumInquisitionem     : Ratio := ⟨"secundum inquisitionem dubiam"⟩
def ratio_GeneralisQuoadErrorem     : Ratio := ⟨"generalis quoad errorem rationis"⟩
def ratio_NegligentiaLevis          : Ratio := ⟨"negligentia_levis"⟩

/-! ### Explicit Non-Bijective Index Map for `II-II.q53.a5` -/

/-- Reply indices (`RES_1`..`RES_3`) for `II-II.q53.a5`. -/
inductive Res3_q53_a5 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Objection indices (`OBJ_1`..`OBJ_3`) for `II-II.q53.a5`. -/
inductive Obj3_q53_a5 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Canonical many-to-many relation for `II-II.q53.a5`: `RES_1` resolves `OBJ_1`, `OBJ_2`, `OBJ_3`; `RES_2` resolves `OBJ_2`; `RES_3` resolves `OBJ_3`. -/
def rel_q53_a5 (r : Res3_q53_a5) (o : Obj3_q53_a5) : Prop :=
  (r = .res1) ∨ (r = .res2 ∧ o = .obj2) ∨ (r = .res3 ∧ o = .obj3)

/-! ### Canonical Domain State (`II_II_Q50_Q54_DePrudentiaState`) -/

/--
@provenance st_id="II-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "BonumCommune", "Consilium", "Virtus", "Habitus", "Beatitudo", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Vitium", "Circumstantia"]
@english_summary "Open record state for ST II-II qq. 50-54 unifying explicit ImplicitPremises (IP-0501..IP-0505), Kernel interfaces, doctrinal propositions for all 21 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q50_Q54_DePrudentiaState where
  -- Explicit unstated bridge premises (IP-0501..IP-0505; zero hidden axioms)
  ip                                          : ImplicitPremisesII_II_Q50_Q54_DePrudentia

  -- Kernel structural interfaces
  ordoModalis                                 : OrdoModalis
  lexCommunis                                 : Lex ActusRationisPracticae
  distRegnativaPolitica                       : DistinctioReEtRatione Ratio
  qualConsiliumInPatria                       : QualifiedPred StatusViae Ratio
  qualImprudentiaGenerale                     : QualifiedPred SubiectumImprudentiae Ratio
  qualNegligentiaMortale                      : QualifiedPred Ratio CausalitasModus

  -- Quaestio 50: De partibus subiectivis prudentiae (`a1`..`a4`)
  regnativaEstSpeciesPrudentiae               : Prop
  regnativaPerfectissimaPerImperium           : Prop
  regnativaAdBonumCommuneCivitatis            : Prop
  politicaEstParsPrudentiae                   : Prop
  subditusMoveturCumLiberoArbitrio            : Prop
  subditusUtInstrumentumInanimatum            : Prop
  oeconomicaEstParsPrudentiae                 : Prop
  domusEstMediaInterIndividuumEtCivitatem     : Prop
  speciesPrudentiaeDiversificanturPerFinem    : SpeciesPrudentiae → Prop
  militarisEstParsPrudentiae                  : Prop
  militarisEstPuraArsSinePrudentia            : Prop
  militarisOrdinaturAdTutelamBoniCommunis     : Prop

  -- Quaestio 51: De virtutibus adiunctis prudentiae (`a1`..`a4`)
  eubouliaEstVirtus                           : Prop
  beneConsiliariEstActusHumanusBonus          : Prop
  genusActusEubouliae                         : GenusActus
  eubouliaEstSpecialisVirtusDistincta         : Prop
  actusPrincipalisPrudentiae                  : ActusRationisPracticae
  actusPropriusEubouliae                      : ActusRationisPracticae
  synesisEstSpecialisVirtus                   : Prop
  actusPropriusSynesis                        : ActusRationisPracticae
  synesisIudicatSecundumLegemCommunem         : Prop
  synesisIdemQuodEuboulia                     : Prop
  gnomeEstSpecialisVirtus                     : Prop
  gnomeIudicatSecundumAltioraPrincipia        : Prop
  derivatioSynesis                            : DerivatioLegis
  derivatioGnomeSupraLegem                    : DerivatioLegis
  gnomeIdemQuodSynesis                        : Prop

  -- Quaestio 52: De dono consilii (`a1`..`a4`)
  consiliumEstInterSeptemDona                 : Prop
  ratioHumanaIndigetMotioneDivina             : Prop
  donumConsiliiRespondetPrudentiae            : Prop
  inferiusMovensPerficiturASuperiori          : Prop
  donumConsiliiManetInPatriaEssentia          : Prop
  inquisitioDubiaCessatInPatria               : Prop
  quintaBeatitudoMisericordesRespondetConsilio : Prop
  misericordiaEstUtilisAdBeatitudinem         : Prop

  -- Quaestio 53: De imprudentia (`a1`..`a6`)
  imprudentiaEstPeccatumUtPrivatio            : Prop
  imprudentiaEstPeccatumUtPuraNegatio         : Prop
  imprudentiaUtContrarietasEstPeccatum        : Prop
  imprudentiaEstSpecialePeccatum              : Prop
  imprudentiaGeneraleSimpliciter              : Prop
  praecipitatioEstPeccatumSubImprudentia      : Prop
  praecipitatioOmittitOrdinemConsilii         : Prop
  inconsideratioEstSpecialePeccatum           : Prop
  inconsideratioNegligitCircumstantias        : Prop
  inconstantiaEstVitiumSubImprudentia         : Prop
  inconstantiaDeficitInImperioRationis        : Prop
  inconstantiaOrigineExAppetituCompleturInRatione : Prop
  vitiumOppositumActuiPrudentiae              : VitiumImprudentiae → ActusRationisPracticae
  praedictaVitiaOriturExLuxuria               : Prop
  delectatioVenereaCorrumpitAestimationem     : Prop

  -- Quaestio 54: De negligentia (`a1`..`a3`)
  negligentiaEstSpecialePeccatum              : Prop
  negligentiaEstDefectusDebitaeSollicitudinis : Prop
  negligentiaOpponiturPrudentiae              : Prop
  sollicitudoPertinetAdImperiumPrudentiae     : Prop
  negligentiaOpponiturSoliFortitudini         : Prop
  negligentiaPotestEssePeccatumMortale        : Prop
  negligentiaCircaNecessariaEstMortale        : Prop
  negligentiaSemperEstPeccatumMortale         : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones                              : ArticulusId → Nat
  numSedContra                                : ArticulusId → Nat
  numResponsiones                             : ArticulusId → Nat
  resolvit                                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus                   : ArticulusId → Prop

/-! ### Shared Disputatio & ImplicitPremises Helpers -/

/-- Standard 3-objection, 1-SedContra, 3-reply all-`REFUTED_PREMISE` topology. -/
def disputatio_3obj_refuted (M : II_II_Q50_Q54_DePrudentiaState) (aid : ArticulusId) : Prop :=
  M.numObiectiones aid = 3 ∧
  M.numSedContra aid = 1 ∧
  M.numResponsiones aid = 3 ∧
  M.resolvit aid 1 1 .refutedPremise ∧
  M.resolvit aid 2 2 .refutedPremise ∧
  M.resolvit aid 3 3 .refutedPremise

/-- 3-objection topology with `RES_1 -> OBJ_1 : DISTINGUISHED_SECUNDUM_QUID` (`q51.a3`, `q54.a3`). -/
def disputatio_3obj_r1_dist (M : II_II_Q50_Q54_DePrudentiaState) (aid : ArticulusId) : Prop :=
  M.numObiectiones aid = 3 ∧
  M.numSedContra aid = 1 ∧
  M.numResponsiones aid = 3 ∧
  M.resolvit aid 1 1 .distinguishedSecundumQuid ∧
  M.resolvit aid 2 2 .refutedPremise ∧
  M.resolvit aid 3 3 .refutedPremise

/-- 3-objection topology with `RES_2 -> OBJ_2 : DISTINGUISHED_SECUNDUM_QUID` (`q53.a3`). -/
def disputatio_3obj_r2_dist (M : II_II_Q50_Q54_DePrudentiaState) (aid : ArticulusId) : Prop :=
  M.numObiectiones aid = 3 ∧
  M.numSedContra aid = 1 ∧
  M.numResponsiones aid = 3 ∧
  M.resolvit aid 1 1 .refutedPremise ∧
  M.resolvit aid 2 2 .distinguishedSecundumQuid ∧
  M.resolvit aid 3 3 .refutedPremise

/-- 4-objection, 1-SedContra, 4-reply all-`REFUTED_PREMISE` topology (`q54.a2`). -/
def disputatio_4obj_refuted (M : II_II_Q50_Q54_DePrudentiaState) (aid : ArticulusId) : Prop :=
  M.numObiectiones aid = 4 ∧
  M.numSedContra aid = 1 ∧
  M.numResponsiones aid = 4 ∧
  M.resolvit aid 1 1 .refutedPremise ∧
  M.resolvit aid 2 2 .refutedPremise ∧
  M.resolvit aid 3 3 .refutedPremise ∧
  M.resolvit aid 4 4 .refutedPremise

/-- Non-bijective many-to-many Disputatio predicate for `II-II.q53.a5` (3 OBJ, 1 SC, 3 RES; `RES_1 -> OBJ_1, OBJ_2, OBJ_3`; `RES_2 -> OBJ_2`; `RES_3 -> OBJ_3`). -/
def disputatio_q53_a5_non_bij (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q53_a5 ∧
  M.numObiectiones id_II_II_q53_a5 = 3 ∧
  M.numSedContra id_II_II_q53_a5 = 1 ∧
  M.numResponsiones id_II_II_q53_a5 = 3 ∧
  M.resolvit id_II_II_q53_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q53_a5 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q53_a5 1 3 .refutedPremise ∧
  M.resolvit id_II_II_q53_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q53_a5 3 3 .refutedPremise

/-- Conjunction of all five Scholastic, Aristotelian, and Patristic bridge premises (`IP-0501`..`IP-0505`). -/
def allCoreIP (ip : ImplicitPremisesII_II_Q50_Q54_DePrudentia) : Prop :=
  ip.ip_0501_architectonica_regiminis_et_finis_communis ∧
  ip.ip_0502_triplex_actus_rationis_practicae_et_principia ∧
  ip.ip_0503_motio_divina_consilii_et_convenientia_misericordiae ∧
  ip.ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione ∧
  ip.ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae

/-! ### Article-Level Clauses Composing `RespondeoBody` -/

def clause_q50_a1 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.regnativaEstSpeciesPrudentiae ∧
  M.regnativaPerfectissimaPerImperium ∧
  M.regnativaAdBonumCommuneCivitatis ∧
  estLexVera M.lexCommunis ∧
  disputatio_3obj_refuted M id_II_II_q50_a1

def clause_q50_a2 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.politicaEstParsPrudentiae ∧
  M.subditusMoveturCumLiberoArbitrio ∧
  ¬ M.subditusUtInstrumentumInanimatum ∧
  M.distRegnativaPolitica.idemRe ratio_Prudentia ratio_Prudentia ∧
  M.distRegnativaPolitica.differensRatione ratio_Regnativa ratio_Politica ∧
  disputatio_3obj_refuted M id_II_II_q50_a2

def clause_q50_a3 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.oeconomicaEstParsPrudentiae ∧
  M.domusEstMediaInterIndividuumEtCivitatem ∧
  M.speciesPrudentiaeDiversificanturPerFinem .regnativa ∧
  M.speciesPrudentiaeDiversificanturPerFinem .politica ∧
  M.speciesPrudentiaeDiversificanturPerFinem .oeconomica ∧
  disputatio_3obj_refuted M id_II_II_q50_a3

def clause_q50_a4 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.militarisEstParsPrudentiae ∧
  ¬ M.militarisEstPuraArsSinePrudentia ∧
  M.militarisOrdinaturAdTutelamBoniCommunis ∧
  M.speciesPrudentiaeDiversificanturPerFinem .militaris ∧
  disputatio_3obj_refuted M id_II_II_q50_a4

def clause_q51_a1 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.eubouliaEstVirtus ∧
  M.beneConsiliariEstActusHumanusBonus ∧
  M.genusActusEubouliae = .actusHumanus ∧
  disputatio_3obj_refuted M id_II_II_q51_a1

def clause_q51_a2 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.eubouliaEstSpecialisVirtusDistincta ∧
  M.actusPrincipalisPrudentiae = .praecipere ∧
  M.actusPropriusEubouliae = .consiliari ∧
  disputatio_3obj_refuted M id_II_II_q51_a2

def clause_q51_a3 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.synesisEstSpecialisVirtus ∧
  M.actusPropriusSynesis = .iudicare ∧
  M.synesisIudicatSecundumLegemCommunem ∧
  ¬ M.synesisIdemQuodEuboulia ∧
  disputatio_3obj_r1_dist M id_II_II_q51_a3

def clause_q51_a4 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.gnomeEstSpecialisVirtus ∧
  M.gnomeIudicatSecundumAltioraPrincipia ∧
  M.derivatioSynesis = .conclusioExPrincipiis ∧
  M.derivatioGnomeSupraLegem = .determinatio ∧
  ¬ M.gnomeIdemQuodSynesis ∧
  disputatio_3obj_refuted M id_II_II_q51_a4

def clause_q52_a1 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.consiliumEstInterSeptemDona ∧
  M.ratioHumanaIndigetMotioneDivina ∧
  disputatio_3obj_refuted M id_II_II_q52_a1

def clause_q52_a2 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.donumConsiliiRespondetPrudentiae ∧
  M.inferiusMovensPerficiturASuperiori ∧
  disputatio_3obj_refuted M id_II_II_q52_a2

def clause_q52_a3 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.donumConsiliiManetInPatriaEssentia ∧
  M.inquisitioDubiaCessatInPatria ∧
  ¬ M.qualConsiliumInPatria.simpliciter .comprehensorBeatus ∧
  M.qualConsiliumInPatria.secundumQuid ratio_SecundumEssentiam .comprehensorBeatus ∧
  ¬ M.qualConsiliumInPatria.secundumQuid ratio_SecundumInquisitionem .comprehensorBeatus ∧
  disputatio_3obj_refuted M id_II_II_q52_a3

def clause_q52_a4 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.quintaBeatitudoMisericordesRespondetConsilio ∧
  M.misericordiaEstUtilisAdBeatitudinem ∧
  M.ordoModalis.conveniens M.quintaBeatitudoMisericordesRespondetConsilio ∧
  disputatio_3obj_refuted M id_II_II_q52_a4

def clause_q53_a1 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.imprudentiaEstPeccatumUtPrivatio ∧
  ¬ M.imprudentiaEstPeccatumUtPuraNegatio ∧
  M.imprudentiaUtContrarietasEstPeccatum ∧
  disputatio_3obj_refuted M id_II_II_q53_a1

def clause_q53_a2 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.imprudentiaEstSpecialePeccatum ∧
  ¬ M.imprudentiaGeneraleSimpliciter ∧
  ¬ M.qualImprudentiaGenerale.simpliciter .vitiumImprudentiae ∧
  M.qualImprudentiaGenerale.secundumQuid ratio_GeneralisQuoadErrorem .vitiumImprudentiae ∧
  disputatio_3obj_refuted M id_II_II_q53_a2

def clause_q53_a3 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.praecipitatioEstPeccatumSubImprudentia ∧
  M.praecipitatioOmittitOrdinemConsilii ∧
  M.vitiumOppositumActuiPrudentiae .praecipitatio = .consiliari ∧
  disputatio_3obj_r2_dist M id_II_II_q53_a3

def clause_q53_a4 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.inconsideratioEstSpecialePeccatum ∧
  M.inconsideratioNegligitCircumstantias ∧
  M.vitiumOppositumActuiPrudentiae .inconsideratio = .iudicare ∧
  disputatio_3obj_refuted M id_II_II_q53_a4

def clause_q53_a5 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.inconstantiaEstVitiumSubImprudentia ∧
  M.inconstantiaDeficitInImperioRationis ∧
  M.inconstantiaOrigineExAppetituCompleturInRatione ∧
  M.vitiumOppositumActuiPrudentiae .inconstantia = .praecipere ∧
  disputatio_q53_a5_non_bij M

def clause_q53_a6 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.praedictaVitiaOriturExLuxuria ∧
  M.delectatioVenereaCorrumpitAestimationem ∧
  disputatio_3obj_refuted M id_II_II_q53_a6

def clause_q54_a1 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.negligentiaEstSpecialePeccatum ∧
  M.negligentiaEstDefectusDebitaeSollicitudinis ∧
  disputatio_3obj_refuted M id_II_II_q54_a1

def clause_q54_a2 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.negligentiaOpponiturPrudentiae ∧
  M.sollicitudoPertinetAdImperiumPrudentiae ∧
  ¬ M.negligentiaOpponiturSoliFortitudini ∧
  disputatio_4obj_refuted M id_II_II_q54_a2

def clause_q54_a3 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.negligentiaPotestEssePeccatumMortale ∧
  M.negligentiaCircaNecessariaEstMortale ∧
  ¬ M.negligentiaSemperEstPeccatumMortale ∧
  ¬ M.qualNegligentiaMortale.simpliciter ratio_NegligentiaLevis ∧
  M.qualNegligentiaMortale.secundumQuid .perAccidens ratio_NegligentiaLevis ∧
  disputatio_3obj_r1_dist M id_II_II_q54_a3

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Question 50 sub-conjunction (`II-II.q50.a1` – `II-II.q50.a4`). -/
def RespondeoBodyQ50 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  clause_q50_a1 M ∧ clause_q50_a2 M ∧ clause_q50_a3 M ∧ clause_q50_a4 M

/-- Question 51 sub-conjunction (`II-II.q51.a1` – `II-II.q51.a4`). -/
def RespondeoBodyQ51 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  clause_q51_a1 M ∧ clause_q51_a2 M ∧ clause_q51_a3 M ∧ clause_q51_a4 M

/-- Question 52 sub-conjunction (`II-II.q52.a1` – `II-II.q52.a4`). -/
def RespondeoBodyQ52 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  clause_q52_a1 M ∧ clause_q52_a2 M ∧ clause_q52_a3 M ∧ clause_q52_a4 M

/-- Question 53 sub-conjunction (`II-II.q53.a1` – `II-II.q53.a6`). -/
def RespondeoBodyQ53 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  clause_q53_a1 M ∧ clause_q53_a2 M ∧ clause_q53_a3 M ∧
  clause_q53_a4 M ∧ clause_q53_a5 M ∧ clause_q53_a6 M

/-- Question 54 sub-conjunction (`II-II.q54.a1` – `II-II.q54.a3`). -/
def RespondeoBodyQ54 (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  clause_q54_a1 M ∧ clause_q54_a2 M ∧ clause_q54_a3 M

/--
@provenance st_id="II-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "BonumCommune", "Consilium", "Virtus", "Habitus", "Beatitudo", "PeccatumMortale", "PeccatumVeniale", "Vitium"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 50-54 (21 articles), explicitly integrating ImplicitPremises IP-0501..IP-0505 and all bijective and non-bijective Disputatio graphs so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  allCoreIP M.ip ∧
  RespondeoBodyQ50 M ∧
  RespondeoBodyQ51 M ∧
  RespondeoBodyQ52 M ∧
  RespondeoBodyQ53 M ∧
  RespondeoBodyQ54 M

/-! ### Per-Article Adjudicated Theorems (All 21 Articles) -/

/--
@provenance st_id="II-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "BonumCommune", "Lex", "Virtus"]
@english_summary "Regnative prudence is the most perfect species of prudence because it governs human acts through command (imperium) with a special architectonic ratio of rule ordered to the common good (bonum commune) of the multitude (IP-0501). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q50_a1 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.regnativaEstSpeciesPrudentiae ∧
    M.regnativaPerfectissimaPerImperium ∧
    M.regnativaAdBonumCommuneCivitatis ∧
    (M.lexCommunis.adBonumCommune ∧ M.lexCommunis.aCuraCommunitatis) ∧
    disputatio_3obj_refuted M id_II_II_q50_a1 := by
  have hIP := hB.1.1
  have hBridge := (M.ip.bridge_ip_0501_regimen_et_bonum_commune hIP).1 M.lexCommunis
  rcases hB.2.1.1 with ⟨hReg, hPerf, hBC, hLex, hDisp⟩
  exact ⟨hReg, hPerf, hBC, hBridge hLex, hDisp⟩

/--
@provenance st_id="II-II.q50.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "BonumCommune", "Virtus"]
@english_summary "Political prudence is fittingly accounted a part of prudence because rational subjects are not passive instruments but move themselves freely in obeying a ruler's command, differing conceptually (differens ratione) from regnative prudence (IP-0501). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q50_a2 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0501_architectonica_regiminis_et_finis_communis ∧
    M.politicaEstParsPrudentiae ∧
    M.subditusMoveturCumLiberoArbitrio ∧
    ¬ M.subditusUtInstrumentumInanimatum ∧
    M.distRegnativaPolitica.idemRe ratio_Prudentia ratio_Prudentia ∧
    M.distRegnativaPolitica.differensRatione ratio_Regnativa ratio_Politica ∧
    disputatio_3obj_refuted M id_II_II_q50_a2 := by
  have hIP := hB.1.1
  rcases hB.2.1.2.1 with ⟨hPol, hLib, hNotInst, hIdem, hDiff, hDisp⟩
  exact ⟨hIP, hPol, hLib, hNotInst, hIdem, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q50.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "BonumCommune", "Habitus", "Virtus"]
@english_summary "Domestic prudence (oeconomica) is a distinct subjective part of prudence because the household holds an intermediate common good between the individual and the political city (IP-0501). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q50_a3 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.oeconomicaEstParsPrudentiae ∧
    M.domusEstMediaInterIndividuumEtCivitatem ∧
    M.speciesPrudentiaeDiversificanturPerFinem .regnativa ∧
    M.speciesPrudentiaeDiversificanturPerFinem .politica ∧
    M.speciesPrudentiaeDiversificanturPerFinem .oeconomica ∧
    disputatio_3obj_refuted M id_II_II_q50_a3 := by
  rcases hB.2.1.2.2.1 with ⟨hOec, hDom, hR, hP, hO, hDisp⟩
  exact ⟨hOec, hDom, hR, hP, hO, hDisp⟩

/--
@provenance st_id="II-II.q50.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Natura", "BonumCommune", "Virtus"]
@english_summary "Military prudence is a part of prudence rather than mere executive art because it directs military acts by reason to protect the common good against external enemies (IP-0501). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q50_a4 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.militarisEstParsPrudentiae ∧
    ¬ M.militarisEstPuraArsSinePrudentia ∧
    M.militarisOrdinaturAdTutelamBoniCommunis ∧
    M.speciesPrudentiaeDiversificanturPerFinem .militaris ∧
    disputatio_3obj_refuted M id_II_II_q50_a4 := by
  rcases hB.2.1.2.2.2 with ⟨hMil, hNotArs, hTut, hSp, hDisp⟩
  exact ⟨hMil, hNotArs, hTut, hSp, hDisp⟩

/--
@provenance st_id="II-II.q51.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Virtus", "ActusHumanus", "Ratio"]
@english_summary "Euboulia (deliberating well) is a human virtue because human virtue is ordered to a good human act (actusHumanus) and taking good counsel is a good act of practical reason (IP-0502). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q51_a1 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.eubouliaEstVirtus ∧
    M.beneConsiliariEstActusHumanusBonus ∧
    M.genusActusEubouliae = .actusHumanus ∧
    M.genusActusEubouliae ≠ .actusHominis ∧
    disputatio_3obj_refuted M id_II_II_q51_a1 := by
  rcases hB.2.2.1.1 with ⟨hVirt, hAct, hGen, hDisp⟩
  refine ⟨hVirt, hAct, hGen, ?_, hDisp⟩
  rw [hGen]
  decide

/--
@provenance st_id="II-II.q51.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Imperium", "Virtus", "Ratio"]
@english_summary "Euboulia is a special virtue distinct from prudence because practical reason has distinct acts—deliberating (consiliari), judging, and commanding (praecipere)—and euboulia is directed to good deliberation as a preparatory rule (IP-0502). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q51_a2 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0502_triplex_actus_rationis_practicae_et_principia ∧
    M.eubouliaEstSpecialisVirtusDistincta ∧
    M.actusPrincipalisPrudentiae = .praecipere ∧
    M.actusPropriusEubouliae = .consiliari ∧
    M.actusPrincipalisPrudentiae ≠ M.actusPropriusEubouliae ∧
    disputatio_3obj_refuted M id_II_II_q51_a2 := by
  have hIP := hB.1.2.1
  rcases hB.2.2.1.2.1 with ⟨hSpec, hPru, hEub, hDisp⟩
  refine ⟨hIP, hSpec, hPru, hEub, ?_, hDisp⟩
  rw [hPru, hEub]
  decide

/--
@provenance st_id="II-II.q51.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Lex", "Virtus", "SecundumQuid"]
@english_summary "Synesis is a special virtue distinct from euboulia and prudence because it perfects right judgment (iudicare) about things to be done according to common rules of law (IP-0502). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q51_a3 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.synesisEstSpecialisVirtus ∧
    M.actusPropriusSynesis = .iudicare ∧
    M.synesisIudicatSecundumLegemCommunem ∧
    ¬ M.synesisIdemQuodEuboulia ∧
    M.actusPropriusSynesis ≠ M.actusPropriusEubouliae ∧
    disputatio_3obj_r1_dist M id_II_II_q51_a3 := by
  have hEub := (thm_II_II_q51_a2 M hB).2.2.2.1
  rcases hB.2.2.1.2.2.1 with ⟨hSyn, hAct, hLex, hNotEub, hDisp⟩
  refine ⟨hSyn, hAct, hLex, hNotEub, ?_, hDisp⟩
  rw [hAct, hEub]
  decide

/--
@provenance st_id="II-II.q51.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Lex", "Virtus", "Ratio"]
@english_summary "Gnome is a special virtue distinct from synesis because cognitive habits differ by higher and lower principles: gnome judges exceptional cases according to higher natural equity above common positive law (IP-0502). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q51_a4 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    M.gnomeEstSpecialisVirtus ∧
    M.gnomeIudicatSecundumAltioraPrincipia ∧
    M.derivatioSynesis ≠ M.derivatioGnomeSupraLegem ∧
    ¬ M.gnomeIdemQuodSynesis ∧
    disputatio_3obj_refuted M id_II_II_q51_a4 := by
  have hIP := hB.1.2.1
  have hBridge := (M.ip.bridge_ip_0502_iudicium_et_derivatio_legis hIP).1
  rcases hB.2.2.1.2.2.2 with ⟨hGno, hAlt, hDS, hDG, hNotSyn, hDisp⟩
  refine ⟨hBridge, hGno, hAlt, ?_, hNotSyn, hDisp⟩
  rw [hDS, hDG]
  exact hBridge

/--
@provenance st_id="II-II.q52.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Ratio", "Motus", "Habitus"]
@english_summary "Counsel is rightly reckoned among the seven Gifts of the Holy Spirit because finite human reason cannot grasp all singular contingencies and requires divine motion in directing action (IP-0503). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q52_a1 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0503_motio_divina_consilii_et_convenientia_misericordiae ∧
    M.consiliumEstInterSeptemDona ∧
    M.ratioHumanaIndigetMotioneDivina ∧
    disputatio_3obj_refuted M id_II_II_q52_a1 := by
  have hIP := hB.1.2.2.1
  rcases hB.2.2.2.1.1 with ⟨hDon, hInd, hDisp⟩
  exact ⟨hIP, hDon, hInd, hDisp⟩

/--
@provenance st_id="II-II.q52.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Virtus", "Motus", "Ratio"]
@english_summary "The Gift of Counsel corresponds directly to the virtue of prudence because a lower moving principle (human reason in prudence) is perfected by being moved by a higher divine mover (IP-0503). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q52_a2 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.donumConsiliiRespondetPrudentiae ∧
    M.inferiusMovensPerficiturASuperiori ∧
    disputatio_3obj_refuted M id_II_II_q52_a2 := by
  rcases hB.2.2.2.1.2.1 with ⟨hResp, hInf, hDisp⟩
  exact ⟨hResp, hInf, hDisp⟩

/--
@provenance st_id="II-II.q52.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Essentia", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "The Gift of Counsel remains in heaven (comprehensorBeatus) as to its formal essence of docility to God, while discursive inquiry with doubt ceases (IP-0503). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q52_a3 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.donumConsiliiManetInPatriaEssentia ∧
    M.inquisitioDubiaCessatInPatria ∧
    ¬ M.qualConsiliumInPatria.simpliciter .comprehensorBeatus ∧
    M.qualConsiliumInPatria.secundumQuid ratio_SecundumEssentiam .comprehensorBeatus ∧
    ¬ M.qualConsiliumInPatria.secundumQuid ratio_SecundumInquisitionem .comprehensorBeatus ∧
    disputatio_3obj_refuted M id_II_II_q52_a3 := by
  have hIP := hB.1.2.2.1
  have hBridge := (M.ip.bridge_ip_0503_consilium_status_et_modalitas hIP).1
  rcases hB.2.2.2.1.2.2.1 with ⟨hEss, hCess, hNSimp, hSecEss, hNSecInq, hDisp⟩
  exact ⟨hBridge, hEss, hCess, hNSimp, hSecEss, hNSecInq, hDisp⟩

/--
@provenance st_id="II-II.q52.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Beatitudo", "Conveniens"]
@english_summary "The fifth beatitude (beati misericordes) fittingly (conveniens) corresponds to the Gift of Counsel because counsel concerns things useful for the end of beatitude and works of mercy are supreme means to obtain mercy (IP-0503). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q52_a4 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.quintaBeatitudoMisericordesRespondetConsilio ∧
    M.misericordiaEstUtilisAdBeatitudinem ∧
    M.ordoModalis.conveniens M.quintaBeatitudoMisericordesRespondetConsilio ∧
    M.ordoModalis.possibile M.quintaBeatitudoMisericordesRespondetConsilio ∧
    disputatio_3obj_refuted M id_II_II_q52_a4 := by
  have hIP := hB.1.2.2.1
  have hPoss := (M.ip.bridge_ip_0503_consilium_status_et_modalitas hIP).2
  rcases hB.2.2.2.1.2.2.2 with ⟨hBeat, hMis, hConv, hDisp⟩
  exact ⟨hBeat, hMis, hConv, hPoss M.ordoModalis _ hConv, hDisp⟩

/--
@provenance st_id="II-II.q53.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "ActusHumanus", "Ratio", "Virtus"]
@english_summary "Imprudence is a sin not as a pure negation, but as a culpable privation of due practical rectitude or positive contrariety to prudence in human acts (IP-0504). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q53_a1 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.imprudentiaEstPeccatumUtPrivatio ∧
    ¬ M.imprudentiaEstPeccatumUtPuraNegatio ∧
    M.imprudentiaUtContrarietasEstPeccatum ∧
    disputatio_3obj_refuted M id_II_II_q53_a1 := by
  have hIP := hB.1.2.2.2.1
  have hGen := (M.ip.bridge_ip_0504_actus_et_privatio hIP).1
  rcases hB.2.2.2.2.1.1 with ⟨hPriv, hNotNeg, hCont, hDisp⟩
  exact ⟨hIP, hGen, hPriv, hNotNeg, hCont, hDisp⟩

/--
@provenance st_id="II-II.q53.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Imprudence is a special sin simpliciter by direct opposition to prudence, even though it is general secundum quid insofar as every sin involves some practical error of reason (IP-0504). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q53_a2 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.imprudentiaEstSpecialePeccatum ∧
    ¬ M.imprudentiaGeneraleSimpliciter ∧
    ¬ M.qualImprudentiaGenerale.simpliciter .vitiumImprudentiae ∧
    M.qualImprudentiaGenerale.secundumQuid ratio_GeneralisQuoadErrorem .vitiumImprudentiae ∧
    disputatio_3obj_refuted M id_II_II_q53_a2 := by
  have hIP := hB.1.2.2.2.1
  rcases hB.2.2.2.2.1.2.1 with ⟨hSpec, hNGen, hNSimp, hSec, hDisp⟩
  have hD := (M.ip.bridge_ip_0504_actus_et_privatio hIP).2
    M.qualImprudentiaGenerale .vitiumImprudentiae ratio_GeneralisQuoadErrorem hNSimp hSec
  exact ⟨hSpec, hNGen, hD.1, hD.2, hDisp⟩

/--
@provenance st_id="II-II.q53.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Vitium", "Motus", "SecundumQuid"]
@english_summary "Precipitation (temerity) is a special sin under imprudence because it skips the orderly steps of deliberation (consilium) and rushes headlong into action (IP-0504). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q53_a3 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.praecipitatioEstPeccatumSubImprudentia ∧
    M.praecipitatioOmittitOrdinemConsilii ∧
    M.vitiumOppositumActuiPrudentiae .praecipitatio = .consiliari ∧
    disputatio_3obj_r2_dist M id_II_II_q53_a3 := by
  rcases hB.2.2.2.2.1.2.2.1 with ⟨hPraec, hOm, hOp, hDisp⟩
  exact ⟨hPraec, hOm, hOp, hDisp⟩

/--
@provenance st_id="II-II.q53.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Vitium", "Ratio"]
@english_summary "Thoughtlessness (inconsideratio) is a special sin under imprudence because it fails to attend to the circumstances (circumstantia) and rules required for right practical judgment (IP-0504). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q53_a4 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.inconsideratioEstSpecialePeccatum ∧
    M.inconsideratioNegligitCircumstantias ∧
    M.vitiumOppositumActuiPrudentiae .inconsideratio = .iudicare ∧
    disputatio_3obj_refuted M id_II_II_q53_a4 := by
  rcases hB.2.2.2.2.1.2.2.2.1 with ⟨hInc, hNeg, hOp, hDisp⟩
  exact ⟨hInc, hNeg, hOp, hDisp⟩

/--
@provenance st_id="II-II.q53.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Electio", "Vitium", "Ratio"]
@english_summary "Inconstancy is a vice contained under imprudence because, though originating in the appetite, it is formally completed by practical reason failing in its command (imperium) to carry through a good purpose (IP-0504). Non-bijective Disputatio: RES_1 resolves OBJ_1, OBJ_2, and OBJ_3 while RES_2->OBJ_2 and RES_3->OBJ_3. [RES_1->OBJ_1,OBJ_2,OBJ_3:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q53_a5 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.inconstantiaEstVitiumSubImprudentia ∧
    M.inconstantiaDeficitInImperioRationis ∧
    M.inconstantiaOrigineExAppetituCompleturInRatione ∧
    M.vitiumOppositumActuiPrudentiae .inconstantia = .praecipere ∧
    disputatio_q53_a5_non_bij M := by
  rcases hB.2.2.2.2.1.2.2.2.2.1 with ⟨hInconst, hDef, hOrig, hOp, hDisp⟩
  exact ⟨hInconst, hDef, hOrig, hOp, hDisp⟩

/--
@provenance st_id="II-II.q53.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "Consilium", "Imperium"]
@english_summary "Precipitation, thoughtlessness, and inconstancy chiefly arise from lust (luxuria) because vehement carnal pleasure absorbs attention and corrupts practical estimation (IP-0504). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q53_a6 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.praedictaVitiaOriturExLuxuria ∧
    M.delectatioVenereaCorrumpitAestimationem ∧
    disputatio_3obj_refuted M id_II_II_q53_a6 := by
  rcases hB.2.2.2.2.1.2.2.2.2.2 with ⟨hLux, hDel, hDisp⟩
  exact ⟨hLux, hDel, hDisp⟩

/--
@provenance st_id="II-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "ActusHumanus"]
@english_summary "Negligence is a special sin consisting formally in the voluntary lack of due interior solicitude (IP-0505). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q54_a1 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.ip.ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae ∧
    M.negligentiaEstSpecialePeccatum ∧
    M.negligentiaEstDefectusDebitaeSollicitudinis ∧
    disputatio_3obj_refuted M id_II_II_q54_a1 := by
  have hIP := hB.1.2.2.2.2
  rcases hB.2.2.2.2.2.1 with ⟨hNeg, hDef, hDisp⟩
  exact ⟨hIP, hNeg, hDef, hDisp⟩

/--
@provenance st_id="II-II.q54.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Virtus"]
@english_summary "Negligence is directly opposed to prudence because it is opposed to solicitude, which pertains to prudence's principal act of prompting and commanding (imperium) action (IP-0505). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q54_a2 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.negligentiaOpponiturPrudentiae ∧
    M.sollicitudoPertinetAdImperiumPrudentiae ∧
    ¬ M.negligentiaOpponiturSoliFortitudini ∧
    disputatio_4obj_refuted M id_II_II_q54_a2 := by
  rcases hB.2.2.2.2.2.2.1 with ⟨hOpp, hSoll, hNFort, hDisp⟩
  exact ⟨hOpp, hSoll, hNFort, hDisp⟩

/--
@provenance st_id="II-II.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Negligence can be a mortal sin simpliciter when omitting what is necessary for salvation or out of contempt, while remaining venial secundum quid in non-obligatory or remiss omissions (IP-0505). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q54_a3 (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter ratio_NegligentiaLevis ∧
      P.secundumQuid .perAccidens ratio_NegligentiaLevis) ∧
    M.negligentiaPotestEssePeccatumMortale ∧
    M.negligentiaCircaNecessariaEstMortale ∧
    ¬ M.negligentiaSemperEstPeccatumMortale ∧
    ¬ M.qualNegligentiaMortale.simpliciter ratio_NegligentiaLevis ∧
    M.qualNegligentiaMortale.secundumQuid .perAccidens ratio_NegligentiaLevis ∧
    disputatio_3obj_r1_dist M id_II_II_q54_a3 := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_0505_negligentia_et_gravitas hIP
  rcases hB.2.2.2.2.2.2.2 with ⟨hPot, hNec, hNSemp, hNSimp, hSec, hDisp⟩
  exact ⟨hBridge, hPot, hNec, hNSemp, hNSimp, hSec, hDisp⟩

/-! ### Explicit Non-Bijective Disputatio Landmark (`II-II.q53.a5`) -/

/--
@provenance st_id="II-II.q53.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Vitium", "Ratio"]
@english_summary "Explicit non-bijective Disputatio theorem for II-II.q53.a5 certifying 3 OBJ, 1 SC, 3 RES with RES_1 resolving all three objections (OBJ_1, OBJ_2, OBJ_3) alongside RES_2->OBJ_2 and RES_3->OBJ_3, breaking any 1-to-1 bijection."
-/
theorem disputatio_II_II_q53_a5_non_bijective
    (M : II_II_Q50_Q54_DePrudentiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q53_a5 ∧
    M.numObiectiones id_II_II_q53_a5 = 3 ∧
    M.numSedContra id_II_II_q53_a5 = 1 ∧
    M.numResponsiones id_II_II_q53_a5 = 3 ∧
    M.resolvit id_II_II_q53_a5 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q53_a5 1 2 .refutedPremise ∧
    M.resolvit id_II_II_q53_a5 1 3 .refutedPremise ∧
    M.resolvit id_II_II_q53_a5 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q53_a5 3 3 .refutedPremise ∧
    (rel_q53_a5 .res1 .obj1 ∧ rel_q53_a5 .res1 .obj2 ∧ rel_q53_a5 .res1 .obj3 ∧
     rel_q53_a5 .res2 .obj2 ∧ rel_q53_a5 .res3 .obj3) := by
  have h5 := (thm_II_II_q53_a5 M hB).2.2.2.2
  rcases h5 with ⟨hNB, hObj, hSC, hRes, h11, h12, h13, h22, h33⟩
  refine ⟨hNB, hObj, hSC, hRes, h11, h12, h13, h22, h33, ?_⟩
  exact ⟨Or.inl rfl, Or.inl rfl, Or.inl rfl, Or.inr (Or.inl ⟨rfl, rfl⟩), Or.inr (Or.inr ⟨rfl, rfl⟩)⟩

/-! ### Constructive Consistency and Non-Vacuity Witnesses -/

private def canonicalWitness : II_II_Q50_Q54_DePrudentiaState where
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
  lexCommunis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun a => a = .praecipere
  }
  distRegnativaPolitica := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualConsiliumInPatria := {
    simpliciter := fun s => s = .inVia
    secundumQuid := fun r s => r = ratio_SecundumEssentiam ∧ s = .comprehensorBeatus
  }
  qualImprudentiaGenerale := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_GeneralisQuoadErrorem ∧ x = .vitiumImprudentiae
  }
  qualNegligentiaMortale := {
    simpliciter := fun _ => False
    secundumQuid := fun m x => m = .perAccidens ∧ x = ratio_NegligentiaLevis
  }
  regnativaEstSpeciesPrudentiae := True
  regnativaPerfectissimaPerImperium := True
  regnativaAdBonumCommuneCivitatis := True
  politicaEstParsPrudentiae := True
  subditusMoveturCumLiberoArbitrio := True
  subditusUtInstrumentumInanimatum := False
  oeconomicaEstParsPrudentiae := True
  domusEstMediaInterIndividuumEtCivitatem := True
  speciesPrudentiaeDiversificanturPerFinem := fun _ => True
  militarisEstParsPrudentiae := True
  militarisEstPuraArsSinePrudentia := False
  militarisOrdinaturAdTutelamBoniCommunis := True
  eubouliaEstVirtus := True
  beneConsiliariEstActusHumanusBonus := True
  genusActusEubouliae := .actusHumanus
  eubouliaEstSpecialisVirtusDistincta := True
  actusPrincipalisPrudentiae := .praecipere
  actusPropriusEubouliae := .consiliari
  synesisEstSpecialisVirtus := True
  actusPropriusSynesis := .iudicare
  synesisIudicatSecundumLegemCommunem := True
  synesisIdemQuodEuboulia := False
  gnomeEstSpecialisVirtus := True
  gnomeIudicatSecundumAltioraPrincipia := True
  derivatioSynesis := .conclusioExPrincipiis
  derivatioGnomeSupraLegem := .determinatio
  gnomeIdemQuodSynesis := False
  consiliumEstInterSeptemDona := True
  ratioHumanaIndigetMotioneDivina := True
  donumConsiliiRespondetPrudentiae := True
  inferiusMovensPerficiturASuperiori := True
  donumConsiliiManetInPatriaEssentia := True
  inquisitioDubiaCessatInPatria := True
  quintaBeatitudoMisericordesRespondetConsilio := True
  misericordiaEstUtilisAdBeatitudinem := True
  imprudentiaEstPeccatumUtPrivatio := True
  imprudentiaEstPeccatumUtPuraNegatio := False
  imprudentiaUtContrarietasEstPeccatum := True
  imprudentiaEstSpecialePeccatum := True
  imprudentiaGeneraleSimpliciter := False
  praecipitatioEstPeccatumSubImprudentia := True
  praecipitatioOmittitOrdinemConsilii := True
  inconsideratioEstSpecialePeccatum := True
  inconsideratioNegligitCircumstantias := True
  inconstantiaEstVitiumSubImprudentia := True
  inconstantiaDeficitInImperioRationis := True
  inconstantiaOrigineExAppetituCompleturInRatione := True
  vitiumOppositumActuiPrudentiae := fun v =>
    match v with
    | .praecipitatio => .consiliari
    | .inconsideratio => .iudicare
    | .inconstantia => .praecipere
  praedictaVitiaOriturExLuxuria := True
  delectatioVenereaCorrumpitAestimationem := True
  negligentiaEstSpecialePeccatum := True
  negligentiaEstDefectusDebitaeSollicitudinis := True
  negligentiaOpponiturPrudentiae := True
  sollicitudoPertinetAdImperiumPrudentiae := True
  negligentiaOpponiturSoliFortitudini := False
  negligentiaPotestEssePeccatumMortale := True
  negligentiaCircaNecessariaEstMortale := True
  negligentiaSemperEstPeccatumMortale := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q54_a2 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q54_a2 then 4 else 3
  resolvit := fun aid res obj mode =>
    if aid = id_II_II_q51_a3 ∨ aid = id_II_II_q54_a3 then
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)
    else if aid = id_II_II_q53_a3 then
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)
    else if aid = id_II_II_q53_a5 then
      mode = .refutedPremise ∧
      ((res = 1 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
       (res = 2 ∧ obj = 2) ∨
       (res = 3 ∧ obj = 3))
    else if aid = id_II_II_q54_a2 then
      mode = .refutedPremise ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4)
    else
      mode = .refutedPremise ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3)
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q53_a5

/--
@provenance st_id="II-II.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q50_Q54_DePrudentiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0501_holds, defaultIP_0502_holds, defaultIP_0503_holds,
           defaultIP_0504_holds, defaultIP_0505_holds⟩, ?_⟩
  simp [RespondeoBodyQ50, RespondeoBodyQ51, RespondeoBodyQ52, RespondeoBodyQ53, RespondeoBodyQ54,
        clause_q50_a1, clause_q50_a2, clause_q50_a3, clause_q50_a4,
        clause_q51_a1, clause_q51_a2, clause_q51_a3, clause_q51_a4,
        clause_q52_a1, clause_q52_a2, clause_q52_a3, clause_q52_a4,
        clause_q53_a1, clause_q53_a2, clause_q53_a3, clause_q53_a4, clause_q53_a5, clause_q53_a6,
        clause_q54_a1, clause_q54_a2, clause_q54_a3,
        disputatio_3obj_refuted, disputatio_3obj_r1_dist, disputatio_3obj_r2_dist,
        disputatio_4obj_refuted, disputatio_q53_a5_non_bij,
        canonicalWitness, estLexVera,
        ratio_Prudentia, ratio_Regnativa, ratio_Politica,
        ratio_SecundumEssentiam, ratio_SecundumInquisitionem,
        ratio_GeneralisQuoadErrorem, ratio_NegligentiaLevis,
        id_II_II_q50_a1, id_II_II_q50_a2, id_II_II_q50_a3, id_II_II_q50_a4,
        id_II_II_q51_a1, id_II_II_q51_a2, id_II_II_q51_a3, id_II_II_q51_a4,
        id_II_II_q52_a1, id_II_II_q52_a2, id_II_II_q52_a3, id_II_II_q52_a4,
        id_II_II_q53_a1, id_II_II_q53_a2, id_II_II_q53_a3, id_II_II_q53_a4,
        id_II_II_q53_a5, id_II_II_q53_a6,
        id_II_II_q54_a1, id_II_II_q54_a2, id_II_II_q54_a3]

/--
@provenance st_id="II-II.q53.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "PeccatumMortale"]
@english_summary "Non-vacuity proof demonstrating representative mutant states (reducing military prudence to pure art, treating imprudence as pure negation, or forcing all negligence to be mortal sin) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q50_Q54_DePrudentiaState, M.militarisEstPuraArsSinePrudentia ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q50_Q54_DePrudentiaState, M.imprudentiaEstPeccatumUtPuraNegatio ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q50_Q54_DePrudentiaState, M.negligentiaSemperEstPeccatumMortale ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with militarisEstPuraArsSinePrudentia := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with imprudentiaEstPeccatumUtPuraNegatio := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with negligentiaSemperEstPeccatumMortale := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q50_a4 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q53_a1 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q54_a3 _ hB).2.2.2.1 trivial

end FormalSumma.Adjudicated.II_II_Q50_Q54_DePrudentia
