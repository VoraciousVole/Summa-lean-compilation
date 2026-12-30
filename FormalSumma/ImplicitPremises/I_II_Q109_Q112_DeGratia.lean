import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Simpliciter", "Motus", "CorpusCaeleste", "Ratio", "BonumCommune", "Gratia", "Virtus", "Persona", "Habitus", "PeccatumMortale", "Conveniens", "Participatio", "Essentia", "GratiaOperans", "GratiaCooperans", "Intentio"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1091..IP-1095) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-1091; PhysicalCosmology flagged st_ids: I-II.q109.a1) for cluster I_II_Q109_Q112_DeGratia (ST I-II, qq. 109-112, 24 articles on the necessity, essence, divisions, and cause of grace)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1091` .. `IP-1095`) -/

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "Habitus", "Participatio", "Virtus", "Essentia", "GratiaOperans", "GratiaCooperans", "Conveniens", "PeccatumMortale", "Simpliciter", "BonumCommune"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-1091 through IP-1095) presupposed across ST I-II, qq. 109-112 (De Gratia) so that downstream Adjudicated theorems take them as explicit structure hypotheses."
-/
structure ImplicitPremisesI_II_Q109_Q112_DeGratia where
  /--
  `IP-1091` (`ST I-II, q. 109, aa. 1, 6, 9, 10`; Aristotle *De Anima* III.4, *Physics* VIII,
  *Nic. Eth.* VII.7; Augustine *De Trin.* XIV.7, *Retract.* I.4, *De Dono Persev.*):
  First-mover premotion and non-regress principle (*auxilium movens*) — every use or act of a
  created intellect or will constitutes a *motus* in the broad Aristotelian sense, depending on
  God both for its intrinsic formal principle (*primum actum*) and for actual premotion (*primum
  movens* acting *secundum suae providentiae rationem*, not natural necessity). Thus even in
  intact nature or after habitual grace is infused, a creature in `StatusViae.inVia` requires
  further divine *auxilium* for natural cognition, good operation, and final perseverance,
  whereas preparing for habitual grace requires only moving *auxilium* (never a prior habitual
  gift), preventing infinite regress (`I-II.q109.a6`).
  -/
  ip_1091_first_mover_premotion_and_non_regress : Prop

  /--
  `IP-1092` (`ST I-II, q. 109, aa. 2-5, 7-8`; 2 Cor. 3:5; Augustine *De Nat. et Grat.*,
  *Contra duas Epist. Pelag.*):
  Proportionality of created form, states of human nature, and threefold wound of sin — every
  form bestowed on creatures has efficacy solely for acts proportionate to its species; hence
  supernatural beatitude, charity, and merit of eternal life exceed human nature in both intact
  and corrupted states. Mortal and original sin introduce a threefold detriment (*macula animae*,
  *corruptio boni naturae*, and *reatus poenae aeternae*), separating what fallen nature retains
  `SecundumQuid` (particular proportionate goods, ceasing an individual act, avoiding single
  mortal sins for a time) from what it loses `Simpliciter` (the whole connatural good, natural
  love of God above all, fulfilling the Law's substance, rising from sin, or enduringly avoiding
  all mortal sin and collectively avoiding all venial sin in *via*).
  -/
  ip_1092_nature_proportion_and_threefold_sin_wound : Prop

  /--
  `IP-1093` (`ST I-II, q. 110, aa. 1-4`; Aristotle *Physics* VII, *Categories* 8; Wis. 11:25;
  Eph. 1:5, 5:8; 2 Pet. 1:4):
  Effective divine love, entitative-habit ontology, and participation in divine nature — unlike
  human love, which presupposes goodness in its object, God's eternal love *causes* goodness in
  the creature; thus special divine love infuses an inherent accident belonging to the first
  species of quality (*habitus entitativus*) rather than a substance, an extrinsic favor alone,
  or a transient motion. Following Aristotle's axiom that virtue is a disposition of what is
  perfect with reference to its nature (*Physics* VII) and 2 Pet. 1:4 (*partakers of the Divine
  Nature*), sanctifying grace is really distinct from and prior to the operative infused virtues
  flowing from it, so its proper subject is the *essentia animae* rather than any operative power.
  -/
  ip_1093_effective_love_entitative_habit_participation : Prop

  /--
  `IP-1094` (`ST I-II, q. 111, aa. 1-5`; Rom. 13:1; 1 Cor. 12:8-10):
  Teleological division, conceptual distinction of operating/prevenient grace, and nobility of
  the end — because divine works are ordered according to their ends, grace divides fittingly
  (`Conveniens`) into *gratia gratum faciens* (ordering the person immediately to the ultimate
  end) and *gratia gratis data* (ordered to `BonumCommune` for instructing and confirming others
  via the three Pauline requisites: fullness of knowledge, confirmation of doctrine, and fitting
  utterance), rendering sanctifying grace `Simpliciter` nobler. Operating vs. cooperating grace
  and prevenient vs. subsequent grace distinguish conceptual *rationes* (*idem re, differens
  ratione*) of one grace by whether the moved mind also moves and by causal ordering across five
  effects (*sanari*, *velle bonum*, *efficaciter operari*, *perseverare*, *pervenire ad gloriam*).
  -/
  ip_1094_teleological_division_and_conceptual_ratios : Prop

  /--
  `IP-1095` (`ST I-II, q. 112, aa. 1-5`; Augustine *De Dono Persev.* XIV; Jn. 6:45):
  Proportional efficient causality, suppositional infallibility, and epistemic inaccessibility —
  nothing acts beyond its species, so a principal cause must be proportionate to its effect;
  because grace is a participation in the divine nature, *ActusPurus* alone is its principal
  efficient cause (creatures acting at most instrumentally). Ordinary reception of habitual grace
  presupposes a free-will disposition (whereas operating motion presupposes none), imposing no
  absolute necessity on God *ex parte liberi arbitrii*, yet infallibly attaining grace by
  *necessitas ex suppositione* (not coercion) under God's efficacious intention. Sanctifying grace
  varies in participation according to divine dispensation and is inaccessible to natural
  demonstrative certainty in *via*, knowable certainly only by special revelation or imperfectly
  by conjectural signs.
  -/
  ip_1095_proportional_causality_suppositional_infallibility : Prop

  /-- Bridge rule tying `IP-1091` to `StatusViae` (`inVia` vs. `comprehensorBeatus`) and `OntologiaPrima` (pure actuality devoid of passive potency). -/
  bridge_ip_1091_motio_et_status_viae :
    ip_1091_first_mover_premotion_and_non_regress →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)

  /-- Bridge rule tying `IP-1092` to `QualifiedPred` (`Simpliciter` vs. `SecundumQuid` capability) and `GenusActus` (`actusHumanus` vs. `actusHominis`). -/
  bridge_ip_1092_simpliciter_et_actus_humanus :
    ip_1092_nature_proportion_and_threefold_sin_wound →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-1093` to `OntologiaPrima` (`GradusEntis.accidensInhaerens` with aptitude and actual inherence) and `DistinctioReEtRatione`. -/
  bridge_ip_1093_accidens_et_distinctio :
    ip_1093_effective_love_entitative_habit_participation →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum g ∧ O.inhaerentiaActualis g) ∧
    (GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis)

  /-- Bridge rule tying `IP-1094` to `OrdoModalis` (`conveniens` implies `possibile`) and `DistinctioReEtRatione` (existence of *idem re, differens ratione* distinctions over `Ratio`). -/
  bridge_ip_1094_conveniens_et_idem_re :
    ip_1094_teleological_division_and_conceptual_ratios →
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (D : DistinctioReEtRatione Ratio) (r₁ r₂ : Ratio),
      D.idemRe r₁ r₂ ∧ D.differensRatione r₁ r₂)

  /-- Bridge rule tying `IP-1095` to `CausalitasModus` (`perSe` vs. `perAccidens`) and `OrdoModalis` (suppositional infallibility distinct from absolute necessity). -/
  bridge_ip_1095_causa_principalis_et_necessitas :
    ip_1095_proportional_causality_suppositional_infallibility →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1091`) -/

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q109_Q112_DeGratia (PhysicalCosmology flagged st_ids: I-II.q109.a1), isolating the 13th-century Aristotelian/Ptolemaic celestial-body first-mover and fire/water alteration analogies (IP-PHYS-1091) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia
    [C : PhysicalCosmology] where
  /--
  `IP-PHYS-1091` (`PhysicalCosmology flagged st_ids: I-II.q109.a1`; `ST I-II, q. 109, a. 1, respondeo`):
  Modular natural-philosophy hook isolating two 13th-century Aristotelian/Ptolemaic hypotheses
  invoked analogically to illustrate created dependence on God as First Mover and First Act:
  (1) `motusOrbiumCaelestium`: the *corpus caeleste* treated as the *primum movens in ordine
      corporalium*, acting *secundum necessitatem naturae*, without whose motion even perfectly
      hot fire could not produce alteration (*quantumcumque ignis habeat perfectum calorem, non
      alteraret nisi per motionem caelestis corporis*); and
  (2) `elementaQuattuorLocusNat`: sublunary elemental alteration physics (*sicut aqua non potest
      calefacere nisi calefacta ab igne*) illustrating that a created form requires a superadded
      form to act beyond its proper endowment.
  All core grace theses grounded in `IP-1091`..`IP-1095` remain invariant when `IP-PHYS-1091`
  is falsified under `ModernDetachedCosmology`.
  -/
  ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1091` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1091_iff_cosmologia :
    ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua ↔
      (C.motusOrbiumCaelestium ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1091`..`IP-1095` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q109_Q112_DeGratia where
  ip_1091_first_mover_premotion_and_non_regress :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)
  ip_1092_nature_proportion_and_threefold_sin_wound :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_1093_effective_love_entitative_habit_participation :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum g ∧ O.inhaerentiaActualis g) ∧
    (GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis)
  ip_1094_teleological_division_and_conceptual_ratios :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (D : DistinctioReEtRatione Ratio) (r₁ r₂ : Ratio),
      D.idemRe r₁ r₂ ∧ D.differensRatione r₁ r₂)
  ip_1095_proportional_causality_suppositional_infallibility :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p)
  bridge_ip_1091_motio_et_status_viae             := id
  bridge_ip_1092_simpliciter_et_actus_humanus     := id
  bridge_ip_1093_accidens_et_distinctio           := id
  bridge_ip_1094_conveniens_et_idem_re            := id
  bridge_ip_1095_causa_principalis_et_necessitas  := id

/-- Suspended baseline in which all five bridge premises (`IP-1091`..`IP-1095`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q109_Q112_DeGratia where
  ip_1091_first_mover_premotion_and_non_regress              := False
  ip_1092_nature_proportion_and_threefold_sin_wound          := False
  ip_1093_effective_love_entitative_habit_participation      := False
  ip_1094_teleological_division_and_conceptual_ratios        := False
  ip_1095_proportional_causality_suppositional_infallibility := False
  bridge_ip_1091_motio_et_status_viae            := False.elim
  bridge_ip_1092_simpliciter_et_actus_humanus    := False.elim
  bridge_ip_1093_accidens_et_distinctio          := False.elim
  bridge_ip_1094_conveniens_et_idem_re           := False.elim
  bridge_ip_1095_causa_principalis_et_necessitas := False.elim

/-- Conjunction summarizing the complete `IP-1091`..`IP-1095` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q109_Q112_DeGratia) : Prop :=
  P.ip_1091_first_mover_premotion_and_non_regress ∧
  P.ip_1092_nature_proportion_and_threefold_sin_wound ∧
  P.ip_1093_effective_love_entitative_habit_participation ∧
  P.ip_1094_teleological_division_and_conceptual_ratios ∧
  P.ip_1095_proportional_causality_suppositional_infallibility

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Natura", "Gratia"]
@english_summary "Witness proving IP-1091 separates status viae from beatific comprehension and preserves pure-act simplicity of the First Mover."
-/
theorem defaultIP_1091_holds :
    defaultIP.ip_1091_first_mover_premotion_and_non_regress :=
  ⟨fun h => StatusViae.noConfusion h,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="I-II.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Natura", "Gratia"]
@english_summary "Witness proving IP-1092 preserves the simpliciter vs. secundum quid distinction and separates deliberate human acts from non-deliberate acts."
-/
theorem defaultIP_1092_holds :
    defaultIP.ip_1092_nature_proportion_and_threefold_sin_wound :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Essentia"]
@english_summary "Witness proving IP-1093 guarantees aptitude and actual inherence for accidental habitual grace while distinguishing inherent accident from rational substance."
-/
theorem defaultIP_1093_holds :
    defaultIP.ip_1093_effective_love_entitative_habit_participation :=
  ⟨fun O g hg => ⟨O.accidens_aptitudo g (Or.inl hg), O.inhaerens_actualis g hg⟩,
   fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="I-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "GratiaOperans", "GratiaCooperans", "Ratio"]
@english_summary "Witness proving IP-1094 links conveniens to possibility and witnesses conceptual distinction (differens ratione) over an identical reality (idem re)."
-/
theorem defaultIP_1094_holds :
    defaultIP.ip_1094_teleological_division_and_conceptual_ratios := by
  refine ⟨fun M p hc => M.conv_impl_poss p hc, ?_⟩
  refine ⟨{ idemRe := fun _ _ => True, differensRatione := fun a b => a ≠ b },
          ⟨"gratiaOperans"⟩, ⟨"gratiaCooperans"⟩, trivial, ?_⟩
  decide

/--
@provenance st_id="I-II.q112.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Conveniens"]
@english_summary "Witness proving IP-1095 separates per se from per accidens causality and distinguishes suppositional infallibility from absolute necessity."
-/
theorem defaultIP_1095_holds :
    defaultIP.ip_1095_proportional_causality_suppositional_infallibility :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun M p hSupp => M.supp_impl_poss p hSupp,
   ⟨{ necessariumAbsolute := fun _ => False
      necessariumExSuppositione := fun p => p
      conveniens := fun p => p
      possibile := fun p => p
      abs_impl_supp := fun _ h => False.elim h
      supp_impl_poss := fun _ h => h
      conv_impl_poss := fun _ h => h },
    (StatusViae.inVia = StatusViae.inVia), rfl, id⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1091`..`IP-1095` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_1091_holds, defaultIP_1092_holds, defaultIP_1093_holds,
   defaultIP_1094_holds, defaultIP_1095_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1091` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.mk
    AristotelianPtolemaicCosmology
    (@PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1091` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.mk
    ModernDetachedCosmology
    (@PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-1091` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1091_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core grace premises (`IP-1091`..`IP-1095`) remain completely
intact when `IP-PHYS-1091` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1091_cosmology_sensitive.2⟩

/-- Helper lemma for `Adjudicated`: the First Mover's pure-act simplicity (`actusPurus_excludit_compositionem`)
holds independently of any `PhysicalCosmology` instantiation. -/
theorem actusPurus_independent_of_physical_cosmology {U : Type}
    [C : PhysicalCosmology]
    (_Pphys : @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia C)
    (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  actusPurus_excludit_compositionem O g hg

end FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia
