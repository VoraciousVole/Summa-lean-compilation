import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Virtus", "Concomitantia", "PeccatumMortale", "PeccatumVeniale", "Conscientia", "SanguisChristi", "CorpusChristiVerum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CausaPrincipalis", "CausaInstrumentalis", "Conveniens", "SecundumSe", "PerSe", "PerAccidens", "Ius", "ActusHumanus", "ElementumQuattuor", "CorpusCaeleste"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0791, IP-0792, IP-0801, IP-0802, IP-0811) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0791; PhysicalCosmology flagged st_ids: none) for cluster III_Q79_Q81_DeEucharistia (ST III, qq. 79-81, 24 articles on the effects of the Eucharist, its worthy and unworthy reception, and Christ's own use of the sacrament)."
-/

namespace FormalSumma.ImplicitPremises.III_Q79_Q81_DeEucharistia

open FormalSumma.Kernel

/-! ### Core Scholastic, Aristotelian & Patristic Bridge Premises (`IP-0791` .. `IP-0811`) -/

/--
@provenance st_id="III.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Virtus", "Concomitantia", "PeccatumMortale", "PeccatumVeniale", "Conscientia", "SanguisChristi"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0791, IP-0792, IP-0801, IP-0802, IP-0811) presupposed across ST III, qq. 79-81 without embedding them inside Adjudicated theorems or Kernel primitives."
-/
structure ImplicitPremisesIII_Q79_Q81_DeEucharistia where
  /--
  `IP-0791` (`ST III, q. 79, aa. 1-2`; Aristotle *De Anima* II.4; Augustine *In Ioannis
  Evangelium* Tract. XXVI; Pseudo-Dionysius *De Ecclesiastica Hierarchia* III):
  Instrumental sacramental causality of the Passion and spiritual-nourishment analogy —
  because Christ Himself is contained in the Eucharist as *causa principalis* while His
  Passion acts through the sacramental species as *causa instrumentalis*, this sacrament
  confers `gratia` in `inVia` according to the mode of bodily food and drink (sustaining,
  increasing, repairing, and delighting spiritual life) and orders the recipient to the
  future attainment of beatific glory (`comprehensorBeatus`) by fittingness (`conveniens`)
  as a pledge (*pignus*), not by automatic physical necessity.
  -/
  ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale : Prop

  /--
  `IP-0792` (`ST III, q. 79, aa. 3-8`; *1 Cor.* 11:29; Augustine *Enchiridion* CX;
  *Decretum* De Cons. D.2 c.1):
  Dual aspect of the Eucharist as *sacramentum* and *sacrificium* and *per se* vs.
  *per accidens* hindrance — considered as *sacramentum* (spiritual food for the living),
  the Eucharist is *simpliciter* ordered to those already alive in charity rather than to
  remitting `peccatum mortale` (which it remits only *per accidens* when received in
  good faith without consciousness of mortal sin); it remits `peccatum veniale` by
  arousing actual fervor of charity, preserves from future sin by strengthening charity,
  and while habitual venial sin does not hinder its fruit *simpliciter*, actual venial
  distraction hinders actual devotion *secundum quid*. Considered as *sacrificium*, its
  satisfactory and impetratory value extends *per se* to others besides the recipient.
  -/
  ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum : Prop

  /--
  `IP-0801` (`ST III, q. 80, aa. 1-6`; Augustine *In Ioannis Evangelium* Tract. XXVI;
  *1 Cor.* 11:27-29; Innocent III *De Sacro Altaris Mysterio*):
  Distinction between *manducatio sacramentalis* (`resEtSacramentum` under `sacramentumTantum`)
  and *manducatio spiritualis* (`resTantum`), and forum-distinction in ministerial refusal —
  while angels eat Christ *spiritualiter* without sacramental veils, human wayfarers receive
  both sacramentally and spiritually when rightly disposed; a sinner in `peccatum mortale`
  still receives Christ's true body *sacramentaliter* (refuting the error that Christ departs
  at unworthy contact) yet sins gravely by sacrilege against the sign of union. Externally,
  a minister's duty to refuse communion follows judicial notoriety (*ius* in the public
  forum), not private occult knowledge of `conscientia`.
  -/
  ip_0801_manducatio_duplex_et_forum_ecclesiasticum : Prop

  /--
  `IP-0802` (`ST III, q. 80, aa. 7-12`; *1 Cor.* 11:34; Augustine *Ep.* 54 *Ad Ianuarium*;
  *Decretum* De Cons. D.2):
  Positive ecclesiastical *determinatio* vs. natural/divine precept, `actusHumanus`
  requirement, and real `concomitantia` under one species — bodily preconditions such as
  the Eucharistic fast (`DerivatioLegis.determinatio`) admit dispensation in necessity, and
  nocturnal seminal emission impedes only insofar as prior deliberate consent (`actusHumanus`)
  or lingering mental distraction intervenes; reception requires at least habitual rational
  use or prior devotion. Furthermore, although *integritas* of the sign favors both species
  in sacrifice, receiving the consecrated host alone confers the entire Christ (`CorpusChristiVerum`
  and `SanguisChristi`) by real `concomitantia`.
  -/
  ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia : Prop

  /--
  `IP-0811` (`ST III, q. 81, aa. 1-4`; *Mt.* 26:26-29; Hilary *In Matthaeum* XXX;
  Hugh of St. Victor *De Sacramentis* II.8):
  Sacramental mode of Christ's own reception at the Last Supper and *concomitantia* during
  the *triduum mortis* — Christ truly received His own body and blood at the Last Supper
  (not for grace-increase, since He possessed fullness of grace, but as exemplar and
  spiritual delight), gave His body to Judas (as an occult sinner prior to public judicial
  manifestation), and gave His passible body *impassibiliter* (*per modum substantiae*
  rather than *per modum quantitatis*). Consequently, had the sacrament been consecrated or
  reserved during the *triduum mortis*, what stood under the species by conversion vs. real
  `concomitantia` would track Christ's actual ontological state (body separated from soul
  while hypostatically united to the Word).
  -/
  ip_0811_christus_sumens_modus_substantiae_et_triduum : Prop

  /-- Bridge rule tying `IP-0791` to `ModusCausalitatisSacramentalis`, `StatusViae`, and `OrdoModalis`. -/
  bridge_ip_0791_causalitas_et_gloria :
    ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale →
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0792` to `QualifiedPred` (*simpliciter* vs. *secundum quid*) and `CausalitasModus`. -/
  bridge_ip_0792_simpliciter_et_per_se :
    ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-0801` to `DistinctioReEtRatione` (sacramental vs. spiritual reception) and `SpeciesIuris`. -/
  bridge_ip_0801_manducatio_et_ius :
    ip_0801_manducatio_duplex_et_forum_ecclesiasticum →
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S4_SACRAMENTAL .S4_SACRAMENTAL ∧
      D.differensRatione .S4_SACRAMENTAL .S3_ACTION_LAW_VIRTUE) ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum)

  /-- Bridge rule tying `IP-0802` to `DerivatioLegis`, `GenusActus`, and `estTranssubstantiatioVera`. -/
  bridge_ip_0802_determinatio_et_consecratio :
    ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia →
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {S : Type} (s : StatusConsecrationis S),
      estTranssubstantiatioVera s →
        s.corpusChristiVerumPost ∧ s.estConversioTotalis)

  /-- Bridge rule tying `IP-0811` to `OntologiaPrima` (*sine subiecto* mode) and modal non-collapse. -/
  bridge_ip_0811_modus_et_modalitas :
    ip_0811_christus_sumens_modus_substantiae_et_triduum →
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.speciesSacramentalisSineSubiecto →
        O.aptitudoAdSubiectum x ∧ ¬ O.inhaerentiaActualis x) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0791`) -/

/--
@provenance st_id="III.q80.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "CorpusCaeleste", "Natura", "SpeciesSacramentalis"]
@english_summary "Modular PhysicalCosmology hook for cluster III_Q79_Q81_DeEucharistia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physiological and elemental analogies (IP-PHYS-0791) behind FormalSumma.Kernel.PhysicalCosmology so sacramental-theological theorems remain physics-invariant."
-/
structure PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0791` (PhysicalCosmology flagged `st_ids`: none across `ST III, qq. 79-81`;
  cf. incidental natural-philosophy analogies in `ST III, q. 79, aa. 1-2` on corporeal
  nutrition and heat/moisture, and `ST III, q. 80, aa. 7-8` on humoral digestion and
  physiological assimilation of food and drink):
  Modular natural-philosophy slot isolating medieval Aristotelian/Galenic assumptions
  concerning four-element assimilation in digestion and sublunary corporeal alteration behind
  `PhysicalCosmology`. Core sacramental, moral, and Christological theses in
  `IP-0791`..`IP-0811` remain completely invariant when this slot is falsified under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0791_nutritio_elementa_et_species_corporeae : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0791` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0791_iff_cosmologia :
    ip_phys_0791_nutritio_elementa_et_species_corporeae ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesIII_Q79_Q81_DeEucharistia`
witnessing inhabitation of `IP-0791`..`IP-0811` without `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q79_Q81_DeEucharistia where
  ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale :=
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0801_manducatio_duplex_et_forum_ecclesiasticum :=
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S4_SACRAMENTAL .S4_SACRAMENTAL ∧
      D.differensRatione .S4_SACRAMENTAL .S3_ACTION_LAW_VIRTUE) ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum)
  ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia :=
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {S : Type} (s : StatusConsecrationis S),
      estTranssubstantiatioVera s →
        s.corpusChristiVerumPost ∧ s.estConversioTotalis)
  ip_0811_christus_sumens_modus_substantiae_et_triduum :=
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.speciesSacramentalisSineSubiecto →
        O.aptitudoAdSubiectum x ∧ ¬ O.inhaerentiaActualis x) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  bridge_ip_0791_causalitas_et_gloria       := fun h => h
  bridge_ip_0792_simpliciter_et_per_se      := fun h => h
  bridge_ip_0801_manducatio_et_ius          := fun h => h
  bridge_ip_0802_determinatio_et_consecratio := fun h => h
  bridge_ip_0811_modus_et_modalitas         := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0791`..`IP-0811`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesIII_Q79_Q81_DeEucharistia where
  ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale  := False
  ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum := False
  ip_0801_manducatio_duplex_et_forum_ecclesiasticum           := False
  ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia  := False
  ip_0811_christus_sumens_modus_substantiae_et_triduum        := False
  bridge_ip_0791_causalitas_et_gloria        := fun h => False.elim h
  bridge_ip_0792_simpliciter_et_per_se       := fun h => False.elim h
  bridge_ip_0801_manducatio_et_ius           := fun h => False.elim h
  bridge_ip_0802_determinatio_et_consecratio := fun h => False.elim h
  bridge_ip_0811_modus_et_modalitas          := fun h => False.elim h

/-- Conjunction summarizing the complete non-physical bridge bundle (`IP-0791`..`IP-0811`). -/
def allNonPhysicalIP (P : ImplicitPremisesIII_Q79_Q81_DeEucharistia) : Prop :=
  P.ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale ∧
  P.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum ∧
  P.ip_0801_manducatio_duplex_et_forum_ecclesiasticum ∧
  P.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia ∧
  P.ip_0811_christus_sumens_modus_substantiae_et_triduum

/--
@provenance st_id="III.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaPrincipalis", "CausaInstrumentalis", "Gratia", "Conveniens"]
@english_summary "Witness proving IP-0791 separates principal and instrumental sacramental causality, distinguishes pilgrim state from beatitude, and preserves fittingness-to-possibility."
-/
theorem defaultIP_0791_holds :
    defaultIP.ip_0791_causalitas_sacramentalis_et_nutrimentum_spirituale :=
  ⟨fun h => ModusCausalitatisSacramentalis.noConfusion h,
   fun h => StatusViae.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="III.q79.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0792 preserves simpliciter vs. secundum quid qualification and separates per se from per accidens causality."
-/
theorem defaultIP_0792_holds :
    defaultIP.ip_0792_sacramentum_et_sacrificium_remissio_et_impedimentum :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="III.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SacramentumTantum", "ResTantum", "Ius"]
@english_summary "Witness proving IP-0801 separates sacramental vs. spiritual reception modes via DistinctioReEtRatione and separates natural from positive ecclesiastical right."
-/
theorem defaultIP_0801_holds :
    defaultIP.ip_0801_manducatio_duplex_et_forum_ecclesiasticum :=
  ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, fun h => RegestumLogicum.noConfusion h⟩,
   fun h => SpeciesIuris.noConfusion h⟩

/--
@provenance st_id="III.q80.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["ActusHumanus", "CorpusChristiVerum", "Concomitantia"]
@english_summary "Witness proving IP-0802 distinguishes positive liturgical determination from universal conclusions, separates deliberate human acts from non-deliberate acts, and preserves real presence from estTranssubstantiatioVera."
-/
theorem defaultIP_0802_holds :
    defaultIP.ip_0802_determinatio_ieunii_actus_humanus_et_concomitantia :=
  ⟨fun h => DerivatioLegis.noConfusion h,
   fun h => GenusActus.noConfusion h,
   fun _ hs => ⟨hs.2.2.1, hs.2.2.2.2.2.2⟩⟩

/--
@provenance st_id="III.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SpeciesSacramentalis", "SineSubiecto", "AptitudoAdSubiectum", "Conveniens"]
@english_summary "Witness proving IP-0811 preserves non-inhering sacramental species aptitude and prevents collapse from fittingness into absolute necessity."
-/
theorem defaultIP_0811_holds :
    defaultIP.ip_0811_christus_sumens_modus_substantiae_et_triduum :=
  ⟨fun O x hx => species_retinet_aptitudinem O x hx,
   conveniens_non_est_necessariumAbsolute⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0791`..`IP-0811` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0791_holds, defaultIP_0792_holds, defaultIP_0801_holds,
   defaultIP_0802_holds, defaultIP_0811_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0791` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0791` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0791` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0791_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia.ip_phys_0791_nutritio_elementa_et_species_corporeae
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia.ip_phys_0791_nutritio_elementa_et_species_corporeae
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: core Eucharistic premises (`IP-0791`..`IP-0811`) remain
completely intact when `IP-PHYS-0791` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q79_Q81_DeEucharistia.ip_phys_0791_nutritio_elementa_et_species_corporeae
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0791_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.III_Q79_Q81_DeEucharistia
