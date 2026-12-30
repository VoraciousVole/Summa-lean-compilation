import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Lex", "BonumCommune", "Possibile", "Virtus", "LexHumana", "Ius", "Natura", "Simpliciter", "Ratio", "Motus", "Conveniens", "SecundumQuid", "PerSe", "PerAccidens", "ActusHumanus", "LexAeterna", "LexNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0961..IP-0965) and the modular PhysicalCosmology hook (IP-PHYS-0961; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q96_Q97_DeLege (ST I-II, qq. 96-97, 10 articles on the power and mutability of human law)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q96_Q97_DeLege

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0961` .. `IP-0965`) -/

/--
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexHumana", "BonumCommune", "Possibile", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0961 through IP-0965) presupposed across ST I-II, qq. 96-97 without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesI_II_Q96_Q97_DeLege where
  /--
  `IP-0961` (`ST I-II, q. 96, aa. 1-2`; Aristotle *Metaphysics* II & X; Isidore *Etym.* V.21):
  Teleological proportionality and homogeneity of measure — whatever is ordered to an end
  must be proportionate to that end, and every `Lex` functioning as a rule and measure must be
  homogeneous with what it measures. Because `LexHumana` is ordered to `BonumCommune` and
  measures a multitude of imperfect human subjects, it must be framed *in communi* and
  proportioned to what is `Possibile` for the majority rather than attempting to repress
  every vice at once.
  -/
  ip_0961_proportionalitas_finis_et_mensura_homogenea : Prop

  /--
  `IP-0962` (`ST I-II, q. 96, a. 3`; Aristotle *Nicomachean Ethics* V.1; *ST I-II*, qq. 54, 60, 62):
  Object-based specification of virtues and referability to the common good — every `Virtus`
  is specified by its proper object, yet all virtuous objects can be ordered either to a
  private good or to `BonumCommune`. Through legal justice as a general ordering principle,
  `LexHumana` can prescribe acts of all virtues insofar as they are referable to the common
  good, without commanding every virtuous act in its private mode.
  -/
  ip_0962_specificatio_virtutum_et_ordinabilitas_ad_bonum_commune : Prop

  /--
  `IP-0963` (`ST I-II, q. 96, aa. 4-5`; Augustine *De Libero Arbitrio* I.5; Prov. 8:15; *ST I-II*, q. 90, aa. 1-3):
  Participatory conscience-binding and the directive/coercive duality of law — just `LexHumana`
  derives its obligation *in foro conscientiae* by derivation from `LexAeterna` and
  `LexNaturalis`, whereas unjust enactments fail to be `Lex` *simpliciter* (binding only
  *secundum quid* to avoid scandal or disturbance). Furthermore, law involves both *vis
  directiva* (rule of `Ratio`) and *vis coactiva* (penal coercion), separating subjects bound
  by both from rulers or the virtuous who stand under directive force without coercion *per se*.
  -/
  ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva : Prop

  /--
  `IP-0964` (`ST I-II, q. 96, a. 6`; `q. 97, aa. 1-2`; Aristotle *Nicomachean Ethics* V.10, *Politics* II.8):
  Progressive mutability of human practical reason, *epieikeia*, and customary stability —
  because human `Ratio` advances gradually from imperfect to more perfect discernment and
  human conditions undergo `Motus`, `LexHumana` is rightly mutable; yet because universal
  statutes fail in rare urgent contingencies (justifying *epieikeia* beside the letter for
  `BonumCommune`) and because change itself weakens customary observance, law should be
  altered only when a clear compensatory common benefit outweighs the loss of custom.
  -/
  ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis : Prop

  /--
  `IP-0965` (`ST I-II, q. 97, aa. 3-4`; *Codex Iustiniani*; Aristotle *Nicomachean Ethics* V.10):
  Reason-and-will origin of law, semiotic custom, and household-stewardship dispensation —
  every `Lex` proceeds from the `Ratio` and will of the lawgiver, and repeated outward
  `ActusHumanus` patterns manifest interior rational consent and volition, enabling enduring
  custom to obtain, abolish, or interpret law. Likewise, `dispensatio` mirrors household
  stewardship (*dispensator familiae*), commensurating a common statute to singular cases
  when a universal precept fails *secundum quid* in a particular circumstance.
  -/
  ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio : Prop

  /-- Bridge rule tying `IP-0961` to `estLexVera` (`adBonumCommune`) and `OrdoModalis` (fittingness/possibility *quoad nos*). -/
  bridge_ip_0961_lex_et_possibile :
    ip_0961_proportionalitas_finis_et_mensura_homogenea →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0962` to `DistinctioReEtRatione` (same virtuous act ordered privately vs. to `BonumCommune`). -/
  bridge_ip_0962_virtus_et_bonum_commune :
    ip_0962_specificatio_virtutum_et_ordinabilitas_ad_bonum_commune →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0963` to `QualifiedPred` (unjust laws non-binding *simpliciter*, binding *secundum quid* for peace) and `DerivatioLegis`. -/
  bridge_ip_0963_conscientia_et_derivatio :
    ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio)

  /-- Bridge rule tying `IP-0964` to `estLexVera` (`estOrdinatioRationis` + `adBonumCommune`) and `CausalitasModus` (*per se* vs. *per accidens* defect of universal statute). -/
  bridge_ip_0964_mutatio_et_epieikeia :
    ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-0965` to `GenusActus` (`actusHumanus` manifesting deliberate consent) and `SpeciesIuris` (`iusPositivum` vs. `iusNaturale`). -/
  bridge_ip_0965_consuetudo_et_dispensatio :
    ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (SpeciesIuris.iusPositivum ≠ SpeciesIuris.iusNaturale)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0961`) -/

/--
@provenance st_id="I-II.q97.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Motus", "Simpliciter"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q96_Q97_DeLege (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so legal and moral theorems remain physics-invariant."
-/
structure PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0961` (`phys_cosmology_st_ids`: none across `ST I-II, qq. 96-97`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological or sublunary-alteration analogies invoked alongside legal mutability and
  measure. All core jurisprudence theorems grounded in `IP-0961`..`IP-0965` remain invariant
  when this slot is detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0961_analogiae_physicae_legis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0961` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0961_iff_cosmologia :
    ip_phys_0961_analogiae_physicae_legis ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0961`..`IP-0965` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q96_Q97_DeLege where
  ip_0961_proportionalitas_finis_et_mensura_homogenea :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0962_specificatio_virtutum_et_ordinabilitas_ad_bonum_commune :=
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y
  ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio)
  ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (SpeciesIuris.iusPositivum ≠ SpeciesIuris.iusNaturale)
  bridge_ip_0961_lex_et_possibile        := fun h => h
  bridge_ip_0962_virtus_et_bonum_commune  := fun h => h
  bridge_ip_0963_conscientia_et_derivatio := fun h => h
  bridge_ip_0964_mutatio_et_epieikeia     := fun h => h
  bridge_ip_0965_consuetudo_et_dispensatio := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0961`..`IP-0965`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q96_Q97_DeLege where
  ip_0961_proportionalitas_finis_et_mensura_homogenea               := False
  ip_0962_specificatio_virtutum_et_ordinabilitas_ad_bonum_commune   := False
  ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva  := False
  ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis := False
  ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio           := False
  bridge_ip_0961_lex_et_possibile         := fun h => False.elim h
  bridge_ip_0962_virtus_et_bonum_commune   := fun h => False.elim h
  bridge_ip_0963_conscientia_et_derivatio  := fun h => False.elim h
  bridge_ip_0964_mutatio_et_epieikeia      := fun h => False.elim h
  bridge_ip_0965_consuetudo_et_dispensatio := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0961`..`IP-0965` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q96_Q97_DeLege) : Prop :=
  P.ip_0961_proportionalitas_finis_et_mensura_homogenea ∧
  P.ip_0962_specificatio_virtutum_et_ordinabilitas_ad_bonum_commune ∧
  P.ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva ∧
  P.ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis ∧
  P.ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio

/--
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0961 extracts common-good ordination from estLexVera and preserves conveniens-to-possibile modality."
-/
theorem defaultIP_0961_holds :
    defaultIP.ip_0961_proportionalitas_finis_et_mensura_homogenea :=
  ⟨fun _ hl => hl.2.1, fun M p hConv => M.conv_impl_poss p hConv⟩

/--
@provenance st_id="I-II.q96.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "BonumCommune", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0962 preserves conceptual distinction of private vs. common-good ordination over identical virtuous acts."
-/
theorem defaultIP_0962_holds :
    defaultIP.ip_0962_specificatio_virtutum_et_ordinabilitas_ad_bonum_commune :=
  fun _ _ _ hId hDiff => ⟨hId, hDiff⟩

/--
@provenance st_id="I-II.q96.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0963 maintains the simpliciter/secundum quid qualification and separates conclusio from determinatio."
-/
theorem defaultIP_0963_holds :
    defaultIP.ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => DerivatioLegis.noConfusion h⟩

/--
@provenance st_id="I-II.q97.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Ratio", "BonumCommune", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0964 grounds mutability and epieikeia in rational ordination to the common good and per se/per accidens distinction."
-/
theorem defaultIP_0964_holds :
    defaultIP.ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis :=
  ⟨fun _ hl => ⟨hl.1, hl.2.1⟩, fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="I-II.q97.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ius", "LexHumana"]
@english_summary "Witness proving IP-0965 separates deliberate human acts (grounding custom) from non-deliberate acts and ius positivum from ius naturale."
-/
theorem defaultIP_0965_holds :
    defaultIP.ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio :=
  ⟨fun h => GenusActus.noConfusion h, fun h => SpeciesIuris.noConfusion h⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0961`..`IP-0965` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0961_holds, defaultIP_0962_holds, defaultIP_0963_holds,
   defaultIP_0964_holds, defaultIP_0965_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0961` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0961` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0961` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0961_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege.ip_phys_0961_analogiae_physicae_legis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege.ip_phys_0961_analogiae_physicae_legis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core legal and moral premises (`IP-0961`..`IP-0965`)
remain completely intact when `IP-PHYS-0961` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q96_Q97_DeLege.ip_phys_0961_analogiae_physicae_legis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0961_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q96_Q97_DeLege
