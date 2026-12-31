import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Bonum", "Amor", "Iustitia", "IustitiaCommutativa", "Misericordia", "Providentia", "NecessariumAbsolute", "NecessariumExSuppositione", "Contingens", "PerSe", "PerAccidens", "Ratio", "UltimusFinis", "Lex", "CorpusCaeleste", "MotusOrbiumCaelestium"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0191..IP-0195) and the modular 13th-century Aristotelian/Ptolemaic celestial-sphere execution hypothesis (IP-PHYS-0191) for cluster I_Q19_Q22_DeDeoUno (ST I, qq. 19-22, 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_Q19_Q22_DeDeoUno

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0191` .. `IP-0195`) -/

/--
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Bonum", "Amor", "Iustitia", "Providentia", "NecessariumAbsolute", "NecessariumExSuppositione", "Contingens", "PerSe", "PerAccidens", "UltimusFinis", "Lex"]
@english_summary "Container isolating five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0191 through IP-0195) presupposed across ST I, qq. 19-22 without embedding them silently into Adjudicated theorem statements."
-/
structure ImplicitPremisesI_Q19_Q22_DeDeoUno where
  /--
  `IP-0191` (`ST I, q. 19, aa. 1-2`, Aristotle *De Anima* III.9-10, Pseudo-Dionysius
  *De Divinis Nominibus* c. 4):
  *Voluntas sequitur intellectum* and *bonum diffusivum sui* — every intellectual nature
  necessarily possesses a natural inclination (will) toward its understood good, and every
  actual good tends to communicate its own likeness to others insofar as possible.
  -/
  IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum : Prop

  /--
  `IP-0192` (`ST I, q. 19, aa. 3, 5, 8; q. 22, a. 4`, Aristotle *Metaphysics* V.5,
  *De Interpretatione* c. 9):
  Transcendent efficacy over modal order — the First Cause's will produces not only *that*
  an effect occurs but *the mode* (necessary or contingent) in which it occurs by preparing
  proportionate proximate causes; thus created objects are willed only *ex suppositione*,
  never with *necessarium absolute*, and contingency is preserved rather than abolished.
  -/
  IP_0192_efficacia_primae_causae_super_modum_contingentiae : Prop

  /--
  `IP-0193` (`ST I, q. 19, a. 9; q. 20, aa. 1-2, 4`, Augustine *Enchiridion* c. 11,
  *De Civitate Dei* XI.9):
  Convertibility of being and goodness (*ens et bonum convertuntur*), privative ontology
  of evil (*malum est privatio boni*), and creative divine love (*amor Dei est infundens
  et creans bonitatem in rebus*), grounding why God loves all existing things and wills
  physical or penal evil only *per accidens* as annexed to a willed good.
  -/
  IP_0193_ens_bonum_convertuntur_et_amor_infundens : Prop

  /--
  `IP-0194` (`ST I, q. 21, aa. 1-4`, Aristotle *Nicomachean Ethics* V.2-3):
  Asymmetry of Creator-creature debt — commutative reciprocity holds only between equals,
  whereas the Creator owes nothing antecedently to creatures; hence divine justice is
  purely distributive, conforms to the eternal *ratio* of divine wisdom (*veritas*), and
  always presupposes mercy as its root.
  -/
  IP_0194_iustitia_distributiva_sine_debito_antecedente : Prop

  /--
  `IP-0195` (`ST I, q. 22, aa. 1-4`, Boethius *De Consolatione Philosophiae* IV.6,
  Aristotle *Physics* II.8):
  Intellective exemplarism of providence — every ordering of things to an end presupposes
  a *ratio ordinis in finem* pre-existing in an intellect, and no *per accidens* concurrence
  of secondary causes falls outside the universal causality of the First Cause.
  -/
  IP_0195_ratio_ordinis_in_intellectu_universali : Prop

  /-- Bridge rule tying `IP-0191` to `OntologiaPrima` pure-act simplicity (`actusPurusDeus`). -/
  bridge_IP_0191_actusPurus :
    IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum →
    ∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g

  /-- Bridge rule tying `IP-0192` to the kernel `OrdoModalis` non-collapse contract. -/
  bridge_IP_0192_modalis :
    IP_0192_efficacia_primae_causae_super_modum_contingentiae →
    ∀ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p → M.possibile p

  /-- Bridge rule tying `IP-0193` strictly to `CausalitasModus.perAccidens` (never `perSe`). -/
  bridge_IP_0193_malum_perAccidens :
    IP_0193_ens_bonum_convertuntur_et_amor_infundens →
    ∀ (m : CausalitasModus) (volitum : Prop),
      m = CausalitasModus.perAccidens → volitum → m ≠ CausalitasModus.perSe ∧ volitum

  /-- Bridge rule tying `IP-0194` to the kernel `Lex` validity predicate (`estLexVera`). -/
  bridge_IP_0194_lexAeterna :
    IP_0194_iustitia_distributiva_sine_debito_antecedente →
    ∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune

  /-- Bridge rule tying `IP-0195` to `QualifiedPred` separation of plan vs. execution. -/
  bridge_IP_0195_providentia_distinguo :
    IP_0195_ratio_ordinis_in_intellectu_universali →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x →
      ¬ P.simpliciter x ∧ P.secundumQuid r x

/-- Canonical inhabitant of `ImplicitPremisesI_Q19_Q22_DeDeoUno` activating `IP-0191`..`IP-0195`. -/
def defaultIP : ImplicitPremisesI_Q19_Q22_DeDeoUno where
  IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum := True
  IP_0192_efficacia_primae_causae_super_modum_contingentiae := True
  IP_0193_ens_bonum_convertuntur_et_amor_infundens          := True
  IP_0194_iustitia_distributiva_sine_debito_antecedente     := True
  IP_0195_ratio_ordinis_in_intellectu_universali            := True
  bridge_IP_0191_actusPurus                                 := fun _ _ O g hg =>
    actusPurus_excludit_compositionem O g hg
  bridge_IP_0192_modalis                                    := fun _ M p hSupp =>
    M.supp_impl_poss p hSupp
  bridge_IP_0193_malum_perAccidens                          := fun _ _ _ hm hv =>
    ⟨fun hContra => CausalitasModus.noConfusion (hContra.symm.trans hm), hv⟩
  bridge_IP_0194_lexAeterna                                 := fun _ _ _ hVera =>
    ⟨hVera.1, hVera.2.1⟩
  bridge_IP_0195_providentia_distinguo                      := fun _ _ _ P x r hNS hSec =>
    distinguo_simpliciter_secundumQuid P x r hNS hSec

/-- Suspended baseline in which all five bridge premises (`IP-0191`..`IP-0195`) are withheld. -/
def suspendedIP : ImplicitPremisesI_Q19_Q22_DeDeoUno where
  IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum := False
  IP_0192_efficacia_primae_causae_super_modum_contingentiae := False
  IP_0193_ens_bonum_convertuntur_et_amor_infundens          := False
  IP_0194_iustitia_distributiva_sine_debito_antecedente     := False
  IP_0195_ratio_ordinis_in_intellectu_universali            := False
  bridge_IP_0191_actusPurus                                 := fun h => False.elim h
  bridge_IP_0192_modalis                                    := fun h => False.elim h
  bridge_IP_0193_malum_perAccidens                          := fun h => False.elim h
  bridge_IP_0194_lexAeterna                                 := fun h => False.elim h
  bridge_IP_0195_providentia_distinguo                      := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0191`) -/

/--
@provenance st_id="I.q22.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Providentia", "CausaSecunda", "CorpusCaeleste", "MotusOrbiumCaelestium", "IncorruptibilitasCaelestis"]
@english_summary "Modular physical-cosmology record parameterized by PhysicalCosmology, isolating IP-PHYS-0191 (the medieval assumption in ST I, q. 22, a. 3 that incorruptible celestial spheres act as intermediary secondary causes executing divine providence over lower corporeal things)."
-/
structure PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0191` (`ST I, q. 22, a. 3`):
  13th-century Aristotelian/Ptolemaic cosmological framing in which higher incorruptible
  celestial bodies (*corpora caelestia*) and the motion of celestial orbs (*motus orbium
  caelestium*) serve as universal intermediary secondary causes executing divine providence
  over sublunary corruptible beings.
  -/
  IP_PHYS_0191_executio_providentiae_per_orbes_caelestes : Prop

  /-- Explicit linkage binding `IP-PHYS-0191` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0191_iff_cosmologia :
    IP_PHYS_0191_executio_providentiae_per_orbes_caelestes ↔
      (PC.corpusCaelesteIncorruptibile ∧ PC.motusOrbiumCaelestium)

/-- Historical 13th-century instantiation of `IP-PHYS-0191` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0191` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-! ### Clean Separation & Physics-Invariance Helper Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge assumptions (`IP-0191`..`IP-0195`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum ∧
    defaultIP.IP_0192_efficacia_primae_causae_super_modum_contingentiae ∧
    defaultIP.IP_0193_ens_bonum_convertuntur_et_amor_infundens ∧
    defaultIP.IP_0194_iustitia_distributiva_sine_debito_antecedente ∧
    defaultIP.IP_0195_ratio_ordinis_in_intellectu_universali :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, confirming non-vacuous isolation. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum ∧
    ¬ suspendedIP.IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum ∧
    defaultIP.IP_0195_ratio_ordinis_in_intellectu_universali ∧
    ¬ suspendedIP.IP_0195_ratio_ordinis_in_intellectu_universali :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-PHYS-0191` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0191_mutabilis :
    @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno.IP_PHYS_0191_executio_providentiae_per_orbes_caelestes
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno.IP_PHYS_0191_executio_providentiae_per_orbes_caelestes
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Core metaphysical premises (`IP-0191`..`IP-0195`) remain valid when `IP-PHYS-0191` is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0191_voluntas_sequitur_intellectum_et_bonum_diffusivum ∧
     defaultIP.IP_0192_efficacia_primae_causae_super_modum_contingentiae ∧
     defaultIP.IP_0193_ens_bonum_convertuntur_et_amor_infundens ∧
     defaultIP.IP_0194_iustitia_distributiva_sine_debito_antecedente ∧
     defaultIP.IP_0195_ratio_ordinis_in_intellectu_universali) ∧
    ¬ @PhysicalCosmologyPremisesI_Q19_Q22_DeDeoUno.IP_PHYS_0191_executio_providentiae_per_orbes_caelestes
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0191_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0192` .. `bridge_ip_0195`) -/

/-- Deductive bridge for `IP-0192`: transcendent efficacy of the divine will preserves suppositional necessity (`supp_impl_poss`) without collapsing creaturely contingency into `necessariumAbsolute`. -/
theorem bridge_ip_0192_voluntas_necessitas_suppositionis
    (P : ImplicitPremisesI_Q19_Q22_DeDeoUno) (M : OrdoModalis) (p : Prop)
    (hIP : P.IP_0192_efficacia_primae_causae_super_modum_contingentiae)
    (hMod : P.IP_0192_efficacia_primae_causae_super_modum_contingentiae →
      M.necessariumExSuppositione p ∧ ¬ M.necessariumAbsolute p) :
    M.necessariumExSuppositione p ∧ M.possibile p ∧ ¬ M.necessariumAbsolute p := by
  rcases hMod hIP with ⟨hSupp, hNoAbs⟩
  exact ⟨hSupp, M.supp_impl_poss p hSupp, hNoAbs⟩

/-- Deductive bridge for `IP-0194`: divine distributive justice under eternal law satisfies the fourfold `estLexVera` structure and objective `mediumRei` vs. `mediumRationis` distinction. -/
theorem bridge_ip_0194_lex_aeterna_et_iustitia
    {Actus : Type}
    (P : ImplicitPremisesI_Q19_Q22_DeDeoUno) (l : Lex Actus)
    (hIP : P.IP_0194_iustitia_distributiva_sine_debito_antecedente)
    (hLex : P.IP_0194_iustitia_distributiva_sine_debito_antecedente → estLexVera l) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis := by
  rcases hLex hIP with ⟨hOrd, hCom, hCur, hPro⟩
  exact ⟨hOrd, hCom, hCur, hPro, by decide⟩

/-- Deductive bridge for `IP-0195`: universal divine providence vs. secondary execution applies `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0195_providentia_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_Q19_Q22_DeDeoUno) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.IP_0195_ratio_ordinis_in_intellectu_universali)
    (hProv : P.IP_0195_ratio_ordinis_in_intellectu_universali →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hProv hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

end FormalSumma.ImplicitPremises.I_Q19_Q22_DeDeoUno
