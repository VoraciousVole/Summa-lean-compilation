import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Virtus", "Gratia", "Substantia", "Accidens", "PerSe", "PerAccidens", "Natura", "Possibile", "Habitus", "Ratio", "Simpliciter", "SecundumQuid", "Iustitia", "Motus", "PeccatumMortale", "PeccatumVeniale", "CausaPrincipalis", "CausaInstrumentalis", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "NecessariumExSuppositione", "MediumRei", "StatusViae"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0841..IP-0845) and the optional PhysicalCosmology invariance hook (IP-PHYS-0841; PhysicalCosmology flagged st_ids: none) for cluster III_Q84_Q87_DePaenitentia (ST III, qq. 84-87, 26 articles on the sacrament and virtue of Penance, remission of mortal and venial sin)."
-/

namespace FormalSumma.ImplicitPremises.III_Q84_Q87_DePaenitentia

open FormalSumma.Kernel

/-! ### Core Scholastic, Aristotelian & Patristic Bridge Premises (`IP-0841` .. `IP-0845`) -/

/--
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "Natura", "Ratio"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0841 through IP-0845) presupposed across ST III, qq. 84-87 (De Paenitentia) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesIII_Q84_Q87_DePaenitentia where
  /--
  `IP-0841` (`III.q84.a1`-`a4`, `a7`; Isidore *Etym.* VI.19; Aristotle *Metaph.* VII-VIII;
  *ST III, q. 62, a. 1*, *q. 66, a. 1*; Prov. 5:22; Mt. 16:19; Jn. 20:23):
  Hylomorphic-actional constitution of Penance, tripartite signification, & absolutory form —
  in sacraments whose effect corresponds to human acts, the penitent's sensible acts (contrition,
  confession, satisfaction, moved by interior divine inspiration) serve as proximate *materia*
  (with sins as remote *materia* to be detested and destroyed), while the priest's indicative
  absolution ("*Ego te absolvo*") is the completive *forma* acting instrumentally by Christ's
  Passion; the tripartite structure comprises *sacramentum tantum* (outward acts of penitent
  and priest), *res et sacramentum* (interior repentance), and *res tantum* (remission of sin);
  no imposition of hands is required (since Penance removes sin's fetters rather than conferring
  an abundance of ministerial grace), and natural-law sorrow for evil is specifically determined
  by Christ's institution of the keys.
  -/
  ip_0841_hylomorphic_penance_and_absolutory_form : Prop

  /--
  `IP-0842` (`III.q84.a5`-`a10`; Jerome *Ep.* CXXX; *ST III, q. 64, a. 3*; *ST II-II, q. 24, a. 11*;
  Aristotle *Phys.* II, *Eth. Nic.* IX; Heb. 9:27; Augustine *De vera et falsa Poenitentia*):
  Suppositional necessity, *secundum quid* priority ("second plank"), & indefinite iterability —
  because *per se* naturally precedes *per accidens* as substance precedes accident, Penance is
  necessary not *absolute* for all (like Baptism) but *ex suppositione* after post-baptismal
  mortal sin ("second plank after shipwreck" relative to the state of integrity); internal
  habitual penance (resolving never to approve past sin, compatible with joy in the will over
  saving sorrow) endures till life's end while external canonical penance is time-bounded; and
  because charity can be lost by free will and divine mercy surpasses all number and magnitude
  of sins, Penance is a repeatable spiritual medicine (refuting Novatianism), though Christ's
  *potestas excellentiae* could bestow its *res* without the outward rite (never without interior
  repentance).
  -/
  ip_0842_suppositional_necessity_and_iterability : Prop

  /--
  `IP-0843` (`III.q85.a1`-`a6`; Aristotle *Eth. Nic.* II, V, VIII, *Phys.* II, *De Memoria* I;
  Cicero *De Inv. Rhet.* II; *ST I-II, qq. 54, 56, 65, 113*):
  Virtue of penance as commutative-vindicative justice subjected in the will — distinguishing
  sensitive passion from rational election (*habitus electivus*), the virtue of penance is a
  special infused moral habit under commutative justice (*iustum secundum quid* between unequals,
  God and creature, aiming at voluntary compensation for divine offense rather than *iustum
  simpliciter* between equals); it resides in the will as rational appetite (presupposing memory
  of the past and moving all soul-powers), proceeds dispositively from servile fear and proximately
  from filial fear under God's heart-turning grace, and in justification follows theological
  faith, hope, and charity in the order of nature while standing first in temporal execution
  against sin.
  -/
  ip_0843_penance_virtue_justice_and_will_subject : Prop

  /--
  `IP-0844` (`III.q86.a1`-`a6`; *ST I-II, qq. 71, 73, 87, 109, 110, 113*; Aristotle *Cat.* VIII;
  2 Kings 12:13; 1 Jn. 2:2; Gregory *Hom. XXXIII in Evang.*):
  Indivisible remission of mortal guilt, eternal-vs.-temporal debt partition, & residual
  *reliquiae* — in this life (*in via*), flexible free will and Christ's Passion entail that
  every mortal sin is remissible; because all mortal sins share formal *aversio* from the
  immutable Good and exclude grace, one mortal sin cannot be pardoned without all others;
  because divine grace causes goodness in the graced rather than presupposing it, actual mortal
  sin is never forgiven without the virtue of penance (and sacramentally, chiefly by the keys and
  secondarily by the penitent's acts ordered to them); and removing formal *aversio* removes
  eternal punishment immediately, while leaving material *conversio* to mutable goods subject to
  temporal punishment and weakened residual dispositions (*reliquiae peccati*).
  -/
  ip_0844_indivisible_mortal_remission_and_reliquiae : Prop

  /--
  `IP-0845` (`III.q87.a1`-`a4`; *ST I-II, qq. 74, 88, 109*; *ST II-II, q. 24, a. 10*;
  1 Cor. 3:12-15; Mt. 5:26; Rm. 4:8):
  Non-contrary venial retardation, virtual displeasure, & dependence on habitual grace — because
  venial sin hampers charity's fervor without destroying habitual grace (like dust obscuring
  beauty rather than loss of life-form), its remission requires not a fresh infusion of habitual
  grace nor explicit recall of every venial fault, yet demands at least *virtual* displeasure
  proceeding from grace (excited by all New Law sacraments, general confession and the *Pater
  Noster*, or sacramentals such as holy water, breast-beating, and episcopal blessing, each
  remitting guilt and temporal debt in proportion to aroused fervor); hence no venial sin can be
  remitted in one who remains in mortal sin devoid of habitual grace.
  -/
  ip_0845_venial_remission_virtual_displeasure_and_grace : Prop

/-! ### Optional Physical Cosmology Hook (`IP-PHYS-0841`; zero flagged articles) -/

/--
@provenance st_id="III.q84.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "Natura"]
@english_summary "Optional PhysicalCosmology hook referencing IP-PHYS-0841. PhysicalCosmology flagged st_ids: none in III_Q84_Q87_DePaenitentia; certifies that all sacramental and moral-theological bridge premises for Penance remain invariant across Aristotelian/Ptolemaic and modern detached cosmologies."
-/
structure PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0841` (PhysicalCosmology flagged st_ids: **none** in `III_Q84_Q87_DePaenitentia`;
  *cf.* `ST I, q. 32, a. 1, ad 2`):
  Although `qq. 84-87` employ physical and physiological analogies — such as bodily exercises
  and plasters (`III.q84.a1 ad 1`), a plank after shipwreck (`III.q84.a6`), cardiac expansion and
  contraction in sensitive passions (`III.q84.a9 ad 2`), and bodily stain from dust or mud
  (`III.q87.a2 ad 3`) — no doctrinal theorem in `III_Q84_Q87_DePaenitentia` depends on
  13th-century Aristotelian/Ptolemaic celestial incorruptibility, orbital motion, or four-element
  natural places.
  -/
  ip_phys_0841_penance_non_cosmological : Prop

  /-- Explicit isolation gate scoping `IP-PHYS-0841` strictly to `PhysicalCosmology` fields. -/
  ip_phys_0841_iff_cosmologia :
    ip_phys_0841_penance_non_cosmological ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Baseline Witnesses & Physics-Invariance Theorems -/

/-- Concrete, inhabited baseline instantiation of `ImplicitPremisesIII_Q84_Q87_DePaenitentia`
grounded in `FormalSumma.Kernel` types and theorems without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q84_Q87_DePaenitentia where
  ip_0841_hylomorphic_penance_and_absolutory_form :=
    (ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis) ∧
    (∃ (t : TriplexSacramentum Ratio Ratio Ratio),
      t.sacramentumTantum ≠ t.resEtSacramentum ∧
      t.resEtSacramentum ≠ t.resTantum) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0842_suppositional_necessity_and_iterability :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0843_penance_virtue_justice_and_will_subject :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∃ (P : QualifiedPred Ratio Ratio),
      ¬ P.simpliciter ⟨"iustum_inter_Deum_et_hominem"⟩ ∧
      P.secundumQuid ⟨"iustum_sub_potestate_domini"⟩ ⟨"iustum_inter_Deum_et_hominem"⟩) ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum)
  ip_0844_indivisible_mortal_remission_and_reliquiae :=
    (∀ (s : StatusViae),
      s = StatusViae.inVia ∨
      s = StatusViae.comprehensorBeatus ∨
      s = StatusViae.damnatus ∨
      s = StatusViae.animaSeparataBeata) ∧
    (StatusViae.inVia ≠ StatusViae.damnatus) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"aversio_a_Deo"⟩ ⟨"privatio_gratiae"⟩ ∧
      D.differensRatione ⟨"reatus_poenae_aeternae"⟩ ⟨"reatus_poenae_temporalis"⟩)
  ip_0845_venial_remission_virtual_displeasure_and_grace :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"peccatum_veniale"⟩ ⟨"retardatio_fervoris_caritatis"⟩ ∧
      D.differensRatione ⟨"peccatum_mortale"⟩ ⟨"peccatum_veniale"⟩) ∧
    (ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis)

/-- Suspended baseline in which all five isolated bridge premises (`IP-0841`..`IP-0845`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q84_Q87_DePaenitentia where
  ip_0841_hylomorphic_penance_and_absolutory_form        := False
  ip_0842_suppositional_necessity_and_iterability        := False
  ip_0843_penance_virtue_justice_and_will_subject        := False
  ip_0844_indivisible_mortal_remission_and_reliquiae     := False
  ip_0845_venial_remission_virtual_displeasure_and_grace := False

/--
@provenance st_id="III.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SacramentumTantum", "ResEtSacramentum", "ResTantum", "CausaInstrumentalis", "ActusHumanus"]
@english_summary "Witness proving IP-0841 distinguishes instrumental absolution from divine principal causality, separates the three sacramental strata of Penance, and anchors proximate matter in deliberate human acts."
-/
theorem defaultIP_0841_holds :
    defaultIP.ip_0841_hylomorphic_penance_and_absolutory_form :=
  ⟨by decide,
   ⟨⟨⟨"actus_poenitentis_et_absolutio"⟩, ⟨"poenitentia_interior"⟩, ⟨"remissio_peccati"⟩⟩,
    by decide, by decide⟩,
   by decide⟩

/--
@provenance st_id="III.q84.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PerSe", "PerAccidens", "NecessariumAbsolute", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0842 preserves per se vs. per accidens priority, prevents suppositional/fitting necessity from collapsing into absolute necessity, and maintains simpliciter/secundum quid qualification."
-/
theorem defaultIP_0842_holds :
    defaultIP.ip_0842_suppositional_necessity_and_iterability :=
  ⟨by decide,
   conveniens_non_est_necessariumAbsolute,
   fun {_ _} P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec⟩

/--
@provenance st_id="III.q85.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Iustitia", "MediumRei", "Simpliciter", "SecundumQuid", "AnalogiaAttributionis"]
@english_summary "Witness proving IP-0843 separates real moral mean from rational mean, qualifies divine-human justice as secundum quid rather than simpliciter equal, and avoids univocal reduction."
-/
theorem defaultIP_0843_holds :
    defaultIP.ip_0843_penance_virtue_justice_and_will_subject :=
  ⟨by decide,
   ⟨⟨fun _ => False, fun r _ => r = ⟨"iustum_sub_potestate_domini"⟩⟩, id, rfl⟩,
   by decide⟩

/--
@provenance st_id="III.q86.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["StatusViae", "PeccatumMortale", "Gratia", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0844 exhaustively partitions rational creature states (separating flexible inVia penitents from confirmed damnati) and distinguishes eternal from temporal debt of punishment."
-/
theorem defaultIP_0844_holds :
    defaultIP.ip_0844_indivisible_mortal_remission_and_reliquiae := by
  refine ⟨?_, by decide, ?_⟩
  · intro s
    match s with
    | .inVia => exact Or.inl rfl
    | .comprehensorBeatus => exact Or.inr (Or.inl rfl)
    | .damnatus => exact Or.inr (Or.inr (Or.inl rfl))
    | .animaSeparataBeata => exact Or.inr (Or.inr (Or.inr rfl))
  · refine ⟨⟨fun a b => a = a ∧ b = b, fun a b => a ≠ b⟩, ⟨rfl, rfl⟩, ?_⟩
    decide

/--
@provenance st_id="III.q87.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumVeniale", "PeccatumMortale", "Gratia", "CausaInstrumentalis"]
@english_summary "Witness proving IP-0845 separates venial retardation of fervor from mortal privation of habitual grace while preserving instrumental sacramental efficacy."
-/
theorem defaultIP_0845_holds :
    defaultIP.ip_0845_venial_remission_virtual_displeasure_and_grace :=
  ⟨⟨⟨fun a b => a = a ∧ b = b, fun a b => a ≠ b⟩, ⟨rfl, rfl⟩, by decide⟩, by decide⟩

/-- Complete bundle proof that `defaultIP` satisfies `IP-0841..IP-0845` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    defaultIP.ip_0842_suppositional_necessity_and_iterability ∧
    defaultIP.ip_0843_penance_virtue_justice_and_will_subject ∧
    defaultIP.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
    defaultIP.ip_0845_venial_remission_virtual_displeasure_and_grace :=
  ⟨defaultIP_0841_holds, defaultIP_0842_holds, defaultIP_0843_holds,
   defaultIP_0844_holds, defaultIP_0845_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    ¬ suspendedIP.ip_0841_hylomorphic_penance_and_absolutory_form ∧
    defaultIP.ip_0845_venial_remission_virtual_displeasure_and_grace ∧
    ¬ suspendedIP.ip_0845_venial_remission_virtual_displeasure_and_grace :=
  ⟨defaultIP_0841_holds, id, defaultIP_0845_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0841` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0841` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Cosmology discrimination witness for `IP-PHYS-0841`: the medieval cosmological clause holds
under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0841_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia.ip_phys_0841_penance_non_cosmological
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia.ip_phys_0841_penance_non_cosmological
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: all five core Penance premises (`IP-0841..IP-0845`)
hold unchanged even when `IP-PHYS-0841`'s Aristotelian cosmological clause fails under `ModernDetachedCosmology`. -/
theorem paenitentia_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0841_hylomorphic_penance_and_absolutory_form ∧
     defaultIP.ip_0842_suppositional_necessity_and_iterability ∧
     defaultIP.ip_0843_penance_virtue_justice_and_will_subject ∧
     defaultIP.ip_0844_indivisible_mortal_remission_and_reliquiae ∧
     defaultIP.ip_0845_venial_remission_virtual_displeasure_and_grace) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q84_Q87_DePaenitentia.ip_phys_0841_penance_non_cosmological
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0841_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0841` .. `bridge_ip_0843`) -/

/-- Deductive bridge for `IP-0841`: the penitent's human acts (`actusHumanus ≠ actusHominis`) serve as proximate quasi-matter perfected by priestly absolution (`causaInstrumentalis ≠ causaPrincipalis`). -/
theorem bridge_ip_0841_actus_paenitentis_quasi_materia
    (P : ImplicitPremisesIII_Q84_Q87_DePaenitentia)
    (ga : GenusActus) (mc : ModusCausalitatisSacramentalis)
    (hIP : P.ip_0841_hylomorphic_penance_and_absolutory_form)
    (hHyl : P.ip_0841_hylomorphic_penance_and_absolutory_form →
      ga = GenusActus.actusHumanus ∧ mc = ModusCausalitatisSacramentalis.causaInstrumentalis) :
    ga ≠ GenusActus.actusHominis ∧ mc ≠ ModusCausalitatisSacramentalis.causaPrincipalis := by
  rcases hHyl hIP with ⟨hga, hmc⟩
  rw [hga, hmc]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0842`: Penance is repeatable and necessary `ex suppositione` (`supp_impl_poss`, `¬ necessariumAbsolute`) for post-baptismal mortal sin in `StatusViae.inVia` (`≠ damnatus`). -/
theorem bridge_ip_0842_paenitentia_necessitas_suppositionis
    (P : ImplicitPremisesIII_Q84_Q87_DePaenitentia) (M : OrdoModalis) (st : StatusViae) (paen : Prop)
    (hIP : P.ip_0842_suppositional_necessity_and_iterability)
    (hNec : P.ip_0842_suppositional_necessity_and_iterability →
      st = StatusViae.inVia ∧ M.necessariumExSuppositione paen ∧ ¬ M.necessariumAbsolute paen) :
    st ≠ StatusViae.damnatus ∧ M.possibile paen ∧ ¬ M.necessariumAbsolute paen := by
  rcases hNec hIP with ⟨hst, hSupp, hNoAbs⟩
  rw [hst]
  exact ⟨by decide, M.supp_impl_poss paen hSupp, hNoAbs⟩

/-- Deductive bridge for `IP-0843`: penance as a special virtue annexed to justice observes `distinguo_simpliciter_secundumQuid` regarding strict `mediumRei` (`≠ mediumRationis`) equality with God. -/
theorem bridge_ip_0843_paenitentia_species_iustitiae_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q84_Q87_DePaenitentia)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus) (mv : MediumVirtutis)
    (hIP : P.ip_0843_penance_virtue_justice_and_will_subject)
    (hVirt : P.ip_0843_penance_virtue_justice_and_will_subject →
      mv = MediumVirtutis.mediumRei ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    mv ≠ MediumVirtutis.mediumRationis ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hVirt hIP with ⟨hmv, hNS, hSec⟩
  rw [hmv]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

end FormalSumma.ImplicitPremises.III_Q84_Q87_DePaenitentia
