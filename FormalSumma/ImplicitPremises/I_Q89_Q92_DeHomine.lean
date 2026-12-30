import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Esse", "Essentia", "Natura", "Substantia", "Accidens", "Ens", "ActusPurus", "FormaSubstantialis", "MateriaPrima", "Habitus", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "Conveniens", "Sacramentum", "QuodIntelligitur", "QuoIntelligitur", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "GeneratioAequivoca"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0891..IP-0895; IP-I_Q89_Q92_DeHomine-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0891; flagged articles I.q91.a1, I.q91.a2) for cluster I_Q89_Q92_DeHomine (ST I, qq. 89-92, 20 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q89_Q92_DeHomine

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0891` .. `IP-0895`) -/

/--
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Esse", "Natura", "Substantia", "Accidens", "Ens", "ActusPurus", "Habitus", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "Conveniens", "Sacramentum"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0891 through IP-0895) presupposed across ST I, qq. 89-92 (De homine: separated soul's knowledge, creation and production of the soul, production of the first man's body, and production of woman) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesI_Q89_Q92_DeHomine where
  /--
  `IP-0891` (`IP-I_Q89_Q92_DeHomine-1`, `ST I, q. 89, aa. 1-4, 7-8`; Aristotle *De Anima* III.4;
  *Liber de Causis* VIII; Augustine *De Trin.* IX.3, *Gen. ad lit.* II.8, *De Cura pro Mortuis* 13;
  Gregory *Moral.* XII):
  Proportionality of cognitive mode to mode of being (*operatio sequitur esse*) and infused-species
  epistemology of `AnimaSeparata` — nothing acts except insofar as it is actual, so the soul's
  mode of understanding follows its *modus essendi* while its `Natura` remains invariant. Union
  with the body belongs *per se* to the human soul (lowest among intellectual substances, needing
  phantasms for proper distinct cognition), so separation (`StatusViae.animaSeparataBeata`) is
  *praeter naturam* yet admits intellection via divinely infused `species` (`quoIntelligitur`)
  indifferent to local distance: yielding proper knowledge of itself and other separated souls,
  general/confused natural knowledge of angels and natural kinds, and knowledge of singulars only
  as determined by prior knowledge, affection, aptitude, or divine order (excluding natural
  knowledge of current earthly affairs).
  -/
  ip_0891_modus_essendi_et_cognitio_animae_separatae : Prop

  /--
  `IP-0892` (`IP-I_Q89_Q92_DeHomine-2`, `ST I, q. 89, aa. 5-6`; Aristotle *De Anima* III.4,
  *Nicomachean Ethics* II.1, *De Longitudine et Brevitate Vitae* 2):
  Subject-incorruptibility of intellectual `Habitus` and species-vs-mode distinction in act —
  habits of science acquired in this life reside formally and chiefly in the incorruptible passive
  intellect ("the abode of species") and only materially/dispositively in organic sensitive
  powers; because a form corrupts only via a contrary or via corruption of its subject, and
  intelligible quidditative species have neither contraries nor a corruptible subject, the
  intellectual `Habitus` persists after death. Moreover, every act separates into its *species*
  (from the object via the cognitive medium) and its *mode* (from the agent's power and state),
  allowing actual exercise of acquired knowledge in a non-phantasmic mode.
  -/
  ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus : Prop

  /--
  `IP-0893` (`IP-I_Q89_Q92_DeHomine-3`, `ST I, q. 90, aa. 1-4`; Aristotle *Metaphysics* VII.1,
  *De Anima* I.2; Augustine *Gen. ad lit.* VII.24, 29; Origen *Peri Archon* I.7-8):
  Divine simplicity excluding emanation from God's substance, subsistent-form creation *ex nihilo*,
  and concreation of soul with body — because the human soul has passive potency to intellection
  and diverse powers, it cannot be of the substance of `ActusPurus`. Because *fieri* tracks *esse*
  and only subsisting `Substantia` properly has `Esse` (whereas `Accidens` and non-subsistent forms
  are *entis* rather than *ens*), the subsistent rational soul cannot arise from pre-existing
  corporeal or spiritual matter and must be created *ex nihilo* immediately by the First Agent
  (since secondary agents only transmute pre-existing subjects). As substantial form of the body,
  the soul achieves natural perfection only in union with the body and is fittingly (`Conveniens`)
  concreated with it.
  -/
  ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis : Prop

  /--
  `IP-0894` (`IP-I_Q89_Q92_DeHomine-4`, `ST I, q. 91, aa. 1-4`; Aristotle *Metaphysics* VII,
  *De Anima* III.8; Pseudo-Dionysius *De Div. Nom.* V; Augustine *Gen. ad lit.* VI.12, VII.24,
  *De Trin.* III.4, 19):
  Hylomorphic composite causality, divine artistry, and teleological proportion of the human body —
  corporeal forms cannot be produced *per se* apart from the hylomorphic composite, and agents
  must assimilate to their effects; hence immaterial angels cannot educe bodily forms without
  pre-existing seminal ratios, leaving the first human body's formation from non-living matter
  immediately to God. As divine art, God gives the body not maximal impassibility *simpliciter*,
  but the equable sensitive temperament (touch as foundation of the senses, erect stature, hands
  as "organ of organs") best proportioned *secundum se* to intellectual operation.
  -/
  ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis : Prop

  /--
  `IP-0895` (`IP-I_Q89_Q92_DeHomine-5`, `ST I, q. 92, aa. 1-4`; Aristotle *Nicomachean Ethics*
  VIII.12, *De Gener. Animal.* IV.2; Eph. 5:32; Gen. 2:22-24; Acts 17:26):
  Teleological sex differentiation, determinate generative matter, and moral-sacramental
  fittingness (`Conveniens` / `Sacramentum`) — in beings ordered to a vital operation nobler than
  generation (intellectual life), active and passive generative principles are fittingly separated
  into male and female united for generation and lifelong domestic society, distinguishing
  *secundum quid* individual generation from *simpliciter* universal nature. Natural human
  generation requires determinate seminal matter, so producing woman from man's rib belongs
  immediately to God as Author of nature, signifying both social equality/order (distinct from
  servile subjection) and the `Sacramentum` of the Church originating from Christ's side.
  -/
  ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum : Prop

  /-- Bridge rule tying `IP-0891` to `CognitioMedium` (`quodIntelligitur`/`quoIntelligitur`) and `QualifiedPred` (`simpliciter` vs. `secundumQuid`). -/
  bridge_ip_0891_cognitio_et_distinguo :
    ip_0891_modus_essendi_et_cognitio_animae_separatae →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (StatusViae.animaSeparataBeata ≠ StatusViae.inVia)

  /-- Bridge rule tying `IP-0892` to `CausalitasModus` separation (`perSe` vs. `perAccidens`) and `DistinctioReEtRatione`. -/
  bridge_ip_0892_habitus_et_modus :
    ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ (D : DistinctioReEtRatione Ratio) (rSpec rMod : Ratio),
      D.idemRe rSpec rMod → D.differensRatione rSpec rMod →
      D.idemRe rSpec rMod ∧ D.differensRatione rSpec rMod)

  /-- Bridge rule tying `IP-0893` to `OntologiaPrima` separation of `actusPurusDeus` from `substantiaCompositaRationalis` and `accidensInhaerens`. -/
  bridge_ip_0893_actusPurus_vs_anima :
    ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis →
    ∀ {U : Type} (O : OntologiaPrima U) (g s : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.gradus s = GradusEntis.substantiaCompositaRationalis →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ O.gradus s ≠ GradusEntis.actusPurusDeus

  /-- Bridge rule tying `IP-0894` to `OrdoModalis` non-collapse between `conveniens` and `necessariumAbsolute`. -/
  bridge_ip_0894_dispositio_conveniens :
    ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis →
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p

  /-- Bridge rule tying `IP-0895` to `AnalogiaEntis` and `OrdoModalis` fittingness of sacramental signification. -/
  bridge_ip_0895_conveniens_et_sacramentum :
    ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum →
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q89_Q92_DeHomine` isolating `IP-0891`..`IP-0895`. -/
def defaultIP : ImplicitPremisesI_Q89_Q92_DeHomine where
  ip_0891_modus_essendi_et_cognitio_animae_separatae :=
    StatusViae.animaSeparataBeata ≠ StatusViae.inVia ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"speciesActus"⟩ ⟨"modusActus"⟩ ∧
      D.differensRatione ⟨"speciesActus"⟩ ⟨"modusActus"⟩)
  ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis :=
    ∀ {U : Type} (O : OntologiaPrima U) (g s : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.gradus s = GradusEntis.substantiaCompositaRationalis →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ O.gradus s ≠ GradusEntis.actusPurusDeus
  ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis :=
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p
  ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  bridge_ip_0891_cognitio_et_distinguo := fun h => ⟨h.2, h.1⟩
  bridge_ip_0892_habitus_et_modus := fun h =>
    ⟨h.1, fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩
  bridge_ip_0893_actusPurus_vs_anima := fun h => h
  bridge_ip_0894_dispositio_conveniens := fun h => h
  bridge_ip_0895_conveniens_et_sacramentum := fun h => h

/-- Suspended baseline in which all five unstated bridge premises (`IP-0891`..`IP-0895`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q89_Q92_DeHomine where
  ip_0891_modus_essendi_et_cognitio_animae_separatae             := False
  ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus      := False
  ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis    := False
  ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis := False
  ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum   := False
  bridge_ip_0891_cognitio_et_distinguo   := False.elim
  bridge_ip_0892_habitus_et_modus        := False.elim
  bridge_ip_0893_actusPurus_vs_anima     := False.elim
  bridge_ip_0894_dispositio_conveniens := False.elim
  bridge_ip_0895_conveniens_et_sacramentum := False.elim

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0891`) -/

/--
@provenance st_id="I.q91.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "GeneratioAequivoca", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q89_Q92_DeHomine (flagged articles: I.q91.a1, I.q91.a2), isolating 13th-century Aristotelian/Ptolemaic four-element temperament physics, impassible quintessence celestial spheres, celestial-motion universal causality, and spontaneous generation of imperfect animals behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_Q89_Q92_DeHomine [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0891` (`IP-PHYS-I_Q89_Q92_DeHomine-1`, `ST I, q. 91, a. 1` [flagged], `ST I, q. 91, a. 2`
  [flagged]; cf. `I.q89.a1` light-body natural place, `I.q92.a1` spontaneous generation & south-wind
  influence):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical hypotheses:
  (1) Four-element sublunary composition (`elementaQuattuorLocusNat`, `I.q91.a1`) wherein earth and
  water predominate by quantity while fire (heat) and air (humor) predominate by active power,
  contrasted with the impassible fifth-essence heavenly body (`corpusCaelesteIncorruptibile`,
  `I.q91.a1 ad 2`) that cannot enter materially into mixed earthly bodies;
  (2) Celestial orbital motion (`motusOrbiumCaelestium`, `I.q91.a2 obj. 3 & ad 3`, `Phys.` II.26
  *homo et sol generant hominem*) as the first universal physical cause of natural corporeal
  transmutation; and
  (3) Spontaneous generation from putrefaction (`generatioAequivocaPossibilis`, `I.q91.a2 obj. 2 & ad 2`,
  `I.q92.a1`), holding that active celestial virtue suffices to generate imperfect animals without
  seed (though never perfect animals or the first human body).
  Core metaphysical, psychological, and theological theses (`IP-0891`..`IP-0895`) remain completely
  invariant when these cosmological hypotheses are detached.
  -/
  ip_phys_0891_elementa_caelestia_et_generatio_aequivoca : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0891` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0891_iff_cosmologia :
    ip_phys_0891_elementa_caelestia_et_generatio_aequivoca ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat ∧
       C.generatioAequivocaPossibilis)

/-- Historical 13th-century instantiation of `IP-PHYS-0891` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0891` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.generatioAequivocaPossibilis ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0891` via `StatusViae` separation and `distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0891_holds :
    defaultIP.ip_0891_modus_essendi_et_cognitio_animae_separatae :=
  ⟨fun h => StatusViae.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- `defaultIP` satisfies `IP-0892` via `CausalitasModus` separation and `DistinctioReEtRatione`. -/
theorem defaultIP_0892_holds :
    defaultIP.ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus :=
  ⟨by decide, ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, by decide⟩⟩

/-- `defaultIP` satisfies `IP-0893` via `actusPurus_excludit_compositionem` and `GradusEntis` separation. -/
theorem defaultIP_0893_holds :
    defaultIP.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis := by
  intro U O g s hg hs
  have hAct := actusPurus_excludit_compositionem O g hg
  refine ⟨hAct.1, hAct.2.1, ?_⟩
  intro hEq
  exact GradusEntis.noConfusion (hs.symm.trans hEq)

/-- `defaultIP` satisfies `IP-0894` via `OrdoModalis.conv_impl_poss`. -/
theorem defaultIP_0894_holds :
    defaultIP.ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis :=
  fun M p hp => M.conv_impl_poss p hp

/-- `defaultIP` satisfies `IP-0895` via `AnalogiaEntis` separation and `conveniens_non_est_necessariumAbsolute`. -/
theorem defaultIP_0895_holds :
    defaultIP.ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum :=
  ⟨by decide, conveniens_non_est_necessariumAbsolute⟩

/-- Complete bundle proof showing `defaultIP` satisfies all five bridge premises (`IP-0891`..`IP-0895`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0891_modus_essendi_et_cognitio_animae_separatae ∧
    defaultIP.ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus ∧
    defaultIP.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis ∧
    defaultIP.ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis ∧
    defaultIP.ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum :=
  ⟨defaultIP_0891_holds, defaultIP_0892_holds, defaultIP_0893_holds,
   defaultIP_0894_holds, defaultIP_0895_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0891_modus_essendi_et_cognitio_animae_separatae ∧
    ¬ suspendedIP.ip_0891_modus_essendi_et_cognitio_animae_separatae ∧
    defaultIP.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis ∧
    ¬ suspendedIP.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis :=
  ⟨defaultIP_0891_holds, id, defaultIP_0893_holds, id⟩

/-- `IP-PHYS-0891` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0891_mutabilis :
    @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine.ip_phys_0891_elementa_caelestia_et_generatio_aequivoca
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine.ip_phys_0891_elementa_caelestia_et_generatio_aequivoca
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0891`..`IP-0895`) remains completely intact even when `IP-PHYS-0891` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0891_modus_essendi_et_cognitio_animae_separatae ∧
     defaultIP.ip_0892_habitus_incorruptibilis_et_species_vs_modus_actus ∧
     defaultIP.ip_0893_creatio_ex_nihilo_et_concreatio_animae_subsistentis ∧
     defaultIP.ip_0894_causalitas_compositi_et_dispositio_teleologica_corporis ∧
     defaultIP.ip_0895_distinctio_sexuum_materia_determinata_et_sacramentum) ∧
    ¬ @PhysicalCosmologyPremisesI_Q89_Q92_DeHomine.ip_phys_0891_elementa_caelestia_et_generatio_aequivoca
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0891_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_Q89_Q92_DeHomine
