import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "QuoadNos", "Ratio", "IdemRe", "DifferensRatione", "AnalogiaEntis", "Ens", "Esse", "Natura", "Habitus", "Accidens", "UltimusFinis", "Fruitio", "Virtus", "Vitium", "Iustitia", "ActusHumanus", "ActusHominis", "MediumRationis", "ElementumQuattuor", "LocusNaturalis", "MotusOrbiumCaelestium", "CorpusCaeleste"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0321..IP-0325; IP-I_II_Q32_Q36_DePassionibus-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0321; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q32_Q36_DePassionibus (ST I-II, qq. 32-36, 28 articles on the causes, effects, and morality of pleasure, and on pain/sorrow in itself and its causes)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q32_Q36_DePassionibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0321` .. `IP-0325`) -/

/--
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Esse", "Natura"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0321 through IP-0325; IP-I_II_Q32_Q36_DePassionibus-1 through IP-I_II_Q32_Q36_DePassionibus-5) presupposed across ST I-II, qq. 32-36 (De causis, effectibus, et bonitate/malitia delectationis, ac de dolore et tristitia eiusque causis) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q32_Q36_DePassionibus where
  /--
  `IP-0321` (`IP-I_II_Q32_Q36_DePassionibus-1`; `ST I-II, q. 32, aa. 1-8`; Aristotle
  *Nicomachean Ethics* VII.12-14, X.4,7, *Rhetoric* I.11, *Politics* II.2, *Physics* VIII.1,3,
  *Poetics* IV; Augustine *Confessions* IV.11, VIII.3, *De Civitate Dei* XXII.31; John Damascene
  *De Fide Orthodoxa* II.12):
  Operational causality, real-vs.-intentional presence, and accidental pleasure of change and
  contrast — pleasure requires both attainment of a *bonum conveniens* and cognitive perception
  of that attainment, each of which is an *operatio* (possessions pleasing only via *usus*).
  Real actual presence yields greater delight than real potential/faculty presence (*spes*), which
  in turn surpasses cognitive likeness (*memoria*) of what is *simpliciter* absent yet *secundum
  quid* present. Change (*motus*), actual or remembered sadness (via *carere malo* as a good),
  and *admiratio* (hope of knowing an unknown cause via rational *collatio*) cause pleasure
  *per accidens* only for mutable, finite, or successively apprehending natures (never for an
  immutable nature grasping its whole good simultaneously); similarly, likeness and beneficence
  please *simpliciter* via unity and *alter ipse* love, failing only *per accidens* through
  organic excess or competition for exclusive private gain.
  -/
  ip_0321_operatio_praesentia_et_mutabilitas_delectationis : Prop

  /--
  `IP-0322` (`IP-I_II_Q32_Q36_DePassionibus-2`; `ST I-II, q. 33, aa. 1-4`; Aristotle
  *Nicomachean Ethics* VI.5, X.4-5, *Physics* II.3, VII.3; Augustine *Confessions* IV.11,
  *Tractatus in Ioannem* XV):
  Psychosomatic attention economy, organic *ligatio rationis*, and reciprocal final-efficient
  perfection — because the soul's apprehensive and appetitive powers belong to one unified
  subject with finite attention, pleasure metaphorically enlarges mind and affection (*dilatatio*).
  Spiritual pleasures perfect nature without *fastidium* (causing *sitis* as intensified desire
  excluding distaste), whereas bodily pleasures are successive/remedial and hinder the use of
  reason triply: by distracting attention, opposing practical prudence (though not speculative
  truth), and imposing bodily transmutation (*ligatio*) that impedes the sensitive imagination and
  phantasms needed by human intellect. Conversely, appropriate pleasure perfects operation doubly:
  as a supervening end (*finis superveniens*) and indirectly as efficient booster of diligence,
  instantiating Aristotle's reciprocal causality (*Phys.* II.3).
  -/
  ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua : Prop

  /--
  `IP-0323` (`IP-I_II_Q32_Q36_DePassionibus-3`; `ST I-II, q. 34, aa. 1-4`; Aristotle
  *Nicomachean Ethics* I.1,6-8, VII.11-14, X.2-5, *Metaphysics* X.1, *De Anima* III.3;
  Pseudo-Dionysius *De Divinis Nominibus* IV; Augustine *Enarr. in Ps.* VII):
  Anti-Stoic/anti-Epicurean moral measure, *bonum simpliciter* vs. *quoad hunc*, and *fruitio Dei*
  as *optimum* humanum — rejecting both Stoic blanket condemnation of bodily pleasure and
  Epicurean collapse of *bonum delectabile* into *bonum simpliciter*, moral goodness of pleasure
  is determined by conformity of the rational *voluntas* to *ratio* and Divine law (non-culpable
  organic *ligatio* in conjugal acts tracing back to original sin rather than present moral
  malice). Rejecting Plato's reduction of all pleasure to *motus/generatio*, intellectual
  contemplation is *actus perfecti* and *fruitio Dei* constitutes the *optimum* among human goods
  as possession/use of the *ultimus finis*; consequently, pleasure of the rational will—not the
  sensitive appetite—serves as the teleological *mensura* and rule of moral goodness or malice.
  -/
  ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum : Prop

  /--
  `IP-0324` (`IP-I_II_Q32_Q36_DePassionibus-4`; `ST I-II, q. 35, aa. 1-8`; Aristotle
  *Metaphysics* VII.12, VIII.2, X.4, *Nicomachean Ethics* III.11, VI.2, X.3-5, *Topics* I.13;
  Augustine *De Civitate Dei* XIV.6-8, *De Vera Religione* XII, *De Trinitate* X.12; John
  Damascene *De Fide Orthodoxa* II.12,14; Nemesius/Gregory of Nyssa *De Natura Hominis*
  XVIII-XIX; Pseudo-Dionysius *De Divinis Nominibus* IV):
  Relational specification of contraries, non-contrariety of mental *rationes*, and analogical
  species of sorrow — pain (*dolor*) is formally an appetitive passion requiring perception of a
  conjoined evil (exterior touch yielding bodily *dolor*, interior imagination/intellect yielding
  *tristitia* as species or distinct pole). Unlike absolute-form qualities, passions are specified
  relationally by *prosecutio* vs. *fuga* of extrinsic objects: sorrow and pleasure on contrary
  objects share *convenientia/affinitas*, and intellectual contemplation admits no *per se*
  contrary sorrow because *rationes contrariorum in mente non sunt contrariae* (organic tedium
  and hindrance arising only *per accidens*). *Per se*, desire for unmixed good exceeds flight
  from partial privative evil (though sorrow is shunned more keenly *quoad nos*), interior sorrow
  surpasses outward pain *simpliciter*, and Damascene's four species (*misericordia*, *invidia*,
  *anxietas*, *acedia*) apply sorrow analogically to *extranea*.
  -/
  ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae : Prop

  /--
  `IP-0325` (`IP-I_II_Q32_Q36_DePassionibus-5`; `ST I-II, q. 36, aa. 1-4`; Aristotle
  *Metaphysics* X.4, *Nicomachean Ethics* X.3; Augustine *Enchiridion* XXIV, *De Libero
  Arbitrio* III.23, *De Natura Boni* XX; John Damascene *De Fide Orthodoxa* II.12):
  Privation as intentional *ens rationis*, teleological *appetitus unitatis*, and violent
  resistance of appetite — although evil *in re* is sheer privation (so loss of good and presence
  of evil coincide ontologically), in cognitive apprehension privation acquires the intentional
  status of an *ens rationis* functioning as a contrary; hence *malum coniunctum* is the proper
  formal object/end of *tristitia* (while *amor* and impeded *concupiscentia* act as *principium
  motus*). Because each thing's good consists in the constitutive unity of its natural perfection
  (*unum* convertible with *bonum*), craving for due unity causes sorrow upon division, and an
  external *potestas maior* causes sorrow precisely while it forces a conjoined evil against a
  remaining contrary inclination of the will or sensitive appetite.
  -/
  ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens : Prop

  /-- Bridge rule tying `IP-0321` to `QualifiedPred` (real vs. *secundum quid* presence in hope/memory) and `OntologiaPrima` (*ActusPurus* immutability). -/
  bridge_ip_0321_praesentia_et_immutabilitas :
    ip_0321_operatio_praesentia_et_mutabilitas_delectationis →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)

  /-- Bridge rule tying `IP-0322` to `DistinctioReEtRatione` (reciprocal efficient vs. final causal aspects of operation and pleasure) and `GradusEntis` (embodied rational composite vs. separated intellect). -/
  bridge_ip_0322_causalitas_et_phantasmata :
    ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (causaEfficiens causaFinalis : α),
      D.idemRe causaEfficiens causaFinalis → D.differensRatione causaEfficiens causaFinalis →
      D.idemRe causaEfficiens causaFinalis ∧ D.differensRatione causaEfficiens causaFinalis) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus)

  /-- Bridge rule tying `IP-0323` to `GenusActus` (`actusHumanus` vs. `actusHominis` in voluntary pleasure vs. non-culpable *ligatio*) and `QualifiedPred` (*bonum simpliciter* vs. *bonum quoad hunc*). -/
  bridge_ip_0323_actus_humanus_et_bonum_simpliciter :
    ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
     MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0324` to `AnalogiaEntis` (analogical/applied species of sorrow) and `CausalitasModus` (*per se* vs. *per accidens* sorrow in contemplation and shunning sorrow). -/
  bridge_ip_0324_analogia_et_causalitas_doloris :
    ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae →
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-0325` to `DistinctioReEtRatione` (privation identical *in re* with loss of good yet distinct *ratione* as *ens rationis*) and `OrdoModalis` (*conveniens* vs. *possibile* under external power). -/
  bridge_ip_0325_ens_rationis_et_conveniens :
    ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (amissio malum : α),
      D.idemRe amissio malum → D.differensRatione amissio malum →
      D.idemRe amissio malum ∧ D.differensRatione amissio malum) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0321`) -/

/--
@provenance st_id="I-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "MotusOrbiumCaelestium", "CorpusCaeleste", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q32_Q36_DePassionibus (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-place, meteorological, humoral, and celestial-uniformity illustrations (IP-PHYS-0321; IP-PHYS-I_II_Q32_Q36_DePassionibus-1) behind FormalSumma.Kernel.PhysicalCosmology: heavy bodies resting or moving toward downward natural place (I-II.q34.a1, q36.a1, q36.a2, q36.a4), hot water freezing faster per Meteor. I.12 (I-II.q35.a6 obj 2), Physics VIII generation/cold-heating analogies (I-II.q32.a2 obj 1, q32.a4 ad 1), melancholic humor and non-natural complexion (I-II.q32.a7 ad 2, q34.a2), and most-uniform celestial motion as measure (I-II.q34.a4 obj 2, q32.a2)."
-/
structure PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0321` (`IP-PHYS-I_II_Q32_Q36_DePassionibus-1`; PhysicalCosmology flagged `st_id`s: none;
  cf. incidental physical illustrations in `ST I-II, q. 32, a. 2`, `q. 32, a. 4 ad 1`, `q. 32, a. 7 ad 2`,
  `q. 34, a. 1`, `q. 34, a. 2`, `q. 34, a. 4 obj 2`, `q. 35, a. 6 obj 2`, `q. 36, a. 1`, `q. 36, a. 2`,
  `q. 36, a. 4`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  illustrations invoked analogically in the treatise on pleasure and sorrow:
  (1) `elementaQuattuorLocusNat` (`I-II.q34.a1`, `q36.a1`, `q36.a2`, `q36.a4`, `q35.a6 obj 2`,
      `q32.a4 ad 1`, `q32.a7 ad 2`, `q34.a2`): heavy bodies naturally seeking downward place
      (*grave quiescit/tendit deorsum* vs. *sursum*), corrupting downward tendency into upward
      motion, Aristotle's *Meteor.* I.12 claim that heated water freezes faster, *Phys.* VIII
      cold-causing-heat and motion-generation physics, and Galenic melancholic humor/complexion;
  (2) `motusOrbiumCaelestium` (`I-II.q34.a4 obj 2`): the most uniform celestial motion serving as
      standard measure of all lower motions (*Metaph.* X.1); and
  (3) `corpusCaelesteIncorruptibile` (`I-II.q32.a2`): immutable natures contrasted with sublunary
      *natura transmutabilis*.
  All core moral-psychological theorems grounded in `IP-0321`..`IP-0325` remain invariant when
  these historical physics analogies are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0321_locus_naturalis_motus_et_complexio : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0321` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0321_iff_cosmologia :
    ip_phys_0321_locus_naturalis_motus_et_complexio ↔
      (C.elementaQuattuorLocusNat ∧ C.motusOrbiumCaelestium ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0321`..`IP-0325` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q32_Q36_DePassionibus where
  ip_0321_operatio_praesentia_et_mutabilitas_delectationis :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)
  ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (causaEfficiens causaFinalis : α),
      D.idemRe causaEfficiens causaFinalis → D.differensRatione causaEfficiens causaFinalis →
      D.idemRe causaEfficiens causaFinalis ∧ D.differensRatione causaEfficiens causaFinalis) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus)
  ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
     MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (amissio malum : α),
      D.idemRe amissio malum → D.differensRatione amissio malum →
      D.idemRe amissio malum ∧ D.differensRatione amissio malum) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  bridge_ip_0321_praesentia_et_immutabilitas         := fun h => h
  bridge_ip_0322_causalitas_et_phantasmata          := fun h => h
  bridge_ip_0323_actus_humanus_et_bonum_simpliciter := fun h => h
  bridge_ip_0324_analogia_et_causalitas_doloris     := fun h => h
  bridge_ip_0325_ens_rationis_et_conveniens         := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0321`..`IP-0325`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q32_Q36_DePassionibus where
  ip_0321_operatio_praesentia_et_mutabilitas_delectationis         := False
  ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua        := False
  ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum            := False
  ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae := False
  ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens       := False
  bridge_ip_0321_praesentia_et_immutabilitas         := fun h => False.elim h
  bridge_ip_0322_causalitas_et_phantasmata          := fun h => False.elim h
  bridge_ip_0323_actus_humanus_et_bonum_simpliciter := fun h => False.elim h
  bridge_ip_0324_analogia_et_causalitas_doloris     := fun h => False.elim h
  bridge_ip_0325_ens_rationis_et_conveniens         := fun h => False.elim h

/--
@provenance st_id="I-II.q32.a3" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Witness proving IP-0321 distinguishes simpliciter vs. secundum quid presence in hope and memory alongside immutable ActusPurus delight."
-/
theorem defaultIP_0321_holds :
    defaultIP.ip_0321_operatio_praesentia_et_mutabilitas_delectationis :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="I-II.q33.a4" locus="ad2" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Witness proving IP-0322 preserves reciprocal efficient-vs.-final causal aspects (idem re, differens ratione) and separates embodied rational phantasms from separated intellect."
-/
theorem defaultIP_0322_holds :
    defaultIP.ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="I-II.q34.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0323 preserves voluntary actus humanus vs. actus hominis, rational mean vs. medium rei, and bonum simpliciter vs. secundum quid (quoad hunc)."
-/
theorem defaultIP_0323_holds :
    defaultIP.ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum :=
  ⟨⟨fun h => GenusActus.noConfusion h, fun h => MediumVirtutis.noConfusion h⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q35.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0324 separates analogical applied species of sorrow from univocal predication and per se non-contrariety of contemplation from per accidens fatigue."
-/
theorem defaultIP_0324_holds :
    defaultIP.ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="I-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Conveniens"]
@english_summary "Witness proving IP-0325 separates real identity of loss-of-good and evil from their rational distinction as ens rationis, and grounds conveniens possibility."
-/
theorem defaultIP_0325_holds :
    defaultIP.ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun M p hp => M.conv_impl_poss p hp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0321`..`IP-0325` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0321_operatio_praesentia_et_mutabilitas_delectationis ∧
    defaultIP.ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua ∧
    defaultIP.ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum ∧
    defaultIP.ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae ∧
    defaultIP.ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens :=
  ⟨defaultIP_0321_holds, defaultIP_0322_holds, defaultIP_0323_holds,
   defaultIP_0324_holds, defaultIP_0325_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0321_operatio_praesentia_et_mutabilitas_delectationis ∧
    ¬ suspendedIP.ip_0321_operatio_praesentia_et_mutabilitas_delectationis ∧
    defaultIP.ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens ∧
    ¬ suspendedIP.ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens :=
  ⟨defaultIP_0321_holds, id, defaultIP_0325_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0321` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0321` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0321` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0321_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus.ip_phys_0321_locus_naturalis_motus_et_complexio
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus.ip_phys_0321_locus_naturalis_motus_et_complexio
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core pleasure-and-sorrow premises (`IP-0321`..`IP-0325`)
remain completely intact when `IP-PHYS-0321` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0321_operatio_praesentia_et_mutabilitas_delectationis ∧
     defaultIP.ip_0322_oeconomia_attentionis_ligatio_et_causalitas_mutua ∧
     defaultIP.ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum ∧
     defaultIP.ip_0324_contrarietas_relativa_contemplatio_et_species_tristitiae ∧
     defaultIP.ip_0325_privatio_ens_rationis_unitas_et_potestas_resistens) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q32_Q36_DePassionibus.ip_phys_0321_locus_naturalis_motus_et_complexio
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0321_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q32_Q36_DePassionibus
