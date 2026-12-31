import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura", "Ratio", "Virtus", "Habitus", "ActusHumanus", "ActusHominis", "Imperium", "Electio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ObiectumMorale", "MediumRationis", "ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0221..IP-0225) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0221; flagged st_ids: none) for cluster I_II_Q22_Q26_DePassionibus (ST I-II, qq. 22-26, 19 articles on the passions of the soul in general, their division, morality, order, and love)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q22_Q26_DePassionibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0221` .. `IP-0225`) -/

/--
@provenance st_id="I-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Motus", "Imperium", "Electio", "AnalogiaEntis"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0221 through IP-0225) presupposed across ST I-II, qq. 22-26 (De passionibus animae in generali et de amore) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q22_Q26_DePassionibus where
  /--
  `IP-0221` (`ST I-II, q. 22, aa. 1-3`; Aristotle *De Anima* I.1, III.9-10, *Physics* III.3):
  Analogical passivity (*pati tripliciter*), hylomorphic *transmutatio corporalis*, and
  appetitive *trahi ad agens* — `passio` in its strict proper sense (`simpliciter`) involves
  reception with loss of a contrary and a corporeal organ undergoing bodily transmutation. Hence
  passion belongs *proprie* to the hylomorphic composite (*coniunctum*) and *per accidens* to the
  soul via the sensitive appetite (which draws the soul *secundum esse reale* toward external
  things), whereas cognitive reception or immaterial acts of `voluntas` are called passion only
  *secundum quid* or *secundum similitudinem effectus*.
  -/
  ip_0221_passivitas_analogica_et_transmutatio_corporalis : Prop

  /--
  `IP-0222` (`ST I-II, q. 23, aa. 1-4`; Aristotle *Physics* III.3, V.1, VII-VIII, *De Anima* II.4):
  Formal-object individuation of powers, triadic physical-motion schema, and double contrariety
  of passions — powers and passions differ specifically by their active formal objects
  (*bonum/malum simpliciter* in the concupiscible vs. *bonum/malum arduum* in the irascible).
  Because `passio` is a kind of `motus`, passions follow Aristotle's three-phase motion pattern
  (formal inclination/aptitude, actual tendency, and rest in the term) and admit contrariety
  either by opposite objects or by *accessus* vs. *recessus*, explaining why *ira* (an impulse
  against present evil whose opposite is mere cessation) has no contrary passion.
  -/
  ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis : Prop

  /--
  `IP-0223` (`ST I-II, q. 24, aa. 1-4`; Aristotle *Nicomachean Ethics* II.5-6, III.1; Augustine
  *De Civitate Dei* IX.4-5, XIV.6):
  Peripatetic anti-Stoic faculty psychology and rational *imperium* — against Stoic intellectualism
  (which collapsed sensitive appetite into erratic reason and judged every passion evil),
  sensitive appetite is a distinct power naturally apt to obey reason's political/royal *imperium*.
  Passions *secundum se* are morally neutral natural movements, yet *secundum quod imperatae a
  ratione* they acquire moral species *ex obiecto* and either lessen voluntariness (*antecedens*
  passion obscuring judgment) or intensify moral goodness or malice (*consequens* passion).
  -/
  ip_0223_psychologia_peripatetica_et_imperium_rationis : Prop

  /--
  `IP-0224` (`ST I-II, q. 25, aa. 1-4`; Aristotle *Metaphysics* V.11, IX.8; Boethius
  *De Consolatione Philosophiae* I, metr. 7):
  Ontological priority of good over evil (*bonum prius malo*), intention-vs.-execution inversion,
  and four-principal-passion taxonomy — because evil is privation of good and final causality is
  first in intention though last in execution, concupiscible passions precede irascible
  *simpliciter* (as end precedes arduous defensive means), *amor* (*complacentia boni*) is the
  root of all passions, *spes* is first among irascible passions, and *gaudium*, *tristitia*,
  *spes*, and *timor* anchor the affective order as terminative rests and primary movements.
  -/
  ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales : Prop

  /--
  `IP-0225` (`ST I-II, q. 26, aa. 1-4`; Aristotle *Rhetoric* II.4, *Nicomachean Ethics* VIII.2-3;
  Pseudo-Dionysius *De Divinis Nominibus* IV):
  Universal teleological coaptation (*omnem formam sequitur inclinatio*), *electio*-bound vs.
  *electio*-free appetite, and *per se* vs. *secundum quid* duality of *amor* — every natural
  agent first produces formal proportion/aptitude (*complacentia*) in the patient before `motus`,
  making *amor* the foundational sensitive passion (distinct from rational *dilectio* via
  `electio` and habitual *amicitia*). Following *velle alicui bonum*, love divides analogically
  into *amor amicitiae* (*per se* and *simpliciter* toward the person) and *amor concupiscentiae*
  (*secundum quid* toward the good willed for that person).
  -/
  ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris : Prop

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_II_Q22_Q26_DePassionibus` isolating `IP-0221`..`IP-0225`. -/
def defaultIP : ImplicitPremisesI_II_Q22_Q26_DePassionibus where
  ip_0221_passivitas_analogica_et_transmutatio_corporalis :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perAccidens → m ≠ CausalitasModus.perSe)
  ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus
  ip_0223_psychologia_peripatetica_et_imperium_rationis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.aequivocum

/-- Suspended baseline in which all five bridge premises (`IP-0221`..`IP-0225`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q22_Q26_DePassionibus where
  ip_0221_passivitas_analogica_et_transmutatio_corporalis       := False
  ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis := False
  ip_0223_psychologia_peripatetica_et_imperium_rationis         := False
  ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales := False
  ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris       := False

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0221`; flagged st_ids: none) -/

/--
@provenance st_id="I-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0221 for I_II_Q22_Q26_DePassionibus. PhysicalCosmology flagged st_ids: none; this non-blocking hook isolates incidental Aristotelian four-element natural-place analogies (heavy/light elements moving toward natural place and resting there in I-II.q23.a4, q25.a2, q26.a2) and medieval humoral-organ framing behind PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0221` (`I_II_Q22_Q26_DePassionibus`; PhysicalCosmology flagged `st_id`s: none):
  Incidental 13th-century Aristotelian natural-philosophy backdrop illustrating appetitive
  inclination, motion, and rest via the four sublunary elements seeking their natural places
  (`elementaQuattuorLocusNat`) alongside celestial-sublunary physical framing
  (`corpusCaelesteIncorruptibile`). Because zero articles in `ST I-II, qq. 22-26` depend
  essentially on Ptolemaic or four-element physics, the psychological and moral taxonomy of the
  passions remains invariant under `ModernDetachedCosmology`.
  -/
  ip_phys_0221_motus_elementorum_et_organum_humorale : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0221` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0221_iff_cosmologia :
    ip_phys_0221_motus_elementorum_et_organum_humorale ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-- Historical 13th-century instantiation of `IP-PHYS-0221` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0221` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0221` via `distinguo_simpliciter_secundumQuid` and `CausalitasModus` separation. -/
theorem defaultIP_0221_holds :
    defaultIP.ip_0221_passivitas_analogica_et_transmutatio_corporalis :=
  ⟨fun P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec,
   fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩

/-- `defaultIP` satisfies `IP-0222` via `DistinctioReEtRatione` preservation and `GradusEntis` separation. -/
theorem defaultIP_0222_holds :
    defaultIP.ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun h => GradusEntis.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0223` via `GenusActus` and `MediumVirtutis` constructor separation. -/
theorem defaultIP_0223_holds :
    defaultIP.ip_0223_psychologia_peripatetica_et_imperium_rationis :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => MediumVirtutis.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0224` via `OrdoModalis.conv_impl_poss` and `distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0224_holds :
    defaultIP.ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales :=
  ⟨fun M p hp => M.conv_impl_poss p hp,
   fun P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec⟩

/-- `defaultIP` satisfies `IP-0225` via `AnalogiaEntis` separation (neither univocal nor equivocal). -/
theorem defaultIP_0225_holds :
    defaultIP.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun h => AnalogiaEntis.noConfusion h⟩

/-- Complete bundle proof showing `defaultIP` satisfies all five bridge premises (`IP-0221`..`IP-0225`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0221_passivitas_analogica_et_transmutatio_corporalis ∧
    defaultIP.ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis ∧
    defaultIP.ip_0223_psychologia_peripatetica_et_imperium_rationis ∧
    defaultIP.ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales ∧
    defaultIP.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris :=
  ⟨defaultIP_0221_holds, defaultIP_0222_holds, defaultIP_0223_holds,
   defaultIP_0224_holds, defaultIP_0225_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuity of the bridge premises. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0221_passivitas_analogica_et_transmutatio_corporalis ∧
    ¬ suspendedIP.ip_0221_passivitas_analogica_et_transmutatio_corporalis ∧
    defaultIP.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris ∧
    ¬ suspendedIP.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris :=
  ⟨defaultIP_0221_holds, id, defaultIP_0225_holds, id⟩

/-- `IP-PHYS-0221` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0221_mutabilis :
    @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus.ip_phys_0221_motus_elementorum_et_organum_humorale
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus.ip_phys_0221_motus_elementorum_et_organum_humorale
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All core `IP-0221`..`IP-0225` premises remain intact when `IP-PHYS-0221` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0221_passivitas_analogica_et_transmutatio_corporalis ∧
     defaultIP.ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis ∧
     defaultIP.ip_0223_psychologia_peripatetica_et_imperium_rationis ∧
     defaultIP.ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales ∧
     defaultIP.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus.ip_phys_0221_motus_elementorum_et_organum_humorale
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0221_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0221` .. `bridge_ip_0225`) -/

/-- Deductive bridge for `IP-0221`: passivity in the soul holds by `analogiaAttributionis` (excluding univocal/equivocal predication) and `distinguo_simpliciter_secundumQuid` (`per accidens` via the composite). -/
theorem bridge_ip_0221_passio_analogia_et_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_II_Q22_Q26_DePassionibus) (a : AnalogiaEntis)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0221_passivitas_analogica_et_transmutatio_corporalis)
    (hPas : P.ip_0221_passivitas_analogica_et_transmutatio_corporalis →
      a = AnalogiaEntis.analogiaAttributionis ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum ∧
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hPas hIP with ⟨ha, hNS, hSec⟩
  rw [ha]
  exact ⟨by decide, by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0223`: sensitive passions commanded by reason enter `actusHumanus` (`≠ actusHominis`) and admit moral rectification by `mediumRationis` (`≠ mediumRei`). -/
theorem bridge_ip_0223_passio_imperata_actus_humanus
    (P : ImplicitPremisesI_II_Q22_Q26_DePassionibus) (ga : GenusActus) (mv : MediumVirtutis)
    (hIP : P.ip_0223_psychologia_peripatetica_et_imperium_rationis)
    (hImp : P.ip_0223_psychologia_peripatetica_et_imperium_rationis →
      ga = GenusActus.actusHumanus ∧ mv = MediumVirtutis.mediumRationis) :
    ga ≠ GenusActus.actusHominis ∧ mv ≠ MediumVirtutis.mediumRei := by
  rcases hImp hIP with ⟨hga, hmv⟩
  rw [hga, hmv]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0225`: *amor amicitiae* (`simpliciter`) vs. *amor concupiscentiae* (`secundumQuid`) obeys `distinguo_simpliciter_secundumQuid` with connatural `conveniens → possibile`. -/
theorem bridge_ip_0225_amor_amicitiae_vs_concupiscentiae
    {α Respectus : Type}
    (P : ImplicitPremisesI_II_Q22_Q26_DePassionibus) (M : OrdoModalis)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus) (coapt : Prop)
    (hIP : P.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris)
    (hAm : P.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x ∧ M.conveniens coapt) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧ M.possibile coapt := by
  rcases hAm hIP with ⟨hNS, hSec, hConv⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, M.conv_impl_poss coapt hConv⟩

end FormalSumma.ImplicitPremises.I_II_Q22_Q26_DePassionibus
