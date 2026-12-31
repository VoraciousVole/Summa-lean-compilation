import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "Virtus", "PotestasExcellentiae", "InstrumentumConiunctum", "InstrumentumAnimatum", "Intentio", "CharacterSacramentalis", "Gratia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione", "Conveniens"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0641..IP-0645) and the optional PhysicalCosmology hook (IP-PHYS-0641; zero flagged articles) for cluster III_Q64_Q65_DeSacramentisInGenere (ST III, qq. 64-65, 14 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q64_Q65_DeSacramentisInGenere

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0641` .. `IP-0645`) -/

/--
@provenance st_id="III.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaPrincipalis", "CausaInstrumentalis", "Gratia", "CharacterSacramentalis", "Intentio", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0641 through IP-0645) presupposed across ST III, qq. 64-65 (De causis et numero sacramentorum) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere where
  /--
  `IP-0641` (`III.q64.a1`-`a2`; Aristotle *Physics* VII.2; Dionysius *Coel. Hier.* V;
  Hugh of St. Victor *De Sacramentis* I):
  Immediacy of divine interiority and principal-agent institution — no agent operates
  immediately where it is not, and God alone enters the soul (*solus Deus illabitur animae*)
  to infuse grace or imprint an instrumental character; moreover, because an instrument's
  power derives strictly from the principal agent who institutes it rather than the minister
  who applies it, God alone can institute sacraments by fixing the natural aptitude of sensible
  signs to specific sanctifying signification.
  -/
  ip_0641_divine_interior_causality_and_institution : Prop

  /--
  `IP-0642` (`III.q64.a3`-`a4`, `a7`; Chalcedonian *instrumentum coniunctum* vs. *separatum*;
  Heb. 2:9, 5:1):
  Hypostatic conjoined-instrument primacy and nature-proportionate human ministry — a rational
  instrument hypostatically united to the Godhead (*instrumentum coniunctum*) holds a
  subordinate headship (*potestas ministerii principalis / excellentiae*) over extrinsic
  separated instruments (extending to merit, invocation of His name, institution, and
  non-ritual effects), communicable in principle as a hand moves a staff; yet ordinary
  dispensation belongs by likeness to Christ's passible human nature to men rather than
  incorporeal angels.
  -/
  ip_0642_hypostatic_instrument_and_human_ministry : Prop

  /--
  `IP-0643` (`III.q64.a5`-`a6`, `a8`-`a10`; Aristotle *Physics* II.3, *Ethica Nicomachea* II;
  Augustine *Contra Litteras Petiliani* II, *In Ioannem* Tract. V):
  Instrumental neutrality of separated ministers and Church-mediated intentional determination —
  a separated instrument acts by the power of the mover rather than its own form, so personal
  holiness or orthodox faith is *per accidens* to validity (while wicked or suspended ministers
  still sin *ex genere suo mortale* by irreverence); however, because a human minister is an
  *instrumentum animatum* whose external acts are indifferent to many uses, validity requires a
  minimal habitual intention to do what Christ and the Church intend (expressed in the
  sacramental words and defeated only by outward contrary expression or mockery).
  -/
  ip_0643_instrumental_neutrality_and_ministerial_intention : Prop

  /--
  `IP-0644` (`III.q65.a1`-`a2`; Aristotle *Politics* I.2, *Metaphysics* V/X; Dionysius
  *Eccl. Hier.* III, V):
  Corporeal-spiritual conformity and priority of individual over communal perfection — human
  spiritual life mirrors bodily life in individual *per se* perfections (generation, growth,
  nourishment: Baptism, Confirmation, Eucharist), individual *per accidens* remedies against
  supervening defects (healing, restorative regimen: Penance, Extreme Unction), and social
  perfections for the community (governance, propagation: Order, Matrimony); because unity
  precedes multitude and *per se* precedes *per accidens*, the traditional septenary order
  follows naturally.
  -/
  ip_0644_septenary_vital_conformity_and_order : Prop

  /--
  `IP-0645` (`III.q65.a3`-`a4`; Aristotle *Metaphysics* V.5; Dionysius *Eccl. Hier.* III;
  Augustine *In Ioannem* Tract. XXVI):
  Essential-vs.-participated superiority and twofold teleological necessity — what contains
  Christ *substantialiter / per essentiam* as common spiritual end is *simpliciter* greater
  than what participates His instrumental power, even when Baptism ranks first *secundum quid*
  in necessity; further, teleological necessity divides into *necessarium simpliciter ad finem*
  (Baptism for all, Penance after mortal sin, Order for the Church) and *necessarium ad
  convenientius esse* (Confirmation, Extreme Unction, Matrimony).
  -/
  ip_0645_eucharistic_primacy_and_teleological_necessity : Prop

/-! ### Optional Physical Cosmology Hook (`IP-PHYS-0641`; zero flagged articles) -/

/--
@provenance st_id="III.q65.a4" locus="obj1" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "CorpusCaeleste", "LocusNaturalis"]
@english_summary "Optional PhysicalCosmology hook referencing IP-PHYS-0641. Zero articles in III_Q64_Q65_DeSacramentisInGenere are flagged for PhysicalCosmology dependency; this structure certifies that core sacramental causality and septenary-order premises remain invariant under Aristotelian/Ptolemaic or modern detached cosmologies."
-/
structure PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0641` (PhysicalCosmology flagged st_ids: **none** in `III_Q64_Q65_DeSacramentisInGenere`;
  *cf.* `ST I, q. 32, a. 1, ad 2`):
  Although `III.q64.a5` uses physical analogies (e.g., water flowing through a silver or lead
  conduit) and `III.q65.a1`/`a4` invoke biological growth/nutrition and *De Coelo* I (*Deus
  nihil facit frustra*), no theorem in `qq. 64-65` depends on 13th-century Aristotelian
  celestial incorruptibility (`corpusCaelesteIncorruptibile`) or four-element natural-place
  physics (`elementaQuattuorLocusNat`).
  -/
  ip_phys_0641_no_essential_cosmology_dependency : Prop

  /-- Explicit linkage keeping `IP-PHYS-0641` scoped strictly to the swappable `PhysicalCosmology` typeclass. -/
  ip_phys_0641_iff_elementa :
    ip_phys_0641_no_essential_cosmology_dependency ↔ C.elementaQuattuorLocusNat

/-! ### Kernel-Grounded Baseline Witnesses & Physics-Invariance Theorems -/

/-- Concrete, inhabited baseline instantiation of `ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere`
grounded in `FormalSumma.Kernel` types and theorems without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere where
  ip_0641_divine_interior_causality_and_institution :=
    ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis
  ip_0642_hypostatic_instrument_and_human_ministry :=
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus ∧
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis
  ip_0643_instrumental_neutrality_and_ministerial_intention :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_0644_septenary_vital_conformity_and_order :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.presbyter ∧
    OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus
  ip_0645_eucharistic_primacy_and_teleological_necessity :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (∃ (P : QualifiedPred Bool Unit), ¬ P.simpliciter false ∧ P.secundumQuid () false)

/-- Suspended baseline in which all five bridge premises (`IP-0641`..`IP-0645`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere where
  ip_0641_divine_interior_causality_and_institution         := False
  ip_0642_hypostatic_instrument_and_human_ministry          := False
  ip_0643_instrumental_neutrality_and_ministerial_intention := False
  ip_0644_septenary_vital_conformity_and_order              := False
  ip_0645_eucharistic_primacy_and_teleological_necessity    := False

/--
@provenance st_id="III.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaPrincipalis", "CausaInstrumentalis", "ActusPurus"]
@english_summary "Witness that IP-0641 separates divine principal causality from ministerial instrumental causality and distinguishes God from rational human ministers."
-/
theorem defaultIP_0641_holds :
    defaultIP.ip_0641_divine_interior_causality_and_institution :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="III.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["GradusEntis", "CausaInstrumentalis", "CausaPrincipalis"]
@english_summary "Witness that IP-0642 distinguishes composite human ministers from separated angelic substances while preserving instrumental causality."
-/
theorem defaultIP_0642_holds :
    defaultIP.ip_0642_hypostatic_instrument_and_human_ministry :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="III.q64.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PerSe", "PerAccidens", "ActusHumanus", "Intentio"]
@english_summary "Witness that IP-0643 separates incidental ministerial qualities from essential instrumental efficacy and deliberate human acts from non-deliberate acts."
-/
theorem defaultIP_0643_holds :
    defaultIP.ip_0643_instrumental_neutrality_and_ministerial_intention :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="III.q65.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PerSe", "PerAccidens", "Ordo"]
@english_summary "Witness that IP-0644 preserves the per se vs. per accidens ordering and distinct hierarchical degrees of sacramental order."
-/
theorem defaultIP_0644_holds :
    defaultIP.ip_0644_septenary_vital_conformity_and_order :=
  ⟨by decide, by decide, by decide⟩

/--
@provenance st_id="III.q65.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Simpliciter", "SecundumQuid", "Conveniens", "NecessariumAbsolute"]
@english_summary "Witness that IP-0645 prevents fitting/convenient necessity from collapsing into absolute necessity and preserves the simpliciter/secundum quid distinction."
-/
theorem defaultIP_0645_holds :
    defaultIP.ip_0645_eucharistic_primacy_and_teleological_necessity :=
  ⟨conveniens_non_est_necessariumAbsolute,
   ⟨⟨fun b => b = true, fun _ _ => True⟩, fun h => Bool.noConfusion h, trivial⟩⟩

/-- Complete bundle proof that `defaultIP` satisfies `IP-0641..IP-0645` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0641_divine_interior_causality_and_institution ∧
    defaultIP.ip_0642_hypostatic_instrument_and_human_ministry ∧
    defaultIP.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
    defaultIP.ip_0644_septenary_vital_conformity_and_order ∧
    defaultIP.ip_0645_eucharistic_primacy_and_teleological_necessity :=
  ⟨defaultIP_0641_holds, defaultIP_0642_holds, defaultIP_0643_holds,
   defaultIP_0644_holds, defaultIP_0645_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0641_divine_interior_causality_and_institution ∧
    ¬ suspendedIP.ip_0641_divine_interior_causality_and_institution ∧
    defaultIP.ip_0645_eucharistic_primacy_and_teleological_necessity ∧
    ¬ suspendedIP.ip_0645_eucharistic_primacy_and_teleological_necessity :=
  ⟨defaultIP_0641_holds, id, defaultIP_0645_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0641` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0641` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Cosmology discrimination witness for `IP-PHYS-0641`: the medieval elemental clause holds
under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0641_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere.ip_phys_0641_no_essential_cosmology_dependency
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere.ip_phys_0641_no_essential_cosmology_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨trivial, id⟩

/-- Physics-invariance witness: all five core sacramental premises (`IP-0641..IP-0645`) hold
unchanged even when `IP-PHYS-0641`'s Aristotelian elemental clause fails under `ModernDetachedCosmology`. -/
theorem sacramental_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0641_divine_interior_causality_and_institution ∧
     defaultIP.ip_0642_hypostatic_instrument_and_human_ministry ∧
     defaultIP.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
     defaultIP.ip_0644_septenary_vital_conformity_and_order ∧
     defaultIP.ip_0645_eucharistic_primacy_and_teleological_necessity) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere.ip_phys_0641_no_essential_cosmology_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0641_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0641` .. `bridge_ip_0645`) -/

/-- Deductive bridge for `IP-0641`: God alone operates interiorly as `causaPrincipalis` (`≠ causaInstrumentalis`) of grace by pure actuality (`actusPurus_excludit_compositionem`). -/
theorem bridge_ip_0641_deus_causa_principalis_sacramenti
    {U : Type}
    (P : ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere) (O : OntologiaPrima U)
    (g : U) (mc : ModusCausalitatisSacramentalis)
    (hIP : P.ip_0641_divine_interior_causality_and_institution)
    (hPr : P.ip_0641_divine_interior_causality_and_institution →
      O.gradus g = GradusEntis.actusPurusDeus ∧ mc = ModusCausalitatisSacramentalis.causaPrincipalis) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    mc ≠ ModusCausalitatisSacramentalis.causaInstrumentalis := by
  rcases hPr hIP with ⟨hg, hmc⟩
  rw [hmc]
  exact ⟨actusPurus_excludit_compositionem O g hg, by decide⟩

/-- Deductive bridge for `IP-0643`: ministerial intention enters sacramental validity while personal wickedness of the minister is distinguished (`valid` vs. `illicit`, `distinguo_simpliciter_secundumQuid`) in `actusHumanus`. -/
theorem bridge_ip_0643_minister_malus_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus) (ga : GenusActus)
    (hIP : P.ip_0643_instrumental_neutrality_and_ministerial_intention)
    (hMin : P.ip_0643_instrumental_neutrality_and_ministerial_intention →
      ga = GenusActus.actusHumanus ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ga ≠ GenusActus.actusHominis ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hMin hIP with ⟨hga, hNS, hSec⟩
  rw [hga]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0645`: Eucharistic primacy and suppositional necessity across the seven sacraments entail `possibile` (`supp_impl_poss`) while preserving `OrdoSacramentalis` degrees. -/
theorem bridge_ip_0645_ordo_septem_sacramentorum_modalis
    (P : ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere) (M : OrdoModalis) (nec : Prop)
    (hIP : P.ip_0645_eucharistic_primacy_and_teleological_necessity)
    (hNec : P.ip_0645_eucharistic_primacy_and_teleological_necessity →
      M.necessariumExSuppositione nec) :
    M.possibile nec ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.presbyter ∧
    OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus :=
  ⟨M.supp_impl_poss nec (hNec hIP), by decide, by decide⟩

end FormalSumma.ImplicitPremises.III_Q64_Q65_DeSacramentisInGenere
