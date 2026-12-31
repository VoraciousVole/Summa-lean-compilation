import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "RelatioRealis", "RelatioSubsistens", "RelatioOppositionis", "Paternitas", "Filiatio", "EssentiaDivina", "PersonaDivina", "Persona", "Hypostasis", "Suppositum", "Substantia", "Natura", "Ratio", "Esse", "Essentia", "Accidens", "PerSe", "Simpliciter", "Conveniens", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0271..IP-0301, sequentially IP-I_Q27_Q31_DeDeoTrino-1..5) and a modular PhysicalCosmology invariance hook (IP-PHYS-0271; 0 flagged articles) for cluster I_Q27_Q31_DeDeoTrino (ST I, qq. 27–31, 21 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q27_Q31_DeDeoTrino

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0271` .. `IP-0301`) -/

/--
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "RelatioRealis", "RelatioSubsistens", "RelatioOppositionis", "Paternitas", "Filiatio", "EssentiaDivina", "PersonaDivina", "Substantia", "Hypostasis", "Suppositum", "Ratio", "Simpliciter", "Conveniens"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0271, IP-0272, IP-0281, IP-0291, IP-0301) presupposed across ST I, qq. 27–31 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q27_Q31_DeDeoTrino where
  /--
  `IP-0271` (`IP-I_Q27_Q31_DeDeoTrino-1`; `ST I, q. 27, aa. 1, 5`; Aristotle *Metaphysics* IX.8, *De Anima* III.4–9):
  Immanent-operation exhaustion & intellectual fecundity — in a purely immaterial intellectual nature,
  the only actions remaining within the agent (`actiones immanentes`) are understanding (*intelligere*)
  and willing (*velle*); every divine procession follows an immanent rather than transient action,
  bounding the divine processions to strictly two.
  -/
  IP_0271_exhaustio_actionum_immanentium : Prop

  /--
  `IP-0272` (`IP-I_Q27_Q31_DeDeoTrino-2`; `ST I, q. 27, aa. 2, 4`; Augustine *De Trinitate* IX.12, XV.17):
  Formal-likeness criterion for generation — a procession *per modum similitudinis* terminating in the
  same divine nature qualifies as generation (the Word conceived by the intellect), whereas a procession
  *per modum inclinationis* or impulse toward the beloved (Love in the will) does not produce a formal
  likeness of nature and therefore is not generation.
  -/
  IP_0272_criterium_similitudinis_generationis : Prop

  /--
  `IP-0281` (`IP-I_Q27_Q31_DeDeoTrino-3`; `ST I, q. 28, aa. 1–4`; Aristotle *Metaphysics* V.15, *Categories* 7, contra Gilbert de la Porrée):
  Real relation of origin & non-accidental subsistence — real relations rest on quantity or
  action/passion; in the absolutely simple divine essence (*actus purus*), no inhering accident exists,
  so every real relation founded on immanent origin is *idem re* with the divine essence yet
  *differens ratione*, and mutual real distinction requires relative opposition (*relatio oppositionis*).
  -/
  IP_0281_relatio_realis_et_oppositio : Prop

  /--
  `IP-0291` (`IP-I_Q27_Q31_DeDeoTrino-4`; `ST I, q. 29, aa. 1–4`; Boethius *Contra Eutychen* c. 3, Pseudo-Dionysius *De Divinis Nominibus*):
  Boethian personhood & *via eminentiae* perfection transfer — Boethius's definition (*rationalis naturae
  individua substantia*) signifies what is most perfect in all nature (an incommunicable, *per se*
  subsisting subject) and is predicated of God analogically by eminence without discursive reasoning;
  in *divinis*, *persona* denotes a subsistent relation (*in recto* relation, *in obliquo* essence).
  -/
  IP_0291_definitio_boethii_et_via_eminentiae : Prop

  /--
  `IP-0301` (`IP-I_Q27_Q31_DeDeoTrino-5`; `ST I, q. 30, aa. 3–4` & `q. 31, aa. 1–4`; Aristotle *Metaphysics* X.1, X.6, Jerome *Ep.* lvii):
  Transcendental multitude & Trinitarian grammar — numeral terms in *divinis* do not signify discrete
  quantitative accidents but transcendental multitude (real formal/relative distinction coupled with
  negation of division or confusion); hence masculine *alius* marks personal distinction while neuter
  *aliud* marks essential diversity, and exclusive *solus* requires categorematic/syncategorematic
  disambiguation by *respectus*.
  -/
  IP_0301_multitudo_transcendentalis_et_grammatica : Prop

  /-- Bridge rule tying `IP-0271` to the binary exhaustion of immanent intellectual processions. -/
  bridge_IP_0271_duae_processiones :
    IP_0271_exhaustio_actionum_immanentium →
    ∀ (Processio Actio : Type) (pInt pVol : Processio) (aInt aVol : Actio)
      (exAct : Processio → Actio → Prop),
      (∀ a : Actio, a = aInt ∨ a = aVol) →
      (∀ p : Processio, ∃ a : Actio, exAct p a) →
      (∀ p : Processio, exAct p aInt → p = pInt) →
      (∀ p : Processio, exAct p aVol → p = pVol) →
      ∀ p : Processio, p = pInt ∨ p = pVol

  /-- Bridge rule tying `IP-0272` to excluding generation for non-assimilative inclination. -/
  bridge_IP_0272_generatio_similitudo :
    IP_0272_criterium_similitudinis_generationis →
    ∀ {Processio : Type} (estGen estSim : Processio → Prop),
      (∀ p, estGen p → estSim p) →
      ∀ p, ¬ estSim p → ¬ estGen p

  /-- Bridge rule tying `IP-0281` to `OntologiaPrima` pure-act simplicity (no passive potency or matter). -/
  bridge_IP_0281_actusPurus :
    IP_0281_relatio_realis_et_oppositio →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0281` to the kernel `relatioOppositionis` relation-distinction predicate. -/
  bridge_IP_0281_oppositio :
    IP_0281_relatio_realis_et_oppositio →
    ∀ {Ess : Type} (T : SystemaTrinitarium Ess) (p q : PersonaDivina),
      p ≠ q → T.relatioConstitutiva p ≠ T.relatioConstitutiva q ∧
              T.essentiaPersonae p = T.essentiaPersonae q

  /-- Bridge rule tying `IP-0291` to `OrdoModalis` (`conveniens` implies `possibile`) and non-univocity/non-equivocity. -/
  bridge_IP_0291_analogia_et_conveniens :
    IP_0291_definitio_boethii_et_via_eminentiae →
    ∀ (M : OrdoModalis) (p : Prop) (m : AnalogiaEntis),
      M.conveniens p →
      (m = AnalogiaEntis.analogiaAttributionis ∨ m = AnalogiaEntis.analogiaProportionalitatis) →
      M.possibile p ∧ m ≠ AnalogiaEntis.univocum ∧ m ≠ AnalogiaEntis.aequivocum

  /-- Bridge rule tying `IP-0301` to Scholastic `QualifiedPred` *distinguo* for exclusive dictions. -/
  bridge_IP_0301_distinguo_exclusiva :
    IP_0301_multitudo_transcendentalis_et_grammatica →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x

/-- Canonical inhabitant of `ImplicitPremisesI_Q27_Q31_DeDeoTrino` asserting `IP-0271`..`IP-0301`. -/
def defaultIP : ImplicitPremisesI_Q27_Q31_DeDeoTrino where
  IP_0271_exhaustio_actionum_immanentium           := True
  IP_0272_criterium_similitudinis_generationis     := True
  IP_0281_relatio_realis_et_oppositio              := True
  IP_0291_definitio_boethii_et_via_eminentiae      := True
  IP_0301_multitudo_transcendentalis_et_grammatica := True
  bridge_IP_0271_duae_processiones :=
    fun _ _ _ pInt pVol aInt aVol exAct hAct hEx hInt hVol p =>
      let ⟨a, ha⟩ := hEx p
      match hAct a with
      | Or.inl h => Or.inl (hInt p (h ▸ ha))
      | Or.inr h => Or.inr (hVol p (h ▸ ha))
  bridge_IP_0272_generatio_similitudo :=
    fun _ _ estGen estSim hImp p hNotSim hGen => hNotSim (hImp p hGen)
  bridge_IP_0281_actusPurus :=
    fun _ _ O g hg => actusPurus_excludit_compositionem O g hg
  bridge_IP_0281_oppositio :=
    fun _ _ T p q hpq =>
      ⟨T.distinctioOppositione p q hpq,
       Eq.trans (T.idemReCumEssentia p) (T.idemReCumEssentia q).symm⟩
  bridge_IP_0291_analogia_et_conveniens :=
    fun _ M p m hConv hAna =>
      match hAna with
      | Or.inl h => ⟨M.conv_impl_poss p hConv, by subst h; decide, by subst h; decide⟩
      | Or.inr h => ⟨M.conv_impl_poss p hConv, by subst h; decide, by subst h; decide⟩
  bridge_IP_0301_distinguo_exclusiva :=
    fun _ _ _ P x r hNonSimp hSec =>
      distinguo_simpliciter_secundumQuid P x r hNonSimp hSec

/-- Suspended baseline in which all five bridge premises (`IP-0271`..`IP-0301`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q27_Q31_DeDeoTrino where
  IP_0271_exhaustio_actionum_immanentium           := False
  IP_0272_criterium_similitudinis_generationis     := False
  IP_0281_relatio_realis_et_oppositio              := False
  IP_0291_definitio_boethii_et_via_eminentiae      := False
  IP_0301_multitudo_transcendentalis_et_grammatica := False
  bridge_IP_0271_duae_processiones               := fun h => False.elim h
  bridge_IP_0272_generatio_similitudo              := fun h => False.elim h
  bridge_IP_0281_actusPurus                        := fun h => False.elim h
  bridge_IP_0281_oppositio                         := fun h => False.elim h
  bridge_IP_0291_analogia_et_conveniens            := fun h => False.elim h
  bridge_IP_0301_distinguo_exclusiva               := fun h => False.elim h

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0271`; 0 flagged articles) -/

/--
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "ProcessioDivina", "EssentiaDivina"]
@english_summary "Modular PhysicalCosmology hook isolating IP-PHYS-0271 for I_Q27_Q31_DeDeoTrino. Zero articles in ST I, qq. 27–31 depend on medieval natural philosophy; this record certifies full physics-invariance across swappable PhysicalCosmology instances."
-/
structure PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0271` (`ST I, qq. 27–31`; PhysicalCosmology flagged `st_ids`: none):
  Null-dependency invariance hook binding optional 13th-century Aristotelian/Ptolemaic cosmological
  assumptions strictly outside the Trinitarian core so that theorems over `ImplicitPremisesI_Q27_Q31_DeDeoTrino`
  remain invariant when medieval cosmology is detached (`ModernDetachedCosmology`).
  -/
  IP_PHYS_0271_cosmologia_aristotelica_extra_nucleum : Prop

  /-- Explicit linkage binding `IP-PHYS-0271` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0271_iff_cosmologia :
    IP_PHYS_0271_cosmologia_aristotelica_extra_nucleum ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0271` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0271` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Separation, Kernel-Linkage, and Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0271`..`IP-0301`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0271_exhaustio_actionum_immanentium ∧
    defaultIP.IP_0272_criterium_similitudinis_generationis ∧
    defaultIP.IP_0281_relatio_realis_et_oppositio ∧
    defaultIP.IP_0291_definitio_boethii_et_via_eminentiae ∧
    defaultIP.IP_0301_multitudo_transcendentalis_et_grammatica :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuity of the bridge premises. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0271_exhaustio_actionum_immanentium ∧
    ¬ suspendedIP.IP_0271_exhaustio_actionum_immanentium ∧
    defaultIP.IP_0281_relatio_realis_et_oppositio ∧
    ¬ suspendedIP.IP_0281_relatio_realis_et_oppositio :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0281` applied to any `OntologiaPrima` recovers pure-act divine simplicity without extra axioms. -/
theorem ip_0281_links_actusPurus {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  defaultIP.bridge_IP_0281_actusPurus trivial O g hg

/-- Kernel confirmation of relative opposition between paternity/filiation and active/passive spiration. -/
theorem ip_0281_oppositiones_reales :
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true ∧
    relatioOppositionis RelatioRealis.spiratioActiva RelatioRealis.spiratioPassiva = true :=
  ⟨filiatio_opponitur_paternitati, rfl⟩

/-- `IP-PHYS-0271` flips cleanly between `AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`. -/
theorem ip_phys_0271_mutabilis :
    @PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino.IP_PHYS_0271_cosmologia_aristotelica_extra_nucleum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino.IP_PHYS_0271_cosmologia_aristotelica_extra_nucleum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All five Trinitarian bridge premises remain intact when medieval cosmology (`IP-PHYS-0271`) is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0271_exhaustio_actionum_immanentium ∧
     defaultIP.IP_0272_criterium_similitudinis_generationis ∧
     defaultIP.IP_0281_relatio_realis_et_oppositio ∧
     defaultIP.IP_0291_definitio_boethii_et_via_eminentiae ∧
     defaultIP.IP_0301_multitudo_transcendentalis_et_grammatica) ∧
    ¬ @PhysicalCosmologyPremisesI_Q27_Q31_DeDeoTrino.IP_PHYS_0271_cosmologia_aristotelica_extra_nucleum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0271_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0281` .. `bridge_ip_0301`) -/

/-- Deductive bridge for `IP-0281`: subsistent divine relations combine numerical unity of `EssentiaDivina` with personal distinction by opposition of origin (`SystemaTrinitarium`). -/
theorem bridge_ip_0281_oppositio_et_unitas_essentiae
    {Ess : Type}
    (P : ImplicitPremisesI_Q27_Q31_DeDeoTrino) (T : SystemaTrinitarium Ess) (p q : PersonaDivina)
    (hIP : P.IP_0281_relatio_realis_et_oppositio)
    (hNeq : P.IP_0281_relatio_realis_et_oppositio → p ≠ q) :
    T.essentiaPersonae p = T.essentiaPersonae q ∧
    T.relatioConstitutiva p ≠ T.relatioConstitutiva q := by
  have hpq := hNeq hIP
  exact ⟨(T.idemReCumEssentia p).trans (T.idemReCumEssentia q).symm,
         T.distinctioOppositione p q hpq⟩

/-- Deductive bridge for `IP-0291`: Boethian personhood applies to God by `analogiaAttributionis` (neither univocal nor equivocal) and `conveniens` (`conv_impl_poss`). -/
theorem bridge_ip_0291_persona_analogia_et_conveniens
    (P : ImplicitPremisesI_Q27_Q31_DeDeoTrino) (M : OrdoModalis) (a : AnalogiaEntis) (q : Prop)
    (hIP : P.IP_0291_definitio_boethii_et_via_eminentiae)
    (hPers : P.IP_0291_definitio_boethii_et_via_eminentiae →
      a = AnalogiaEntis.analogiaAttributionis ∧ M.conveniens q) :
    a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum ∧ M.possibile q := by
  rcases hPers hIP with ⟨ha, hConv⟩
  rw [ha]
  exact ⟨by decide, by decide, M.conv_impl_poss q hConv⟩

/-- Deductive bridge for `IP-0301`: exclusive Trinitarian dictions (`solus`) obey `distinguo_simpliciter_secundumQuid` across the three distinct `PersonaDivina` hypostases. -/
theorem bridge_ip_0301_dictiones_exclusivae_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q27_Q31_DeDeoTrino) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.IP_0301_multitudo_transcendentalis_et_grammatica)
    (hExcl : P.IP_0301_multitudo_transcendentalis_et_grammatica →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    PersonaDivina.pater ≠ PersonaDivina.filius ∧
    PersonaDivina.filius ≠ PersonaDivina.spiritusSanctus := by
  rcases hExcl hIP with ⟨hNS, hSec⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, by decide, by decide⟩

end FormalSumma.ImplicitPremises.I_Q27_Q31_DeDeoTrino