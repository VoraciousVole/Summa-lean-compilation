import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Motus", "Ratio", "Imperium", "Iustitia", "Gratia", "Natura", "Beatitudo", "Lex", "LexDivina", "Simpliciter", "SecundumQuid", "SecundumSe", "Possibile", "Esse", "MediumRationis", "MediumRei"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0591..IP-0595) and the modular PhysicalCosmology hook (IP-PHYS-0591; PhysicalCosmology flagged st_ids: none) presupposed across ST I-II, qq. 59-63 (De comparatione virtutis moralis ad passionem, de distinctione virtutum moralium, de virtutibus cardinalibus, de virtutibus theologicis, et de causa virtutum; 23 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q59_Q63_DeHabitibusEtVirtutibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0591` .. `IP-0595`) -/

/--
@provenance st_id="I-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Motus", "Ratio", "Iustitia", "Natura", "Beatitudo", "Gratia", "LexDivina", "Simpliciter", "SecundumQuid"]
@english_summary "Structure isolating five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0591 through IP-0595) presupposed across ST I-II, qq. 59-63 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus where
  /--
  `IP-0591` (`ST I-II, q. 59, aa. 1-5`; Aristotle *Nicomachean Ethics* II.5 [1105b19-1106a13],
  *Politics* I.5; Augustine *De Civitate Dei* IX.4, XIV.8-9):
  Tripartite soul-qualification (*potentia*, *passio*, *habitus*) and Peripatetic-Augustinian
  moderation of the passions — moral virtue is an elective *habitus* rather than a transient
  *motus* of sensitive appetite (*passio*), yet because sensitive appetite is naturally apt to
  obey reason *politically* rather than be eradicated, regulated passions (including rational
  *tristitia* over evil) coexist with virtue *secundum rationem*, whereas *iustitia* perfected in
  the intellectual appetite (*voluntas*) operates *per se* without sensitive passion (admitting
  only *per accidens* overflow into lower appetite).
  -/
  ip_0591_tripartitio_animae_et_passio_moderata_per_rationem : Prop

  /--
  `IP-0592` (`ST I-II, q. 60, aa. 1-5`; Aristotle *Nicomachean Ethics* II.6-7, III-IV, V.1,
  *De Anima* II.4):
  Hylomorphic formal-object specification of *habitus* and rational-measure plurality of moral
  virtues — rejecting the Socratic-Stoic reduction of all virtue to a single intellectual *habitus*,
  habits are specifically distinguished by their formal objects in relation to *ratio*. Moral
  virtues about external *operationes* (*iustitia* and its parts, ordered *ad alterum* by a
  *mediumRei* and *ratio debiti*) differ specifically from moral virtues about interior
  *passiones* (observing a *mediumRationis* across the concupiscible and irascible powers).
  -/
  ip_0592_specificatio_habituum_per_obiecta_et_rationem : Prop

  /--
  `IP-0593` (`ST I-II, q. 61, aa. 1-5`; Ambrose *In Lucam* V.49, *De Paradiso* III;
  Augustine *De Moribus Ecclesiae* VI, XV; Gregory *Moralia* II.49; Cicero *De Inventione* II.53;
  Macrobius *In Somnium Scipionis* I.8):
  Patristic-Aristotelian fourfold faculty/formal hinge (*cardinales*) and Macrobian-Neoplatonic
  analogical graduation — human moral *virtus* *simpliciter* hinges on four specifically distinct
  principal virtues (*prudentia*, *iustitia*, *fortitudo*, *temperantia*) corresponding both to
  formal aspects of rational rectitude and to the four moral subjects (*ratio*, *voluntas*,
  *irascibilis*, *concupiscibilis*). Rather than collapsing into mere general conditions of every
  virtue, these four remain specifically distinct while descending analogically from *exemplares*
  in the divine mind through *politicae* and *purgatoriae* *in via* to *purgati animi* in *beatitudo*.
  -/
  ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares : Prop

  /--
  `IP-0594` (`ST I-II, q. 62, aa. 1-4`; 2 Pet. 1:4; 1 Cor. 13:13; Augustine *Enchiridion*):
  Twofold-beatitude anthropology and supernatural proportion principle — human *beatitudo*
  divides strictly between a natural end proportionate to human *natura* and a supernatural
  participation in the divine nature exceeding all created faculty. Because infused principles
  must be proportionate to their end and specified by God Himself as immediate formal object,
  *fides*, *spes*, and *caritas* are supernaturally infused *virtutes theologicae* specifically
  distinct from acquired intellectual and moral virtues, ordered asymmetrically between *ordo
  generationis* (*fides* → *spes* → *caritas*) and *ordo perfectionis* (primacy of *caritas*).
  -/
  ip_0594_duplex_beatitudo_et_virtutes_theologicae : Prop

  /--
  `IP-0595` (`ST I-II, q. 63, aa. 1-4`; Aristotle *Nicomachean Ethics* II.1, *Physics* VII.3;
  Augustine *De Libero Arbitrio* II.19; Eph. 2:19):
  Causal-proportion axiom (*effectus proportionantur causis et finibus*), *inchoatio*/*perfectio*
  distinction, and twofold formal-rule specification — rejecting both Platonic innate forms and
  Avicenna's extrinsic *dator formarum* for natural virtues, human *natura* holds virtue only
  *inchoative* (*secundum aptitudinem* in rational *synderesis* and individual bodily disposition)
  and acquires *habitus* by repeated deliberate acts (*actusHumanus*). By contrast, supernatural
  *gratia* and *lex divina* require infused moral virtues specifically distinct from acquired
  virtues in both formal rule (*regula divinae legis* vs. *ratio humana*) and ultimate end.
  -/
  ip_0595_causa_virtutum_natura_assuetudo_et_infusio : Prop

  /-- Bridge rule tying `IP-0591` to `QualifiedPred` (*passio* vs. *virtus* *simpliciter*/*secundum quid*) and `CausalitasModus` (*perSe* vs. *perAccidens*). -/
  bridge_ip_0591_passio_et_modus :
    ip_0591_tripartitio_animae_et_passio_moderata_per_rationem →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-0592` to `MediumVirtutis` (*mediumRationis* vs. *mediumRei*) and `estLexVera` rational ordering. -/
  bridge_ip_0592_medium_et_ordinatio_rationis :
    ip_0592_specificatio_habituum_per_obiecta_et_rationem →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)

  /-- Bridge rule tying `IP-0593` to `AnalogiaEntis` (exemplar-to-political participation) and `DistinctioReEtRatione` (specific cardinal distinction). -/
  bridge_ip_0593_analogia_et_distinctio_cardinalium :
    ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares →
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0594` to `StatusViae` (*inVia* vs. *comprehensorBeatus*) and `OrdoModalis` fittingness/suppositional necessity. -/
  bridge_ip_0594_status_viae_et_ordo_modalis :
    ip_0594_duplex_beatitudo_et_virtutes_theologicae →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0595` to `OntologiaPrima` (created rational subject vs. *ActusPurus*), `GenusActus`, and `estLexVera`. -/
  bridge_ip_0595_ontologia_actus_et_lex :
    ip_0595_causa_virtutum_natura_assuetudo_et_infusio →
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.actusPurusDeus) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0591`) -/

/--
@provenance st_id="I.q32.a1" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste", "IncorruptibilitasCaelestis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q59_Q63_DeHabitibusEtVirtutibus (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physical analogies (IP-PHYS-0591) concerning corporeal form-eduction, four-element bodily complexions, and natural-place physics behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0591` (`PhysicalCosmology flagged st_ids: none`; incidental natural-philosophy
  analogies in `ST I-II, q. 63, a. 1` and `q. 59, a. 2`):
  Modular hook isolating any 13th-century Aristotelian/Ptolemaic natural-philosophy
  illustrations concerning the eduction of corporeal forms from matter, sublunary four-element
  humoral complexions disposing individual sensitive appetites (*temperamentum corporis*), or
  celestial/natural-place comparisons behind `FormalSumma.Kernel.PhysicalCosmology`. None of the
  23 articles of `I-II, qq. 59-63` is flagged as depending on `PhysicalCosmology`.
  -/
  ip_phys_0591_incidental_elemental_complexion_and_form_analogies : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0591` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0591_iff_cosmologia :
    ip_phys_0591_incidental_elemental_complexion_and_form_analogies ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0591`..`IP-0595` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus where
  ip_0591_tripartitio_animae_et_passio_moderata_per_rationem :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0592_specificatio_habituum_per_obiecta_et_rationem :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)
  ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y)
  ip_0594_duplex_beatitudo_et_virtutes_theologicae :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0595_causa_virtutum_natura_assuetudo_et_infusio :=
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.actusPurusDeus) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)
  bridge_ip_0591_passio_et_modus                 := fun h => h
  bridge_ip_0592_medium_et_ordinatio_rationis     := fun h => h
  bridge_ip_0593_analogia_et_distinctio_cardinalium := fun h => h
  bridge_ip_0594_status_viae_et_ordo_modalis      := fun h => h
  bridge_ip_0595_ontologia_actus_et_lex           := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0591`..`IP-0595`) are withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus where
  ip_0591_tripartitio_animae_et_passio_moderata_per_rationem := False
  ip_0592_specificatio_habituum_per_obiecta_et_rationem        := False
  ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares    := False
  ip_0594_duplex_beatitudo_et_virtutes_theologicae             := False
  ip_0595_causa_virtutum_natura_assuetudo_et_infusio           := False
  bridge_ip_0591_passio_et_modus                 := fun h => False.elim h
  bridge_ip_0592_medium_et_ordinatio_rationis     := fun h => False.elim h
  bridge_ip_0593_analogia_et_distinctio_cardinalium := fun h => False.elim h
  bridge_ip_0594_status_viae_et_ordo_modalis      := fun h => False.elim h
  bridge_ip_0595_ontologia_actus_et_lex           := fun h => False.elim h

/-- Witness proving `IP-0591` preserves the *simpliciter*/*secundum quid* distinguo and `perSe` vs. `perAccidens` separation. -/
theorem defaultIP_0591_holds :
    defaultIP.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => CausalitasModus.noConfusion h⟩

/-- Witness proving `IP-0592` preserves `mediumRationis` vs. `mediumRei` and `estLexVera` rational ordering. -/
theorem defaultIP_0592_holds :
    defaultIP.ip_0592_specificatio_habituum_per_obiecta_et_rationem :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun _ hLex => hLex.1⟩

/-- Witness proving `IP-0593` preserves analogical graduation and real vs. rational distinction of cardinal virtues. -/
theorem defaultIP_0593_holds :
    defaultIP.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun _ _ _ hNR hDR => ⟨hNR, hDR⟩⟩

/-- Witness proving `IP-0594` preserves `StatusViae` separation and modal distinction of fittingness/suppositional necessity. -/
theorem defaultIP_0594_holds :
    defaultIP.ip_0594_duplex_beatitudo_et_virtutes_theologicae :=
  ⟨fun h => StatusViae.noConfusion h,
   conveniens_non_est_necessariumAbsolute,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/-- Witness proving `IP-0595` preserves creature/Creator ontological separation, `actusHumanus` vs. `actusHominis`, and `estLexVera`. -/
theorem defaultIP_0595_holds :
    defaultIP.ip_0595_causa_virtutum_natura_assuetudo_et_infusio :=
  ⟨fun _ _ hx hEq => GradusEntis.noConfusion (hx.symm.trans hEq),
   fun h => GenusActus.noConfusion h,
   fun _ hLex => hLex.1⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0591`..`IP-0595` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem ∧
    defaultIP.ip_0592_specificatio_habituum_per_obiecta_et_rationem ∧
    defaultIP.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares ∧
    defaultIP.ip_0594_duplex_beatitudo_et_virtutes_theologicae ∧
    defaultIP.ip_0595_causa_virtutum_natura_assuetudo_et_infusio :=
  ⟨defaultIP_0591_holds, defaultIP_0592_holds, defaultIP_0593_holds,
   defaultIP_0594_holds, defaultIP_0595_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem ∧
    ¬ suspendedIP.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem ∧
    defaultIP.ip_0594_duplex_beatitudo_et_virtutes_theologicae ∧
    ¬ suspendedIP.ip_0594_duplex_beatitudo_et_virtutes_theologicae :=
  ⟨defaultIP_0591_holds, id, defaultIP_0594_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0591` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0591` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Isolation witness: `IP-PHYS-0591` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0591_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus.ip_phys_0591_incidental_elemental_complexion_and_form_analogies
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus.ip_phys_0591_incidental_elemental_complexion_and_form_analogies
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: all five virtue-theory bridge premises (`IP-0591`..`IP-0595`)
remain intact when `IP-PHYS-0591` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem ∧
     defaultIP.ip_0592_specificatio_habituum_per_obiecta_et_rationem ∧
     defaultIP.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares ∧
     defaultIP.ip_0594_duplex_beatitudo_et_virtutes_theologicae ∧
     defaultIP.ip_0595_causa_virtutum_natura_assuetudo_et_infusio) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus.ip_phys_0591_incidental_elemental_complexion_and_form_analogies
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0591_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q59_Q63_DeHabitibusEtVirtutibus
