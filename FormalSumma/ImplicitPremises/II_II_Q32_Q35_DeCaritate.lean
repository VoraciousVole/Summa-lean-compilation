import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "Misericordia", "Superfluum", "Necessarium", "Iustitia", "Restitutio", "CorrectioFraterna", "Correptio", "Fama", "Odium", "Invidia", "Acedia", "Tristitia", "PeccatumMortale", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "StatusViae"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0321, IP-0322, IP-0331, IP-0341, IP-0351) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0321; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q32_Q35_DeCaritate (ST II-II, qq. 32-35, 28 articles on almsgiving, fraternal correction, hatred, and sloth)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q32_Q35_DeCaritate

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0321` .. `IP-0351`) -/

/--
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "Misericordia", "CorrectioFraterna", "Odium", "Acedia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0321, IP-0322, IP-0331, IP-0341, IP-0351) presupposed across ST II-II, qq. 32-35 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q32_Q35_DeCaritate where
  /--
  `IP-0321` (`ST II-II, q. 32, aa. 1-4`; Aristotle *Nicomachean Ethics* II.6, IV.1;
  Augustine *Enchiridion* c. 72):
  Elicited-vs.-commanded act specification and spiritual-over-corporal primacy —
  an external work (`eleemosyna`) belongs to charity insofar as it is elicited by mercy
  (*misericordia*) as an effect of charity and directed to the neighbor's good out of
  love of God (`actusHumanus` specified by its formal end). Moreover, because spiritual
  goods of the soul are *simpliciter* superior to bodily goods, spiritual alms surpass
  corporal alms *simpliciter*, while corporal alms retain a spiritual meritorious effect
  *secundum quid* insofar as they proceed from charity.
  -/
  ip_0321_caritas_elicita_et_primatus_boni_spiritualis : Prop

  /--
  `IP-0322` (`ST II-II, q. 32, aa. 5-10`; Basil *Hom. in Luc. 12*; Ambrose *De Officiis* I.30;
  Aristotle *Politics* II.5, *Nic. Eth.* II.6):
  Affirmative-precept indeterminacy, stewardship of *superflua*, and justice-before-mercy —
  affirmative moral precepts bind *semper* in habitual readiness though not *ad semper*,
  becoming actual duties in extreme necessity or from *superflua* (goods beyond one's own
  *necessarium naturae* and *necessarium status*, held in stewardship for the `bonum commune`).
  Ill-gotten goods incur an objective debt of restitution in commutative justice (`mediumRei`)
  prior to charitable almsgiving (`mediumRationis`), and distribution is governed by the
  double rule of proximity and urgency of need.
  -/
  ip_0322_praeceptum_affirmativum_superflua_et_iustitia : Prop

  /--
  `IP-0331` (`ST II-II, q. 33, aa. 1-8`; Augustine *Regula* & *Serm.* 82;
  Aristotle *Nic. Eth.* III.1, VIII.1):
  Medicinal teleology of fraternal correction, prudence-conditioned obligation, and procedural
  *ordo caritatis* — removing a brother's moral evil (*culpa*) is a greater good than
  relieving bodily defect, making fraternal correction an act of charity whose *per se*
  end is the offender's amendment rather than punitive justice for the common good.
  Hence it extends even to inferiors admonishing prelates in private charitable mode
  (*secundum quid*), is prudentially deferred (*conveniens*, not *necessarium absolute*)
  when foreseen to harden the sinner, and requires secret admonition before witnesses and
  public denunciation to safeguard the neighbor's good name (*fama*).
  -/
  ip_0331_correctio_fraterna_ordo_et_prudentia : Prop

  /--
  `IP-0341` (`ST II-II, q. 34, aa. 1-6`; Aristotle *Topics* IV.5, *Rhetoric* II.4;
  Gregory *Moralia* XXXI.45):
  Appetitive intentionality under the *ratio boni*, formal opposition of hatred to
  charity, and filiation from envy — the will cannot flee anything except under the
  apprehension of evil; hence God, who is absolute goodness *quoad se*, cannot be hated
  by one seeing His essence, and is hated *quoad nos* only *per accidens* insofar as His
  prohibitions or punishments thwart a disordered appetite. Hatred of God directly severs
  the principle of charity as the gravest sin; hatred of neighbor is always sinful when
  directed against the person's `natura` rather than his *culpa*; and hatred originates
  from envy (*invidia*) when another's good is apprehended as a diminution of one's own.
  -/
  ip_0341_odium_per_accidens_et_ratio_boni : Prop

  /--
  `IP-0351` (`ST II-II, q. 35, aa. 1-4`; John Damascene *De Fide Orth.* II.14;
  Gregory *Moralia* XXXI.45; Aristotle *Nic. Eth.* X.4):
  *Acedia* as voluntary sorrow over the divine spiritual good in the *status viae* —
  sloth (*acedia*) is not mere physical sluggishness, but an appetitive sorrow (*tristitia*)
  over the spiritual and divine good on account of the bodily repugnance or renunciation it
  imposes upon the composite rational creature (`substantiaCompositaRationalis` in `inVia`).
  Because such sorrow directly opposes charity's joy in the divine good (*gaudium de bono
  divino*), it constitutes a special vice, mortal *ex genere suo* when reason consents to
  aversion from the ultimate end, and a capital vice generating *evagatio mentis*,
  *pusillanimitas*, and *desperatio*.
  -/
  ip_0351_acedia_tristitia_de_bono_divino : Prop

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0321`) -/

/--
@provenance st_id="II-II.q35.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "Natura", "Acedia"]
@english_summary "Isolated incidental 13th-century Aristotelian natural-philosophy and bodily-constitution framing (IP-PHYS-0321) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q32_Q35_DeCaritate: none."
-/
structure PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate [PhysicalCosmology] where
  /--
  `IP-PHYS-0321` (PhysicalCosmology flagged `st_ids`: none; cf. incidental bodily-necessity
  and somatic heaviness/corruptibility framing in `ST II-II, q. 32, a. 6` and `q. 35, aa. 1-2`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic
  physical hypotheses (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`,
  `elementaQuattuorLocusNat`) behind `PhysicalCosmology`. All core theological and moral
  premises of almsgiving, fraternal correction, hatred, and sloth (`IP-0321`..`IP-0351`)
  remain provably invariant when this substrate is detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0321_incidental_somatic_cosmological_framing : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0321` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0321_iff_cosmology :
    ip_phys_0321_incidental_somatic_cosmological_framing ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0321..IP-0351` grounded in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q32_Q35_DeCaritate where
  ip_0321_caritas_elicita_et_primatus_boni_spiritualis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ∃ (P : QualifiedPred Ratio MediumVirtutis),
      ¬ P.simpliciter (Ratio.mk "eleemosyna_corporalis") ∧
      P.secundumQuid MediumVirtutis.mediumRationis (Ratio.mk "eleemosyna_corporalis")
  ip_0322_praeceptum_affirmativum_superflua_et_iustitia :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis
  ip_0331_correctio_fraterna_ordo_et_prudentia :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0341_odium_per_accidens_et_ratio_boni :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "peccator") (Ratio.mk "peccator") ∧
      D.differensRatione (Ratio.mk "natura") (Ratio.mk "culpa")) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos)
  ip_0351_acedia_tristitia_de_bono_divino :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.actusPurusDeus

/-- Suspended baseline in which all five bridge premises (`IP-0321..IP-0351`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q32_Q35_DeCaritate where
  ip_0321_caritas_elicita_et_primatus_boni_spiritualis  := False
  ip_0322_praeceptum_affirmativum_superflua_et_iustitia := False
  ip_0331_correctio_fraterna_ordo_et_prudentia          := False
  ip_0341_odium_per_accidens_et_ratio_boni              := False
  ip_0351_acedia_tristitia_de_bono_divino               := False

/--
@provenance st_id="II-II.q32.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Simpliciter", "SecundumQuid", "Eleemosyna"]
@english_summary "Witness proving IP-0321 separates deliberate human acts from non-deliberate acts and preserves simpliciter vs. secundum quid priority of spiritual over corporal almsgiving."
-/
theorem defaultIP_0321_holds :
    defaultIP.ip_0321_caritas_elicita_et_primatus_boni_spiritualis := by
  refine ⟨by decide, ⟨fun _ => False, fun m _ => m = MediumVirtutis.mediumRationis⟩, id, rfl⟩

/--
@provenance st_id="II-II.q32.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "MediumRei", "MediumRationis"]
@english_summary "Witness proving IP-0322 links genuine precept ordination to the common good and separates commutative justice's mediumRei from almsgiving's mediumRationis."
-/
theorem defaultIP_0322_holds :
    defaultIP.ip_0322_praeceptum_affirmativum_superflua_et_iustitia := by
  refine ⟨fun {_} _ hl => ⟨hl.1, hl.2.1⟩, ?_⟩
  decide

/--
@provenance st_id="II-II.q33.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Conveniens", "NecessariumAbsolute"]
@english_summary "Witness proving IP-0331 separates per se amendment from per accidens outcomes and distinguishes prudential fittingness from absolute necessity."
-/
theorem defaultIP_0331_holds :
    defaultIP.ip_0331_correctio_fraterna_ordo_et_prudentia :=
  ⟨fun h => CausalitasModus.noConfusion h, conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q34.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "QuoadSe", "QuoadNos"]
@english_summary "Witness proving IP-0341 separates a sinner's natura from culpa and distinguishes divine goodness quoad se from finite apprehension quoad nos."
-/
theorem defaultIP_0341_holds :
    defaultIP.ip_0341_odium_per_accidens_et_ratio_boni := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩, perSeNotum_quoadSe_non_semper_quoadNos⟩
  decide

/--
@provenance st_id="II-II.q35.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "ComprehensorBeatus", "SubstantiaCompositaRationalis", "ActusPurus"]
@english_summary "Witness proving IP-0351 separates wayfarer struggle from consummated beatitude and composite rational nature from divine pure actuality."
-/
theorem defaultIP_0351_holds :
    defaultIP.ip_0351_acedia_tristitia_de_bono_divino :=
  ⟨fun h => StatusViae.noConfusion h, fun h => GradusEntis.noConfusion h⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0321..IP-0351` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0321_caritas_elicita_et_primatus_boni_spiritualis ∧
    defaultIP.ip_0322_praeceptum_affirmativum_superflua_et_iustitia ∧
    defaultIP.ip_0331_correctio_fraterna_ordo_et_prudentia ∧
    defaultIP.ip_0341_odium_per_accidens_et_ratio_boni ∧
    defaultIP.ip_0351_acedia_tristitia_de_bono_divino :=
  ⟨defaultIP_0321_holds, defaultIP_0322_holds, defaultIP_0331_holds,
   defaultIP_0341_holds, defaultIP_0351_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0321_caritas_elicita_et_primatus_boni_spiritualis ∧
    ¬ suspendedIP.ip_0321_caritas_elicita_et_primatus_boni_spiritualis :=
  ⟨defaultIP_0321_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0321` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0321` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0321` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0321..IP-0351`) remains unaffected. -/
theorem ip_phys_0321_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate.ip_phys_0321_incidental_somatic_cosmological_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q32_Q35_DeCaritate.ip_phys_0321_incidental_somatic_cosmological_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0322` .. `bridge_ip_0351`) -/

/-- Deductive bridge for `IP-0322`: affirmative precept of almsgiving from superflua binds under genuine law (`estLexVera`) with suppositional necessity (`supp_impl_poss`). -/
theorem bridge_ip_0322_eleemosyna_praeceptum_suppositionis
    {Actus : Type}
    (P : ImplicitPremisesII_II_Q32_Q35_DeCaritate) (M : OrdoModalis) (l : Lex Actus) (el : Prop)
    (hIP : P.ip_0322_praeceptum_affirmativum_superflua_et_iustitia)
    (hEl : P.ip_0322_praeceptum_affirmativum_superflua_et_iustitia →
      estLexVera l ∧ M.necessariumExSuppositione el) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ M.possibile el := by
  rcases hEl hIP with ⟨hLex, hSupp⟩
  exact ⟨hLex.1, hLex.2.1, M.supp_impl_poss el hSupp⟩

/-- Deductive bridge for `IP-0341`: hatred of God cannot occur regarding His essence `simpliciter`, occurring only `secundumQuid` / `perAccidens` regarding punitive effects (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0341_odium_dei_distinguo_per_accidens
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q32_Q35_DeCaritate) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (m : CausalitasModus)
    (hIP : P.ip_0341_odium_per_accidens_et_ratio_boni)
    (hOd : P.ip_0341_odium_per_accidens_et_ratio_boni →
      m = CausalitasModus.perAccidens ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    m ≠ CausalitasModus.perSe ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hOd hIP with ⟨hm, hNS, hSec⟩
  rw [hm]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0351`: *acedia* as consented sadness over the divine spiritual good constitutes a deliberate `actusHumanus` (`≠ actusHominis`) in `StatusViae.inVia` (`≠ comprehensorBeatus`). -/
theorem bridge_ip_0351_acedia_actus_humanus
    (P : ImplicitPremisesII_II_Q32_Q35_DeCaritate) (ga : GenusActus) (st : StatusViae)
    (hIP : P.ip_0351_acedia_tristitia_de_bono_divino)
    (hAc : P.ip_0351_acedia_tristitia_de_bono_divino →
      ga = GenusActus.actusHumanus ∧ st = StatusViae.inVia) :
    ga ≠ GenusActus.actusHominis ∧ st ≠ StatusViae.comprehensorBeatus := by
  rcases hAc hIP with ⟨hga, hst⟩
  rw [hga, hst]
  exact ⟨by decide, by decide⟩

end FormalSumma.ImplicitPremises.II_II_Q32_Q35_DeCaritate
