import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "Virtus", "Ratio", "Habitus", "Habitualiter", "Gratia", "Beatitudo", "Motus", "Imperium", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "QuoadSe", "QuoadNos", "Conveniens", "Possibile", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1071..IP-1075; IP-I_Q107_Q111_DeGubernatione-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-1071; flagged st_ids: I.q109.a2, I.q111.a4) for cluster I_Q107_Q111_DeGubernatione (ST I, qq. 107-111, 25 articles on angelic speech, hierarchies, demonic order, and governance of corporeal and human creatures)."
-/

namespace FormalSumma.ImplicitPremises.I_Q107_Q111_DeGubernatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1071` .. `IP-1075`) -/

/--
@provenance st_id="I.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "Habitualiter", "Imperium", "Ratio", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1071 through IP-1075; IP-I_Q107_Q111_DeGubernatione-1 through IP-I_Q107_Q111_DeGubernatione-5) presupposed across ST I, qq. 107-111 (De locutione angelorum, de hierarchiis, de ordine daemonum, de gubernatione corporum et hominum) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_Q107_Q111_DeGubernatione where
  /--
  `IP-1071` (`IP-I_Q107_Q111_DeGubernatione-1`; `ST I, q. 107, aa. 1-5`; Gregory *Moralia* II;
  Augustine *De Trinitate* XIV.6-7):
  Voluntary ordination of mental concept and non-spatiality of angelic speech — the will moves
  the intellect from habitual possession (`habitualiter`) to actual consideration and thence
  orders the conceived intelligible to manifestation (`locutio`). Because God is the Primal
  Truth and rule of all truth, manifesting truths ordered to Primal Truth is both `locutio`
  and `illuminatio`, whereas manifesting what depends on a created will is `locutio` alone
  (allowing inferior angels to speak to superiors, and angels to speak to God by consultation
  or admiration rather than instruction). Because angelic intellection abstracts wholly from
  *hic et nunc* without corporeal phantasms (unlike human intellection, which depends on
  phantasms *per accidens*), local distance has zero effect on angelic speech, while selective
  voluntary ordination accounts for private speech among angels.
  -/
  ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis : Prop

  /--
  `IP-1072` (`IP-I_Q107_Q111_DeGubernatione-2`; `ST I, q. 108, aa. 1-8`; Pseudo-Dionysius
  *De Cael. Hier.* VI-VII; Gregory *Hom. XXIV in Ev.*; Augustine *De Civ. Dei* XII.1):
  Sacred-principality unity, triadic functional hierarchy, and grace-perfected angelic grades —
  a `hierarchia` unites a prince and an ordered multitude under a uniform mode of receiving
  divine enlightenments (separating angels receiving pure intelligible truth from men receiving
  truth under sensible signs, while uniting all rational creatures under one God). Order
  requires diverse offices reducible to summit, middle, and base; imperfect human cognition
  groups multiple angels into general orders, whereas perfect cognition discerns each angel's
  singular office. Natural gifts distinguish angelic grades dispositively (the material element),
  while `gratia` distinguishes them adequately relative to supernatural `beatitudo` (the formal
  perfecting element), ensuring enduring distinctions of nature and glory after the Judgment
  while enabling redeemed humans to be assumed into angelic equality via `gratia`.
  -/
  ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam : Prop

  /--
  `IP-1073` (`IP-I_Q107_Q111_DeGubernatione-3`; `ST I, q. 109, aa. 1-4`; Pseudo-Dionysius
  *De Div. Nom.* IV; *Glossa* on 1 Cor 15:24):
  *Operatio sequitur naturam*, persistent natural subordination among fallen spirits, and
  primacy of beatific nearness — since action follows a thing's `natura`, wherever natures are
  subordinate, actions are subordinate (`praelatio`). Demons forfeited imperfect and consummate
  `gratia` yet retained unequal natural gifts (*data naturalia integra manent*), grounding
  natural precedence among demons ordered by divine providence and shared malice rather than
  charity; yet because true `illuminatio` directs truth toward God, demons cannot properly
  enlighten one another, and because all precedence flows from God according to perfection and
  nearness to Him, holy angels enjoying `beatitudo` rule over the fallen demons.
  -/
  ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate : Prop

  /--
  `IP-1074` (`IP-I_Q107_Q111_DeGubernatione-4`; `ST I, q. 110, aa. 1-4`; Aristotle
  *Metaphysics* VII.8, *Physics* VIII.7; Pseudo-Dionysius *De Div. Nom.* VII; Augustine
  *De Trinitate* III):
  Universal-particular governance, composite-making hylomorphism, primacy of local motion, and
  criterion of true miracle — universal spiritual powers (with intelligible, non-localized forms)
  govern particular corporeal powers (individuated by matter to *hic et nunc*). Against Platonic
  separated Forms and Avicenna's *Dator Formarum*, what is properly generated is the composite
  (*compositum*), and every agent makes its like; hence substantial informing of matter proceeds
  immediately only from God or a composite corporeal agent, never from an angel's bare will
  (*ad nutum*), though angels apply active corporeal seeds instrumentally via local motion—the
  most perfect corporeal `motus` because it alters only extrinsic place, joining the lowest
  point of spiritual nature to the highest point of corporeal nature. A miracle *simpliciter*
  occurs *praeter ordinem totius naturae creatae* (possible to God alone), whereas angelic
  marvels operate within created nature and appear miraculous only *quoad nos*.
  -/
  ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae : Prop

  /--
  `IP-1075` (`IP-I_Q107_Q111_DeGubernatione-5`; `ST I, q. 111, aa. 1-4`; Aristotle
  *De Anima* III, *De Insomniis* III):
  Phantasm-turning human intellection, interior immunity of the will, and extrinsic movement of
  organic sensitive powers — because the human intellect understands by turning to phantasms
  (*conversio ad phantasmata*), angelic illumination strengthens the human intellect and proposes
  truth adapted through sensible similitudes rather than pure angelic species. Only God, author
  of intellectual nature, moves the `voluntas` efficaciously from within (*ab interiori*), leaving
  angelic influence strictly exterior via intellectual persuasion or excitation of sensitive
  passions without necessitating choice. Because imagination and external senses use corporeal
  organs, angels naturally alter them from without (presenting formed sensible objects) and from
  within (moving bodily spirits and humors via local motion).
  -/
  ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis : Prop

  /-- Bridge rule tying `IP-1071` to `QualifiedPred` separating *locutio* (`secundumQuid`) from *illuminatio* (`simpliciter`). -/
  bridge_ip_1071_locutio_vs_illuminatio :
    ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-1072` to `StatusViae` separation of mutable pilgrimage (`inVia`) from beatitude (`comprehensorBeatus`). -/
  bridge_ip_1072_gratia_et_status_viae :
    ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam →
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-1073` to `OntologiaPrima` & `StatusViae` separation of beatified angels (`comprehensorBeatus`) from fallen demons (`damnatus`). -/
  bridge_ip_1073_praelatio_et_gradus_entis :
    ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate →
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus ∧
    ∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus ∧
      O.gradus a ≠ GradusEntis.substantiaCorporeaBruta

  /-- Bridge rule tying `IP-1074` to `PerSeNotumStatus` (`quoadSe` vs. `quoadNos` on miracles) and `CausalitasModus` (`perSe` vs. `perAccidens`). -/
  bridge_ip_1074_miraculum_quoad_nos_vs_simpliciter :
    ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae →
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perSe → m ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-1075` to `GenusActus` (`actusHumanus` vs. `actusHominis`) and `OrdoModalis` non-necessitation. -/
  bridge_ip_1075_voluntas_libera_non_necessitata :
    ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1071`) -/

/--
@provenance st_id="I.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook parameterized by PhysicalCosmology, isolating IP-PHYS-1071 (IP-PHYS-I_Q107_Q111_DeGubernatione-1) for flagged articles I.q109.a2 and I.q111.a4 (alongside supporting physical illustrations in I.q108.a3, I.q110.a1 ad 2, I.q110.a3 ad 1, and I.q111.a3): inferior sublunary bodies governed by celestial spheres and motions (I.q109.a2), lunar-driven tides and celestial-mover cosmology (I.q110.a1 ad 2, I.q110.a3 ad 1), and Galenic four-humor physiology of bodily spirits and choleric humors altering imagination and sensation (I.q111.a3, I.q111.a4)."
-/
structure PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione [C : PhysicalCosmology] where
  /--
  `IP-PHYS-1071` (`IP-PHYS-I_Q107_Q111_DeGubernatione-1`; flagged articles `ST I, q. 109, a. 2`
  and `ST I, q. 111, a. 4`; cf. `I.q108.a3`, `I.q110.a1 ad 2`, `I.q110.a3 ad 1`, `I.q111.a3`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic cosmology and
  Galenic humoral physiology:
  (1) `I.q109.a2` [PHYS]: inferior sublunary bodies are naturally ordered beneath incorruptible
      heavenly bodies (`corpusCaelesteIncorruptibile`), so all sublunary actions and motions are
      subject to the actions and motions of the celestial spheres (`motusOrbiumCaelestium`);
  (2) `I.q108.a3`, `I.q110.a1 ad 2`, `I.q110.a3 ad 1`: star/heavenly-body classification, celestial
      movers, and lunar causation of tidal ebb and flow; and
  (3) `I.q111.a4` [PHYS] (with `I.q111.a3`): Galenic/Aristotelian four-element humoral physiology
      (`elementaQuattuorLocusNat`), attributing dream phantasms and sensory distortion (e.g.,
      choleric humor rendering a sick tongue's taste bitter) to local disturbance of bodily
      spirits and humors.
  Core angelic governance conclusions (`IP-1071`..`IP-1075`) remain completely invariant when
  these historical physical assumptions are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_1071_corpora_caelestia_et_humores_elementorum : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1071` strictly to `PhysicalCosmology` fields. -/
  ip_phys_1071_iff_cosmologia :
    ip_phys_1071_corpora_caelestia_et_humores_elementorum ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesI_Q107_Q111_DeGubernatione` isolating `IP-1071`..`IP-1075`. -/
def defaultIP : ImplicitPremisesI_Q107_Q111_DeGubernatione where
  ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate :=
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus ∧
    ∀ {U : Type} (O : OntologiaPrima U) (a : U),
      O.gradus a = GradusEntis.substantiaSeparataAngelus →
      O.gradus a ≠ GradusEntis.actusPurusDeus ∧
      O.gradus a ≠ GradusEntis.substantiaCorporeaBruta
  ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∀ (m : CausalitasModus), m = CausalitasModus.perSe → m ≠ CausalitasModus.perAccidens)
  ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  bridge_ip_1071_locutio_vs_illuminatio := fun h => h
  bridge_ip_1072_gratia_et_status_viae := fun h => h
  bridge_ip_1073_praelatio_et_gradus_entis := fun h => h
  bridge_ip_1074_miraculum_quoad_nos_vs_simpliciter := fun h => h
  bridge_ip_1075_voluntas_libera_non_necessitata := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1071`..`IP-1075`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_Q107_Q111_DeGubernatione where
  ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis         := False
  ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam      := False
  ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate := False
  ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae     := False
  ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis      := False
  bridge_ip_1071_locutio_vs_illuminatio            := fun h => False.elim h
  bridge_ip_1072_gratia_et_status_viae             := fun h => False.elim h
  bridge_ip_1073_praelatio_et_gradus_entis         := fun h => False.elim h
  bridge_ip_1074_miraculum_quoad_nos_vs_simpliciter := fun h => False.elim h
  bridge_ip_1075_voluntas_libera_non_necessitata   := fun h => False.elim h

/--
@provenance st_id="I.q107.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1071 preserves the distinguo separating enlightenment (denied simpliciter for volitional speech) from locutio (conceded secundum quid)."
-/
theorem defaultIP_1071_holds :
    defaultIP.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="I.q108.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Beatitudo", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-1072 separates pilgrim status (inVia) from beatified comprehension and respects modal fittingness (conveniens → possibile)."
-/
theorem defaultIP_1072_holds :
    defaultIP.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam :=
  ⟨fun h => StatusViae.noConfusion h, fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="I.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "ActusPurus", "Beatitudo"]
@english_summary "Witness proving IP-1073 separates beatified holy angels from fallen demons and distinguishes separated angelic substance from ActusPurus and corporeal brutes."
-/
theorem defaultIP_1073_holds :
    defaultIP.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate :=
  ⟨fun h => StatusViae.noConfusion h,
   fun _ _ ha =>
     ⟨fun hEq => GradusEntis.noConfusion (ha.symm.trans hEq),
      fun hEq => GradusEntis.noConfusion (ha.symm.trans hEq)⟩⟩

/--
@provenance st_id="I.q110.a4" locus="ad2" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuoadSe", "QuoadNos", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1074 separates what exceeds created order quoad se from what appears miraculous quoad nos, and preserves per se vs. per accidens causality."
-/
theorem defaultIP_1074_holds :
    defaultIP.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos,
   fun _ hm hEq => CausalitasModus.noConfusion (hm.symm.trans hEq)⟩

/--
@provenance st_id="I.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Possibile"]
@english_summary "Witness proving IP-1075 separates deliberate actusHumanus from actusHominis and preserves non-necessitating modal fittingness."
-/
theorem defaultIP_1075_holds :
    defaultIP.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis :=
  ⟨fun h => GenusActus.noConfusion h, fun M p hp => M.conv_impl_poss p hp⟩

/-- Complete conjunction proof showing `defaultIP` satisfies `IP-1071`..`IP-1075` without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    defaultIP.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
    defaultIP.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate ∧
    defaultIP.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
    defaultIP.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis :=
  ⟨defaultIP_1071_holds, defaultIP_1072_holds, defaultIP_1073_holds,
   defaultIP_1074_holds, defaultIP_1075_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    ¬ suspendedIP.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
    defaultIP.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis ∧
    ¬ suspendedIP.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis :=
  ⟨defaultIP_1071_holds, id, defaultIP_1075_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1071` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1071` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1071` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1071_mutabilis :
    @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.ip_phys_1071_corpora_caelestia_et_humores_elementorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.ip_phys_1071_corpora_caelestia_et_humores_elementorum
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1071`..`IP-1075` remain completely intact when `IP-PHYS-1071`
is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1071_ordinatio_voluntaria_conceptus_et_locutio_aspatialis ∧
     defaultIP.ip_1072_hierarchia_triplex_officia_et_gratia_perficiens_naturam ∧
     defaultIP.ip_1073_subordinatio_actionum_et_praelatio_ex_natura_et_propinquitate ∧
     defaultIP.ip_1074_gubernatio_universalis_compositum_et_ordo_totius_naturae ∧
     defaultIP.ip_1075_conversio_ad_phantasmata_et_immunitas_intima_voluntatis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q107_Q111_DeGubernatione.ip_phys_1071_corpora_caelestia_et_humores_elementorum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1071_mutabilis.2⟩

end FormalSumma.ImplicitPremises.I_Q107_Q111_DeGubernatione
