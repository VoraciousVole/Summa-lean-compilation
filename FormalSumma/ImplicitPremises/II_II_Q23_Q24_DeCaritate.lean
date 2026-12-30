import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "Communicatio", "Beatitudo", "AliquidCreatum", "HabitusInhaerens", "VirtusTheologica", "RatioFormalis", "FormaVirtutum", "Voluntas", "Infusio", "Intensio", "RadicatioInSubiecto", "StatusViae", "ComprehensorBeatus", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "AnalogiaEntis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0231, IP-0232, IP-0233, IP-0241, IP-0242) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0231; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q23_Q24_DeCaritate (ST II-II, qq. 23-24, 20 articles on the essence, subject, infusion, increase, perfection, diminution, and loss of charity)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0231` .. `IP-0242`) -/

/--
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "Benevolentia", "MutuaAmatio", "Communicatio", "HabitusInhaerens", "SpiritusSanctus", "ActusPurus", "AccidensInhaerens", "AnalogiaEntis"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0231, IP-0232, IP-0233, IP-0241, IP-0242) presupposed across ST II-II, qq. 23-24 (De Caritate) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesII_II_Q23_Q24_DeCaritate where
  /--
  `IP-0231` (`ST II-II, q. 23, aa. 1-2`; Aristotle *Nicomachean Ethics* VIII.2-3;
  Peter Lombard *Sent.* I, d. 17):
  Analogical friendship-by-communication and created-habit mediation of voluntary
  meritorious acts — Aristotelian *amicitia* requires benevolence, mutual return of love
  (*redamatio*), and a shared *communicatio*. Applied analogically across the infinite
  Creator-creature gulf (`AnalogiaEntis`), charity counts as friendship grounded in the
  divine communication of beatitude without demanding equality of nature. Moreover,
  against Peter Lombard's identification of charity solely with the uncreated Holy
  Spirit, divine motion of a rational creature to a voluntary and meritorious act
  requires an intrinsic created accidental habit (*habitus inhaerens*, `accidensInhaerens`)
  distinct from `actusPurusDeus`.
  -/
  ip_0231_amicitia_analogica_et_habitus_creatus : Prop

  /--
  `IP-0232` (`ST II-II, q. 23, aa. 3-6`; Aristotle *Nicomachean Ethics* II.6, *De Anima* II.4;
  cf. `ST I-II, q. 18, a. 2` and `q. 55, a. 4`):
  Object-specification of habits, rule-measure goodness, and hierarchy of ends — human
  acts (`actusHumanus`) are morally good according as they are regulated by their due rule
  and measure; habits and virtues are specified by the single formal *ratio* of their
  proper object rather than by distinct material objects (uniting love of God *propter se*
  and love of neighbor *propter Deum* under one virtue); and virtues are ordered in
  excellence by how immediately their object attains the supreme rule and ultimate end.
  -/
  ip_0232_specificatio_per_obiectum_et_ordo_finium : Prop

  /--
  `IP-0233` (`ST II-II, q. 23, aa. 7-8`; Aristotle *Physics* II.3, *Nicomachean Ethics* I.1-2):
  Primacy of the end as extrinsic commanding form and `simpliciter` vs. `secundum quid`
  true virtue — in moral matters, the primary formal determination derives from the end
  willed, so the habit of the ultimate end (*caritas*) operates as an extrinsic
  commanding form (*forma imperans*) over subordinate virtues without replacing their
  intrinsic species. Hence true virtue unqualifiedly (*simpliciter*) requires ordering to
  the true ultimate end via charity, whereas imperfect true virtue ordered to a genuine
  particular good (and not to an evil end) can exist *secundum quid* without charity.
  -/
  ip_0233_forma_extrinseca_finis_et_vera_virtus : Prop

  /--
  `IP-0241` (`ST II-II, q. 24, aa. 1-4, 8-9`; Aristotle *De Anima* III.9;
  cf. `ST I, q. 80, a. 2`):
  Faculty-appetite proportionality, supernatural infusion ceiling, and wayfarer vs.
  blessed status distinction — appetitive powers and their habits follow the mode of
  apprehension of their proper object, assigning the intelligible divine good strictly to
  the intellective appetite (*voluntas*) rather than sensitive appetite. Because no finite
  created nature suffices to produce a principle proportioned to supernatural beatitude,
  charity arises solely by divine infusion governed freely by the divine will (not by
  natural capacity as causal measure); and rational creatures' moral plasticity separates
  pilgrim mutability and growth (`inVia`) from consummated stability (`comprehensorBeatus`).
  -/
  ip_0241_proportio_voluntatis_infusio_et_status_viae : Prop

  /--
  `IP-0242` (`ST II-II, q. 24, aa. 5-7, 10-12`; Aristotle *Categories* 8, *Physics* V.1-5):
  Qualitative intension, syncategorematic potential infinity, and contrary-form
  exclusion — simple qualitative habits increase not by extensive part-to-part addition
  but by deeper radication (*intensio*) in the subject; with no fixed upper ceiling from
  the form's *ratio* or infinite divine agency, a wayfarer's charity admits endless
  finite progression without ever becoming actually infinite in a creature. In alteration
  between contraries, one contrary supervening expels the other: thus a single mortal
  sin (directly contrary to charity) removes infused charity totally, whereas venial sin
  acts only *per accidens* and dispositively.
  -/
  ip_0242_intensio_qualitativa_infinitum_et_contrarietas : Prop

  /-- Bridge rule tying `IP-0231` to `AnalogiaEntis` and `OntologiaPrima` / `GradusEntis` separation. -/
  bridge_ip_0231_analogia_et_inhaerentia :
    ip_0231_amicitia_analogica_et_habitus_creatus →
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.accidensInhaerens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum x ∧ O.inhaerentiaActualis x

  /-- Bridge rule tying `IP-0232` to `GenusActus` and `DistinctioReEtRatione`. -/
  bridge_ip_0232_actus_et_ratio_obiecti :
    ip_0232_specificatio_per_obiectum_et_ordo_finium →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y

  /-- Bridge rule tying `IP-0233` to `QualifiedPred` (`simpliciter` vs. `secundumQuid`) and `MediumVirtutis`. -/
  bridge_ip_0233_distinguo_virtutis :
    ip_0233_forma_extrinseca_finis_et_vera_virtus →
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0241` to `StatusViae` and `OrdoModalis` non-collapse. -/
  bridge_ip_0241_status_et_modalitas :
    ip_0241_proportio_voluntatis_infusio_et_status_viae →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-0242` to `CausalitasModus`, `PerSeNotumStatus`, and `ActusPurus` simplicity. -/
  bridge_ip_0242_causalitas_et_infinitum :
    ip_0242_intensio_qualitativa_infinitum_et_contrarietas →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0231`) -/

/--
@provenance st_id="II-II.q24.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Caritas"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q23_Q24_DeCaritate (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian/Ptolemaic natural-philosophy and corporeal-growth analogies (IP-PHYS-0231; e.g. the bodily-increase simile in II-II.q24.a6) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0231` (PhysicalCosmology flagged `st_ids`: none; cf. incidental bodily-increase
  simile in `ST II-II, q. 24, a. 6` and Aristotelian physics background of qualitative
  addition, terminus of form, and contrariety in `q. 24, aa. 5, 7, 12`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic
  cosmological hypotheses (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`,
  `elementaQuattuorLocusNat`) behind `PhysicalCosmology`. All core theological and moral
  premises of charity (`IP-0231`..`IP-0242`) remain invariant when this substrate is
  detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0231_analogiae_corporeae_et_cosmologia_aristotelica : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0231` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0231_iff_cosmologia :
    ip_phys_0231_analogiae_corporeae_et_cosmologia_aristotelica ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesII_II_Q23_Q24_DeCaritate` isolating `IP-0231`..`IP-0242`. -/
def defaultIP : ImplicitPremisesII_II_Q23_Q24_DeCaritate where
  ip_0231_amicitia_analogica_et_habitus_creatus :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.accidensInhaerens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum x ∧ O.inhaerentiaActualis x
  ip_0232_specificatio_per_obiectum_et_ordo_finium :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y
  ip_0233_forma_extrinseca_finis_et_vera_virtus :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0241_proportio_voluntatis_infusio_et_status_viae :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0242_intensio_qualitativa_infinitum_et_contrarietas :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g
  bridge_ip_0231_analogia_et_inhaerentia := fun h => h
  bridge_ip_0232_actus_et_ratio_obiecti  := fun h => h
  bridge_ip_0233_distinguo_virtutis      := fun h => h
  bridge_ip_0241_status_et_modalitas     := fun h => h
  bridge_ip_0242_causalitas_et_infinitum := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0231`..`IP-0242`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q23_Q24_DeCaritate where
  ip_0231_amicitia_analogica_et_habitus_creatus         := False
  ip_0232_specificatio_per_obiectum_et_ordo_finium      := False
  ip_0233_forma_extrinseca_finis_et_vera_virtus         := False
  ip_0241_proportio_voluntatis_infusio_et_status_viae   := False
  ip_0242_intensio_qualitativa_infinitum_et_contrarietas := False
  bridge_ip_0231_analogia_et_inhaerentia := fun h => False.elim h
  bridge_ip_0232_actus_et_ratio_obiecti  := fun h => False.elim h
  bridge_ip_0233_distinguo_virtutis      := fun h => False.elim h
  bridge_ip_0241_status_et_modalitas     := fun h => False.elim h
  bridge_ip_0242_causalitas_et_infinitum := fun h => False.elim h

/--
@provenance st_id="II-II.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AnalogiaEntis", "ActusPurus", "AccidensInhaerens", "InhaerentiaActualis"]
@english_summary "Witness proving IP-0231 separates analogical friendship from univocity, distinguishes pure act from created inherent accident, and preserves aptitude and actual inherence."
-/
theorem defaultIP_0231_holds :
    defaultIP.ip_0231_amicitia_analogica_et_habitus_creatus :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun h => GradusEntis.noConfusion h,
   fun O x hx => ⟨O.accidens_aptitudo x (Or.inl hx), O.inhaerens_actualis x hx⟩⟩

/--
@provenance st_id="II-II.q23.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0232 separates deliberate human acts from non-deliberate acts and preserves idemRe/differensRatione distinctions."
-/
theorem defaultIP_0232_holds :
    defaultIP.ip_0232_specificatio_per_obiectum_et_ordo_finium :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="II-II.q23.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "MediumRei", "MediumRationis"]
@english_summary "Witness proving IP-0233 separates objective and rational means and preserves simpliciter vs. secundum quid qualification of true virtue."
-/
theorem defaultIP_0233_holds :
    defaultIP.ip_0233_forma_extrinseca_finis_et_vera_virtus :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q24.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "ComprehensorBeatus", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0241 separates wayfarer and blessed states and prevents modal collapse between fittingness and absolute necessity."
-/
theorem defaultIP_0241_holds :
    defaultIP.ip_0241_proportio_voluntatis_infusio_et_status_viae :=
  ⟨fun h => StatusViae.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q24.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "QuoadSe", "QuoadNos", "ActusPurus"]
@english_summary "Witness proving IP-0242 separates per se from per accidens causality, quoad se from quoad nos status, and divine pure actuality from composition."
-/
theorem defaultIP_0242_holds :
    defaultIP.ip_0242_intensio_qualitativa_infinitum_et_contrarietas :=
  ⟨fun h => CausalitasModus.noConfusion h,
   perSeNotum_quoadSe_non_semper_quoadNos,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0231`..`IP-0242` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0231_amicitia_analogica_et_habitus_creatus ∧
    defaultIP.ip_0232_specificatio_per_obiectum_et_ordo_finium ∧
    defaultIP.ip_0233_forma_extrinseca_finis_et_vera_virtus ∧
    defaultIP.ip_0241_proportio_voluntatis_infusio_et_status_viae ∧
    defaultIP.ip_0242_intensio_qualitativa_infinitum_et_contrarietas :=
  ⟨defaultIP_0231_holds, defaultIP_0232_holds, defaultIP_0233_holds,
   defaultIP_0241_holds, defaultIP_0242_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0231_amicitia_analogica_et_habitus_creatus ∧
    ¬ suspendedIP.ip_0231_amicitia_analogica_et_habitus_creatus ∧
    defaultIP.ip_0242_intensio_qualitativa_infinitum_et_contrarietas ∧
    ¬ suspendedIP.ip_0242_intensio_qualitativa_infinitum_et_contrarietas :=
  ⟨defaultIP_0231_holds, id, defaultIP_0242_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0231` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0231` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-0231` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0231_mutabilis :
    @PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate.ip_phys_0231_analogiae_corporeae_et_cosmologia_aristotelica
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate.ip_phys_0231_analogiae_corporeae_et_cosmologia_aristotelica
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-0231`..`IP-0242` remain completely intact when `IP-PHYS-0231`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0231_amicitia_analogica_et_habitus_creatus ∧
     defaultIP.ip_0232_specificatio_per_obiectum_et_ordo_finium ∧
     defaultIP.ip_0233_forma_extrinseca_finis_et_vera_virtus ∧
     defaultIP.ip_0241_proportio_voluntatis_infusio_et_status_viae ∧
     defaultIP.ip_0242_intensio_qualitativa_infinitum_et_contrarietas) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate.ip_phys_0231_analogiae_corporeae_et_cosmologia_aristotelica
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0231_mutabilis.2⟩

end FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate
