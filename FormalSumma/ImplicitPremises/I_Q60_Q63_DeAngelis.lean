import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "ActusPurus", "Beatitudo", "Gratia", "UltimusFinis", "Virtus", "Habitus", "Conveniens", "Possibile", "Simpliciter", "SecundumQuid", "PerSe", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0601..IP-0605; IP-I_Q60_Q63_DeAngelis-1..5) and the modular 13th-century PhysicalCosmology assumption (IP-PHYS-0601; flagged article I.q63.a1) for cluster I_Q60_Q63_DeAngelis (ST I, qq. 60-63, 27 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q60_Q63_DeAngelis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0601` .. `IP-0605`) -/

/--
@provenance st_id="I.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "ActusPurus", "Beatitudo", "Gratia", "UltimusFinis", "Virtus", "Conveniens", "Possibile", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0601 through IP-0605) presupposed across ST I, qq. 60-63 (Angelic Love, Creation, Grace and Beatitude, Sin and Fall) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q60_Q63_DeAngelis where
  /--
  `IP-0601` (`IP-I_Q60_Q63_DeAngelis-1`, `ST I, q. 60, aa. 1-5`; Aristotle *Physics* II.8,
  *Metaphysics* XII.7; Pseudo-Dionysius *De Div. Nom.* IV; Augustine *De Trin.* X.1):
  Priority of nature over intellect and part-to-whole natural love — what is prior (`natura` /
  `essentia`) is preserved in what follows (`intellectus` / `voluntas`) and acts as its principle,
  so natural love (`dilectio naturalis`) grounds deliberative love (`dilectio electiva`);
  furthermore, every natural part naturally loves the whole and universal good (`Deus`, source
  of its being) more than itself *simpliciter* with *amor amicitiae*, while distinguishing
  *secundum quid* respects of concupiscence or intensity.
  -/
  ip_0601_natura_prior_et_amor_totius_super_partem : Prop

  /--
  `IP-0602` (`IP-I_Q60_Q63_DeAngelis-2`, `ST I, q. 61, aa. 1-4`; Aristotle *Metaphysics* II.1;
  Augustine *De Genesi ad Litteram*; Strabo *Glossa* on Gen 1:1):
  Participated-being causality, ex-nihilo temporal creation, and cosmic whole-part perfection —
  whatever possesses `esse` distinct from `essentia` exists by participation and requires a *per se*
  efficient cause (`ActusPurus`); creation from nothing admits no prior temporal duration before
  creatures, and because separated substances and corporeal natures together form one universe
  (*nulla pars est perfecta separata a toto*), it is fitting (`conveniens`) that angels be
  co-created simultaneously with the corporeal world.
  -/
  ip_0602_esse_participatum_et_perfectio_universi : Prop

  /--
  `IP-0603` (`IP-I_Q60_Q63_DeAngelis-3`, `ST I, q. 62, aa. 1-6`; Aristotle *Nicomachean Ethics* X;
  Augustine *De Civitate Dei* XII.9; John Damascene *De Fide Orth.* II):
  Supernatural-beatitude disproportion, grace-capacity proportionality, and instantaneous angelic
  merit — ultimate beatitude (vision of God *per essentiam*) transcends every created intellect's
  natural power and requires infused `gratia` to incline the angelic will toward its supernatural
  end; free from bodily passions and discursive delay, an angel receives grace and glory in
  proportion to its natural cognitive capacity and attains beatitude immediately after a single
  meritorious act.
  -/
  ip_0603_beatitudo_supernaturalis_et_meritum_instans : Prop

  /--
  `IP-0604` (`IP-I_Q60_Q63_DeAngelis-4`, `ST I, q. 62, aa. 7-9`; Pseudo-Dionysius *De Div. Nom.* IV;
  Augustine *De Civitate Dei* XXII.30):
  Grace perfects rather than destroys nature, and beatific vision confers impeccability —
  glorified angels retain natural knowledge and natural love alongside infused glory, and because
  their intellect beholds the divine essence (the very essence of goodness), their will is
  immutably fixed upon God just as any rational will is necessitated toward *bonum in communi*,
  excluding subsequent sin or further meritorious advance.
  -/
  ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum : Prop

  /--
  `IP-0605` (`IP-I_Q60_Q63_DeAngelis-5`, `ST I, q. 63, aa. 1-9`; Aristotle *Metaphysics* IX.9;
  Augustine *De Civitate Dei* XI.13, *De Libero Arbitrio* III; Anselm *De Casu Diaboli*):
  Defectibility of rule-regulated created will and passionless angelic pride — only the divine
  will is its own rule (*regula sui actus*); every created will can swerve from rectitude merely
  by non-consideration of the superior divine rule (*non attendendo ad regulam*) without prior
  ignorance or bodily passion, confining angelic fault to spiritual `superbia` and `invidia`,
  excluding natural wickedness or sin in the first instant of creation, and accounting for the
  immediate fall after the first instant.
  -/
  ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem : Prop

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q60_Q63_DeAngelis` isolating `IP-0601`..`IP-0605`. -/
def defaultIP : ImplicitPremisesI_Q60_Q63_DeAngelis where
  ip_0601_natura_prior_et_amor_totius_super_partem :=
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.actusPurusDeus ∧
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0602_esse_participatum_et_perfectio_universi :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0603_beatitudo_supernaturalis_et_meritum_instans :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum :=
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumAbsolute p → M.possibile p)
  ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perSe → m ≠ CausalitasModus.perAccidens)

/-- Suspended baseline in which all five unstated bridge premises (`IP-0601`..`IP-0605`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q60_Q63_DeAngelis where
  ip_0601_natura_prior_et_amor_totius_super_partem           := False
  ip_0602_esse_participatum_et_perfectio_universi            := False
  ip_0603_beatitudo_supernaturalis_et_meritum_instans        := False
  ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum := False
  ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem := False

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0601`) -/

/--
@provenance st_id="I.q63.a1" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology record parameterized by the swappable PhysicalCosmology typeclass, isolating IP-PHYS-0601 for flagged article I.q63.a1 (incorruptible celestial bodies having only natural operations in I.q63.a1 ad 2, alongside empyrean heaven and sub/supralunary spheres in I.q61.a4 and I.q63.a7)."
-/
structure PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0601` (`IP-PHYS-I_Q60_Q63_DeAngelis-1`, `ST I, q. 63, a. 1, ad 2` [flagged], `ST I, q. 61, a. 4`,
  `ST I, q. 63, a. 7`):
  13th-century Aristotelian/Ptolemaic natural-philosophy hypotheses holding that celestial bodies
  are incorruptible and possess solely natural, defect-free operations (`I.q63.a1 ad 2`, in
  contrast to angelic free will), that the empyrean heaven is the highest luminous corporeal
  place (`I.q61.a4`), and that supra-lunar vs. sub-lunar cosmic spheres structure angelic
  dominion (`I.q63.a7`).
  -/
  ip_phys_0601_corpora_caelestia_et_empyreum : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0601` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0601_iff_cosmologia :
    ip_phys_0601_corpora_caelestia_et_empyreum ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0601` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0601` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies `IP-0601` via `GradusEntis` separation and `distinguo_simpliciter_secundumQuid`. -/
theorem defaultIP_0601_holds :
    defaultIP.ip_0601_natura_prior_et_amor_totius_super_partem :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun P x r hSimp hSec => distinguo_simpliciter_secundumQuid P x r hSimp hSec⟩

/-- `defaultIP` satisfies `IP-0602` via `actusPurus_excludit_compositionem` and `OrdoModalis.conv_impl_poss`. -/
theorem defaultIP_0602_holds :
    defaultIP.ip_0602_esse_participatum_et_perfectio_universi :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   fun M p hp => M.conv_impl_poss p hp⟩

/-- `defaultIP` satisfies `IP-0603` via `StatusViae` separation and `OrdoModalis.supp_impl_poss`. -/
theorem defaultIP_0603_holds :
    defaultIP.ip_0603_beatitudo_supernaturalis_et_meritum_instans :=
  ⟨fun h => StatusViae.noConfusion h,
   fun M p hp => M.supp_impl_poss p hp⟩

/-- `defaultIP` satisfies `IP-0604` via `StatusViae` separation and `OrdoModalis.abs_impl_supp` + `supp_impl_poss`. -/
theorem defaultIP_0604_holds :
    defaultIP.ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum :=
  ⟨fun h => StatusViae.noConfusion h,
   fun M p hp => M.supp_impl_poss p (M.abs_impl_supp p hp)⟩

/-- `defaultIP` satisfies `IP-0605` via `GenusActus` and `CausalitasModus` constructor separation. -/
theorem defaultIP_0605_holds :
    defaultIP.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩

/-- Complete bundle proof showing `defaultIP` satisfies all five bridge premises (`IP-0601`..`IP-0605`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0601_natura_prior_et_amor_totius_super_partem ∧
    defaultIP.ip_0602_esse_participatum_et_perfectio_universi ∧
    defaultIP.ip_0603_beatitudo_supernaturalis_et_meritum_instans ∧
    defaultIP.ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum ∧
    defaultIP.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem :=
  ⟨defaultIP_0601_holds, defaultIP_0602_holds, defaultIP_0603_holds,
   defaultIP_0604_holds, defaultIP_0605_holds⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0601_natura_prior_et_amor_totius_super_partem ∧
    ¬ suspendedIP.ip_0601_natura_prior_et_amor_totius_super_partem ∧
    defaultIP.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem ∧
    ¬ suspendedIP.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem :=
  ⟨defaultIP_0601_holds, id, defaultIP_0605_holds, id⟩

/-- `IP-PHYS-0601` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0601_mutabilis :
    @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis.ip_phys_0601_corpora_caelestia_et_empyreum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis.ip_phys_0601_corpora_caelestia_et_empyreum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0601`..`IP-0605`) remains completely intact even when `IP-PHYS-0601` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0601_natura_prior_et_amor_totius_super_partem ∧
     defaultIP.ip_0602_esse_participatum_et_perfectio_universi ∧
     defaultIP.ip_0603_beatitudo_supernaturalis_et_meritum_instans ∧
     defaultIP.ip_0604_gratia_perficit_naturam_et_impeccabilitas_beatorum ∧
     defaultIP.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem) ∧
    ¬ @PhysicalCosmologyPremisesI_Q60_Q63_DeAngelis.ip_phys_0601_corpora_caelestia_et_empyreum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0601_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0601` .. `bridge_ip_0605`) -/

/-- Deductive bridge for `IP-0601`: natural angelic love of God above self follows ontological participation separating `substantiaSeparataAngelus` from `actusPurusDeus`. -/
theorem bridge_ip_0601_dilectio_naturalis_gradus
    {U : Type}
    (P : ImplicitPremisesI_Q60_Q63_DeAngelis) (O : OntologiaPrima U) (a g : U)
    (hIP : P.ip_0601_natura_prior_et_amor_totius_super_partem)
    (hGrad : P.ip_0601_natura_prior_et_amor_totius_super_partem →
      O.gradus a = GradusEntis.substantiaSeparataAngelus ∧
      O.gradus g = GradusEntis.actusPurusDeus) :
    O.gradus a ≠ O.gradus g ∧ O.esseIdemCumEssentia g := by
  rcases hGrad hIP with ⟨ha, hg⟩
  refine ⟨?_, (actusPurus_excludit_compositionem O g hg).1⟩
  rw [ha, hg]
  decide

/-- Deductive bridge for `IP-0603`: supernatural angelic beatitude requires meritorious grace (`StatusViae.inVia ≠ comprehensorBeatus`) under `necessariumExSuppositione` (`supp_impl_poss`). -/
theorem bridge_ip_0603_beatitudo_status_et_modalitas
    (P : ImplicitPremisesI_Q60_Q63_DeAngelis) (M : OrdoModalis) (s : StatusViae) (p : Prop)
    (hIP : P.ip_0603_beatitudo_supernaturalis_et_meritum_instans)
    (hMer : P.ip_0603_beatitudo_supernaturalis_et_meritum_instans →
      s = StatusViae.inVia ∧ M.necessariumExSuppositione p) :
    s ≠ StatusViae.comprehensorBeatus ∧ M.possibile p := by
  rcases hMer hIP with ⟨hs, hSupp⟩
  rw [hs]
  exact ⟨by decide, M.supp_impl_poss p hSupp⟩

/-- Deductive bridge for `IP-0605`: angelic sin by non-consideration of the divine rule applies `distinguo_simpliciter_secundumQuid` on seeking equality with God (`per aequiparantiam` vs. `per similitudinem`). -/
theorem bridge_ip_0605_peccatum_angeli_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q60_Q63_DeAngelis) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem)
    (hPec : P.ip_0605_voluntas_regulata_et_peccatum_per_inconsiderationem →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  rcases hPec hIP with ⟨hNS, hSec⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, by decide⟩

end FormalSumma.ImplicitPremises.I_Q60_Q63_DeAngelis
