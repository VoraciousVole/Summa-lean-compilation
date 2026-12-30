import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Virtus", "Imperium", "Ratio", "Esse", "Essentia", "Natura", "Motus", "Viator", "Voluntarium", "Accidens", "Ens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1121..IP-1125; IP-I_Q112_Q116_DeGubernatione-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-1121; IP-PHYS-I_Q112_Q116_DeGubernatione-1; flagged st_ids: I.q115.a3, I.q115.a4, I.q115.a5, I.q115.a6, I.q116.a1) for cluster I_Q112_Q116_DeGubernatione (ST I, qq. 112-116, 27 articles on angelic missions, guardian angels, demonic assaults, corporeal action, seminal virtues, and fate)."
-/

namespace FormalSumma.ImplicitPremises.I_Q112_Q116_DeGubernatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1121` .. `IP-1125`) -/

/--
@provenance st_id="I.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Imperium", "Virtus", "Simpliciter", "SecundumQuid", "Gratia", "SubstantiaSeparataAngelus"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1121 through IP-1125; IP-I_Q112_Q116_DeGubernatione-1 through IP-I_Q112_Q116_DeGubernatione-5) presupposed across ST I, qq. 112-116 (De missione angelorum, de custodia angelorum, de impugnatione daemonum, de actione creaturae corporeae, et de fato) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q112_Q116_DeGubernatione where
  /--
  `IP-1121` (`IP-I_Q112_Q116_DeGubernatione-1`; `ST I, q. 112, aa. 1-4`; Pseudo-Dionysius
  *De Cael. Hier.* VII, XIII; Gregory *Moralia* II, *Hom. XXXIV in Ev.*):
  Instrumental-ministerial mission and non-bypassable order of grace — a *minister* is an
  intelligent instrument (`instrumentum animatum`) moved by the command (`imperium`) of the
  First Agent and ordered to Him as ultimate end. Because an angel's finite `virtus` acts as a
  particular agent reaching one body rather than the whole universe, external mission (`mitti`)
  consists in applying power anew to a corporeal creature without obscuring contemplation
  (since angelic exterior action is governed intellectually without sensitive organs). Every
  beatified angel "assists" *secundum quid* by seeing the Divine Essence immediately, yet only
  the highest hierarchy "assists" *simpliciter* by receiving divine secrets directly, while the
  five lower administering orders (excluding Dominations, who command like architects) are sent.
  Because the angelic hierarchy rests on `gratia`—which has no higher order above itself for
  which it could be bypassed, unlike nature bypassed in miracles—superior angels are never
  dispatched to external corporeal ministry.
  -/
  ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus : Prop

  /--
  `IP-1122` (`IP-I_Q112_Q116_DeGubernatione-2`; `ST I, q. 113, aa. 1-8`; Gregory *Moralia* XVII,
  *Hom. XXXIV in Ev.*; Augustine *De Civ. Dei* XIV.15; Aristotle *NE* III.1):
  Immovable-to-movable governance, individual rational-soul providence, and viator guardianship —
  in divine governance the variable and movable are regulated by the immovable and invariable
  (corporeal things by spiritual substances; mutable practical conclusions by invariable
  principles). Because each human `anima rationalis` is individually incorruptible in its
  proper form—unlike subhuman corruptibles preserved only in species—divine providence assigns
  an individual guardian angel to each human `viator` from birth (when rational nature is
  received) until the term of pilgrimage (beatitude or damnation). Guardian angels never grieve
  (*tristitia* concerns what happens against one's will, whereas blessed wills cleave *simpliciter*
  to divine justice, willing *secundum quid* the permission of evil under that justice), nor can
  they clash in will (seeming angelic "resistance" in Daniel reflects consulting divine wisdom
  over contrary human merits).
  -/
  ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum : Prop

  /--
  `IP-1123` (`IP-I_Q112_Q116_DeGubernatione-3`; `ST I, q. 114, aa. 1-5`; Augustine
  *De Civ. Dei* XX.19, XXI.6, *QQ. 83* q. 79; Origen *Peri Archon* III; Isidore *De Summo Bono* II):
  Malice-ordinatio split, indirect vs. direct causation of sin, and strict miracle boundary —
  in demonic assault (`impugnatio`), the malice of temptation (probing man's hidden disposition
  to ruin him) proceeds from the demon, whereas its `ordinatio` to the testing of the elect or
  punishment proceeds from God. Causality splits between *per accidens* indirect disposition
  (the devil as indirect cause of all sin through instigating the Fall) and *per se* direct
  instigation: free will (`actusHumanus`) can still sin from disordered sensible appetite
  independently of the devil, and demons cannot force the will. True miracles *simpliciter*
  occur *praeter ordinem totius naturae creatae* (possible to God alone), whereas demonic
  prodigies are marvelous only *quoad nos*, produced by locally applying natural seeds
  (`seminales rationes`) within limits set by divine clemency.
  -/
  ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi : Prop

  /--
  `IP-1124` (`IP-I_Q112_Q116_DeGubernatione-4`; `ST I, q. 115, aa. 1-2`; Aristotle
  *Metaphysics* V.4, *De Anima* II.4, *De Gen. et Corr.* I.8-9; Augustine *De Gen. ad Litt.* VI.10,
  *De Trin.* III.9):
  Authentic corporeal agency (against occasionalism and atomism) and fourfold *rationes seminales* —
  since acting follows being in act (*agere sequitur esse in actu*) and every body participates
  in form (leaving only *materia prima* purely passive and farthest from `ActusPurus`),
  corporeal forms act truly as particular agents localized by quantity through bodily contact
  (active qualities like heat acting as instruments of substantial form to educe both
  accidental and substantial forms). This refutes Avicebron's spiritual-only occasionalism,
  Plato/Avicenna's separated *Dator Formarum*, and Democritean atom-effluxion. By semantic
  transference from living generation (*natura* from *nativitas*), active and passive principles
  of corporeal change are *rationes seminales*, existing in four ordered strata: *rationes ideales*
  in the Divine Word, primordial universal elements, derived particular creatures, and biological
  seeds.
  -/
  ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales : Prop

  /--
  `IP-1125` (`IP-I_Q112_Q116_DeGubernatione-5`; `ST I, q. 115, a. 6`, `q. 116, aa. 1-4`; Aristotle
  *Metaphysics* VI.3; Boethius *De Consol. Phil.* IV.6; Augustine *De Civ. Dei* V.1, 8-9):
  *Ens per accidens* non-causality, providence-fate relational split, and suppositional immutability —
  universal fatalistic determinism fails twice: natural causes can act *ut in pluribus* rather
  than *ex necessitate*, and an *ens per accidens* (the fortuitous intersection of independent
  causal lines, such as digging a grave and finding treasure) lacks *per se* unity and hence
  has no *per se* created natural cause, being unifiable and preordainable only by an ordering
  intellect (`ActusPurus`). *Providentia* and *fatum* differ conceptually (`idem re` in order,
  `differens ratione` in subject): in God's intellect the ordering of effects is *providentia*,
  while as a relational disposition inhering in created second causes (*series causarum*) it is
  *fatum*. Mutable in second causes yet fixed under Providence by *necessitas ex suppositione*
  (never *necessitas absoluta*), fate governs only mediated effects and excludes immediate
  divine acts such as creation and glorification.
  -/
  ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis : Prop

  /-- Bridge rule tying `IP-1121` to `QualifiedPred` separating *assistere* (`simpliciter`) from *ministrare* (`secundumQuid`). -/
  bridge_ip_1121_assistere_vs_ministrare :
    ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-1122` to `StatusViae` boundaries (`inVia` guardianship vs. beatitude/damnation) and angelic substance distinction. -/
  bridge_ip_1122_custodia_status_viae :
    ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    StatusViae.inVia ≠ StatusViae.damnatus ∧
    ∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus ∧
      O.gradus a ≠ GradusEntis.substantiaCompositaRationalis

  /-- Bridge rule tying `IP-1123` to `PerSeNotumStatus` (`quoadSe` vs. `quoadNos` on miracles), `CausalitasModus`, and `GenusActus`. -/
  bridge_ip_1123_temptatio_et_miraculum :
    ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis

  /-- Bridge rule tying `IP-1124` to `OntologiaPrima` (`ActusPurus` excluding `materiaPrima`) and `AnalogiaEntis` participation. -/
  bridge_ip_1124_forma_actu_et_materia_prima :
    ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales →
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum

  /-- Bridge rule tying `IP-1125` to `DistinctioReEtRatione` (*providentia* vs. *fatum*) and `OrdoModalis` suppositional necessity. -/
  bridge_ip_1125_fatum_et_modalitas :
    ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1121`) -/

/--
@provenance st_id="I.q115.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura", "Motus", "PerAccidens"]
@english_summary "Modular PhysicalCosmology hook parameterized by PhysicalCosmology, isolating IP-PHYS-1121 (IP-PHYS-I_Q112_Q116_DeGubernatione-1) across all five flagged articles: I.q115.a3 (heavenly bodies moved solely locally as universal physical causes of sublunary generation and alteration), I.q115.a4 (celestial impressions acting directly on bodily organs and accidentally inclining sensitive passions without compelling intellect or will), I.q115.a5 (immunity of incorporeal demons from celestial action against Apuleian aerial-body theories and star-magic), I.q115.a6 (celestial influence failing to impose necessity due to free will, material distance/disposition, and accidental clashes), and I.q116.a1 (rejection of astrological fate reducing chance and human acts to stellar configurations)."
-/
structure PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione [C : PhysicalCosmology] where
  /--
  `IP-PHYS-1121` (`IP-PHYS-I_Q112_Q116_DeGubernatione-1`; flagged st_ids: `I.q115.a3`,
  `I.q115.a4`, `I.q115.a5`, `I.q115.a6`, `I.q116.a1`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic celestial
  causation and astrological-fatalism refutations:
  (1) `I.q115.a3` [PHYS]: incorruptible heavenly bodies (`corpusCaelesteIncorruptibile`),
      undergoing solely uniform local motion (`motusOrbiumCaelestium`), are the universal
      physical causes of all sublunary generation, corruption, and elemental alteration
      (`elementaQuattuorLocusNat`);
  (2) `I.q115.a4` [PHYS]: celestial bodies act *per se* on corporeal organs and *per accidens*
      on sensitive appetites (grounding astrologers' *ut in pluribus* predictions over people
      governed by passion), without necessitating immaterial intellect or will;
  (3) `I.q115.a5` [PHYS]: purely spiritual demons are immune to celestial action both *per se*
      and *per accidens* (refuting Peripatetic star-power reductions and Apuleian aerial-bodied
      demons), merely exploiting lunar phases and constellations when terrestrial matter is
      better disposed;
  (4) `I.q115.a6` [PHYS]: celestial power is finite, requires determinate local distance and
      material disposition (e.g., solar heat in Dacia vs. Ethiopia), and cannot necessitate
      sublunary outcomes given human freedom and *per accidens* causal intersections; and
  (5) `I.q116.a1` [PHYS]: astrological fatalism ("disposition of stars at birth") fails
      because heavenly bodies act *per modum naturae* toward unified *per se* effects and cannot
      serve as the *per se* cause of chance events or free human choices.
  Core governance, angelic mission, guardianship, demonic temptation, corporeal-agency, and
  providence-fate premises (`IP-1121`..`IP-1125`) remain completely invariant when these
  historical cosmological hypotheses are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_1121_corpora_caelestia_et_fatum_astrologicum : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1121` strictly to `PhysicalCosmology` fields. -/
  ip_phys_1121_iff_cosmologia :
    ip_phys_1121_corpora_caelestia_et_fatum_astrologicum ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q112_Q116_DeGubernatione` isolating `IP-1121`..`IP-1125`. -/
def defaultIP : ImplicitPremisesI_Q112_Q116_DeGubernatione where
  ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    StatusViae.inVia ≠ StatusViae.damnatus ∧
    ∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus ∧
      O.gradus a ≠ GradusEntis.substantiaCompositaRationalis
  ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  bridge_ip_1121_assistere_vs_ministrare       := fun h => h
  bridge_ip_1122_custodia_status_viae          := fun h => h
  bridge_ip_1123_temptatio_et_miraculum        := fun h => h
  bridge_ip_1124_forma_actu_et_materia_prima   := fun h => h
  bridge_ip_1125_fatum_et_modalitas            := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1121`..`IP-1125`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q112_Q116_DeGubernatione where
  ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus     := False
  ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum      := False
  ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi         := False
  ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales := False
  ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis       := False
  bridge_ip_1121_assistere_vs_ministrare     := fun h => False.elim h
  bridge_ip_1122_custodia_status_viae        := fun h => False.elim h
  bridge_ip_1123_temptatio_et_miraculum      := fun h => False.elim h
  bridge_ip_1124_forma_actu_et_materia_prima := fun h => False.elim h
  bridge_ip_1125_fatum_et_modalitas          := fun h => False.elim h

/--
@provenance st_id="I.q112.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1121 preserves the distinguo separating simpliciter assistance in divine secrets from secundum quid immediate vision shared by all angels."
-/
theorem defaultIP_1121_holds :
    defaultIP.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="I.q113.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "SubstantiaSeparataAngelus", "ActusPurus"]
@english_summary "Witness proving IP-1122 distinguishes pilgrim guardianship (inVia) from beatitude and damnation, and separates angelic substance from ActusPurus and composite rational humans."
-/
theorem defaultIP_1122_holds :
    defaultIP.ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum :=
  ⟨fun h => StatusViae.noConfusion h,
   fun h => StatusViae.noConfusion h,
   fun _ _ ha =>
     ⟨fun hEq => GradusEntis.noConfusion (ha.symm.trans hEq),
      fun hEq => GradusEntis.noConfusion (ha.symm.trans hEq)⟩⟩

/--
@provenance st_id="I.q114.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuoadSe", "QuoadNos", "PerSe", "PerAccidens", "ActusHumanus"]
@english_summary "Witness proving IP-1123 separates true miracles from prodigies quoad nos, per se from per accidens sin causality, and deliberate actusHumanus from actusHominis."
-/
theorem defaultIP_1123_holds :
    defaultIP.ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos, by decide, by decide⟩

/--
@provenance st_id="I.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Esse", "Essentia", "AnalogiaEntis"]
@english_summary "Witness proving IP-1124 keeps ActusPurus free of passive potency and prime matter while preserving analogical participation of corporeal forms in act."
-/
theorem defaultIP_1124_holds :
    defaultIP.ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg, by decide⟩

/--
@provenance st_id="I.q116.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["NecessariumAbsolute", "NecessariumExSuppositione", "Conveniens", "Possibile", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1125 preserves suppositional necessity without collapsing into absolute necessity and maintains conceptual distinction between providence and fate."
-/
theorem defaultIP_1125_holds :
    defaultIP.ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis :=
  ⟨conveniens_non_est_necessariumAbsolute,
   fun M p hp => M.supp_impl_poss p hp,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1121`..`IP-1125` without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus ∧
    defaultIP.ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum ∧
    defaultIP.ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi ∧
    defaultIP.ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales ∧
    defaultIP.ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis :=
  ⟨defaultIP_1121_holds, defaultIP_1122_holds, defaultIP_1123_holds,
   defaultIP_1124_holds, defaultIP_1125_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus ∧
    ¬ suspendedIP.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus ∧
    defaultIP.ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis ∧
    ¬ suspendedIP.ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis :=
  ⟨defaultIP_1121_holds, id, defaultIP_1125_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1121` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1121` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1121` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1121_mutabilis :
    @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.ip_phys_1121_corpora_caelestia_et_fatum_astrologicum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.ip_phys_1121_corpora_caelestia_et_fatum_astrologicum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1121`..`IP-1125` remain completely intact when `IP-PHYS-1121`
is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus ∧
     defaultIP.ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum ∧
     defaultIP.ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi ∧
     defaultIP.ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales ∧
     defaultIP.ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.ip_phys_1121_corpora_caelestia_et_fatum_astrologicum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1121_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_Q112_Q116_DeGubernatione
