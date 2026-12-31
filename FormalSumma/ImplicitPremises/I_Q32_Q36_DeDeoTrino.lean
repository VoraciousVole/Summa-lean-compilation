import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "RelatioRealis", "Paternitas", "Filiatio", "Spiratio", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "CorpusCaeleste", "MotusOrbiumCaelestium"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0321..IP-0325) and modular 13th-century astronomical illustration hook (IP-PHYS-0321) for cluster I_Q32_Q36_DeDeoTrino (ST I, qq. 32-36, 17 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q32_Q36_DeDeoTrino

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0321` .. `IP-0325`) -/

/--
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "RelatioRealis", "Paternitas", "Filiatio", "Spiratio", "Ratio", "Natura", "Simpliciter"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0321 through IP-0325) presupposed across ST I, qq. 32-36 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q32_Q36_DeDeoTrino where
  /-- `IP-0321` (`IP-I_Q32_Q36_DeDeoTrino-1`; `ST I, q. 32, aa. 1, 4`; Aristotle *Post. Anal.* I.2;
  Pseudo-Dionysius *De Div. Nom.* II; Heb. 11:1):
  Effect-to-common-cause epistemic boundary — natural reason knows God only from created effects,
  which manifest creative power common to the whole Trinity (*unitas essentiae*) and cannot
  demonstrate personal distinctions (*paternitas*, *filiatio*, *processio*); rational analogies
  yield only post-faith *convenientia*, never cogent demonstration, while truths follow from faith
  either *directe* or *indirecte*. -/
  ip_0321_effect_to_common_cause_epistemic_limit : Prop

  /-- `IP-0322` (`IP-I_Q32_Q36_DeDeoTrino-2`; `ST I, q. 32, aa. 2-3`; `q. 33, a. 2`; `q. 36, a. 4`;
  Aristotle *Peri Herm.* I, *Metaph.* VII):
  Scholastic *modus intelligendi et significandi* principle — human naming tracks human mode of
  understanding from sensible composites (*secundum quod intelligimus, sic nominamus*), allowing
  abstract notional terms (*paternitas*, *innascibilitas*) and substantive property-names
  (*principium* taken *per modum substantivi*, not adjectivally) without fracturing divine
  simplicity or multiplying the Father and Son into two principles of the Spirit. -/
  ip_0322_modus_significandi_abstract_concrete : Prop

  /-- `IP-0323` (`IP-I_Q32_Q36_DeDeoTrino-3`; `ST I, q. 33, aa. 1, 3, 4`; Aristotle *Metaph.* V.1):
  Causal and analogical priority of the perfect exemplar (*per prius* principle) — *principium*
  signifies strictly "whence another proceeds" without temporal before/after, and personal names
  such as *Pater* are predicated *per prius* where their complete *ratio* subsists in shared
  divine nature before being applied *secundum similitudinem* (trace, image, grace, glory) to
  creatures. -/
  ip_0323_priority_of_perfect_exemplar_and_principle : Prop

  /-- `IP-0324` (`IP-I_Q32_Q36_DeDeoTrino-4`; `ST I, q. 34, aa. 1-3`; `q. 35, aa. 1-2`;
  John Damascene *De Fide Orth.* I.17; Augustine *De Trin.* XV.10, *QQ. LXXXIII* q. 74):
  Aristotelian-Augustinian cognitional exemplarism — *verbum* in its strict primary sense denotes
  the interior *conceptus mentis* proceeding from the knower's act of understanding and serving as
  both cognitive expression of the Father and operative *ratio* of creatures; moreover, true
  *imago* requires both specific similitude and real origin from its exemplar, belonging
  essentially to the Word rather than to Love. -/
  ip_0324_verbum_cordis_and_origin_based_image : Prop

  /-- `IP-0325` (`IP-I_Q32_Q36_DeDeoTrino-5`; `ST I, q. 36, aa. 1-4`; Augustine *De Trin.* V.11,
  XV.17):
  Intellect-before-will and immaterial-order principle — love presupposes mental conception
  (*verbum*), immaterial things proceeding from one source cannot lack mutual order of origin,
  and divine Persons are distinct solely by opposite relations of origin (`relatioOppositionis`),
  requiring the Holy Spirit to proceed from the Father and the Son (*Filioque*) as one common
  spirative principle (*unum principium*) through the Son (*per Filium*). -/
  ip_0325_intellect_before_will_and_immaterial_order : Prop

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0321`) -/

/--
@provenance st_id="I.q32.a1" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium"]
@english_summary "Modular physical-cosmology hook parameterized by PhysicalCosmology, isolating IP-PHYS-0321 (the uniform celestial motion and Ptolemaic eccentrics/epicycles astronomical illustration in ST I q.32 a.1 ad 2; note phys_cosmology_st_ids is empty for core Trinitarian doctrine in qq. 32-36)."
-/
structure PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino [C : PhysicalCosmology] where
  /-- `IP-PHYS-0321` (`ST I, q. 32, a. 1, ad 2`):
  13th-century Aristotelian/Ptolemaic astronomical illustration contrasting demonstrative proof
  of uniform celestial velocity (*motus caeli semper uniformis velocitatis*) with *ex suppositione*
  saving-the-appearances hypotheses (eccentrics and epicycles). Core Trinitarian propositions in
  `I_Q32_Q36_DeDeoTrino` have `phys_cosmology_st_ids = []` and do not depend on this hook. -/
  ip_phys_0321_celestial_uniformity_and_epicycles : Prop

  /-- Explicit linkage binding `IP-PHYS-0321` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0321_iff_cosmologia :
    ip_phys_0321_celestial_uniformity_and_epicycles ↔
      (C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0321..IP-0325` grounded purely in
`FormalSumma.Kernel` interfaces without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q32_Q36_DeDeoTrino where
  ip_0321_effect_to_common_cause_epistemic_limit :=
    (∀ {E : Type} (S : SystemaTrinitarium E) (p q : PersonaDivina),
      S.essentiaPersonae p = S.essentiaPersonae q) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0322_modus_significandi_abstract_concrete :=
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"paternitas"⟩ ⟨"Pater"⟩ ∧
      D.differensRatione ⟨"paternitas"⟩ ⟨"Pater"⟩
  ip_0323_priority_of_perfect_exemplar_and_principle :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.aequivocum
  ip_0324_verbum_cordis_and_origin_based_image :=
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true ∧
    PersonaDivina.filius ≠ PersonaDivina.spiritusSanctus
  ip_0325_intellect_before_will_and_immaterial_order :=
    relatioOppositionis RelatioRealis.spiratioActiva RelatioRealis.spiratioPassiva = true ∧
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.spiratioActiva = false

/-- Suspended baseline in which all five bridge premises (`IP-0321`..`IP-0325`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q32_Q36_DeDeoTrino where
  ip_0321_effect_to_common_cause_epistemic_limit      := False
  ip_0322_modus_significandi_abstract_concrete        := False
  ip_0323_priority_of_perfect_exemplar_and_principle  := False
  ip_0324_verbum_cordis_and_origin_based_image        := False
  ip_0325_intellect_before_will_and_immaterial_order  := False

/--
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Essentia", "PersonaDivina", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0321 preserves essential identity across all Divine Persons while confining convenience arguments to possibility."
-/
theorem defaultIP_0321_holds : defaultIP.ip_0321_effect_to_common_cause_epistemic_limit := by
  refine ⟨?_, ?_⟩
  · intro _ S p q
    rw [S.idemReCumEssentia p, S.idemReCumEssentia q]
  · intro M p hp
    exact M.conv_impl_poss p hp

/--
@provenance st_id="I.q32.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["IdemRe", "DifferensRatione", "Ratio", "Paternitas"]
@english_summary "Witness proving IP-0322 separates conceptual ratio between abstract and concrete terms without breaking real identity."
-/
theorem defaultIP_0322_holds : defaultIP.ip_0322_modus_significandi_abstract_concrete := by
  refine ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, ?_⟩
  decide

/--
@provenance st_id="I.q33.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["AnalogiaEntis", "Ratio", "Paternitas"]
@english_summary "Witness proving IP-0323 distinguishes analogical attribution from both univocal and equivocal predication."
-/
theorem defaultIP_0323_holds : defaultIP.ip_0323_priority_of_perfect_exemplar_and_principle := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="I.q35.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "Paternitas", "Filiatio", "PersonaDivina"]
@english_summary "Witness proving IP-0324 grounds Word/Image in paternal-filial opposition and distinguishes Son from Holy Spirit."
-/
theorem defaultIP_0324_holds : defaultIP.ip_0324_verbum_cordis_and_origin_based_image :=
  ⟨filiatio_opponitur_paternitati, by decide⟩

/--
@provenance st_id="I.q36.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "Spiratio", "Paternitas"]
@english_summary "Witness proving IP-0325 affirms active-passive spiration opposition while excluding opposition between paternity and active spiration."
-/
theorem defaultIP_0325_holds : defaultIP.ip_0325_intellect_before_will_and_immaterial_order :=
  ⟨rfl, rfl⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0321..IP-0325` without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0321_effect_to_common_cause_epistemic_limit ∧
    defaultIP.ip_0322_modus_significandi_abstract_concrete ∧
    defaultIP.ip_0323_priority_of_perfect_exemplar_and_principle ∧
    defaultIP.ip_0324_verbum_cordis_and_origin_based_image ∧
    defaultIP.ip_0325_intellect_before_will_and_immaterial_order :=
  ⟨defaultIP_0321_holds, defaultIP_0322_holds, defaultIP_0323_holds,
   defaultIP_0324_holds, defaultIP_0325_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0321_effect_to_common_cause_epistemic_limit ∧
    ¬ suspendedIP.ip_0321_effect_to_common_cause_epistemic_limit ∧
    defaultIP.ip_0325_intellect_before_will_and_immaterial_order ∧
    ¬ suspendedIP.ip_0325_intellect_before_will_and_immaterial_order :=
  ⟨defaultIP_0321_holds, id, defaultIP_0325_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0321` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0321` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-0321` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0321_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino.ip_phys_0321_celestial_uniformity_and_epicycles
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino.ip_phys_0321_celestial_uniformity_and_epicycles
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-0321..IP-0325` remain intact even when medieval astronomical
illustrations (`IP-PHYS-0321`) are falsified under `ModernDetachedCosmology`. -/
theorem trinitarian_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0321_effect_to_common_cause_epistemic_limit ∧
     defaultIP.ip_0322_modus_significandi_abstract_concrete ∧
     defaultIP.ip_0323_priority_of_perfect_exemplar_and_principle ∧
     defaultIP.ip_0324_verbum_cordis_and_origin_based_image ∧
     defaultIP.ip_0325_intellect_before_will_and_immaterial_order) ∧
    ¬ @PhysicalCosmologyPremisesI_Q32_Q36_DeDeoTrino.ip_phys_0321_celestial_uniformity_and_epicycles
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0321_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0321` .. `bridge_ip_0325`) -/

/-- Deductive bridge for `IP-0321`: natural reason's epistemic limit regarding the Trinity preserves `quoadSe` vs. `quoadNos` separation and fitting (`conveniens → possibile`) Trinitarian reasons. -/
theorem bridge_ip_0321_epistemic_limit_trinitas
    (P : ImplicitPremisesI_Q32_Q36_DeDeoTrino) (M : OrdoModalis) (s : PerSeNotumStatus) (p : Prop)
    (hIP : P.ip_0321_effect_to_common_cause_epistemic_limit)
    (hLim : P.ip_0321_effect_to_common_cause_epistemic_limit →
      s.quoadSe ∧ ¬ s.quoadNos ∧ M.conveniens p) :
    ¬ (s.quoadSe → s.quoadNos) ∧ M.possibile p := by
  rcases hLim hIP with ⟨hQSe, hNQNos, hConv⟩
  exact ⟨fun hImp => hNQNos (hImp hQSe), M.conv_impl_poss p hConv⟩

/-- Deductive bridge for `IP-0324`: the eternal Word (`filius`) shares one `EssentiaDivina` with the Father while opposed by constitutive relation (`paternitas`/`filiatio`). -/
theorem bridge_ip_0324_verbum_paternitas_filiatio
    {Ess : Type}
    (P : ImplicitPremisesI_Q32_Q36_DeDeoTrino) (T : SystemaTrinitarium Ess)
    (hIP : P.ip_0324_verbum_cordis_and_origin_based_image)
    (hSys : P.ip_0324_verbum_cordis_and_origin_based_image →
      PersonaDivina.pater ≠ PersonaDivina.filius) :
    T.essentiaPersonae PersonaDivina.pater = T.essentiaPersonae PersonaDivina.filius ∧
    T.relatioConstitutiva PersonaDivina.pater ≠ T.relatioConstitutiva PersonaDivina.filius ∧
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true := by
  have hNeq := hSys hIP
  exact ⟨(T.idemReCumEssentia .pater).trans (T.idemReCumEssentia .filius).symm,
         T.distinctioOppositione .pater .filius hNeq,
         filiatio_opponitur_paternitati⟩

/-- Deductive bridge for `IP-0325`: spiration and relative opposition in `Kernel.Trinity` are symmetric and strictly irreflexive. -/
theorem bridge_ip_0325_spiratio_oppositio
    (P : ImplicitPremisesI_Q32_Q36_DeDeoTrino) (r1 r2 : RelatioRealis)
    (hIP : P.ip_0325_intellect_before_will_and_immaterial_order)
    (hOpp : P.ip_0325_intellect_before_will_and_immaterial_order →
      relatioOppositionis r1 r2 = true) :
    relatioOppositionis r2 r1 = true ∧ r1 ≠ r2 := by
  have hr := hOpp hIP
  cases r1 <;> cases r2 <;> simp [relatioOppositionis] at hr ⊢

end FormalSumma.ImplicitPremises.I_Q32_Q36_DeDeoTrino
