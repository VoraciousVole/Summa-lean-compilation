import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Consilium", "Habitus", "Virtus", "Esse", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis", "Providentia", "Sollicitudo"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0471..IP-0475) with deductive bridge theorems (bridge_ip_0471..bridge_ip_0475) and an optional non-flagged cosmological audit slot (IP-PHYS-0471) for ST II-II qq. 47-49 (De Prudentia)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia

open FormalSumma.Kernel

/-! ### Core Unstated Bridge Premises (`IP-0471` .. `IP-0475`) -/

/--
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Consilium", "Habitus", "Virtus", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0471..IP-0475) and their Kernel bridge rules presupposed across ST II-II qq. 47-49 independently of PhysicalCosmology."
-/
structure ImplicitPremisesII_II_Q47_Q49_DePrudentia where
  /-- `IP-0471` (`ST II-II, q. 47, aa. 1-3, 15`; Aristotle *Nic. Eth.* VI, 5, 7-8; *De Anima* III, 3, 10):
  Practical-syllogism and faculty-bridge premise separating deliberate *actus humanus* from
  *actus hominis* and *per se nota quoad se* principles (*synderesis*) from contingent singulars. -/
  ip_0471_practical_syllogism_singular_bridge : Prop

  /-- `IP-0472` (`ST II-II, q. 47, aa. 4-7, 16`; Aristotle *Nic. Eth.* II, 6; VI, 5, 12-13):
  Rectified-appetite and end-means teleological division separating *medium rationis* from
  *medium rei* and *per se* destruction by passion from *per accidens* hindrance by forgetfulness. -/
  ip_0472_rectified_appetite_and_end_means_division : Prop

  /-- `IP-0473` (`ST II-II, q. 47, aa. 5, 10-12`; Aristotle *Nic. Eth.* VI, 8; *Politics* I, 2; III, 4):
  Formal-object specification and Aristotelian household/polis hierarchy of ends (*bonum proprium*,
  *bonum domesticum*, *bonum commune*). -/
  ip_0473_formal_object_and_polis_end_hierarchy : Prop

  /-- `IP-0474` (`ST II-II, q. 47, aa. 13-14`; Aristotle *Nic. Eth.* VI, 12-13; Augustine *De Trin.* VI, 4):
  Connection of virtues (*connexio virtutum*) through charity and infused (*simpliciter*) vs.
  acquired temporal (*secundum quid*) prudence. -/
  ip_0474_connexio_virtutum_and_infused_prudence : Prop

  /-- `IP-0475` (`ST II-II, q. 48, a. 1`; `q. 49, aa. 1-8`; Cicero *De Invent.* II, 53; Macrobius *In Somn. Scip.* I, 8):
  Tripartite virtue-part taxonomy (*ex convenientia*, not absolute necessity) and contingency
  induction from retained experience and instruction. -/
  ip_0475_tripartite_parts_and_contingency_experience : Prop

  /-- Structural bridge projection for `IP-0471`. -/
  rule_ip_0471 :
    ip_0471_practical_syllogism_singular_bridge →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos)

  /-- Structural bridge projection for `IP-0472`. -/
  rule_ip_0472 :
    ip_0472_rectified_appetite_and_end_means_division →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Structural bridge projection for `IP-0473`. -/
  rule_ip_0473 :
    ip_0473_formal_object_and_polis_end_hierarchy →
    (∀ (l : Lex Ratio), estLexVera l → l.adBonumCommune) ∧
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y

  /-- Structural bridge projection for `IP-0474`. -/
  rule_ip_0474 :
    ip_0474_connexio_virtutum_and_infused_prudence →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Structural bridge projection for `IP-0475`. -/
  rule_ip_0475 :
    ip_0475_tripartite_parts_and_contingency_experience →
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

/-! ### Deductive Bridge Theorems (`bridge_ip_0471_*` .. `bridge_ip_0475_*`) -/

/-- Deductive bridge rule `IP-0471`: derives `actusHumanus ≠ actusHominis`, `quoadSe` vs `quoadNos`
    non-collapse, and `simpliciter` vs `secundumQuid` faculty qualification. -/
theorem bridge_ip_0471_syllogismus_practicus
    (ip : ImplicitPremisesII_II_Q47_Q49_DePrudentia)
    (h : ip.ip_0471_practical_syllogism_singular_bridge) :
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) :=
  ip.rule_ip_0471 h

/-- Deductive bridge rule `IP-0472`: derives `mediumRationis ≠ mediumRei` and `perSe ≠ perAccidens`
    causality separation for rectified-appetite preservation vs. passion corruption. -/
theorem bridge_ip_0472_appetitus_et_medium_rationis
    (ip : ImplicitPremisesII_II_Q47_Q49_DePrudentia)
    (h : ip.ip_0472_rectified_appetite_and_end_means_division) :
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens :=
  ip.rule_ip_0472 h

/-- Deductive bridge rule `IP-0473`: derives common-good ordination of true law and preserves
    conceptual distinction (`differensRatione`) across the hierarchy of domestic/civic ends. -/
theorem bridge_ip_0473_hierarchia_finium_politicorum
    (ip : ImplicitPremisesII_II_Q47_Q49_DePrudentia)
    (h : ip.ip_0473_formal_object_and_polis_end_hierarchy) :
    (∀ (l : Lex Ratio), estLexVera l → l.adBonumCommune) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) :=
  ip.rule_ip_0473 h

/-- Deductive bridge rule `IP-0474`: derives wayfarer vs. blessed status separation and
    `QualifiedPred` *distinguo* non-collapse for sinners and infused vs. acquired prudence. -/
theorem bridge_ip_0474_connexio_caritatis_et_prudentia_infusa
    (ip : ImplicitPremisesII_II_Q47_Q49_DePrudentia)
    (h : ip.ip_0474_connexio_virtutum_and_infused_prudence) :
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) :=
  ip.rule_ip_0474 h

/-- Deductive bridge rule `IP-0475`: derives fittingness-to-possibility (`conveniens → possibile`)
    and non-collapse of fittingness into absolute necessity for the tripartite part assignment. -/
theorem bridge_ip_0475_partes_convenientia_et_experientia
    (ip : ImplicitPremisesII_II_Q47_Q49_DePrudentia)
    (h : ip.ip_0475_tripartite_parts_and_contingency_experience) :
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ip.rule_ip_0475 h

/-! ### Non-Flagged Cosmological Audit Slot (`IP-PHYS-0471`) -/

/--
@provenance st_id="II-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Contingentia", "Singularia", "CorpusCaeleste", "ElementumQuattuor", "Natura"]
@english_summary "Optional cosmological audit slot (IP-PHYS-0471). Zero articles in II_II_Q47_Q49_DePrudentia are flagged for PhysicalCosmology; isolates historical sublunary/celestial contrast behind PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia [C : PhysicalCosmology] where
  ip_phys_0471_sublunary_contingency_contrast : Prop
  ip_phys_0471_coupled_to_cosmology :
    ip_phys_0471_sublunary_contingency_contrast →
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Concrete Default Witness, Suspended Baseline & Separation Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0471..IP-0475` grounded purely in `FormalSumma.Kernel`. -/
def defaultIP : ImplicitPremisesII_II_Q47_Q49_DePrudentia where
  ip_0471_practical_syllogism_singular_bridge :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos
  ip_0472_rectified_appetite_and_end_means_division :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0473_formal_object_and_polis_end_hierarchy :=
    (∀ (l : Lex Ratio), estLexVera l → l.adBonumCommune) ∧
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y
  ip_0474_connexio_virtutum_and_infused_prudence :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0475_tripartite_parts_and_contingency_experience :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  rule_ip_0471 := fun h => h
  rule_ip_0472 := fun h => h
  rule_ip_0473 := fun h => h
  rule_ip_0474 := fun h => h
  rule_ip_0475 := fun h => h

/-- Suspended baseline in which `IP-0471..IP-0475` are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q47_Q49_DePrudentia where
  ip_0471_practical_syllogism_singular_bridge         := False
  ip_0472_rectified_appetite_and_end_means_division   := False
  ip_0473_formal_object_and_polis_end_hierarchy       := False
  ip_0474_connexio_virtutum_and_infused_prudence      := False
  ip_0475_tripartite_parts_and_contingency_experience := False
  rule_ip_0471 := fun h => False.elim h
  rule_ip_0472 := fun h => False.elim h
  rule_ip_0473 := fun h => False.elim h
  rule_ip_0474 := fun h => False.elim h
  rule_ip_0475 := fun h => False.elim h

/--
@provenance st_id="II-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "PerSeNotum", "QuoadSe", "QuoadNos"]
@english_summary "Witness proving IP-0471 separates deliberate human action from non-deliberate acts and preserves quoad se vs. quoad nos epistemic separation."
-/
theorem defaultIP_0471_holds : defaultIP.ip_0471_practical_syllogism_singular_bridge :=
  ⟨by decide, perSeNotum_quoadSe_non_semper_quoadNos⟩

/--
@provenance st_id="II-II.q47.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "MediumRei", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0472 separates medium rationis from medium rei and per se from per accidens causality."
-/
theorem defaultIP_0472_holds : defaultIP.ip_0472_rectified_appetite_and_end_means_division :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="II-II.q47.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ratio", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0473 extracts common-good ordination from estLexVera and preserves DistinctioReEtRatione separation."
-/
theorem defaultIP_0473_holds : defaultIP.ip_0473_formal_object_and_polis_end_hierarchy :=
  ⟨fun _ hl => hl.2.1, fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="II-II.q47.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "StatusViae", "PerAccidens"]
@english_summary "Witness proving IP-0474 distinguishes status viae from beatitude and preserves simpliciter vs. secundum quid predication."
-/
theorem defaultIP_0474_holds : defaultIP.ip_0474_connexio_virtutum_and_infused_prudence :=
  ⟨by decide, fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "NecessariumAbsolute", "PartesIntegrales", "PartesSubiectivae", "PartesPotentiales"]
@english_summary "Witness proving IP-0475 derives possibility from fittingness and keeps fittingness distinct from absolute necessity."
-/
theorem defaultIP_0475_holds : defaultIP.ip_0475_tripartite_parts_and_contingency_experience :=
  ⟨fun M p hp => M.conv_impl_poss p hp, conveniens_non_est_necessariumAbsolute⟩

/-- Joint witness showing `IP-0471..IP-0475` hold together with zero dependence on `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0471_practical_syllogism_singular_bridge ∧
    defaultIP.ip_0472_rectified_appetite_and_end_means_division ∧
    defaultIP.ip_0473_formal_object_and_polis_end_hierarchy ∧
    defaultIP.ip_0474_connexio_virtutum_and_infused_prudence ∧
    defaultIP.ip_0475_tripartite_parts_and_contingency_experience :=
  ⟨defaultIP_0471_holds, defaultIP_0472_holds, defaultIP_0473_holds,
   defaultIP_0474_holds, defaultIP_0475_holds⟩

/-- Non-triviality check confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0471_practical_syllogism_singular_bridge ∧
    ¬ suspendedIP.ip_0471_practical_syllogism_singular_bridge :=
  ⟨defaultIP_0471_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0471` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    id

/-- Detached modern instantiation of `IP-PHYS-0471` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    id

/-- Physics-invariance witness: `IP-PHYS-0471` fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0471_refuted_under_modern_cosmology
    (P : @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia ModernDetachedCosmology) :
    ¬ @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_sublunary_contingency_contrast
        ModernDetachedCosmology P := by
  intro h
  exact (@PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_coupled_to_cosmology
    ModernDetachedCosmology P h).1

/-- Separation witness certifying that `IP-PHYS-0471` distinguishes historical from modern cosmology. -/
theorem ip_phys_0471_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_sublunary_contingency_contrast
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_sublunary_contingency_contrast
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, ip_phys_0471_refuted_under_modern_cosmology detachedPhysIP⟩

end FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia
