import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "PeccatumMortale", "PeccatumVeniale", "Ius", "Lex", "Virtus", "Vitium", "Intentio", "Voluntarium", "Habitus", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRei", "MediumRationis", "ActusHumanus", "ActusHominis", "Poena", "Medicina"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1051..IP-1055) and the modular PhysicalCosmology presupposition (IP-PHYS-1051; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q105_Q109_DeIustitia (ST II-II, qq. 105-109, 20 articles on disobedience, thankfulness, ingratitude, vengeance, and truth)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q105_Q109_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1051` .. `IP-1055`) -/

/--
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "Iustitia", "Ratio", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1051..IP-1055) presupposed across ST II-II, qq. 105-109 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q105_Q109_DeIustitia where
  /--
  `IP-1051` (`ST II-II, q. 105, aa. 1-2`; Rom. 13:2; Ambrose *De Parad.* VIII; Gregory *Moral.* XXXI):
  Hierarchical subordination of human authority to divine ordinance, teleological formal
  specification by *contemptus praecepti*, and the *nemo tenetur ad impossibile* limit —
  mortal sin severs charity (spiritual life), and because God's precepts include obedience to
  legitimate superiors (*qui potestati resistit, Dei ordinationi resistit*), formal disobedience
  is mortal as contrary both to love of God and to the obedience due our neighbor-superior
  (`q. 105, a. 1`). Since moral species derives from the end (`q. 105, a. 1 ad 1`), venial sin
  falls *praeter praeceptum* rather than *contra praeceptum*, material transgressions for another
  end are not formally disobedience, and unfulfillable heaps of human precepts excuse subjects
  because no one is bound to the impossible (`q. 105, a. 1 ad 3`). Gravity scales twofold
  (`q. 105, a. 2`): *ex parte praecipientis* (higher authority overrides lower; disobeying God
  exceeds disobeying man) and *ex parte rei praeceptae* (commands nearer the commander's end
  bind more grievously), while direct contempt of God (such as blasphemy) or of the commander
  surpasses bare contempt of the precept.
  -/
  ip_1051_ordo_auctoritatis_et_contemptus_praecepti : Prop

  /--
  `IP-1052` (`ST II-II, q. 106, aa. 1-6`; Pseudo-Dionysius *De Div. Nom.* I; Aristotle
  *Nic. Eth.* III, V.11, VIII.13-14; Seneca *De Benef.* I-VI):
  Dionysian circularity of cause and effect (*omnis effectus naturaliter convertitur ad suam
  causam*), causal graduation of debts, and *debitum morale* vs. *debitum legale* in gratitude —
  debts specify distinct annexed virtues according to their causal principles (`q. 106, a. 1`:
  God -> religion; parents -> piety; dignitaries -> observance; private benefactors -> gratitude),
  and because a benefactor stands as cause to the beneficiary, natural order requires turning
  back in honor, reverence, and aid when needed (`q. 106, a. 3`). Unlike commutative justice's
  *debitum legale* (measured by *aequalitas rei* and owed at once, `q. 106, a. 1 ad 2, a. 4 ad 1,
  a. 5`), gratitude governs a *debitum morale* measured by *aequalitas voluntatum* (`q. 106, a. 6
  ad 3`), prioritizing the benefactor's *affectus* over the outward deed (`q. 106, a. 5`),
  timing repayment to the benefactor's convenience (`q. 106, a. 4`), judging singular action
  relative to the recipient (`q. 106, a. 2`: the penitent's gratuitous pardon vs. the innocent's
  greater absolute gift), and inclining to return something *gratis* beyond mere equivalence
  (`q. 106, a. 6`).
  -/
  ip_1052_reductio_ad_causam_et_debitum_gratitudinis : Prop

  /--
  `IP-1053` (`ST II-II, q. 107, aa. 1-4`; Aristotle *Nic. Eth.* IV.1; Seneca *De Benef.* II, III, VII):
  Privative specification of vice by deficiency, inverse order of destruction vs. generation,
  and remedial patience toward the ungrateful — because deficiency opposes virtue more sharply
  than excess (`q. 107, a. 2`) and every privation takes its species from its opposite habit,
  ingratitude is a single special sin (`q. 107, a. 1-2`) ordered across three degrees in which
  what is last in generation (repaying -> expressing thanks -> recognizing the favor) becomes
  first in destruction (failing to repay -> declining to acknowledge -> forgetting or despising,
  and positively returning evil for good). Mere omission of liberal repayment is venial
  (*praeter caritatem*, `q. 107, a. 3 ad 2`), becoming mortal only through inward contempt or
  withholding what the benefactor strictly needs (`q. 107, a. 3`); and a benefactor acts as a
  kindly physician rather than a hasty punisher, healing ingratitude with repeated favors unless
  persisting kindness renders the recipient worse (`q. 107, a. 4`).
  -/
  ip_1053_privatio_deficiens_et_ordo_destructionis : Prop

  /--
  `IP-1054` (`ST II-II, q. 108, aa. 1-4`; Aristotle *Nic. Eth.* II.1, III.1; Cicero
  *De Invent. Rhet.* II; Augustine *De Civ. Dei* I.9, XXI, *De Serm. Dom.* I, *Quaest. sup. Jos.* VIII):
  Natural irascible inclination against harm, teleological governance of penal evil, and the
  retributive-vs.-medicinal split in punishment — because aptitude for virtue is natural
  (*Nic. Eth.* II.1) and the irascible appetite naturally resists harm, vengeance is a special
  virtue distinct from cruelty (excess) and remissness (deficiency, `q. 108, a. 2`). Vengeance is
  lawful only when the avenger intends a due good (amendment, deterrence, justice, divine honor)
  under divine rank (*minister Dei*, Rom. 13:4, `q. 108, a. 1`), restraining the non-virtuous by
  depriving them of cherished temporal goods (`q. 108, a. 3`). Crucially, `q. 108, a. 4`
  distinguishes punishment *sub ratione poenae* (demanding voluntary guilt, including original
  sin and fear-compelled mixed acts `ad 4`) from punishment *sub ratione medicinae* (touching
  lesser temporal goods without personal fault for probation, corporate solidarity, or legal
  forfeiture, though human courts may never inflict *poena inflictiva* on the innocent `ad 2`).
  -/
  ip_1054_inclinatio_irascibilis_et_poena_duplex : Prop

  /--
  `IP-1055` (`ST II-II, q. 109, aa. 1-4`; Aristotle *Nic. Eth.* IV.7; Augustine *De Nat. Boni* III; 2 Cor. 12:6):
  Convertibility of *verum* and *bonum* under distinct *rationes*, semiotic order as a moral
  mean, and the social necessity of truthfulness as an annexed part of justice — although *verum*
  and *bonum* coincide *secundum suppositum*, they exceed one another *secundum rationem*
  (`q. 109, a. 2 ad 1`), allowing truth as a special good to ground a special moral virtue
  distinct from *veritas vitae* and *veritas iustitiae* (`q. 109, a. 2 ad 3, a. 3 ad 3`). Because
  good consists in order (*De Nat. Boni* III), truthfulness duly orders external signs (words
  or deeds) to the things signified about oneself (`q. 109, a. 1-2`), observing a twofold mean
  of equality and due circumstance (`q. 109, a. 1 ad 3`). Since man is a social animal unable to
  live in society without mutual trust (`q. 109, a. 3 ad 1`), truthfulness is annexed to justice
  via a *debitum morale* of equity (`q. 109, a. 3`), and prudence inclines toward affirming less
  rather than boasting, without ever permitting false denial (`q. 109, a. 4`).
  -/
  ip_1055_convertibilitas_rationum_et_medium_signorum : Prop

  /-- Bridge rule tying `IP-1051` to `GradusEntis` hierarchy, `CausalitasModus` (formal vs. material disobedience), and `estLexVera`. -/
  bridge_ip_1051_gradus_auctoritatis_et_causa :
    ip_1051_ordo_auctoritatis_et_contemptus_praecepti →
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)

  /-- Bridge rule tying `IP-1052` to `SpeciesIuris`, `DistinctioReEtRatione` (*debitum legale* vs. *morale*), and `OrdoModalis`. -/
  bridge_ip_1052_debitum_morale_et_singularia :
    ip_1052_reductio_ad_causam_et_debitum_gratitudinis →
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "retributio") (Ratio.mk "retributio") ∧
      D.differensRatione (Ratio.mk "debitumLegale") (Ratio.mk "debitumMorale")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-1053` to `MediumVirtutis` and `QualifiedPred` separation of venial omission from formal contempt. -/
  bridge_ip_1053_privatio_et_gradus_ingratitudinis :
    ip_1053_privatio_deficiens_et_ordo_destructionis →
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "omissioRetributionisMortalis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "omissioRetributionisMortalis"))

  /-- Bridge rule tying `IP-1054` to `GenusActus`, `DistinctioReEtRatione` (*poena* vs. *medicina*), and `QualifiedPred`. -/
  bridge_ip_1054_poena_et_medicina_distinguo :
    ip_1054_inclinatio_irascibilis_et_poena_duplex →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "malumPoenae") (Ratio.mk "malumPoenae") ∧
      D.differensRatione (Ratio.mk "ratioPoenae") (Ratio.mk "ratioMedicinae")) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-1055` to `DistinctioReEtRatione` (*verum* vs. *bonum*), `PerSeNotumStatus`, and `OrdoModalis` (*conveniens* -> *possibile*). -/
  bridge_ip_1055_verum_bonum_et_debitum_sociale :
    ip_1055_convertibilitas_rationum_et_medium_signorum →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "verumEtBonumSupposito") (Ratio.mk "verumEtBonumSupposito") ∧
      D.differensRatione (Ratio.mk "ratioVeri") (Ratio.mk "ratioBoni")) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1051`) -/

/--
@provenance st_id="II-II.q108.a4" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis", "Ratio"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q105_Q109_DeIustitia (PhysicalCosmology flagged st_ids: none), isolating incidental Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-1051` (PhysicalCosmology flagged `st_ids`: none; cf. incidental natural-effect
  conversion framing in `ST II-II, q. 106, a. 3`, non-voluntary bodily defect in `q. 107, a. 1
  ad 2`, animal irascible defense in `q. 108, a. 2`, and somatic disqualification by leprosy in
  `q. 108, a. 4 ad 2`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  hypotheses (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`,
  `animatioSuccessivaEmbryonis`) strictly behind `PhysicalCosmology`. Core moral and juridical
  theorems on disobedience, gratitude, ingratitude, vengeance, and truth (`IP-1051`..`IP-1055`)
  remain completely invariant when `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1051_incidental_natural_philosophy_framing : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1051` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1051_iff_cosmology :
    ip_phys_1051_incidental_natural_philosophy_framing ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.animatioSuccessivaEmbryonis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1051`..`IP-1055` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q105_Q109_DeIustitia where
  ip_1051_ordo_auctoritatis_et_contemptus_praecepti :=
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)
  ip_1052_reductio_ad_causam_et_debitum_gratitudinis :=
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "retributio") (Ratio.mk "retributio") ∧
      D.differensRatione (Ratio.mk "debitumLegale") (Ratio.mk "debitumMorale")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1053_privatio_deficiens_et_ordo_destructionis :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "omissioRetributionisMortalis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "omissioRetributionisMortalis"))
  ip_1054_inclinatio_irascibilis_et_poena_duplex :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "malumPoenae") (Ratio.mk "malumPoenae") ∧
      D.differensRatione (Ratio.mk "ratioPoenae") (Ratio.mk "ratioMedicinae")) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_1055_convertibilitas_rationum_et_medium_signorum :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "verumEtBonumSupposito") (Ratio.mk "verumEtBonumSupposito") ∧
      D.differensRatione (Ratio.mk "ratioVeri") (Ratio.mk "ratioBoni")) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  bridge_ip_1051_gradus_auctoritatis_et_causa := fun h => h
  bridge_ip_1052_debitum_morale_et_singularia   := fun h => h
  bridge_ip_1053_privatio_et_gradus_ingratitudinis := fun h => h
  bridge_ip_1054_poena_et_medicina_distinguo    := fun h => h
  bridge_ip_1055_verum_bonum_et_debitum_sociale := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1051`..`IP-1055`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q105_Q109_DeIustitia where
  ip_1051_ordo_auctoritatis_et_contemptus_praecepti    := False
  ip_1052_reductio_ad_causam_et_debitum_gratitudinis   := False
  ip_1053_privatio_deficiens_et_ordo_destructionis     := False
  ip_1054_inclinatio_irascibilis_et_poena_duplex       := False
  ip_1055_convertibilitas_rationum_et_medium_signorum  := False
  bridge_ip_1051_gradus_auctoritatis_et_causa    := fun h => False.elim h
  bridge_ip_1052_debitum_morale_et_singularia      := fun h => False.elim h
  bridge_ip_1053_privatio_et_gradus_ingratitudinis := fun h => False.elim h
  bridge_ip_1054_poena_et_medicina_distinguo       := fun h => False.elim h
  bridge_ip_1055_verum_bonum_et_debitum_sociale    := fun h => False.elim h

/--
@provenance st_id="II-II.q105.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Lex", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1051 separates divine from created authority, per se formal disobedience from per accidens transgression, and extracts rational-common-good law conditions."
-/
theorem defaultIP_1051_holds :
    defaultIP.ip_1051_ordo_auctoritatis_et_contemptus_praecepti :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun h => CausalitasModus.noConfusion h,
   fun _ hl => ⟨hl.1, hl.2.1⟩⟩

/--
@provenance st_id="II-II.q106.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Ius", "IdemRe", "DifferensRatione", "Conveniens"]
@english_summary "Witness proving IP-1052 distinguishes domestic/paternal from positive right, separates debitum legale from debitum morale conceptually, and preserves fittingness without absolute necessity."
-/
theorem defaultIP_1052_holds :
    defaultIP.ip_1052_reductio_ad_causam_et_debitum_gratitudinis := by
  refine ⟨fun h => SpeciesIuris.noConfusion h, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩,
    conveniens_non_est_necessariumAbsolute⟩
  decide

/--
@provenance st_id="II-II.q107.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ingratitudo", "MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1053 separates real from rational mean and distinguishes non-mortal omission from simpliciter mortal ingratitude."
-/
theorem defaultIP_1053_holds :
    defaultIP.ip_1053_privatio_deficiens_et_ordo_destructionis := by
  refine ⟨fun h => MediumVirtutis.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q108.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vindicatio", "Poena", "Medicina", "ActusHumanus", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1054 preserves deliberate act distinction, separates retributive poena from medicinal punishment conceptually, and upholds simpliciter vs. secundum quid separation."
-/
theorem defaultIP_1054_holds :
    defaultIP.ip_1054_inclinatio_irascibilis_et_poena_duplex := by
  refine ⟨fun h => GenusActus.noConfusion h, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩,
    fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩
  decide

/--
@provenance st_id="II-II.q109.a2" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Veritas", "IdemRe", "DifferensRatione", "QuoadSe", "QuoadNos", "Conveniens"]
@english_summary "Witness proving IP-1055 preserves real identity with conceptual distinction between verum and bonum, quoad se vs. quoad nos asymmetry, and fittingness-to-possibility."
-/
theorem defaultIP_1055_holds :
    defaultIP.ip_1055_convertibilitas_rationum_et_medium_signorum := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩,
    perSeNotum_quoadSe_non_semper_quoadNos,
    fun M p hp => M.conv_impl_poss p hp⟩
  decide

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1051`..`IP-1055` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1051_ordo_auctoritatis_et_contemptus_praecepti ∧
    defaultIP.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
    defaultIP.ip_1053_privatio_deficiens_et_ordo_destructionis ∧
    defaultIP.ip_1054_inclinatio_irascibilis_et_poena_duplex ∧
    defaultIP.ip_1055_convertibilitas_rationum_et_medium_signorum :=
  ⟨defaultIP_1051_holds, defaultIP_1052_holds, defaultIP_1053_holds,
   defaultIP_1054_holds, defaultIP_1055_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1051_ordo_auctoritatis_et_contemptus_praecepti ∧
    ¬ suspendedIP.ip_1051_ordo_auctoritatis_et_contemptus_praecepti ∧
    defaultIP.ip_1055_convertibilitas_rationum_et_medium_signorum ∧
    ¬ suspendedIP.ip_1055_convertibilitas_rationum_et_medium_signorum :=
  ⟨defaultIP_1051_holds, id, defaultIP_1055_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1051` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1051` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1051` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1051_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia.ip_phys_1051_incidental_natural_philosophy_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia.ip_phys_1051_incidental_natural_philosophy_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1051`..`IP-1055` remain completely intact when `IP-PHYS-1051`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1051_ordo_auctoritatis_et_contemptus_praecepti ∧
     defaultIP.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
     defaultIP.ip_1053_privatio_deficiens_et_ordo_destructionis ∧
     defaultIP.ip_1054_inclinatio_irascibilis_et_poena_duplex ∧
     defaultIP.ip_1055_convertibilitas_rationum_et_medium_signorum) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia.ip_phys_1051_incidental_natural_philosophy_framing
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1051_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q105_Q109_DeIustitia
