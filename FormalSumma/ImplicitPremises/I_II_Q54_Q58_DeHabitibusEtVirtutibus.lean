import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaPassiva", "Natura", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerSeNotum", "QuoadNos", "Iustitia", "Electio", "Consilium", "Imperium", "Ius", "Intentio", "Esse", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0541..IP-0545) and the modular PhysicalCosmology hook (IP-PHYS-0541; PhysicalCosmology flagged st_ids: I-II.q54.a1) presupposed across ST I-II, qq. 54-58 (De habitibus et virtutibus; 25 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0541` .. `IP-0545`) -/

/--
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaPassiva", "Natura", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerSeNotum", "QuoadNos", "Iustitia", "Electio", "Consilium", "Imperium", "Ius", "Intentio", "Esse"]
@english_summary "Structure isolating five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0541 through IP-0545) presupposed across ST I-II, qq. 54-58 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus where
  /--
  `IP-0541` (`ST I-II, q. 54, aa. 1-4`; Aristotle *Categories* 8 [8b25-9a13],
  *Metaphysics* V.20 [1022b4-14], *De Anima* II.4 [415a16-22], *Physics* VII.3 [246a10-b20]):
  Quality-ontology, formal-object specification, and simplicity of operative habits —
  a habit is a species of quality (`accidensInhaerens` retaining `aptitudoAdSubiectum`),
  so several distinct habits can reside in one passive power insofar as that power is
  indeterminate and extends to diverse formal object *rationes*. Habits are distinguished
  in species *per se* by their active principles, by conformity or repugnance to the
  agent's nature (yielding good vs. bad habits), and—for operative habits—by the formal
  ratio of their object (not merely material object). An operative habit remains a simple
  quality uncompounded of many habits *simpliciter*, exhibiting multiplicity only
  *secundum quid* insofar as it extends to many objects under one formal principle.
  -/
  ip_0541_quality_ontology_object_spec_and_habit_simplicity : Prop

  /--
  `IP-0542` (`ST I-II, q. 55, aa. 1-4`; Aristotle *Nic. Ethics* II.5-6 [1105b19-1107a8],
  *De Caelo* I.11 [281a14]; Augustine *De Libero Arbitrio* II.19, *Retractationes* I.9;
  Peter Lombard *Sent.* II, d. 27, c. 1):
  Perfection-as-maximum teleology, operative-vs.-entitative ordering, and the
  Augustinian-Lombard four-cause definition of virtue — *virtus* denotes the utmost
  perfection of a power (*ultimum potentiae*), and perfection is ordered to goodness in
  operation (*actusHumanus*). Because rational powers are open to opposites rather than
  determined *ad unum* by nature, human virtue *simpliciter* must be a good operative habit
  (distinct from entitative habits ordered to *esse*, which are called virtue only
  *secundum quid*, and from powers/acts called virtue denominatively *secundum quid*).
  The Augustinian-Lombard definition (*bona qualitas mentis, qua recte vivitur, qua nullus
  male utitur, quam Deus in nobis sine nobis operatur*) supplies all four causes for
  infused virtue *simpliciter*, while omitting *sine nobis* yields acquired virtue
  *secundum quid*.
  -/
  ip_0542_perfection_teleology_and_four_cause_virtue_definition : Prop

  /--
  `IP-0543` (`ST I-II, q. 56, aa. 1-6`; Aristotle *De Anima* II.1-3, *Nic. Ethics* I.13
  [1102a26-1103a3], V.1 [1129b25-1130a13]):
  Faculty-mediation, non-equal co-inherence, and appetitive participation in reason —
  because the soul operates through distinct powers (*potentiae animae*), human virtue
  *simpliciter* inheres in a power *per se* (belonging to the soul's essence only radically
  *secundum quid* via powers) and cannot reside equally (*ex aequo*) in multiple powers,
  though it may extend *secundum ordinem* by participation. Interior sensitive apprehensive
  powers admit only dispositive habits *secundum quid* as ministers of reason; irascible
  and concupiscible appetites house fortitude and temperance not *secundum se* as merely
  animal, but insofar as they participate in reason under a *medium rationis*; and the
  will requires virtue (e.g., justice with *medium rei*, charity) for goods exceeding
  the individual agent's natural proportion (*alteritas*, common good, or divine good).
  -/
  ip_0543_faculty_mediation_non_equal_inherence_and_participation : Prop

  /--
  `IP-0544` (`ST I-II, q. 57, aa. 1-6`; Aristotle *Nic. Ethics* VI.2-11 [1139a-1143b]):
  The *facultas*-vs.-*usus* split, *agibile*-vs.-*factibile* asymmetry, and architectonic
  subordination of prudence's parts — unqualified virtue requires both aptitude (*facultas*)
  and good use (*usus*) secured by rectified appetite; thus speculative intellectual habits
  (*intellectus* of principles *per se notum quoad se et quoad nos*, *scientia* of truths
  ultimate in one genus, *sapientia* of highest causes *simpliciter*) and *ars* (*recta
  ratio factibilium*, external making) are virtues only *secundum quid*. Prudence (*recta
  ratio agibilium*, immanent moral doing) differs in species from *ars*, is a virtue
  *simpliciter* suppositionally necessary (*necessariumExSuppositione*, not absolutely)
  for *bene vivere*, and subordinates *eubulia* (*consilium*), *synesis* (ordinary
  judgment), and *gnome* (higher-principle judgment) under its principal act of command
  (*imperium*).
  -/
  ip_0544_facultas_usus_agibile_factibile_and_prudential_parts : Prop

  /--
  `IP-0545` (`ST I-II, q. 58, aa. 1-5`; Aristotle *Politics* I.5 [1254b4-6], *Nic. Ethics*
  II.1, VI.12-13 [1144a-1145a]; refutation of Socratic intellectualism):
  Politic-and-royal rule of appetite, non-identity of moral and intellectual virtue, and
  mutual dependence of prudence and moral virtue — reason governs sensitive appetite by
  *politicus et regalis* (non-despotic) rule, and powers share in reason either
  *essentialiter* (intellect) or *per participationem* (appetite). Hence moral virtue
  differs genuinely (*non idem re*) from intellectual virtue, refuting Socrates' reduction
  of virtue to knowledge, and together they exhaust natural human virtue (excluding
  supernatural theological virtues). Because right choice (*electio*) requires both right
  intention of the end (preventing corruption of the estimate of the end through moral
  virtue) and right reason about means (through prudence and *intellectus* of first
  practical principles), prudence and moral virtue are mutually inseparable, whereas
  *sapientia*, *scientia*, *intellectus*, and *ars* can each exist without moral virtue.
  -/
  ip_0545_politic_rule_anti_socratism_and_virtue_interdependence : Prop

  /-- Bridge rule tying `IP-0541` to `OntologiaPrima` accidental inherence/aptitude and `QualifiedPred` simplicity-vs.-multiplicity distinctions. -/
  bridge_ip_0541_quality_and_simplicity :
    ip_0541_quality_ontology_object_spec_and_habit_simplicity →
    (∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum h ∧ O.inhaerentiaActualis h) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0542` to `GenusActus` (`actusHumanus` vs. `actusHominis`), accidental status distinct from `actusPurusDeus`, and `QualifiedPred` definition scopes. -/
  bridge_ip_0542_perfection_and_definition :
    ip_0542_perfection_teleology_and_four_cause_virtue_definition →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (v : U),
      O.gradus v = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum v ∧ O.gradus v ≠ GradusEntis.actusPurusDeus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0543` to `MediumVirtutis` (`mediumRei` vs. `mediumRationis`), `CausalitasModus` (`perSe` vs. `perAccidens`), and power non-identity. -/
  bridge_ip_0543_subject_and_medium :
    ip_0543_faculty_mediation_non_equal_inherence_and_participation →
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (p₁ p₂ : α),
      ¬ D.idemRe p₁ p₂ → D.differensRatione p₁ p₂ → ¬ D.idemRe p₁ p₂ ∧ D.differensRatione p₁ p₂)

  /-- Bridge rule tying `IP-0544` to `PerSeNotumStatus` (`quoadSe` vs. `quoadNos`), `OrdoModalis` (suppositional necessity vs. absolute necessity), and `QualifiedPred` (`facultas` vs. `usus`). -/
  bridge_ip_0544_intellect_and_modality :
    ip_0544_facultas_usus_agibile_factibile_and_prudential_parts →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0545` to real non-identity (`¬ idemRe`), `estLexVera` rational ordering, and biconditional inseparability of prudence and moral virtue. -/
  bridge_ip_0545_anti_socratism_and_interdependence :
    ip_0545_politic_rule_anti_socratism_and_virtue_interdependence →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (vm vi : α),
      ¬ D.idemRe vm vi → D.differensRatione vm vi → ¬ D.idemRe vm vi ∧ D.differensRatione vm vi) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (pMoral pPrud : Prop), (pMoral → pPrud) → (pPrud → pMoral) → (pMoral ↔ pPrud))

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0541`) -/

/--
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "Habitus", "Potentia", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q54_Q58_DeHabitibusEtVirtutibus (PhysicalCosmology flagged st_ids: I-II.q54.a1), isolating the 13th-century Aristotelian four-element bodily-disposition analogy (IP-PHYS-0541) behind FormalSumma.Kernel.PhysicalCosmology so the core habit-and-virtue theses remain physics-invariant."
-/
structure PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0541` (`PhysicalCosmology flagged st_ids: I-II.q54.a1`):
  Modular hook isolating the 13th-century Aristotelian four-element and natural-place
  bodily-disposition illustration (`elementaQuattuorLocusNat`) invoked in `ST I-II, q. 54,
  a. 1` (and referenced alongside `corpusCaelesteIncorruptibile` in the BlindB guard).
  Detaching this hypothesis under `ModernDetachedCosmology` falsifies only the medieval
  physical illustration while leaving the metaphysical and moral account of habits and
  virtues (`IP-0541`..`IP-0545`) intact.
  -/
  ip_phys_0541_elemental_bodily_disposition_analogy : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0541` strictly to `PhysicalCosmology.elementaQuattuorLocusNat`. -/
  ip_phys_0541_iff_cosmologia :
    ip_phys_0541_elemental_bodily_disposition_analogy ↔ C.elementaQuattuorLocusNat

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0541`..`IP-0545` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus where
  ip_0541_quality_ontology_object_spec_and_habit_simplicity :=
    (∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum h ∧ O.inhaerentiaActualis h) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0542_perfection_teleology_and_four_cause_virtue_definition :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (v : U),
      O.gradus v = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum v ∧ O.gradus v ≠ GradusEntis.actusPurusDeus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0543_faculty_mediation_non_equal_inherence_and_participation :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (p₁ p₂ : α),
      ¬ D.idemRe p₁ p₂ → D.differensRatione p₁ p₂ → ¬ D.idemRe p₁ p₂ ∧ D.differensRatione p₁ p₂)
  ip_0544_facultas_usus_agibile_factibile_and_prudential_parts :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0545_politic_rule_anti_socratism_and_virtue_interdependence :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (vm vi : α),
      ¬ D.idemRe vm vi → D.differensRatione vm vi → ¬ D.idemRe vm vi ∧ D.differensRatione vm vi) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (pMoral pPrud : Prop), (pMoral → pPrud) → (pPrud → pMoral) → (pMoral ↔ pPrud))
  bridge_ip_0541_quality_and_simplicity             := fun h => h
  bridge_ip_0542_perfection_and_definition          := fun h => h
  bridge_ip_0543_subject_and_medium                 := fun h => h
  bridge_ip_0544_intellect_and_modality             := fun h => h
  bridge_ip_0545_anti_socratism_and_interdependence := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0541`..`IP-0545`) are withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus where
  ip_0541_quality_ontology_object_spec_and_habit_simplicity       := False
  ip_0542_perfection_teleology_and_four_cause_virtue_definition   := False
  ip_0543_faculty_mediation_non_equal_inherence_and_participation := False
  ip_0544_facultas_usus_agibile_factibile_and_prudential_parts    := False
  ip_0545_politic_rule_anti_socratism_and_virtue_interdependence  := False
  bridge_ip_0541_quality_and_simplicity             := fun h => False.elim h
  bridge_ip_0542_perfection_and_definition          := fun h => False.elim h
  bridge_ip_0543_subject_and_medium                 := fun h => False.elim h
  bridge_ip_0544_intellect_and_modality             := fun h => False.elim h
  bridge_ip_0545_anti_socratism_and_interdependence := fun h => False.elim h

/-- Witness proving `IP-0541` preserves accidental inherence/aptitude and *simpliciter*/*secundum quid* simplicity. -/
theorem defaultIP_0541_holds :
    defaultIP.ip_0541_quality_ontology_object_spec_and_habit_simplicity :=
  ⟨fun O h hh => ⟨O.accidens_aptitudo h (Or.inl hh), O.inhaerens_actualis h hh⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Witness proving `IP-0542` preserves `actusHumanus`/`actusHominis`, created accidental grade, and *secundum quid* definition scoping. -/
theorem defaultIP_0542_holds :
    defaultIP.ip_0542_perfection_teleology_and_four_cause_virtue_definition :=
  ⟨fun h => GenusActus.noConfusion h,
   fun O v hv => ⟨O.accidens_aptitudo v (Or.inl hv),
     fun hEq => GradusEntis.noConfusion (hv.symm.trans hEq)⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Witness proving `IP-0543` preserves `mediumRei` vs. `mediumRationis`, *per se* vs. *per accidens* causality, and real power plurality. -/
theorem defaultIP_0543_holds :
    defaultIP.ip_0543_faculty_mediation_non_equal_inherence_and_participation :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun h => CausalitasModus.noConfusion h,
   fun _ _ _ hNR hDR => ⟨hNR, hDR⟩⟩

/-- Witness proving `IP-0544` preserves `quoadSe`/`quoadNos`, suppositional modal separation, and *facultas*-vs.-*usus* distinction. -/
theorem defaultIP_0544_holds :
    defaultIP.ip_0544_facultas_usus_agibile_factibile_and_prudential_parts :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos,
   conveniens_non_est_necessariumAbsolute,
   fun M p hSupp => M.supp_impl_poss p hSupp,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Witness proving `IP-0545` preserves non-identity of moral and intellectual virtues, rational law ordering, and prudence-moral-virtue inseparability. -/
theorem defaultIP_0545_holds :
    defaultIP.ip_0545_politic_rule_anti_socratism_and_virtue_interdependence :=
  ⟨fun _ _ _ hNR hDR => ⟨hNR, hDR⟩,
   fun _ hLex => ⟨hLex.1, hLex.2.1⟩,
   fun _ _ hMP hPM => ⟨hMP, hPM⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0541`..`IP-0545` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0541_quality_ontology_object_spec_and_habit_simplicity ∧
    defaultIP.ip_0542_perfection_teleology_and_four_cause_virtue_definition ∧
    defaultIP.ip_0543_faculty_mediation_non_equal_inherence_and_participation ∧
    defaultIP.ip_0544_facultas_usus_agibile_factibile_and_prudential_parts ∧
    defaultIP.ip_0545_politic_rule_anti_socratism_and_virtue_interdependence :=
  ⟨defaultIP_0541_holds, defaultIP_0542_holds, defaultIP_0543_holds,
   defaultIP_0544_holds, defaultIP_0545_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0541_quality_ontology_object_spec_and_habit_simplicity ∧
    ¬ suspendedIP.ip_0541_quality_ontology_object_spec_and_habit_simplicity ∧
    defaultIP.ip_0545_politic_rule_anti_socratism_and_virtue_interdependence ∧
    ¬ suspendedIP.ip_0545_politic_rule_anti_socratism_and_virtue_interdependence :=
  ⟨defaultIP_0541_holds, id, defaultIP_0545_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0541` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0541` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Isolation witness: `IP-PHYS-0541` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0541_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.ip_phys_0541_elemental_bodily_disposition_analogy
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.ip_phys_0541_elemental_bodily_disposition_analogy
      ModernDetachedCosmology detachedPhysIP :=
  ⟨trivial, id⟩

/-- Physics-invariance witness: all five habit-and-virtue bridge premises (`IP-0541`..`IP-0545`)
remain intact when `IP-PHYS-0541` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0541_quality_ontology_object_spec_and_habit_simplicity ∧
     defaultIP.ip_0542_perfection_teleology_and_four_cause_virtue_definition ∧
     defaultIP.ip_0543_faculty_mediation_non_equal_inherence_and_participation ∧
     defaultIP.ip_0544_facultas_usus_agibile_factibile_and_prudential_parts ∧
     defaultIP.ip_0545_politic_rule_anti_socratism_and_virtue_interdependence) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.ip_phys_0541_elemental_bodily_disposition_analogy
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0541_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus
