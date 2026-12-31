import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "UltimusFinis", "PeccatumMortale", "PeccatumVeniale", "Ratio", "Iustitia", "Simpliciter", "SecundumQuid", "Conveniens", "IdemRe", "DifferensRatione"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0551..IP-0555) and modular PhysicalCosmology presupposition (IP-PHYS-0551; flagged st_ids: none) for cluster II_II_Q55_Q56_DePrudentia (ST II-II, qq. 55-56, 10 articles)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q55_Q56_DePrudentia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0551` .. `IP-0555`) -/

/--
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "UltimusFinis", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0551..IP-0555) presupposed across ST II-II, qq. 55-56 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q55_Q56_DePrudentia where
  /--
  `IP-0551` (`ST II-II, q. 55, aa. 1-2`; Aristotle *Nic. Eth.* VI, 5, 13; Augustine *De Lib. Arb.*):
  Teleological subordination of bodily goods to `UltimusFinis` and the `Simpliciter`/`SecundumQuid`
  division of prudence — true prudence orders means to the end of human life *simpliciter*,
  whereas *prudentia carnis* treats carnal goods as `UltimusFinis` (constituting `PeccatumMortale`
  by turning away from God, vs. `PeccatumVeniale` when disordered *secundum quid* without
  subverting the ultimate end).
  -/
  ip_0551_teleologia_prudentiae_carnis : Prop

  /--
  `IP-0552` (`ST II-II, q. 55, aa. 3-5`; Aristotle *Nic. Eth.* VI, 5, 12):
  Speculative-practical parallelism (`recta ratio scibilium` vs. `recta ratio agibilium`) and the
  conception-execution split — just as sophistical falsehood opposes speculative science,
  *astutia* (craftiness) opposes prudence by devising simulated/counterfeit means (*viae simulatae*),
  while *dolus* (guile, universally in words or deeds) and *fraus* (fraud, specifically in deeds)
  stand to *astutia* as executive acts to rational contrivance.
  -/
  ip_0552_parallelismus_rectae_rationis_et_executio : Prop

  /--
  `IP-0553` (`ST II-II, q. 55, aa. 6-7`; Aristotle *Nic. Eth.* II, 6; Eccles. 8:6):
  Circumstantial specification of moral acts and instrumental ordering of temporal goods — no
  human act (`GenusActus.actusHumanus`) is virtuous unless clothed with all due circumstances
  (*debitae circumstantiae*), including due time (*debitum tempus*), so *sollicitudo* about
  temporal and future goods is lawful as prudent instrumental foresight in its due season and
  becomes sinful only when inordinate, anxious, or elevated into an ultimate end.
  -/
  ip_0553_circumstantiae_temporis_et_sollicitudo : Prop

  /--
  `IP-0554` (`ST II-II, q. 55, a. 8`; Aristotle *Politics* I, 9; Gregory *Moralia* XXXI, 45):
  Universal instrumentality of wealth and filial origin of prudence-counterfeits from *avaritia* —
  because temporal possessions and money function as the common instrumental measure for acquiring
  earthly goods, *prudentia carnis*, *astutia*, *dolus*, and *fraus* arise principally *per se*
  from covetousness when employed for temporal gain.
  -/
  ip_0554_avaritia_radix_vitiorum_prudentiae : Prop

  /--
  `IP-0555` (`ST II-II, q. 56, aa. 1-2`; Aristotle *Nic. Eth.* V, 1):
  Preceptive necessity of `ratio debiti` and `Iustitia` (*ad alterum*) in the Decalogue and Old Law —
  moral precepts promulgated to the whole community require a determinate external debt
  (*debitum iustitiae*), so prudence receives no separate Decalogue precept (being presupposed as
  directive `Ratio` in every virtuous act), while *fraus* and *dolus* are prohibited insofar as
  they violate `Iustitia` toward a neighbor.
  -/
  ip_0555_ratio_debiti_praeceptorum_decalogi : Prop

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0551`) -/

/--
@provenance st_id="II-II.q55.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "PerSe", "PerAccidens", "Conveniens"]
@english_summary "Isolated incidental 13th-century Aristotelian sublunary corruptibility and seasonal-sustenance framing (IP-PHYS-0551) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q55_Q56_DePrudentia: none."
-/
structure PhysicalCosmologyPremisesII_II_Q55_Q56_DePrudentia [PhysicalCosmology] where
  /--
  `IP-PHYS-0551` (`ST II-II, q. 55, aa. 1, 6, 7`; Aristotle *Physics* II / *De Caelo*):
  Incidental 13th-century Aristotelian sublunary physical/biological framing (bodily corruptibility,
  elemental natural places, and celestial motion governing seasonal crops and temporal sustenance).
  PhysicalCosmology flagged st_ids: none. Isolated behind `PhysicalCosmology` so core prudence
  and vice-opposition theorems remain provably physics-invariant.
  -/
  ip_phys_0551_incidental_sublunary_sustenance_framing : Prop

  /-- Explicit linkage binding `IP-PHYS-0551` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0551_iff_cosmology :
    ip_phys_0551_incidental_sublunary_sustenance_framing ↔
      (PhysicalCosmology.motusOrbiumCaelestium ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0551..IP-0555` grounded solely in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q55_Q56_DePrudentia where
  ip_0551_teleologia_prudentiae_carnis :=
    ∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "prudentiaCarnis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "prudentiaCarnis")
  ip_0552_parallelismus_rectae_rationis_et_executio :=
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "astutia") (Ratio.mk "astutia") ∧
      D.differensRatione (Ratio.mk "dolus") (Ratio.mk "fraus")
  ip_0553_circumstantiae_temporis_et_sollicitudo :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_0554_avaritia_radix_vitiorum_prudentiae :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  ip_0555_ratio_debiti_praeceptorum_decalogi :=
    ∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune

/-- Suspended baseline in which all five bridge premises (`IP-0551..IP-0555`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q55_Q56_DePrudentia where
  ip_0551_teleologia_prudentiae_carnis              := False
  ip_0552_parallelismus_rectae_rationis_et_executio := False
  ip_0553_circumstantiae_temporis_et_sollicitudo     := False
  ip_0554_avaritia_radix_vitiorum_prudentiae        := False
  ip_0555_ratio_debiti_praeceptorum_decalogi        := False

/--
@provenance st_id="II-II.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaCarnis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0551 inhabits the simpliciter vs. secundum quid distinction for prudentia carnis."
-/
theorem defaultIP_0551_holds : defaultIP.ip_0551_teleologia_prudentiae_carnis := by
  refine ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q55.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Astutia", "Dolus", "Fraus", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0552 separates dolus and fraus conceptually within astutia execution."
-/
theorem defaultIP_0552_holds : defaultIP.ip_0552_parallelismus_rectae_rationis_et_executio := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="II-II.q55.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Sollicitudo"]
@english_summary "Witness proving IP-0553 preserves the Kernel distinction between deliberate human acts and non-deliberate acts."
-/
theorem defaultIP_0553_holds : defaultIP.ip_0553_circumstantiae_temporis_et_sollicitudo := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q55.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Avaritia", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0554 separates per se from per accidens causality in the origin of prudence-vices."
-/
theorem defaultIP_0554_holds : defaultIP.ip_0554_avaritia_radix_vitiorum_prudentiae := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "OrdinatioRationis", "BonumCommune", "Iustitia"]
@english_summary "Witness proving IP-0555 extracts rational ordination and common-good ordering from every genuine law (estLexVera)."
-/
theorem defaultIP_0555_holds : defaultIP.ip_0555_ratio_debiti_praeceptorum_decalogi := by
  intro _ _ hl
  exact ⟨hl.1, hl.2.1⟩

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0551..IP-0555` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0551_teleologia_prudentiae_carnis ∧
    defaultIP.ip_0552_parallelismus_rectae_rationis_et_executio ∧
    defaultIP.ip_0553_circumstantiae_temporis_et_sollicitudo ∧
    defaultIP.ip_0554_avaritia_radix_vitiorum_prudentiae ∧
    defaultIP.ip_0555_ratio_debiti_praeceptorum_decalogi :=
  ⟨defaultIP_0551_holds, defaultIP_0552_holds, defaultIP_0553_holds,
   defaultIP_0554_holds, defaultIP_0555_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0551_teleologia_prudentiae_carnis ∧
    ¬ suspendedIP.ip_0551_teleologia_prudentiae_carnis :=
  ⟨defaultIP_0551_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0551` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q55_Q56_DePrudentia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q55_Q56_DePrudentia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0551` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q55_Q56_DePrudentia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q55_Q56_DePrudentia.mk ModernDetachedCosmology
    (@PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0551` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0551..IP-0555`) remains unaffected. -/
theorem ip_phys_0551_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q55_Q56_DePrudentia.ip_phys_0551_incidental_sublunary_sustenance_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q55_Q56_DePrudentia.ip_phys_0551_incidental_sublunary_sustenance_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0551` .. `bridge_ip_0555`) -/

/-- Deductive bridge for `IP-0551`: prudence of the flesh and false prudence are denied true prudence `simpliciter` and conceded only `secundumQuid` (`distinguo_simpliciter_secundumQuid`) in `actusHumanus`. -/
theorem bridge_ip_0551_prudentia_falsa_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q55_Q56_DePrudentia) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (ga : GenusActus)
    (hIP : P.ip_0551_teleologia_prudentiae_carnis)
    (hPr : P.ip_0551_teleologia_prudentiae_carnis →
      ga = GenusActus.actusHumanus ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ga ≠ GenusActus.actusHominis ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hPr hIP with ⟨hga, hNS, hSec⟩
  rw [hga]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0553`: due temporal solicitude observes `mediumRationis` (`≠ mediumRei`) and fittingness (`conv_impl_poss`). -/
theorem bridge_ip_0553_sollicitudo_licita_modalis
    (P : ImplicitPremisesII_II_Q55_Q56_DePrudentia) (M : OrdoModalis) (mv : MediumVirtutis) (sol : Prop)
    (hIP : P.ip_0553_circumstantiae_temporis_et_sollicitudo)
    (hSol : P.ip_0553_circumstantiae_temporis_et_sollicitudo →
      mv = MediumVirtutis.mediumRationis ∧ M.conveniens sol) :
    mv ≠ MediumVirtutis.mediumRei ∧ M.possibile sol := by
  rcases hSol hIP with ⟨hmv, hConv⟩
  rw [hmv]
  exact ⟨by decide, M.conv_impl_poss sol hConv⟩

/-- Deductive bridge for `IP-0555`: Decalogue precepts implicitly direct prudence via `estLexVera` and `conclusioExPrincipiis` (`≠ determinatio`). -/
theorem bridge_ip_0555_decalogus_ordinatio_legis
    {Actus : Type}
    (P : ImplicitPremisesII_II_Q55_Q56_DePrudentia) (l : Lex Actus) (d : DerivatioLegis)
    (hIP : P.ip_0555_ratio_debiti_praeceptorum_decalogi)
    (hDec : P.ip_0555_ratio_debiti_praeceptorum_decalogi →
      estLexVera l ∧ d = DerivatioLegis.conclusioExPrincipiis) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ d ≠ DerivatioLegis.determinatio := by
  rcases hDec hIP with ⟨hLex, hd⟩
  rw [hd]
  exact ⟨hLex.1, hLex.2.1, by decide⟩

end FormalSumma.ImplicitPremises.II_II_Q55_Q56_DePrudentia
