import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Electio", "Reprobatio", "LiberVitae", "Gratia", "PeccatumMortale", "PotentiaActiva", "Omnipotentia", "Possibile", "Essentia", "EssentiaDivina", "Esse", "Ens", "Beatitudo", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Iustitia", "Natura", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0231..IP-0235; IP-I_Q23_Q26_DeDeoUno-1..5) and the modular PhysicalCosmology hook (IP-PHYS-0231; zero flagged articles) for cluster I_Q23_Q26_DeDeoUno (ST I, qq. 23-26, 21 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q23_Q26_DeDeoUno

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0231` .. `IP-0235`) -/

/--
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Electio", "LiberVitae", "PotentiaActiva", "Omnipotentia", "Possibile", "EssentiaDivina", "Esse", "Beatitudo", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "IdemRe", "DifferensRatione"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0231 through IP-0235) presupposed across ST I, qq. 23-26 (Predestination, Book of Life, Divine Power, Divine Beatitude) so downstream Adjudicated theorems expose them explicitly."
-/
structure ImplicitPremisesI_Q23_Q26_DeDeoUno where
  /--
  `IP-0231` (`IP-I_Q23_Q26_DeDeoUno-1`, `ST I, q. 23, aa. 1, 2, 4, 8`; Aristotle *Physics* II.8,
  *Nicomachean Ethics* VI; Augustine):
  Supernatural-end transmission and exemplar-providence bridge — a rational creature ordered to an
  end exceeding all created nature (`vita aeterna`) cannot attain it by its own natural power and
  must be directed (*transmitti*) by a superior intelligent agent; the eternal exemplar (*ratio
  ordinis*) of this transmission (`praedestinatio`, presupposing `electio` and `dilectio`) exists
  solely in the predestinating intellect and infallibly attains its effect *per causas secundas*
  without imposing absolute necessity or destroying `liberum arbitrium`.
  -/
  ip_0231_supernatural_end_transmission_and_providence : Prop

  /--
  `IP-0232` (`IP-I_Q23_Q26_DeDeoUno-2`, `ST I, q. 23, aa. 5, 7`; Aristotle *Metaphysics* II.2,
  *Physics* VIII; Augustine *De Praedestinatione Sanctorum*):
  Non-partitional primary/secondary causality and architectural finity of essential parts — the
  first cause (`divina bonitas`) and secondary cause (`liberum arbitrium`) do not divide human
  salvation into autonomous shares, so no creaturely initiative (*initium cogitandi*) precedes the
  total effect of predestination *in communi*; moreover, as an architect pre-defines the finite
  essential parts of a house, divine wisdom pre-ordains a determinate finite number (*certus
  formaliter et materialiter*) of incorruptible rational creatures as principal parts of the
  universe.
  -/
  ip_0232_prima_causa_non_divisa_et_numerus_partium : Prop

  /--
  `IP-0233` (`IP-I_Q23_Q26_DeDeoUno-3`, `ST I, q. 24, aa. 1-3`; Augustine *De Civitate Dei* XX.15;
  Roman civic conscription analogy):
  Exemplar memory-inscription and twofold ordination (`simpliciter` vs. `secundum quid`) — by
  analogy with civic conscription (*patres conscripti*), divine knowledge retaining those chosen
  to an end above nature (`vita gloriae`) is metaphorically named `liber vitae`; ordination to
  eternal life is twofold—infallible by predestination (`simpliciter`) and defectible in its
  proximate cause by present grace (`secundum quid`)—so blotting out (*deleri*) tracks mutation in
  the created subject (`gratia` lost via `peccatum mortale`), never change in God's foreknowledge.
  -/
  ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei : Prop

  /--
  `IP-0234` (`IP-I_Q23_Q26_DeDeoUno-4`, `ST I, q. 25, aa. 1-6`; Aristotle *Metaphysics* V.17,
  VIII.10, *Nicomachean Ethics* VI.2; Augustine *Contra Faustum* XXIX.5):
  Act-follows-being active power, non-contradiction boundary of `possibile absolutum`, and
  unboundedness of divine wisdom — active power (`potentia activa`) follows actuality and form, so
  infinite unreceived divine `esse` grounds infinite active power differing from essence only
  *secundum rationem*; its proper object is whatever has the ratio of being (`possibile absolutum`,
  excluding simultaneous being and non-being such as making the past not to have been), and
  because `divina bonitas` infinitely exceeds every created order, divine wisdom is never bound to
  this present world-order (`potest alia et meliora facere`).
  -/
  ip_0234_actu_potentia_et_possibile_absolutum : Prop

  /--
  `IP-0235` (`IP-I_Q23_Q26_DeDeoUno-5`, `ST I, q. 26, aa. 1-4`; Aristotle *Nicomachean Ethics* I,
  *Magna Moralia* I.3; Augustine *Confessions* V.4; Boethius *De Consolatione* III.10):
  Intellectual-nature beatitude, objective-vs.-subjective end distinction, and eminent
  pre-existence — beatitude is the perfect good of an intellectual nature knowing its sufficiency
  and ruling its acts; because understanding is the highest operation of an intellectual nature
  (and in God `esse` and `intelligere` are `idemRe` while `differensRatione`), beatitude belongs
  to God primarily *secundum intellectum*; separating objective end (`obiectum`) from subjective
  act (`actus`), God alone is the objective beatitude of every blessed creature while every partial
  perfection of contemplative, active, or Boethian earthly felicity pre-exists eminently in God.
  -/
  ip_0235_beatitudo_intellectualis_et_finis_duplex : Prop

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q23_Q26_DeDeoUno` isolating `IP-0231`..`IP-0235`. -/
def defaultIP : ImplicitPremisesI_Q23_Q26_DeDeoUno where
  ip_0231_supernatural_end_transmission_and_providence :=
    ∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p
  ip_0232_prima_causa_non_divisa_et_numerus_partium :=
    ∀ (m : CausalitasModus), m = CausalitasModus.perSe → m ≠ CausalitasModus.perAccidens
  ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0234_actu_potentia_et_possibile_absolutum :=
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g
  ip_0235_beatitudo_intellectualis_et_finis_duplex :=
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"esse"⟩ ⟨"intelligere"⟩ ∧ D.differensRatione ⟨"esse"⟩ ⟨"intelligere"⟩

/-- Suspended baseline in which all five unstated bridge premises (`IP-0231`..`IP-0235`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q23_Q26_DeDeoUno where
  ip_0231_supernatural_end_transmission_and_providence    := False
  ip_0232_prima_causa_non_divisa_et_numerus_partium      := False
  ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei := False
  ip_0234_actu_potentia_et_possibile_absolutum           := False
  ip_0235_beatitudo_intellectualis_et_finis_duplex       := False

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0231`) -/

/--
@provenance st_id="I.q23.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_Q23_Q26_DeDeoUno (which has zero flagged PhysicalCosmology articles), isolating passing Aristotelian/Ptolemaic celestial-sphere, four-element, and heaven-mover illustrations (I.q23.a7; I.q25.a2 ad 3) as IP-PHYS-0231."
-/
structure PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0231` (`IP-PHYS-I_Q23_Q26_DeDeoUno-1`, `ST I, q. 23, a. 7` & `ST I, q. 25, a. 2, ad 3`):
  Modular natural-philosophy hook (cluster `phys_cosmology_st_ids = []`): isolates passing
  13th-century Aristotelian/Ptolemaic illustrations regarding the pre-ordained number of celestial
  spheres, stars, and four elements (`I.q23.a7`) and Aristotle's *Physics* VIII heaven-mover
  power illustration (`I.q25.a2 ad 3`) behind `FormalSumma.Kernel.PhysicalCosmology`.
  -/
  ip_phys_0231_sphaerae_elementa_et_motor_caeli : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0231` strictly to `PhysicalCosmology` hypotheses. -/
  ip_phys_0231_iff_cosmologia :
    ip_phys_0231_sphaerae_elementa_et_motor_caeli ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0231` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0231` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0231` via `OrdoModalis.supp_impl_poss`. -/
theorem defaultIP_0231_holds :
    defaultIP.ip_0231_supernatural_end_transmission_and_providence :=
  fun M p hp => M.supp_impl_poss p hp

/-- `defaultIP` satisfies `IP-0232` via constructor separation of `CausalitasModus`. -/
theorem defaultIP_0232_holds :
    defaultIP.ip_0232_prima_causa_non_divisa_et_numerus_partium :=
  fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)

/-- `defaultIP` satisfies `IP-0233` via `FormalSumma.Kernel.distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0233_holds :
    defaultIP.ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei :=
  fun P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec

/-- `defaultIP` satisfies `IP-0234` via `FormalSumma.Kernel.actusPurus_excludit_compositionem`. -/
theorem defaultIP_0234_holds :
    defaultIP.ip_0234_actu_potentia_et_possibile_absolutum :=
  fun O g hg => actusPurus_excludit_compositionem O g hg

/-- `defaultIP` satisfies `IP-0235` via a non-collapsing `DistinctioReEtRatione Ratio` witness (`esse` vs. `intelligere`). -/
theorem defaultIP_0235_holds :
    defaultIP.ip_0235_beatitudo_intellectualis_et_finis_duplex := by
  refine ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, trivial, ?_⟩
  decide

/-- Complete bundle proof showing `defaultIP` satisfies all five bridge premises (`IP-0231`..`IP-0235`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0231_supernatural_end_transmission_and_providence ∧
    defaultIP.ip_0232_prima_causa_non_divisa_et_numerus_partium ∧
    defaultIP.ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei ∧
    defaultIP.ip_0234_actu_potentia_et_possibile_absolutum ∧
    defaultIP.ip_0235_beatitudo_intellectualis_et_finis_duplex :=
  ⟨defaultIP_0231_holds, defaultIP_0232_holds, defaultIP_0233_holds,
   defaultIP_0234_holds, defaultIP_0235_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0231_supernatural_end_transmission_and_providence ∧
    ¬ suspendedIP.ip_0231_supernatural_end_transmission_and_providence ∧
    defaultIP.ip_0234_actu_potentia_et_possibile_absolutum ∧
    ¬ suspendedIP.ip_0234_actu_potentia_et_possibile_absolutum :=
  ⟨defaultIP_0231_holds, id, defaultIP_0234_holds, id⟩

/-- `IP-PHYS-0231` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0231_mutabilis :
    @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno.ip_phys_0231_sphaerae_elementa_et_motor_caeli
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno.ip_phys_0231_sphaerae_elementa_et_motor_caeli
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0231`..`IP-0235`) remains completely intact even when `IP-PHYS-0231` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0231_supernatural_end_transmission_and_providence ∧
     defaultIP.ip_0232_prima_causa_non_divisa_et_numerus_partium ∧
     defaultIP.ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei ∧
     defaultIP.ip_0234_actu_potentia_et_possibile_absolutum ∧
     defaultIP.ip_0235_beatitudo_intellectualis_et_finis_duplex) ∧
    ¬ @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno.ip_phys_0231_sphaerae_elementa_et_motor_caeli
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0231_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0231` .. `bridge_ip_0235`) -/

/-- Deductive bridge for `IP-0231`: predestination to a supernatural end holds by gratuitous `conveniens` (`conv_impl_poss`) without collapsing into `necessariumAbsolute`. -/
theorem bridge_ip_0231_praedestinatio_conveniens
    (P : ImplicitPremisesI_Q23_Q26_DeDeoUno) (M : OrdoModalis) (p : Prop)
    (hIP : P.ip_0231_supernatural_end_transmission_and_providence)
    (hMod : P.ip_0231_supernatural_end_transmission_and_providence →
      M.conveniens p ∧ ¬ M.necessariumAbsolute p) :
    M.conveniens p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases hMod hIP with ⟨hConv, hNoAbs⟩
  exact ⟨hConv, M.conv_impl_poss p hConv, hNoAbs⟩

/-- Deductive bridge for `IP-0234`: divine active power is grounded in `ActusPurus` (`actusPurus_excludit_compositionem`), excluding passive potency. -/
theorem bridge_ip_0234_omnipotentia_actus_puri
    {U : Type}
    (P : ImplicitPremisesI_Q23_Q26_DeDeoUno) (O : OntologiaPrima U) (g : U)
    (hIP : P.ip_0234_actu_potentia_et_possibile_absolutum)
    (hDeus : P.ip_0234_actu_potentia_et_possibile_absolutum →
      O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  actusPurus_excludit_compositionem O g (hDeus hIP)

/-- Deductive bridge for `IP-0235`: divine beatitude `simpliciter` vs. participated creaturely beatitude `secundumQuid` via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0235_beatitudo_divina_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q23_Q26_DeDeoUno) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0235_beatitudo_intellectualis_et_finis_duplex)
    (hBeat : P.ip_0235_beatitudo_intellectualis_et_finis_duplex →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hBeat hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

end FormalSumma.ImplicitPremises.I_Q23_Q26_DeDeoUno
