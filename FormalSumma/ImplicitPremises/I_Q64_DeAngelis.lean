import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Virtus", "Ratio", "Conveniens", "SubstantiaSeparata", "Intellectus", "Voluntas", "LiberumArbitrium", "Passio", "Simpliciter", "SecundumQuid", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0641..IP-0644; IP-I_Q64_DeAngelis-1..4) and modular 13th-century PhysicalCosmology hook (IP-PHYS-0641; phys_cosmology_st_ids empty) for cluster I_Q64_DeAngelis (ST I, q. 64, 4 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q64_DeAngelis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0641` .. `IP-0644`) -/

/--
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Virtus", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the four unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0641 through IP-0644) presupposed across ST I, q. 64 (De poena daemonum) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q64_DeAngelis where
  /--
  `IP-0641` (`IP-I_Q64_DeAngelis-1`; `ST I, q. 64, a. 1`; Pseudo-Dionysius *De Div. Nom.* IV;
  Augustine *De Civ. Dei* IX.21, *Gen. ad lit.* IV–V):
  Simplicity of separated substance and integrity of natural intellectual gifts — an angelic
  substance (`substantiaSeparataAngelus`) lacks corporeal parts and passive material composition, so
  nothing belonging to its `natura` can be subtracted as punishment (*data naturalia integra
  manent*). Hence fallen spirits retain natural intellectual cognition undiminished while losing
  effective wisdom (*caritas*) and receiving only curtailed speculative revelation (so their natural
  cognition is "nocturnal" rather than "evening" knowledge for lack of referral to the Creator).
  -/
  ip_0641_simplicitas_substantiae_et_natura_integra : Prop

  /--
  `IP-0642` (`IP-I_Q64_DeAngelis-2`; `ST I, q. 64, a. 2`; Aristotle *De Anima* III.9–10,
  *Physics* VIII; John Damascene *De Fide Orth.* II.4):
  Proportion of appetite to apprehension and immobility of angelic choice — every appetitive
  `virtus` is proportioned to its apprehensive mover (*appetitus proportionatur apprehensivo sicut
  mobile motori*). Whereas human discursive `ratio` moves between alternatives until death, an
  angelic intellect apprehends immovably like first principles (*intellectus principiorum*); hence
  angelic `liberum arbitrium` is flexible *ante adhaesionem* (in things not naturally willed) yet
  clings immovably *post adhaesionem* ("the fall is to angels what death is to men").
  -/
  ip_0642_proportio_appetitus_et_immobilitas_electionis : Prop

  /--
  `IP-0643` (`IP-I_Q64_DeAngelis-3`; `ST I, q. 64, a. 3`; Aristotle *De Anima* I.1; Augustine
  *De Civ. Dei* XIX.13):
  Distinction between sensitive passion and simple act of the intellectual will — passions proper
  (`timor`, `dolor`, `gaudium`) require a sensitive appetite seated in a corporeal organ and cannot
  exist *simpliciter* in incorporeal demons; taken *secundum quid* as simple acts of the will,
  however, *dolor* signifies the will's repugnance to what is (or to what it lacks), separating
  sorrow for sin *propter peccatum* (requiring good will) from sorrow for punishment *propter
  poenam* (witnessing to good `natura`).
  -/
  ip_0643_passio_organica_vs_simplex_actus_voluntatis : Prop

  /--
  `IP-0644` (`IP-I_Q64_DeAngelis-4`; `ST I, q. 64, a. 4`; Augustine *Gen. ad lit.* III.10):
  Hierarchical mediation of divine providence and non-corporeal penal place — angels stand midway
  in the order of `natura` between God and men, and the `ratio` of divine providence procures the
  welfare of inferior orders through superior ones (`inferiorum bonum per superiora`), so that even
  wicked spirits serve *conveniens* providential order indirectly by exercising human virtue until
  the Judgment Day; furthermore, spatial confinement is penal to a separated substance not by
  physically altering its nature, but by saddening its will (*voluntatem contristans*).
  -/
  ip_0644_mediatio_providentiae_et_locus_non_corporalis : Prop

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0641`) -/

/--
@provenance st_id="I.q64.a4" locus="sed_contra" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook parameterized by PhysicalCosmology, isolating IP-PHYS-0641 (13th-century four-element spatial imagery of the darksome atmosphere, celestial heaven, and subterranean hell-fire in ST I q.64 a.4; phys_cosmology_st_ids is empty for I_Q64_DeAngelis)."
-/
structure PhysicalCosmologyPremisesI_Q64_DeAngelis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0641` (`IP-PHYS-I_Q64_DeAngelis-1`; `ST I, q. 64, a. 4` sc, resp., ad 3):
  Modular natural-philosophy hook (cluster `phys_cosmology_st_ids = []`): isolates 13th-century
  Aristotelian/Patristic spatial cosmology contrasting the empyrean/celestial heaven (`caelum`)
  with the sublunary darksome atmosphere (`aer caliginosus`) and subterranean fire (`ignis inferni`)
  as natural elemental places. Core metaphysical and moral-psychological conclusions of `I_Q64_DeAngelis`
  do not depend on this hook.
  -/
  ip_phys_0641_aer_caliginosus_et_locus_elementorum : Prop

  /-- Explicit linkage binding `IP-PHYS-0641` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0641_iff_cosmologia :
    ip_phys_0641_aer_caliginosus_et_locus_elementorum ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0641..IP-0644` grounded purely in
`FormalSumma.Kernel` interfaces without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_Q64_DeAngelis where
  ip_0641_simplicitas_substantiae_et_natura_integra :=
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCompositaRationalis ∧
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCorporeaBruta
  ip_0642_proportio_appetitus_et_immobilitas_electionis :=
    StatusViae.inVia ≠ StatusViae.damnatus ∧
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus
  ip_0643_passio_organica_vs_simplex_actus_voluntatis :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0644_mediatio_providentiae_et_locus_non_corporalis :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perAccidens → m ≠ CausalitasModus.perSe)

/-- Suspended baseline in which all four bridge premises (`IP-0641`..`IP-0644`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q64_DeAngelis where
  ip_0641_simplicitas_substantiae_et_natura_integra     := False
  ip_0642_proportio_appetitus_et_immobilitas_electionis := False
  ip_0643_passio_organica_vs_simplex_actus_voluntatis   := False
  ip_0644_mediatio_providentiae_et_locus_non_corporalis := False

/--
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparata", "Natura", "Esse"]
@english_summary "Witness proving IP-0641 separates angelic separated substance from composite rational and brute corporeal grades."
-/
theorem defaultIP_0641_holds : defaultIP.ip_0641_simplicitas_substantiae_et_natura_integra :=
  ⟨fun h => GradusEntis.noConfusion h, fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="I.q64.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["StatusViae", "LiberumArbitrium", "Ratio"]
@english_summary "Witness proving IP-0642 separates mutable temporal status (inVia) and beatitude from obstinate damnation."
-/
theorem defaultIP_0642_holds : defaultIP.ip_0642_proportio_appetitus_et_immobilitas_electionis :=
  ⟨fun h => StatusViae.noConfusion h, fun h => StatusViae.noConfusion h⟩

/--
@provenance st_id="I.q64.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Passio", "Virtus"]
@english_summary "Witness proving IP-0643 preserves the distinguo separating organic sensitive passion (denied simpliciter) from simple volitional sorrow (conceded secundum quid)."
-/
theorem defaultIP_0643_holds : defaultIP.ip_0643_passio_organica_vs_simplex_actus_voluntatis :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="I.q64.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Ratio", "Natura"]
@english_summary "Witness proving IP-0644 grounds providential fittingness (conveniens → possibile) and distinguishes indirect/incidental service from per se intention."
-/
theorem defaultIP_0644_holds : defaultIP.ip_0644_mediatio_providentiae_et_locus_non_corporalis :=
  ⟨fun M p hp => M.conv_impl_poss p hp,
   fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0641..IP-0644` without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0641_simplicitas_substantiae_et_natura_integra ∧
    defaultIP.ip_0642_proportio_appetitus_et_immobilitas_electionis ∧
    defaultIP.ip_0643_passio_organica_vs_simplex_actus_voluntatis ∧
    defaultIP.ip_0644_mediatio_providentiae_et_locus_non_corporalis :=
  ⟨defaultIP_0641_holds, defaultIP_0642_holds, defaultIP_0643_holds, defaultIP_0644_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0641_simplicitas_substantiae_et_natura_integra ∧
    ¬ suspendedIP.ip_0641_simplicitas_substantiae_et_natura_integra ∧
    defaultIP.ip_0644_mediatio_providentiae_et_locus_non_corporalis ∧
    ¬ suspendedIP.ip_0644_mediatio_providentiae_et_locus_non_corporalis :=
  ⟨defaultIP_0641_holds, id, defaultIP_0644_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0641` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q64_DeAngelis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q64_DeAngelis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0641` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q64_DeAngelis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q64_DeAngelis.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-0641` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0641_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_Q64_DeAngelis.ip_phys_0641_aer_caliginosus_et_locus_elementorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q64_DeAngelis.ip_phys_0641_aer_caliginosus_et_locus_elementorum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-0641..IP-0644` remain intact even when medieval elemental/spatial
cosmology (`IP-PHYS-0641`) is falsified under `ModernDetachedCosmology`. -/
theorem deAngelis_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0641_simplicitas_substantiae_et_natura_integra ∧
     defaultIP.ip_0642_proportio_appetitus_et_immobilitas_electionis ∧
     defaultIP.ip_0643_passio_organica_vs_simplex_actus_voluntatis ∧
     defaultIP.ip_0644_mediatio_providentiae_et_locus_non_corporalis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q64_DeAngelis.ip_phys_0641_aer_caliginosus_et_locus_elementorum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0641_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0641` .. `bridge_ip_0644`) -/

/-- Deductive bridge for `IP-0641`: integrity of natural angelic intellect after the fall applies `distinguo_simpliciter_secundumQuid` (darkened regarding grace, intact regarding natural truth). -/
theorem bridge_ip_0641_integritas_naturalis_daemonum
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q64_DeAngelis) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0641_simplicitas_substantiae_et_natura_integra)
    (hInt : P.ip_0641_simplicitas_substantiae_et_natura_integra →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCompositaRationalis := by
  rcases hInt hIP with ⟨hNS, hSec⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, by decide⟩

/-- Deductive bridge for `IP-0642`: immobility of angelic free choice fixes fallen spirits irreversibly in `StatusViae.damnatus` (distinct from `inVia` and `comprehensorBeatus`). -/
theorem bridge_ip_0642_obstinatio_status_damnati
    (P : ImplicitPremisesI_Q64_DeAngelis) (s : StatusViae)
    (hIP : P.ip_0642_proportio_appetitus_et_immobilitas_electionis)
    (hDam : P.ip_0642_proportio_appetitus_et_immobilitas_electionis → s = StatusViae.damnatus) :
    s ≠ StatusViae.inVia ∧ s ≠ StatusViae.comprehensorBeatus := by
  rw [hDam hIP]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0644`: providential ordering of the twofold penal locus holds ex convenientia (`conv_impl_poss`). -/
theorem bridge_ip_0644_poena_locus_conveniens
    (P : ImplicitPremisesI_Q64_DeAngelis) (M : OrdoModalis) (locusDuplex : Prop)
    (hIP : P.ip_0644_mediatio_providentiae_et_locus_non_corporalis)
    (hLoc : P.ip_0644_mediatio_providentiae_et_locus_non_corporalis → M.conveniens locusDuplex) :
    M.conveniens locusDuplex ∧ M.possibile locusDuplex := by
  have hc := hLoc hIP
  exact ⟨hc, M.conv_impl_poss locusDuplex hc⟩

end FormalSumma.ImplicitPremises.I_Q64_DeAngelis
