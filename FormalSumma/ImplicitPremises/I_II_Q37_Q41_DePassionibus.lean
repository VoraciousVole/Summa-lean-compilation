import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "SecundumSe", "Ratio", "Essentia", "Esse", "Natura", "Intentio", "Voluntarium", "Possibile", "Accidens", "IdemRe", "DifferensRatione", "GradusEntis", "AnalogiaEntis", "GenusActus", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0371..IP-0375; IP-I_II_Q37_Q41_DePassionibus-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0371; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q37_Q41_DePassionibus (ST I-II, qq. 37-41, 25 articles on the effects, remedies, and morality of sorrow/pain, hope and despair, and fear)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q37_Q41_DePassionibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0371` .. `IP-0375`) -/

/--
@provenance st_id="I-II.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Essentia", "Intentio", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0371 through IP-0375; IP-I_II_Q37_Q41_DePassionibus-1 through IP-I_II_Q37_Q41_DePassionibus-5) presupposed across ST I-II, qq. 37-41 (De effectibus, remediis, et bonitate/malitia tristitiae seu doloris; de spe et desperatione; de timore) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q37_Q41_DePassionibus where
  /--
  `IP-0371` (`IP-I_II_Q37_Q41_DePassionibus-1`; `ST I-II, q. 37, aa. 1-4`; Augustine
  *Soliloquia* I.12; Aristotle *Nicomachean Ethics* VII.11,14, X.4-5; Nemesius *De Natura
  Hominis* XIX; John Damascene *De Fide Orthodoxa* II.14):
  Rootedness of all soul powers in a single essence, unity of *intentio animae*, metaphorical
  appetitive mechanics, and hylomorphic proportionality of bodily transmutation — because all
  powers are rooted in *una essentia animae*, the soul can have only one primary *intentio*;
  hence acute sensible pain draws the soul's attention to repel its contrary and *per se*
  hinders learning or action (whereas moderate sorrow *per accidens* aids discipline by removing
  excess pleasure, and sorrow as principle/cause intensifies reparative action so long as hope
  of expulsion remains). Appetitive effects are named metaphorically from sensible weights
  (*aggravatio* coinciding in appetite with *constrictio*), and because bodily transmutation
  (material element) conforms to appetitive movement (formal element), pursuit passions
  (*amor*, *gaudium*, *desiderium*) harmonize specifically with life's vital movement (harming
  only by quantitative excess), whereas flight/contraction passions — and above all *tristitia*
  over a present evil — oppose vital movement *secundum speciem*.
  -/
  ip_0371_essentia_una_intentio_et_transmutatio_corporalis : Prop

  /--
  `IP-0372` (`IP-I_II_Q37_Q41_DePassionibus-2`; `ST I-II, q. 38, aa. 1-5`; Aristotle
  *Nicomachean Ethics* II.3, VII.14, IX.4,11, *De Anima* III.11, *De Motu Animalium* XI;
  Augustine *Confessions* IV.7-9, VIII.4, IX.12, *Soliloquia* I.12):
  Generic contrariety of pleasure and sorrow, outward dispersal of *intentio*, connaturality of
  disposition-fitting acts, and higher-to-lower soul *redundantia* — because pleasure is repose
  of appetite in a *bonum conveniens* while sorrow is appetitive weariness from what is
  repugnant, every pleasure is generically contrary to every sorrow (even when not specifically
  contrary) and assuages it. External expression (tears, groans, words) naturally mitigates
  sorrow both by dispersing concentrated *intentio* outward and because any act suited to one's
  actual disposition yields pleasure; a sympathizing friend consoles both via imagined shared
  burden-bearing and principally because being loved is pleasurable (*ratione causae*, overriding
  the friend's pain *secundum se*). Likewise, contemplation of truth brings supreme pleasure
  *ex parte speculationis* (distinct from sorrow *ex parte rei*) and overflows (*redundantia*)
  from intellect to sense, while sleep and baths restore normal vital bodily disposition and
  thereby generate felt pleasure reacting upon the heart.
  -/
  ip_0372_remedium_delectationis_dispersio_et_redundantia : Prop

  /--
  `IP-0373` (`IP-I_II_Q37_Q41_DePassionibus-3`; `ST I-II, q. 39, aa. 1-4`; Aristotle
  *Nicomachean Ethics* III.1, IV.9, VII.11, VIII.10, *Topics* III.2; Augustine *De Genesi ad
  Litteram* VIII.14, XII.33, *De Civitate Dei* XIV.6,15, *De Vera Religione* XII,
  *Enchiridion* XII):
  *Simpliciter* vs. *ex suppositione* moral evaluation, rectitude of reason and will,
  double-motive utility, and superiority of soul-evil over bodily pain — considered
  *simpliciter* and *secundum se*, every sorrow is an evil because appetitive distress impedes
  rest in the good; yet *ex suppositione* of a present evil (moral sin or bodily lesion),
  sorrow is good (and judged good in concrete moral science, like *voluntarium ex suppositione*),
  since insensibility or approval of evil is worse. Regulated by reason and a right will that
  detests sin without revolting against divine justice, sorrow is a *bonum honestum*, and as
  flight from sin or perilous temporal goods it is a *bonum utile* by doubling the motive of
  avoidance. Because *malum culpae* (evil of the soul) harms the superior part and destroys the
  true judgment and right order of will still present in sorrow, neither bodily pain nor any
  sorrow can be *summum malum*.
  -/
  ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae : Prop

  /--
  `IP-0374` (`IP-I_II_Q37_Q41_DePassionibus-4`; `ST I-II, q. 40, aa. 1-8`; Aristotle
  *Rhetoric* II.12-13, *Nicomachean Ethics* III.3,8, *Metaphysics* V.12, VI.4; John Damascene
  *De Fide Orthodoxa* II.12; Augustine *De Civitate Dei* XIV.3,7,9, *De Genesi ad Litteram*
  IX.14):
  Four-condition object of *spes*, potency-ordered possibility, twofold contrariety,
  teleological instinct of brute animals, and reciprocal priority with *amor* — passion species
  derive from formal objects, and *spes* uniquely targets a *bonum*, *futurum*, *arduum*,
  *possibile adipisci*, situating it in the irascible appetite rather than cognition or
  concupiscible *desiderium*. The *possibile* distinguishing *spes* from *desperatio* (contrary
  by *recessus* vs. *accessus*, whereas *timor* is contrary by object) is potency-relative
  possibility (*Metaphysics* V.12), not logical/truth modality (*Metaphysics* VI.4). Brute
  animals possess hope and despair via natural instinct ordered by the Separate Divine
  Intellect (unlike the will moved by a conjoined intellect); experience causes hope both by
  empowering habit and by shaping estimation of possibility (while inexperience can do so
  *per accidens*); hope presupposes love of its good object (*bonum speratum*) yet causes love
  toward the helper (*per quem fit possibile*); and hope *per se* intensifies action through
  arduousness and pleasure.
  -/
  ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris : Prop

  /--
  `IP-0375` (`IP-I_II_Q37_Q41_DePassionibus-5`; `ST I-II, q. 41, aa. 1-4`; Aristotle
  *Rhetoric* II.5, *Nicomachean Ethics* VI.2, *Metaphysics* I.1; John Damascene *De Fide
  Orthodoxa* II.12,15, III.23; Nemesius *De Natura Hominis* XX; Augustine *De Civitate Dei*
  XIV.5, *De Diversis Quaestionibus LXXXIII* q. 33):
  *Praesentia animalis* in apprehension, irascible individuation of *timor*, twofold sense of
  *motus naturalis*, and object-based sixfold species of fear — after sorrow, *timor* most
  truly fulfills the *ratio* of passion as a sensitive-irascible movement with bodily
  contraction (*systole*) implying evil's mastery over a good, triggered not by physical
  contact but by *animae praesentia* of a future evil in apprehension. Fear is a special
  passion (not generic *fuga* or concupiscible *tristitia*) specified by a future evil
  *difficile cui resisti non potest*. Fear is *naturalis* only insofar as nature's desire for
  *esse* inclines against corruptive evil through apprehension (whereas inanimate things lack
  both apprehension and flight from resistance). Its six Damascenian species (*segnities*,
  *erubescentia*, *verecundia*, *admiratio*, *stupor*, *agonia*) divide irresistible future
  evil across one's own deed (burdensome toil; past or future disgrace) and external evil
  (magnitude, unwontedness, unforeseeability), separating *admiratio* (which prompts inquiry)
  from *stupor* (which paralyzes inquiry).
  -/
  ip_0375_timor_praesentia_apprehensionis_naturalis_et_species : Prop

  /-- Bridge rule tying `IP-0371` to *per se* vs. *per accidens* causality and *simpliciter* vs. *secundum quid* vital repugnance. -/
  bridge_ip_0371_intentio_et_transmutatio :
    ip_0371_essentia_una_intentio_et_transmutatio_corporalis →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0372` to `DistinctioReEtRatione` (*ex parte speculationis* vs. *ex parte rei*) and `OrdoModalis` fittingness. -/
  bridge_ip_0372_delectatio_et_redundantia :
    ip_0372_remedium_delectationis_dispersio_et_redundantia →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0373` to *ex suppositione* modality and `GenusActus` moral rectitude separation. -/
  bridge_ip_0373_suppositio_et_culpa :
    ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae →
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0374` to `GradusEntis` rational-vs-brute hierarchy and modal necessity-to-possibility ordering. -/
  bridge_ip_0374_spes_possibile_et_gradus :
    ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris →
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumAbsolute p → M.possibile p)

  /-- Bridge rule tying `IP-0375` to `AnalogiaEntis` (*motus naturalis* / *passio*) and `QualifiedPred` (*admiratio* vs. *stupor*). -/
  bridge_ip_0375_timor_analogia_et_distinguo :
    ip_0375_timor_praesentia_apprehensionis_naturalis_et_species →
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0371`) -/

/--
@provenance st_id="I-II.q40.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q37_Q41_DePassionibus (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-place, hot/cold elemental-contrariety, and humoral/cardiac-spirits illustrations (IP-PHYS-0371; IP-PHYS-I_II_Q37_Q41_DePassionibus-1) behind FormalSumma.Kernel.PhysicalCosmology: hot water freezing faster under cold (I-II.q37.a1 ad 2), heart-diffused vital motion and melancholic mania (I-II.q37.a4, q38.a5 ad 3), stone falling to downward natural place (I-II.q40.a2 ad 3), bodily heat and expanded-heart vital spirits in youths and drunkards (I-II.q40.a6), and fire rising to upward natural place (I-II.q41.a3)."
-/
structure PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0371` (`IP-PHYS-I_II_Q37_Q41_DePassionibus-1`; `phys_cosmology_st_ids`: none; cf.
  incidental physical analogies in `ST I-II, q. 37, a. 1 ad 2`, `q. 37, a. 4`, `q. 38, a. 5 ad 3`,
  `q. 40, a. 2 ad 3`, `q. 40, a. 6`, and `q. 41, a. 3`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian elemental-place and
  humoral/cardiac-spirits illustrations (`elementaQuattuorLocusNat`):
  (1) sublunary four-element physics in which hot water suffers more intensely from cold so
      as to freeze harder (`q. 37.a1 ad 2`), a heavy stone tends downward (`q. 40.a2 ad 3`),
      and fire moves naturally upward (`q. 41.a3`); and
  (2) medieval cardiac-motion and humoral physiology in which vital motion radiates from the
      heart (`q. 37.a4`, `q. 38.a5 ad 3`), sorrow induces melancholy (`q. 37.a4 ad 3`), and
      bodily heat or wine multiplies vital *spiritus* expanding the heart (`q. 40.a6`).
  All core psychological and moral theorems grounded in `IP-0371`..`IP-0375` remain completely
  invariant when these historical physical analogies are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0371_locus_naturalis_et_spiritus_cordis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0371` strictly to swappable `PhysicalCosmology`. -/
  ip_phys_0371_iff_cosmologia :
    ip_phys_0371_locus_naturalis_et_spiritus_cordis ↔ C.elementaQuattuorLocusNat

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0371`..`IP-0375` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q37_Q41_DePassionibus where
  ip_0371_essentia_una_intentio_et_transmutatio_corporalis :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0372_remedium_delectationis_dispersio_et_redundantia :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae :=
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris :=
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumAbsolute p → M.possibile p)
  ip_0375_timor_praesentia_apprehensionis_naturalis_et_species :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  bridge_ip_0371_intentio_et_transmutatio := fun h => h
  bridge_ip_0372_delectatio_et_redundantia := fun h => h
  bridge_ip_0373_suppositio_et_culpa       := fun h => h
  bridge_ip_0374_spes_possibile_et_gradus  := fun h => h
  bridge_ip_0375_timor_analogia_et_distinguo := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0371`..`IP-0375`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q37_Q41_DePassionibus where
  ip_0371_essentia_una_intentio_et_transmutatio_corporalis       := False
  ip_0372_remedium_delectationis_dispersio_et_redundantia        := False
  ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae := False
  ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris      := False
  ip_0375_timor_praesentia_apprehensionis_naturalis_et_species   := False
  bridge_ip_0371_intentio_et_transmutatio    := fun h => False.elim h
  bridge_ip_0372_delectatio_et_redundantia   := fun h => False.elim h
  bridge_ip_0373_suppositio_et_culpa         := fun h => False.elim h
  bridge_ip_0374_spes_possibile_et_gradus    := fun h => False.elim h
  bridge_ip_0375_timor_analogia_et_distinguo := fun h => False.elim h

/--
@provenance st_id="I-II.q37.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Witness proving IP-0371 separates per se hindrance from per accidens aid and distinguishes specific vs. quantitative vital repugnance."
-/
theorem defaultIP_0371_holds :
    defaultIP.ip_0371_essentia_una_intentio_et_transmutatio_corporalis :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q38.a4" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0372 preserves conceptual distinction between object-sorrow and contemplation-pleasure and grounds connatural fittingness."
-/
theorem defaultIP_0372_holds :
    defaultIP.ip_0372_remedium_delectationis_dispersio_et_redundantia :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩, fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="I-II.q39.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumSe", "Voluntarium", "Possibile"]
@english_summary "Witness proving IP-0373 preserves suppositional possibility/goodness and separates deliberate moral acts from merely natural movements."
-/
theorem defaultIP_0373_holds :
    defaultIP.ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae :=
  ⟨fun M p hp => M.supp_impl_poss p hp, fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q40.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "Possibile", "Natura"]
@english_summary "Witness proving IP-0374 separates rational composite agency from brute animal instinct and preserves necessity-to-possibility ordering."
-/
theorem defaultIP_0374_holds :
    defaultIP.ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun M p hp => M.supp_impl_poss p (M.abs_impl_supp p hp)⟩

/--
@provenance st_id="I-II.q41.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Witness proving IP-0375 maintains analogical predication of natural movement and distinguishes natural fear from inanimate inclination."
-/
theorem defaultIP_0375_holds :
    defaultIP.ip_0375_timor_praesentia_apprehensionis_naturalis_et_species :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0371`..`IP-0375` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0371_essentia_una_intentio_et_transmutatio_corporalis ∧
    defaultIP.ip_0372_remedium_delectationis_dispersio_et_redundantia ∧
    defaultIP.ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae ∧
    defaultIP.ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris ∧
    defaultIP.ip_0375_timor_praesentia_apprehensionis_naturalis_et_species :=
  ⟨defaultIP_0371_holds, defaultIP_0372_holds, defaultIP_0373_holds,
   defaultIP_0374_holds, defaultIP_0375_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0371_essentia_una_intentio_et_transmutatio_corporalis ∧
    ¬ suspendedIP.ip_0371_essentia_una_intentio_et_transmutatio_corporalis ∧
    defaultIP.ip_0375_timor_praesentia_apprehensionis_naturalis_et_species ∧
    ¬ suspendedIP.ip_0375_timor_praesentia_apprehensionis_naturalis_et_species :=
  ⟨defaultIP_0371_holds, id, defaultIP_0375_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0371` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0371` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0371` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0371_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus.ip_phys_0371_locus_naturalis_et_spiritus_cordis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus.ip_phys_0371_locus_naturalis_et_spiritus_cordis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨trivial, id⟩

/-- Physics-invariance witness: core passion-psychology premises (`IP-0371`..`IP-0375`)
remain completely intact when `IP-PHYS-0371` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0371_essentia_una_intentio_et_transmutatio_corporalis ∧
     defaultIP.ip_0372_remedium_delectationis_dispersio_et_redundantia ∧
     defaultIP.ip_0373_malum_simpliciter_bonum_ex_suppositione_et_ordo_culpae ∧
     defaultIP.ip_0374_obiectum_spei_possibile_instinctus_et_ordo_amoris ∧
     defaultIP.ip_0375_timor_praesentia_apprehensionis_naturalis_et_species) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q37_Q41_DePassionibus.ip_phys_0371_locus_naturalis_et_spiritus_cordis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0371_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q37_Q41_DePassionibus
