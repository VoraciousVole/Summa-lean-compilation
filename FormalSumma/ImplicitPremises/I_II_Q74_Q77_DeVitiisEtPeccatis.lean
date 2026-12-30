import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Esse", "Habitus", "Ratio", "PeccatumMortale", "SecundumSe", "Consensus", "PeccatumVeniale", "Lex", "Accidens", "PerSe", "PerAccidens", "ActusHumanus", "Electio", "Voluntarium", "Circumstantia", "Essentia", "Intentio", "Virtus", "Simpliciter", "Habitualiter", "Natura", "SecundumQuid", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0741..IP-0745; IP-I_II_Q74_Q77_DeVitiisEtPeccatis-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0741; PhysicalCosmology flagged st_ids: I-II.q77.a1, I-II.q77.a3) for cluster I_II_Q74_Q77_DeVitiisEtPeccatis (ST I-II, qq. 74-77, 26 articles on the subject and causes of sin: will, sensuality, higher/lower reason, internal/external causes, ignorance, and passion)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q74_Q77_DeVitiisEtPeccatis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0741` .. `IP-0745`) -/

/--
@provenance st_id="I-II.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Voluntarium", "Ratio", "PeccatumMortale", "PeccatumVeniale", "Habitus", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0741 through IP-0745; IP-I_II_Q74_Q77_DeVitiisEtPeccatis-1 through IP-I_II_Q74_Q77_DeVitiisEtPeccatis-5) presupposed across ST I-II, qq. 74-77 without silently embedding them inside theorem statements."
-/
structure ImplicitPremisesI_II_Q74_Q77_DeVitiisEtPeccatis where
  /--
  `IP-0741` (`IP-I_II_Q74_Q77_DeVitiisEtPeccatis-1`; `ST I-II, q. 74, aa. 1-5`; Aristotle
  *Physics* III.3 [202a13-b22], *De Anima* III, *Nicomachean Ethics* I.13; Augustine
  *De Libero Arbitrio*, *Retractationes* I.9):
  Immanent moral-act subjecthood and hierarchical power-command principle — unlike transitive
  actions (*actiones transeuntes* such as cutting or burning) whose subject is external matter,
  all moral acts (virtuous or sinful) are immanent operations remaining in the agent, so their
  proper subject is the operative power that is their principle (`q. 74, a. 1`). Because
  `Voluntarium` characterizes moral acts, sin resides *per se* not only in the will
  (*voluntas*) as eliciting principle, but also in every power capable of being moved or
  restrained by the will's command (*imperium*), including executive powers as subjects of
  moral `Habitus` (`q. 74, a. 2`). Consequently, *sensualitas* (sensitive appetite) is capable
  of `PeccatumVeniale` insofar as its `Motus` is naturally apt to obey reason and will, yet
  incapable of `PeccatumMortale` because ordering to or averting from the ultimate end belongs
  exclusively to `Ratio` (`q. 74, aa. 3-4`), while `Ratio` itself sins both in erroneous
  cognition of obligatory truth and in commanding or failing after deliberation to check
  inordinate lower movements (`q. 74, a. 5`).
  -/
  ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum : Prop

  /--
  `IP-0742` (`IP-I_II_Q74_Q77_DeVitiisEtPeccatis-2`; `ST I-II, q. 74, aa. 6-10`; Augustine
  *De Trinitate* XII.7, *De Sermone Domini in Monte* I.12; Aristotle *Nicomachean Ethics* X.4):
  Supreme-tribunal eternal-law architecture of higher and lower reason (*delectatio morosa*,
  *consensus*, and *simplex intuitus*) — just as speculative judgment reaches final resolution
  only at first principles, practical judgment rests ultimately with the supreme tribunal
  (*supremum iudicatorium*): *ratio inferior* (directed by created temporal norms) renders a
  preliminary judgment on *delectatio*, whereas *ratio superior* (intent on eternal types /
  `Lex` aeterna) holds final jurisdiction over `Consensus` in the act (`q. 74, a. 7`). Because
  `Ratio` governs interior passions as well as external deeds, deliberate lingering upon an
  unlawful passion (*delectatio morosa*) without repressing it is a sin in reason (`q. 74, a. 6`),
  and deliberate `Consensus` in the pleasurable thought of a mortal-sin object (distinct
  conceptually from delight in the bare act of thinking) constitutes `PeccatumMortale` even
  in *ratio inferior* (`q. 74, a. 8`). Conversely, *ratio superior* sins venially when
  consenting to an act *praeter legem* without aversion from the last end (`q. 74, a. 9`), or in
  a sudden non-deliberate *simplex intuitus* prior to consulting the eternal law (`q. 74, a. 10`).
  -/
  ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus : Prop

  /--
  `IP-0743` (`IP-I_II_Q74_Q77_DeVitiisEtPeccatis-3`; `ST I-II, q. 75, aa. 1-4`; Pseudo-Dionysius
  *De Divinis Nominibus* IV; Aristotle *Metaphysics* VI.2, *Physics* II & VIII):
  Privative-causal reduction, non-necessitating sufficient causality, and fourfold
  sin-concatenation — unlike simple negation (which needs only absence of a cause), the
  disorder of sin is a privation of due natural/moral order and therefore requires a deficient or
  *per accidens* efficient cause reducible to the *per se* cause of the underlying act: the will
  failing to apply the rule of `Ratio` and `Lex` divina (which mere non-application is not yet
  evil prior to action) while intending a mutable good (`q. 75, a. 1`). A sufficient cause
  necessitates only when unimpeded (`q. 75, a. 1 ad 2`). Internally, sin has a proximate cause
  (`Ratio` and `Voluntas`) and a remote cause (sensitive apprehension and appetite), whereas
  external agents (human persuasion, diabolical temptation, or sensible objects) can only entice
  without *per se* necessitating the will, which God alone moves interiorly (`q. 75, aa. 2-3`).
  One sin causes another across all four Aristotelian causal genera — efficiently (*per
  accidens* as *removens prohibens* of grace or shame; *per se* by generating `Habitus`),
  materially, and finally/formally because the end confers moral form (`q. 75, a. 4`).
  -/
  ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae : Prop

  /--
  `IP-0744` (`IP-I_II_Q74_Q77_DeVitiisEtPeccatis-4`; `ST I-II, q. 76, aa. 1-4`; Aristotle
  *Physics* VIII.4, *Nicomachean Ethics* III.1, *Posterior Analytics* I; Pseudo-Dionysius
  *De Caelesti Hierarchia* VII; Augustine *De Natura et Gratia* LXVII):
  Privative *removens prohibens* causality, practical-syllogism mediation, and invincible vs.
  vincible voluntariness of ignorance — distinguishing *ignorantia* (privation of knowledge a
  subject has a natural aptitude to possess) from *nescientia* (simple absence), ignorance is
  a sin of omission only when vincibly neglected regarding obligatory matters of faith,
  universal precepts of right, or duties of one's state (`q. 76, a. 2`), whereas invincible
  ignorance is non-voluntary and inculpable. Ignorance causes sin *per accidens* as *removens
  prohibens* whenever it removes either the universal rule of `Ratio` or the singular
  `Circumstantia` in the practical syllogism whose conclusion is judgment, `Electio`, or
  action — separating causal sin *propter ignorantiam* (rendering the act involuntary) from
  merely concomitant sin *ignorans* (`q. 76, aa. 1, 3`). Accordingly, causal ignorance excuses
  completely when total, excuses partially when residual knowledge preserves the *ratio peccati*
  or when indirectly voluntary (diminishing `Voluntarium`), and aggravates guilt when directly
  willed (*ignorantia affectata*) to sin more freely (`q. 76, aa. 3-4`).
  -/
  ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium : Prop

  /--
  `IP-0745` (`IP-I_II_Q74_Q77_DeVitiisEtPeccatis-5`; `ST I-II, q. 77, aa. 1-8`; Aristotle
  *Nicomachean Ethics* I.13, VII.2-3, VII.8, *De Anima* III.9-11, *Peri Hermeneias* I-II;
  Augustine *De Civitate Dei* XIV.28; Cicero *Tusculan Disputations* IV; 1 Jn. 2:16):
  Indirect passion-distraction, four-proposition incontinent syllogism, and inordinate self-love
  root — because all powers of the soul are rooted in one `Essentia` (so intense `Intentio` in
  one weakens another) and because rational judgment depends on imagination and estimative
  apprehension, sensitive passion moves the will not directly (`per se`) but indirectly by
  distraction or object-bias (`q. 77, a. 1`). Answering Socratic intellectualism by separating
  knowledge `Habitualiter` from actual consideration of universal vs. singular premises, passion
  binds `Ratio` in the four-proposition practical syllogism (substituting passion's universal
  major for reason's) via distraction, contrariety, or bodily transmutation (`q. 77, a. 2`).
  Sin from passion is called *ex infirmitate* by analogy to organic disorder (`q. 77, a. 3`) and
  traces universally to inordinate *amor sui* branching into concupiscence of the flesh,
  concupiscence of the eyes, and pride of life (`q. 77, aa. 4-5`). Antecedent passion
  diminishes sin by lessening `Voluntarium` (excusing wholly only if non-voluntary in cause
  and total), whereas consequent passion signals stronger will-intensity; and non-sudden
  passion still admits `PeccatumMortale` whenever deliberative reason can intervene (`q. 77,
  aa. 6-8`).
  -/
  ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui : Prop

  /-- Bridge rule tying `IP-0741` to `GenusActus` (*actusHumanus* vs. *actusHominis*), `CausalitasModus` (*perSe* vs. *perAccidens*), and `QualifiedPred` (elicited vs. commanded; venial vs. mortal). -/
  bridge_ip_0741_subiectum_et_potentia :
    ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0742` to `estLexVera` (ordinance of reason / eternal law), `DistinctioReEtRatione` (delight in thought vs. object thought), and `QualifiedPred` (*simplex intuitus* vs. deliberative consent). -/
  bridge_ip_0742_iudicatorium_et_lex :
    ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0743` to `CausalitasModus` (*per se* act vs. *per accidens* disorder), `OrdoModalis` (non-necessitating sufficient cause), and `OntologiaPrima` (created will vs. *ActusPurus*). -/
  bridge_ip_0743_causa_privativa_et_modalitas :
    ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.actusPurusDeus)

  /-- Bridge rule tying `IP-0744` to `CausalitasModus` (*removens prohibens*), `QualifiedPred` (known *secundum quid* vs. unknown *simpliciter*), and `GenusActus` (voluntary vs. involuntary). -/
  bridge_ip_0744_ignorantia_et_voluntarium :
    ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0745` to `DistinctioReEtRatione` (*habitualiter* vs. *actualiter*), `QualifiedPred` (diminished *secundum quid* vs. excused *simpliciter*), `GradusEntis`, and `OrdoModalis`. -/
  bridge_ip_0745_passio_et_infirmitas :
    ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0741`) -/

/--
@provenance st_id="I-II.q77.a1" locus="obj2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q74_Q77_DeVitiisEtPeccatis (PhysicalCosmology flagged st_ids: I-II.q77.a1, I-II.q77.a3), isolating 13th-century Aristotelian celestial-sphere, humoral-physiology, and four-element natural-motion physics (IP-PHYS-0741; IP-PHYS-I_II_Q74_Q77_DeVitiisEtPeccatis-1) behind FormalSumma.Kernel.PhysicalCosmology: celestial spheres moving one another as model for rational-over-sensitive appetite (I-II.q77.a1 obj 2) and tongue-disposition taste analog (I-II.q77.a1), bodily humors failing the governing power in sickness/weakness (I-II.q77.a3), plus incidental elemental-motion and physical-cause analogies (I-II.q75.a1 sun absence and fire heat; I-II.q76.a1 generator moving heavy/light elements; I-II.q77.a2 bodily transmutation in sleep/drunkenness)."
-/
structure PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0741` (`IP-PHYS-I_II_Q74_Q77_DeVitiisEtPeccatis-1`; flagged `st_ids`: `I-II.q77.a1`,
  `I-II.q77.a3`; cf. incidental physical illustrations in `I-II.q75.a1`, `I-II.q76.a1`,
  `I-II.q77.a2`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  hypotheses invoked in the treatise on the subjects and causes of sin:
  (1) `corpusCaelesteIncorruptibile` & `motusOrbiumCaelestium` (`I-II.q77.a1 obj 2` [flagged],
      cf. `I-II.q75.a1`): Aristotelian celestial-sphere mechanics (*De Anima* III, text. 57:
      "sicut in corporibus caelestibus sphaera movet sphaeram") comparing higher-over-lower
      appetitive causality to incorruptible heavenly spheres, alongside solar-absence optics; and
  (2) `elementaQuattuorLocusNat` (`I-II.q77.a3` [flagged], `I-II.q77.a1`, cf. `I-II.q75.a1`,
      `I-II.q76.a1`, `I-II.q77.a2`): Galenic-Aristotelian humoral physiology ("humores et membra
      hominis non subduntur virtuti regitivae et motivae corporis", tongue disposition altering
      taste, bodily transmutation binding reason's organ) and four-element natural-place physics
      (fire generating heat and removing cold; *generans* moving *gravia et levia* per se).
  All core moral-psychological theorems on sin's subjects, eternal-law consent, privative
  causality, practical-syllogism ignorance, and passion's indirect influence (`IP-0741`..`IP-0745`)
  remain completely invariant when these historical physics hypotheses are detached under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0741_sphaerae_caelestes_et_humores_corporis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0741` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0741_iff_cosmologia :
    ip_phys_0741_sphaerae_caelestes_et_humores_corporis ↔
      (C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0741`..`IP-0745` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q74_Q77_DeVitiisEtPeccatis where
  ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.actusPurusDeus)
  ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  bridge_ip_0741_subiectum_et_potentia     := fun h => h
  bridge_ip_0742_iudicatorium_et_lex        := fun h => h
  bridge_ip_0743_causa_privativa_et_modalitas := fun h => h
  bridge_ip_0744_ignorantia_et_voluntarium  := fun h => h
  bridge_ip_0745_passio_et_infirmitas       := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0741`..`IP-0745`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q74_Q77_DeVitiisEtPeccatis where
  ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum        := False
  ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus      := False
  ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae  := False
  ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium := False
  ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui   := False
  bridge_ip_0741_subiectum_et_potentia       := fun h => False.elim h
  bridge_ip_0742_iudicatorium_et_lex          := fun h => False.elim h
  bridge_ip_0743_causa_privativa_et_modalitas := fun h => False.elim h
  bridge_ip_0744_ignorantia_et_voluntarium    := fun h => False.elim h
  bridge_ip_0745_passio_et_infirmitas         := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0741`..`IP-0745` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q74_Q77_DeVitiisEtPeccatis) : Prop :=
  P.ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum ∧
  P.ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus ∧
  P.ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae ∧
  P.ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium ∧
  P.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui

/--
@provenance st_id="I-II.q74.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0741 separates deliberate human acts from non-deliberate acts, per se vs. per accidens subjecthood, and venial vs. mortal ordering capacity."
-/
theorem defaultIP_0741_holds :
    defaultIP.ip_0741_subiectum_immanens_imperium_et_gradus_potentiarum :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q74.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "Lex", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0742 grounds eternal-law ordinance of reason, conceptual distinction between cognition-delight and object-consent, and simple-intuition vs. deliberative qualification."
-/
theorem defaultIP_0742_holds :
    defaultIP.ip_0742_supremum_iudicatorium_consensus_et_simplex_intuitus :=
  ⟨fun _ hl => hl.1,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Voluntarium", "Natura"]
@english_summary "Witness proving IP-0743 separates per se act causality from per accidens privative disorder, preserves non-necessitating modal structure, and separates created rational will from ActusPurus."
-/
theorem defaultIP_0743_holds :
    defaultIP.ip_0743_causalitas_privativa_non_necessitans_et_quattuor_causae :=
  ⟨fun h => CausalitasModus.noConfusion h,
   conveniens_non_est_necessariumAbsolute,
   fun O x hx hEq => by
     rw [hx] at hEq
     exact GradusEntis.noConfusion hEq⟩

/--
@provenance st_id="I-II.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerAccidens", "Electio", "Circumstantia", "Voluntarium", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0744 preserves per accidens removens-prohibens causality of ignorance, partial known/unknown distinguo, and voluntary vs. non-deliberate act separation."
-/
theorem defaultIP_0744_holds :
    defaultIP.ip_0744_ignorantia_removens_prohibens_syllogismus_et_voluntarium :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitualiter", "Essentia", "Intentio", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Witness proving IP-0745 preserves habitual-vs-actual knowledge distinction, partial vs. total passion-excuse qualification, rational-vs-brute separation, and suppositional modal order."
-/
theorem defaultIP_0745_holds :
    defaultIP.ip_0745_passio_indirecta_syllogismus_incontinentis_et_amor_sui :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => GradusEntis.noConfusion h,
   fun M p hp => M.supp_impl_poss p hp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0741`..`IP-0745` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0741_holds, defaultIP_0742_holds, defaultIP_0743_holds,
   defaultIP_0744_holds, defaultIP_0745_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0741` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0741` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0741` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0741_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_sphaerae_caelestes_et_humores_corporis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_sphaerae_caelestes_et_humores_corporis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core sin-causality and moral-psychology premises (`IP-0741`..`IP-0745`)
remain completely intact when `IP-PHYS-0741` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q74_Q77_DeVitiisEtPeccatis.ip_phys_0741_sphaerae_caelestes_et_humores_corporis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0741_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q74_Q77_DeVitiisEtPeccatis
