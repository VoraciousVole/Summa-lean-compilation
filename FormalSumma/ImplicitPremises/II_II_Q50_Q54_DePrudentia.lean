import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "Persona", "Esse", "Natura", "BonumCommune", "ActusHominis", "ActusHumanus", "Consilium", "Virtus", "Habitus", "Essentia", "Motus", "Beatitudo", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Vitium", "Electio", "Circumstantia", "Lex", "StatusViae", "Conveniens", "PerSe", "PerAccidens"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0501..IP-0505) and the modular PhysicalCosmology presupposition (IP-PHYS-0501; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q50_Q54_DePrudentia (ST II-II, qq. 50-54, 21 articles on the subjective and potential parts of prudence, the gift of counsel, imprudence, and negligence)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q50_Q54_DePrudentia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0501` .. `IP-0505`) -/

/--
@provenance st_id="II-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "BonumCommune", "Consilium", "Virtus", "Habitus", "Beatitudo", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Vitium", "Electio", "Circumstantia"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0501..IP-0505) presupposed across ST II-II, qq. 50-54 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q50_Q54_DePrudentia where
  /--
  `IP-0501` (`ST II-II, q. 50, aa. 1-4`; Aristotle *Nic. Eth.* VI.8, *Politics* I.2, I.5, III.4):
  Architectonic differentiation of practical rule (*regimen*) by diversity of end and
  subordination of *ars* to prudence — because prudence governs human acts through `Imperium`
  (`q. 50, a. 1`), distinct formal ends (the `BonumCommune` of a polity vs. household domestic
  good vs. individual good) specify distinct subjective parts of prudence (regnative, political,
  domestic). Subjects retain rational self-movement rather than acting as purely passive
  instruments, grounding political prudence in the ruled (`q. 50, a. 2`), and military strategy
  participates in prudence insofar as it orders executive arts to the preservation of the
  commonwealth (`q. 50, a. 4`).
  -/
  ip_0501_architectonica_regiminis_et_finis_communis : Prop

  /--
  `IP-0502` (`ST II-II, q. 51, aa. 1-4`; Aristotle *Nic. Eth.* VI.9-11, *Posterior Analytics* I):
  Tripartite cognitive differentiation of practical reason's acts (`Consilium`, *iudicium*,
  `Imperium`) and higher-vs.-lower rule specification — because every human `Virtus` is
  ordered to a good act, distinct preparatory acts directed to immediate practical principles
  (deliberating well via *euboulia*, judging according to common `Lex` via *synesis*, and
  judging according to higher natural equity above positive law via *gnome*) constitute distinct
  potential parts annexed to prudence (`q. 51, aa. 1-4`), parallel to the specification of
  cognitive `Habitus` by higher and lower principles.
  -/
  ip_0502_triplex_actus_rationis_practicae_et_principia : Prop

  /--
  `IP-0503` (`ST II-II, q. 52, aa. 1-4`; Aristotle *Eudemian Ethics* VII.14; Augustine *De Serm.
  Dom. in Monte* I.4; `ST I-II, q. 68, a. 1`):
  Divine motion perfecting finite practical reason (*donum consilii*), eschatological
  permanence, and fittingness (*convenientia*) to mercy — a lower mover (`Ratio` in human
  prudence) cannot comprehend all singular contingencies and must be moved by a higher divine
  principle, the Gift of Counsel (`q. 52, aa. 1-2`). In `StatusViae.comprehensorBeatus`
  discursive uncertainty ceases *secundum quid* while docile receptivity to God endures
  *secundum essentiam* (`q. 52, a. 3`), and because counsel concerns means ordered to an end
  (`Beatitudo`), works of mercy correspond fittingly (`conveniens`) to the Gift of Counsel
  (`q. 52, a. 4`).
  -/
  ip_0503_motio_divina_consilii_et_convenientia_misericordiae : Prop

  /--
  `IP-0504` (`ST II-II, q. 53, aa. 1-6`; Aristotle *Nic. Eth.* VI.5, VII.7; Gregory *Moralia*
  XXXI.45):
  Culpable privation vs. mere negation in `ActusHumanus`, descending defect across the triad of
  prudence, and sensual corruption of practical estimation — imprudence is a sin not as pure
  negation but as culpable privation of due practical rectitude (`q. 53, aa. 1-2`). Failure at
  each step of practical reason yields distinct `Vitium` species: *praecipitatio* (skipping
  `Consilium`, `a. 3`), *inconsideratio* (neglecting due judgment and `Circumstantia`, `a. 4`),
  and *inconstantia* (abandoning a right `Imperium` before `Electio`/execution, `a. 5`),
  chiefly arising from carnal lust because vehement tactile pleasure absorbs attention and
  corrupts practical judgment (`q. 53, a. 6`).
  -/
  ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione : Prop

  /--
  `IP-0505` (`ST II-II, q. 54, aa. 1-3`; Aristotle *Nic. Eth.* II.6; Augustine *De Natura et
  Gratia*):
  Interior defect of due solicitude and moral-gravity differentiation (`PeccatumMortale` vs.
  `PeccatumVeniale`) — negligence consists formally in a voluntary lack of due interior
  solicitude (*sollicitudo*) failing to move reason to prompt `Imperium` (`q. 54, aa. 1-2`),
  making it a special sin directly opposed to prudence rather than merely external omission.
  It constitutes `PeccatumMortale` when touching precepts necessary for salvation or involving
  contempt, and `PeccatumVeniale` when concerning non-obligatory or remiss omissions (`q. 54,
  a. 3`).
  -/
  ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae : Prop

  /-- Bridge rule tying `IP-0501` to genuine law's ordination to `bonumCommune` (`estLexVera`) and `DistinctioReEtRatione` between ruler and subject prudence. -/
  bridge_ip_0501_regimen_et_bonum_commune :
    ip_0501_architectonica_regiminis_et_finis_communis →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.aCuraCommunitatis) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "prudentia") (Ratio.mk "prudentia") ∧
      D.differensRatione (Ratio.mk "regnativa") (Ratio.mk "politica"))

  /-- Bridge rule tying `IP-0502` to the `DerivatioLegis` distinction (`conclusioExPrincipiis` vs. `determinatio` / higher equity in *gnome* vs. *synesis*). -/
  bridge_ip_0502_iudicium_et_derivatio_legis :
    ip_0502_triplex_actus_rationis_practicae_et_principia →
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-0503` to `StatusViae` (`inVia` vs. `comprehensorBeatus`) and `OrdoModalis` (`conveniens` → `possibile`). -/
  bridge_ip_0503_consilium_status_et_modalitas :
    ip_0503_motio_divina_consilii_et_convenientia_misericordiae →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0504` to `GenusActus` (`actusHumanus` vs. `actusHominis` for culpable imprudence) and `QualifiedPred` (`simpliciter` vs. `secundumQuid`). -/
  bridge_ip_0504_actus_et_privatio :
    ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0505` to `QualifiedPred` separating `PeccatumMortale` *simpliciter* from `PeccatumVeniale` *secundum quid*. -/
  bridge_ip_0505_negligentia_et_gravitas :
    ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae →
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "negligentia_levis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "negligentia_levis"))

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0501`) -/

/--
@provenance st_id="II-II.q53.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Motus", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q50_Q54_DePrudentia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century natural-motion and Aristotelian household/physiological analogies behind FormalSumma.Kernel.PhysicalCosmology so core prudence and imprudence theorems remain strictly physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q50_Q54_DePrudentia [PhysicalCosmology] where
  /--
  `IP-PHYS-0501` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 50-54`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for incidental 13th-century Aristotelian physical
  analogies and household framing (such as downward heavy-body local motion illustrating
  *praecipitatio* in `II-II.q53.a3`, sublunary bodily pleasure absorption in `II-II.q53.a6`,
  and classical *oikos* substrate in `II-II.q50.a3`). PhysicalCosmology flagged `st_id`s:
  none. All core theorems grounded in `IP-0501`..`IP-0505` remain strictly invariant under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0501_analogiae_motus_et_oikos : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0501` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0501_iff_cosmologia :
    ip_phys_0501_analogiae_motus_et_oikos ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0501`..`IP-0505` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q50_Q54_DePrudentia where
  ip_0501_architectonica_regiminis_et_finis_communis :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.aCuraCommunitatis) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "prudentia") (Ratio.mk "prudentia") ∧
      D.differensRatione (Ratio.mk "regnativa") (Ratio.mk "politica"))
  ip_0502_triplex_actus_rationis_practicae_et_principia :=
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0503_motio_divina_consilii_et_convenientia_misericordiae :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae :=
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "negligentia_levis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "negligentia_levis"))
  bridge_ip_0501_regimen_et_bonum_commune     := fun h => h
  bridge_ip_0502_iudicium_et_derivatio_legis  := fun h => h
  bridge_ip_0503_consilium_status_et_modalitas := fun h => h
  bridge_ip_0504_actus_et_privatio            := fun h => h
  bridge_ip_0505_negligentia_et_gravitas      := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0501`..`IP-0505`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q50_Q54_DePrudentia where
  ip_0501_architectonica_regiminis_et_finis_communis                  := False
  ip_0502_triplex_actus_rationis_practicae_et_principia               := False
  ip_0503_motio_divina_consilii_et_convenientia_misericordiae         := False
  ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione  := False
  ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae            := False
  bridge_ip_0501_regimen_et_bonum_commune     := fun h => False.elim h
  bridge_ip_0502_iudicium_et_derivatio_legis  := fun h => False.elim h
  bridge_ip_0503_consilium_status_et_modalitas := fun h => False.elim h
  bridge_ip_0504_actus_et_privatio            := fun h => False.elim h
  bridge_ip_0505_negligentia_et_gravitas      := fun h => False.elim h

/-- Witness proving `IP-0501` extracts `bonumCommune` and separates regnative from political prudence. -/
theorem defaultIP_0501_holds :
    defaultIP.ip_0501_architectonica_regiminis_et_finis_communis := by
  refine ⟨?_, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩⟩
  · intro _ _ hl
    exact ⟨hl.2.1, hl.2.2.1⟩
  · decide

/-- Witness proving `IP-0502` separates `conclusioExPrincipiis` from `determinatio` and `perSe` from `perAccidens`. -/
theorem defaultIP_0502_holds :
    defaultIP.ip_0502_triplex_actus_rationis_practicae_et_principia := by
  refine ⟨?_, ?_⟩ <;> decide

/-- Witness proving `IP-0503` separates `inVia` from `comprehensorBeatus` and preserves `conveniens` → `possibile`. -/
theorem defaultIP_0503_holds :
    defaultIP.ip_0503_motio_divina_consilii_et_convenientia_misericordiae := by
  refine ⟨?_, fun M p hp => M.conv_impl_poss p hp⟩
  decide

/-- Witness proving `IP-0504` separates `actusHumanus` from `actusHominis` and preserves `distinguo`. -/
theorem defaultIP_0504_holds :
    defaultIP.ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione := by
  refine ⟨?_, fun P x r hns hs => distinguo_simpliciter_secundumQuid P x r hns hs⟩
  decide

/-- Witness proving `IP-0505` separates venial negligence *secundum quid* from mortal sin *simpliciter*. -/
theorem defaultIP_0505_holds :
    defaultIP.ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae := by
  refine ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0501`..`IP-0505` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0501_architectonica_regiminis_et_finis_communis ∧
    defaultIP.ip_0502_triplex_actus_rationis_practicae_et_principia ∧
    defaultIP.ip_0503_motio_divina_consilii_et_convenientia_misericordiae ∧
    defaultIP.ip_0504_privatio_culpabilis_imprudentiae_et_corruptio_delectatione ∧
    defaultIP.ip_0505_defectus_sollicitudinis_et_gravitas_negligentiae :=
  ⟨defaultIP_0501_holds, defaultIP_0502_holds, defaultIP_0503_holds,
   defaultIP_0504_holds, defaultIP_0505_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0501_architectonica_regiminis_et_finis_communis ∧
    ¬ suspendedIP.ip_0501_architectonica_regiminis_et_finis_communis :=
  ⟨defaultIP_0501_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0501` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q50_Q54_DePrudentia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q50_Q54_DePrudentia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0501` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q50_Q54_DePrudentia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q50_Q54_DePrudentia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0501` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0501`..`IP-0505`) remains unaffected. -/
theorem ip_phys_0501_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q50_Q54_DePrudentia.ip_phys_0501_analogiae_motus_et_oikos
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q50_Q54_DePrudentia.ip_phys_0501_analogiae_motus_et_oikos
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

end FormalSumma.ImplicitPremises.II_II_Q50_Q54_DePrudentia
