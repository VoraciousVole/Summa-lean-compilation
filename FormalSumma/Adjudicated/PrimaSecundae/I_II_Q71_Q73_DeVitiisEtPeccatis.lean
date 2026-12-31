import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Essentia", "Virtus", "Vitium", "Natura", "Habitus", "Motus", "Possibile", "PeccatumMortale", "PeccatumVeniale", "Accidens", "PerSe", "PerAccidens", "Voluntarium", "Ratio", "ActusHumanus", "Lex", "LexAeterna", "Iustitia", "Intentio", "Substantia", "Simpliciter", "SecundumQuid", "Circumstantia", "Persona"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 71-73 (I_II_Q71_Q73_DeVitiisEtPeccatis, 25 articles): Nature of Vice and Sin (q. 71), Specific Distinction of Sins (q. 72), and Comparative Gravity of Sins (q. 73). Imports Kernel interfaces and ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis (IP-0711..IP-0715), explicitly models both non-bijective Disputatio articles (I-II.q72.a2 and I-II.q72.a4), and exposes open Prop fields for Ω₀ instantiation and counterfeit-satisfiable mutant refutation."
-/

namespace FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis

/-! ## Adjudicated Cluster Vocabulary -/

/-- Structural loci within an article's Scholastic *Disputatio* (covering up to 5 objections/replies and direct *Respondeo* resolution). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Respectus of human nature in evaluating vice (`ST I-II, q. 71, a. 2`). -/
inductive RespectusNaturae where
  | naturaRationalis
  | naturaSensitivaParticularis
  deriving DecidableEq, Repr

/-- Respectus comparing a habit of vice and a vicious act (`ST I-II, q. 71, a. 3`). -/
inductive RespectusPeioris where
  | inActuEtPerfectione
  | inPermanentiDispositione
  | inInclinationeAdMalum
  deriving DecidableEq, Repr

/-- Origin mode of a virtuous habit (`ST I-II, q. 71, a. 4`). -/
inductive ModusHabitus where
  | acquisitus
  | infusus
  deriving DecidableEq, Repr

/-- Respectus of compatibility between sin and virtue (`ST I-II, q. 71, a. 4`). -/
inductive RespectusCompatibilitatis where
  | secundumHabitum
  | secundumActum
  deriving DecidableEq, Repr

/-- Debt-of-punishment genus dividing mortal and venial sin (`ST I-II, q. 71, a. 4`; `q. 72, a. 5`). -/
inductive GenusReatus where
  | peccatumMortale
  | peccatumVeniale
  deriving DecidableEq, Repr

/-- Punishment corresponding to mortal vs. venial guilt (`ST I-II, q. 72, a. 5`). -/
inductive ReatusPoenae where
  | poenaAeterna
  | poenaTemporalis
  deriving DecidableEq, Repr

/-- Material act modes named in Augustine's definition of sin (`ST I-II, q. 71, a. 6`). -/
inductive FormaActusPeccati where
  | dictum
  | factum
  | concupitum
  deriving DecidableEq, Repr

/-- Object pleasure distinguishing spiritual from carnal sins (`ST I-II, q. 72, a. 2`; `q. 73, a. 5`). -/
inductive GenusDelectationis where
  | spiritualis
  | carnalis
  deriving DecidableEq, Repr

/-- The four Aristotelian causal genera (`ST I-II, q. 72, a. 3`). -/
inductive GenusCausaAristotelica where
  | materialis
  | formalis
  | efficiens
  | finalis
  deriving DecidableEq, Repr

/-- Threefold proximate due order disrupted by sin (`ST I-II, q. 72, a. 4`). -/
inductive OrdoPeccati where
  | inDeum
  | inSeipsum
  | inProximum
  deriving DecidableEq, Repr

/-- Conceptual aspects of violating eternal law commonly vs. disrupting a proximate order (`ST I-II, q. 72, a. 4`). -/
inductive AspectusViolationis where
  | contraLegemAeternamCommuniter
  | contraOrdinemProximum
  deriving DecidableEq, Repr

/-- Material vs. formal respect comparing commission and omission (`ST I-II, q. 72, a. 6`). -/
inductive RespectusMaterialisFormalis where
  | materialiter
  | formaliter
  deriving DecidableEq, Repr

/-- Three progressive stages within a single sinful movement (`ST I-II, q. 72, a. 7`). -/
inductive GradusProcessusPeccati where
  | cogitatio
  | locutio
  | opus
  deriving DecidableEq, Repr

/-- Respectus qualifying progression in thought, word, and deed (`ST I-II, q. 72, a. 7`). -/
inductive RespectusProcessus where
  | gradusUniusMotus
  | speciesIndependens
  deriving DecidableEq, Repr

/-- Contrary ways of departing from the mean of virtue (`ST I-II, q. 72, a. 8`). -/
inductive DeviatioAMedio where
  | abundantia
  | defectus
  deriving DecidableEq, Repr

/-- Accidental circumstance vs. circumstance entering the condition of the object (`ST I-II, q. 72, a. 9`). -/
inductive ModusCircumstantiae where
  | mereAccidens
  | inCondicioneObiecti
  deriving DecidableEq, Repr

/-- Respectus comparing spiritual and carnal sins in guilt vs. outward shame/infamy (`ST I-II, q. 73, a. 5`). -/
inductive RespectusGravitatis where
  | culpa
  | turpitudoEtInfamia
  deriving DecidableEq, Repr

/-- Intrinsic voluntary source of sin (`ST I-II, q. 73, a. 6`). -/
inductive CausaPeccati where
  | exIgnorantia
  | exInfirmitate
  | exCertaMalitia
  deriving DecidableEq, Repr

/-- Ways in which a circumstance aggravates a sin (`ST I-II, q. 73, a. 7`). -/
inductive ModusCircumstantiaeAggravantis where
  | mutatSpeciem
  | multiplicatEandemSpeciem
  | augetDeordinationem
  deriving DecidableEq, Repr

/-- Epistemic, volitional, and causal relation of harm (*nocumentum*) to sin (`ST I-II, q. 73, a. 8`). -/
inductive RelatioNocumenti where
  | praevisumEtIntentum
  | praevisumNonIntentum
  | necPraevisumNecIntentumPerSe
  | necPraevisumNecIntentumPerAccidens
  deriving DecidableEq, Repr

/-- Direct vs. indirect aggravation by harm (`ST I-II, q. 73, a. 8`). -/
inductive RespectusNocumenti where
  | directe
  | indirecte
  deriving DecidableEq, Repr

/-- Respectus of deliberation vs. sudden passion in the sinning person (`ST I-II, q. 73, a. 10`). -/
inductive RespectusDeliberationis where
  | exDeliberatione
  | exSubreptionePassionis
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q71_Q73_DeVitiisEtPeccatis`.
Every doctrinal thesis across `ST I-II, qq. 71-73` is exposed as an independent `Prop` field
(or Kernel `Prop`-valued interface) alongside `ip : ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis`,
enabling faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q71_Q73_DeVitiisEtPeccatisState where
  /-- Explicit Scholastic, Aristotelian, and Patristic bridge premises (`IP-0711`..`IP-0715`). -/
  ip : ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis
  /-- Carrier domain type for relational vice/act, harm/intention, and person/deliberation predicates. -/
  U : Type
  /-- Three-tier Thomistic modality (`OrdoModalis`). -/
  ordoModalis : OrdoModalis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q71 aa. 1-6: Nature of vice and sin
  vitiumHabitusMalusContrariusVirtuti           : Prop
  peccatumActusMalusContrariusActuiVirtutis     : Prop
  vitiumNonEstVirtus                            : Prop
  vitiumSecundumNaturam                         : QualifiedPred Unit RespectusNaturae
  virtusSecundumNaturamRationalem               : Prop
  habitusInterPotentiamEtActum                  : Prop
  actusVitiosusPeiorVitioSimpliciter            : Prop
  estVitium                                     : U → Prop
  estActusPeccati                               : U → Prop
  actusVitiiEiusdem                             : U → U → Prop
  vitiumPeiusActu                               : QualifiedPred (U × U) RespectusPeioris
  simulCumVirtute                               : QualifiedPred ModusHabitus RespectusCompatibilitatis
  peccatumCumInfusa                             : GenusReatus → Prop
  peccatumMortaleDestruitInfusamStatim          : Prop
  peccatumVenialeNonDestruitInfusam             : Prop
  omnePeccatumExigitActumVoluntarium            : Prop
  commissioHabetActumDirectum                   : Prop
  omissioHabetActumInterioremVelPraecedentem    : Prop
  omissioPotestCarereActuExteriore              : Prop
  lexAeterna                                    : Lex Unit
  definitioAugustiniConveniens                  : Prop
  formaActusPeccatiAdmissa                      : FormaActusPeccati → Prop
  peccatumEstActusHumanusContraLegemAeternam    : Prop
  -- Q72 aa. 1-9: Specific distinction of sins
  specificatioPerObiectumFormale                : Prop
  specificatioNonPerSolamPrivationem            : Prop
  modusSpecificationisObiecti                   : CausalitasModus
  delectatioDistinguens                         : GenusDelectationis → Prop
  spiritualeEtCarnaleDistinctaSpecie            : Prop
  spiritualeEtCarnaleExclusiva                  : Prop
  modusCausalitatisSpeciei                      : GenusCausaAristotelica → CausalitasModus
  contraDeumCommuniter                          : Prop
  ordoProximusSpeciei                           : OrdoPeccati → Prop
  ordinesDiversificantSpeciem                   : Prop
  distinctioViolationisLegisEtOrdinis           : DistinctioReEtRatione AspectusViolationis
  mortaleAvertitAFineEtIrreparabile             : Prop
  venialeConservatFinemEtReparabile             : Prop
  reatusPoenae                                  : GenusReatus → ReatusPoenae
  differentiaConstitutivaExFine                 : Prop
  differentiaConsequensExReatu                  : Prop
  reatusSolusNonEstConstitutivus                : Prop
  commissioOmissioDifferunt                     : QualifiedPred Unit RespectusMaterialisFormalis
  processusGradus                               : GradusProcessusPeccati → Prop
  processusDiversificatSpeciem                  : QualifiedPred Unit RespectusProcessus
  deviatioAMedioDiversificatSpeciem             : DeviatioAMedio → DeviatioAMedio → Prop
  mediumVirtutisPeccati                         : MediumVirtutis → Prop
  excessusEtDefectusContrariiMotus              : Prop
  circumstantiaPerSeAccidens                    : Prop
  circumstantiaDiversificatSpeciem              : ModusCircumstantiae → Prop
  circumstantiaInCondicioneObiectiCumRepugnantia : ModusCircumstantiae → Prop
  -- Q73 aa. 1-10: Comparative gravity of sins
  omniaPeccataConnexa                           : Prop
  peccataDiverguntInBonisCommutabilibus         : Prop
  peccatumMortaleSeparatACaritate               : Prop
  omniaPeccataAequalia                          : Prop
  gradusRecessusARatione                        : Prop
  danturPeccataGraviora                         : Prop
  gravitasAttenditurSecundumObiectumCeterisParibus : Prop
  obiectumDigniusPeccatumGravius                : Prop
  gravitasSecundumVirtutemOppositam             : CausalitasModus → Prop
  theologicaNobiliorMoraliEtIntellectuali       : Prop
  carnaleGraviusSpirituali                      : QualifiedPred Unit RespectusGravitatis
  spiritualeMaiorisCulpaeCeterisParibus         : Prop
  malitiaGraviorInfirmitateCeterisParibus       : Prop
  infirmitasGraviorIgnorantiaCeterisParibus     : Prop
  augetVoluntariumAggravat                      : Prop
  diminuitVoluntariumNonAggravat                : Prop
  circumstantiaAggravat                         : ModusCircumstantiaeAggravantis → Prop
  mutatioSpecieiExCondicioneObiecti             : Prop
  nocumentumAggravat                            : RelatioNocumenti → Prop
  nocumentumPraevisumDirecte                    : Prop
  estNocumentum                                 : U → Prop
  intentioNocumenti                             : U → U → Prop
  relatioNocumentiDe                            : U → U → RelatioNocumenti
  nocumentumImprovPerSe                         : QualifiedPred (U × U) RespectusNocumenti
  relatioIustitiaeOffensae                      : RelatioIurisEtLegis Unit Unit
  ontologiaDignitatisDivinae                    : OntologiaPrima Unit
  deusGradusActusPurus                          : ontologiaDignitatisDivinae.gradus () = GradusEntis.actusPurusDeus
  personaInQuamUtObiectum                       : Prop
  dignitasVelVinculumPersonaeOffensaeAggravat   : Prop
  personaPeccans                                : U → U → Prop
  exDeliberationePeccans                        : U → Prop
  personaPeccansAggravat                        : QualifiedPred (U × U) RespectusDeliberationis
  aggravatioExObligationeGratitudineEtScandalo  : Prop

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Exact 4-objection *Disputatio* pattern for `I-II.q71.a2` (`RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID`). -/
def disputatio_q71_a2 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  M.disputatioEdge ⟨"I-II.q71.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q71.a2"⟩ .res4 .obj4 .refutedPremise

/-- Exact 5-objection refutation pattern for `I-II.q71.a6`. -/
def disputatio_q71_a6 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  M.disputatioEdge ⟨"I-II.q71.a6"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a6"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a6"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a6"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a6"⟩ .res5 .obj5 .refutedPremise

/-- Exact non-bijective *Disputatio* pattern for `I-II.q72.a2` (`4 OBJ, 3 RES, DirectResp:OBJ_2`). -/
def disputatio_q72_a2_nonbij (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  M.disputatioEdge ⟨"I-II.q72.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a2"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q72.a2"⟩ .res2 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a2"⟩ .res3 .obj4 .refutedPremise ∧
  ¬ (∃ r : LocusDisputationis, ∃ st : DisputatioRelatio,
      r ≠ .respondeo ∧ M.disputatioEdge ⟨"I-II.q72.a2"⟩ r .obj2 st)

/-- Exact non-bijective many-to-many *Disputatio* pattern for `I-II.q72.a4`
(`RES_1->OBJ_1,OBJ_2,OBJ_3`, `RES_2->OBJ_2`, `RES_3->OBJ_3`). -/
def disputatio_q72_a4_nonbij (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  M.disputatioEdge ⟨"I-II.q72.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a4"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a4"⟩ .res1 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a4"⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q71.a1`: vice is contrary to virtue and sin to virtuous act (`IP-0711`). -/
def clause_q71_a1 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    M.vitiumHabitusMalusContrariusVirtuti ∧
    M.peccatumActusMalusContrariusActuiVirtutis ∧
    M.vitiumNonEstVirtus) ∧
  disputatio_3obj_refuted M "I-II.q71.a1"

/-- `I-II.q71.a2`: vice is *simpliciter* contrary to human rational nature, *secundum quid* compatible with sensitive appetite (`IP-0711`). -/
def clause_q71_a2 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    ¬ M.vitiumSecundumNaturam.simpliciter () ∧
    ¬ M.vitiumSecundumNaturam.secundumQuid .naturaRationalis () ∧
    M.vitiumSecundumNaturam.secundumQuid .naturaSensitivaParticularis () ∧
    M.virtusSecundumNaturamRationalem) ∧
  disputatio_q71_a2 M

/-- `I-II.q71.a3`: vicious act is *simpliciter* worse than vice of the same species; habit is worse *secundum quid* in permanence and proneness (`IP-0711`). -/
def clause_q71_a3 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    M.habitusInterPotentiamEtActum ∧
    M.actusVitiosusPeiorVitioSimpliciter ∧
    (∃ v a : M.U, M.estVitium v ∧ M.estActusPeccati a ∧ M.actusVitiiEiusdem a v) ∧
    (∀ v a : M.U, M.estVitium v → M.estActusPeccati a → M.actusVitiiEiusdem a v →
      ¬ M.vitiumPeiusActu.simpliciter (v, a) ∧
      ¬ M.vitiumPeiusActu.secundumQuid .inActuEtPerfectione (v, a) ∧
      M.vitiumPeiusActu.secundumQuid .inPermanentiDispositione (v, a) ∧
      M.vitiumPeiusActu.secundumQuid .inInclinationeAdMalum (v, a))) ∧
  M.disputatioEdge ⟨"I-II.q71.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q71.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q71.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q71.a4`: compatibility of sin with acquired vs. infused virtue (`IP-0711`). -/
def clause_q71_a4 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    ¬ M.simulCumVirtute.simpliciter .acquisitus ∧
    ¬ M.simulCumVirtute.secundumQuid .secundumActum .acquisitus ∧
    M.simulCumVirtute.secundumQuid .secundumHabitum .acquisitus ∧
    M.ordoModalis.possibile (M.simulCumVirtute.secundumQuid .secundumHabitum .acquisitus) ∧
    ¬ M.peccatumCumInfusa .peccatumMortale ∧
    M.peccatumMortaleDestruitInfusamStatim ∧
    M.ordoModalis.possibile (M.peccatumCumInfusa .peccatumVeniale) ∧
    M.peccatumVenialeNonDestruitInfusam) ∧
  M.disputatioEdge ⟨"I-II.q71.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q71.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q71.a5`: every sin, including omission, includes a voluntary act (`IP-0712`). -/
def clause_q71_a5 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0712_actus_voluntarius_omissionis_et_lex_aeterna →
    M.omnePeccatumExigitActumVoluntarium ∧
    M.commissioHabetActumDirectum ∧
    M.omissioHabetActumInterioremVelPraecedentem ∧
    M.omissioPotestCarereActuExteriore) ∧
  disputatio_3obj_refuted M "I-II.q71.a5"

/-- `I-II.q71.a6`: Augustine's definition of sin against `LexAeterna` (`IP-0712`). -/
def clause_q71_a6 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0712_actus_voluntarius_omissionis_et_lex_aeterna →
    estLexVera M.lexAeterna ∧
    ¬ M.lexAeterna.praecipit () ∧
    M.definitioAugustiniConveniens ∧
    M.ordoModalis.conveniens M.definitioAugustiniConveniens ∧
    M.formaActusPeccatiAdmissa .dictum ∧
    M.formaActusPeccatiAdmissa .factum ∧
    M.formaActusPeccatiAdmissa .concupitum ∧
    M.peccatumEstActusHumanusContraLegemAeternam) ∧
  disputatio_q71_a6 M

/-- `I-II.q72.a1`: sins differ specifically according to formal moral objects (`IP-0713`). -/
def clause_q72_a1 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    M.specificatioPerObiectumFormale ∧
    M.specificatioNonPerSolamPrivationem ∧
    M.modusSpecificationisObiecti = CausalitasModus.perSe) ∧
  disputatio_3obj_refuted M "I-II.q72.a1"

/-- `I-II.q72.a2` (non-bijective *Disputatio*): spiritual vs. carnal sins by object of delight (`IP-0713`). -/
def clause_q72_a2 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    M.delectatioDistinguens .spiritualis ∧
    M.delectatioDistinguens .carnalis ∧
    M.spiritualeEtCarnaleDistinctaSpecie ∧
    M.spiritualeEtCarnaleExclusiva) ∧
  disputatio_q72_a2_nonbij M

/-- `I-II.q72.a3`: formal and final causes specify sins *per se*, efficient and material *per accidens* (`IP-0713`). -/
def clause_q72_a3 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    M.modusCausalitatisSpeciei .formalis = CausalitasModus.perSe ∧
    M.modusCausalitatisSpeciei .finalis = CausalitasModus.perSe ∧
    M.modusCausalitatisSpeciei .efficiens = CausalitasModus.perAccidens ∧
    M.modusCausalitatisSpeciei .materialis = CausalitasModus.perAccidens) ∧
  disputatio_3obj_refuted M "I-II.q72.a3"

/-- `I-II.q72.a4` (non-bijective *Disputatio*): division into sins against God, self, and neighbor (`IP-0713`). -/
def clause_q72_a4 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    M.contraDeumCommuniter ∧
    M.ordoProximusSpeciei .inDeum ∧
    M.ordoProximusSpeciei .inSeipsum ∧
    M.ordoProximusSpeciei .inProximum ∧
    M.ordinesDiversificantSpeciem ∧
    M.distinctioViolationisLegisEtOrdinis.idemRe .contraLegemAeternamCommuniter .contraOrdinemProximum ∧
    M.distinctioViolationisLegisEtOrdinis.differensRatione .contraLegemAeternamCommuniter .contraOrdinemProximum) ∧
  disputatio_q72_a4_nonbij M

/-- `I-II.q72.a5`: mortal vs. venial sin constitutively from ultimate end, consequently by debt of punishment (`IP-0714`). -/
def clause_q72_a5 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    M.mortaleAvertitAFineEtIrreparabile ∧
    M.venialeConservatFinemEtReparabile ∧
    M.reatusPoenae .peccatumMortale = ReatusPoenae.poenaAeterna ∧
    M.reatusPoenae .peccatumVeniale = ReatusPoenae.poenaTemporalis ∧
    M.differentiaConstitutivaExFine ∧
    M.differentiaConsequensExReatu ∧
    M.reatusSolusNonEstConstitutivus) ∧
  disputatio_3obj_refuted M "I-II.q72.a5"

/-- `I-II.q72.a6`: commission and omission differ materially, not necessarily formally in species (`IP-0714`). -/
def clause_q72_a6 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    ¬ M.commissioOmissioDifferunt.simpliciter () ∧
    M.commissioOmissioDifferunt.secundumQuid .materialiter () ∧
    ¬ M.commissioOmissioDifferunt.secundumQuid .formaliter ()) ∧
  disputatio_3obj_refuted M "I-II.q72.a6"

/-- `I-II.q72.a7`: thought, word, and deed mark three progressive degrees of one sinful movement (`IP-0714`). -/
def clause_q72_a7 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    M.processusGradus .cogitatio ∧
    M.processusGradus .locutio ∧
    M.processusGradus .opus ∧
    ¬ M.processusDiversificatSpeciem.simpliciter () ∧
    M.processusDiversificatSpeciem.secundumQuid .gradusUniusMotus () ∧
    ¬ M.processusDiversificatSpeciem.secundumQuid .speciesIndependens ()) ∧
  M.disputatioEdge ⟨"I-II.q72.a7"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a7"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q72.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q72.a8`: excess and deficiency constitute distinct species departing from the virtuous mean (`IP-0714`). -/
def clause_q72_a8 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    M.deviatioAMedioDiversificatSpeciem .abundantia .defectus ∧
    M.mediumVirtutisPeccati .mediumRei ∧
    M.mediumVirtutisPeccati .mediumRationis ∧
    M.excessusEtDefectusContrariiMotus) ∧
  disputatio_3obj_refuted M "I-II.q72.a8"

/-- `I-II.q72.a9`: a circumstance diversifies species iff it enters the condition of the object with new repugnance to reason (`IP-0714`). -/
def clause_q72_a9 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    M.circumstantiaPerSeAccidens ∧
    ¬ M.circumstantiaDiversificatSpeciem .mereAccidens ∧
    M.circumstantiaDiversificatSpeciem .inCondicioneObiecti ∧
    (∀ m : ModusCircumstantiae,
      M.circumstantiaDiversificatSpeciem m ↔
      M.circumstantiaInCondicioneObiectiCumRepugnantia m)) ∧
  disputatio_3obj_refuted M "I-II.q72.a9"

/-- `I-II.q73.a1`: sins are not connected on the side of diverse mutable goods, though mortal sin severs charity (`IP-0715`). -/
def clause_q73_a1 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    ¬ M.omniaPeccataConnexa ∧
    M.peccataDiverguntInBonisCommutabilibus ∧
    M.peccatumMortaleSeparatACaritate) ∧
  disputatio_3obj_refuted M "I-II.q73.a1"

/-- `I-II.q73.a2`: anti-Stoic inequality of sins by degree of departure from reason (`IP-0715`). -/
def clause_q73_a2 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    ¬ M.omniaPeccataAequalia ∧
    M.gradusRecessusARatione ∧
    M.danturPeccataGraviora) ∧
  disputatio_3obj_refuted M "I-II.q73.a2"

/-- `I-II.q73.a3`: gravity of sins varies *per se* according to dignity of their objects (`IP-0715`). -/
def clause_q73_a3 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.gravitasAttenditurSecundumObiectumCeterisParibus ∧
    M.obiectumDigniusPeccatumGravius) ∧
  disputatio_3obj_refuted M "I-II.q73.a3"

/-- `I-II.q73.a4`: gravity varies *per se* with the dignity of the directly opposed virtue, not universally *per accidens* (`IP-0715`). -/
def clause_q73_a4 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.gravitasSecundumVirtutemOppositam .perSe ∧
    ¬ M.gravitasSecundumVirtutemOppositam .perAccidens ∧
    M.theologicaNobiliorMoraliEtIntellectuali) ∧
  disputatio_3obj_refuted M "I-II.q73.a4"

/-- `I-II.q73.a5`: spiritual sins exceed carnal sins in guilt *simpliciter*; carnal may exceed in outward shame/infamy *secundum quid* (`IP-0715`). -/
def clause_q73_a5 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    ¬ M.carnaleGraviusSpirituali.simpliciter () ∧
    ¬ M.carnaleGraviusSpirituali.secundumQuid .culpa () ∧
    M.carnaleGraviusSpirituali.secundumQuid .turpitudoEtInfamia () ∧
    M.spiritualeMaiorisCulpaeCeterisParibus) ∧
  disputatio_3obj_refuted M "I-II.q73.a5"

/-- `I-II.q73.a6`: gravity scales with voluntariness (malice > weakness/passion > ignorance) (`IP-0715`). -/
def clause_q73_a6 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.malitiaGraviorInfirmitateCeterisParibus ∧
    M.infirmitasGraviorIgnorantiaCeterisParibus ∧
    M.augetVoluntariumAggravat ∧
    M.diminuitVoluntariumNonAggravat) ∧
  disputatio_3obj_refuted M "I-II.q73.a6"

/-- `I-II.q73.a7`: three modes by which a circumstance aggravates a sin (`IP-0715`). -/
def clause_q73_a7 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.circumstantiaAggravat .mutatSpeciem ∧
    M.circumstantiaAggravat .multiplicatEandemSpeciem ∧
    M.circumstantiaAggravat .augetDeordinationem ∧
    M.mutatioSpecieiExCondicioneObiecti) ∧
  disputatio_3obj_refuted M "I-II.q73.a7"

/-- `I-II.q73.a8`: direct vs. indirect vs. non-aggravating *per accidens* harm linked to sin and intention (`IP-0715`). -/
def clause_q73_a8 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.nocumentumAggravat .praevisumEtIntentum ∧
    M.nocumentumAggravat .praevisumNonIntentum ∧
    M.nocumentumAggravat .necPraevisumNecIntentumPerSe ∧
    ¬ M.nocumentumAggravat .necPraevisumNecIntentumPerAccidens ∧
    M.nocumentumPraevisumDirecte ∧
    (∃ n s : M.U, M.estNocumentum n ∧ M.estActusPeccati s ∧
      M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerSe) ∧
    (∀ n s : M.U, M.estNocumentum n → M.estActusPeccati s →
      (M.relatioNocumentiDe n s = .praevisumEtIntentum → M.intentioNocumenti s n) ∧
      ((M.relatioNocumentiDe n s = .praevisumEtIntentum ∨
        M.relatioNocumentiDe n s = .praevisumNonIntentum) →
        M.nocumentumImprovPerSe.secundumQuid .directe (n, s)) ∧
      (M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerSe →
        ¬ M.nocumentumImprovPerSe.simpliciter (n, s) ∧
        M.nocumentumImprovPerSe.secundumQuid .indirecte (n, s)))) ∧
  M.disputatioEdge ⟨"I-II.q73.a8"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q73.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q73.a8"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q73.a9`: dignity or bond of the offended person aggravates sin, anchored in justice alterity and divine simplicity (`IP-0715`). -/
def clause_q73_a9 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.relatioIustitiaeOffensae.ipsaResIusta () ∧
    M.relatioIustitiaeOffensae.estAlteritas () ∧
    M.personaInQuamUtObiectum ∧
    M.dignitasVelVinculumPersonaeOffensaeAggravat) ∧
  disputatio_3obj_refuted M "I-II.q73.a9"

/-- `I-II.q73.a10`: excellence of the sinning person aggravates deliberate sin, with possible mitigation in sudden passion (`IP-0715`). -/
def clause_q73_a10 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∃ p s : M.U, M.personaPeccans p s ∧ M.exDeliberationePeccans s) ∧
    M.aggravatioExObligationeGratitudineEtScandalo ∧
    (∀ p s : M.U, M.personaPeccans p s →
      ¬ M.personaPeccansAggravat.simpliciter (p, s) ∧
      (M.exDeliberationePeccans s →
        M.personaPeccansAggravat.secundumQuid .exDeliberatione (p, s)) ∧
      (¬ M.exDeliberationePeccans s →
        M.ordoModalis.possibile
          (¬ M.personaPeccansAggravat.secundumQuid .exSubreptionePassionis (p, s))))) ∧
  disputatio_3obj_refuted M "I-II.q73.a10"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 71 sub-conjunction (`I-II.q71.a1` – `I-II.q71.a6`). -/
def RespondeoBodyQ71 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  clause_q71_a1 M ∧ clause_q71_a2 M ∧ clause_q71_a3 M ∧
  clause_q71_a4 M ∧ clause_q71_a5 M ∧ clause_q71_a6 M

/-- Question 72 sub-conjunction (`I-II.q72.a1` – `I-II.q72.a9`). -/
def RespondeoBodyQ72 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  clause_q72_a1 M ∧ clause_q72_a2 M ∧ clause_q72_a3 M ∧
  clause_q72_a4 M ∧ clause_q72_a5 M ∧ clause_q72_a6 M ∧
  clause_q72_a7 M ∧ clause_q72_a8 M ∧ clause_q72_a9 M

/-- Question 73 sub-conjunction (`I-II.q73.a1` – `I-II.q73.a10`). -/
def RespondeoBodyQ73 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  clause_q73_a1 M ∧ clause_q73_a2 M ∧ clause_q73_a3 M ∧
  clause_q73_a4 M ∧ clause_q73_a5 M ∧ clause_q73_a6 M ∧
  clause_q73_a7 M ∧ clause_q73_a8 M ∧ clause_q73_a9 M ∧
  clause_q73_a10 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 25 articles of
`ST I-II, qq. 71-73` together with explicit `IP-0711..IP-0715` bridge premises and full
bijective and non-bijective *Disputatio* soundness (explicitly covering `I-II.q72.a2` and
`I-II.q72.a4`). Negating any individual conjunct yields a counterfeit-satisfiable mutant
(`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ71 M ∧
  RespondeoBodyQ72 M ∧
  RespondeoBodyQ73 M

/-! ## Quaestio 71: De vitiis et peccatis secundum seipsa (`I-II.q71.a1` – `I-II.q71.a6`) -/

/--
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Habitus", "Essentia", "Natura", "Ratio"]
@english_summary "Vice is a bad habit directly contrary to virtue in the line of goodness and malice according to reason, sin is an inordinate evil act contrary to a virtuous act, and vice is never virtue (IP-0711). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a1 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.vitiumHabitusMalusContrariusVirtuti ∧
    M.peccatumActusMalusContrariusActuiVirtutis ∧
    M.vitiumNonEstVirtus ∧
    disputatio_3obj_refuted M "I-II.q71.a1" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hVit, hPec, hNV⟩ := hCore hIP
  exact ⟨hVit, hPec, hNV, hDisp⟩

/--
@provenance st_id="I-II.q71.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Natura", "Ratio", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Vice is simpliciter contrary to human rational nature because it opposes the order of reason, even though secundum quid it may accord with a particular sensitive appetite or bodily disposition (IP-0711). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a2 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (¬ M.vitiumSecundumNaturam.simpliciter () ∧
      M.vitiumSecundumNaturam.secundumQuid .naturaSensitivaParticularis ()) ∧
    ¬ M.vitiumSecundumNaturam.secundumQuid .naturaRationalis () ∧
    M.virtusSecundumNaturamRationalem ∧
    disputatio_q71_a2 M := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hNSimp, hNRat, hSens, hVirt⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0711_qualificatio_et_modalitas hIP).1
    M.vitiumSecundumNaturam () .naturaSensitivaParticularis hNSimp hSens
  exact ⟨hDist, hNRat, hVirt, hDisp⟩

/--
@provenance st_id="I-II.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Habitus", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Because a habit stands midway between potency and act, a vicious act (sin) is simpliciter worse than a vicious habit in actual perfection of evil, while the habit is worse secundum quid in permanence and proneness to evil acts (IP-0711). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a3 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.habitusInterPotentiamEtActum ∧
    M.actusVitiosusPeiorVitioSimpliciter ∧
    (∃ v a : M.U, M.estVitium v ∧ M.estActusPeccati a ∧ M.actusVitiiEiusdem a v) ∧
    (∀ v a : M.U, M.estVitium v → M.estActusPeccati a → M.actusVitiiEiusdem a v →
      (¬ M.vitiumPeiusActu.simpliciter (v, a) ∧
        M.vitiumPeiusActu.secundumQuid .inPermanentiDispositione (v, a)) ∧
      (¬ M.vitiumPeiusActu.simpliciter (v, a) ∧
        M.vitiumPeiusActu.secundumQuid .inInclinationeAdMalum (v, a)) ∧
      ¬ M.vitiumPeiusActu.secundumQuid .inActuEtPerfectione (v, a)) ∧
    M.disputatioEdge ⟨"I-II.q71.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q71.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q71.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.1
  have ⟨hMid, hAct, hWit, hRel⟩ := hCore hIP
  have hBr := M.ip.bridge_ip_0711_qualificatio_et_modalitas hIP
  refine ⟨hMid, hAct, hWit, ?_, hR1, hR2, hR3⟩
  intro v a hv ha hav
  have ⟨hNSimp, hNAct, hPerm, hIncl⟩ := hRel v a hv ha hav
  exact ⟨hBr.1 M.vitiumPeiusActu (v, a) .inPermanentiDispositione hNSimp hPerm,
         hBr.1 M.vitiumPeiusActu (v, a) .inInclinationeAdMalum hNSimp hIncl,
         hNAct⟩

/--
@provenance st_id="I-II.q71.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "A sinful act cannot coexist with virtue in act, yet remains compatible secundum habitum with acquired virtue; mortal sin immediately destroys infused virtue whereas venial sin may coexist with it (IP-0711). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q71_a4 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (¬ M.simulCumVirtute.simpliciter .acquisitus ∧
      M.simulCumVirtute.secundumQuid .secundumHabitum .acquisitus) ∧
    ¬ M.simulCumVirtute.secundumQuid .secundumActum .acquisitus ∧
    M.ordoModalis.possibile (M.simulCumVirtute.secundumQuid .secundumHabitum .acquisitus) ∧
    ¬ M.peccatumCumInfusa .peccatumMortale ∧
    M.peccatumMortaleDestruitInfusamStatim ∧
    M.ordoModalis.possibile (M.peccatumCumInfusa .peccatumVeniale) ∧
    M.peccatumVenialeNonDestruitInfusam ∧
    M.disputatioEdge ⟨"I-II.q71.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q71.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q71.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.1
  have ⟨hNSimp, hNAct, hHab, hPossAcq, hNMort, hDest, hPossVen, hNVen⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0711_qualificatio_et_modalitas hIP).1
    M.simulCumVirtute .acquisitus .secundumHabitum hNSimp hHab
  exact ⟨hDist, hNAct, hPossAcq, hNMort, hDest, hPossVen, hNVen, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q71.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Voluntarium", "PerSe", "PerAccidens"]
@english_summary "Every sin includes some voluntary act: sins of commission contain a direct act, and sins of omission—even lacking any exterior act—include either a concurrent interior act of the will or a preceding voluntary act (IP-0712). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a5 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.omnePeccatumExigitActumVoluntarium ∧
    M.commissioHabetActumDirectum ∧
    M.omissioHabetActumInterioremVelPraecedentem ∧
    M.omissioPotestCarereActuExteriore ∧
    disputatio_3obj_refuted M "I-II.q71.a5" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.1
  have ⟨hEx, hCom, hOm, hNoExt⟩ := hCore hIP
  exact ⟨hEx, hCom, hOm, hNoExt, hDisp⟩

/--
@provenance st_id="I-II.q71.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "ActusHumanus", "Ratio", "Voluntarium", "Possibile"]
@english_summary "Sin is fittingly defined (Augustine) as a word, deed, or desire contrary to the eternal law, uniting a deliberate actusHumanus (distinct from actusHominis) with deformity against LexAeterna satisfying all four conditions of estLexVera (IP-0712). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a6 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (M.lexAeterna.estOrdinatioRationis ∧
      M.lexAeterna.adBonumCommune ∧
      M.lexAeterna.aCuraCommunitatis ∧
      M.lexAeterna.promulgatio) ∧
    ¬ M.lexAeterna.praecipit () ∧
    M.definitioAugustiniConveniens ∧
    M.ordoModalis.possibile M.definitioAugustiniConveniens ∧
    (M.formaActusPeccatiAdmissa .dictum ∧
      M.formaActusPeccatiAdmissa .factum ∧
      M.formaActusPeccatiAdmissa .concupitum) ∧
    M.peccatumEstActusHumanusContraLegemAeternam ∧
    disputatio_q71_a6 M := by
  have hIP := hB.1.2.1
  have ⟨hActSep, hLexBr, hConvBr⟩ := M.ip.bridge_ip_0712_lex_aeterna_et_actus_humanus hIP
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2
  have ⟨hLex, hNPraec, hDef, hConv, hDict, hFact, hConc, hHum⟩ := hCore hIP
  exact ⟨hActSep, hLexBr M.lexAeterna hLex, hNPraec, hDef,
    hConvBr M.ordoModalis M.definitioAugustiniConveniens hConv,
    ⟨hDict, hFact, hConc⟩, hHum, hDisp⟩

/-! ## Quaestio 72: De distinctione peccatorum (`I-II.q72.a1` – `I-II.q72.a9`) -/

/--
@provenance st_id="I-II.q72.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens", "Ratio"]
@english_summary "Sins are human acts turning inordinately toward mutable goods and therefore differ in species per se (distinct from per accidens) according to the formal ratio of their objects rather than mere privation (IP-0713). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a1 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.specificatioPerObiectumFormale ∧
    M.specificatioNonPerSolamPrivationem ∧
    M.modusSpecificationisObiecti = CausalitasModus.perSe ∧
    M.modusSpecificationisObiecti ≠ CausalitasModus.perAccidens ∧
    disputatio_3obj_refuted M "I-II.q72.a1" := by
  have hIP := hB.1.2.2.1
  have hCausSep := (M.ip.bridge_ip_0713_causae_et_distinctio hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hSpec, hNonPriv, hPerSe⟩ := hCore hIP
  have hNotPerAcc : M.modusSpecificationisObiecti ≠ CausalitasModus.perAccidens := by
    rw [hPerSe]; exact hCausSep
  exact ⟨hSpec, hNonPriv, hPerSe, hNotPerAcc, hDisp⟩

/--
@provenance st_id="I-II.q72.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Essentia", "ActusHumanus"]
@english_summary "Spiritual and carnal sins are fittingly distinguished as mutually exclusive species by the genus of inordinate delight (soul vs. body) (IP-0713). Non-bijective Disputatio (4 OBJ, 1 SC, 3 RES): RES_1->OBJ_1, DirectResp:OBJ_2, RES_2->OBJ_3, RES_3->OBJ_4."
-/
theorem thm_I_II_q72_a2 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.delectatioDistinguens .spiritualis ∧
    M.delectatioDistinguens .carnalis ∧
    M.spiritualeEtCarnaleDistinctaSpecie ∧
    M.spiritualeEtCarnaleExclusiva ∧
    disputatio_q72_a2_nonbij M := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.1
  have ⟨hSp, hCa, hDist, hExcl⟩ := hCore hIP
  exact ⟨hSp, hCa, hDist, hExcl, hDisp⟩

/--
@provenance st_id="I-II.q72.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Intentio", "Ratio"]
@english_summary "Among the four Aristotelian causes, formal and final causes specify sins per se (the end being the object of interior intention), whereas efficient and material causes diversify sins only per accidens (IP-0713). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a3 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.modusCausalitatisSpeciei .formalis = CausalitasModus.perSe ∧
    M.modusCausalitatisSpeciei .finalis = CausalitasModus.perSe ∧
    M.modusCausalitatisSpeciei .efficiens = CausalitasModus.perAccidens ∧
    M.modusCausalitatisSpeciei .materialis = CausalitasModus.perAccidens ∧
    M.modusCausalitatisSpeciei .formalis ≠ M.modusCausalitatisSpeciei .materialis ∧
    M.modusCausalitatisSpeciei .finalis ≠ M.modusCausalitatisSpeciei .efficiens ∧
    disputatio_3obj_refuted M "I-II.q72.a3" := by
  have hIP := hB.1.2.2.1
  have hCausSep := (M.ip.bridge_ip_0713_causae_et_distinctio hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hForm, hFin, hEff, hMat⟩ := hCore hIP
  have hNeFM : M.modusCausalitatisSpeciei .formalis ≠ M.modusCausalitatisSpeciei .materialis := by
    rw [hForm, hMat]; exact hCausSep
  have hNeFE : M.modusCausalitatisSpeciei .finalis ≠ M.modusCausalitatisSpeciei .efficiens := by
    rw [hFin, hEff]; exact hCausSep
  exact ⟨hForm, hFin, hEff, hMat, hNeFM, hNeFE, hDisp⟩

/--
@provenance st_id="I-II.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Ratio", "Iustitia", "Persona"]
@english_summary "Although every sin is commonly against God as violating LexAeterna, sins divide specifically by the proximate order directly disrupted (toward God, self, or neighbor), preserving idem re / differens ratione between common law-violation and proximate order (IP-0713). Non-bijective many-to-many Disputatio (3 OBJ, 1 SC, 3 RES): RES_1->OBJ_1,OBJ_2,OBJ_3; RES_2->OBJ_2; RES_3->OBJ_3."
-/
theorem thm_I_II_q72_a4 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.contraDeumCommuniter ∧
    (M.ordoProximusSpeciei .inDeum ∧
      M.ordoProximusSpeciei .inSeipsum ∧
      M.ordoProximusSpeciei .inProximum) ∧
    M.ordinesDiversificantSpeciem ∧
    (M.distinctioViolationisLegisEtOrdinis.idemRe .contraLegemAeternamCommuniter .contraOrdinemProximum ∧
      M.distinctioViolationisLegisEtOrdinis.differensRatione .contraLegemAeternamCommuniter .contraOrdinemProximum) ∧
    disputatio_q72_a4_nonbij M ∧
    (∃ r1 r2 : LocusDisputationis, r1 ≠ r2 ∧
      M.disputatioEdge ⟨"I-II.q72.a4"⟩ r1 .obj2 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q72.a4"⟩ r2 .obj2 .refutedPremise) ∧
    (∃ o1 o2 : LocusDisputationis, o1 ≠ o2 ∧
      M.disputatioEdge ⟨"I-II.q72.a4"⟩ .res1 o1 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q72.a4"⟩ .res1 o2 .refutedPremise) := by
  have hIP := hB.1.2.2.1
  have hDistBr := M.ip.bridge_ip_0713_causae_et_distinctio hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.1
  have ⟨hCom, hDeu, hSei, hPrx, hDiv, hId, hDiff⟩ := hCore hIP
  have ⟨hR1O1, hR1O2, hR1O3, hR2O2, hR3O3⟩ := hDisp
  exact ⟨hCom, ⟨hDeu, hSei, hPrx⟩, hDiv,
    hDistBr.2 M.distinctioViolationisLegisEtOrdinis
      .contraLegemAeternamCommuniter .contraOrdinemProximum hId hDiff,
    ⟨hR1O1, hR1O2, hR1O3, hR2O2, hR3O3⟩,
    ⟨.res1, .res2, fun h => LocusDisputationis.noConfusion h, hR1O2, hR2O2⟩,
    ⟨.obj1, .obj2, fun h => LocusDisputationis.noConfusion h, hR1O1, hR1O2⟩⟩

/--
@provenance st_id="I-II.q72.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Essentia", "PerSe"]
@english_summary "Mortal and venial sin differ constitutively by irreparable aversion from the ultimate end versus reparable disorder preserving it, grounding only consequently their eternal vs. temporal debt of punishment (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a5 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.mortaleAvertitAFineEtIrreparabile ∧
    M.venialeConservatFinemEtReparabile ∧
    M.reatusPoenae .peccatumMortale = ReatusPoenae.poenaAeterna ∧
    M.reatusPoenae .peccatumVeniale = ReatusPoenae.poenaTemporalis ∧
    M.reatusPoenae .peccatumMortale ≠ M.reatusPoenae .peccatumVeniale ∧
    M.differentiaConstitutivaExFine ∧
    M.differentiaConsequensExReatu ∧
    M.reatusSolusNonEstConstitutivus ∧
    disputatio_3obj_refuted M "I-II.q72.a5" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.1
  have ⟨hMort, hVen, hPM, hPV, hConst, hCons, hNSol⟩ := hCore hIP
  have hNeP : M.reatusPoenae .peccatumMortale ≠ M.reatusPoenae .peccatumVeniale := by
    rw [hPM, hPV]; intro h; cases h
  exact ⟨hMort, hVen, hPM, hPV, hNeP, hConst, hCons, hNSol, hDisp⟩

/--
@provenance st_id="I-II.q72.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Sins of commission and omission differ materially (positive act vs. negation), yet do not necessarily differ formally in moral species when opposed to the same precept and virtue (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a6 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (¬ M.commissioOmissioDifferunt.simpliciter () ∧
      M.commissioOmissioDifferunt.secundumQuid .materialiter ()) ∧
    ¬ M.commissioOmissioDifferunt.secundumQuid .formaliter () ∧
    disputatio_3obj_refuted M "I-II.q72.a6" := by
  have hIP := hB.1.2.2.2.1
  have hDistBr := M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.1
  have ⟨hNSimp, hMat, hNForm⟩ := hCore hIP
  exact ⟨hDistBr.2 M.commissioOmissioDifferunt () .materialiter hNSimp hMat, hNForm, hDisp⟩

/--
@provenance st_id="I-II.q72.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Thought, word, and deed constitute three progressive grades of completion within one continuous sinful movement (Motus) rather than three independent species simpliciter (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q72_a7 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (M.processusGradus .cogitatio ∧ M.processusGradus .locutio ∧ M.processusGradus .opus) ∧
    (¬ M.processusDiversificatSpeciem.simpliciter () ∧
      M.processusDiversificatSpeciem.secundumQuid .gradusUniusMotus ()) ∧
    ¬ M.processusDiversificatSpeciem.secundumQuid .speciesIndependens () ∧
    M.disputatioEdge ⟨"I-II.q72.a7"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q72.a7"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q72.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have hDistBr := M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.2.2.2.2.2.1
  have ⟨hC, hL, hO, hNSimp, hGrad, hNInd⟩ := hCore hIP
  exact ⟨⟨hC, hL, hO⟩,
    hDistBr.2 M.processusDiversificatSpeciem () .gradusUniusMotus hNSimp hGrad,
    hNInd, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q72.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Motus", "Ratio", "PerSe"]
@english_summary "Excess and deficiency diverge in contrary directions from the virtuous mean (separating mediumRei from mediumRationis) through contrary movements and objects, and hence constitute distinct species of sin (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a8 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    M.deviatioAMedioDiversificatSpeciem .abundantia .defectus ∧
    (M.mediumVirtutisPeccati .mediumRei ∧ M.mediumVirtutisPeccati .mediumRationis) ∧
    M.excessusEtDefectusContrariiMotus ∧
    disputatio_3obj_refuted M "I-II.q72.a8" := by
  have hIP := hB.1.2.2.2.1
  have hMedSep := (M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.2.1
  have ⟨hDev, hRei, hRat, hMot⟩ := hCore hIP
  exact ⟨hMedSep, hDev, ⟨hRei, hRat⟩, hMot, hDisp⟩

/--
@provenance st_id="I-II.q72.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Ratio"]
@english_summary "A circumstance (normally Accidens) does not diversify the species of sin unless it enters the condition of the object and introduces a new special repugnance to reason (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a9 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.circumstantiaPerSeAccidens ∧
    ¬ M.circumstantiaDiversificatSpeciem .mereAccidens ∧
    ¬ M.circumstantiaInCondicioneObiectiCumRepugnantia .mereAccidens ∧
    M.circumstantiaDiversificatSpeciem .inCondicioneObiecti ∧
    M.circumstantiaInCondicioneObiectiCumRepugnantia .inCondicioneObiecti ∧
    disputatio_3obj_refuted M "I-II.q72.a9" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.2.2
  have ⟨hAcc, hNMer, hInObj, hIff⟩ := hCore hIP
  have hNMerRep : ¬ M.circumstantiaInCondicioneObiectiCumRepugnantia .mereAccidens :=
    fun h => hNMer ((hIff .mereAccidens).mpr h)
  have hInObjRep : M.circumstantiaInCondicioneObiectiCumRepugnantia .inCondicioneObiecti :=
    (hIff .inCondicioneObiecti).mp hInObj
  exact ⟨hAcc, hNMer, hNMerRep, hInObj, hInObjRep, hDisp⟩

/-! ## Quaestio 73: De comparatione peccatorum ad invicem (`I-II.q73.a1` – `I-II.q73.a10`) -/

/--
@provenance st_id="I-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "Ratio", "Intentio"]
@english_summary "Unlike virtues unified under one intention of reason, sins are not all mutually connected because they turn toward diverse and often opposed mutable goods, even though every mortal sin severs charity (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a1 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.omniaPeccataConnexa ∧
    M.peccataDiverguntInBonisCommutabilibus ∧
    M.peccatumMortaleSeparatACaritate ∧
    disputatio_3obj_refuted M "I-II.q73.a1" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1
  have ⟨hNConn, hDiv, hSep⟩ := hCore hIP
  exact ⟨hNConn, hDiv, hSep, hDisp⟩

/--
@provenance st_id="I-II.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "Simpliciter"]
@english_summary "Rejecting the Stoic thesis of equality, sins are not all equal because human acts depart more or less from the rectitude of reason and due order to the end (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a2 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.omniaPeccataAequalia ∧
    M.gradusRecessusARatione ∧
    M.danturPeccataGraviora ∧
    disputatio_3obj_refuted M "I-II.q73.a2" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hNAeq, hGrad, hGrav⟩ := hCore hIP
  exact ⟨hNAeq, hGrad, hGrav, hDisp⟩

/--
@provenance st_id="I-II.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Essentia", "PerSe"]
@english_summary "Because sin takes its species from its object, the gravity of sins varies per se according to the dignity and order of their objects, ceteris paribus (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a3 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.gravitasAttenditurSecundumObiectumCeterisParibus ∧
    M.obiectumDigniusPeccatumGravius ∧
    disputatio_3obj_refuted M "I-II.q73.a3" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.1
  have ⟨hAtt, hDig⟩ := hCore hIP
  exact ⟨hAtt, hDig, hDisp⟩

/--
@provenance st_id="I-II.q73.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSe", "PerAccidens", "Iustitia"]
@english_summary "The gravity of a sin follows the dignity of the virtue directly (per se) opposed to it—theological virtues excelling moral and intellectual—whereas indirect (per accidens) opposition does not preserve this ordering universally (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a4 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.gravitasSecundumVirtutemOppositam .perSe ∧
    ¬ M.gravitasSecundumVirtutemOppositam .perAccidens ∧
    M.theologicaNobiliorMoraliEtIntellectuali ∧
    disputatio_3obj_refuted M "I-II.q73.a4" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.1
  have ⟨hPerSe, hNPerAcc, hTheol⟩ := hCore hIP
  exact ⟨hPerSe, hNPerAcc, hTheol, hDisp⟩

/--
@provenance st_id="I-II.q73.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Voluntarium"]
@english_summary "Spiritual sins exceed carnal sins in guilt (culpa) simpliciter, ceteris paribus, whereas carnal sins may carry greater outward shame or infamy (turpitudoEtInfamia) secundum quid by degrading man toward animal appetite (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a5 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (¬ M.carnaleGraviusSpirituali.simpliciter () ∧
      M.carnaleGraviusSpirituali.secundumQuid .turpitudoEtInfamia ()) ∧
    ¬ M.carnaleGraviusSpirituali.secundumQuid .culpa () ∧
    M.spiritualeMaiorisCulpaeCeterisParibus ∧
    disputatio_3obj_refuted M "I-II.q73.a5" := by
  have hIP := hB.1.2.2.2.2
  have hDistBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hNSimp, hNCulp, hTurp, hSp⟩ := hCore hIP
  exact ⟨hDistBr.1 M.carnaleGraviusSpirituali () .turpitudoEtInfamia hNSimp hTurp,
    hNCulp, hSp, hDisp⟩

/--
@provenance st_id="I-II.q73.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Intentio", "Ratio"]
@english_summary "The gravity of a sin follows the intensity of its proper voluntary cause: deliberate malice exceeds weakness or passion, which exceeds ignorance, ceteris paribus (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a6 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.malitiaGraviorInfirmitateCeterisParibus ∧
    M.infirmitasGraviorIgnorantiaCeterisParibus ∧
    M.augetVoluntariumAggravat ∧
    M.diminuitVoluntariumNonAggravat ∧
    disputatio_3obj_refuted M "I-II.q73.a6" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hMI, hII, hAug, hDim⟩ := hCore hIP
  exact ⟨hMI, hII, hAug, hDim, hDisp⟩

/--
@provenance st_id="I-II.q73.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "PerSe"]
@english_summary "A circumstance aggravates a sin in three ways: shifting it into a graver species (entering the condition of the object), multiplying deformity of the same species, or intensifying inordination within the same species (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a7 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.circumstantiaAggravat .mutatSpeciem ∧
    M.circumstantiaAggravat .multiplicatEandemSpeciem ∧
    M.circumstantiaAggravat .augetDeordinationem ∧
    M.mutatioSpecieiExCondicioneObiecti ∧
    disputatio_3obj_refuted M "I-II.q73.a7" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.1
  have ⟨hMut, hMult, hAug, hCond⟩ := hCore hIP
  exact ⟨hMut, hMult, hAug, hCond, hDisp⟩

/--
@provenance st_id="I-II.q73.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Harm aggravates sin directly when foreseen (intended or not), indirectly secundum quid when unforeseen yet following per se, and not at all when unforeseen and following merely per accidens (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q73_a8 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.nocumentumAggravat .praevisumEtIntentum ∧
    M.nocumentumAggravat .praevisumNonIntentum ∧
    M.nocumentumAggravat .necPraevisumNecIntentumPerSe ∧
    ¬ M.nocumentumAggravat .necPraevisumNecIntentumPerAccidens ∧
    M.nocumentumPraevisumDirecte ∧
    (∃ n s : M.U, M.estNocumentum n ∧ M.estActusPeccati s ∧
      M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerSe) ∧
    (∀ n s : M.U, M.estNocumentum n → M.estActusPeccati s →
      (M.relatioNocumentiDe n s = .praevisumEtIntentum → M.intentioNocumenti s n) ∧
      ((M.relatioNocumentiDe n s = .praevisumEtIntentum ∨
        M.relatioNocumentiDe n s = .praevisumNonIntentum) →
        M.nocumentumImprovPerSe.secundumQuid .directe (n, s)) ∧
      (M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerSe →
        ¬ M.nocumentumImprovPerSe.simpliciter (n, s) ∧
        M.nocumentumImprovPerSe.secundumQuid .indirecte (n, s))) ∧
    M.disputatioEdge ⟨"I-II.q73.a8"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q73.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q73.a8"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.2
  have hDistBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hPI, hPNI, hNPSe, hNPAcc, hDir, hWit, hRel⟩ := hCore hIP
  refine ⟨hPI, hPNI, hNPSe, hNPAcc, hDir, hWit, ?_, hR1, hR2, hR3⟩
  intro n s hn hs
  have ⟨hInt, hFor, hUnf⟩ := hRel n s hn hs
  refine ⟨hInt, hFor, fun hRelNP => ?_⟩
  have ⟨hNSimp, hInd⟩ := hUnf hRelNP
  exact hDistBr.1 M.nocumentumImprovPerSe (n, s) .indirecte hNSimp hInd

/--
@provenance st_id="I-II.q73.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Iustitia", "Esse", "Essentia", "Ratio"]
@english_summary "Because the person sinned against functions as the object of the sin under justice alterity (ipsaResIusta and estAlteritas), greater dignity or closer bond of the offended person aggravates the sin—culminating in offense against God as simple ActusPurus (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a9 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (M.relatioIustitiaeOffensae.ipsaResIusta () ∧
      M.relatioIustitiaeOffensae.estAlteritas ()) ∧
    (M.ontologiaDignitatisDivinae.esseIdemCumEssentia () ∧
      ¬ M.ontologiaDignitatisDivinae.habetPotentiamPass () ∧
      ¬ M.ontologiaDignitatisDivinae.materiaPrima ()) ∧
    M.personaInQuamUtObiectum ∧
    M.dignitasVelVinculumPersonaeOffensaeAggravat ∧
    disputatio_3obj_refuted M "I-II.q73.a9" := by
  have hIP := hB.1.2.2.2.2
  have ⟨_, hIusBr, hActusBr⟩ := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hIus, hAlt, hObj, hDig⟩ := hCore hIP
  exact ⟨hIusBr M.relatioIustitiaeOffensae () hIus hAlt,
    hActusBr M.ontologiaDignitatisDivinae () M.deusGradusActusPurus,
    hObj, hDig, hDisp⟩

/--
@provenance st_id="I-II.q73.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Voluntarium", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "In deliberate sin, greater excellence of the sinning person aggravates guilt through greater obligation of state, ingratitude, and scandal, while in sudden sins of passion mitigation remains possible secundum quid (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a10 (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (∃ p s : M.U, M.personaPeccans p s ∧ M.exDeliberationePeccans s) ∧
    M.aggravatioExObligationeGratitudineEtScandalo ∧
    (∀ p s : M.U, M.personaPeccans p s →
      (M.exDeliberationePeccans s →
        ¬ M.personaPeccansAggravat.simpliciter (p, s) ∧
        M.personaPeccansAggravat.secundumQuid .exDeliberatione (p, s)) ∧
      (¬ M.exDeliberationePeccans s →
        ¬ M.personaPeccansAggravat.simpliciter (p, s) ∧
        M.ordoModalis.possibile
          (¬ M.personaPeccansAggravat.secundumQuid .exSubreptionePassionis (p, s)))) ∧
    disputatio_3obj_refuted M "I-II.q73.a10" := by
  have hIP := hB.1.2.2.2.2
  have hDistBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hWit, hObl, hRel⟩ := hCore hIP
  refine ⟨hWit, hObl, ?_, hDisp⟩
  intro p s hps
  have ⟨hNSimp, hDelib, hPass⟩ := hRel p s hps
  exact ⟨fun hD => hDistBr.1 M.personaPeccansAggravat (p, s) .exDeliberatione hNSimp (hDelib hD),
         fun hND => ⟨hNSimp, hPass hND⟩⟩

end FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis
