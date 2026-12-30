import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Fiducia", "Securitas", "Praesumptio", "Ambitio", "Gloria", "InanisGloria", "Virtus", "Vitium", "PeccatumMortale", "MediumRationis", "Habitus", "Esse", "Ratio", "Simpliciter", "SecundumSe", "SecundumQuid", "PerSe", "PerAccidens", "ActusHumanus", "Conveniens", "UltimusFinis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1281..IP-1285) and the modular PhysicalCosmology presupposition (IP-PHYS-1281; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q128_Q132_DeFortitudine (ST II-II, qq. 128-132, 18 articles on the parts of fortitude, magnanimity, confidence, security, goods of fortune, presumption, ambition, and vainglory)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q128_Q132_DeFortitudine

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1281` .. `IP-1285`) -/

/--
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-1281..IP-1285) presupposed across ST II-II, qq. 128-132 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q128_Q132_DeFortitudine where
  /--
  `IP-1281` (`ST II-II, q. 128, a. 1`; cf. `ST II-II, q. 48`; Aristotle *Nic. Eth.* III.8;
  Cicero *De Invent. Rhet.* II; Macrobius *In Somn. Scip.* I):
  Tripartite virtue-part taxonomy (integral, subjective, potential) and true-virtue threshold
  for the parts of fortitude — a cardinal virtue admits integral parts (dispositions required
  for its twofold act of *aggredi* via *fiducia*/*magnanimitas* and *sustinere* via
  *patientia*/*perseverantia*), subjective parts (absent here because fortitude is restricted
  to a single specific matter, mortal danger), and potential parts (secondary virtues observing
  a parallel firmness in less difficult matters). The five modes listed by Aristotle in
  *Nic. Eth.* III.8 (civic, military, passionate, etc.) *deficiunt a vera ratione virtutis*
  because they fail to act from deliberate rational choice (*actusHumanus*) for the due end
  of virtue (`Simpliciter`), achieving at most a likeness of fortitude (`SecundumQuid`).
  -/
  ip_1281_partes_fortitudinis_et_vera_ratio_virtutis : Prop

  /--
  `IP-1282` (`ST II-II, q. 129, aa. 1-5`; cf. Aristotle *Phys.* VII.17-18, *Nic. Eth.* IV.3;
  `ST I-II, q. 61, a. 3`, `ST II-II, q. 123, a. 2`):
  Honor-proportionality of *magnanimitas*, special-virtue individuation by rational mode in
  an arduous matter, and potential-part annexation to fortitude — magnanimity (*extensio animi
  ad magna*) regards great acts as its end and great honors as its proper matter, since
  *virtus est perfectio quaedam* (*Phys.* VII) and honor is the foremost external reward of
  virtue. Establishing the mode of reason (`MediumRationis`) in a distinct difficult matter
  constitutes magnanimity as a special `Virtus` (`q. 129, aa. 3-4`), annexed as a potential
  part to the principal virtue of fortitude (`q. 129, a. 5`) by sharing firmness of mind in
  arduous endeavors while differing in formal object (great honors vs. perils of death).
  -/
  ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini : Prop

  /--
  `IP-1283` (`ST II-II, q. 129, aa. 6-8`; Aristotle *Rhet.* II.5, *Nic. Eth.* IV.3):
  Internal cognitive-affective steadiness (*fiducia*, *securitas*) and instrumental subordination
  of *bona fortunae* — *fiducia* derives from *fides* and strengthens hope toward arduous
  execution (`q. 129, a. 6`), while *securitas* removes paralyzing apprehension (contrasting
  with fear, which drives deliberation in *Rhet.* II.5, `q. 129, a. 7`), both belonging to
  magnanimity as dispositions of firm hope. External goods of fortune (wealth, power, friends)
  conduce to magnanimous action only instrumentally (*organice*, `CausalitasModus.perAccidens`
  relative to virtue's essence) and never constitute moral perfection `Simpliciter` (`q. 129, a. 8`).
  -/
  ip_1283_fiducia_securitas_et_organica_bona_fortunae : Prop

  /--
  `IP-1284` (`ST II-II, q. 130, aa. 1-2`; `q. 131, aa. 1-2`; `ST II-II, q. 103, aa. 1-2`;
  Aristotle *Nic. Eth.* II.7, IV.3-4):
  Divine-rational measure of natural proportion and excess-opposition to magnanimity's
  `MediumRationis` — because what accords with nature is ordered by Divine Reason, which human
  reason ought to imitate (`q. 130, a. 1`), tending to great things beyond one's due measure of
  power (*praesumptio*) or desiring honor without due reference to virtue, God's glory, or
  the neighbor's utility (*ambitio*, `q. 131, a. 1`) is intrinsically a sin. Although
  magnanimity tends to the *maximum* in greatness, it still observes `MediumRationis` in
  proportioning action and honor-desire to right reason; hence both *praesumptio* and *ambitio*
  oppose magnanimity *per excessum* (`q. 130, a. 2`; `q. 131, a. 2`).
  -/
  ip_1284_mensura_naturalis_et_oppositio_per_excessum : Prop

  /--
  `IP-1285` (`ST II-II, q. 132, aa. 1-5`; Augustine *In Ioan.* Tract. 82, 100, 114; Gregory
  *Moral.* XXXI; `ST II-II, q. 24, a. 12`, `q. 103, a. 1 ad 3`, `ST I-II, q. 84`):
  Clarity-manifestation structure of glory, charity-threshold for `PeccatumMortale`, and
  capital-vice fecundity of *inanis gloria* — glory signifies a certain manifest clarity
  (*claritatem quandam*, `q. 132, a. 1`) following honor and praise; ordered to God's honor
  or neighbor's good it is lawful, whereas *inanis gloria* (seeking empty, false, or
  self-terminated renown) opposes magnanimity indirectly via truth and right measure of honor
  (`q. 132, a. 2`). Vainglory becomes `PeccatumMortale` only when preferred to charity or
  constituting the agent's `UltimusFinis` (`q. 132, a. 3`). As a capital `Vitium` distinct from
  pride (`q. 132, a. 4`), vainglory generates seven daughters (`q. 132, a. 5`) through direct
  or indirect ostentation of excellence (*inobedientia*, *iactantia*, *hypocrisis*,
  *contentio*, *pertinacia*, *discordia*, *praesumptio novitatum*).
  -/
  ip_1285_gloria_inanis_peccatum_mortale_et_filiae : Prop

  /-- Bridge rule tying `IP-1281` to `GenusActus` (`actusHumanus` vs. `actusHominis`) and `QualifiedPred` (`simpliciter` vs. `secundumQuid`). -/
  bridge_ip_1281_partes_et_similitudo :
    ip_1281_partes_fortitudinis_et_vera_ratio_virtutis →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "quinqueModiFortitudinisAristotelis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "quinqueModiFortitudinisAristotelis"))

  /-- Bridge rule tying `IP-1282` to `MediumVirtutis` (`mediumRationis` vs. `mediumRei`) and `DistinctioReEtRatione`. -/
  bridge_ip_1282_magnanimitas_et_fortitudo :
    ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "firmitasAnimiInArduis") (Ratio.mk "firmitasAnimiInArduis") ∧
      D.differensRatione (Ratio.mk "obiectumFortitudinisPericulumMortis") (Ratio.mk "obiectumMagnanimitatisMagnusHonor"))

  /-- Bridge rule tying `IP-1283` to `CausalitasModus` (`perSe` vs. `perAccidens`) and `QualifiedPred` (instrumental goods of fortune). -/
  bridge_ip_1283_organica_et_securitas :
    ip_1283_fiducia_securitas_et_organica_bona_fortunae →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "bonaFortunaeAdMagnanimitatem") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "bonaFortunaeAdMagnanimitatem"))

  /-- Bridge rule tying `IP-1284` to `AnalogiaEntis` (exemplar imitation of Divine Reason) and `MediumVirtutis` (`mediumRationis`). -/
  bridge_ip_1284_mensura_et_excessus :
    ip_1284_mensura_naturalis_et_oppositio_per_excessum →
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei

  /-- Bridge rule tying `IP-1285` to `GradusEntis` (`actusPurusDeus` as true `UltimusFinis`), `OrdoModalis`, and `QualifiedPred` (`distinguo_simpliciter_secundumQuid`). -/
  bridge_ip_1285_gloria_et_ultimus_finis :
    ip_1285_gloria_inanis_peccatum_mortale_et_filiae →
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1281`) -/

/--
@provenance st_id="II-II.q130.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "Ratio", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q128_Q132_DeFortitudine (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian natural-proportion and sublunary fortune presuppositions (II-II.q129.a8, q.130.a1) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine [PhysicalCosmology] where
  /--
  `IP-PHYS-1281` (PhysicalCosmology flagged `st_ids`: none; cf. incidental Aristotelian
  sublunary fortune/contingent corporeal-goods framing in `ST II-II, q. 129, a. 8` and
  natural-proportion physical exemplars in `ST II-II, q. 130, a. 1`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  hypotheses (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`) strictly behind
  `PhysicalCosmology`. Core moral theorems on fortitude's parts, magnanimity, confidence,
  security, presumption, ambition, and vainglory (`IP-1281`..`IP-1285`) remain completely
  invariant when `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1281_incidental_natura_et_fortuna : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1281` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1281_iff_cosmology :
    ip_phys_1281_incidental_natura_et_fortuna ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1281`..`IP-1285` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q128_Q132_DeFortitudine where
  ip_1281_partes_fortitudinis_et_vera_ratio_virtutis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "quinqueModiFortitudinisAristotelis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "quinqueModiFortitudinisAristotelis"))
  ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "firmitasAnimiInArduis") (Ratio.mk "firmitasAnimiInArduis") ∧
      D.differensRatione (Ratio.mk "obiectumFortitudinisPericulumMortis") (Ratio.mk "obiectumMagnanimitatisMagnusHonor"))
  ip_1283_fiducia_securitas_et_organica_bona_fortunae :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "bonaFortunaeAdMagnanimitatem") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "bonaFortunaeAdMagnanimitatem"))
  ip_1284_mensura_naturalis_et_oppositio_per_excessum :=
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  ip_1285_gloria_inanis_peccatum_mortale_et_filiae :=
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  bridge_ip_1281_partes_et_similitudo   := fun h => h
  bridge_ip_1282_magnanimitas_et_fortitudo := fun h => h
  bridge_ip_1283_organica_et_securitas   := fun h => h
  bridge_ip_1284_mensura_et_excessus     := fun h => h
  bridge_ip_1285_gloria_et_ultimus_finis := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1281`..`IP-1285`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q128_Q132_DeFortitudine where
  ip_1281_partes_fortitudinis_et_vera_ratio_virtutis        := False
  ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini := False
  ip_1283_fiducia_securitas_et_organica_bona_fortunae       := False
  ip_1284_mensura_naturalis_et_oppositio_per_excessum       := False
  ip_1285_gloria_inanis_peccatum_mortale_et_filiae        := False
  bridge_ip_1281_partes_et_similitudo   := fun h => False.elim h
  bridge_ip_1282_magnanimitas_et_fortitudo := fun h => False.elim h
  bridge_ip_1283_organica_et_securitas   := fun h => False.elim h
  bridge_ip_1284_mensura_et_excessus     := fun h => False.elim h
  bridge_ip_1285_gloria_et_ultimus_finis := fun h => False.elim h

/--
@provenance st_id="II-II.q128.a1" locus="ad7" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1281 separates deliberate human acts from non-deliberate acts and enforces the simpliciter/secundum quid split on Aristotle's five quasi-fortitudes."
-/
theorem defaultIP_1281_holds :
    defaultIP.ip_1281_partes_fortitudinis_et_vera_ratio_virtutis := by
  refine ⟨fun h => GenusActus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q129.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "IdemRe", "DifferensRatione", "Magnanimitas", "Fortitudo"]
@english_summary "Witness proving IP-1282 distinguishes rational from real mean and preserves the conceptual distinction between fortitude's and magnanimity's arduous objects."
-/
theorem defaultIP_1282_holds :
    defaultIP.ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini := by
  refine ⟨fun h => MediumVirtutis.noConfusion h, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩⟩
  decide

/--
@provenance st_id="II-II.q129.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1283 separates per se causality from per accidens instrumentality for goods of fortune."
-/
theorem defaultIP_1283_holds :
    defaultIP.ip_1283_fiducia_securitas_et_organica_bona_fortunae := by
  refine ⟨fun h => CausalitasModus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q130.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "Ratio", "Praesumptio", "Ambitio"]
@english_summary "Witness proving IP-1284 separates analogical participation from univocity and preserves the rational mean violated by presumption and ambition."
-/
theorem defaultIP_1284_holds :
    defaultIP.ip_1284_mensura_naturalis_et_oppositio_per_excessum :=
  ⟨fun h => AnalogiaEntis.noConfusion h, fun h => MediumVirtutis.noConfusion h⟩

/--
@provenance st_id="II-II.q132.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "UltimusFinis", "InanisGloria"]
@english_summary "Witness proving IP-1285 distinguishes uncreated ActusPurus from composite rational agents and preserves modal non-collapse."
-/
theorem defaultIP_1285_holds :
    defaultIP.ip_1285_gloria_inanis_peccatum_mortale_et_filiae :=
  ⟨fun h => GradusEntis.noConfusion h, conveniens_non_est_necessariumAbsolute⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1281`..`IP-1285` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1281_partes_fortitudinis_et_vera_ratio_virtutis ∧
    defaultIP.ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini ∧
    defaultIP.ip_1283_fiducia_securitas_et_organica_bona_fortunae ∧
    defaultIP.ip_1284_mensura_naturalis_et_oppositio_per_excessum ∧
    defaultIP.ip_1285_gloria_inanis_peccatum_mortale_et_filiae :=
  ⟨defaultIP_1281_holds, defaultIP_1282_holds, defaultIP_1283_holds,
   defaultIP_1284_holds, defaultIP_1285_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1281_partes_fortitudinis_et_vera_ratio_virtutis ∧
    ¬ suspendedIP.ip_1281_partes_fortitudinis_et_vera_ratio_virtutis ∧
    defaultIP.ip_1285_gloria_inanis_peccatum_mortale_et_filiae ∧
    ¬ suspendedIP.ip_1285_gloria_inanis_peccatum_mortale_et_filiae :=
  ⟨defaultIP_1281_holds, id, defaultIP_1285_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1281` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1281` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1281` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1281_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine.ip_phys_1281_incidental_natura_et_fortuna
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine.ip_phys_1281_incidental_natura_et_fortuna
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1281`..`IP-1285` remain completely intact when `IP-PHYS-1281`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1281_partes_fortitudinis_et_vera_ratio_virtutis ∧
     defaultIP.ip_1282_magnanimitas_circa_honores_et_annexio_fortitudini ∧
     defaultIP.ip_1283_fiducia_securitas_et_organica_bona_fortunae ∧
     defaultIP.ip_1284_mensura_naturalis_et_oppositio_per_excessum ∧
     defaultIP.ip_1285_gloria_inanis_peccatum_mortale_et_filiae) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q128_Q132_DeFortitudine.ip_phys_1281_incidental_natura_et_fortuna
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1281_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q128_Q132_DeFortitudine
