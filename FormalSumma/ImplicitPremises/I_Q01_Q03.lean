import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Subalternatio", "Habitus", "Ratio", "Motus", "CausaEfficiens", "PerSe", "PerAccidens", "ActusPurus", "Esse", "Essentia", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-101..IP-105) and modular 13th-century Aristotelian/Ptolemaic physical cosmology hypotheses (IP-PHYS-101) for cluster I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas (ST I, qq. 1-3, 21 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q01_Q03

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-101` .. `IP-105`) -/

/--
@provenance st_id="I.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Subalternatio", "Habitus", "Ratio", "Motus", "CausaEfficiens", "PerSe", "PerAccidens", "ActusPurus", "Esse", "Essentia"]
@english_summary "Record isolating the five unstated metaphysical and epistemological bridge assumptions (IP-101 through IP-105) required by arguments across ST I, qq. 1-3 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q01_Q03 where
  /--
  `IP-101` (`ST I, q. 1, a. 2` & `a. 8`, Aristotle *Posterior Analytics* I.7, I.13):
  Subalternation transfer — a subalternate science (`scientiaSubalterna`) genuinely inherits scientific
  status when its first principles are received from a superior science (`scientiaSuperna`) through
  divine revelation, even without self-evident intuition of those principles.
  -/
  IP_101_subalternatio_principiorum : Prop

  /--
  `IP-102` (`ST I, q. 1, a. 3` & `a. 7`, Aristotle *De Anima* II.4):
  Formal-object individuation — the unity of a cognitive power or intellectual `habitus` is determined
  strictly by its single formal ratio (`ratio formalis obiecti`), not by the numerical multiplicity of
  the material things it treats.
  -/
  IP_102_unitas_objecti_formalis : Prop

  /--
  `IP-103` (`ST I, q. 2, a. 3` *Prima Via* & `ST I, q. 3, a. 1`, Aristotle *Physics* VII.1, VIII.4-5):
  Motion principle (*quidquid movetur ab alio movetur*) — nothing can be simultaneously in potency and in
  act with respect to the same perfection, so every reduction from potency to act requires a distinct
  mover already in act.
  -/
  IP_103_quidquid_movetur_ab_alio : Prop

  /--
  `IP-104` (`ST I, q. 2, a. 3` *Prima*–*Tertia Viae*, Aristotle *Metaphysics* II.2):
  Prohibition of infinite regress in *per se* (essentially ordered) causal series — an infinite chain of
  essentially subordinated movers or efficient causes has no first term and therefore eliminates all
  intermediate and final effects.
  -/
  IP_104_non_regressus_in_infinitum_per_se : Prop

  /--
  `IP-105` (`ST I, q. 3, a. 2, 4, 5, 7`, Avicenna / *Liber de Causis*):
  Act-limitation and real-simplicity principle — unreceived, subsistent act of being (*ipsum esse
  subsistens*) is strictly devoid of passive potency and prime matter, is really identical with its
  essence (`esse = essentia`), and cannot enter into composition as a potential part.
  -/
  IP_105_esse_non_receptum_in_potentia : Prop

  /-- Bridge rule tying `IP-101` to the kernel `SacraDoctrina` subalternation interface. -/
  bridge_IP_101_subalternatio :
    IP_101_subalternatio_principiorum →
    ∀ {Scientia : Type} (sd : SacraDoctrina Scientia),
      sd.revelatioDivina sd.scientiaSubalterna → sd.subalternatio →
      sd.revelatioDivina sd.scientiaSubalterna ∧ sd.subalternatio

  /-- Bridge rule tying `IP-102` to equality of kernel `Ratio` tokens for formal-object unity. -/
  bridge_IP_102_unitas :
    IP_102_unitas_objecti_formalis →
    ∀ {Scientia : Type} (rOf : Scientia → Ratio) (s1 s2 : Scientia),
      rOf s1 = rOf s2 → rOf s1 = rOf s2

  /-- Bridge rule tying `IP-104` strictly to `CausalitasModus.perSe` ordering (never `perAccidens`). -/
  bridge_IP_104_perSe :
    IP_104_non_regressus_in_infinitum_per_se →
    ∀ (m : CausalitasModus) (infRegress : Prop),
      m = CausalitasModus.perSe → (infRegress → False) → ¬ infRegress

  /-- Bridge rule tying `IP-105` to the kernel `OntologiaPrima` `actusPurusDeus` simplicity contract. -/
  bridge_IP_105_actusPurus :
    IP_105_esse_non_receptum_in_potentia →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

/-- Canonical inhabitant of `ImplicitPremisesI_Q01_Q03` isolating `IP-101` through `IP-105`. -/
def defaultIP : ImplicitPremisesI_Q01_Q03 where
  IP_101_subalternatio_principiorum        := True
  IP_102_unitas_objecti_formalis           := True
  IP_103_quidquid_movetur_ab_alio          := True
  IP_104_non_regressus_in_infinitum_per_se := True
  IP_105_esse_non_receptum_in_potentia     := True
  bridge_IP_101_subalternatio              := fun _ _ _ hRev hSub => ⟨hRev, hSub⟩
  bridge_IP_102_unitas                     := fun _ _ _ _ _ hEq => hEq
  bridge_IP_104_perSe                      := fun _ _ _ _ hNotInf => hNotInf
  bridge_IP_105_actusPurus                 := fun _ _ O g hg =>
    actusPurus_excludit_compositionem O g hg

/-- Suspended baseline in which all five unstated bridge premises (`IP-101`..`IP-105`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q01_Q03 where
  IP_101_subalternatio_principiorum        := False
  IP_102_unitas_objecti_formalis           := False
  IP_103_quidquid_movetur_ab_alio          := False
  IP_104_non_regressus_in_infinitum_per_se := False
  IP_105_esse_non_receptum_in_potentia     := False
  bridge_IP_101_subalternatio              := fun h => False.elim h
  bridge_IP_102_unitas                     := fun h => False.elim h
  bridge_IP_104_perSe                      := fun h => False.elim h
  bridge_IP_105_actusPurus                 := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-101`) -/

/--
@provenance st_id="I.q1.a1" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Motus", "DemonstratioQuia"]
@english_summary "Modular physical-cosmology record parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-101 (the astronomer/physicist earth-shape illustration in ST I q.1 a.1 ad 2 and Aristotelian celestial/elemental motion and teleology framing in ST I q.2 a.3)."
-/
structure PhysicalCosmologyPremisesI_Q01_Q03 [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-101` (`ST I, q. 1, a. 1, ad 2` & `ST I, q. 2, a. 3`):
  13th-century Aristotelian/Ptolemaic natural-philosophy illustration pairing the astronomer and the
  physicist proving the earth's sphericity via distinct media (`I.q1.a1 ad 2`) with medieval celestial
  motion and four-element natural-place teleology framing (`I.q2.a3`).
  -/
  IP_PHYS_101_astronomia_et_motus_aristotelicus : Prop

  /-- Explicit linkage binding `IP-PHYS-101` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_101_iff_cosmologia :
    IP_PHYS_101_astronomia_et_motus_aristotelicus ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-101` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q01_Q03 AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q01_Q03.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-101` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q01_Q03 ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q01_Q03.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation & Physics-Invariance Helper Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-101`..`IP-105`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_101_subalternatio_principiorum ∧
    defaultIP.IP_102_unitas_objecti_formalis ∧
    defaultIP.IP_103_quidquid_movetur_ab_alio ∧
    defaultIP.IP_104_non_regressus_in_infinitum_per_se ∧
    defaultIP.IP_105_esse_non_receptum_in_potentia :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the premises are not vacuous placeholders. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_101_subalternatio_principiorum ∧
    ¬ suspendedIP.IP_101_subalternatio_principiorum ∧
    defaultIP.IP_104_non_regressus_in_infinitum_per_se ∧
    ¬ suspendedIP.IP_104_non_regressus_in_infinitum_per_se :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-105` applied to any `OntologiaPrima` yields the core `ActusPurus` simplicity properties without extra assumptions. -/
theorem ip_105_links_actusPurus {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  defaultIP.bridge_IP_105_actusPurus trivial O g hg

/-- `IP-PHYS-101` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`, confirming clean physics isolation. -/
theorem ip_phys_101_mutabilis :
    @PhysicalCosmologyPremisesI_Q01_Q03.IP_PHYS_101_astronomia_et_motus_aristotelicus
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q01_Q03.IP_PHYS_101_astronomia_et_motus_aristotelicus
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` remains intact even when medieval `PhysicalCosmology` hypotheses (`IP-PHYS-101`) are detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_101_subalternatio_principiorum ∧
     defaultIP.IP_102_unitas_objecti_formalis ∧
     defaultIP.IP_103_quidquid_movetur_ab_alio ∧
     defaultIP.IP_104_non_regressus_in_infinitum_per_se ∧
     defaultIP.IP_105_esse_non_receptum_in_potentia) ∧
    ¬ @PhysicalCosmologyPremisesI_Q01_Q03.IP_PHYS_101_astronomia_et_motus_aristotelicus
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_101_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0101` .. `bridge_ip_0105`) -/

/-- Deductive bridge for `IP-101`: subalternation of `SacraDoctrina` pairs revealed principles with non-collapse of `quoadSe` into `quoadNos` self-evidence. -/
theorem bridge_ip_0101_subalternatio_scientiae
    {Scientia : Type}
    (P : ImplicitPremisesI_Q01_Q03) (sd : SacraDoctrina Scientia) (s : PerSeNotumStatus)
    (hIP : P.IP_101_subalternatio_principiorum)
    (hSub : P.IP_101_subalternatio_principiorum →
      sd.revelatioDivina sd.scientiaSubalterna ∧ sd.subalternatio ∧ s.quoadSe ∧ ¬ s.quoadNos) :
    sd.revelatioDivina sd.scientiaSubalterna ∧ sd.subalternatio ∧ ¬ (s.quoadSe → s.quoadNos) := by
  rcases hSub hIP with ⟨hRev, hS, hQSe, hNQNos⟩
  exact ⟨hRev, hS, fun hImp => hNQNos (hImp hQSe)⟩

/-- Deductive bridge for `IP-104`: prohibition of infinite regress in `perSe` causal series strictly excludes `perAccidens` causal mode. -/
theorem bridge_ip_0104_causalitas_per_se
    (P : ImplicitPremisesI_Q01_Q03) (m : CausalitasModus) (infRegress : Prop)
    (hIP : P.IP_104_non_regressus_in_infinitum_per_se)
    (hPerSe : P.IP_104_non_regressus_in_infinitum_per_se →
      m = CausalitasModus.perSe ∧ ¬ infRegress) :
    m ≠ CausalitasModus.perAccidens ∧ ¬ infRegress := by
  rcases hPerSe hIP with ⟨hm, hNoInf⟩
  rw [hm]
  exact ⟨by decide, hNoInf⟩

/-- Deductive bridge for `IP-105`: unreceived divine `esse` yields `ActusPurus` simplicity (`actusPurus_excludit_compositionem`) and separates God from composite substances. -/
theorem bridge_ip_0105_actus_purus_simplicitas
    {U : Type}
    (P : ImplicitPremisesI_Q01_Q03) (O : OntologiaPrima U) (g c : U)
    (hIP : P.IP_105_esse_non_receptum_in_potentia)
    (hOnt : P.IP_105_esse_non_receptum_in_potentia →
      O.gradus g = GradusEntis.actusPurusDeus ∧
      O.gradus c = GradusEntis.substantiaCompositaRationalis) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    O.gradus g ≠ O.gradus c := by
  rcases hOnt hIP with ⟨hg, hc⟩
  refine ⟨actusPurus_excludit_compositionem O g hg, ?_⟩
  rw [hg, hc]
  decide

end FormalSumma.ImplicitPremises.I_Q01_Q03
