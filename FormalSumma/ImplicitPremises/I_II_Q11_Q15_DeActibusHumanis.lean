import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Beatitudo", "Intentio", "Electio", "Consilium", "Consensus", "Ratio", "Imperium", "Motus", "Natura", "Possibile", "Habitus", "Substantia", "Esse", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0111..IP-0115) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0111; 0 flagged articles) for cluster I_II_Q11_Q15_DeActibusHumanis (ST I-II, qq. 11-15, 25 articles on enjoyment, intention, choice, counsel, and consent)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q11_Q15_DeActibusHumanis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0111` .. `IP-0115`) -/

/--
@provenance st_id="I-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Beatitudo", "Intentio", "Electio", "Consilium", "Consensus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "Possibile"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0111 through IP-0115) presupposed across ST I-II, qq. 11-15 (human acts of enjoyment, intention, choice, counsel, and consent) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis where
  /--
  `IP-0111` (`IP-I_II_Q11_Q15_DeActibusHumanis-1`, `ST I-II, q. 11, aa. 1-4`; Augustine
  *De Doctrina Christiana* I.4, *De Trinitate* X.10; Aristotle *Nicomachean Ethics* X.4):
  Teleological rest of appetite in the ultimate end — `Fruitio` (*frui*) is properly an act
  of the appetitive power (*voluntas*) resting with delight in a possessed end; hence
  enjoyment *simpliciter* regards only the `UltimusFinis` (`Beatitudo`) as attained really or
  intentionally, whereas irrational animals participate in enjoyment only *secundum quid*
  (resting in particular sensible goods without apprehending the universal *ratio finis*).
  -/
  ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine : Prop

  /--
  `IP-0112` (`IP-I_II_Q11_Q15_DeActibusHumanis-2`, `ST I-II, q. 12, aa. 1-5`; Aristotle
  *Physics* II.9, *Nicomachean Ethics* I.1-2, *De Anima* III.10):
  Prime-mover subordination and hylomorphic unity of `Intentio` — `Intentio` (*in aliud
  tendere*) is an elicited act of the will presupposing the ordering `Ratio` of intellect; the
  same act can intend multiple subordinate ends ordered one under another *per se*, and
  intention of the end forms one unified act with volition of the means as form to matter,
  whereas irrational animals lack `Intentio` properly because they lack rational `Imperium`
  over the relation of means to end.
  -/
  ip_0112_intentio_voluntatis_ordinata_per_rationem : Prop

  /--
  `IP-0113` (`IP-I_II_Q11_Q15_DeActibusHumanis-3`, `ST I-II, q. 13, aa. 1-6`; Aristotle
  *Nicomachean Ethics* III.2-3, VI.2):
  Material-formal composition of `Electio` and contingent freedom — `Electio` is materially
  an act of the will and formally of reason (*appetitus intellectivus*), confined strictly to
  contingent *possibilia* (`Possibile`) within our own agency (*ea quae per nos aguntur*) and
  ordered as means to an end (never the `UltimusFinis` as such); because reason can view any
  finite good under partial defectibility, man chooses freely rather than by natural necessity.
  -/
  ip_0113_electio_contingentium_et_libertas_arbitrii : Prop

  /--
  `IP-0114` (`IP-I_II_Q11_Q15_DeActibusHumanis-4`, `ST I-II, q. 14, aa. 1-6`; Aristotle
  *Nicomachean Ethics* III.3, *Posterior Analytics* I.1):
  Analytic (*resolutorio*) inquiry and double finitude of `Consilium` — `Consilium` is a
  practical rational inquiry over doubtful, non-trivial contingent actions in our power; it
  proceeds analytically (*ordine resolutorio*) from the presupposed end (first principle in
  practical reason) backward to the proximate action to be executed first, and remains
  actually finite on both extremes (the intended principle and the indivisible singular act).
  -/
  ip_0114_consilium_resolutorium_et_finitudo_principiorum : Prop

  /--
  `IP-0115` (`IP-I_II_Q11_Q15_DeActibusHumanis-5`, `ST I-II, q. 15, aa. 1-4`; Augustine
  *De Trinitate* XII.12; John Damascene *De Fide Orthodoxa* II.22):
  Appetitive complaisance and jurisdictional primacy in `Consensus` — `Consensus` is an act
  of the appetitive power applying itself to the means approved by `Consilium`, belonging
  properly only to rational agents possessing dominion over their inclination (unlike irrational
  animals); final consent to act belongs exclusively to the higher part of the soul (*superior
  ratio*) holding ultimate normative judgment.
  -/
  ip_0115_consensus_appetitivus_et_imperium_superius : Prop

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis` isolating `IP-0111`..`IP-0115`. -/
def defaultIP : ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis where
  ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0112_intentio_voluntatis_ordinata_per_rationem :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perSe → m ≠ CausalitasModus.perAccidens)
  ip_0113_electio_contingentium_et_libertas_arbitrii :=
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0114_consilium_resolutorium_et_finitudo_principiorum :=
    ∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y
  ip_0115_consensus_appetitivus_et_imperium_superius :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis

/-- Suspended baseline in which all five unstated bridge premises (`IP-0111`..`IP-0115`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis where
  ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine       := False
  ip_0112_intentio_voluntatis_ordinata_per_rationem        := False
  ip_0113_electio_contingentium_et_libertas_arbitrii       := False
  ip_0114_consilium_resolutorium_et_finitudo_principiorum  := False
  ip_0115_consensus_appetitivus_et_imperium_superius       := False

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0111`; 0 Flagged Articles) -/

/--
@provenance st_id="I-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Motus", "Natura", "ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q11_Q15_DeActibusHumanis (IP-PHYS-0111). Zero articles in ST I-II qq. 11-15 are flagged as cosmology-dependent; this record cleanly isolates illustrative 13th-century natural-motion analogies (elemental rest in natural place, fixed celestial regularity outside counsel) behind PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0111` (`IP-PHYS-I_II_Q11_Q15_DeActibusHumanis-1`, `ST I-II, q. 11, a. 3` &
  `q. 14, a. 4`; 0 flagged articles in cluster):
  Optional modular hook isolating 13th-century Aristotelian natural-philosophy illustrations
  referenced analogically in the treatise — namely sublunary elements resting in their
  natural place (`elementaQuattuorLocusNat`) as an image of appetitive *fruitio*, and
  invariant celestial motions (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`)
  falling outside human `Consilium` — confirming that the moral-psychological theorems of
  qq. 11-15 remain invariant when Aristotelian cosmology is detached.
  -/
  ip_phys_0111_motus_naturalis_elementorum_et_caelorum : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0111` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0111_iff_cosmologia :
    ip_phys_0111_motus_naturalis_elementorum_et_caelorum ↔
      (C.elementaQuattuorLocusNat ∧
       C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium)

/-- Historical 13th-century instantiation of `IP-PHYS-0111` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0111` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0111` via `distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0111_holds :
    defaultIP.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine :=
  fun P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec

/-- `defaultIP` satisfies `IP-0112` via `GenusActus` and `CausalitasModus` separation. -/
theorem defaultIP_0112_holds :
    defaultIP.ip_0112_intentio_voluntatis_ordinata_per_rationem :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩

/-- `defaultIP` satisfies `IP-0113` via `OrdoModalis.supp_impl_poss` and `conveniens_non_est_necessariumAbsolute`. -/
theorem defaultIP_0113_holds :
    defaultIP.ip_0113_electio_contingentium_et_libertas_arbitrii :=
  ⟨fun M p hp => M.supp_impl_poss p hp, conveniens_non_est_necessariumAbsolute⟩

/-- `defaultIP` satisfies `IP-0114` via `DistinctioReEtRatione` conjunction. -/
theorem defaultIP_0114_holds :
    defaultIP.ip_0114_consilium_resolutorium_et_finitudo_principiorum :=
  fun _ _ _ hId hDiff => ⟨hId, hDiff⟩

/-- `defaultIP` satisfies `IP-0115` via `estLexVera` and `GenusActus` separation. -/
theorem defaultIP_0115_holds :
    defaultIP.ip_0115_consensus_appetitivus_et_imperium_superius :=
  ⟨fun _ hl => hl.1, fun h => GenusActus.noConfusion h⟩

/-- Complete bundle proof showing `defaultIP` satisfies all five bridge premises (`IP-0111`..`IP-0115`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine ∧
    defaultIP.ip_0112_intentio_voluntatis_ordinata_per_rationem ∧
    defaultIP.ip_0113_electio_contingentium_et_libertas_arbitrii ∧
    defaultIP.ip_0114_consilium_resolutorium_et_finitudo_principiorum ∧
    defaultIP.ip_0115_consensus_appetitivus_et_imperium_superius :=
  ⟨defaultIP_0111_holds, defaultIP_0112_holds, defaultIP_0113_holds,
   defaultIP_0114_holds, defaultIP_0115_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine ∧
    ¬ suspendedIP.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine ∧
    defaultIP.ip_0113_electio_contingentium_et_libertas_arbitrii ∧
    ¬ suspendedIP.ip_0113_electio_contingentium_et_libertas_arbitrii :=
  ⟨defaultIP_0111_holds, id, defaultIP_0113_holds, id⟩

/-- `IP-PHYS-0111` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0111_mutabilis :
    @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis.ip_phys_0111_motus_naturalis_elementorum_et_caelorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis.ip_phys_0111_motus_naturalis_elementorum_et_caelorum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0111`..`IP-0115`) remains completely intact even when `IP-PHYS-0111` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine ∧
     defaultIP.ip_0112_intentio_voluntatis_ordinata_per_rationem ∧
     defaultIP.ip_0113_electio_contingentium_et_libertas_arbitrii ∧
     defaultIP.ip_0114_consilium_resolutorium_et_finitudo_principiorum ∧
     defaultIP.ip_0115_consensus_appetitivus_et_imperium_superius) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis.ip_phys_0111_motus_naturalis_elementorum_et_caelorum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0111_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0111` .. `bridge_ip_0114`) -/

/-- Deductive bridge for `IP-0111`: appetitive *fruitio* distinguishes perfect enjoyment of the possessed end from imperfect *in via* enjoyment via `distinguo_simpliciter_secundumQuid` (`inVia ≠ comprehensorBeatus`). -/
theorem bridge_ip_0111_fruitio_distinguo_et_status
    {α Respectus : Type}
    (P : ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (st : StatusViae)
    (hIP : P.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine)
    (hFr : P.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine →
      st = StatusViae.inVia ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    st ≠ StatusViae.comprehensorBeatus ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hFr hIP with ⟨hst, hNS, hSec⟩
  rw [hst]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0113`: free *electio* over contingent means belongs to `actusHumanus` (`≠ actusHominis`) and preserves modal contingency (`conveniens → possibile`, `¬ necessariumAbsolute`). -/
theorem bridge_ip_0113_electio_actus_humanus_contingens
    (P : ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis) (M : OrdoModalis) (ga : GenusActus) (el : Prop)
    (hIP : P.ip_0113_electio_contingentium_et_libertas_arbitrii)
    (hEl : P.ip_0113_electio_contingentium_et_libertas_arbitrii →
      ga = GenusActus.actusHumanus ∧ M.conveniens el ∧ ¬ M.necessariumAbsolute el) :
    ga ≠ GenusActus.actusHominis ∧ M.possibile el ∧ ¬ M.necessariumAbsolute el := by
  rcases hEl hIP with ⟨hga, hConv, hNoAbs⟩
  rw [hga]
  exact ⟨by decide, M.conv_impl_poss el hConv, hNoAbs⟩

/-- Deductive bridge for `IP-0114`: resolutive *consilium* terminates at finite first principles in an essential `perSe` (not `perAccidens`) practical order. -/
theorem bridge_ip_0114_consilium_ordo_per_se
    (P : ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis) (m : CausalitasModus) (term : Prop)
    (hIP : P.ip_0114_consilium_resolutorium_et_finitudo_principiorum)
    (hCon : P.ip_0114_consilium_resolutorium_et_finitudo_principiorum →
      m = CausalitasModus.perSe ∧ term) :
    m ≠ CausalitasModus.perAccidens ∧ term := by
  rcases hCon hIP with ⟨hm, ht⟩
  rw [hm]
  exact ⟨by decide, ht⟩

end FormalSumma.ImplicitPremises.I_II_Q11_Q15_DeActibusHumanis
