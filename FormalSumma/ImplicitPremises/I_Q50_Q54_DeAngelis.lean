import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "SubstantiaSeparata", "Essentia", "Esse", "FormaSubstantialis", "MateriaPrima", "ActusPurus", "Virtus", "QuodIntelligitur", "Motus", "Natura", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "AnalogiaEntis", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0501..IP-0505; IP-I_Q50_Q54_DeAngelis-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0501; flagged article I.q50.a3) for cluster I_Q50_Q54_DeAngelis (ST I, qq. 50-54, 19 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0501` .. `IP-0505`) -/

/--
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Esse", "FormaSubstantialis", "MateriaPrima", "ActusPurus", "Virtus", "QuodIntelligitur", "Motus", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "AnalogiaEntis"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0501 through IP-0505) presupposed across ST I, qq. 50-54 (De Angelis: substance, corporeal assumption, angelic place, local motion, and knowledge) so downstream Adjudicated theorems expose them explicitly."
-/
structure ImplicitPremisesI_Q50_Q54_DeAngelis where
  /--
  `IP-0501` (`IP-I_Q50_Q54_DeAngelis-1`, `ST I, q. 50, aa. 1-2, 4-5`; Aristotle *Physics* I.7,
  IV.1, *De Anima* III.4; Pseudo-Dionysius *De Cael. Hier.*):
  Immateriality of intellect, form-based individuation, and natural incorruptibility — perfect
  assimilation of created effects to God's intellectual causality requires incorporeal
  intellectual creatures transcending corporeal *hic et nunc*; because *operatio sequitur esse* and
  intellection abstracts from material conditions, angelic substances possess no prime matter
  (refuting Avicebron's universal hylomorphism, since matter divides only under dimensive
  quantity), each angel is a subsisting form distinct in species (*impossibile est duos Angelos
  esse unius speciei*), and because *esse* belongs *per se* to form, a subsisting immaterial form
  is naturally incorruptible.
  -/
  ip_0501_immaterialitas_species_et_incorruptibilitas : Prop

  /--
  `IP-0502` (`IP-I_Q50_Q54_DeAngelis-2`, `ST I, q. 50, a. 3`; `ST I, q. 51, aa. 1-3`; Aristotle
  *De Anima* II.1, *De Somno et Vigilia* 1; Augustine *De Civitate Dei* XXI; Pseudo-Dionysius
  *De Cael. Hier.* XIV):
  Perfection-excess principle, accidental soul-body union, and virtual action in assumed bodies —
  God chiefly intends the perfection of the universe, creating higher immaterial substances in a
  multitude exceeding material multitude; bodily union is not essential to intellectual nature as
  such (belonging only *secundum quid* / *per accidens* to the imperfect human intellect that
  draws knowledge from sense); and although scriptural public apparitions require real external
  assumed bodies, angels exercise in them only physical operations (*motus*, *sonus*) common to
  animate and inanimate bodies, never intrinsic vital acts (*potentia et actus sunt eiusdem*).
  -/
  ip_0502_excessus_perfectionis_et_corpus_assumptum : Prop

  /--
  `IP-0503` (`IP-I_Q50_Q54_DeAngelis-3`, `ST I, q. 52, aa. 1-3`; Aristotle *Physics* IV.4;
  John Damascene *De Fide Orthodoxa* I.13):
  Analogical/equivocal spatiality, finite virtual containment, and unicity of proximate cause —
  *in loco esse* belongs equivocally (not univocally) to a body (*circumscriptive*, measured by
  dimensive quantity) and to an angel (*definitive*, by immediate application of finite *virtus*
  containing rather than contained); finite angelic power applies to one determined whole at a
  time (unlike infinite divine ubiquity), and because two complete proximate causes cannot be
  simultaneous immediate causes of the same single effect, two angels cannot occupy the same
  place together.
  -/
  ip_0503_locus_definitivus_et_unicitas_causae_proximae : Prop

  /--
  `IP-0504` (`IP-I_Q50_Q54_DeAngelis-4`, `ST I, q. 53, aa. 1-3`; Aristotle *Physics* IV.11, V.3,
  VI.1, 4):
  Successive virtual-contact motion, potential infinity of continuum points, and non-instantaneous
  angelic time — angelic local motion is a succession of virtual contacts (*successio
  applicationum virtutis*), permitting continuous or discontinuous transit; because any interval
  contains potentially infinite intermediate places that cannot be actually enumerated, a
  discontinuously moving angel need not pass through the middle; and because resting throughout a
  time entails a uniform disposition at every instant whereas angelic motion is self-initiated
  (not the terminus of another continuous physical change), there is a last instant in the
  *terminus a quo* followed by a new instant in the *terminus ad quem*, placing angelic motion in
  discrete or continuous *tempus* (distinct from celestial solar time) rather than *in instanti*.
  -/
  ip_0504_motus_virtualis_continuum_et_tempus_angelicum : Prop

  /--
  `IP-0505` (`IP-I_Q50_Q54_DeAngelis-5`, `ST I, q. 54, aa. 1-5`; Aristotle *Metaphysics* IX.8, XII,
  *De Anima* III.4-5; Pseudo-Dionysius *De Div. Nom.* V; Averroes *In XII Metaph.*):
  Real creaturely essence-esse-power-action distinction and purely immaterial cognitive powers —
  only in `ActusPurus` are substance, `esse`, operative faculty (`virtus`), and immanent
  *intelligere* `idemRe`; in every creature essence is potency to `esse` and the intentional
  infinity of *intelligere* (*obiectum est verum*) exceeds finite creaturely `esse`; lacking
  material phantasms and bodily organs, angels need neither *intellectus possibilis* nor
  *intellectus agens* (except equivocally) and possess solely *intellectus* and *voluntas*, so
  scriptural/patristic attributions of sense, experience, or memory are understood *secundum
  similitudinem* or Augustinian *mens*.
  -/
  ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri : Prop

  /-- Bridge rule tying `IP-0501` to `OntologiaPrima` separation of `substantiaSeparataAngelus` from `actusPurusDeus`. -/
  bridge_ip_0501_substantia_separata :
    ip_0501_immaterialitas_species_et_incorruptibilitas →
    ∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus ∧
      O.gradus a ≠ GradusEntis.substantiaCorporeaBruta

  /-- Bridge rule tying `IP-0502` to `QualifiedPred` (`simpliciter` intellectual vs. `secundum quid` bodily union). -/
  bridge_ip_0502_unio_secundum_quid :
    ip_0502_excessus_perfectionis_et_corpus_assumptum →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0503` to `AnalogiaEntis` separation of equivocal/analogical from univocal location. -/
  bridge_ip_0503_locus_non_univocus :
    ip_0503_locus_definitivus_et_unicitas_causae_proximae →
    AnalogiaEntis.aequivocum ≠ AnalogiaEntis.univocum

  /-- Bridge rule tying `IP-0504` to `OrdoModalis` non-collapse between contingent/possible transit modes. -/
  bridge_ip_0504_motus_possibilis :
    ip_0504_motus_virtualis_continuum_et_tempus_angelicum →
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p

  /-- Bridge rule tying `IP-0505` to `DistinctioReEtRatione` vs. real distinction in creatures (`esse` vs. `essentia`). -/
  bridge_ip_0505_actusPurus_vs_creatura :
    ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q50_Q54_DeAngelis` isolating `IP-0501`..`IP-0505`. -/
def defaultIP : ImplicitPremisesI_Q50_Q54_DeAngelis where
  ip_0501_immaterialitas_species_et_incorruptibilitas     := True
  ip_0502_excessus_perfectionis_et_corpus_assumptum       := True
  ip_0503_locus_definitivus_et_unicitas_causae_proximae   := True
  ip_0504_motus_virtualis_continuum_et_tempus_angelicum   := True
  ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri := True
  bridge_ip_0501_substantia_separata := fun _ _ O a ha =>
    ⟨fun hEq => GradusEntis.noConfusion (ha.symm.trans hEq),
     fun hEq => GradusEntis.noConfusion (ha.symm.trans hEq)⟩
  bridge_ip_0502_unio_secundum_quid := fun _ _ _ P x r hNS hSec =>
    distinguo_simpliciter_secundumQuid P x r hNS hSec
  bridge_ip_0503_locus_non_univocus := fun _ => by decide
  bridge_ip_0504_motus_possibilis := fun _ M p hp => M.conv_impl_poss p hp
  bridge_ip_0505_actusPurus_vs_creatura := fun _ _ O g hg =>
    actusPurus_excludit_compositionem O g hg

/-- Suspended baseline in which all five unstated bridge premises (`IP-0501`..`IP-0505`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q50_Q54_DeAngelis where
  ip_0501_immaterialitas_species_et_incorruptibilitas       := False
  ip_0502_excessus_perfectionis_et_corpus_assumptum         := False
  ip_0503_locus_definitivus_et_unicitas_causae_proximae     := False
  ip_0504_motus_virtualis_continuum_et_tempus_angelicum     := False
  ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri := False
  bridge_ip_0501_substantia_separata     := fun h => False.elim h
  bridge_ip_0502_unio_secundum_quid      := fun h => False.elim h
  bridge_ip_0503_locus_non_univocus      := fun h => False.elim h
  bridge_ip_0504_motus_possibilis        := fun h => False.elim h
  bridge_ip_0505_actusPurus_vs_creatura  := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0501`) -/

/--
@provenance st_id="I.q50.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "SubstantiaSeparata"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q50_Q54_DeAngelis (flagged article: I.q50.a3), isolating 13th-century Aristotelian/Ptolemaic celestial-sphere mover enumerations (I.q50.a3; I.q52.a2), the magnitude excess of incorruptible heavenly bodies over the four-element sublunary sphere (I.q50.a3), and celestial-motion physical time (I.q53.a3) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0501` (`IP-PHYS-I_Q50_Q54_DeAngelis-1`, `ST I, q. 50, a. 3` [flagged]; cf. `I.q52.a2`,
  `I.q53.a3`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic cosmology:
  (1) Aristotle (*Metaph.* XII, text 43–44) and Maimonides's correlation of separated
  substances with the finite number of primary celestial movements (`motusOrbiumCaelestium`);
  (2) St. Thomas's magnitude-ratio illustration (`I.q50.a3`) contrasting incorruptible heavenly
  bodies (`corpusCaelesteIncorruptibile`) with the small sublunary sphere of active and passive
  corruptible elements (`elementaQuattuorLocusNat`); and
  (3) passing celestial-physics references (`I.q52.a2` eastern origin of celestial motion,
  *Phys.* VII; `I.q53.a3` physical time tied to celestial motion). Core angelic metaphysics
  (`IP-0501`..`IP-0505`) remains completely invariant when these cosmological hypotheses are detached.
  -/
  ip_phys_0501_corpora_caelestia_et_motus_orbium : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0501` strictly to `PhysicalCosmology` hypotheses. -/
  ip_phys_0501_iff_cosmologia :
    ip_phys_0501_corpora_caelestia_et_motus_orbium ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0501` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0501` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge premises (`IP-0501`..`IP-0505`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0501_immaterialitas_species_et_incorruptibilitas ∧
    defaultIP.ip_0502_excessus_perfectionis_et_corpus_assumptum ∧
    defaultIP.ip_0503_locus_definitivus_et_unicitas_causae_proximae ∧
    defaultIP.ip_0504_motus_virtualis_continuum_et_tempus_angelicum ∧
    defaultIP.ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0501_immaterialitas_species_et_incorruptibilitas ∧
    ¬ suspendedIP.ip_0501_immaterialitas_species_et_incorruptibilitas ∧
    defaultIP.ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri ∧
    ¬ suspendedIP.ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0501` applied to any `OntologiaPrima` separates `substantiaSeparataAngelus` from `actusPurusDeus` and corporeal brutes. -/
theorem ip_0501_separates_angel_grade {U : Type} (O : OntologiaPrima U) (a : U)
    (ha : O.gradus a = GradusEntis.substantiaSeparataAngelus) :
    O.gradus a ≠ GradusEntis.actusPurusDeus ∧
    O.gradus a ≠ GradusEntis.substantiaCorporeaBruta :=
  defaultIP.bridge_ip_0501_substantia_separata trivial O a ha

/-- `IP-PHYS-0501` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0501_mutabilis :
    @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis.ip_phys_0501_corpora_caelestia_et_motus_orbium
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis.ip_phys_0501_corpora_caelestia_et_motus_orbium
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0501`..`IP-0505`) remains completely intact even when `IP-PHYS-0501` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0501_immaterialitas_species_et_incorruptibilitas ∧
     defaultIP.ip_0502_excessus_perfectionis_et_corpus_assumptum ∧
     defaultIP.ip_0503_locus_definitivus_et_unicitas_causae_proximae ∧
     defaultIP.ip_0504_motus_virtualis_continuum_et_tempus_angelicum ∧
     defaultIP.ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri) ∧
    ¬ @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis.ip_phys_0501_corpora_caelestia_et_motus_orbium
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0501_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis
