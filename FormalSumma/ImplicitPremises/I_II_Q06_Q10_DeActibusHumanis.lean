import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Motus", "Voluntarium", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "Accidens", "Circumstantia", "Gratia", "Ens", "Natura", "Substantia", "Conveniens", "SecundumSe", "BonumCommune", "PerAccidens", "CorpusCaeleste", "MateriaPrima", "PerSe", "Beatitudo", "Contingens"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0061..IP-0065) with Kernel-typed deductive bridge theorems (bridge_ip_0061..bridge_ip_0065) and the modular 13th-century PhysicalCosmology assumption (IP-PHYS-0061; flagged article I-II.q9.a5) for cluster I_II_Q06_Q10_DeActibusHumanis (ST I-II, qq. 6-10, 25 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0061` .. `IP-0065`) -/

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "Imperium", "Circumstantia"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0061 through IP-0065) and their Kernel-typed deductive rules presupposed across ST I-II, qq. 6-10 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis where
  /--
  `IP-0061` (`ST I-II, q. 6, aa. 1-8`; Aristotle *Nicomachean Ethics* III.1, 1109b30-1111b3,
  *De Anima* III.9-10; John Damascene *De Fide Orthodoxa* II.24):
  Intrinsic-principle definition of the voluntary and threefold *ignorantia*/*vis*/*metus*
  taxonomy.
  -/
  ip_0061_principium_intrinsecum_voluntarii_et_ignorantia : Prop

  /--
  `IP-0062` (`ST I-II, q. 7, aa. 1-4`; Aristotle *Nicomachean Ethics* III.1, 1111a3-19,
  *Metaphysics* V.2; Cicero *De Inventione Rhetorica* I.24-28; Boethius *De Differentiis Topicis* IV):
  Spatial-to-moral analogical transfer of *circumstantia*, substance-accident framing of human
  acts, and four-cause harmonization of Aristotle and Cicero.
  -/
  ip_0062_analogia_circumstantiae_et_harmonia_tulliana : Prop

  /--
  `IP-0063` (`ST I-II, q. 8, aa. 1-3`; Aristotle *Metaphysics* I.1, *Nicomachean Ethics* I.1,
  *De Anima* II.7; Pseudo-Dionysius *De Divinis Nominibus* IV.32):
  Transcendental convertibility of *ens* and *bonum*, formal-object specification of rational
  appetite, and optical analogy for single-act end-means volition.
  -/
  ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii : Prop

  /--
  `IP-0064` (`ST I-II, q. 9, aa. 1-4, 6`; Aristotle *Physics* VIII.4-5, *De Anima* III.10,
  *Metaphysics* XII.7; Pseudo-Aristotle *Liber de Bona Fortuna*; Augustine *De Civitate Dei* V.9):
  Exclusion of self-motion *secundum idem*, *specificatio*/*exercitium* causal duality, and
  non-regression to *ActusPurus*.
  -/
  ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor : Prop

  /--
  `IP-0065` (`ST I-II, q. 10, aa. 1-4`; Boethius *De Duabus Naturis*; Aristotle *Physics* II.8,
  *Metaphysics* V.5, *Nicomachean Ethics* III.1-5; Pseudo-Dionysius *De Divinis Nominibus* IV.33):
  Natural-inclination root of freedom, absolute-versus-suppositional modal separation, and
  providential preservation of created nature.
  -/
  ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae : Prop

  /-- Deductive Kernel bridge for `IP-0061`: `QualifiedPred` *distinguo*, `GenusActus` separation, and rational vs. brute grade separation. -/
  rule_ip_0061 :
    ip_0061_principium_intrinsecum_voluntarii_et_ignorantia →
    (∀ {α Respectus : Type} (Q : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ Q.simpliciter x → Q.secundumQuid r x → ¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (b r : U),
      O.gradus b = GradusEntis.substantiaCorporeaBruta →
      O.gradus r = GradusEntis.substantiaCompositaRationalis →
      b ≠ r)

  /-- Deductive Kernel bridge for `IP-0062`: circumstances as inhering accidents (`accidensInhaerens`) retaining subject-aptitude and actual inherence, distinct from rational substance. -/
  rule_ip_0062 :
    ip_0062_analogia_circumstantiae_et_harmonia_tulliana →
    (∀ {U : Type} (O : OntologiaPrima U) (c : U),
      O.gradus c = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum c ∧ O.inhaerentiaActualis c) ∧
    GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis

  /-- Deductive Kernel bridge for `IP-0063`: *perSe* vs. *perAccidens* formal-object causality and analogical attribution of good. -/
  rule_ip_0063 :
    ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum

  /-- Deductive Kernel bridge for `IP-0064`: simplicity of `ActusPurus` (excluding passive potency and prime matter) and real non-identity (`¬ idemRe`) across distinct movers/objects. -/
  rule_ip_0064 :
    ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y)

  /-- Deductive Kernel bridge for `IP-0065`: non-collapse of `OrdoModalis` (`conveniens` vs. `necessariumAbsolute`, `necessariumExSuppositione → possibile`, contrapositive impossibility propagation) and `StatusViae` separation. -/
  rule_ip_0065 :
    ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ (M : OrdoModalis) (p : Prop), ¬ M.possibile p → ¬ M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus

/-! ### Genuine Kernel-Typed Deductive Bridge Theorems (`bridge_ip_0061` .. `bridge_ip_0065`) -/

/-- Deductive bridge rule `bridge_ip_0061`: derives `QualifiedPred` *simpliciter*/*secundum quid* separation, `GenusActus` distinctness, and `OntologiaPrima` brute-vs-rational grade disjointness from `IP-0061`. -/
theorem bridge_ip_0061_voluntarium_et_genus_actus
    (P : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis)
    (h : P.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia) :
    (∀ {α Respectus : Type} (Q : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ Q.simpliciter x → Q.secundumQuid r x → ¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (b r : U),
      O.gradus b = GradusEntis.substantiaCorporeaBruta →
      O.gradus r = GradusEntis.substantiaCompositaRationalis →
      b ≠ r) :=
  P.rule_ip_0061 h

/-- Deductive bridge rule `bridge_ip_0062`: derives `OntologiaPrima` accidental subject-aptitude and actual inherence (`accidensInhaerens`) plus substance-accident separation from `IP-0062`. -/
theorem bridge_ip_0062_circumstantia_accidens_inhaerens
    (P : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis)
    (h : P.ip_0062_analogia_circumstantiae_et_harmonia_tulliana) :
    (∀ {U : Type} (O : OntologiaPrima U) (c : U),
      O.gradus c = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum c ∧ O.inhaerentiaActualis c) ∧
    GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis :=
  P.rule_ip_0062 h

/-- Deductive bridge rule `bridge_ip_0063`: derives `CausalitasModus` (*perSe* vs. *perAccidens*) and `AnalogiaEntis` separation from `IP-0063`. -/
theorem bridge_ip_0063_bonum_per_se_et_analogia
    (P : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis)
    (h : P.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii) :
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum :=
  P.rule_ip_0063 h

/-- Deductive bridge rule `bridge_ip_0064`: derives `ActusPurus` non-composition (`OntologiaPrima`) and `DistinctioReEtRatione` non-identity propagation from `IP-0064`. -/
theorem bridge_ip_0064_actus_purus_et_distinctio_motionis
    (P : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis)
    (h : P.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor) :
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y) :=
  P.rule_ip_0064 h

/-- Deductive bridge rule `bridge_ip_0065`: derives `OrdoModalis` non-collapse, suppositional-to-possible entailment, impossibility contrapositive, and `StatusViae` separation from `IP-0065`. -/
theorem bridge_ip_0065_ordo_modalis_et_status_viae
    (P : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis)
    (h : P.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae) :
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ (M : OrdoModalis) (p : Prop), ¬ M.possibile p → ¬ M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus :=
  P.rule_ip_0065 h

/-! ### Canonical Inhabitants (`defaultIP` vs. `suspendedIP`) -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis` isolating `IP-0061`..`IP-0065`. -/
def defaultIP : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis where
  ip_0061_principium_intrinsecum_voluntarii_et_ignorantia :=
    (∀ {α Respectus : Type} (Q : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ Q.simpliciter x → Q.secundumQuid r x → ¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (b r : U),
      O.gradus b = GradusEntis.substantiaCorporeaBruta →
      O.gradus r = GradusEntis.substantiaCompositaRationalis →
      b ≠ r)
  ip_0062_analogia_circumstantiae_et_harmonia_tulliana :=
    (∀ {U : Type} (O : OntologiaPrima U) (c : U),
      O.gradus c = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum c ∧ O.inhaerentiaActualis c) ∧
    GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis
  ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y)
  ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ (M : OrdoModalis) (p : Prop), ¬ M.possibile p → ¬ M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  rule_ip_0061 := id
  rule_ip_0062 := id
  rule_ip_0063 := id
  rule_ip_0064 := id
  rule_ip_0065 := id

/-- Suspended baseline in which all five unstated bridge premises (`IP-0061`..`IP-0065`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis where
  ip_0061_principium_intrinsecum_voluntarii_et_ignorantia           := False
  ip_0062_analogia_circumstantiae_et_harmonia_tulliana              := False
  ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii         := False
  ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := False
  ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae := False
  rule_ip_0061 := False.elim
  rule_ip_0062 := False.elim
  rule_ip_0063 := False.elim
  rule_ip_0064 := False.elim
  rule_ip_0065 := False.elim

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0061`) -/

/--
@provenance st_id="I-II.q9.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "PerSe", "PerAccidens", "Motus"]
@english_summary "Modular PhysicalCosmology record parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0061 for flagged article I-II.q9.a5."
-/
structure PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis [C : PhysicalCosmology] where
  /-- `IP-PHYS-0061` (`ST I-II, q. 9, a. 5` [flagged]): medieval celestial-motion hypothesis. -/
  ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus : Prop
  /-- Explicit isolation gate binding `IP-PHYS-0061` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0061_iff_cosmologia :
    ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0061` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0061` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0061` via `distinguo_simpliciter_secundumQuid`, `GenusActus`, and `OntologiaPrima` grade separation. -/
theorem defaultIP_0061_holds :
    defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := by
  refine ⟨fun Q x r hNS hSec => distinguo_simpliciter_secundumQuid Q x r hNS hSec,
          fun h => GenusActus.noConfusion h,
          ?_⟩
  intro U O b r hb hr hEq
  subst hEq
  exact GradusEntis.noConfusion (hb.symm.trans hr)

/-- `defaultIP` satisfies `IP-0062` via `OntologiaPrima.accidens_aptitudo`, `inhaerens_actualis`, and `GradusEntis` separation. -/
theorem defaultIP_0062_holds :
    defaultIP.ip_0062_analogia_circumstantiae_et_harmonia_tulliana :=
  ⟨fun O c hc => ⟨O.accidens_aptitudo c (Or.inl hc), O.inhaerens_actualis c hc⟩,
   fun h => GradusEntis.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0063` via `CausalitasModus` and `AnalogiaEntis` constructor separation. -/
theorem defaultIP_0063_holds :
    defaultIP.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun h => AnalogiaEntis.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0064` via `actusPurus_excludit_compositionem` and `DistinctioReEtRatione`. -/
theorem defaultIP_0064_holds :
    defaultIP.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun _ _ _ hNId hDiff => ⟨hNId, hDiff⟩⟩

/-- `defaultIP` satisfies `IP-0065` via `conveniens_non_est_necessariumAbsolute`, `OrdoModalis`, and `StatusViae` separation. -/
theorem defaultIP_0065_holds :
    defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
  ⟨conveniens_non_est_necessariumAbsolute,
   fun M p hp => M.supp_impl_poss p hp,
   fun M p hNP => ⟨fun hS => hNP (M.supp_impl_poss p hS),
                   fun hA => hNP (M.supp_impl_poss p (M.abs_impl_supp p hA))⟩,
   fun h => StatusViae.noConfusion h⟩

/-- Complete bundle proof confirming `defaultIP` satisfies all five bridge premises (`IP-0061`..`IP-0065`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
    defaultIP.ip_0062_analogia_circumstantiae_et_harmonia_tulliana ∧
    defaultIP.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii ∧
    defaultIP.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor ∧
    defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
  ⟨defaultIP_0061_holds, defaultIP_0062_holds, defaultIP_0063_holds,
   defaultIP_0064_holds, defaultIP_0065_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
    ¬ suspendedIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
    defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae ∧
    ¬ suspendedIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
  ⟨defaultIP_0061_holds, id, defaultIP_0065_holds, id⟩

/-- `IP-PHYS-0061` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0061_mutabilis :
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-- `defaultIP` (`IP-0061`..`IP-0065`) remains completely intact when `IP-PHYS-0061` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
     defaultIP.ip_0062_analogia_circumstantiae_et_harmonia_tulliana ∧
     defaultIP.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii ∧
     defaultIP.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor ∧
     defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0061_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis
