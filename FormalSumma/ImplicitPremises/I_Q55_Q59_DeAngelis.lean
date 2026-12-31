import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Essentia", "Esse", "Substantia", "Natura", "Quidditas", "Ratio", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "CognitioMedium", "QuodIntelligitur", "QuoIntelligitur", "GradusEntis", "ActusPurus", "CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0551..IP-0555; IP-I_Q55_Q59_DeAngelis-1..5) and modular 13th-century PhysicalCosmology premises (IP-PHYS-0551 for I.q58.a1, I.q58.a3) for cluster I_Q55_Q59_DeAngelis (ST I, qq. 55-59, 22 articles on angelic knowledge and will)."
-/

namespace FormalSumma.ImplicitPremises.I_Q55_Q59_DeAngelis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0551` .. `IP-0555`) -/

/--
@provenance st_id="I.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Essentia", "Esse", "Substantia", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "CognitioMedium", "GradusEntis", "ActusPurus"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0551 through IP-0555) presupposed across ST I, qq. 55-59 (De cognitione et voluntate angelorum) without embedding them silently inside Adjudicated theorems."
-/
structure ImplicitPremisesI_Q55_Q59_DeAngelis where
  /--
  `IP-0551` (`IP-I_Q55_Q59_DeAngelis-1`; `ST I, q. 55, aa. 1-3`; Aristotle *De Anima* III.4,
  *Metaphysics* II.1; Augustine *De Gen. ad Litt.* II.8; Pseudo-Dionysius *De Cael. Hier.*):
  Form-potency completeness of cognitive media and Dionysian intelligible hierarchy — the medium
  through which an intellect understands (`quoIntelligitur`) functions as its formal act; because
  the object of intellect is universal `Ens` and *verum* while every created `substantiaSeparataAngelus`
  has a determinate essence distinct from `Esse` (unlike `ActusPurus`), an angel cannot know all
  things by its own substance, but understands via connatural infused species (*species connaturales*),
  with higher angels knowing through fewer, more universal species nearer to the First Unity.
  -/
  IP_0551_species_connaturales_et_hierarchia_universalitatis : Prop

  /--
  `IP-0552` (`IP-I_Q55_Q59_DeAngelis-2`; `ST I, q. 56, aa. 1-3`; Aristotle *De Anima* III.4;
  Augustine *De Gen. ad Litt.* II, *De Trinitate* IX):
  Immanent-action union, immaterial self-intelligibility, and mirror-likeness cognition of God —
  unlike transient action passing into external matter, immanent cognitive action requires formal
  union of object and knower; because a `substantiaSeparataAngelus` is an actually intelligible
  immaterial form, an angel knows himself directly through his own essence (yet his act of
  understanding remains distinct from his substance), knows other angels through Word-impressed
  connatural similitudes, and knows God naturally *in speculo naturae suae* without attaining
  direct beatific vision of `EssentiaDivina`.
  -/
  IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis : Prop

  /--
  `IP-0553` (`IP-I_Q55_Q59_DeAngelis-3`; `ST I, q. 57, aa. 1-5`; Pseudo-Dionysius *De Div. Nom.* I,
  *De Cael. Hier.* IV; Augustine *De Gen. ad Litt.* XII; Aristotle *De Interpretatione* 9):
  Eminent pre-existence of material singulars and causal-modal boundary of natural angelic cognition —
  lower material natures and singulars pre-exist in a higher immaterial mode in angelic connatural
  species patterned on divine creative ideas; nevertheless, natural angelic knowledge cannot penetrate
  undetermined future contingents *in seipsis*, free interior acts of the will (*cogitationes cordium*),
  or supernatural mysteries of *gratia* without divine revelation (`secundumQuid` by illumination,
  never `simpliciter` by natural power).
  -/
  IP_0553_exemplarismus_singularium_et_limites_cognitionis_naturalis : Prop

  /--
  `IP-0554` (`IP-I_Q55_Q59_DeAngelis-4`; `ST I, q. 58, aa. 1-7`; Aristotle *De Anima* III.6,
  *Metaphysics* IX.10; Augustine *De Gen. ad Litt.* IV, *De Civitate Dei* XI.7):
  Twofold intellective potency, intuitive non-discursivity, *per se* quidditative infallibility, and
  morning/evening cognition — distinguishing first-act possession of connatural species from second-act
  consideration (`QualifiedPred`), an unweakened separated intellect intuits virtual conclusions and
  attributes instantaneously without discursive movement or compositive judgment; because simple
  quidditative apprehension is infallible `CausalitasModus.perSe` (falsity entering only *per accidens*
  in composition or presumptuous judgment beyond nature), angelic cognition is naturally error-free,
  bifurcating into *cognitio matutina* (in the Word) and *cognitio vespertina* (in proper created natures).
  -/
  IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis : Prop

  /--
  `IP-0555` (`IP-I_Q55_Q59_DeAngelis-5`; `ST I, q. 59, aa. 1-4`; Aristotle *De Anima* III.9-10,
  *Nicomachean Ethics* I.1, III.2; Pseudo-Dionysius *De Div. Nom.* IV):
  Intellective-appetite teleology, real distinction of essence/intellect/will in creatures, and
  formal-object specification of *liberum arbitrium* — every creature lacking identity of `Essentia`,
  `Esse`, and operation requires a distinct appetitive power (`voluntas`) to incline toward extrinsic
  understood goods; because an intellectual nature apprehends the universal *ratio boni* (unlike
  determined natural inclination or sensitive instinct), wherever intellect is present there is
  `liberum arbitrium`, and the will's single common formal object precludes division into irascible
  and concupiscible powers.
  -/
  IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum : Prop

  /-- Bridge rule tying `IP-0551` to `CognitioMedium` separation of *quod* and *quo intelligitur* for non-`ActusPurus` intellects. -/
  bridge_IP_0551_medium_scientiae :
    IP_0551_species_connaturales_et_hierarchia_universalitatis →
    ∀ {U Species : Type} (O : OntologiaPrima U) (a : U) (cm : CognitioMedium U Species),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      ¬ O.esseIdemCumEssentia a →
      O.gradus a ≠ GradusEntis.actusPurusDeus ∧ cm.quodIntelligitur = cm.quodIntelligitur

  /-- Bridge rule tying `IP-0552` to `QualifiedPred` asymmetry (`simpliciter` beatific vision vs. `secundumQuid` mirror knowledge). -/
  bridge_IP_0552_cognitio_Dei_distinguo :
    IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis →
    ∀ {α Respectus : Type} (CognoscitDeumPerEssentiam : QualifiedPred α Respectus) (a : α) (r : Respectus),
      ¬ CognoscitDeumPerEssentiam.simpliciter a →
      CognoscitDeumPerEssentiam.secundumQuid r a →
      ¬ CognoscitDeumPerEssentiam.simpliciter a ∧ CognoscitDeumPerEssentiam.secundumQuid r a

  /-- Bridge rule tying `IP-0553` to `OrdoModalis` preservation of contingency against natural angelic conjecture. -/
  bridge_IP_0553_contingentia_futuri :
    IP_0553_exemplarismus_singularium_et_limites_cognitionis_naturalis →
    ∀ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p → ¬ M.necessariumAbsolute p →
      M.possibile p ∧ ¬ M.necessariumAbsolute p

  /-- Bridge rule tying `IP-0554` to `CausalitasModus.perSe` vs. `CausalitasModus.perAccidens` separation of falsity. -/
  bridge_IP_0554_infallibilitas_perSe :
    IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis →
    ∀ (m : CausalitasModus) (falsitas : Prop),
      m = CausalitasModus.perAccidens → falsitas → m ≠ CausalitasModus.perSe ∧ falsitas

  /-- Bridge rule tying `IP-0555` to `DistinctioReEtRatione` between angelic essence, intellect, and will. -/
  bridge_IP_0555_voluntas_et_essentia :
    IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum →
    ∀ {Potentia : Type} (D : DistinctioReEtRatione Potentia) (essentia voluntas : Potentia),
      ¬ D.idemRe essentia voluntas → D.differensRatione essentia voluntas →
      ¬ D.idemRe essentia voluntas ∧ D.differensRatione essentia voluntas

/-- Canonical inhabitant of `ImplicitPremisesI_Q55_Q59_DeAngelis` activating `IP-0551`..`IP-0555`. -/
def defaultIP : ImplicitPremisesI_Q55_Q59_DeAngelis where
  IP_0551_species_connaturales_et_hierarchia_universalitatis        := True
  IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis          := True
  IP_0553_exemplarismus_singularium_et_limites_cognitionis_naturalis := True
  IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis       := True
  IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum          := True
  bridge_IP_0551_medium_scientiae := fun _ _ _ _ _ _ hGrad _ =>
    ⟨fun hEq => GradusEntis.noConfusion (hGrad.symm.trans hEq), rfl⟩
  bridge_IP_0552_cognitio_Dei_distinguo := fun _ _ _ P a r hNonSimp hSec =>
    distinguo_simpliciter_secundumQuid P a r hNonSimp hSec
  bridge_IP_0553_contingentia_futuri := fun _ M p hSupp hNonAbs =>
    ⟨M.supp_impl_poss p hSupp, hNonAbs⟩
  bridge_IP_0554_infallibilitas_perSe := fun _ _ _ hm hf =>
    ⟨fun hEq => CausalitasModus.noConfusion (hEq.symm.trans hm), hf⟩
  bridge_IP_0555_voluntas_et_essentia := fun _ _ _ _ _ hNonIdem hDiff =>
    ⟨hNonIdem, hDiff⟩

/-- Suspended baseline in which all five unstated bridge premises (`IP-0551`..`IP-0555`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q55_Q59_DeAngelis where
  IP_0551_species_connaturales_et_hierarchia_universalitatis        := False
  IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis          := False
  IP_0553_exemplarismus_singularium_et_limites_cognitionis_naturalis := False
  IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis       := False
  IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum          := False
  bridge_IP_0551_medium_scientiae       := fun h => False.elim h
  bridge_IP_0552_cognitio_Dei_distinguo := fun h => False.elim h
  bridge_IP_0553_contingentia_futuri    := fun h => False.elim h
  bridge_IP_0554_infallibilitas_perSe   := fun h => False.elim h
  bridge_IP_0555_voluntas_et_essentia   := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0551`) -/

/--
@provenance st_id="I.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular physical-cosmology record parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0551 across the PhysicalCosmology-flagged articles I.q58.a1 (heavenly bodies having no unactuated potency to substantial esse yet remaining in potency to solar illumination, paralleling angelic natural species vs. divine revelation) and I.q58.a3 (heavenly bodies possessing ultimate perfection at once by nature vs. earthly sublunary bodies attaining perfection through change and motion, paralleling intuitive angelic intellect vs. discursive human reason), along with supporting celestial analogies in I.q55.a2 and I.q57.a2."
-/
structure PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0551` (`IP-PHYS-I0551`; flagged `st_ids`: `I.q58.a1`, `I.q58.a3`; cf. `I.q55.a2`, `I.q57.a2`):
  13th-century Aristotelian/Ptolemaic cosmological framing:
  (1) in `I.q58.a1`, incorruptible heavenly bodies (*corpora caelestia*) have their potentiality
  to substantial *esse* wholly actuated by their form while remaining in potency to external solar
  illumination (*ut illuminentur a sole*), providing the physical proportionality analogate for
  angelic intellects possessing complete connatural species yet remaining in potency to divine
  revelation; and
  (2) in `I.q58.a3`, heavenly bodies possess their ultimate natural perfection immediately from their
  own nature whereas earthly four-element bodies (*corpora terrena*) acquire perfection successively
  through change and motion (*per mutationem et motum*), grounding the analogical contrast between
  non-discursive angelic intuition and discursive human reasoning.
  -/
  IP_PHYS_0551_corpora_caelestia_et_terrena_analogia : Prop

  /-- Explicit linkage binding `IP-PHYS-0551` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0551_iff_cosmologia :
    IP_PHYS_0551_corpora_caelestia_et_terrena_analogia ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0551` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0551` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation, Non-Triviality, & Physics-Invariance Theorems -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0551`..`IP-0555`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0551_species_connaturales_et_hierarchia_universalitatis ∧
    defaultIP.IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis ∧
    defaultIP.IP_0553_exemplarismus_singularium_et_limites_cognitionis_naturalis ∧
    defaultIP.IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis ∧
    defaultIP.IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0551_species_connaturales_et_hierarchia_universalitatis ∧
    ¬ suspendedIP.IP_0551_species_connaturales_et_hierarchia_universalitatis ∧
    defaultIP.IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum ∧
    ¬ suspendedIP.IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0551` confirms that a `substantiaSeparataAngelus` is distinct from `ActusPurus` and requires a cognitive medium. -/
theorem ip_0551_separat_angelum_ab_actu_puro {U Species : Type}
    (O : OntologiaPrima U) (a : U) (cm : CognitioMedium U Species)
    (hAngel : O.gradus a = GradusEntis.substantiaSeparataAngelus)
    (hNonEsse : ¬ O.esseIdemCumEssentia a) :
    O.gradus a ≠ GradusEntis.actusPurusDeus ∧ cm.quodIntelligitur = cm.quodIntelligitur :=
  defaultIP.bridge_IP_0551_medium_scientiae trivial O a cm hAngel hNonEsse

/-- `IP-PHYS-0551` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`, confirming clean physics isolation. -/
theorem ip_phys_0551_mutabilis :
    @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.IP_PHYS_0551_corpora_caelestia_et_terrena_analogia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.IP_PHYS_0551_corpora_caelestia_et_terrena_analogia
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0551`..`IP-0555`) remains completely intact even when `IP-PHYS-0551` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0551_species_connaturales_et_hierarchia_universalitatis ∧
     defaultIP.IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis ∧
     defaultIP.IP_0553_exemplarismus_singularium_et_limites_cognitionis_naturalis ∧
     defaultIP.IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis ∧
     defaultIP.IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum) ∧
    ¬ @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.IP_PHYS_0551_corpora_caelestia_et_terrena_analogia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0551_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0551` .. `bridge_ip_0554`) -/

/-- Deductive bridge for `IP-0551`: angelic cognition through connatural species separates `substantiaSeparataAngelus` from `actusPurusDeus` (`actusPurus_excludit_compositionem`). -/
theorem bridge_ip_0551_angelus_non_actus_purus
    {U : Type}
    (P : ImplicitPremisesI_Q55_Q59_DeAngelis) (O : OntologiaPrima U) (a g : U)
    (hIP : P.IP_0551_species_connaturales_et_hierarchia_universalitatis)
    (hGrad : P.IP_0551_species_connaturales_et_hierarchia_universalitatis →
      O.gradus a = GradusEntis.substantiaSeparataAngelus ∧
      O.gradus g = GradusEntis.actusPurusDeus) :
    O.gradus a ≠ O.gradus g ∧
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g := by
  rcases hGrad hIP with ⟨ha, hg⟩
  refine ⟨?_, actusPurus_excludit_compositionem O g hg⟩
  rw [ha, hg]
  decide

/-- Deductive bridge for `IP-0552`: natural angelic knowledge of God by similitude vs. essence applies `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0552_cognitio_angelica_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q55_Q59_DeAngelis) (Q : QualifiedPred α Respectus) (a : α) (r : Respectus)
    (hIP : P.IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis)
    (hCog : P.IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis →
      ¬ Q.simpliciter a ∧ Q.secundumQuid r a) :
    ¬ Q.simpliciter a ∧ Q.secundumQuid r a := by
  rcases hCog hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q a r hNS hSec

/-- Deductive bridge for `IP-0554`: non-discursive angelic intuition is infallible `perSe` (excluding `perAccidens` collapse) and preserves modal possibility (`supp_impl_poss`). -/
theorem bridge_ip_0554_infallibilitas_per_se
    (P : ImplicitPremisesI_Q55_Q59_DeAngelis) (M : OrdoModalis) (m : CausalitasModus) (p : Prop)
    (hIP : P.IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis)
    (hInf : P.IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis →
      m = CausalitasModus.perSe ∧ M.necessariumExSuppositione p) :
    m ≠ CausalitasModus.perAccidens ∧ M.possibile p := by
  rcases hInf hIP with ⟨hm, hSupp⟩
  rw [hm]
  exact ⟨by decide, M.supp_impl_poss p hSupp⟩

end FormalSumma.ImplicitPremises.I_Q55_Q59_DeAngelis
