import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Insensibilitas", "Intemperantia", "Timiditas", "Verecundia", "Honestas", "DecorSpiritualis", "Tactus", "Gustus", "MediumRationis", "NecessitasPraesentisVitae", "BonumCommune", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PerSe", "Voluntarium"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1411, IP-1412, IP-1421, IP-1441, IP-1451) with deductive bridge theorems (bridge_ip_1411..bridge_ip_1415) and the modular PhysicalCosmology hook (IP-PHYS-1411) for ST II-II, qq. 141-145 (De Temperantia)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1411` .. `IP-1451`) -/

/--
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Tactus", "Gustus", "MediumRationis", "BonumCommune", "Insensibilitas", "Intemperantia", "Verecundia", "Honestas", "Simpliciter", "SecundumQuid"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1411..IP-1451) and their Kernel bridge implications presupposed across ST II-II, qq. 141-145."
-/
structure ImplicitPremisesII_II_Q141_Q145_DeTemperantia where
  /-- `IP-1411` (`ST II-II, q. 141, aa. 1-5`; Aristotle *Nic. Eth.* II.6, III.10-11, *De Anima* II.3):
  Rational-appetitive specification (`mediumRationis` ≠ `mediumRei`) and primacy of touch (*per se*)
  with taste *secundum quid*. -/
  ip_1411_moderatio_rationis_et_primatus_tactus : Prop

  /-- `IP-1412` (`ST II-II, q. 141, aa. 6-8`; Aristotle *Nic. Eth.* I.2, *Politics* I.2):
  Teleological rule of fitting life-necessity (`conveniens`, distinct from `necessariumAbsolute`)
  and primacy of the common good over private good. -/
  ip_1412_regula_necessitatis_et_bonum_commune : Prop

  /-- `IP-1421` (`ST II-II, q. 142, aa. 1-4`, `q. 143, a. 1`; Aristotle *Nic. Eth.* II.7, III.12):
  Natural teleology of pleasure, twofold gravity axis (*ex parte materiae* vs. *ex parte voluntarii*),
  and threefold partition of cardinal virtues. -/
  ip_1421_ordo_delectationis_voluntarium_et_partes : Prop

  /-- `IP-1441` (`ST II-II, q. 144, aa. 1-4`; Aristotle *Nic. Eth.* IV.9; John Damascene *De Fide Orth.* II.15):
  Passion-vs.-habitus distinction for *verecundia* and suppositional disposition (`necessariumExSuppositione`)
  of the virtuous person. -/
  ip_1441_verecundia_passio_et_suppositio_virtuosi : Prop

  /-- `IP-1451` (`ST II-II, q. 145, aa. 1-4`; Pseudo-Dionysius *De Div. Nom.* IV; Cicero *De Off.* I.5):
  Spiritual beauty (*decor spiritualis*), analogical predication, and real identity with conceptual
  distinction across *honestum*, *utile*, and *delectabile*. -/
  ip_1451_honestas_decor_et_distinctio_bonorum : Prop

  /-- Structural bridge projection for `IP-1411`. -/
  rule_ip_1411 :
    ip_1411_moderatio_rationis_et_primatus_tactus →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Structural bridge projection for `IP-1412`. -/
  rule_ip_1412 :
    ip_1412_regula_necessitatis_et_bonum_commune →
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Structural bridge projection for `IP-1421`. -/
  rule_ip_1421 :
    ip_1421_ordo_delectationis_voluntarium_et_partes →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Structural bridge projection for `IP-1441`. -/
  rule_ip_1441 :
    ip_1441_verecundia_passio_et_suppositio_virtuosi →
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p)

  /-- Structural bridge projection for `IP-1451`. -/
  rule_ip_1451 :
    ip_1451_honestas_decor_et_distinctio_bonorum →
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum ∧
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y

/-! ### Deductive Bridge Theorems (`bridge_ip_1411_*` .. `bridge_ip_1415_*`) -/

/-- Deductive bridge rule `1411` (`IP-1411`): derives `mediumRationis ≠ mediumRei` and
    `QualifiedPred` *distinguo* non-collapse. -/
theorem bridge_ip_1411_moderatio_et_tactus
    (ip : ImplicitPremisesII_II_Q141_Q145_DeTemperantia)
    (h : ip.ip_1411_moderatio_rationis_et_primatus_tactus) :
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) :=
  ip.rule_ip_1411 h

/-- Deductive bridge rule `1412` (`IP-1412`): derives fittingness-to-possibility (`conveniens → possibile`)
    and non-collapse of fitting life-necessity into absolute necessity. -/
theorem bridge_ip_1412_regula_et_bonum_commune
    (ip : ImplicitPremisesII_II_Q141_Q145_DeTemperantia)
    (h : ip.ip_1412_regula_necessitatis_et_bonum_commune) :
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) :=
  ip.rule_ip_1412 h

/-- Deductive bridge rule `1413` (`IP-1421`): derives `actusHumanus ≠ actusHominis` and
    `perSe ≠ perAccidens` causality separation across vices and virtue parts. -/
theorem bridge_ip_1413_ordo_delectationis_et_partes
    (ip : ImplicitPremisesII_II_Q141_Q145_DeTemperantia)
    (h : ip.ip_1421_ordo_delectationis_voluntarium_et_partes) :
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens :=
  ip.rule_ip_1421 h

/-- Deductive bridge rule `1414` (`IP-1441`): derives suppositional-necessity-to-possibility
    (`necessariumExSuppositione → possibile`) and separation from absolute necessity. -/
theorem bridge_ip_1414_verecundia_et_suppositio
    (ip : ImplicitPremisesII_II_Q141_Q145_DeTemperantia)
    (h : ip.ip_1441_verecundia_passio_et_suppositio_virtuosi) :
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p) :=
  ip.rule_ip_1441 h

/-- Deductive bridge rule `1415` (`IP-1451`): derives analogical non-univocity and real-identity
    with conceptual-distinction (`idemRe ∧ differensRatione`) across the triad of the good. -/
theorem bridge_ip_1415_honestas_et_distinctio_bonorum
    (ip : ImplicitPremisesII_II_Q141_Q145_DeTemperantia)
    (h : ip.ip_1451_honestas_decor_et_distinctio_bonorum) :
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) :=
  ip.rule_ip_1451 h

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-1411`) -/

/--
@provenance st_id="II-II.q141.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "Tactus", "Natura"]
@english_summary "Isolated incidental 13th-century Aristotelian natural-philosophy and somatic-constitution framing (IP-PHYS-1411) tied to PhysicalCosmology; flagged st_ids: none."
-/
structure PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia [PhysicalCosmology] where
  ip_phys_1411_incidental_somatic_cosmological_framing : Prop
  ip_phys_1411_iff_cosmology :
    ip_phys_1411_incidental_somatic_cosmological_framing ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1411..IP-1451` grounded in `FormalSumma.Kernel`. -/
def defaultIP : ImplicitPremisesII_II_Q141_Q145_DeTemperantia where
  ip_1411_moderatio_rationis_et_primatus_tactus :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_1412_regula_necessitatis_et_bonum_commune :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1421_ordo_delectationis_voluntarium_et_partes :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_1441_verecundia_passio_et_suppositio_virtuosi :=
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p)
  ip_1451_honestas_decor_et_distinctio_bonorum :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum ∧
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y
  rule_ip_1411 := fun h => h
  rule_ip_1412 := fun h => h
  rule_ip_1421 := fun h => h
  rule_ip_1441 := fun h => h
  rule_ip_1451 := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1411..IP-1451`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q141_Q145_DeTemperantia where
  ip_1411_moderatio_rationis_et_primatus_tactus    := False
  ip_1412_regula_necessitatis_et_bonum_commune     := False
  ip_1421_ordo_delectationis_voluntarium_et_partes := False
  ip_1441_verecundia_passio_et_suppositio_virtuosi := False
  ip_1451_honestas_decor_et_distinctio_bonorum     := False
  rule_ip_1411 := fun h => False.elim h
  rule_ip_1412 := fun h => False.elim h
  rule_ip_1421 := fun h => False.elim h
  rule_ip_1441 := fun h => False.elim h
  rule_ip_1451 := fun h => False.elim h

/--
@provenance st_id="II-II.q141.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "MediumRei", "Tactus", "Gustus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1411 separates temperance's mediumRationis from justice's mediumRei and preserves simpliciter vs. secundum quid distinction."
-/
theorem defaultIP_1411_holds :
    defaultIP.ip_1411_moderatio_rationis_et_primatus_tactus :=
  ⟨by decide, fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q141.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "NecessariumAbsolute", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1412 separates fitting life-necessity from absolute necessity."
-/
theorem defaultIP_1412_holds :
    defaultIP.ip_1412_regula_necessitatis_et_bonum_commune :=
  ⟨fun M p hp => M.conv_impl_poss p hp, conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q142.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Witness proving IP-1421 separates deliberate human acts from non-deliberate acts and per se from per accidens causality."
-/
theorem defaultIP_1421_holds :
    defaultIP.ip_1421_ordo_delectationis_voluntarium_et_partes :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="II-II.q144.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione", "NecessariumAbsolute"]
@english_summary "Witness proving IP-1441 separates suppositional necessity from absolute necessity."
-/
theorem defaultIP_1441_holds :
    defaultIP.ip_1441_verecundia_passio_et_suppositio_virtuosi := by
  refine ⟨fun M p hp => M.supp_impl_poss p hp, ?_⟩
  let M : OrdoModalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  exact ⟨M, True, trivial, id⟩

/--
@provenance st_id="II-II.q145.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestum", "Utile", "Delectabile", "IdemRe", "DifferensRatione", "AnalogiaEntis"]
@english_summary "Witness proving IP-1451 maintains analogical non-univocity and real identity with conceptual distinctness."
-/
theorem defaultIP_1451_holds :
    defaultIP.ip_1451_honestas_decor_et_distinctio_bonorum :=
  ⟨by decide, by decide, fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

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
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1411_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia.ip_phys_1411_incidental_somatic_cosmological_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q141_Q145_DeTemperantia.ip_phys_1411_incidental_somatic_cosmological_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

end FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia
