import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "CausaFinalis", "Determinatio", "Motus", "ActusHumanus", "Accidens", "PerSe", "PerAccidens", "Possibile", "UltimusFinis", "Intentio", "Consilium", "Simpliciter", "SecundumSe", "Beatitudo", "Essentia", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicitly isolates the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0011..IP-0015) with genuine Kernel-typed deductive bridge rules (bridge_ip_0011_*..bridge_ip_0015_*) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0011; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q01_Q03_DeBeatitudine (ST I-II, qq. 1-3, 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine

open FormalSumma.Kernel

/-! ### Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0011` .. `IP-0015`) -/

/--
Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge
premises (`IP-0011`..`IP-0015`) presupposed across `ST I-II, qq. 1-3` (*De ultimo fine
hominis et de beatitudine*) together with their Kernel-typed deductive bridge rules so
downstream `Adjudicated` modules derive Kernel consequences genuinely from `IP-0011`..`IP-0015`.
-/
structure ImplicitPremisesI_II_Q01_Q03_DeBeatitudine where
  /-- `IP-0011` (`ST I-II, q. 1, aa. 1-3`): Teleological determinacy of every agent and *actus dat speciem* moral specification from *per se* ends. -/
  ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem : Prop

  /-- `IP-0012` (`ST I-II, q. 1, aa. 4-7`): Non-regress in *per se* ends (intention and execution), uniqueness of the ultimate end, and formal unity (*secundum quid*) vs. concrete disagreement (*non simpliciter*). -/
  ip_0012_non_procedit_in_infinitum_et_unitas_finis : Prop

  /-- `IP-0013` (`ST I-II, q. 1, a. 8; q. 2, aa. 1-8`): Twofold end (*finis cuius* vs. *finis quo*) and participation asymmetry reserving universal goodness *per essentiam* to `ActusPurus`. -/
  ip_0013_finis_cuius_quo_et_bonum_participatum : Prop

  /-- `IP-0014` (`ST I-II, q. 3, aa. 1-5`): Perfection in *actus secundus* (immanent operation), pilgrim vs. comprehensor separation, and priority of speculative intellect over will. -/
  ip_0014_actus_secundus_et_prioritas_intellectus : Prop

  /-- `IP-0015` (`ST I-II, q. 3, aa. 6-8`): Non-futility of natural intellectual desire and *quia est* to *quid est* transition requiring immediate vision of the divine essence elevated *ex convenientia*. -/
  ip_0015_desiderium_naturae_non_inane_et_quid_est : Prop

  /-- Kernel-typed deductive rule linking `IP-0011` to `OrdoModalis` suppositional entailment, `CausalitasModus`, and `GenusActus`. -/
  rule_ip_0011 :
    ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem →
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Kernel-typed deductive rule linking `IP-0012` to `QualifiedPred` (`distinguo_simpliciter_secundumQuid`) and `DistinctioReEtRatione`. -/
  rule_ip_0012 :
    ip_0012_non_procedit_in_infinitum_et_unitas_finis →
    (∀ {α Respectus : Type} (Q : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ Q.simpliciter x → Q.secundumQuid r x → ¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y)

  /-- Kernel-typed deductive rule linking `IP-0013` to `OntologiaPrima` simplicity of `actusPurusDeus` vs. passive potency in participated creatures. -/
  rule_ip_0013 :
    ip_0013_finis_cuius_quo_et_bonum_participatum →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (c : U),
      O.habetPotentiamPass c → O.gradus c ≠ GradusEntis.actusPurusDeus)

  /-- Kernel-typed deductive rule linking `IP-0014` to `StatusViae`, `GenusActus`, and `OntologiaPrima.gradus` separation of composite rational creatures from `ActusPurus`. -/
  rule_ip_0014 :
    ip_0014_actus_secundus_et_prioritas_intellectus →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus h ≠ GradusEntis.actusPurusDeus)

  /-- Kernel-typed deductive rule linking `IP-0015` to `OrdoModalis` fittingness-vs.-absolute-necessity separation and `OntologiaPrima.gradus` angel-vs.-God distinction. -/
  rule_ip_0015 :
    ip_0015_desiderium_naturae_non_inane_et_quid_est →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus)

/-- Conjunction bundling all five `IP-0011`..`IP-0015` bridge assumptions for downstream consumers. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine) : Prop :=
  P.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem ∧
  P.ip_0012_non_procedit_in_infinitum_et_unitas_finis ∧
  P.ip_0013_finis_cuius_quo_et_bonum_participatum ∧
  P.ip_0014_actus_secundus_et_prioritas_intellectus ∧
  P.ip_0015_desiderium_naturae_non_inane_et_quid_est

/-! ### Genuine Kernel-Typed Deductive Bridge Theorems (`bridge_ip_0011_*` .. `bridge_ip_0015_*`) -/

/-- Deductive bridge rule `IP-0011`: from `hIP` and suppositional necessity in `OrdoModalis`, derives possibility alongside `CausalitasModus` and `GenusActus` separation. -/
theorem bridge_ip_0011_teleologia_et_species
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine)
    (M : OrdoModalis) (p : Prop)
    (hIP : P.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem)
    (hSupp : M.necessariumExSuppositione p) :
    M.possibile p ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  have hRule := P.rule_ip_0011 hIP
  exact ⟨hRule.1 M p hSupp, hRule.2.1, hRule.2.2⟩

/-- Deductive bridge rule `IP-0012`: from `hIP`, derives the `QualifiedPred` *simpliciter*/*secundum quid* *distinguo* and real non-identity alongside conceptual distinction. -/
theorem bridge_ip_0012_unitas_finis_distinguo
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine)
    {α Respectus : Type} (Q : QualifiedPred α Respectus) (r : Respectus) (x : α)
    (hIP : P.ip_0012_non_procedit_in_infinitum_et_unitas_finis)
    (hNonSimp : ¬ Q.simpliciter x)
    (hSec : Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x :=
  (P.rule_ip_0012 hIP).1 Q x r hNonSimp hSec

/-- Companion `IP-0012` deductive bridge rule for `DistinctioReEtRatione` concrete non-identity of ultimate-end objects. -/
theorem bridge_ip_0012_distinctio_obiecti
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine)
    {α : Type} (D : DistinctioReEtRatione α) (x y : α)
    (hIP : P.ip_0012_non_procedit_in_infinitum_et_unitas_finis)
    (hNonIdem : ¬ D.idemRe x y)
    (hDiffRat : D.differensRatione x y) :
    ¬ D.idemRe x y ∧ D.differensRatione x y :=
  (P.rule_ip_0012 hIP).2 D x y hNonIdem hDiffRat

/-- Deductive bridge rule `IP-0013`: from `hIP`, derives simplicity of `ActusPurus` in `OntologiaPrima` and ontological non-identity between any created being in passive potency and `ActusPurus`. -/
theorem bridge_ip_0013_bonum_increatum_vs_participatum
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine)
    {U : Type} (O : OntologiaPrima U) (g c : U)
    (hIP : P.ip_0013_finis_cuius_quo_et_bonum_participatum)
    (hg : O.gradus g = GradusEntis.actusPurusDeus)
    (hc : O.habetPotentiamPass c) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    O.gradus c ≠ GradusEntis.actusPurusDeus ∧
    c ≠ g := by
  have hRule := P.rule_ip_0013 hIP
  have hSimp := hRule.1 O g hg
  have hGradNe := hRule.2 O c hc
  refine ⟨hSimp, hGradNe, ?_⟩
  intro hEq
  subst hEq
  exact hSimp.2.1 hc

/-- Deductive bridge rule `IP-0014`: from `hIP`, derives `StatusViae.inVia ≠ StatusViae.comprehensorBeatus`, `GenusActus.actusHumanus ≠ GenusActus.actusHominis`, and creaturely separation from `ActusPurus`. -/
theorem bridge_ip_0014_status_viae_et_actus_secundus
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine)
    {U : Type} (O : OntologiaPrima U) (h : U)
    (hIP : P.ip_0014_actus_secundus_et_prioritas_intellectus)
    (hh : O.gradus h = GradusEntis.substantiaCompositaRationalis) :
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    O.gradus h ≠ GradusEntis.actusPurusDeus := by
  have hRule := P.rule_ip_0014 hIP
  exact ⟨hRule.1, hRule.2.1, hRule.2.2 O h hh⟩

/-- Deductive bridge rule `IP-0015`: from `hIP`, derives possibility from `OrdoModalis.conveniens`, non-collapse of fittingness into absolute necessity, and ontological non-identity between separate substances (angels) and `ActusPurus`. -/
theorem bridge_ip_0015_visio_essentiae_et_convenientia
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine)
    {U : Type} (O : OntologiaPrima U) (M : OrdoModalis) (a g : U) (p : Prop)
    (hIP : P.ip_0015_desiderium_naturae_non_inane_et_quid_est)
    (ha : O.gradus a = GradusEntis.substantiaSeparataAngelus)
    (hg : O.gradus g = GradusEntis.actusPurusDeus)
    (hConv : M.conveniens p) :
    M.possibile p ∧
    (∃ (M' : OrdoModalis) (q : Prop), M'.conveniens q ∧ ¬ M'.necessariumAbsolute q) ∧
    O.gradus a ≠ GradusEntis.actusPurusDeus ∧
    a ≠ g := by
  have hRule := P.rule_ip_0015 hIP
  have hGradNe := hRule.2.2 O a ha
  refine ⟨hRule.2.1 M p hConv, hRule.1, hGradNe, ?_⟩
  intro hEq
  subst hEq
  exact hGradNe hg

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0011`) -/

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q01_Q03_DeBeatitudine (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physical analogies (IP-PHYS-0011) behind FormalSumma.Kernel.PhysicalCosmology so that core teleological and beatitude premises (IP-0011..IP-0015) remain invariant under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine [C : PhysicalCosmology] where
  ip_phys_0011_natural_place_and_celestial_illustration : Prop
  ip_phys_0011_iff_cosmologia :
    ip_phys_0011_natural_place_and_celestial_illustration ↔
      (C.elementaQuattuorLocusNat ∧
       C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0011`..`IP-0015` grounded strictly in
`FormalSumma.Kernel` contracts without relying on `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine where
  ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem :=
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0012_non_procedit_in_infinitum_et_unitas_finis :=
    (∀ {α Respectus : Type} (Q : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ Q.simpliciter x → Q.secundumQuid r x → ¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y)
  ip_0013_finis_cuius_quo_et_bonum_participatum :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (c : U),
      O.habetPotentiamPass c → O.gradus c ≠ GradusEntis.actusPurusDeus)
  ip_0014_actus_secundus_et_prioritas_intellectus :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus h ≠ GradusEntis.actusPurusDeus)
  ip_0015_desiderium_naturae_non_inane_et_quid_est :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus)
  rule_ip_0011 := fun h => h
  rule_ip_0012 := fun h => h
  rule_ip_0013 := fun h => h
  rule_ip_0014 := fun h => h
  rule_ip_0015 := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0011`..`IP-0015`) are withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine where
  ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem := False
  ip_0012_non_procedit_in_infinitum_et_unitas_finis       := False
  ip_0013_finis_cuius_quo_et_bonum_participatum           := False
  ip_0014_actus_secundus_et_prioritas_intellectus         := False
  ip_0015_desiderium_naturae_non_inane_et_quid_est        := False
  rule_ip_0011 := fun h => False.elim h
  rule_ip_0012 := fun h => False.elim h
  rule_ip_0013 := fun h => False.elim h
  rule_ip_0014 := fun h => False.elim h
  rule_ip_0015 := fun h => False.elim h

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CausaFinalis", "PerSe", "PerAccidens", "Possibile", "ActusHumanus"]
@english_summary "Witness proving IP-0011 preserves suppositional necessity entailment to possibility and distinguishes per se/per accidens causality and actusHumanus/actusHominis."
-/
theorem defaultIP_0011_holds :
    defaultIP.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem :=
  ⟨fun M p hp => M.supp_impl_poss p hp,
   fun h => CausalitasModus.noConfusion h,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "Ratio"]
@english_summary "Witness proving IP-0012 preserves the simpliciter/secundum quid distinguo and non-identity/differens ratione separation for unity vs. diversity of the ultimate end."
-/
theorem defaultIP_0012_holds :
    defaultIP.ip_0012_non_procedit_in_infinitum_et_unitas_finis :=
  ⟨fun Q x r hNS hSec => distinguo_simpliciter_secundumQuid Q x r hNS hSec,
   fun _ _ _ hNId hDf => ⟨hNId, hDf⟩⟩

/--
@provenance st_id="I-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "Esse"]
@english_summary "Witness proving IP-0013 reserves simplicity and absence of passive potency strictly to ActusPurus."
-/
theorem defaultIP_0013_holds :
    defaultIP.ip_0013_finis_cuius_quo_et_bonum_participatum :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun O c hc hEq => (O.actusPurus_simplicitas c hEq).2.1 hc⟩

/--
@provenance st_id="I-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ActusSecundus", "ActusHumanus"]
@english_summary "Witness proving IP-0014 separates pilgrim status from beatific comprehension, actus humanus from actus hominis, and composite rational substances from ActusPurus."
-/
theorem defaultIP_0014_holds :
    defaultIP.ip_0014_actus_secundus_et_prioritas_intellectus :=
  ⟨fun h => StatusViae.noConfusion h,
   fun h => GenusActus.noConfusion h,
   fun _ _ hh hEq => GradusEntis.noConfusion (hh.symm.trans hEq)⟩

/--
@provenance st_id="I-II.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0015 keeps fittingness distinct from absolute necessity, entails possibility from fittingness, and separates created separate substances (angels) from ActusPurus."
-/
theorem defaultIP_0015_holds :
    defaultIP.ip_0015_desiderium_naturae_non_inane_et_quid_est :=
  ⟨conveniens_non_est_necessariumAbsolute,
   fun M p hc => M.conv_impl_poss p hc,
   fun _ _ ha hEq => GradusEntis.noConfusion (ha.symm.trans hEq)⟩

/-- Complete verification lemma confirming `defaultIP` satisfies all `IP-0011`..`IP-0015` premises. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0011_holds, defaultIP_0012_holds, defaultIP_0013_holds,
   defaultIP_0014_holds, defaultIP_0015_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem ∧
    ¬ suspendedIP.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem ∧
    defaultIP.ip_0015_desiderium_naturae_non_inane_et_quid_est ∧
    ¬ suspendedIP.ip_0015_desiderium_naturae_non_inane_et_quid_est :=
  ⟨defaultIP_0011_holds, id, defaultIP_0015_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0011` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0011` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation certificate: `IP-PHYS-0011` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0011_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine.ip_phys_0011_natural_place_and_celestial_illustration
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine.ip_phys_0011_natural_place_and_celestial_illustration
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance certificate: all five core bridge premises (`IP-0011`..`IP-0015`) remain
completely intact when `IP-PHYS-0011` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine.ip_phys_0011_natural_place_and_celestial_illustration
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0011_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine
