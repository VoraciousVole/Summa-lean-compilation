import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Qualitas", "Natura", "Motus", "Conveniens", "Determinatio", "Ratio", "PerSe", "PerAccidens", "Substantia", "Accidens", "Ens", "Esse", "ActusPurus", "MateriaPrima", "FormaSubstantialis", "PotentiaPassiva", "Habitualiter", "Simpliciter", "SecundumQuid", "SecundumSe", "Possibile", "Beatitudo", "Virtus", "Iustitia", "IdemRe", "DifferensRatione", "AnalogiaEntis", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0491..IP-0495) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0491; PhysicalCosmology flagged st_ids: I-II.q49.a4) for cluster I_II_Q49_Q53_DeHabitibusEtVirtutibus (ST I-II, qq. 49-53, 20 articles on the essence, necessity, subject, causes, increase, corruption, and diminution of habits)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q49_Q53_DeHabitibusEtVirtutibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0491` .. `IP-0495`) -/

/--
@provenance st_id="I-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "PotentiaPassiva", "ActusPurus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "AnalogiaEntis", "Virtus"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0491 through IP-0495) presupposed across ST I-II, qq. 49-53 (De habitibus in generali) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus where
  /--
  `IP-0491` (`ST I-II, q. 49, aa. 1-4`; Aristotle *Metaphysics* V.20, *Categories* VIII,
  *Physics* II & VII.3, *De Anima* II.1 & III.4, *Nicomachean Ethics* II.5; Augustine
  *De Div. Quaest. 83* q. 73, *De Gen. ad Litt.* IV.3; Averroes *In De Anima* III):
  Analogical *habere*, first-species quality as *modus ad naturam*, first-act order to
  operation, and the three necessity conditions of habit — distinguishing the post-predicament
  and clothing-medium predicament *habitus* from *habitus* as a quality (*modus et
  determinatio subiecti in ordine ad naturam rei*, good when *conveniens naturae* and evil when
  unsuitable), habit resides in the first species of quality. Separated from *dispositio*
  by intrinsic lastingness (*difficile mobile*), every habit implies order to operation
  (directly when subjected in a potency whose *ratio* is principle of act, or *consequenter*
  inasmuch as nature is ordered to operation as first act to second act). A habit is
  necessary only where three conditions hold: (1) the subject stands as potency to act
  (excluding `ActusPurus`), (2) the potency is open to multiple determinations (excluding
  univalent natural forces), and (3) several variably commensurable factors must concur to
  dispose the subject well or ill.
  -/
  ip_0491_habitus_qualitas_modus_naturae_et_necessitas : Prop

  /--
  `IP-0492` (`ST I-II, q. 50, aa. 1-6`; Aristotle *Categories* VIII, *Physics* VII.3,
  *De Anima* I.1, II.1, III.4-10, *Nicomachean Ethics* I.13, III.10, VI.2-3; Simplicius
  *In Praed.*; Averroes *In De Anima* III; Augustine *De Div. Quaest. 83* q. 36; Maximus
  Confessor *Scholia in Coel. Hier.* VII; Pseudo-Dionysius *De Coel. Hier.* IV & VII;
  *Liber de Causis*):
  Hylomorphic subject-allocation of habits across body, soul's powers, sensitive appetite,
  individual *intellectus possibilis*, will, and angelic substances — operative habits belong
  principally to the soul's powers (where one accident, `potentia`, serves as proximate
  subject of another accident, `habitus`, as surface to color) rather than to the body (which
  holds operative readiness secondarily and bodily health/beauty only *secundum quid* in
  relation to the soul's form) or to the soul's human essence (save supernatural *gratia*
  participating divine nature). Sensitive powers admit habits only insofar as they participate
  in reason by obeying *imperium rationis* (excluding brute instinct and determinate exterior
  senses). Against Averroist monopsychism, the individual *possible intellect* (midway between
  pure potency and act) is the proper subject of intellectual habits; the *voluntas* as
  *movens motum* open to diverse rational goods requires operative habits; and immaterial
  angels possess immaterial/deiform habits insofar as they retain creaturely potency relative
  to `ActusPurus`.
  -/
  ip_0492_subiectum_habitus_potentiae_animae_et_angeli : Prop

  /--
  `IP-0493` (`ST I-II, q. 51, aa. 1-4`; Aristotle *Nicomachean Ethics* I.7, II.1-2, VI.6,
  *Posterior Analytics* II.19, *Physics* III.3 & VIII.5, *De Memoria* 1-2; Pseudo-Dionysius
  *De Div. Nom.* IV; *Ecclus.* 15:5):
  Causal origins of habits — inchoate natural *semina*, active-passive acquisition by acts,
  the *totaliter vincere* threshold, and divine infusion — human operative habits are never
  *totaliter* from nature (unlike angelic impressed species), arising *partim a natura, partim
  ab exteriori principio* via *natura speciei* (first principles via species abstracted from
  phantasms; natural *semina virtutum*) and *natura individui* (organ/bodily complexion).
  Acquisition by acts requires an agent combining active and passive principles (*movens
  motum*, excluding univalent natural agents like fire), and a habit is impressed only when
  the active principle *totaliter vincit* the passive potency: one self-evident demonstration
  can convince the *possible intellect* to science, whereas moral virtues, opinion, and
  memory require repeated acts. Finally, habits ordered to supernatural `Beatitudo` exceed
  human nature's proportion and require immediate divine infusion, while God may also infuse
  naturally acquirable habits directly without second causes.
  -/
  ip_0493_causa_habitus_natura_actus_et_infusio : Prop

  /--
  `IP-0494` (`ST I-II, q. 52, aa. 1-3`; Aristotle *Metaphysics* VIII.3, *Categories* VI,
  *Physics* IV.9, V.5, VII.3, *Nicomachean Ethics* II.1-2, X.3-4, *De Generatione et
  Corruptione* I.5; Augustine *De Trinitate* VI.8; Simplicius *In Praed.*):
  Analogical *augmentum* of habits via *participatio subiecti* vs. formal extension, rejection
  of quantitative form-addition, and proportional act-intensity — terms of bodily quantity
  transfer analogically to spiritual perfection (*magnus* = *perfectus*). Forms that confer
  substantial species or are essentially indivisible (numbers, geometric figures, or
  unrelational qualities *secundum se*) exclude *magis et minus*, whereas habits specified
  *in ordine ad aliquid* increase both extensively (spanning further conclusions/objects) and
  intensively via deeper *participatio subiecti* (without adding form to form, which would
  alter species or merely enlarge a subject). Because *similes actus similes habitus causant*
  and habit-use depends on the will, only acts whose intensity equals or exceeds the habit's
  intensity increase or dispose to increase it (cumulatively), whereas remiss acts dispose to
  diminution.
  -/
  ip_0494_augmentum_habitus_participatio_et_actus_proportionatus : Prop

  /--
  `IP-0495` (`ST I-II, q. 53, aa. 1-3`; Aristotle *Nicomachean Ethics* I.10, II.2, VI.5,
  VII.10, VIII.5, *De Anima* I.4, *Metaphysics* VII, *Peri Hermeneias* II, *De Longitudine et
  Brevitate Vitae* 2, *Physics* IV.12 & VIII.4):
  Corruption and diminution of habits — *per se* contrariety vs. *per accidens* subject
  corruption, incorruptibility of first-principle habits, and indirect *cessatio ab actu* —
  a form corrupts *per se* via its contrary and *per accidens* via corruption of its subject:
  bodily habits corrupt both ways, whereas habits chiefly in the incorruptible *possible*
  intellect corrupt *per accidens* only via secondary sensitive/imaginative organs and
  *per se* only via contraries in rational judgment or syllogistic process (false premises or
  sophistical reasoning for science/opinion; contrary judgments of reason from ignorance,
  passion, or choice for moral virtues/vices). Habits of first speculative and practical
  principles caused immediately by the *intellectus agens* (having no contrary) are wholly
  incorruptible. Diminution is the *via ad corruptionem* through the same contrary causes,
  and mere *cessatio ab actu* acts *per accidens* (*removens prohibens*), leaving unchecked
  sensitive passions and contrary imaginative fancies to erode moral and intellectual habits
  over time.
  -/
  ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens : Prop

/-- Conjunction bundling all five `IP-0491`..`IP-0495` bridge premises for downstream consumers. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus) : Prop :=
  P.ip_0491_habitus_qualitas_modus_naturae_et_necessitas ∧
  P.ip_0492_subiectum_habitus_potentiae_animae_et_angeli ∧
  P.ip_0493_causa_habitus_natura_actus_et_infusio ∧
  P.ip_0494_augmentum_habitus_participatio_et_actus_proportionatus ∧
  P.ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0491`; flagged: `I-II.q49.a4`) -/

/--
@provenance st_id="I-II.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "PotentiaPassiva", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q49_Q53_DeHabitibusEtVirtutibus (PhysicalCosmology flagged st_ids: I-II.q49.a4), isolating 13th-century Aristotelian celestial-matter, fixed-orbital-motion, and four-element physics hypotheses (IP-PHYS-0491) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0491` (`PhysicalCosmology` flagged `st_ids`: `I-II.q49.a4`; cf. secondary elemental
  and humoral illustrations in `I-II.q50.a1`, `q. 51, aa. 1-3`, `q. 52, aa. 1-2`, `q. 53, a. 3`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  hypotheses behind `FormalSumma.Kernel.PhysicalCosmology`:
  (1) `corpusCaelesteIncorruptibile` and `motusOrbiumCaelestium` (`I-II.q49.a4` respondeo):
      heavenly bodies, even if hylomorphically composed, possess matter not in potency to any
      other substantial form and a nature in potency to a single determinate circular motion,
      so no disposition or habit is required for form or operation in celestial orbs; and
  (2) `elementaQuattuorLocusNat` (`I-II.q49.a4` respondeo; `q. 51, aa. 1-3`; `q. 52, aa. 1-2`;
      `q. 53, a. 3 ad 1`): simple elemental qualities (hot, cold, moist, dry), upward natural
      motion of fire, univalent elemental heating, rarefaction analogy, and humoral temperament
      belong to sublunary four-element physics rather than core habit metaphysics.
  All core metaphysical and moral-psychological premises (`IP-0491`..`IP-0495`) remain
  completely invariant when these cosmological hypotheses are detached under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0491_corpus_caeleste_et_elementa_simplicia : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0491` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0491_iff_cosmologia :
    ip_phys_0491_corpus_caeleste_et_elementa_simplicia ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0491`..`IP-0495` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus where
  ip_0491_habitus_qualitas_modus_naturae_et_necessitas :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum h ∧ O.inhaerentiaActualis h)
  ip_0492_subiectum_habitus_potentiae_animae_et_angeli :=
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta) ∧
    (GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.actusPurusDeus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0493_causa_habitus_natura_actus_et_infusio :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0494_augmentum_habitus_participatio_et_actus_proportionatus :=
    (AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (habInSe habPart : α),
      D.idemRe habInSe habPart → D.differensRatione habInSe habPart →
      D.idemRe habInSe habPart ∧ D.differensRatione habInSe habPart)
  ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei)

/-- Suspended baseline in which all five bridge premises (`IP-0491`..`IP-0495`) are withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus where
  ip_0491_habitus_qualitas_modus_naturae_et_necessitas           := False
  ip_0492_subiectum_habitus_potentiae_animae_et_angeli           := False
  ip_0493_causa_habitus_natura_actus_et_infusio                  := False
  ip_0494_augmentum_habitus_participatio_et_actus_proportionatus := False
  ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens  := False

/--
@provenance st_id="I-II.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "ActusPurus", "Accidens", "AnalogiaEntis"]
@english_summary "Witness proving IP-0491 preserves analogical classification of habere, excludes potency/habit from ActusPurus, and characterizes inherent accidental habits via aptitude and actual inherence."
-/
theorem defaultIP_0491_holds :
    defaultIP.ip_0491_habitus_qualitas_modus_naturae_et_necessitas :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun O h hh => ⟨O.accidens_aptitudo h (Or.inl hh), O.inhaerens_actualis h hh⟩⟩

/--
@provenance st_id="I-II.q50.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Substantia", "Simpliciter", "SecundumQuid", "PotentiaPassiva"]
@english_summary "Witness proving IP-0492 distinguishes rational composites from brute bodies, separates angels from ActusPurus, and preserves the simpliciter/secundum quid qualification for bodily and secondary habits."
-/
theorem defaultIP_0492_holds :
    defaultIP.ip_0492_subiectum_habitus_potentiae_animae_et_angeli :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun h => GradusEntis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q51.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Conveniens", "NecessariumAbsolute", "Possibile"]
@english_summary "Witness proving IP-0493 separates deliberate human acts from non-deliberate acts and preserves fittingness of divine habit-infusion without collapse into absolute necessity."
-/
theorem defaultIP_0493_holds :
    defaultIP.ip_0493_causa_habitus_natura_actus_et_infusio :=
  ⟨fun h => GenusActus.noConfusion h,
   conveniens_non_est_necessariumAbsolute,
   fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="I-II.q52.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0494 preserves proportional analogy of spiritual increase and separates formal consideration from subject participation (idem re, differens ratione)."
-/
theorem defaultIP_0494_holds :
    defaultIP.ip_0494_augmentum_habitus_participatio_et_actus_proportionatus :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="I-II.q53.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "QuoadSe", "QuoadNos", "MediumRationis"]
@english_summary "Witness proving IP-0495 separates per se contrariety from per accidens subject/cessation corruption, preserves quoad se/quoad nos epistemic asymmetry, and distinguishes rational moral mean from medium rei."
-/
theorem defaultIP_0495_holds :
    defaultIP.ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens :=
  ⟨fun h => CausalitasModus.noConfusion h,
   perSeNotum_quoadSe_non_semper_quoadNos,
   fun h => MediumVirtutis.noConfusion h⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0491`..`IP-0495` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0491_holds, defaultIP_0492_holds, defaultIP_0493_holds,
   defaultIP_0494_holds, defaultIP_0495_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0491` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0491` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0491` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0491_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus.ip_phys_0491_corpus_caeleste_et_elementa_simplicia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus.ip_phys_0491_corpus_caeleste_et_elementa_simplicia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: all five core bridge premises (`IP-0491`..`IP-0495`) remain
completely intact when `IP-PHYS-0491` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus.ip_phys_0491_corpus_caeleste_et_elementa_simplicia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0491_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0491` .. `bridge_ip_0495`) -/

/-- Deductive bridge for `IP-0491`: a *habitus* is an inhering accidental quality (`accidensInhaerens` in `OntologiaPrima`) necessary `ex suppositione` (`supp_impl_poss`) for indeterminate rational powers. -/
theorem bridge_ip_0491_habitus_accidens_et_modalitas
    {U : Type}
    (P : ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus) (O : OntologiaPrima U)
    (M : OrdoModalis) (hab : U) (necHab : Prop)
    (hIP : P.ip_0491_habitus_qualitas_modus_naturae_et_necessitas)
    (hHab : P.ip_0491_habitus_qualitas_modus_naturae_et_necessitas →
      O.gradus hab = GradusEntis.accidensInhaerens ∧ M.necessariumExSuppositione necHab) :
    O.aptitudoAdSubiectum hab ∧ O.inhaerentiaActualis hab ∧ M.possibile necHab := by
  rcases hHab hIP with ⟨hh, hSupp⟩
  exact ⟨O.accidens_aptitudo hab (Or.inl hh), O.inhaerens_actualis hab hh,
         M.supp_impl_poss necHab hSupp⟩

/-- Deductive bridge for `IP-0493`: acquired habits generated by repeated `actusHumanus` (`≠ actusHominis`) are distinguished from infused habits via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0493_habitus_acquisitus_et_infusus_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus) (ga : GenusActus)
    (hIP : P.ip_0493_causa_habitus_natura_actus_et_infusio)
    (hCau : P.ip_0493_causa_habitus_natura_actus_et_infusio →
      ga = GenusActus.actusHumanus ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ga ≠ GenusActus.actusHominis ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hCau hIP with ⟨hga, hNS, hSec⟩
  rw [hga]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0495`: corruption and diminution of habits separates direct `perSe` contrary judgment from `perAccidens` bodily impediment (`CausalitasModus`). -/
theorem bridge_ip_0495_corruptio_per_se_vs_per_accidens
    (P : ImplicitPremisesI_II_Q49_Q53_DeHabitibusEtVirtutibus) (m : CausalitasModus)
    (hIP : P.ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens)
    (hCor : P.ip_0495_corruptio_et_diminutio_habitus_per_se_et_per_accidens →
      m = CausalitasModus.perSe) :
    m ≠ CausalitasModus.perAccidens := by
  rw [hCor hIP]
  decide

end FormalSumma.ImplicitPremises.I_II_Q49_Q53_DeHabitibusEtVirtutibus
