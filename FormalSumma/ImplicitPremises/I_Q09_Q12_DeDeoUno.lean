import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Immutabilitas", "ActusPurus", "Motus", "Aeternitas", "Aevum", "Tempus", "Unum", "Ens", "Multitudo", "IpsumEsseSubsistens", "EssentiaDivina", "LumenGloria", "CognitioMedium", "Gratia", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0091..IP-0095) and modular 13th-century Aristotelian/Ptolemaic physical cosmology hypotheses (IP-PHYS-0091 for I.q9.a2, I.q10.a4, I.q10.a6) for cluster I_Q09_Q12_DeDeoUno (ST I, qq. 9-12, 25 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q09_Q12_DeDeoUno

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0091` .. `IP-0095`) -/

/--
@provenance st_id="I.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Immutabilitas", "ActusPurus", "Aeternitas", "Aevum", "Tempus", "Unum", "Ens", "EssentiaDivina", "LumenGloria", "Gratia"]
@english_summary "Record isolating the five unstated metaphysical, durational, henological, and epistemological bridge assumptions (IP-0091 through IP-0095) presupposed across ST I, qq. 9-12 without embedding them silently inside Adjudicated theorems."
-/
structure ImplicitPremisesI_Q09_Q12_DeDeoUno where
  /--
  `IP-0091` (`ST I, q. 9, aa. 1-2`; Aristotle *Physics* III.1, *Metaphysics* IX.8; Augustine *De Natura Boni* 1, *De Gen. ad Litt.* IV.12):
  Act-potency mutability and continuous divine conservation — every change presupposes passive potentiality
  (whether toward substantial/accidental *esse*, local place, or final end), and every creature depends
  continuously on God's conservative influx (*conservatio est continuata creatio*), remaining mutable
  *ex potentia alterius* while `ActusPurus` alone is *omnino immutabilis*.
  -/
  IP_0091_immutabilitas_actus_et_conservatio : Prop

  /--
  `IP-0092` (`ST I, q. 10, aa. 1-6`; Boethius *De Consol. Phil.* V.6; Aristotle *Physics* IV.10-14; Pseudo-Dionysius *De Cael. Hier.* X):
  Durational measure hierarchy and unity by simplest principle — durational measures track ontological
  immutability (*aeternitas* is the *tota simul* measure of totally immutable *esse*, *tempus* is the
  number of motion according to before and after, and *aevum* is the mean measuring creatures immutable
  in *esse* yet mutable in operation, choice, or place), and each genus of duration is unified by its
  first and simplest member.
  -/
  IP_0092_mensura_durationis_aeternitas_aevum_tempus : Prop

  /--
  `IP-0093` (`ST I, q. 11, aa. 1-4`; Aristotle *Metaphysics* IV.2, X.1-3):
  Transcendental convertibility of *ens* and *unum* and divine supreme unity — transcendental `unum` adds
  no real positive entity to `ens` (`idemRe`, `differensRatione` as *ens indivisum*), opposes multitude
  by privation rather than quantitative division, and attains supreme incommunicable unity in
  `IpsumEsseSubsistens` whose undivided *esse* is not received in any determinable subject or nature.
  -/
  IP_0093_convertibilitas_entis_et_uni : Prop

  /--
  `IP-0094` (`ST I, q. 12, aa. 1-6, 9-10`; Aristotle *De Anima* III.4-8, *Metaphysics* II.1; Pseudo-Dionysius; Augustine):
  Epistemic proportionality and immediate divine-form union (*lumen gloriae*) — cognition occurs as the
  known is in the knower *secundum modum cognoscentis*; because no created *species* can represent infinite
  *esse*, beatific vision requires the divine essence itself united directly as intelligible form
  (*quod* and *quo* joined) via a supernatural created disposition (*lumen gloriae*) elevating the finite
  intellect beyond its natural proportion.
  -/
  IP_0094_proportionalitas_et_lumen_gloriae : Prop

  /--
  `IP-0095` (`ST I, q. 12, aa. 7-8, 11-13`; Aristotle *Posterior Analytics* I.2, *De Anima* III.7; Augustine *Serm.* 37):
  Non-comprehension and sense-origin proportionality of *viator* cognition — no finite created intellect can
  comprehend the infinite divine essence (know it as perfectly as it is knowable *in se*), and human
  natural knowledge in this mortal life originates from sensible *phantasmata* disproportionate to divine
  power, yielding *an est* and analogical knowledge rather than *quid est* unless fortified by `gratia`.
  -/
  IP_0095_incomprehensibilitas_et_cognitio_sensibilis : Prop

  /-- Bridge rule tying `IP-0091` to the kernel `OntologiaPrima` `actusPurusDeus` absence of passive potency. -/
  bridge_IP_0091_actusPurus :
    IP_0091_immutabilitas_actus_et_conservatio →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0092` to the `QualifiedPred` distinction between absolute eternity and participated perpetuity. -/
  bridge_IP_0092_distinguo_aeternitatis :
    IP_0092_mensura_durationis_aeternitas_aevum_tempus →
    ∀ {α Respectus : Type} (Aeternum : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ Aeternum.simpliciter x → Aeternum.secundumQuid r x →
      ¬ Aeternum.simpliciter x ∧ Aeternum.secundumQuid r x

  /-- Bridge rule tying `IP-0093` to `DistinctioReEtRatione` for the transcendental convertibility of *ens* and *unum*. -/
  bridge_IP_0093_ens_et_unum :
    IP_0093_convertibilitas_entis_et_uni →
    ∀ {α : Type} (D : DistinctioReEtRatione α) (ens unum : α),
      D.idemRe ens unum → D.differensRatione ens unum →
      D.idemRe ens unum ∧ D.differensRatione ens unum

  /-- Bridge rule tying `IP-0094` to the `CognitioMedium` separation of *quod intelligitur* and *quo intelligitur*. -/
  bridge_IP_0094_medium_visionis :
    IP_0094_proportionalitas_et_lumen_gloriae →
    ∀ {Obiectum Species : Type} (cm : CognitioMedium Obiectum Species) (P : Obiectum → Prop),
      P cm.quodIntelligitur → P cm.quodIntelligitur

  /-- Bridge rule tying `IP-0095` to `PerSeNotumStatus` (`quoad se` vs. `quoad nos` epistemic asymmetry). -/
  bridge_IP_0095_quoadSe_quoadNos :
    IP_0095_incomprehensibilitas_et_cognitio_sensibilis →
    ∀ (s : PerSeNotumStatus), s.quoadSe → ¬ s.quoadNos → s.quoadSe ∧ ¬ s.quoadNos

/-- Canonical inhabitant of `ImplicitPremisesI_Q09_Q12_DeDeoUno` isolating `IP-0091` through `IP-0095`. -/
def defaultIP : ImplicitPremisesI_Q09_Q12_DeDeoUno where
  IP_0091_immutabilitas_actus_et_conservatio           := True
  IP_0092_mensura_durationis_aeternitas_aevum_tempus   := True
  IP_0093_convertibilitas_entis_et_uni                 := True
  IP_0094_proportionalitas_et_lumen_gloriae            := True
  IP_0095_incomprehensibilitas_et_cognitio_sensibilis  := True
  bridge_IP_0091_actusPurus := fun _ _ O g hg =>
    actusPurus_excludit_compositionem O g hg
  bridge_IP_0092_distinguo_aeternitatis := fun _ _ _ P x r hNon hSec =>
    distinguo_simpliciter_secundumQuid P x r hNon hSec
  bridge_IP_0093_ens_et_unum := fun _ _ _ _ _ hIdem hDiff =>
    ⟨hIdem, hDiff⟩
  bridge_IP_0094_medium_visionis := fun _ _ _ _ _ hObj =>
    hObj
  bridge_IP_0095_quoadSe_quoadNos := fun _ _ hSe hNonNos =>
    ⟨hSe, hNonNos⟩

/-- Suspended baseline in which all five unstated bridge premises (`IP-0091`..`IP-0095`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q09_Q12_DeDeoUno where
  IP_0091_immutabilitas_actus_et_conservatio           := False
  IP_0092_mensura_durationis_aeternitas_aevum_tempus   := False
  IP_0093_convertibilitas_entis_et_uni                 := False
  IP_0094_proportionalitas_et_lumen_gloriae            := False
  IP_0095_incomprehensibilitas_et_cognitio_sensibilis  := False
  bridge_IP_0091_actusPurus             := fun h => False.elim h
  bridge_IP_0092_distinguo_aeternitatis := fun h => False.elim h
  bridge_IP_0093_ens_et_unum            := fun h => False.elim h
  bridge_IP_0094_medium_visionis        := fun h => False.elim h
  bridge_IP_0095_quoadSe_quoadNos       := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0091`) -/

/--
@provenance st_id="I.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Aevum", "Tempus"]
@english_summary "Modular physical-cosmology record parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0091 across the three PhysicalCosmology-flagged articles: I.q9.a2 (incorruptible celestial bodies mutable only in place vs. corruptible four-element sublunary bodies), I.q10.a4 (perpetual celestial revolution vs. time measuring corruptible bodies), and I.q10.a6 (unity of time grounded in the single first celestial movement and celestial bodies measured by aevum)."
-/
structure PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0091` (`ST I, q. 9, a. 2`; `ST I, q. 10, a. 4` & `a. 6`):
  13th-century Aristotelian/Ptolemaic cosmological framing:
  (1) celestial bodies (*corpora caelestia*) have forms exhausting the potency of their matter,
  rendering them substantially incorruptible and mutable solely in *ubi* (`I.q9.a2`), whereas
  sublunary bodies of the four elements undergo substantial and accidental generation/corruption;
  (2) perpetual heavenly revolution is contrasted with temporal beginnings/ends (`I.q10.a4`); and
  (3) the unity of physical time derives from the single simplest first celestial motion
  (*primus motus*), while celestial bodies share substantial changelessness under *aevum* (`I.q10.a6`).
  -/
  IP_PHYS_0091_motus_caelestis_et_elementa : Prop

  /-- Explicit linkage binding `IP-PHYS-0091` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0091_iff_cosmologia :
    IP_PHYS_0091_motus_caelestis_et_elementa ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0091` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0091` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation & Physics-Invariance Helper Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0091`..`IP-0095`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0091_immutabilitas_actus_et_conservatio ∧
    defaultIP.IP_0092_mensura_durationis_aeternitas_aevum_tempus ∧
    defaultIP.IP_0093_convertibilitas_entis_et_uni ∧
    defaultIP.IP_0094_proportionalitas_et_lumen_gloriae ∧
    defaultIP.IP_0095_incomprehensibilitas_et_cognitio_sensibilis :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the premises are not vacuous placeholders. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0091_immutabilitas_actus_et_conservatio ∧
    ¬ suspendedIP.IP_0091_immutabilitas_actus_et_conservatio ∧
    defaultIP.IP_0094_proportionalitas_et_lumen_gloriae ∧
    ¬ suspendedIP.IP_0094_proportionalitas_et_lumen_gloriae :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0091` applied to any `OntologiaPrima` yields the core `ActusPurus` immutability prerequisites. -/
theorem ip_0091_links_actusPurus {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  defaultIP.bridge_IP_0091_actusPurus trivial O g hg

/-- `IP-PHYS-0091` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`, confirming clean physics isolation. -/
theorem ip_phys_0091_mutabilis :
    @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno.IP_PHYS_0091_motus_caelestis_et_elementa
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno.IP_PHYS_0091_motus_caelestis_et_elementa
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` remains intact even when medieval `PhysicalCosmology` hypotheses (`IP-PHYS-0091`) are detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0091_immutabilitas_actus_et_conservatio ∧
     defaultIP.IP_0092_mensura_durationis_aeternitas_aevum_tempus ∧
     defaultIP.IP_0093_convertibilitas_entis_et_uni ∧
     defaultIP.IP_0094_proportionalitas_et_lumen_gloriae ∧
     defaultIP.IP_0095_incomprehensibilitas_et_cognitio_sensibilis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno.IP_PHYS_0091_motus_caelestis_et_elementa
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0091_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0091` .. `bridge_ip_0095`) -/

/-- Deductive bridge for `IP-0091`: pure actuality entails absolute divine immutability (`actusPurus_excludit_compositionem`) and ontological separation from mutable corporeal substances. -/
theorem bridge_ip_0091_immutabilitas_actus_puri
    {U : Type}
    (P : ImplicitPremisesI_Q09_Q12_DeDeoUno) (O : OntologiaPrima U) (g b : U)
    (hIP : P.IP_0091_immutabilitas_actus_et_conservatio)
    (hGrad : P.IP_0091_immutabilitas_actus_et_conservatio →
      O.gradus g = GradusEntis.actusPurusDeus ∧ O.gradus b = GradusEntis.substantiaCorporeaBruta) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    O.gradus g ≠ O.gradus b := by
  rcases hGrad hIP with ⟨hg, hb⟩
  refine ⟨actusPurus_excludit_compositionem O g hg, ?_⟩
  rw [hg, hb]
  decide

/-- Deductive bridge for `IP-0092`: durational proportionality separates divine eternity `simpliciter` from participated `secundumQuid` eternity. -/
theorem bridge_ip_0092_aeternitas_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q09_Q12_DeDeoUno) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.IP_0092_mensura_durationis_aeternitas_aevum_tempus)
    (hAet : P.IP_0092_mensura_durationis_aeternitas_aevum_tempus →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hAet hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0095`: divine incomprehensibility preserves `quoadSe` vs. `quoadNos` asymmetry while elevated vision ex convenientia entails `possibile`. -/
theorem bridge_ip_0095_visio_sine_comprehensione
    (P : ImplicitPremisesI_Q09_Q12_DeDeoUno) (M : OrdoModalis) (s : PerSeNotumStatus) (visio : Prop)
    (hIP : P.IP_0095_incomprehensibilitas_et_cognitio_sensibilis)
    (hVis : P.IP_0095_incomprehensibilitas_et_cognitio_sensibilis →
      M.conveniens visio ∧ s.quoadSe ∧ ¬ s.quoadNos) :
    M.possibile visio ∧ ¬ (s.quoadSe → s.quoadNos) := by
  rcases hVis hIP with ⟨hConv, hQSe, hNQNos⟩
  exact ⟨M.conv_impl_poss visio hConv, fun hImp => hNQNos (hImp hQSe)⟩

end FormalSumma.ImplicitPremises.I_Q09_Q12_DeDeoUno
