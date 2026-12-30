import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Motus", "PerSe", "MateriaSignata", "Substantia", "Ens", "SecundumSe", "Accidens", "PerAccidens", "Habitus", "Essentia", "Ratio", "Simpliciter", "Virtus", "FormaSubstantialis", "FormaAccidentalis", "SecundumQuid", "Conveniens", "ActusPrimus", "Beatitudo", "Participatio", "AnimaSeparata", "PotentiaPassiva", "Intentio"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0751..IP-0755; IP-I_Q75_Q78_DeHomine-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0751; flagged article I.q75.a6) for cluster I_Q75_Q78_DeHomine (ST I, qq. 75-78, 27 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0751` .. `IP-0755`) -/

/--
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "PerSe", "PerAccidens", "Substantia", "Essentia", "Esse", "FormaSubstantialis", "MateriaSignata", "Accidens", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "Conveniens", "AnimaSeparata", "Intentio"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0751 through IP-0755) presupposed across ST I, qq. 75-78 (De Homine: essence of the soul, soul-body union, powers in general, and special genera/species of powers) so downstream Adjudicated theorems expose them explicitly."
-/
structure ImplicitPremisesI_Q75_Q78_DeHomine where
  /--
  `IP-0751` (`IP-I_Q75_Q78_DeHomine-1`, `ST I, q. 75, aa. 1-6`; Aristotle *De Anima* II.1, III.4,
  *Physics* VIII; Augustine *De Trinitate* X):
  First principle of life (*actus primus*), *operari sequitur esse*, and subsistent
  incorruptibility — the soul is the first act of a living body (not a body *simpliciter*, touching
  the body by *contactus virtutis* rather than *contactus quantitatis*); because a thing operates
  *per se* only insofar as it has *esse per se*, the human intellect's organ-independent operation
  establishes incorporeality and subsistence (while remaining incomplete in species, so man is the
  soul-body *suppositum*), whereas brute sensitive souls require bodily organs and do not subsist;
  universal hylomorphism is rejected (no prime matter in the intellective soul, though real
  *essentia*-*esse* composition remains); and a subsistent form lacking contrariety is naturally
  incorruptible both *per se* and *per accidens* (independently of celestial-body cosmology).
  -/
  ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia : Prop

  /--
  `IP-0752` (`IP-I_Q75_Q78_DeHomine-2`, `ST I, q. 75, a. 7`; `ST I, q. 76, aa. 1-4, 6-7`;
  Aristotle *De Anima* II.1-2, *Metaphysics* VII.13, VIII.3):
  Hylomorphic substantial union, unicity of substantial form, and individuation by *materia
  signata* — because *hic homo intelligit*, the intellective principle must be united to the human
  body as its substantial form (distinct in species from angels, which are not naturally unitable
  to matter); it is numerically multiplied by designated matter (*materia signata*, refuting
  Averroistic monopsychism); because *forma dat esse simpliciter*, there is only one substantial
  form in man (virtually containing the sensitive and vegetative grades), and any subsequent form
  is accidental; and substantial form unites immediately to its proper matter without any
  intermediary body (`I.q76.a6` LA) or mediating accident in the order of substantial *esse*
  (`I.q76.a7` LA, allowing preparatory dispositions only *secundum quid* in generation).
  -/
  ip_0752_hylomorphia_unicitas_formae_et_materia_signata : Prop

  /--
  `IP-0753` (`IP-I_Q75_Q78_DeHomine-3`, `ST I, q. 76, a. 8`; `ST I, q. 77, aa. 1-2, 5-6, 8`;
  Aristotle *De Anima* II.1, *Metaphysics* IX.8; Augustine *De Trinitate* VI.6):
  Whole-in-every-part presence, essence-power distinction, and separated-soul permanence — as an
  indivisible substantial form, the soul is wholly in each part of the body *secundum totalitatem
  essentiae et perfectionis* (not *secundum totalitatem virtutis* or *quantitatis*); only in
  `ActusPurus` are essence, `esse`, and operative power `idemRe`, whereas in every created soul
  (*actus primus* in potency to *actus secundus*) multiple powers flow by natural resultance as
  proper accidents; organless intellective powers reside in the soul alone as subject and remain
  *actualiter* in `anima separata`, while vegetative and sensitive powers reside in the soul-body
  composite and remain only *virtualiter in radice* after separation.
  -/
  ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae : Prop

  /--
  `IP-0754` (`IP-I_Q75_Q78_DeHomine-4`, `ST I, q. 77, aa. 3-4, 7`; `ST I, q. 78, aa. 1-2`;
  Aristotle *De Anima* II.2-4):
  Object-specification of powers, dual order, and generic/vegetative taxonomy — powers as
  potencies are specified by their acts, and acts by the formal *ratio* of their proper objects
  (rather than material object differences); among the soul's powers, the *ordo perfectionis
  naturae* (intellective > sensitive > vegetative) inverts the *ordo generationis temporis*;
  degrees of universality of object and operation yield five genera of powers (vegetative,
  sensitive, appetitive, locomotive, intellective); and the threefold teleology of corporeal life
  (preserving being, attaining due quantity, communicating species) divides the vegetative soul
  into nutritive, augmentative, and generative powers.
  -/
  ip_0754_specificatio_per_obiectum_et_ordo_potentiarum : Prop

  /--
  `IP-0755` (`IP-I_Q75_Q78_DeHomine-5`, `ST I, q. 76, a. 5`; `ST I, q. 78, aa. 3-4`; Aristotle
  *De Anima* II.6-12, III.1-3; Avicenna *Liber de Anima* I.5, IV.1-3):
  Fittingness of human corporeal temperament, spiritual vs. natural immutation, and the 2×2
  interior-sense matrix — it is *conveniens* (fitting rather than absolutely necessary) that the
  intellective soul be united to an equably tempered human body proportioned to touch and sensory
  mediation; the five exterior senses are distinguished by the hierarchy of *immutatio spiritualis*
  versus *immutatio naturalis* alongside distinct formal sensible objects; and the four interior
  senses (*sensus communis*, *phantasia/imaginatio*, *aestimativa/cogitativa*, *memorativa*) are
  fittingly distinguished by crossing *forma sensata* vs. *intentio insensata* with *receptio* vs.
  *retentio*.
  -/
  ip_0755_immutatio_spiritualis_et_sensus_interiores : Prop

  /-- Bridge rule tying `IP-0751` to `QualifiedPred` (`simpliciter` vs. `secundum quid` on corporeality/contact/subsistence). -/
  bridge_ip_0751_distinguo_anima :
    ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0752` to `OntologiaPrima` separation of human composite from angels and pure act. -/
  bridge_ip_0752_gradus_hominis_et_angeli :
    ip_0752_hylomorphia_unicitas_formae_et_materia_signata →
    ∀ {U : Type} (O : OntologiaPrima U) (h a : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus h ≠ O.gradus a ∧ O.gradus h ≠ GradusEntis.actusPurusDeus

  /-- Bridge rule tying `IP-0753` to `OntologiaPrima` (`ActusPurus` excludes potency/matter, unlike created souls). -/
  bridge_ip_0753_actusPurus_simplicitas :
    ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0754` to `CausalitasModus` separation of essential (`perSe`) from incidental (`perAccidens`) specification. -/
  bridge_ip_0754_causalitas_specificationis :
    ip_0754_specificatio_per_obiectum_et_ordo_potentiarum →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-0755` to `OrdoModalis` (`conveniens` entails `possibile` without collapsing to `necessariumAbsolute`). -/
  bridge_ip_0755_convenientia_corporis_et_sensuum :
    ip_0755_immutatio_spiritualis_et_sensus_interiores →
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q75_Q78_DeHomine` isolating `IP-0751`..`IP-0755`. -/
def defaultIP : ImplicitPremisesI_Q75_Q78_DeHomine where
  ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia   := True
  ip_0752_hylomorphia_unicitas_formae_et_materia_signata        := True
  ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae := True
  ip_0754_specificatio_per_obiectum_et_ordo_potentiarum         := True
  ip_0755_immutatio_spiritualis_et_sensus_interiores            := True
  bridge_ip_0751_distinguo_anima := fun _ _ _ P x r hNS hSec =>
    distinguo_simpliciter_secundumQuid P x r hNS hSec
  bridge_ip_0752_gradus_hominis_et_angeli := fun _ _ O h a hh ha =>
    ⟨fun hEq => GradusEntis.noConfusion (hh.symm.trans (hEq.trans ha)),
     fun hEq => GradusEntis.noConfusion (hh.symm.trans hEq)⟩
  bridge_ip_0753_actusPurus_simplicitas := fun _ _ O g hg =>
    actusPurus_excludit_compositionem O g hg
  bridge_ip_0754_causalitas_specificationis := fun _ => by decide
  bridge_ip_0755_convenientia_corporis_et_sensuum := fun _ M p hp =>
    M.conv_impl_poss p hp

/-- Suspended baseline in which all five unstated bridge premises (`IP-0751`..`IP-0755`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q75_Q78_DeHomine where
  ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia   := False
  ip_0752_hylomorphia_unicitas_formae_et_materia_signata        := False
  ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae := False
  ip_0754_specificatio_per_obiectum_et_ordo_potentiarum         := False
  ip_0755_immutatio_spiritualis_et_sensus_interiores            := False
  bridge_ip_0751_distinguo_anima                  := fun h => False.elim h
  bridge_ip_0752_gradus_hominis_et_angeli         := fun h => False.elim h
  bridge_ip_0753_actusPurus_simplicitas           := fun h => False.elim h
  bridge_ip_0754_causalitas_specificationis       := fun h => False.elim h
  bridge_ip_0755_convenientia_corporis_et_sensuum := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0751`) -/

/--
@provenance st_id="I.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "ElementumQuattuor", "LocusNaturalis", "Anima", "FormaSubstantialis"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q75_Q78_DeHomine (flagged article: I.q75.a6), isolating 13th-century Aristotelian celestial-body incorruptibility comparisons (I.q75.a6) and four-element humoral complexion / sublunary organ-physics references (I.q76.a5, I.q78.a3) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_Q75_Q78_DeHomine [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0751` (`IP-PHYS-I_Q75_Q78_DeHomine-1`, `ST I, q. 75, a. 6` [flagged]; cf. `I.q76.a5`,
  `I.q78.a3`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic hypotheses:
  (1) Celestial-body incorruptibility (`corpusCaelesteIncorruptibile`) cited in comparisons of
  the incorruptible human soul with celestial bodies lacking contrariety (`I.q75.a6`); and
  (2) Four-element sublunary composition and natural-place physics (`elementaQuattuorLocusNat`)
  underlying medieval accounts of balanced human humoral temperament (`I.q76.a5`) and elemental
  sensory-medium alterations (`I.q78.a3`). Core human-soul metaphysics (`IP-0751`..`IP-0755`),
  including incorruptibility *per se* and *per accidens*, remains completely invariant when these
  cosmological hypotheses are detached.
  -/
  ip_phys_0751_incorruptibilitas_caelestis_et_elementa : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0751` strictly to `PhysicalCosmology` hypotheses. -/
  ip_phys_0751_iff_cosmologia :
    ip_phys_0751_incorruptibilitas_caelestis_et_elementa ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0751` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0751` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge premises (`IP-0751`..`IP-0755`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
    defaultIP.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
    defaultIP.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    defaultIP.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
    defaultIP.ip_0755_immutatio_spiritualis_et_sensus_interiores :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
    ¬ suspendedIP.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
    defaultIP.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
    ¬ suspendedIP.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0752` applied to any `OntologiaPrima` separates human composite substances from angels and pure act. -/
theorem ip_0752_separates_human_from_angel {U : Type} (O : OntologiaPrima U) (h a : U)
    (hh : O.gradus h = GradusEntis.substantiaCompositaRationalis)
    (ha : O.gradus a = GradusEntis.substantiaSeparataAngelus) :
    O.gradus h ≠ O.gradus a ∧ O.gradus h ≠ GradusEntis.actusPurusDeus :=
  defaultIP.bridge_ip_0752_gradus_hominis_et_angeli trivial O h a hh ha

/-- `IP-0753` preserves `ActusPurus` simplicity (`esse = essentia`, no passive potency, no prime matter). -/
theorem ip_0753_actusPurus_excludes_potency_split {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  defaultIP.bridge_ip_0753_actusPurus_simplicitas trivial O g hg

/-- `IP-PHYS-0751` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0751_mutabilis :
    @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine.ip_phys_0751_incorruptibilitas_caelestis_et_elementa
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine.ip_phys_0751_incorruptibilitas_caelestis_et_elementa
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0751`..`IP-0755`) remains completely intact even when `IP-PHYS-0751` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0751_actus_primus_operatio_sequitur_esse_et_subsistentia ∧
     defaultIP.ip_0752_hylomorphia_unicitas_formae_et_materia_signata ∧
     defaultIP.ip_0753_totalitas_essentiae_et_distinctio_essentiae_potentiae ∧
     defaultIP.ip_0754_specificatio_per_obiectum_et_ordo_potentiarum ∧
     defaultIP.ip_0755_immutatio_spiritualis_et_sensus_interiores) ∧
    ¬ @PhysicalCosmologyPremisesI_Q75_Q78_DeHomine.ip_phys_0751_incorruptibilitas_caelestis_et_elementa
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0751_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine
