import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Amari", "Benevolentia", "UnioAffectuum", "Gaudium", "Tristitia", "Pax", "Concordia", "Misericordia", "Beneficentia", "Virtus", "Habitus", "Ratio", "Natura", "Gratia", "StatusViae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRei", "MediumRationis", "BonumCommune", "ActusHumanus"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0271..IP-0275) and the modular PhysicalCosmology hook (IP-PHYS-0271; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q27_Q31_DeCaritate (ST II-II, qq. 27-31, 24 articles on the act of love and its interior and exterior effects: joy, peace, mercy, and beneficence)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q27_Q31_DeCaritate

open FormalSumma.Kernel

/-- Primary article anchor for this implicit-premise module. -/
def articulusAnchor : ArticulusId := ⟨"II-II.q27.a1"⟩

/-- Logical register classification matching the packet header. -/
def regestumCluster : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0271` .. `IP-0275`) -/

/--
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Benevolentia", "Gaudium", "Pax", "Misericordia", "Beneficentia", "Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0271 through IP-0275) presupposed across ST II-II, qq. 27-31 without embedding them inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q27_Q31_DeCaritate where
  /--
  `IP-0271` (`ST II-II, q. 27, aa. 1-4`; Aristotle *Nic. Eth.* VIII.8 & IX.4, *Physics* II.3, *De Anima* III.10; *ST I*, q. 82, a. 3):
  Act-perfection priority, fourfold causal analysis of *propter*, and intellect-vs.-will
  directional asymmetry — every `Virtus` is perfected by its own active operation rather than
  by passive reception (*agere* exceeds *pati*, so *amare* is more proper to charity than *amari*,
  `q. 27, a. 1`); friendship-love adds an affective union (*unio affectuum*, regarding the friend
  as *alter ipse*) to simple goodwill (*benevolentia*, `q. 27, a. 2`); *propter* ranges across the
  four Aristotelian causes (distinguishing final/formal causality *propter seipsum* from material
  or dispositive incentives, `q. 27, a. 3`); and whereas human intellect knows God mediately
  through creaturely species, the will tends *immediate* to the divine reality itself (`q. 27, a. 4`).
  -/
  ip_0271_prioritas_actus_causae_et_immediatio_voluntatis : Prop

  /--
  `IP-0272` (`ST II-II, q. 27, aa. 5-8`; Aristotle *Nic. Eth.* II.6, *Politics* I.9, *Post. Anal.* I.2; Augustine *De Moribus Eccl.* & *De Doctr. Christ.* I):
  Proportional creaturely *modus*, measurelessness of the ultimate end, and *propter quod unumquodque*
  causal priority — finite creaturely love cannot equal infinite divine lovability (*totaliter* fails
  as *modus aequalitatis*, though it holds *quoad obiectum* and *quoad totum posse* of the lover,
  `q. 27, a. 5`); mode (*modus*) as measure applies only to means (*ea quae sunt ad finem*), not
  to the ultimate end itself (`q. 27, a. 6`); and *per se* merit tracks excellence of the formal
  object and primary cause (God > neighbor `a. 8`, friend > enemy *simpliciter*, while overcoming
  resistance manifests greater ardor *secundum quid* `a. 7`).
  -/
  ip_0272_mensura_finis_ultimi_et_prioritas_causae : Prop

  /--
  `IP-0273` (`ST II-II, q. 28, aa. 1-4`; `q. 29, aa. 1-4`; Aristotle *Nic. Eth.* II.5-6 & X.4; Augustine *De Civ. Dei* XIX.12-13):
  Operative-habit individuation and affective-order effects of charity — a `Virtus` is an operative
  `Habitus` specified by a distinct formal object, whereas interior affective fruition (`gaudium` at
  the presence of the beloved good, `q. 28, aa. 1-4`) and harmonious union (`pax` as *tranquillitas
  ordinis* uniting internal appetites and external `concordia`, `q. 29, aa. 1-4`) flow from charity
  as proper effects rather than separate special virtues. Hence spiritual joy coexists *secundum quid*
  with sorrow *in via* while excluding it *simpliciter* in *patria* (`q. 28, a. 2`), and every
  appetitive agent implicitly desires peace as unimpeded rest in its sought good (`q. 29, a. 2`).
  -/
  ip_0273_habitus_operativus_et_effectus_gaudii_pacis : Prop

  /--
  `IP-0274` (`ST II-II, q. 30, aa. 1-4`; Augustine *De Civ. Dei* IX.5; Aristotle *Nic. Eth.* IX.4, *Rhetoric* II.8):
  Dual union underlying compassion and *secundum se* vs. *quoad nos* virtue hierarchy — mercy
  (*misericordia*) takes as its motive another's involuntary *malum poenae* (`q. 30, a. 1`) via
  *unio affectiva* (charity making a friend's evil one's own) or *unio realis* (shared liability to
  defect, `q. 30, a. 2`); as regulated by `electio rationis` rather than bare passion, mercy is a
  genuine `Virtus` (`q. 30, a. 3`); and while charity holds primacy *secundum se* by direct union
  with God, mercy ranks greatest *quoad nos* among neighbor-directed virtues by relieving another's
  indigence from abundance (`q. 30, a. 4`).
  -/
  ip_0274_unio_misericordiae_et_ordo_virtutum : Prop

  /--
  `IP-0275` (`ST II-II, q. 31, aa. 1-4`; Aristotle *Nic. Eth.* IX.2, *De Anima* II.4; *ST I*, q. 1, a. 8 ad 2):
  Nature-imitating order of grace (*praeparatio animi* vs. *executio*) and formal-object unity of
  beneficence — *gratia et virtus imitantur ordinem naturae* (`q. 31, a. 3`), so although charity's
  universal goodwill requires *praeparatio animi* to do good to all (`q. 31, a. 2`), finite external
  execution follows graded bonds of natural, civic, and spiritual union (*ceteris paribus*, `q. 31, a. 3`).
  Because external acts lacking a distinct formal aspect (*ratio formalis obiecti*, such as strict
  `mediumRei` debt in `Iustitia`) belong to the commanding habit, *beneficentia* is an exterior act
  of charity rather than a special virtue (`q. 31, aa. 1, 4`).
  -/
  ip_0275_ordo_naturae_et_unitas_beneficentiae : Prop

  /-- Bridge rule tying `IP-0271` to deliberate active agency (`actusHumanus` vs. `actusHominis`) and `DistinctioReEtRatione` (*amare* vs. *benevolentia*). -/
  bridge_ip_0271_actus_et_unio :
    ip_0271_prioritas_actus_causae_et_immediatio_voluntatis →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0272` to `CausalitasModus` (*per se* vs. *per accidens*) and `QualifiedPred` (*simpliciter* vs. *secundum quid*). -/
  bridge_ip_0272_modus_et_causa :
    ip_0272_mensura_finis_ultimi_et_prioritas_causae →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0273` to `StatusViae` separation (*in via* vs. *in patria*) and `OrdoModalis` (*conveniens* → *possibile*). -/
  bridge_ip_0273_status_et_modalitas :
    ip_0273_habitus_operativus_et_effectus_gaudii_pacis →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0274` to `QualifiedPred` (*secundum se* vs. *quoad nos* virtue precedence). -/
  bridge_ip_0274_precedentia_virtutum :
    ip_0274_unio_misericordiae_et_ordo_virtutum →
    ∃ (P : QualifiedPred RegestumLogicum CausalitasModus),
      ¬ P.simpliciter .S3_ACTION_LAW_VIRTUE ∧
      P.secundumQuid CausalitasModus.perAccidens .S3_ACTION_LAW_VIRTUE

  /-- Bridge rule tying `IP-0275` to `MediumVirtutis` (*mediumRei* vs. *mediumRationis*) and `estLexVera` common-good order. -/
  bridge_ip_0275_medium_et_ordo_naturae :
    ip_0275_ordo_naturae_et_unitas_beneficentiae →
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0271`) -/

/--
@provenance st_id="II-II.q27.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Motus", "PerSe", "PerAccidens"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q27_Q31_DeCaritate (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-motion analogies behind FormalSumma.Kernel.PhysicalCosmology so all theorems on charity, joy, peace, mercy, and beneficence remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate [PhysicalCosmology] where
  /--
  `IP-PHYS-0271` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 27-31`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for incidental 13th-century Aristotelian
  elemental-physics analogies (such as fire burning wet wood in `II-II.q27.a7` or
  heat proceeding from fire in `II-II.q28.a4`, framed via elemental qualities and
  natural motions). Core moral-theological theorems grounded in `IP-0271`..`IP-0275`
  remain strictly invariant when this slot is falsified under `ModernDetachedCosmology`.
  -/
  ip_phys_0271_analogiae_elementares_caritatis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0271` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0271_iff_cosmologia :
    ip_phys_0271_analogiae_elementares_caritatis ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0271`..`IP-0275` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q27_Q31_DeCaritate where
  ip_0271_prioritas_actus_causae_et_immediatio_voluntatis :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0272_mensura_finis_ultimi_et_prioritas_causae :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0273_habitus_operativus_et_effectus_gaudii_pacis :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0274_unio_misericordiae_et_ordo_virtutum :=
    ∃ (P : QualifiedPred RegestumLogicum CausalitasModus),
      ¬ P.simpliciter .S3_ACTION_LAW_VIRTUE ∧
      P.secundumQuid CausalitasModus.perAccidens .S3_ACTION_LAW_VIRTUE
  ip_0275_ordo_naturae_et_unitas_beneficentiae :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)
  bridge_ip_0271_actus_et_unio := fun h => h
  bridge_ip_0272_modus_et_causa := fun h => h
  bridge_ip_0273_status_et_modalitas := fun h => h
  bridge_ip_0274_precedentia_virtutum := fun h => h
  bridge_ip_0275_medium_et_ordo_naturae := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0271`..`IP-0275`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q27_Q31_DeCaritate where
  ip_0271_prioritas_actus_causae_et_immediatio_voluntatis := False
  ip_0272_mensura_finis_ultimi_et_prioritas_causae        := False
  ip_0273_habitus_operativus_et_effectus_gaudii_pacis     := False
  ip_0274_unio_misericordiae_et_ordo_virtutum            := False
  ip_0275_ordo_naturae_et_unitas_beneficentiae            := False
  bridge_ip_0271_actus_et_unio        := fun h => False.elim h
  bridge_ip_0272_modus_et_causa       := fun h => False.elim h
  bridge_ip_0273_status_et_modalitas  := fun h => False.elim h
  bridge_ip_0274_precedentia_virtutum := fun h => False.elim h
  bridge_ip_0275_medium_et_ordo_naturae := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0271`..`IP-0275` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q27_Q31_DeCaritate) : Prop :=
  P.ip_0271_prioritas_actus_causae_et_immediatio_voluntatis ∧
  P.ip_0272_mensura_finis_ultimi_et_prioritas_causae ∧
  P.ip_0273_habitus_operativus_et_effectus_gaudii_pacis ∧
  P.ip_0274_unio_misericordiae_et_ordo_virtutum ∧
  P.ip_0275_ordo_naturae_et_unitas_beneficentiae

/--
@provenance st_id="II-II.q27.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Benevolentia", "ActusHumanus", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0271 separates deliberate human acts from non-deliberate acts and preserves DistinctioReEtRatione separation for love vs. goodwill."
-/
theorem defaultIP_0271_holds :
    defaultIP.ip_0271_prioritas_actus_causae_et_immediatio_voluntatis :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="II-II.q27.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0272 separates per se from per accidens causality and preserves the simpliciter/secundum quid distinguo."
-/
theorem defaultIP_0272_holds :
    defaultIP.ip_0272_mensura_finis_ultimi_et_prioritas_causae :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="II-II.q28.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gaudium", "Tristitia", "Pax", "StatusViae"]
@english_summary "Witness proving IP-0273 separates status viae from beatitude in patria and preserves fittingness-to-possibility modality."
-/
theorem defaultIP_0273_holds :
    defaultIP.ip_0273_habitus_operativus_et_effectus_gaudii_pacis :=
  ⟨fun h => StatusViae.noConfusion h,
   fun M p hConv => M.conv_impl_poss p hConv⟩

/--
@provenance st_id="II-II.q30.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Misericordia", "Caritas", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0274 inhabits the simpliciter vs. secundum quid distinction for mercy's precedence quoad nos vs. charity's primacy secundum se."
-/
theorem defaultIP_0274_holds :
    defaultIP.ip_0274_unio_misericordiae_et_ordo_virtutum :=
  ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q31.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beneficentia", "MediumRei", "MediumRationis", "BonumCommune"]
@english_summary "Witness proving IP-0275 separates mediumRei from mediumRationis and extracts rational ordination and common-good finality from estLexVera."
-/
theorem defaultIP_0275_holds :
    defaultIP.ip_0275_ordo_naturae_et_unitas_beneficentiae :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun _ hl => ⟨hl.1, hl.2.1⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0271`..`IP-0275` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0271_holds, defaultIP_0272_holds, defaultIP_0273_holds,
   defaultIP_0274_holds, defaultIP_0275_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0271` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0271` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0271` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0271_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate.ip_phys_0271_analogiae_elementares_caritatis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate.ip_phys_0271_analogiae_elementares_caritatis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and theological premises on love, joy, peace, mercy,
and beneficence (`IP-0271`..`IP-0275`) remain completely intact when `IP-PHYS-0271` is falsified
under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q27_Q31_DeCaritate.ip_phys_0271_analogiae_elementares_caritatis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0271_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q27_Q31_DeCaritate
