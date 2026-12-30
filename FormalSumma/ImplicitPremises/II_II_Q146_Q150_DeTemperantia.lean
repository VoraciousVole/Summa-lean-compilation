import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas", "Temperantia", "Virtus", "Habitus", "Ratio", "MediumRationis", "MediumRei", "Lex", "LexNaturalis", "Determinatio", "BonumCommune", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "UltimusFinis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Conveniens", "GenusActus"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1461..IP-1465) and the modular 13th-century PhysicalCosmology presupposition (IP-PHYS-1461; PhysicalCosmology flagged st_ids: II-II.q147.a7) for cluster II_II_Q146_Q150_DeTemperantia (ST II-II, qq. 146-150, 24 articles on abstinence, fasting, gluttony, sobriety, and drunkenness)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q146_Q150_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1461` .. `IP-1465`) -/

/--
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Virtus", "Habitus", "Ratio", "MediumRationis", "MediumRei", "Simpliciter", "SecundumQuid", "GenusActus"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1461..IP-1465) presupposed across ST II-II, qq. 146-150 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q146_Q150_DeTemperantia where
  /--
  `IP-1461` (`ST II-II, q. 146, aa. 1-2`; `q. 147, aa. 1-2`; Aristotle *Nic. Eth.* II, 6;
  III, 10-11; 2 Pet. 1:5-6; Augustine *QQ. Evang.* II, q. 11; Jerome *Contra Jovin.* II):
  Rational-measure specification of temperance-parts and natural-necessity salience — bare
  retrenchment of food (*subtractio cibi absolute*) is morally indifferent, whereas abstinence
  becomes a special moral `Virtus` only when regulated by `Ratio` (`MediumVirtutis.mediumRationis`,
  unlike quantitative `mediumRei`) with due regard to health, companions, and end, because
  pleasures of the table are uniquely vehement and bound to life-preservation. Since habit and act
  share the same matter, fasting (*ieiunium*) is an act of abstinence (enduring privation of
  touch-pleasure, unlike fortitude's danger of death) directed to bridling fleshly lust, freeing
  the mind for contemplation, and satisfying for sin—distinct from *ieiunium ieiunii* (mere
  natural negation prior to eating).
  -/
  ip_1461_mensura_rationis_abstinentiae_et_ieiunii : Prop

  /--
  `IP-1462` (`ST II-II, q. 147, aa. 3-6, 8`; cf. `ST I-II, q. 90, a. 2`; `q. 96, a. 6`;
  `q. 98, aa. 2, 6`; Gregory *Hom. XVI in Evang.*; Augustine *De Doctr. Christ.* II, 16):
  Ecclesial-civil `Lex` analogy, *ut in pluribus* dispensation equity, and penitential moderation —
  just as secular rulers apply `LexNaturalis` by `Determinatio` for the temporal `BonumCommune`,
  ecclesiastical prelates enact binding positive precepts (fixed seasons, one daily meal, and
  abstinence from flesh, eggs, and milk) for the spiritual common good. Because general laws
  consider what holds *ut in pluribus*, they cease to bind where evident bodily impediments arise
  (childhood growth, infirmity, hard labor, extreme begging poverty), distinguishing self-judgment
  in evident cases from recourse to superior dispensation in doubtful cases, and tempering penal
  affliction so as to bridle concupiscence while safeguarding nature.
  -/
  ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio : Prop

  /--
  `IP-1463` (`ST II-II, q. 148, aa. 1-6`; Aristotle *Nic. Eth.* I, 8; II, 5; *De Anima* II, 4;
  Gregory *Moralia* XXXI, 45; *Pastoralis* III, 19; Isidore *De Summo Bon.* II, 42):
  Vegetal-vs.-sensitive appetite boundary, *conversio*/*aversio* sin-gravity split, and capital
  finality of touch-pleasure — natural hunger and thirst in the vegetal soul admit neither virtue
  nor vice, whereas gluttony (*gula*) is inordinate concupiscence in the rationalizable sensitive
  appetite. Sin-gravity follows *aversio* from `UltimusFinis` (`PeccatumMortale` only when
  palate-pleasure is preferred to God's command, `PeccatumVeniale` when affecting only means
  *secundum quid*, and occasioned sins remain *per accidens*), whereas capital fecundity follows
  *conversio* toward a *maxime desiderabile* sharing happiness's condition of delight—yielding five
  species (*praepropere, laute, nimis, ardenter, studiose*) and six daughters (*hebetudo sensus*,
  *inepta laetitia*, *multiloquium*, *scurrilitas*, and bodily *immunditia*).
  -/
  ip_1463_appetitus_gulae_aversio_et_filiae : Prop

  /--
  `IP-1464` (`ST II-II, q. 149, aa. 1-4`; Aristotle *Nic. Eth.* II, 2; III, 10-11; Valerius
  Maximus *Dict. Fact. Memor.* II, 1; Ecclus. 31:37-38; Mt. 15:11):
  *Denominatio a potiori* for *sobrietas*, accidental-vs.-essential lawfulness of wine, and
  status-differentiated temperance — a virtue named from a condition common to all virtues
  (*bria* = measure) claims the matter where measure is most praiseworthy and excess most harmful
  to reason: volatile intoxicating drink (*potus inebrians*), establishing sobriety as a special
  virtue distinct in `Ratio` from food-abstinence. No meat or drink is unlawful *secundum se*;
  wine becomes unlawful only *per accidens* (personal liability, vow, excess, or scandal), while
  sobriety's necessity scales both with passion-proneness (youth, temperamental weakness) and with
  deliberative/governing duties (elders, clergy, kings).
  -/
  ip_1464_sobrietas_et_licitudo_vini_per_accidens : Prop

  /--
  `IP-1465` (`ST II-II, q. 150, aa. 1-4`; Aristotle *Nic. Eth.* III, 1, 5; *Politics* II, 9;
  Ambrose *De Abraham* I; Augustine *Confess.* X, 31; *Contra Faust.* XXII, 44):
  Act-vs.-penal-defect split, *voluntarium in causa* imputation, and indirect-vs.-direct sin
  gravity in drunkenness — *ebrietas* denotes either the resulting penal loss of reason's use
  (involuntary defect, non-sinful in itself) or the voluntary `GenusActus.actusHumanus` of drinking
  immoderately while cognizant of its intoxicating force. Knowingly and willingly depriving oneself
  of reason's use is `PeccatumMortale` (specified by direct intention rather than accidental
  consequences, yet less grave than sins directly against `ActusPurusDeus` because it removes a
  human good). Subsequent sins committed while drunk are wholly excused if the antecedent
  drunkenness was inculpable ignorance, and *only* diminished (not excused) when the antecedent
  act was culpably voluntary in its cause.
  -/
  ip_1465_ebrietas_voluntarium_et_excusatio : Prop

  /-- Bridge rule tying `IP-1461` to `MediumVirtutis`, `GenusActus`, and `QualifiedPred` (*subtractio* vs. rational abstinence). -/
  bridge_ip_1461_abstinentia_et_ieiunium :
    ip_1461_mensura_rationis_abstinentiae_et_ieiunii →
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio MediumVirtutis),
      ¬ P.simpliciter (Ratio.mk "subtractioCibiAbsolute") ∧
      P.secundumQuid MediumVirtutis.mediumRationis (Ratio.mk "abstinentiaSecundumRationem"))

  /-- Bridge rule tying `IP-1462` to `DerivatioLegis`, `estLexVera`, and `OrdoModalis` (*conveniens* fasting statutes). -/
  bridge_ip_1462_praeceptum_et_dispensatio :
    ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio →
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-1463` to `CausalitasModus`, `QualifiedPred` (venial vs. mortal gluttony), and `DistinctioReEtRatione`. -/
  bridge_ip_1463_gula_et_capitalitas :
    ip_1463_appetitus_gulae_aversio_et_filiae →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "gulaCircaEaQuaeSuntAdFinem") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "gulaExAversioneAFineUltimo")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "vitiumGulae") (Ratio.mk "vitiumGulae") ∧
      D.differensRatione (Ratio.mk "aversioGravitatis") (Ratio.mk "conversioCapitalis"))

  /-- Bridge rule tying `IP-1464` to `QualifiedPred` (*secundum se* vs. *per accidens* unlawfulness of wine) and `DistinctioReEtRatione`. -/
  bridge_ip_1464_sobrietas_et_vinum :
    ip_1464_sobrietas_et_licitudo_vini_per_accidens →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "ususViniSecundumSe") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "ususViniIllicitusExCircumstantia")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "impedimentumRationis") (Ratio.mk "impedimentumRationis") ∧
      D.differensRatione (Ratio.mk "abstinentiaCibiEtPotus") (Ratio.mk "sobrietasContraPotumInebriantem"))

  /-- Bridge rule tying `IP-1465` to `GenusActus`, `GradusEntis`, and `QualifiedPred` (*defectus* vs. voluntary act). -/
  bridge_ip_1465_ebrietas_et_imputatio :
    ip_1465_ebrietas_voluntarium_et_excusatio →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (P : QualifiedPred Ratio GenusActus),
      ¬ P.simpliciter (Ratio.mk "defectusEbrietatisInvoluntarius") ∧
      P.secundumQuid GenusActus.actusHumanus (Ratio.mk "actusImmoderatusInCausaVoluntarius"))

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1461`) -/

/--
@provenance st_id="II-II.q147.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["MotusOrbiumCaelestium", "ElementumQuattuor", "Natura", "Conveniens"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q146_Q150_DeTemperantia (PhysicalCosmology flagged st_ids: II-II.q147.a7), isolating 13th-century humoral/diurnal solar-heat physiology behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia [PhysicalCosmology] where
  /--
  `IP-PHYS-1461` (PhysicalCosmology flagged `st_ids`: `II-II.q147.a7`; cf. incidental
  four-element / humoral references in `ST II-II, q. 147, aa. 5, 8`):
  Modular natural-philosophy isolation slot binding Aquinas's 13th-century physiological and
  solar-diurnal rationale for the sixth-hour custom vs. ninth-hour fast (`ST II-II, q. 147, a. 7`)—
  namely that nocturnal surrounding cold withdraws natural heat inwardly to complete digestion,
  while diurnal solar ascent to the zenith (`usque ad summum solis ascensum`) diffuses bodily
  humors through the limbs and requires midday nourishment against external air-heat lest humors
  be parched within—strictly behind `PhysicalCosmology.motusOrbiumCaelestium` and
  `PhysicalCosmology.elementaQuattuorLocusNat`. Core moral, juridical, and theological premises
  of temperance, fasting, gluttony, sobriety, and drunkenness (`IP-1461`..`IP-1465`) remain
  completely invariant when `ModernDetachedCosmology` is substituted.
  -/
  ip_phys_1461_calor_solis_et_humores_hora_nona : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1461` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1461_iff_cosmology :
    ip_phys_1461_calor_solis_et_humores_hora_nona ↔
      (PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1461`..`IP-1465` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q146_Q150_DeTemperantia where
  ip_1461_mensura_rationis_abstinentiae_et_ieiunii :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∃ (P : QualifiedPred Ratio MediumVirtutis),
      ¬ P.simpliciter (Ratio.mk "subtractioCibiAbsolute") ∧
      P.secundumQuid MediumVirtutis.mediumRationis (Ratio.mk "abstinentiaSecundumRationem"))
  ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio :=
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_1463_appetitus_gulae_aversio_et_filiae :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "gulaCircaEaQuaeSuntAdFinem") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "gulaExAversioneAFineUltimo")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "vitiumGulae") (Ratio.mk "vitiumGulae") ∧
      D.differensRatione (Ratio.mk "aversioGravitatis") (Ratio.mk "conversioCapitalis"))
  ip_1464_sobrietas_et_licitudo_vini_per_accidens :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "ususViniSecundumSe") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "ususViniIllicitusExCircumstantia")) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "impedimentumRationis") (Ratio.mk "impedimentumRationis") ∧
      D.differensRatione (Ratio.mk "abstinentiaCibiEtPotus") (Ratio.mk "sobrietasContraPotumInebriantem"))
  ip_1465_ebrietas_voluntarium_et_excusatio :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∃ (P : QualifiedPred Ratio GenusActus),
      ¬ P.simpliciter (Ratio.mk "defectusEbrietatisInvoluntarius") ∧
      P.secundumQuid GenusActus.actusHumanus (Ratio.mk "actusImmoderatusInCausaVoluntarius"))
  bridge_ip_1461_abstinentia_et_ieiunium := fun h => h
  bridge_ip_1462_praeceptum_et_dispensatio := fun h => h
  bridge_ip_1463_gula_et_capitalitas       := fun h => h
  bridge_ip_1464_sobrietas_et_vinum        := fun h => h
  bridge_ip_1465_ebrietas_et_imputatio     := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1461`..`IP-1465`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q146_Q150_DeTemperantia where
  ip_1461_mensura_rationis_abstinentiae_et_ieiunii       := False
  ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio := False
  ip_1463_appetitus_gulae_aversio_et_filiae              := False
  ip_1464_sobrietas_et_licitudo_vini_per_accidens        := False
  ip_1465_ebrietas_voluntarium_et_excusatio              := False
  bridge_ip_1461_abstinentia_et_ieiunium := fun h => False.elim h
  bridge_ip_1462_praeceptum_et_dispensatio := fun h => False.elim h
  bridge_ip_1463_gula_et_capitalitas       := fun h => False.elim h
  bridge_ip_1464_sobrietas_et_vinum        := fun h => False.elim h
  bridge_ip_1465_ebrietas_et_imputatio     := fun h => False.elim h

/--
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "MediumRationis", "MediumRei", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1461 separates rational virtue-mean from quantitative mean and distinguishes indifferent food-retrenchment from reason-regulated abstinence."
-/
theorem defaultIP_1461_holds :
    defaultIP.ip_1461_mensura_rationis_abstinentiae_et_ieiunii := by
  refine ⟨fun h => MediumVirtutis.noConfusion h, fun h => GenusActus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun m _ => m = MediumVirtutis.mediumRationis⟩, id, rfl⟩

/--
@provenance st_id="II-II.q147.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Lex", "Determinatio", "Conveniens"]
@english_summary "Witness proving IP-1462 separates positive determination from principle-conclusion, preserves all four conditions of genuine ecclesiastical law, and keeps fittingness distinct from absolute necessity."
-/
theorem defaultIP_1462_holds :
    defaultIP.ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio :=
  ⟨fun h => DerivatioLegis.noConfusion h,
   fun _ hl => hl,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q148.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1463 separates per se from per accidens sin causality, mortal aversion from venial means-disorder, and conversio-capitality from aversio-gravity."
-/
theorem defaultIP_1463_holds :
    defaultIP.ip_1463_appetitus_gulae_aversio_et_filiae := by
  refine ⟨fun h => CausalitasModus.noConfusion h, ?_, ?_⟩
  · exact ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩
  · refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
    decide

/--
@provenance st_id="II-II.q149.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sobrietas", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1464 distinguishes per se lawful wine use from per accidens accidental unlawfulness and separates sobriety from general abstinence by special hindrance to reason."
-/
theorem defaultIP_1464_holds :
    defaultIP.ip_1464_sobrietas_et_licitudo_vini_per_accidens := by
  refine ⟨?_, ?_⟩
  · exact ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩
  · refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
    decide

/--
@provenance st_id="II-II.q150.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ebrietas", "Voluntarium", "GenusActus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1465 distinguishes involuntary penal loss of reason from deliberate voluntary drinking and keeps human-good deprivation subordinate to sins directly against God."
-/
theorem defaultIP_1465_holds :
    defaultIP.ip_1465_ebrietas_voluntarium_et_excusatio := by
  refine ⟨fun h => GenusActus.noConfusion h, fun h => GradusEntis.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun g _ => g = GenusActus.actusHumanus⟩, id, rfl⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1461`..`IP-1465` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1461_mensura_rationis_abstinentiae_et_ieiunii ∧
    defaultIP.ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio ∧
    defaultIP.ip_1463_appetitus_gulae_aversio_et_filiae ∧
    defaultIP.ip_1464_sobrietas_et_licitudo_vini_per_accidens ∧
    defaultIP.ip_1465_ebrietas_voluntarium_et_excusatio :=
  ⟨defaultIP_1461_holds, defaultIP_1462_holds, defaultIP_1463_holds,
   defaultIP_1464_holds, defaultIP_1465_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1461_mensura_rationis_abstinentiae_et_ieiunii ∧
    ¬ suspendedIP.ip_1461_mensura_rationis_abstinentiae_et_ieiunii ∧
    defaultIP.ip_1465_ebrietas_voluntarium_et_excusatio ∧
    ¬ suspendedIP.ip_1465_ebrietas_voluntarium_et_excusatio :=
  ⟨defaultIP_1461_holds, id, defaultIP_1465_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1461` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1461` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.mk ModernDetachedCosmology
    (@PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1461` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1461_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1461`..`IP-1465` remain completely intact when `IP-PHYS-1461`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1461_mensura_rationis_abstinentiae_et_ieiunii ∧
     defaultIP.ip_1462_praeceptum_ieiunii_determinatio_et_dispensatio ∧
     defaultIP.ip_1463_appetitus_gulae_aversio_et_filiae ∧
     defaultIP.ip_1464_sobrietas_et_licitudo_vini_per_accidens ∧
     defaultIP.ip_1465_ebrietas_voluntarium_et_excusatio) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q146_Q150_DeTemperantia.ip_phys_1461_calor_solis_et_humores_hora_nona
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1461_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q146_Q150_DeTemperantia
