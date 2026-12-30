import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Persona", "Conveniens", "Habitus", "Circumstantia", "Ratio", "Intentio", "Lex", "PersonaDivina", "EssentiaDivina", "ActusHumanus", "ActusHominis", "Virtus", "Vitium", "PeccatumMortale", "Gratia", "StatusViae", "InVia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "LexVetus", "LexNova", "Determinatio", "ConclusioExPrincipiis", "QuodIntelligitur", "QuoIntelligitur", "CorpusCaeleste", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0141..IP-0145) and the modular PhysicalCosmology hook (IP-PHYS-0141; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q14_Q16_DeFide (ST II-II, qq. 14-16, 9 articles on the sin against the Holy Ghost, blindness of mind and dulness of sense, and the precepts of faith, knowledge, and understanding)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q14_Q16_DeFide

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0141` .. `IP-0145`) -/

/--
@provenance st_id="II-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "PeccatumMortale", "Gratia", "ActusHumanus", "ActusHominis", "Intentio", "Lex", "Simpliciter", "SecundumQuid"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0141 through IP-0145) presupposed across ST II-II, qq. 14-16 without silently embedding them in Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q14_Q16_DeFide where
  /--
  `IP-0141` (`ST II-II, q. 14, aa. 1-2`; Trinitarian appropriations; Athanasius, Hilary,
  Ambrose, Jerome, Chrysostom; Augustine *De Verb. Dom.* Serm. lxxi; Lombard *Sent.* II, d. 43;
  `ST I-II, q. 78, aa. 1, 3`):
  Trinitarian appropriation of divine attributes and bipartite malice-contempt distinction —
  Power, Wisdom, and Goodness are really identical with the single `EssentiaDivina` yet
  appropriated distinctly to the Father, Son, and Holy Spirit (`PersonaDivina`), so that
  sinning through weakness opposes Power (the Father), sinning through ignorance opposes
  Wisdom (the Son), and sinning *ex certa malitia* opposes Goodness (the Holy Spirit).
  Furthermore, *ex certa malitia* divides into (i) mere inclination of an acquired vicious
  `Habitus` (a general condition/circumstance of sin, not strictly sin against the Holy Ghost)
  and (ii) contemptuous rejection or removal of the Holy Spirit's preventive gifts—yielding
  the exhaustive sixfold species across divine judgment (despair, presumption), divine gifts
  (resisting known truth, envy of a brother's spiritual good), and consideration of sin itself
  (purpose of impenitence, obstinacy).
  -/
  ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu : Prop

  /--
  `IP-0142` (`ST II-II, q. 14, aa. 3-4`; Chrysostom *Hom. xlii in Matth.*; Athanasius;
  Origen *Peri Archon* I.3; Aristotle *Nicomachean Ethics* II.1-2):
  Intrinsic vs. extrinsic incurability (*ex parte morbi* vs. *ex parte medici*), aggravation
  of punishment without excuse, and habit-vs.-contempt temporal genesis — "irremissible"
  admits three distinct senses: *simpliciter* unpardonable as final impenitence persisting
  until the end of `StatusViae.inVia`; unpardonable *quoad poenam* insofar as malice and
  blasphemy against revealed divinity remove excuses of ignorance or fleshly weakness; and
  incurable *secundum naturam morbi* insofar as the sin destroys dispositive means toward
  pardon without closing God's omnipotent mercy. While `Habitus`-based malice presupposes prior
  repeated sinful acts, contemptuous sin against the Holy Ghost is *possibile* even in a
  first sinful act via free will, though scarcely ever in the morally perfected.
  -/
  ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus : Prop

  /--
  `IP-0143` (`ST II-II, q. 15, aa. 1-2`; Gregory *Moralia* XXXI.45; Augustine *De Libero
  Arbitrio*; Aristotle *Nicomachean Ethics* VI.11, *De Anima* III):
  Tripartite principle of intellectual vision, culpable-vs.-penal privation, and acute-vs.-dull
  penetration — intellectual sight depends on (1) the natural light of `Ratio` (never lost to
  the rational species, though organically impeded in madness or imbecility), (2) superadded
  habitual `Gratia` (whose withdrawal is *poena*), and (3) voluntary attention to intelligible
  principles (whose deliberate aversion or diversion to rival goods constitutes *culpa* as
  `ActusHumanus`). By analogy to sharp vs. blunt sensory penetration, *hebetudo sensus*
  is voluntary weakness in grasping essences and causes through properties and effects, whereas
  *caecitas mentis* is complete privation of spiritual sight; both oppose the Gift of
  Understanding.
  -/
  ip_0143_triplex_principium_visionis_mentis_et_hebetudo : Prop

  /--
  `IP-0144` (`ST II-II, q. 15, a. 3` & `q. 16, a. 2 ad 4`; Anaxagoras *apud* Aristotle
  *De Anima* III.4; Aristotle *Nicomachean Ethics* I.13, X.4-5):
  Abstraction from sensible phantasms and attentional fixation by vehement tactile pleasure —
  human intellectual operation achieves perfection through abstraction and detachment from
  sensible phantasms (Anaxagoras: intellect must be unmixed to command), and cognitive
  `Intentio` concentrates on whatever yields pleasure. Because tactile pleasures of food and
  sex (gluttony and lust) are the most impetuous bodily pleasures, they rivet attention upon
  corporeal phantasms and weaken intelligible operation—lust more vehemently producing
  `caecitas mentis` and gluttony producing `hebetudo sensus`—whereas abstinence and chastity
  dispose the mind to spiritual wisdom (and waking meditation orders residual sleep phantasms).
  -/
  ip_0144_abstractio_a_phantasmatibus_et_fixatio_delectationis : Prop

  /--
  `IP-0145` (`ST II-II, q. 16, aa. 1-2`; Augustine *Tract. lxxxiii in Ioan.*; *ST I-II,
  q. 90, a. 4*; Heb. 11:6; *ST II-II, q. 1, aa. 1, 7*):
  Jurisdictional presupposition of foundational faith prior to law and tripartite cognitive
  pedagogy — every `Lex` presupposes the subject's prior submission to the lawgiver; since
  man's primary subjection to God occurs through faith in His existence and unity, that
  foundational faith precedes legal precepts, while subordinate articles of faith may be
  commanded once subjection is presupposed (explicitly in `LexNova`, veiled in `LexVetus`).
  Moreover, precepts governing `scientia` and `intellectus` must order reception (teaching by
  immediate superiors, learning by subordinates), use (meditation), and preservation (sensible
  memorial signs engaging touch and sight).
  -/
  ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia : Prop

  /-- Bridge rule tying `IP-0141` to `SystemaTrinitarium` (common `EssentiaDivina` across distinct `PersonaDivina`) and `QualifiedPred` (habitual malice *secundum quid* vs. contemptuous sin against the Holy Ghost *simpliciter*). -/
  bridge_ip_0141_trinitas_et_malitia :
    ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu →
    (∀ {EssentiaDivina : Type} (T : SystemaTrinitarium EssentiaDivina)
      (p q : PersonaDivina), p ≠ q →
      T.essentiaPersonae p = T.essentiaUnica ∧
      T.relatioConstitutiva p ≠ T.relatioConstitutiva q) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0142` to `StatusViae` (`inVia` vs. `comprehensorBeatus`/`damnatus`) and `OrdoModalis` (`conveniens` → `possibile`, separating possible first-act contempt from necessity). -/
  bridge_ip_0142_irremissibilitas_et_modalitas :
    ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus →
    (StatusViae.inVia ≠ StatusViae.damnatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0143` to `GenusActus` (`actusHumanus` vs. `actusHominis` for culpable vs. non-deliberate/organic impediment) and `CognitioMedium` (`quodIntelligitur` vs. `quoIntelligitur` in sharp vs. dull penetration). -/
  bridge_ip_0143_visio_et_cognitio :
    ip_0143_triplex_principium_visionis_mentis_et_hebetudo →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {Obiectum Species : Type} (cm : CognitioMedium Obiectum Species)
      (P : Obiectum → Prop) (Q : Species → Prop),
      P cm.quodIntelligitur → Q cm.quoIntelligitur →
      P cm.quodIntelligitur ∧ Q cm.quoIntelligitur)

  /-- Bridge rule tying `IP-0144` to `CausalitasModus` (*per se* vs. *per accidens* causal order between bodily pleasure fixation and intellectual weakening) and `OrdoModalis` (`necessariumExSuppositione` → `possibile`). -/
  bridge_ip_0144_abstractio_et_causalitas :
    ip_0144_abstractio_a_phantasmatibus_et_fixatio_delectationis →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0145` to `estLexVera` (rightful authority over subjects, rational ordination, promulgation) and `DerivatioLegis` (`conclusioExPrincipiis` vs. `determinatio` in pedagogical/memorial precepts). -/
  bridge_ip_0145_lex_et_paedagogia :
    ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l →
      l.aCuraCommunitatis ∧ l.estOrdinatioRationis ∧ l.promulgatio) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0141`) -/

/--
@provenance st_id="II-II.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "Ratio"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q14_Q16_DeFide (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian corporeal-medium and sensory-organ analogies behind FormalSumma.Kernel.PhysicalCosmology so theological and moral theorems on blasphemy, blindness of mind, and precepts of faith remain strictly physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide [PhysicalCosmology] where
  /--
  `IP-PHYS-0141` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 14-16`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  physical/physiological analogies (e.g., bodily senses piercing a corporeal medium in
  `II-II.q15.a2`, organic impairment of lower powers in `II-II.q15.a1`, or residual
  waking motions affecting sleep phantasms in `II-II.q16.a2 ad 4`). All core theorems
  grounded in `IP-0141`..`IP-0145` remain strictly invariant when this slot is detached
  under `ModernDetachedCosmology`.
  -/
  ip_phys_0141_analogiae_physicae_de_fide : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0141` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0141_iff_cosmologia :
    ip_phys_0141_analogiae_physicae_de_fide ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0141`..`IP-0145` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q14_Q16_DeFide where
  ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu :=
    (∀ {EssentiaDivina : Type} (T : SystemaTrinitarium EssentiaDivina)
      (p q : PersonaDivina), p ≠ q →
      T.essentiaPersonae p = T.essentiaUnica ∧
      T.relatioConstitutiva p ≠ T.relatioConstitutiva q) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus :=
    (StatusViae.inVia ≠ StatusViae.damnatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0143_triplex_principium_visionis_mentis_et_hebetudo :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {Obiectum Species : Type} (cm : CognitioMedium Obiectum Species)
      (P : Obiectum → Prop) (Q : Species → Prop),
      P cm.quodIntelligitur → Q cm.quoIntelligitur →
      P cm.quodIntelligitur ∧ Q cm.quoIntelligitur)
  ip_0144_abstractio_a_phantasmatibus_et_fixatio_delectationis :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l →
      l.aCuraCommunitatis ∧ l.estOrdinatioRationis ∧ l.promulgatio) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio)
  bridge_ip_0141_trinitas_et_malitia      := fun h => h
  bridge_ip_0142_irremissibilitas_et_modalitas := fun h => h
  bridge_ip_0143_visio_et_cognitio         := fun h => h
  bridge_ip_0144_abstractio_et_causalitas  := fun h => h
  bridge_ip_0145_lex_et_paedagogia         := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0141`..`IP-0145`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q14_Q16_DeFide where
  ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu        := False
  ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus := False
  ip_0143_triplex_principium_visionis_mentis_et_hebetudo         := False
  ip_0144_abstractio_a_phantasmatibus_et_fixatio_delectationis   := False
  ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia         := False
  bridge_ip_0141_trinitas_et_malitia         := fun h => False.elim h
  bridge_ip_0142_irremissibilitas_et_modalitas := fun h => False.elim h
  bridge_ip_0143_visio_et_cognitio           := fun h => False.elim h
  bridge_ip_0144_abstractio_et_causalitas    := fun h => False.elim h
  bridge_ip_0145_lex_et_paedagogia           := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0141`..`IP-0145` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q14_Q16_DeFide) : Prop :=
  P.ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu ∧
  P.ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus ∧
  P.ip_0143_triplex_principium_visionis_mentis_et_hebetudo ∧
  P.ip_0144_abstractio_a_phantasmatibus_et_fixatio_delectationis ∧
  P.ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia

/--
@provenance st_id="II-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0141 preserves Trinitarian essential unity alongside personal distinction and separates habitual malice secundum quid from contemptuous sin against the Holy Ghost simpliciter."
-/
theorem defaultIP_0141_holds :
    defaultIP.ip_0141_appropriatio_trinitaria_et_malitia_ex_contemptu :=
  ⟨fun T p q hpq => ⟨T.idemReCumEssentia p, T.distinctioOppositione p q hpq⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q14.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "Conveniens", "Possibile"]
@english_summary "Witness proving IP-0142 separates earthly status viae from final damnation and preserves conveniens-to-possibile modality for first-act contempt."
-/
theorem defaultIP_0142_holds :
    defaultIP.ip_0142_irremissibilitas_secundum_morbum_et_genesis_contemptus :=
  ⟨fun h => StatusViae.noConfusion h,
   fun M p hConv => M.conv_impl_poss p hConv⟩

/--
@provenance st_id="II-II.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Witness proving IP-0143 separates deliberate human acts from non-deliberate acts in mental blindness and preserves object-vs.-medium cognition in intellectual sharpness vs. dulness."
-/
theorem defaultIP_0143_holds :
    defaultIP.ip_0143_triplex_principium_visionis_mentis_et_hebetudo :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ _ _ hP hQ => ⟨hP, hQ⟩⟩

/--
@provenance st_id="II-II.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Possibile"]
@english_summary "Witness proving IP-0144 separates per se from per accidens causal ordering in phantasm fixation and preserves suppositional necessity to possibility."
-/
theorem defaultIP_0144_holds :
    defaultIP.ip_0144_abstractio_a_phantasmatibus_et_fixatio_delectationis :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="II-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "ConclusioExPrincipiis", "Determinatio"]
@english_summary "Witness proving IP-0145 preserves jurisdictional care of the community, rational ordination, and promulgation in estLexVera and separates deductive conclusions from pedagogical determinations."
-/
theorem defaultIP_0145_holds :
    defaultIP.ip_0145_subiectio_fidei_praeambula_legis_et_paedagogia :=
  ⟨fun _ hl => ⟨hl.2.2.1, hl.1, hl.2.2.2⟩,
   fun h => DerivatioLegis.noConfusion h⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0141`..`IP-0145` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0141_holds, defaultIP_0142_holds, defaultIP_0143_holds,
   defaultIP_0144_holds, defaultIP_0145_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0141` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0141` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0141` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0141_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide.ip_phys_0141_analogiae_physicae_de_fide
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide.ip_phys_0141_analogiae_physicae_de_fide
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and theological premises on blasphemy, blindness of mind,
and precepts of faith (`IP-0141`..`IP-0145`) remain completely intact when `IP-PHYS-0141` is
falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q14_Q16_DeFide.ip_phys_0141_analogiae_physicae_de_fide
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0141_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q14_Q16_DeFide
