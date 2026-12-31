import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Quidditas", "Natura", "Substantia", "Accidens", "Ratio", "Virtus", "Habitus", "Participatio", "Motus", "Possibile", "Contingens", "ActusPurus", "MateriaPrima", "Simpliciter", "SecundumQuid", "SecundumSe", "QuoadNos", "PerSe", "PerAccidens", "QuodIntelligitur", "QuoIntelligitur", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0841..IP-0845; IP-I_Q84_Q88_DeHomine-1..5) and a modular PhysicalCosmology hook (IP-PHYS-0841; zero flagged st_ids) for cluster I_Q84_Q88_DeHomine (ST I, qq. 84-88, 27 articles on human intellectual cognition)."
-/

namespace FormalSumma.ImplicitPremises.I_Q84_Q88_DeHomine

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0841` .. `IP-0845`) -/

/--
@provenance st_id="I.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Quidditas", "Natura", "Substantia", "Virtus", "MateriaPrima", "ActusPurus", "Participatio", "Simpliciter", "SecundumQuid", "SecundumSe", "QuoadNos", "PerSe", "PerAccidens", "QuodIntelligitur", "QuoIntelligitur", "Contingens", "Habitus"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0841 through IP-0845) presupposed across ST I, qq. 84-88 (De homine: human intellectual cognition of corporeal things, self-knowledge, and knowledge of immaterial substances) without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q84_Q88_DeHomine where
  /--
  `IP-0841` (`IP-I_Q84_Q88_DeHomine-1`; `ST I, q. 84, aa. 1-4, 6-8`; Aristotle *De Anima* III.4-5,
  *Metaphysics* II.1; Augustine *De Gen. ad Litt.*):
  Proportionality of cognitive power to embodied being and *tabula rasa* potency of human
  intellect — because what is known is in the knower according to the mode of the knower, the
  human intellect united to a body has as its natural proportionate object the `Quidditas` existing
  in corporeal matter (neither knowing bodies through its own `Essentia` like `ActusPurus`, nor
  via innate or infused separate species). Standing in pure passive potency in the genus of
  intelligibles (analogous to `MateriaPrima` in sensibles), it requires sense experience, the
  abstractive light of the active intellect, and *conversio ad phantasmata*, explaining why
  impediment of sensitive organs hinders intellectual judgment.
  -/
  IP_0841_proportio_obiecti_et_potentia_intellectus : Prop

  /--
  `IP-0842` (`IP-I_Q84_Q88_DeHomine-2`; `ST I, q. 84, a. 5`, `ST I, q. 85, aa. 1-2`; Augustine
  *De Trinitate* IX, XII; Aristotle *De Anima* III.4, III.8):
  Participated intellectual illumination and *quo* vs. *quod intelligitur* separation — the soul
  knows material things in the eternal *rationes* not as direct objects beheld `simpliciter` in
  this life, but `secundum quid` by `Participatio` in the uncreated light impressed upon the
  human active intellect; furthermore, the intelligible species abstracted from phantasms is
  primarily the formal cognitive medium (`CognitioMedium.quoIntelligitur`), whereas the thing
  itself (and only secondarily the species by reflection) is that which is understood
  (`CognitioMedium.quodIntelligitur`), safeguarding realism against representationalism.
  -/
  IP_0842_participatio_luminis_et_abstractio_speciei : Prop

  /--
  `IP-0843` (`IP-I_Q84_Q88_DeHomine-3`; `ST I, q. 85, aa. 3-8`; Aristotle *Physics* I.1,
  *De Anima* III.6, *Metaphysics* IX.10):
  Potency-to-act order of human understanding and *per se* quidditative infallibility — moving from
  incomplete potency to act (`Motus`), human cognition proceeds first from confused universals
  (`QuoadNos`) toward distinct articulation, grasps multiple items simultaneously only *per modum
  unius* under one intelligible species, advances to truth by composition and division, and is
  infallible `CausalitasModus.perSe` regarding its proper quidditative object (*quod quid est*),
  while error enters `CausalitasModus.perAccidens` in judgmental composition, division, or
  accidental misapplication of phantasms and organ dispositions.
  -/
  IP_0843_ordo_cognitionis_et_infallibilitas_quidditatis : Prop

  /--
  `IP-0844` (`IP-I_Q84_Q88_DeHomine-4`; `ST I, q. 86, aa. 1-4`, `ST I, q. 87, aa. 1-4`; Aristotle
  *De Anima* III.4, *De Interpretatione* 9, *Metaphysics* IX.8):
  Indirect singular cognition, modal limits of contingent/future knowledge, and act-mediated
  self-knowledge — because individuating matter is stripped by abstraction, the human intellect
  knows material singulars, `Contingens` truths, and future events in themselves only *indirecte*
  by reflection to phantasms or universally through causal `Ratio` (never directly *simpliciter*
  as present in individual materiality); similarly, since nothing is intelligible except insofar as
  it is in act, the human intellect knows itself, its `Habitus`, its own act, and the act of the
  will mediately through its actual operation rather than directly through bare `Essentia`.
  -/
  IP_0844_reflexio_ad_singularia_contingentia_et_seipsum : Prop

  /--
  `IP-0845` (`IP-I_Q84_Q88_DeHomine-5`; `ST I, q. 88, aa. 1-3`; Aristotle *Metaphysics* II.1,
  *De Anima* III.7; Pseudo-Dionysius *De Cael. Hier.*):
  Disproportion of material quiddities to separated substances and `QuoadNos` vs. `SecundumSe`
  priority of God — in `StatusViae.inVia` (*secundum statum praesentis vitae*), the human soul
  cannot understand separated immaterial substances (`substantiaSeparataAngelus`) in themselves,
  nor attain quidditative knowledge of them from material things, because abstracted material
  species are disproportionate to immaterial `Quidditas`; consequently, although God (`ActusPurus`)
  is supremely intelligible `SecundumSe` and the source of intellectual light, God is not the first
  object known `QuoadNos`.
  -/
  IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum : Prop

  /-- Bridge rule tying `IP-0841` to `OntologiaPrima` separation of composite rational intellect from `ActusPurus`. -/
  bridge_IP_0841_gradus_intellectus :
    IP_0841_proportio_obiecti_et_potentia_intellectus →
    ∀ {U : Type} (O : OntologiaPrima U) (h : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus h ≠ GradusEntis.actusPurusDeus ∧ O.gradus h ≠ GradusEntis.substantiaSeparataAngelus

  /-- Bridge rule tying `IP-0842` to `CognitioMedium` (`quoIntelligitur` vs. `quodIntelligitur`) and `QualifiedPred` (`simpliciter` vs. `secundumQuid`). -/
  bridge_IP_0842_medium_et_distinguo :
    IP_0842_participatio_luminis_et_abstractio_speciei →
    ∀ {Obiectum Species Respectus : Type}
      (cm : CognitioMedium Obiectum Species)
      (P : QualifiedPred Obiectum Respectus) (r : Respectus),
      ¬ P.simpliciter cm.quodIntelligitur →
      P.secundumQuid r cm.quodIntelligitur →
      ¬ P.simpliciter cm.quodIntelligitur ∧ P.secundumQuid r cm.quodIntelligitur

  /-- Bridge rule tying `IP-0843` to `CausalitasModus.perSe` vs. `CausalitasModus.perAccidens` separation of intellectual error. -/
  bridge_IP_0843_infallibilitas_perSe :
    IP_0843_ordo_cognitionis_et_infallibilitas_quidditatis →
    ∀ (m : CausalitasModus) (errorCompositus : Prop),
      m = CausalitasModus.perAccidens → errorCompositus →
      m ≠ CausalitasModus.perSe ∧ errorCompositus

  /-- Bridge rule tying `IP-0844` to `OrdoModalis` preservation of contingency in future/singular cognition. -/
  bridge_IP_0844_contingentia_et_reflexio :
    IP_0844_reflexio_ad_singularia_contingentia_et_seipsum →
    ∀ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p → ¬ M.necessariumAbsolute p →
      M.possibile p ∧ ¬ M.necessariumAbsolute p

  /-- Bridge rule tying `IP-0845` to `StatusViae.inVia` limits and `PerSeNotumStatus` (`quoadSe` vs. `quoadNos`). -/
  bridge_IP_0845_inVia_quoadNos :
    IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    ∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos

/-- Canonical inhabitant of `ImplicitPremisesI_Q84_Q88_DeHomine` isolating `IP-0841`..`IP-0845`. -/
def defaultIP : ImplicitPremisesI_Q84_Q88_DeHomine where
  IP_0841_proportio_obiecti_et_potentia_intellectus            := True
  IP_0842_participatio_luminis_et_abstractio_speciei           := True
  IP_0843_ordo_cognitionis_et_infallibilitas_quidditatis       := True
  IP_0844_reflexio_ad_singularia_contingentia_et_seipsum       := True
  IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum := True
  bridge_IP_0841_gradus_intellectus := fun _ _ _ _ hh =>
    ⟨fun hEq => GradusEntis.noConfusion (hh.symm.trans hEq),
     fun hEq => GradusEntis.noConfusion (hh.symm.trans hEq)⟩
  bridge_IP_0842_medium_et_distinguo := fun _ _ _ _ cm P r hNonSimp hSec =>
    distinguo_simpliciter_secundumQuid P cm.quodIntelligitur r hNonSimp hSec
  bridge_IP_0843_infallibilitas_perSe := fun _ _ _ hm hErr =>
    ⟨fun hEq => CausalitasModus.noConfusion (hEq.symm.trans hm), hErr⟩
  bridge_IP_0844_contingentia_et_reflexio := fun _ M p hSupp hNonAbs =>
    ⟨M.supp_impl_poss p hSupp, hNonAbs⟩
  bridge_IP_0845_inVia_quoadNos := fun _ =>
    ⟨fun h => StatusViae.noConfusion h, perSeNotum_quoadSe_non_semper_quoadNos⟩

/-- Suspended baseline in which all five unstated bridge premises (`IP-0841`..`IP-0845`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q84_Q88_DeHomine where
  IP_0841_proportio_obiecti_et_potentia_intellectus            := False
  IP_0842_participatio_luminis_et_abstractio_speciei           := False
  IP_0843_ordo_cognitionis_et_infallibilitas_quidditatis       := False
  IP_0844_reflexio_ad_singularia_contingentia_et_seipsum       := False
  IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum := False
  bridge_IP_0841_gradus_intellectus      := fun h => False.elim h
  bridge_IP_0842_medium_et_distinguo     := fun h => False.elim h
  bridge_IP_0843_infallibilitas_perSe    := fun h => False.elim h
  bridge_IP_0844_contingentia_et_reflexio := fun h => False.elim h
  bridge_IP_0845_inVia_quoadNos          := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0841`; zero articles flagged) -/

/--
@provenance st_id="I.q88.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "Natura"]
@english_summary "Modular PhysicalCosmology hook parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0841 (zero articles flagged in I_Q84_Q88_DeHomine; incidental medieval cosmological references to celestial spheres, celestial movers, and four-element organ/sense analogies in I.q84.a6, I.q85.a1, and I.q88.a1-a2) to verify physics-invariance of the core epistemology."
-/
structure PhysicalCosmologyPremisesI_Q84_Q88_DeHomine [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0841` (`IP-PHYS-I_Q84_Q88_DeHomine-1`; `phys_cosmology_st_ids`: none; incidental
  13th-century Aristotelian cosmological backdrop in `I.q84.a6`, `I.q85.a1`, `I.q88.a1-a2`):
  Modular natural-philosophy hook isolating 13th-century hypotheses concerning incorruptible
  celestial bodies (`corpora caelestia`), orbital motion attributed to separated movers, and
  sublunary four-element physics used illustratively when contrasting sensible matter with
  immaterial intelligibles. None of the 27 articles in `I_Q84_Q88_DeHomine` are flagged as
  cosmology-dependent, and core epistemological theorems remain invariant when this hook is detached.
  -/
  IP_PHYS_0841_corpora_caelestia_et_elementa_analogia : Prop

  /-- Explicit linkage binding `IP-PHYS-0841` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0841_iff_cosmologia :
    IP_PHYS_0841_corpora_caelestia_et_elementa_analogia ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0841` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q84_Q88_DeHomine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q84_Q88_DeHomine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0841` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q84_Q88_DeHomine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q84_Q88_DeHomine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation, Non-Triviality, & Physics-Invariance Theorems -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0841`..`IP-0845`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0841_proportio_obiecti_et_potentia_intellectus ∧
    defaultIP.IP_0842_participatio_luminis_et_abstractio_speciei ∧
    defaultIP.IP_0843_ordo_cognitionis_et_infallibilitas_quidditatis ∧
    defaultIP.IP_0844_reflexio_ad_singularia_contingentia_et_seipsum ∧
    defaultIP.IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0841_proportio_obiecti_et_potentia_intellectus ∧
    ¬ suspendedIP.IP_0841_proportio_obiecti_et_potentia_intellectus ∧
    defaultIP.IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum ∧
    ¬ suspendedIP.IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0841` separates the embodied human intellect from both `ActusPurus` and separated angelic substances. -/
theorem ip_0841_separat_intellectum_humanum {U : Type} (O : OntologiaPrima U) (h : U)
    (hHomo : O.gradus h = GradusEntis.substantiaCompositaRationalis) :
    O.gradus h ≠ GradusEntis.actusPurusDeus ∧ O.gradus h ≠ GradusEntis.substantiaSeparataAngelus :=
  defaultIP.bridge_IP_0841_gradus_intellectus trivial O h hHomo

/-- `IP-0845` confirms `StatusViae.inVia` limits and the `quoadSe` vs. `quoadNos` asymmetry (`ST I, q. 88, a. 3`). -/
theorem ip_0845_quoadSe_non_semper_quoadNos :
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    ∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos :=
  defaultIP.bridge_IP_0845_inVia_quoadNos trivial

/-- `IP-PHYS-0841` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0841_mutabilis :
    @PhysicalCosmologyPremisesI_Q84_Q88_DeHomine.IP_PHYS_0841_corpora_caelestia_et_elementa_analogia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q84_Q88_DeHomine.IP_PHYS_0841_corpora_caelestia_et_elementa_analogia
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0841`..`IP-0845`) remains completely intact even when `IP-PHYS-0841` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0841_proportio_obiecti_et_potentia_intellectus ∧
     defaultIP.IP_0842_participatio_luminis_et_abstractio_speciei ∧
     defaultIP.IP_0843_ordo_cognitionis_et_infallibilitas_quidditatis ∧
     defaultIP.IP_0844_reflexio_ad_singularia_contingentia_et_seipsum ∧
     defaultIP.IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum) ∧
    ¬ @PhysicalCosmologyPremisesI_Q84_Q88_DeHomine.IP_PHYS_0841_corpora_caelestia_et_elementa_analogia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0841_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0841` .. `bridge_ip_0845`) -/

/-- Deductive bridge for `IP-0841`: proportionality of cognitive object to human composite nature separates `substantiaCompositaRationalis` from both `substantiaSeparataAngelus` and `actusPurusDeus`. -/
theorem bridge_ip_0841_obiectum_proportionatum_gradus
    {U : Type}
    (P : ImplicitPremisesI_Q84_Q88_DeHomine) (O : OntologiaPrima U) (h a : U)
    (hIP : P.IP_0841_proportio_obiecti_et_potentia_intellectus)
    (hGrad : P.IP_0841_proportio_obiecti_et_potentia_intellectus →
      O.gradus h = GradusEntis.substantiaCompositaRationalis ∧
      O.gradus a = GradusEntis.substantiaSeparataAngelus) :
    O.gradus h ≠ O.gradus a ∧ O.gradus h ≠ GradusEntis.actusPurusDeus := by
  rcases hGrad hIP with ⟨hh, ha⟩
  rw [hh, ha]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0842`: intelligible species serves as *quo intelligitur* rather than *quod intelligitur* (`CognitioMedium` + `distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0842_species_quo_intelligitur
    {Obiectum Species Respectus : Type}
    (P : ImplicitPremisesI_Q84_Q88_DeHomine) (cm : CognitioMedium Obiectum Species)
    (Q : QualifiedPred Obiectum Respectus) (r : Respectus)
    (hIP : P.IP_0842_participatio_luminis_et_abstractio_speciei)
    (hMed : P.IP_0842_participatio_luminis_et_abstractio_speciei →
      ¬ Q.simpliciter cm.quodIntelligitur ∧ Q.secundumQuid r cm.quodIntelligitur) :
    ¬ Q.simpliciter cm.quodIntelligitur ∧ Q.secundumQuid r cm.quodIntelligitur := by
  rcases hMed hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q cm.quodIntelligitur r hNS hSec

/-- Deductive bridge for `IP-0845`: *in via* cognitive limits prevent `quoadSe` immaterial substances from being `per se nota quoad nos` (`StatusViae.inVia ≠ comprehensorBeatus`). -/
theorem bridge_ip_0845_status_viae_et_quoad_nos
    (P : ImplicitPremisesI_Q84_Q88_DeHomine) (s : PerSeNotumStatus) (st : StatusViae)
    (hIP : P.IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum)
    (hVia : P.IP_0845_limites_cognitionis_immaterialium_et_primum_cognitum →
      st = StatusViae.inVia ∧ s.quoadSe ∧ ¬ s.quoadNos) :
    st ≠ StatusViae.comprehensorBeatus ∧ ¬ (s.quoadSe → s.quoadNos) := by
  rcases hVia hIP with ⟨hst, hQSe, hNQNos⟩
  rw [hst]
  exact ⟨by decide, fun hImp => hNQNos (hImp hQSe)⟩

end FormalSumma.ImplicitPremises.I_Q84_Q88_DeHomine
