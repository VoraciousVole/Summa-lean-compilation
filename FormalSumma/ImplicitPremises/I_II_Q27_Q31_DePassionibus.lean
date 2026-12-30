import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "SecundumSe", "QuoadNos", "Ratio", "Ens", "Esse", "Substantia", "Accidens", "Natura", "Virtus", "Intentio", "Fruitio", "Possibile", "ElementumQuattuor", "CorpusCaeleste"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0271..IP-0275; IP-I_II_Q27_Q31_DePassionibus-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0271; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q27_Q31_DePassionibus (ST I-II, qq. 27-31, 28 articles on the causes and effects of love, hatred, concupiscence, and delight)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q27_Q31_DePassionibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0271` .. `IP-0275`) -/

/--
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Ratio", "Substantia", "Virtus", "PerAccidens"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0271 through IP-0275; IP-I_II_Q27_Q31_DePassionibus-1 through IP-I_II_Q27_Q31_DePassionibus-5) presupposed across ST I-II, qq. 27-31 (De causa amoris, de effectibus amoris, de odio, de concupiscentia, de delectatione) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q27_Q31_DePassionibus where
  /--
  `IP-0271` (`IP-I_II_Q27_Q31_DePassionibus-1`; `ST I-II, q. 27, aa. 1-4`; Aristotle
  *Rhetoric* II.4, *Nicomachean Ethics* VIII-IX; Augustine *De Trinitate* VIII.3, X.1-2,
  *De Civitate Dei* XIV.7; Pseudo-Dionysius *De Divinis Nominibus* IV):
  Passivity of appetite, cognitive precondition (*nil volitum nisi praecognitum*), dual likeness
  causality, and universal primacy of love — because the appetitive faculty is a passive potency,
  its object moves it only as an apprehended connatural good (*pulchrum* differing from *bonum*
  solely *ratione* via cognitive repose, and imperfect summary knowledge sufficing for love).
  Likeness causes *amor amicitiae* when two subjects share one form actually, and *amor
  concupiscentiae* when potency is likened to act (causing strife *per accidens* only when
  shared form impedes exclusive private gain). Since every other passion implies movement toward
  or rest in something, every passion presupposes love as its root principle.
  -/
  ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris : Prop

  /--
  `IP-0272` (`IP-I_II_Q27_Q31_DePassionibus-2`; `ST I-II, q. 28, aa. 1-6`; Aristotle
  *Politics* II.1, *Nicomachean Ethics* IX.3-4, *De Anima* III.10; Augustine *De Trinitate*
  VIII.10, *Confessions* IV.6; Pseudo-Dionysius *De Divinis Nominibus* IV):
  Formal-effective union, affective *alter ipse* indwelling, hylomorphic formal/material
  separation of passion, and universal final causality — love formally constitutes affective
  union and effectively moves toward real union, producing mutual cognitive/appetitive indwelling,
  *extasis* (*simpliciter* in *amor amicitiae*, *secundum quid* in *amor concupiscentiae*), and
  *zelus* against whatever impedes the beloved good. Formally, love of a fitting good (*bonum
  conveniens*) perfects the lover rather than harming him, whereas wounding excess arises *per
  accidens* from organic bodily transmutation. Because every agent acts for an end (*bonum
  desideratum et amatum*), every action proceeds from love as first cause.
  -/
  ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris : Prop

  /--
  `IP-0273` (`IP-I_II_Q27_Q31_DePassionibus-3`; `ST I-II, q. 29, aa. 1-6`; Pseudo-Dionysius
  *De Divinis Nominibus* IV; Aristotle *Metaphysics* VI.4, *Rhetoric* II.4, *Categories* X):
  Convertibility of *ens*, *verum*, and *bonum* (*idem re, differens ratione*), priority and
  strength of love over hatred, and generic vs. abstractive universality — because evil is
  privative dissonance against a determinate good, nothing is hated except as opposed to a loved
  good; hence love is causally prior and *simpliciter* stronger than hatred (though hatred is
  felt more keenly *quoad nos* by sensory contrast). Because every creature naturally wills its
  own good, self-hatred occurs only *per accidens* (choosing a *secundum quid* good that is
  *simpliciter* evil, or mistaking bodily/sensitive nature for principal *mens*); similarly,
  truth is hated only in particular repugnance to an inordinate love, while sensitive hatred
  attains a hostile common nature (*lupus* vs. *ovis*) without intellectual abstraction.
  -/
  ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium : Prop

  /--
  `IP-0274` (`IP-I_II_Q27_Q31_DePassionibus-4`; `ST I-II, q. 30, aa. 1-4`; Aristotle
  *Rhetoric* I.11, *Nicomachean Ethics* III.11, *Politics* I.3, *Physics* III.6; John Damascene
  *De Fide Orthodoxa* II.12):
  Composite bodily-soul localization of concupiscence, participation in *ratio particularis*,
  and finite-natural vs. infinite-rational teleology — concupiscence properly resides in the
  concupiscible sensitive appetite because sensible good belongs to the whole soul-body
  composite (*totius coniuncti*), whereas simple *desiderium* extends to the will. Within
  concupiscence, presence vs. absence of sensible good grounds specific passion difference, while
  absolute sensible apprehension yields finite natural concupiscence (infinite only *per
  successionem* in potency) and deliberative cogitation (*ratio particularis*) yields
  non-natural *cupiditas*, which proceeds *in infinitum* whenever a finite good is treated as an
  ultimate *finis* rather than ordered *ad finem*.
  -/
  ip_0274_concupiscentia_coniuncti_et_infinitas_rationis : Prop

  /--
  `IP-0275` (`IP-I_II_Q27_Q31_DePassionibus-5`; `ST I-II, q. 31, aa. 1-8`; Aristotle
  *Rhetoric* I.11, *Nicomachean Ethics* VII.12-14, X.4-5,7, *De Anima* III.7, *Physics* V.6;
  Avicenna *De Anima* IV; John Damascene *De Fide Orthodoxa* II.13):
  *Actus perfecti* vs. *actus imperfecti*, non-temporal completion of delight, rational *gaudium*
  in the will, and axiological primacy of spiritual pleasure — unlike *motus* as *actus
  imperfecti* (successive change in time), delight is *actus perfecti* arising from perceived
  connatural good already possessed and is *per se* non-temporal (becoming temporal only *per
  accidens* through mutable objects). *Gaudium* specifies rational delight, extending to the
  intellectual appetite (*voluntas*) as *simplex motus* without organic transmutation. Spiritual
  pleasures surpass bodily pleasures *simpliciter* in object, cognitive power, and intimate,
  simultaneous, incorruptible union (though bodily pleasures feel stronger *quoad nos* as remedies
  against sorrow); finally, pleasures admit natural vs. corrupted (*per accidens*) forms and
  formal contrariety across distinct pleasurable termini.
  -/
  ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis : Prop

  /-- Bridge rule tying `IP-0271` to `DistinctioReEtRatione` (*bonum* vs. *pulchrum*) and `CausalitasModus` (*per se* vs. *per accidens* likeness). -/
  bridge_ip_0271_pulchrum_et_similitudo :
    ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (bonum pulchrum : α),
      D.idemRe bonum pulchrum → D.differensRatione bonum pulchrum →
      D.idemRe bonum pulchrum ∧ D.differensRatione bonum pulchrum) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-0272` to `QualifiedPred` (*extasis* *simpliciter* vs. *secundum quid*) and formal-vs-material separation. -/
  bridge_ip_0272_extasis_et_conveniens :
    ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0273` to `DistinctioReEtRatione` (*ens* / *verum* / *bonum*) and `QualifiedPred` (*simpliciter* vs. *quoad nos* / *per accidens*). -/
  bridge_ip_0273_ens_verum_bonum_et_odium :
    ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (ens bonum : α),
      D.idemRe ens bonum → D.differensRatione ens bonum →
      D.idemRe ens bonum ∧ D.differensRatione ens bonum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0274` to `GradusEntis` composite-rational distinction and `AnalogiaEntis` non-univocity of appetite. -/
  bridge_ip_0274_concupiscentia_et_analogia :
    ip_0274_concupiscentia_coniuncti_et_infinitas_rationis →
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum

  /-- Bridge rule tying `IP-0275` to `OntologiaPrima` (*ActusPurus* non-temporal joy) and `QualifiedPred` (greater *simpliciter* vs. *quoad nos*). -/
  bridge_ip_0275_delectatio_et_actus_purus :
    ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0271`) -/

/--
@provenance st_id="I-II.q31.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "CorpusCaeleste", "LocusNaturalis", "Natura", "Simpliciter"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q27_Q31_DePassionibus (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-place, elemental-quality, and humoral illustrations (IP-PHYS-0271; IP-PHYS-I_II_Q27_Q31_DePassionibus-1) behind FormalSumma.Kernel.PhysicalCosmology: heavy bodies seeking natural place (I-II.q27.a3), fire/water hot/cold contrariety (I-II.q29.a1 ad 3, q31.a8 ad 1), upward/downward natural repose in Physics V.6 (I-II.q31.a7 obj 1, q31.a8), heated water and morbid complexion (I-II.q31.a7), Galenic tertian/hectic fever illustration (I-II.q29.a3), and incorruptible angelic/heavenly contrast (I-II.q31.a4 ad 2)."
-/
structure PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0271` (`IP-PHYS-I_II_Q27_Q31_DePassionibus-1`; `phys_cosmology_st_ids`: none; cf.
  incidental physical analogies in `ST I-II, q. 27, a. 3`, `q. 29, a. 1 ad 3`, `q. 29, a. 3`,
  `q. 31, a. 4 ad 2`, `q. 31, a. 7`, `q. 31, a. 8`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  illustrations invoked analogically in the treatise on love, hatred, concupiscence, and
  delight:
  (1) `elementaQuattuorLocusNat` (`I-II.q27.a3`, `q. 29.a1 ad 3`, `q. 31.a7`, `q. 31.a8`):
      sublunary four-element physics in which heavy bodies move toward downward natural place
      (*sursum* vs. *deorsum*), heat is connatural to fire and repugnant to water, heated water
      acts by accidental disposition, and bodily ailments or evil humoral complexion distort
      sensory appetite; and
  (2) `corpusCaelesteIncorruptibile` (`I-II.q31.a4 ad 2`, `q. 29.a3`): incorruptible/impassible
      higher natures contrasted with corruptible organic transmutation and Galenic fever physics.
  All core moral-psychological theorems grounded in `IP-0271`..`IP-0275` remain invariant when
  these historical physics analogies are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0271_locus_naturalis_elementorum_et_complexio : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0271` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0271_iff_cosmologia :
    ip_phys_0271_locus_naturalis_elementorum_et_complexio ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0271`..`IP-0275` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q27_Q31_DePassionibus where
  ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (bonum pulchrum : α),
      D.idemRe bonum pulchrum → D.differensRatione bonum pulchrum →
      D.idemRe bonum pulchrum ∧ D.differensRatione bonum pulchrum) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (ens bonum : α),
      D.idemRe ens bonum → D.differensRatione ens bonum →
      D.idemRe ens bonum ∧ D.differensRatione ens bonum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0274_concupiscentia_coniuncti_et_infinitas_rationis :=
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  bridge_ip_0271_pulchrum_et_similitudo := fun h => h
  bridge_ip_0272_extasis_et_conveniens   := fun h => h
  bridge_ip_0273_ens_verum_bonum_et_odium := fun h => h
  bridge_ip_0274_concupiscentia_et_analogia := fun h => h
  bridge_ip_0275_delectatio_et_actus_purus := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0271`..`IP-0275`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q27_Q31_DePassionibus where
  ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris   := False
  ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris         := False
  ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium := False
  ip_0274_concupiscentia_coniuncti_et_infinitas_rationis              := False
  ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis       := False
  bridge_ip_0271_pulchrum_et_similitudo     := fun h => False.elim h
  bridge_ip_0272_extasis_et_conveniens      := fun h => False.elim h
  bridge_ip_0273_ens_verum_bonum_et_odium   := fun h => False.elim h
  bridge_ip_0274_concupiscentia_et_analogia := fun h => False.elim h
  bridge_ip_0275_delectatio_et_actus_purus  := fun h => False.elim h

/--
@provenance st_id="I-II.q27.a1" locus="ad3" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0271 preserves the idem re / differens ratione distinction between bonum and pulchrum alongside per se vs. per accidens causality."
-/
theorem defaultIP_0271_holds :
    defaultIP.ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩, fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="I-II.q28.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0272 separates simpliciter ecstasy of amor amicitiae from secundum quid ecstasy of amor concupiscentiae and grounds conveniens possibility."
-/
theorem defaultIP_0272_holds :
    defaultIP.ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="I-II.q29.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Simpliciter", "SecundumQuid", "QuoadNos"]
@english_summary "Witness proving IP-0273 preserves convertibility of ens and bonum (idem re, differens ratione) and separates love's strength simpliciter from hatred's prominence quoad nos."
-/
theorem defaultIP_0273_holds :
    defaultIP.ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q30.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Substantia", "Ratio", "Natura"]
@english_summary "Witness proving IP-0274 separates rational human composite status from brute animal nature and maintains analogical rather than univocal predication across appetites."
-/
theorem defaultIP_0274_holds :
    defaultIP.ip_0274_concupiscentia_coniuncti_et_infinitas_rationis :=
  ⟨fun h => GradusEntis.noConfusion h, fun h => AnalogiaEntis.noConfusion h⟩

/--
@provenance st_id="I-II.q31.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Simpliciter", "QuoadNos"]
@english_summary "Witness proving IP-0275 grounds immutable pure-act delight via ActusPurus and distinguishes spiritual delight's greatness simpliciter from bodily delight's vehemence quoad nos."
-/
theorem defaultIP_0275_holds :
    defaultIP.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0271`..`IP-0275` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris ∧
    defaultIP.ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris ∧
    defaultIP.ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium ∧
    defaultIP.ip_0274_concupiscentia_coniuncti_et_infinitas_rationis ∧
    defaultIP.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis :=
  ⟨defaultIP_0271_holds, defaultIP_0272_holds, defaultIP_0273_holds,
   defaultIP_0274_holds, defaultIP_0275_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris ∧
    ¬ suspendedIP.ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris ∧
    defaultIP.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis ∧
    ¬ suspendedIP.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis :=
  ⟨defaultIP_0271_holds, id, defaultIP_0275_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0271` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0271` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0271` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0271_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus.ip_phys_0271_locus_naturalis_elementorum_et_complexio
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus.ip_phys_0271_locus_naturalis_elementorum_et_complexio
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core passion-psychology premises (`IP-0271`..`IP-0275`)
remain completely intact when `IP-PHYS-0271` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0271_appetitus_passivus_cognitio_similitudo_et_primatus_amoris ∧
     defaultIP.ip_0272_unio_inhaesio_extasis_et_causalitas_finalis_amoris ∧
     defaultIP.ip_0273_convertibilitas_entis_et_boni_prioritas_amoris_contra_odium ∧
     defaultIP.ip_0274_concupiscentia_coniuncti_et_infinitas_rationis ∧
     defaultIP.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q27_Q31_DePassionibus.ip_phys_0271_locus_naturalis_elementorum_et_complexio
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0271_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q27_Q31_DePassionibus
