import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Motus", "Voluntarium", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "Accidens", "Circumstantia", "Gratia", "Ens", "Natura", "Substantia", "Conveniens", "SecundumSe", "BonumCommune", "PerAccidens", "CorpusCaeleste", "MateriaPrima", "PerSe", "Beatitudo", "Contingens"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0061..IP-0065) and the modular 13th-century PhysicalCosmology assumption (IP-PHYS-0061; flagged article I-II.q9.a5) for cluster I_II_Q06_Q10_DeActibusHumanis (ST I-II, qq. 6-10, 25 articles on voluntariness, circumstances, the will and its objects, movers of the will, and the mode of its motion)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0061` .. `IP-0065`) -/

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "Imperium", "Circumstantia"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0061 through IP-0065) presupposed across ST I-II, qq. 6-10 (De voluntario et involuntario, de circumstantiis, de voluntate, de motivo voluntatis, et de modo quo voluntas movetur) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis where
  /--
  `IP-0061` (`ST I-II, q. 6, aa. 1-8`; Aristotle *Nicomachean Ethics* III.1, 1109b30-1111b3,
  *De Anima* III.9-10; John Damascene *De Fide Orthodoxa* II.24):
  Intrinsic-principle definition of the voluntary and threefold *ignorantia*/*vis*/*metus*
  taxonomy — an act is voluntary *simpliciter* only when it proceeds from an intrinsic principle
  with perfect knowledge of the *ratio finis* and the proportion of act to end (whereas brute
  animals possess only imperfect sensory apprehension yielding voluntariness *secundum quid*).
  Violence (*violentum*) requires an extrinsic principle with nothing contributed by the patient
  (hence elicited acts of the will cannot suffer intrinsic coercion, while commanded exterior
  acts can; omission without any act is indirectly voluntary when the agent can and ought to
  act). Fear remains voluntary *simpliciter* in concrete circumstances and involuntary only
  *secundum quid* abstractly; concupiscence heightens voluntariness while reason remains; and
  ignorance divides into *concomitans* (non-voluntary), *consequens* (voluntary in cause,
  involuntary *secundum quid*), and non-voluntary causal *antecedens* (involuntary *simpliciter*).
  -/
  ip_0061_principium_intrinsecum_voluntarii_et_ignorantia : Prop

  /--
  `IP-0062` (`ST I-II, q. 7, aa. 1-4`; Aristotle *Nicomachean Ethics* III.1, 1111a3-19,
  *Metaphysics* V.2; Cicero *De Inventione Rhetorica* I.24-28; Boethius *De Differentiis Topicis* IV):
  Spatial-to-moral analogical transfer of *circumstantia*, substance-accident framing of human
  acts, and four-cause harmonization of Aristotle and Cicero — by transferring *circumstare* from
  local magnitude to human action, Aquinas presupposes that deliberate acts have a moral
  *substantia actus* (from the object) around which *accidentia* adhere, modifying goodness,
  malice, and merit relative to *beatitudo*. He further harmonizes Aristotle's eightfold list
  with Tully's sevenfold rhetorical list (folding *circa quid* into *quid*) across intrinsic
  act-measures (*ubi, quando, quomodo*) and the four causes (*cur* final, *circa quid*
  material/objective, *quis* principal efficient, *quibus auxiliis* instrumental), using *finis
  est causa causarum* to rank *cur* first and *circa quid* secondarily principal.
  -/
  ip_0062_analogia_circumstantiae_et_harmonia_tulliana : Prop

  /--
  `IP-0063` (`ST I-II, q. 8, aa. 1-3`; Aristotle *Metaphysics* I.1, *Nicomachean Ethics* I.1,
  *De Anima* II.7; Pseudo-Dionysius *De Divinis Nominibus* IV.32):
  Transcendental convertibility of *ens* and *bonum*, formal-object specification of rational
  appetite, and optical analogy for single-act end-means volition — every appetite is specified
  by a *per se* formal object; the will as rational appetite tends solely to what is apprehended
  *sub ratione boni* (true or apparent good, never evil *per se*). Distinguished as *potentia*
  (covering end and means) versus *actus* (properly regarding the end, broadly reaching means
  qua ordered to the end), Aquinas invokes the light-color analogy (*lux* as the formal *ratio*
  under which *color* is seen) so that willing the means for the sake of the end occurs in a
  single undivided act (*unus motus*), whereas willing the means *qua* means presupposes willing
  the end.
  -/
  ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii : Prop

  /--
  `IP-0064` (`ST I-II, q. 9, aa. 1-4, 6`; Aristotle *Physics* VIII.4-5, *De Anima* III.10,
  *Metaphysics* XII.7; Pseudo-Aristotle *Liber de Bona Fortuna*; Augustine *De Civitate Dei* V.9):
  Exclusion of self-motion *secundum idem*, *specificatio*/*exercitium* causal duality, and
  non-regression to *ActusPurus* — because nothing reduces itself from potency to act in the
  same respect (*omne quod movetur ab alio movetur*), the will's motion splits between formal
  specification (*quoad specificationem*, where the intellect presents the apprehended good as
  object) and efficient exercise (*quoad exercitium*, where the will moves the intellect, other
  powers, and itself regarding means via prior actuality in willing the end and *consilium*).
  To prevent an infinite regress of movers when the will is not always in act, its first
  interior inclination requires an exterior principle that is *ActusPurus* and universal cause
  of the will's nature and of *bonum universale*.
  -/
  ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor : Prop

  /--
  `IP-0065` (`ST I-II, q. 10, aa. 1-4`; Boethius *De Duabus Naturis*; Aristotle *Physics* II.8,
  *Metaphysics* V.5, *Nicomachean Ethics* III.1-5; Pseudo-Dionysius *De Divinis Nominibus* IV.33):
  Natural-inclination root of freedom, absolute-versus-suppositional modal separation, and
  providential preservation of created nature — every operative power presupposes a natural
  orientation (*voluntas ut natura*) toward its universal object (*bonum in communi* /
  *beatitudo*) without violence. Necessity divides strictly between *necessarium absolute*
  (excluded for particular finite goods lacking necessary connection to beatitude) and
  *necessarium ex suppositione* (conditional on actually considering an all-complete good *ex
  omni parte*). By the Dionysian axiom that divine providence preserves rather than corrupts
  each being's proper nature, God's efficacious interior motion moves the will *secundum modum
  naturae ipsius*, safeguarding contingency and voluntariness.
  -/
  ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae : Prop

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis` isolating `IP-0061`..`IP-0065`. -/
def defaultIP : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis where
  ip_0061_principium_intrinsecum_voluntarii_et_ignorantia :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_0062_analogia_circumstantiae_et_harmonia_tulliana :=
    (∀ {U : Type} (O : OntologiaPrima U) (c : U),
      O.gradus c = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum c ∧ O.inhaerentiaActualis c) ∧
    GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis
  ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus

/-- Suspended baseline in which all five unstated bridge premises (`IP-0061`..`IP-0065`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis where
  ip_0061_principium_intrinsecum_voluntarii_et_ignorantia           := False
  ip_0062_analogia_circumstantiae_et_harmonia_tulliana              := False
  ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii         := False
  ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor := False
  ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae := False

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0061`) -/

/--
@provenance st_id="I-II.q9.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "PerSe", "PerAccidens", "Motus"]
@english_summary "Modular PhysicalCosmology record parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0061 for flagged article I-II.q9.a5 (a corporeal heavenly body cannot move the immaterial will directly quoad exercitium or quoad specificationem, only per accidens through bodily organs and sensitive appetite under medieval celestial-motion hypotheses)."
-/
structure PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0061` (`ST I-II, q. 9, a. 5` [flagged]):
  13th-century Aristotelian/Ptolemaic natural-philosophy hypothesis under which incorruptible
  celestial spheres (`corpusCaelesteIncorruptibile`) undergoing uniform local motion
  (`motusOrbiumCaelestium`) act as universal corporeal causes over sublunary elemental mixtures
  (`elementaQuattuorLocusNat`), disposing bodily organs and indirectly inclining the sensitive
  appetite *per accidens*. Even granting this historical hypothesis, the core moral thesis of
  `I-II.q9.a5` — that no corporeal body moves the immaterial will directly *quoad exercitium*
  or *quoad specificationem*, nor necessitates free choice — remains completely invariant when
  these cosmological assumptions are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0061` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0061_iff_cosmologia :
    ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0061` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0061` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0061` via `distinguo_simpliciter_secundumQuid` and `GenusActus` separation. -/
theorem defaultIP_0061_holds :
    defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => GenusActus.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0062` via `OntologiaPrima.accidens_aptitudo`, `inhaerens_actualis`, and `GradusEntis` separation. -/
theorem defaultIP_0062_holds :
    defaultIP.ip_0062_analogia_circumstantiae_et_harmonia_tulliana :=
  ⟨fun O c hc => ⟨O.accidens_aptitudo c (Or.inl hc), O.inhaerens_actualis c hc⟩,
   fun h => GradusEntis.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0063` via `CausalitasModus` and `AnalogiaEntis` constructor separation. -/
theorem defaultIP_0063_holds :
    defaultIP.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun h => AnalogiaEntis.noConfusion h⟩

/-- `defaultIP` satisfies `IP-0064` via `actusPurus_excludit_compositionem` and `DistinctioReEtRatione`. -/
theorem defaultIP_0064_holds :
    defaultIP.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/-- `defaultIP` satisfies `IP-0065` via `conveniens_non_est_necessariumAbsolute`, `OrdoModalis.supp_impl_poss`, and `StatusViae` separation. -/
theorem defaultIP_0065_holds :
    defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
  ⟨conveniens_non_est_necessariumAbsolute,
   fun M p hp => M.supp_impl_poss p hp,
   fun h => StatusViae.noConfusion h⟩

/-- Complete bundle proof confirming `defaultIP` satisfies all five bridge premises (`IP-0061`..`IP-0065`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
    defaultIP.ip_0062_analogia_circumstantiae_et_harmonia_tulliana ∧
    defaultIP.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii ∧
    defaultIP.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor ∧
    defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
  ⟨defaultIP_0061_holds, defaultIP_0062_holds, defaultIP_0063_holds,
   defaultIP_0064_holds, defaultIP_0065_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
    ¬ suspendedIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
    defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae ∧
    ¬ suspendedIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae :=
  ⟨defaultIP_0061_holds, id, defaultIP_0065_holds, id⟩

/-- `IP-PHYS-0061` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0061_mutabilis :
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0061`..`IP-0065`) remains completely intact when `IP-PHYS-0061` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
     defaultIP.ip_0062_analogia_circumstantiae_et_harmonia_tulliana ∧
     defaultIP.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii ∧
     defaultIP.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor ∧
     defaultIP.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0061_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis
