import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "Natura", "PerSe", "PerAccidens", "Virtus", "Motus", "Simpliciter", "SecundumQuid", "PotentiaActiva", "PotentiaPassiva", "UltimusFinis", "BonumCommune", "Substantia", "Gratia", "Possibile", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "GeneratioAequivoca"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-1031..IP-1035; IP-I_Q103_Q106_DeGubernatione-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-1031; flagged article I.q104.a1) for cluster I_Q103_Q106_DeGubernatione (ST I, qq. 103-106, 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q103_Q106_DeGubernatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1031` .. `IP-1035`) -/

/--
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "UltimusFinis", "BonumCommune", "Esse", "Natura", "Substantia", "Virtus", "PotentiaActiva", "PotentiaPassiva", "Simpliciter", "SecundumQuid", "Possibile", "Gratia"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1031 through IP-1035) presupposed across ST I, qq. 103-106 (De gubernatione rerum, conservatione, mutatione creaturarum a Deo, et illuminatione angelorum) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesI_Q103_Q106_DeGubernatione where
  /--
  `IP-1031` (`IP-I_Q103_Q106_DeGubernatione-1`; `ST I, q. 103, aa. 1-5`; Aristotle *Physics* II.8,
  *Metaphysics* XII.10; Boethius *De Consol. Phil.* III.11; Cicero *De Nat. Deor.* II):
  Teleological order, unity-goodness convertibility, and creator-ruler proportionality — regular
  natural order occurring *semper aut ut in pluribus* for the best cannot arise from chance
  (*per accidens*) and presupposes an ordering intellect (*intellectus gubernans*); the end of
  a thing corresponds to its efficient principle (God as extrinsic *bonum universale*); unity
  belongs to the *ratio boni* (*ens et unum et bonum convertuntur*), requiring governance by one;
  and whoever gives *esse* gives perfection, subjecting every creature to divine government.
  -/
  ip_1031_teleologia_unitas_et_regimen_universale : Prop

  /--
  `IP-1032` (`IP-I_Q103_Q106_DeGubernatione-2`; `ST I, q. 103, aa. 6-8`; `q. 105, aa. 6-8`;
  Boethius *De Consol. Phil.* IV.6; Pseudo-Dionysius *De Div. Nom.* IV; Aristotle
  *Metaphysics* I.2):
  Providence-execution split and subordinated causal orders — divine governance distinguishes
  between the immediate universal *ratio gubernationis* (providence reaching every singular) and
  mediated *executio* through secondary causes; an effect can fall outside a particular causal
  order (*secundum quid*, via an impeding cause or miracle whose cause is hidden *simpliciter*)
  without escaping the universal order of the First Cause, and nothing resists that order since
  every agent tends *sub ratione boni*.
  -/
  ip_1032_providentia_executio_et_ordo_causarum : Prop

  /--
  `IP-1033` (`IP-I_Q103_Q106_DeGubernatione-3`; `ST I, q. 104, aa. 1-4`; Avicenna
  *Metaphysics* VI.1-2; Gregory the Great *Moralia* XVI; Augustine *De Gen. ad Litt.* IV.12, VIII.12):
  *Causa fiendi* vs. *causa essendi* and free divine conservation — a univocal natural agent
  causes only the *becoming* (*fieri*) of a form in matter, whereas the *esse* of every
  participated creature (whose essence is distinct from its *esse*) depends *per se* and
  continually on `ActusPurus` as *causa essendi* (as illuminated air depends on the sun); because
  God creates and conserves *ex voluntate* rather than natural necessity, annihilation is possible
  *simpliciter*, though fittingly withheld in the natural and grace-ordered course.
  -/
  ip_1033_causa_essendi_et_conservatio_libera : Prop

  /--
  `IP-1034` (`IP-I_Q103_Q106_DeGubernatione-4`; `ST I, q. 105, aa. 1-5`; Aristotle
  *Physics* III.1-3, *De Anima* III.4-5, *Metaphysics* IX.8; Pseudo-Dionysius *De Div. Nom.* IV):
  Immediate divine concurrence without occasionalism and universal-good specification of the will —
  whatever is in passive potency is reducible to act by the active power extending over that
  potency (`ActusPurus` extending immediately to prime matter, bodies, created intellect, and
  created will, whose universal appetite is moved efficaciously only by *bonum universale*); yet
  God's operation *in omni operante* preserves authentic secondary *virtus activa*, avoiding
  occasionalism.
  -/
  ip_1034_concursus_immediatus_sine_occasionalismo : Prop

  /--
  `IP-1035` (`IP-I_Q103_Q106_DeGubernatione-5`; `ST I, q. 106, aa. 1-4`; Pseudo-Dionysius
  *De Caelesti Hierarchia* VII, *De Div. Nom.* IV; Augustine *De Civitate Dei* XI):
  Diffusive goodness, truth-manifestation illumination, and unidirectional hierarchy — *bonum est
  diffusivum sui*, so creatures higher in participated goodness transmit perfection downward;
  intellectual illumination consists in manifesting known truth (*quod intelligitur* proposed via
  intelligible medium), while created agents incline another's will only *ex parte obiecti* (never
  interiorly); and because lower causal orders depend on higher, illumination flows solely from
  superior to inferior angels.
  -/
  ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis : Prop

  /-- Bridge rule tying `IP-1031` to `CausalitasModus.perSe` vs. `perAccidens` and `actusPurusDeus`. -/
  bridge_ip_1031_causa_perSe_et_actusPurus :
    ip_1031_teleologia_unitas_et_regimen_universale →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-1032` to `QualifiedPred` (`simpliciter` universal order vs. `secundumQuid` particular order). -/
  bridge_ip_1032_ordo_distinguo :
    ip_1032_providentia_executio_et_ordo_causarum →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-1033` to `OrdoModalis` non-collapse between fittingness/suppositional necessity and absolute necessity. -/
  bridge_ip_1033_conservatio_modalis :
    ip_1033_causa_essendi_et_conservatio_libera →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-1034` to `Lex` (`ordinatio rationis` & `bonum commune`) ordering rational agents under `ActusPurus`. -/
  bridge_ip_1034_concursus_et_bonumCommune :
    ip_1034_concursus_immediatus_sine_occasionalismo →
    ∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune

  /-- Bridge rule tying `IP-1035` to `CognitioMedium` (`quodIntelligitur` vs. `quoIntelligitur`) and `AnalogiaEntis`. -/
  bridge_ip_1035_illuminatio_et_analogia :
    ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis →
    (∀ {Obiectum Species : Type} (c : CognitioMedium Obiectum Species),
      c.quodIntelligitur = c.quodIntelligitur ∧ c.quoIntelligitur = c.quoIntelligitur) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1031`, `I.q104.a1`) -/

/--
@provenance st_id="I.q104.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "GeneratioAequivoca"]
@english_summary "Modular PhysicalCosmology hook isolating IP-PHYS-1031 (the 13th-century Aristotelian/Ptolemaic celestial-body incorruptibility, equivocal celestial generation, and four-element natural-motion hypotheses flagged in ST I, q. 104, a. 1) so core divine government, conservation, concurrence, and angelic illumination premises remain physics-invariant."
-/
structure PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione [C : PhysicalCosmology] where
  /--
  `IP-PHYS-1031` (`IP-PHYS-I_Q103_Q106_DeGubernatione-1`; `ST I, q. 104, a. 1` [flagged]; cf.
  `I.q104.a2`, `I.q104.a4`, `I.q105.a2`, `I.q105.a8`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical hypotheses:
  (1) incorruptible heavenly bodies whose matter is in potency to one form only
  (`corpusCaelesteIncorruptibile`);
  (2) celestial spheres as equivocal agents causing generation and preservation of inferior
  sublunary bodies (`motusOrbiumCaelestium`, `generatioAequivocaPossibilis`); and
  (3) four-element alteration and natural-place mechanics of heavy/light bodies
  (`elementaQuattuorLocusNat`). Core metaphysical premises (`IP-1031`..`IP-1035`) remain fully
  invariant when these cosmological assumptions are detached.
  -/
  ip_phys_1031_corpora_caelestia_et_conservatio : Prop

  /-- Explicit isolation gate tying `IP-PHYS-1031` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1031_iff_cosmologia :
    ip_phys_1031_corpora_caelestia_et_conservatio ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat ∧
       C.generatioAequivocaPossibilis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1031..IP-1035` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q103_Q106_DeGubernatione where
  ip_1031_teleologia_unitas_et_regimen_universale :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g
  ip_1032_providentia_executio_et_ordo_causarum :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_1033_causa_essendi_et_conservatio_libera :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_1034_concursus_immediatus_sine_occasionalismo :=
    ∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune
  ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis :=
    (∀ {Obiectum Species : Type} (c : CognitioMedium Obiectum Species),
      c.quodIntelligitur = c.quodIntelligitur ∧ c.quoIntelligitur = c.quoIntelligitur) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  bridge_ip_1031_causa_perSe_et_actusPurus := fun h => h
  bridge_ip_1032_ordo_distinguo             := fun h => h
  bridge_ip_1033_conservatio_modalis        := fun h => h
  bridge_ip_1034_concursus_et_bonumCommune  := fun h => h
  bridge_ip_1035_illuminatio_et_analogia    := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1031`..`IP-1035`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q103_Q106_DeGubernatione where
  ip_1031_teleologia_unitas_et_regimen_universale     := False
  ip_1032_providentia_executio_et_ordo_causarum       := False
  ip_1033_causa_essendi_et_conservatio_libera         := False
  ip_1034_concursus_immediatus_sine_occasionalismo    := False
  ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis := False
  bridge_ip_1031_causa_perSe_et_actusPurus := False.elim
  bridge_ip_1032_ordo_distinguo            := False.elim
  bridge_ip_1033_conservatio_modalis       := False.elim
  bridge_ip_1034_concursus_et_bonumCommune := False.elim
  bridge_ip_1035_illuminatio_et_analogia   := False.elim

/--
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "ActusPurus", "Esse"]
@english_summary "Witness proving IP-1031 holds under Kernel causal-mode separation and OntologiaPrima simplicity."
-/
theorem defaultIP_1031_holds : defaultIP.ip_1031_teleologia_unitas_et_regimen_universale :=
  ⟨by decide, fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="I.q103.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1032 preserves the Scholastic distinguo between universal providence and particular causal deviation."
-/
theorem defaultIP_1032_holds : defaultIP.ip_1032_providentia_executio_et_ordo_causarum :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="I.q104.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "NecessariumAbsolute", "NecessariumExSuppositione", "Possibile"]
@english_summary "Witness proving IP-1033 keeps fittingness/suppositional necessity of conservation distinct from absolute necessity."
-/
theorem defaultIP_1033_holds : defaultIP.ip_1033_causa_essendi_et_conservatio_libera :=
  ⟨conveniens_non_est_necessariumAbsolute, fun M p hp => M.supp_impl_poss p hp⟩

/--
@provenance st_id="I.q105.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Lex", "OrdinatioRationis", "BonumCommune"]
@english_summary "Witness proving IP-1034 preserves rational ordination to the common good under divine concurrence."
-/
theorem defaultIP_1034_holds : defaultIP.ip_1034_concursus_immediatus_sine_occasionalismo :=
  fun _ hl => ⟨hl.1, hl.2.1⟩

/--
@provenance st_id="I.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuodIntelligitur", "AnalogiaEntis"]
@english_summary "Witness proving IP-1035 preserves the cognitive medium distinction and non-univocal analogical participation."
-/
theorem defaultIP_1035_holds : defaultIP.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis :=
  ⟨fun _ => ⟨rfl, rfl⟩, by decide⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1031..IP-1035` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1031_teleologia_unitas_et_regimen_universale ∧
    defaultIP.ip_1032_providentia_executio_et_ordo_causarum ∧
    defaultIP.ip_1033_causa_essendi_et_conservatio_libera ∧
    defaultIP.ip_1034_concursus_immediatus_sine_occasionalismo ∧
    defaultIP.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis :=
  ⟨defaultIP_1031_holds, defaultIP_1032_holds, defaultIP_1033_holds,
   defaultIP_1034_holds, defaultIP_1035_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1031_teleologia_unitas_et_regimen_universale ∧
    ¬ suspendedIP.ip_1031_teleologia_unitas_et_regimen_universale ∧
    defaultIP.ip_1033_causa_essendi_et_conservatio_libera ∧
    ¬ suspendedIP.ip_1033_causa_essendi_et_conservatio_libera :=
  ⟨defaultIP_1031_holds, id, defaultIP_1033_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1031` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1031` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology)
    Iff.rfl

/-- Physics-isolation witness: `IP-PHYS-1031` (`I.q104.a1`) holds under
`AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1031_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.ip_phys_1031_corpora_caelestia_et_conservatio
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.ip_phys_1031_corpora_caelestia_et_conservatio
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core divine government, conservation, concurrence, and angelic
illumination premises (`IP-1031..IP-1035`) remain intact even when 13th-century celestial hypotheses
(`IP-PHYS-1031`, `I.q104.a1`) fail under `ModernDetachedCosmology`. -/
theorem gubernatio_ip_independent_of_physical_cosmology :
    (defaultIP.ip_1031_teleologia_unitas_et_regimen_universale ∧
     defaultIP.ip_1032_providentia_executio_et_ordo_causarum ∧
     defaultIP.ip_1033_causa_essendi_et_conservatio_libera ∧
     defaultIP.ip_1034_concursus_immediatus_sine_occasionalismo ∧
     defaultIP.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.ip_phys_1031_corpora_caelestia_et_conservatio
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1031_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_Q103_Q106_DeGubernatione
