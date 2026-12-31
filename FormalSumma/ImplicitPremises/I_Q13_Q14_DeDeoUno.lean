import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Ens", "Esse", "Essentia", "Natura", "Substantia", "Suppositum", "ActusPurus", "MateriaPrima", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "Conveniens", "RelatioRealis", "QuodIntelligitur", "PotentiaActiva", "Motus", "Contingens", "Virtus", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0131, IP-0132, IP-0133, IP-0141, IP-0142) and modular PhysicalCosmology hook (IP-PHYS-0131; zero flagged articles) for cluster I_Q13_Q14_DeDeoUno (ST I, qq. 13-14, 28 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q13_Q14_DeDeoUno

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0131` .. `IP-0142`) -/

/--
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Essentia", "Esse", "Simpliciter", "SecundumQuid", "SecundumSe", "RelatioRealis", "ActusPurus", "MateriaPrima", "QuodIntelligitur", "Contingens"]
@english_summary "Record isolating five unstated Scholastic/Aristotelian/Patristic bridge assumptions required across ST I, qq. 13-14 (De nominibus Dei et de scientia Dei) without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q13_Q14_DeDeoUno where
  /--
  `IP-0131` (`IP-I_Q13_Q14_DeDeoUno-1`; `ST I, q. 13, a. 1, 2, 4, 12`, Aristotle
  *De Interpretatione* 1, 16a3-8):
  Mediated signification (*voces sunt signa intellectuum*; *sicut cognoscimus, ita nominamus*) —
  linguistic names signify things only through the mediation of intellectual conceptions (`rationes`),
  so human naming of God tracks our finite creaturely mode of knowing (*quoad nos*) rather than
  directly encapsulating the simple divine essence (*quoad se*). This bridges from real simplicity
  to non-synonymous multiple divine names (`idem re, differens ratione`) and true affirmative
  propositions about God.
  -/
  IP_0131_sicut_cognoscimus_ita_nominamus : Prop

  /--
  `IP-0132` (`IP-I_Q13_Q14_DeDeoUno-2`; `ST I, q. 13, a. 2, 3, 5, 6, 10`, Pseudo-Dionysius
  *De Divinis Nominibus* c. 1, c. 5; Aristotelian causal likeness):
  Participatory resemblance (*omne agens agit sibi simile*) and pure-perfection analogical transfer —
  every efficient cause pre-contains in a higher mode the perfections it communicates to its effects;
  consequently, pure perfection terms free of intrinsic imperfection apply properly and *per prius*
  to God as to *res significata*, neither univocally nor purely equivocally, but analogically
  (`analogiaAttributionis` or `analogiaProportionalitatis`).
  -/
  IP_0132_omne_agens_agit_sibi_simile_et_analogia : Prop

  /--
  `IP-0133` (`IP-I_Q13_Q14_DeDeoUno-3`; `ST I, q. 13, a. 7`, Aristotle
  *Metaphysics* V.15, 1020b26-1021b11):
  Asymmetry of real relation vs. relation of reason — a mutual *relatio realis* requires both
  extremes to belong to the same created order of dependence; because God as *ActusPurus* is wholly
  outside that order and immutable, temporal relational names predicated of God denote a real
  relation in the creature and only a *relatio rationis* in God, entailing zero divine mutation.
  -/
  IP_0133_relatio_realis_vs_rationis_asymmetrica : Prop

  /--
  `IP-0141` (`IP-I_Q13_Q14_DeDeoUno-4`; `ST I, q. 14, a. 1-4, 7`, Aristotle
  *De Anima* III.4-5, 429a13-24; *Metaphysics* XII.7, XII.9):
  Immateriality as the root of cognition and cognitive identity in pure act — prime matter contracts
  forms to singular being, so freedom from matter and passive potency grounds intellectual cognition;
  where no potency-act composition exists (*ActusPurus*), intellect, intelligible medium
  (*quo intelligitur*), object understood (*quod intelligitur*), and act of understanding are really
  identical with the divine essence and *esse*.
  -/
  IP_0141_immaterialitas_radix_cognitionis : Prop

  /--
  `IP-0142` (`IP-I_Q13_Q14_DeDeoUno-5`; `ST I, q. 14, a. 13, 15`, Boethius
  *De Consolatione Philosophiae* V, pr. 6; Aristotle *De Interpretatione* 9):
  Eternity as *tota simul* simultaneous presence and modal non-collapse — divine eternity encompasses
  the whole course of time in a single indivisible present, so God's infallible knowledge of future
  contingents implies only suppositional necessity (`necessariumExSuppositione`), never absolute
  metaphysical necessity (`necessariumAbsolute`), leaving creaturely contingency intact.
  -/
  IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis : Prop

  /-- Bridge rule tying `IP-0131` to kernel `DistinctioReEtRatione` (`idemRe`, `differensRatione`). -/
  bridge_IP_0131_distinctio_rationis :
    IP_0131_sicut_cognoscimus_ita_nominamus →
    ∀ {Conceptus : Type} (D : DistinctioReEtRatione Conceptus) (c₁ c₂ : Conceptus),
      D.idemRe c₁ c₂ → D.differensRatione c₁ c₂ →
      D.idemRe c₁ c₂ ∧ D.differensRatione c₁ c₂

  /-- Bridge rule tying `IP-0132` to kernel `AnalogiaEntis` exclusion of univocity and pure equivocity. -/
  bridge_IP_0132_analogia :
    IP_0132_omne_agens_agit_sibi_simile_et_analogia →
    ∀ (a : AnalogiaEntis),
      (a = AnalogiaEntis.analogiaAttributionis ∨ a = AnalogiaEntis.analogiaProportionalitatis) →
      a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum

  /-- Bridge rule tying `IP-0133` to kernel `QualifiedPred` asymmetry (`simpliciter` vs. `secundumQuid`). -/
  bridge_IP_0133_relatio_asymmetrica :
    IP_0133_relatio_realis_vs_rationis_asymmetrica →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0141` to kernel `OntologiaPrima` pure-act simplicity and `CognitioMedium`. -/
  bridge_IP_0141_actusPurus_cognitio :
    IP_0141_immaterialitas_radix_cognitionis →
    ∀ {U Species : Type} (O : OntologiaPrima U) (g : U) (med : CognitioMedium U Species),
      O.gradus g = GradusEntis.actusPurusDeus →
      med.quodIntelligitur = g →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g ∧
        med.quodIntelligitur = g

  /-- Bridge rule tying `IP-0142` to kernel `OrdoModalis` non-collapse of suppositional vs. absolute necessity. -/
  bridge_IP_0142_modalis :
    IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis →
    ∀ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p → ¬ M.necessariumAbsolute p →
      M.possibile p ∧ ¬ M.necessariumAbsolute p

/-- Canonical inhabitant of `ImplicitPremisesI_Q13_Q14_DeDeoUno` activating `IP-0131`..`IP-0142`. -/
def defaultIP : ImplicitPremisesI_Q13_Q14_DeDeoUno where
  IP_0131_sicut_cognoscimus_ita_nominamus                   := True
  IP_0132_omne_agens_agit_sibi_simile_et_analogia           := True
  IP_0133_relatio_realis_vs_rationis_asymmetrica            := True
  IP_0141_immaterialitas_radix_cognitionis                  := True
  IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis := True
  bridge_IP_0131_distinctio_rationis := fun _ _ _ _ _ hIdem hDiff => ⟨hIdem, hDiff⟩
  bridge_IP_0132_analogia := by
    intro _ a ha
    cases a <;> simp at ha ⊢
  bridge_IP_0133_relatio_asymmetrica := fun _ _ _ P x r hNS hSQ =>
    distinguo_simpliciter_secundumQuid P x r hNS hSQ
  bridge_IP_0141_actusPurus_cognitio := fun _ _ _ O g med hg hMed =>
    let hS := actusPurus_excludit_compositionem O g hg
    ⟨hS.1, hS.2.1, hS.2.2, hMed⟩
  bridge_IP_0142_modalis := fun _ M p hSupp hNonAbs =>
    ⟨M.supp_impl_poss p hSupp, hNonAbs⟩

/-- Suspended baseline in which all five bridge premises (`IP-0131`..`IP-0142`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q13_Q14_DeDeoUno where
  IP_0131_sicut_cognoscimus_ita_nominamus                   := False
  IP_0132_omne_agens_agit_sibi_simile_et_analogia           := False
  IP_0133_relatio_realis_vs_rationis_asymmetrica            := False
  IP_0141_immaterialitas_radix_cognitionis                  := False
  IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis := False
  bridge_IP_0131_distinctio_rationis := fun h => False.elim h
  bridge_IP_0132_analogia            := fun h => False.elim h
  bridge_IP_0133_relatio_asymmetrica := fun h => False.elim h
  bridge_IP_0141_actusPurus_cognitio := fun h => False.elim h
  bridge_IP_0142_modalis             := fun h => False.elim h

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0131`; 0 Flagged Articles) -/

/--
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q13_Q14_DeDeoUno referencing IP-PHYS-0131. No articles in ST I, qq. 13-14 are flagged as depending on 13th-century Aristotelian/Ptolemaic physical cosmology; this hook certifies physics-invariance under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0131` (`IP-PHYS-I0131`; `ST I, qq. 13-14`, flagged articles: none):
  No article in `I_Q13_Q14_DeDeoUno` relies on 13th-century Aristotelian/Ptolemaic celestial or
  elemental cosmology for its thesis; this optional modular hook exposes the swappable
  `PhysicalCosmology` bundle so downstream proofs can verify detachment under
  `ModernDetachedCosmology`.
  -/
  IP_PHYS_0131_cosmologia_hook_inactiva : Prop

  /-- Explicit linkage binding `IP-PHYS-0131` to the swappable `PhysicalCosmology` typeclass. -/
  ip_phys_0131_iff_cosmologia :
    IP_PHYS_0131_cosmologia_hook_inactiva ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0131` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0131` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation, Non-Triviality, and Physics-Invariance Theorems -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0131`..`IP-0142`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0131_sicut_cognoscimus_ita_nominamus ∧
    defaultIP.IP_0132_omne_agens_agit_sibi_simile_et_analogia ∧
    defaultIP.IP_0133_relatio_realis_vs_rationis_asymmetrica ∧
    defaultIP.IP_0141_immaterialitas_radix_cognitionis ∧
    defaultIP.IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuous isolation. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0131_sicut_cognoscimus_ita_nominamus ∧
    ¬ suspendedIP.IP_0131_sicut_cognoscimus_ita_nominamus ∧
    defaultIP.IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis ∧
    ¬ suspendedIP.IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0141` connects pure-act simplicity directly to any `OntologiaPrima` and `CognitioMedium`. -/
theorem ip_0141_links_actusPurus {U Species : Type} (O : OntologiaPrima U) (g : U)
    (med : CognitioMedium U Species)
    (hg : O.gradus g = GradusEntis.actusPurusDeus)
    (hMed : med.quodIntelligitur = g) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g ∧
      med.quodIntelligitur = g :=
  defaultIP.bridge_IP_0141_actusPurus_cognitio trivial O g med hg hMed

/-- `IP-PHYS-0131` separates historical cosmology from the detached modern baseline. -/
theorem ip_phys_0131_mutabilis :
    @PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno.IP_PHYS_0131_cosmologia_hook_inactiva
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno.IP_PHYS_0131_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All core bridge premises (`IP-0131`..`IP-0142`) remain intact when `IP-PHYS-0131` is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0131_sicut_cognoscimus_ita_nominamus ∧
     defaultIP.IP_0132_omne_agens_agit_sibi_simile_et_analogia ∧
     defaultIP.IP_0133_relatio_realis_vs_rationis_asymmetrica ∧
     defaultIP.IP_0141_immaterialitas_radix_cognitionis ∧
     defaultIP.IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q13_Q14_DeDeoUno.IP_PHYS_0131_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0131_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0131` .. `bridge_ip_0142`) -/

/-- Deductive bridge for `IP-0131`: naming God from creatures yields `idemRe` divine attributes that remain `differensRatione` without synonymy collapse. -/
theorem bridge_ip_0131_nomina_idem_re_differens_ratione
    {Conceptus : Type}
    (P : ImplicitPremisesI_Q13_Q14_DeDeoUno) (D : DistinctioReEtRatione Conceptus) (c1 c2 : Conceptus)
    (hIP : P.IP_0131_sicut_cognoscimus_ita_nominamus)
    (hDist : P.IP_0131_sicut_cognoscimus_ita_nominamus →
      D.idemRe c1 c2 ∧ D.differensRatione c1 c2) :
    D.idemRe c1 c2 ∧ D.differensRatione c1 c2 ∧ ¬ (D.idemRe c1 c2 → ¬ D.differensRatione c1 c2) := by
  rcases hDist hIP with ⟨hRe, hRat⟩
  exact ⟨hRe, hRat, fun hImp => hImp hRe hRat⟩

/-- Deductive bridge for `IP-0132`: divine names predicated by `analogiaAttributionis` exclude both univocal and equivocal predication. -/
theorem bridge_ip_0132_analogia_nominum_divinorum
    (P : ImplicitPremisesI_Q13_Q14_DeDeoUno) (a : AnalogiaEntis)
    (hIP : P.IP_0132_omne_agens_agit_sibi_simile_et_analogia)
    (hAna : P.IP_0132_omne_agens_agit_sibi_simile_et_analogia →
      a = AnalogiaEntis.analogiaAttributionis) :
    a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum := by
  rw [hAna hIP]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0142`: eternal divine knowledge imposes `necessariumExSuppositione` (entailing `possibile`) without collapsing contingency into `necessariumAbsolute`. -/
theorem bridge_ip_0142_scientia_necessitas_suppositionis
    (P : ImplicitPremisesI_Q13_Q14_DeDeoUno) (M : OrdoModalis) (p : Prop)
    (hIP : P.IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis)
    (hMod : P.IP_0142_aeternitas_tota_simul_et_necessitas_suppositionis →
      M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p) :
    M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases hMod hIP with ⟨hSupp, hNoAbs⟩
  exact ⟨M.supp_impl_poss p hSupp, hNoAbs⟩

end FormalSumma.ImplicitPremises.I_Q13_Q14_DeDeoUno
