import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Habitualiter", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia", "Esse", "Essentia", "Motus", "Persona"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1231..IP-1235) and the modular PhysicalCosmology presupposition (IP-PHYS-1231; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q123_Q127_DeFortitudine (ST II-II, qq. 123-127, 25 articles on fortitude, martyrdom, fear, fearlessness, and daring)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine

open FormalSumma.Kernel

/-- Distinct subject carrier separating evaluated fortitude/passion theses from qualifying `Ratio` respects. -/
structure SubiectumFortitudinis where
  titulus : String
  deriving DecidableEq, Repr

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1231` .. `IP-1235`) -/

/--
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "BonumCommune", "Simpliciter", "SecundumQuid", "MediumRationis"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1231..IP-1235) presupposed across ST II-II, qq. 123-127 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q123_Q127_DeFortitudine where
  /--
  `IP-1231` (`ST II-II, q. 123, aa. 1-5, 11-12`; cf. `ST I-II, q. 61, aa. 3-4`; Aristotle *Nic. Eth.*
  II, 6; III, 6-9; Augustine *De Moribus Eccl.* XV; *De Trin.* VI):
  General-vs.-special virtue architecture, hierarchy of bodily evils, and cardinal-virtue ranking —
  virtue makes both its possessor and its operation good (*bonum facit habentem et opus eius*).
  *Fortitudo* names both a general condition of every virtue (firmness of mind) and a special
  cardinal virtue (`MediumVirtutis.mediumRationis`) concerned chiefly with restraining fear and
  secondarily with moderating daring regarding dangers of death—the greatest of natural bodily
  evils—properly in battle for the `BonumCommune` and analogously in other deadly perils. Among the
  four cardinal virtues *simpliciter*, prudence (directing reason) precedes justice (ordering
  human affairs to the common good), which precedes fortitude, which precedes temperance; yet
  fortitude excels *secundum quid* in firmness against the greatest sensible terror.
  -/
  ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium : Prop

  /--
  `IP-1232` (`ST II-II, q. 123, aa. 6-10`; cf. Aristotle *Nic. Eth.* III, 7-9; `ST I-II, q. 24, a. 2`;
  `q. 31, aa. 3-5`):
  Priority of endurance (*sustinere*) over attack (*aggredi*), twofold end of courageous action,
  coexistence of spiritual delight with sensible sorrow, sudden manifestation vs. premeditated
  choice, and instrumental anger — enduring a stronger, present, and prolonged evil is harder and
  more proper to fortitude than attacking. Every courageous `GenusActus.actusHumanus` bears a
  proximate end (the good of its own `Habitus`) and an ultimate end (`Beatitudo`/God). Spiritual
  delight in rational honor coexists with sensible sorrow from bodily pain (which can hinder actual
  fruition without destroying rational delight). Sudden dangers best manifest a pre-existing
  habit, whereas rational forethought prepares deliberate choice. Anger moderated by reason serves
  instrumentally in attack (*aggredi*), never as blind passion overriding reason or in pure
  endurance (*sustinere*).
  -/
  ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis : Prop

  /--
  `IP-1233` (`ST II-II, q. 124, aa. 1-5`; cf. `ST I-II, q. 18, a. 6`; 1 Cor. 13:3; Augustine
  *De Civ. Dei*; Cyprian):
  Elicited-vs.-commanded act distinction in martyrdom, actual death as essential *de ratione*, and
  analogical faith-causality — a single `GenusActus.actusHumanus` may be elicited by one virtue
  (*fortitudo*) while commanded (`Imperium`) by a higher virtue (*caritas*), being *idem re* yet
  *differens ratione* (`DistinctioReEtRatione`). Martyrdom is thus elicited by fortitude as
  steadfast endurance of death and commanded by charity as formal motive, making it the greatest
  act *secundum quid* (as proof of charity and supreme act within fortitude's genus) while charity
  itself remains superior *simpliciter*. Because witness (*testimonium*) proves contempt for all
  temporal goods up to life itself, actual death is *de ratione martyrii*; non-fatal suffering is
  martyrdom only by likeness (`SecundumQuid`). Faith is the proper cause of martyrdom, encompassing
  every virtuous good referred to God and divine truth.
  -/
  ip_1233_martyrium_elicitum_imperatum_et_causa_fidei : Prop

  /--
  `IP-1234` (`ST II-II, q. 125, aa. 1-4`; cf. Aristotle *Nic. Eth.* III, 1; `ST I-II, q. 6, a. 6`;
  `q. 43, a. 1`; `q. 73, a. 5`):
  Sin as inordination against right reason, mortal-vs.-venial gravity, and Aristotelian mixed
  voluntariness (*mixtum voluntarium*) under fear — fear becomes sinful (`Vitium`) only when it
  departs from the rule of `Ratio`; it is a `PeccatumMortale` when it turns the will away from God
  or violates divine law/charity, and a `PeccatumVeniale` when compatible with charity. Under
  Aristotle's *mixtum voluntarium*, an act done from fear remains *voluntarium simpliciter*
  (chosen here and now to evade a feared evil) though *involuntarium secundum quid* (contrary to
  unqualified wish apart from the threat). Therefore fear never excuses from sin *simpliciter*,
  though it diminishes sin proportionally to diminished voluntariness and excuses *secundum quid*
  when it overwhelms the use of reason.
  -/
  ip_1234_timor_inordinatus_et_voluntarium_mixtum : Prop

  /--
  `IP-1235` (`ST II-II, qq. 126-127`; cf. Aristotle *Nic. Eth.* III, 7; `ST I-II, q. 23, a. 1`;
  `q. 55`; Augustine *De Civ. Dei* XIV, 7):
  Priority of love over fear and the threefold Aristotelian mean flanking fortitude — because fear
  arises from love of a threatened good, fearlessness (*intimiditas*) is sinful when caused by
  defect of due love, pride, or dullness of mind (whereas confidence grounded in divine hope is
  blameless). Daring (*audacia*) as a sensitive appetite movement is morally indifferent
  *secundum se* and becomes sinful only by excess beyond `MediumVirtutis.mediumRationis`. Thus
  fortitude occupies the rational mean between excessive fear (*timor inordinatus*) and deficient
  fear (*intimiditas*) on the one hand, and excessive daring (*audacia inordinata*) on the other.
  -/
  ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium : Prop

  /-- Bridge rule tying `IP-1231` to `MediumVirtutis.mediumRationis`, `CausalitasModus`, and `QualifiedPred` (general condition vs. special virtue; cardinal ranking *simpliciter* vs. *secundum quid*). -/
  bridge_ip_1231_fortitudo_et_cardinales :
    ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes") ∧
      P.secundumQuid (Ratio.mk "firmitasContraTimoremMortis") (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes"))

  /-- Bridge rule tying `IP-1232` to `GenusActus`, `OrdoModalis` (fittingness of instrumental anger in attack without absolute necessity), and `DistinctioReEtRatione` (proximate vs. ultimate end). -/
  bridge_ip_1232_sustinere_et_finis :
    ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusFortitudinis") (Ratio.mk "actusFortitudinis") ∧
      D.differensRatione (Ratio.mk "finisProximusBonumHabitus") (Ratio.mk "finisUltimusBeatitudo"))

  /-- Bridge rule tying `IP-1233` to `DistinctioReEtRatione` (elicited by fortitude vs. commanded by charity), `QualifiedPred` (martyrdom perfection *secundum quid* vs. *simpliciter*), and `GradusEntis`. -/
  bridge_ip_1233_martyrium_et_imperium :
    ip_1233_martyrium_elicitum_imperatum_et_causa_fidei →
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusMartyrii") (Ratio.mk "actusMartyrii") ∧
      D.differensRatione (Ratio.mk "elicitusAFortitudine") (Ratio.mk "imperatusACaritate")) ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "martyriumPraestatCaritati") ∧
      P.secundumQuid (Ratio.mk "excellensGenusActusFortitudinis") (SubiectumFortitudinis.mk "martyriumPraestatCaritati"))

  /-- Bridge rule tying `IP-1234` to `QualifiedPred` (*voluntarium simpliciter* vs. *involuntarium secundum quid*) and `StatusViae` (*inVia* moral culpability). -/
  bridge_ip_1234_timor_et_voluntarium :
    ip_1234_timor_inordinatus_et_voluntarium_mixtum →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      P.simpliciter (SubiectumFortitudinis.mk "actusExMetuVoluntarius") ∧
      P.secundumQuid (Ratio.mk "involuntariumMixtum") (SubiectumFortitudinis.mk "actusExMetuVoluntarius")) ∧
    (∃ (Q : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ Q.simpliciter (SubiectumFortitudinis.mk "timorExcusatAPeccato") ∧
      Q.secundumQuid (Ratio.mk "cumTollitUsumRationis") (SubiectumFortitudinis.mk "timorExcusatAPeccato"))

  /-- Bridge rule tying `IP-1235` to `MediumVirtutis.mediumRationis`, `AnalogiaEntis`, and `QualifiedPred` (daring indifferent *secundum se*, sinful *secundum quid* by excess). -/
  bridge_ip_1235_intimiditas_et_audacia :
    ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
      P.secundumQuid (Ratio.mk "excessusUltraMediumRationis") (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum"))

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1231`) -/

/--
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "Natura", "Motus", "Esse"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q123_Q127_DeFortitudine (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy presuppositions behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine [PhysicalCosmology] where
  /--
  `IP-PHYS-1231` (PhysicalCosmology flagged `st_ids`: none; isolating incidental medieval
  corporeal/elemental presuppositions accompanying moral-passion discourse in `ST II-II, qq. 123-127`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  hypotheses (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`) strictly behind
  `PhysicalCosmology`. All five core moral-virtue bridge premises (`IP-1231`..`IP-1235`) remain
  completely invariant when `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1231_incidental_natural_philosophy : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1231` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1231_iff_cosmology :
    ip_phys_1231_incidental_natural_philosophy ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1231`..`IP-1235` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology`). -/
def defaultIP : ImplicitPremisesII_II_Q123_Q127_DeFortitudine where
  ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes") ∧
      P.secundumQuid (Ratio.mk "firmitasContraTimoremMortis") (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes"))
  ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusFortitudinis") (Ratio.mk "actusFortitudinis") ∧
      D.differensRatione (Ratio.mk "finisProximusBonumHabitus") (Ratio.mk "finisUltimusBeatitudo"))
  ip_1233_martyrium_elicitum_imperatum_et_causa_fidei :=
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusMartyrii") (Ratio.mk "actusMartyrii") ∧
      D.differensRatione (Ratio.mk "elicitusAFortitudine") (Ratio.mk "imperatusACaritate")) ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "martyriumPraestatCaritati") ∧
      P.secundumQuid (Ratio.mk "excellensGenusActusFortitudinis") (SubiectumFortitudinis.mk "martyriumPraestatCaritati"))
  ip_1234_timor_inordinatus_et_voluntarium_mixtum :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      P.simpliciter (SubiectumFortitudinis.mk "actusExMetuVoluntarius") ∧
      P.secundumQuid (Ratio.mk "involuntariumMixtum") (SubiectumFortitudinis.mk "actusExMetuVoluntarius")) ∧
    (∃ (Q : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ Q.simpliciter (SubiectumFortitudinis.mk "timorExcusatAPeccato") ∧
      Q.secundumQuid (Ratio.mk "cumTollitUsumRationis") (SubiectumFortitudinis.mk "timorExcusatAPeccato"))
  ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
      P.secundumQuid (Ratio.mk "excessusUltraMediumRationis") (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum"))
  bridge_ip_1231_fortitudo_et_cardinales := fun h => h
  bridge_ip_1232_sustinere_et_finis      := fun h => h
  bridge_ip_1233_martyrium_et_imperium   := fun h => h
  bridge_ip_1234_timor_et_voluntarium    := fun h => h
  bridge_ip_1235_intimiditas_et_audacia  := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1231`..`IP-1235`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q123_Q127_DeFortitudine where
  ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium       := False
  ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis := False
  ip_1233_martyrium_elicitum_imperatum_et_causa_fidei             := False
  ip_1234_timor_inordinatus_et_voluntarium_mixtum                 := False
  ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium    := False
  bridge_ip_1231_fortitudo_et_cardinales := fun h => False.elim h
  bridge_ip_1232_sustinere_et_finis      := fun h => False.elim h
  bridge_ip_1233_martyrium_et_imperium   := fun h => False.elim h
  bridge_ip_1234_timor_et_voluntarium    := fun h => False.elim h
  bridge_ip_1235_intimiditas_et_audacia  := fun h => False.elim h

/--
@provenance st_id="II-II.q123.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "Simpliciter", "SecundumQuid", "MediumRationis"]
@english_summary "Witness proving IP-1231 preserves mediumRationis vs. mediumRei, perSe vs. perAccidens, and separates fortitude excelling secundum quid from surpassing all virtues simpliciter."
-/
theorem defaultIP_1231_holds :
    defaultIP.ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium := by
  refine ⟨fun h => MediumVirtutis.noConfusion h, fun h => CausalitasModus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = Ratio.mk "firmitasContraTimoremMortis"⟩, id, rfl⟩

/--
@provenance st_id="II-II.q123.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Habitus", "Beatitudo", "Conveniens", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1232 separates actusHumanus from actusHominis, preserves fittingness without absolute necessity, and distinguishes proximate and ultimate ends conceptually."
-/
theorem defaultIP_1232_holds :
    defaultIP.ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis := by
  refine ⟨fun h => GenusActus.noConfusion h, conveniens_non_est_necessariumAbsolute, ?_⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q124.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Fortitudo", "Caritas", "Imperium", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1233 separates ActusPurus from composite rational creatures, distinguishes elicited fortitude from commanded charity in martyrdom, and preserves secundum quid excellence without surpassing charity simpliciter."
-/
theorem defaultIP_1233_holds :
    defaultIP.ip_1233_martyrium_elicitum_imperatum_et_causa_fidei := by
  refine ⟨fun h => GradusEntis.noConfusion h, ?_, ?_⟩
  · refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
    decide
  · exact ⟨⟨fun _ => False, fun r _ => r = Ratio.mk "excellensGenusActusFortitudinis"⟩, id, rfl⟩

/--
@provenance st_id="II-II.q125.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Voluntarium", "Peccatum", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1234 captures mixed voluntariness (voluntarium simpliciter with involuntarium secundum quid) and separates failure to excuse simpliciter from excuse secundum quid when reason is overwhelmed."
-/
theorem defaultIP_1234_holds :
    defaultIP.ip_1234_timor_inordinatus_et_voluntarium_mixtum := by
  refine ⟨fun h => StatusViae.noConfusion h, ?_, ?_⟩
  · exact ⟨⟨fun x => x = SubiectumFortitudinis.mk "actusExMetuVoluntarius",
            fun r _ => r = Ratio.mk "involuntariumMixtum"⟩, rfl, rfl⟩
  · exact ⟨⟨fun _ => False,
            fun r _ => r = Ratio.mk "cumTollitUsumRationis"⟩, id, rfl⟩

/--
@provenance st_id="II-II.q127.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intimiditas", "Audacia", "MediumRationis", "AnalogiaEntis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1235 preserves mediumRationis vs. mediumRei, analogical predication distinct from univocity, and daring as non-sinful simpliciter yet sinful secundum quid by excess."
-/
theorem defaultIP_1235_holds :
    defaultIP.ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium := by
  refine ⟨fun h => MediumVirtutis.noConfusion h, fun h => AnalogiaEntis.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = Ratio.mk "excessusUltraMediumRationis"⟩, id, rfl⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1231`..`IP-1235` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium ∧
    defaultIP.ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis ∧
    defaultIP.ip_1233_martyrium_elicitum_imperatum_et_causa_fidei ∧
    defaultIP.ip_1234_timor_inordinatus_et_voluntarium_mixtum ∧
    defaultIP.ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium :=
  ⟨defaultIP_1231_holds, defaultIP_1232_holds, defaultIP_1233_holds,
   defaultIP_1234_holds, defaultIP_1235_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium ∧
    ¬ suspendedIP.ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium ∧
    defaultIP.ip_1234_timor_inordinatus_et_voluntarium_mixtum ∧
    ¬ suspendedIP.ip_1234_timor_inordinatus_et_voluntarium_mixtum :=
  ⟨defaultIP_1231_holds, id, defaultIP_1234_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1231` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1231` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1231` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1231_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine.ip_phys_1231_incidental_natural_philosophy
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine.ip_phys_1231_incidental_natural_philosophy
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1231`..`IP-1235` remain completely intact when `IP-PHYS-1231`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium ∧
     defaultIP.ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis ∧
     defaultIP.ip_1233_martyrium_elicitum_imperatum_et_causa_fidei ∧
     defaultIP.ip_1234_timor_inordinatus_et_voluntarium_mixtum ∧
     defaultIP.ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q123_Q127_DeFortitudine.ip_phys_1231_incidental_natural_philosophy
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1231_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine
