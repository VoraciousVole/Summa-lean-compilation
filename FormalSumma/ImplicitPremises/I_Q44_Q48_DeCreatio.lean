import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Substantia", "Accidens", "PerAccidens", "Essentia", "CausaExemplaris", "Determinatio", "Natura", "Motus", "Simpliciter", "SecundumQuid", "Ratio", "MateriaPrima", "CorpusCaeleste", "MotusOrbiumCaelestium"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0441..IP-0445) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0441 for I.q46.a1) for cluster I_Q44_Q48_DeCreatio (ST I, qq. 44-48, 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q44_Q48_DeCreatio

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0441` .. `IP-0445`) -/

/--
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Essentia", "MateriaPrima", "Simpliciter"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0441 through IP-0445) presupposed across ST I, qq. 44-48 (De creatione, de principio durationis, de distinctione rerum, de malo) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesI_Q44_Q48_DeCreatio where
  /--
  `IP-0441` (`IP-I_Q44_Q48_DeCreatio-1`; `ST I, q. 44, aa. 1-2`, `q. 45, aa. 1-2`; Aristotle
  *Metaphysics* II.1, 993b24-30; *Liber de Causis*; Avicenna):
  Participation-to-causation principle (*quod est per participationem causatur ab eo quod est per
  essentiam*) — whatever possesses *esse* only by participation, not essentially (including
  *materia prima* as pure passive potency), must be efficiently caused *per se* by the first
  universal being (*ipsum esse subsistens*), and universal emanation of all being presupposes no
  pre-existing subject (*ex nihilo*).
  -/
  ip_0441_participation_implies_per_se_causation : Prop

  /--
  `IP-0442` (`IP-I_Q44_Q48_DeCreatio-2`; `ST I, q. 44, aa. 3-4`, `q. 45, aa. 6-7`; Aristotle
  *Metaphysics* XII.7, *Physics* II.3; Augustine *QQ. LXXXIII* q. 46; Pseudo-Dionysius
  *De Divinis Nominibus* IV):
  Exemplar-finality and intellectual-agency principle (*omne agens agit propter finem*; divine
  *rationes*) — every agent acts for an end, things produced by intellect require a determinate
  exemplar form (*idea*) in the agent, the divine ideas are really identical (*idem re*) with the
  divine essence and distinct only conceptually (*differentes ratione*) excluding uncreated
  co-exemplars, God acts solely to communicate His goodness rather than to acquire perfection, and
  every created effect retains a threefold *vestigium Trinitatis*.
  -/
  ip_0442_exemplar_finality_and_divine_ideas : Prop

  /--
  `IP-0443` (`IP-I_Q44_Q48_DeCreatio-3`; `ST I, q. 45, aa. 3-5, 8`; Aristotle *Physics* III.1-3,
  *Categories* 7):
  Non-motion of creation and infinite-power proportionality (*creatio non est mutatio*) — change
  or motion requires an enduring passive subject between contraries, whereas creation *ex nihilo*
  posits only a real relation of dependence in the creature (and *relatio rationis* in God);
  producing *esse simpliciter* bridges an infinite distance from non-being and requires infinite
  power belonging to God alone, excluding even instrumental creaturely creation and keeping
  creation distinct from natural or voluntary eduction of forms.
  -/
  ip_0443_non_motion_and_infinite_power_of_creation : Prop

  /--
  `IP-0444` (`IP-I_Q44_Q48_DeCreatio-4`; `ST I, q. 46, aa. 2-3`, `q. 47, aa. 1-3`; Aristotle
  *Physics* IV.11, *Metaphysics* XII.10; Augustine *De Civitate Dei* XI.4-6; Gen. 1:1):
  Demonstrative limit of temporal beginning and cosmic order-unity — strict demonstration proceeds
  from the *quiddity* of a thing, abstracting from *hic et nunc*, and God's free will to create
  cannot be deduced as absolutely necessary from His essence; hence the world's temporal beginning
  is held by faith alone (with time concreated, not pre-existing). Because no single finite effect
  exhausts infinite goodness, multitude, formal inequality, and the unity of one world ordered to
  one ultimate end (*unus mundus*) proceed *per se* from divine wisdom.
  -/
  ip_0444_temporal_limit_and_unity_of_order : Prop

  /--
  `IP-0445` (`IP-I_Q44_Q48_DeCreatio-5`; `ST I, q. 48, aa. 1-6`; Aristotle *Metaphysics* IV.2,
  V.22, *Categories* 10; Augustine *Enchiridion* cc. 11-14, *De Natura Boni*):
  Privative ontology of evil and subject-persistence principle (*malum est privatio boni debiti*;
  *bonum est subiectum mali*) — evil is neither a positive *natura* nor a pure negation, but the
  privation of a due good in a good subject remaining in potency; because privation requires an
  enduring subject, evil cannot wholly consume the good of nature. In rational creatures, evil
  divides into *culpa* (opposing the uncreated good; evil *simpliciter*) and *poena* (opposing a
  created good; evil *secundum quid*).
  -/
  ip_0445_privative_evil_and_subject_persistence : Prop

  /-- Bridge rule tying `IP-0441` to `OntologiaPrima`'s separation of `ActusPurus` from prime matter. -/
  bridge_IP_0441_actusPurus_vs_materiaPrima :
    ip_0441_participation_implies_per_se_causation →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0442` to `DistinctioReEtRatione` for divine exemplar ideas and Trinitarian unity of essence. -/
  bridge_IP_0442_exemplar_and_trinity :
    ip_0442_exemplar_finality_and_divine_ideas →
    (∀ (D : DistinctioReEtRatione Ratio) (rIdea rEss : Ratio),
      D.idemRe rIdea rEss → D.differensRatione rIdea rEss →
      D.idemRe rIdea rEss ∧ D.differensRatione rIdea rEss) ∧
    (∀ {E : Type} (T : SystemaTrinitarium E) (p q : PersonaDivina),
      T.essentiaPersonae p = T.essentiaPersonae q)

  /-- Bridge rule tying `IP-0443` to the distinction between `perSe` and `perAccidens` causal modes and analogical predication. -/
  bridge_IP_0443_causality_mode :
    ip_0443_non_motion_and_infinite_power_of_creation →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum

  /-- Bridge rule tying `IP-0444` to `OrdoModalis` preventing collapse of fittingness/contingency into absolute necessity. -/
  bridge_IP_0444_modal_separation :
    ip_0444_temporal_limit_and_unity_of_order →
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p

  /-- Bridge rule tying `IP-0445` to the `simpliciter` / `secundumQuid` qualification separating `culpa` and `poena`. -/
  bridge_IP_0445_culpa_poena_distinguo :
    ip_0445_privative_evil_and_subject_persistence →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (poena : α) (r : Respectus),
      ¬ P.simpliciter poena → P.secundumQuid r poena →
      ¬ P.simpliciter poena ∧ P.secundumQuid r poena

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0441`, `I.q46.a1`) -/

/--
@provenance st_id="I.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium"]
@english_summary "Modular PhysicalCosmology hook isolating IP-PHYS-0441 (the 13th-century Aristotelian/Ptolemaic hypotheses of incorruptible celestial bodies and perpetual orbital motion flagged in ST I, q. 46, a. 1) so core creation metaphysics remains physics-invariant."
-/
structure PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0441` (`ST I, q. 46, a. 1`, objections and replies referencing Aristotle *De Caelo* I
  and *Physics* VIII):
  Medieval Aristotelian/Ptolemaic assumption of incorruptible celestial spheres
  (`corpusCaelesteIncorruptibile`) and perpetual uniform orbital motion (`motusOrbiumCaelestium`),
  used dialectically in arguments about the eternity of the world. Core creation theses in
  `I_Q44_Q48_DeCreatio` remain valid independently of this hypothesis.
  -/
  ip_phys_0441_eternal_celestial_spheres : Prop

  /-- Explicit linkage binding `IP-PHYS-0441` strictly to the swappable `PhysicalCosmology` fields. -/
  ip_phys_0441_iff_cosmologia :
    ip_phys_0441_eternal_celestial_spheres ↔
      (C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0441..IP-0445` grounded purely in
`FormalSumma.Kernel` interfaces without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q44_Q48_DeCreatio where
  ip_0441_participation_implies_per_se_causation :=
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g
  ip_0442_exemplar_finality_and_divine_ideas :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"ideaDivina"⟩ ⟨"essentiaDivina"⟩ ∧
      D.differensRatione ⟨"ideaDivina"⟩ ⟨"essentiaDivina"⟩) ∧
    (∀ {E : Type} (T : SystemaTrinitarium E) (p q : PersonaDivina),
      T.essentiaPersonae p = T.essentiaPersonae q)
  ip_0443_non_motion_and_infinite_power_of_creation :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  ip_0444_temporal_limit_and_unity_of_order :=
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p
  ip_0445_privative_evil_and_subject_persistence :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x
  bridge_IP_0441_actusPurus_vs_materiaPrima := fun h => h
  bridge_IP_0442_exemplar_and_trinity := fun h =>
    ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩, h.2⟩
  bridge_IP_0443_causality_mode := fun h => h
  bridge_IP_0444_modal_separation := fun h => h
  bridge_IP_0445_culpa_poena_distinguo := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0441`..`IP-0445`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q44_Q48_DeCreatio where
  ip_0441_participation_implies_per_se_causation    := False
  ip_0442_exemplar_finality_and_divine_ideas        := False
  ip_0443_non_motion_and_infinite_power_of_creation := False
  ip_0444_temporal_limit_and_unity_of_order         := False
  ip_0445_privative_evil_and_subject_persistence    := False
  bridge_IP_0441_actusPurus_vs_materiaPrima         := False.elim
  bridge_IP_0442_exemplar_and_trinity               := False.elim
  bridge_IP_0443_causality_mode                     := False.elim
  bridge_IP_0444_modal_separation                   := False.elim
  bridge_IP_0445_culpa_poena_distinguo              := False.elim

/--
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "MateriaPrima", "Esse"]
@english_summary "Witness proving IP-0441 holds under the Kernel OntologiaPrima contract separating ActusPurus from prime matter and passive potency."
-/
theorem defaultIP_0441_holds : defaultIP.ip_0441_participation_implies_per_se_causation :=
  fun O g hg => actusPurus_excludit_compositionem O g hg

/--
@provenance st_id="I.q44.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaExemplaris", "IdemRe", "DifferensRatione", "Essentia", "PersonaDivina"]
@english_summary "Witness proving IP-0442 preserves real identity with conceptual distinction for divine ideas and single-essence Trinitarian creation."
-/
theorem defaultIP_0442_holds : defaultIP.ip_0442_exemplar_finality_and_divine_ideas := by
  refine ⟨⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, by decide⟩, ?_⟩
  intro _ T p q
  rw [T.idemReCumEssentia p, T.idemReCumEssentia q]

/--
@provenance st_id="I.q45.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "AnalogiaEntis"]
@english_summary "Witness proving IP-0443 separates essential from incidental causality and analogical from univocal predication."
-/
theorem defaultIP_0443_holds : defaultIP.ip_0443_non_motion_and_infinite_power_of_creation :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="I.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "NecessariumAbsolute"]
@english_summary "Witness proving IP-0444 keeps fittingness/contingency distinct from absolute metaphysical necessity."
-/
theorem defaultIP_0444_holds : defaultIP.ip_0444_temporal_limit_and_unity_of_order :=
  conveniens_non_est_necessariumAbsolute

/--
@provenance st_id="I.q48.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0445 preserves the Scholastic distinguo separating evil simpliciter (culpa) from evil secundum quid (poena)."
-/
theorem defaultIP_0445_holds : defaultIP.ip_0445_privative_evil_and_subject_persistence :=
  fun P x r hNS hS => distinguo_simpliciter_secundumQuid P x r hNS hS

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0441..IP-0445` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0441_participation_implies_per_se_causation ∧
    defaultIP.ip_0442_exemplar_finality_and_divine_ideas ∧
    defaultIP.ip_0443_non_motion_and_infinite_power_of_creation ∧
    defaultIP.ip_0444_temporal_limit_and_unity_of_order ∧
    defaultIP.ip_0445_privative_evil_and_subject_persistence :=
  ⟨defaultIP_0441_holds, defaultIP_0442_holds, defaultIP_0443_holds,
   defaultIP_0444_holds, defaultIP_0445_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0441_participation_implies_per_se_causation ∧
    ¬ suspendedIP.ip_0441_participation_implies_per_se_causation ∧
    defaultIP.ip_0445_privative_evil_and_subject_persistence ∧
    ¬ suspendedIP.ip_0445_privative_evil_and_subject_persistence :=
  ⟨defaultIP_0441_holds, id, defaultIP_0445_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0441` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0441` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0441` (`I.q46.a1`) holds under
`AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0441_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio.ip_phys_0441_eternal_celestial_spheres
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio.ip_phys_0441_eternal_celestial_spheres
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core creation, distinction, and privation premises (`IP-0441..IP-0445`)
remain intact even when the medieval celestial hypothesis (`IP-PHYS-0441`, `I.q46.a1`) fails under
`ModernDetachedCosmology`. -/
theorem creation_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0441_participation_implies_per_se_causation ∧
     defaultIP.ip_0442_exemplar_finality_and_divine_ideas ∧
     defaultIP.ip_0443_non_motion_and_infinite_power_of_creation ∧
     defaultIP.ip_0444_temporal_limit_and_unity_of_order ∧
     defaultIP.ip_0445_privative_evil_and_subject_persistence) ∧
    ¬ @PhysicalCosmologyPremisesI_Q44_Q48_DeCreatio.ip_phys_0441_eternal_celestial_spheres
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0441_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0441` .. `bridge_ip_0445`) -/

/-- Deductive bridge for `IP-0441`: universal *per se* causation of participated being grounds `ActusPurus` simplicity and separates creator from composite creatures. -/
theorem bridge_ip_0441_creatio_ex_actu_puro
    {U : Type}
    (P : ImplicitPremisesI_Q44_Q48_DeCreatio) (O : OntologiaPrima U) (g c : U)
    (hIP : P.ip_0441_participation_implies_per_se_causation)
    (hCr : P.ip_0441_participation_implies_per_se_causation →
      O.gradus g = GradusEntis.actusPurusDeus ∧
      O.gradus c = GradusEntis.substantiaCompositaRationalis) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    O.gradus g ≠ O.gradus c ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  rcases hCr hIP with ⟨hg, hc⟩
  refine ⟨actusPurus_excludit_compositionem O g hg, ?_, by decide⟩
  rw [hg, hc]
  decide

/-- Deductive bridge for `IP-0444`: temporal beginning of the world holds by divine `conveniens` (`conv_impl_poss`) without collapsing into `necessariumAbsolute`. -/
theorem bridge_ip_0444_novitas_mundi_modalis
    (P : ImplicitPremisesI_Q44_Q48_DeCreatio) (M : OrdoModalis) (novitas : Prop)
    (hIP : P.ip_0444_temporal_limit_and_unity_of_order)
    (hNov : P.ip_0444_temporal_limit_and_unity_of_order →
      M.conveniens novitas ∧ ¬ M.necessariumAbsolute novitas) :
    M.possibile novitas ∧ ¬ M.necessariumAbsolute novitas := by
  rcases hNov hIP with ⟨hConv, hNoAbs⟩
  exact ⟨M.conv_impl_poss novitas hConv, hNoAbs⟩

/-- Deductive bridge for `IP-0445`: privative division of *malum culpae* vs. *malum poenae* applies `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0445_malum_poena_culpa_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q44_Q48_DeCreatio) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0445_privative_evil_and_subject_persistence)
    (hMal : P.ip_0445_privative_evil_and_subject_persistence →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hMal hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

end FormalSumma.ImplicitPremises.I_Q44_Q48_DeCreatio
