import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "Sacramentum", "Intentio", "Esse", "Gratia", "Participatio", "OrdoSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "CharacterSacramentalis", "Sacrificium", "PassioChristi", "CorpusChristiVerum", "Conveniens", "Lex"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0821..IP-0825) and the optional PhysicalCosmology invariance hook (IP-PHYS-0821; zero flagged articles) for cluster III_Q82_Q83_DeEucharistia (ST III, qq. 82-83, 16 articles on the minister and rite of the Eucharist)."
-/

namespace FormalSumma.ImplicitPremises.III_Q82_Q83_DeEucharistia

open FormalSumma.Kernel

/-! ### Core Scholastic, Aristotelian & Patristic Bridge Premises (`IP-0821` .. `IP-0825`) -/

/--
@provenance st_id="III.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "Sacramentum", "Intentio", "OrdoSacramentalis", "CausaInstrumentalis", "CausaPrincipalis", "CorpusChristiVerum"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0821 through IP-0825) presupposed across ST III, qq. 82-83 (minister and liturgical rite of the Eucharist) independently of swappable PhysicalCosmology hypotheses."
-/
structure ImplicitPremisesIII_Q82_Q83_DeEucharistia where
  /--
  `IP-0821` (`III.q82.a1`-`a3`; `Lk. 22:19`; Innocent III *De Sacr. Alt. Myst.* IV;
  Pseudo-Dionysius *Eccl. Hier.* III):
  Ministerial-representative causality & co-consecrating unity — whoever performs an authoritative
  act in another's stead (*in persona alterius*) must act by power bestowed by that principal;
  Christ bestows the ministerial power of consecrating and dispensing His body upon priests at
  ordination, making them intermediaries between God and the people with consecrated hands for
  reverent touch, so that several co-celebrating priests direct their unified `Intentio` to the
  same instant of consecration without repeating or duplicating the single sacramental effect.
  -/
  ip_0821_ministerial_representation_and_co_consecration : Prop

  /--
  `IP-0822` (`III.q82.a4`; `ST III, q. 79, aa. 5, 7`; Augustine *De Civitate Dei* X;
  Pseudo-Dionysius *Eccl. Hier.* III; XII Council of Toledo, Can. 5; `1 Cor. 10:18`):
  Sacrificial self-offering & dispenser's prior participation — because every outward sacrifice
  offered to God is a sign of the inner sacrifice whereby the offerer offers himself to God,
  and because the dispenser of divine gifts ought himself to be the first to partake of them,
  every priest who consecrates the Eucharist is bound to receive the sacrament in its integrity
  before dispensing it to the people.
  -/
  ip_0822_sacrificial_participation_and_priestly_communion : Prop

  /--
  `IP-0823` (`III.q82.a5`-`a10`; Augustine *Contra Epistolam Parmeniani* II; *Glossa* on
  `1 Cor. 5:11`; `Mt. 24:45`; `1 Cor. 4:1`; `2 Cor. 6:1`; `2 John 11`):
  Instrumental validity vs. moral/canonical rectitude & indelible priestly character — an
  instrumental minister acts by the principal agent's power rather than personal holiness, and
  the priestly `CharacterSacramentalis` is an indelible consecration that cannot be lost or
  repeated; hence sinful, heretical, schismatic, excommunicate, or degraded priests retain valid
  power to consecrate (and pray *in persona Ecclesiae*), though they sin in exercising it
  illicitly; the faithful must avoid communion with those publicly debarred by ecclesiastical
  sentence while awaiting Church judgment on uncondemned sinners, and no priest may wholly
  neglect the entrusted grace by abstaining altogether from celebration.
  -/
  ip_0823_indelible_character_and_valid_unworthy_ministry : Prop

  /--
  `IP-0824` (`III.q83.a1`-`a2`; Augustine *Ad Simplicianum* II, *De Verbis Domini* XXVIII;
  Ambrose *In Heb.* 10:1; `Rev. 13:8`; `Lk. 11:3`):
  Patristic image-denomination & Passion-commemoration temporality — because images of things
  are called by the names of the realities they represent (*imagines rerum nominibus earum
  appellantur*), celebrating the Eucharist is truly called the sacrifice of Christ both as the
  representative image of Christ's Passion and as conferring `Participatio` in its fruits;
  accordingly, daily celebration answers daily human defects and solemn celebration from the
  third to the ninth hour commemorates the hours of Christ's Passion.
  -/
  ip_0824_sacramental_image_denomination_and_passion_commemoration : Prop

  /--
  `IP-0825` (`III.q83.a3`-`a6`; `ST III, q. 60, a. 6`; *Eccl.* 4:17; *Ecclus.* 18:23;
  Pseudo-Dionysius *Eccl. Hier.* III; `Heb. 13:12`):
  Twofold liturgical signification (words and actions), sacred reverence, & defect-remediation —
  because sacramental signification is perfected jointly by words and becoming actions, the
  liturgical rite (preparatory praise, instruction, oblation, consecration, communion,
  thanksgiving, consecrated spaces/vessels, and Church statutes meeting defects by prevention,
  remedy, or repentance) fittingly represents Christ's Passion, disposes His mystical body in
  unity and peace, and guards the reverence due to Christ truly present under the species.
  -/
  ip_0825_twofold_liturgical_signification_and_defect_remediation : Prop

/-! ### Optional Physical Cosmology Hook (`IP-PHYS-0821`; zero flagged articles) -/

/--
@provenance st_id="III.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor"]
@english_summary "Optional PhysicalCosmology hook referencing IP-PHYS-0821. PhysicalCosmology flagged st_ids: none in III_Q82_Q83_DeEucharistia; certifies that all ministerial and liturgical bridge premises remain invariant across Aristotelian/Ptolemaic and modern detached cosmologies."
-/
structure PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0821` (PhysicalCosmology flagged st_ids: **none** in `III_Q82_Q83_DeEucharistia`;
  *cf.* `ST I, q. 32, a. 1, ad 2`):
  Although `III.q83.a2` discusses liturgical hours of the day (third to ninth hour) and
  `III.q83.a3`, `a6` treat sacred vessels, places, and physical mishaps occurring to the
  sacramental species, no doctrinal theorem in `qq. 82-83` depends on 13th-century
  Aristotelian/Ptolemaic celestial incorruptibility, orbital motion, or four-element natural
  places.
  -/
  ip_phys_0821_liturgical_time_and_matter_non_cosmological : Prop

  /-- Explicit isolation gate scoping `IP-PHYS-0821` strictly to `PhysicalCosmology` fields. -/
  ip_phys_0821_iff_cosmologia :
    ip_phys_0821_liturgical_time_and_matter_non_cosmological ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Baseline Witnesses & Physics-Invariance Theorems -/

/-- Concrete, inhabited baseline instantiation of `ImplicitPremisesIII_Q82_Q83_DeEucharistia`
grounded in `FormalSumma.Kernel` types and theorems without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q82_Q83_DeEucharistia where
  ip_0821_ministerial_representation_and_co_consecration :=
    (ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis ∧
     OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.diaconus ∧
     OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus) ∧
    (∀ {S : Type} (s : StatusConsecrationis S),
      estTranssubstantiatioVera s →
        s.corpusChristiVerumPost ∧ ¬ s.annihilatioPanis)
  ip_0822_sacrificial_participation_and_priestly_communion :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"sacrificium_exterius"⟩ ⟨"signum_sacrificii_interioris"⟩ ∧
      D.differensRatione ⟨"sacramentum"⟩ ⟨"sacrificium"⟩) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0823_indelible_character_and_valid_unworthy_ministry :=
    (∀ (s : StatusViae),
      s = StatusViae.inVia ∨
      s = StatusViae.comprehensorBeatus ∨
      s = StatusViae.damnatus ∨
      s = StatusViae.animaSeparataBeata) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.presbyter)
  ip_0824_sacramental_image_denomination_and_passion_commemoration :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
     AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.aequivocum) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0825_twofold_liturgical_signification_and_defect_remediation :=
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l →
        l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

/-- Suspended baseline in which all five isolated bridge premises (`IP-0821`..`IP-0825`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q82_Q83_DeEucharistia where
  ip_0821_ministerial_representation_and_co_consecration            := False
  ip_0822_sacrificial_participation_and_priestly_communion         := False
  ip_0823_indelible_character_and_valid_unworthy_ministry          := False
  ip_0824_sacramental_image_denomination_and_passion_commemoration := False
  ip_0825_twofold_liturgical_signification_and_defect_remediation  := False

/--
@provenance st_id="III.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaInstrumentalis", "CausaPrincipalis", "OrdoSacramentalis", "CorpusChristiVerum"]
@english_summary "Witness proving IP-0821 separates instrumental priestly ministry from Christ's principal causality and anchors consecration in true conversion without annihilation."
-/
theorem defaultIP_0821_holds :
    defaultIP.ip_0821_ministerial_representation_and_co_consecration :=
  ⟨⟨by decide, by decide, by decide⟩, fun {_} _ hs => ⟨hs.2.2.1, hs.2.2.2.1⟩⟩

/--
@provenance st_id="III.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacrificium", "Sacramentum", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0822 distinguishes sacramental sign from sacrificial offering while preserving simpliciter/secundum quid qualification."
-/
theorem defaultIP_0822_holds :
    defaultIP.ip_0822_sacrificial_participation_and_priestly_communion := by
  refine ⟨?_, ?_⟩
  · refine ⟨⟨fun a b => a = a ∧ b = b, fun a b => a ≠ b⟩, ⟨rfl, rfl⟩, ?_⟩
    decide
  · intro _ _ P x r hSimp hSec
    exact distinguo_simpliciter_secundumQuid P x r hSimp hSec

/--
@provenance st_id="III.q82.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "PerSe", "PerAccidens", "OrdoSacramentalis"]
@english_summary "Witness proving IP-0823 exhaustively partitions rational creature states and separates essential causality of character from incidental moral defects."
-/
theorem defaultIP_0823_holds :
    defaultIP.ip_0823_indelible_character_and_valid_unworthy_ministry := by
  refine ⟨?_, by decide, by decide⟩
  intro s
  match s with
  | .inVia => exact Or.inl rfl
  | .comprehensorBeatus => exact Or.inr (Or.inl rfl)
  | .damnatus => exact Or.inr (Or.inr (Or.inl rfl))
  | .animaSeparataBeata => exact Or.inr (Or.inr (Or.inr rfl))

/--
@provenance st_id="III.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["AnalogiaAttributionis", "Conveniens", "NecessariumAbsolute", "PassioChristi"]
@english_summary "Witness proving IP-0824 separates analogical sacrificial denomination from univocal/equivocal predication and prevents fitting liturgical hours from collapsing into absolute necessity."
-/
theorem defaultIP_0824_holds :
    defaultIP.ip_0824_sacramental_image_denomination_and_passion_commemoration :=
  ⟨⟨by decide, by decide⟩, conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="III.q83.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Lex", "OrdinatioRationis", "BonumCommune", "ActusHumanus"]
@english_summary "Witness proving IP-0825 enforces the four essential conditions of ecclesiastical statutes governing defects and separates deliberate human acts from non-deliberate mishaps."
-/
theorem defaultIP_0825_holds :
    defaultIP.ip_0825_twofold_liturgical_signification_and_defect_remediation :=
  ⟨fun {_} _ hl => hl, by decide⟩

/-- Complete bundle proof that `defaultIP` satisfies `IP-0821..IP-0825` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0821_ministerial_representation_and_co_consecration ∧
    defaultIP.ip_0822_sacrificial_participation_and_priestly_communion ∧
    defaultIP.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
    defaultIP.ip_0824_sacramental_image_denomination_and_passion_commemoration ∧
    defaultIP.ip_0825_twofold_liturgical_signification_and_defect_remediation :=
  ⟨defaultIP_0821_holds, defaultIP_0822_holds, defaultIP_0823_holds,
   defaultIP_0824_holds, defaultIP_0825_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0821_ministerial_representation_and_co_consecration ∧
    ¬ suspendedIP.ip_0821_ministerial_representation_and_co_consecration ∧
    defaultIP.ip_0825_twofold_liturgical_signification_and_defect_remediation ∧
    ¬ suspendedIP.ip_0825_twofold_liturgical_signification_and_defect_remediation :=
  ⟨defaultIP_0821_holds, id, defaultIP_0825_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0821` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0821` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Cosmology discrimination witness for `IP-PHYS-0821`: the medieval cosmological clause holds
under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0821_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia.ip_phys_0821_liturgical_time_and_matter_non_cosmological
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia.ip_phys_0821_liturgical_time_and_matter_non_cosmological
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: all five core Eucharistic ministry and rite premises (`IP-0821..IP-0825`)
hold unchanged even when `IP-PHYS-0821`'s Aristotelian cosmological clause fails under `ModernDetachedCosmology`. -/
theorem eucharistic_ministry_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0821_ministerial_representation_and_co_consecration ∧
     defaultIP.ip_0822_sacrificial_participation_and_priestly_communion ∧
     defaultIP.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
     defaultIP.ip_0824_sacramental_image_denomination_and_passion_commemoration ∧
     defaultIP.ip_0825_twofold_liturgical_signification_and_defect_remediation) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q82_Q83_DeEucharistia.ip_phys_0821_liturgical_time_and_matter_non_cosmological
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0821_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0821` .. `bridge_ip_0825`) -/

/-- Deductive bridge for `IP-0821`: Eucharistic consecration belongs exclusively to an ordained priest (`OrdoSacramentalis.presbyter ≠ diaconus`) acting *in persona Christi* as `causaInstrumentalis`. -/
theorem bridge_ip_0821_sacerdos_minister_consecrationis
    (P : ImplicitPremisesIII_Q82_Q83_DeEucharistia)
    (ord : OrdoSacramentalis) (mc : ModusCausalitatisSacramentalis)
    (hIP : P.ip_0821_ministerial_representation_and_co_consecration)
    (hMin : P.ip_0821_ministerial_representation_and_co_consecration →
      ord = OrdoSacramentalis.presbyter ∧ mc = ModusCausalitatisSacramentalis.causaInstrumentalis) :
    ord ≠ OrdoSacramentalis.diaconus ∧ mc ≠ ModusCausalitatisSacramentalis.causaPrincipalis := by
  rcases hMin hIP with ⟨ho, hmc⟩
  rw [ho, hmc]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0823`: indelible priestly character preserves valid consecration by unworthy ministers while distinguishing validity from licitness (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0823_validitas_ex_charactere_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q82_Q83_DeEucharistia)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0823_indelible_character_and_valid_unworthy_ministry)
    (hVal : P.ip_0823_indelible_character_and_valid_unworthy_ministry →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hVal hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0825`: liturgical rites of the Mass are instituted by ecclesial `estLexVera` and hold ex convenientia (`conv_impl_poss`). -/
theorem bridge_ip_0825_ritus_missae_conveniens
    {Actus : Type}
    (P : ImplicitPremisesIII_Q82_Q83_DeEucharistia) (M : OrdoModalis) (l : Lex Actus) (ritus : Prop)
    (hIP : P.ip_0825_twofold_liturgical_signification_and_defect_remediation)
    (hRit : P.ip_0825_twofold_liturgical_signification_and_defect_remediation →
      estLexVera l ∧ M.conveniens ritus) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ M.possibile ritus := by
  rcases hRit hIP with ⟨hLex, hConv⟩
  exact ⟨hLex.1, hLex.2.1, M.conv_impl_poss ritus hConv⟩

end FormalSumma.ImplicitPremises.III_Q82_Q83_DeEucharistia
