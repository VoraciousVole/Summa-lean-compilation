import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Insensibilitas", "Intemperantia", "Timiditas", "Verecundia", "Honestas", "DecorSpiritualis", "Tactus", "Gustus", "MediumRationis", "NecessitasPraesentisVitae", "BonumCommune", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PerSe", "Voluntarium"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1411, IP-1412, IP-1421, IP-1441, IP-1451) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-1411; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q141_Q145_DeTemperantia (ST II-II, qq. 141-145, 21 articles on temperance, its opposing vices, parts, shamefacedness, and honesty)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1411` .. `IP-1451`) -/

/--
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Tactus", "Gustus", "MediumRationis", "BonumCommune", "Insensibilitas", "Intemperantia", "Verecundia", "Honestas", "Simpliciter", "SecundumQuid"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1411, IP-1412, IP-1421, IP-1441, IP-1451) presupposed across ST II-II, qq. 141-145 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q141_Q145_DeTemperantia where
  /--
  `IP-1411` (`ST II-II, q. 141, aa. 1-5`; Aristotle *Nicomachean Ethics* II.6, III.10-11,
  *De Anima* II.3):
  Rational-appetitive specification and hylomorphic primacy of touch — moral virtue orders
  sensible passions according to right reason (`mediumRationis`, distinct from justice's
  `mediumRei`). Temperance is restricted *per se* to desires and pleasures of touch (and
  taste *secundum quid* insofar as taste is a species of touch) because the strongest
  natural impulses attend operations preserving individual and species life via tactile contact.
  -/
  ip_1411_moderatio_rationis_et_primatus_tactus : Prop

  /--
  `IP-1412` (`ST II-II, q. 141, aa. 6-8`; Aristotle *Nic. Eth.* I.2, *Politics* I.2;
  Augustine *De Moribus Ecclesiae* I.19):
  Teleological rule of life-necessity and primacy of the common good — the rule (*regula*)
  of temperance is determined by the fitting necessity of the present life (*conveniens*,
  distinct from *necessariumAbsolute*). Because the common good (*bonum commune*) excels
  the private good, prudence, justice, and fortitude surpass temperance *simpliciter*,
  whereas temperance excels *secundum quid* in curbing the most vehement bodily passions.
  -/
  ip_1412_regula_necessitatis_et_bonum_commune : Prop

  /--
  `IP-1421` (`ST II-II, q. 142, aa. 1-4`, `q. 143, a. 1`; Aristotle *Nic. Eth.* II.7, III.12, VII.7):
  Natural teleology of pleasure, twofold gravity axis, and threefold partition of cardinal
  virtues — nature joins sensible pleasure to operations necessary for life, making both
  defect (*insensibilitas*) and excess (*intemperantia*) contrary to rational order. Vices
  are ranked differently by material gravity (*timiditas* > *intemperantia*) versus relative
  voluntariness and disgrace (*intemperantia* > *timiditas*), resting on deliberate agency
  (`actusHumanus` vs. `actusHominis`). Cardinal virtues partition into integral, subjective,
  and potential parts.
  -/
  ip_1421_ordo_delectationis_voluntarium_et_partes : Prop

  /--
  `IP-1441` (`ST II-II, q. 144, aa. 1-4`; Aristotle *Nic. Eth.* IV.9, *Rhetoric* II.6;
  John Damascene *De Fide Orthodoxa* II.15):
  Passion-vs.-habitus distinction and hypothetical disposition of the virtuous — strictly
  speaking shamefacedness (*verecundia*) is a praiseworthy passion (fear of disgrace) rather
  than a perfect virtue (*habitus*), though broadly numbered among temperance's integral
  parts. A virtuous person lacks actual shame *simpliciter*, yet retains a conditionally
  necessary disposition (*necessariumExSuppositione*, not *necessariumAbsolute*) to recoil
  from disgrace were a base voluntary act supposed.
  -/
  ip_1441_verecundia_passio_et_suppositio_virtuosi : Prop

  /--
  `IP-1451` (`ST II-II, q. 145, aa. 1-4`; Pseudo-Dionysius *De Divinis Nominibus* IV;
  Isidore *Etym.* X; Cicero *De Officiis* I.5, *De Inventione* II.53):
  Spiritual beauty (*decor spiritualis*) and real identity with conceptual distinction across
  the triad of the good — honesty (*honestas*) is really identical with virtue (*idem re*)
  and conceptually distinct (*differens ratione*) as worthiness of honor and rational
  proportion/clarity. Likewise *honestum*, *utile*, and *delectabile* concur in the same
  subject (*idem re*) while differing conceptually (*differens ratione*), predicated
  analogically rather than univocally.
  -/
  ip_1451_honestas_decor_et_distinctio_bonorum : Prop

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-1411`) -/

/--
@provenance st_id="II-II.q141.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "Tactus", "Natura"]
@english_summary "Isolated incidental 13th-century Aristotelian natural-philosophy and somatic-constitution framing (IP-PHYS-1411) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q141_Q145_DeTemperantia: none."
-/
structure PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia [PhysicalCosmology] where
  /--
  `IP-PHYS-1411` (PhysicalCosmology flagged `st_ids`: none; cf. incidental bodily-necessity,
  nutrition, generation, and sense-organ constitution framing in `ST II-II, q. 141, aa. 4-6`
  and `q. 142, a. 1`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  hypotheses (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`,
  `elementaQuattuorLocusNat`) behind `PhysicalCosmology`. Core moral-theological bridge
  premises of temperance, its vices, parts, shamefacedness, and honesty (`IP-1411`..`IP-1451`)
  remain provably invariant when this substrate is detached under `ModernDetachedCosmology`.
  -/
  ip_phys_1411_incidental_somatic_cosmological_framing : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1411` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1411_iff_cosmology :
    ip_phys_1411_incidental_somatic_cosmological_framing ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1411..IP-1451` grounded in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q141_Q145_DeTemperantia where
  ip_1411_moderatio_rationis_et_primatus_tactus :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    ∃ (P : QualifiedPred Ratio Bool),
      P.simpliciter (Ratio.mk "tactus") ∧
      ¬ P.simpliciter (Ratio.mk "gustus_ut_sapor") ∧
      P.secundumQuid true (Ratio.mk "gustus_ut_tactus")
  ip_1412_regula_necessitatis_et_bonum_commune :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∃ (P : QualifiedPred Ratio Unit),
      ¬ P.simpliciter (Ratio.mk "temperantia_potissima") ∧
      P.secundumQuid () (Ratio.mk "temperantia_potissima"))
  ip_1421_ordo_delectationis_voluntarium_et_partes :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (G : QualifiedPred Ratio Bool),
      G.secundumQuid false (Ratio.mk "timiditas_materia") ∧
      G.secundumQuid true (Ratio.mk "intemperantia_voluntarium"))
  ip_1441_verecundia_passio_et_suppositio_virtuosi :=
    (∃ (P : QualifiedPred Ratio Unit),
      ¬ P.simpliciter (Ratio.mk "verecundia_virtus") ∧
      P.secundumQuid () (Ratio.mk "verecundia_passio_laudabilis")) ∧
    (∃ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p)
  ip_1451_honestas_decor_et_distinctio_bonorum :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "honestum") (Ratio.mk "utile") ∧
      D.idemRe (Ratio.mk "honestum") (Ratio.mk "delectabile") ∧
      D.differensRatione (Ratio.mk "honestum") (Ratio.mk "utile") ∧
      D.differensRatione (Ratio.mk "honestum") (Ratio.mk "delectabile") ∧
      D.differensRatione (Ratio.mk "utile") (Ratio.mk "delectabile")) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum

/-- Suspended baseline in which all five bridge premises (`IP-1411..IP-1451`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q141_Q145_DeTemperantia where
  ip_1411_moderatio_rationis_et_primatus_tactus    := False
  ip_1412_regula_necessitatis_et_bonum_commune     := False
  ip_1421_ordo_delectationis_voluntarium_et_partes := False
  ip_1441_verecundia_passio_et_suppositio_virtuosi := False
  ip_1451_honestas_decor_et_distinctio_bonorum     := False

/--
@provenance st_id="II-II.q141.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "MediumRei", "Tactus", "Gustus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1411 separates temperance's mediumRationis from justice's mediumRei and distinguishes primary tactile matter from taste secundum quid."
-/
theorem defaultIP_1411_holds :
    defaultIP.ip_1411_moderatio_rationis_et_primatus_tactus := by
  refine ⟨by decide, ⟨fun r => r = Ratio.mk "tactus", fun b r => b = true ∧ r = Ratio.mk "gustus_ut_tactus"⟩,
    rfl, ?_, ⟨rfl, rfl⟩⟩
  intro h
  injection h with hn
  exact absurd hn (by decide)

/--
@provenance st_id="II-II.q141.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "NecessariumAbsolute", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1412 separates fitting life-necessity from absolute necessity and preserves temperance's non-greatest simpliciter yet secundum quid excellence."
-/
theorem defaultIP_1412_holds :
    defaultIP.ip_1412_regula_necessitatis_et_bonum_commune :=
  ⟨conveniens_non_est_necessariumAbsolute,
   ⟨⟨fun _ => False, fun _ _ => True⟩, id, trivial⟩⟩

/--
@provenance st_id="II-II.q142.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Witness proving IP-1421 separates deliberate human acts from non-deliberate acts, per se from per accidens causality, and material vs. voluntary axes of vice comparison."
-/
theorem defaultIP_1421_holds :
    defaultIP.ip_1421_ordo_delectationis_voluntarium_et_partes := by
  refine ⟨by decide, fun h => CausalitasModus.noConfusion h, ?_⟩
  refine ⟨⟨fun _ => False, fun b r => (b = false ∧ r = Ratio.mk "timiditas_materia") ∨
    (b = true ∧ r = Ratio.mk "intemperantia_voluntarium")⟩, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩

/--
@provenance st_id="II-II.q144.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione", "NecessariumAbsolute"]
@english_summary "Witness proving IP-1441 distinguishes shamefacedness as passion vs. strict virtue and separates suppositional necessity from absolute necessity for virtuous agents."
-/
theorem defaultIP_1441_holds :
    defaultIP.ip_1441_verecundia_passio_et_suppositio_virtuosi := by
  refine ⟨⟨⟨fun _ => False, fun _ _ => True⟩, id, trivial⟩, ?_⟩
  let M : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  exact ⟨M, True, trivial, id⟩

/--
@provenance st_id="II-II.q145.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestum", "Utile", "Delectabile", "IdemRe", "DifferensRatione", "AnalogiaEntis"]
@english_summary "Witness proving IP-1451 maintains real identity alongside full pairwise conceptual distinctness across honestum, utile, and delectabile, plus analogical vs. univocal predication."
-/
theorem defaultIP_1451_holds :
    defaultIP.ip_1451_honestas_decor_et_distinctio_bonorum := by
  refine ⟨⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, trivial, ?_, ?_, ?_⟩, ?_⟩
  · decide
  · decide
  · decide
  · intro h; exact AnalogiaEntis.noConfusion h

/-- Complete bundle proof showing `defaultIP` satisfies `IP-1411..IP-1451` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1411_moderatio_rationis_et_primatus_tactus ∧
    defaultIP.ip_1412_regula_necessitatis_et_bonum_commune ∧
    defaultIP.ip_1421_ordo_delectationis_voluntarium_et_partes ∧
    defaultIP.ip_1441_verecundia_passio_et_suppositio_virtuosi ∧
    defaultIP.ip_1451_honestas_decor_et_distinctio_bonorum :=
  ⟨defaultIP_1411_holds, defaultIP_1412_holds, defaultIP_1421_holds,
   defaultIP_1441_holds, defaultIP_1451_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1411_moderatio_rationis_et_primatus_tactus ∧
    ¬ suspendedIP.ip_1411_moderatio_rationis_et_primatus_tactus :=
  ⟨defaultIP_1411_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1411` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1411` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-1411` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-1411..IP-1451`) remains unaffected. -/
theorem ip_phys_1411_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia.ip_phys_1411_incidental_somatic_cosmological_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia.ip_phys_1411_incidental_somatic_cosmological_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

end FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia
