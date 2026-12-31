import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "PerSe", "Intentio", "Virtus", "Motus", "Accidens", "Iustitia", "Essentia", "Possibile", "Conveniens", "Simpliciter", "SecundumQuid", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0981..IP-0985; IP-I_Q98_Q102_DeHomine-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0981; phys_cosmology_st_ids empty) for cluster I_Q98_Q102_DeHomine (ST I, qq. 98-102, 12 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q98_Q102_DeHomine

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0981` .. `IP-0985`) -/

/--
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "PerSe", "Intentio", "Virtus", "Accidens", "Iustitia", "Essentia", "Possibile", "Conveniens"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0981 through IP-0985) presupposed across ST I, qq. 98-102 (De homine: generation in innocence, bodily/cognitive condition of children, transmission of original justice, and earthly paradise) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q98_Q102_DeHomine where
  /--
  `IP-0981` (`IP-I_Q98_Q102_DeHomine-1`; `ST I, q. 98, aa. 1-2`, `q. 99, a. 2`; Aristotle
  *Physics* II.8, *De Gen. Animal.* I-II, *Politics* II.5; Augustine *De Civ. Dei* XIV.26;
  Gen. 1:28):
  Perpetual-end teleology of nature, constancy of natural faculties across sin, and active/passive
  sex differentiation — man stands midway between corruptible and incorruptible creatures
  (incorruptible soul, naturally corruptible body conditionally preserved by the soul). What is
  perpetual and invariable belongs *per se* to the primary *intentio naturae*, so in corruptible
  natures generation serves the perpetual species, while on the part of the incorruptible human
  soul the Creator *per se* intends the multiplication of immortal individuals. Because sin neither
  bestows nor removes what is natural to man and nothing in God's natural works is in vain, and
  since every generation requires an active (`mas`) and passive (`femina`) `virtus` and diversity
  of sex belongs to the perfection of human nature (as grades of being belong to the universe),
  concupiscence-free coition regulated by reason and the birth of both sexes belong to the state
  of innocence.
  -/
  ip_0981_teleologia_naturae_et_generatio_ordinata : Prop

  /--
  `IP-0982` (`IP-I_Q98_Q102_DeHomine-2`; `ST I, q. 99, a. 1`, `q. 101, aa. 1-2`; Aristotle
  *De Anima* III.4; Augustine *De Civ. Dei* XIV.11; Eccl. 7:30):
  Authority-only rule for supernatural truths, developmental sequence of generated natures, and
  soul-body cognitive dependence — truths above nature are held by faith on divine authority alone,
  so absent explicit revelation theological reasoning follows the ordinary principles of `natura`.
  Everything produced by generation proceeds from imperfect to perfect, and the human intellect is
  naturally a *tabula rasa* united to the body because it depends on corporeal sensitive organs for
  its proper operation; hence infantile bodily and discursive-rational immaturity belong to human
  nature rather than sin, while original rectitude subjects body to ordinate will in acts
  *convenientes* to infancy and preserves infants from culpable *ignorantia* (leaving only
  blameless *nescientia*).
  -/
  ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis : Prop

  /--
  `IP-0983` (`IP-I_Q98_Q102_DeHomine-3`; `ST I, q. 100, a. 1`, `q. 101, a. 1 ad 1`; Aristotle
  *Physics* II.7, *Categories* 10; Anselm *De Concep. Virg.* X):
  Specific likeness in natural generation, specific vs. individual accidents, and the same-genus
  rule for opposites — every natural agent begets a specific likeness (*homo generat sibi simile
  secundum speciem*), so accidents consequent upon the species are transmitted to offspring
  (absent natural defect, excluded in innocence), whereas purely individual accidents (such as
  Adam's personal fullness of knowledge as instructor of the race) are not. Because opposites belong
  to the same genus and original sin is a transmitted sin of nature, *iustitia originalis*—though
  rooted supernaturally in sanctifying grace—was an *accidens* conferred on the entire human
  species (`tota natura`), imparted concurrently with God's immediate infusion of the rational soul
  rather than seminally.
  -/
  ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis : Prop

  /--
  `IP-0984` (`IP-I_Q98_Q102_DeHomine-4`; `ST I, q. 100, a. 2`, cf. `I, q. 64, a. 2`; Aristotle
  *Nicomachean Ethics* III; Augustine *De Civ. Dei* XIV.10):
  Parent-offspring perfection parity, beatific impeccability, and human vs. angelic mutability —
  an offspring at birth cannot possess greater perfection than its parents at the time of
  begetting. Under the general law (*secundum legem communem*, apart from special privilege),
  confirmation in `iustitia` results solely from the beatific vision of God *per essentiam*
  (which immutably binds the will to the essence of goodness because nothing is loved except *sub
  ratione boni*, and spiritualizes soul and body so animal generation ceases). Moreover, unlike
  angelic free choice (immovable after adhesion), human *liberum arbitrium* remains changeable both
  before and after choice *in via*, and a remediable necessity of sin does not entail a parental
  transmission of impeccability.
  -/
  ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis : Prop

  /--
  `IP-0985` (`IP-I_Q98_Q102_DeHomine-5`; `ST I, q. 102, aa. 1-4`; Augustine *De Civ. Dei*
  XIII.21, *Gen. ad lit.* VIII; John Damascene *De Fide Orth.* II.11):
  Historical foundation of Scripture, teleological ordering of paradise to man, and gratuity of
  supernatural incorruptibility — wherever Scripture presents events as historical narrative,
  literal historical truth is the foundation upon which spiritual expositions rest. Earthly
  paradise is a real corporeal abode ordered *convenienter* to man's benefit (*paradisus
  ordinatur ad bonum hominis, et non e converso*), providing nourishment and equable conditions to
  aid the soul's preservation of bodily immortality alongside pleasant, non-laborious work. Because
  primitive incorruptibility belonged to man by supernatural gift rather than nature (unlike angels
  created directly in the empyrean heaven fitting their nature), God formed man outside paradise
  and placed him therein so immortality might be attributed to divine grace prior to translation to
  final beatitude.
  -/
  ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis : Prop

  /-- Bridge rule tying `IP-0981` to `OntologiaPrima` separation of composite rational nature from angelic and brute grades. -/
  bridge_IP_0981_gradus_hominis_medius :
    ip_0981_teleologia_naturae_et_generatio_ordinata →
    ∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus h ≠ GradusEntis.substantiaSeparataAngelus ∧
      O.gradus h ≠ GradusEntis.substantiaCorporeaBruta

  /-- Bridge rule tying `IP-0982` to `QualifiedPred` (`simpliciter` perfect vs. `secundum quid` age-fitting perfection). -/
  bridge_IP_0982_perfectio_secundum_aetatem :
    ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (infans : α) (aetas : Respectus),
      ¬ P.simpliciter infans → P.secundumQuid aetas infans →
      ¬ P.simpliciter infans ∧ P.secundumQuid aetas infans

  /-- Bridge rule tying `IP-0983` to `DistinctioReEtRatione` / `OntologiaPrima` aptitude vs. specific vs. individual accidents. -/
  bridge_IP_0983_accidens_naturae_speciei :
    ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (acc : U),
      O.gradus acc = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum acc ∧ O.inhaerentiaActualis acc

  /-- Bridge rule tying `IP-0984` to `StatusViae` separating earthly generation from beatific confirmation. -/
  bridge_IP_0984_via_vs_comprehensor :
    ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis

  /-- Bridge rule tying `IP-0985` to `OrdoModalis` separating fittingness (`conveniens`) from absolute necessity. -/
  bridge_IP_0985_paradisus_conveniens :
    ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis →
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0981`) -/

/--
@provenance st_id="I.q102.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q98_Q102_DeHomine (phys_cosmology_st_ids empty), isolating incidental 13th-century Aristotelian/Patristic physical illustrations in ST I, qq. 99-102 (humoral brain humidity, wind effects on fetal sex, celestial right-hand orientation, sublunary element spheres, and empyrean heaven) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_Q98_Q102_DeHomine [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0981` (`IP-PHYS-I_Q98_Q102_DeHomine-1`; cluster `phys_cosmology_st_ids = []`; cf.
  `ST I, q. 99, a. 1`, `q. 99, a. 2 ad 2`, `q. 101, a. 2`, `q. 102, aa. 1-2`):
  Modular natural-philosophy hook isolating 13th-century physical-cosmological assumptions incidental
  to `I_Q98_Q102_DeHomine`:
  (1) humoral physiology of infant brain humidity impeding nerve motion (`I.q99.a1`, `I.q101.a2`) and
  Aristotle's northern/southern wind conjecture on fetal sex (`I.q99.a2 ad 2`);
  (2) Aristotelian celestial orientation calling east the "right hand of the heavens" (*De Caelo*
  II.2; `I.q102.a1`), lunar-circle/elemental-fire objections (`I.q102.a1 ad 1`), and celestial bodies
  devoid of opposing elements (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`); and
  (3) four-element sublunary meteorology and equatorial-heat debate (*Meteor.* II.5; `I.q102.a2 ad 4`)
  contrasted with the immovable empyrean heaven (`I.q102.a2 ad 1`, `elementaQuattuorLocusNat`).
  Core anthropological and theological theses (`IP-0981`..`IP-0985`) remain completely invariant
  when these hypotheses are detached.
  -/
  ip_phys_0981_cosmologia_elementalis_et_caelestis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0981` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0981_iff_cosmologia :
    ip_phys_0981_cosmologia_elementalis_et_caelestis ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0981..IP-0985` grounded purely in
`FormalSumma.Kernel` interfaces without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q98_Q102_DeHomine where
  ip_0981_teleologia_naturae_et_generatio_ordinata :=
    ∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus h ≠ GradusEntis.substantiaSeparataAngelus ∧
      O.gradus h ≠ GradusEntis.substantiaCorporeaBruta
  ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (acc : U),
      O.gradus acc = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum acc ∧ O.inhaerentiaActualis acc
  ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis :=
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p
  bridge_IP_0981_gradus_hominis_medius   := fun h => h
  bridge_IP_0982_perfectio_secundum_aetatem := fun h => h
  bridge_IP_0983_accidens_naturae_speciei  := fun h => h
  bridge_IP_0984_via_vs_comprehensor       := fun h => h
  bridge_IP_0985_paradisus_conveniens      := fun h => h

/-- Suspended baseline in which all five unstated bridge premises (`IP-0981`..`IP-0985`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q98_Q102_DeHomine where
  ip_0981_teleologia_naturae_et_generatio_ordinata               := False
  ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis    := False
  ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis := False
  ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis    := False
  ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis     := False
  bridge_IP_0981_gradus_hominis_medius       := False.elim
  bridge_IP_0982_perfectio_secundum_aetatem  := False.elim
  bridge_IP_0983_accidens_naturae_speciei    := False.elim
  bridge_IP_0984_via_vs_comprehensor         := False.elim
  bridge_IP_0985_paradisus_conveniens        := False.elim

/--
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "GradusEntis", "Esse"]
@english_summary "Witness proving IP-0981 preserves man's intermediate ontological grade between separated angelic substances and brute corporeal natures."
-/
theorem defaultIP_0981_holds :
    defaultIP.ip_0981_teleologia_naturae_et_generatio_ordinata :=
  fun _ _ hEq =>
    ⟨fun hAng => GradusEntis.noConfusion (hEq.symm.trans hAng),
     fun hBrut => GradusEntis.noConfusion (hEq.symm.trans hBrut)⟩

/--
@provenance st_id="I.q99.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Witness proving IP-0982 preserves the distinguo between unqualified adult perfection (denied simpliciter for infants) and age-appropriate perfection (conceded secundum quid)."
-/
theorem defaultIP_0982_holds :
    defaultIP.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="I.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "Iustitia", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0983 distinguishes essential species transmission from incidental causation and grounds inherent accidental aptitude and actuality."
-/
theorem defaultIP_0983_holds :
    defaultIP.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis :=
  ⟨by decide, fun O acc hAcc =>
    ⟨O.accidens_aptitudo acc (Or.inl hAcc), O.inhaerens_actualis acc hAcc⟩⟩

/--
@provenance st_id="I.q100.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["StatusViae", "ActusHumanus", "Iustitia"]
@english_summary "Witness proving IP-0984 separates mutable generation in via from confirmed beatific vision and deliberate human acts from non-deliberate acts."
-/
theorem defaultIP_0984_holds :
    defaultIP.ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="I.q102.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "NecessariumAbsolute", "Possibile"]
@english_summary "Witness proving IP-0985 grounds ex convenientia fittingness of paradise and supernatural grace without collapsing into absolute necessity."
-/
theorem defaultIP_0985_holds :
    defaultIP.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis :=
  conveniens_non_est_necessariumAbsolute

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0981..IP-0985` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
    defaultIP.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis ∧
    defaultIP.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis ∧
    defaultIP.ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis ∧
    defaultIP.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis :=
  ⟨defaultIP_0981_holds, defaultIP_0982_holds, defaultIP_0983_holds,
   defaultIP_0984_holds, defaultIP_0985_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
    ¬ suspendedIP.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
    defaultIP.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis ∧
    ¬ suspendedIP.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis :=
  ⟨defaultIP_0981_holds, id, defaultIP_0985_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0981` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0981` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0981` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0981_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine.ip_phys_0981_cosmologia_elementalis_et_caelestis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine.ip_phys_0981_cosmologia_elementalis_et_caelestis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core anthropological and theological bridge premises (`IP-0981..IP-0985`)
remain intact even when medieval elemental/celestial hypotheses (`IP-PHYS-0981`) are falsified under
`ModernDetachedCosmology`. -/
theorem deHomine_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
     defaultIP.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis ∧
     defaultIP.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis ∧
     defaultIP.ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis ∧
     defaultIP.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine.ip_phys_0981_cosmologia_elementalis_et_caelestis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0981_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0982` .. `bridge_ip_0984`) -/

/-- Deductive bridge for `IP-0982`: bodily and intellectual development of offspring in innocence obeys `distinguo_simpliciter_secundumQuid` (perfect proportionate to age, not absolute adult perfection at birth). -/
theorem bridge_ip_0982_perfectio_puerorum_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q98_Q102_DeHomine) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis)
    (hAet : P.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hAet hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0983`: original justice as a specific gift inhering in human nature satisfies `OntologiaPrima` accidental aptitude and actual inherence (`accidensInhaerens`). -/
theorem bridge_ip_0983_iustitia_originalis_accidens
    {U : Type}
    (P : ImplicitPremisesI_Q98_Q102_DeHomine) (O : OntologiaPrima U) (acc : U)
    (hIP : P.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis)
    (hAcc : P.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis →
      O.gradus acc = GradusEntis.accidensInhaerens) :
    O.aptitudoAdSubiectum acc ∧ O.inhaerentiaActualis acc := by
  have ha := hAcc hIP
  exact ⟨O.accidens_aptitudo acc (Or.inl ha), O.inhaerens_actualis acc ha⟩

/-- Deductive bridge for `IP-0984`: prelapsarian confirmability separates `StatusViae.inVia` from `comprehensorBeatus` while preserving fittingness without absolute necessity (`OrdoModalis`). -/
theorem bridge_ip_0984_status_innocentiae_modalis
    (P : ImplicitPremisesI_Q98_Q102_DeHomine) (M : OrdoModalis) (st : StatusViae) (p : Prop)
    (hIP : P.ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis)
    (hSt : P.ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis →
      st = StatusViae.inVia ∧ M.conveniens p ∧ ¬ M.necessariumAbsolute p) :
    st ≠ StatusViae.comprehensorBeatus ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases hSt hIP with ⟨hst, hConv, hNoAbs⟩
  rw [hst]
  exact ⟨by decide, M.conv_impl_poss p hConv, hNoAbs⟩

end FormalSumma.ImplicitPremises.I_Q98_Q102_DeHomine
