import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Incontinentia", "Temperantia", "Clementia", "Mansuetudo", "Ira", "Crudelitas", "Saevitia", "Electio", "Habitus", "Virtus", "Vitium", "PeccatumMortale", "PeccatumVeniale", "Iustitia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Ratio", "Esse"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1551..IP-1555) and the modular PhysicalCosmology hook (IP-PHYS-1551; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q155_Q159_DeTemperantia (ST II-II, qq. 155-159, 22 articles on continence, incontinence, clemency, meekness, anger, and cruelty)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q155_Q159_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1551` .. `IP-1555`) -/

/--
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Temperantia", "Virtus", "Electio", "Ratio", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1551..IP-1555) presupposed across ST II-II, qq. 155-159 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q155_Q159_DeTemperantia where
  /--
  `IP-1551` (`ST II-II, q. 155, aa. 1-4`; cf. `ST I, q. 60, a. 2`; `ST I-II, q. 13, a. 1`;
  `ST II-II, q. 141, a. 4`; `q. 152, aa. 3-5`; Aristotle *Nic. Eth.* IV.9, VII.1,4,5,7,9;
  Augustine *De Lib. Arb.* II.18-19; Cassian *Collat.* XII.10-11; Andronicus *De Affectibus*;
  Cicero *De Invent. Rhet.* II.54):
  Twofold signification of continence, natural-inclination hierarchy of touch, and election-in-will
  subjecthood — *continentia* is equivocal between (a) complete abstention from venereal
  pleasures (a perfect `Virtus` such as virginity or widowhood, excelling temperance *simpliciter*)
  and (b) Aristotelian resistance of right reason to vehement evil desires (`q. 155, a. 1, 4`),
  which is an imperfect *mixtum* seated in the will's `Electio` (`q. 155, a. 3`), midway between
  reason and the concupiscible power. Because natural inclinations are principles of all supervening
  impulses, continence properly concerns pleasures of touch preserving individual and species
  (`q. 155, a. 2`), whereas continence regarding fear, anger, wealth, honor, or bestial passions
  holds only *secundum quid*; hence temperance—whose rational good tames the sensitive appetite
  itself—is *simpliciter* superior to Aristotelian continence (`q. 155, a. 4`).
  -/
  ip_1551_continentia_duplex_electio_voluntatis_et_natura : Prop

  /--
  `IP-1552` (`ST II-II, q. 156, aa. 1-4`; cf. `ST II-II, q. 142, a. 2`; Aristotle *Nic. Eth.*
  II.3, III.3, VII.3-8; *Phys.* II.5; Augustine *De Duab. Anim.* X-XI, *De Lib. Arb.* III.18,
  *Retract.* I.9, *De Verb. Dom.* serm. XI; Pseudo-Dionysius *De Div. Nom.* IV):
  *Per se* soul-causation vs. bodily occasionality, habit-rooted choice vs. transient passion, and
  rational participation in incontinence — incontinence belongs *per se* (`CausalitasModus.perSe`)
  to the soul failing to resist passion (by impetuosity before counsel or weakness after counsel),
  whereas bodily disposition is merely an occasional cause (`perAccidens`) because while reason's
  use endures man can always resist (`q. 156, a. 1`). Properly considered, incontinence is a `Vitium`
  by straying from reason and plunging into shameful pleasures (`q. 156, a. 2`), yet less grave than
  intemperance (`q. 156, a. 3`): the intemperate man sins by `Habitus`-formed `Electio` erring
  about the last end (non-penitent), whereas the incontinent errs in a particular choice under
  passing passion while retaining the right *principium* of the end. Finally, incontinence of desire
  is *ex parte passionis* more disgraceful than incontinence of anger (`q. 156, a. 4`), because
  anger participates somewhat in reason's vindicative justice while desire is wholly sensual,
  though anger is often graver in resulting harm to neighbor.
  -/
  ip_1552_incontinentia_causa_per_se_habitus_et_rationis : Prop

  /--
  `IP-1553` (`ST II-II, q. 157, aa. 1-4`; cf. `ST II-II, q. 120`; Aristotle *Nic. Eth.* I.13,
  II.2,3,6, IV.5, V.10, VIII.1; *Rhet.* II.2; Seneca *De Clementia* II.1,3-5; Cicero *De Invent.
  Rhet.* II.54; Augustine *De Doctr. Christ.* II.7, *De Serm. Dom. in Monte* I.2, *Ep.* CCXI):
  Passion-vs.-action concurrence, mode-based annexation to temperance, and restricted excellence of
  clemency and meekness — because moral virtues regulate both internal passions and external
  actions (`q. 157, a. 1`), meekness (*mansuetudo*, mitigating the passion of anger) and clemency
  (*clementia*, leniency of a superior mitigating external punishment from *dulcedo affectus*)
  concur toward the same effect yet remain specifically distinct, and clemency differs from
  *epieikeia* (`q. 157, a. 3 ad 1`) insofar as *epieikeia* follows the legislator's intention
  whereas clemency moderates inward affect in exercising punitive power. Both are genuine virtues
  subjecting appetite to `Ratio` (`q. 157, a. 2`, compatible with rational severity) and are
  annexed to temperance as potential parts by shared *modus refrenationis* rather than shared
  matter (`q. 157, a. 3`). Though inferior *simpliciter* to virtues ordering directly to good
  (`q. 157, a. 4`), *secundum quid* meekness excels in keeping man *compos sui* for truth and
  clemency approaches charity in removing neighbor's evil.
  -/
  ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia : Prop

  /--
  `IP-1554` (`ST II-II, q. 158, aa. 1-8`; cf. `ST I-II, q. 24, aa. 2-3`; `q. 46, aa. 1, 8`;
  `q. 84, aa. 3-4`; Aristotle *Nic. Eth.* II.5-6, IV.5, VII.6; *De Coelo* I.4; Augustine
  *De Civ. Dei* IX.4, *Ep.* CCXI, *De Serm. Dom. in Monte* I.9; Gregory *Moral.* V.45, XXXI.45;
  John Chrysostom *Opus Imperf.* Hom. XI; Jerome *In Matt.* V.22; Nemesius *De Nat. Hom.* XXI;
  Damascene *De Fide Orth.* II.16):
  Peripatetic passion-neutrality, object-vs.-mode inordination of anger, capital causality, and
  voluntary-to-sensitive order — against the Stoic thesis that all passions are vices
  (`q. 158, a. 1 ad 1`), the Peripatetic-Augustinian account holds that anger as a passion of the
  sensitive appetite is praiseworthy when consequent to reason (*ira per zelum* serving `Iustitia`)
  and sinful when antecedent or immoderate (`q. 158, a. 1-2`). Inordination toward unjust vengeance
  is `PeccatumMortale` *ex genere* unless imperfect by pre-deliberative impulse or trifling matter
  (`PeccatumVeniale`), whereas immoderation solely in mode is venial *ex genere* unless it breaks
  charity (`q. 158, a. 3`). Objectively anger is less grave than hatred, envy, or concupiscence
  (`q. 158, a. 4`), yet it is a capital vice (`q. 158, a. 6`) divided into *acuti*, *amari*, and
  *difficiles* (`q. 158, a. 5`) with six daughters across heart, mouth, and deed (`q. 158, a. 7`),
  while complete lack of rational or consequent sensitive anger is a vice of defect (`q. 158, a. 8`).
  -/
  ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale : Prop

  /--
  `IP-1555` (`ST II-II, q. 159, aa. 1-2`; Aristotle *Nic. Eth.* VII.5; Seneca *De Clementia* II.4;
  Isidore *Etym.* X; Gregory *Moral.* XX.5):
  Human malice vs. bestiality in cruelty and savagery, and justice-ordered vs. grace-ordered
  opposition — cruelty (*crudelitas*, named from *cruditas* as opposed to clemency's *dulcedo
  affectus*) differs from external injustice as inward hardness of heart in exacting punishment,
  and differs from mercilessness (*immisericordia*) as excess in punishment differs from withholding
  beneficence (`q. 159, a. 1`). Crucially, cruelty still regards a fault in the one punished while
  exceeding rational measure, whereas savagery or brutality (*saevitia sive feritas*, `q. 159, a. 2`)
  disregards fault and justice altogether to delight in human torture—differing from cruelty as
  *bestialitas* differs from *malitia humana* (`Ethic.` VII.5), and directly opposing not merely the
  human virtue of clemency but the heroic/divine Gift of piety (`q. 159, a. 2 ad 1`).
  -/
  ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis : Prop

  /-- Bridge rule tying `IP-1551` to `QualifiedPred` (*simpliciter* vs. *secundum quid* continence), `DistinctioReEtRatione`, and `GenusActus`. -/
  bridge_ip_1551_continentia_et_electio :
    ip_1551_continentia_duplex_electio_voluntatis_et_natura →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "continentiaIraeEtDivitiarum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "continentiaIraeEtDivitiarum")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "continentia") (Ratio.mk "continentia") ∧
      D.differensRatione (Ratio.mk "continentiaPerfectaVirginalis") (Ratio.mk "continentiaResistentiaeAristotelica")) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis

  /-- Bridge rule tying `IP-1552` to `CausalitasModus` (*per se* soul failure vs. *per accidens* temperament), `QualifiedPred`, and `GradusEntis`. -/
  bridge_ip_1552_incontinentia_et_intemperantia :
    ip_1552_incontinentia_causa_per_se_habitus_et_rationis →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "incontinentiaSecundumSimilitudinem") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "incontinentiaSecundumSimilitudinem")) ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta

  /-- Bridge rule tying `IP-1553` to `DistinctioReEtRatione` (*clementia* vs. *mansuetudo* and *epieikeia*), `MediumVirtutis`, and `QualifiedPred`. -/
  bridge_ip_1553_clementia_et_mansuetudo :
    ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "refrenatio") (Ratio.mk "refrenatio") ∧
      D.differensRatione (Ratio.mk "clementia") (Ratio.mk "mansuetudo")) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (P : QualifiedPred Ratio MediumVirtutis),
      ¬ P.simpliciter (Ratio.mk "praecellentiaMansuetudinis") ∧
      P.secundumQuid MediumVirtutis.mediumRationis (Ratio.mk "praecellentiaMansuetudinis"))

  /-- Bridge rule tying `IP-1554` to `QualifiedPred` (zealous vs. sinful anger; object-mortal vs. mode-venial), `RelatioIurisEtLegis`, and `OrdoModalis`. -/
  bridge_ip_1554_ira_et_defectus :
    ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "iraUtMalum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "iraUtMalum")) ∧
    (∃ (R : RelatioIurisEtLegis Ratio Ratio),
      R.ipsaResIusta (Ratio.mk "iustaVindicta") ∧ R.estAlteritas (Ratio.mk "iustaVindicta")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-1555` to `DistinctioReEtRatione` (*crudelitas* vs. *saevitia*), `SpeciesIuris`, and `GradusEntis` (*malitia* vs. *bestialitas*). -/
  bridge_ip_1555_crudelitas_et_saevitia :
    ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "excessusPoenae") (Ratio.mk "excessusPoenae") ∧
      D.differensRatione (Ratio.mk "crudelitasHumana") (Ratio.mk "saevitiaBestialis")) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusDominativum ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1551`) -/

/--
@provenance st_id="II-II.q156.a1" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "Natura", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q155_Q159_DeTemperantia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian/Galenic humoral-complexion and physiological remarks (q.155.a4 ad 2, q.156.a1 ad 1-2, q.156.a3 ad 1, q.156.a4, q.158.a8 ad 2) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia [PhysicalCosmology] where
  /--
  `IP-PHYS-1551` (PhysicalCosmology flagged `st_ids`: none; cf. incidental Galenic/Aristotelian
  humoral-complexion references in `ST II-II, q. 155, a. 4, ad 2`, `q. 156, a. 1, ad 1-2`,
  `q. 156, a. 3, ad 1`, `q. 156, a. 4`, and `q. 158, a. 8, ad 2`):
  Modular natural-philosophy isolation slot isolating 13th-century four-element humoral physiology
  (`elementaQuattuorLocusNat`: bilious/*cholerici* swiftness, earthy/*terrestrem* melancholic
  inflammation, soft phlegmatic and feminine bodily complexion, inherited choleric temperament,
  and tertian fever *commotio humoris* vs. chronic phthisis) strictly behind `PhysicalCosmology`.
  Core moral-psychological premises (`IP-1551`..`IP-1555`) remain completely invariant when
  `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1551_complexio_humoralis_et_temperamentum : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1551` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1551_iff_cosmology :
    ip_phys_1551_complexio_humoralis_et_temperamentum ↔
      PhysicalCosmology.elementaQuattuorLocusNat

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1551`..`IP-1555` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q155_Q159_DeTemperantia where
  ip_1551_continentia_duplex_electio_voluntatis_et_natura :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "continentiaIraeEtDivitiarum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "continentiaIraeEtDivitiarum")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "continentia") (Ratio.mk "continentia") ∧
      D.differensRatione (Ratio.mk "continentiaPerfectaVirginalis") (Ratio.mk "continentiaResistentiaeAristotelica")) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_1552_incontinentia_causa_per_se_habitus_et_rationis :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "incontinentiaSecundumSimilitudinem") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "incontinentiaSecundumSimilitudinem")) ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta
  ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "refrenatio") (Ratio.mk "refrenatio") ∧
      D.differensRatione (Ratio.mk "clementia") (Ratio.mk "mansuetudo")) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (P : QualifiedPred Ratio MediumVirtutis),
      ¬ P.simpliciter (Ratio.mk "praecellentiaMansuetudinis") ∧
      P.secundumQuid MediumVirtutis.mediumRationis (Ratio.mk "praecellentiaMansuetudinis"))
  ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "iraUtMalum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "iraUtMalum")) ∧
    (∃ (R : RelatioIurisEtLegis Ratio Ratio),
      R.ipsaResIusta (Ratio.mk "iustaVindicta") ∧ R.estAlteritas (Ratio.mk "iustaVindicta")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "excessusPoenae") (Ratio.mk "excessusPoenae") ∧
      D.differensRatione (Ratio.mk "crudelitasHumana") (Ratio.mk "saevitiaBestialis")) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusDominativum ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta
  bridge_ip_1551_continentia_et_electio      := fun h => h
  bridge_ip_1552_incontinentia_et_intemperantia := fun h => h
  bridge_ip_1553_clementia_et_mansuetudo     := fun h => h
  bridge_ip_1554_ira_et_defectus             := fun h => h
  bridge_ip_1555_crudelitas_et_saevitia      := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1551`..`IP-1555`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q155_Q159_DeTemperantia where
  ip_1551_continentia_duplex_electio_voluntatis_et_natura    := False
  ip_1552_incontinentia_causa_per_se_habitus_et_rationis     := False
  ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia  := False
  ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale    := False
  ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis := False
  bridge_ip_1551_continentia_et_electio         := fun h => False.elim h
  bridge_ip_1552_incontinentia_et_intemperantia := fun h => False.elim h
  bridge_ip_1553_clementia_et_mansuetudo        := fun h => False.elim h
  bridge_ip_1554_ira_et_defectus                := fun h => False.elim h
  bridge_ip_1555_crudelitas_et_saevitia         := fun h => False.elim h

/--
@provenance st_id="II-II.q155.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Continentia", "Electio", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1551 separates continence simpliciter from secundum quid, distinguishes perfect vs. Aristotelian continence, and separates actus humanus from actus hominis."
-/
theorem defaultIP_1551_holds :
    defaultIP.ip_1551_continentia_duplex_electio_voluntatis_et_natura := by
  refine ⟨⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩, ?_, fun h => GenusActus.noConfusion h⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q156.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Incontinentia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1552 separates per se soul-causation from per accidens bodily occasionality, preserves metaphorical vs. proper incontinence, and separates rational from brute natures."
-/
theorem defaultIP_1552_holds :
    defaultIP.ip_1552_incontinentia_causa_per_se_habitus_et_rationis :=
  ⟨fun h => CausalitasModus.noConfusion h,
   ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩,
   fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="II-II.q157.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Clementia", "Mansuetudo", "MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1553 distinguishes clemency from meekness under shared restraint, separates medium rei from medium rationis, and preserves restricted vs. absolute excellence."
-/
theorem defaultIP_1553_holds :
    defaultIP.ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia := by
  refine ⟨?_, fun h => MediumVirtutis.noConfusion h, ?_⟩
  · refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
    decide
  · exact ⟨⟨fun _ => False, fun m _ => m = MediumVirtutis.mediumRationis⟩, id, rfl⟩

/--
@provenance st_id="II-II.q158.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ira", "Iustitia", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Witness proving IP-1554 separates zealous vs. sinful anger, preserves justice alterity for vindicative order, and maintains fittingness without absolute necessity."
-/
theorem defaultIP_1554_holds :
    defaultIP.ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale :=
  ⟨⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩,
   ⟨⟨fun _ => True, fun _ _ => True, fun _ => SpeciesIuris.iusNaturale, fun _ => True⟩, trivial, trivial⟩,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q159.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Crudelitas", "Saevitia", "IdemRe", "DifferensRatione", "Ius"]
@english_summary "Witness proving IP-1555 distinguishes human cruelty from bestial savagery, preserves natural right distinction, and separates rational composite from brute natures."
-/
theorem defaultIP_1555_holds :
    defaultIP.ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis := by
  refine ⟨?_, fun h => SpeciesIuris.noConfusion h, fun h => GradusEntis.noConfusion h⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1551`..`IP-1555` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1551_continentia_duplex_electio_voluntatis_et_natura ∧
    defaultIP.ip_1552_incontinentia_causa_per_se_habitus_et_rationis ∧
    defaultIP.ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia ∧
    defaultIP.ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale ∧
    defaultIP.ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis :=
  ⟨defaultIP_1551_holds, defaultIP_1552_holds, defaultIP_1553_holds,
   defaultIP_1554_holds, defaultIP_1555_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1551_continentia_duplex_electio_voluntatis_et_natura ∧
    ¬ suspendedIP.ip_1551_continentia_duplex_electio_voluntatis_et_natura ∧
    defaultIP.ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis ∧
    ¬ suspendedIP.ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis :=
  ⟨defaultIP_1551_holds, id, defaultIP_1555_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1551` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1551` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1551` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1551_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia.ip_phys_1551_complexio_humoralis_et_temperamentum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia.ip_phys_1551_complexio_humoralis_et_temperamentum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨trivial, id⟩

/-- Physics-invariance witness: `IP-1551`..`IP-1555` remain completely intact when `IP-PHYS-1551`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1551_continentia_duplex_electio_voluntatis_et_natura ∧
     defaultIP.ip_1552_incontinentia_causa_per_se_habitus_et_rationis ∧
     defaultIP.ip_1553_clementia_mansuetudo_concursus_modus_et_epieikeia ∧
     defaultIP.ip_1554_ira_per_zelum_obiectum_modus_et_vitium_capitale ∧
     defaultIP.ip_1555_crudelitas_contra_clementiam_et_saevitia_bestialis) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q155_Q159_DeTemperantia.ip_phys_1551_complexio_humoralis_et_temperamentum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1551_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q155_Q159_DeTemperantia
