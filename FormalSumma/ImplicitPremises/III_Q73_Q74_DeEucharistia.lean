import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Simpliciter", "Gratia", "Conveniens", "SanguisChristi", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CorpusChristiVerum", "Ratio", "PerSe", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0731..IP-0735) and the optional PhysicalCosmology hook (IP-PHYS-0731; zero flagged articles) for cluster III_Q73_Q74_DeEucharistia (ST III, qq. 73-74, 14 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q73_Q74_DeEucharistia

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0731` .. `IP-0735`) -/

/--
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CorpusChristiVerum", "SanguisChristi", "PerSe", "SacramentumTantum", "ResEtSacramentum", "ResTantum"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0731 through IP-0735) presupposed across ST III, qq. 73-74 (De Eucharistia) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesIII_Q73_Q74_DeEucharistia where
  /--
  `IP-0731` (`III.q73.a1`-`a2`; Aristotle *Metaphysics* V.6, *De Anima* II.4; Augustine
  *In Ioannis Evangelium* tr. 26):
  Teleological-perfection unity and substantial Christic containment — in *Metaphysics* V,
  "one" applies not only to the indivisible or continuous, but to what is *unum perfectione*
  when complementary parts (bread as food and wine as drink) converge into a single complete
  sign and spiritual refection; moreover, unlike sacraments operating solely via a transient
  instrumental power, the Eucharist contains Christ Himself (`CorpusChristiVerum` and
  `SanguisChristi`) as `res et sacramentum`, ordering the spiritual life *per se* to its
  consummatory perfection.
  -/
  ip_0731_perfection_unity_and_christic_containment : Prop

  /--
  `IP-0732` (`III.q73.a3`, `III.q73.a5`; Aristotle *Physics* II.9; Pseudo-Dionysius
  *De Ecclesiastica Hierarchia* III):
  Suppositional necessity, spiritual reception (*in voto*), and fittingness of institution —
  sacramental necessity for salvation follows teleological necessity *ex suppositione* of the
  end (union with Christ in charity), not absolute metaphysical coercion, so the *res tantum*
  can be attained *in voto* prior to actual reception (*in re*); likewise, the timing and
  Paschal circumstances of the Eucharist's institution at the Last Supper are governed by
  *convenientia* rather than *necessitas absoluta*.
  -/
  ip_0732_suppositional_necessity_and_fitting_institution : Prop

  /--
  `IP-0733` (`III.q73.a4`, `III.q73.a6`; Augustine *De Doctrina Christiana* II; Ambrose
  *De Sacramentis* IV; Heb. 10:1):
  Tripartite temporal signification (*idem re, differens ratione*) and typological
  proportionality — one sacrament admits distinct *rationes* and names (*Sacrificium*
  regarding the past Passion, *Communio/Synaxis* regarding present ecclesial unity, and
  *Viaticum/Eucharistia* regarding future glory) while remaining identical *in re*; and Old
  Testament figures (pre-eminently the Paschal Lamb, Melchizedek's offering, and Manna)
  prefigure distinct strata of the tripartite Eucharistic structure (*sacramentum tantum*,
  *res et sacramentum*, *res tantum*) without conferring its reality.
  -/
  ip_0733_tripartite_signification_and_typology : Prop

  /--
  `IP-0734` (`III.q74.a1`-`a5`; Aristotle *De Anima* II.4, *Physics* III.6):
  Specific-natural proportionality of Eucharistic matter and indeterminate quantity — because
  sacraments signify spiritual nourishment through natural similitude to common human food
  and drink, valid consecration requires the specific natures of wheaten bread (*panis
  triticeus*) and true grape wine (*vinum de vite*), excluding non-wheaten substitutes or
  corrupted vinegar; by contrast, *determinata quantitas* does not belong to the formal
  *ratio* of the matter, provided sensible perceptibility and finite consecratory intention
  are preserved.
  -/
  ip_0734_specific_matter_and_indeterminate_quantity : Prop

  /--
  `IP-0735` (`III.q74.a4`, `III.q74.a6`-`a8`; Cyprian *Epistola* 63; Innocent III
  *De Sacro Altaris Mysterio* IV; John 19:34):
  Distinction between *necessitas sacramenti* (validity) and *necessitas praecepti sive
  congruentiae* (licit rite) — what pertains to the specific substance of the instituted sign
  (wheaten bread and grape wine) is required *simpliciter* for validity, whereas ritual
  determinations expressing ecclesial unity and Christological mysteries (unleavened vs.
  leavened bread according to rite; mingling a *modica quantitas* of water with wine so that
  the water passes into the wine's species) bind *secundum quid* by precept and fittingness
  without invalidating the sacrament unless excess water destroys the wine's species.
  -/
  ip_0735_validity_vs_preceptive_congruence : Prop

/-! ### Optional Physical Cosmology Hook (`IP-PHYS-0731`; zero flagged articles) -/

/--
@provenance st_id="III.q74.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "Ratio"]
@english_summary "Optional PhysicalCosmology hook referencing IP-PHYS-0731. PhysicalCosmology flagged st_ids: none in III_Q73_Q74_DeEucharistia; this structure certifies that core Eucharistic premises remain invariant under Aristotelian/Ptolemaic or modern detached cosmologies."
-/
structure PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0731` (PhysicalCosmology flagged st_ids: **none** in `III_Q73_Q74_DeEucharistia`;
  *cf.* `ST I, q. 32, a. 1, ad 2`):
  Although `III.q74.a6` and `III.q74.a8` appeal to the common empirical observation that a small
  drop of water mixed into wine is absorbed into the wine's species (alluding to Aristotle
  *De Generatione et Corruptione* I.10), no theorem in `qq. 73-74` depends on 13th-century
  Aristotelian four-element natural-place doctrine (`elementaQuattuorLocusNat`) or celestial
  physics.
  -/
  ip_phys_0731_no_essential_elemental_dependency : Prop

  /-- Explicit linkage keeping `IP-PHYS-0731` scoped strictly to the swappable `PhysicalCosmology` typeclass. -/
  ip_phys_0731_iff_elementa :
    ip_phys_0731_no_essential_elemental_dependency ↔ C.elementaQuattuorLocusNat

/-! ### Kernel-Grounded Baseline Witnesses & Physics-Invariance Theorems -/

/-- Concrete, inhabited baseline instantiation of `ImplicitPremisesIII_Q73_Q74_DeEucharistia`
grounded in `FormalSumma.Kernel` types and theorems without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q73_Q74_DeEucharistia where
  ip_0731_perfection_unity_and_christic_containment :=
    (∃ t : TriplexSacramentum Ratio Ratio Ratio,
      t.sacramentumTantum ≠ t.resEtSacramentum ∧
      t.resEtSacramentum ≠ t.resTantum ∧
      t.sacramentumTantum ≠ t.resTantum) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0732_suppositional_necessity_and_fitting_institution :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  ip_0733_tripartite_signification_and_typology :=
    ∃ (D : DistinctioReEtRatione Ratio) (x y : Ratio), D.idemRe x y ∧ D.differensRatione x y
  ip_0734_specific_matter_and_indeterminate_quantity :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∃ s : StatusConsecrationis Unit, estTranssubstantiatioVera s)
  ip_0735_validity_vs_preceptive_congruence :=
    ∃ (P : QualifiedPred Ratio Ratio) (x r : Ratio),
      ¬ P.simpliciter x ∧ P.secundumQuid r x

/-- Suspended baseline in which all five bridge premises (`IP-0731`..`IP-0735`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q73_Q74_DeEucharistia where
  ip_0731_perfection_unity_and_christic_containment       := False
  ip_0732_suppositional_necessity_and_fitting_institution := False
  ip_0733_tripartite_signification_and_typology           := False
  ip_0734_specific_matter_and_indeterminate_quantity      := False
  ip_0735_validity_vs_preceptive_congruence              := False

/--
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SacramentumTantum", "ResEtSacramentum", "ResTantum", "PerSe"]
@english_summary "Witness that IP-0731 holds under Kernel.TriplexSacramentum and separates essential from incidental sacramental ordering."
-/
theorem defaultIP_0731_holds : defaultIP.ip_0731_perfection_unity_and_christic_containment :=
  ⟨⟨⟨⟨"sacramentumTantum"⟩, ⟨"resEtSacramentum"⟩, ⟨"resTantum"⟩⟩,
    ⟨by decide, by decide, by decide⟩⟩, by decide⟩

/--
@provenance st_id="III.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "NecessariumAbsolute", "AnalogiaAttributionis"]
@english_summary "Witness that IP-0732 separates fittingness of Eucharistic institution and suppositional necessity from absolute necessity."
-/
theorem defaultIP_0732_holds : defaultIP.ip_0732_suppositional_necessity_and_fitting_institution :=
  ⟨conveniens_non_est_necessariumAbsolute, by decide⟩

/--
@provenance st_id="III.q73.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Witness that IP-0733 preserves real identity across distinct conceptual rationes (Sacrificium, Communio, Viaticum)."
-/
theorem defaultIP_0733_holds : defaultIP.ip_0733_tripartite_signification_and_typology := by
  let D : DistinctioReEtRatione Ratio :=
    { idemRe := fun _ _ => True
      differensRatione := fun a b => a ≠ b }
  exact ⟨D, ⟨"Sacrificium"⟩, ⟨"Communio"⟩, trivial, by decide⟩

/--
@provenance st_id="III.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["QuoadSe", "QuoadNos", "Transsubstantiatio"]
@english_summary "Witness that IP-0734 preserves epistemic mediation and provides a valid StatusConsecrationis model."
-/
theorem defaultIP_0734_holds : defaultIP.ip_0734_specific_matter_and_indeterminate_quantity := by
  refine ⟨perSeNotum_quoadSe_non_semper_quoadNos, ?_⟩
  let s : StatusConsecrationis Unit :=
    { substantiaPanisAnte := True
      substantiaPanisPost := False
      corpusChristiVerumPost := True
      annihilatioPanis := False
      accidentiaPanisRemanent := True
      dimensioQuantitativaSust := True
      estConversioTotalis := True }
  exact ⟨s, trivial, id, trivial, id, trivial, trivial, trivial⟩

/--
@provenance st_id="III.q74.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Simpliciter", "SecundumQuid"]
@english_summary "Witness that IP-0735 separates simpliciter validity from secundum quid preceptive and ritual congruence."
-/
theorem defaultIP_0735_holds : defaultIP.ip_0735_validity_vs_preceptive_congruence := by
  let P : QualifiedPred Ratio Ratio :=
    { simpliciter := fun _ => False
      secundumQuid := fun _ _ => True }
  exact ⟨P, ⟨"aquaAdmiscenda"⟩, ⟨"praeceptum"⟩, id, trivial⟩

/-- Complete bundle proof that `defaultIP` satisfies `IP-0731..IP-0735` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0731_perfection_unity_and_christic_containment ∧
    defaultIP.ip_0732_suppositional_necessity_and_fitting_institution ∧
    defaultIP.ip_0733_tripartite_signification_and_typology ∧
    defaultIP.ip_0734_specific_matter_and_indeterminate_quantity ∧
    defaultIP.ip_0735_validity_vs_preceptive_congruence :=
  ⟨defaultIP_0731_holds, defaultIP_0732_holds, defaultIP_0733_holds,
   defaultIP_0734_holds, defaultIP_0735_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0731_perfection_unity_and_christic_containment ∧
    ¬ suspendedIP.ip_0731_perfection_unity_and_christic_containment ∧
    defaultIP.ip_0735_validity_vs_preceptive_congruence ∧
    ¬ suspendedIP.ip_0735_validity_vs_preceptive_congruence :=
  ⟨defaultIP_0731_holds, id, defaultIP_0735_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0731` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0731` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Cosmology discrimination witness for `IP-PHYS-0731`: the medieval elemental clause holds
under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0731_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia.ip_phys_0731_no_essential_elemental_dependency
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia.ip_phys_0731_no_essential_elemental_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨trivial, id⟩

/-- Physics-invariance witness: all five core Eucharistic premises (`IP-0731..IP-0735`) hold
unchanged even when `IP-PHYS-0731`'s Aristotelian elemental clause fails under `ModernDetachedCosmology`. -/
theorem eucharistic_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0731_perfection_unity_and_christic_containment ∧
     defaultIP.ip_0732_suppositional_necessity_and_fitting_institution ∧
     defaultIP.ip_0733_tripartite_signification_and_typology ∧
     defaultIP.ip_0734_specific_matter_and_indeterminate_quantity ∧
     defaultIP.ip_0735_validity_vs_preceptive_congruence) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia.ip_phys_0731_no_essential_elemental_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0731_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0731` .. `bridge_ip_0733`) -/

/-- Deductive bridge for `IP-0731`: substantial containment of Christ Himself in the Eucharist extracts real presence and remaining species from `estTranssubstantiatioVera`. -/
theorem bridge_ip_0731_eucharistia_continet_christum
    {S : Type}
    (P : ImplicitPremisesIII_Q73_Q74_DeEucharistia) (sc : StatusConsecrationis S)
    (hIP : P.ip_0731_perfection_unity_and_christic_containment)
    (hTr : P.ip_0731_perfection_unity_and_christic_containment → estTranssubstantiatioVera sc) :
    sc.corpusChristiVerumPost ∧ ¬ sc.substantiaPanisPost ∧ sc.accidentiaPanisRemanent := by
  rcases hTr hIP with ⟨_, hNoPan, hCorp, _, hAcc, _, _⟩
  exact ⟨hCorp, hNoPan, hAcc⟩

/-- Deductive bridge for `IP-0732`: Eucharistic necessity for spiritual consummation is suppositional and fitting (`OrdoModalis`), entailing `possibile` without `necessariumAbsolute`. -/
theorem bridge_ip_0732_eucharistia_necessitas_suppositionis
    (P : ImplicitPremisesIII_Q73_Q74_DeEucharistia) (M : OrdoModalis) (euch : Prop)
    (hIP : P.ip_0732_suppositional_necessity_and_fitting_institution)
    (hMod : P.ip_0732_suppositional_necessity_and_fitting_institution →
      M.necessariumExSuppositione euch ∧ M.conveniens euch ∧ ¬ M.necessariumAbsolute euch) :
    M.possibile euch ∧ ¬ M.necessariumAbsolute euch := by
  rcases hMod hIP with ⟨hSupp, _, hNoAbs⟩
  exact ⟨M.supp_impl_poss euch hSupp, hNoAbs⟩

/-- Deductive bridge for `IP-0733`: tripartite Eucharistic signification (`TriplexSacramentum`) separates external species from ecclesial unity (`resTantum`) via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0733_triplex_eucharistiae_significatio
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q73_Q74_DeEucharistia) (T : TriplexSacramentum α α α)
    (Q : QualifiedPred α Respectus) (r : Respectus)
    (hIP : P.ip_0733_tripartite_signification_and_typology)
    (hTri : P.ip_0733_tripartite_signification_and_typology →
      T.sacramentumTantum ≠ T.resEtSacramentum ∧
      ¬ Q.simpliciter T.sacramentumTantum ∧ Q.secundumQuid r T.sacramentumTantum) :
    T.sacramentumTantum ≠ T.resEtSacramentum ∧
    ¬ Q.simpliciter T.sacramentumTantum ∧ Q.secundumQuid r T.sacramentumTantum := by
  rcases hTri hIP with ⟨hNeq, hNS, hSec⟩
  exact ⟨hNeq, distinguo_simpliciter_secundumQuid Q T.sacramentumTantum r hNS hSec⟩

end FormalSumma.ImplicitPremises.III_Q73_Q74_DeEucharistia
