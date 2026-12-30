import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "Timor", "TimorServilis", "TimorFilialis", "Virtus", "Peccatum", "InanisGloria", "Superbia", "Desperatio", "Praeceptum", "Lex", "LexVetus", "LexNova", "BonumArduumPossibile", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Possibile", "NecessariumExSuppositione", "ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0211..IP-0215) and the modular PhysicalCosmology hook (IP-PHYS-0211; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q21_Q22_DeSpe (ST II-II, qq. 21-22, 6 articles on presumption and the precepts of hope and fear)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q21_Q22_DeSpe

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0211` .. `IP-0215`) -/

/--
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "Virtus", "BonumArduumPossibile", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0211 through IP-0215) presupposed across ST II-II, qq. 21-22 without embedding them inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q21_Q22_DeSpe where
  /--
  `IP-0211` (`ST II-II, q. 21, a. 1`; *ST I-II*, q. 40, a. 1; *ST II-II*, q. 17, a. 1; Aristotle *Nicomachean Ethics* II.6 & III.3):
  Object-based specification of hope and twofold division of possibility — hope (*spes*) takes as
  its formal object an arduous future good that is `Possibile` to attain (*bonum arduum possibile*),
  and possibility for a human agent divides into what lies within one's own natural power
  (*per propriam virtutem*) and what is possible only through divine power and mercy (*per solam
  Dei virtutem*). Consequently, immoderate hope (*praesumptio*) takes two distinct forms: trusting
  excessively in one's own capacity beyond its real measure, or trusting immoderately in divine
  power/mercy to obtain pardon without repentance or glory without merits.
  -/
  ip_0211_obiectum_spei_et_duplex_possibilitas : Prop

  /--
  `IP-0212` (`ST II-II, q. 21, a. 2`; *ST II-II*, q. 20, a. 1; *ST I-II*, q. 19, aa. 3-5; Aristotle *Nicomachean Ethics* VI.2; *De Anima* III.10):
  Intellectualism of appetitive rectitude and harmony of divine attributes — every appetitive
  movement (`ActusHumanus` of will or passion) conformed to a false estimation of practical
  intellect is *malus in se* and sinful. Because presumption presupposes a false practical judgment
  (either overestimating human capacity or misjudging divine justice as though God grants mercy
  without conversion or glory without merit, which contradicts divine wisdom and justice),
  presumption is intrinsically sinful, and its second mode constitutes a sin against the Holy
  Ghost by contempt of divine justice.
  -/
  ip_0212_conformitas_appetitus_intellectui_falso : Prop

  /--
  `IP-0213` (`ST II-II, q. 21, a. 3`; Augustine *Contra Julianum* IV.3; Aristotle *Nicomachean Ethics* II.6-8):
  Augustinian-Aristotelian mean-and-counterfeit-vice taxonomy — every `Virtus` is flanked not only
  by a manifestly contrary defect (*vitium manifeste contrarium*, here *desperatio* receding from
  the arduous good) but also by a kindred counterfeit excess (*vitium affine, similitudine fallaci*,
  here `praesumptio`) that mimics the virtue's outward tendency toward divine help while directly
  violating its rational measure. Presumption is therefore opposed *per se* and primarily to `spes`
  and only consequentially (*per accidens* or *secundum quid*) to `timor` insofar as it casts off
  fear of punishment.
  -/
  ip_0213_vitium_affine_contra_medium_spei : Prop

  /--
  `IP-0214` (`ST II-II, q. 21, a. 4`; *ST I-II*, q. 84, a. 4; Gregory *Moralia* XXXI.45; Aristotle *Nicomachean Ethics* IV.3):
  Capital-vice causal ordering of pride (*superbia*) and vainglory (*inanis gloria*) — sins are
  specifically ordered to their motivating proximate ends, and *superbia* (inordinate appetite for
  one's own excellence) stands as root and mother of *inanis gloria* (inordinate appetite for the
  manifestation of excellence). Thus presumption by self-reliance proceeds directly from *inanis
  gloria* (attempting deeds above one's power for display), whereas presumption upon divine mercy
  without conversion proceeds from *superbia* (overvaluing oneself so as to expect exemption from
  divine justice).
  -/
  ip_0214_ordo_causalis_superbiae_et_inanis_gloriae : Prop

  /--
  `IP-0215` (`ST II-II, q. 22, aa. 1-2`; *ST I-II*, q. 90, a. 4; q. 92, a. 2; q. 99, a. 2; Heb. 11:6; Augustine *In Ep. Ioan.* IX; Aristotle *Nicomachean Ethics* X.9):
  Teleological preambles of law (*praeambula ad legem*) and twofold distinction of fear — no
  `Lex` can efficaciously direct a rational creature to `Beatitudo` unless the agent believes God
  exists and rewards (`fides`), expects to attain the promised reward (`spes`), and is restrained
  from transgression by punishment (`timor servilis`). Alongside servile fear as an exterior
  pedagogical preamble (especially explicit in `LexVetus`), `timor filialis` (reverential dread of
  offending or separating from God) grows with charity and pertains directly to the substance and
  precepts of divine law.
  -/
  ip_0215_praeambula_legis_et_duplex_timor : Prop

  /-- Bridge rule tying `IP-0211` to `OrdoModalis` (`conveniens` → `possibile`) and `QualifiedPred` (*simpliciter* vs. *secundum quid*). -/
  bridge_ip_0211_modalitas_et_possibilitas :
    ip_0211_obiectum_spei_et_duplex_possibilitas →
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0212` to deliberate moral agency (`GenusActus.actusHumanus ≠ GenusActus.actusHominis`). -/
  bridge_ip_0212_actus_humanus_et_intellectus :
    ip_0212_conformitas_appetitus_intellectui_falso →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0213` to `CausalitasModus` (*per se* vs. *per accidens*) and `DistinctioReEtRatione`. -/
  bridge_ip_0213_oppositio_per_se_et_affine :
    ip_0213_vitium_affine_contra_medium_spei →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0214` to `DistinctioReEtRatione` (*superbia* vs. *inanis gloria* and twofold presumption). -/
  bridge_ip_0214_origo_duplex_praesumptionis :
    ip_0214_ordo_causalis_superbiae_et_inanis_gloriae →
    ∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS

  /-- Bridge rule tying `IP-0215` to `estLexVera` and suppositional necessity (`OrdoModalis.necessariumExSuppositione` → `possibile`). -/
  bridge_ip_0215_praeambula_et_lex :
    ip_0215_praeambula_legis_et_duplex_timor →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0211`) -/

/--
@provenance st_id="II-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q21_Q22_DeSpe (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so theorems on presumption and the precepts of hope and fear remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe [PhysicalCosmology] where
  /--
  `IP-PHYS-0211` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 21-22`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological or sublunary-motion analogies (such as natural-place inclination compared
  to appetitive motion of hope and fear). Core moral-theological theorems grounded in
  `IP-0211`..`IP-0215` remain strictly invariant when this slot is falsified under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0211_analogiae_physicae_spei_et_praesumptionis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0211` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0211_iff_cosmologia :
    ip_phys_0211_analogiae_physicae_spei_et_praesumptionis ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0211`..`IP-0215` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q21_Q22_DeSpe where
  ip_0211_obiectum_spei_et_duplex_possibilitas :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0212_conformitas_appetitus_intellectui_falso :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_0213_vitium_affine_contra_medium_spei :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0214_ordo_causalis_superbiae_et_inanis_gloriae :=
    ∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS
  ip_0215_praeambula_legis_et_duplex_timor :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  bridge_ip_0211_modalitas_et_possibilitas := fun h => h
  bridge_ip_0212_actus_humanus_et_intellectus := fun h => h
  bridge_ip_0213_oppositio_per_se_et_affine := fun h => h
  bridge_ip_0214_origo_duplex_praesumptionis := fun h => h
  bridge_ip_0215_praeambula_et_lex := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0211`..`IP-0215`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q21_Q22_DeSpe where
  ip_0211_obiectum_spei_et_duplex_possibilitas      := False
  ip_0212_conformitas_appetitus_intellectui_falso   := False
  ip_0213_vitium_affine_contra_medium_spei          := False
  ip_0214_ordo_causalis_superbiae_et_inanis_gloriae := False
  ip_0215_praeambula_legis_et_duplex_timor          := False
  bridge_ip_0211_modalitas_et_possibilitas    := fun h => False.elim h
  bridge_ip_0212_actus_humanus_et_intellectus := fun h => False.elim h
  bridge_ip_0213_oppositio_per_se_et_affine   := fun h => False.elim h
  bridge_ip_0214_origo_duplex_praesumptionis  := fun h => False.elim h
  bridge_ip_0215_praeambula_et_lex            := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0211`..`IP-0215` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q21_Q22_DeSpe) : Prop :=
  P.ip_0211_obiectum_spei_et_duplex_possibilitas ∧
  P.ip_0212_conformitas_appetitus_intellectui_falso ∧
  P.ip_0213_vitium_affine_contra_medium_spei ∧
  P.ip_0214_ordo_causalis_superbiae_et_inanis_gloriae ∧
  P.ip_0215_praeambula_legis_et_duplex_timor

/--
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0211 preserves fittingness-to-possibility modality and the simpliciter/secundum quid distinguo over human vs. divine power in hope."
-/
theorem defaultIP_0211_holds :
    defaultIP.ip_0211_obiectum_spei_et_duplex_possibilitas :=
  ⟨fun M p hConv => M.conv_impl_poss p hConv,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "Peccatum", "ActusHumanus"]
@english_summary "Witness proving IP-0212 preserves the Kernel separation between deliberate human acts and non-deliberate acts for appetitive conformity to false judgment."
-/
theorem defaultIP_0212_holds :
    defaultIP.ip_0212_conformitas_appetitus_intellectui_falso :=
  fun h => GenusActus.noConfusion h

/--
@provenance st_id="II-II.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "Spes", "Timor", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0213 separates per se from per accidens opposition and preserves DistinctioReEtRatione separation."
-/
theorem defaultIP_0213_holds :
    defaultIP.ip_0213_vitium_affine_contra_medium_spei :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="II-II.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praesumptio", "InanisGloria", "Superbia", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0214 inhabits a non-collapsing DistinctioReEtRatione separation for the twofold origin of presumption."
-/
theorem defaultIP_0214_holds :
    defaultIP.ip_0214_ordo_causalis_superbiae_et_inanis_gloriae := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Praeceptum", "Spes", "TimorServilis", "TimorFilialis", "NecessariumExSuppositione"]
@english_summary "Witness proving IP-0215 extracts rational ordination and common-good finality from estLexVera and preserves suppositional necessity to possibility."
-/
theorem defaultIP_0215_holds :
    defaultIP.ip_0215_praeambula_legis_et_duplex_timor :=
  ⟨fun _ hl => ⟨hl.1, hl.2.1⟩,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0211`..`IP-0215` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0211_holds, defaultIP_0212_holds, defaultIP_0213_holds,
   defaultIP_0214_holds, defaultIP_0215_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0211` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0211` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0211` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0211_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe.ip_phys_0211_analogiae_physicae_spei_et_praesumptionis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe.ip_phys_0211_analogiae_physicae_spei_et_praesumptionis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and theological premises on presumption, hope, and fear
(`IP-0211`..`IP-0215`) remain completely intact when `IP-PHYS-0211` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q21_Q22_DeSpe.ip_phys_0211_analogiae_physicae_spei_et_praesumptionis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0211_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q21_Q22_DeSpe
