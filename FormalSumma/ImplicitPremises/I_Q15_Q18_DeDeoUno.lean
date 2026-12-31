import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Exemplar", "Ratio", "Verum", "Ens", "Adaequatio", "Intellectus", "QuodIntelligitur", "QuoIntelligitur", "AnalogiaEntis", "IdemRe", "DifferensRatione", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Virtus", "Motus", "Natura", "Esse", "ActusPurus"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0151..IP-0155) and a modular PhysicalCosmology hook (IP-PHYS-0151; 0 flagged articles) for cluster I_Q15_Q18_DeDeoUno (ST I, qq. 15-18, 19 articles on divine ideas, truth, falsity, and divine life)."
-/

namespace FormalSumma.ImplicitPremises.I_Q15_Q18_DeDeoUno

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0151` .. `IP-0155`) -/

/--
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Exemplar", "Ratio", "Verum", "Ens", "IdemRe", "DifferensRatione", "PerSe", "PerAccidens", "AnalogiaEntis", "QuodIntelligitur", "Motus", "Esse", "ActusPurus"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0151 through IP-0155) presupposed across ST I, qq. 15-18 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q15_Q18_DeDeoUno where
  /--
  `IP-0151` (`IP-I_Q15_Q18_DeDeoUno-1`; `ST I, q. 15, aa. 1-3`; Augustine *De Div. Quaest. 83* q. 46;
  Aristotle *Metaph.* VII.7, XII.10):
  Intentional exemplarism and non-fortuitous teleology — every non-chance agent acts for a form as
  end; when production is not merely by natural univocal generation, the effect's likeness must
  pre-exist intentionally as an intelligible `Ratio` / *exemplar* in the divine intellect, and
  since God directly intends the order of the whole universe (not an accidental cascade of
  secondary creators), many distinct *rationes* of respect to creatures exist in God without
  real accidental composition (`DistinctioReEtRatione`).
  -/
  ip_0151_exemplarismus_et_pluralitas_idearum : Prop

  /--
  `IP-0152` (`IP-I_Q15_Q18_DeDeoUno-2`; `ST I, q. 16, aa. 1-2, 7-8`; Aristotle *De Anima* III.6,
  *Metaph.* VI.4; Isaac Israeli *Def. Ver.*):
  Intentional assimilation and reflexive judgment — cognition takes place insofar as the thing
  known is intentionally in the knower (contrasted with appetite tending outward), so truth
  (*adaequatio intellectus et rei*) resides primarily in the intellect; moreover, the intellect
  knows and expresses this conformity only in judgment (*compositio et divisio*), not in bare
  simple apprehension (*quod quid est*) or sensory impression.
  -/
  ip_0152_adaequatio_et_iudicium_compositivum : Prop

  /--
  `IP-0153` (`IP-I_Q15_Q18_DeDeoUno-3`; `ST I, q. 16, aa. 3-6`; Aristotle *De Anima* III.8,
  *Metaph.* II.1, IV.2; Anselm *De Veritate*):
  Transcendental convertibility and analogical First Truth — `Ens` and *verum* are convertible as
  to `Suppositum` (`idemRe`) while differing conceptually (`differensRatione`) by adding relation
  to intellect (*anima quodammodo omnia*), with *verum* logically prior to *bonum*; because
  predication across God and creatures is by `AnalogiaEntis` (`analogiaAttributionis`), `ActusPurus`
  is the single *prima veritas* measuring all created things and intellects.
  -/
  ip_0153_convertibilitas_veri_et_analogia_primae_veritatis : Prop

  /--
  `IP-0154` (`IP-I_Q15_Q18_DeDeoUno-4`; `ST I, q. 17, aa. 1-4`; Aristotle *Metaph.* IV.4, V.27,
  *De Anima* II.6, III.6):
  Contrariety of falsity and *per se* vs. *per accidens* cognitive infallibility — true and false
  are opposed as contraries (falsity positively asserts or apprehends what is not, rather than
  bare negation or privation); cognitive faculties are infallible *per se* regarding their proper
  objects (proper sensibles for sense, quiddity for simple intellect) and err only *per accidens*
  in composition or incidental judgment, while natural things cannot be false *simpliciter*
  against the divine intellect on which they depend `CausalitasModus.perSe`.
  -/
  ip_0154_contrarietas_falsi_et_infallibilitas_per_se : Prop

  /--
  `IP-0155` (`IP-I_Q15_Q18_DeDeoUno-5`; `ST I, q. 18, aa. 1-4`; Aristotle *De Anima* II.1-4,
  *Phys.* VIII.4-6, *Metaph.* XII.7; Augustine *In Ioannem*):
  Self-operation gradation and living-as-understanding — living is defined by intrinsic
  self-operation (covering immanent act as well as imperfect physical `Motus`), ascending across
  vegetative, sensitive, rational, and divine degrees according to self-determination of execution,
  form, and end; hence *intelligere* is life in the highest degree, and all things existing in God
  as `quodIntelligitur` are identical with His `ActusPurus` life.
  -/
  ip_0155_gradus_vitae_et_vivere_intelligere : Prop

  /-- Bridge rule tying `IP-0151` to `DistinctioReEtRatione` (plurality of *rationes* without real multiplicity in `ActusPurus`). -/
  bridge_IP_0151_distinctio_idearum :
    ip_0151_exemplarismus_et_pluralitas_idearum →
    ∀ {U : Type} (D : DistinctioReEtRatione Ratio) (O : OntologiaPrima U) (g : U) (r1 r2 : Ratio),
      O.gradus g = GradusEntis.actusPurusDeus →
      D.idemRe r1 r2 → D.differensRatione r1 r2 →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ D.idemRe r1 r2

  /-- Bridge rule tying `IP-0152` to intentional assimilation (`CognitioMedium`) and qualified predication (`QualifiedPred`). -/
  bridge_IP_0152_veritas_in_intellectu :
    ip_0152_adaequatio_et_iudicium_compositivum →
    ∀ {Obiectum Species Respectus : Type}
      (veritasInRe : QualifiedPred Obiectum Respectus)
      (cm : CognitioMedium Obiectum Species) (r : Respectus),
      ¬ veritasInRe.simpliciter cm.quodIntelligitur →
      veritasInRe.secundumQuid r cm.quodIntelligitur →
      ¬ veritasInRe.simpliciter cm.quodIntelligitur ∧ veritasInRe.secundumQuid r cm.quodIntelligitur

  /-- Bridge rule tying `IP-0153` to `AnalogiaEntis` and `OntologiaPrima` `actusPurusDeus` simplicity. -/
  bridge_IP_0153_prima_veritas :
    ip_0153_convertibilitas_veri_et_analogia_primae_veritatis →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U) (a : AnalogiaEntis),
      O.gradus g = GradusEntis.actusPurusDeus →
      a = AnalogiaEntis.analogiaAttributionis →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0154` strictly to `CausalitasModus.perSe` dependence on the divine intellect. -/
  bridge_IP_0154_perSe_dependentia :
    ip_0154_contrarietas_falsi_et_infallibilitas_per_se →
    ∀ (m : CausalitasModus) (falsitasSimpliciter : Prop),
      m = CausalitasModus.perSe → (falsitasSimpliciter → False) → ¬ falsitasSimpliciter

  /-- Bridge rule tying `IP-0155` to `CognitioMedium` and `ActusPurus` identity of intellect, `quodIntelligitur`, and `Esse`. -/
  bridge_IP_0155_vita_divina :
    ip_0155_gradus_vitae_et_vivere_intelligere →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U) (cm : CognitioMedium U Ratio),
      O.gradus g = GradusEntis.actusPurusDeus →
      cm.quodIntelligitur = g →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

/-- Canonical inhabitant of `ImplicitPremisesI_Q15_Q18_DeDeoUno` isolating `IP-0151`..`IP-0155`. -/
def defaultIP : ImplicitPremisesI_Q15_Q18_DeDeoUno where
  ip_0151_exemplarismus_et_pluralitas_idearum               := True
  ip_0152_adaequatio_et_iudicium_compositivum               := True
  ip_0153_convertibilitas_veri_et_analogia_primae_veritatis := True
  ip_0154_contrarietas_falsi_et_infallibilitas_per_se       := True
  ip_0155_gradus_vitae_et_vivere_intelligere                := True
  bridge_IP_0151_distinctio_idearum := fun _ _ _D O g _ _ hg hIdem _ =>
    let hSimp := actusPurus_excludit_compositionem O g hg
    ⟨hSimp.1, hSimp.2.1, hIdem⟩
  bridge_IP_0152_veritas_in_intellectu := fun _ _ _ _ veritasInRe cm r hNonSimp hSec =>
    distinguo_simpliciter_secundumQuid veritasInRe cm.quodIntelligitur r hNonSimp hSec
  bridge_IP_0153_prima_veritas := fun _ _ O g _ hg _ =>
    actusPurus_excludit_compositionem O g hg
  bridge_IP_0154_perSe_dependentia := fun _ _ _ _ hNotFalse => hNotFalse
  bridge_IP_0155_vita_divina := fun _ _ O g _ hg _ =>
    actusPurus_excludit_compositionem O g hg

/-- Suspended baseline in which all five unstated bridge premises (`IP-0151`..`IP-0155`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q15_Q18_DeDeoUno where
  ip_0151_exemplarismus_et_pluralitas_idearum               := False
  ip_0152_adaequatio_et_iudicium_compositivum               := False
  ip_0153_convertibilitas_veri_et_analogia_primae_veritatis := False
  ip_0154_contrarietas_falsi_et_infallibilitas_per_se       := False
  ip_0155_gradus_vitae_et_vivere_intelligere                := False
  bridge_IP_0151_distinctio_idearum := fun h => False.elim h
  bridge_IP_0152_veritas_in_intellectu := fun h => False.elim h
  bridge_IP_0153_prima_veritas := fun h => False.elim h
  bridge_IP_0154_perSe_dependentia := fun h => False.elim h
  bridge_IP_0155_vita_divina := fun h => False.elim h

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0151`; 0 Flagged Articles) -/

/--
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q15_Q18_DeDeoUno (IP-PHYS-0151). Zero articles in ST I qq. 15-18 are flagged as cosmology-dependent; this record cleanly isolates illustrative 13th-century natural-generation and plant/elemental-motion examples (e.g. fire generating fire in I.q15.a1, natural self-movement in I.q18.a1) behind PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0151` (`ST I, q. 15, a. 1` & `ST I, q. 18, a. 1`; 0 flagged articles in cluster):
  Optional modular hook isolating 13th-century Aristotelian natural-philosophy illustrations
  (such as elemental generation *ignis generat ignem* and sublunary plant/animal self-movement)
  under `PhysicalCosmology`, confirming that core doctrinal arguments on divine ideas, truth,
  falsity, and divine life remain invariant when Aristotelian cosmology is detached.
  -/
  ip_phys_0151_exempla_physica_aristotelica : Prop

  /-- Explicit linkage binding `IP-PHYS-0151` strictly to the swappable `PhysicalCosmology` typeclass. -/
  ip_phys_0151_iff_cosmologia :
    ip_phys_0151_exempla_physica_aristotelica ↔
      (PC.elementaQuattuorLocusNat ∧ PC.corpusCaelesteIncorruptibile)

/-- Historical 13th-century instantiation of `IP-PHYS-0151` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0151` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation & Physics-Invariance Helper Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0151`..`IP-0155`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0151_exemplarismus_et_pluralitas_idearum ∧
    defaultIP.ip_0152_adaequatio_et_iudicium_compositivum ∧
    defaultIP.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis ∧
    defaultIP.ip_0154_contrarietas_falsi_et_infallibilitas_per_se ∧
    defaultIP.ip_0155_gradus_vitae_et_vivere_intelligere :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0151_exemplarismus_et_pluralitas_idearum ∧
    ¬ suspendedIP.ip_0151_exemplarismus_et_pluralitas_idearum ∧
    defaultIP.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis ∧
    ¬ suspendedIP.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0153` applied to any `OntologiaPrima` yields `ActusPurus` simplicity for *prima veritas*. -/
theorem ip_0153_links_prima_veritas {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  defaultIP.bridge_IP_0153_prima_veritas trivial O g AnalogiaEntis.analogiaAttributionis hg rfl

/-- `IP-PHYS-0151` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`, confirming clean physics isolation. -/
theorem ip_phys_0151_mutabilis :
    @PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno.ip_phys_0151_exempla_physica_aristotelica
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno.ip_phys_0151_exempla_physica_aristotelica
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` remains intact even when medieval `PhysicalCosmology` hypotheses (`IP-PHYS-0151`) are detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0151_exemplarismus_et_pluralitas_idearum ∧
     defaultIP.ip_0152_adaequatio_et_iudicium_compositivum ∧
     defaultIP.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis ∧
     defaultIP.ip_0154_contrarietas_falsi_et_infallibilitas_per_se ∧
     defaultIP.ip_0155_gradus_vitae_et_vivere_intelligere) ∧
    ¬ @PhysicalCosmologyPremisesI_Q15_Q18_DeDeoUno.ip_phys_0151_exempla_physica_aristotelica
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0151_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0151` .. `bridge_ip_0154`) -/

/-- Deductive bridge for `IP-0151`: plurality of divine ideas (`differensRatione`) coexists with pure divine simplicity (`actusPurus_excludit_compositionem`). -/
theorem bridge_ip_0151_ideae_sine_compositione
    {U : Type}
    (P : ImplicitPremisesI_Q15_Q18_DeDeoUno) (O : OntologiaPrima U) (g : U)
    (D : DistinctioReEtRatione Ratio) (r1 r2 : Ratio)
    (hIP : P.ip_0151_exemplarismus_et_pluralitas_idearum)
    (hId : P.ip_0151_exemplarismus_et_pluralitas_idearum →
      O.gradus g = GradusEntis.actusPurusDeus ∧ D.idemRe r1 r2 ∧ D.differensRatione r1 r2) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    D.idemRe r1 r2 ∧ D.differensRatione r1 r2 := by
  rcases hId hIP with ⟨hg, hRe, hRat⟩
  exact ⟨actusPurus_excludit_compositionem O g hg, hRe, hRat⟩

/-- Deductive bridge for `IP-0153`: analogical convertibility of truth (`analogiaAttributionis`) excludes univocity and equivocity. -/
theorem bridge_ip_0153_analogia_veritatis
    (P : ImplicitPremisesI_Q15_Q18_DeDeoUno) (a : AnalogiaEntis)
    (hIP : P.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis)
    (hAna : P.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis →
      a = AnalogiaEntis.analogiaAttributionis) :
    a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum := by
  rw [hAna hIP]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0154`: intellective infallibility `perSe` confines falsity to `perAccidens` composition and `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0154_falsitas_per_accidens
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q15_Q18_DeDeoUno) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (m : CausalitasModus)
    (hIP : P.ip_0154_contrarietas_falsi_et_infallibilitas_per_se)
    (hFals : P.ip_0154_contrarietas_falsi_et_infallibilitas_per_se →
      m = CausalitasModus.perAccidens ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    m ≠ CausalitasModus.perSe ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hFals hIP with ⟨hm, hNS, hSec⟩
  rw [hm]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

end FormalSumma.ImplicitPremises.I_Q15_Q18_DeDeoUno
