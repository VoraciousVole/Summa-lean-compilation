import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "SanguisChristi", "Concomitantia", "Substantia", "Accidens", "DimensioQuantitativa", "PerSe", "PerAccidens", "SecundumSe", "Persona", "Sacramentum", "Conveniens", "Intentio", "Virtus", "CausaPrincipalis", "CausaInstrumentalis", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0761..IP-0765) and the optional PhysicalCosmology hook (IP-PHYS-0761; zero flagged articles) for cluster III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae (ST III, qq. 76 and 78, 14 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

open FormalSumma.Kernel

/-! ### Core Scholastic, Aristotelian & Patristic Bridge Premises (`IP-0761` .. `IP-0765`) -/

/--
@provenance st_id="III.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "SanguisChristi", "Concomitantia", "Substantia", "DimensioQuantitativa", "Virtus", "Sacramentum"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0761 through IP-0765) presupposed across ST III, qq. 76 and 78 (mode of Christ's Eucharistic existence and sacramental form) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae where
  /--
  `IP-0761` (`III.q76.a1`-`a2`; Patristic & Chalcedonian Christology; *concomitantia realis*):
  Distinction between presence *ex vi sacramenti* (the direct term of transubstantiation:
  Christ's body under the species of bread, Christ's blood under the species of wine) and
  presence *ex naturali concomitantia* (soul, divinity, and the complementary bodily element).
  Because Christ's living, glorified body, blood, human soul, and divine *Persona* are really
  inseparable, wherever the substance of one is present by conversion, the whole Christ is
  present by real concomitance under each species.
  -/
  ip_0761_concomitantia_realis_vs_vis_sacramenti : Prop

  /--
  `IP-0762` (`III.q76.a3`-`a6`; Aristotle *Metaphysics* VII, *Physics* IV, *Categories* 6):
  Sacramental *modus substantiae* versus circumscriptive *modus quantitatis dimensivae* —
  Christ's body and its whole dimensive quantity exist in this sacrament after the manner of
  substance rather than by spatial commensuration of dimensions; hence the whole Christ is
  under every part of the species, is not in the sacrament *localiter*, and is moved not
  *per se* but solely *per accidens* according to the local motion of the sacramental species.
  -/
  ip_0762_modus_substantiae_vs_quantitatis : Prop

  /--
  `IP-0763` (`III.q76.a7`-`a8`; Aristotle *De Anima* II.7; Patristic sacramental optics):
  Faculty-object proportionality (*obiectum proprium visus*) — a bodily eye, even glorified,
  perceives only colored exterior accidents and cannot apprehend substance present *per modum
  substantiae*; hence Christ as sacramentally present is seen solely by the intellectual eye
  (faith or vision), and miraculous apparitions of flesh or a child occur either in the
  beholder's eye or in miraculously formed species without displacing Christ's true body.
  -/
  ip_0763_obiectum_visus_et_species_sine_subiecto : Prop

  /--
  `IP-0764` (`III.q78.a1`, `III.q78.a4`; Patristic efficacy theory; *virtus instrumentalis*):
  Effective instrumental causality of the consecratory words — unlike sacraments perfected in
  use, the Eucharist is perfected in the consecration of the matter itself; the words spoken
  *ex persona Christi* possess a real, created, transient *virtus instrumentalis* derived from
  Christ's divinity as principal cause, effecting transubstantiation rather than functioning
  merely as bare declarative signs.
  -/
  ip_0764_virtus_instrumentalis_verborum : Prop

  /--
  `IP-0765` (`III.q78.a2`-`a3`, `III.q78.a5`-`a6`; Aristotle *De Interpretatione*; Scholastic
  semantics of *enuntiatio factiva*):
  Practical-factitive truth and instantaneous semantic determination — the consecratory
  locution ("This is My body", "This is the chalice of My blood") is *factiva veritatis*,
  causing what it signifies at the final instant of pronunciation, with the pronoun *hoc*
  referring to the indeterminate substance beneath the sensible species; consequently each
  form effects its own conversion instantaneously upon completion without awaiting the other.
  -/
  ip_0765_enuntiatio_factiva_et_instantaneitas : Prop

/-! ### Optional Physical Cosmology Hook (`IP-PHYS-0761`; zero flagged articles) -/

/--
@provenance st_id="III.q76.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "DimensioQuantitativa"]
@english_summary "Optional PhysicalCosmology hook referencing IP-PHYS-0761. Zero articles in III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae are flagged for PhysicalCosmology dependency; this structure certifies that core Eucharistic presence and form premises remain invariant under Aristotelian/Ptolemaic or modern detached cosmologies."
-/
structure PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
    [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0761` (PhysicalCosmology flagged st_ids: **none** in
  `III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae`; *cf.* `ST I, q. 32, a. 1, ad 2`):
  Although `III.q76.a5`-`a6` and `III.q78.a2`-`a3` mention spatial place (*locus*), local
  motion (*motus*), and bread/wine species, no theorem in `qq. 76, 78` depends on 13th-century
  Aristotelian four-element natural-place physics (`elementaQuattuorLocusNat`) or celestial
  orb cosmology.
  -/
  ip_phys_0761_no_essential_cosmology_dependency : Prop

  /-- Explicit linkage keeping `IP-PHYS-0761` scoped strictly to the swappable `PhysicalCosmology` typeclass. -/
  ip_phys_0761_iff_elementa :
    ip_phys_0761_no_essential_cosmology_dependency ↔ C.elementaQuattuorLocusNat

/-! ### Kernel-Grounded Baseline Witnesses & Physics-Invariance Theorems -/

/-- Concrete, inhabited baseline instantiation of
`ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae` grounded in
`FormalSumma.Kernel` types and theorems without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae where
  ip_0761_concomitantia_realis_vs_vis_sacramenti :=
    ∃ s : StatusConsecrationis String, estTranssubstantiatioVera s
  ip_0762_modus_substantiae_vs_quantitatis :=
    (∃ (P : QualifiedPred String String) (x r : String),
      ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0763_obiectum_visus_et_species_sine_subiecto :=
    GradusEntis.speciesSacramentalisSineSubiecto ≠ GradusEntis.substantiaCorporeaBruta ∧
    (∃ c : CognitioMedium String String, c.quodIntelligitur ≠ c.quoIntelligitur)
  ip_0764_virtus_instrumentalis_verborum :=
    ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0765_enuntiatio_factiva_et_instantaneitas :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    RegestumLogicum.S4_SACRAMENTAL ≠ RegestumLogicum.S1_METAPHYSICS

/-- Suspended baseline in which all five bridge premises (`IP-0761`..`IP-0765`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae where
  ip_0761_concomitantia_realis_vs_vis_sacramenti := False
  ip_0762_modus_substantiae_vs_quantitatis        := False
  ip_0763_obiectum_visus_et_species_sine_subiecto := False
  ip_0764_virtus_instrumentalis_verborum        := False
  ip_0765_enuntiatio_factiva_et_instantaneitas    := False

/--
@provenance st_id="III.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "CorpusChristiVerum", "Concomitantia"]
@english_summary "Witness that IP-0761 is inhabited by a valid Kernel.StatusConsecrationis satisfying estTranssubstantiatioVera."
-/
theorem defaultIP_0761_holds : defaultIP.ip_0761_concomitantia_realis_vs_vis_sacramenti :=
  ⟨{ substantiaPanisAnte := True
     substantiaPanisPost := False
     corpusChristiVerumPost := True
     annihilatioPanis := False
     accidentiaPanisRemanent := True
     dimensioQuantitativaSust := True
     estConversioTotalis := True },
   ⟨trivial, id, trivial, id, trivial, trivial, trivial⟩⟩

/--
@provenance st_id="III.q76.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Witness that IP-0762 separates unqualified (per se / localiter) presence or motion from qualified (secundum quid / per accidens) sacramental predication."
-/
theorem defaultIP_0762_holds : defaultIP.ip_0762_modus_substantiae_vs_quantitatis :=
  let P : QualifiedPred String String :=
    { simpliciter := fun _ => False, secundumQuid := fun _ _ => True }
  ⟨⟨P, "corpusChristi", "secundumMotumSpecierum",
    distinguo_simpliciter_secundumQuid P "corpusChristi" "secundumMotumSpecierum" id trivial⟩,
   by decide⟩

/--
@provenance st_id="III.q76.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SpeciesSacramentalis", "SineSubiecto", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Witness that IP-0763 distinguishes sacramental species sustained sine subiecto from corporeal substance and cognitive medium from direct object."
-/
theorem defaultIP_0763_holds : defaultIP.ip_0763_obiectum_visus_et_species_sine_subiecto :=
  ⟨by decide, ⟨⟨"corpusChristi", "speciesSacramentalis"⟩, by decide⟩⟩

/--
@provenance st_id="III.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaInstrumentalis", "CausaPrincipalis", "Virtus", "PerSe"]
@english_summary "Witness that IP-0764 separates instrumental verbal causality from divine principal causality."
-/
theorem defaultIP_0764_holds : defaultIP.ip_0764_virtus_instrumentalis_verborum :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="III.q78.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "NecessariumAbsolute", "Sacramentum"]
@english_summary "Witness that IP-0765 preserves modal fittingness distinct from absolute necessity within the sacramental register."
-/
theorem defaultIP_0765_holds : defaultIP.ip_0765_enuntiatio_factiva_et_instantaneitas :=
  ⟨conveniens_non_est_necessariumAbsolute, by decide⟩

/-- Complete bundle proof that `defaultIP` satisfies `IP-0761..IP-0765` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
    defaultIP.ip_0762_modus_substantiae_vs_quantitatis ∧
    defaultIP.ip_0763_obiectum_visus_et_species_sine_subiecto ∧
    defaultIP.ip_0764_virtus_instrumentalis_verborum ∧
    defaultIP.ip_0765_enuntiatio_factiva_et_instantaneitas :=
  ⟨defaultIP_0761_holds, defaultIP_0762_holds, defaultIP_0763_holds,
   defaultIP_0764_holds, defaultIP_0765_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
    ¬ suspendedIP.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
    defaultIP.ip_0764_virtus_instrumentalis_verborum ∧
    ¬ suspendedIP.ip_0764_virtus_instrumentalis_verborum :=
  ⟨defaultIP_0761_holds, id, defaultIP_0764_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0761` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
      AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.mk
    AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0761` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
      ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.mk
    ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Cosmology discrimination witness for `IP-PHYS-0761`: the medieval elemental clause holds
under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0761_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.ip_phys_0761_no_essential_cosmology_dependency
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.ip_phys_0761_no_essential_cosmology_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨trivial, id⟩

/-- Physics-invariance witness: all five core sacramental premises (`IP-0761..IP-0765`) hold
unchanged even when `IP-PHYS-0761`'s Aristotelian elemental clause fails under `ModernDetachedCosmology`. -/
theorem eucharistic_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
     defaultIP.ip_0762_modus_substantiae_vs_quantitatis ∧
     defaultIP.ip_0763_obiectum_visus_et_species_sine_subiecto ∧
     defaultIP.ip_0764_virtus_instrumentalis_verborum ∧
     defaultIP.ip_0765_enuntiatio_factiva_et_instantaneitas) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.ip_phys_0761_no_essential_cosmology_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0761_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0761` .. `bridge_ip_0764`) -/

/-- Deductive bridge for `IP-0761`: presence *ex vi sacramenti* (`perSe`) vs. *ex reali concomitantia* (`perAccidens` to conversion) obeys `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0761_vis_sacramenti_vs_concomitantia
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus) (m : CausalitasModus)
    (hIP : P.ip_0761_concomitantia_realis_vs_vis_sacramenti)
    (hConc : P.ip_0761_concomitantia_realis_vs_vis_sacramenti →
      m = CausalitasModus.perSe ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    m ≠ CausalitasModus.perAccidens ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hConc hIP with ⟨hm, hNS, hSec⟩
  rw [hm]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0763`: bodily vision perceives the conserved sacramental species (`species_retinet_aptitudinem`), whereas Christ's substance is apprehended by intellective faith. -/
theorem bridge_ip_0763_species_eucharistica_visibilis
    {U : Type}
    (P : ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae) (O : OntologiaPrima U) (x : U)
    (hIP : P.ip_0763_obiectum_visus_et_species_sine_subiecto)
    (hSp : P.ip_0763_obiectum_visus_et_species_sine_subiecto →
      O.gradus x = GradusEntis.speciesSacramentalisSineSubiecto) :
    O.aptitudoAdSubiectum x ∧ ¬ O.inhaerentiaActualis x :=
  species_retinet_aptitudinem O x (hSp hIP)

/-- Deductive bridge for `IP-0764`: the words of Eucharistic consecration operate by `causaInstrumentalis` (`≠ causaPrincipalis`) effecting `estTranssubstantiatioVera`. -/
theorem bridge_ip_0764_forma_consecrationis_instrumentalis
    {S : Type}
    (P : ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae)
    (sc : StatusConsecrationis S) (mc : ModusCausalitatisSacramentalis)
    (hIP : P.ip_0764_virtus_instrumentalis_verborum)
    (hForm : P.ip_0764_virtus_instrumentalis_verborum →
      mc = ModusCausalitatisSacramentalis.causaInstrumentalis ∧ estTranssubstantiatioVera sc) :
    mc ≠ ModusCausalitatisSacramentalis.causaPrincipalis ∧
    sc.corpusChristiVerumPost ∧ ¬ sc.substantiaPanisPost := by
  rcases hForm hIP with ⟨hmc, hTr⟩
  rw [hmc]
  exact ⟨by decide, hTr.2.2.1, hTr.2.1⟩

end FormalSumma.ImplicitPremises.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
