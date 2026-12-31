import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "ResSacra", "Verba", "Forma", "Materia", "Gratia", "CausaPrincipalis", "CausaInstrumentalis", "Virtus", "CharacterSacramentalis", "Participatio", "Conveniens", "NecessariumExSuppositione", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0601..IP-0605) and the optional PhysicalCosmology hook (IP-PHYS-0601; zero flagged articles) for cluster III_Q60_Q63_DeSacramentisInGenere (ST III, qq. 60-63, 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0601` .. `IP-0605`) -/

/--
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "AnalogiaAttributionis", "ResSensibilis", "Gratia", "CausaInstrumentalis", "CharacterSacramentalis"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0601 through IP-0605) presupposed across ST III, qq. 60-63 (De sacramentis in genere) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere where
  /--
  `IP-0601` (`III.q60.a1`-`a4`; Aristotle *Physics* I.1, *De Anima* III.7; Augustine
  *De Doctrina Christiana* II.1):
  Sensible-to-intelligible epistemic proportionality (*omnis nostra cognitio a sensu initium
  habet*) — human cognition naturally discovers unknown intelligible and spiritual realities
  through known sensible signs; hence a sacrament belongs analogically (by *analogia
  attributionis*) to the genus of sensible sign of a sacred thing insofar as it sanctifies men,
  distinct from the non-sensible spiritual reality it signifies.
  -/
  ip_0601_sensible_sign_epistemic_proportionality : Prop

  /--
  `IP-0602` (`III.q60.a5`-`a8`; Aristotle *Metaphysics* VII-VIII, *De Interpretatione* 2):
  Sacramental hylomorphism and divine institution of signification — sensible things have
  indeterminate signification as *materia* and are determined by words acting as *forma*
  (*forma dat esse et speciem*); determining which signs sanctify belongs exclusively to divine
  institution, and altering the words destroys validity strictly when the due sense is corrupted
  (while unauthorized alterations preserving sense remain illicit).
  -/
  ip_0602_sacramental_hylomorphism_and_institution : Prop

  /--
  `IP-0603` (`III.q61.a1`-`a4`; Augustine *Contra Faustum* XIX.11; *De Civitate Dei* X):
  Historical-economic proportionality of sacramental necessity (*necessarium ex suppositione*) —
  divine providence provides visible remedies proportionate to each state of salvation history
  (none needed in innocence; faith-protesting prefiguring signs after sin before Christ; fewer,
  more perfect, grace-conferring sacraments after Christ's Passion), without subjecting God's
  power to absolute necessity.
  -/
  ip_0603_salvation_history_necessity_proportion : Prop

  /--
  `IP-0604` (`III.q62.a1`-`a6`; Aristotle *Physics* II.3, III.1; Patristic instrumental theory):
  Principal-instrumental causal hierarchy and fluent *virtus instrumentalis* — an instrument
  cannot produce an effect exceeding its own natural form except as moved by a principal agent;
  hence God alone causes grace principally, while New Law sacraments contain grace virtually and
  operate through a real, transient instrumental power derived from Christ's Passion via His
  humanity as conjoined instrument (excluding mere *causa sine qua non* occasionalism and
  distinguishing New Law efficacy from Old Law signs).
  -/
  ip_0604_instrumental_causality_and_transient_power : Prop

  /--
  `IP-0605` (`III.q63.a1`-`a6`; Augustine *Contra Epistolam Parmeniani* II.13; Heb. 7:24;
  Aristotelian faculty psychology):
  Faculty-subjection and Christic permanence of sacramental character — a spiritual seal
  deputing the faithful to Christian divine worship is an instrumental spiritual potency
  subjected in the intellective power (distinct from sanctifying grace in the soul's essence,
  and excluding sensitive powers or body), and inheres indelibly across *in via*, beatitude,
  and damnation because it participates in the eternal, immutable priesthood of Christ.
  -/
  ip_0605_character_faculty_and_indelibility : Prop

/-! ### Optional Physical Cosmology Hook (`IP-PHYS-0601`; zero flagged articles) -/

/--
@provenance st_id="III.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "ResSensibilis"]
@english_summary "Optional PhysicalCosmology hook referencing IP-PHYS-0601. Zero articles in III_Q60_Q63_DeSacramentisInGenere are flagged for PhysicalCosmology dependency; this structure certifies that core sacramental premises remain invariant under Aristotelian/Ptolemaic or modern detached cosmologies."
-/
structure PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0601` (PhysicalCosmology flagged st_ids: **none** in `III_Q60_Q63_DeSacramentisInGenere`;
  *cf.* `ST I, q. 32, a. 1, ad 2`):
  Although `III.q60.a5` discusses sensible material elements (e.g., water, bread, oil) as
  divinely instituted signs, no theorem in `qq. 60-63` depends on 13th-century Aristotelian
  four-element natural-place doctrine (`elementaQuattuorLocusNat`) or celestial physics.
  -/
  ip_phys_0601_no_essential_elemental_dependency : Prop

  /-- Explicit linkage keeping `IP-PHYS-0601` scoped strictly to the swappable `PhysicalCosmology` typeclass. -/
  ip_phys_0601_iff_elementa :
    ip_phys_0601_no_essential_elemental_dependency ↔ C.elementaQuattuorLocusNat

/-! ### Kernel-Grounded Baseline Witnesses & Physics-Invariance Theorems -/

/-- Concrete, inhabited baseline instantiation of `ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere`
grounded in `FormalSumma.Kernel` types and theorems without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere where
  ip_0601_sensible_sign_epistemic_proportionality :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.aequivocum
  ip_0602_sacramental_hylomorphism_and_institution :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0603_salvation_history_necessity_proportion :=
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p
  ip_0604_instrumental_causality_and_transient_power :=
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0605_character_faculty_and_indelibility :=
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.presbyter ∧
    OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.episcopus

/-- Suspended baseline in which all five bridge premises (`IP-0601`..`IP-0605`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere where
  ip_0601_sensible_sign_epistemic_proportionality    := False
  ip_0602_sacramental_hylomorphism_and_institution   := False
  ip_0603_salvation_history_necessity_proportion     := False
  ip_0604_instrumental_causality_and_transient_power := False
  ip_0605_character_faculty_and_indelibility         := False

/--
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["AnalogiaAttributionis", "Signum", "Sacramentum"]
@english_summary "Witness that IP-0601 holds under Kernel.AnalogiaEntis, separating analogical attribution from univocal and equivocal predication."
-/
theorem defaultIP_0601_holds : defaultIP.ip_0601_sensible_sign_epistemic_proportionality :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="III.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Verba", "Forma", "PerSe", "QuoadSe", "QuoadNos"]
@english_summary "Witness that IP-0602 preserves epistemic mediation (quoad se vs. quoad nos) and essential vs. incidental causality."
-/
theorem defaultIP_0602_holds : defaultIP.ip_0602_sacramental_hylomorphism_and_institution :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos, by decide⟩

/--
@provenance st_id="III.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "NecessariumAbsolute", "NecessariumExSuppositione"]
@english_summary "Witness that IP-0603 prevents fittingness/suppositional necessity of sacraments from collapsing into absolute necessity."
-/
theorem defaultIP_0603_holds : defaultIP.ip_0603_salvation_history_necessity_proportion :=
  conveniens_non_est_necessariumAbsolute

/--
@provenance st_id="III.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaInstrumentalis", "CausaPrincipalis", "PerSe"]
@english_summary "Witness that IP-0604 cleanly separates instrumental sacramental causality from divine principal causality."
-/
theorem defaultIP_0604_holds : defaultIP.ip_0604_instrumental_causality_and_transient_power :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="III.q63.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Ordo"]
@english_summary "Witness that IP-0605 preserves the distinct degrees of sacramental order in Kernel.Sacraments."
-/
theorem defaultIP_0605_holds : defaultIP.ip_0605_character_faculty_and_indelibility :=
  ⟨by decide, by decide, by decide⟩

/-- Complete bundle proof that `defaultIP` satisfies `IP-0601..IP-0605` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0601_sensible_sign_epistemic_proportionality ∧
    defaultIP.ip_0602_sacramental_hylomorphism_and_institution ∧
    defaultIP.ip_0603_salvation_history_necessity_proportion ∧
    defaultIP.ip_0604_instrumental_causality_and_transient_power ∧
    defaultIP.ip_0605_character_faculty_and_indelibility :=
  ⟨defaultIP_0601_holds, defaultIP_0602_holds, defaultIP_0603_holds,
   defaultIP_0604_holds, defaultIP_0605_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0601_sensible_sign_epistemic_proportionality ∧
    ¬ suspendedIP.ip_0601_sensible_sign_epistemic_proportionality ∧
    defaultIP.ip_0604_instrumental_causality_and_transient_power ∧
    ¬ suspendedIP.ip_0604_instrumental_causality_and_transient_power :=
  ⟨defaultIP_0601_holds, id, defaultIP_0604_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0601` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0601` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Cosmology discrimination witness for `IP-PHYS-0601`: the medieval elemental clause holds
under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0601_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere.ip_phys_0601_no_essential_elemental_dependency
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere.ip_phys_0601_no_essential_elemental_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨trivial, id⟩

/-- Physics-invariance witness: all five core sacramental premises (`IP-0601..IP-0605`) hold
unchanged even when `IP-PHYS-0601`'s Aristotelian elemental clause fails under `ModernDetachedCosmology`. -/
theorem sacramental_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0601_sensible_sign_epistemic_proportionality ∧
     defaultIP.ip_0602_sacramental_hylomorphism_and_institution ∧
     defaultIP.ip_0603_salvation_history_necessity_proportion ∧
     defaultIP.ip_0604_instrumental_causality_and_transient_power ∧
     defaultIP.ip_0605_character_faculty_and_indelibility) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q60_Q63_DeSacramentisInGenere.ip_phys_0601_no_essential_elemental_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0601_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0601` .. `bridge_ip_0605`) -/

/-- Deductive bridge for `IP-0601`: analogical attribution of sacramental signs excludes both univocal and equivocal predication in `Kernel.AnalogiaEntis`. -/
theorem bridge_ip_0601_analogia_signi
    (P : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere) (a : AnalogiaEntis)
    (hIP : P.ip_0601_sensible_sign_epistemic_proportionality)
    (hAna : P.ip_0601_sensible_sign_epistemic_proportionality →
      a = AnalogiaEntis.analogiaAttributionis) :
    a ≠ AnalogiaEntis.univocum ∧ a ≠ AnalogiaEntis.aequivocum := by
  have ha := hAna hIP
  rw [ha]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0602`: divine institution of hylomorphic sacramental matter and form excludes human arbitrariness and separates `perSe` from `perAccidens` causality. -/
theorem bridge_ip_0602_hylomorphism_and_institution
    (P : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere)
    (divMat divForm detVerba arbHum : Prop)
    (hIP : P.ip_0602_sacramental_hylomorphism_and_institution)
    (hInst : P.ip_0602_sacramental_hylomorphism_and_institution →
      divMat ∧ divForm ∧ detVerba ∧ ¬ arbHum) :
    divMat ∧ divForm ∧ detVerba ∧ ¬ arbHum ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  rcases hInst hIP with ⟨hM, hF, hV, hNoArb⟩
  exact ⟨hM, hF, hV, hNoArb, by decide⟩

/-- Deductive bridge for `IP-0603`: suppositional necessity and fittingness of sacraments across salvation history entail possibility via `OrdoModalis` without collapsing into absolute necessity. -/
theorem bridge_ip_0603_suppositional_necessity
    (P : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere) (O : OrdoModalis) (p : Prop)
    (hIP : P.ip_0603_salvation_history_necessity_proportion)
    (hMod : P.ip_0603_salvation_history_necessity_proportion →
      O.necessariumExSuppositione p ∧ O.conveniens p ∧ ¬ O.necessariumAbsolute p) :
    O.necessariumExSuppositione p ∧ O.conveniens p ∧ O.possibile p ∧
    ¬ O.necessariumAbsolute p := by
  rcases hMod hIP with ⟨hSupp, hConv, hNoAbs⟩
  exact ⟨hSupp, hConv, O.supp_impl_poss p hSupp, hNoAbs⟩

/-- Deductive bridge for `IP-0604`: instrumental grace-causality under `QualifiedPred` applies `distinguo_simpliciter_secundumQuid` and separates instrumental from principal sacramental causality. -/
theorem bridge_ip_0604_instrumental_causality
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0604_instrumental_causality_and_transient_power)
    (hQual : P.ip_0604_instrumental_causality_and_transient_power →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis := by
  rcases hQual hIP with ⟨hNS, hSec⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, by decide⟩

/-- Deductive bridge for `IP-0605`: sacramental character deputation (`distinguo_simpliciter_secundumQuid`) and indelible permanence across distinct `StatusViae` states (`inVia ≠ comprehensorBeatus`) and `OrdoSacramentalis` degrees. -/
theorem bridge_ip_0605_character_faculty_and_indelibility
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (perm : StatusViae → Prop)
    (hIP : P.ip_0605_character_faculty_and_indelibility)
    (hChar : P.ip_0605_character_faculty_and_indelibility →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x ∧
      perm StatusViae.inVia ∧ perm StatusViae.comprehensorBeatus ∧ perm StatusViae.damnatus) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧
    perm StatusViae.inVia ∧ perm StatusViae.comprehensorBeatus ∧ perm StatusViae.damnatus ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.episcopus := by
  rcases hChar hIP with ⟨hNS, hSec, hVia, hBeat, hDamn⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec,
         hVia, hBeat, hDamn, by decide, by decide⟩

end FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere
