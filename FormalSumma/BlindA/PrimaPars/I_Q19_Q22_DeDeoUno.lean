import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DeDeoUno", "VoluntasDivina", "AmorDivinus", "Iustitia", "Misericordia", "Providentia"]
@english_summary "BlindA pure specification module formalizing Prima Pars qq. 19-22 (24 articles): Divine Will, Love, Justice and Mercy, and Providence."
-/

namespace FormalSumma.BlindA.I_Q19_Q22_DeDeoUno

open FormalSumma.Kernel

/-! ### Auxiliary Scholastico-Logical Enumerations & Non-Bijective Disputatio Maps -/

/-- Dialectical resolution status for a response targeting an objection in a *disputatio*. -/
inductive StatusDialecticus where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Respects distinguishing proper divine will from antecedent/consequent and metaphorical sign. -/
inductive RespectusVoluntatis where
  | voluntasBeneplaciti
  | voluntasAntecedens
  | voluntasConsequens
  | voluntasSigni
  deriving DecidableEq, Repr

/-- Respects distinguishing modes of evil relative to the divine will (`ST I, q. 19, a. 9`). -/
inductive RespectusMali where
  | malumCulpae
  | malumPoenae
  | malumNaturae
  | perAccidensSubRationeBoni
  deriving DecidableEq, Repr

/-- Five traditional expressions (*quinque signa*) of divine will (`ST I, q. 19, a. 12`). -/
inductive SignumVoluntatis where
  | praeceptio
  | prohibitio
  | consilium
  | operatio
  | permissio
  deriving DecidableEq, Repr

/-- Temporal orientation of the five *signa voluntatis*. -/
inductive TempusSigni where
  | futurum
  | praesensVelPraeteritum
  deriving DecidableEq, Repr

/-- Twofold consideration of inequality in divine love (`ST I, q. 20, a. 3`). -/
inductive RespectusAmoris where
  | exParteActusVoluntatis
  | exParteBoniVoliti
  deriving DecidableEq, Repr

/-- Species of justice tested against God (`ST I, q. 21, a. 1`). -/
inductive SpeciesIustitiae where
  | iustitiaCommutativa
  | iustitiaDistributiva
  deriving DecidableEq, Repr

/-- Distinction of mercy as sensitive passion vs. operative effect (`ST I, q. 21, a. 3`). -/
inductive RespectusMisericordiae where
  | secundumPassionemTristitiae
  | secundumEffectumSubventionis
  deriving DecidableEq, Repr

/-- Twofold aspect of providence: plan of order vs. execution (`ST I, q. 22, a. 3`). -/
inductive RespectusProvidentiae where
  | ratioOrdinisInFinem
  | executioOrdinis
  deriving DecidableEq, Repr

/-- Non-bijective objection indices for `I.q19.a1` (3 objections). -/
inductive Obj_I_q19_a1 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Non-bijective response indices for `I.q19.a1` (3 responses). -/
inductive Res_I_q19_a1 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Explicit many-to-many *disputatio* map for `I.q19.a1`:
`RES_1 -> OBJ_1, OBJ_2, OBJ_3`, `RES_2 -> OBJ_2`, `RES_3 -> OBJ_3` (all `REFUTED_PREMISE`). -/
def disputatio_I_q19_a1 : Res_I_q19_a1 → List (Obj_I_q19_a1 × StatusDialecticus)
  | .res1 => [(.obj1, .refutedPremise), (.obj2, .refutedPremise), (.obj3, .refutedPremise)]
  | .res2 => [(.obj2, .refutedPremise)]
  | .res3 => [(.obj3, .refutedPremise)]

/-- Non-bijective objection indices for `I.q20.a3` (3 objections). -/
inductive Obj_I_q20_a3 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Non-bijective response indices for `I.q20.a3` (3 responses). -/
inductive Res_I_q20_a3 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Explicit many-to-many *disputatio* map for `I.q20.a3`:
`RES_1 -> OBJ_1, OBJ_2, OBJ_3`, `RES_2 -> OBJ_2`, `RES_3 -> OBJ_3` (all `REFUTED_PREMISE`). -/
def disputatio_I_q20_a3 : Res_I_q20_a3 → List (Obj_I_q20_a3 × StatusDialecticus)
  | .res1 => [(.obj1, .refutedPremise), (.obj2, .refutedPremise), (.obj3, .refutedPremise)]
  | .res2 => [(.obj2, .refutedPremise)]
  | .res3 => [(.obj3, .refutedPremise)]

/-! ### Domain Specification Structure (`ST I, qq. 19–22`) -/

/-- Pure specification signature for `De Deo Uno` questions 19–22:
divine will (`voluntas`), love (`amor`), justice (`iustitia`), mercy (`misericordia`),
and providence (`providentia`). -/
structure SpecI_Q19_Q22_DeDeoUno (U : Type) where
  onto                  : OntologiaPrima U
  modalis               : OrdoModalis
  deus                  : U
  deus_actusPurus       : onto.gradus deus = GradusEntis.actusPurusDeus
  bonum                 : U → Prop
  ens                   : U → Prop
  esse                  : U → Esse U
  essentia              : U → Essentia U
  natura                : U → Natura U
  substantia            : U → Prop
  accidens              : U → Prop
  persona               : U → Prop
  ratio                 : U → Ratio
  intellectus           : U → Prop
  voluntas              : U → Prop
  habetVoluntatem       : U → Prop
  inclinatioNaturalis   : U → U → Prop
  vult                  : U → U → Prop
  vultProp              : U → Prop → Prop
  vultQual              : QualifiedPred (U × U) RespectusVoluntatis
  vultMalumQual         : QualifiedPred (U × U) RespectusMali
  voluntasImpleta       : RespectusVoluntatis → Prop → Prop
  voluntasCausa         : U → U → CausalitasModus → Prop
  agitPerVoluntatem     : U → Prop
  agitPerNecessitatemNat : U → Prop
  habetCausamVoluntatis : U → Prop
  vultHocPropterHoc     : U → U → Prop
  propterHocVultHoc     : U → U → Prop
  mutabilisVoluntas     : U → Prop
  vultMutationem        : U → U → Prop
  imponitNecessitatem   : U → Prop → Prop
  causaNecessaria       : U → Prop
  causaContingens       : U → Prop
  contingens            : Prop → Prop
  estMalum              : U → Prop
  estMalumCulpae        : U → Prop
  estMalumPoenae        : U → Prop
  estMalumNaturae       : U → Prop
  liberumArbitrium      : U → U → Prop
  analogiaSigni         : AnalogiaEntis
  signumVoluntatis      : SignumVoluntatis → Prop → Prop
  signumTempus          : SignumVoluntatis → TempusSigni
  signumConveniens      : SignumVoluntatis → Prop
  signumPerAlium        : SignumVoluntatis → Prop
  signumDirecte         : SignumVoluntatis → Prop
  amor                  : U → Prop
  habetAmorem           : U → Prop
  estMotusPrimusVoluntatis : U → Prop
  passio                : U → Prop
  amat                  : U → U → Prop
  amatMagis             : U → U → U → Prop
  melior                : U → U → Prop
  infunditBonitatem     : U → U → Prop
  aequaliterAmat        : QualifiedPred (U × U × U) RespectusAmoris
  iustitia              : U → SpeciesIustitiae → Prop
  iustitiaDistinctio    : DistinctioReEtRatione U
  lexAeterna            : Lex U
  debitumExCreatione    : U → Prop
  debitumExNatura       : U → Prop
  veritasEstIustitia    : U → Prop
  misericordiaQual      : QualifiedPred U RespectusMisericordiae
  sublevatMiseriam      : U → U → Prop
  inOmniOpereIustitia   : U → Prop
  inOmniOpereMisericordia : U → Prop
  inOmniOpereVeritas    : U → Prop
  opusDei               : U → Prop
  ultimusFinis          : U → Prop
  providentia           : U → Prop
  ratioOrdinisInFinem   : U → U → Prop
  subestProvidentiae    : U → Prop
  universale            : U → Prop
  particulare           : U → Prop
  corruptibile          : U → Prop
  incorruptibile        : U → Prop
  providentiaQual       : QualifiedPred (U × U) RespectusProvidentiae
  causaSecunda          : U → U → Prop
  providentiaImponitNec : U → Prop → Prop
  effectusEventus       : U → Prop
  causaProximaEventus   : U → U

/-! ### Question 19: De Voluntate Dei (Articles 1–12) -/

/-!
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Bonum", "Natura", "Essentia", "Esse"]
@english_summary "There is will in God, as there is intellect, since natural inclination toward understood good follows upon every intellectual nature; God primarily wills His own being and goodness. Non-bijective disputatio: RES_1 refutes OBJ_1, OBJ_2, OBJ_3; RES_2 refutes OBJ_2; RES_3 refutes OBJ_3."
-/
def thesis_I_q19_a1 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.intellectus S.deus ∧
  S.habetVoluntatem S.deus ∧
  S.inclinatioNaturalis S.deus S.deus ∧
  S.vult S.deus S.deus ∧
  S.bonum S.deus ∧
  S.onto.esseIdemCumEssentia S.deus ∧
  disputatio_I_q19_a1 .res1 = [(.obj1, .refutedPremise), (.obj2, .refutedPremise), (.obj3, .refutedPremise)] ∧
  disputatio_I_q19_a1 .res2 = [(.obj2, .refutedPremise)] ∧
  disputatio_I_q19_a1 .res3 = [(.obj3, .refutedPremise)] ∧
  (∃ o : Obj_I_q19_a1,
    (o, StatusDialecticus.refutedPremise) ∈ disputatio_I_q19_a1 .res1 ∧
    (o, StatusDialecticus.refutedPremise) ∈ disputatio_I_q19_a1 .res2)

/-!
@provenance st_id="I.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Bonum", "DiffusivumSui", "Ens", "Natura"]
@english_summary "God wills not only Himself, but also other things apart from Himself, insofar as every natural thing tends to diffuse its own good to others as far as possible."
-/
def thesis_I_q19_a2 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.vult S.deus S.deus ∧
  (∃ x : U, x ≠ S.deus ∧ S.ens x ∧ S.bonum x ∧ S.vult S.deus x)

/-!
@provenance st_id="I.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["NecessariumAbsolute", "NecessariumExSuppositione", "Voluntas", "Possibile", "Bonum"]
@english_summary "God wills Himself with absolute necessity, but does not will things apart from Himself with absolute necessity; given that He wills them, they are necessary only by supposition."
-/
def thesis_I_q19_a3 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.modalis.necessariumAbsolute (S.vult S.deus S.deus) ∧
  (∀ x : U, x ≠ S.deus → S.vult S.deus x →
    ¬ S.modalis.necessariumAbsolute (S.vult S.deus x) ∧
    S.modalis.necessariumExSuppositione (S.vult S.deus x))

/-!
@provenance st_id="I.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Causa", "Voluntas", "PerSe", "Natura", "Ens", "Esse"]
@english_summary "The will of God is the cause of things, and He acts by will rather than by necessity of nature."
-/
def thesis_I_q19_a4 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.agitPerVoluntatem S.deus ∧
  ¬ S.agitPerNecessitatemNat S.deus ∧
  (∀ x : U, x ≠ S.deus → S.ens x →
    S.voluntasCausa S.deus x CausalitasModus.perSe)

/-!
@provenance st_id="I.q19.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Causa", "UltimusFinis", "Ratio"]
@english_summary "In no way does the divine will have a cause; although God wills one thing to be for the sake of another (vult hoc esse propter hoc), He does not will this because of that (propter hoc vult hoc)."
-/
def thesis_I_q19_a5 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ¬ S.habetCausamVoluntatis S.deus ∧
  (∀ x y : U, S.vultHocPropterHoc x y → ¬ S.propterHocVultHoc x y)

/-!
@provenance st_id="I.q19.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "VoluntasBeneplaciti", "VoluntasAntecedens", "VoluntasConsequens", "Simpliciter", "SecundumQuid"]
@english_summary "The divine will of good pleasure (consequent will, simpliciter) is always fulfilled, whereas antecedent will (secundum quid) may fail to be fulfilled due to a condition or defect in creatures."
-/
def thesis_I_q19_a6 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ p : Prop, S.vultProp S.deus p →
    S.voluntasImpleta RespectusVoluntatis.voluntasConsequens p ∧
    S.voluntasImpleta RespectusVoluntatis.voluntasBeneplaciti p ∧
    p) ∧
  (∃ p : Prop, ¬ S.voluntasImpleta RespectusVoluntatis.voluntasAntecedens p)

/-!
@provenance st_id="I.q19.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Motus", "Immutabilitas", "Essentia", "Natura"]
@english_summary "The will of God is entirely unchangeable; willing that something change is not the same as changing one's will."
-/
def thesis_I_q19_a7 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ¬ S.mutabilisVoluntas S.deus ∧
  (∀ x y : U, S.vultMutationem S.deus x ∧ x ≠ y → ¬ S.mutabilisVoluntas S.deus)

/-!
@provenance st_id="I.q19.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "NecessariumAbsolute", "NecessariumExSuppositione", "Contingens", "Causa"]
@english_summary "The divine will imposes necessity on some things willed, but not on all, because as most efficacious cause it wills both what happens and the mode (necessary or contingent) by preparing proportionate proximate causes."
-/
def thesis_I_q19_a8 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∃ p : Prop, S.vultProp S.deus p ∧ S.imponitNecessitatem S.deus p) ∧
  (∃ q : Prop, S.vultProp S.deus q ∧ S.contingens q ∧ ¬ S.imponitNecessitatem S.deus q) ∧
  (∀ x : U, S.causaContingens x → ¬ S.causaNecessaria x)

/-!
@provenance st_id="I.q19.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Malum", "MalumCulpae", "MalumPoenae", "MalumNaturae", "PerAccidens", "Ratio"]
@english_summary "God never wills evil of fault (malum culpae), nor any evil per se; He wills evils of nature or penalty only per accidens, insofar as they are annexed to a greater good."
-/
def thesis_I_q19_a9 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ m : U, S.estMalum m → ¬ S.vultQual.simpliciter (S.deus, m)) ∧
  (∀ m : U, S.estMalumCulpae m →
    ¬ S.vultMalumQual.simpliciter (S.deus, m) ∧
    ¬ S.vultMalumQual.secundumQuid RespectusMali.perAccidensSubRationeBoni (S.deus, m)) ∧
  (∀ m : U, (S.estMalumNaturae m ∨ S.estMalumPoenae m) →
    ¬ S.vultMalumQual.simpliciter (S.deus, m) ∧
    (S.vultMalumQual.secundumQuid RespectusMali.perAccidensSubRationeBoni (S.deus, m) →
      ∃ g : U, S.bonum g ∧ S.vult S.deus g))

/-!
@provenance st_id="I.q19.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Voluntas", "NecessariumAbsolute", "Possibile"]
@english_summary "God has free-will with respect to those things that He does not will of absolute necessity, namely creatures apart from Himself."
-/
def thesis_I_q19_a10 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ¬ S.liberumArbitrium S.deus S.deus ∧
  (∃ x : U, x ≠ S.deus ∧ S.liberumArbitrium S.deus x ∧
    ¬ S.modalis.necessariumAbsolute (S.vult S.deus x))

/-!
@provenance st_id="I.q19.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["VoluntasSigni", "VoluntasBeneplaciti", "AnalogiaEntis", "Ratio"]
@english_summary "The will of expression (voluntas signi) is distinguished in God metaphorically/analogically from the proper will of good pleasure (voluntas beneplaciti)."
-/
def thesis_I_q19_a11 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (S.analogiaSigni = AnalogiaEntis.analogiaAttributionis ∨
   S.analogiaSigni = AnalogiaEntis.analogiaProportionalitatis) ∧
  S.analogiaSigni ≠ AnalogiaEntis.univocum ∧
  (∃ x : U, S.vultQual.secundumQuid RespectusVoluntatis.voluntasSigni (S.deus, x) ∧
    ¬ S.vultQual.simpliciter (S.deus, x))

/-!
@provenance st_id="I.q19.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Consilium", "Praeceptio", "Prohibitio", "Operatio", "Permissio", "Conveniens"]
@english_summary "Five expressions (quinque signa) are fittingly assigned to the divine will: precept, prohibition, and counsel regarding the future; operation and permission regarding the present or past. (Note: 4 OBJ, 0 SC, 4 RES.)"
-/
def thesis_I_q19_a12 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ s : SignumVoluntatis, S.signumConveniens s) ∧
  S.signumTempus .praeceptio = .futurum ∧
  S.signumTempus .prohibitio = .futurum ∧
  S.signumTempus .consilium = .futurum ∧
  S.signumTempus .operatio = .praesensVelPraeteritum ∧
  S.signumTempus .permissio = .praesensVelPraeteritum ∧
  S.signumDirecte .operatio ∧
  S.signumPerAlium .praeceptio ∧
  S.signumPerAlium .prohibitio ∧
  S.signumPerAlium .consilium ∧
  S.signumPerAlium .permissio

/-! ### Question 20: De Amore Dei (Articles 1–4) -/

/-!
@provenance st_id="I.q20.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Amor", "Voluntas", "Motus", "Passio", "Bonum"]
@english_summary "Love exists in God as the first movement of the will and of every appetitive power toward the good, entirely without passion."
-/
def thesis_I_q20_a1 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.habetAmorem S.deus ∧
  ¬ S.passio S.deus ∧
  (∃ a : U, S.amor a ∧ S.estMotusPrimusVoluntatis a ∧ ¬ S.passio a)

/-!
@provenance st_id="I.q20.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Amor", "Ens", "Esse", "Bonum", "Voluntas"]
@english_summary "God loves all existing things, because every existing thing insofar as it is, is good, and the love of God infuses and creates goodness in things."
-/
def thesis_I_q20_a2 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ x : U, S.ens x →
    S.bonum x ∧ S.amat S.deus x ∧ S.infunditBonitatem S.deus x

/-!
@provenance st_id="I.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Amor", "Bonum", "Voluntas", "Simpliciter", "SecundumQuid"]
@english_summary "God loves all things equally with respect to the single simple act of His will, but not equally with respect to the good willed to each thing. Non-bijective disputatio: RES_1 refutes OBJ_1, OBJ_2, OBJ_3; RES_2 refutes OBJ_2; RES_3 refutes OBJ_3."
-/
def thesis_I_q20_a3 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x y : U, S.ens x → S.ens y →
    S.aequaliterAmat.secundumQuid RespectusAmoris.exParteActusVoluntatis (S.deus, x, y)) ∧
  (∃ x y : U, S.ens x ∧ S.ens y ∧
    ¬ S.aequaliterAmat.secundumQuid RespectusAmoris.exParteBoniVoliti (S.deus, x, y)) ∧
  disputatio_I_q20_a3 .res1 = [(.obj1, .refutedPremise), (.obj2, .refutedPremise), (.obj3, .refutedPremise)] ∧
  disputatio_I_q20_a3 .res2 = [(.obj2, .refutedPremise)] ∧
  disputatio_I_q20_a3 .res3 = [(.obj3, .refutedPremise)] ∧
  (∃ o : Obj_I_q20_a3,
    (o, StatusDialecticus.refutedPremise) ∈ disputatio_I_q20_a3 .res1 ∧
    (o, StatusDialecticus.refutedPremise) ∈ disputatio_I_q20_a3 .res2)

/-!
@provenance st_id="I.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Amor", "Bonum", "Voluntas", "Causa"]
@english_summary "God always loves more the better things, because His love is the cause of goodness in creatures, so nothing would be better unless God willed greater good to it."
-/
def thesis_I_q20_a4 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ x y : U, S.ens x → S.ens y →
    (S.melior x y ↔ S.amatMagis S.deus x y)

/-! ### Question 21: De Iustitia et Misericordia Dei (Articles 1–4) -/

/-!
@provenance st_id="I.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "IustitiaCommutativa", "IustitiaDistributiva", "Natura", "Virtus", "Ratio"]
@english_summary "Distributive justice exists in God, giving to each thing according to its proper nature and condition, whereas commutative justice (mutual giving and receiving) does not befit God."
-/
def thesis_I_q21_a1 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.iustitia S.deus SpeciesIustitiae.iustitiaDistributiva ∧
  ¬ S.iustitia S.deus SpeciesIustitiae.iustitiaCommutativa ∧
  (∀ x : U, S.ens x → x ≠ S.deus → S.debitumExNatura x)

/-!
@provenance st_id="I.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "Veritas", "Ratio", "Lex", "Intellectus"]
@english_summary "The justice of God is called truth because it establishes in things an order conforming to the ratio of His wisdom, which is the eternal law of His justice."
-/
def thesis_I_q21_a2 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.veritasEstIustitia S.deus ∧
  estLexVera S.lexAeterna ∧
  S.iustitiaDistinctio.idemRe S.deus S.deus

/-!
@provenance st_id="I.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Misericordia", "Passio", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Mercy is especially attributed to God as seen in its effect of removing misery and defect, not as a passion of sorrow."
-/
def thesis_I_q21_a3 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ¬ S.misericordiaQual.secundumQuid RespectusMisericordiae.secundumPassionemTristitiae S.deus ∧
  S.misericordiaQual.secundumQuid RespectusMisericordiae.secundumEffectumSubventionis S.deus ∧
  (∃ x : U, S.ens x ∧ S.sublevatMiseriam S.deus x)

/-!
@provenance st_id="I.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Misericordia", "Iustitia", "Veritas", "Bonum", "Debitum"]
@english_summary "In every work of God both mercy and justice (truth) are found; justice always presupposes mercy since creation bestows being without antecedent debt."
-/
def thesis_I_q21_a4 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ w : U, S.opusDei w →
    S.inOmniOpereMisericordia w ∧
    S.inOmniOpereIustitia w ∧
    S.inOmniOpereVeritas w ∧
    ¬ S.debitumExCreatione w

/-! ### Question 22: De Providentia Dei (Articles 1–4) -/

/-!
@provenance st_id="I.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Providentia", "Ratio", "UltimusFinis", "Bonum", "Intellectus"]
@english_summary "Providence is suitably attributed to God as the ratio of the order of things to their ultimate end pre-existing in the divine mind."
-/
def thesis_I_q22_a1 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.providentia S.deus ∧
  (∀ x : U, S.ens x → ∃ f : U, S.ultimusFinis f ∧ S.ratioOrdinisInFinem x f)

/-!
@provenance st_id="I.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Providentia", "Ens", "Universale", "Particulare", "Contingens", "Causa"]
@english_summary "Everything is subject to divine providence, both universals and particulars, incorruptibles and corruptibles, because divine causality extends to all being."
-/
def thesis_I_q22_a2 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ x : U, S.ens x →
    S.subestProvidentiae x ∧
    ((S.universale x ∨ S.particulare x) → S.subestProvidentiae x) ∧
    ((S.corruptibile x ∨ S.incorruptibile x) → S.subestProvidentiae x)

/-!
@provenance st_id="I.q22.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Providentia", "Ratio", "CausaSecunda", "Motus", "CorpusCaeleste"]
@english_summary "Two things belong to providence: the ratio of order (over which God exercises immediate providence over all things) and the execution of order (administered through intermediary secondary causes). Parameterized over PhysicalCosmology to certify invariance across Aristotelian/Ptolemaic and modern cosmologies."
-/
def thesis_I_q22_a3 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) [PhysicalCosmology] : Prop :=
  (∀ x : U, S.ens x →
    S.providentiaQual.secundumQuid RespectusProvidentiae.ratioOrdinisInFinem (S.deus, x)) ∧
  (∃ x m : U, S.ens x ∧ m ≠ S.deus ∧ S.causaSecunda m x ∧
    ¬ S.providentiaQual.secundumQuid RespectusProvidentiae.executioOrdinis (S.deus, x)) ∧
  ((PhysicalCosmology.motusOrbiumCaelestium ∨ ¬ PhysicalCosmology.motusOrbiumCaelestium) →
    ∀ x : U, S.ens x →
      S.providentiaQual.secundumQuid RespectusProvidentiae.ratioOrdinisInFinem (S.deus, x))

/-!
@provenance st_id="I.q22.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Providentia", "NecessariumAbsolute", "NecessariumExSuppositione", "Contingens", "Causa"]
@english_summary "Divine providence imposes necessity upon some things foreseen, not upon all, preparing necessary causes for necessary effects and contingent causes for contingent effects."
-/
def thesis_I_q22_a4 (U : Type) (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∃ x : U, S.subestProvidentiae x ∧
    S.causaNecessaria (S.causaProximaEventus x) ∧
    S.providentiaImponitNec S.deus (S.effectusEventus x)) ∧
  (∃ y : U, S.subestProvidentiae y ∧
    S.causaContingens (S.causaProximaEventus y) ∧
    S.contingens (S.effectusEventus y) ∧
    ¬ S.providentiaImponitNec S.deus (S.effectusEventus y))

end FormalSumma.BlindA.I_Q19_Q22_DeDeoUno
