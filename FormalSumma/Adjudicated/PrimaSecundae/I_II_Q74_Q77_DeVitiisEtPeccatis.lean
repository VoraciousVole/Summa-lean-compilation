import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q74_Q77_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Esse", "Habitus", "Ratio", "PeccatumMortale", "SecundumSe", "Consensus", "PeccatumVeniale", "Lex", "Accidens", "PerSe", "PerAccidens", "ActusHumanus", "Electio", "Voluntarium", "Circumstantia", "Essentia", "Intentio", "Virtus", "Simpliciter", "Habitualiter", "Natura", "SecundumQuid"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 74-77 (I_II_Q74_Q77_DeVitiisEtPeccatis, 26 articles): Subject of Sin (q. 74: will, sensuality, lower/higher reason), General Causes of Sin (q. 75: privative causality, internal, external, sin causing sin), Ignorance as Cause of Sin (q. 76), and Passion as Cause of Sin (q. 77). Imports Kernel interfaces and ImplicitPremisesI_II_Q74_Q77_DeVitiisEtPeccatis (IP-0741..IP-0745), explicitly models all 3 non-bijective Disputatio articles (I-II.q74.a9, I-II.q76.a1, I-II.q77.a1), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q74_Q77_DeVitiisEtPeccatis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q74_Q77_DeVitiisEtPeccatis

/-! ## Adjudicated Cluster Vocabulary -/

/-- Respectus qualifying whether the will alone is the subject of sin (`ST I-II, q. 74, a. 2`). -/
inductive RespectusSubiectiVoluntatis where
  | utPrincipiumPrimumEliciens
  | exclusiveAbAliisPotentiisImperatis
  deriving DecidableEq, Repr

/-- Gravity of sin (`PeccatumVeniale` vs. `PeccatumMortale`) (`ST I-II, q. 74, aa. 4, 8-10`; `q. 77, a. 8`). -/
inductive GravitasPeccati where
  | peccatumVeniale
  | peccatumMortale
  deriving DecidableEq, Repr

/-- Aspect of delight vs. object in lower reason's consent (`ST I-II, q. 74, a. 8`). -/
inductive AspectusDelectationis where
  | actusCogitationis
  | obiectumPeccatiMortalis
  deriving DecidableEq, Repr

/-- Respectus under which higher reason can sin venially around its proper object (`ST I-II, q. 74, a. 10`). -/
inductive RespectusRationisSuperioris where
  | perDeliberatumConsensum
  | perSimplicemIntuitumAnteDeliberationem
  deriving DecidableEq, Repr

/-- Respectus for external causes of sin (`ST I-II, q. 75, a. 3`). -/
inductive RespectusCausaeExterioris where
  | utSufficiensNecessitans
  | utProponensEtInclinans
  deriving DecidableEq, Repr

/-- Mode of ignorance in relation to knowledge and guilt (`ST I-II, q. 76, aa. 2-4`). -/
inductive GenusIgnorantiae where
  | nescientiaSimplex
  | ignorantiaInvincibilis
  | ignorantiaVincibilisObligatoria
  | ignorantiaConcomitans
  | ignorantiaAffectata
  deriving DecidableEq, Repr

/-- Respectus for passion moving the will (`ST I-II, q. 77, a. 1`). -/
inductive RespectusMotionisPassionis where
  | directePerSe
  | indirectePerDistractionemEtApprehensionem
  deriving DecidableEq, Repr

/-- Mode of knowledge vs. actual practical consideration under passion (`ST I-II, q. 77, a. 2`). -/
inductive StatusScientiaeInPassione where
  | scientiaHabitualisVelUniversalis
  | consideratioActualisParticularis
  deriving DecidableEq, Repr

/-- Timing and voluntariness of passion relative to reason's judgment (`ST I-II, q. 77, aa. 6-8`). -/
inductive OrdoPassionisAdVoluntatem where
  | antecedensNonVoluntariaInCausa
  | antecedensCumUsuRationis
  | consequensExElectio
  | subitaAnteDeliberationem
  | nonSubitaCumDeliberatione
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including direct Respondeo resolution). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | obj6
  | sc1
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  | res6
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q74_Q77_DeVitiisEtPeccatis`.
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
predicate) alongside `ip : ImplicitPremisesI_II_Q74_Q77_DeVitiisEtPeccatis`, enabling
faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q74_Q77_DeVitiisEtPeccatisState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0741`..`IP-0745`). -/
  ip : ImplicitPremisesI_II_Q74_Q77_DeVitiisEtPeccatis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q74 aa. 1-5: Subject of sin (will, commanded powers, sensuality, reason)
  voluntasPotestEsseSubiectumPeccati         : Prop
  actusMoralisEstImmanensInOperante          : Prop
  voluntasSolaSubiectum                       : QualifiedPred Unit RespectusSubiectiVoluntatis
  potentiaImperataAVoluntateSubiectumPeccati  : Prop
  sensualitasPotestEsseSubiectumPeccati      : Prop
  motusSensualitatisNatusObedireRationi       : Prop
  peccatumInSensualitate                      : GravitasPeccati → Prop
  ordinatioAdFinemUltimumPropriaRationi       : Prop
  ratioPotestEsseSubiectumPeccati            : Prop
  ratioPeccatErrandoEtNonReprimendo           : Prop
  -- Q74 aa. 6-10: Morose delectation, consent, higher and lower reason
  delectatioMorosaInRationeInferiori          : Prop
  consensusInActumInRationeSuperiori          : Prop
  supremumIudicatoriumInRationeSuperiori      : Prop
  peccatumMortaleInRationeInferiori          : Prop
  delectatioCogitationisVsObiecti             : DistinctioReEtRatione AspectusDelectationis
  peccatumVenialeInRationeSuperioriDirigente  : Prop
  venialeInRationeSuperioriCircaProprium      : QualifiedPred Unit RespectusRationisSuperioris
  -- Q75 aa. 1-4: General causes of sin
  peccatumHabetCausam                         : CausalitasModus → Prop
  nonApplicatioRegulaeRationisEtLegis         : Prop
  intentioBoniCommutabilis                    : Prop
  peccatumHabetCausamInterioremProximam       : Prop
  peccatumHabetCausamInterioremRemotam        : Prop
  causaExteriorPeccati                        : QualifiedPred Unit RespectusCausaeExterioris
  solusDeusMovetVoluntatemInterius            : Prop
  peccatumEstCausaPeccatiPerQuattuorCausas    : Prop
  -- Q76 aa. 1-4: Ignorance as cause of sin
  ignorantiaCausaPeccati                      : CausalitasModus → Prop
  ignorantiaOperaturUtRemovensProhibens       : Prop
  ignorantiaEstPeccatum                       : GenusIgnorantiae → Prop
  ignorantiaExcusatTotaliter                  : GenusIgnorantiae → Prop
  ignorantiaDiminuitPeccatum                  : GenusIgnorantiae → Prop
  ignorantiaAffectataAggravatPeccatum         : Prop
  -- Q77 aa. 1-8: Passion as cause of sin
  passioMovetVoluntatem                       : QualifiedPred Unit RespectusMotionisPassionis
  passioSuperatRationemContraScientiam        : StatusScientiaeInPassione → Prop
  scientiaInPassioneDistincta                 : DistinctioReEtRatione StatusScientiaeInPassione
  peccatumExPassioneEstExInfirmitate          : Prop
  amorSuiInordinatusEstCausaOmnisPeccati      : Prop
  triplexConcupiscentiaSufficiensDivisio      : Prop
  passioDiminuitPeccatum                      : OrdoPassionisAdVoluntatem → Prop
  passioConsequensSignificatMaioremVoluntatem : Prop
  passioExcusatTotaliter                      : OrdoPassionisAdVoluntatem → Prop
  peccatumExPassioneInGravitate               : OrdoPassionisAdVoluntatem → GravitasPeccati → Prop

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Standard 4-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_4obj_refuted (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q74.a1` core doctrinal clause: the will is a subject of sin (`IP-0741`). -/
def clause_q74_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum →
    M.voluntasPotestEsseSubiectumPeccati ∧
    M.actusMoralisEstImmanensInOperante) ∧
  disputatio_3obj_refuted M "I-II.q74.a1"

/-- `I-II.q74.a2` core doctrinal clause: not the will alone, but also commanded powers (`IP-0741`). -/
def clause_q74_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum →
    ¬ M.voluntasSolaSubiectum.simpliciter () ∧
    M.voluntasSolaSubiectum.secundumQuid .utPrincipiumPrimumEliciens () ∧
    ¬ M.voluntasSolaSubiectum.secundumQuid .exclusiveAbAliisPotentiisImperatis () ∧
    M.potentiaImperataAVoluntateSubiectumPeccati) ∧
  M.disputatioEdge ⟨"I-II.q74.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q74.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q74.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q74.a3` core doctrinal clause: sensuality can be a subject of sin (`IP-0741`). -/
def clause_q74_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum →
    M.sensualitasPotestEsseSubiectumPeccati ∧
    M.motusSensualitatisNatusObedireRationi) ∧
  disputatio_3obj_refuted M "I-II.q74.a3"

/-- `I-II.q74.a4` core doctrinal clause: sensuality admits venial, never mortal, sin (`IP-0741`). -/
def clause_q74_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum →
    M.peccatumInSensualitate .peccatumVeniale ∧
    ¬ M.peccatumInSensualitate .peccatumMortale ∧
    M.ordinatioAdFinemUltimumPropriaRationi) ∧
  disputatio_3obj_refuted M "I-II.q74.a4"

/-- `I-II.q74.a5` core doctrinal clause: reason can be a subject of sin (`IP-0741`). -/
def clause_q74_a5 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum →
    M.ratioPotestEsseSubiectumPeccati ∧
    M.ratioPeccatErrandoEtNonReprimendo) ∧
  M.disputatioEdge ⟨"I-II.q74.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q74.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q74.a5"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q74.a6` core doctrinal clause: morose delectation is in the lower reason (`IP-0742`). -/
def clause_q74_a6 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus →
    M.delectatioMorosaInRationeInferiori) ∧
  disputatio_3obj_refuted M "I-II.q74.a6"

/-- `I-II.q74.a7` core doctrinal clause: consent to the act is in the higher reason (`IP-0742`). -/
def clause_q74_a7 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus →
    M.consensusInActumInRationeSuperiori ∧
    M.supremumIudicatoriumInRationeSuperiori) ∧
  M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q74.a8` core doctrinal clause: lower reason / consent to delectation in a mortal-sin object can be mortal sin (`IP-0742`). -/
def clause_q74_a8 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus →
    M.peccatumMortaleInRationeInferiori ∧
    M.delectatioCogitationisVsObiecti.idemRe .actusCogitationis .obiectumPeccatiMortalis ∧
    M.delectatioCogitationisVsObiecti.differensRatione .actusCogitationis .obiectumPeccatiMortalis) ∧
  M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res5 .obj5 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res6 .obj6 .refutedPremise

/-- `I-II.q74.a9` core doctrinal clause (non-bijective *Disputatio*): venial sin in higher reason directing lower powers (`IP-0742`). -/
def clause_q74_a9 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus →
    M.peccatumVenialeInRationeSuperioriDirigente) ∧
  M.disputatioEdge ⟨"I-II.q74.a9"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q74.a9"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q74.a9"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q74.a10` core doctrinal clause: higher reason cannot sin venially *simpliciter* around its proper object, only *secundum quid* by *simplex intuitus* (`IP-0742`). -/
def clause_q74_a10 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus →
    ¬ M.venialeInRationeSuperioriCircaProprium.simpliciter () ∧
    ¬ M.venialeInRationeSuperioriCircaProprium.secundumQuid .perDeliberatumConsensum () ∧
    M.venialeInRationeSuperioriCircaProprium.secundumQuid .perSimplicemIntuitumAnteDeliberationem ()) ∧
  disputatio_3obj_refuted M "I-II.q74.a10"

/-- `I-II.q75.a1` core doctrinal clause: sin has a *per accidens* / deficient cause via non-application of the rule (`IP-0743`). -/
def clause_q75_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae →
    M.peccatumHabetCausam .perAccidens ∧
    ¬ M.peccatumHabetCausam .perSe ∧
    M.nonApplicatioRegulaeRationisEtLegis ∧
    M.intentioBoniCommutabilis) ∧
  disputatio_3obj_refuted M "I-II.q75.a1"

/-- `I-II.q75.a2` core doctrinal clause: sin has a proximate and remote internal cause (`IP-0743`). -/
def clause_q75_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae →
    M.peccatumHabetCausamInterioremProximam ∧
    M.peccatumHabetCausamInterioremRemotam) ∧
  M.disputatioEdge ⟨"I-II.q75.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q75.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q75.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q75.a3` core doctrinal clause: external causes incline without necessitating the will (`IP-0743`). -/
def clause_q75_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae →
    ¬ M.causaExteriorPeccati.simpliciter () ∧
    ¬ M.causaExteriorPeccati.secundumQuid .utSufficiensNecessitans () ∧
    M.causaExteriorPeccati.secundumQuid .utProponensEtInclinans () ∧
    M.solusDeusMovetVoluntatemInterius) ∧
  disputatio_3obj_refuted M "I-II.q75.a3"

/-- `I-II.q75.a4` core doctrinal clause: one sin causes another across all four causal genera (`IP-0743`). -/
def clause_q75_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae →
    M.peccatumEstCausaPeccatiPerQuattuorCausas) ∧
  disputatio_3obj_refuted M "I-II.q75.a4"

/-- `I-II.q76.a1` core doctrinal clause (non-bijective *Disputatio*): ignorance causes sin *per accidens* as *removens prohibens* (`IP-0744`). -/
def clause_q76_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium →
    M.ignorantiaCausaPeccati .perAccidens ∧
    ¬ M.ignorantiaCausaPeccati .perSe ∧
    M.ignorantiaOperaturUtRemovensProhibens) ∧
  M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q76.a2` core doctrinal clause: vincible ignorance of obligatory truth is a sin; invincible ignorance and simple nescience are not (`IP-0744`). -/
def clause_q76_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium →
    M.ignorantiaEstPeccatum .ignorantiaVincibilisObligatoria ∧
    ¬ M.ignorantiaEstPeccatum .ignorantiaInvincibilis ∧
    ¬ M.ignorantiaEstPeccatum .nescientiaSimplex) ∧
  M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res5 .obj5 .refutedPremise

/-- `I-II.q76.a3` core doctrinal clause: invincible causal ignorance excuses altogether; vincible or concomitant does not (`IP-0744`). -/
def clause_q76_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium →
    M.ignorantiaExcusatTotaliter .ignorantiaInvincibilis ∧
    ¬ M.ignorantiaExcusatTotaliter .ignorantiaVincibilisObligatoria ∧
    ¬ M.ignorantiaExcusatTotaliter .ignorantiaConcomitans) ∧
  M.disputatioEdge ⟨"I-II.q76.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q76.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q76.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q76.a4` core doctrinal clause: causal ignorance lessening voluntariness diminishes sin; affected ignorance aggravates it (`IP-0744`). -/
def clause_q76_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium →
    M.ignorantiaDiminuitPeccatum .ignorantiaInvincibilis ∧
    ¬ M.ignorantiaDiminuitPeccatum .ignorantiaConcomitans ∧
    ¬ M.ignorantiaDiminuitPeccatum .ignorantiaAffectata ∧
    M.ignorantiaAffectataAggravatPeccatum) ∧
  M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q77.a1` core doctrinal clause (non-bijective *Disputatio*): passion moves the will indirectly by distraction and apprehension (`IP-0745`). -/
def clause_q77_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    ¬ M.passioMovetVoluntatem.simpliciter () ∧
    ¬ M.passioMovetVoluntatem.secundumQuid .directePerSe () ∧
    M.passioMovetVoluntatem.secundumQuid .indirectePerDistractionemEtApprehensionem ()) ∧
  M.disputatioEdge ⟨"I-II.q77.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q77.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q77.a1"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q77.a2` core doctrinal clause: passion overcomes habitual knowledge, not undistorted actual particular consideration (`IP-0745`). -/
def clause_q77_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    M.passioSuperatRationemContraScientiam .scientiaHabitualisVelUniversalis ∧
    ¬ M.passioSuperatRationemContraScientiam .consideratioActualisParticularis ∧
    M.scientiaInPassioneDistincta.idemRe .scientiaHabitualisVelUniversalis .consideratioActualisParticularis ∧
    M.scientiaInPassioneDistincta.differensRatione .scientiaHabitualisVelUniversalis .consideratioActualisParticularis) ∧
  M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res5 .obj5 .refutedPremise

/-- `I-II.q77.a3` core doctrinal clause: sin from passion is called a sin of weakness (`IP-0745`). -/
def clause_q77_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    M.peccatumExPassioneEstExInfirmitate) ∧
  M.disputatioEdge ⟨"I-II.q77.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q77.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q77.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q77.a4` core doctrinal clause: inordinate self-love is the cause of every sin (`IP-0745`). -/
def clause_q77_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    M.amorSuiInordinatusEstCausaOmnisPeccati) ∧
  disputatio_4obj_refuted M "I-II.q77.a4"

/-- `I-II.q77.a5` core doctrinal clause: threefold concupiscence (flesh, eyes, pride of life) sufficiently divides sin's passionate causes (`IP-0745`). -/
def clause_q77_a5 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    M.triplexConcupiscentiaSufficiensDivisio) ∧
  disputatio_4obj_refuted M "I-II.q77.a5"

/-- `I-II.q77.a6` core doctrinal clause: antecedent passion diminishes sin; consequent passion increases or manifests stronger will (`IP-0745`). -/
def clause_q77_a6 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    M.passioDiminuitPeccatum .antecedensCumUsuRationis ∧
    ¬ M.passioDiminuitPeccatum .consequensExElectio ∧
    M.passioConsequensSignificatMaioremVoluntatem) ∧
  M.disputatioEdge ⟨"I-II.q77.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q77.a6"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q77.a6"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q77.a7` core doctrinal clause: passion excuses wholly only when total and non-voluntary in cause (`IP-0745`). -/
def clause_q77_a7 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    M.passioExcusatTotaliter .antecedensNonVoluntariaInCausa ∧
    ¬ M.passioExcusatTotaliter .antecedensCumUsuRationis ∧
    ¬ M.passioExcusatTotaliter .consequensExElectio) ∧
  disputatio_3obj_refuted M "I-II.q77.a7"

/-- `I-II.q77.a8` core doctrinal clause: sin from non-sudden passion with deliberation can be mortal (`IP-0745`). -/
def clause_q77_a8 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    M.peccatumExPassioneInGravitate .nonSubitaCumDeliberatione .peccatumMortale ∧
    M.peccatumExPassioneInGravitate .subitaAnteDeliberationem .peccatumVeniale ∧
    ¬ M.peccatumExPassioneInGravitate .subitaAnteDeliberationem .peccatumMortale) ∧
  M.disputatioEdge ⟨"I-II.q77.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q77.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q77.a8"⟩ .res3 .obj3 .refutedPremise

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 74 sub-conjunction (`I-II.q74.a1` – `I-II.q74.a10`). -/
def RespondeoBodyQ74 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  clause_q74_a1 M ∧ clause_q74_a2 M ∧ clause_q74_a3 M ∧ clause_q74_a4 M ∧ clause_q74_a5 M ∧
  clause_q74_a6 M ∧ clause_q74_a7 M ∧ clause_q74_a8 M ∧ clause_q74_a9 M ∧ clause_q74_a10 M

/-- Question 75 sub-conjunction (`I-II.q75.a1` – `I-II.q75.a4`). -/
def RespondeoBodyQ75 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  clause_q75_a1 M ∧ clause_q75_a2 M ∧ clause_q75_a3 M ∧ clause_q75_a4 M

/-- Question 76 sub-conjunction (`I-II.q76.a1` – `I-II.q76.a4`). -/
def RespondeoBodyQ76 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  clause_q76_a1 M ∧ clause_q76_a2 M ∧ clause_q76_a3 M ∧ clause_q76_a4 M

/-- Question 77 sub-conjunction (`I-II.q77.a1` – `I-II.q77.a8`). -/
def RespondeoBodyQ77 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  clause_q77_a1 M ∧ clause_q77_a2 M ∧ clause_q77_a3 M ∧ clause_q77_a4 M ∧
  clause_q77_a5 M ∧ clause_q77_a6 M ∧ clause_q77_a7 M ∧ clause_q77_a8 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 26 articles of
`ST I-II, qq. 74-77` together with explicit `IP-0741..IP-0745` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ74 M ∧
  RespondeoBodyQ75 M ∧
  RespondeoBodyQ76 M ∧
  RespondeoBodyQ77 M

/-! ## Question 74: De subiecto peccati (`I-II.q74.a1` – `I-II.q74.a10`) -/

/--
@provenance st_id="I-II.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Voluntarium", "PerSe"]
@english_summary "The will can be a subject of sin because sin is a moral act, and moral acts are immanent operations remaining in the agent whose proper operative principle is the will (IP-0741). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.voluntasPotestEsseSubiectumPeccati ∧
    M.actusMoralisEstImmanensInOperante ∧
    disputatio_3obj_refuted M "I-II.q74.a1" := by
  have hIP := hB.1.1
  have hAct := (M.ip.bridge_ip_0741_subiectum_et_potentia hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hVol, hImm⟩ := hCore hIP
  exact ⟨hAct, hVol, hImm, hDisp⟩

/--
@provenance st_id="I-II.q74.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Habitus"]
@english_summary "The will alone is not the sole subject of sin unqualifiedly (secundum quid only as first eliciting principle), for every power moved or restrained by the will's command can be a subject of sin (IP-0741). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.voluntasSolaSubiectum.simpliciter () ∧
    M.voluntasSolaSubiectum.secundumQuid .utPrincipiumPrimumEliciens () ∧
    ¬ M.voluntasSolaSubiectum.secundumQuid .exclusiveAbAliisPotentiisImperatis () ∧
    M.potentiaImperataAVoluntateSubiectumPeccati ∧
    M.disputatioEdge ⟨"I-II.q74.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q74.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q74.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.1
  have ⟨hNSimp, hPrinc, hNExcl, hImp⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0741_subiectum_et_potentia hIP).2.2
    M.voluntasSolaSubiectum () .utPrincipiumPrimumEliciens hNSimp hPrinc
  exact ⟨hDist.1, hDist.2, hNExcl, hImp, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q74.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Voluntarium"]
@english_summary "Sensuality can be a subject of sin insofar as the movement of the sensitive appetite is naturally apt to obey reason and thus participates in voluntary moral order (IP-0741). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.sensualitasPotestEsseSubiectumPeccati ∧
    M.motusSensualitatisNatusObedireRationi ∧
    disputatio_3obj_refuted M "I-II.q74.a3" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hSens, hMot⟩ := hCore hIP
  exact ⟨hSens, hMot, hDisp⟩

/--
@provenance st_id="I-II.q74.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Ratio"]
@english_summary "Sensuality can be the subject of PeccatumVeniale but never PeccatumMortale, because ordering to or averting from the ultimate end belongs exclusively to Ratio (IP-0741). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumInSensualitate .peccatumVeniale ∧
    ¬ M.peccatumInSensualitate .peccatumMortale ∧
    M.ordinatioAdFinemUltimumPropriaRationi ∧
    disputatio_3obj_refuted M "I-II.q74.a4" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.1
  have ⟨hVen, hNMort, hOrd⟩ := hCore hIP
  exact ⟨hVen, hNMort, hOrd, hDisp⟩

/--
@provenance st_id="I-II.q74.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Voluntarium", "Motus"]
@english_summary "Reason can be a subject of sin both in erring regarding what it is bound to know and in commanding or failing after deliberation to check inordinate lower movements (IP-0741). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a5 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.ratioPotestEsseSubiectumPeccati ∧
    M.ratioPeccatErrandoEtNonReprimendo ∧
    M.disputatioEdge ⟨"I-II.q74.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q74.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q74.a5"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.1
  have ⟨hRat, hErr⟩ := hCore hIP
  exact ⟨hRat, hErr, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q74.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Consensus", "Motus"]
@english_summary "The sin of morose delectation (deliberate lingering upon an unlawful passion without repressing it) resides in the lower reason as its subject (IP-0742). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a6 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.delectatioMorosaInRationeInferiori ∧
    disputatio_3obj_refuted M "I-II.q74.a6" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.1
  exact ⟨hCore hIP, hDisp⟩

/--
@provenance st_id="I-II.q74.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "Ratio", "Lex"]
@english_summary "The sin of consent to the act resides in the higher reason because final practical judgment belongs to the supreme tribunal (supremum iudicatorium) consulting the eternal law (IP-0742). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a7 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.consensusInActumInRationeSuperiori ∧
    M.supremumIudicatoriumInRationeSuperiori ∧
    M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q74.a7"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.2.2.2.2.2.2.1
  have ⟨hCons, hSup⟩ := hCore hIP
  exact ⟨hCons, hSup, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q74.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "PeccatumMortale", "Ratio"]
@english_summary "Consent to delectation in a mortally sinful object (distinguished conceptually from delight in the bare act of thinking) constitutes PeccatumMortale in the lower reason (IP-0742). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE; RES_6->OBJ_6:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a8 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumMortaleInRationeInferiori ∧
    M.delectatioCogitationisVsObiecti.idemRe .actusCogitationis .obiectumPeccatiMortalis ∧
    M.delectatioCogitationisVsObiecti.differensRatione .actusCogitationis .obiectumPeccatiMortalis ∧
    M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res5 .obj5 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q74.a8"⟩ .res6 .obj6 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5, hR6⟩ := hB.2.1.2.2.2.2.2.2.2.1
  have ⟨hMort, hId, hDiff⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0742_iudicatorium_et_lex hIP).2.1
    M.delectatioCogitationisVsObiecti .actusCogitationis .obiectumPeccatiMortalis hId hDiff
  exact ⟨hMort, hDist.1, hDist.2, hR1, hR2, hR3, hR4, hR5, hR6⟩

/--
@provenance st_id="I-II.q74.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "Ratio", "Consensus", "Lex"]
@english_summary "Higher reason can be the subject of PeccatumVeniale when directing the lower powers in consent praeter legem without turning away from the ultimate end (IP-0742). Non-bijective Disputatio: 2 RES answer OBJ_2 and OBJ_3 while OBJ_1 is answered directly in the Respondeo. [RES_1->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_1]"
-/
theorem thm_I_II_q74_a9 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumVenialeInRationeSuperioriDirigente ∧
    M.disputatioEdge ⟨"I-II.q74.a9"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q74.a9"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q74.a9"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hD1, hR1, hR2⟩ := hB.2.1.2.2.2.2.2.2.2.2.1
  exact ⟨hCore hIP, hD1, hR1, hR2⟩

/--
@provenance st_id="I-II.q74.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumVeniale", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Higher reason cannot sin venially simpliciter around its proper object by deliberate consent, yet can sin venially secundum quid in a sudden non-deliberate first glance (simplex intuitus) prior to consulting the eternal law (IP-0742). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q74_a10 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.venialeInRationeSuperioriCircaProprium.simpliciter () ∧
    ¬ M.venialeInRationeSuperioriCircaProprium.secundumQuid .perDeliberatumConsensum () ∧
    M.venialeInRationeSuperioriCircaProprium.secundumQuid .perSimplicemIntuitumAnteDeliberationem () ∧
    disputatio_3obj_refuted M "I-II.q74.a10" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.2.2.2.2
  have ⟨hNSimp, hNDelib, hSimpInt⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0742_iudicatorium_et_lex hIP).2.2
    M.venialeInRationeSuperioriCircaProprium () .perSimplicemIntuitumAnteDeliberationem hNSimp hSimpInt
  exact ⟨hDist.1, hNDelib, hDist.2, hDisp⟩

/-! ## Question 75: De causis peccati in generali (`I-II.q75.a1` – `I-II.q75.a4`) -/

/--
@provenance st_id="I-II.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Ratio", "Lex", "Intentio"]
@english_summary "Sin has a cause not per se as evil, but per accidens as a privation of due order reducible to the will failing to apply the rule of Ratio and divine Lex while intending a mutable good (IP-0743). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q75_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.peccatumHabetCausam .perAccidens ∧
    ¬ M.peccatumHabetCausam .perSe ∧
    M.nonApplicatioRegulaeRationisEtLegis ∧
    M.intentioBoniCommutabilis ∧
    disputatio_3obj_refuted M "I-II.q75.a1" := by
  have hIP := hB.1.2.2.1
  have hSep := (M.ip.bridge_ip_0743_causa_privativa_et_modalitas hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hAcc, hNPerSe, hNonApp, hInt⟩ := hCore hIP
  exact ⟨hSep, hAcc, hNPerSe, hNonApp, hInt, hDisp⟩

/--
@provenance st_id="I-II.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Voluntarium", "Motus"]
@english_summary "Sin has an internal cause: proximately in reason and will (choosing/failing to regulate), and remotely in sensitive apprehension and appetite inclining the will (IP-0743). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q75_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumHabetCausamInterioremProximam ∧
    M.peccatumHabetCausamInterioremRemotam ∧
    M.disputatioEdge ⟨"I-II.q75.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q75.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q75.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.1
  have ⟨hProx, hRem⟩ := hCore hIP
  exact ⟨hProx, hRem, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "External agents (sensible objects, persuasion, demons) are causes of sin only secundum quid by proposing and enticing without necessitating the will, which God alone moves interiorly (IP-0743). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q75_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (∃ (Mod : OrdoModalis) (p : Prop), Mod.conveniens p ∧ ¬ Mod.necessariumAbsolute p) ∧
    ¬ M.causaExteriorPeccati.simpliciter () ∧
    ¬ M.causaExteriorPeccati.secundumQuid .utSufficiensNecessitans () ∧
    M.causaExteriorPeccati.secundumQuid .utProponensEtInclinans () ∧
    M.solusDeusMovetVoluntatemInterius ∧
    disputatio_3obj_refuted M "I-II.q75.a3" := by
  have hIP := hB.1.2.2.1
  have hMod := (M.ip.bridge_ip_0743_causa_privativa_et_modalitas hIP).2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hNSimp, hNNec, hInc, hDeus⟩ := hCore hIP
  exact ⟨hMod, hNSimp, hNNec, hInc, hDeus, hDisp⟩

/--
@provenance st_id="I-II.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Habitus"]
@english_summary "One sin is the cause of another across all four Aristotelian causal genera: efficiently (per accidens by removing grace/shame, per se by generating Habitus), materially, and finally/formally (IP-0743). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q75_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumEstCausaPeccatiPerQuattuorCausas ∧
    disputatio_3obj_refuted M "I-II.q75.a4" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2
  exact ⟨hCore hIP, hDisp⟩

/-! ## Question 76: De causis peccati in speciali: De ignorantia (`I-II.q76.a1` – `I-II.q76.a4`) -/

/--
@provenance st_id="I-II.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerAccidens", "PerSe", "Ratio", "Circumstantia"]
@english_summary "Ignorance is a cause of sin not per se, but per accidens as removens prohibens by removing the knowledge of universal rule or singular Circumstantia that would restrain the sinful act (IP-0744). Non-bijective Disputatio: RES_3 addresses OBJ_1, OBJ_2, and OBJ_3 together. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_1,OBJ_2,OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q76_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.ignorantiaCausaPeccati .perAccidens ∧
    ¬ M.ignorantiaCausaPeccati .perSe ∧
    M.ignorantiaOperaturUtRemovensProhibens ∧
    M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have hSep := (M.ip.bridge_ip_0744_ignorantia_et_voluntarium hIP).1
  have ⟨hCore, h11, h22, h31, h32, h33⟩ := hB.2.2.2.1.1
  have ⟨hAcc, hNPerSe, hRem⟩ := hCore hIP
  exact ⟨hSep, hAcc, hNPerSe, hRem, h11, h22, h31, h32, h33⟩

/--
@provenance st_id="I-II.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Lex", "Simpliciter"]
@english_summary "Vincible ignorance of truths one is bound to know (faith, universal precepts, duties of state) is a sin of omission, whereas invincible ignorance and simple nescience are not sins (IP-0744). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q76_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.ignorantiaEstPeccatum .ignorantiaVincibilisObligatoria ∧
    ¬ M.ignorantiaEstPeccatum .ignorantiaInvincibilis ∧
    ¬ M.ignorantiaEstPeccatum .nescientiaSimplex ∧
    M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q76.a2"⟩ .res5 .obj5 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5⟩ := hB.2.2.2.1.2.1
  have ⟨hVinc, hNInv, hNNes⟩ := hCore hIP
  exact ⟨hVinc, hNInv, hNNes, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I-II.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "ActusHumanus", "SecundumQuid"]
@english_summary "Invincible causal ignorance excuses from sin altogether by rendering the act involuntary, whereas vincible or merely concomitant ignorance does not excuse altogether (IP-0744). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q76_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.ignorantiaExcusatTotaliter .ignorantiaInvincibilis ∧
    ¬ M.ignorantiaExcusatTotaliter .ignorantiaVincibilisObligatoria ∧
    ¬ M.ignorantiaExcusatTotaliter .ignorantiaConcomitans ∧
    M.disputatioEdge ⟨"I-II.q76.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q76.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q76.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have hAct := (M.ip.bridge_ip_0744_ignorantia_et_voluntarium hIP).2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.2.1
  have ⟨hInv, hNVinc, hNConc⟩ := hCore hIP
  exact ⟨hAct, hInv, hNVinc, hNConc, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q76.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Electio", "PerAccidens"]
@english_summary "Causal ignorance diminishes sin insofar as it lessens voluntariness, concomitant ignorance leaves sin unchanged, and directly willed affected ignorance aggravates guilt (IP-0744). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q76_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.ignorantiaDiminuitPeccatum .ignorantiaInvincibilis ∧
    ¬ M.ignorantiaDiminuitPeccatum .ignorantiaConcomitans ∧
    ¬ M.ignorantiaDiminuitPeccatum .ignorantiaAffectata ∧
    M.ignorantiaAffectataAggravatPeccatum ∧
    M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q76.a4"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.1.2.2.2
  have ⟨hDim, hNConc, hNAff, hAggr⟩ := hCore hIP
  exact ⟨hDim, hNConc, hNAff, hAggr, hR1, hR2, hR3, hR4⟩

/-! ## Question 77: De causis peccati ex parte appetitus sensitivi (`I-II.q77.a1` – `I-II.q77.a8`) -/

/--
@provenance st_id="I-II.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Essentia", "Intentio", "Motus", "Simpliciter", "SecundumQuid"]
@english_summary "A passion of the sensitive appetite cannot move the will directly per se, yet inclines it indirectly via distraction of the soul's unified Intentio and alteration of imaginative apprehension (IP-0745). Non-bijective Disputatio: 2 RES answer OBJ_1 and OBJ_2 while OBJ_3 is answered directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3]"
-/
theorem thm_I_II_q77_a1 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.passioMovetVoluntatem.simpliciter () ∧
    ¬ M.passioMovetVoluntatem.secundumQuid .directePerSe () ∧
    M.passioMovetVoluntatem.secundumQuid .indirectePerDistractionemEtApprehensionem () ∧
    M.disputatioEdge ⟨"I-II.q77.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q77.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q77.a1"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hD3⟩ := hB.2.2.2.2.1
  have ⟨hNSimp, hNDir, hInd⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0745_passio_et_infirmitas hIP).2.1
    M.passioMovetVoluntatem () .indirectePerDistractionemEtApprehensionem hNSimp hInd
  exact ⟨hDist.1, hNDir, hDist.2, hR1, hR2, hD3⟩

/--
@provenance st_id="I-II.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitualiter", "Ratio", "IdemRe", "DifferensRatione"]
@english_summary "Passion can overcome reason against knowledge possessed Habitualiter or universally by binding the practical syllogism, though not against undistorted actual particular consideration (IP-0745). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q77_a2 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.passioSuperatRationemContraScientiam .scientiaHabitualisVelUniversalis ∧
    ¬ M.passioSuperatRationemContraScientiam .consideratioActualisParticularis ∧
    M.scientiaInPassioneDistincta.idemRe .scientiaHabitualisVelUniversalis .consideratioActualisParticularis ∧
    M.scientiaInPassioneDistincta.differensRatione .scientiaHabitualisVelUniversalis .consideratioActualisParticularis ∧
    M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q77.a2"⟩ .res5 .obj5 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5⟩ := hB.2.2.2.2.2.1
  have ⟨hHab, hNAct, hId, hDiff⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0745_passio_et_infirmitas hIP).1
    M.scientiaInPassioneDistincta .scientiaHabitualisVelUniversalis .consideratioActualisParticularis hId hDiff
  exact ⟨hHab, hNAct, hDist.1, hDist.2, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I-II.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Motus"]
@english_summary "A sin committed through passion is called a sin of weakness (ex infirmitate) because passion disorders the soul's right orientation so reason is impeded from its proper governance (IP-0745). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q77_a3 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta) ∧
    M.peccatumExPassioneEstExInfirmitate ∧
    M.disputatioEdge ⟨"I-II.q77.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q77.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q77.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have hGrad := (M.ip.bridge_ip_0745_passio_et_infirmitas hIP).2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.1
  exact ⟨hGrad, hCore hIP, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Voluntarium"]
@english_summary "Inordinate self-love (amor sui) is the universal source of every sin because every sin consists in seeking a temporal good inordinately out of disordered love of self (IP-0745). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q77_a4 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.amorSuiInordinatusEstCausaOmnisPeccati ∧
    disputatio_4obj_refuted M "I-II.q77.a4" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  exact ⟨hCore hIP, hDisp⟩

/--
@provenance st_id="I-II.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Natura"]
@english_summary "Concupiscence of the flesh, concupiscence of the eyes, and pride of life fittingly divide the passionate roots of sin as covering bodily pleasure, external goods, and excellence (IP-0745). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q77_a5 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.triplexConcupiscentiaSufficiensDivisio ∧
    disputatio_4obj_refuted M "I-II.q77.a5" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.1
  exact ⟨hCore hIP, hDisp⟩

/--
@provenance st_id="I-II.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Electio"]
@english_summary "Antecedent passion diminishes sin by lessening voluntariness, whereas consequent passion following or aroused by election does not diminish sin and signifies greater intensity of will (IP-0745). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q77_a6 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.passioDiminuitPeccatum .antecedensCumUsuRationis ∧
    ¬ M.passioDiminuitPeccatum .consequensExElectio ∧
    M.passioConsequensSignificatMaioremVoluntatem ∧
    M.disputatioEdge ⟨"I-II.q77.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q77.a6"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q77.a6"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.2.1
  have ⟨hAnt, hNCons, hSig⟩ := hCore hIP
  exact ⟨hAnt, hNCons, hSig, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio"]
@english_summary "Passion excuses from sin altogether only when it totally removes the use of reason and is non-voluntary in its cause; if reason remains or passion is voluntary in cause, it does not excuse altogether (IP-0745). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q77_a7 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.passioExcusatTotaliter .antecedensNonVoluntariaInCausa ∧
    ¬ M.passioExcusatTotaliter .antecedensCumUsuRationis ∧
    ¬ M.passioExcusatTotaliter .consequensExElectio ∧
    disputatio_3obj_refuted M "I-II.q77.a7" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hExc, hNUsu, hNCons⟩ := hCore hIP
  exact ⟨hExc, hNUsu, hNCons, hDisp⟩

/--
@provenance st_id="I-II.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Ratio", "Lex"]
@english_summary "A sin committed through passion can be PeccatumMortale whenever non-sudden passion leaves room for deliberative reason, whereas sudden passion prior to deliberation is PeccatumVeniale (IP-0745). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q77_a8 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumExPassioneInGravitate .nonSubitaCumDeliberatione .peccatumMortale ∧
    M.peccatumExPassioneInGravitate .subitaAnteDeliberationem .peccatumVeniale ∧
    ¬ M.peccatumExPassioneInGravitate .subitaAnteDeliberationem .peccatumMortale ∧
    M.disputatioEdge ⟨"I-II.q77.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q77.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q77.a8"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hMort, hVen, hNSubMort⟩ := hCore hIP
  exact ⟨hMort, hVen, hNSubMort, hR1, hR2, hR3⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all 3 non-bijective *Disputatio* signatures (`I-II.q74.a9`, `I-II.q76.a1`, `I-II.q77.a1`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q74_Q77_DeVitiisEtPeccatisState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q74.a9"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q74.a9"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q74.a9"⟩ .res2 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj1 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj2 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q76.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid) ∧
    (M.disputatioEdge ⟨"I-II.q77.a1"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q77.a1"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q77.a1"⟩ .respondeo .obj3 .directRespondeo) := by
  have h74_9 := thm_I_II_q74_a9 M hB
  have h76_1 := thm_I_II_q76_a1 M hB
  have h77_1 := thm_I_II_q77_a1 M hB
  exact ⟨⟨h74_9.2.1, h74_9.2.2.1, h74_9.2.2.2⟩,
         ⟨h76_1.2.2.2.2.1, h76_1.2.2.2.2.2.1, h76_1.2.2.2.2.2.2.1, h76_1.2.2.2.2.2.2.2.1, h76_1.2.2.2.2.2.2.2.2⟩,
         ⟨h77_1.2.2.2.1, h77_1.2.2.2.2.1, h77_1.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 26 article theorems of `I_II_Q74_Q77_DeVitiisEtPeccatis` together. -/
theorem thm_cluster_all_26 (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.voluntasPotestEsseSubiectumPeccati ∧
    (¬ M.voluntasSolaSubiectum.simpliciter () ∧ M.potentiaImperataAVoluntateSubiectumPeccati) ∧
    M.sensualitasPotestEsseSubiectumPeccati ∧
    (M.peccatumInSensualitate .peccatumVeniale ∧ ¬ M.peccatumInSensualitate .peccatumMortale) ∧
    M.ratioPotestEsseSubiectumPeccati ∧
    M.delectatioMorosaInRationeInferiori ∧
    M.consensusInActumInRationeSuperiori ∧
    M.peccatumMortaleInRationeInferiori ∧
    M.peccatumVenialeInRationeSuperioriDirigente ∧
    (¬ M.venialeInRationeSuperioriCircaProprium.simpliciter () ∧
      M.venialeInRationeSuperioriCircaProprium.secundumQuid .perSimplicemIntuitumAnteDeliberationem ()) ∧
    (M.peccatumHabetCausam .perAccidens ∧ ¬ M.peccatumHabetCausam .perSe) ∧
    (M.peccatumHabetCausamInterioremProximam ∧ M.peccatumHabetCausamInterioremRemotam) ∧
    (¬ M.causaExteriorPeccati.simpliciter () ∧
      M.causaExteriorPeccati.secundumQuid .utProponensEtInclinans ()) ∧
    M.peccatumEstCausaPeccatiPerQuattuorCausas ∧
    (M.ignorantiaCausaPeccati .perAccidens ∧ ¬ M.ignorantiaCausaPeccati .perSe) ∧
    (M.ignorantiaEstPeccatum .ignorantiaVincibilisObligatoria ∧
      ¬ M.ignorantiaEstPeccatum .ignorantiaInvincibilis) ∧
    (M.ignorantiaExcusatTotaliter .ignorantiaInvincibilis ∧
      ¬ M.ignorantiaExcusatTotaliter .ignorantiaVincibilisObligatoria) ∧
    (M.ignorantiaDiminuitPeccatum .ignorantiaInvincibilis ∧
      M.ignorantiaAffectataAggravatPeccatum) ∧
    (¬ M.passioMovetVoluntatem.simpliciter () ∧
      M.passioMovetVoluntatem.secundumQuid .indirectePerDistractionemEtApprehensionem ()) ∧
    (M.passioSuperatRationemContraScientiam .scientiaHabitualisVelUniversalis ∧
      ¬ M.passioSuperatRationemContraScientiam .consideratioActualisParticularis) ∧
    M.peccatumExPassioneEstExInfirmitate ∧
    M.amorSuiInordinatusEstCausaOmnisPeccati ∧
    M.triplexConcupiscentiaSufficiensDivisio ∧
    (M.passioDiminuitPeccatum .antecedensCumUsuRationis ∧
      ¬ M.passioDiminuitPeccatum .consequensExElectio) ∧
    (M.passioExcusatTotaliter .antecedensNonVoluntariaInCausa ∧
      ¬ M.passioExcusatTotaliter .antecedensCumUsuRationis) ∧
    (M.peccatumExPassioneInGravitate .nonSubitaCumDeliberatione .peccatumMortale ∧
      M.peccatumExPassioneInGravitate .subitaAnteDeliberationem .peccatumVeniale) :=
  ⟨(thm_I_II_q74_a1 M hB).2.1,
   ⟨(thm_I_II_q74_a2 M hB).1, (thm_I_II_q74_a2 M hB).2.2.2.1⟩,
   (thm_I_II_q74_a3 M hB).1,
   ⟨(thm_I_II_q74_a4 M hB).1, (thm_I_II_q74_a4 M hB).2.1⟩,
   (thm_I_II_q74_a5 M hB).1,
   (thm_I_II_q74_a6 M hB).1,
   (thm_I_II_q74_a7 M hB).1,
   (thm_I_II_q74_a8 M hB).1,
   (thm_I_II_q74_a9 M hB).1,
   ⟨(thm_I_II_q74_a10 M hB).1, (thm_I_II_q74_a10 M hB).2.2.1⟩,
   ⟨(thm_I_II_q75_a1 M hB).2.1, (thm_I_II_q75_a1 M hB).2.2.1⟩,
   ⟨(thm_I_II_q75_a2 M hB).1, (thm_I_II_q75_a2 M hB).2.1⟩,
   ⟨(thm_I_II_q75_a3 M hB).2.1, (thm_I_II_q75_a3 M hB).2.2.2.1⟩,
   (thm_I_II_q75_a4 M hB).1,
   ⟨(thm_I_II_q76_a1 M hB).2.1, (thm_I_II_q76_a1 M hB).2.2.1⟩,
   ⟨(thm_I_II_q76_a2 M hB).1, (thm_I_II_q76_a2 M hB).2.1⟩,
   ⟨(thm_I_II_q76_a3 M hB).2.1, (thm_I_II_q76_a3 M hB).2.2.1⟩,
   ⟨(thm_I_II_q76_a4 M hB).1, (thm_I_II_q76_a4 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q77_a1 M hB).1, (thm_I_II_q77_a1 M hB).2.2.1⟩,
   ⟨(thm_I_II_q77_a2 M hB).1, (thm_I_II_q77_a2 M hB).2.1⟩,
   (thm_I_II_q77_a3 M hB).2.1,
   (thm_I_II_q77_a4 M hB).1,
   (thm_I_II_q77_a5 M hB).1,
   ⟨(thm_I_II_q77_a6 M hB).1, (thm_I_II_q77_a6 M hB).2.1⟩,
   ⟨(thm_I_II_q77_a7 M hB).1, (thm_I_II_q77_a7 M hB).2.1⟩,
   ⟨(thm_I_II_q77_a8 M hB).1, (thm_I_II_q77_a8 M hB).2.1⟩⟩

/--
Cosmology contrast witness (`IP-PHYS-0741`): 13th-century celestial-sphere and humoral-physics
hypotheses hold under `AristotelianPtolemaicCosmology` and fail under `ModernDetachedCosmology`.
-/
theorem ip_phys_0741_cosmology_contrast
    (P_hist : @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis AristotelianPtolemaicCosmology)
    (P_mod  : @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis ModernDetachedCosmology) :
    @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_sphaerae_caelestes_et_humores_corporis
      AristotelianPtolemaicCosmology P_hist ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_sphaerae_caelestes_et_humores_corporis
      ModernDetachedCosmology P_mod := by
  refine ⟨(@PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_iff_cosmologia
            AristotelianPtolemaicCosmology P_hist).mpr ⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact ((@PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_iff_cosmologia
    ModernDetachedCosmology P_mod).mp h).1

/--
Physics-invariance witness (`I-II.q77.a1`, `I-II.q77.a3`): `RespondeoBody` and the core
moral-psychological theorems on passion as cause of sin hold identically under
`AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`, while `IP-PHYS-0741` separates them.
-/
theorem respondeoBody_physics_invariant
    (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) (hB : RespondeoBody M)
    (P_hist : @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis AristotelianPtolemaicCosmology)
    (P_mod  : @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis ModernDetachedCosmology) :
    (∀ (_ : @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis AristotelianPtolemaicCosmology),
        RespondeoBody M) ∧
    (∀ (_ : @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis ModernDetachedCosmology),
        RespondeoBody M) ∧
    (¬ M.passioMovetVoluntatem.simpliciter () ∧
      M.passioMovetVoluntatem.secundumQuid .indirectePerDistractionemEtApprehensionem () ∧
      M.peccatumExPassioneEstExInfirmitate) ∧
    (@PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_sphaerae_caelestes_et_humores_corporis
       AristotelianPtolemaicCosmology P_hist ∧
      ¬ @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_sphaerae_caelestes_et_humores_corporis
        ModernDetachedCosmology P_mod) := by
  have h77_1 := thm_I_II_q77_a1 M hB
  have h77_3 := thm_I_II_q77_a3 M hB
  exact ⟨fun _ => hB, fun _ => hB,
    ⟨h77_1.1, h77_1.2.2.1, h77_3.2.1⟩,
    ip_phys_0741_cosmology_contrast P_hist P_mod⟩

end FormalSumma.Adjudicated.I_II_Q74_Q77_DeVitiisEtPeccatis
