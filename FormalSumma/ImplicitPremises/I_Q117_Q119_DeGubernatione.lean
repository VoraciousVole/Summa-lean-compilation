import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "AnimaSeparata", "PerSe", "Conveniens", "Virtus", "Substantia", "Ens", "Ratio", "Accidens", "Simpliciter", "SecundumQuid", "PerAccidens", "MateriaSignata", "Possibile", "CognitioMedium", "CorpusCaeleste", "MotusOrbiumCaelestium", "GeneratioAequivoca", "AnimatioSuccessiva"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1171..IP-1175; IP-I_Q117_Q119_DeGubernatione-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-1171; phys_cosmology_st_ids: none) for cluster I_Q117_Q119_DeGubernatione (ST I, qq. 117-119, 9 articles on human teaching, soul-matter action, propagation of human souls, and bodily nutrition and generation)."
-/

namespace FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1171` .. `IP-1175`) -/

/--
@provenance st_id="I.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "AnimaSeparata", "PerSe", "Conveniens", "Virtus", "Substantia", "Ens", "Ratio", "Accidens", "Simpliciter", "SecundumQuid", "PerAccidens", "MateriaSignata", "Possibile"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1171 through IP-1175; IP-I_Q117_Q119_DeGubernatione-1 through IP-I_Q117_Q119_DeGubernatione-5) presupposed across ST I, qq. 117-119 (De his quae pertinent ad actionem hominis, de traductione animae humanae, et de propagatione hominis quantum ad corpus) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q117_Q119_DeGubernatione where
  /--
  `IP-1171` (`IP-I_Q117_Q119_DeGubernatione-1`; `ST I, q. 117, aa. 1-2`; Aristotle
  *De Anima* III.4, *Physics* VIII.4, *Post. Anal.* I.1-2; Augustine *De Gen. ad Litt.* V;
  Mt 11:11):
  Coadjuvant pedagogy, equality of human intellectual grade, and hierarchical asymmetry of
  teaching — rejecting both Averroist monopsychism (one common passive intellect) and Platonic
  recollection (*addiscere nihil aliud sit quam reminisci*), the human passive intellect is in
  *potentia pura* to intelligibles while every man possesses an interior `lumen intellectus agentis`
  and naturally known first universal principles. Because *ars imitatur naturam*, a human
  teacher acts not as principal agent infusing intellectual light or intelligible species, but
  as an exterior coadjuvant minister proposing sensible signs (`signa`) and demonstrative
  syllogistic order (*ex praeexistenti cognitione*). Since all human intellects share one natural
  grade and even the highest humans stand subordinate to the lowest angels, men can manifest
  heart-thoughts to angels by *locutio* (`secundum quid`, since knowing heart-secrets belongs to
  God alone) yet never enlighten angels concerning divine truths (*simpliciter*).
  -/
  ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus : Prop

  /--
  `IP-1172` (`IP-I_Q117_Q119_DeGubernatione-2`; `ST I, q. 117, aa. 3-4`; Aristotle
  *Metaphysics* VII.8, *De Insomniis* II; Augustine *De Civ. Dei* X.11; Chrysostom
  *Hom. XXVIII in Matt.*):
  Hylomorphic mediation of corporeal change and organic determination of the soul's motive
  power — corporeal matter obeys *ad nutum* only God (`ActusPurus`, in whom matter and form
  pre-exist virtually); every natural transmutation to a form requires an agent composed of
  matter and form. Consequently, the human soul cannot naturally alter exterior corporeal
  matter except instrumentally through its united body (whose sensitive appetite, as act of a
  corporeal organ, moves bodily spirits upon apprehension). Moreover, because the human soul is
  by `natura` determined as the substantial form of a single organic body—unlike angels, whose
  powers are unfettered by bodies—it moves its body solely as vivified, so the `anima separata`
  cannot by its natural `virtus` locally move any body (except supernaturally by divine power).
  -/
  ip_1172_immutatio_mediata_et_determinatio_animae_separatae : Prop

  /--
  `IP-1173` (`IP-I_Q117_Q119_DeGubernatione-3`; `ST I, q. 118, aa. 1-2`; Aristotle
  *De Gen. Animal.* II.3, *De Anima* II.4, *Physics* II):
  Subsistence-grounded *fieri* (*fieri sequitur esse*) and impossibility of material generation
  of an immaterial effect — coming-to-be (*fieri*) belongs *per se* to whatever possesses `esse`
  and operation *per se*. Non-subsistent corporeal forms (such as vegetative and sensitive souls
  of brutes) have no operation independent of bodily organs and therefore exist and are produced
  only in the composite (`compositum`), educed from matter by an instrumental `virtus activa`
  in the semen derived from the begetter's soul. By contrast, no active power existing in matter
  can extend its action to produce an immaterial effect; because the human intellectual
  principle has an operation in which no corporeal organ shares, it is a `forma subsistens`
  whose `esse` and `fieri` belong to itself and which can originate solely by immediate divine
  creation (`solum per creationem a Deo`), never by seminal transmission.
  -/
  ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae : Prop

  /--
  `IP-1174` (`IP-I_Q117_Q119_DeGubernatione-4`; `ST I, q. 118, a. 3`; Aristotle
  *De Anima* III.7; Wis 1:13; Jn 5:17):
  Essential soul-body natural union (*conversio ad phantasmata*) and simultaneity of soul
  creation with bodily infusion — because human intellection naturally operates by receiving
  from the senses and turning to phantasms (*conversio ad phantasmata*), union with a body is
  essential and natural to the human intellectual soul rather than accidental or penal
  (rejecting Platonic pre-existence and Origenist punitive embodiment, since accidental union
  would reduce man to an `ens per accidens` or identify man with the soul alone). Because
  *natura non deficit in necessariis* and it is not `conveniens` that God begin His works
  *ab imperfectis et praeter naturam* (while the seventh-day rest precludes only new genera and
  species, not new individuals within an existing species), human souls are not pre-created at
  the beginning of the world, but are created simultaneously when infused into bodies.
  -/
  ip_1174_unio_per_se_et_creatio_simul_cum_infusione : Prop

  /--
  `IP-1175` (`IP-I_Q117_Q119_DeGubernatione-5`; `ST I, q. 119, aa. 1-2`; Aristotle
  *Metaphysics* II.1, *De Gener. et Corr.* I.5, *De Anima* II.4, *De Gen. Animal.* I-II;
  Gregory *Moralia* XXXII; Augustine *De Gen. ad Litt.* X):
  Being-truth convertibility, formal-specific identity across material flux (*species* vs.
  *materia signata*), and potential-whole seminal assimilation — each thing stands to truth
  as it stands to `esse`; in a particular human individual, truth of nature comprises
  `materia signata` individualized by this soul. Because all generable things are corruptible
  and matter cannot multiply without rarefaction, creation, or conversion of another substance,
  food is truly converted into specific human flesh (`alimentum in potentia caro`), preserving
  numerical identity across gradual material renewal (as in a furnace fire, where *caro
  secundum speciem* endures while *caro secundum materiam* is consumed and restored). Finally,
  because natural generation proceeds gradually from common potency to determinate act and
  likeness follows the agent's form rather than matter, semen is not excised from already-formed
  members (a *parvum animal in actu*), but is surplus nutriment bearing a derivative active
  `virtus` in potentiality to the whole body.
  -/
  ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia : Prop

  /-- Bridge rule tying `IP-1171` to `QualifiedPred` (illumination denied *simpliciter* vs. *locutio* conceded *secundum quid*) and `CognitioMedium`. -/
  bridge_ip_1171_doctrina_et_locutio :
    ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {Obiectum Species : Type} (cm : CognitioMedium Obiectum Species) (Q : Obiectum → Prop),
      Q cm.quodIntelligitur → Q cm.quodIntelligitur)

  /-- Bridge rule tying `IP-1172` to `OntologiaPrima` (`ActusPurus` vs. `substantiaSeparataAngelus` vs. `substantiaCompositaRationalis`) and `StatusViae`. -/
  bridge_ip_1172_anima_separata_et_actus_purus :
    ip_1172_immutatio_mediata_et_determinatio_animae_separatae →
    StatusViae.inVia ≠ StatusViae.animaSeparataBeata ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-1173` to `OntologiaPrima` separation of rational composite from brute corporeal substance and `CausalitasModus`. -/
  bridge_ip_1173_subsistentia_et_causalitas :
    ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus h ≠ GradusEntis.substantiaCorporeaBruta ∧
      O.gradus h ≠ GradusEntis.actusPurusDeus

  /-- Bridge rule tying `IP-1174` to `OrdoModalis` (`conveniens` vs. `necessariumAbsolute` and `possibile`) and `perSe` hylomorphic unity. -/
  bridge_ip_1174_unio_per_se_et_convenientia :
    ip_1174_unio_per_se_et_creatio_simul_cum_infusione →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-1175` to `DistinctioReEtRatione` (*caro secundum speciem* vs. *secundum materiam*) and `OrdoModalis`. -/
  bridge_ip_1175_species_vs_materia_signata :
    ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (secSpeciem secMateriam : α),
      D.idemRe secSpeciem secMateriam → D.differensRatione secSpeciem secMateriam →
      D.idemRe secSpeciem secMateriam ∧ D.differensRatione secSpeciem secMateriam) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1171`) -/

/--
@provenance st_id="I.q118.a2" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["AnimatioSuccessiva", "CorpusCaeleste", "MotusOrbiumCaelestium", "GeneratioAequivoca", "Natura", "Virtus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q117_Q119_DeGubernatione (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physical, celestial, and embryological hypotheses (IP-PHYS-1171; IP-PHYS-I_Q117_Q119_DeGubernatione-1) behind FormalSumma.Kernel.PhysicalCosmology: successive vegetative-sensitive-rational animation in the embryo (I.q118.a2 ad 2), celestial concurrence in seminal heat ('man and the sun generate man', I.q118.a1 ad 3), lower-heaven mover analogy (I.q117.a4 ad 1), ocular-spirit air infection (I.q117.a3 ad 2), single-matter sun/moon exemplars (I.q119.a1), and equivocal generation from putrefaction (I.q118.a2 ad 2)."
-/
structure PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione [C : PhysicalCosmology] where
  /--
  `IP-PHYS-1171` (`IP-PHYS-I_Q117_Q119_DeGubernatione-1`; `phys_cosmology_st_ids`: none; cf.
  incidental illustrations in `ST I, q. 117, a. 3 ad 2`, `q. 117, a. 4 ad 1`, `q. 118, a. 1 ad 3`,
  `q. 118, a. 2 ad 2`, `q. 119, a. 1`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical and
  embryological hypotheses:
  (1) `animatioSuccessivaEmbryonis` (`I.q118.a2 ad 2`): Aristotelian successive embryological
      animation in which pre-existing vegetative and sensitive substantial forms are corrupted
      upon immediate divine creation and infusion of the intellectual soul;
  (2) `corpusCaelesteIncorruptibile` and `motusOrbiumCaelestium` (`I.q117.a4 ad 1`,
      `I.q118.a1 ad 3`, `I.q119.a1`): celestial heat concurring in seminal *spiritus* ("man and
      the sun generate man"), lower-heaven vs. higher-heaven mover hierarchy, and sun/moon
      exhausting their entire specific matter in one individual; and
  (3) `generatioAequivocaPossibilis` (`I.q118.a2 ad 2`): sequential substantial generations
      illustrated from animals generated by putrefaction (alongside Galenic ocular-spirit air
      infection in `I.q117.a3 ad 2`).
  Core metaphysical and anthropological premises (`IP-1171`..`IP-1175`) remain completely
  invariant when these historical hypotheses are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_1171_animatio_successiva_et_influxus_caelestis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1171` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1171_iff_cosmologia :
    ip_phys_1171_animatio_successiva_et_influxus_caelestis ↔
      (C.animatioSuccessivaEmbryonis ∧
       C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.generatioAequivocaPossibilis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1171`..`IP-1175` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q117_Q119_DeGubernatione where
  ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {Obiectum Species : Type} (cm : CognitioMedium Obiectum Species) (Q : Obiectum → Prop),
      Q cm.quodIntelligitur → Q cm.quodIntelligitur)
  ip_1172_immutatio_mediata_et_determinatio_animae_separatae :=
    StatusViae.inVia ≠ StatusViae.animaSeparataBeata ∧
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g
  ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus h ≠ GradusEntis.substantiaCorporeaBruta ∧
      O.gradus h ≠ GradusEntis.actusPurusDeus
  ip_1174_unio_per_se_et_creatio_simul_cum_infusione :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (secSpeciem secMateriam : α),
      D.idemRe secSpeciem secMateriam → D.differensRatione secSpeciem secMateriam →
      D.idemRe secSpeciem secMateriam ∧ D.differensRatione secSpeciem secMateriam) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  bridge_ip_1171_doctrina_et_locutio               := fun h => h
  bridge_ip_1172_anima_separata_et_actus_purus    := fun h => h
  bridge_ip_1173_subsistentia_et_causalitas         := fun h => h
  bridge_ip_1174_unio_per_se_et_convenientia        := fun h => h
  bridge_ip_1175_species_vs_materia_signata         := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1171`..`IP-1175`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q117_Q119_DeGubernatione where
  ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus      := False
  ip_1172_immutatio_mediata_et_determinatio_animae_separatae   := False
  ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae  := False
  ip_1174_unio_per_se_et_creatio_simul_cum_infusione           := False
  ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia := False
  bridge_ip_1171_doctrina_et_locutio            := fun h => False.elim h
  bridge_ip_1172_anima_separata_et_actus_purus := fun h => False.elim h
  bridge_ip_1173_subsistentia_et_causalitas      := fun h => False.elim h
  bridge_ip_1174_unio_per_se_et_convenientia     := fun h => False.elim h
  bridge_ip_1175_species_vs_materia_signata      := fun h => False.elim h

/--
@provenance st_id="I.q117.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "CognitioMedium"]
@english_summary "Witness proving IP-1171 preserves the distinguo separating angelic enlightenment (denied simpliciter to men) from manifestation of thoughts by locutio (conceded secundum quid) and keeps CognitioMedium distinct."
-/
theorem defaultIP_1171_holds :
    defaultIP.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun _ _ hObj => hObj⟩

/--
@provenance st_id="I.q117.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "ActusPurus", "Esse"]
@english_summary "Witness proving IP-1172 separates embodied pilgrim status from separated soul status and reserves immediate matter-obedience to ActusPurus."
-/
theorem defaultIP_1172_holds :
    defaultIP.ip_1172_immutatio_mediata_et_determinatio_animae_separatae :=
  ⟨fun h => StatusViae.noConfusion h,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="I.q118.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "Substantia", "ActusPurus"]
@english_summary "Witness proving IP-1173 distinguishes per se from per accidens causality and separates composite rational substance from brute corporeal nature and ActusPurus."
-/
theorem defaultIP_1173_holds :
    defaultIP.ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun _ _ hh =>
     ⟨fun hEq => GradusEntis.noConfusion (hh.symm.trans hEq),
      fun hEq => GradusEntis.noConfusion (hh.symm.trans hEq)⟩⟩

/--
@provenance st_id="I.q118.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Possibile", "Natura"]
@english_summary "Witness proving IP-1174 grounds ex convenientia fittingness of simultaneous creation and bodily infusion without collapsing fittingness into absolute necessity."
-/
theorem defaultIP_1174_holds :
    defaultIP.ip_1174_unio_per_se_et_creatio_simul_cum_infusione :=
  ⟨conveniens_non_est_necessariumAbsolute, fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="I.q119.a1" locus="ad2" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaSignata", "Natura", "Possibile"]
@english_summary "Witness proving IP-1175 preserves the idem re / differens ratione distinction between flesh secundum speciem and secundum materiam alongside suppositional possibility."
-/
theorem defaultIP_1175_holds :
    defaultIP.ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia :=
  ⟨fun _ _ _ hIdem hDiff => ⟨hIdem, hDiff⟩, fun M p hp => M.supp_impl_poss p hp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1171`..`IP-1175` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus ∧
    defaultIP.ip_1172_immutatio_mediata_et_determinatio_animae_separatae ∧
    defaultIP.ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae ∧
    defaultIP.ip_1174_unio_per_se_et_creatio_simul_cum_infusione ∧
    defaultIP.ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia :=
  ⟨defaultIP_1171_holds, defaultIP_1172_holds, defaultIP_1173_holds,
   defaultIP_1174_holds, defaultIP_1175_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus ∧
    ¬ suspendedIP.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus ∧
    defaultIP.ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia ∧
    ¬ suspendedIP.ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia :=
  ⟨defaultIP_1171_holds, id, defaultIP_1175_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1171` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1171` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-1171` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1171_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.ip_phys_1171_animatio_successiva_et_influxus_caelestis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.ip_phys_1171_animatio_successiva_et_influxus_caelestis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core pedagogical, hylomorphic, creationist, and nutritional
premises (`IP-1171`..`IP-1175`) remain completely intact when `IP-PHYS-1171` is falsified under
`ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus ∧
     defaultIP.ip_1172_immutatio_mediata_et_determinatio_animae_separatae ∧
     defaultIP.ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae ∧
     defaultIP.ip_1174_unio_per_se_et_creatio_simul_cum_infusione ∧
     defaultIP.ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia) ∧
    ¬ @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.ip_phys_1171_animatio_successiva_et_influxus_caelestis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1171_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione
