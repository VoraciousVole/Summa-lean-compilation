import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Vestigium", "Mens", "Natura", "Ratio", "Esse", "Gratia", "Virtus", "Beatitudo", "Dominium", "BonumCommune", "Simpliciter", "SecundumQuid", "Conveniens", "CorpusCaeleste", "GeneratioAequivoca"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0931, IP-0941, IP-0951, IP-0961, IP-0971; IP-I_Q93_Q97_DeHomine-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0931 for flagged article I.q97.a1) for cluster I_Q93_Q97_DeHomine (ST I, qq. 93-97, 25 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q93_Q97_DeHomine

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0931` .. `IP-0971`) -/

/--
@provenance st_id="I.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Vestigium", "Mens", "PersonaDivina", "Simpliciter", "SecundumQuid", "SubstantiaSeparata"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0931, IP-0941, IP-0951, IP-0961, IP-0971) presupposed across ST I, qq. 93-97 (De Homine: image of God, first man's knowledge, grace and virtues, mastership, and bodily state in innocence) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesI_Q93_Q97_DeHomine where
  /--
  `IP-0931` (`IP-I_Q93_Q97_DeHomine-1`; `ST I, q. 93, aa. 1-9`; Augustine *QQ. LXXXIII* q. 74,
  *De Trin.* XIV.7-8; Aristotle *Metaph.* V.15, *De Anima* III):
  Exemplar-imitation hierarchy of *imago* vs. *vestigium* and Trinitarian mental acts —
  an *imago* adds to generic *similitudo* origin by imitation (*expressum ex alio*) without
  requiring *aequalitas*, and demands specific representation (*repraesentatio speciei*) rather
  than common or generic likeness (*vestigium*). Because rational creatures imitate God
  specifically in intellect and will (`mens`), the image of God resides *simpliciter* in the
  mind (more perfectly in `substantiaSeparataAngelus` than in man as regards intellectual `natura`,
  with only *secundum quid* secondary bodily similitudes), chiefly in actual acts of knowing
  (*verbum*) and loving (*amor*) God, across the threefold grades of natural aptitude, grace,
  and glory, while *similitudo* either precedes as quality or follows as moral perfection.
  -/
  ip_0931_imago_mentis_et_repraesentatio_trinitatis : Prop

  /--
  `IP-0941` (`IP-I_Q93_Q97_DeHomine-2`; `ST I, q. 94, aa. 1-4`; Aristotle *Metaph.* IX.8,
  *De Anima* III.4-7; Augustine *De Gen. ad lit.* XI-XII):
  Priority of actual perfection, beatific-vision indefectibility, and connatural phantasmal
  intellection — in the natural order act precedes potency (*perfectum praecedit imperfectum*), so
  the first man was instituted in bodily and intellectual perfection as principle of generation,
  instruction, and governance for posterity, endowed with infused knowledge of all natural things
  and truths suited to his state. Distinguishing the soul's natural mode of union (*anima
  coniuncta* knowing through phantasms vs. *animaSeparata*) from integrity vs. corruption, Adam
  neither saw God *per essentiam* in ordinary life (since seeing `Beatitudo` fixes the will
  immovably against sin) nor saw separated angelic essences directly, yet could not assent to
  falsehood within his ordered knowledge.
  -/
  ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata : Prop

  /--
  `IP-0951` (`IP-I_Q93_Q97_DeHomine-3`; `ST I, q. 95, aa. 1-4`; *Eccl.* 7:30; Aristotle
  *Eth. Nic.* II-III; Augustine *De Civ. Dei* XIV.10):
  Threefold rectitude of original justice (*rectitudo primi status*) and grace-rooted virtue —
  primitive rectitude consisted in a causal hierarchy of three subjections: reason subject to
  God (`gratia`), the lower powers subject to reason, and the body subject to the soul, wherein
  the first subjection efficiently caused the second and third. Hence the first man was created
  in `gratia`, possessed all `virtus` habits compatible with sinlessness (excluding only
  imperfection-presupposing virtues *simpliciter* such as penance), experienced only passions
  ordered to present or anticipated good (*amor*, *gaudium*) without *timor* or *dolor*, and
  performed meritorious acts measured by charity's root and proportional facility.
  -/
  ip_0951_rectitudo_gratiae_passiones_et_virtutes : Prop

  /--
  `IP-0961` (`IP-I_Q93_Q97_DeHomine-4`; `ST I, q. 96, aa. 1-4`; Aristotle *Politics* I.2, 5,
  *Physics* II; *Gen.* 1:26):
  Teleological microcosm-order of natural mastership and non-servile political governance —
  man in a manner contains all lower grades of being (*intellectus*, *vires sensitivae*, *vires
  naturales*, *corpus*), and nature orders the imperfect to the perfect; hence before sin all
  sub-rational creatures were naturally subject to man (excluding angels, since reason stands as
  master), while inequalities of sex, age, and free-will progress in justice and knowledge would
  still arise. Crucially, `dominium` is non-univocal: servile subjection (*dominium servile*,
  using another for private utility) is penal and excluded from innocence, whereas directive
  governance of free persons (*causa sui*) toward `BonumCommune` is natural and would have obtained.
  -/
  ip_0961_ordo_dominii_naturalis_et_bonum_commune : Prop

  /--
  `IP-0971` (`IP-I_Q93_Q97_DeHomine-5`; `ST I, q. 97, aa. 1-4`; Aristotle *Metaph.* X.10,
  *De Gener. et Corr.* I.5; Augustine *Ep. ad Dioscor.*):
  Threefold incorruptibility, passibility *secundum quid*, and animal-life preservation —
  incorruptibility divides into natural *ex parte materiae*, glorious *ex parte formae* (beatific
  redundancy rendering the resurrected body spiritual without need of food), and preternatural
  *ex parte causae efficientis* (a supernatural gift of grace enabling the soul to preserve a
  naturally corruptible body from dissolution while subject to God). Hence in innocence man was
  immortal by efficient grace, impassible against harmful alteration (*passio proprie*) yet
  passible to perfecting reception (*passio communiter* in sense and intellect), and lived an
  *animal life* needing ordinary food against loss of moisture plus the *tree of life* against
  progressive attenuation of mixed extraneous nutriment.
  -/
  ip_0971_incorruptibilitas_efficientis_et_vita_animalis : Prop

  /-- Bridge rule tying `IP-0931` to `OntologiaPrima` grade separation and Trinitarian relation distinction. -/
  bridge_IP_0931_gradus_et_trinitas :
    ip_0931_imago_mentis_et_repraesentatio_trinitatis →
    (∀ {U : Type} (O : OntologiaPrima U) (a h b : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus b = GradusEntis.substantiaCorporeaBruta →
      O.gradus a ≠ O.gradus h ∧ O.gradus h ≠ O.gradus b) ∧
    (∀ {E : Type} (T : SystemaTrinitarium E) (p q : PersonaDivina),
      p ≠ q → T.relatioConstitutiva p ≠ T.relatioConstitutiva q)

  /-- Bridge rule tying `IP-0941` to `StatusViae` separation between earthly *inVia* and beatific *comprehensorBeatus*. -/
  bridge_IP_0941_status_et_medium :
    ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    StatusViae.inVia ≠ StatusViae.animaSeparataBeata

  /-- Bridge rule tying `IP-0951` to `QualifiedPred` (`simpliciter` vs. `secundumQuid` virtues) and `GenusActus`. -/
  bridge_IP_0951_virtutes_distinguo :
    ip_0951_rectitudo_gratiae_passiones_et_virtutes →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis

  /-- Bridge rule tying `IP-0961` to `AnalogiaEntis` and `Lex` ordered to `BonumCommune`. -/
  bridge_IP_0961_dominium_et_lex :
    ip_0961_ordo_dominii_naturalis_et_bonum_commune →
    AnalogiaEntis.aequivocum ≠ AnalogiaEntis.univocum ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.estOrdinatioRationis)

  /-- Bridge rule tying `IP-0971` to `CausalitasModus` and `OrdoModalis` (`conveniens` vs. `necessariumAbsolute`). -/
  bridge_IP_0971_immortalitas_et_modalitas :
    ip_0971_incorruptibilitas_efficientis_et_vita_animalis →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0931`, `I.q97.a1`) -/

/--
@provenance st_id="I.q97.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "GeneratioAequivoca", "MateriaPrima", "Natura"]
@english_summary "Modular PhysicalCosmology hook isolating IP-PHYS-0931 (13th-century Aristotelian celestial-body incorruptibility ex parte materiae flagged in ST I, q. 97, a. 1, and equivocal generation illustration in I.q93.a2) so core theological anthropology in qq. 93-97 remains physics-invariant."
-/
structure PhysicalCosmologyPremisesI_Q93_Q97_DeHomine [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0931` (`IP-PHYS-I_Q93_Q97_DeHomine-1`; `ST I, q. 97, a. 1` [flagged], *respondeo*;
  cf. `ST I, q. 93, a. 2`, *respondeo*):
  Modular natural-philosophy hook isolating 13th-century Aristotelian physical assumptions:
  (1) in `I.q97.a1`, natural incorruptibility *ex parte materiae* is illustrated by heavenly
  bodies whose matter is supposedly in potentiality to one form only (`corpusCaelesteIncorruptibile`);
  and (2) in `I.q93.a2`, generic non-specific origination is illustrated by spontaneous generation
  of a worm from man (`generatioAequivocaPossibilis`). Because Adam's prelapsarian immortality
  was *ex parte causae efficientis* (grace preserving the body) rather than celestial-matter
  incorruptibility, all core premises `IP-0931..IP-0971` remain valid when these medieval physical
  hypotheses are detached.
  -/
  ip_phys_0931_corpus_caeleste_incorruptibile_et_generatio : Prop

  /-- Explicit linkage binding `IP-PHYS-0931` strictly to the swappable `PhysicalCosmology` fields. -/
  ip_phys_0931_iff_cosmologia :
    ip_phys_0931_corpus_caeleste_incorruptibile_et_generatio ↔
      (C.corpusCaelesteIncorruptibile ∧ C.generatioAequivocaPossibilis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0931..IP-0971` grounded purely in
`FormalSumma.Kernel` interfaces without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q93_Q97_DeHomine where
  ip_0931_imago_mentis_et_repraesentatio_trinitatis :=
    (∀ {U : Type} (O : OntologiaPrima U) (a h b : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus b = GradusEntis.substantiaCorporeaBruta →
      O.gradus a ≠ O.gradus h ∧ O.gradus h ≠ O.gradus b) ∧
    (∀ {E : Type} (T : SystemaTrinitarium E) (p q : PersonaDivina),
      p ≠ q → T.relatioConstitutiva p ≠ T.relatioConstitutiva q)
  ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    StatusViae.inVia ≠ StatusViae.animaSeparataBeata
  ip_0951_rectitudo_gratiae_passiones_et_virtutes :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_0961_ordo_dominii_naturalis_et_bonum_commune :=
    AnalogiaEntis.aequivocum ≠ AnalogiaEntis.univocum ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.estOrdinatioRationis)
  ip_0971_incorruptibilitas_efficientis_et_vita_animalis :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  bridge_IP_0931_gradus_et_trinitas      := fun h => h
  bridge_IP_0941_status_et_medium        := fun h => h
  bridge_IP_0951_virtutes_distinguo      := fun h => h
  bridge_IP_0961_dominium_et_lex         := fun h => h
  bridge_IP_0971_immortalitas_et_modalitas := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0931`..`IP-0971`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q93_Q97_DeHomine where
  ip_0931_imago_mentis_et_repraesentatio_trinitatis             := False
  ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata := False
  ip_0951_rectitudo_gratiae_passiones_et_virtutes               := False
  ip_0961_ordo_dominii_naturalis_et_bonum_commune               := False
  ip_0971_incorruptibilitas_efficientis_et_vita_animalis        := False
  bridge_IP_0931_gradus_et_trinitas        := False.elim
  bridge_IP_0941_status_et_medium          := False.elim
  bridge_IP_0951_virtutes_distinguo        := False.elim
  bridge_IP_0961_dominium_et_lex           := False.elim
  bridge_IP_0971_immortalitas_et_modalitas := False.elim

/--
@provenance st_id="I.q93.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "SubstantiaSeparata", "PersonaDivina", "RelatioOppositionis"]
@english_summary "Witness proving IP-0931 separates angelic, human-rational, and brute grades of being while preserving Trinitarian personal distinction."
-/
theorem defaultIP_0931_holds : defaultIP.ip_0931_imago_mentis_et_repraesentatio_trinitatis := by
  refine ⟨?_, ?_⟩
  · intro _ O a h b ha hh hb
    rw [ha, hh, hb]
    exact ⟨by decide, by decide⟩
  · intro _ T p q hpq
    exact T.distinctioOppositione p q hpq

/--
@provenance st_id="I.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["StatusViae", "Beatitudo", "AnimaSeparata"]
@english_summary "Witness proving IP-0941 keeps Adam's earthly status inVia distinct from beatific comprehension and the separate-soul state."
-/
theorem defaultIP_0941_holds : defaultIP.ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="I.q95.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Simpliciter", "SecundumQuid", "ActusHumanus"]
@english_summary "Witness proving IP-0951 preserves the simpliciter/secundum quid distinguo for innocence virtues and separates deliberate human acts."
-/
theorem defaultIP_0951_holds : defaultIP.ip_0951_rectitudo_gratiae_passiones_et_virtutes :=
  ⟨fun P x r hNS hS => distinguo_simpliciter_secundumQuid P x r hNS hS, by decide⟩

/--
@provenance st_id="I.q96.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Dominium", "BonumCommune", "OrdinatioRationis", "AnalogiaEntis"]
@english_summary "Witness proving IP-0961 distinguishes equivocal/analogical senses of dominium and grounds governance in Lex ordered to BonumCommune."
-/
theorem defaultIP_0961_holds : defaultIP.ip_0961_ordo_dominii_naturalis_et_bonum_commune :=
  ⟨by decide, fun _ hl => ⟨hl.2.1, hl.1⟩⟩

/--
@provenance st_id="I.q97.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausalitasModus", "Conveniens", "NecessariumAbsolute"]
@english_summary "Witness proving IP-0971 separates efficient/per-se preservation from material incorruptibility and keeps fittingness distinct from absolute necessity."
-/
theorem defaultIP_0971_holds : defaultIP.ip_0971_incorruptibilitas_efficientis_et_vita_animalis :=
  ⟨by decide, conveniens_non_est_necessariumAbsolute⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0931..IP-0971` without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0931_imago_mentis_et_repraesentatio_trinitatis ∧
    defaultIP.ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata ∧
    defaultIP.ip_0951_rectitudo_gratiae_passiones_et_virtutes ∧
    defaultIP.ip_0961_ordo_dominii_naturalis_et_bonum_commune ∧
    defaultIP.ip_0971_incorruptibilitas_efficientis_et_vita_animalis :=
  ⟨defaultIP_0931_holds, defaultIP_0941_holds, defaultIP_0951_holds,
   defaultIP_0961_holds, defaultIP_0971_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0931_imago_mentis_et_repraesentatio_trinitatis ∧
    ¬ suspendedIP.ip_0931_imago_mentis_et_repraesentatio_trinitatis ∧
    defaultIP.ip_0971_incorruptibilitas_efficientis_et_vita_animalis ∧
    ¬ suspendedIP.ip_0971_incorruptibilitas_efficientis_et_vita_animalis :=
  ⟨defaultIP_0931_holds, id, defaultIP_0971_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0931` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0931` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0931` (`I.q97.a1`) holds under
`AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0931_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine.ip_phys_0931_corpus_caeleste_incorruptibile_et_generatio
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine.ip_phys_0931_corpus_caeleste_incorruptibile_et_generatio
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core anthropological premises (`IP-0931..IP-0971`) remain intact
even when the medieval celestial-incorruptibility and spontaneous-generation hypotheses
(`IP-PHYS-0931`, `I.q97.a1`) fail under `ModernDetachedCosmology`. -/
theorem deHomine_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0931_imago_mentis_et_repraesentatio_trinitatis ∧
     defaultIP.ip_0941_perfectio_prima_beatitudo_et_cognitio_per_phantasmata ∧
     defaultIP.ip_0951_rectitudo_gratiae_passiones_et_virtutes ∧
     defaultIP.ip_0961_ordo_dominii_naturalis_et_bonum_commune ∧
     defaultIP.ip_0971_incorruptibilitas_efficientis_et_vita_animalis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q93_Q97_DeHomine.ip_phys_0931_corpus_caeleste_incorruptibile_et_generatio
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0931_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0931` .. `bridge_ip_0961`) -/

/-- Deductive bridge for `IP-0931`: the Trinitarian *imago Dei* in rational creatures mirrors personal distinction in one divine essence (`SystemaTrinitarium`) and separates rational from brute gradus (`OntologiaPrima`). -/
theorem bridge_ip_0931_imago_trinitatis_et_vestigium
    {Ess U : Type}
    (P : ImplicitPremisesI_Q93_Q97_DeHomine) (T : SystemaTrinitarium Ess)
    (O : OntologiaPrima U) (h b : U)
    (hIP : P.ip_0931_imago_mentis_et_repraesentatio_trinitatis)
    (hIm : P.ip_0931_imago_mentis_et_repraesentatio_trinitatis →
      O.gradus h = GradusEntis.substantiaCompositaRationalis ∧
      O.gradus b = GradusEntis.substantiaCorporeaBruta) :
    T.essentiaPersonae .pater = T.essentiaPersonae .filius ∧
    T.relatioConstitutiva .pater ≠ T.relatioConstitutiva .filius ∧
    O.gradus h ≠ O.gradus b := by
  rcases hIm hIP with ⟨hh, hb⟩
  refine ⟨(T.idemReCumEssentia .pater).trans (T.idemReCumEssentia .filius).symm,
          T.distinctioOppositione .pater .filius (by decide), ?_⟩
  rw [hh, hb]
  decide

/-- Deductive bridge for `IP-0951`: prelapsarian virtue and passional rectitude in `StatusViae.inVia` apply `distinguo_simpliciter_secundumQuid` while distinguishing `inVia` from `comprehensorBeatus`. -/
theorem bridge_ip_0951_iustitia_originalis_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q93_Q97_DeHomine) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (st : StatusViae)
    (hIP : P.ip_0951_rectitudo_gratiae_passiones_et_virtutes)
    (hRect : P.ip_0951_rectitudo_gratiae_passiones_et_virtutes →
      st = StatusViae.inVia ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    st ≠ StatusViae.comprehensorBeatus ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hRect hIP with ⟨hst, hNS, hSec⟩
  rw [hst]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0961`: directive political governance in innocence orders free subjects to `adBonumCommune` (`estLexVera`) with fitting modal possibility (`conv_impl_poss`). -/
theorem bridge_ip_0961_dominium_politicum_lex
    {Actus : Type}
    (P : ImplicitPremisesI_Q93_Q97_DeHomine) (M : OrdoModalis) (l : Lex Actus) (dom : Prop)
    (hIP : P.ip_0961_ordo_dominii_naturalis_et_bonum_commune)
    (hDom : P.ip_0961_ordo_dominii_naturalis_et_bonum_commune →
      estLexVera l ∧ M.conveniens dom) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ M.possibile dom := by
  rcases hDom hIP with ⟨hLex, hConv⟩
  exact ⟨hLex.1, hLex.2.1, M.conv_impl_poss dom hConv⟩

end FormalSumma.ImplicitPremises.I_Q93_Q97_DeHomine
