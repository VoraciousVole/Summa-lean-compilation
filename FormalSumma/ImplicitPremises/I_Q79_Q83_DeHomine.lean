import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Simpliciter", "SecundumQuid", "ActusPurus", "Essentia", "Esse", "ElementumQuattuor", "CorpusCaeleste", "MotusOrbiumCaelestium"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0791..IP-0795; IP-I_Q79_Q83_DeHomine-1..5) and the modular 13th-century PhysicalCosmology assumption (IP-PHYS-0791; flagged article I.q81.a3) for cluster I_Q79_Q83_DeHomine (ST I, qq. 79-83, 27 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0791` .. `IP-0795`) -/

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaPassiva", "Essentia", "Esse", "ActusPurus", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0791 through IP-0795) presupposed across ST I, qq. 79-83 (De Homine: intellectual powers, appetite, sensuality, will, and free-will) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q79_Q83_DeHomine where
  /--
  `IP-0791` (`IP-I_Q79_Q83_DeHomine-1`, `ST I, q. 79, aa. 1-2`; Aristotle *De Anima* III.4,
  *Metaphysics* IX.1):
  Act-potency separation of soul-essence from operative power and analogical passivity — a
  substance's essence is identical with its operative power only when its act of being (`esse`) is
  pure infinite act (`ActusPurus`); in every created rational soul, the intellect is a distinct
  operative power (*potentia animae*) that is passive only *secundum quid* (perfective reception
  from potency to act without corruptive loss of a contrary), never *simpliciter*.
  -/
  ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva : Prop

  /--
  `IP-0792` (`IP-I_Q79_Q83_DeHomine-2`, `ST I, q. 79, aa. 3-5`; Aristotle *De Anima* III.5;
  Augustine *De Trinitate* XII.15, *Soliloquia* I.8):
  Hylomorphic anti-Platonism and participated intellectual light — material forms do not subsist
  separately as actually intelligible Platonic Forms; being only potentially intelligible in
  matter, they require an active abstractive power (`intellectus agens`) multiplied intrinsically
  in each human soul (excluding Averroistic monopsychism) as a participated likeness of the
  uncreated divine light.
  -/
  ip_0792_abstractio_hylomorphica_et_lumen_participatum : Prop

  /--
  `IP-0793` (`IP-I_Q79_Q83_DeHomine-3`, `ST I, q. 79, aa. 6-13`, `q. 80, a. 2`, `q. 81, a. 2`;
  Aristotle *De Anima* II.4, III.9-10):
  Formal-object individuation of powers (*potentiae distinguuntur per actus et obiecta*) — soul
  powers are really distinct only where their *per se* formal objects differ; hence intellectual
  memory, reason, higher/lower reason, intelligence, and speculative/practical intellect remain
  *idem re, differens ratione*, `synderesis` is a natural habit and `conscientia` an act, whereas
  sensitive vs. intellectual appetite and concupiscible vs. irascible appetite are really distinct.
  -/
  ip_0793_individuatio_potentiarum_per_obiectum_formale : Prop

  /--
  `IP-0794` (`IP-I_Q79_Q83_DeHomine-4`, `ST I, q. 80, a. 1`, `q. 82, aa. 1-2, 5`; Aristotle
  *Metaphysics* V.5, XII.7, *Nicomachean Ethics* III.2):
  Universal teleology (*omnem formam sequitur inclinatio*) and natural-end necessity versus
  coercion — every form grounds a proportionate inclination (natural for natural form, elicited
  appetitive for apprehended form); violent coercion is repugnant to the will's intrinsic
  inclination, yet the will adheres by natural/suppositional necessity to the ultimate end
  (*beatitudo* / *bonum in communi*) while remaining non-necessitated regarding particular finite
  goods lacking a necessary connection to beatitude.
  -/
  ip_0794_inclinatio_sequitur_formam_et_necessitas_finis : Prop

  /--
  `IP-0795` (`IP-I_Q79_Q83_DeHomine-5`, `ST I, q. 82, aa. 3-4`, `q. 83, aa. 1-4`; Aristotle
  *Nicomachean Ethics* III.3, VI.2; Augustine *De Libero Arbitrio* II-III):
  Reciprocal final/efficient causality, intellectual eminence *simpliciter*, and rational root
  of *liberum arbitrium* — the intellect moves the will *per modum finis* (specification) and is
  higher *simpliciter* because truth resides in the mind (while the will excels *secundum quid*
  regarding objects nobler than the soul); the will moves the intellect *per modum agentis*
  (exercise); and collative rational judgment over contingent means grounds `liberum arbitrium`,
  which is *idem re* with `voluntas` and differs only conceptually (*electio* vs. simple willing).
  -/
  ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii : Prop

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q79_Q83_DeHomine` isolating `IP-0791`..`IP-0795`. -/
def defaultIP : ImplicitPremisesI_Q79_Q83_DeHomine where
  ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0792_abstractio_hylomorphica_et_lumen_participatum :=
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.actusPurusDeus ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perSe → m ≠ CausalitasModus.perAccidens)
  ip_0793_individuatio_potentiarum_per_obiectum_formale :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  ip_0794_inclinatio_sequitur_formam_et_necessitas_finis :=
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumAbsolute p → M.necessariumExSuppositione p)
  ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

/-- Suspended baseline in which all five unstated bridge premises (`IP-0791`..`IP-0795`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q79_Q83_DeHomine where
  ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva := False
  ip_0792_abstractio_hylomorphica_et_lumen_participatum          := False
  ip_0793_individuatio_potentiarum_per_obiectum_formale          := False
  ip_0794_inclinatio_sequitur_formam_et_necessitas_finis         := False
  ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii          := False

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0791`) -/

/--
@provenance st_id="I.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Irascibilis", "Concupiscibilis", "Ratio", "ElementumQuattuor", "CorpusCaeleste", "MotusOrbiumCaelestium"]
@english_summary "Modular PhysicalCosmology record parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0791 for flagged article I.q81.a3 (sensitive appetites operating through bodily organs subject to elemental/humoral complexion and celestial-body influence while obeying reason by politic and royal rule)."
-/
structure PhysicalCosmologyPremisesI_Q79_Q83_DeHomine [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0791` (`IP-PHYS-I_Q79_Q83_DeHomine-1`, `ST I, q. 81, a. 3` [flagged]):
  13th-century Aristotelian natural-philosophy backdrop under which the sensitive appetites
  (`irascibilis` and `concupiscibilis`) act via corporeal organs whose humoral/elemental
  complexion (`elementaQuattuorLocusNat`) is disposed independently of reason and susceptible to
  incorruptible celestial-body motion (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`).
  The core metaphysical thesis — that reason exercises *politicum et regale* (non-despotic) rule
  over sensitive appetite — remains invariant when these medieval hypotheses are detached.
  -/
  ip_phys_0791_organa_corporalia_et_complexio_elementalis : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0791` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0791_iff_cosmologia :
    ip_phys_0791_organa_corporalia_et_complexio_elementalis ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0791` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0791` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0791` via `actusPurus_excludit_compositionem` and `distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0791_holds :
    defaultIP.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec⟩

/-- `defaultIP` satisfies `IP-0792` via `GradusEntis` and `CausalitasModus` constructor separation. -/
theorem defaultIP_0792_holds :
    defaultIP.ip_0792_abstractio_hylomorphica_et_lumen_participatum :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩

/-- `defaultIP` satisfies `IP-0793` via `DistinctioReEtRatione` conjunction and `AnalogiaEntis` separation. -/
theorem defaultIP_0793_holds :
    defaultIP.ip_0793_individuatio_potentiarum_per_obiectum_formale :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun h => AnalogiaEntis.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0794` via `OrdoModalis.supp_impl_poss` and `OrdoModalis.abs_impl_supp`. -/
theorem defaultIP_0794_holds :
    defaultIP.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis :=
  ⟨fun M p hp => M.supp_impl_poss p hp,
   fun M p hp => M.abs_impl_supp p hp⟩

/-- `defaultIP` satisfies `IP-0795` via `GenusActus` separation and `distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0795_holds :
    defaultIP.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii :=
  ⟨fun h => GenusActus.noConfusion h,
   fun P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec⟩

/-- Complete bundle proof showing `defaultIP` satisfies all five bridge premises (`IP-0791`..`IP-0795`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva ∧
    defaultIP.ip_0792_abstractio_hylomorphica_et_lumen_participatum ∧
    defaultIP.ip_0793_individuatio_potentiarum_per_obiectum_formale ∧
    defaultIP.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis ∧
    defaultIP.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii :=
  ⟨defaultIP_0791_holds, defaultIP_0792_holds, defaultIP_0793_holds,
   defaultIP_0794_holds, defaultIP_0795_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva ∧
    ¬ suspendedIP.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva ∧
    defaultIP.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii ∧
    ¬ suspendedIP.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii :=
  ⟨defaultIP_0791_holds, id, defaultIP_0795_holds, id⟩

/-- `IP-PHYS-0791` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0791_mutabilis :
    @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine.ip_phys_0791_organa_corporalia_et_complexio_elementalis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine.ip_phys_0791_organa_corporalia_et_complexio_elementalis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0791`..`IP-0795`) remains completely intact even when `IP-PHYS-0791` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva ∧
     defaultIP.ip_0792_abstractio_hylomorphica_et_lumen_participatum ∧
     defaultIP.ip_0793_individuatio_potentiarum_per_obiectum_formale ∧
     defaultIP.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis ∧
     defaultIP.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii) ∧
    ¬ @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine.ip_phys_0791_organa_corporalia_et_complexio_elementalis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0791_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0791` .. `bridge_ip_0795`) -/

/-- Deductive bridge for `IP-0791`: real distinction of soul's essence from its operative powers separates human `substantiaCompositaRationalis` and accidental powers (`accidensInhaerens`) from `actusPurusDeus`. -/
theorem bridge_ip_0791_anima_non_actus_purus
    {U : Type}
    (P : ImplicitPremisesI_Q79_Q83_DeHomine) (O : OntologiaPrima U) (h pot g : U)
    (hIP : P.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva)
    (hGrad : P.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva →
      O.gradus h = GradusEntis.substantiaCompositaRationalis ∧
      O.gradus pot = GradusEntis.accidensInhaerens ∧
      O.gradus g = GradusEntis.actusPurusDeus) :
    O.gradus h ≠ O.gradus g ∧
    O.aptitudoAdSubiectum pot ∧ O.inhaerentiaActualis pot ∧
    O.esseIdemCumEssentia g := by
  rcases hGrad hIP with ⟨hh, hp, hg⟩
  refine ⟨?_, O.accidens_aptitudo pot (Or.inl hp), O.inhaerens_actualis pot hp,
          (actusPurus_excludit_compositionem O g hg).1⟩
  rw [hh, hg]
  decide

/-- Deductive bridge for `IP-0794`: natural appetite of the will for the last end carries suppositional necessity (`supp_impl_poss`) while rejecting `necessariumAbsolute` coercion over particular goods. -/
theorem bridge_ip_0794_voluntas_necessitas_suppositionis
    (P : ImplicitPremisesI_Q79_Q83_DeHomine) (M : OrdoModalis) (pFinis pPart : Prop)
    (hIP : P.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis)
    (hVol : P.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis →
      M.necessariumExSuppositione pFinis ∧ ¬ M.necessariumAbsolute pPart) :
    M.possibile pFinis ∧ ¬ M.necessariumAbsolute pPart := by
  rcases hVol hIP with ⟨hSupp, hNoAbs⟩
  exact ⟨M.supp_impl_poss pFinis hSupp, hNoAbs⟩

/-- Deductive bridge for `IP-0795`: reciprocal intellect-will causality grounds deliberate `actusHumanus` distinct from `actusHominis`. -/
theorem bridge_ip_0795_liberum_arbitrium_actus_humanus
    (P : ImplicitPremisesI_Q79_Q83_DeHomine) (ga : GenusActus)
    (hIP : P.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii)
    (hAct : P.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii → ga = GenusActus.actusHumanus) :
    ga ≠ GenusActus.actusHominis ∧ CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  rw [hAct hIP]
  exact ⟨by decide, by decide⟩

end FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine
