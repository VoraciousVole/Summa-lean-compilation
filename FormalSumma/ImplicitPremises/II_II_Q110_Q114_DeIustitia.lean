import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Veritas", "Mendacium", "Intentio", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "Amicitia", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRationis", "MediumRei"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1101..IP-1105) and modular PhysicalCosmology hook (IP-PHYS-1101; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q110_Q114_DeIustitia (ST II-II, qq. 110-114, 14 articles on lying, dissimulation, hypocrisy, boasting, irony, and friendliness/affability)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1101` .. `IP-1105`) -/

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Intentio", "Mendacium", "Veritas", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-1101..IP-1105) presupposed across ST II-II, qq. 110-114 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q110_Q114_DeIustitia where
  /--
  `IP-1101` (`ST II-II, q. 110, aa. 1-2`; *ST I-II, q. 18, aa. 6-7*; Aristotle *Nic. Eth.* IV, 7):
  Hylomorphic specification of moral acts (proximate object as material principle, `Intentio` of
  the will's end as formal principle) and triadic semantics of rational signification —
  manifestation by signs is a comparative act of reason distinguishing deliberate `actusHumanus`
  from animal instinct (`actusHominis`). Lying divides analytically into material falsehood
  (*falsitas in re dicta*), formal falsehood (*voluntas dicendi falsum*), and effective intent
  (*intentio fallendi*), with the specific *ratio* of lying determined by formal falsehood; hence
  lying divides essentially by excess (*iactantia*) and defect (*ironia*), and teleologically into
  mischievous (*perniciosum*), jocose (*iocosum*), and officious (*officiosum*) lies.
  -/
  ip_1101_specification_actus_et_falsitas_formalis : Prop

  /--
  `IP-1102` (`ST II-II, q. 110, aa. 3-4`; Pseudo-Dionysius *De Div. Nom.* IV, 30;
  Aristotle *Nic. Eth.* IV, 7; Augustine *Contra Mendacium* I):
  Integral-cause goodness (*bonum ex integra causa, malum ex quocumque defectu*), natural
  teleology of intellectual signs, and charity-opposition criterion of `PeccatumMortale` —
  because words are naturally ordered to signify mental concepts, signifying what is absent from
  the mind bears on undue matter and renders every lie intrinsically sinful *per se* (never
  made lawful by a good end). Nevertheless, mortal sin requires opposition to charity (corrupting
  divine truth or injuring a neighbor's perfection, goods, or *fama*), leaving harmless jocose
  and officious lies as `PeccatumVeniale` *per se* unless aggravated *per accidens*.
  -/
  ip_1102_teleologia_signi_et_criterium_caritatis : Prop

  /--
  `IP-1103` (`ST II-II, q. 111, aa. 1-4`; Isidore *Etymologiae* X; Augustine *De Serm. Dom.* II;
  Aristotle *Metaphysics* X, *Nic. Eth.* IV, 7):
  Significative parity of deeds and speech, Aristotelian formal contrariety, and twofold intention
  in *hypocrisis* — outward deeds and habits signify like words, making *simulatio* a lie told in
  deeds (distinct from prudent non-disclosure without contrary signification), and *hypocrisis*
  the species of dissimulation wherein one feigns another's `Persona` (especially a sinner
  simulating sanctity). By specific form (*Metaph.* X), hypocrisy directly opposes truth rather
  than charity *per accidens*, and is `PeccatumMortale` *simpliciter* when one cares only to
  appear holy or *secundum quid* when aimed against charity, yet venial when motivated merely
  by vanity in the pretense itself.
  -/
  ip_1103_simulatio_operum_et_contrarietas_hypocrisis : Prop

  /--
  `IP-1104` (`ST II-II, q. 112, aa. 1-2`; `q. 113, aa. 1-2`; Aristotle *Nic. Eth.* IV, 7;
  *2 Cor.* 12:6; Gregory *Moralia*):
  Ontological-over-reputational truth measure and motive-ordered gravity between *iactantia* and
  *ironia* — self-manifestation is measured primarily against what one is *in se* rather than
  merely against others' esteem. *Iactantia* (boasting) exceeds this measure, while *ironia*
  falls short by falsely attributing defect or denying real excellence (distinct from modest
  concealment of greater gifts while truthfully asserting lesser facts). Sharing personal matter,
  boasting is *per se* graver than irony because it ordinarily springs from viler motives (gain
  or honor) than mere aversion to displeasing others, unless irony aims *per accidens* at
  cunning deception.
  -/
  ip_1104_excessus_iactantiae_et_defectus_ironiae : Prop

  /--
  `IP-1105` (`ST II-II, q. 114, aa. 1-2`; *ST I-II, q. 55, a. 3*; *ST II-II, q. 80, a. 1*;
  Aristotle *Nic. Eth.* II, 7; IV, 6):
  Order-constituted special good, social friendliness (*affabilitas*), and annexive debt of equity
  (*debitum honestatis*) vs. strict legal debt — every distinct *ratio boni* grounds a special
  virtue; since human cohabitation requires becoming *ordo* in mutual words and deeds,
  *affabilitas* is a distinct virtue directing exterior social converse (`mediumRationis`).
  Sharing alterity (*ad alterum*) with `Iustitia` while lacking strict legal or contractual
  obligation (*debitum legale*, `mediumRei`), it is annexed to justice as a potential part
  governing a debt of equity (*debitum honestatis*) that yields prudentially when a higher good
  requires displeasing another.
  -/
  ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis : Prop

  /-- Bridge rule tying `IP-1101` to deliberate `actusHumanus` agency and `DistinctioReEtRatione` between material and formal falsehood. -/
  bridge_ip_1101_falsitas_formalis :
    ip_1101_specification_actus_et_falsitas_formalis →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "mendacium") (Ratio.mk "mendacium") ∧
      D.differensRatione (Ratio.mk "falsitasMaterialis") (Ratio.mk "falsitasFormalis"))

  /-- Bridge rule tying `IP-1102` to `CausalitasModus` (*per se* vs. *per accidens*) and `QualifiedPred` (*simpliciter* vs. *secundum quid*) gravity of lying. -/
  bridge_ip_1102_signum_et_caritas :
    ip_1102_teleologia_signi_et_criterium_caritatis →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-1103` to `QualifiedPred` (venial vs. accidental mortal simulation) and `DistinctioReEtRatione` separating *hypocrisis* within *simulatio*. -/
  bridge_ip_1103_simulatio_et_hypocrisis :
    ip_1103_simulatio_operum_et_contrarietas_hypocrisis →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "simulatioPerfectaVenialis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "simulatioPerfectaVenialis")) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "simulatio") (Ratio.mk "simulatio") ∧
      D.differensRatione (Ratio.mk "simulatioCommunis") (Ratio.mk "hypocrisis"))

  /-- Bridge rule tying `IP-1104` to `DistinctioReEtRatione` separating excess (*iactantia*) from defect (*ironia*) and `CausalitasModus` motive-ordering. -/
  bridge_ip_1104_iactantia_vs_ironia :
    ip_1104_excessus_iactantiae_et_defectus_ironiae →
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "mendaciumDePersona") (Ratio.mk "mendaciumDePersona") ∧
      D.differensRatione (Ratio.mk "iactantia") (Ratio.mk "ironia")) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-1105` to `estLexVera` rational order, `OrdoModalis` prudential fittingness, and `MediumVirtutis` distinction (*mediumRei* vs. *mediumRationis*). -/
  bridge_ip_1105_affabilitas_et_debitum :
    ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1101`) -/

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "ElementumQuattuor", "LocusNaturalis", "Simpliciter", "SecundumQuid"]
@english_summary "Isolated incidental 13th-century Aristotelian natural-philosophy and somatic-sign analogies (IP-PHYS-1101) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q110_Q114_DeIustitia: none."
-/
structure PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-1101` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 110-114`; cf. incidental
  non-rational animal instinctual manifestation in `II-II.q110.a1` and physical complexion
  disguise imagery in `II-II.q111.a2`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological or sublunary-elemental analogies. All core moral-theological and social-justice
  theorems grounded in `IP-1101`..`IP-1105` remain provably invariant when this slot is
  falsified under `ModernDetachedCosmology`.
  -/
  ip_phys_1101_incidental_natural_sign_framing : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1101` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_1101_iff_cosmology :
    ip_phys_1101_incidental_natural_sign_framing ↔
      (PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.corpusCaelesteIncorruptibile)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1101`..`IP-1105` grounded solely in
`FormalSumma.Kernel` types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q110_Q114_DeIustitia where
  ip_1101_specification_actus_et_falsitas_formalis :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "mendacium") (Ratio.mk "mendacium") ∧
      D.differensRatione (Ratio.mk "falsitasMaterialis") (Ratio.mk "falsitasFormalis"))
  ip_1102_teleologia_signi_et_criterium_caritatis :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_1103_simulatio_operum_et_contrarietas_hypocrisis :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "simulatioPerfectaVenialis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "simulatioPerfectaVenialis")) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "simulatio") (Ratio.mk "simulatio") ∧
      D.differensRatione (Ratio.mk "simulatioCommunis") (Ratio.mk "hypocrisis"))
  ip_1104_excessus_iactantiae_et_defectus_ironiae :=
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "mendaciumDePersona") (Ratio.mk "mendaciumDePersona") ∧
      D.differensRatione (Ratio.mk "iactantia") (Ratio.mk "ironia")) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis)
  bridge_ip_1101_falsitas_formalis     := fun h => h
  bridge_ip_1102_signum_et_caritas      := fun h => h
  bridge_ip_1103_simulatio_et_hypocrisis := fun h => h
  bridge_ip_1104_iactantia_vs_ironia    := fun h => h
  bridge_ip_1105_affabilitas_et_debitum := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1101`..`IP-1105`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q110_Q114_DeIustitia where
  ip_1101_specification_actus_et_falsitas_formalis        := False
  ip_1102_teleologia_signi_et_criterium_caritatis        := False
  ip_1103_simulatio_operum_et_contrarietas_hypocrisis    := False
  ip_1104_excessus_iactantiae_et_defectus_ironiae        := False
  ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis := False
  bridge_ip_1101_falsitas_formalis     := fun h => False.elim h
  bridge_ip_1102_signum_et_caritas      := fun h => False.elim h
  bridge_ip_1103_simulatio_et_hypocrisis := fun h => False.elim h
  bridge_ip_1104_iactantia_vs_ironia    := fun h => False.elim h
  bridge_ip_1105_affabilitas_et_debitum := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-1101`..`IP-1105` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q110_Q114_DeIustitia) : Prop :=
  P.ip_1101_specification_actus_et_falsitas_formalis ∧
  P.ip_1102_teleologia_signi_et_criterium_caritatis ∧
  P.ip_1103_simulatio_operum_et_contrarietas_hypocrisis ∧
  P.ip_1104_excessus_iactantiae_et_defectus_ironiae ∧
  P.ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "IdemRe", "DifferensRatione", "Mendacium"]
@english_summary "Witness proving IP-1101 separates deliberate human speech acts from animal instinct and distinguishes material from formal falsehood conceptually."
-/
theorem defaultIP_1101_holds :
    defaultIP.ip_1101_specification_actus_et_falsitas_formalis := by
  refine ⟨fun h => GenusActus.noConfusion h, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩⟩
  decide

/--
@provenance st_id="II-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1102 separates per se from per accidens causality and preserves the Scholastic simpliciter vs. secundum quid distinguo."
-/
theorem defaultIP_1102_holds :
    defaultIP.ip_1102_teleologia_signi_et_criterium_caritatis :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simulatio", "Hypocrisis", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1103 separates venial/accidental simulation from mortal hypocrisy simpliciter and distinguishes hypocrisy conceptually within dissimulation."
-/
theorem defaultIP_1103_holds :
    defaultIP.ip_1103_simulatio_operum_et_contrarietas_hypocrisis := by
  refine ⟨⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩,
          ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩⟩
  decide

/--
@provenance st_id="II-II.q113.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iactantia", "Ironia", "IdemRe", "DifferensRatione", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1104 distinguishes boasting from irony within personal falsehood and separates per se motive gravity from accidental deception."
-/
theorem defaultIP_1104_holds :
    defaultIP.ip_1104_excessus_iactantiae_et_defectus_ironiae := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩, fun h => CausalitasModus.noConfusion h⟩
  decide

/--
@provenance st_id="II-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Iustitia", "MediumRei", "MediumRationis", "Conveniens"]
@english_summary "Witness proving IP-1105 extracts rational ordination from estLexVera, preserves prudential fittingness vs. absolute necessity, and separates mediumRei from mediumRationis."
-/
theorem defaultIP_1105_holds :
    defaultIP.ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis :=
  ⟨fun _ hl => ⟨hl.1, hl.2.1⟩,
   conveniens_non_est_necessariumAbsolute,
   fun h => MediumVirtutis.noConfusion h⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-1101`..`IP-1105` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_1101_holds, defaultIP_1102_holds, defaultIP_1103_holds,
   defaultIP_1104_holds, defaultIP_1105_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1101` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1101` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-1101` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-1101`..`IP-1105`) remains unaffected. -/
theorem ip_phys_1101_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia.ip_phys_1101_incidental_natural_sign_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia.ip_phys_1101_incidental_natural_sign_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral-theological premises on lying, dissimulation, hypocrisy,
boasting, irony, and friendliness (`IP-1101`..`IP-1105`) remain completely intact when `IP-PHYS-1101`
is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia.ip_phys_1101_incidental_natural_sign_framing
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1101_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia
