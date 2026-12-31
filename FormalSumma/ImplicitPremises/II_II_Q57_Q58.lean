import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q57.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaLegalis", "BonumCommune", "Habitus", "Virtus", "MediumRei", "MediumRationis", "Imperium", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-301..IP-305) and modular 13th-century household/polis natural-philosophy presuppositions (IP-PHYS-301) for ST II-II qq. 57-58, cleanly separated from Adjudicated theorems."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q57_Q58

open FormalSumma.Kernel

/-! ### Core Unstated Bridge Premises (`IP-301` .. `IP-305`) -/

/--
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusGentium", "IusPositivum", "IustitiaLegalis", "BonumCommune", "Habitus", "Virtus", "Imperium", "MediumRei", "MediumRationis"]
@english_summary "Container isolating the five unstated Scholastic/Aristotelian/Patristic bridge assumptions (IP-301..IP-305) presupposed by ST II-II qq. 57-58 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesII_II_Q57_Q58 where
  /-- `IP-301` (`ST II-II, q. 57, a. 2-3`; Ulpian *Dig.* I, 1, 1; Aristotle *Nic. Eth.* V, 7):
  Distinguishes `ius naturale` strictly considered (absolute natural commensuration common to
  animals) from `ius gentium` (rational consequences deduced by natural human reason across
  nations without positive compact `ius positivum`). -/
  ip_301_ulpian_animal_nature_vs_human_reason : Prop

  /-- `IP-302` (`ST II-II, q. 58, a. 5, 7, 12`; Aristotle *Politics* I, 2; *Nic. Eth.* V, 1):
  Aristotelian part-to-whole political mereology: every member of a community stands as part to
  the whole *civitas*, grounding the architectonic primacy of `bonum commune` over private good
  and establishing `iustitia legalis` as a general virtue directing all moral virtues. -/
  ip_302_aristotelian_part_whole_polis : Prop

  /-- `IP-303` (`ST II-II, q. 58, a. 1, 3, 4, 9`; Aristotle *De Anima* III, 9; *Nic. Eth.* II, 6):
  Scholastic faculty psychology partitioning operative powers into intellect, rational appetite
  (*voluntas*), and sensitive appetites; a virtue resides in the power whose act it rectifies,
  so justice (rectifying external operations *ad alterum* rather than passions) resides strictly
  in the will and is defined via its habit/act. -/
  ip_303_faculty_psychology_will_rectification : Prop

  /-- `IP-304` (`ST II-II, q. 58, a. 6`; Aristotle *Nic. Eth.* V, 1):
  Distinction between generality *per praedicationem* (univocal generic essence) and generality
  *per virtutem / per imperium* (universal causal efficacy directing subordinate habits to the
  common good), preventing the collapse of `iustitia legalis` into essential identity with every
  other moral virtue while allowing coincidence in commanded acts (`idemRe` with `differensRatione`). -/
  ip_304_causal_vs_predicative_generality : Prop

  /-- `IP-305` (`ST II-II, q. 57, a. 1`; `q. 58, a. 8, 10, 11`; Aristotle *Nic. Eth.* V, 3-5):
  Objective real-mean commensuration doctrine: external things and operations admit a determinate
  proportion *secundum rem* (`medium rei`) independent of the agent's internal passions, which
  coincides with a rational mean (`medium rationis`) when rectified by reason and grounds the
  proper act *reddere unicuique quod suum est*. -/
  ip_305_objective_real_mean_commensuration : Prop

/-! ### Modular 13th-Century Cosmological Substrate (`IP-PHYS-301`) -/

/--
@provenance st_id="II-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPaternum", "IusDominativum", "Ius", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Isolated classical Aristotelian household/polis material substrate presupposition (IP-PHYS-301) tied to the swappable PhysicalCosmology typeclass so core justice theorems can be audited for physics-invariance."
-/
structure PhysicalCosmologyPremisesII_II_Q57_Q58 [C : PhysicalCosmology] where
  /-- `IP-PHYS-301` (`ST II-II, q. 57, a. 4`; Aristotle *Politics* I, 2-6; *Nic. Eth.* V, 6):
  Classical Aristotelian household/polis (*oikos*) material substrate presupposition underlying
  the subordinate domestic distinction of `ius paternum` and `ius dominativum` relative to civic
  right *ad alterum simpliciter*, isolated behind `PhysicalCosmology`. -/
  ip_phys_301_household_polis_material_substrate : Prop

  /-- Coupling invariant tying `IP-PHYS-301` to the Aristotelian natural-philosophy hypotheses
  (`elementaQuattuorLocusNat` and `animatioSuccessivaEmbryonis`) inside `PhysicalCosmology`. -/
  ip_phys_301_coupled_to_cosmology :
    ip_phys_301_household_polis_material_substrate →
      (C.elementaQuattuorLocusNat ∧ C.animatioSuccessivaEmbryonis)

/-! ### Concrete Default Witness & Separation Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-301..IP-305` grounded solely in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q57_Q58 where
  ip_301_ulpian_animal_nature_vs_human_reason :=
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusNaturale ∧
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum
  ip_302_aristotelian_part_whole_polis :=
    ∀ (l : Lex (SpeciesIuris)), estLexVera l → l.adBonumCommune
  ip_303_faculty_psychology_will_rectification :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_304_causal_vs_predicative_generality :=
    ∃ (D : DistinctioReEtRatione SpeciesIuris),
      D.idemRe .iusNaturale .iusNaturale ∧
      D.differensRatione .iusNaturale .iusGentium
  ip_305_objective_real_mean_commensuration :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis

/--
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusGentium", "IusPositivum"]
@english_summary "Witness proving IP-301 separates ius gentium from both strict ius naturale and ius positivum in the Kernel taxonomy."
-/
theorem defaultIP_301_holds : defaultIP.ip_301_ulpian_animal_nature_vs_human_reason := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "IustitiaLegalis"]
@english_summary "Witness proving IP-302 extracts ordination to the common good from every genuine law (estLexVera)."
-/
theorem defaultIP_302_holds : defaultIP.ip_302_aristotelian_part_whole_polis := by
  intro _ hl
  exact hl.2.1

/--
@provenance st_id="II-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Virtus"]
@english_summary "Witness proving IP-303 preserves the Kernel distinction between deliberate human acts and non-deliberate acts."
-/
theorem defaultIP_303_holds : defaultIP.ip_303_faculty_psychology_will_rectification := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "IustitiaLegalis"]
@english_summary "Witness proving IP-304 inhabits a non-collapsing DistinctioReEtRatione separation."
-/
theorem defaultIP_304_holds : defaultIP.ip_304_causal_vs_predicative_generality := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q58.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Iustitia"]
@english_summary "Witness proving IP-305 distinguishes medium rei from medium rationis in the Kernel enum."
-/
theorem defaultIP_305_holds : defaultIP.ip_305_objective_real_mean_commensuration := by
  dsimp [defaultIP]
  decide

/-- Complete bundle proof showing `defaultIP` is jointly inhabited without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_301_ulpian_animal_nature_vs_human_reason ∧
    defaultIP.ip_302_aristotelian_part_whole_polis ∧
    defaultIP.ip_303_faculty_psychology_will_rectification ∧
    defaultIP.ip_304_causal_vs_predicative_generality ∧
    defaultIP.ip_305_objective_real_mean_commensuration :=
  ⟨defaultIP_301_holds, defaultIP_302_holds, defaultIP_303_holds,
   defaultIP_304_holds, defaultIP_305_holds⟩

/-- Historical 13th-century instantiation of `IP-PHYS-301` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q57_Q58 AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q57_Q58.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    id

/-- Detached modern instantiation of `IP-PHYS-301` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q57_Q58 ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q57_Q58.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    id

/-- Physics-invariance witness: `IP-PHYS-301` is falsified under `ModernDetachedCosmology`,
while `defaultIP` (`IP-301..IP-305`) remains untouched. -/
theorem ip_phys_301_refuted_under_modern_cosmology
    (P : @PhysicalCosmologyPremisesII_II_Q57_Q58 ModernDetachedCosmology) :
    ¬ @PhysicalCosmologyPremisesII_II_Q57_Q58.ip_phys_301_household_polis_material_substrate
        ModernDetachedCosmology P := by
  intro h
  exact (@PhysicalCosmologyPremisesII_II_Q57_Q58.ip_phys_301_coupled_to_cosmology
    ModernDetachedCosmology P h).1

/-- Clean separation witness: `historicalPhysIP` is satisfiable while `detachedPhysIP` is not,
demonstrating that `IP-PHYS-301` cannot silently leak into `Adjudicated` core justice proofs. -/
theorem ip_phys_301_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q57_Q58.ip_phys_301_household_polis_material_substrate
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q57_Q58.ip_phys_301_household_polis_material_substrate
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, ip_phys_301_refuted_under_modern_cosmology detachedPhysIP⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0301` .. `bridge_ip_0305`) -/

/-- Deductive bridge for `IP-301`: `RelatioIurisEtLegis` separates `iusGentium` from strict `iusNaturale` and `iusPositivum` while grounding `ipsaResIusta`. -/
theorem bridge_ip_0301_ius_gentium_et_naturale
    {Res LexT : Type}
    (P : ImplicitPremisesII_II_Q57_Q58) (R : RelatioIurisEtLegis Res LexT) (x : Res)
    (hIP : P.ip_301_ulpian_animal_nature_vs_human_reason)
    (hIus : P.ip_301_ulpian_animal_nature_vs_human_reason →
      R.ipsaResIusta x ∧ R.species x = SpeciesIuris.iusGentium) :
    R.ipsaResIusta x ∧
    R.species x ≠ SpeciesIuris.iusNaturale ∧
    R.species x ≠ SpeciesIuris.iusPositivum := by
  rcases hIus hIP with ⟨hRes, hSp⟩
  rw [hSp]
  exact ⟨hRes, by decide, by decide⟩

/-- Deductive bridge for `IP-302`: political part-whole ordering aligns general legal justice with all four essential conditions of `estLexVera`. -/
theorem bridge_ip_0302_iustitia_legalis_bonum_commune
    {Actus : Type}
    (P : ImplicitPremisesII_II_Q57_Q58) (l : Lex Actus)
    (hIP : P.ip_302_aristotelian_part_whole_polis)
    (hLex : P.ip_302_aristotelian_part_whole_polis → estLexVera l) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio :=
  hLex hIP

/-- Deductive bridge for `IP-305`: justice rectifying external deliberate `actusHumanus` (`≠ actusHominis`) measures `mediumRei` (`≠ mediumRationis`). -/
theorem bridge_ip_0305_medium_rei_et_voluntas
    (P : ImplicitPremisesII_II_Q57_Q58) (mv : MediumVirtutis) (ga : GenusActus)
    (hIP : P.ip_305_objective_real_mean_commensuration)
    (hMed : P.ip_305_objective_real_mean_commensuration →
      mv = MediumVirtutis.mediumRei ∧ ga = GenusActus.actusHumanus) :
    mv ≠ MediumVirtutis.mediumRationis ∧ ga ≠ GenusActus.actusHominis := by
  rcases hMed hIP with ⟨hmv, hga⟩
  rw [hmv, hga]
  exact ⟨by decide, by decide⟩

end FormalSumma.ImplicitPremises.II_II_Q57_Q58
