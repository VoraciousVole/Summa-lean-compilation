import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Mollities", "Pertinacia", "Donum", "Beatitudo", "Praeceptum", "Virtus", "Lex", "LexDivina", "BonumCommune", "MediumRationis", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Possibile", "PerSe", "PerAccidens"]
@english_summary "Explicit isolation of four unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1381..IP-1384) and the modular PhysicalCosmology hook (IP-PHYS-1381; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q138_Q140_DeFortitudine (ST II-II, qq. 138-140, 6 articles on vices opposed to perseverance, the gift of fortitude, and the precepts of fortitude)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q138_Q140_DeFortitudine

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1381` .. `IP-1384`) -/

/--
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Mollities", "Pertinacia", "Virtus", "MediumRationis", "PerSe", "PerAccidens"]
@english_summary "Structure isolating the four unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1381 through IP-1384) presupposed across ST II-II, qq. 138-140 without embedding them inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q138_Q140_DeFortitudine where
  /--
  `IP-1381` (`ST II-II, q. 138, aa. 1-2`; Aristotle *Nicomachean Ethics* II.6 & VII.7; Isidore *Etymologiae* X):
  Rational-mean and twofold-opposition taxonomy of perseverance — every moral `Virtus`
  stands in a `MediumRationis` flanked by contrary vices of defect and excess. Because
  perseverance consists in not forsaking a good on account of long endurance of difficulties
  and toils, it is directly opposed *per se* by defect through effeminacy (*mollities*,
  yielding easily to sorrow from lack of pleasures or toil) and by excess through pertinacity
  (*pertinacia* / *pervicacia*, persisting impudently in one's purpose beyond the rule of
  right reason).
  -/
  ip_1381_medium_perseverantiae_mollities_et_pertinacia : Prop

  /--
  `IP-1382` (`ST II-II, q. 139, a. 1`; *ST I-II*, q. 68, aa. 1-2; *ST II-II*, q. 123, a. 2; Augustine *De Doctrina Christiana* II):
  Distinction between moral `Virtus` and the Gift of Fortitude (*donum fortitudinis*) —
  fortitude denotes firmness of mind in doing good and enduring arduous evils; while the
  moral virtue strengthens human reason against dangers proportionate to human power, man
  cannot by natural strength infallibly overcome every peril to reach eternal `Beatitudo`.
  Hence the Holy Spirit supplies a distinct infused Gift moving the soul *per instinctum
  divinum* (`IdemRe` in firmness of mind, `DifferensRatione` in formal principle of motion).
  -/
  ip_1382_distinctio_virtutis_et_doni_fortitudinis : Prop

  /--
  `IP-1383` (`ST II-II, q. 139, a. 2`; *ST II-II*, q. 121, a. 2; Augustine *De Sermone Domini in Monte* I.4; Matt. 5:6):
  Order of fittingness (`Conveniens`) linking the fourth beatitude and fruits to the gift
  of fortitude — hunger and thirst after justice expresses an unyielding, arduous desire for
  all works of justice despite difficulty, which is fittingly sustained by the gift of
  fortitude (and issues in the fruits of patience and longanimity), distinguishing
  supernatural endurance *simpliciter* from merely natural endurance *secundum quid*.
  -/
  ip_1383_convenientia_quartae_beatitudinis_et_fructuum : Prop

  /--
  `IP-1384` (`ST II-II, q. 140, aa. 1-2`; *ST I-II*, q. 90, a. 4; q. 91, a. 4; q. 99, a. 1):
  Teleological ordination of `LexDivina` and completeness of moral precepts — precepts of
  `Lex` are framed according to the end intended by the legislator (`estLexVera`). Because
  `LexDivina` directs man to eternal beatitude and instructs him completely for right
  living, it suitably gives both affirmative and negative precepts for principal fortitude
  (`q. 140, a. 1`) and for its annexed secondary parts such as patience and perseverance
  (`q. 140, a. 2`).
  -/
  ip_1384_ordinatio_legis_divinae_et_partium_fortitudinis : Prop

  /-- Bridge rule tying `IP-1381` to `MediumVirtutis` (rational mean vs. real mean) and `CausalitasModus` (*per se* vs. *per accidens*). -/
  bridge_ip_1381_medium_et_oppositio :
    ip_1381_medium_perseverantiae_mollities_et_pertinacia →
    (MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-1382` to `DistinctioReEtRatione` (virtue vs. gift of fortitude) and `GenusActus`. -/
  bridge_ip_1382_virtus_et_donum :
    ip_1382_distinctio_virtutis_et_doni_fortitudinis →
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-1383` to `OrdoModalis` (`conveniens` → `possibile`) and `QualifiedPred` (*simpliciter* vs. *secundum quid*). -/
  bridge_ip_1383_beatitudo_et_convenientia :
    ip_1383_convenientia_quartae_beatitudinis_et_fructuum →
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-1384` to `estLexVera` (rational ordination and common good) and `OrdoModalis` (`necessariumExSuppositione` → `possibile`). -/
  bridge_ip_1384_praecepta_legis_divinae :
    ip_1384_ordinatio_legis_divinae_et_partium_fortitudinis →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1381`) -/

/--
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "LexDivina", "StatusViae"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q138_Q140_DeFortitudine (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so theorems on perseverance, the gift of fortitude, and the precepts of fortitude remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine [PhysicalCosmology] where
  /--
  `IP-PHYS-1381` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 138-140`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological or elemental-resistance analogies (such as corporeal yielding to touch
  compared metaphorically to *mollities*). Core moral-theological theorems grounded in
  `IP-1381`..`IP-1384` remain strictly invariant when this slot is falsified under
  `ModernDetachedCosmology`.
  -/
  ip_phys_1381_analogiae_physicae_fortitudinis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1381` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_1381_iff_cosmologia :
    ip_phys_1381_analogiae_physicae_fortitudinis ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1381`..`IP-1384` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q138_Q140_DeFortitudine where
  ip_1381_medium_perseverantiae_mollities_et_pertinacia :=
    (MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_1382_distinctio_virtutis_et_doni_fortitudinis :=
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_1383_convenientia_quartae_beatitudinis_et_fructuum :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_1384_ordinatio_legis_divinae_et_partium_fortitudinis :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  bridge_ip_1381_medium_et_oppositio := fun h => h
  bridge_ip_1382_virtus_et_donum := fun h => h
  bridge_ip_1383_beatitudo_et_convenientia := fun h => h
  bridge_ip_1384_praecepta_legis_divinae := fun h => h

/-- Suspended baseline in which all four bridge premises (`IP-1381`..`IP-1384`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q138_Q140_DeFortitudine where
  ip_1381_medium_perseverantiae_mollities_et_pertinacia   := False
  ip_1382_distinctio_virtutis_et_doni_fortitudinis        := False
  ip_1383_convenientia_quartae_beatitudinis_et_fructuum   := False
  ip_1384_ordinatio_legis_divinae_et_partium_fortitudinis := False
  bridge_ip_1381_medium_et_oppositio      := fun h => False.elim h
  bridge_ip_1382_virtus_et_donum          := fun h => False.elim h
  bridge_ip_1383_beatitudo_et_convenientia := fun h => False.elim h
  bridge_ip_1384_praecepta_legis_divinae  := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-1381`..`IP-1384` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q138_Q140_DeFortitudine) : Prop :=
  P.ip_1381_medium_perseverantiae_mollities_et_pertinacia ∧
  P.ip_1382_distinctio_virtutis_et_doni_fortitudinis ∧
  P.ip_1383_convenientia_quartae_beatitudinis_et_fructuum ∧
  P.ip_1384_ordinatio_legis_divinae_et_partium_fortitudinis

/--
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Perseverantia", "Mollities", "Pertinacia", "MediumRationis", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1381 separates the rational mean of perseverance from real mean and per se from per accidens opposition."
-/
theorem defaultIP_1381_holds :
    defaultIP.ip_1381_medium_perseverantiae_mollities_et_pertinacia :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="II-II.q139.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Donum", "Virtus", "IdemRe", "DifferensRatione", "ActusHumanus"]
@english_summary "Witness proving IP-1382 inhabits a non-collapsing DistinctioReEtRatione separation between virtue and gift of fortitude and preserves deliberate human agency."
-/
theorem defaultIP_1382_holds :
    defaultIP.ip_1382_distinctio_virtutis_et_doni_fortitudinis := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩, fun h => GenusActus.noConfusion h⟩
  decide

/--
@provenance st_id="II-II.q139.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Conveniens", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1383 preserves fittingness-to-possibility modality and the simpliciter/secundum quid distinguo for the fourth beatitude and fruits."
-/
theorem defaultIP_1383_holds :
    defaultIP.ip_1383_convenientia_quartae_beatitudinis_et_fructuum :=
  ⟨fun M p hConv => M.conv_impl_poss p hConv,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q140.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Praeceptum", "Fortitudo", "BonumCommune", "NecessariumExSuppositione"]
@english_summary "Witness proving IP-1384 extracts rational ordination and common-good finality from estLexVera and preserves suppositional necessity to possibility."
-/
theorem defaultIP_1384_holds :
    defaultIP.ip_1384_ordinatio_legis_divinae_et_partium_fortitudinis :=
  ⟨fun _ hl => ⟨hl.1, hl.2.1⟩,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1381`..`IP-1384` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_1381_holds, defaultIP_1382_holds, defaultIP_1383_holds, defaultIP_1384_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1381` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1381` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-1381` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1381_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine.ip_phys_1381_analogiae_physicae_fortitudinis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine.ip_phys_1381_analogiae_physicae_fortitudinis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and theological premises on perseverance, the gift
of fortitude, and the precepts of fortitude (`IP-1381`..`IP-1384`) remain completely intact when
`IP-PHYS-1381` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q138_Q140_DeFortitudine.ip_phys_1381_analogiae_physicae_fortitudinis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1381_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q138_Q140_DeFortitudine
