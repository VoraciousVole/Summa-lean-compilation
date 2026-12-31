import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Perfectio", "ActusPurus", "IpsumEsseSubsistens", "Similitudo", "AnalogiaEntis", "Ens", "Bonum", "CausaFinalis", "Participatio", "Infinitus", "CausalitasModus", "PerEssentiam", "PerPraesentiam", "PerPotentiam", "LocusNaturalis", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0041..IP-0045) and a modular PhysicalCosmology hook (IP-PHYS-0041; zero articles flagged in this cluster) for I_Q04_Q08_DeDeoUno (ST I, qq. 4-8, 21 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q04_Q08_DeDeoUno

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0041` .. `IP-0045`) -/

/--
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Perfectio", "ActusPurus", "IpsumEsseSubsistens", "Similitudo", "AnalogiaEntis", "Ens", "Bonum", "CausaFinalis", "Participatio", "Infinitus", "CausalitasModus", "PerEssentiam", "PerPraesentiam", "PerPotentiam"]
@english_summary "Record isolating the five unstated metaphysical bridge premises (IP-0041 through IP-0045) presupposed across ST I, qq. 4-8 (divine perfection, likeness, transcendental goodness, divine goodness, infinity, and omnipresence) without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q04_Q08_DeDeoUno where
  /--
  `IP-0041` (`ST I, q. 4, a. 1-2`, Aristotle *Metaphysics* V.16, IX.8, XII.7; Pseudo-Dionysius *De Divinis Nominibus* V.4):
  *Perfectio sequitur actualitatem* and virtual plenitude of *esse* — a thing is perfect insofar as
  it is in act and free of passive potency; since *ipsum esse subsistens* holds the whole perfection
  of being without limiting reception, all created perfections pre-exist in God eminently.
  -/
  IP_0041_perfectio_sequitur_actualitatem : Prop

  /--
  `IP-0042` (`ST I, q. 4, a. 3` & `q. 6, a. 1-2`, Aristotle *Physics* III.3; Pseudo-Dionysius *DN* IX.6):
  Causal likeness principle (*omne agens agit sibi simile*) — every efficient agent produces a
  likeness of its own form in its effect, univocally within a shared genus/species or analogically
  for a universal non-univocal agent, and proper likeness is predicated non-reciprocally from
  creature (effect) to God (exemplar/agent).
  -/
  IP_0042_omne_agens_agit_sibi_simile : Prop

  /--
  `IP-0043` (`ST I, q. 5, a. 1-4`, Aristotle *Nicomachean Ethics* I.1, *Physics* II.3, *Metaphysics* V.2):
  Convertibility of transcendentals and primacy of final causality — *bonum* is *quod omnia
  appetunt*, really identical with *ens* and distinct only *ratione* (inverting *simpliciter* and
  *secundum quid* between substantial *esse* and ultimate perfection); the final cause is *prima in
  intentione* and *ultima in executione*, hence first in the order of causality.
  -/
  IP_0043_convertibilitas_boni_et_primatus_finis : Prop

  /--
  `IP-0044` (`ST I, q. 6, a. 3-4` & `q. 7, a. 1-2`, *Liber de Causis* prop. 16; Avicenna; Augustine *De Trin.* VIII.3):
  Act-limitation by potency (*actus non limitatur nisi per potentiam*) and participation — every
  form or act of being received in a distinct limiting potency is finite and good only by
  participation, whereas unreceived subsistent *esse* is intrinsically infinite in essence
  (*simpliciter*) and essentially good.
  -/
  IP_0044_actus_non_limitatur_nisi_per_potentiam : Prop

  /--
  `IP-0045` (`ST I, q. 7, a. 3-4` & `q. 8, a. 1-3`, Aristotle *Physics* III.5-7; *Metaph.* XI.10; Peter Lombard *Sent.* I, d. 37):
  Determinate finitude of created magnitude/multitude and causal contact principle — every actually
  existing created magnitude or multitude is bounded by determinate species and number (excluding
  actual infinity both *per se* and *per accidens*), and every efficient agent must be immediately
  joined to its effect (*agens simul cum passo*), grounding God's intimate presence in all things
  by essence, presence, and power as continuous conserver of their *esse*.
  -/
  IP_0045_finitudo_creata_et_agens_simul_cum_passo : Prop

  /-- Bridge rule tying `IP-0041` to the kernel `OntologiaPrima` `actusPurusDeus` contract. -/
  bridge_IP_0041_actusPurus :
    IP_0041_perfectio_sequitur_actualitatem →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0042` strictly to non-univocal, non-equivocal `AnalogiaEntis`. -/
  bridge_IP_0042_analogia :
    IP_0042_omne_agens_agit_sibi_simile →
    ∀ (a : AnalogiaEntis),
      (a = AnalogiaEntis.analogiaAttributionis ∨ a = AnalogiaEntis.analogiaProportionalitatis) →
      a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum

  /-- Bridge rule tying `IP-0043` to real identity with conceptual distinction (`idemRe`, `differensRatione`). -/
  bridge_IP_0043_transcendentalia :
    IP_0043_convertibilitas_boni_et_primatus_finis →
    ∀ (D : DistinctioReEtRatione Ratio) (rEns rBonum : Ratio),
      D.idemRe rEns rBonum → D.differensRatione rEns rBonum →
      D.idemRe rEns rBonum ∧ D.differensRatione rEns rBonum

  /-- Bridge rule tying `IP-0044` to `simpliciter` vs `secundumQuid` qualification separation. -/
  bridge_IP_0044_participatio :
    IP_0044_actus_non_limitatur_nisi_per_potentiam →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0045` to modal impossibility of actually infinite created orders (both `perSe` and `perAccidens`). -/
  bridge_IP_0045_finitudo_modalis :
    IP_0045_finitudo_creata_et_agens_simul_cum_passo →
    ∀ (M : OrdoModalis) (p : CausalitasModus → Prop),
      (∀ m, ¬ M.possibile (p m)) →
      ¬ M.possibile (p CausalitasModus.perSe) ∧ ¬ M.possibile (p CausalitasModus.perAccidens)

/-- Canonical inhabitant of `ImplicitPremisesI_Q04_Q08_DeDeoUno` activating `IP-0041`..`IP-0045`. -/
def defaultIP : ImplicitPremisesI_Q04_Q08_DeDeoUno where
  IP_0041_perfectio_sequitur_actualitatem          := True
  IP_0042_omne_agens_agit_sibi_simile              := True
  IP_0043_convertibilitas_boni_et_primatus_finis   := True
  IP_0044_actus_non_limitatur_nisi_per_potentiam   := True
  IP_0045_finitudo_creata_et_agens_simul_cum_passo := True
  bridge_IP_0041_actusPurus := fun _ _ O g hg =>
    actusPurus_excludit_compositionem O g hg
  bridge_IP_0042_analogia := fun _ a ha => by
    cases ha with
    | inl h => subst h; exact ⟨by decide, by decide⟩
    | inr h => subst h; exact ⟨by decide, by decide⟩
  bridge_IP_0043_transcendentalia := fun _ _ _ _ hId hDiff => ⟨hId, hDiff⟩
  bridge_IP_0044_participatio := fun _ _ _ _ _ _ hNS hS =>
    distinguo_simpliciter_secundumQuid _ _ _ hNS hS
  bridge_IP_0045_finitudo_modalis := fun _ _ _ hNo =>
    ⟨hNo CausalitasModus.perSe, hNo CausalitasModus.perAccidens⟩

/-- Suspended baseline in which all five bridge premises (`IP-0041`..`IP-0045`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q04_Q08_DeDeoUno where
  IP_0041_perfectio_sequitur_actualitatem          := False
  IP_0042_omne_agens_agit_sibi_simile              := False
  IP_0043_convertibilitas_boni_et_primatus_finis   := False
  IP_0044_actus_non_limitatur_nisi_per_potentiam   := False
  IP_0045_finitudo_creata_et_agens_simul_cum_passo := False
  bridge_IP_0041_actusPurus       := fun h => False.elim h
  bridge_IP_0042_analogia         := fun h => False.elim h
  bridge_IP_0043_transcendentalia := fun h => False.elim h
  bridge_IP_0044_participatio     := fun h => False.elim h
  bridge_IP_0045_finitudo_modalis := fun h => False.elim h

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0041`; zero articles flagged in cluster) -/

/--
@provenance st_id="I.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Magnitudo", "Locus"]
@english_summary "Modular PhysicalCosmology isolation hook (IP-PHYS-0041) for I_Q04_Q08_DeDeoUno. Zero articles in ST I, qq. 4-8 are flagged as PhysicalCosmology-dependent; this hook exists solely to verify invariance of qq. 4-8 core metaphysics against medieval natural-place and celestial-body hypotheses (e.g., incidental framing in I.q7.a3 and I.q8.a2)."
-/
structure PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0041` (non-blocking modular hook; flagged `st_id`s: none; incidental medieval backdrop in
  `I.q7.a3` and `I.q8.a2`):
  Aristotelian natural-place and finite celestial-sphere framing optionally coupled to the swappable
  `PhysicalCosmology` typeclass to certify that core theorems on divine perfection, goodness,
  infinity, and omnipresence remain intact when detached.
  -/
  IP_PHYS_0041_locus_naturalis_et_orbis_finitus : Prop

  /-- Explicit equivalence binding `IP-PHYS-0041` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0041_iff_cosmologia :
    IP_PHYS_0041_locus_naturalis_et_orbis_finitus ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0041` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0041` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation & Physics-Invariance Helper Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0041`..`IP-0045`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0041_perfectio_sequitur_actualitatem ∧
    defaultIP.IP_0042_omne_agens_agit_sibi_simile ∧
    defaultIP.IP_0043_convertibilitas_boni_et_primatus_finis ∧
    defaultIP.IP_0044_actus_non_limitatur_nisi_per_potentiam ∧
    defaultIP.IP_0045_finitudo_creata_et_agens_simul_cum_passo :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuity of the bridge premises. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0041_perfectio_sequitur_actualitatem ∧
    ¬ suspendedIP.IP_0041_perfectio_sequitur_actualitatem ∧
    defaultIP.IP_0045_finitudo_creata_et_agens_simul_cum_passo ∧
    ¬ suspendedIP.IP_0045_finitudo_creata_et_agens_simul_cum_passo :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0041` applied to any `OntologiaPrima` yields the core `ActusPurus` simplicity properties. -/
theorem ip_0041_links_actusPurus {U : Type} (O : OntologiaPrima U) (g : U)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  defaultIP.bridge_IP_0041_actusPurus trivial O g hg

/-- `IP-PHYS-0041` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0041_mutabilis :
    @PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno.IP_PHYS_0041_locus_naturalis_et_orbis_finitus
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno.IP_PHYS_0041_locus_naturalis_et_orbis_finitus
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- All core `IP-0041`..`IP-0045` premises remain intact when medieval `PhysicalCosmology` is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0041_perfectio_sequitur_actualitatem ∧
     defaultIP.IP_0042_omne_agens_agit_sibi_simile ∧
     defaultIP.IP_0043_convertibilitas_boni_et_primatus_finis ∧
     defaultIP.IP_0044_actus_non_limitatur_nisi_per_potentiam ∧
     defaultIP.IP_0045_finitudo_creata_et_agens_simul_cum_passo) ∧
    ¬ @PhysicalCosmologyPremisesI_Q04_Q08_DeDeoUno.IP_PHYS_0041_locus_naturalis_et_orbis_finitus
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0041_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0041` .. `bridge_ip_0044`) -/

/-- Deductive bridge for `IP-0041`: perfection following actuality yields divine `esse = essentia` and excludes passive potency and prime matter (`actusPurus_excludit_compositionem`). -/
theorem bridge_ip_0041_perfectio_actus_puri
    {U : Type}
    (P : ImplicitPremisesI_Q04_Q08_DeDeoUno) (O : OntologiaPrima U) (g : U)
    (hIP : P.IP_0041_perfectio_sequitur_actualitatem)
    (hDeus : P.IP_0041_perfectio_sequitur_actualitatem →
      O.gradus g = GradusEntis.actusPurusDeus) :
    O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g :=
  actusPurus_excludit_compositionem O g (hDeus hIP)

/-- Deductive bridge for `IP-0042`: agent-to-effect likeness between God and creatures holds by `analogiaAttributionis`, excluding univocity and equivocity. -/
theorem bridge_ip_0042_analogia_similitudinis
    (P : ImplicitPremisesI_Q04_Q08_DeDeoUno) (a : AnalogiaEntis)
    (hIP : P.IP_0042_omne_agens_agit_sibi_simile)
    (hAna : P.IP_0042_omne_agens_agit_sibi_simile → a = AnalogiaEntis.analogiaAttributionis) :
    a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum := by
  rw [hAna hIP]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0044`: limitation of act by receiving potency enforces `distinguo_simpliciter_secundumQuid` on creaturely vs. divine infinity. -/
theorem bridge_ip_0044_infinitudo_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q04_Q08_DeDeoUno) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.IP_0044_actus_non_limitatur_nisi_per_potentiam)
    (hQual : P.IP_0044_actus_non_limitatur_nisi_per_potentiam →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hQual hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

end FormalSumma.ImplicitPremises.I_Q04_Q08_DeDeoUno
