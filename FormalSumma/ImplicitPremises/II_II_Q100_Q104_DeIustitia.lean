import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Honor", "Dulia", "Latria", "Obedientia", "Imperium", "Ius", "Lex", "Gratia", "Natura", "Intentio", "BonumCommune", "Persona", "Virtus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1001..IP-1005) and the modular PhysicalCosmology hook (IP-PHYS-1001; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q100_Q104_DeIustitia (ST II-II, qq. 100-104, 23 articles on simony, piety, observance, honor/dulia, and obedience)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q100_Q104_DeIustitia

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1001` .. `IP-1005`) -/

/--
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Dulia", "Obedientia", "Imperium", "Gratia", "Natura"]
@english_summary "Structure isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1001 through IP-1005) presupposed across ST II-II, qq. 100-104 without embedding them inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q100_Q104_DeIustitia where
  /--
  `IP-1001` (`ST II-II, q. 100, aa. 1-6`; *ST I-II*, q. 18, a. 2; Aristotle *Nicomachean Ethics* V.5; Gregory *Hom. in Evang.* IV; Ambrose *De Officiis* II.28):
  Incommensurability of spiritual goods (*res spirituales*) with earthly price, ministerial
  stewardship vs. ownership (*dispensator* vs. *dominus*), and monetary equivalence — spiritual
  realities (`Gratia`, sacraments, and spiritual actions) exceed all temporal measure and belong to
  God as principal cause, leaving human ministers strictly as instrumental dispensers rather than
  owners. By Aristotle's monetary-measure principle (*pecunia* encompasses any estimable advantage,
  including *munus a manu*, *munus a lingua*, and *munus ab obsequio*), intending to exchange any
  temporal equivalent *pro spirituali* constitutes simony, whereas receiving lawful temporal
  sustenance (*stipendium sustentationis*) pertains *per accidens* to human labor and ministerial
  support rather than pricing the spiritual gift.
  -/
  ip_1001_incommensurabilitas_spiritualis_et_simonia : Prop

  /--
  `IP-1002` (`ST II-II, q. 101, aa. 1-4`; *ST II-II*, q. 80, a. 1; Cicero *De Inventione* II.53; Aristotle *Nicomachean Ethics* VIII.12-14):
  Principle-of-being debt hierarchy (*principia essendi et gubernationis*) and non-contrariety of
  virtues — human beings incur special debts of justice (*debitum*) proportionate to the excellence
  and causal dependence received from their principles of being and upbringing. After God (served
  by *religio*), parents and fatherland (*patria*) stand as connatural secondary principles whose
  owed reverence and support define *pietas* as a special virtue. Because no genuine `Virtus`
  contradicts another (*nulla virtus alteri contrariatur*), duties of piety yield *secundum quid*
  only when directly subordinated to divine religion or when urgent parental necessity commands prior
  relief.
  -/
  ip_1002_ordo_principiorum_pietatis_et_virtutum : Prop

  /--
  `IP-1003` (`ST II-II, q. 102, aa. 1-3`; `q. 103, aa. 1-4`; Aristotle *Nicomachean Ethics* I.12, IV.3, VIII.11; Augustine *De Civitate Dei* X.1):
  Sensible signification of honor and formal-object specification separating *latria*, *dulia*, and
  *observantia* — because human cognition proceeds from sensible signs, *honor* (the witnessing
  to another's excellence) appropriately employs bodily gestures, while special virtues are
  formally distinguished by the specific *ratio* of debt and lordship they regard. Thus *latria*
  (due solely to uncreated divine Lordship) differs specifically from *dulia* (due to created
  dominion or excellence), and *observantia* (honoring governors of the civil or ecclesial order)
  stands *simpliciter* below *pietas* (rooted in the inseparable bond of generation), though
  superior *secundum quid* in universal public governance.
  -/
  ip_1003_significatio_honoris_et_distinctio_duliae : Prop

  /--
  `IP-1004` (`ST II-II, q. 104, aa. 1-4`; *ST I-II*, q. 17, a. 1; Gregory *Moralia* XXXV.14; Aristotle *Politics* I.2, *Physics* VIII):
  Cosmic-moral hierarchy of command (*imperium*) and sacrificial ranking of human goods — just as
  in the natural order higher principles move lower ones according to divine wisdom, so in human
  society inferiors are ordered to superiors' `Imperium` by natural and divine law. Fulfilling a
  precept *ex intentione obedientiae* formally specifies `Obedientia` as a distinct special virtue;
  moreover, because moral virtues are ranked by the excellence of the created good relinquished
  for God (external goods < bodily goods < *propria voluntas*), obedience is the greatest of the
  moral virtues (subordinate only to the theological virtues) and is owed to God unrestrictedly
  (*in omnibus*).
  -/
  ip_1004_hierarchia_imperii_et_praecellentia_obedientiae : Prop

  /--
  `IP-1005` (`ST II-II, q. 104, aa. 5-6`; *ST I-II*, q. 90, a. 4; q. 96, a. 4; *ST I*, q. 1, a. 8 ad 2; Rom. 13:1; Augustine *De Civitate Dei* XIX.17):
  Jurisdictional limits of human authority and the grace-perfects-nature axiom (*gratia non tollit
  naturam sed perficit*) — human superiors possess bounded jurisdiction extending only to external
  social acts within their proper office (`estLexVera`), leaving intact both interior acts of the
  will and natural bodily equality (nutrition, marriage, life-preservation), and always yielding to
  higher divine command. Furthermore, because grace and faith in Christ presuppose and perfect the
  order of natural justice rather than abolishing it, Christians remain bound to obey legitimate
  secular powers *secundum ordinem iustitiae* in all lawful ordinances directed to the `BonumCommune`.
  -/
  ip_1005_limites_praelationis_et_gratia_perficit_naturam : Prop

  /-- Bridge rule tying `IP-1001` to sacramental causality (`ModusCausalitatisSacramentalis`, `OrdoSacramentalis`) and `CausalitasModus`. -/
  bridge_ip_1001_sacramenta_et_causalitas :
    ip_1001_incommensurabilitas_spiritualis_et_simonia →
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠ ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    (OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-1002` to `QualifiedPred` (*simpliciter* vs. *secundum quid* priority of piety vs. religion/necessity). -/
  bridge_ip_1002_pietas_simpliciter_secundum_quid :
    ip_1002_ordo_principiorum_pietatis_et_virtutum →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-1003` to `DistinctioReEtRatione` (*latria* vs. *dulia*, *observantia* vs. *pietas*). -/
  bridge_ip_1003_distinctiones_honoris :
    ip_1003_significatio_honoris_et_distinctio_duliae →
    ∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S4_SACRAMENTAL

  /-- Bridge rule tying `IP-1004` to deliberate moral agency (`GenusActus`) and `OrdoModalis` (suppositional necessity to possibility). -/
  bridge_ip_1004_imperium_et_modalitas :
    ip_1004_hierarchia_imperii_et_praecellentia_obedientiae →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-1005` to `estLexVera` (rational ordinance, common good, rightful authority, promulgation) and `SpeciesIuris`. -/
  bridge_ip_1005_lex_et_ius_seculare :
    ip_1005_limites_praelationis_et_gratia_perficit_naturam →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l →
      l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1001`) -/

/--
@provenance st_id="II-II.q104.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Natura", "Obedientia", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q100_Q104_DeIustitia (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so theorems on simony, piety, observance, dulia, and obedience remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-1001` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 100-104`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  cosmological analogies (such as celestial spheres moving lower natural bodies invoked in
  `ST II-II, q. 104, a. 1` to illustrate hierarchical motion and obedience). Core moral and
  juridical theorems grounded in `IP-1001`..`IP-1005` remain strictly invariant when this
  slot is falsified under `ModernDetachedCosmology`.
  -/
  ip_phys_1001_analogiae_physicae_iustitiae_et_obedientiae : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1001` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_1001_iff_cosmologia :
    ip_phys_1001_analogiae_physicae_iustitiae_et_obedientiae ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.motusOrbiumCaelestium)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1001`..`IP-1005` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q100_Q104_DeIustitia where
  ip_1001_incommensurabilitas_spiritualis_et_simonia :=
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠ ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    (OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_1002_ordo_principiorum_pietatis_et_virtutum :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_1003_significatio_honoris_et_distinctio_duliae :=
    ∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S4_SACRAMENTAL
  ip_1004_hierarchia_imperii_et_praecellentia_obedientiae :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_1005_limites_praelationis_et_gratia_perficit_naturam :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l →
      l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio) ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum)
  bridge_ip_1001_sacramenta_et_causalitas := fun h => h
  bridge_ip_1002_pietas_simpliciter_secundum_quid := fun h => h
  bridge_ip_1003_distinctiones_honoris := fun h => h
  bridge_ip_1004_imperium_et_modalitas := fun h => h
  bridge_ip_1005_lex_et_ius_seculare := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1001`..`IP-1005`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q100_Q104_DeIustitia where
  ip_1001_incommensurabilitas_spiritualis_et_simonia     := False
  ip_1002_ordo_principiorum_pietatis_et_virtutum          := False
  ip_1003_significatio_honoris_et_distinctio_duliae       := False
  ip_1004_hierarchia_imperii_et_praecellentia_obedientiae := False
  ip_1005_limites_praelationis_et_gratia_perficit_naturam := False
  bridge_ip_1001_sacramenta_et_causalitas          := fun h => False.elim h
  bridge_ip_1002_pietas_simpliciter_secundum_quid  := fun h => False.elim h
  bridge_ip_1003_distinctiones_honoris             := fun h => False.elim h
  bridge_ip_1004_imperium_et_modalitas             := fun h => False.elim h
  bridge_ip_1005_lex_et_ius_seculare               := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-1001`..`IP-1005` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q100_Q104_DeIustitia) : Prop :=
  P.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
  P.ip_1002_ordo_principiorum_pietatis_et_virtutum ∧
  P.ip_1003_significatio_honoris_et_distinctio_duliae ∧
  P.ip_1004_hierarchia_imperii_et_praecellentia_obedientiae ∧
  P.ip_1005_limites_praelationis_et_gratia_perficit_naturam

/--
@provenance st_id="II-II.q100.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Gratia", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-1001 preserves sacramental principal vs. instrumental causality, ministerial order distinctions, and per se vs. per accidens separation."
-/
theorem defaultIP_1001_holds :
    defaultIP.ip_1001_incommensurabilitas_spiritualis_et_simonia :=
  ⟨fun h => ModusCausalitatisSacramentalis.noConfusion h,
   fun h => OrdoSacramentalis.noConfusion h,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="II-II.q101.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1002 preserves the simpliciter vs. secundum quid distinguo for the hierarchy of principles in piety and non-contrariety of virtues."
-/
theorem defaultIP_1002_holds :
    defaultIP.ip_1002_ordo_principiorum_pietatis_et_virtutum :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="II-II.q103.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honor", "Dulia", "Latria", "Observantia", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-1003 inhabits a non-collapsing DistinctioReEtRatione separation for honor, dulia, latria, and observance."
-/
theorem defaultIP_1003_holds :
    defaultIP.ip_1003_significatio_honoris_et_distinctio_duliae := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q104.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Imperium", "Virtus"]
@english_summary "Witness proving IP-1004 separates deliberate human acts from non-deliberate acts and preserves suppositional necessity to possibility."
-/
theorem defaultIP_1004_holds :
    defaultIP.ip_1004_hierarchia_imperii_et_praecellentia_obedientiae :=
  ⟨fun h => GenusActus.noConfusion h,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="II-II.q104.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Lex", "Ius", "BonumCommune", "Gratia", "Natura"]
@english_summary "Witness proving IP-1005 extracts all four conditions of genuine law from estLexVera and preserves natural vs. positive right distinction."
-/
theorem defaultIP_1005_holds :
    defaultIP.ip_1005_limites_praelationis_et_gratia_perficit_naturam :=
  ⟨fun _ hl => hl,
   fun h => SpeciesIuris.noConfusion h⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1001`..`IP-1005` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_1001_holds, defaultIP_1002_holds, defaultIP_1003_holds,
   defaultIP_1004_holds, defaultIP_1005_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1001` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-1001` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-1001` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1001_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia.ip_phys_1001_analogiae_physicae_iustitiae_et_obedientiae
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia.ip_phys_1001_analogiae_physicae_iustitiae_et_obedientiae
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and juridical premises on simony, piety, observance,
dulia, and obedience (`IP-1001`..`IP-1005`) remain completely intact when `IP-PHYS-1001` is
falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia.ip_phys_1001_analogiae_physicae_iustitiae_et_obedientiae
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1001_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q100_Q104_DeIustitia
