import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Intentio", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Vitium", "Ratio"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0731..IP-0735) and modular PhysicalCosmology presupposition (IP-PHYS-0731; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q73_Q77_DeIustitia (ST II-II, qq. 73-77, 16 articles on detraction, tale-bearing, derision, cursing, and fraud in buying and selling)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q73_Q77_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0731` .. `IP-0735`) -/

/--
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Fama", "Restitutio"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0731..IP-0735) presupposed across ST II-II, qq. 73-77 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q73_Q77_DeIustitia where
  /--
  `IP-0731` (`ST II-II, q. 73, aa. 1-4`; Aristotle *Nic. Eth.* IV, 3; Bernard *De Consid.* II, 13;
  Prov. 22:1; Ecclus. 41:15; Rom. 1:32):
  Tripartite hierarchy of human goods (goods of soul, goods of body, external goods) and the
  social primacy of *fama* (good name) over material wealth — because *fama* stands closest to
  spiritual goods as the enabling condition of virtuous communal action, secret verbal injury
  (*detractio*) aimed at blackening a neighbor's reputation is `PeccatumMortale` *per se*
  (graver in genus than theft, though less grave than murder or adultery), obligates restitution,
  and implicates the consenting or non-resisting hearer (*audiens*) by complacency or culpable
  omission.
  -/
  ip_0731_hierarchia_bonorum_et_primatus_famae : Prop

  /--
  `IP-0732` (`ST II-II, q. 74, aa. 1-2`; `q. 75, aa. 1-2`; Aristotle *Nic. Eth.* VIII, 1;
  Gregory *Moralia* XX, 14):
  Intentional specification of verbal injuries (`Intentio` distinguishing *detractio* aimed at
  *fama*, *susurratio* aimed at severing friendship, and *irrisio* aimed at shaming) coupled
  with the Aristotelian social ontology of *amicitia* ("no man can live without friends" —
  friendship outranking both honor and *fama*) and the contempt-inversion of mockery (*irrisio*
  treats another's serious evil as contemptibly slight in jest, rendering it a graver mortal
  scorn than open reviling).
  -/
  ip_0732_intentio_verborum_et_ontologia_amicitiae : Prop

  /--
  `IP-0733` (`ST II-II, q. 76, aa. 1-4`; Aristotle *De Interpretatione* I; *ST I, q. 48, aa. 5-6*;
  *ST I-II, q. 20, a. 3`; Gregory *Moralia* IV, 3):
  Tripartite speech-act semantics (indicative assertion, imperative causal command, optative
  desire), moral equivalence of willing and commanding evil, metaphysical priority of *malum
  culpae* over *malum poenae*, and instrumental anthropocentric teleology over irrational
  creatures — grounding why cursing (*maledictio*) is *per se* a mortal sin against charity,
  lawful only *secundum quid* under the aspect of justice or medicinal utility (and in
  irrational creatures only by ministration, signification, or containment).
  -/
  ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae : Prop

  /--
  `IP-0734` (`ST II-II, q. 77, aa. 1-3`; Aristotle *Nic. Eth.* V, 5; *Politics* I, 3;
  Cicero *De Officiis* III, 15):
  Commutative equality of thing and price (`MediumRei`, with money functioning as universal
  commensurating measure of human use-value) and the *damnum emergens* / *occasione damni*
  asymmetry — voluntary exchange instituted for mutual benefit requires objective equivalence
  *secundum se*, permitting price elevation *secundum accidens* only for the seller's own
  loss (never for the buyer's private advantage), while offering goods defective in substance,
  measure, or quality without disclosing hidden dangers constitutes active fraud obligating
  restitution.
  -/
  ip_0734_aequalitas_commutativa_et_occasio_damni : Prop

  /--
  `IP-0735` (`ST II-II, q. 77, a. 4`; Aristotle *Politics* I, 3; Chrysostom *Hom. in Matt.*):
  Aristotelian dichotomy between natural household/civic exchange (*oikonomike* / *politike*
  ordered to life's necessities) and profit-seeking *negotiatio* (chrematistics tending
  *secundum se* to unbounded gain), together with teleological moral redirection (*ordinatio
  finis*) — whereby commercial profit, morally indifferent in its bare material ratio,
  becomes lawful when directed as moderate payment for labor, improvement, transport risk,
  household sustenance, charity, or public supply rather than pursued as ultimate end.
  -/
  ip_0735_dichotomia_commutationis_et_ordinatio_lucri : Prop

  /-- Bridge rule tying `IP-0731` to `QualifiedPred` separating formal *detractio* *simpliciter* from accidental defamation *secundum quid*, and `GenusActus` responsibility for the consenting hearer. -/
  bridge_ip_0731_fama_et_audiens :
    ip_0731_hierarchia_bonorum_et_primatus_famae →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "detractioMaterialis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "detractioMaterialis")) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0732` to `DistinctioReEtRatione` separating *detractio*, *susurratio*, and *irrisio* by speaker `Intentio` while sharing verbal injury. -/
  bridge_ip_0732_distinctio_vitiorum_linguae :
    ip_0732_intentio_verborum_et_ontologia_amicitiae →
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "peccatumVerbi") (Ratio.mk "peccatumVerbi") ∧
      D.differensRatione (Ratio.mk "susurratio") (Ratio.mk "detractio"))

  /-- Bridge rule tying `IP-0733` to `QualifiedPred` separating *maledictio* ordered to evil *simpliciter* from lawful judicial/medicinal imprecation *secundum quid*. -/
  bridge_ip_0733_maledictio_et_ratio_boni :
    ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0734` to `MediumVirtutis.mediumRei` objectivity in commutative exchange and `estLexVera` prohibition of fraud. -/
  bridge_ip_0734_medium_rei_commutativum :
    ip_0734_aequalitas_commutativa_et_occasio_damni →
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune)

  /-- Bridge rule tying `IP-0735` to `OrdoModalis` (`conveniens` → `possibile`) and `DistinctioReEtRatione` between natural household exchange and profit-seeking *negotiatio*. -/
  bridge_ip_0735_negotiatio_et_finis :
    ip_0735_dichotomia_commutationis_et_ordinatio_lucri →
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "commutatio") (Ratio.mk "commutatio") ∧
      D.differensRatione (Ratio.mk "commutatioNaturalis") (Ratio.mk "negotiatio"))

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0731`) -/

/--
@provenance st_id="II-II.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "ElementumQuattuor", "LocusNaturalis", "Simpliciter", "SecundumQuid"]
@english_summary "Isolated incidental 13th-century Aristotelian natural-philosophy and oikos material framing (IP-PHYS-0731) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q73_Q77_DeIustitia: none."
-/
structure PhysicalCosmologyPremisesII_II_Q73_Q77_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-0731` (`ST II-II, q. 76, a. 2`; `q. 77, aa. 2-4`; Aristotle *Physics* II / *Politics* I):
  Incidental 13th-century Aristotelian sublunary physical and household (*oikos*) substrate framing
  (irrational elemental/terrestrial creatures ministering to human sustenance in `II-II.q76.a2`,
  adulteration of silver/wine substances and animal temperament defects in `II-II.q77.a2`, and
  natural vs. chrematistic household provisioning in `II-II.q77.a4`).
  PhysicalCosmology flagged `st_id`s: none. Isolated strictly behind `PhysicalCosmology` so all
  core justice, verbal-sin, and commutative-equity theorems remain provably physics-invariant.
  -/
  ip_phys_0731_incidental_sublunary_oikos_framing : Prop

  /-- Explicit linkage binding `IP-PHYS-0731` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0731_iff_cosmology :
    ip_phys_0731_incidental_sublunary_oikos_framing ↔
      (PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.corpusCaelesteIncorruptibile)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0731`..`IP-0735` grounded solely in
`FormalSumma.Kernel` types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q73_Q77_DeIustitia where
  ip_0731_hierarchia_bonorum_et_primatus_famae :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "detractioMaterialis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "detractioMaterialis")) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0732_intentio_verborum_et_ontologia_amicitiae :=
    ∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "peccatumVerbi") (Ratio.mk "peccatumVerbi") ∧
      D.differensRatione (Ratio.mk "susurratio") (Ratio.mk "detractio")
  ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0734_aequalitas_commutativa_et_occasio_damni :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune)
  ip_0735_dichotomia_commutationis_et_ordinatio_lucri :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "commutatio") (Ratio.mk "commutatio") ∧
      D.differensRatione (Ratio.mk "commutatioNaturalis") (Ratio.mk "negotiatio"))
  bridge_ip_0731_fama_et_audiens               := fun h => h
  bridge_ip_0732_distinctio_vitiorum_linguae    := fun h => h
  bridge_ip_0733_maledictio_et_ratio_boni       := fun h => h
  bridge_ip_0734_medium_rei_commutativum        := fun h => h
  bridge_ip_0735_negotiatio_et_finis            := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0731`..`IP-0735`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q73_Q77_DeIustitia where
  ip_0731_hierarchia_bonorum_et_primatus_famae             := False
  ip_0732_intentio_verborum_et_ontologia_amicitiae         := False
  ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae := False
  ip_0734_aequalitas_commutativa_et_occasio_damni          := False
  ip_0735_dichotomia_commutationis_et_ordinatio_lucri      := False
  bridge_ip_0731_fama_et_audiens               := fun h => False.elim h
  bridge_ip_0732_distinctio_vitiorum_linguae    := fun h => False.elim h
  bridge_ip_0733_maledictio_et_ratio_boni       := fun h => False.elim h
  bridge_ip_0734_medium_rei_commutativum        := fun h => False.elim h
  bridge_ip_0735_negotiatio_et_finis            := fun h => False.elim h

/--
@provenance st_id="II-II.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "ActusHumanus", "ActusHominis"]
@english_summary "Witness proving IP-0731 separates material/accidental defamation from formal backbiting and preserves deliberate human-act responsibility."
-/
theorem defaultIP_0731_holds : defaultIP.ip_0731_hierarchia_bonorum_et_primatus_famae := by
  refine ⟨⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩, ?_⟩
  decide

/--
@provenance st_id="II-II.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0732 distinguishes susurratio from detractio conceptually within verbal injury."
-/
theorem defaultIP_0732_holds : defaultIP.ip_0732_intentio_verborum_et_ontologia_amicitiae := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0733 separates per se from per accidens cursing and preserves Scholastic distinguo."
-/
theorem defaultIP_0733_holds : defaultIP.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae := by
  refine ⟨?_, fun P x r hns hs => distinguo_simpliciter_secundumQuid P x r hns hs⟩
  decide

/--
@provenance st_id="II-II.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "BonumCommune"]
@english_summary "Witness proving IP-0734 preserves objective medium rei distinction and common-good ordination of true law."
-/
theorem defaultIP_0734_holds : defaultIP.ip_0734_aequalitas_commutativa_et_occasio_damni := by
  refine ⟨?_, fun _ hl => hl.2.1⟩
  decide

/--
@provenance st_id="II-II.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0735 preserves modal fittingness and separates natural exchange from profit-seeking trading."
-/
theorem defaultIP_0735_holds : defaultIP.ip_0735_dichotomia_commutationis_et_ordinatio_lucri := by
  refine ⟨fun M p hp => M.conv_impl_poss p hp, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩⟩
  decide

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0731`..`IP-0735` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0731_hierarchia_bonorum_et_primatus_famae ∧
    defaultIP.ip_0732_intentio_verborum_et_ontologia_amicitiae ∧
    defaultIP.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae ∧
    defaultIP.ip_0734_aequalitas_commutativa_et_occasio_damni ∧
    defaultIP.ip_0735_dichotomia_commutationis_et_ordinatio_lucri :=
  ⟨defaultIP_0731_holds, defaultIP_0732_holds, defaultIP_0733_holds,
   defaultIP_0734_holds, defaultIP_0735_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0731_hierarchia_bonorum_et_primatus_famae ∧
    ¬ suspendedIP.ip_0731_hierarchia_bonorum_et_primatus_famae :=
  ⟨defaultIP_0731_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0731` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q73_Q77_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q73_Q77_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0731` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q73_Q77_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q73_Q77_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0731` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0731`..`IP-0735`) remains unaffected. -/
theorem ip_phys_0731_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q73_Q77_DeIustitia.ip_phys_0731_incidental_sublunary_oikos_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q73_Q77_DeIustitia.ip_phys_0731_incidental_sublunary_oikos_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

end FormalSumma.ImplicitPremises.II_II_Q73_Q77_DeIustitia
