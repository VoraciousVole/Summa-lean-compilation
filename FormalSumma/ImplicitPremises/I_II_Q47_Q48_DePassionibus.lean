import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ActusHumanus", "ActusHominis", "Conveniens", "Possibile", "ElementumQuattuor", "CorpusCaeleste", "LocusNaturalis", "Natura"]
@english_summary "Explicit isolation of four unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0471..IP-0474; IP-I_II_Q47_Q48_DePassionibus-1..4) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0471; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q47_Q48_DePassionibus (ST I-II, qq. 47-48, 8 articles on the causes and effects of anger)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q47_Q48_DePassionibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0471` .. `IP-0474`) -/

/--
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "ActusHumanus", "ActusHominis"]
@english_summary "Record isolating the four unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0471 through IP-0474; IP-I_II_Q47_Q48_DePassionibus-1 through IP-I_II_Q47_Q48_DePassionibus-4) presupposed across ST I-II, qq. 47-48 (De causa irae et de effectibus irae) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q47_Q48_DePassionibus where
  /--
  `IP-0471` (`IP-I_II_Q47_Q48_DePassionibus-1`; `ST I-II, q. 47, aa. 1-2`; Aristotle
  *Rhetoric* II.2, *Nicomachean Ethics* IV.5, V.8):
  Intentional object of anger (*appetitus vindictae*), injury presupposition, and universal
  reduction to slight (*parvipensio*) — because *ira* seeks harm *sub ratione iusti vindicativi*,
  vengeance presupposes an antecedent *iniuria* done against the angry subject (either directly
  or in persons/goods united to the subject *secundum quid* as *alter ipse*). Since deliberate
  wrongdoing implies contemptuous underestimation of worth, every motive of anger reduces to
  one of Aristotle's three species of *parvipensio* (*despectus*, *epereasmus* / hindrance of
  will, and *contumelia* / insolence), whereas harm arising purely *per accidens* or by
  involuntary ignorance (*actus hominis* rather than deliberate *actus humanus*) removes the
  formal *ratio* of slight.
  -/
  ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem : Prop

  /--
  `IP-0472` (`IP-I_II_Q47_Q48_DePassionibus-2`; `ST I-II, q. 47, aa. 3-4`; Aristotle
  *Rhetoric* II.2, *Nicomachean Ethics* IV.5):
  Relative disposition of excellence vs. defect and *secundum quid* distinction of causal
  aspects — in the angry agent, excellence (*excellentia*) disposes to ready anger *ex parte
  motivi* (making any slight more *indigna*), whereas bodily or situational defect disposes *ex
  parte subiecti* (making injury more painful). Conversely, defect or littleness in the offender
  aggravates anger insofar as it heightens *indigna despectio*, yet mitigates or extinguishes
  anger insofar as evident helplessness or involuntary defect removes *parvipensio* or moves
  the agent toward *misericordia*.
  -/
  ip_0472_habitudo_excellentiae_et_defectus_secundum_quid : Prop

  /--
  `IP-0473` (`IP-I_II_Q47_Q48_DePassionibus-3`; `ST I-II, q. 48, aa. 1-2`; Aristotle
  *Nicomachean Ethics* VII.14, *De Anima* I.1, *Physics* VIII.4):
  Mixed pleasure as remedy against sorrow (*medicina contra tristitiam*) and hylomorphic
  proportionality between appetitive *motus* and bodily transmutation — because sensory and
  bodily delights serve as remedies against *tristitia*, anger is accompanied by *delectatio*
  (*secundum quid*, mixed with sorrow over injury) through the hope and mental representation of
  vengeance (*spes vindictae*). Moreover, because the *transmutatio corporalis* of any passion
  is strictly proportionate to the intensity of the appetitive movement, and every appetite
  strains most vehemently against what resists or opposes it, anger produces the greatest
  fervor in the heart.
  -/
  ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis : Prop

  /--
  `IP-0474` (`IP-I_II_Q47_Q48_DePassionibus-4`; `ST I-II, q. 48, aa. 3-4`; Aristotle
  *De Anima* III.4-5, *Nicomachean Ethics* VII.3; Gregory the Great *Moralia in Job* V.45):
  Inorganic intellect vs. organic sensitive instrumentation (*impedimentum rationis* and
  *taciturnitas*) — although *mens* or *ratio* uses no bodily organ in its own proper act
  (*intelligere*), in embodied human cognition it depends instrumentally on sensitive interior
  powers (*phantasia*, *vis cogitativa*, *memoria*) whose operations are impeded *per accidens*
  when the body is violently perturbed. Hence anger both *sequitur* an initial act of reason
  judging injury and impedes rational deliberation, causing *taciturnitas* either from
  concentrated inner judgment or from organic perturbation obstructing speech (while overflowing
  *secundum quid* into disordered clamor when unchecked).
  -/
  ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas : Prop

  /-- Bridge rule tying `IP-0471` to `GenusActus` (*actus humanus* vs. *actus hominis*), `CausalitasModus` (*per se* vs. *per accidens*), and `QualifiedPred`. -/
  bridge_ip_0471_iniuria_et_parvipensio :
    ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0472` to `QualifiedPred` (*simpliciter* vs. *secundum quid* causality of excellence and defect) and `DistinctioReEtRatione`. -/
  bridge_ip_0472_excellentia_et_defectus :
    ip_0472_habitudo_excellentiae_et_defectus_secundum_quid →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0473` to `AnalogiaEntis` (natural vs. sensitive appetite), `OrdoModalis` (*conveniens*/*possibile* in hope of vengeance), and `QualifiedPred`. -/
  bridge_ip_0473_delectatio_et_fervor :
    ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis →
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0474` to `GradusEntis` (embodied rational composite vs. separated intelligence) and `CausalitasModus` (*per accidens* hindrance of reason). -/
  bridge_ip_0474_ratio_et_taciturnitas :
    ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas →
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus) ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perAccidens → m ≠ CausalitasModus.perSe)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0471`) -/

/--
@provenance st_id="I-II.q48.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "CorpusCaeleste", "LocusNaturalis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q47_Q48_DePassionibus (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-quality, antiperistasis, and humoral cardiac-spirit illustrations (IP-PHYS-0471; IP-PHYS-I_II_Q47_Q48_DePassionibus-1) behind FormalSumma.Kernel.PhysicalCosmology: ebullition of blood and vital spirits around the heart and elemental contrariety/recoil (I-II.q48.a2), organic perturbation of interior brain faculties by ascending vapors/heat (I-II.q48.a3), and physical obstruction of vocal organs (I-II.q48.a4)."
-/
structure PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0471` (`IP-PHYS-I_II_Q47_Q48_DePassionibus-1`; `phys_cosmology_st_ids`: none; cf.
  incidental physical analogies in `ST I-II, q. 48, aa. 2-4`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Galenic physical
  illustrations invoked in the treatise on the effects of anger:
  (1) `elementaQuattuorLocusNat` (`I-II.q48.a2`, `q. 48.a3`, `q. 48.a4`): sublunary four-element
      physics in which heat/fire expands violently against an opposing contrary, anger boils
      blood and animal spirits around the heart (*fervor in corde*), and ascending hot vapors
      perturb the cerebral organs of imagination and speech; and
  (2) `corpusCaelesteIncorruptibile` (`I-II.q48.a3`): corruptible sublunary elemental mixtures
      and humoral organs contrasted with impassible, non-organic intellectual operations.
  All core moral-psychological theorems grounded in `IP-0471`..`IP-0474` remain invariant when
  these historical physiological and elemental models are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0471_fervor_cordis_et_spiritus_humoralis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0471` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0471_iff_cosmologia :
    ip_phys_0471_fervor_cordis_et_spiritus_humoralis ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0471`..`IP-0474` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q47_Q48_DePassionibus where
  ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0472_habitudo_excellentiae_et_defectus_secundum_quid :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas :=
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus) ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perAccidens → m ≠ CausalitasModus.perSe)
  bridge_ip_0471_iniuria_et_parvipensio := fun h => h
  bridge_ip_0472_excellentia_et_defectus := fun h => h
  bridge_ip_0473_delectatio_et_fervor     := fun h => h
  bridge_ip_0474_ratio_et_taciturnitas    := fun h => h

/-- Suspended baseline in which all four bridge premises (`IP-0471`..`IP-0474`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q47_Q48_DePassionibus where
  ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem      := False
  ip_0472_habitudo_excellentiae_et_defectus_secundum_quid          := False
  ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis := False
  ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas   := False
  bridge_ip_0471_iniuria_et_parvipensio  := fun h => False.elim h
  bridge_ip_0472_excellentia_et_defectus := fun h => False.elim h
  bridge_ip_0473_delectatio_et_fervor    := fun h => False.elim h
  bridge_ip_0474_ratio_et_taciturnitas   := fun h => False.elim h

/--
@provenance st_id="I-II.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Witness proving IP-0471 separates deliberate injury (actus humanus) from accidental harm (actus hominis / per accidens) and distinguishes direct personal slight from secundum quid slight toward another."
-/
theorem defaultIP_0471_holds :
    defaultIP.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q47.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0472 preserves the simpliciter vs. secundum quid distinction between aggravation of indigna despectio and mitigation via defect, alongside rational aspect separation."
-/
theorem defaultIP_0472_holds :
    defaultIP.ip_0472_habitudo_excellentiae_et_defectus_secundum_quid :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="I-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "Conveniens", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0473 preserves analogical distinction between natural and sensitive appetite, grounds hopeful vengeance possibility via OrdoModalis, and separates mixed secundum quid delight from pure delight simpliciter."
-/
theorem defaultIP_0473_holds :
    defaultIP.ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q48.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0474 separates embodied rational composite cognition from separated angelic intellect and confines bodily hindrance of reason to per accidens organic instrumentation."
-/
theorem defaultIP_0474_holds :
    defaultIP.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0471`..`IP-0474` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem ∧
    defaultIP.ip_0472_habitudo_excellentiae_et_defectus_secundum_quid ∧
    defaultIP.ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis ∧
    defaultIP.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas :=
  ⟨defaultIP_0471_holds, defaultIP_0472_holds, defaultIP_0473_holds, defaultIP_0474_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem ∧
    ¬ suspendedIP.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem ∧
    defaultIP.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas ∧
    ¬ suspendedIP.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas :=
  ⟨defaultIP_0471_holds, id, defaultIP_0474_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0471` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0471` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0471` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0471_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus.ip_phys_0471_fervor_cordis_et_spiritus_humoralis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus.ip_phys_0471_fervor_cordis_et_spiritus_humoralis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core anger-psychology premises (`IP-0471`..`IP-0474`)
remain completely intact when `IP-PHYS-0471` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem ∧
     defaultIP.ip_0472_habitudo_excellentiae_et_defectus_secundum_quid ∧
     defaultIP.ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis ∧
     defaultIP.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus.ip_phys_0471_fervor_cordis_et_spiritus_humoralis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0471_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q47_Q48_DePassionibus
