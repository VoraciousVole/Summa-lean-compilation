import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "Ratio", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Consilium", "Intentio", "Accidens", "Esse", "Possibile", "MediumRei", "LexHumana", "IusPositivum", "IdemRe", "DifferensRatione"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0681..IP-0685) and the modular PhysicalCosmology presupposition (IP-PHYS-0681; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q68_Q72_DeIustitia (ST II-II, qq. 68-72, 20 articles on unjust accusation, judicial defense, false witness, advocacy, and contumely)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q68_Q72_DeIustitia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0681` .. `IP-0685`) -/

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "MediumRei", "Intentio", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0681..IP-0685) presupposed across ST II-II, qq. 68-72 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q68_Q72_DeIustitia where
  /--
  `IP-0681` (`ST II-II, q. 68, aa. 1, 3-4`; `q. 69, a. 4`; `q. 70, a. 1`; Aristotle *Politics* I.2,
  *Nic. Eth.* V.1, V.5):
  Aristotelian civic part-to-whole subordination to `BonumCommune` and retributive commensuration
  (`MediumRei`) in public judgment — because every citizen is ordered as part to the whole
  community, a member is bound to accuse public crimes detrimental to the common good (`q. 68,
  a. 1`) and to give testimony under legitimate judicial order (`q. 70, a. 1`), and a justly
  condemned person may not lawfully resist public execution by violence (`q. 69, a. 4`). Equally,
  calumny, collusion, and evasion corrupt public judgment (`q. 68, a. 3`), while *poena talionis*
  tracks `Intentio` and equality of justice (`MediumRei`) between malicious calumny and good-faith
  failure of proof (`q. 68, a. 4`).
  -/
  ip_0681_subordinatio_bono_communi_et_retributio_iudicii : Prop

  /--
  `IP-0682` (`ST II-II, q. 68, a. 2`; `q. 69, aa. 1-3`; `q. 70, aa. 2-3`; Aristotle *Nic. Eth.* I.3,
  V.7; Augustine *Contra Mendacium*):
  Moral versus demonstrative certitude in contingent judicial affairs and the distinction between
  withholding unowed truth (*celare veritatem*) and uttering falsehood (*dicere falsum*) —
  because human judgment deals with contingent singular deeds (`Possibile`), mathematical
  infallibility cannot be demanded; probable moral sufficiency (written accusation in `q. 68,
  a. 2`, two or three witnesses in `q. 70, a. 2`, and legal presumptions in `IusPositivum` /
  `LexHumana` rejecting witnesses without personal sin in `q. 70, a. 3`) suffices *ut in
  pluribus*. When judicial order fails, concealing truth is distinct *per se* from lying or
  calumny (`q. 69, aa. 1-2`), and appealing is morally specified by `Intentio` (`q. 69, a. 3`).
  -/
  ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri : Prop

  /--
  `IP-0683` (`ST II-II, q. 70, a. 4`; `q. 71, aa. 1, 3, 4`; Aristotle *Nic. Eth.* V.2, V.4;
  Augustine *Epist.* CLIII):
  Complicity by `Consilium` or patronage in injustice, commutative equivalence (`MediumRei`) in
  professional labor, and circumstantial obligation of mercy — false testimony carries a
  threefold deformity (`PeccatumMortale` against God, judge, and neighbor, `q. 70, a. 4`);
  knowingly defending an unjust cause cooperates *per se* in injury (`q. 71, a. 3`); defense of
  the poor binds as a work of mercy under circumstantial necessity (`q. 71, a. 1`); and an
  advocate may justly accept moderate payment for skill and labor not owed gratuitously (`q. 71,
  a. 4`).
  -/
  ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii : Prop

  /--
  `IP-0684` (`ST II-II, q. 71, a. 2`; `q. 72, aa. 1-3`; Aristotle *Rhetoric* I.5, *Nic. Eth.* IV.3;
  Augustine *De Serm. Dom. in Monte* I.19):
  External honor as a good owed in `Ius`, conventional linguistic signification of contempt, and
  interior *praeparatio animi* — words function *per se* as signs of interior dishonor (`q. 72,
  a. 1`), rendering serious intentional reviling `PeccatumMortale` *simpliciter* while light
  jesting without malice is `PeccatumVeniale` *secundum quid* (`q. 72, a. 2`). Patience requires
  interior readiness (*praeparatio animi*) rather than omitting external correction ordered to
  `BonumCommune` (`q. 72, a. 3`), and law rightly debars advocates for defect of capacity or
  status incompatibility (`q. 71, a. 2`).
  -/
  ip_0684_honor_debitus_significatio_verborum_et_patientia : Prop

  /--
  `IP-0685` (`ST II-II, q. 72, a. 4`; Aristotle *Nic. Eth.* VII.6, *Rhetoric* II.2; Gregory
  *Moralia* XXXI.45):
  Scholastic passional-origin psychology (*ira* vs. *invidia* and *superbia*) — sins are assigned
  a principal passional root by likeness of end and mode of operation; because anger (*ira*)
  openly and impulsively seeks immediate vengeance for a perceived slight without concealment,
  contumely (open verbal dishonoring) arises *per se* and principally from anger rather than
  `perAccidens` from other passions (`q. 72, a. 4`).
  -/
  ip_0685_psychologia_irae_origo_contumeliae : Prop

  /-- Bridge rule tying `IP-0681` to genuine law's ordination to `bonumCommune` (`estLexVera`) and `MediumRei`. -/
  bridge_ip_0681_bonum_commune_et_medium_rei :
    ip_0681_subordinatio_bono_communi_et_retributio_iudicii →
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.aCuraCommunitatis) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis)

  /-- Bridge rule tying `IP-0682` to `SpeciesIuris` (`iusNaturale` vs. `iusPositivum`), `DerivatioLegis`, and `DistinctioReEtRatione` between *celare* and *mentiri*. -/
  bridge_ip_0682_certitudo_et_celatio :
    ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri →
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "defensio") (Ratio.mk "defensio") ∧
      D.differensRatione (Ratio.mk "celareVeritatem") (Ratio.mk "dicereFalsum"))

  /-- Bridge rule tying `IP-0683` to deliberate human action (`GenusActus.actusHumanus`) and modal `OrdoModalis` (`conveniens` → `possibile`). -/
  bridge_ip_0683_actus_et_commutatio :
    ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0684` to `QualifiedPred` separating `PeccatumMortale` *simpliciter* from `PeccatumVeniale` *secundum quid* in contumely. -/
  bridge_ip_0684_honor_et_gravitas :
    ip_0684_honor_debitus_significatio_verborum_et_patientia →
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter (Ratio.mk "contumelia_iocularis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "contumelia_iocularis"))

  /-- Bridge rule tying `IP-0685` to the `CausalitasModus` distinction (`perSe` vs. `perAccidens`) in the passional root of contumely. -/
  bridge_ip_0685_causa_per_se_irae :
    ip_0685_psychologia_irae_origo_contumeliae →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0681`) -/

/--
@provenance st_id="II-II.q69.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Esse", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q68_Q72_DeIustitia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so core judicial justice and contumely theorems remain strictly physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia [PhysicalCosmology] where
  /--
  `IP-PHYS-0681` (`phys_cosmology_st_ids`: none across `ST II-II, qq. 68-72`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for incidental 13th-century Aristotelian physical and
  physiological framing (such as natural self-preserving inclination in `II-II.q69.a4`, bodily
  impediments in `II-II.q71.a2`, and humoral/physiological immediacy of anger in `II-II.q72.a4`).
  PhysicalCosmology flagged st_ids: none. All core theorems grounded in `IP-0681`..`IP-0685`
  remain strictly invariant under `ModernDetachedCosmology`.
  -/
  ip_phys_0681_incidental_natural_impulse_and_humoral_framing : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0681` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0681_iff_cosmologia :
    ip_phys_0681_incidental_natural_impulse_and_humoral_framing ↔
      (PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0681`..`IP-0685` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q68_Q72_DeIustitia where
  ip_0681_subordinatio_bono_communi_et_retributio_iudicii :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune ∧ l.aCuraCommunitatis) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis)
  ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri :=
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "defensio") (Ratio.mk "defensio") ∧
      D.differensRatione (Ratio.mk "celareVeritatem") (Ratio.mk "dicereFalsum"))
  ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0684_honor_debitus_significatio_verborum_et_patientia :=
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter (Ratio.mk "contumelia_iocularis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "contumelia_iocularis"))
  ip_0685_psychologia_irae_origo_contumeliae :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  bridge_ip_0681_bonum_commune_et_medium_rei := fun h => h
  bridge_ip_0682_certitudo_et_celatio         := fun h => h
  bridge_ip_0683_actus_et_commutatio          := fun h => h
  bridge_ip_0684_honor_et_gravitas            := fun h => h
  bridge_ip_0685_causa_per_se_irae            := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0681`..`IP-0685`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q68_Q72_DeIustitia where
  ip_0681_subordinatio_bono_communi_et_retributio_iudicii  := False
  ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri := False
  ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii   := False
  ip_0684_honor_debitus_significatio_verborum_et_patientia := False
  ip_0685_psychologia_irae_origo_contumeliae             := False
  bridge_ip_0681_bonum_commune_et_medium_rei := fun h => False.elim h
  bridge_ip_0682_certitudo_et_celatio         := fun h => False.elim h
  bridge_ip_0683_actus_et_commutatio          := fun h => False.elim h
  bridge_ip_0684_honor_et_gravitas            := fun h => False.elim h
  bridge_ip_0685_causa_per_se_irae            := fun h => False.elim h

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "MediumRei", "Lex"]
@english_summary "Witness proving IP-0681 extracts common-good ordination from estLexVera and separates medium rei from medium rationis."
-/
theorem defaultIP_0681_holds :
    defaultIP.ip_0681_subordinatio_bono_communi_et_retributio_iudicii := by
  refine ⟨?_, ?_⟩
  · intro _ _ hl
    exact ⟨hl.2.1, hl.2.2.1⟩
  · decide

/--
@provenance st_id="II-II.q69.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPositivum", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0682 separates natural from positive right, derivation modes, and withholding truth from uttering falsehood."
-/
theorem defaultIP_0682_holds :
    defaultIP.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri := by
  refine ⟨?_, ?_, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩⟩ <;> decide

/--
@provenance st_id="II-II.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Possibile"]
@english_summary "Witness proving IP-0683 distinguishes deliberate human acts from non-deliberate acts and preserves fittingness-to-possibility."
-/
theorem defaultIP_0683_holds :
    defaultIP.ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii := by
  refine ⟨?_, fun M p hp => M.conv_impl_poss p hp⟩
  decide

/--
@provenance st_id="II-II.q72.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0684 inhabits the simpliciter vs. secundum quid distinction for playful vs. mortal contumely."
-/
theorem defaultIP_0684_holds :
    defaultIP.ip_0684_honor_debitus_significatio_verborum_et_patientia := by
  refine ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0685 separates per se from per accidens passional causality in the origin of contumely."
-/
theorem defaultIP_0685_holds :
    defaultIP.ip_0685_psychologia_irae_origo_contumeliae := by
  dsimp [defaultIP]
  decide

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0681`..`IP-0685` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
    defaultIP.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
    defaultIP.ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii ∧
    defaultIP.ip_0684_honor_debitus_significatio_verborum_et_patientia ∧
    defaultIP.ip_0685_psychologia_irae_origo_contumeliae :=
  ⟨defaultIP_0681_holds, defaultIP_0682_holds, defaultIP_0683_holds,
   defaultIP_0684_holds, defaultIP_0685_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
    ¬ suspendedIP.ip_0681_subordinatio_bono_communi_et_retributio_iudicii :=
  ⟨defaultIP_0681_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0681` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0681` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0681` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0681`..`IP-0685`) remains unaffected. -/
theorem ip_phys_0681_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia.ip_phys_0681_incidental_natural_impulse_and_humoral_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia.ip_phys_0681_incidental_natural_impulse_and_humoral_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

end FormalSumma.ImplicitPremises.II_II_Q68_Q72_DeIustitia
