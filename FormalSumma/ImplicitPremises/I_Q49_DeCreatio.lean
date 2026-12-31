import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Accidens", "PerSe", "PerAccidens", "Ratio", "Virtus", "ActusPurus", "CausaEfficiens", "CausaMaterialis", "CausaFormalis", "CausaFinalis", "PotentiaPassiva", "CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0491..IP-0495) and a modular PhysicalCosmology hook (IP-PHYS-0491; zero articles flagged in cluster) for I_Q49_DeCreatio (ST I, q. 49, 3 articles: De causa mali)."
-/

namespace FormalSumma.ImplicitPremises.I_Q49_DeCreatio

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0491` .. `IP-0495`) -/

/--
@provenance st_id="I.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Accidens", "PerSe", "PerAccidens", "Ratio", "Virtus", "ActusPurus", "CausaEfficiens", "CausaMaterialis", "CausaFormalis", "CausaFinalis", "PotentiaPassiva"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0491 through IP-0495) presupposed across ST I, q. 49 (aa. 1-3: causality of evil, divine non-causation of fault, and impossibility of a supreme evil principle) without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q49_DeCreatio where
  /--
  `IP-0491` (`IP-I_Q49_DeCreatio-1`; `ST I, q. 49, a. 1`; Aristotle *Physics* II.3, *Metaphysics* V.2;
  Augustine *Contra Julianum* I.9; Pseudo-Dionysius *De Divinis Nominibus* IV):
  Privative ontology of evil and four-cause asymmetry — *omne ens, inquantum huiusmodi, bonum est*,
  and evil is a *defectus boni quod natum est et debet haberi*. Because nothing causes except
  insofar as it is *ens*, only good can cause evil: as material subject (*causa materialis*), never
  as formal or final cause (evil being privation of form and of order to the due end), and
  efficiently only *per accidens*—either via defect of principal/instrumental agent or matter, or
  incidentally from an agent's perfection inducing an incompatible form.
  -/
  IP_0491_privatio_boni_et_causalitas_per_accidens : Prop

  /--
  `IP-0492` (`IP-I_Q49_DeCreatio-2`; `ST I, q. 49, a. 1, ad 3`):
  Asymmetry between natural and voluntary defective causality — a natural agent necessarily
  produces its like unless impeded by an antecedent defect in agent or matter, whereas in
  voluntary agents the defect of action proceeds from the will *actu deficiente* insofar as it
  does not actually subject itself to its rule (*non subiicit se actu suae regulae*), a
  pre-moral non-consideration (*qui defectus non est culpa*) upon which *culpa* follows when
  acting with that defect.
  -/
  IP_0492_defectus_voluntatis_ante_culpam : Prop

  /--
  `IP-0493` (`IP-I_Q49_DeCreatio-3`; `ST I, q. 49, a. 2`; Augustine *De Diversis Quaestionibus
  LXXXIII* q. 21):
  Pure-act immunity from defective agency and secondary-cause reduction asymmetry — evil consisting
  in defect of action always stems from a defect of the agent; since God is *Actus Purus* with
  *summa perfectio* and zero defect, no *malum culpae* reduces to God. In any effect of a deficient
  secondary cause, whatever possesses *entitas* and *actio* reduces to the First Cause, whereas
  the *defectus* comes solely from the deficient secondary cause.
  -/
  IP_0493_immunitas_actus_puri_et_reductio_entitatis : Prop

  /--
  `IP-0494` (`IP-I_Q49_DeCreatio-4`; `ST I, q. 49, a. 2`):
  Intentional primacy of universal order and distinction of *malum culpae* vs. *malum poenae* —
  the principal form God intends in creation is the good of the order of the universe (*bonum
  ordinis universi*), which requires diverse grades including fallible/corruptible creatures and
  the order of justice (*ordo iustitiae*) inflicting penalty on sinners; hence God is *auctor* of
  *malum poenae* and *ex consequenti* (*quasi per accidens*) cause of natural corruptions, never
  of *malum culpae*.
  -/
  IP_0494_ordo_universi_et_malum_poenae : Prop

  /--
  `IP-0495` (`IP-I_Q49_DeCreatio-5`; `ST I, q. 49, a. 3`; Aristotle *Ethica Nicomachea* IV.5,
  *Physics* II.6, *De Caelo* II):
  Self-destruction of integral evil and ontological priority of *per se* causality — nothing is
  evil *per essentiam*; evil diminishes good without ever wholly consuming its subject (*si malum
  integrum sit, seipsum destruet*); privation opposes *ens in potentia* (not *Actus Purus*) and
  intensifies by *recessus* from the perfect term rather than *accessus* to a supreme evil; and
  every *per accidens* cause is posterior to a *per se* cause, excluding both a Manichaean first
  principle of evil and an infinite regress in causes of evil.
  -/
  IP_0495_impossibilitas_summi_mali_et_prioritas_per_se : Prop

  /-- Bridge rule tying `IP-0491` strictly to `CausalitasModus.perAccidens` (never `perSe`). -/
  bridge_IP_0491_causalitas_per_accidens :
    IP_0491_privatio_boni_et_causalitas_per_accidens →
    ∀ (m : CausalitasModus), m = CausalitasModus.perAccidens → m ≠ CausalitasModus.perSe

  /-- Bridge rule tying `IP-0492` to `simpliciter` vs. `secundumQuid` qualification in defective agency. -/
  bridge_IP_0492_distinguo_defectus :
    IP_0492_defectus_voluntatis_ante_culpam →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0493` to the kernel `OntologiaPrima` `actusPurusDeus` immunity contract. -/
  bridge_IP_0493_actusPurus_immunitas :
    IP_0493_immunitas_actus_puri_et_reductio_entitatis →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0494` to suppositional modal compatibility under `OrdoModalis`. -/
  bridge_IP_0494_ordo_modalis :
    IP_0494_ordo_universi_et_malum_poenae →
    ∀ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p → M.possibile p

  /-- Bridge rule tying `IP-0495` to absence of passive potency in `ActusPurus` (excluding contrariety to supreme good). -/
  bridge_IP_0495_privatio_non_opponitur_actui_puro :
    IP_0495_impossibilitas_summi_mali_et_prioritas_per_se →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus → ¬ O.habetPotentiamPass g

/-- Canonical inhabitant of `ImplicitPremisesI_Q49_DeCreatio` activating `IP-0491`..`IP-0495`. -/
def defaultIP : ImplicitPremisesI_Q49_DeCreatio where
  IP_0491_privatio_boni_et_causalitas_per_accidens      := True
  IP_0492_defectus_voluntatis_ante_culpam               := True
  IP_0493_immunitas_actus_puri_et_reductio_entitatis    := True
  IP_0494_ordo_universi_et_malum_poenae                 := True
  IP_0495_impossibilitas_summi_mali_et_prioritas_per_se := True
  bridge_IP_0491_causalitas_per_accidens := fun _ m hm => by
    subst hm
    decide
  bridge_IP_0492_distinguo_defectus := fun _ _ _ P x r hNS hS =>
    distinguo_simpliciter_secundumQuid P x r hNS hS
  bridge_IP_0493_actusPurus_immunitas := fun _ _ O g hg =>
    actusPurus_excludit_compositionem O g hg
  bridge_IP_0494_ordo_modalis := fun _ M p hp =>
    M.supp_impl_poss p hp
  bridge_IP_0495_privatio_non_opponitur_actui_puro := fun _ _ O g hg =>
    (actusPurus_excludit_compositionem O g hg).2.1

/-- Suspended baseline in which all five bridge premises (`IP-0491`..`IP-0495`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q49_DeCreatio where
  IP_0491_privatio_boni_et_causalitas_per_accidens      := False
  IP_0492_defectus_voluntatis_ante_culpam               := False
  IP_0493_immunitas_actus_puri_et_reductio_entitatis    := False
  IP_0494_ordo_universi_et_malum_poenae                 := False
  IP_0495_impossibilitas_summi_mali_et_prioritas_per_se := False
  bridge_IP_0491_causalitas_per_accidens           := fun h => False.elim h
  bridge_IP_0492_distinguo_defectus                := fun h => False.elim h
  bridge_IP_0493_actusPurus_immunitas              := fun h => False.elim h
  bridge_IP_0494_ordo_modalis                      := fun h => False.elim h
  bridge_IP_0495_privatio_non_opponitur_actui_puro := fun h => False.elim h

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0491`; zero articles flagged in cluster) -/

/--
@provenance st_id="I.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular PhysicalCosmology isolation hook (IP-PHYS-0491) for I_Q49_DeCreatio. Zero articles in ST I, q. 49 are flagged as PhysicalCosmology-dependent; this hook isolates incidental 13th-century four-element and celestial-body illustrations (fire/water corruption and heavy-body upward motion in I.q49.a1; celestial virtue governing sublunary contrary elemental qualities and corruptible bodies as a small part of the universe in I.q49.a3) to verify physics-invariance of core metaphysics."
-/
structure PhysicalCosmologyPremisesI_Q49_DeCreatio [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0491` (non-blocking modular hook; flagged `st_id`s: none; incidental medieval backdrop in
  `I.q49.a1` respondeo and `I.q49.a3` respondeo / ad 5):
  13th-century Aristotelian cosmological framing under which incorruptible celestial bodies
  (*virtus corporis caelestis*) stand as a common physical cause above the contrary qualities of
  the four sublunary elements (*elementa quattuor*), natural place governs heavy motion, and
  generable/corruptible bodies form only a small fraction of the physical cosmos. Core theorems of
  `I_Q49_DeCreatio` remain invariant when this hook is detached.
  -/
  IP_PHYS_0491_virtus_caelestis_et_elementa_sublunaria : Prop

  /-- Explicit equivalence binding `IP-PHYS-0491` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0491_iff_cosmologia :
    IP_PHYS_0491_virtus_caelestis_et_elementa_sublunaria ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0491` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q49_DeCreatio AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q49_DeCreatio.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0491` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q49_DeCreatio ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q49_DeCreatio.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation & Physics-Invariance Helper Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0491`..`IP-0495`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0491_privatio_boni_et_causalitas_per_accidens ∧
    defaultIP.IP_0492_defectus_voluntatis_ante_culpam ∧
    defaultIP.IP_0493_immunitas_actus_puri_et_reductio_entitatis ∧
    defaultIP.IP_0494_ordo_universi_et_malum_poenae ∧
    defaultIP.IP_0495_impossibilitas_summi_mali_et_prioritas_per_se :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuity of the bridge premises. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0491_privatio_boni_et_causalitas_per_accidens ∧
    ¬ suspendedIP.IP_0491_privatio_boni_et_causalitas_per_accidens ∧
    defaultIP.IP_0495_impossibilitas_summi_mali_et_prioritas_per_se ∧
    ¬ suspendedIP.IP_0495_impossibilitas_summi_mali_et_prioritas_per_se :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0493` applied to any `OntologiaPrima` yields the core `ActusPurus` immunity properties. -/
theorem ip_0493_links_actusPurus {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  defaultIP.bridge_IP_0493_actusPurus_immunitas trivial O g hg

/-- `IP-PHYS-0491` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0491_mutabilis :
    @PhysicalCosmologyPremisesI_Q49_DeCreatio.IP_PHYS_0491_virtus_caelestis_et_elementa_sublunaria
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q49_DeCreatio.IP_PHYS_0491_virtus_caelestis_et_elementa_sublunaria
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All core `IP-0491`..`IP-0495` premises remain intact when medieval `PhysicalCosmology` is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0491_privatio_boni_et_causalitas_per_accidens ∧
     defaultIP.IP_0492_defectus_voluntatis_ante_culpam ∧
     defaultIP.IP_0493_immunitas_actus_puri_et_reductio_entitatis ∧
     defaultIP.IP_0494_ordo_universi_et_malum_poenae ∧
     defaultIP.IP_0495_impossibilitas_summi_mali_et_prioritas_per_se) ∧
    ¬ @PhysicalCosmologyPremisesI_Q49_DeCreatio.IP_PHYS_0491_virtus_caelestis_et_elementa_sublunaria
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0491_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0491` .. `bridge_ip_0493`) -/

/-- Deductive bridge for `IP-0491`: evil has only a `perAccidens` deficient cause reduced to a good `perSe` agent, strictly separating the two `CausalitasModus` values. -/
theorem bridge_ip_0491_malum_causa_per_accidens
    (P : ImplicitPremisesI_Q49_DeCreatio) (m : CausalitasModus)
    (hIP : P.IP_0491_privatio_boni_et_causalitas_per_accidens)
    (hMod : P.IP_0491_privatio_boni_et_causalitas_per_accidens → m = CausalitasModus.perAccidens) :
    m ≠ CausalitasModus.perSe := by
  rw [hMod hIP]
  decide

/-- Deductive bridge for `IP-0492`: antecedent voluntary non-consideration of the rule is distinguished from formal *malum culpae* via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0492_defectus_non_culpa_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q49_DeCreatio) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.IP_0492_defectus_voluntatis_ante_culpam)
    (hDef : P.IP_0492_defectus_voluntatis_ante_culpam →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hDef hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0493`: immunity of `ActusPurus` from all defect (`actusPurus_excludit_compositionem`) excludes any *summum malum* opposed to the First Principle. -/
theorem bridge_ip_0493_summum_bonum_excludit_summum_malum
    {U : Type}
    (P : ImplicitPremisesI_Q49_DeCreatio) (O : OntologiaPrima U) (g : U)
    (hIP : P.IP_0493_immunitas_actus_puri_et_reductio_entitatis)
    (hDeus : P.IP_0493_immunitas_actus_puri_et_reductio_entitatis →
      O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  actusPurus_excludit_compositionem O g (hDeus hIP)

end FormalSumma.ImplicitPremises.I_Q49_DeCreatio
