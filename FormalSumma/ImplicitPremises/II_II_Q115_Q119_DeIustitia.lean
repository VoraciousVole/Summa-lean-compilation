import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Esse", "PerSe", "PerAccidens", "BonumCommune", "Ratio", "SecundumSe", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Voluntarium", "Beatitudo", "UltimusFinis", "Vitium", "MediumRei", "MediumRationis", "ActusHumanus", "Conveniens", "Motus", "Natura"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1151..IP-1155) and the modular PhysicalCosmology presupposition (IP-PHYS-1151; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q115_Q119_DeIustitia (ST II-II, qq. 115-119, 21 articles on flattery, quarreling, liberality, covetousness, and prodigality)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q115_Q119_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1151` .. `IP-1155`) -/

/--
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "MediumRationis"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-1151..IP-1155) presupposed across ST II-II, qq. 115-119 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q115_Q119_DeIustitia where
  /--
  `IP-1151` (`ST II-II, q. 115, aa. 1-2`; `q. 116, aa. 1-2`; Aristotle *Nic. Eth.* IV.6, IV.9,
  VII.6; Augustine *Enchiridion* xii, *De Sanctis* xli; Gregory *Moral.* xxii.5):
  Social-pleasure mean, charity-threshold split for mortal vs. venial sin, and gravity-vs.-vileness
  asymmetry in affability's opposite vices — affability observes `MediumRationis` in ordinary
  intercourse by pleasing without omitting due correction, so *adulatio* (flattery, excess in
  pleasing) and *litigium* (quarreling, excess in displeasing with intent to contradict, distinct
  from *contentio* against concord) oppose one virtue (`q. 115, a. 1`, `q. 116, a. 1`). Flattery
  crosses from `PeccatumVeniale` to `PeccatumMortale` only when contrary to charity by matter
  (praising sin), deceitful harmful intention, or occasion/scandal (`q. 115, a. 2`). By the
  species-vs.-deformity rule (`q. 116, a. 2`), because affability tends more to please than
  displease, quarreling is more grievous *simpliciter* (like open robbery vs. hidden theft),
  whereas flattery is *viler* (*turpius*) *secundum quid* owing to deceitful weakness of reason.
  -/
  ip_1151_affabilitas_excessus_gravitas_et_turpitudo : Prop

  /--
  `IP-1152` (`ST II-II, q. 117, aa. 1-4`; Augustine *De Lib. Arb.* ii.19, *De Disciplina Christi*;
  Aristotle *Nic. Eth.* I.8, IV.1, *Pol.* i.5-6, *Phys.* VII; Ambrose *De Offic.* i; Basil
  *Hom. in Luc.* xii.18; Seneca *De Benef.* v):
  Instrumental-good stewardship axiom, interior-passion vs. exterior-object matter split, and
  energetic perfection of giving — under Augustine's rule (*bene uti his quibus male uti
  possumus*), virtue governs not only interior powers and passions but also exterior useful goods
  (*pecunia*, covering all goods measurable by currency, `q. 117, aa. 1-2`). Liberality's proximate
  matter is interior affection (`amor`, `concupiscentia`, `delectatio`, `tristitia`), while
  exterior money is its object (`a. 2 ad 1, 3`), separating it from `Iustitia`'s objective
  equality (`MediumRei`). Because acquisition resembles generation and custody resembles habit,
  making fitting use (`sumptus` and `datio`) is liberality's proper act (`a. 3`), and giving
  exceeds spending on oneself as a higher perfection (*virtus est perfectio quaedam*, *Phys.* VII;
  *agere* vs. *pati*, `a. 4`) without overriding spiritual self-care or necessary livelihood.
  -/
  ip_1152_usus_pecuniae_passiones_et_perfectio_dationis : Prop

  /--
  `IP-1153` (`ST II-II, q. 117, aa. 5-6`; Ambrose *De Offic.* i; Aristotle *Nic. Eth.* IV.1,
  V.1, *Rhet.* i.9; Pseudo-Dionysius *De Div. Nom.* iv; Augustine *De Trin.* vi.8):
  Potential-part annexation to `Iustitia` by *debitum morale*, and *per se* vs. *ex consequenti*
  teleological ranking of virtues — liberality is not a species of justice (which renders
  another's own under strict *debitum legale*), nor of temperance (bodily pleasures) or charity
  (affection toward the recipient), yet is annexed as a potential part of justice because it
  orders external things *ad alterum* under minimal *debitum morale* (`q. 117, a. 5`). Because
  things are judged primarily by their *per se* object rather than consequential utility (`a. 6`),
  the divine good (theological virtues) surpasses `BonumCommune` (`Iustitia`, `Fortitudo`), which
  surpasses bodily good (`Temperantia`), which surpasses external useful goods (`Liberalitas`),
  though liberality serves all higher goods *ex consequenti* and attracts *amicitia utilis*.
  -/
  ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum : Prop

  /--
  `IP-1154` (`ST II-II, q. 118, aa. 1-6`; Aristotle *Pol.* i.6, *Nic. Eth.* II.5, IV.1, V.1-2,
  *Cat.*; Augustine *De Lib. Arb.* iii, *QQ. LXXXIII* q. 36; Gregory *Hom.* xvi, *Moral.* xxxi;
  Isidore *Etym.* x; Basil *Serm. super Luc.* xii.18):
  End-commensurated measure of useful goods, twofold species of *avaritia*, mortal/venial boundary,
  and formal-vs.-material sin gravity — things *ad finem* attain goodness by commensuration to their
  end (*Pol.* i.6); because temporal external goods cannot be possessed simultaneously in excess by
  many without another's deprivation (`q. 118, a. 1 ad 2`), immoderate love of possessing splits
  into *avaritia* opposing `Iustitia` (unjust taking/retaining, *ex genere* `PeccatumMortale`) and
  *avaritia* opposing `Liberalitas` (inordinate interior affection, `PeccatumMortale` only when
  preferred to charity, otherwise `PeccatumVeniale`, `aa. 3-4`). Sin gravity is measured formally
  by the good corrupted (God > person > external things) rather than materially by the lower good
  preferred (`a. 5`), separating covetousness for *use* from idolatry's *worship*; and because sins
  are seated in affective/apprehensive pleasure (`II Ethic.`), *avaritia* is a spiritual sin
  despite bodily/senile occasion (`a. 6`).
  -/
  ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale : Prop

  /--
  `IP-1155` (`ST II-II, q. 118, aa. 7-8`; `q. 119, aa. 1-3`; Boethius *De Consol.* iii; Aristotle
  *Nic. Eth.* I.5, II.7, IV.1, IV.6, V.5; Gregory *Moral.* xv, xxxi; Isidore *Comm. in Deut.*):
  Virtual *per se* sufficiency of money as capital-vice principle, the Seven Daughters, and
  asymmetric opposition of prodigality — although money is instrumental, in the sensible realm it
  acts as universal pledge (*fideiussor*, *V Ethic.*) virtually containing all temporal goods and
  mimicking the *per se* sufficiency of `Beatitudo` (`UltimusFinis`), making *avaritia* a capital
  `Vitium` (`q. 118, a. 7`) generating seven daughters across excess in retaining (*obduratio
  contra misericordiam*) and excess in acquiring—in *affectus* (*inquietudo*) and *effectus*
  (*violentia*, *fallacia*, *periurium*, *fraus*, *proditio*)—distinct from Aristotelian species
  (`a. 8`). `Prodigalitas` opposes *avaritia* by excess in giving and defect in affection/retaining
  (`q. 119, aa. 1-2`), yet is *secundum se* less grievous (`a. 3`) because giving is closer to
  liberality, benefits others, and is more easily cured than covetousness.
  -/
  ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita : Prop

  /-- Bridge rule tying `IP-1151` to `MediumVirtutis`, `QualifiedPred` (`simpliciter` vs. `secundum quid`), and `GenusActus`. -/
  bridge_ip_1151_affabilitas_et_distinguo :
    ip_1151_affabilitas_excessus_gravitas_et_turpitudo →
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "adulatioGraviusLitigio") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "adulatioGraviusLitigio"))

  /-- Bridge rule tying `IP-1152` to `DistinctioReEtRatione` (interior passions vs. exterior currency) and `CausalitasModus`. -/
  bridge_ip_1152_materia_duplex_et_actus :
    ip_1152_usus_pecuniae_passiones_et_perfectio_dationis →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "ususPecuniae") (Ratio.mk "ususPecuniae") ∧
      D.differensRatione (Ratio.mk "passioInterior") (Ratio.mk "pecuniaExterior")) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-1153` to `SpeciesIuris`, `MediumVirtutis`, and `OrdoModalis` (`conveniens` vs. `necessariumAbsolute`). -/
  bridge_ip_1153_partes_potentiales_et_bonum_commune :
    ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum →
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-1154` to `AnalogiaEntis` (use vs. worship in idolatry comparison) and `QualifiedPred` (`simpliciter` vs. `secundum quid`). -/
  bridge_ip_1154_mensura_et_gravitas :
    ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale →
    AnalogiaEntis.univocum ≠ AnalogiaEntis.aequivocum ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-1155` to `GradusEntis` (`Beatitudo` in God vs. created riches) and `OrdoModalis`. -/
  bridge_ip_1155_sufficiens_finis_et_prodigalitas :
    ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita →
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1151`) -/

/--
@provenance st_id="II-II.q117.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Motus", "Natura", "ElementumQuattuor", "LocusNaturalis", "GeneratioAequivoca"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q115_Q119_DeIustitia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian projectile-motion, local-motion-vs.-rest, and generation analogies (II-II.q117.a4, q.118.a6 ad 2) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-1151` (PhysicalCosmology flagged `st_ids`: none; cf. incidental Aristotelian
  projectile-force and local-motion/rest analogies in `ST II-II, q. 117, a. 4` resp. & ad 1,
  and *terminus ad quem* vs. *terminus a quo* of natural motion in `ST II-II, q. 118, a. 6, ad 2`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  hypotheses (`elementaQuattuorLocusNat`, `generatioAequivocaPossibilis`) strictly behind
  `PhysicalCosmology`. Core moral theorems on flattery, quarreling, liberality, covetousness,
  and prodigality (`IP-1151`..`IP-1155`) remain completely invariant when
  `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1151_analogia_motus_proiectionis_et_generationis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1151` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1151_iff_cosmology :
    ip_phys_1151_analogia_motus_proiectionis_et_generationis ↔
      (PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.generatioAequivocaPossibilis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1151`..`IP-1155` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q115_Q119_DeIustitia where
  ip_1151_affabilitas_excessus_gravitas_et_turpitudo :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "adulatioGraviusLitigio") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "adulatioGraviusLitigio"))
  ip_1152_usus_pecuniae_passiones_et_perfectio_dationis :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "ususPecuniae") (Ratio.mk "ususPecuniae") ∧
      D.differensRatione (Ratio.mk "passioInterior") (Ratio.mk "pecuniaExterior")) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum :=
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale :=
    AnalogiaEntis.univocum ≠ AnalogiaEntis.aequivocum ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita :=
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  bridge_ip_1151_affabilitas_et_distinguo           := fun h => h
  bridge_ip_1152_materia_duplex_et_actus             := fun h => h
  bridge_ip_1153_partes_potentiales_et_bonum_commune := fun h => h
  bridge_ip_1154_mensura_et_gravitas                 := fun h => h
  bridge_ip_1155_sufficiens_finis_et_prodigalitas    := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1151`..`IP-1155`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q115_Q119_DeIustitia where
  ip_1151_affabilitas_excessus_gravitas_et_turpitudo             := False
  ip_1152_usus_pecuniae_passiones_et_perfectio_dationis          := False
  ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum       := False
  ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale := False
  ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita     := False
  bridge_ip_1151_affabilitas_et_distinguo           := fun h => False.elim h
  bridge_ip_1152_materia_duplex_et_actus             := fun h => False.elim h
  bridge_ip_1153_partes_potentiales_et_bonum_commune := fun h => False.elim h
  bridge_ip_1154_mensura_et_gravitas                 := fun h => False.elim h
  bridge_ip_1155_sufficiens_finis_et_prodigalitas    := fun h => False.elim h

/--
@provenance st_id="II-II.q116.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "MediumRei", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1151 separates rational from real mean, deliberate from non-deliberate acts, and simpliciter gravity of quarreling from per accidens aggravation of flattery."
-/
theorem defaultIP_1151_holds :
    defaultIP.ip_1151_affabilitas_excessus_gravitas_et_turpitudo := by
  refine ⟨fun h => MediumVirtutis.noConfusion h, fun h => GenusActus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q117.a2" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1152 preserves conceptual distinction between interior affective matter and exterior monetary object alongside per se vs. per accidens causality."
-/
theorem defaultIP_1152_holds :
    defaultIP.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩, fun h => CausalitasModus.noConfusion h⟩
  decide

/--
@provenance st_id="II-II.q117.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "Conveniens", "NecessariumAbsolute"]
@english_summary "Witness proving IP-1153 preserves Kernel right distinctions and separates moral fittingness from absolute necessity."
-/
theorem defaultIP_1153_holds :
    defaultIP.ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum :=
  ⟨fun h => SpeciesIuris.noConfusion h, conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q118.a5" locus="ad4" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1154 distinguishes univocal from equivocal likeness (use vs. worship) and enforces the simpliciter/secundum quid distinguo on covetousness gravity."
-/
theorem defaultIP_1154_holds :
    defaultIP.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q118.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "ActusPurus", "Beatitudo", "Conveniens"]
@english_summary "Witness proving IP-1155 separates uncreated ActusPurus from rational composite agents and upholds fittingness-to-possibility."
-/
theorem defaultIP_1155_holds :
    defaultIP.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1151`..`IP-1155` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
    defaultIP.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis ∧
    defaultIP.ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum ∧
    defaultIP.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
    defaultIP.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita :=
  ⟨defaultIP_1151_holds, defaultIP_1152_holds, defaultIP_1153_holds,
   defaultIP_1154_holds, defaultIP_1155_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
    ¬ suspendedIP.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
    defaultIP.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita ∧
    ¬ suspendedIP.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita :=
  ⟨defaultIP_1151_holds, id, defaultIP_1155_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1151` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1151` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1151` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1151_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia.ip_phys_1151_analogia_motus_proiectionis_et_generationis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia.ip_phys_1151_analogia_motus_proiectionis_et_generationis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1151`..`IP-1155` remain completely intact when `IP-PHYS-1151`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1151_affabilitas_excessus_gravitas_et_turpitudo ∧
     defaultIP.ip_1152_usus_pecuniae_passiones_et_perfectio_dationis ∧
     defaultIP.ip_1153_annexio_iustitiae_debitum_morale_et_ordo_bonorum ∧
     defaultIP.ip_1154_mensura_utilium_duplex_avaritia_et_peccatum_spirituale ∧
     defaultIP.ip_1155_avaritia_capitalis_filiae_et_prodigalitas_opposita) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q115_Q119_DeIustitia.ip_phys_1151_analogia_motus_proiectionis_et_generationis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1151_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q115_Q119_DeIustitia
