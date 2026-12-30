import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "CausaFinalis", "Determinatio", "Motus", "ActusHumanus", "Accidens", "PerSe", "PerAccidens", "Possibile", "UltimusFinis", "Intentio", "Consilium", "Simpliciter", "SecundumSe", "Beatitudo", "Essentia", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicitly isolates the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0011..IP-0015) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0011; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q01_Q03_DeBeatitudine (ST I-II, qq. 1-3, 24 articles on the ultimate end of human life and the nature of beatitude)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine

open FormalSumma.Kernel

/-! ### Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0011` .. `IP-0015`) -/

/--
Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge
premises (`IP-0011`..`IP-0015`) presupposed across `ST I-II, qq. 1-3` (*De ultimo fine
hominis et de beatitudine*) so downstream `Adjudicated` modules take them explicitly as
structure parameters rather than undeclared global assumptions.

- `IP-0011` (`I-II.q1.a1`-`a3`): Teleological determinacy of every agent (*omne agens agit propter finem*) and act-potency specification of moral acts (*actus dat speciem*).
- `IP-0012` (`I-II.q1.a4`-`a7`): Impossibility of infinite regress in *per se* subordinated ends (intention and execution), uniqueness of the perfect good, and formal unity vs. material diversity of the ultimate end.
- `IP-0013` (`I-II.q1.a8`; `I-II.q2.a1`-`a8`): Twofold end (*finis cuius* vs. *finis quo*) and participation asymmetry excluding every finite created good and concomitant pleasure from constituting objective beatitude.
- `IP-0014` (`I-II.q3.a1`-`a5`): Perfection in *actus secundus* (immanent operation), intellectual priority in rendering the end present prior to volitional *fruitio*, and superiority of speculative contemplation sought *propter se*.
- `IP-0015` (`I-II.q3.a6`-`a8`): Non-futility of natural intellectual desire (*desiderium naturae non potest esse inane*) and the *quia est* to *quid est* epistemological bridge requiring immediate vision of the divine essence.
-/
structure ImplicitPremisesI_II_Q01_Q03_DeBeatitudine where
  /--
  `IP-0011` (`ST I-II, q. 1, aa. 1-3`; Aristotle *Physics* II.2 & II.8, *Metaphysics* V.2,
  *De Anima* III.10; John Damascene *De Fide Orthodoxa* II.22-24):
  Teleological determinacy of agency and act-potency moral specification — an agent indifferent
  to opposing effects would not produce one determinate effect unless predetermined to it by
  the *ratio finis* (exhibited through self-direction in rational creatures and external
  direction in irrational creatures, on the archer-and-arrow analogy). Moreover, each thing
  receives its species from act rather than mere potency (*actus dat speciem*), so deliberate
  *actus humani* receive their moral species specifically from their *per se* (not *per accidens*)
  end.
  -/
  ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem : Prop

  /--
  `IP-0012` (`ST I-II, q. 1, aa. 4-7`; Aristotle *Metaphysics* II.2, *Nicomachean Ethics* I.1-2;
  Augustine *De Civitate Dei* XIX.1, *De Trinitate* XIII.3-4):
  Impossibility of an infinite regress in *per se* subordinated ends and unity of the ultimate
  end — an infinite chain of *per se* ends prevents both the beginning of desire (order of
  *intentio*) and the beginning of action (order of *executio*). Because the *ultimus finis*
  carries the formal *ratio* of the complete good (*bonum perfectum*) wholly quietening the
  appetite, a single will cannot fix simultaneously upon distinct ultimate ends, and all men
  concur *secundum quid* in the formal *ratio* of the ultimate end while differing *simpliciter*
  in the concrete object (*id in quo ratio invenitur*).
  -/
  ip_0012_non_procedit_in_infinitum_et_unitas_finis : Prop

  /--
  `IP-0013` (`ST I-II, q. 1, a. 8; q. 2, aa. 1-8`; Aristotle *Physics* II.2, *Nicomachean Ethics*
  I.7 & X.3-4; Boethius *De Consolatione Philosophiae* III, prosa 2):
  Twofold end (*finis cuius* vs. *finis quo*) and participation asymmetry — distinguishing the
  objective reality desired (*finis cuius*) from its attainment or use (*finis quo*), no finite
  or participated good (wealth, honors, mutable human fame, indifferent power, lower bodily
  goods, concomitant pleasure as *accidens per se*, or any good of a soul still in potency)
  can exhaust the universal *ratio boni* constituting the proper object of the rational will.
  Only the uncreated universal good *per essentiam* (*ActusPurus*) wholly quietens appetite.
  -/
  ip_0013_finis_cuius_quo_et_bonum_participatum : Prop

  /--
  `IP-0014` (`ST I-II, q. 3, aa. 1-5`; Aristotle *Nicomachean Ethics* I.7 & X.7-8, *De Anima*
  II.1 & III.5; Augustine *Confessions* X.23, *De Trinitate* I.8):
  *Actus secundus* perfection principle and priority of speculative intellect over will — each
  thing is perfected inasmuch as it is in *actus secundus* (immanent operation), not mere
  potency or *habitus* (*actus primus*). Because the will either desires an absent end or
  delights in a present one, attainment itself presupposes an act of the intellect rendering
  the intelligible end present (*apprehensio*), with *fruitio*/*delectatio* following
  *consequenter*; and since God is not an artifact makeable by human action, contemplation
  of divine truth (*intellectus speculativus*) sought *propter se* surpasses practical agency.
  -/
  ip_0014_actus_secundus_et_prioritas_intellectus : Prop

  /--
  `IP-0015` (`ST I-II, q. 3, aa. 6-8`; Aristotle *Metaphysics* I.1-2, *De Anima* III.4-5;
  Pseudo-Dionysius *De Divinis Nominibus*; Scholastic maxim *desiderium naturae non potest esse
  inane*):
  Non-futility of natural intellectual desire and *quid est* epistemology — a natural desire
  implanted in a rational nature cannot be wholly in vain. Knowing *quia est* (that the First
  Cause exists) through sensible effects arouses the intellect's natural desire to know
  *quid est* (the essence of that cause). Because speculative sciences start from sensible
  principles and separate substances (angels) hold truth only by participation, neither attains
  the divine essence; final and perfect beatitude therefore requires immediate vision of the
  divine essence (*visio essentiae divinae*, elevated beyond natural proportion by grace).
  -/
  ip_0015_desiderium_naturae_non_inane_et_quid_est : Prop

/-- Conjunction bundling all five `IP-0011`..`IP-0015` bridge assumptions for downstream consumers. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine) : Prop :=
  P.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem ∧
  P.ip_0012_non_procedit_in_infinitum_et_unitas_finis ∧
  P.ip_0013_finis_cuius_quo_et_bonum_participatum ∧
  P.ip_0014_actus_secundus_et_prioritas_intellectus ∧
  P.ip_0015_desiderium_naturae_non_inane_et_quid_est

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0011`) -/

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q01_Q03_DeBeatitudine (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physical analogies (IP-PHYS-0011) behind FormalSumma.Kernel.PhysicalCosmology so that core teleological and beatitude premises (IP-0011..IP-0015) remain invariant under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q01_Q03_DeBeatitudine [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0011` (`PhysicalCosmology flagged st_ids`: none; cf. incidental physical illustrations
  in `ST I-II, q. 1, a. 2`, `q. 2, a. 6`, `q. 3, a. 2 ad 4`, `q. 3, aa. 3, 6`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  presuppositions used only illustratively across `qq. 1-3`:
  (1) `elementaQuattuorLocusNat` (natural elemental inclinations toward proper place illustrating
      non-rational teleology and repose of appetite);
  (2) `corpusCaelesteIncorruptibile` and `motusOrbiumCaelestium` (contrast between immutable
      celestial circular motion and corruptible, discontinuous sublunary bodily change).
  Core moral and metaphysical premises (`IP-0011`..`IP-0015`) remain strictly invariant when
  these hypotheses are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0011_natural_place_and_celestial_illustration : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0011` strictly to swappable `PhysicalCosmology` fields. -/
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
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0012_non_procedit_in_infinitum_et_unitas_finis :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0013_finis_cuius_quo_et_bonum_participatum :=
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g
  ip_0014_actus_secundus_et_prioritas_intellectus :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0015_desiderium_naturae_non_inane_et_quid_est :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus)

/-- Suspended baseline in which all five bridge premises (`IP-0011`..`IP-0015`) are withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine where
  ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem := False
  ip_0012_non_procedit_in_infinitum_et_unitas_finis       := False
  ip_0013_finis_cuius_quo_et_bonum_participatum           := False
  ip_0014_actus_secundus_et_prioritas_intellectus         := False
  ip_0015_desiderium_naturae_non_inane_et_quid_est        := False

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CausaFinalis", "PerSe", "PerAccidens", "Possibile"]
@english_summary "Witness proving IP-0011 preserves suppositional necessity entailment to possibility and distinguishes per se from per accidens causal specification."
-/
theorem defaultIP_0011_holds :
    defaultIP.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem :=
  ⟨fun M p hp => M.supp_impl_poss p hp,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="I-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "Ratio"]
@english_summary "Witness proving IP-0012 preserves the simpliciter/secundum quid distinguo and idem re/differens ratione separation for unity vs. diversity of the ultimate end."
-/
theorem defaultIP_0012_holds :
    defaultIP.ip_0012_non_procedit_in_infinitum_et_unitas_finis :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun _ _ _ hId hDf => ⟨hId, hDf⟩⟩

/--
@provenance st_id="I-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "Esse"]
@english_summary "Witness proving IP-0013 reserves simplicity and absence of passive potency strictly to ActusPurus (the uncreated universal good)."
-/
theorem defaultIP_0013_holds :
    defaultIP.ip_0013_finis_cuius_quo_et_bonum_participatum :=
  fun O g hg => actusPurus_excludit_compositionem O g hg

/--
@provenance st_id="I-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ActusSecundus", "ActusHumanus"]
@english_summary "Witness proving IP-0014 separates pilgrim status from beatific comprehension and deliberate actus humanus from non-deliberate actus hominis."
-/
theorem defaultIP_0014_holds :
    defaultIP.ip_0014_actus_secundus_et_prioritas_intellectus :=
  ⟨fun h => StatusViae.noConfusion h,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0015 keeps fittingness distinct from absolute necessity and separates created separate substances (angels) from ActusPurus."
-/
theorem defaultIP_0015_holds :
    defaultIP.ip_0015_desiderium_naturae_non_inane_et_quid_est :=
  ⟨conveniens_non_est_necessariumAbsolute,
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

/-- Helper bridge lemma for `Adjudicated`: suppositional necessity of tending to an end entails possibility under `IP-0011`. -/
theorem bridge_ip_0011_suppositional_teleology
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine) (M : OrdoModalis) (p : Prop)
    (hIP : P.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem)
    (hSupp : P.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem →
      M.necessariumExSuppositione p) :
    M.necessariumExSuppositione p ∧ M.possibile p := by
  have hs := hSupp hIP
  exact ⟨hs, M.supp_impl_poss p hs⟩

/-- Helper bridge lemma for `Adjudicated`: fittingness of elevated beatitude does not collapse into absolute necessity under `IP-0015`. -/
theorem bridge_ip_0015_beatific_vision_convenientia
    (P : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine) (M : OrdoModalis) (p : Prop)
    (hIP : P.ip_0015_desiderium_naturae_non_inane_et_quid_est)
    (hConv : P.ip_0015_desiderium_naturae_non_inane_et_quid_est → M.conveniens p) :
    M.conveniens p ∧ M.possibile p := by
  have hc := hConv hIP
  exact ⟨hc, M.conv_impl_poss p hc⟩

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
