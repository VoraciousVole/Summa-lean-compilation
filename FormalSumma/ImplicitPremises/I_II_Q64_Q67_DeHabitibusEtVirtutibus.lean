import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "Virtus", "Simpliciter", "SecundumSe", "Iustitia", "MediumRei", "MediumRationis", "Esse", "Accidens", "PerAccidens", "Natura", "Habitus", "SecundumQuid", "PeccatumMortale", "Substantia", "PerSe", "Beatitudo", "Fruitio", "StatusViae", "InVia", "ComprehensorBeatus", "AnimaSeparataBeata", "CorpusCaeleste", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0641..IP-0645; IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0641; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q64_Q67_DeHabitibusEtVirtutibus (ST I-II, qq. 64-67, 21 articles on the mean, connection, equality/comparison, and eschatological permanence of virtues)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q64_Q67_DeHabitibusEtVirtutibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0641` .. `IP-0645`) -/

/--
@provenance st_id="I-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "Iustitia", "MediumRei", "MediumRationis", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Beatitudo", "Fruitio"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0641 through IP-0645; IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-1 through IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-5) presupposed across ST I-II, qq. 64-67 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus where
  /--
  `IP-0641` (`IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-1`; `ST I-II, q. 64, aa. 1-4`; Aristotle
  *Nicomachean Ethics* II.6, IV.2-3, V.3, VI.2, *Metaphysics* II & X, *Peri Hermenias*;
  Boethius *De Duabus Naturis* VII):
  Rule-and-measure principle of virtue and the tripartite mean — every ruled or measured
  reality attains its good by conformity to its rule or measure (*regula et mensura*), so that
  excess and deficiency are deformities relative to that measure. In moral virtues, the rule
  is right `Ratio` applied to appetitive matter: in `Iustitia` (external operations),
  `MediumRationis` coincides with `MediumRei`, whereas in virtues governing interior passions
  `MediumRationis` is determined *quoad nos* (so magnanimity, virginity, or poverty can be
  extreme in absolute quantity while observing the rational mean in circumstances). In
  intellectual virtues, truth is measured *per se* by things themselves (affirming what is and
  denying what is not), while practical reason (*prudentia*) is measured by things and in turn
  rules moral appetite. In theological virtues, God's infinite truth, goodness, and power
  constitute an uncreated rule admitting no excess *per se*, yielding a mean only *per
  accidens* and *quoad nos* (e.g., hope between presumption and despair relative to human
  condition).
  -/
  ip_0641_regula_et_mensura_virtutum_et_triplex_medium : Prop

  /--
  `IP-0642` (`IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-2`; `ST I-II, q. 65, aa. 1-5`; Aristotle
  *Nicomachean Ethics* VI.13, VIII.2; Ambrose *In Lucam* VI.20; Augustine *De Trinitate* VI.4,
  *De Civitate Dei* XIV.9, *Epist.* CLXVII; Gregory *Moralia* XXII.1):
  Reciprocity of prudence and moral virtue, grace-nature proportionality in infused connection,
  and order of theological virtues — imperfect natural/habituated inclinations are unconnected,
  whereas perfect moral virtues are mutually connected. Acquired moral virtues cohere via
  *prudentia* because right choice requires both moral inclination to the end (principles of
  practical reason) and right deliberation/command of means, whereas sciences and arts lack
  this mutual interdependence of principles. Infused moral virtues ordered to supernatural
  `Beatitudo` require charity (since *prudentia infusa* presupposes right ordination to the
  ultimate end), and charity simultaneously infuses all moral virtues as executive organs
  because God works no less perfectly in grace than in nature (hence `PeccatumMortale` forfeits
  all infused moral virtues together). Faith and hope can precede charity in an inchoate,
  imperfect state, whereas charity as *amicitia Dei* presupposes faith and hope in `StatusViae.inVia`.
  -/
  ip_0642_connexio_virtutum_per_prudentiam_et_caritatem : Prop

  /--
  `IP-0643` (`IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-3`; `ST I-II, q. 66, aa. 1-3`; Aristotle
  *Topics* III, *Nicomachean Ethics* I.13, II.6, VI.12, VII.6; Augustine *De Trinitate* VI.4;
  Simplicius *In Praedicamenta*):
  Causal-proximity hierarchy, intensive vs. formal magnitude, proportional equality, and
  *simpliciter* vs. *secundum quid* comparison of moral and intellectual virtues — because
  `Ratio` is the cause and root of human good, virtues of different species rank by proximity
  to reason (prudence over justice in the will, fortitude in the irascible, temperance in the
  concupiscible). Within a species, virtue admits no variation in its formal *ratio*
  (*maximum* of extension), yet varies intensively in its subject (via habituation, natural
  disposition, discernment, or grace) because the rational mean is a target approached more or
  less closely rather than an indivisible Stoic point. All virtues in one subject grow
  equally by equality of proportion (formally via prudence or charity) even when material
  readiness differs. *Simpliciter* (by specific universal object), intellectual virtues surpass
  moral virtues; *secundum quid* (in moving appetites to act), moral virtue better fulfills
  the operative *ratio virtutis*.
  -/
  ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid : Prop

  /--
  `IP-0644` (`IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-4`; `ST I-II, q. 66, aa. 4-6`; Aristotle
  *Nicomachean Ethics* V.1, VI.7, IX.5, *Metaphysics* I.2, *Politics* II.3, *Rhetoric* I,
  *De Anima* I.1; Augustine *De Trinitate* XII.14):
  Intra-family primacy by rational manifestation, architectonic causality, and cognitive vs.
  appetitive transcendence — among moral virtues, `Iustitia` excels *simpliciter* because its
  subject is the rational appetite (*voluntas*) and its object orders operations *ad alterum*
  (with fortitude and temperance ranking below by proximity to human life, and auxiliary
  virtues like liberality or magnanimity excelling only *secundum quid* as ornaments grounded
  on justice). Among intellectual virtues, *sapientia* is the architectonic head because it
  contemplates the Supreme Cause (God) and thereby judges, directs, and vindicates even the
  indemonstrable first principles of understanding. Among theological virtues sharing God as
  object, charity is greatest because faith (unseen) and hope (unpossessed) imply distance,
  whereas charity unites lover and indwelling beloved; and for realities above man (*supra
  hominem*), loving excels knowing because knowledge receives the object according to the
  knower's finite mode while love draws the lover out to the object in itself.
  -/
  ip_0644_primatus_iustitiae_sapientiae_et_caritatis : Prop

  /--
  `IP-0645` (`IP-I_II_Q64_Q67_DeHabitibusEtVirtutibus-5`; `ST I-II, q. 67, aa. 1-6`; Aristotle
  *Nicomachean Ethics* X.8, *De Anima* III, *Physics* III & V; Augustine *De Trinitate* XIV.9,
  *In Ioannem* XL, *De Genesi ad Litteram* XII.35; *Liber de Causis*):
  Eschatological formal/material separation, incorruptibility of the possible intellect, and
  genus-difference identity — in `StatusViae.comprehensorBeatus` and `StatusViae.animaSeparataBeata`,
  moral virtues cease as to their material element (corruptible passions and temporal
  commutations) yet remain most perfectly as to their formal element (rectitude of `Ratio` and
  subjection of `Iustitia` in the incorruptible will), with sensory powers persisting radically
  in the separated soul and returning actually at the resurrection. Intellectual virtues cease
  materially as to bodily phantasms yet remain formally as intelligible species immovably
  preserved in the *intellectus possibilis* (*locus specierum*). Because an imperfection
  belonging to a habit's specific *ratio* is incompatible with opposite perfection in the
  same subject, and because removing a specific difference destroys numerical and specific
  identity (genus is not matter to difference), faith (non-vision) and hope (`Motus` toward
  the unpossessed) cannot remain identically or specifically in glory (replaced by vision and
  `Fruitio`, with desire for bodily glory remaining without hope's arduous distance); whereas
  charity, whose imperfection in via is merely *accidens*, remains identically the same.
  -/
  ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei : Prop

  /-- Bridge rule tying `IP-0641` to `MediumVirtutis` (*mediumRei* vs. *mediumRationis*) and `QualifiedPred` (*per accidens* / *quoad nos* mean in theological virtues). -/
  bridge_ip_0641_medium_virtutis :
    ip_0641_regula_et_mensura_virtutum_et_triplex_medium →
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0642` to `QualifiedPred` (imperfect/acquired *secundum quid* vs. perfect infused *simpliciter* virtues) and `OrdoModalis` (necessity of infused moral virtues with charity). -/
  bridge_ip_0642_connexio_et_modalitas :
    ip_0642_connexio_virtutum_per_prudentiam_et_caritatem →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0643` to `QualifiedPred` (intellectual greater *simpliciter*, moral greater *secundum quid*) and `CausalitasModus` (*per se* vs. *per accidens*). -/
  bridge_ip_0643_comparatio_virtutum :
    ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-0644` to `RelatioIurisEtLegis` (`Iustitia` with alterity) and `OntologiaPrima` (Supreme Cause `ActusPurus` as object of wisdom and charity). -/
  bridge_ip_0644_primatus_et_actus_purus :
    ip_0644_primatus_iustitiae_sapientiae_et_caritatis →
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)

  /-- Bridge rule tying `IP-0645` to `StatusViae` (`inVia` vs. `comprehensorBeatus` / `animaSeparataBeata`) and `DistinctioReEtRatione` (generic vs. specific/numerical identity). -/
  bridge_ip_0645_status_viae_et_gloria :
    ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
     StatusViae.inVia ≠ StatusViae.animaSeparataBeata) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (fides visio : α),
      D.idemRe fides visio → D.differensRatione fides visio →
      D.idemRe fides visio ∧ D.differensRatione fides visio)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0641`) -/

/--
@provenance st_id="I-II.q66.a5" locus="ad3" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q64_Q67_DeHabitibusEtVirtutibus (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian celestial-body and elemental-alteration illustrations (IP-PHYS-0641; IP-PHYS-I_II_Q64_Q67_DeHabitibusEtVirtutibus-1) behind FormalSumma.Kernel.PhysicalCosmology: De Caelo I 'virtue is the limit of power' (I-II.q64.a1 obj 1, q66.a1 obj 2), De Caelo II probable knowledge of celestial bodies (I-II.q66.a5 ad 3), fire heat as disposing cause of substantial form (I-II.q66.a6 ad 3), and Aristotelian alteration physics of more/less heat and sunlight vs. candlelight in air (I-II.q67.a3, q67.a5 ad 2)."
-/
structure PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0641` (`IP-PHYS-I_II_Q64_Q67_DeHabitibusEtVirtutibus-1`; `phys_cosmology_st_ids`: none;
  cf. incidental illustrations in `ST I-II, q. 64, a. 1 obj 1`, `q. 66, a. 1 obj 2`,
  `q. 66, a. 5 ad 3`, `q. 66, a. 6 ad 3`, `q. 67, a. 3`, `q. 67, a. 5 ad 2`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  illustrations invoked analogically in the treatise on the mean, connection, greatness,
  and eschatological duration of virtues:
  (1) `corpusCaelesteIncorruptibile` (`I-II.q64.a1 obj 1`, `q. 66.a1 obj 2`, `q. 66.a5 ad 3`):
      Aristotelian celestial-sphere mechanics (*De Caelo* I *ultimum potentiae* and *De Caelo* II
      weak/probable knowledge of *corpora caelestia*); and
  (2) `elementaQuattuorLocusNat` (`I-II.q66.a6 ad 3`, `q. 67.a3`, `q. 67.a5 ad 2`):
      sublunary four-element physics of elemental fire heat as dispositive cause, continuous
      qualitative alteration (*magis et minus calidum*), and optical mixture in air.
  All core virtue-theoretic and eschatological theorems grounded in `IP-0641`..`IP-0645` remain
  completely invariant when these historical physics analogies are detached under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0641_corpora_caelestia_et_alteratio_elementorum : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0641` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0641_iff_cosmologia :
    ip_phys_0641_corpora_caelestia_et_alteratio_elementorum ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0641`..`IP-0645` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus where
  ip_0641_regula_et_mensura_virtutum_et_triplex_medium :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0642_connexio_virtutum_per_prudentiam_et_caritatem :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0644_primatus_iustitiae_sapientiae_et_caritatis :=
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)
  ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
     StatusViae.inVia ≠ StatusViae.animaSeparataBeata) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (fides visio : α),
      D.idemRe fides visio → D.differensRatione fides visio →
      D.idemRe fides visio ∧ D.differensRatione fides visio)
  bridge_ip_0641_medium_virtutis       := fun h => h
  bridge_ip_0642_connexio_et_modalitas  := fun h => h
  bridge_ip_0643_comparatio_virtutum    := fun h => h
  bridge_ip_0644_primatus_et_actus_purus := fun h => h
  bridge_ip_0645_status_viae_et_gloria  := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0641`..`IP-0645`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus where
  ip_0641_regula_et_mensura_virtutum_et_triplex_medium                         := False
  ip_0642_connexio_virtutum_per_prudentiam_et_caritatem                        := False
  ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid := False
  ip_0644_primatus_iustitiae_sapientiae_et_caritatis                           := False
  ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei             := False
  bridge_ip_0641_medium_virtutis        := fun h => False.elim h
  bridge_ip_0642_connexio_et_modalitas   := fun h => False.elim h
  bridge_ip_0643_comparatio_virtutum     := fun h => False.elim h
  bridge_ip_0644_primatus_et_actus_purus := fun h => False.elim h
  bridge_ip_0645_status_viae_et_gloria   := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0641`..`IP-0645` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus) : Prop :=
  P.ip_0641_regula_et_mensura_virtutum_et_triplex_medium ∧
  P.ip_0642_connexio_virtutum_per_prudentiam_et_caritatem ∧
  P.ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid ∧
  P.ip_0644_primatus_iustitiae_sapientiae_et_caritatis ∧
  P.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei

/--
@provenance st_id="I-II.q64.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0641 preserves the separation between mediumRei and mediumRationis alongside the simpliciter/secundum quid qualification of theological virtue's mean."
-/
theorem defaultIP_0641_holds :
    defaultIP.ip_0641_regula_et_mensura_virtutum_et_triplex_medium :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q65.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Simpliciter", "SecundumQuid", "Beatitudo"]
@english_summary "Witness proving IP-0642 separates acquired moral virtues (secundum quid) from infused virtues (simpliciter) and preserves suppositional necessity of charity for infused prudence."
-/
theorem defaultIP_0642_holds :
    defaultIP.ip_0642_connexio_virtutum_per_prudentiam_et_caritatem :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="I-II.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0643 separates intellectual supremacy simpliciter from moral supremacy secundum quid and preserves per se vs. per accidens causality."
-/
theorem defaultIP_0643_holds :
    defaultIP.ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="I-II.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Esse", "ActusPurus"]
@english_summary "Witness proving IP-0644 grounds justice's primacy in alterity (estAlteritas) and wisdom/charity's primacy in the uncreated ActusPurus."
-/
theorem defaultIP_0644_holds :
    defaultIP.ip_0644_primatus_iustitiae_sapientiae_et_caritatis :=
  ⟨fun _ _ hIus hAlt => ⟨hIus, hAlt⟩,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="I-II.q67.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "AnimaSeparataBeata", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0645 separates earthly StatusViae.inVia from eschatological beatitude states and preserves conceptual distinction over shared generic substrate."
-/
theorem defaultIP_0645_holds :
    defaultIP.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei :=
  ⟨⟨fun h => StatusViae.noConfusion h, fun h => StatusViae.noConfusion h⟩,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0641`..`IP-0645` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0641_holds, defaultIP_0642_holds, defaultIP_0643_holds,
   defaultIP_0644_holds, defaultIP_0645_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0641` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0641` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0641` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0641_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus.ip_phys_0641_corpora_caelestia_et_alteratio_elementorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus.ip_phys_0641_corpora_caelestia_et_alteratio_elementorum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core virtue-theoretic and eschatological premises (`IP-0641`..`IP-0645`)
remain completely intact when `IP-PHYS-0641` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus.ip_phys_0641_corpora_caelestia_et_alteratio_elementorum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0641_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q64_Q67_DeHabitibusEtVirtutibus
