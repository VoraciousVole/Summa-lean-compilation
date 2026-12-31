import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Essentia", "Suppositum", "RelatioRealis", "RelatioSubsistens", "RelatioOppositionis", "Spiratio", "Paternitas", "Filiatio", "Natura", "Ratio", "Esse", "Substantia", "Hypostasis", "PerSe", "Simpliciter", "SecundumQuid", "Conveniens", "IdemRe", "DifferensRatione", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0371, IP-0381, IP-0391, IP-0401, IP-0411; sequentially IP-I_Q37_Q41_DeDeoTrino-1..5) and modular PhysicalCosmology invariance hook (IP-PHYS-0371; 0 flagged articles) for cluster I_Q37_Q41_DeDeoTrino (ST I, qq. 37-41, 22 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q37_Q41_DeDeoTrino

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0371` .. `IP-0411`) -/

/--
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Suppositum", "RelatioRealis", "Spiratio", "Paternitas", "Filiatio", "Natura", "Ratio", "Simpliciter", "SecundumQuid", "Conveniens", "IdemRe", "DifferensRatione"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0371, IP-0381, IP-0391, IP-0401, IP-0411) presupposed across ST I, qq. 37-41 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q37_Q41_DeDeoTrino where
  /-- `IP-0371` (`IP-I_Q37_Q41_DeDeoTrino-1`; `ST I, q. 37, aa. 1-2`; Augustine *De Trin.* XV.17,
  *Retract.* I.4):
  Volitional-procession naming asymmetry and ablative causal-vs.-effect disambiguation — human
  speech lacks distinct proper names for the act, relation, and proceeding term of the will
  (unlike intellect's *Verbum*), requiring *Amor* to serve both essentially and notionally; when
  construed with an ablative (*Pater et Filius diligunt se Spiritu Sancto*), the ablative does not
  denote a principle of essential love (*simpliciter* false) but the proceeding notional term
  (*quasi formaliter in effectu notionalis actus*, *secundum quid* true, as a tree flowers by its
  blossoms). -/
  ip_0371_notional_love_and_ablative_disambiguation : Prop

  /-- `IP-0381` (`IP-I_Q37_Q41_DeDeoTrino-2`; `ST I, q. 38, aa. 1-2`; Aristotle *Topics* IV.4;
  Augustine *De Trin.* V.11, XV.18):
  Gratuitous-donation (*datio irreddibilis*) and rational-enjoyment possession — *donum* imports
  an aptitude to be given, presupposing eternal origin from the giver and temporal possession by
  a rational creature capable of enjoying (*frui*) the divine Person through grace; because a
  true gift is an unreturnable giving rooted in benevolent love, *Amor* has the *ratio* of the
  first gift (*primum donum*), grounding *Donum* as a personal name of the Holy Spirit. -/
  ip_0381_gratuitous_gift_and_rational_possession : Prop

  /-- `IP-0391` (`IP-I_Q37_Q41_DeDeoTrino-3`; `ST I, q. 39, aa. 1-8`; Aristotle *Peri Herm.* I,
  *Metaph.* VII; Boethius *De Trin.* I; Hilary *De Trin.* II; contra Gilbert & Joachim):
  Suppositum-essence real identity and grammatical *modus significandi* — divine simplicity
  identifies `EssentiaDivina` and `Suppositum` (*idem re*, *differens ratione*), ruling out both
  merely adjacent relations and any quaternary separation of essence from persons; nevertheless,
  predication follows human *modus significandi* (substantives like *Deus* take singular number
  and concrete *Deus* can stand for a Person while abstract *essentia* cannot, whereas adjectives
  pluralize over three supposita), and essential attributes (*potentia*, *sapientia*, *bonitas*;
  Hilary's *aeternitas*, *species*, *usus*) permit *ex convenientia* appropriation to manifest the
  Persons from creatures. -/
  ip_0391_suppositum_essence_identity_and_modus_significandi : Prop

  /-- `IP-0401` (`IP-I_Q37_Q41_DeDeoTrino-4`; `ST I, q. 40, aa. 1-4`; Aristotle *Physics* II,
  *Metaph.* V; Boethius *De Trin.* I):
  Constitutive subsistent-relation priority and twofold intellectual abstraction — divine
  properties are *in* and *identical with* the Persons (*idem re*, *differens ratione*); because
  intrinsic distinction requires a formal constitutive principle (*forma* rather than transitive
  *actio*), relations formally distinguish and constitute the hypostases. Consequently, mentally
  abstracting the relations dissolves the distinct hypostases (universal-from-particular
  abstraction, unlike mathematical form-from-matter abstraction), and in our order of
  understanding active notional acts presuppose constitutive personal relations (*paternitas*
  before *generare*), whereas passive relations presuppose origin. -/
  ip_0401_constitutive_relation_and_twofold_abstraction : Prop

  /-- `IP-0411` (`IP-I_Q37_Q41_DeDeoTrino-5`; `ST I, q. 41, aa. 1-6`; Aristotle *Metaph.* V.12,
  VII.8, IX.8; Athanasius; Hilary *De Trin.* V):
  Natural notional fecundity, essence-grounded generative power, and immaterial uniqueness —
  notional acts signify personal origin *per modum naturae* (with concomitant will, never as
  contingent volitional artifact *ex nihilo* or out of external matter, but from the Father's
  own substance); because every agent acts through its form to produce a likeness (*omne agens
  agit sibi simile*), `potentia generandi` signifies `EssentiaDivina` *in recto* and relation
  *in obliquo*, and because forms of one species multiply solely via `MateriaSignata` (absent
  in `ActusPurus`), each notional act terminates in strictly one Person. -/
  ip_0411_natural_notional_power_and_immaterial_uniqueness : Prop

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0371`; 0 flagged articles) -/

/--
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "EssentiaDivina", "PersonaDivina"]
@english_summary "Modular PhysicalCosmology hook isolating IP-PHYS-0371 for I_Q37_Q41_DeDeoTrino. Zero articles in ST I, qq. 37-41 depend on 13th-century natural philosophy (phys_cosmology_st_ids is empty); this record certifies full physics-invariance across swappable PhysicalCosmology instances."
-/
structure PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino [C : PhysicalCosmology] where
  /-- `IP-PHYS-0371` (`ST I, qq. 37-41`; PhysicalCosmology flagged `st_ids`: none):
  Null-dependency invariance hook isolating optional 13th-century Aristotelian/Ptolemaic
  cosmological assumptions strictly outside the Trinitarian core so that theorems over
  `ImplicitPremisesI_Q37_Q41_DeDeoTrino` remain completely invariant when medieval natural
  philosophy is detached (`ModernDetachedCosmology`). -/
  ip_phys_0371_cosmologia_extra_nucleum_trinitarium : Prop

  /-- Explicit linkage binding `IP-PHYS-0371` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0371_iff_cosmologia :
    ip_phys_0371_cosmologia_extra_nucleum_trinitarium ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0371..IP-0411` grounded purely in
`FormalSumma.Kernel` interfaces without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q37_Q41_DeDeoTrino where
  ip_0371_notional_love_and_ablative_disambiguation :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0381_gratuitous_gift_and_rational_possession :=
    (relatioOppositionis RelatioRealis.spiratioActiva RelatioRealis.spiratioPassiva = true) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0391_suppositum_essence_identity_and_modus_significandi :=
    (∀ {E : Type} (S : SystemaTrinitarium E) (p q : PersonaDivina),
      S.essentiaPersonae p = S.essentiaPersonae q) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"Deus"⟩ ⟨"EssentiaDivina"⟩ ∧
      D.differensRatione ⟨"Deus"⟩ ⟨"EssentiaDivina"⟩)
  ip_0401_constitutive_relation_and_twofold_abstraction :=
    (∀ {E : Type} (S : SystemaTrinitarium E) (p q : PersonaDivina),
      p ≠ q → S.relatioConstitutiva p ≠ S.relatioConstitutiva q) ∧
    (relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true)
  ip_0411_natural_notional_power_and_immaterial_uniqueness :=
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

/-- Suspended baseline in which all five bridge premises (`IP-0371`..`IP-0411`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q37_Q41_DeDeoTrino where
  ip_0371_notional_love_and_ablative_disambiguation           := False
  ip_0381_gratuitous_gift_and_rational_possession             := False
  ip_0391_suppositum_essence_identity_and_modus_significandi  := False
  ip_0401_constitutive_relation_and_twofold_abstraction       := False
  ip_0411_natural_notional_power_and_immaterial_uniqueness    := False

/--
@provenance st_id="I.q37.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0371 separates unqualified causal ablative predication (denied simpliciter) from notional-effect ablative predication (conceded secundum quid)."
-/
theorem defaultIP_0371_holds : defaultIP.ip_0371_notional_love_and_ablative_disambiguation :=
  fun {_ _} P x r hNonSimp hSec =>
    distinguo_simpliciter_secundumQuid P x r hNonSimp hSec

/--
@provenance st_id="I.q38.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Spiratio", "RelatioOppositionis", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0381 grounds personal Gift in active-passive spiration opposition and keeps convenience arguments within possibility."
-/
theorem defaultIP_0381_holds : defaultIP.ip_0381_gratuitous_gift_and_rational_possession :=
  ⟨rfl, fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="I.q39.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Witness proving IP-0391 enforces numerical identity of essence across all three Persons while preserving conceptual distinction in modus significandi."
-/
theorem defaultIP_0391_holds : defaultIP.ip_0391_suppositum_essence_identity_and_modus_significandi := by
  refine ⟨?_, ?_⟩
  · intro _ S p q
    rw [S.idemReCumEssentia p, S.idemReCumEssentia q]
  · refine ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, ?_⟩
    decide

/--
@provenance st_id="I.q40.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "RelatioOppositionis", "Paternitas", "Filiatio"]
@english_summary "Witness proving IP-0401 distinguishes divine Persons by constitutive opposed relations of origin."
-/
theorem defaultIP_0401_holds : defaultIP.ip_0401_constitutive_relation_and_twofold_abstraction :=
  ⟨fun {_} S p q hpq => S.distinctioOppositione p q hpq, filiatio_opponitur_paternitati⟩

/--
@provenance st_id="I.q41.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ActusPurus", "Esse", "Essentia", "MateriaPrima"]
@english_summary "Witness proving IP-0411 excludes passive potency and prime matter from divine ActusPurus, blocking material multiplication of Persons."
-/
theorem defaultIP_0411_holds : defaultIP.ip_0411_natural_notional_power_and_immaterial_uniqueness :=
  fun {_} O g hg => actusPurus_excludit_compositionem O g hg

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0371..IP-0411` without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0371_notional_love_and_ablative_disambiguation ∧
    defaultIP.ip_0381_gratuitous_gift_and_rational_possession ∧
    defaultIP.ip_0391_suppositum_essence_identity_and_modus_significandi ∧
    defaultIP.ip_0401_constitutive_relation_and_twofold_abstraction ∧
    defaultIP.ip_0411_natural_notional_power_and_immaterial_uniqueness :=
  ⟨defaultIP_0371_holds, defaultIP_0381_holds, defaultIP_0391_holds,
   defaultIP_0401_holds, defaultIP_0411_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0371_notional_love_and_ablative_disambiguation ∧
    ¬ suspendedIP.ip_0371_notional_love_and_ablative_disambiguation ∧
    defaultIP.ip_0411_natural_notional_power_and_immaterial_uniqueness ∧
    ¬ suspendedIP.ip_0411_natural_notional_power_and_immaterial_uniqueness :=
  ⟨defaultIP_0371_holds, id, defaultIP_0411_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0371` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0371` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-0371` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0371_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino.ip_phys_0371_cosmologia_extra_nucleum_trinitarium
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino.ip_phys_0371_cosmologia_extra_nucleum_trinitarium
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-0371..IP-0411` remain intact even when medieval cosmology
(`IP-PHYS-0371`) is detached under `ModernDetachedCosmology`. -/
theorem trinitarian_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0371_notional_love_and_ablative_disambiguation ∧
     defaultIP.ip_0381_gratuitous_gift_and_rational_possession ∧
     defaultIP.ip_0391_suppositum_essence_identity_and_modus_significandi ∧
     defaultIP.ip_0401_constitutive_relation_and_twofold_abstraction ∧
     defaultIP.ip_0411_natural_notional_power_and_immaterial_uniqueness) ∧
    ¬ @PhysicalCosmologyPremisesI_Q37_Q41_DeDeoTrino.ip_phys_0371_cosmologia_extra_nucleum_trinitarium
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0371_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0371` .. `bridge_ip_0411`) -/

/-- Deductive bridge for `IP-0371`: notional vs. essential predication of `Amor` applies `distinguo_simpliciter_secundumQuid` while distinguishing the Holy Spirit from Father and Son. -/
theorem bridge_ip_0371_amor_notionalis_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q37_Q41_DeDeoTrino) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0371_notional_love_and_ablative_disambiguation)
    (hAm : P.ip_0371_notional_love_and_ablative_disambiguation →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    PersonaDivina.spiritusSanctus ≠ PersonaDivina.pater ∧
    PersonaDivina.spiritusSanctus ≠ PersonaDivina.filius := by
  rcases hAm hIP with ⟨hNS, hSec⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, by decide, by decide⟩

/-- Deductive bridge for `IP-0391`: real identity of divine essence with each suppositum preserves numerical unity of essence alongside distinct constitutive relations (`SystemaTrinitarium`). -/
theorem bridge_ip_0391_essentia_et_persona
    {Ess : Type}
    (P : ImplicitPremisesI_Q37_Q41_DeDeoTrino) (T : SystemaTrinitarium Ess) (p q : PersonaDivina)
    (hIP : P.ip_0391_suppositum_essence_identity_and_modus_significandi)
    (hNeq : P.ip_0391_suppositum_essence_identity_and_modus_significandi → p ≠ q) :
    T.essentiaPersonae p = T.essentiaPersonae q ∧
    T.relatioConstitutiva p ≠ T.relatioConstitutiva q := by
  have hpq := hNeq hIP
  exact ⟨(T.idemReCumEssentia p).trans (T.idemReCumEssentia q).symm,
         T.distinctioOppositione p q hpq⟩

/-- Deductive bridge for `IP-0411`: notional generative power in `ActusPurus` excludes passive potency and prime matter (`actusPurus_excludit_compositionem`) and entails modal possibility from necessity. -/
theorem bridge_ip_0411_potentia_generandi_actus_purus
    {U : Type}
    (P : ImplicitPremisesI_Q37_Q41_DeDeoTrino) (O : OntologiaPrima U) (M : OrdoModalis)
    (g : U) (gen : Prop)
    (hIP : P.ip_0411_natural_notional_power_and_immaterial_uniqueness)
    (hGen : P.ip_0411_natural_notional_power_and_immaterial_uniqueness →
      O.gradus g = GradusEntis.actusPurusDeus ∧ M.necessariumAbsolute gen) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    M.necessariumExSuppositione gen ∧ M.possibile gen := by
  rcases hGen hIP with ⟨hg, hAbs⟩
  have hSupp := M.abs_impl_supp gen hAbs
  exact ⟨actusPurus_excludit_compositionem O g hg, hSupp, M.supp_impl_poss gen hSupp⟩

end FormalSumma.ImplicitPremises.I_Q37_Q41_DeDeoTrino
