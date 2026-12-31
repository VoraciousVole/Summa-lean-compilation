import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q19_Q22_DeDeoUno

/-!
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Amor", "Iustitia", "IustitiaCommutativa", "Misericordia", "Providentia", "NecessariumAbsolute", "NecessariumExSuppositione", "Contingens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "UltimusFinis", "Lex", "Conveniens", "AnalogiaEntis", "ActusPurus"]
@english_summary "Adjudicated specification and proof module for Summa Theologiae Prima Pars, qq. 19-22 (I_Q19_Q22_DeDeoUno, 24 articles): Divine Will, Love, Justice and Mercy, and Providence. Reconciles the two independent blind specifications, isolates IP-0191..IP-0195 explicitly, encodes non-bijective Disputatio maps for I.q19.a1 and I.q20.a3, and keeps I.q22.a3 invariant across PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_Q19_Q22_DeDeoUno

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q19_Q22_DeDeoUno

/-! ## Auxiliary Scholastico-Logical Enumerations -/

/-- Dialectical resolution strategy for a *Disputatio* reply targeting an objection. -/
inductive StatusDialecticus where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Canonical article tags for all 24 articles in `I_Q19_Q22_DeDeoUno`. -/
inductive ArticulusCluster where
  | I_q19_a1 | I_q19_a2 | I_q19_a3 | I_q19_a4 | I_q19_a5 | I_q19_a6
  | I_q19_a7 | I_q19_a8 | I_q19_a9 | I_q19_a10 | I_q19_a11 | I_q19_a12
  | I_q20_a1 | I_q20_a2 | I_q20_a3 | I_q20_a4
  | I_q21_a1 | I_q21_a2 | I_q21_a3 | I_q21_a4
  | I_q22_a1 | I_q22_a2 | I_q22_a3 | I_q22_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article tag to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q19_a1  => ⟨"I.q19.a1"⟩
  | .I_q19_a2  => ⟨"I.q19.a2"⟩
  | .I_q19_a3  => ⟨"I.q19.a3"⟩
  | .I_q19_a4  => ⟨"I.q19.a4"⟩
  | .I_q19_a5  => ⟨"I.q19.a5"⟩
  | .I_q19_a6  => ⟨"I.q19.a6"⟩
  | .I_q19_a7  => ⟨"I.q19.a7"⟩
  | .I_q19_a8  => ⟨"I.q19.a8"⟩
  | .I_q19_a9  => ⟨"I.q19.a9"⟩
  | .I_q19_a10 => ⟨"I.q19.a10"⟩
  | .I_q19_a11 => ⟨"I.q19.a11"⟩
  | .I_q19_a12 => ⟨"I.q19.a12"⟩
  | .I_q20_a1  => ⟨"I.q20.a1"⟩
  | .I_q20_a2  => ⟨"I.q20.a2"⟩
  | .I_q20_a3  => ⟨"I.q20.a3"⟩
  | .I_q20_a4  => ⟨"I.q20.a4"⟩
  | .I_q21_a1  => ⟨"I.q21.a1"⟩
  | .I_q21_a2  => ⟨"I.q21.a2"⟩
  | .I_q21_a3  => ⟨"I.q21.a3"⟩
  | .I_q21_a4  => ⟨"I.q21.a4"⟩
  | .I_q22_a1  => ⟨"I.q22.a1"⟩
  | .I_q22_a2  => ⟨"I.q22.a2"⟩
  | .I_q22_a3  => ⟨"I.q22.a3"⟩
  | .I_q22_a4  => ⟨"I.q22.a4"⟩

/-- Objection indices up to the maximum count in this block (6 in `I.q19.a3`). -/
inductive ObjTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply indices (`Ad primum` .. `Ad sextum`) up to the maximum count in this block. -/
inductive ResTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Respects distinguishing divine will of good pleasure, antecedent, consequent, and sign (`ST I, q. 19, aa. 6, 11`). -/
inductive RespectusVoluntatis where
  | voluntasBeneplaciti
  | voluntasAntecedens
  | voluntasConsequens
  | voluntasSigni
  deriving DecidableEq, Repr

/-- Threefold distinction of evil (`ST I, q. 19, a. 9`). -/
inductive GenusMali where
  | malumCulpae
  | malumPoenae
  | malumNaturae
  deriving DecidableEq, Repr

/-- Five traditional expressions (*quinque signa*) of divine will (`ST I, q. 19, a. 12`). -/
inductive SignumVoluntatis where
  | praeceptio
  | prohibitio
  | consilium
  | operatio
  | permissio
  deriving DecidableEq, Repr

/-- Temporal orientation of the five *signa voluntatis* (`ST I, q. 19, a. 12`). -/
inductive TempusSigni where
  | futurum
  | praesensVelPraeteritum
  deriving DecidableEq, Repr

/-- Twofold consideration of equality in divine love (`ST I, q. 20, a. 3`). -/
inductive RespectusAmoris where
  | exParteActusVoluntatis
  | exParteBoniVoliti
  deriving DecidableEq, Repr

/-- Two species of justice distinguished in `ST I, q. 21, a. 1`. -/
inductive SpeciesIustitiae where
  | iustitiaCommutativa
  | iustitiaDistributiva
  deriving DecidableEq, Repr

/-- Distinction of mercy as sensitive passion vs. operative effect (`ST I, q. 21, a. 3`). -/
inductive RespectusMisericordiae where
  | secundumPassionem
  | secundumEffectum
  deriving DecidableEq, Repr

/-- Twofold aspect of divine providence: plan of order vs. execution (`ST I, q. 22, a. 3`). -/
inductive RespectusProvidentiae where
  | ratioOrdinisInFinem
  | executioOrdinis
  deriving DecidableEq, Repr

/-! ## Non-Bijective Disputatio Maps (`I.q19.a1` and `I.q20.a3`) & Full Block Metadata -/

/-- Pure relational predicate characterizing a bijective response-to-objection mapping. -/
def estBijectiva {ResIdx ObjIdx : Type} (rel : ResIdx → ObjIdx → Prop) : Prop :=
  (∀ o : ObjIdx, ∃ r : ResIdx, rel r o ∧ ∀ r' : ResIdx, rel r' o → r' = r) ∧
  (∀ r : ResIdx, ∃ o : ObjIdx, rel r o ∧ ∀ o' : ObjIdx, rel r o' → o' = o)

/-- Objection indices for non-bijective article `I.q19.a1` (3 objections). -/
inductive Obj_I_q19_a1 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Response indices for non-bijective article `I.q19.a1` (3 responses). -/
inductive Res_I_q19_a1 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Explicit many-to-many *Disputatio* adjacency list for `I.q19.a1`:
`RES_1 -> OBJ_1, OBJ_2, OBJ_3`, `RES_2 -> OBJ_2`, `RES_3 -> OBJ_3` (all `REFUTED_PREMISE`). -/
def disputatioList_I_q19_a1 : Res_I_q19_a1 → List (Obj_I_q19_a1 × StatusDialecticus)
  | .res1 => [(.obj1, .refutedPremise), (.obj2, .refutedPremise), (.obj3, .refutedPremise)]
  | .res2 => [(.obj2, .refutedPremise)]
  | .res3 => [(.obj3, .refutedPremise)]

/-- Relational edge view of `disputatioList_I_q19_a1`. -/
def edge_I_q19_a1 (r : Res_I_q19_a1) (o : Obj_I_q19_a1) : Prop :=
  (o, StatusDialecticus.refutedPremise) ∈ disputatioList_I_q19_a1 r

/-- Non-bijectivity of `I.q19.a1` (`obj2` is refuted by both `res1` and `res2`). -/
theorem nonBijectiva_I_q19_a1 : ¬ estBijectiva edge_I_q19_a1 := by
  intro hBij
  obtain ⟨r, _, hUniq⟩ := hBij.1 .obj2
  have h1 : edge_I_q19_a1 .res1 .obj2 := by
    simp [edge_I_q19_a1, disputatioList_I_q19_a1]
  have h2 : edge_I_q19_a1 .res2 .obj2 := by
    simp [edge_I_q19_a1, disputatioList_I_q19_a1]
  have eq1 : Res_I_q19_a1.res1 = r := hUniq .res1 h1
  have eq2 : Res_I_q19_a1.res2 = r := hUniq .res2 h2
  have contra : Res_I_q19_a1.res1 = Res_I_q19_a1.res2 := eq1.trans eq2.symm
  cases contra

/-- Objection indices for non-bijective article `I.q20.a3` (3 objections). -/
inductive Obj_I_q20_a3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Response indices for non-bijective article `I.q20.a3` (3 responses). -/
inductive Res_I_q20_a3 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Explicit many-to-many *Disputatio* adjacency list for `I.q20.a3`:
`RES_1 -> OBJ_1, OBJ_2, OBJ_3`, `RES_2 -> OBJ_2`, `RES_3 -> OBJ_3` (all `REFUTED_PREMISE`). -/
def disputatioList_I_q20_a3 : Res_I_q20_a3 → List (Obj_I_q20_a3 × StatusDialecticus)
  | .res1 => [(.obj1, .refutedPremise), (.obj2, .refutedPremise), (.obj3, .refutedPremise)]
  | .res2 => [(.obj2, .refutedPremise)]
  | .res3 => [(.obj3, .refutedPremise)]

/-- Relational edge view of `disputatioList_I_q20_a3`. -/
def edge_I_q20_a3 (r : Res_I_q20_a3) (o : Obj_I_q20_a3) : Prop :=
  (o, StatusDialecticus.refutedPremise) ∈ disputatioList_I_q20_a3 r

/-- Non-bijectivity of `I.q20.a3` (`obj2` is refuted by both `res1` and `res2`). -/
theorem nonBijectiva_I_q20_a3 : ¬ estBijectiva edge_I_q20_a3 := by
  intro hBij
  obtain ⟨r, _, hUniq⟩ := hBij.1 .obj2
  have h1 : edge_I_q20_a3 .res1 .obj2 := by
    simp [edge_I_q20_a3, disputatioList_I_q20_a3]
  have h2 : edge_I_q20_a3 .res2 .obj2 := by
    simp [edge_I_q20_a3, disputatioList_I_q20_a3]
  have eq1 : Res_I_q20_a3.res1 = r := hUniq .res1 h1
  have eq2 : Res_I_q20_a3.res2 = r := hUniq .res2 h2
  have contra : Res_I_q20_a3.res1 = Res_I_q20_a3.res2 := eq1.trans eq2.symm
  cases contra

/-- Structural *Disputatio* summary record matching `I_Q19_Q22_DeDeoUno.md`. -/
structure DisputatioMeta where
  article       : ArticulusCluster
  objCount      : Nat
  scCount       : Nat
  resCount      : Nat
  bijective     : Bool
  replyMappings : List (ResTag × ObjTag × StatusDialecticus)
  deriving DecidableEq, Repr

/-- Exact *Disputatio* mapping table for all 24 articles of `I_Q19_Q22_DeDeoUno`. -/
def disputatioOf : ArticulusCluster → DisputatioMeta
  | .I_q19_a1 => ⟨.I_q19_a1, 3, 1, 3, false,
      [(.res1, .obj1, .refutedPremise), (.res1, .obj2, .refutedPremise), (.res1, .obj3, .refutedPremise),
       (.res2, .obj2, .refutedPremise), (.res3, .obj3, .refutedPremise)]⟩
  | .I_q19_a2 => ⟨.I_q19_a2, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q19_a3 => ⟨.I_q19_a3, 6, 1, 6, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .refutedPremise), (.res6, .obj6, .distinguishedSecundumQuid)]⟩
  | .I_q19_a4 => ⟨.I_q19_a4, 4, 1, 4, true,
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q19_a5 => ⟨.I_q19_a5, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q19_a6 => ⟨.I_q19_a6, 3, 1, 3, true,
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q19_a7 => ⟨.I_q19_a7, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q19_a8 => ⟨.I_q19_a8, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q19_a9 => ⟨.I_q19_a9, 3, 1, 3, true,
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q19_a10 => ⟨.I_q19_a10, 2, 1, 2, true,
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q19_a11 => ⟨.I_q19_a11, 2, 1, 2, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q19_a12 => ⟨.I_q19_a12, 4, 0, 4, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q20_a1 => ⟨.I_q20_a1, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q20_a2 => ⟨.I_q20_a2, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q20_a3 => ⟨.I_q20_a3, 3, 1, 3, false,
      [(.res1, .obj1, .refutedPremise), (.res1, .obj2, .refutedPremise), (.res1, .obj3, .refutedPremise),
       (.res2, .obj2, .refutedPremise), (.res3, .obj3, .refutedPremise)]⟩
  | .I_q20_a4 => ⟨.I_q20_a4, 5, 1, 5, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid), (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .refutedPremise)]⟩
  | .I_q21_a1 => ⟨.I_q21_a1, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q21_a2 => ⟨.I_q21_a2, 2, 1, 2, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q21_a3 => ⟨.I_q21_a3, 2, 1, 2, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q21_a4 => ⟨.I_q21_a4, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q22_a1 => ⟨.I_q22_a1, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q22_a2 => ⟨.I_q22_a2, 5, 1, 5, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .refutedPremise)]⟩
  | .I_q22_a3 => ⟨.I_q22_a3, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q22_a4 => ⟨.I_q22_a4, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩

/-! ## Open Canonical State Record (`I_Q19_Q22_DeDeoUnoState`) -/

/--
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Amor", "Iustitia", "Misericordia", "Providentia", "Esse", "Essentia", "Natura", "ActusPurus"]
@english_summary "Open canonical state record for ST I, qq. 19-22 (24 articles). All substantive Thomistic theses are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q19_Q22_DeDeoUnoState where
  -- Explicit isolated bridge assumptions (IP-0191..IP-0195)
  ip                          : ImplicitPremisesI_Q19_Q22_DeDeoUno
  -- Kernel backbones
  U                           : Type
  onto                        : OntologiaPrima U
  modalis                     : OrdoModalis
  deus                        : U
  -- Concept-locked terms
  ens                         : U → Prop
  bonum                       : U → Prop
  esse                        : U → Esse U
  essentia                    : U → Essentia U
  natura                      : U → Natura U
  ratio                       : U → Ratio
  -- Many-to-many Disputatio interface
  replyResolvesObjection      : ArticulusCluster → ResTag → ObjTag → StatusDialecticus → Prop
  hasSedContra                : ArticulusCluster → Prop
  -- Question 19: De Voluntate Dei (aa. 1-12)
  intellectus                 : U → Prop
  habetVoluntatem             : U → Prop
  voluntasIdemCumEssentia     : U → Prop
  inclinatioNaturalis         : U → U → Prop
  vult                        : U → U → Prop
  necessariumAbsVolendi       : U → U → Prop
  necessariumExSuppVolendi    : U → U → Prop
  agitPerVoluntatem           : U → Prop
  agitPerNecessitatemNat      : U → Prop
  voluntasCausa               : U → U → CausalitasModus → Prop
  habetCausamVoluntatis       : U → Prop
  vultHocPropterHoc           : U → U → Prop
  propterHocVultHoc           : U → U → Prop
  vultQual                    : QualifiedPred (U × U) RespectusVoluntatis
  voluntasImpleta             : RespectusVoluntatis → U → Prop
  mutabilisVoluntas           : U → Prop
  vultMutationem              : U → U → Prop
  causaNecessaria             : U → Prop
  causaContingens             : U → Prop
  estContingens               : U → Prop
  imponitNecessitatem         : U → U → Prop
  estMalum                    : U → Prop
  estMalumModus               : GenusMali → U → Prop
  vultMalumQual               : QualifiedPred (U × U) GenusMali
  voluntasMaliModus           : U → CausalitasModus
  liberumArbitrium            : U → U → Prop
  analogiaSigni               : AnalogiaEntis
  signumConveniens            : SignumVoluntatis → Prop
  signumTempus                : SignumVoluntatis → TempusSigni
  signumDirecte               : SignumVoluntatis → Prop
  signumPerAlium              : SignumVoluntatis → Prop
  -- Question 20: De Amore Dei (aa. 1-4)
  habetAmorem                 : U → Prop
  amorEstPrimusMotus          : U → Prop
  passio                      : U → Prop
  amat                        : U → U → Prop
  infunditBonitatem           : U → U → Prop
  aequaliterAmat              : QualifiedPred (U × U × U) RespectusAmoris
  melior                      : U → U → Prop
  amatMagis                   : U → U → U → Prop
  -- Question 21: De Iustitia et Misericordia Dei (aa. 1-4)
  iustitia                    : U → SpeciesIustitiae → Prop
  debitumExNatura             : U → Prop
  veritasEstIustitia          : U → Prop
  lexAeterna                  : Lex U
  iustitiaDistinctio          : DistinctioReEtRatione U
  adaequatioIntellectusEtRei  : U → U → Prop
  misericordiaQual            : QualifiedPred U RespectusMisericordiae
  sublevatMiseriam            : U → U → Prop
  opusDei                     : U → Prop
  inOmniOpereMisericordia     : U → Prop
  inOmniOpereIustitia         : U → Prop
  inOmniOpereVeritas          : U → Prop
  misericordiaRadixIustitiae  : U → Prop
  debitumExCreatione          : U → Prop
  -- Question 22: De Providentia Dei (aa. 1-4)
  providentia                 : U → Prop
  ultimusFinis                : U → Prop
  ratioOrdinisInFinem         : U → U → Prop
  subestProvidentiae          : U → Prop
  universale                  : U → Prop
  particulare                 : U → Prop
  corruptibile                : U → Prop
  incorruptibile              : U → Prop
  providentiaQual             : QualifiedPred (U × U) RespectusProvidentiae
  causaSecunda                : U → U → Prop
  causaProximaEventus         : U → U
  providentiaImponitNec       : U → U → Prop

/-! ## Restrictive Components of `RespondeoBody` -/

/-- All five explicit Scholastic bridge premises (`IP-0191`..`IP-0195`) are active. -/
def ImplicitPremisesActive (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  M.ip.IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum ∧
  M.ip.IP_0192_efficacia_primae_causae_super_modum_contingentiae ∧
  M.ip.IP_0193_ens_bonum_convertuntur_et_amor_infundens ∧
  M.ip.IP_0194_iustitia_distributiva_sine_debito_antecedente ∧
  M.ip.IP_0195_ratio_ordinis_in_intellectu_universali

/-- Exact *Disputatio* soundness across all 24 articles, explicitly certifying non-bijectivity of `I.q19.a1` and `I.q20.a3` and `0 SC` for `I.q19.a12`. -/
def DisputatioWellFormed (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  (∀ a r o s, M.replyResolvesObjection a r o s → (r, o, s) ∈ (disputatioOf a).replyMappings) ∧
  -- I.q19.a1 [NON-BIJ]
  (M.replyResolvesObjection .I_q19_a1 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q19_a1 .res1 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q19_a1 .res1 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q19_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q19_a1 .res3 .obj3 .refutedPremise) ∧
  -- I.q19.a12 [0 SC]
  ¬ M.hasSedContra .I_q19_a12 ∧
  -- I.q20.a3 [NON-BIJ]
  (M.replyResolvesObjection .I_q20_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q20_a3 .res1 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q20_a3 .res1 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q20_a3 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q20_a3 .res3 .obj3 .refutedPremise) ∧
  -- Non-vacuous bijective anchor mappings across the remaining 22 articles
  (∀ a r o s, (r, o, s) ∈ (disputatioOf a).replyMappings → M.replyResolvesObjection a r o s)

/-- Core Thomistic theses of Question 19: *De Voluntate Dei* (`I.q19.a1`–`I.q19.a12`). -/
def CoreQ19_Voluntas (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  -- a.1
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.intellectus M.deus ∧
  M.habetVoluntatem M.deus ∧
  M.voluntasIdemCumEssentia M.deus ∧
  M.inclinatioNaturalis M.deus M.deus ∧
  M.vult M.deus M.deus ∧
  M.bonum M.deus ∧
  -- a.2
  (∃ x : M.U, x ≠ M.deus ∧ M.ens x ∧ M.bonum x ∧ M.vult M.deus x) ∧
  -- a.3
  (M.necessariumAbsVolendi M.deus M.deus ∧
   M.modalis.necessariumExSuppositione (M.vult M.deus M.deus) ∧
   (∀ x : M.U, x ≠ M.deus → M.ens x →
     ¬ M.necessariumAbsVolendi M.deus x ∧
     ¬ M.modalis.necessariumAbsolute (M.vult M.deus x) ∧
     (M.vult M.deus x →
       M.necessariumExSuppVolendi M.deus x ∧
       M.modalis.necessariumExSuppositione (M.vult M.deus x)))) ∧
  -- a.4
  (M.agitPerVoluntatem M.deus ∧
   ¬ M.agitPerNecessitatemNat M.deus ∧
   (∀ x : M.U, x ≠ M.deus → M.ens x → M.voluntasCausa M.deus x CausalitasModus.perSe)) ∧
  -- a.5
  (¬ M.habetCausamVoluntatis M.deus ∧
   (∀ x y : M.U, M.vultHocPropterHoc x y → ¬ M.propterHocVultHoc x y)) ∧
  -- a.6
  ((∀ x : M.U, M.vultQual.secundumQuid .voluntasConsequens (M.deus, x) →
     M.voluntasImpleta .voluntasConsequens x ∧
     M.voluntasImpleta .voluntasBeneplaciti x) ∧
   (∃ x : M.U, M.ens x ∧
     M.vultQual.secundumQuid .voluntasAntecedens (M.deus, x) ∧
     ¬ M.voluntasImpleta .voluntasAntecedens x)) ∧
  -- a.7
  (¬ M.mutabilisVoluntas M.deus ∧
   (∀ x y : M.U, M.vultMutationem M.deus x ∧ x ≠ y → ¬ M.mutabilisVoluntas M.deus)) ∧
  -- a.8
  ((∃ x : M.U, M.ens x ∧ M.vult M.deus x ∧ M.causaNecessaria x ∧ M.imponitNecessitatem M.deus x) ∧
   (∃ y : M.U, M.ens y ∧ M.vult M.deus y ∧ M.causaContingens y ∧ M.estContingens y ∧
     ¬ M.imponitNecessitatem M.deus y) ∧
   (∀ z : M.U, M.causaContingens z → ¬ M.causaNecessaria z)) ∧
  -- a.9
  ((∀ m : M.U, M.estMalum m → ¬ M.vultQual.simpliciter (M.deus, m)) ∧
   (∀ m : M.U, M.estMalumModus .malumCulpae m →
     ¬ M.vultMalumQual.simpliciter (M.deus, m) ∧
     ¬ M.vultMalumQual.secundumQuid .malumCulpae (M.deus, m)) ∧
   (∀ m : M.U, (M.estMalumModus .malumNaturae m ∨ M.estMalumModus .malumPoenae m) →
     ¬ M.vultMalumQual.simpliciter (M.deus, m) ∧
     M.voluntasMaliModus m = CausalitasModus.perAccidens ∧
     ((M.vultMalumQual.secundumQuid .malumNaturae (M.deus, m) ∨
       M.vultMalumQual.secundumQuid .malumPoenae (M.deus, m)) →
       ∃ g : M.U, M.bonum g ∧ M.vult M.deus g))) ∧
  -- a.10
  (¬ M.liberumArbitrium M.deus M.deus ∧
   (∃ x : M.U, x ≠ M.deus ∧ M.ens x ∧ M.liberumArbitrium M.deus x ∧
     ¬ M.necessariumAbsVolendi M.deus x)) ∧
  -- a.11
  ((M.analogiaSigni = AnalogiaEntis.analogiaAttributionis ∨
    M.analogiaSigni = AnalogiaEntis.analogiaProportionalitatis) ∧
   M.analogiaSigni ≠ AnalogiaEntis.univocum ∧
   (∃ x : M.U,
     M.vultQual.secundumQuid .voluntasSigni (M.deus, x) ∧
     ¬ M.vultQual.simpliciter (M.deus, x))) ∧
  -- a.12
  ((∀ s : SignumVoluntatis, M.signumConveniens s ∧ M.modalis.conveniens (M.signumConveniens s)) ∧
   M.signumTempus .praeceptio = .futurum ∧
   M.signumTempus .prohibitio = .futurum ∧
   M.signumTempus .consilium = .futurum ∧
   M.signumTempus .operatio = .praesensVelPraeteritum ∧
   M.signumTempus .permissio = .praesensVelPraeteritum ∧
   M.signumDirecte .operatio ∧
   M.signumPerAlium .praeceptio ∧
   M.signumPerAlium .prohibitio ∧
   M.signumPerAlium .consilium ∧
   M.signumPerAlium .permissio)

/-- Core Thomistic theses of Question 20: *De Amore Dei* (`I.q20.a1`–`I.q20.a4`). -/
def CoreQ20_Amor (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  -- a.1
  M.habetAmorem M.deus ∧
  M.amorEstPrimusMotus M.deus ∧
  ¬ M.passio M.deus ∧
  -- a.2
  (∀ x : M.U, M.ens x → M.bonum x ∧ M.amat M.deus x ∧ M.infunditBonitatem M.deus x) ∧
  -- a.3
  ((∀ x y : M.U, M.ens x → M.ens y →
     M.aequaliterAmat.secundumQuid .exParteActusVoluntatis (M.deus, x, y)) ∧
   (∃ x y : M.U, M.ens x ∧ M.ens y ∧
     ¬ M.aequaliterAmat.secundumQuid .exParteBoniVoliti (M.deus, x, y))) ∧
  -- a.4
  (∀ x y : M.U, M.ens x → M.ens y → (M.melior x y ↔ M.amatMagis M.deus x y))

/-- Core Thomistic theses of Question 21: *De Iustitia et Misericordia Dei* (`I.q21.a1`–`I.q21.a4`). -/
def CoreQ21_IustitiaEtMisericordia (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  -- a.1
  (M.iustitia M.deus .iustitiaDistributiva ∧
   ¬ M.iustitia M.deus .iustitiaCommutativa ∧
   (∀ x : M.U, M.ens x → x ≠ M.deus → M.debitumExNatura x)) ∧
  -- a.2
  (M.veritasEstIustitia M.deus ∧
   estLexVera M.lexAeterna ∧
   M.iustitiaDistinctio.idemRe M.deus M.deus ∧
   (∀ x : M.U, M.ens x → M.adaequatioIntellectusEtRei M.deus x)) ∧
  -- a.3
  (¬ M.misericordiaQual.secundumQuid .secundumPassionem M.deus ∧
   M.misericordiaQual.secundumQuid .secundumEffectum M.deus ∧
   (∃ x : M.U, M.ens x ∧ M.sublevatMiseriam M.deus x)) ∧
  -- a.4
  (∀ w : M.U, M.opusDei w →
    M.inOmniOpereMisericordia w ∧
    M.inOmniOpereIustitia w ∧
    M.inOmniOpereVeritas w ∧
    M.misericordiaRadixIustitiae w ∧
    ¬ M.debitumExCreatione w)

/-- Core Thomistic theses of Question 22: *De Providentia Dei* (`I.q22.a1`–`I.q22.a4`). -/
def CoreQ22_Providentia (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  -- a.1
  (M.providentia M.deus ∧
   (∀ x : M.U, M.ens x → ∃ f : M.U, M.ultimusFinis f ∧ M.ratioOrdinisInFinem x f)) ∧
  -- a.2
  (∀ x : M.U, M.ens x →
    M.subestProvidentiae x ∧
    ((M.universale x ∨ M.particulare x) → M.subestProvidentiae x) ∧
    ((M.corruptibile x ∨ M.incorruptibile x) → M.subestProvidentiae x)) ∧
  -- a.3 (physics-invariant core: ratio ordinis immediate, executio via secondary causes)
  ((∀ x : M.U, M.ens x →
     M.providentiaQual.secundumQuid .ratioOrdinisInFinem (M.deus, x)) ∧
   (∃ x c : M.U, M.ens x ∧ c ≠ M.deus ∧ M.causaSecunda c x ∧
     ¬ M.providentiaQual.simpliciter (M.deus, x) ∧
     ¬ M.providentiaQual.secundumQuid .executioOrdinis (M.deus, x))) ∧
  -- a.4
  ((∃ x : M.U, M.subestProvidentiae x ∧
     M.causaNecessaria (M.causaProximaEventus x) ∧
     M.providentiaImponitNec M.deus x) ∧
   (∃ y : M.U, M.subestProvidentiae y ∧
     M.causaContingens (M.causaProximaEventus y) ∧
     M.estContingens y ∧
     ¬ M.providentiaImponitNec M.deus y))

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0191`..`IP-0195`,
non-bijective *Disputatio* soundness, and all core doctrinal theses of `ST I, qq. 19-22`. -/
def RespondeoBody (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ19_Voluntas M ∧
  CoreQ20_Amor M ∧
  CoreQ21_IustitiaEtMisericordia M ∧
  CoreQ22_Providentia M

/-! ## Adjudicated Article Theorems (`I.q19.a1` .. `I.q22.a4`, 24 Articles) -/

/--
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Bonum", "Essentia", "Esse", "ActusPurus"]
@english_summary "There is will in God, as there is intellect, since natural inclination toward understood good follows upon every intellectual nature (IP-0191); as ActusPurus, God's essence equals His esse without passive potency or matter. Encodes the non-bijective Disputatio (RES_1 -> OBJ_1, OBJ_2, OBJ_3; RES_2 -> OBJ_2; RES_3 -> OBJ_3)."
-/
theorem thm_I_q19_a1 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.intellectus M.deus ∧
    M.habetVoluntatem M.deus ∧
    M.voluntasIdemCumEssentia M.deus ∧
    M.inclinatioNaturalis M.deus M.deus ∧
    M.vult M.deus M.deus ∧
    M.bonum M.deus ∧
    M.onto.esseIdemCumEssentia M.deus ∧
    ¬ M.onto.habetPotentiamPass M.deus ∧
    ¬ M.onto.materiaPrima M.deus ∧
    ¬ estBijectiva edge_I_q19_a1 ∧
    M.replyResolvesObjection .I_q19_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q19_a1 .res1 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q19_a1 .res1 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q19_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q19_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨hGradus, hInt, hHabVol, hIdem, hIncl, hVult, hBon, _⟩ := hQ19
  obtain ⟨hEsse, hNoPot, hNoMat⟩ := M.ip.bridge_IP_0191_actusPurus hIP.1 M.onto M.deus hGradus
  obtain ⟨_, hDisp19a1, _, _, _⟩ := hDisp
  exact ⟨hInt, hHabVol, hIdem, hIncl, hVult, hBon, hEsse, hNoPot, hNoMat,
    nonBijectiva_I_q19_a1,
    hDisp19a1.1, hDisp19a1.2.1, hDisp19a1.2.2.1, hDisp19a1.2.2.2.1, hDisp19a1.2.2.2.2⟩

/--
@provenance st_id="I.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Bonum", "Ens", "Natura"]
@english_summary "God wills not only Himself as principal object, but also other things apart from Himself, insofar as every actual good tends to diffuse its likeness to others (IP-0191)."
-/
theorem thm_I_q19_a2 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.vult M.deus M.deus ∧
    (∃ x : M.U, x ≠ M.deus ∧ M.ens x ∧ M.bonum x ∧ M.vult M.deus x) ∧
    M.replyResolvesObjection .I_q19_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q19_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, hVultSelf, _, hOther, _⟩ := hQ19
  have h1 := hDisp.2.2.2.2 .I_q19_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have h4 := hDisp.2.2.2.2 .I_q19_a2 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  exact ⟨hVultSelf, hOther, h1, h4⟩

/--
@provenance st_id="I.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["NecessariumAbsolute", "NecessariumExSuppositione", "Possibile", "Voluntas"]
@english_summary "God wills His own goodness with absolute necessity, but wills created things only with necessity on supposition (never absolute necessity); via IP-0192, suppositional necessity entails possibility without modal collapse."
-/
theorem thm_I_q19_a3 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.necessariumAbsVolendi M.deus M.deus ∧
    M.modalis.necessariumExSuppositione (M.vult M.deus M.deus) ∧
    (∀ x : M.U, x ≠ M.deus → M.ens x →
      ¬ M.necessariumAbsVolendi M.deus x ∧
      ¬ M.modalis.necessariumAbsolute (M.vult M.deus x) ∧
      (M.vult M.deus x →
        M.necessariumExSuppVolendi M.deus x ∧
        M.modalis.necessariumExSuppositione (M.vult M.deus x) ∧
        M.modalis.possibile (M.vult M.deus x))) ∧
    M.replyResolvesObjection .I_q19_a3 .res6 .obj6 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, hMod, _⟩ := hQ19
  obtain ⟨hAbsSelf, hSuppSelf, hCreatures⟩ := hMod
  have hCr : ∀ x : M.U, x ≠ M.deus → M.ens x →
      ¬ M.necessariumAbsVolendi M.deus x ∧
      ¬ M.modalis.necessariumAbsolute (M.vult M.deus x) ∧
      (M.vult M.deus x →
        M.necessariumExSuppVolendi M.deus x ∧
        M.modalis.necessariumExSuppositione (M.vult M.deus x) ∧
        M.modalis.possibile (M.vult M.deus x)) := by
    intro x hNe hEns
    obtain ⟨hNotAbs, hNotAbsMod, hImp⟩ := hCreatures x hNe hEns
    refine ⟨hNotAbs, hNotAbsMod, fun hV => ?_⟩
    obtain ⟨hSupp, hSuppM⟩ := hImp hV
    exact ⟨hSupp, hSuppM, M.ip.bridge_IP_0192_modalis hIP.2.1 M.modalis (M.vult M.deus x) hSuppM⟩
  have h6 := hDisp.2.2.2.2 .I_q19_a3 .res6 .obj6 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hAbsSelf, hSuppSelf, hCr, h6⟩

/--
@provenance st_id="I.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Causa", "PerSe", "Natura", "Ens"]
@english_summary "The will of God is the per se cause of things, and He acts by will rather than by necessity of nature."
-/
theorem thm_I_q19_a4 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.agitPerVoluntatem M.deus ∧
    ¬ M.agitPerNecessitatemNat M.deus ∧
    (∀ x : M.U, x ≠ M.deus → M.ens x → M.voluntasCausa M.deus x CausalitasModus.perSe) ∧
    M.replyResolvesObjection .I_q19_a4 .res1 .obj1 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, hCausa, _⟩ := hQ19
  have h1 := hDisp.2.2.2.2 .I_q19_a4 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hCausa.1, hCausa.2.1, hCausa.2.2, h1⟩

/--
@provenance st_id="I.q19.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Causa", "UltimusFinis", "Ratio"]
@english_summary "In no wise does the divine will have a cause; although God wills one thing to be for the sake of another, He does not will this because of that."
-/
theorem thm_I_q19_a5 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.habetCausamVoluntatis M.deus ∧
    (∀ x y : M.U, M.vultHocPropterHoc x y → ¬ M.propterHocVultHoc x y) ∧
    M.replyResolvesObjection .I_q19_a5 .res1 .obj1 .refutedPremise := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hNoCause, _⟩ := hQ19
  have h1 := hDisp.2.2.2.2 .I_q19_a5 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hNoCause.1, hNoCause.2, h1⟩

/--
@provenance st_id="I.q19.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Simpliciter", "SecundumQuid", "Causa"]
@english_summary "The consequent divine will of good pleasure is always fulfilled, whereas antecedent will (considered secundum quid) may remain unfulfilled due to creaturely defect."
-/
theorem thm_I_q19_a6 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.vultQual.secundumQuid .voluntasConsequens (M.deus, x) →
      M.voluntasImpleta .voluntasConsequens x ∧
      M.voluntasImpleta .voluntasBeneplaciti x) ∧
    (∃ x : M.U, M.ens x ∧
      M.vultQual.secundumQuid .voluntasAntecedens (M.deus, x) ∧
      ¬ M.voluntasImpleta .voluntasAntecedens x) ∧
    M.replyResolvesObjection .I_q19_a6 .res1 .obj1 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hImpleta, _⟩ := hQ19
  have h1 := hDisp.2.2.2.2 .I_q19_a6 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hImpleta.1, hImpleta.2, h1⟩

/--
@provenance st_id="I.q19.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Motus", "Essentia", "Natura"]
@english_summary "The will of God is entirely unchangeable; willing a change in created things is distinct from changing the divine will itself."
-/
theorem thm_I_q19_a7 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.mutabilisVoluntas M.deus ∧
    (∀ x y : M.U, M.vultMutationem M.deus x ∧ x ≠ y → ¬ M.mutabilisVoluntas M.deus) ∧
    M.replyResolvesObjection .I_q19_a7 .res1 .obj1 .refutedPremise := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, hImmut, _⟩ := hQ19
  have h1 := hDisp.2.2.2.2 .I_q19_a7 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hImmut.1, hImmut.2, h1⟩

/--
@provenance st_id="I.q19.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "NecessariumAbsolute", "Contingens", "Possibile", "Causa"]
@english_summary "The divine will imposes necessity on some things willed but not on all, producing both the effect and its necessary or contingent mode through proportionate proximate causes (IP-0192)."
-/
theorem thm_I_q19_a8 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∃ x : M.U, M.ens x ∧ M.vult M.deus x ∧ M.causaNecessaria x ∧ M.imponitNecessitatem M.deus x) ∧
    (∃ y : M.U, M.ens y ∧ M.vult M.deus y ∧ M.causaContingens y ∧ M.estContingens y ∧
      ¬ M.imponitNecessitatem M.deus y ∧ ¬ M.causaNecessaria y) ∧
    M.replyResolvesObjection .I_q19_a8 .res1 .obj1 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hMode, _⟩ := hQ19
  obtain ⟨hNecEx, ⟨y, hEnsY, hVultY, hContC, hEstCont, hNotNec⟩, hDisj⟩ := hMode
  have _ : M.ip.IP_0192_efficacia_primae_causae_super_modum_contingentiae := hIP.2.1
  have h1 := hDisp.2.2.2.2 .I_q19_a8 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hNecEx, ⟨y, hEnsY, hVultY, hContC, hEstCont, hNotNec, hDisj y hContC⟩, h1⟩

/--
@provenance st_id="I.q19.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "PerAccidens", "PerSe", "Accidens", "Bonum", "Ratio"]
@english_summary "God never wills evil of fault (malum culpae) nor any evil simpliciter or per se; He wills evils of nature or penalty strictly per accidens (never per se, via IP-0193) as annexed to a willed good."
-/
theorem thm_I_q19_a9 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ m : M.U, M.estMalum m → ¬ M.vultQual.simpliciter (M.deus, m)) ∧
    (∀ m : M.U, M.estMalumModus .malumCulpae m →
      ¬ M.vultMalumQual.simpliciter (M.deus, m) ∧
      ¬ M.vultMalumQual.secundumQuid .malumCulpae (M.deus, m)) ∧
    (∀ m : M.U, (M.estMalumModus .malumNaturae m ∨ M.estMalumModus .malumPoenae m) →
      ¬ M.vultMalumQual.simpliciter (M.deus, m) ∧
      M.voluntasMaliModus m ≠ CausalitasModus.perSe ∧
      ((M.vultMalumQual.secundumQuid .malumNaturae (M.deus, m) ∨
        M.vultMalumQual.secundumQuid .malumPoenae (M.deus, m)) →
        ∃ g : M.U, M.bonum g ∧ M.vult M.deus g)) ∧
    M.replyResolvesObjection .I_q19_a9 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q19_a9 .res2 .obj2 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hMal, _⟩ := hQ19
  obtain ⟨hNoMal, hNoCulpa, hNatPoena⟩ := hMal
  have hNP : ∀ m : M.U, (M.estMalumModus .malumNaturae m ∨ M.estMalumModus .malumPoenae m) →
      ¬ M.vultMalumQual.simpliciter (M.deus, m) ∧
      M.voluntasMaliModus m ≠ CausalitasModus.perSe ∧
      ((M.vultMalumQual.secundumQuid .malumNaturae (M.deus, m) ∨
        M.vultMalumQual.secundumQuid .malumPoenae (M.deus, m)) →
        ∃ g : M.U, M.bonum g ∧ M.vult M.deus g) := by
    intro m hm
    obtain ⟨hNS, hPerAcc, hGood⟩ := hNatPoena m hm
    have hNotPerSe := (M.ip.bridge_IP_0193_malum_perAccidens hIP.2.2.1
      (M.voluntasMaliModus m) True hPerAcc trivial).1
    exact ⟨hNS, hNotPerSe, hGood⟩
  have h1 := hDisp.2.2.2.2 .I_q19_a9 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have h2 := hDisp.2.2.2.2 .I_q19_a9 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hNoMal, hNoCulpa, hNP, h1, h2⟩

/--
@provenance st_id="I.q19.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "NecessariumAbsolute", "Contingens", "Possibile"]
@english_summary "God has free-will (liberum arbitrium) with respect to created things, which He does not will with absolute necessity, though not with respect to His own goodness."
-/
theorem thm_I_q19_a10 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.liberumArbitrium M.deus M.deus ∧
    (∃ x : M.U, x ≠ M.deus ∧ M.ens x ∧ M.liberumArbitrium M.deus x ∧
      ¬ M.necessariumAbsVolendi M.deus x) ∧
    M.replyResolvesObjection .I_q19_a10 .res1 .obj1 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hLib, _⟩ := hQ19
  have h1 := hDisp.2.2.2.2 .I_q19_a10 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hLib.1, hLib.2, h1⟩

/--
@provenance st_id="I.q19.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "AnalogiaEntis", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "The will of expression (voluntas signi) is distinguished non-univocally (by analogy/metaphor) from God's proper will of good pleasure (voluntas beneplaciti)."
-/
theorem thm_I_q19_a11 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.analogiaSigni ≠ AnalogiaEntis.univocum ∧
    (∃ x : M.U,
      ¬ M.vultQual.simpliciter (M.deus, x) ∧
      M.vultQual.secundumQuid .voluntasSigni (M.deus, x)) ∧
    M.replyResolvesObjection .I_q19_a11 .res1 .obj1 .refutedPremise := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSigni, _⟩ := hQ19
  obtain ⟨_, hNotUniv, ⟨x, hSec, hNotSimp⟩⟩ := hSigni
  have hDist := distinguo_simpliciter_secundumQuid M.vultQual (M.deus, x) .voluntasSigni hNotSimp hSec
  have h1 := hDisp.2.2.2.2 .I_q19_a11 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hNotUniv, ⟨x, hDist.1, hDist.2⟩, h1⟩

/--
@provenance st_id="I.q19.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Consilium", "Conveniens", "Voluntas", "Lex"]
@english_summary "Five expressions (precept, prohibition, counsel, operation, permission) are fittingly (convenienter) assigned to the divine will, with 0 Sed Contra in this article; the first three look to the future, the last two to the present or past."
-/
theorem thm_I_q19_a12 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ s : SignumVoluntatis, M.signumConveniens s ∧ M.modalis.possibile (M.signumConveniens s)) ∧
    M.signumTempus .praeceptio = .futurum ∧
    M.signumTempus .prohibitio = .futurum ∧
    M.signumTempus .consilium = .futurum ∧
    M.signumTempus .operatio = .praesensVelPraeteritum ∧
    M.signumTempus .permissio = .praesensVelPraeteritum ∧
    M.signumDirecte .operatio ∧
    M.signumPerAlium .praeceptio ∧
    M.signumPerAlium .prohibitio ∧
    M.signumPerAlium .consilium ∧
    M.signumPerAlium .permissio ∧
    ¬ M.hasSedContra .I_q19_a12 := by
  obtain ⟨_, hDisp, hQ19, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQuinque⟩ := hQ19
  obtain ⟨hAll, hT1, hT2, hT3, hT4, hT5, hD, hP1, hP2, hP3, hP4⟩ := hQuinque
  have hConvPoss : ∀ s : SignumVoluntatis,
      M.signumConveniens s ∧ M.modalis.possibile (M.signumConveniens s) :=
    fun s => ⟨(hAll s).1, M.modalis.conv_impl_poss (M.signumConveniens s) (hAll s).2⟩
  exact ⟨hConvPoss, hT1, hT2, hT3, hT4, hT5, hD, hP1, hP2, hP3, hP4, hDisp.2.2.1⟩

/--
@provenance st_id="I.q20.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Motus", "Bonum", "Virtus"]
@english_summary "Love necessarily exists in God as the first movement of the will toward the good, entirely without sensitive passion."
-/
theorem thm_I_q20_a1 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.habetAmorem M.deus ∧
    M.amorEstPrimusMotus M.deus ∧
    ¬ M.passio M.deus ∧
    M.replyResolvesObjection .I_q20_a1 .res1 .obj1 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ20, _, _⟩ := hB
  obtain ⟨hAmor, hPrimus, hNoPass, _⟩ := hQ20
  have h1 := hDisp.2.2.2.2 .I_q20_a1 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hAmor, hPrimus, hNoPass, h1⟩

/--
@provenance st_id="I.q20.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Bonum", "Voluntas"]
@english_summary "God loves all existing things, because being and goodness are convertible and the love of God infuses and creates goodness in things (IP-0193)."
-/
theorem thm_I_q20_a2 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.ens x → M.bonum x ∧ M.amat M.deus x ∧ M.infunditBonitatem M.deus x) ∧
    M.ip.IP_0193_ens_bonum_convertuntur_et_amor_infundens ∧
    M.replyResolvesObjection .I_q20_a2 .res1 .obj1 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ20, _, _⟩ := hB
  obtain ⟨_, _, _, hAll, _⟩ := hQ20
  have h1 := hDisp.2.2.2.2 .I_q20_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hAll, hIP.2.2.1, h1⟩

/--
@provenance st_id="I.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Bonum", "SecundumQuid", "Ratio"]
@english_summary "God loves all things equally with respect to His single simple act of will, but not equally with respect to the good willed to each thing. Encodes the non-bijective Disputatio (RES_1 -> OBJ_1, OBJ_2, OBJ_3; RES_2 -> OBJ_2; RES_3 -> OBJ_3)."
-/
theorem thm_I_q20_a3 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x y : M.U, M.ens x → M.ens y →
      M.aequaliterAmat.secundumQuid .exParteActusVoluntatis (M.deus, x, y)) ∧
    (∃ x y : M.U, M.ens x ∧ M.ens y ∧
      ¬ M.aequaliterAmat.secundumQuid .exParteBoniVoliti (M.deus, x, y)) ∧
    ¬ estBijectiva edge_I_q20_a3 ∧
    M.replyResolvesObjection .I_q20_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q20_a3 .res1 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q20_a3 .res1 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q20_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q20_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ20, _, _⟩ := hB
  obtain ⟨_, _, _, _, hEq, _⟩ := hQ20
  obtain ⟨_, _, _, hDisp20a3, _⟩ := hDisp
  exact ⟨hEq.1, hEq.2, nonBijectiva_I_q20_a3,
    hDisp20a3.1, hDisp20a3.2.1, hDisp20a3.2.2.1, hDisp20a3.2.2.2.1, hDisp20a3.2.2.2.2⟩

/--
@provenance st_id="I.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Bonum", "Ens", "Esse"]
@english_summary "God always loves better things more, because His love is the cause of goodness in creatures; one creature is better precisely insofar as God wills greater good to it."
-/
theorem thm_I_q20_a4 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x y : M.U, M.ens x → M.ens y → (M.melior x y ↔ M.amatMagis M.deus x y)) ∧
    M.replyResolvesObjection .I_q20_a4 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q20_a4 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, hQ20, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, hMelior⟩ := hQ20
  have h2 := hDisp.2.2.2.2 .I_q20_a4 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have h3 := hDisp.2.2.2.2 .I_q20_a4 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hMelior, h2, h3⟩

/--
@provenance st_id="I.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "IustitiaCommutativa", "Natura", "Virtus", "Ratio"]
@english_summary "Distributive justice belongs to God, rendering to each creature what befits its nature and order, whereas commutative justice (mutual giving and receiving) does not belong to God (IP-0194)."
-/
theorem thm_I_q21_a1 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.iustitia M.deus .iustitiaDistributiva ∧
    ¬ M.iustitia M.deus .iustitiaCommutativa ∧
    (∀ x : M.U, M.ens x → x ≠ M.deus → M.debitumExNatura x) ∧
    M.replyResolvesObjection .I_q21_a1 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ21, _⟩ := hB
  obtain ⟨hIust, _⟩ := hQ21
  have h3 := hDisp.2.2.2.2 .I_q21_a1 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hIust.1, hIust.2.1, hIust.2.2, h3⟩

/--
@provenance st_id="I.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "Lex", "Ratio", "Intellectus"]
@english_summary "The justice of God is called truth because it establishes an order in things conforming to the eternal ratio of divine wisdom (lex aeterna, IP-0194)."
-/
theorem thm_I_q21_a2 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.veritasEstIustitia M.deus ∧
    M.lexAeterna.estOrdinatioRationis ∧
    M.lexAeterna.adBonumCommune ∧
    M.iustitiaDistinctio.idemRe M.deus M.deus ∧
    (∀ x : M.U, M.ens x → M.adaequatioIntellectusEtRei M.deus x) ∧
    M.replyResolvesObjection .I_q21_a2 .res1 .obj1 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ21, _⟩ := hB
  obtain ⟨_, hVer, _⟩ := hQ21
  obtain ⟨hVerEq, hLexVera, hIdemRe, hAdaeq⟩ := hVer
  obtain ⟨hOrdRat, hBonComm⟩ := M.ip.bridge_IP_0194_lexAeterna hIP.2.2.2.1 M.lexAeterna hLexVera
  have h1 := hDisp.2.2.2.2 .I_q21_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hVerEq, hOrdRat, hBonComm, hIdemRe, hAdaeq, h1⟩

/--
@provenance st_id="I.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "SecundumQuid", "Accidens", "Ratio"]
@english_summary "Mercy is especially attributed to God as regards its effect of removing defect and misery, and not as regards sensitive passion."
-/
theorem thm_I_q21_a3 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.misericordiaQual.secundumQuid .secundumPassionem M.deus ∧
    M.misericordiaQual.secundumQuid .secundumEffectum M.deus ∧
    (∃ x : M.U, M.ens x ∧ M.sublevatMiseriam M.deus x) ∧
    M.replyResolvesObjection .I_q21_a3 .res1 .obj1 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ21, _⟩ := hB
  obtain ⟨_, _, hMis, _⟩ := hQ21
  have h1 := hDisp.2.2.2.2 .I_q21_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hMis.1, hMis.2.1, hMis.2.2, h1⟩

/--
@provenance st_id="I.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "Ratio", "Bonum", "Virtus"]
@english_summary "In every work of God both mercy and justice (truth) are found; divine justice always presupposes mercy as its root because creation bestows being without antecedent debt (IP-0194)."
-/
theorem thm_I_q21_a4 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ w : M.U, M.opusDei w →
      M.inOmniOpereMisericordia w ∧
      M.inOmniOpereIustitia w ∧
      M.inOmniOpereVeritas w ∧
      M.misericordiaRadixIustitiae w ∧
      ¬ M.debitumExCreatione w) ∧
    M.replyResolvesObjection .I_q21_a4 .res1 .obj1 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ21, _⟩ := hB
  obtain ⟨_, _, _, hOpus⟩ := hQ21
  have h1 := hDisp.2.2.2.2 .I_q21_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hOpus, h1⟩

/--
@provenance st_id="I.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "UltimusFinis", "Bonum", "Intellectus"]
@english_summary "Providence, as the ratio of the order of things toward their ultimate end pre-existing in the divine intellect, is necessarily attributed to God (IP-0195)."
-/
theorem thm_I_q22_a1 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    M.providentia M.deus ∧
    (∀ x : M.U, M.ens x → ∃ f : M.U, M.ultimusFinis f ∧ M.ratioOrdinisInFinem x f) ∧
    M.ip.IP_0195_ratio_ordinis_in_intellectu_universali ∧
    M.replyResolvesObjection .I_q22_a1 .res1 .obj1 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ22⟩ := hB
  obtain ⟨hProv, _⟩ := hQ22
  have h1 := hDisp.2.2.2.2 .I_q22_a1 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hProv.1, hProv.2, hIP.2.2.2.2, h1⟩

/--
@provenance st_id="I.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "UltimusFinis", "Contingens", "PerAccidens"]
@english_summary "Everything created—universals and particulars, incorruptibles and corruptibles—is subject to divine providence, because the First Cause's causality extends to all being."
-/
theorem thm_I_q22_a2 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.ens x →
      M.subestProvidentiae x ∧
      ((M.universale x ∨ M.particulare x) → M.subestProvidentiae x) ∧
      ((M.corruptibile x ∨ M.incorruptibile x) → M.subestProvidentiae x)) ∧
    M.replyResolvesObjection .I_q22_a2 .res1 .obj1 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ22⟩ := hB
  obtain ⟨_, hOmnia, _⟩ := hQ22
  have h1 := hDisp.2.2.2.2 .I_q22_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hOmnia, h1⟩

/--
@provenance st_id="I.q22.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "UltimusFinis", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Two things belong to providence: the ratio of order (over which God has immediate providence for all things, invariant across any PhysicalCosmology) and the execution of order (mediated through secondary causes). Medieval celestial-sphere execution (IP-PHYS-0191) is kept strictly detached from this core theorem."
-/
theorem thm_I_q22_a3 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.ens x →
      M.providentiaQual.secundumQuid .ratioOrdinisInFinem (M.deus, x)) ∧
    (∃ x c : M.U, M.ens x ∧ c ≠ M.deus ∧ M.causaSecunda c x ∧
      ¬ M.providentiaQual.simpliciter (M.deus, x) ∧
      ¬ M.providentiaQual.secundumQuid .executioOrdinis (M.deus, x)) ∧
    (∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.motusOrbiumCaelestium PC ∨ ¬ @PhysicalCosmology.motusOrbiumCaelestium PC) →
      ∀ x : M.U, M.ens x →
        M.providentiaQual.secundumQuid .ratioOrdinisInFinem (M.deus, x)) ∧
    M.replyResolvesObjection .I_q22_a3 .res1 .obj1 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ22⟩ := hB
  obtain ⟨_, _, ⟨hRatio, ⟨x, c, hEnsX, hNe, hSecC, hNotSimp, hNotExec⟩⟩, _⟩ := hQ22
  have hDist := M.ip.bridge_IP_0195_providentia_distinguo hIP.2.2.2.2
    M.providentiaQual (M.deus, x) .ratioOrdinisInFinem hNotSimp (hRatio x hEnsX)
  have hInv : ∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.motusOrbiumCaelestium PC ∨ ¬ @PhysicalCosmology.motusOrbiumCaelestium PC) →
      ∀ y : M.U, M.ens y →
        M.providentiaQual.secundumQuid .ratioOrdinisInFinem (M.deus, y) :=
    fun _ _ y hy => hRatio y hy
  have h1 := hDisp.2.2.2.2 .I_q22_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hRatio, ⟨x, c, hEnsX, hNe, hSecC, hDist.1, hNotExec⟩, hInv, h1⟩

/-- Auxiliary invariance witness confirming `I.q22.a3` remains true whether `IP-PHYS-0191` holds (`AristotelianPtolemaicCosmology`) or fails (`ModernDetachedCosmology`). -/
theorem thm_I_q22_a3_phys_invariant (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x : M.U, M.ens x →
      M.providentiaQual.secundumQuid .ratioOrdinisInFinem (M.deus, x)) ∧
    @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno.IP_PHYS_0191_executio_providentiae_per_orbes_caelestes
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno.IP_PHYS_0191_executio_providentiae_per_orbes_caelestes
      ModernDetachedCosmology detachedPhysIP :=
  ⟨(thm_I_q22_a3 M hB).1, ip_phys_0191_mutabilis.1, ip_phys_0191_mutabilis.2⟩

/--
@provenance st_id="I.q22.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Contingens", "NecessariumAbsolute", "NecessariumExSuppositione", "Possibile", "Ratio"]
@english_summary "Divine providence imposes necessity upon some things foreseen (via necessary proximate causes) and not upon others (via contingent proximate causes), preserving contingency (IP-0192)."
-/
theorem thm_I_q22_a4 (M : I_Q19_Q22_DeDeoUnoState) (hB : RespondeoBody M) :
    (∃ x : M.U, M.subestProvidentiae x ∧
      M.causaNecessaria (M.causaProximaEventus x) ∧
      M.providentiaImponitNec M.deus x) ∧
    (∃ y : M.U, M.subestProvidentiae y ∧
      M.causaContingens (M.causaProximaEventus y) ∧
      M.estContingens y ∧
      ¬ M.providentiaImponitNec M.deus y) ∧
    M.ip.IP_0192_efficacia_primae_causae_super_modum_contingentiae ∧
    M.replyResolvesObjection .I_q22_a4 .res1 .obj1 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ22⟩ := hB
  obtain ⟨_, _, _, hNecCont⟩ := hQ22
  have h1 := hDisp.2.2.2.2 .I_q22_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  exact ⟨hNecCont.1, hNecCont.2, hIP.2.1, h1⟩

end FormalSumma.Adjudicated.I_Q19_Q22_DeDeoUno
