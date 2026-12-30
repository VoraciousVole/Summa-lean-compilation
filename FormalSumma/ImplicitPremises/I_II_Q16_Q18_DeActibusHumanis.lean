import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "UltimusFinis", "Electio", "Ratio", "Imperium", "Habitus", "Virtus", "Simpliciter", "SecundumQuid", "Ens", "Esse", "Substantia", "Accidens", "Motus", "Conveniens", "PerSe", "PerAccidens", "Natura", "Circumstantia"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0161..IP-0165) and the modular PhysicalCosmology hook (IP-PHYS-0161; PhysicalCosmology flagged st_ids: none) presupposed across ST I-II, qq. 16-18 (De usu, De imperio, and De bonitate et malitia humanorum actuum in generali; 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0161` .. `IP-0165`) -/

/--
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Electio", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "Ens", "Esse", "Substantia", "Accidens", "Motus", "Conveniens", "PerSe", "PerAccidens", "Natura", "Circumstantia"]
@english_summary "Structure isolating five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0161 through IP-0165) presupposed across ST I-II, qq. 16-18 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q16_Q18_DeActibusHumanis where
  /--
  `IP-0161` (`ST I-II, q. 16, aa. 1-4`; Augustine *De Doctrina Christiana* I.3-4,
  *De Trinitate* X.11, *De Diversis Quaestionibus 83* q. 30; Aristotle *Nic. Ethics* III.3):
  Augustinian *uti*/*frui* distinction and rational faculty-coordination presupposition —
  applying a thing to an operation (`usus`) presupposes that what is ordered to an end
  (*ea quae sunt ad finem*) is formally distinct from the *ultimus finis* (rested in by
  *fruitio* rather than used *per se*), and that the will serves as first interior mover
  applying executive powers *quoad exercitium* while reason apprehends the proportion of
  means to end (excluding proper *usus* *simpliciter* from irrational animals and placing
  *electio* prior to executive *usus*).
  -/
  ip_0161_augustinian_uti_frui_and_faculty_coordination : Prop

  /--
  `IP-0162` (`ST I-II, q. 17, aa. 1-4`; Aristotle *De Anima* III.10, *Metaphysics* V.6,
  VII.17, *Physics* II.3):
  Reason-will moving synergy, intimation as rational ordering, and hylomorphic unity of
  commanded human acts — *imperium* is formally an act of ordering reason (*ordinatio cum
  intimatione*) presupposing the motive efficacy (*virtus movens*) of a prior act of the
  will, and because a lower moved power acts instrumentally under a higher mover, command
  (*forma*) and the commanded act (*materia*) constitute one whole *in genere moris* while
  remaining distinct acts of diverse powers.
  -/
  ip_0162_imperium_synergy_and_hylomorphic_act_unity : Prop

  /--
  `IP-0163` (`ST I-II, q. 17, aa. 5-9`; Aristotle *Politics* I.5 [1254b4-6],
  *De Anima* III.9-10; Augustine *Confessions* VIII.9; John Damascene *De Fide Orth.* II.22):
  Non-regress of the first natural volition, rational self-reflexivity, and *politicus et
  regalis* governance — infinite regress in commanded volitions is halted by an uncommanded
  first natural motion of the will toward the universal good; reason reflects upon its own
  acts (separating commanded exercise and non-evident voluntary assent from necessitated
  evident apprehension); and reason governs sensitive appetite by *politicus et regalis*
  (non-despotic) rule through particular reason (while vegetative acts proceed from natural
  appetite without apprehension, and external members obey as organs of the motive power).
  -/
  ip_0163_non_regress_self_reflexivity_and_politic_rule : Prop

  /--
  `IP-0164` (`ST I-II, q. 18, aa. 1-4, 9`; Pseudo-Dionysius *De Divinis Nominibus* c. 4 §30;
  Aristotle *Metaphysics* II.1, *Nic. Ethics* I.1, II.6):
  Convertibility of *ens* and *bonum*, privative evil, and *bonum ex integra causa* —
  every act has goodness *secundum quid* insofar as it possesses *esse*, while moral malice
  is a privation of due fullness of being (*defectus debitae perfectionis*). By the
  Dionysian asymmetry principle (*bonum ex integra causa, malum ex quocumque defectu*),
  unqualified goodness requires integrity across object, due circumstances, and end, whereas
  any single defect renders the act evil; consequently, every concrete deliberate act
  (*actus humanus*) is either ordered to or deflected from a due end *in individuo*.
  -/
  ip_0164_ens_bonum_convertibility_and_integra_causa : Prop

  /--
  `IP-0165` (`ST I-II, q. 18, aa. 5-8, 10-11`; Aristotle *Categories* 5, *Physics* V.4,
  *De Anima* II.4, *Nic. Ethics* II.6):
  Hylomorphic specification of actions by formal object and *ratio*-measure — actions
  derive their species from their object (*actus specificantur ab obiecto*), and in moral
  action the intrinsic formal measure is *ratio* (yielding good, evil, or indifferent
  species according to conformity, repugnance, or neutrality). The end (object of the
  interior will-act) specifies formally relative to the exterior act's material object
  (subordinating object-species under end-species when ordered *per se*, leaving them
  disparate when *per accidens*), and a circumstance constitutes a new moral species only
  when it introduces a special new order to reason rather than merely altering degree.
  -/
  ip_0165_formal_object_specification_and_ratio_measure : Prop

  /-- Bridge rule tying `IP-0161` to `QualifiedPred` (*usus* denied *simpliciter* vs. conceded *secundum quid*) and `OntologiaPrima` rational/brute grade separation. -/
  bridge_ip_0161_uti_frui_and_grades :
    ip_0161_augustinian_uti_frui_and_faculty_coordination →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.substantiaCorporeaBruta)

  /-- Bridge rule tying `IP-0162` to `DistinctioReEtRatione` (moral-whole unity vs. conceptual/faculty plurality) and `QualifiedPred`. -/
  bridge_ip_0162_imperium_unity_and_distinction :
    ip_0162_imperium_synergy_and_hylomorphic_act_unity →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (i a : α),
      ¬ D.idemRe i a → D.differensRatione i a → ¬ D.idemRe i a ∧ D.differensRatione i a) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      P.simpliciter x → P.secundumQuid r x → P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0163` to `OrdoModalis` (separating necessitated/absolute acts from contingent/fitting voluntary acts). -/
  bridge_ip_0163_modal_separation_of_assent_and_rule :
    ip_0163_non_regress_self_reflexivity_and_politic_rule →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumAbsolute p → M.possibile p)

  /-- Bridge rule tying `IP-0164` to `GenusActus` separation (`actusHumanus` vs. `actusHominis`) and the Dionysian defect-sensitivity rule (*malum ex quocumque defectu*). -/
  bridge_ip_0164_integra_causa_and_genus_actus :
    ip_0164_ens_bonum_convertibility_and_integra_causa →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ (bonObj bonCirc bonFin : Prop),
      (¬ bonObj ∨ ¬ bonCirc ∨ ¬ bonFin) → ¬ (bonObj ∧ bonCirc ∧ bonFin))

  /-- Bridge rule tying `IP-0165` to `CausalitasModus` (*perSe* vs. *perAccidens* object-end subordination) and `estLexVera` rational-ordinance stability. -/
  bridge_ip_0165_specification_and_causalitas :
    ip_0165_formal_object_specification_and_ratio_measure →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0161`) -/

/--
@provenance st_id="I.q32.a1" locus="ad2" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste", "IncorruptibilitasCaelestis", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q16_Q18_DeActibusHumanis (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physical analogies (IP-PHYS-0161) regarding elemental-humoral bodily dispositions and celestial/natural-place physics behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0161` (`PhysicalCosmology flagged st_ids: none`; incidental natural-philosophy
  analogies in `ST I-II, q. 17, aa. 7-8` and `q. 18, aa. 1-3`):
  Modular hook isolating any 13th-century Aristotelian/Ptolemaic physical illustrations
  concerning sublunary four-element/humoral bodily dispositions (affecting sensitive-appetite
  resistance and vegetative operations) or natural-place/incorruptible-celestial comparisons
  behind `FormalSumma.Kernel.PhysicalCosmology`. None of the 24 articles of `I-II, qq. 16-18`
  is flagged as depending on `PhysicalCosmology`.
  -/
  ip_phys_0161_incidental_elemental_and_celestial_analogies : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0161` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0161_iff_cosmologia :
    ip_phys_0161_incidental_elemental_and_celestial_analogies ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0161`..`IP-0165` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q16_Q18_DeActibusHumanis where
  ip_0161_augustinian_uti_frui_and_faculty_coordination :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.substantiaCorporeaBruta)
  ip_0162_imperium_synergy_and_hylomorphic_act_unity :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (i a : α),
      ¬ D.idemRe i a → D.differensRatione i a → ¬ D.idemRe i a ∧ D.differensRatione i a) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      P.simpliciter x → P.secundumQuid r x → P.simpliciter x ∧ P.secundumQuid r x)
  ip_0163_non_regress_self_reflexivity_and_politic_rule :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumAbsolute p → M.possibile p)
  ip_0164_ens_bonum_convertibility_and_integra_causa :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ (bonObj bonCirc bonFin : Prop),
      (¬ bonObj ∨ ¬ bonCirc ∨ ¬ bonFin) → ¬ (bonObj ∧ bonCirc ∧ bonFin))
  ip_0165_formal_object_specification_and_ratio_measure :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)
  bridge_ip_0161_uti_frui_and_grades                 := fun h => h
  bridge_ip_0162_imperium_unity_and_distinction      := fun h => h
  bridge_ip_0163_modal_separation_of_assent_and_rule := fun h => h
  bridge_ip_0164_integra_causa_and_genus_actus       := fun h => h
  bridge_ip_0165_specification_and_causalitas        := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0161`..`IP-0165`) are withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q16_Q18_DeActibusHumanis where
  ip_0161_augustinian_uti_frui_and_faculty_coordination := False
  ip_0162_imperium_synergy_and_hylomorphic_act_unity    := False
  ip_0163_non_regress_self_reflexivity_and_politic_rule := False
  ip_0164_ens_bonum_convertibility_and_integra_causa    := False
  ip_0165_formal_object_specification_and_ratio_measure := False
  bridge_ip_0161_uti_frui_and_grades                 := fun h => False.elim h
  bridge_ip_0162_imperium_unity_and_distinction      := fun h => False.elim h
  bridge_ip_0163_modal_separation_of_assent_and_rule := fun h => False.elim h
  bridge_ip_0164_integra_causa_and_genus_actus       := fun h => False.elim h
  bridge_ip_0165_specification_and_causalitas        := fun h => False.elim h

/-- Witness proving `IP-0161` preserves the *simpliciter*/*secundum quid* distinguo and rational/brute separation. -/
theorem defaultIP_0161_holds :
    defaultIP.ip_0161_augustinian_uti_frui_and_faculty_coordination :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun _ _ hx hEq => GradusEntis.noConfusion (hx.symm.trans hEq)⟩

/-- Witness proving `IP-0162` preserves real plurality alongside moral-whole unity qualifications. -/
theorem defaultIP_0162_holds :
    defaultIP.ip_0162_imperium_synergy_and_hylomorphic_act_unity :=
  ⟨fun _ _ _ hNR hDR => ⟨hNR, hDR⟩,
   fun _ _ _ hS hSec => ⟨hS, hSec⟩⟩

/-- Witness proving `IP-0163` preserves modal separation between fittingness/contingency and absolute necessity. -/
theorem defaultIP_0163_holds :
    defaultIP.ip_0163_non_regress_self_reflexivity_and_politic_rule :=
  ⟨conveniens_non_est_necessariumAbsolute,
   fun M p hAbs => M.supp_impl_poss p (M.abs_impl_supp p hAbs)⟩

/-- Witness proving `IP-0164` preserves `actusHumanus` vs. `actusHominis` and constructive *malum ex quocumque defectu*. -/
theorem defaultIP_0164_holds :
    defaultIP.ip_0164_ens_bonum_convertibility_and_integra_causa :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ _ _ hDef hInt =>
     match hDef with
     | Or.inl hO => hO hInt.1
     | Or.inr (Or.inl hC) => hC hInt.2.1
     | Or.inr (Or.inr hF) => hF hInt.2.2⟩

/-- Witness proving `IP-0165` preserves `perSe` vs. `perAccidens` causality and `estLexVera` rational ordering. -/
theorem defaultIP_0165_holds :
    defaultIP.ip_0165_formal_object_specification_and_ratio_measure :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun _ hLex => hLex.1⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0161`..`IP-0165` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
    defaultIP.ip_0162_imperium_synergy_and_hylomorphic_act_unity ∧
    defaultIP.ip_0163_non_regress_self_reflexivity_and_politic_rule ∧
    defaultIP.ip_0164_ens_bonum_convertibility_and_integra_causa ∧
    defaultIP.ip_0165_formal_object_specification_and_ratio_measure :=
  ⟨defaultIP_0161_holds, defaultIP_0162_holds, defaultIP_0163_holds,
   defaultIP_0164_holds, defaultIP_0165_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
    ¬ suspendedIP.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
    defaultIP.ip_0164_ens_bonum_convertibility_and_integra_causa ∧
    ¬ suspendedIP.ip_0164_ens_bonum_convertibility_and_integra_causa :=
  ⟨defaultIP_0161_holds, id, defaultIP_0164_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0161` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0161` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Isolation witness: `IP-PHYS-0161` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0161_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis.ip_phys_0161_incidental_elemental_and_celestial_analogies
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis.ip_phys_0161_incidental_elemental_and_celestial_analogies
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: all five moral-action bridge premises (`IP-0161`..`IP-0165`)
remain intact when `IP-PHYS-0161` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
     defaultIP.ip_0162_imperium_synergy_and_hylomorphic_act_unity ∧
     defaultIP.ip_0163_non_regress_self_reflexivity_and_politic_rule ∧
     defaultIP.ip_0164_ens_bonum_convertibility_and_integra_causa ∧
     defaultIP.ip_0165_formal_object_specification_and_ratio_measure) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q16_Q18_DeActibusHumanis.ip_phys_0161_incidental_elemental_and_celestial_analogies
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0161_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis
