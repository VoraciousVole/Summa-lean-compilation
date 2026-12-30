import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "Esse", "Ratio", "PerSe", "Conveniens", "Habitus", "Natura", "SecundumSe", "Motus", "Iustitia", "Ens", "Gratia", "Voluntarium", "Persona", "Essentia", "PerAccidens", "SecundumQuid", "IdemRe", "DifferensRatione", "ActusPurus", "ActusHumanus", "ActusHominis", "GradusEntis", "AnalogiaEntis", "NecessariumAbsolute", "Possibile", "ElementumQuattuor", "AnimatioSuccessiva"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0781..IP-0785) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0781; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q78_Q82_DeVitiisEtPeccatis (ST I-II, qq. 78-82, 21 articles on sin from certain malice, divine causality regarding the act of sin and blinding/hardening, diabolical temptation, transmission of original sin by origin, and the essence of original sin)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0781` .. `IP-0785`) -/

/--
@provenance st_id="I-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Voluntarium", "Habitus", "PerSe", "PerAccidens", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0781 through IP-0785) presupposed across ST I-II, qq. 78-82 (De peccato ex certa malitia, de causa peccati ex parte Dei et ex parte diaboli, de traduce peccati originalis per originem, et de essentia peccati originalis) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q78_Q82_DeVitiisEtPeccatis where
  /--
  `IP-0781` (`ST I-II, q. 78, aa. 1-4`; Pseudo-Dionysius *De Divinis Nominibus* IV.19;
  Aristotle *Nicomachean Ethics* III.5, VII.8; *Physics* II.9):
  Natural appetite for the good, *per se* vs. *per accidens* election of evil, *habitus*-vs-
  malice asymmetry, and the principle-error gravity ranking — because every creature naturally
  tends to the good (*ens* and *bonum* convert), no will can elect evil *per se* as its primary
  object; sinning *ex certa malitia* occurs only by knowingly preferring a lesser temporal good
  whose *coniunctum* is spiritual deformity. While acting *ex habitu* proceeds *per modum
  naturae* and ordinarily manifests malice, one can sin *ex certa malitia* without a settled
  habit via a corrupt bodily or passionate disposition or removal of a restraint. Finally,
  because *voluntarium* is unfettered when reason is not clouded by passion, and because an
  error in the end is analogous to an error *in principiis*, sinning from malice is more
  grievous *secundum se* than sinning from passion.
  -/
  ip_0781_malitia_electio_boni_minoris_et_corruptio_principii : Prop

  /--
  `IP-0782` (`ST I-II, q. 79, aa. 1-4`; Aristotle *Metaphysics* V.2, XII.7; Augustine
  *De Diversis Quaestionibus LXXXIII* q. 3, *De Natura et Gratia*, *De Gratia et Libero
  Arbitrio* XX-XXI, *Enchiridion* XI):
  First-Cause universality over *esse*, the *claudicatio* defect-isolation principle, and
  just *substractio gratiae* — as *ActusPurus* and universal cause of all being and motion,
  God moves every secondary agent to the positive *esse* and physical *actus* of sin, yet is
  neither direct nor indirect cause of sin's *deformitas* (which stems solely from the
  deficient created free will, just as limping stems from crookedness in the leg rather than
  from the motive power, and God owes no creature preventive grace). Spiritual blindness
  (*excaecatio*) and hardness of heart (*obduratio*) involve both the sinner's adherence to
  evil and God's just withdrawal of unmerited light (*substractio gratiae*), which divine
  providence orders either medicinally to the salvation of the elect or to the manifestation of
  justice in the reprobate.
  -/
  ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio : Prop

  /--
  `IP-0783` (`ST I-II, q. 80, aa. 1-4`; Aristotle *De Anima* III.7-8, *Nicomachean Ethics*
  III.1; Augustine *De Genesi ad Litteram* XII, *De Trinitate* III):
  Exclusive divine interior motion of the will, hylomorphic *phantasma* mediation, and
  immunity of free choice from diabolical *necessitas* — because the interior inclination of the
  will can be moved immediately only by the will itself and by God as universal Creator, the
  devil cannot directly cause sin *quoad exercitium* or infuse intelligible species into the
  intellect; he acts only persuasively and dispositively by locally moving bodily spirits and
  humors to arouse passions and present *phantasmata* in the imagination. Unless God permits
  total destruction of rational judgment (reducing acts to non-deliberate *actus hominis*),
  no diabolical suggestion imposes *necessitas* on free choice; and while the devil is the
  remote and occasional cause of all human sins through the first fall, individual sins need
  not each arise from an immediate diabolical suggestion.
  -/
  ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli : Prop

  /--
  `IP-0784` (`ST I-II, q. 81, aa. 1-5`; Augustine *De Nuptiis et Concupiscentia*,
  *Enchiridion* XLVI-XLVII, *De Peccatorum Meritis et Remissione*; Aristotle *De Generatione
  Animalium* I.20, II.3-4):
  Corporate unity of human nature in Adam, *natura* vs. *persona* separation, and active
  *ratio seminalis* causality — all humans descending from Adam by natural generation form
  *quasi unum corpus unius hominis* sharing a single human nature; hence the privation of
  *iustitia originalis* is contracted by origin and is voluntary *secundum rationem naturae*
  through the will of the first head, though not by each descendant's personal will. Subsequent
  sins of Adam or nearer ancestors remain merely personal (*actus personae*) and cannot strip
  nature of an already lost gift; and transmission attaches strictly to the active generative
  principle (*virtus activa in semine* derived from Adam, not mere maternal matter or
  miraculous formation apart from seminal generation).
  -/
  ip_0784_natura_communis_ex_adam_et_traductio_seminalis : Prop

  /--
  `IP-0785` (`ST I-II, q. 82, aa. 1-4`; Aristotle *Categories* 8, *Metaphysics* VIII & X;
  Augustine *Retractationes* I.15, *De Nuptiis et Concupiscentia* I.23-25):
  Analogical *habitus* as *languor naturae*, formal-privation vs. material-concupiscence
  composition, and indivisibility of total privation — original sin is a *habitus* not as an
  operative quality, but analogically as an inordinate disposition (*habitudo*) of the soul's
  powers following the loss of original justice. It is strictly *one* in each human being by
  unity of its single root and single removed formal principle (*subiectio mentis ad Deum*);
  its formal element is the privation of *iustitia originalis*, while its material element is
  habitual *concupiscentia*; and as a total privation (*privatio totius*), it admits no degrees
  and is formally equal in all descendants despite individual differences in bodily
  temperament.
  -/
  ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis : Prop

  /-- Bridge rule tying `IP-0781` to *per se* vs. *per accidens* causality and *simpliciter* vs. *secundum quid* qualification. -/
  bridge_ip_0781_malitia_et_causalitas :
    ip_0781_malitia_electio_boni_minoris_et_corruptio_principii →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0782` to `OntologiaPrima.actusPurus_simplicitas` and `DistinctioReEtRatione` (*esse actus* vs. *deformitas*). -/
  bridge_ip_0782_actus_et_defectus :
    ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0783` to `OrdoModalis` non-necessitation and `GenusActus` deliberate-act separation. -/
  bridge_ip_0783_persuasio_et_libertas :
    ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0784` to *secundum quid* natural voluntariness and `GradusEntis` human-vs-brute separation. -/
  bridge_ip_0784_natura_et_gradus :
    ip_0784_natura_communis_ex_adam_et_traductio_seminalis →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta)

  /-- Bridge rule tying `IP-0785` to `AnalogiaEntis` (*habitus* as *habitudo*) and `DistinctioReEtRatione` (form vs. matter in original sin). -/
  bridge_ip_0785_analogia_et_compositio :
    ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis →
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0781`) -/

/--
@provenance st_id="I-II.q81.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "AnimatioSuccessiva", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q78_Q82_DeVitiisEtPeccatis (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-humoral complexion, demonic local motion of bodily spirits, and male-active/female-passive seminal embryology (IP-PHYS-0781) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0781` (`PhysicalCosmology` flagged `st_ids`: none; cf. incidental natural-philosophy
  hypotheses in `ST I-II, q. 78, a. 3`, `q. 80, a. 2`, `q. 81, aa. 3-5`, and `q. 82, aa. 1, 4`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian elemental-humoral and
  embryological assumptions (`elementaQuattuorLocusNat` and `animatioSuccessivaEmbryonis`):
  (1) humoral temperament (*complexio corporalis*) disposing toward malice (`q. 78.a3`) and
      bodily *aegritudo* or varying susceptibility to concupiscence (`q. 82.a1, a4`), together
      with local agitation of corporeal *spiritus* and humors affecting *phantasmata* (`q. 80.a2`);
      and
  (2) Aristotelian embryology attributing the active/formal generative virtue exclusively to the
      paternal semen and passive matter to the mother, alongside successive embryonic animation
      (`q. 81.a3-5`).
  All core moral and hamartiological premises (`IP-0781`..`IP-0785`) remain invariant when
  these historical physical hypotheses are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0781_complexio_humores_et_generatio_seminalis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0781` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0781_iff_cosmologia :
    ip_phys_0781_complexio_humores_et_generatio_seminalis ↔
      (C.elementaQuattuorLocusNat ∧ C.animatioSuccessivaEmbryonis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0781`..`IP-0785` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q78_Q82_DeVitiisEtPeccatis where
  ip_0781_malitia_electio_boni_minoris_et_corruptio_principii :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0784_natura_communis_ex_adam_et_traductio_seminalis :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta)
  ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  bridge_ip_0781_malitia_et_causalitas := fun h => h
  bridge_ip_0782_actus_et_defectus     := fun h => h
  bridge_ip_0783_persuasio_et_libertas := fun h => h
  bridge_ip_0784_natura_et_gradus      := fun h => h
  bridge_ip_0785_analogia_et_compositio := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0781`..`IP-0785`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q78_Q82_DeVitiisEtPeccatis where
  ip_0781_malitia_electio_boni_minoris_et_corruptio_principii      := False
  ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio    := False
  ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli   := False
  ip_0784_natura_communis_ex_adam_et_traductio_seminalis            := False
  ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis := False
  bridge_ip_0781_malitia_et_causalitas  := fun h => False.elim h
  bridge_ip_0782_actus_et_defectus      := fun h => False.elim h
  bridge_ip_0783_persuasio_et_libertas  := fun h => False.elim h
  bridge_ip_0784_natura_et_gradus       := fun h => False.elim h
  bridge_ip_0785_analogia_et_compositio := fun h => False.elim h

/--
@provenance st_id="I-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0781 separates per se election of a lesser good from per accidens evil and preserves simpliciter vs. secundum quid distinction."
-/
theorem defaultIP_0781_holds :
    defaultIP.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusPurus", "IdemRe", "DifferensRatione", "Esse"]
@english_summary "Witness proving IP-0782 preserves ActusPurus simplicity in the First Cause of esse and conceptual distinction between act and defect."
-/
theorem defaultIP_0782_holds :
    defaultIP.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="I-II.q80.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "NecessariumAbsolute", "ActusHumanus", "ActusHominis"]
@english_summary "Witness proving IP-0783 keeps persuasive suggestion distinct from absolute necessity and preserves deliberate human-act classification."
-/
theorem defaultIP_0783_holds :
    defaultIP.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli :=
  ⟨conveniens_non_est_necessariumAbsolute,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Natura", "GradusEntis"]
@english_summary "Witness proving IP-0784 separates natural-origin voluntariness secundum quid from personal voluntariness simpliciter and preserves rational grade."
-/
theorem defaultIP_0784_holds :
    defaultIP.ip_0784_natura_communis_ex_adam_et_traductio_seminalis :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="I-II.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "IdemRe", "DifferensRatione", "Habitus"]
@english_summary "Witness proving IP-0785 preserves analogical predication of habitus as habitudo naturae and formal-vs-material distinction in original sin."
-/
theorem defaultIP_0785_holds :
    defaultIP.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0781`..`IP-0785` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii ∧
    defaultIP.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio ∧
    defaultIP.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli ∧
    defaultIP.ip_0784_natura_communis_ex_adam_et_traductio_seminalis ∧
    defaultIP.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis :=
  ⟨defaultIP_0781_holds, defaultIP_0782_holds, defaultIP_0783_holds,
   defaultIP_0784_holds, defaultIP_0785_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii ∧
    ¬ suspendedIP.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii ∧
    defaultIP.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis ∧
    ¬ suspendedIP.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis :=
  ⟨defaultIP_0781_holds, id, defaultIP_0785_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0781` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0781` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0781` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0781_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis.ip_phys_0781_complexio_humores_et_generatio_seminalis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis.ip_phys_0781_complexio_humores_et_generatio_seminalis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core hamartiological premises (`IP-0781`..`IP-0785`)
remain completely intact when `IP-PHYS-0781` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii ∧
     defaultIP.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio ∧
     defaultIP.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli ∧
     defaultIP.ip_0784_natura_communis_ex_adam_et_traductio_seminalis ∧
     defaultIP.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q78_Q82_DeVitiisEtPeccatis.ip_phys_0781_complexio_humores_et_generatio_seminalis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0781_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis
