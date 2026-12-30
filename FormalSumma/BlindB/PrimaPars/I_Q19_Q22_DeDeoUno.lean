import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q19.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Amor", "Iustitia", "Misericordia", "Providentia", "NecessariumAbsolute", "NecessariumExSuppositione", "Contingens", "PerSe", "PerAccidens", "Ratio", "UltimusFinis"]
@english_summary "BlindB pure specification of Summa Theologiae Prima Pars qq. 19–22 (De Deo Uno: divine will, love, justice, mercy, and providence)."
-/
namespace FormalSumma.BlindB.I_Q19_Q22_DeDeoUno

open FormalSumma.Kernel

/-- Five metaphorical expressions (*voluntas signi*) assigned to the divine will (`ST I, q. 19, a. 12`). -/
inductive SignumVoluntatis where
  | praeceptum
  | prohibitio
  | consilium
  | operatio
  | permissio
  deriving DecidableEq, Repr

/-- Division of divine will into antecedent (*secundum quid*) and consequent (*simpliciter*) (`ST I, q. 19, a. 6`). -/
inductive GradusVoluntatis where
  | antecedens
  | consequens
  deriving DecidableEq, Repr

/-- Distinction of evil into fault (*malum culpae*), penalty (*malum poenae*), and natural defect (*malum naturae*). -/
inductive GenusMali where
  | malumCulpae
  | malumPoenae
  | malumNaturae
  deriving DecidableEq, Repr

/-- Two species of justice distinguished in `ST I, q. 21, a. 1`. -/
inductive GenusIustitiae where
  | commutativa
  | distributiva
  deriving DecidableEq, Repr

/-- Respect in which a perfection may be attributed to God (by effect vs. by passion). -/
inductive RespectusAttributionis where
  | secundumEffectum
  | secundumPassionem
  deriving DecidableEq, Repr

/-- Twofold respect in which God's love may be compared across creatures (`ST I, q. 20, a. 3`). -/
inductive RespectusAmoris where
  | exParteActusVoluntatis
  | exParteBoniVoliti
  deriving DecidableEq, Repr

/-- Twofold element of divine providence: the plan of order and its execution (`ST I, q. 22, a. 3`). -/
inductive ElementumProvidentiae where
  | ratioOrdinis
  | executioOrdinis
  deriving DecidableEq, Repr

/-- Classification tag for many-to-many *Disputatio* response-to-objection edges. -/
inductive StatusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Pure relational predicate characterizing a bijective response-to-objection map. -/
def estBijectiva {ResIdx ObjIdx : Type} (rel : ResIdx → ObjIdx → Prop) : Prop :=
  (∀ o : ObjIdx, ∃ r : ResIdx, rel r o ∧ ∀ r' : ResIdx, rel r' o → r' = r) ∧
  (∀ r : ResIdx, ∃ o : ObjIdx, rel r o ∧ ∀ o' : ObjIdx, rel r o' → o' = o)

/-- Explicit non-bijective *Disputatio* edge map for `I.q19.a1` (`3 OBJ, 1 SC, 3 RES`):
`RES_1 -> {OBJ_1, OBJ_2, OBJ_3}`, `RES_2 -> {OBJ_2}`, `RES_3 -> {OBJ_3}`. -/
def disputatio_I_q19_a1 (r o : Fin 3) : Prop :=
  r.val = 0 ∨ (r.val = 1 ∧ o.val = 1) ∨ (r.val = 2 ∧ o.val = 2)

/-- Resolution status of each active *Disputatio* link in `I.q19.a1` (`REFUTED_PREMISE`). -/
def disputatioStatus_I_q19_a1 (r o : Fin 3) : Option StatusResponsionis :=
  if r.val = 0 ∨ (r.val = 1 ∧ o.val = 1) ∨ (r.val = 2 ∧ o.val = 2) then
    some StatusResponsionis.refutedPremise
  else
    none

/-- Assertion that the *Disputatio* map of `I.q19.a1` is non-bijective. -/
def nonBijectiva_I_q19_a1 : Prop :=
  ¬ estBijectiva disputatio_I_q19_a1

/-- Explicit non-bijective *Disputatio* edge map for `I.q20.a3` (`3 OBJ, 1 SC, 3 RES`):
`RES_1 -> {OBJ_1, OBJ_2, OBJ_3}`, `RES_2 -> {OBJ_2}`, `RES_3 -> {OBJ_3}`. -/
def disputatio_I_q20_a3 (r o : Fin 3) : Prop :=
  r.val = 0 ∨ (r.val = 1 ∧ o.val = 1) ∨ (r.val = 2 ∧ o.val = 2)

/-- Resolution status of each active *Disputatio* link in `I.q20.a3` (`REFUTED_PREMISE`). -/
def disputatioStatus_I_q20_a3 (r o : Fin 3) : Option StatusResponsionis :=
  if r.val = 0 ∨ (r.val = 1 ∧ o.val = 1) ∨ (r.val = 2 ∧ o.val = 2) then
    some StatusResponsionis.refutedPremise
  else
    none

/-- Assertion that the *Disputatio* map of `I.q20.a3` is non-bijective. -/
def nonBijectiva_I_q20_a3 : Prop :=
  ¬ estBijectiva disputatio_I_q20_a3

/-- Pure specification structure encoding the ontology, modality, will, love, justice, mercy,
and providence of God across `ST I, qq. 19–22`. -/
structure SpecI_Q19_Q22_DeDeoUno (U : Type) where
  ontologia                    : OntologiaPrima U
  modalitas                    : OrdoModalis
  distinctio                   : DistinctioReEtRatione U
  cosmologia                   : PhysicalCosmology
  deus                         : U
  estDeus                      : ontologia.gradus deus = GradusEntis.actusPurusDeus
  estCreatura                  : U → Prop
  estBonum                     : U → Prop
  estMalum                     : GenusMali → U → Prop
  bonumMaius                   : U → U → Prop
  estContingens                : U → Prop
  estNecessarium               : U → Prop
  -- Q19: Divine will
  habetIntellectum             : U → Prop
  habetVoluntatem              : U → Prop
  voluntasIdemCumEssentia      : U → Prop
  vult                         : U → U → Prop
  vultGradu                    : GradusVoluntatis → U → U → Prop
  ordinaturAdFinem             : U → U → Prop
  voluntasEstCausa             : U → U → Prop
  agitPerVoluntatem            : U → Prop
  agitPerNecessitatemNaturae   : U → Prop
  causaVoluntatis              : U → U → Prop
  vultPropter                  : U → U → U → Prop
  voluntasImpletur             : U → U → Prop
  impediturSecundumQuid        : U → Prop
  voluntasMutabilis            : U → Prop
  vultMutationem               : U → U → U → Prop
  imponitNecessitatem          : U → U → Prop
  vultMalumModo                : CausalitasModus → GenusMali → U → U → Prop
  habetLiberumArbitrium        : U → Prop
  voluntasBeneplaciti          : U → U → Prop
  voluntasSigni                : SignumVoluntatis → U → U → Prop
  analogiaSigni                : AnalogiaEntis
  signumRiteAssignatum         : SignumVoluntatis → Prop
  -- Q20: Divine love
  habetAmorem                  : U → Prop
  amorEstPrimusMotus           : U → Prop
  amorSinePassione             : U → Prop
  infunditBonitatem            : U → U → Prop
  amat                         : U → U → Prop
  amatAequaliter               : RespectusAmoris → U → U → U → Prop
  maiusBonumVult               : U → U → U → Prop
  -- Q21: Divine justice and mercy
  habetIustitiam               : GenusIustitiae → U → Prop
  adaequatioIntellectusEtRei   : U → U → Prop
  iustitiaEstVeritas           : U → Prop
  habetMisericordiam           : RespectusAttributionis → U → Prop
  tollitMiseriam               : U → U → Prop
  estOpusDei                   : U → Prop
  inOpereEstMisericordia       : U → Prop
  inOpereEstIustitia           : U → Prop
  misericordiaRadixIustitiae   : U → Prop
  -- Q22: Divine providence
  ratioOrdinisInFinem          : U → U → Prop
  habetProvidentiam            : U → Prop
  subestProvidentiae           : U → U → Prop
  providentiaImmediata         : ElementumProvidentiae → U → U → Prop
  executioPerCausamSecundam    : U → U → Prop
  causaSecunda                 : U → Prop
  causaSecundaCaelestis        : U → Prop
  nexusCosmologiaCaelestis     :
    ∀ c : U, causaSecundaCaelestis c → cosmologia.motusOrbiumCaelestium
  providentiaImponitNecess     : U → U → Prop
  -- Core doctrinal coherence laws
  voluntas_sequitur_intellectum :
    ∀ x, habetIntellectum x → habetVoluntatem x
  existentia_sunt_bona :
    ∀ x, estCreatura x → estBonum x
  est_deus_habet_intellectum :
    habetIntellectum deus
  est_deus_voluntas_essentia :
    voluntasIdemCumEssentia deus ∧ distinctio.idemRe deus deus
  vult_seipsum_et_alia :
    vult deus deus ∧ ∀ x, estCreatura x → ordinaturAdFinem x deus → vult deus x
  necessitas_voluntatis_divinae :
    modalitas.necessariumAbsolute (vult deus deus) ∧
    (∀ x, estCreatura x →
      ¬ modalitas.necessariumAbsolute (vult deus x) ∧
      (vult deus x → modalitas.necessariumExSuppositione (vult deus x)))
  voluntas_causa_rerum :
    agitPerVoluntatem deus ∧
    ¬ agitPerNecessitatemNaturae deus ∧
    (∀ x, estCreatura x → voluntasEstCausa deus x)
  voluntas_sine_causa :
    (∀ c, ¬ causaVoluntatis c deus) ∧
    (∀ finem medium, ordinaturAdFinem medium finem →
      vultPropter deus medium finem → ¬ causaVoluntatis medium deus)
  voluntas_semper_impletur :
    (∀ x, vultGradu GradusVoluntatis.consequens deus x → voluntasImpletur deus x) ∧
    (∀ x, vultGradu GradusVoluntatis.antecedens deus x →
      impediturSecundumQuid x → ¬ voluntasImpletur deus x →
      ¬ vultGradu GradusVoluntatis.consequens deus x)
  voluntas_immutabilis :
    ¬ voluntasMutabilis deus ∧
    (∀ a b, estCreatura a → estCreatura b →
      vultMutationem deus a b → ¬ voluntasMutabilis deus)
  voluntas_non_semper_imponit_necessitatem :
    (∀ x, estNecessarium x → vult deus x → imponitNecessitatem deus x) ∧
    (∀ x, estContingens x → vult deus x → ¬ imponitNecessitatem deus x)
  deus_non_vult_malum_culpae :
    (∀ m x, ¬ vultMalumModo m GenusMali.malumCulpae deus x) ∧
    (∀ x, estMalum GenusMali.malumNaturae x →
      ¬ vultMalumModo CausalitasModus.perSe GenusMali.malumNaturae deus x) ∧
    (∀ x, estMalum GenusMali.malumPoenae x →
      ¬ vultMalumModo CausalitasModus.perSe GenusMali.malumPoenae deus x)
  deus_habet_liberum_arbitrium :
    (∀ x, estCreatura x → ¬ modalitas.necessariumAbsolute (vult deus x)) →
    habetLiberumArbitrium deus
  distinguenda_voluntas_signi :
    analogiaSigni ≠ AnalogiaEntis.univocum ∧
    (∀ x, (∃ s, voluntasSigni s deus x) →
      ∃ y, voluntasBeneplaciti deus y)
  quinque_signa_convenientia :
    (∀ s : SignumVoluntatis, signumRiteAssignatum s) ∧
    (∀ s : SignumVoluntatis, modalitas.conveniens (signumRiteAssignatum s))
  amor_in_deo :
    habetVoluntatem deus →
    amorEstPrimusMotus deus ∧ habetAmorem deus ∧ amorSinePassione deus
  deus_amat_omnia :
    ∀ x, estCreatura x → estBonum x → amat deus x ∧ infunditBonitatem deus x
  deus_non_amat_aequaliter_bono :
    (∀ x y, estCreatura x → estCreatura y →
      amatAequaliter RespectusAmoris.exParteActusVoluntatis deus x y) ∧
    (∃ x y, estCreatura x ∧ estCreatura y ∧
      ¬ amatAequaliter RespectusAmoris.exParteBoniVoliti deus x y)
  deus_plus_amat_meliora :
    ∀ x y, estCreatura x → estCreatura y →
      (bonumMaius x y ↔ maiusBonumVult deus x y)
  iustitia_in_deo :
    ¬ habetIustitiam GenusIustitiae.commutativa deus ∧
    habetIustitiam GenusIustitiae.distributiva deus
  iustitia_dei_est_veritas :
    habetIustitiam GenusIustitiae.distributiva deus ∧
    (∀ x, estCreatura x → adaequatioIntellectusEtRei deus x) ∧
    iustitiaEstVeritas deus
  misericordia_in_deo :
    habetMisericordiam RespectusAttributionis.secundumEffectum deus ∧
    ¬ habetMisericordiam RespectusAttributionis.secundumPassionem deus ∧
    (∀ x, estCreatura x → tollitMiseriam deus x →
      habetMisericordiam RespectusAttributionis.secundumEffectum deus)
  misericordia_et_iustitia_in_omni_opere :
    ∀ w, estOpusDei w →
      inOpereEstMisericordia w ∧ inOpereEstIustitia w ∧ misericordiaRadixIustitiae w
  providentia_in_deo :
    (∀ x, estCreatura x → ratioOrdinisInFinem deus x) →
    habetProvidentiam deus
  omnia_subsunt_providentiae :
    ∀ x, estCreatura x → subestProvidentiae deus x
  providentia_immediata_rationis :
    (∀ x, estCreatura x →
      providentiaImmediata ElementumProvidentiae.ratioOrdinis deus x) ∧
    (∀ x, estCreatura x →
      ¬ providentiaImmediata ElementumProvidentiae.executioOrdinis deus x →
      ∃ c, causaSecunda c ∧ executioPerCausamSecundam c x)
  providentia_non_semper_imponit_necessitatem :
    (∀ x, estNecessarium x → subestProvidentiae deus x →
      providentiaImponitNecess deus x) ∧
    (∀ x, estContingens x → subestProvidentiae deus x →
      ¬ providentiaImponitNecess deus x)

/--
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Essentia", "Esse", "ActusPurus"]
@english_summary "There is will in God, as there is intellect, since will follows upon intellect; divine will is identical with the divine essence. Encodes the non-bijective Disputatio map (RES_1 -> OBJ_1, OBJ_2, OBJ_3; RES_2 -> OBJ_2; RES_3 -> OBJ_3)."
-/
def thesis_I_q19_a1 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.habetIntellectum S.deus ∧
  S.habetVoluntatem S.deus ∧
  S.voluntasIdemCumEssentia S.deus ∧
  S.ontologia.gradus S.deus = GradusEntis.actusPurusDeus ∧
  nonBijectiva_I_q19_a1 ∧
  (∀ o : Fin 3, disputatio_I_q19_a1 ⟨0, Nat.zero_lt_succ 2⟩ o)

/--
@provenance st_id="I.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Bonum", "UltimusFinis", "Ens"]
@english_summary "God wills not only Himself as principal object, but also other things apart from Himself insofar as they are ordered to His goodness as their ultimate end."
-/
def thesis_I_q19_a2 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.vult S.deus S.deus ∧
  ∀ x : U, S.estCreatura x → S.ordinaturAdFinem x S.deus → S.vult S.deus x

/--
@provenance st_id="I.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["NecessariumAbsolute", "NecessariumExSuppositione", "Possibile", "Voluntas"]
@english_summary "God wills His own goodness with absolute necessity, whereas He wills created things not with absolute necessity but only with necessity on supposition."
-/
def thesis_I_q19_a3 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.modalitas.necessariumAbsolute (S.vult S.deus S.deus) ∧
  ∀ x : U, S.estCreatura x →
    ¬ S.modalitas.necessariumAbsolute (S.vult S.deus x) ∧
    (S.vult S.deus x → S.modalitas.necessariumExSuppositione (S.vult S.deus x))

/--
@provenance st_id="I.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "CausaEfficiens", "Natura", "Esse"]
@english_summary "The will of God is the cause of things, and God acts by will rather than by mere necessity of nature."
-/
def thesis_I_q19_a4 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.agitPerVoluntatem S.deus ∧
  ¬ S.agitPerNecessitatemNaturae S.deus ∧
  ∀ x : U, S.estCreatura x → S.voluntasEstCausa S.deus x

/--
@provenance st_id="I.q19.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Causa", "UltimusFinis", "Ratio"]
@english_summary "In no wise has the will of God a cause; though God wills one thing on account of another ordered as means to end, the first is not the cause of His willing."
-/
def thesis_I_q19_a5 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ c : U, ¬ S.causaVoluntatis c S.deus) ∧
  ∀ finem medium : U,
    S.ordinaturAdFinem medium finem →
    S.vultPropter S.deus medium finem →
    ¬ S.causaVoluntatis medium S.deus

/--
@provenance st_id="I.q19.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Simpliciter", "SecundumQuid", "Causa"]
@english_summary "The consequent (unqualified) will of God is always fulfilled; what fails to occur can only fall short of the antecedent will considered secundum quid."
-/
def thesis_I_q19_a6 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x : U, S.vultGradu GradusVoluntatis.consequens S.deus x → S.voluntasImpletur S.deus x) ∧
  (∀ x : U,
    S.vultGradu GradusVoluntatis.antecedens S.deus x →
    S.impediturSecundumQuid x →
    ¬ S.voluntasImpletur S.deus x →
    ¬ S.vultGradu GradusVoluntatis.consequens S.deus x)

/--
@provenance st_id="I.q19.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Motus", "Essentia", "Natura"]
@english_summary "The will of God is entirely unchangeable; willing a change in created things does not entail a change in the divine will itself."
-/
def thesis_I_q19_a7 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ¬ S.voluntasMutabilis S.deus ∧
  ∀ a b : U,
    S.estCreatura a → S.estCreatura b →
    S.vultMutationem S.deus a b → ¬ S.voluntasMutabilis S.deus

/--
@provenance st_id="I.q19.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "NecessariumAbsolute", "Contingens", "Causa"]
@english_summary "The divine will imposes necessity on some things willed but not on all, preserving the contingent mode of contingent causes and effects."
-/
def thesis_I_q19_a8 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x : U, S.estNecessarium x → S.vult S.deus x → S.imponitNecessitatem S.deus x) ∧
  (∀ x : U, S.estContingens x → S.vult S.deus x → ¬ S.imponitNecessitatem S.deus x)

/--
@provenance st_id="I.q19.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Ratio", "PerSe", "PerAccidens", "Accidens"]
@english_summary "God never wills moral evil (malum culpae) in any way; He does not will natural defect or punishment per se, but only per accidens insofar as they are annexed to a willed good."
-/
def thesis_I_q19_a9 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ m : CausalitasModus, ∀ x : U, ¬ S.vultMalumModo m GenusMali.malumCulpae S.deus x) ∧
  (∀ x : U, S.estMalum GenusMali.malumNaturae x →
    ¬ S.vultMalumModo CausalitasModus.perSe GenusMali.malumNaturae S.deus x) ∧
  (∀ x : U, S.estMalum GenusMali.malumPoenae x →
    ¬ S.vultMalumModo CausalitasModus.perSe GenusMali.malumPoenae S.deus x)

/--
@provenance st_id="I.q19.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "NecessariumAbsolute", "Contingens", "Natura"]
@english_summary "Because God does not will things apart from Himself with absolute necessity, God possesses free-will (liberum arbitrium) with respect to creatures."
-/
def thesis_I_q19_a10 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x : U, S.estCreatura x → ¬ S.modalitas.necessariumAbsolute (S.vult S.deus x)) ∧
  S.habetLiberumArbitrium S.deus

/--
@provenance st_id="I.q19.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "AnalogiaEntis", "Ratio"]
@english_summary "The will of expression (voluntas signi) is distinguished metaphorically/non-univocally from God's proper will of good pleasure (voluntas beneplaciti)."
-/
def thesis_I_q19_a11 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.analogiaSigni ≠ AnalogiaEntis.univocum ∧
  ∀ x : U, (∃ s : SignumVoluntatis, S.voluntasSigni s S.deus x) →
    ∃ y : U, S.voluntasBeneplaciti S.deus y

/--
@provenance st_id="I.q19.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Consilium", "Voluntas", "Lex"]
@english_summary "Five expressions of will—precept, prohibition, counsel, operation, and permission—are fittingly (convenienter) assigned to the divine will."
-/
def thesis_I_q19_a12 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ s : SignumVoluntatis, S.signumRiteAssignatum s) ∧
  (∀ s : SignumVoluntatis, S.modalitas.conveniens (S.signumRiteAssignatum s))

/--
@provenance st_id="I.q20.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Voluntas", "Natura", "Virtus"]
@english_summary "Love necessarily exists in God because love is the first movement of the will and of every appetitive power, existing in God without sensitive passion."
-/
def thesis_I_q20_a1 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.amorEstPrimusMotus S.deus ∧
  S.habetAmorem S.deus ∧
  S.amorSinePassione S.deus

/--
@provenance st_id="I.q20.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Voluntas", "Bonum"]
@english_summary "God loves all existing things, since every existing thing insofar as it is, is good, and God's love infuses and creates goodness in things."
-/
def thesis_I_q20_a2 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ x : U, S.estCreatura x → S.estBonum x →
    S.amat S.deus x ∧ S.infunditBonitatem S.deus x

/--
@provenance st_id="I.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Bonum", "Ratio", "SecundumQuid"]
@english_summary "God loves all things equally as regards the single act of His will, but not equally as regards the good He wills to creatures. Encodes the non-bijective Disputatio map (RES_1 -> OBJ_1, OBJ_2, OBJ_3; RES_2 -> OBJ_2; RES_3 -> OBJ_3)."
-/
def thesis_I_q20_a3 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x y : U, S.estCreatura x → S.estCreatura y →
    S.amatAequaliter RespectusAmoris.exParteActusVoluntatis S.deus x y) ∧
  (∃ x y : U, S.estCreatura x ∧ S.estCreatura y ∧
    ¬ S.amatAequaliter RespectusAmoris.exParteBoniVoliti S.deus x y) ∧
  nonBijectiva_I_q20_a3 ∧
  (∀ o : Fin 3, disputatio_I_q20_a3 ⟨0, Nat.zero_lt_succ 2⟩ o)

/--
@provenance st_id="I.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Bonum", "Ens", "Esse"]
@english_summary "God always loves better things more, because His love is the cause of goodness in things; one thing is better than another precisely because God wills a greater good to it."
-/
def thesis_I_q20_a4 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ x y : U, S.estCreatura x → S.estCreatura y →
    (S.bonumMaius x y ↔ S.maiusBonumVult S.deus x y)

/--
@provenance st_id="I.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "IustitiaCommutativa", "Virtus", "Ratio"]
@english_summary "Commutative justice (mutual giving and receiving) does not belong to God, whereas distributive justice (rendering to each what is due to its nature and order) does belong to God."
-/
def thesis_I_q21_a1 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ¬ S.habetIustitiam GenusIustitiae.commutativa S.deus ∧
  S.habetIustitiam GenusIustitiae.distributiva S.deus

/--
@provenance st_id="I.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "Ratio", "Lex", "Intellectus"]
@english_summary "The justice of God is rightly called truth because truth consists in the equation of mind and thing, and divine justice preserves the order determined by divine wisdom."
-/
def thesis_I_q21_a2 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.habetIustitiam GenusIustitiae.distributiva S.deus ∧
  (∀ x : U, S.estCreatura x → S.adaequatioIntellectusEtRei S.deus x) ∧
  S.iustitiaEstVeritas S.deus

/--
@provenance st_id="I.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Ratio", "SecundumQuid", "Accidens"]
@english_summary "Mercy is especially attributed to God as regards its effect of dispelling defect or misery, and not as regards sensitive passion."
-/
def thesis_I_q21_a3 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  S.habetMisericordiam RespectusAttributionis.secundumEffectum S.deus ∧
  ¬ S.habetMisericordiam RespectusAttributionis.secundumPassionem S.deus

/--
@provenance st_id="I.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "Ratio", "Essentia", "Virtus"]
@english_summary "In every work of God both mercy and justice are found, with mercy as the primary root presupposed by justice."
-/
def thesis_I_q21_a4 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ w : U, S.estOpusDei w →
    S.inOpereEstMisericordia w ∧
    S.inOpereEstIustitia w ∧
    S.misericordiaRadixIustitiae w

/--
@provenance st_id="I.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "UltimusFinis", "Lex", "Essentia"]
@english_summary "Providence, as the type of the order of things towards an end pre-existing in the divine mind, is necessarily attributed to God."
-/
def thesis_I_q22_a1 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x : U, S.estCreatura x → S.ratioOrdinisInFinem S.deus x) ∧
  S.habetProvidentiam S.deus

/--
@provenance st_id="I.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "UltimusFinis", "Contingens", "NecessariumAbsolute"]
@english_summary "Everything created—universal and singular, necessary and contingent—is subject to the providence of God."
-/
def thesis_I_q22_a2 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  ∀ x : U, S.estCreatura x → S.subestProvidentiae S.deus x

/--
@provenance st_id="I.q22.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "UltimusFinis", "Causa", "Motus"]
@english_summary "God has immediate providence over all things as regards the plan of order (ratio ordinis), while executing that order mediately through secondary causes; medieval celestial-sphere assumptions are isolated via PhysicalCosmology."
-/
def thesis_I_q22_a3 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x : U, S.estCreatura x →
    S.providentiaImmediata ElementumProvidentiae.ratioOrdinis S.deus x) ∧
  (∀ x : U, S.estCreatura x →
    ¬ S.providentiaImmediata ElementumProvidentiae.executioOrdinis S.deus x →
    ∃ c : U, S.causaSecunda c ∧ S.executioPerCausamSecundam c x)

/--
@provenance st_id="I.q22.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Contingens", "NecessariumAbsolute", "Ratio", "Possibile"]
@english_summary "Divine providence imposes necessity upon some foreseen things (via necessary proximate causes) and not upon others (via contingent proximate causes)."
-/
def thesis_I_q22_a4 {U : Type} (S : SpecI_Q19_Q22_DeDeoUno U) : Prop :=
  (∀ x : U, S.estNecessarium x → S.subestProvidentiae S.deus x →
    S.providentiaImponitNecess S.deus x) ∧
  (∀ x : U, S.estContingens x → S.subestProvidentiae S.deus x →
    ¬ S.providentiaImponitNecess S.deus x)

end FormalSumma.BlindB.I_Q19_Q22_DeDeoUno
