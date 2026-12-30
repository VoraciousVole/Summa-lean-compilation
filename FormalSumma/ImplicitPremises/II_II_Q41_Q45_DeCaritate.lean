import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "Pax", "BonumCommune", "Iustitia", "Intentio", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "StatusViae", "Motus", "Ratio", "Virtus", "Natura", "Gratia", "Beatitudo"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0411, IP-0421, IP-0431, IP-0441, IP-0451) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0411; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q41_Q45_DeCaritate (ST II-II, qq. 41-45, 26 articles on strife, sedition, scandal, the precepts of charity, and the gift of wisdom)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q41_Q45_DeCaritate

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0411` .. `IP-0451`) -/

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "BonumCommune", "Iustitia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "StatusViae"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0411, IP-0421, IP-0431, IP-0441, IP-0451) presupposed across ST II-II, qq. 41-45 (De Caritate: rixa, seditio, scandalum, praecepta caritatis, donum sapientiae) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesII_II_Q41_Q45_DeCaritate where
  /--
  `IP-0411` (`ST II-II, q. 41, aa. 1-2`; Aristotle *Nicomachean Ethics* IV.5;
  Augustine *Contra Faustum* XXII.74):
  Intentional-causal qualification of private strife (*rixa*) vs. just defense —
  moral acts (`actusHumanus`) are specified by the agent's `intentio` and due measure:
  private combativeness aiming directly (`perSe`) at harming another out of disordered
  anger (`motus` of ire as daughter-vice) is always sinful, whereas moderate repelling of
  injury or judicial coercion ordered to `iustitia` and peace lacks the *ratio* of
  sinful strife (`secundum quid` external conflict without `simpliciter` malice).
  -/
  ip_0411_intentio_et_causalitas_rixae : Prop

  /--
  `IP-0421` (`ST II-II, q. 42, aa. 1-2`; Augustine *De Civitate Dei* II.21;
  Aristotle *Politics* I.2, III.6-7):
  Civic unity under law and `bonumCommune` as standard of sedition — a political
  multitude (*populus*) is formally constituted by consensual union in `iustitia` and
  ordination to the `bonumCommune` (`estLexVera`). Hence sedition (`seditio`) is a
  special `peccatumMortale` directly opposing charity toward the common good, whereas
  resisting a tyrannical regime that lacks `adBonumCommune` does not `simpliciter` incur
  the guilt of sedition (`distinguo` of `simpliciter` vs. `secundumQuid`).
  -/
  ip_0421_unitas_multitudinis_et_bonum_commune : Prop

  /--
  `IP-0431` (`ST II-II, q. 43, aa. 1-8`; Jerome *In Matt.* XV; Gregory *Hom. in Ezech.* I.7):
  `Per se` vs. `per accidens` spiritual causality and hierarchy of goods in scandal —
  active scandal separates acts intentionally (`perSe`) or by intrinsically disordered
  appearance (*minus rectum*) occasioning another's spiritual ruin from acts only
  incidentally (`perAccidens`) misinterpreted through the observer's weakness or malice;
  and moral obligation observes a strict priority of necessary spiritual goods over
  dispensable spiritual or temporal goods.
  -/
  ip_0431_occasio_ruinae_per_se_et_ordo_bonorum : Prop

  /--
  `IP-0441` (`ST II-II, q. 44, aa. 1-8`; Aristotle *Nicomachean Ethics* I.1-2, IX.4;
  Augustine *De Doctrina Christiana* I.22-27):
  Teleological ordering of law to virtue and `inVia` vs. `comprehensorBeatus` fulfillment
  of charity's precepts — genuine `Lex` orders human acts to `virtus` and `beatitudo`,
  uniting the twofold precept (God *propter se* and neighbor *propter Deum*) under one
  formal `Ratio` as *finis praecepti*, while distinguishing total actual perfection
  (`comprehensorBeatus`) from attainable habitual perfection (`inVia`) and preserving
  ordered proportions of `natura` and `gratia`.
  -/
  ip_0441_lex_ad_finem_et_status_viae_caritatis : Prop

  /--
  `IP-0451` (`ST II-II, q. 45, aa. 1-6`; Aristotle *Metaphysics* I.2, *Nicomachean Ethics* VI.7;
  Pseudo-Dionysius *De Div. Nom.* II.9; Augustine *De Trin.* XII.14, *De Civ. Dei* XIX.13):
  Judgment through the highest cause by connatural sympathy and peace as ordered tranquility —
  the wise intellect (`intellectus`, speculative and practical) judges and orders all
  things through the highest divine cause (*altissima causa*); unlike acquired wisdom,
  the infused gift of wisdom judges *per modum inclinationis* via connatural union
  effected by charity in the will, cannot coexist with `peccatumMortale`, accompanies
  sanctifying `gratia`, and yields the seventh beatitude of peace (*pax*).
  -/
  ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis : Prop

  /-- Bridge rule tying `IP-0411` to `GenusActus` and `CausalitasModus` separation. -/
  bridge_ip_0411_actus_et_causalitas :
    ip_0411_intentio_et_causalitas_rixae →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-0421` to `estLexVera` (`adBonumCommune`) and `QualifiedPred`. -/
  bridge_ip_0421_lex_et_bonum_commune :
    ip_0421_unitas_multitudinis_et_bonum_commune →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune) ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0431` to `CausalitasModus` and `MediumVirtutis` distinction. -/
  bridge_ip_0431_occasio_et_medium :
    ip_0431_occasio_ruinae_per_se_et_ordo_bonorum →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis

  /-- Bridge rule tying `IP-0441` to `StatusViae`, `DistinctioReEtRatione`, and `OrdoModalis`. -/
  bridge_ip_0441_status_et_ratio :
    ip_0441_lex_ad_finem_et_status_viae_caritatis →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "caritas") (Ratio.mk "caritas") ∧
      D.differensRatione (Ratio.mk "modusVia") (Ratio.mk "modusPatria")) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0451` to `PerSeNotumStatus`, `StatusViae`, and `OrdoModalis` non-collapse. -/
  bridge_ip_0451_sapientia_et_pax :
    ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis →
    StatusViae.inVia ≠ StatusViae.damnatus ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0411`) -/

/--
@provenance st_id="II-II.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis", "Motus", "Caritas", "Sapientia"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q41_Q45_DeCaritate (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physiological/corporeal-passion and sense-taste analogies (IP-PHYS-0411; cf. II-II.q41.a2 and q.45.a2) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate [PhysicalCosmology] where
  /--
  `IP-PHYS-0411` (PhysicalCosmology flagged `st_ids`: none; cf. incidental bodily-combat,
  sensitive-passion physiology, and gustatory/corporeal analogies in `ST II-II, q. 41, aa. 1-2`
  and `q. 45, a. 2`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic
  cosmological hypotheses (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`)
  behind `PhysicalCosmology`. All core moral and theological premises of strife, sedition,
  scandal, charity's precepts, and the gift of wisdom (`IP-0411`..`IP-0451`) remain invariant
  when this physical substrate is detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0411_analogiae_corporeae_et_cosmologia : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0411` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0411_iff_cosmology :
    ip_phys_0411_analogiae_corporeae_et_cosmologia ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesII_II_Q41_Q45_DeCaritate` isolating `IP-0411`..`IP-0451`. -/
def defaultIP : ImplicitPremisesII_II_Q41_Q45_DeCaritate where
  ip_0411_intentio_et_causalitas_rixae :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0421_unitas_multitudinis_et_bonum_commune :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune) ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0431_occasio_ruinae_per_se_et_ordo_bonorum :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis
  ip_0441_lex_ad_finem_et_status_viae_caritatis :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "caritas") (Ratio.mk "caritas") ∧
      D.differensRatione (Ratio.mk "modusVia") (Ratio.mk "modusPatria")) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis :=
    StatusViae.inVia ≠ StatusViae.damnatus ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  bridge_ip_0411_actus_et_causalitas  := fun h => h
  bridge_ip_0421_lex_et_bonum_commune := fun h => h
  bridge_ip_0431_occasio_et_medium    := fun h => h
  bridge_ip_0441_status_et_ratio      := fun h => h
  bridge_ip_0451_sapientia_et_pax     := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0411`..`IP-0451`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q41_Q45_DeCaritate where
  ip_0411_intentio_et_causalitas_rixae                 := False
  ip_0421_unitas_multitudinis_et_bonum_commune         := False
  ip_0431_occasio_ruinae_per_se_et_ordo_bonorum        := False
  ip_0441_lex_ad_finem_et_status_viae_caritatis        := False
  ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis := False
  bridge_ip_0411_actus_et_causalitas  := fun h => False.elim h
  bridge_ip_0421_lex_et_bonum_commune := fun h => False.elim h
  bridge_ip_0431_occasio_et_medium    := fun h => False.elim h
  bridge_ip_0441_status_et_ratio      := fun h => False.elim h
  bridge_ip_0451_sapientia_et_pax     := fun h => False.elim h

/--
@provenance st_id="II-II.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Rixa", "ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0411 separates deliberate human acts from non-deliberate acts and per se from per accidens causality in strife."
-/
theorem defaultIP_0411_holds :
    defaultIP.ip_0411_intentio_et_causalitas_rixae :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="II-II.q42.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Seditio", "Lex", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0421 extracts ordination to bonumCommune from genuine law and preserves simpliciter vs. secundum quid qualification of resistance vs. sedition."
-/
theorem defaultIP_0421_holds :
    defaultIP.ip_0421_unitas_multitudinis_et_bonum_commune :=
  ⟨fun _ hl => hl.2.1,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q43.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scandalum", "PerSe", "PerAccidens", "MediumRei", "MediumRationis"]
@english_summary "Witness proving IP-0431 separates per se from per accidens causality and objective from rational mean in evaluating scandal."
-/
theorem defaultIP_0431_holds :
    defaultIP.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun h => MediumVirtutis.noConfusion h⟩

/--
@provenance st_id="II-II.q44.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "StatusViae", "ComprehensorBeatus", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0441 separates wayfarer and blessed fulfillment of charity's precepts, preserves conceptual distinction of modes, and upholds fittingness-to-possibility."
-/
theorem defaultIP_0441_holds :
    defaultIP.ip_0441_lex_ad_finem_et_status_viae_caritatis :=
  ⟨fun h => StatusViae.noConfusion h,
   ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩,
   fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="II-II.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "StatusViae", "QuoadSe", "QuoadNos", "Conveniens"]
@english_summary "Witness proving IP-0451 separates grace-bound wayfarers from damnation, quoad se from quoad nos intelligibility, and fittingness from absolute necessity."
-/
theorem defaultIP_0451_holds :
    defaultIP.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis :=
  ⟨fun h => StatusViae.noConfusion h,
   perSeNotum_quoadSe_non_semper_quoadNos,
   conveniens_non_est_necessariumAbsolute⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0411`..`IP-0451` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0411_intentio_et_causalitas_rixae ∧
    defaultIP.ip_0421_unitas_multitudinis_et_bonum_commune ∧
    defaultIP.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum ∧
    defaultIP.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
    defaultIP.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis :=
  ⟨defaultIP_0411_holds, defaultIP_0421_holds, defaultIP_0431_holds,
   defaultIP_0441_holds, defaultIP_0451_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0411_intentio_et_causalitas_rixae ∧
    ¬ suspendedIP.ip_0411_intentio_et_causalitas_rixae ∧
    defaultIP.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis ∧
    ¬ suspendedIP.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis :=
  ⟨defaultIP_0411_holds, id, defaultIP_0451_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0411` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0411` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-0411` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0411_mutabilis :
    @PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate.ip_phys_0411_analogiae_corporeae_et_cosmologia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate.ip_phys_0411_analogiae_corporeae_et_cosmologia
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-0411`..`IP-0451` remain completely intact when `IP-PHYS-0411`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0411_intentio_et_causalitas_rixae ∧
     defaultIP.ip_0421_unitas_multitudinis_et_bonum_commune ∧
     defaultIP.ip_0431_occasio_ruinae_per_se_et_ordo_bonorum ∧
     defaultIP.ip_0441_lex_ad_finem_et_status_viae_caritatis ∧
     defaultIP.ip_0451_iudicium_per_connaturalitatem_et_pax_ordinis) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q41_Q45_DeCaritate.ip_phys_0411_analogiae_corporeae_et_cosmologia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0411_mutabilis.2⟩

end FormalSumma.ImplicitPremises.II_II_Q41_Q45_DeCaritate
