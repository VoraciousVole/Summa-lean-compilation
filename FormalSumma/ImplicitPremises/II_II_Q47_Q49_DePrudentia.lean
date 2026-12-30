import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Consilium", "Habitus", "Virtus", "Esse", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis", "Providentia", "Sollicitudo"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0471..IP-0475) and an optional non-flagged cosmological audit slot (IP-PHYS-0471) for ST II-II qq. 47-49 (De Prudentia), kept separate from Adjudicated theorems."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia

open FormalSumma.Kernel

/-! ### Core Unstated Bridge Premises (`IP-0471` .. `IP-0475`) -/

/--
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Consilium", "Habitus", "Virtus", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0471..IP-0475) presupposed across ST II-II qq. 47-49 independently of PhysicalCosmology."
-/
structure ImplicitPremisesII_II_Q47_Q49_DePrudentia where
  /-- `IP-0471` (`ST II-II, q. 47, aa. 1-3, 15`; Aristotle *Nic. Eth.* VI, 5, 7-8; *De Anima* III, 3, 10; Isidore *Etym.* X):
  Practical-syllogism and faculty-bridge premise: human action (*agibilia*) resides in contingent
  singulars, so prudence belongs formally to practical reason (*ratio practica*) rather than
  speculative intellect or sensitive/rational appetite, yet bridges universal first practical
  principles (*synderesis*, *per se nota*) to singulars via the interior cogitative sense
  (*vis cogitativa*), distinguishing deliberate *actus humanus* from *actus hominis*. -/
  ip_0471_practical_syllogism_singular_bridge : Prop

  /-- `IP-0472` (`ST II-II, q. 47, aa. 4-7, 16`; Aristotle *Nic. Eth.* II, 6; VI, 5, 12-13; Augustine *De Moribus Eccl.* XV):
  Rectified-appetite and end-means teleological division: unlike *ars* (which confers mere
  aptitude over *factibilia*), genuine operative virtue guarantees right use (*rectus usus*);
  natural reason (*synderesis*) appoints the end of moral virtues while prudence disposes the
  means and determines the rational mean (*medium rationis*), distinct from justice's *medium rei*.
  Consequently, rectified appetite preserves prudence against pure forgetfulness (*per accidens*
  hindrance only), whereas corrupting passions destroy prudence *per se*. -/
  ip_0472_rectified_appetite_and_end_means_division : Prop

  /-- `IP-0473` (`ST II-II, q. 47, aa. 5, 10-12`; Aristotle *Nic. Eth.* VI, 8; *Politics* I, 2; III, 4):
  Formal-object specification and Aristotelian household/polis hierarchy of ends: operative
  habits receive their species from their formal object (*ratio obiecti*), and private good
  (*bonum proprium*), domestic good (*bonum domesticum*), and civic common good (*bonum commune*)
  constitute formally distinct ends—grounding the specific distinction of *monastica*,
  *oeconomica*, and *regnativa*/*politica* prudence and the participative prudence of subjects
  who direct themselves rationally in obeying. -/
  ip_0473_formal_object_and_polis_end_hierarchy : Prop

  /-- `IP-0474` (`ST II-II, q. 47, aa. 13-14`; Aristotle *Nic. Eth.* VI, 12-13; Gregory *Moral.* XXII; Augustine *De Trin.* VI, 4):
  Connection of virtues (*connexio virtutum*) through charity and infused-versus-acquired habit
  distinction: true and perfect prudence governing the whole human life cannot reside in sinners
  averse to the ultimate end, whereas sanctifying grace with charity inseparably infuses
  supernatural prudence for salvation (*simpliciter*), distinct from acquired quickness in
  complex temporal affairs (*secundum quid*). -/
  ip_0474_connexio_virtutum_and_infused_prudence : Prop

  /-- `IP-0475` (`ST II-II, q. 48, a. 1`; `q. 49, aa. 1-8`; Cicero *De Invent.* II, 53; Macrobius *In Somn. Scip.* I, 8; Aristotle *Nic. Eth.* VI, 9-11):
  Tripartite virtue-part taxonomy and contingency induction from experience: cardinal virtues
  admit fitting (*ex convenientia*, not absolute-necessity) division into integral, subjective,
  and potential parts (*eubulia*, *synesis*, *gnome*), and because contingent matters of action
  lack demonstrative certainty, the eight integral parts (*memoria*, *intellectus*, *docilitas*,
  *solertia*, *ratio*, *providentia*, *circumspectio*, *cautio*) draw on retained past experience
  and instruction from the wise. -/
  ip_0475_tripartite_parts_and_contingency_experience : Prop

/-! ### Non-Flagged Cosmological Audit Slot (`IP-PHYS-0471`) -/

/--
@provenance st_id="II-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Contingentia", "Singularia", "CorpusCaeleste", "ElementumQuattuor", "Natura"]
@english_summary "Optional cosmological audit slot (IP-PHYS-0471). Zero articles in II_II_Q47_Q49_DePrudentia are flagged for PhysicalCosmology; this slot isolates only a historical contrast between sublunary contingency and Aristotelian celestial/elemental cosmology so physics-invariance can be checked formally."
-/
structure PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia [C : PhysicalCosmology] where
  /-- `IP-PHYS-0471` (PhysicalCosmology flagged `st_id`s: **none**):
  No thesis in `ST II-II, qq. 47-49` depends on 13th-century Aristotelian/Ptolemaic astronomy or
  elemental physics; contingency of *agibilia* rests on human free agency and singular action
  circumstances. This optional slot captures solely the historical natural-philosophy contrast
  between corruptible sublunary spheres (`elementaQuattuorLocusNat`) and incorruptible celestial
  bodies (`corpusCaelesteIncorruptibile`), isolating it behind `PhysicalCosmology` so core
  prudence premises (`IP-0471..IP-0475`) remain certified physics-invariant. -/
  ip_phys_0471_sublunary_contingency_contrast : Prop

  /-- Coupling invariant tying `IP-PHYS-0471` to `PhysicalCosmology` hypotheses so it fails
  cleanly under `ModernDetachedCosmology` without affecting `defaultIP`. -/
  ip_phys_0471_coupled_to_cosmology :
    ip_phys_0471_sublunary_contingency_contrast →
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Concrete Default Witness & Separation Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0471..IP-0475` grounded purely in
`FormalSumma.Kernel` types (independent of `PhysicalCosmology`). -/
def defaultIP : ImplicitPremisesII_II_Q47_Q49_DePrudentia where
  ip_0471_practical_syllogism_singular_bridge :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos
  ip_0472_rectified_appetite_and_end_means_division :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0473_formal_object_and_polis_end_hierarchy :=
    (∀ (l : Lex Ratio), estLexVera l → l.adBonumCommune) ∧
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "bonum") (Ratio.mk "bonum") ∧
      D.differensRatione (Ratio.mk "bonum proprium") (Ratio.mk "bonum commune")
  ip_0474_connexio_virtutum_and_infused_prudence :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    ∃ (P : QualifiedPred StatusViae CausalitasModus),
      ¬ P.simpliciter StatusViae.inVia ∧
      P.secundumQuid CausalitasModus.perAccidens StatusViae.inVia
  ip_0475_tripartite_parts_and_contingency_experience :=
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p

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
@english_summary "Witness proving IP-0473 extracts common-good ordination from estLexVera and separates private from common good formally via DistinctioReEtRatione."
-/
theorem defaultIP_0473_holds : defaultIP.ip_0473_formal_object_and_polis_end_hierarchy := by
  refine ⟨fun _ hl => hl.2.1, ⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q47.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "StatusViae", "PerAccidens"]
@english_summary "Witness proving IP-0474 distinguishes status viae from beatitude and inhabits a non-collapsing simpliciter vs. secundum quid predication."
-/
theorem defaultIP_0474_holds : defaultIP.ip_0474_connexio_virtutum_and_infused_prudence := by
  refine ⟨by decide, ⟨fun _ => False, fun _ _ => True⟩, ?_⟩
  exact distinguo_simpliciter_secundumQuid
    ⟨fun _ => False, fun _ _ => True⟩
    StatusViae.inVia
    CausalitasModus.perAccidens
    id
    trivial

/--
@provenance st_id="II-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "NecessariumAbsolute", "PartesIntegrales", "PartesSubiectivae", "PartesPotentiales"]
@english_summary "Witness proving IP-0475 keeps fittingness (conveniens) distinct from absolute necessity via the Kernel OrdoModalis theorem."
-/
theorem defaultIP_0475_holds : defaultIP.ip_0475_tripartite_parts_and_contingency_experience :=
  conveniens_non_est_necessariumAbsolute

/-- Joint witness showing `IP-0471..IP-0475` hold together with zero dependence on `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0471_practical_syllogism_singular_bridge ∧
    defaultIP.ip_0472_rectified_appetite_and_end_means_division ∧
    defaultIP.ip_0473_formal_object_and_polis_end_hierarchy ∧
    defaultIP.ip_0474_connexio_virtutum_and_infused_prudence ∧
    defaultIP.ip_0475_tripartite_parts_and_contingency_experience :=
  ⟨defaultIP_0471_holds, defaultIP_0472_holds, defaultIP_0473_holds,
   defaultIP_0474_holds, defaultIP_0475_holds⟩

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

/-- Physics-invariance witness: the optional cosmological contrast `IP-PHYS-0471` fails under
`ModernDetachedCosmology`, leaving `defaultIP` (`IP-0471..IP-0475`) completely unaffected. -/
theorem ip_phys_0471_refuted_under_modern_cosmology
    (P : @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia ModernDetachedCosmology) :
    ¬ @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_sublunary_contingency_contrast
        ModernDetachedCosmology P := by
  intro h
  exact (@PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_coupled_to_cosmology
    ModernDetachedCosmology P h).1

/-- Separation witness certifying that `IP-PHYS-0471` distinguishes historical from modern
cosmology while core prudence premises remain physics-invariant. -/
theorem ip_phys_0471_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_sublunary_contingency_contrast
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q47_Q49_DePrudentia.ip_phys_0471_sublunary_contingency_contrast
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, ip_phys_0471_refuted_under_modern_cosmology detachedPhysIP⟩

end FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia
