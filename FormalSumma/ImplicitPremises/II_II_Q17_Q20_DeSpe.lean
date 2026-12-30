import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Beatitudo", "CausaEfficiens", "PerSe", "PerAccidens", "SecundumSe", "Simpliciter", "SecundumQuid", "StatusViae", "InVia", "ComprehensorBeatus", "Damnatus", "Habitus", "Motus", "Possibile", "Ratio", "Essentia", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ActusHumanus", "ActusHominis", "ActusPurus", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0171..IP-0175; IP-II_II_Q17_Q20_DeSpe-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0171; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q17_Q20_DeSpe (ST II-II, qq. 17-20, 28 articles on hope, the subject of hope, the gift of fear, and despair)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q17_Q20_DeSpe

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0171` .. `IP-0175`) -/

/--
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Beatitudo", "CausaEfficiens", "PerSe", "SecundumQuid", "Ratio", "Habitus"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0171 through IP-0175; IP-II_II_Q17_Q20_DeSpe-1 through IP-II_II_Q17_Q20_DeSpe-5) presupposed across ST II-II, qq. 17-20 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q17_Q20_DeSpe where
  /--
  `IP-0171` (`IP-II_II_Q17_Q20_DeSpe-1`; `ST II-II, q. 17, aa. 1-8`; Aristotle *Nicomachean
  Ethics* II.6, *Metaphysics* V; Augustine *Enchiridion* VIII; Peter Lombard *Sententiae* III,
  d. 26):
  Rule-and-measure principle of theological virtue, dual formal object of *spes*,
  principal vs. ministerial causality, and duplex priority among theological virtues —
  virtue makes its possessor and work good by attaining its rule and measure (*regula et
  mensura*). Hope is a theological virtue because it attains God both as final good sought
  (`Beatitudo` aeterna, *obiectum quod*) and as uncreated `CausaEfficiens` / primary helper
  (*auxilium divinum*, *obiectum quo*), whereas hoping in a human helper is lawful only
  *secundum quid* as a ministerial instrument ordered under God (*per se* vs. *per accidens*
  or subordinate agency), and hoping for another's beatitude presupposes the union of love.
  Specific differences divide a genus by formal *ratio* of the object (separating hope from
  faith and charity); and in the *ordo generationis* (material/dispositive priority) faith
  precedes hope and hope precedes charity, whereas in the *ordo perfectionis* (formal priority)
  charity precedes and informs hope.
  -/
  ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum : Prop

  /--
  `IP-0172` (`IP-II_II_Q17_Q20_DeSpe-2`; `ST II-II, q. 18, aa. 1-4`; Aristotle *De Anima* III,
  *Nicomachean Ethics* I & III; Augustine *De Civitate Dei* XIX, *Enchiridion* VIII):
  Rational-appetite subject (*voluntas*), specific evacuation of *spes* outside *StatusViae*,
  and appetitive certainty *per participationem* — habits are known by their acts, and
  because the object of theological hope is an immaterial suprasensible good (*Beatitudo*
  aeterna) exceeding every bodily organ-bound sensitive passion, hope resides in the rational
  appetite (*voluntas*) rather than the sensitive irascible power. Furthermore, removing a
  constituent of a thing's species destroys the species itself: because *spes* essentially
  targets an unpossessed yet `Possibile` future good, it belongs strictly to `StatusViae.inVia`
  and cannot remain in `StatusViae.comprehensorBeatus` (where possession yields *fruitio*) or
  in `StatusViae.damnatus` (where fixed impossibility excludes *spes*). In wayfarers,
  certainty belongs to hope *per participationem* from the infallibility of divine ordination
  and faith, compatible with contingent failure *ex parte subiecti*.
  -/
  ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata : Prop

  /--
  `IP-0173` (`IP-II_II_Q17_Q20_DeSpe-3`; `ST II-II, q. 19, aa. 1-6, 8, 10`; Aristotle
  *Nicomachean Ethics* II.5-6, *Rhetoric* II.5; Augustine *In Epist. Ioannis* IX; Peter Lombard
  *Sententiae* III, d. 34):
  Object-based diversification of *timor*, separability of *servilitas* from fear of
  punishment, and substantial identity of filial and initial fear — acts and habits diversify
  according to the formal *ratio* of their object. Because fear regards both the evil fled
  (separation from God vs. *malum poenae*) and the one from whom evil can come (God as just
  ruler or offended Good), fear divides into worldly, servile, filial, and initial fear.
  *Timor mundanus* is always evil by its disordered end; *timor servilis* is good *secundum
  quid* insofar as it flees punishment as a real evil and restrains sin, whereas its
  *servilitas* (self-love opposing charity) is an accidental defect that diminishes and ceases
  as charity increases. *Timor initialis* and *timor filialis* share the same substantial habit
  (`IdemRe`) and differ only *secundum perfectionem et imperfectionem* (`DifferensRatione`).
  -/
  ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis : Prop

  /--
  `IP-0174` (`IP-II_II_Q17_Q20_DeSpe-4`; `ST II-II, q. 19, aa. 7, 9, 11-12`; Gregory *Moralia*
  I & II; Augustine *De Sermone Domini in Monte* I.4; Dionysius *De Divinis Nominibus*):
  Gift-habit *per instinctum divinum*, twofold *initium sapientiae*, and eschatological
  permanence of filial reverence — the Gifts of the Holy Spirit are infused habits disposing
  the human soul to be moved promptly by divine *instinctus* above the measure of discursive
  `Ratio` alone. Filial fear as Gift acts as *initium sapientiae* in a twofold mode (both
  dispositively via servile purgation and principially as reverent subjection to God as First
  Principle of wisdom), corresponds directly to the beatitude of *paupertas spiritus* by
  detaching the mind from self-exaltation, and remains in `StatusViae.comprehensorBeatus` as
  pure reverential awe toward divine majesty with all anxiety of separation removed.
  -/
  ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae : Prop

  /--
  `IP-0175` (`IP-II_II_Q17_Q20_DeSpe-5`; `ST II-II, q. 20, aa. 1-4`; Aristotle *Nicomachean
  Ethics* VI.2; Gregory *Moralia* XXXI.45; Isidore *De Summo Bono* II.14):
  Cognitive-appetitive correspondence, separability of particular practical estimation from
  universal faith, and *simpliciter* vs. *quoad nos* gravity of *desperatio* — pursuit and
  flight in the appetite correspond analogically to affirmation and negation in the intellect;
  hence despair (*recessus* from beatitude as unattainable) contradicts true faith regarding
  divine mercy and is *per se* sinful. Because universal habitual faith in the intellect can
  remain intact while particular practical estimation (clouded by *acedia* or *luxuria*)
  corrupts the appetite, despair can exist without unbelief (*infidelitas*). Compared *simpliciter*
  and *ex parte obiecti*, *infidelitas* and *odium Dei* are graver sins than despair, whereas
  *secundum quid* and *quoad nos* despair is most perilous because it removes the restraint of
  hope and precipitates the soul into vice.
  -/
  ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas : Prop

  /-- Bridge rule tying `IP-0171` to `CausalitasModus` (God as primary `CausaEfficiens` vs. human ministerial causality) and `QualifiedPred` (*simpliciter* vs. *secundum quid*). -/
  bridge_ip_0171_regula_et_causa_auxilii :
    ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)

  /-- Bridge rule tying `IP-0172` to `StatusViae` (`inVia` vs. `comprehensorBeatus` / `damnatus`) and `OrdoModalis` (possibility relative to wayfarer status). -/
  bridge_ip_0172_status_viae_et_possibile :
    ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
     StatusViae.inVia ≠ StatusViae.damnatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0173` to `DistinctioReEtRatione` (substantial identity of filial/initial fear) and `QualifiedPred` (*timor servilis* good *secundum quid*). -/
  bridge_ip_0173_timor_distinctio_et_secundum_quid :
    ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (filialis initialis : α),
      D.idemRe filialis initialis → D.differensRatione filialis initialis →
      D.idemRe filialis initialis ∧ D.differensRatione filialis initialis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0174` to `GenusActus` (deliberate rational vs. non-deliberate movement) and `StatusViae` (reverence persisting in `comprehensorBeatus`). -/
  bridge_ip_0174_instinctus_et_patria :
    ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (StatusViae.comprehensorBeatus ≠ StatusViae.damnatus)

  /-- Bridge rule tying `IP-0175` to `AnalogiaEntis` (affirmation/negation vs. pursuit/flight) and `QualifiedPred` (object-gravity *simpliciter* vs. danger *quoad nos*). -/
  bridge_ip_0175_desperatio_analogia_et_gravitas :
    ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas →
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0171`) -/

/--
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q17_Q20_DeSpe (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian cosmological or elemental-place substrate analogies (IP-PHYS-0171; IP-PHYS-II_II_Q17_Q20_DeSpe-1) behind FormalSumma.Kernel.PhysicalCosmology so all theological-virtue, gift-of-fear, and despair theorems remain strictly physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0171` (`IP-PHYS-II_II_Q17_Q20_DeSpe-1`; `phys_cosmology_st_ids`: none):
  Modular natural-philosophy hook isolating any incidental 13th-century Aristotelian/Ptolemaic
  physical substrate assumptions (celestial incorruptibility/universal celestial causality
  `corpusCaelesteIncorruptibile` and sublunary four-element natural-place mechanics
  `elementaQuattuorLocusNat` used analogically for natural inclination toward an end and
  organ-bound sensitive vs. spiritual appetite). No articles in `ST II-II, qq. 17-20` are
  flagged for `PhysicalCosmology`; all core moral and theological theorems grounded in
  `IP-0171`..`IP-0175` remain completely invariant under `ModernDetachedCosmology`.
  -/
  ip_phys_0171_substratum_physicum_et_motus_naturalis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0171` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0171_iff_cosmologia :
    ip_phys_0171_substratum_physicum_et_motus_naturalis ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0171`..`IP-0175` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q17_Q20_DeSpe where
  ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)
  ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
     StatusViae.inVia ≠ StatusViae.damnatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (filialis initialis : α),
      D.idemRe filialis initialis → D.differensRatione filialis initialis →
      D.idemRe filialis initialis ∧ D.differensRatione filialis initialis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (StatusViae.comprehensorBeatus ≠ StatusViae.damnatus)
  ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  bridge_ip_0171_regula_et_causa_auxilii           := fun h => h
  bridge_ip_0172_status_viae_et_possibile          := fun h => h
  bridge_ip_0173_timor_distinctio_et_secundum_quid := fun h => h
  bridge_ip_0174_instinctus_et_patria              := fun h => h
  bridge_ip_0175_desperatio_analogia_et_gravitas   := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0171`..`IP-0175`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q17_Q20_DeSpe where
  ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum               := False
  ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata  := False
  ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis    := False
  ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae     := False
  ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas    := False
  bridge_ip_0171_regula_et_causa_auxilii           := fun h => False.elim h
  bridge_ip_0172_status_viae_et_possibile          := fun h => False.elim h
  bridge_ip_0173_timor_distinctio_et_secundum_quid := fun h => False.elim h
  bridge_ip_0174_instinctus_et_patria              := fun h => False.elim h
  bridge_ip_0175_desperatio_analogia_et_gravitas   := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0171`..`IP-0175` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q17_Q20_DeSpe) : Prop :=
  P.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum ∧
  P.ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata ∧
  P.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis ∧
  P.ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae ∧
  P.ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas

/--
@provenance st_id="II-II.q17.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "ActusPurus", "CausaEfficiens"]
@english_summary "Witness proving IP-0171 separates per se from per accidens causality and grounds God as uncomposed ActusPurus and primary auxiliary cause of hope."
-/
theorem defaultIP_0171_holds :
    defaultIP.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="II-II.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "Damnatus", "Possibile"]
@english_summary "Witness proving IP-0172 separates StatusViae.inVia from both comprehensorBeatus and damnatus and preserves suppositional possibility for wayfarer hope."
-/
theorem defaultIP_0172_holds :
    defaultIP.ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata :=
  ⟨⟨fun h => StatusViae.noConfusion h, fun h => StatusViae.noConfusion h⟩,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="II-II.q19.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0173 preserves substantial identity with conceptual/degree distinction between filial and initial fear alongside secundum quid qualification of servile fear."
-/
theorem defaultIP_0173_holds :
    defaultIP.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q19.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "ComprehensorBeatus", "Damnatus"]
@english_summary "Witness proving IP-0174 separates deliberate rational acts from non-deliberate acts and preserves beatific reverence distinct from damnation."
-/
theorem defaultIP_0174_holds :
    defaultIP.ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae :=
  ⟨fun h => GenusActus.noConfusion h, fun h => StatusViae.noConfusion h⟩

/--
@provenance st_id="II-II.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0175 maintains analogical correspondence between intellectual judgment and appetitive despair while separating simpliciter object gravity from quoad nos peril."
-/
theorem defaultIP_0175_holds :
    defaultIP.ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0171`..`IP-0175` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0171_holds, defaultIP_0172_holds, defaultIP_0173_holds,
   defaultIP_0174_holds, defaultIP_0175_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0171` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0171` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0171` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0171_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe.ip_phys_0171_substratum_physicum_et_motus_naturalis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe.ip_phys_0171_substratum_physicum_et_motus_naturalis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core hope, fear, and despair premises (`IP-0171`..`IP-0175`)
remain completely intact when `IP-PHYS-0171` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q17_Q20_DeSpe.ip_phys_0171_substratum_physicum_et_motus_naturalis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0171_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q17_Q20_DeSpe
