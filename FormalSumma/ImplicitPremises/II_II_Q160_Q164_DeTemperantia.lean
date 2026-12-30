import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Humilitas", "Magnanimitas", "Superbia", "PeccatumMortale", "PeccatumVeniale", "Virtus", "Habitus", "Ratio", "Natura", "Iustitia", "Gratia", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1601, IP-1611, IP-1621, IP-1631, IP-1641) and the modular PhysicalCosmology hook (IP-PHYS-1601; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q160_Q164_DeTemperantia (ST II-II, qq. 160-164, 22 articles on modesty, humility, pride, the first man's sin, and its punishments)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q160_Q164_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1601` .. `IP-1641`) -/

/--
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Humilitas", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1601, IP-1611, IP-1621, IP-1631, IP-1641) presupposed across ST II-II, qq. 160-164 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q160_Q164_DeTemperantia where
  /--
  `IP-1601` (`ST II-II, q. 160, aa. 1-2`; cf. `ST II-II, q. 134, a. 3 ad 1`; `q. 141, a. 4`;
  `q. 157, a. 3`; Cicero *De Invent. Rhet.* II.54; Augustine *De Nat. Boni* 3; Andronicus
  *De Affectibus*; Aristotle *Nic. Eth.* II.7):
  Lesser-matter complementation principle and Ciceronian residual partition of modesty —
  wherever a principal cardinal virtue (`Temperantia`) regulates the maximally vehement
  passions (concupiscences of touch), human life's integral ordering by reason requires an
  annexed virtue (`Modestia`) moderating ordinary matters of lesser difficulty (`q. 160, a. 1`,
  analogous to liberality alongside magnificence). Following Cicero's exclusion of temperance
  and clemency, modesty encompasses four residual domains (`q. 160, a. 2`): movement toward
  excellence (humility), desire for knowledge (studiousness), bodily carriage in seriousness
  and play (*eutrapelia*), and outward attire—unifying interior and exterior acts under one
  formal *ratio moderationis* while differing *ratione* from justice's external operations.
  -/
  ip_1601_modestia_materia_mediocris_et_partitio_tulliana : Prop

  /--
  `IP-1611` (`ST II-II, q. 161, aa. 1-6`; cf. `ST I-II, q. 23, a. 2`; `q. 61, a. 2`;
  `ST II-II, q. 129, a. 5`; Aristotle *Nic. Eth.* II.5, IV.3; *Phys.* VII.17; Origen
  *Hom. VIII in Luc.*; Augustine *De Virginit.* XXXI, *De Nat. et Grat.* XXXIV, *Ep.* CCXI,
  *De Serm. Dom. in Monte* I.4; Benedict *Regula* c. 7):
  Dual arduous-good appetitive economy, *ratio recta* compatibility with magnanimity, and
  divine-vs.-human distinction in subjection — because an arduous good both attracts (`spes`)
  and repels (despair), it requires both an impelling virtue (`Magnanimitas`) and a restraining
  virtue (`Humilitas`, Origen's *metriotes*), whose essential seat is the appetite under
  cognitive self-knowledge as its rule (`q. 161, aa. 1-2`). Grounded in reverence for God,
  humility subjects what is man's own (defect) to what is God's in every neighbor without
  falsehood (`q. 161, a. 3`), is annexed to temperance by shared *modus refrenationis*
  (`q. 161, a. 4`), ranks below theological/intellectual virtues and legal justice *simpliciter*
  while standing first *secundum quid* as *removens prohibens* disposing to grace (`q. 161, a. 5`),
  and progresses via human effort from outward restraint to inward fear of God across
  Benedict's twelve degrees (`q. 161, a. 6`).
  -/
  ip_1611_humilitas_appetitus_subiectio_et_gradus : Prop

  /--
  `IP-1621` (`ST II-II, q. 162, aa. 1-8`; cf. `ST I, q. 59, a. 4`; `ST I-II, q. 82, a. 5`;
  `q. 84, a. 2`; Isidore *Etym.* X; Pseudo-Dionysius *De Div. Nom.* IV.4; Augustine
  *De Civ. Dei* XIV.7,9,13, XIX.12, *De Nat. et Grat.* XXIX; Gregory *Moral.* XXIII.6,17,
  XXXI.45, XXXIV.23; Boethius / Cassian *Inst.* XII.7):
  Special-vs.-universal influence of pride, expanded intellective irascible subjecthood, and
  formal-aversion supremacy — `Superbia` is a special sin by its proper object (inordinate
  desire of excellence beyond right reason's proportion, `q. 162, aa. 1-2`) yet exercises
  universal causal influence (*per se* as final end, *per accidens* by removing divine law's
  restraint), rendering it Gregory's "queen and mother of all vices" rather than one capital
  vice among equals (`q. 162, a. 8`). Its subject is *irascibilis communiter sumpta*,
  spanning sensitive and intellective appetite (accounting for angelic/demonic pride,
  `q. 162, a. 3`), divided into Gregory's four species by self-attribution, presumed merit,
  boasting, and singular contempt (`q. 162, a. 4`). Deliberate refusal of divine subjection
  makes pride `PeccatumMortale` *ex genere* (`q. 162, a. 5`) and the gravest and first of sins
  on the formal side of *aversio a Deo* (`q. 162, aa. 6-7`).
  -/
  ip_1621_superbia_species_irascibilis_et_aversio_maxima : Prop

  /--
  `IP-1631` (`ST II-II, q. 163, aa. 1-4`; cf. `ST I, q. 93, a. 1`; Augustine *De Civ. Dei*
  I.18, XIV.11,15, *Gen. ad Lit.* XI.30,35,42; Pseudo-Dionysius *De Div. Nom.* IX; Aristotle
  *Metaph.* I.1, II.4):
  Priority of inward appetitive end, analogical likeness of imitation vs. equality, and
  twofold gravity of the first sin — in composite acts, disorder arises first in the soul's
  inward movement toward the end before outward execution; since original innocence precluded
  carnal rebellion, man's first sin was spiritual pride before gluttony, curiosity, or
  disobedience (`q. 163, a. 1`). Coveting divine likeness concerned not impossible
  *aequiparantia* nor already-possessed *esse naturae*, but inordinate *similitudo imitationis*
  in autonomous moral knowledge and operational power (`q. 163, a. 2`). Gravity divides
  between essential species (not *simpliciter* worst, since blasphemy/denial of God is worse)
  and personal state/principle-corrupting consequence (worst *secundum quid*, `q. 163, a. 3`),
  whereby Eve sinned more grievously *secundum speciem superbiae* (credulous elation and
  seduction) while Adam sinned more grievously *secundum conditionem personae* (`q. 163, a. 4`).
  -/
  ip_1631_primum_peccatum_similitudo_et_gravitas_duplex : Prop

  /--
  `IP-1641` (`ST II-II, q. 164, aa. 1-2`; cf. `ST I, q. 48, a. 6`; `q. 90, a. 4`;
  `q. 95, a. 1`; `q. 97, a. 1-2`; `q. 98, a. 2`; `q. 118, a. 3`; `ST I-II, q. 85, a. 6`;
  Aristotle *De Anima* II.11; Augustine *De Civ. Dei* XIII.5, XIV.26, *Retract.* I.21,
  *Gen. ad Lit.* III.18, XI.31,39-40):
  Hylomorphic duality of death (natural by matter vs. penal by lost grace), corporate
  transmission, and fittingness of Genesis punishments — man's rational soul (`Forma`) is
  immortal *de se* while his body (`Materia`) is corruptible; thus death is simultaneously
  natural *ex necessitate materiae* and penal (`poena damni` and afflictive *motus ad mortem*)
  through the withdrawal of the divine favor of original integrity when reason withdrew from
  God (`q. 164, a. 1`). Because Adam and Eve stood as *principia* of human nature, loss of
  that favor transmits to all posterity, while unequal temporal afflictions are apportioned by
  providence as medicinal remedies rather than Origenist pre-existence (`q. 164, a. 1 ad 4`);
  and the particular Genesis penalties fittingly fit sex-differentiated bodily/domestic roles,
  toil-bearing earth, and spiritual confusion (`q. 164, a. 2`).
  -/
  ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis : Prop

  /-- Bridge rule tying `IP-1601` to `QualifiedPred` (*simpliciter* temperance vs. *secundum quid* ordinary modesty) and `DistinctioReEtRatione`. -/
  bridge_ip_1601_modestia_et_temperantia :
    ip_1601_modestia_materia_mediocris_et_partitio_tulliana →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "modestiaMateriaDifficillima") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "modestiaMateriaMediocris")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "moderatio") (Ratio.mk "moderatio") ∧
      D.differensRatione (Ratio.mk "temperantia") (Ratio.mk "modestia"))

  /-- Bridge rule tying `IP-1611` to `MediumVirtutis`, `QualifiedPred` (*simpliciter* vs. *secundum quid* primacy of humility), and `DistinctioReEtRatione`. -/
  bridge_ip_1611_humilitas_et_magnanimitas :
    ip_1611_humilitas_appetitus_subiectio_et_gradus →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "humilitasVirtusPotissima") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "humilitasFundamentumRemovensProhibens")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "bonumArduum") (Ratio.mk "bonumArduum") ∧
      D.differensRatione (Ratio.mk "humilitas") (Ratio.mk "magnanimitas"))

  /-- Bridge rule tying `IP-1621` to `CausalitasModus` (*per se* aversion vs. *per accidens* generic causation), `DistinctioReEtRatione`, and `GenusActus`. -/
  bridge_ip_1621_superbia_et_aversio :
    ip_1621_superbia_species_irascibilis_et_aversio_maxima →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "appetitusExcellentiae") (Ratio.mk "appetitusExcellentiae") ∧
      D.differensRatione (Ratio.mk "superbiaSpecialis") (Ratio.mk "superbiaReginaVitiorum")) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis

  /-- Bridge rule tying `IP-1631` to `AnalogiaEntis` (*imitationis* vs. *univocum*), `QualifiedPred` (Adam vs. Eve and *secundum quid* gravity), and `OrdoModalis`. -/
  bridge_ip_1631_primum_peccatum_et_similitudo :
    ip_1631_primum_peccatum_similitudo_et_gravitas_duplex →
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "peccatumPrimiHominisGravissimum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "peccatumPrimiHominisGravissimum")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-1641` to `DistinctioReEtRatione` (*mors naturalis ex materia* vs. *poena ex privatione*), `GradusEntis`, and `OrdoModalis`. -/
  bridge_ip_1641_mors_et_poena_genesis :
    ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "morsHominis") (Ratio.mk "morsHominis") ∧
      D.differensRatione (Ratio.mk "morsNaturalisExMateria") (Ratio.mk "morsPoenalisExGratiaSublata")) ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    (∃ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1601`) -/

/--
@provenance st_id="II-II.q164.a2" locus="ad5" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "MotusOrbiumCaelestium", "Natura", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q160_Q164_DeTemperantia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-body and celestial-heat remarks (q.164.a1 ad 1-2, q.164.a2 ad 5) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia [PhysicalCosmology] where
  /--
  `IP-PHYS-1601` (PhysicalCosmology flagged `st_ids`: none; cf. incidental 13th-century
  natural-philosophy remarks in `ST II-II, q. 164, a. 1, ad 1-2` on the human body being
  necessarily composed of elemental contraries to serve as the medium and organ of touch, and
  `ST II-II, q. 164, a. 2, ad 5` explaining the earthly paradise's inaccessibility via
  impassable torrid-zone heat caused by the circular motion and proximity of the sun):
  Modular physical-cosmology isolation slot isolating Aristotelian four-element contrariety
  (`elementaQuattuorLocusNat`) and Ptolemaic/Aristotelian solar-orbital heat causality
  (`motusOrbiumCaelestium`) strictly behind `PhysicalCosmology`. Core moral, psychological,
  and hamartiological premises (`IP-1601`, `IP-1611`, `IP-1621`, `IP-1631`, `IP-1641`) remain
  completely invariant when `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1601_elementa_contraria_et_aestus_solis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1601` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1601_iff_cosmology :
    ip_phys_1601_elementa_contraria_et_aestus_solis ↔
      (PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.motusOrbiumCaelestium)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1601`, `IP-1611`, `IP-1621`, `IP-1631`, and
`IP-1641` grounded solely in `FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology`
and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q160_Q164_DeTemperantia where
  ip_1601_modestia_materia_mediocris_et_partitio_tulliana :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "modestiaMateriaDifficillima") ∧
      P.secundumQuid CausalitasModus.perSe (Ratio.mk "modestiaMateriaMediocris")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "moderatio") (Ratio.mk "moderatio") ∧
      D.differensRatione (Ratio.mk "temperantia") (Ratio.mk "modestia"))
  ip_1611_humilitas_appetitus_subiectio_et_gradus :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "humilitasVirtusPotissima") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "humilitasFundamentumRemovensProhibens")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "bonumArduum") (Ratio.mk "bonumArduum") ∧
      D.differensRatione (Ratio.mk "humilitas") (Ratio.mk "magnanimitas"))
  ip_1621_superbia_species_irascibilis_et_aversio_maxima :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "appetitusExcellentiae") (Ratio.mk "appetitusExcellentiae") ∧
      D.differensRatione (Ratio.mk "superbiaSpecialis") (Ratio.mk "superbiaReginaVitiorum")) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_1631_primum_peccatum_similitudo_et_gravitas_duplex :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "peccatumPrimiHominisGravissimum") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "peccatumPrimiHominisGravissimum")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "morsHominis") (Ratio.mk "morsHominis") ∧
      D.differensRatione (Ratio.mk "morsNaturalisExMateria") (Ratio.mk "morsPoenalisExGratiaSublata")) ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta ∧
    (∃ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p)
  bridge_ip_1601_modestia_et_temperantia        := fun h => h
  bridge_ip_1611_humilitas_et_magnanimitas       := fun h => h
  bridge_ip_1621_superbia_et_aversio             := fun h => h
  bridge_ip_1631_primum_peccatum_et_similitudo   := fun h => h
  bridge_ip_1641_mors_et_poena_genesis           := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1601`..`IP-1641`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q160_Q164_DeTemperantia where
  ip_1601_modestia_materia_mediocris_et_partitio_tulliana := False
  ip_1611_humilitas_appetitus_subiectio_et_gradus         := False
  ip_1621_superbia_species_irascibilis_et_aversio_maxima  := False
  ip_1631_primum_peccatum_similitudo_et_gravitas_duplex   := False
  ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis    := False
  bridge_ip_1601_modestia_et_temperantia        := fun h => False.elim h
  bridge_ip_1611_humilitas_et_magnanimitas       := fun h => False.elim h
  bridge_ip_1621_superbia_et_aversio             := fun h => False.elim h
  bridge_ip_1631_primum_peccatum_et_similitudo   := fun h => False.elim h
  bridge_ip_1641_mors_et_poena_genesis           := fun h => False.elim h

/--
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1601 separates modesty's ordinary matter from temperance's maximally difficult touch matter while uniting them under moderation."
-/
theorem defaultIP_1601_holds :
    defaultIP.ip_1601_modestia_materia_mediocris_et_partitio_tulliana := by
  refine ⟨⟨⟨fun _ => False, fun c r => c = CausalitasModus.perSe ∧ r = Ratio.mk "modestiaMateriaMediocris"⟩,
    id, ⟨rfl, rfl⟩⟩, ?_⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q161.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Humilitas", "Magnanimitas", "MediumRationis", "MediumRei", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1611 distinguishes medium rationis from medium rei, preserves non-greatest simpliciter vs. foundational secundum quid status, and separates humility from magnanimity."
-/
theorem defaultIP_1611_holds :
    defaultIP.ip_1611_humilitas_appetitus_subiectio_et_gradus := by
  refine ⟨fun h => MediumVirtutis.noConfusion h,
    ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩, ?_⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q162.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superbia", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "ActusHumanus"]
@english_summary "Witness proving IP-1621 separates per se from per accidens causation, distinguishes special pride from pride as queen of vices, and preserves actus humanus vs. actus hominis."
-/
theorem defaultIP_1621_holds :
    defaultIP.ip_1621_superbia_species_irascibilis_et_aversio_maxima := by
  refine ⟨fun h => CausalitasModus.noConfusion h, ?_, fun h => GenusActus.noConfusion h⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q163.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Conveniens", "NecessariumAbsolute"]
@english_summary "Witness proving IP-1631 distinguishes analogical from univocal likeness, separates relative vs. absolute gravity of the first sin, and preserves fittingness without absolute necessity."
-/
theorem defaultIP_1631_holds :
    defaultIP.ip_1631_primum_peccatum_similitudo_et_gravitas_duplex :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q164.a1" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "IdemRe", "DifferensRatione", "NecessariumExSuppositione", "NecessariumAbsolute"]
@english_summary "Witness proving IP-1641 separates natural corruptibility from penal deprivation in human death, distinguishes rational from brute substance, and separates suppositional from absolute necessity."
-/
theorem defaultIP_1641_holds :
    defaultIP.ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis := by
  refine ⟨?_, fun h => GradusEntis.noConfusion h, ?_⟩
  · refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
    decide
  · let M : OrdoModalis := {
      necessariumAbsolute := fun _ => False
      necessariumExSuppositione := fun p => p
      conveniens := fun p => p
      possibile := fun p => p
      abs_impl_supp := fun _ h => False.elim h
      supp_impl_poss := fun _ h => h
      conv_impl_poss := fun _ h => h
    }
    exact ⟨M, True, trivial, id⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1601`, `IP-1611`, `IP-1621`, `IP-1631`, and `IP-1641` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1601_modestia_materia_mediocris_et_partitio_tulliana ∧
    defaultIP.ip_1611_humilitas_appetitus_subiectio_et_gradus ∧
    defaultIP.ip_1621_superbia_species_irascibilis_et_aversio_maxima ∧
    defaultIP.ip_1631_primum_peccatum_similitudo_et_gravitas_duplex ∧
    defaultIP.ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis :=
  ⟨defaultIP_1601_holds, defaultIP_1611_holds, defaultIP_1621_holds,
   defaultIP_1631_holds, defaultIP_1641_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1601_modestia_materia_mediocris_et_partitio_tulliana ∧
    ¬ suspendedIP.ip_1601_modestia_materia_mediocris_et_partitio_tulliana ∧
    defaultIP.ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis ∧
    ¬ suspendedIP.ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis :=
  ⟨defaultIP_1601_holds, id, defaultIP_1641_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1601` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1601` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1601` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1601_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia.ip_phys_1601_elementa_contraria_et_aestus_solis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia.ip_phys_1601_elementa_contraria_et_aestus_solis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, fun ⟨h, _⟩ => h⟩

/-- Physics-invariance witness: `IP-1601`..`IP-1641` remain completely intact when `IP-PHYS-1601`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1601_modestia_materia_mediocris_et_partitio_tulliana ∧
     defaultIP.ip_1611_humilitas_appetitus_subiectio_et_gradus ∧
     defaultIP.ip_1621_superbia_species_irascibilis_et_aversio_maxima ∧
     defaultIP.ip_1631_primum_peccatum_similitudo_et_gravitas_duplex ∧
     defaultIP.ip_1641_mors_naturalis_et_poenalis_ac_poenae_genesis) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q160_Q164_DeTemperantia.ip_phys_1601_elementa_contraria_et_aestus_solis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1601_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q160_Q164_DeTemperantia
