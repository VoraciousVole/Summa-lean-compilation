import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "Caritas", "Adulterium", "Gula", "Luxuria", "VirtusAnnexa", "SecundumSe", "SecundumEffectum", "Superbia", "Humilitas", "Mansuetudo", "Modestia", "Lex", "LexDivina", "LexHumana", "Consuetudo", "PerSeNotum", "QuoadSe", "QuoadNos", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "ActusHumanus"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1701..IP-1705) and the modular PhysicalCosmology hook (IP-PHYS-1701; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q170_DeTemperantia (ST II-II, q. 170, 2 articles on the precepts of temperance and its annexed virtues)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q170_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1701` .. `IP-1705`) -/

/--
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "Caritas", "Adulterium", "PerSe", "PerAccidens"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1701 through IP-1705) presupposed across ST II-II, q. 170 without embedding them inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q170_DeTemperantia where
  /--
  `IP-1701` (`ST II-II, q. 170, a. 1, c.` & `ad 1`; *1 Tim.* 1:5; *Exod.* 20:14, 17; *Ecclus.* 8:18; *ST I-II*, q. 99, a. 1; q. 100, a. 5):
  Teleological ordination of Decalogue precepts to charity (*caritas*) and direct vs.
  accidental opposition to neighbor-love — because the end of the commandment is charity
  directed to love of God and neighbor, the Decalogue explicitly codifies those precepts
  that bear most directly (*per se* and *directius*) on divine and neighborly love. Among
  vices opposed to temperance, *adulterium* directly violates neighbor-love by usurping
  another's conjugal right (both in outward deed and in inward desire), whereas no vice
  opposed to fortitude directly violates neighbor-love *per se*, even though *audacia*
  may accidentally (*per accidens*) lead to murder.
  -/
  ip_1701_finis_praecepti_caritas_et_adulterium : Prop

  /--
  `IP-1702` (`ST II-II, q. 170, a. 1, ad 2`; *1 Cor.* 7:4; *ST II-II*, q. 57, a. 1; q. 148; q. 154):
  Alterity of conjugal right (*potestas corporis*) vs. self-regarding passional disorder —
  neither gluttony (*gula*) nor other species of lust (*luxuria*, such as *stuprum virginis*)
  inflicts the same direct injury upon a neighbor as adultery: gluttony primarily disorders
  one's own bodily intake, and a father lacks conjugal power over a daughter's body, whereas
  the husband holds *potestas corporis* over his wife (*1 Cor.* 7:4). Decalogue inclusion
  tracks the formal relational *alteritas* of an injured right (*ius*) rather than passional
  intensity alone.
  -/
  ip_1702_alteritas_iuris_coniugalis_vs_gula : Prop

  /--
  `IP-1703` (`ST II-II, q. 170, a. 1, ad 3`; Augustine *De Bono Coniugali* XV.7; *ST I-II*, q. 95, a. 2; q. 96, a. 1; *ST II-II*, q. 122, aa. 1, 4):
  Universality of Decalogue first principles vs. historical variability of affirmative
  temperance usage — the Decalogue comprises universal first principles of Divine law
  (`quaedam universalia divinae legis principia`) requiring uniform obligation. Common
  affirmative precepts prescribing the positive measure of temperance could not be fixed
  in the Decalogue because the concrete exercise of temperance varies (*variatur*) across
  different historical times and diverse human laws and customs (*leges et consuetudines*),
  belonging instead to positive *determinatio*.
  -/
  ip_1703_variabilitas_usus_temperantiae_et_lex : Prop

  /--
  `IP-1704` (`ST II-II, q. 170, a. 2, c.` & `ad 3`; *ST II-II*, q. 168, a. 1, ad 1, 3; Augustine *Ep.* 212 / *Regula*; Aristotle *Nicomachean Ethics* II.6–7):
  Twofold consideration of virtues annexed to temperance (*secundum se* vs. *secundum suos
  effectus*) and act-species vs. sign distinction — considered *secundum se*, annexed
  virtues (meekness, humility, modesty) moderate self-regarding passions and actions without
  direct reference to God or neighbor; considered *secundum effectus*, their opposing vices
  cause Decalogue-prohibited acts (anger leading to murder, pride to dishonoring parents or
  violating the First Table). Similarly, inordinate outward movements opposed to modesty do
  not injure one's neighbor *secundum ipsam speciem actus* (unlike murder, adultery, or theft)
  but only as outward signs of inward disorder.
  -/
  ip_1704_annexae_secundum_se_vs_effectus : Prop

  /--
  `IP-1705` (`ST II-II, q. 170, a. 2, ad 1` & `ad 2`; *Ecclus.* 10:15; Augustine *De Doctrina Christiana* II.7; Aristotle *Posterior Analytics* I.2):
  Self-evidence (*quoad nos*) of Decalogue principles vs. hiddenness of pride (*superbia*),
  and logical priority of law over law-fulfilling dispositions — Decalogue precepts function
  like first *per se nota* practical principles commonly perceived by all. Thus: (a) pride,
  though *initium omnis peccati*, remains hidden in the heart (*latens in corde*) and its
  inordinateness is not universally perceived *quoad nos*; and (b) dispositions that induce
  observance of the law (humility/obedience and meekness toward Scripture) logically
  presuppose an already promulgated law (`praesupponunt iam legem`) and so cannot stand as
  its first precepts.
  -/
  ip_1705_principia_per_se_nota_et_praesuppositio_legis : Prop

  /-- Bridge rule tying `IP-1701` to `estLexVera` (common-good ordination) and *per se* vs. *per accidens* causality. -/
  bridge_ip_1701_caritas_et_causalitas :
    ip_1701_finis_praecepti_caritas_et_adulterium →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-1702` to `QualifiedPred` (*simpliciter* vs. *secundum quid* injury) and `SpeciesIuris`. -/
  bridge_ip_1702_alteritas_et_qualificatio :
    ip_1702_alteritas_iuris_coniugalis_vs_gula →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum)

  /-- Bridge rule tying `IP-1703` to `DerivatioLegis` (universal principles vs. variable *determinatio*) and `OrdoModalis`. -/
  bridge_ip_1703_derivatio_et_modalitas :
    ip_1703_variabilitas_usus_temperantiae_et_lex →
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-1704` to `DistinctioReEtRatione` (*secundum se* vs. *secundum effectus*) and `MediumVirtutis`. -/
  bridge_ip_1704_secundum_se_et_medium :
    ip_1704_annexae_secundum_se_vs_effectus →
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis)

  /-- Bridge rule tying `IP-1705` to `PerSeNotumStatus` (`quoadSe` vs. `quoadNos`) and `GenusActus`. -/
  bridge_ip_1705_per_se_notum_et_actus :
    ip_1705_principia_per_se_nota_et_praesuppositio_legis →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1701`) -/

/--
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Lex", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q170_DeTemperantia (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so theorems on the precepts of temperance and its annexed virtues remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q170_DeTemperantia [PhysicalCosmology] where
  /--
  `IP-PHYS-1701` (`phys_cosmology_st_ids`: none across `ST II-II, q. 170`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological or sublunary-element analogies (such as elemental moderation or celestial
  invariability contrasted with variable sublunary usage). Core moral-theological and legal
  theorems grounded in `IP-1701`..`IP-1705` remain strictly invariant when this slot is
  falsified under `ModernDetachedCosmology`.
  -/
  ip_phys_1701_analogiae_physicae_temperantiae : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1701` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_1701_iff_cosmologia :
    ip_phys_1701_analogiae_physicae_temperantiae ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1701`..`IP-1705` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q170_DeTemperantia where
  ip_1701_finis_praecepti_caritas_et_adulterium :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_1702_alteritas_iuris_coniugalis_vs_gula :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum)
  ip_1703_variabilitas_usus_temperantiae_et_lex :=
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_1704_annexae_secundum_se_vs_effectus :=
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis)
  ip_1705_principia_per_se_nota_et_praesuppositio_legis :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  bridge_ip_1701_caritas_et_causalitas := fun h => h
  bridge_ip_1702_alteritas_et_qualificatio := fun h => h
  bridge_ip_1703_derivatio_et_modalitas := fun h => h
  bridge_ip_1704_secundum_se_et_medium := fun h => h
  bridge_ip_1705_per_se_notum_et_actus := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1701`..`IP-1705`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q170_DeTemperantia where
  ip_1701_finis_praecepti_caritas_et_adulterium         := False
  ip_1702_alteritas_iuris_coniugalis_vs_gula            := False
  ip_1703_variabilitas_usus_temperantiae_et_lex         := False
  ip_1704_annexae_secundum_se_vs_effectus               := False
  ip_1705_principia_per_se_nota_et_praesuppositio_legis := False
  bridge_ip_1701_caritas_et_causalitas     := fun h => False.elim h
  bridge_ip_1702_alteritas_et_qualificatio := fun h => False.elim h
  bridge_ip_1703_derivatio_et_modalitas    := fun h => False.elim h
  bridge_ip_1704_secundum_se_et_medium     := fun h => False.elim h
  bridge_ip_1705_per_se_notum_et_actus     := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-1701`..`IP-1705` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q170_DeTemperantia) : Prop :=
  P.ip_1701_finis_praecepti_caritas_et_adulterium ∧
  P.ip_1702_alteritas_iuris_coniugalis_vs_gula ∧
  P.ip_1703_variabilitas_usus_temperantiae_et_lex ∧
  P.ip_1704_annexae_secundum_se_vs_effectus ∧
  P.ip_1705_principia_per_se_nota_et_praesuppositio_legis

/--
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Decalogus", "Adulterium", "Lex", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1701 extracts rational ordination and common-good finality from estLexVera and separates per se from per accidens causality."
-/
theorem defaultIP_1701_holds :
    defaultIP.ip_1701_finis_praecepti_caritas_et_adulterium :=
  ⟨fun _ hl => ⟨hl.1, hl.2.1⟩,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="II-II.q170.a1" locus="ad2" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adulterium", "Gula", "Luxuria", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1702 preserves the simpliciter vs. secundum quid distinguo and separates natural from positive right."
-/
theorem defaultIP_1702_holds :
    defaultIP.ip_1702_alteritas_iuris_coniugalis_vs_gula :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => SpeciesIuris.noConfusion h⟩

/--
@provenance st_id="II-II.q170.a1" locus="ad3" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Temperantia", "LexHumana", "Consuetudo"]
@english_summary "Witness proving IP-1703 distinguishes universal legal conclusions from variable positive determinations and preserves suppositional necessity to possibility."
-/
theorem defaultIP_1703_holds :
    defaultIP.ip_1703_variabilitas_usus_temperantiae_et_lex :=
  ⟨fun h => DerivatioLegis.noConfusion h,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="II-II.q170.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusAnnexa", "SecundumSe", "SecundumEffectum", "Modestia", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1704 inhabits a non-collapsing DistinctioReEtRatione separation for secundum se vs. secundum effectus considerations and separates medium rei from medium rationis."
-/
theorem defaultIP_1704_holds :
    defaultIP.ip_1704_annexae_secundum_se_vs_effectus := by
  refine ⟨?_, fun h => MediumVirtutis.noConfusion h⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q170.a2" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "Humilitas", "Mansuetudo", "PerSeNotum", "QuoadSe", "QuoadNos", "ActusHumanus"]
@english_summary "Witness proving IP-1705 preserves quoad se vs. quoad nos separation for Decalogue self-evidence and deliberate act distinctions."
-/
theorem defaultIP_1705_holds :
    defaultIP.ip_1705_principia_per_se_nota_et_praesuppositio_legis :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos,
   fun h => GenusActus.noConfusion h⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1701`..`IP-1705` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_1701_holds, defaultIP_1702_holds, defaultIP_1703_holds,
   defaultIP_1704_holds, defaultIP_1705_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1701` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q170_DeTemperantia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q170_DeTemperantia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1701` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q170_DeTemperantia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q170_DeTemperantia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-1701` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1701_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q170_DeTemperantia.ip_phys_1701_analogiae_physicae_temperantiae
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q170_DeTemperantia.ip_phys_1701_analogiae_physicae_temperantiae
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and juridical premises on the precepts of temperance
and its annexed virtues (`IP-1701`..`IP-1705`) remain completely intact when `IP-PHYS-1701` is
falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q170_DeTemperantia.ip_phys_1701_analogiae_physicae_temperantiae
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1701_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q170_DeTemperantia
