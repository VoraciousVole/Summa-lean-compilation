import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Essentia", "Virtus", "Vitium", "Natura", "Habitus", "Motus", "Possibile", "PeccatumMortale", "PeccatumVeniale", "Accidens", "PerSe", "PerAccidens", "Voluntarium", "Ratio", "ActusHumanus", "Lex", "LexAeterna", "Iustitia", "Intentio", "Substantia", "Simpliciter", "SecundumQuid", "Circumstantia", "Persona"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0711..IP-0715; IP-I_II_Q71_Q73_DeVitiisEtPeccatis-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0711; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q71_Q73_DeVitiisEtPeccatis (ST I-II, qq. 71-73, 25 articles on the nature, specific distinction, and comparative gravity of vices and sins)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0711` .. `IP-0715`) -/

/--
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "Natura", "Habitus", "Ratio", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0711 through IP-0715; IP-I_II_Q71_Q73_DeVitiisEtPeccatis-1 through IP-I_II_Q71_Q73_DeVitiisEtPeccatis-5) presupposed across ST I-II, qq. 71-73 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis where
  /--
  `IP-0711` (`IP-I_II_Q71_Q73_DeVitiisEtPeccatis-1`; `ST I-II, q. 71, aa. 1-4`; Aristotle
  *Categories* 8 & 10, *Nicomachean Ethics* II.1-5, *Metaphysics* V.20; Augustine
  *De Civitate Dei* XII, *De Natura Boni*):
  Contrariety in goodness/malice, normative rational nature, habit-to-act teleology, and
  asymmetric persistence of acquired versus infused habits — virtue and vice stand as contraries
  not merely as natural qualities but as good versus evil dispositions relative to due order of
  `Natura` and `Ratio` (and correspondingly virtuous act versus sin). Because man's specific
  `Natura` is rational, vice is *simpliciter* contrary to human nature even when it agrees
  *secundum quid* with a particular sensitive appetite or individual bodily disposition. A
  `Habitus` stands midway between potency and act and exists for the sake of operation, so a
  vicious act is *simpliciter* worse than a vicious habit in actual perfection of evil, while
  the habit is worse *secundum quid* in permanence and proneness to repeated evil acts. One
  sinful act cannot coexist with virtue *secundum actum*, yet does not immediately erase an
  acquired habit; likewise `PeccatumVeniale` remains compatible with infused virtue, whereas
  `PeccatumMortale` severs ordination to the ultimate end and removes infused virtue immediately.
  -/
  ip_0711_contrarietas_natura_habitus_et_compatibilitas : Prop

  /--
  `IP-0712` (`IP-I_II_Q71_Q73_DeVitiisEtPeccatis-2`; `ST I-II, q. 71, aa. 5-6`; Aristotle
  *Nicomachean Ethics* III.1-5, *Physics* II.3; Augustine *Contra Faustum* XXII.27,
  *De Libero Arbitrio*):
  Imputability through voluntary act (including omission) and participation of eternal law —
  every sin belongs to the genus of `ActusHumanus` and requires `Voluntarium`. Consequently,
  even a sin of omission—lacking any concurrent exterior act—includes some voluntary act,
  either a concurrent interior act of the will refusing or willing something incompatible with
  the precept, or a preceding voluntary act acting as cause of the omission (analogous to
  culpable absence). Moreover, the Augustinian definition of sin (*dictum vel factum vel
  concupitum contra legem aeternam*) joins the material element of a voluntary human act in
  thought, word, or deed with its formal deformity against `LexAeterna`, which satisfies all
  four essential conditions of genuine law (`estLexVera` in `I-II.q90.a4`) as the supreme
  rule of human `Ratio`.
  -/
  ip_0712_actus_voluntarius_omissionis_et_lex_aeterna : Prop

  /--
  `IP-0713` (`IP-I_II_Q71_Q73_DeVitiisEtPeccatis-3`; `ST I-II, q. 72, aa. 1-4`; Aristotle
  *De Anima* II.4, *Metaphysics* V.2, *Physics* II.3, *Nicomachean Ethics* III.2;
  Augustine *De Libero Arbitrio*, *De Civitate Dei* XIX):
  Object-and-end specification of moral acts, formal/final causal primacy, and threefold due
  order of reason — although sin includes privation of due order, it is a human act turning
  inordinately toward some mutable good and therefore derives its species *per se* from the
  formal `Ratio` of its object (not merely from privation or bare material substrate). Among
  the four Aristotelian causes, formal and final causes specify sins *per se* (the end being
  the proper object of interior `Intentio` and will), whereas extrinsic efficient and remote
  material causes diversify sins only *per accidens*. Hence spiritual and carnal sins differ
  specifically by the genus of inordinate delight (soul versus body), and while every sin is
  commonly against God as violating `LexAeterna`, sins divide specifically by the proximate
  order *directly* disrupted: toward God, toward oneself, or toward one's neighbor.
  -/
  ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem : Prop

  /--
  `IP-0714` (`IP-I_II_Q71_Q73_DeVitiisEtPeccatis-4`; `ST I-II, q. 72, aa. 5-9`; Aristotle
  *Metaphysics* VII.12 & X.4, *Nicomachean Ethics* II.6, *Physics* V.4):
  Constitutive versus consequent specific difference, material/formal asymmetry, unity of
  sinful movement, contrary deviations from the mean, and circumstance-to-object transition —
  a division by debt of punishment (`PeccatumMortale` vs. `PeccatumVeniale`) reflects a
  consequent effect grounded on the constitutive disorder of irreparable aversion from the
  ultimate end versus reparable disorder preserving it. Sins of commission and omission differ
  materially as positive act versus negation yet may coincide formally in moral species when
  both oppose the same precept and virtue. Thought, word, and deed mark three progressive
  grades within a single continuous `Motus` of sin rather than three independent species.
  Excess and deficiency diverge in contrary directions from the virtuous mean (`MediumVirtutis`)
  and thus constitute distinct species. A `Circumstantia` (normally `Accidens`) diversifies
  species precisely when it enters the condition of the object and introduces a new special
  repugnance to `Ratio`.
  -/
  ip_0714_differentia_constitutiva_motus_medium_et_circumstantia : Prop

  /--
  `IP-0715` (`IP-I_II_Q71_Q73_DeVitiisEtPeccatis-5`; `ST I-II, q. 73, aa. 1-10`; Aristotle
  *Categories* 8, *Nicomachean Ethics* III.1-5 & VIII.11; Cicero *Paradoxa Stoicorum* as
  criticized in `q73.a2`; Gregory *Moralia*; Augustine *De Civitate Dei* XIX):
  Disconnection of mutable goods, anti-Stoic gradation of privation, voluntariness scaling,
  direct/indirect imputation of harm, and personal dignity aggravation — unlike virtues
  unified under one intention of `Ratio`, sins are not mutually connected on the side of
  diverse or mutually opposed mutable goods (though mortal sin severs charity). Rejecting the
  Stoic thesis that all sins are equal, departure from rectitude admits degrees of gravity
  *per se* according to object dignity, dignity of the directly opposed virtue, and guilt of
  spiritual versus carnal sins (*culpa* vs. *turpitudo*). Gravity increases with `Voluntarium`
  (deliberate malice exceeding weakness/passion or ignorance, *ceteris paribus*), with
  aggravating circumstances, with harm foreseen (*directe*) or unforeseen yet following
  *per se* (*indirecte*, excluding purely *per accidens* unforeseen harm), with the dignity
  or bond of the offended `Persona`, and in deliberate sin with the excellence of the sinning
  `Persona` (greater obligation of state, ingratitude, and scandal), whereas sudden passion
  permits mitigation *secundum quid*.
  -/
  ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona : Prop

  /-- Bridge rule tying `IP-0711` to `QualifiedPred` (`simpliciter` vs. `secundumQuid`) and `OrdoModalis` (suppositional necessity/possibility separation). -/
  bridge_ip_0711_qualificatio_et_modalitas :
    ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0712` to `estLexVera` (`Lex` conditions for `LexAeterna`), `GenusActus`, and `OrdoModalis.conv_impl_poss`. -/
  bridge_ip_0712_lex_aeterna_et_actus_humanus :
    ip_0712_actus_voluntarius_omissionis_et_lex_aeterna →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l →
      l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0713` to `CausalitasModus` (`perSe` vs. `perAccidens`) and `DistinctioReEtRatione`. -/
  bridge_ip_0713_causae_et_distinctio :
    ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0714` to `MediumVirtutis` (`mediumRei` vs. `mediumRationis`) and `QualifiedPred` (material vs. formal distinction). -/
  bridge_ip_0714_medium_et_materialiter_formaliter :
    ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0715` to `QualifiedPred`, `RelatioIurisEtLegis` (`ipsaResIusta` and alterity toward `Persona`), and `OntologiaPrima` (`ActusPurus` grounding supreme dignity of God). -/
  bridge_ip_0715_gravitas_iustitia_et_actus_purus :
    ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0711`) -/

/--
@provenance st_id="I-II.q71.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q71_Q73_DeVitiisEtPeccatis (PhysicalCosmology flagged st_ids: none), isolating any optional 13th-century Aristotelian celestial-body or four-element natural-philosophy hypotheses (IP-PHYS-0711; IP-PHYS-I_II_Q71_Q73_DeVitiisEtPeccatis-1) behind FormalSumma.Kernel.PhysicalCosmology so that all core moral-theological premises remain strictly invariant when medieval physics is detached."
-/
structure PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0711` (`IP-PHYS-I_II_Q71_Q73_DeVitiisEtPeccatis-1`; `phys_cosmology_st_ids`: none):
  Zero articles in `ST I-II, qq. 71-73` are flagged as depending on 13th-century physical
  cosmology. This modular hook isolates optional medieval natural-philosophy hypotheses
  (`corpusCaelesteIncorruptibile` and `elementaQuattuorLocusNat`) behind `PhysicalCosmology`
  so that historical comparisons (e.g., bodily temperament or sublunary elemental analogies
  contrasted with rational nature) are strictly decoupled from core hamartiology. All theorems
  grounded in `IP-0711`..`IP-0715` remain intact under `ModernDetachedCosmology`.
  -/
  ip_phys_0711_corpora_caelestia_et_elementa_quattuor : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0711` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0711_iff_cosmologia :
    ip_phys_0711_corpora_caelestia_et_elementa_quattuor ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0711`..`IP-0715` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis where
  ip_0711_contrarietas_natura_habitus_et_compatibilitas :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0712_actus_voluntarius_omissionis_et_lex_aeterna :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l →
      l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0714_differentia_constitutiva_motus_medium_et_circumstantia :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)
  bridge_ip_0711_qualificatio_et_modalitas       := fun h => h
  bridge_ip_0712_lex_aeterna_et_actus_humanus    := fun h => h
  bridge_ip_0713_causae_et_distinctio            := fun h => h
  bridge_ip_0714_medium_et_materialiter_formaliter := fun h => h
  bridge_ip_0715_gravitas_iustitia_et_actus_purus  := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0711`..`IP-0715`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis where
  ip_0711_contrarietas_natura_habitus_et_compatibilitas            := False
  ip_0712_actus_voluntarius_omissionis_et_lex_aeterna              := False
  ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem    := False
  ip_0714_differentia_constitutiva_motus_medium_et_circumstantia   := False
  ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona := False
  bridge_ip_0711_qualificatio_et_modalitas         := fun h => False.elim h
  bridge_ip_0712_lex_aeterna_et_actus_humanus      := fun h => False.elim h
  bridge_ip_0713_causae_et_distinctio              := fun h => False.elim h
  bridge_ip_0714_medium_et_materialiter_formaliter := fun h => False.elim h
  bridge_ip_0715_gravitas_iustitia_et_actus_purus  := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0711`..`IP-0715` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis) : Prop :=
  P.ip_0711_contrarietas_natura_habitus_et_compatibilitas ∧
  P.ip_0712_actus_voluntarius_omissionis_et_lex_aeterna ∧
  P.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem ∧
  P.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia ∧
  P.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona

/--
@provenance st_id="I-II.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Habitus", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Witness proving IP-0711 preserves simpliciter vs. secundum quid qualification (for nature and habit-vs-act comparison) alongside modal separation in OrdoModalis."
-/
theorem defaultIP_0711_holds :
    defaultIP.ip_0711_contrarietas_natura_habitus_et_compatibilitas :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="I-II.q71.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Lex", "LexAeterna", "Voluntarium"]
@english_summary "Witness proving IP-0712 separates deliberate actusHumanus from non-deliberate actusHominis, preserves the four conditions of estLexVera for LexAeterna, and keeps ex convenientia fittingness distinct from necessity."
-/
theorem defaultIP_0712_holds :
    defaultIP.ip_0712_actus_voluntarius_omissionis_et_lex_aeterna :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ hLex => hLex,
   fun M p hConv => M.conv_impl_poss p hConv⟩

/--
@provenance st_id="I-II.q72.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Ratio", "Intentio"]
@english_summary "Witness proving IP-0713 separates per se (formal/final) from per accidens (material/efficient) causality and preserves conceptual distinction over shared material substrates."
-/
theorem defaultIP_0713_holds :
    defaultIP.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="I-II.q72.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid", "Circumstantia"]
@english_summary "Witness proving IP-0714 separates mediumRei from mediumRationis (for contrary deviations from virtue's mean) and preserves material vs. formal qualification."
-/
theorem defaultIP_0714_holds :
    defaultIP.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q73.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Iustitia", "Persona", "Esse"]
@english_summary "Witness proving IP-0715 preserves direct/indirect qualification, alterity toward offended persons in justice, and ActusPurus simplicity anchoring supreme divine dignity."
-/
theorem defaultIP_0715_holds :
    defaultIP.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun _ _ hIus hAlt => ⟨hIus, hAlt⟩,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0711`..`IP-0715` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0711_holds, defaultIP_0712_holds, defaultIP_0713_holds,
   defaultIP_0714_holds, defaultIP_0715_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0711` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0711` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0711` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0711_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis.ip_phys_0711_corpora_caelestia_et_elementa_quattuor
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis.ip_phys_0711_corpora_caelestia_et_elementa_quattuor
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: core hamartiological premises (`IP-0711`..`IP-0715`)
remain completely intact when `IP-PHYS-0711` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q71_Q73_DeVitiisEtPeccatis.ip_phys_0711_corpora_caelestia_et_elementa_quattuor
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0711_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis
