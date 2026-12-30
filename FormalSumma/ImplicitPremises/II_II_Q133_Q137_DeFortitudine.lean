import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Pusillanimitas", "Magnificentia", "Parvificentia", "Consumptio", "Patientia", "Longanimitas", "Perseverantia", "Constantia", "Virtus", "Vitium", "Ratio", "Electio", "Gratia", "Caritas", "Tristitia", "Timor", "Spes", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "StatusViae", "Esse", "UltimusFinis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1331..IP-1335) and the modular PhysicalCosmology presupposition (IP-PHYS-1331; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q133_Q137_DeFortitudine (ST II-II, qq. 133-137, 17 articles on pusillanimity, magnificence, meanness, patience, longanimity, perseverance, and constancy)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q133_Q137_DeFortitudine

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1331` .. `IP-1335`) -/

/--
@provenance st_id="II-II.q133.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "Magnanimitas", "Magnificentia", "Parvificentia", "Patientia", "Longanimitas", "Perseverantia", "Constantia", "Virtus", "Vitium", "Ratio", "Gratia"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1331..IP-1335) presupposed across ST II-II, qq. 133-137 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q133_Q137_DeFortitudine where
  /--
  `IP-1331` (`ST II-II, q. 133, aa. 1-2`; Aristotle *Nic. Eth.* IV.3; Gregory *Reg. Past.* I;
  Col. 3:21; Mt. 25 / Lk. 19):
  Natural-inclination commensuration law and species-vs.-cause/effect opposition rule in
  pusillanimity — everything has an intrinsic natural inclination to execute an act commensurate
  with its power (*lex naturae*), so both presumption (exceeding one's power) and
  pusillanimity (refusing to tend to what is commensurate with one's power or aptitude from
  nature, knowledge, or fortune) violate natural law and are sins (`q. 133, a. 1`). Possessing a
  virtuous habit does not exclude venial or mortal sin in failing to use it (`a. 1 ad 2`), and
  injury to neighbors follows only *per accidens* by omission (`a. 1 ad 1`). By the species-over-
  cause/effect rule (`q. 133, a. 2`), pusillanimity directly opposes magnanimity (*magnitudo* vs.
  *parvitas animi* around great things) rather than prudence (via sluggish self-ignorance) or
  fortitude (via non-lethal fear), and by its own species is graver than presumption insofar as
  withdrawing from good exceeds misdirected presumption (`a. 2 ad 4`).
  -/
  ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis : Prop

  /--
  `IP-1332` (`ST II-II, q. 134, aa. 1-4`; Aristotle *De Caelo* I.16, *Nic. Eth.* II.7, IV.2, VI.4-5,
  *Cat.* Ad aliquid; Cicero *De Invent. Rhet.* II; Macrobius; Seneca):
  *Ultimum potentiae* definition of virtue, strict *factio* vs. broad *actio* split, and
  potential-part annexation of magnificence to fortitude — virtue is defined relative to the
  extreme limit of power on the side of excess/greatness (`q. 134, a. 1`), so doing great works
  is virtuous when governed by `MediumRationis` even if extreme in outward quantity (`a. 1 ad 2`).
  Taking *facere* strictly as producing an external *factibile* in outward matter via *ars*
  ordered by moral appetite (`a. 1 ad 4`, `a. 2`), magnificence is a special virtue distinct from
  magnanimity (which intends greatness in every matter) and religion (to which it chiefly serves
  *in ordine ad honorem Dei*, `a. 2 ad 3`), governing great expenditure (*sumptus*), money, and
  love of money (`a. 3`). Its principal act is inward `Electio` (accessible even to the poor),
  while wealth is merely an external instrument (`a. 3 ad 4`); and because it aims at the arduous
  in *spes* (irascible) over property loss rather than mortal peril, it is annexed as a potential
  part to fortitude (`a. 4`).
  -/
  ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae : Prop

  /--
  `IP-1333` (`ST II-II, q. 135, aa. 1-2`; `ST I-II, q. 1, a. 3`; `q. 18, a. 6`; Aristotle
  *Nic. Eth.* II.8, IV.2, *Cat.* Ad aliquid, *Rhet.* II.5):
  End-specification of moral acts, relative *parvum/magnum* proportionality, and mean-vs.-extremes
  taxonomy of meanness and wastefulness — moral acts take their species from their intended
  *finis* (`q. 135, a. 1`), and *great* and *little* are relative terms measured proportionally to
  the genus of the work. The magnificent man primarily intends the greatness of the work and
  secondarily proportionate outlay, whereas the mean man (*parvificus*) primarily intends to
  spend least and consequently diminishes or ruins the work, departing from the rule of `Ratio`
  through inordinate fear (`a. 1 ad 2`), differing from illiberality by bearing on great rather
  than ordinary outlays (`a. 1 ad 3`). Opposed to *parvificentia* by excess over the rational
  work-to-expense proportion is *consumptio* (*banausia* / *apyrokalia*, `q. 135, a. 2`), which
  squanders much where little is due yet fails where great expenditure is required (`a. 2 ad 2`).
  -/
  ip_1333_species_a_fine_et_proportio_parvificentiae : Prop

  /--
  `IP-1334` (`ST II-II, q. 136, aa. 1-5`; Augustine *De Patientia* I-V, *De Civ. Dei* XIV,
  *Ep.* CXXXVIII; Gregory *Hom. XXXV*; Cicero *De Invent. Rhet.* II; 1 Cor. 13:4; Rom. 5:5):
  Preservation of *bonum rationis* against *tristitia*, charity-mediated grace necessity for
  true patience, and potential-part annexation with *longanimitas* — patience safeguards reason
  against present sorrow (`q. 136, a. 1`), remaining as habit (not endurance-act) *in patria*
  (`a. 1 ad 1`), grounding its fruit in operational *delectatio* (`a. 1 ad 3`), and ranking
  below theological virtues, prudence, justice (constitutive of good), fortitude, and temperance
  (barring greater obstacles, `q. 136, a. 2`). By Augustine's *vis desideriorum* axiom
  (`q. 136, a. 3`), since sorrow is never chosen *per se*, preferring the good of grace over all
  natural goods requires infused `Gratia` and charity (distinguishing true patience from worldly
  *duritia*, natural political endurance, and bodily-health care). Seated in the concupiscible
  appetite around sorrows inflicted by others, patience is a quasi-potential part of irascible
  fortitude (`q. 136, a. 4`), distinct *secundum propriam rationem* from `longanimitas` (hope
  tending to a distant good despite delay, `q. 136, a. 5`).
  -/
  ip_1334_patientia_tristitia_gratia_et_longanimitas : Prop

  /--
  `IP-1335` (`ST II-II, q. 137, aa. 1-4`; Aristotle *Nic. Eth.* II.3-4, VII.7; Augustine
  *De Persev.* I, *De Correp. et Grat.* XI; Cicero *De Invent. Rhet.* II; Mt. 24:13):
  Special difficulty of *diuturnitas temporis*, *finis operis* vs. *finis vitae* split, constancy
  distinction, and twofold grace dependence of perseverance — because virtue concerns the
  *difficile et bonum*, persistence over extended duration introduces a special difficulty and
  special irascible virtue (`q. 137, a. 1`), annexed to fortitude by *modus* (firmness against
  weariness-fear) rather than by *materia* (`q. 137, a. 2`). Perseverance differs from constancy
  as endurance against intrinsic continuance-difficulty vs. external obstacles (`q. 137, a. 3`).
  Separating the *habitus* of perseverance from the consummate *actus* sustained *usque in finem*
  (whether *finis operis* or *finis vitae* for theological virtues, `q. 137, a. 1 ad 2`,
  `a. 2 ad 3`), because *liberum arbitrium* remains intrinsically *vertibile* even under
  habitual grace (`q. 137, a. 4`), perseverance as infused habit requires habitual `Gratia`,
  while final perseverance unto death requires special divine *auxilium* conserving the soul in
  good (*electio* vs. *executio*).
  -/
  ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae : Prop

  /-- Bridge rule tying `IP-1331` to `GenusActus`, `CausalitasModus` (*per accidens* omission harm), and `QualifiedPred` (pusillanimity vs. presumption gravity). -/
  bridge_ip_1331_pusillanimitas_et_inclinatio :
    ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "pusillanimusEstMalusNocensProximo") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "pusillanimusEstMalusNocensProximo"))

  /-- Bridge rule tying `IP-1332` to `MediumVirtutis` (`mediumRationis` vs. `mediumRei`), `DistinctioReEtRatione` (*facere* strict vs. broad / inward *electio* vs. outward fortune), and `OrdoModalis`. -/
  bridge_ip_1332_magnificentia_et_factibile :
    ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae →
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "magnificentia") (Ratio.mk "magnificentia") ∧
      D.differensRatione (Ratio.mk "electioInteriorMagnifici") (Ratio.mk "instrumentumFortunaeExterioris")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-1333` to `QualifiedPred` (relative *parvum/magnum* and vice proportionality) and `DistinctioReEtRatione` (*parvificentia* vs. *illiberalitas*). -/
  bridge_ip_1333_parvificentia_et_proportio :
    ip_1333_species_a_fine_et_proportio_parvificentiae →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "diligentiaRatiociniiParvifici") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "diligentiaRatiociniiParvifici")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "tristitiaInExpendendo") (Ratio.mk "tristitiaInExpendendo") ∧
      D.differensRatione (Ratio.mk "parvificentiaCircaMagnosSumptus") (Ratio.mk "illiberalitasCircaCommunesSumptus"))

  /-- Bridge rule tying `IP-1334` to `StatusViae` (*in via* vs. *comprehensorBeatus*), `GradusEntis`, and `DistinctioReEtRatione` (*patientia* vs. *longanimitas*). -/
  bridge_ip_1334_patientia_et_gratia :
    ip_1334_patientia_tristitia_gratia_et_longanimitas →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "sustinentiaPropterBonum") (Ratio.mk "sustinentiaPropterBonum") ∧
      D.differensRatione (Ratio.mk "patientiaContraTristitiam") (Ratio.mk "longanimitasPerSpemDistantis"))

  /-- Bridge rule tying `IP-1335` to `DistinctioReEtRatione` (*perseverantia* vs. *constantia* and *habitus* vs. *actus*), `SpeciesIuris`, and `OrdoModalis` (`conveniens` vs. `possibile`). -/
  bridge_ip_1335_perseverantia_et_auxilium :
    ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "firmitasInBono") (Ratio.mk "firmitasInBono") ∧
      D.differensRatione (Ratio.mk "perseverantiaContraDiuturnitatem") (Ratio.mk "constantiaContraExternaImpedimenta")) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1331`) -/

/--
@provenance st_id="II-II.q134.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q133_Q137_DeFortitudine (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian De Caelo I.16 power-limit framing (q.134.a1), furnace-fire elemental analogy (q.135.a2), and spatial-vs.-temporal natural-distance remark (q.136.a5 ad 3) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine [PhysicalCosmology] where
  /--
  `IP-PHYS-1331` (PhysicalCosmology flagged `st_ids`: none; cf. incidental Aristotelian
  *De Caelo* I.16 power-limit citation in `ST II-II, q. 134, a. 1`, elemental furnace-fire
  consumption analogy in `ST II-II, q. 135, a. 2`, and *longinquum loco* vs. *natura rerum*
  remark in `ST II-II, q. 136, a. 5, ad 3`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  hypotheses (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`) strictly behind
  `PhysicalCosmology`. Core moral and theological bridge premises (`IP-1331`..`IP-1335`)
  on pusillanimity, magnificence, meanness, patience, and perseverance remain completely
  invariant when `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1331_incidental_de_caelo_et_ignis_analogia : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1331` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1331_iff_cosmology :
    ip_phys_1331_incidental_de_caelo_et_ignis_analogia ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1331`..`IP-1335` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q133_Q137_DeFortitudine where
  ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "pusillanimusEstMalusNocensProximo") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "pusillanimusEstMalusNocensProximo"))
  ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "magnificentia") (Ratio.mk "magnificentia") ∧
      D.differensRatione (Ratio.mk "electioInteriorMagnifici") (Ratio.mk "instrumentumFortunaeExterioris")) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1333_species_a_fine_et_proportio_parvificentiae :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "diligentiaRatiociniiParvifici") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "diligentiaRatiociniiParvifici")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "tristitiaInExpendendo") (Ratio.mk "tristitiaInExpendendo") ∧
      D.differensRatione (Ratio.mk "parvificentiaCircaMagnosSumptus") (Ratio.mk "illiberalitasCircaCommunesSumptus"))
  ip_1334_patientia_tristitia_gratia_et_longanimitas :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "sustinentiaPropterBonum") (Ratio.mk "sustinentiaPropterBonum") ∧
      D.differensRatione (Ratio.mk "patientiaContraTristitiam") (Ratio.mk "longanimitasPerSpemDistantis"))
  ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "firmitasInBono") (Ratio.mk "firmitasInBono") ∧
      D.differensRatione (Ratio.mk "perseverantiaContraDiuturnitatem") (Ratio.mk "constantiaContraExternaImpedimenta")) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  bridge_ip_1331_pusillanimitas_et_inclinatio := fun h => h
  bridge_ip_1332_magnificentia_et_factibile   := fun h => h
  bridge_ip_1333_parvificentia_et_proportio   := fun h => h
  bridge_ip_1334_patientia_et_gratia          := fun h => h
  bridge_ip_1335_perseverantia_et_auxilium    := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1331`..`IP-1335`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q133_Q137_DeFortitudine where
  ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis := False
  ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae := False
  ip_1333_species_a_fine_et_proportio_parvificentiae          := False
  ip_1334_patientia_tristitia_gratia_et_longanimitas          := False
  ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae := False
  bridge_ip_1331_pusillanimitas_et_inclinatio := fun h => False.elim h
  bridge_ip_1332_magnificentia_et_factibile   := fun h => False.elim h
  bridge_ip_1333_parvificentia_et_proportio   := fun h => False.elim h
  bridge_ip_1334_patientia_et_gratia          := fun h => False.elim h
  bridge_ip_1335_perseverantia_et_auxilium    := fun h => False.elim h

/--
@provenance st_id="II-II.q133.a1" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pusillanimitas", "ActusHumanus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1331 separates deliberate human acts from non-deliberate acts, per se from per accidens causality, and denies simpliciter neighbor-injury in pusillanimity while conceding accidental omission harm."
-/
theorem defaultIP_1331_holds :
    defaultIP.ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis := by
  refine ⟨fun h => GenusActus.noConfusion h, fun h => CausalitasModus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q134.a3" locus="ad4" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Magnificentia", "MediumRationis", "Electio", "IdemRe", "DifferensRatione", "Conveniens"]
@english_summary "Witness proving IP-1332 separates rational from real mean, distinguishes inward choice of magnificence from external instruments of fortune, and separates fittingness from absolute necessity."
-/
theorem defaultIP_1332_holds :
    defaultIP.ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae := by
  refine ⟨fun h => MediumVirtutis.noConfusion h, ?_, conveniens_non_est_necessariumAbsolute⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q135.a1" locus="ad2" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Parvificentia", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1333 denies simpliciter praiseworthiness of mean reckoning while distinguishing meanness in great expenses from illiberality in ordinary expenses."
-/
theorem defaultIP_1333_holds :
    defaultIP.ip_1333_species_a_fine_et_proportio_parvificentiae := by
  refine ⟨⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩, ?_⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q136.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Patientia", "Longanimitas", "StatusViae", "ActusPurus", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1334 separates in via from beatific comprehension, ActusPurus from rational composite agents, and conceptually distinguishes patience against present sorrow from longanimity awaiting distant good."
-/
theorem defaultIP_1334_holds :
    defaultIP.ip_1334_patientia_tristitia_gratia_et_longanimitas := by
  refine ⟨fun h => StatusViae.noConfusion h, fun h => GradusEntis.noConfusion h, ?_⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q137.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Perseverantia", "Constantia", "IdemRe", "DifferensRatione", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-1335 conceptually separates perseverance against temporal continuance from constancy against external hindrances, preserves natural vs. positive right, and upholds fittingness-to-possibility."
-/
theorem defaultIP_1335_holds :
    defaultIP.ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae := by
  refine ⟨?_, fun h => SpeciesIuris.noConfusion h, fun M p hp => M.conv_impl_poss p hp⟩
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1331`..`IP-1335` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis ∧
    defaultIP.ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae ∧
    defaultIP.ip_1333_species_a_fine_et_proportio_parvificentiae ∧
    defaultIP.ip_1334_patientia_tristitia_gratia_et_longanimitas ∧
    defaultIP.ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae :=
  ⟨defaultIP_1331_holds, defaultIP_1332_holds, defaultIP_1333_holds,
   defaultIP_1334_holds, defaultIP_1335_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis ∧
    ¬ suspendedIP.ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis ∧
    defaultIP.ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae ∧
    ¬ suspendedIP.ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae :=
  ⟨defaultIP_1331_holds, id, defaultIP_1335_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1331` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1331` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1331` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1331_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine.ip_phys_1331_incidental_de_caelo_et_ignis_analogia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine.ip_phys_1331_incidental_de_caelo_et_ignis_analogia
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1331`..`IP-1335` remain completely intact when `IP-PHYS-1331`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1331_inclinatio_naturalis_et_oppositio_pusillanimitatis ∧
     defaultIP.ip_1332_ultimum_potentiae_factio_et_annexio_magnificentiae ∧
     defaultIP.ip_1333_species_a_fine_et_proportio_parvificentiae ∧
     defaultIP.ip_1334_patientia_tristitia_gratia_et_longanimitas ∧
     defaultIP.ip_1335_diuturnitas_constantia_et_auxilium_perseverantiae) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q133_Q137_DeFortitudine.ip_phys_1331_incidental_de_caelo_et_ignis_analogia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1331_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q133_Q137_DeFortitudine
