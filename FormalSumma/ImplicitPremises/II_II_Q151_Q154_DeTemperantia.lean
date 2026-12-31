import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ratio", "Virtus", "Vitium", "Natura", "Motus", "Persona", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "Conveniens", "BonumCommune", "Consilium", "Circumstantia", "PeccatumMortale", "Determinatio", "SecundumSe", "Consensus", "Castitas", "Pudicitia", "Virginitas", "Luxuria"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-1511..IP-1515) and modular 13th-century physiological substrate presuppositions (IP-PHYS-1511; flagged st_ids: none) for ST II-II qq. 151-154 (De Temperantia: chastity, virginity, lust, and its species)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q151_Q154_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Unstated Bridge Premises (`IP-1511` .. `IP-1515`) -/

/--
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Natura", "Circumstantia", "Castitas", "Pudicitia", "Virginitas", "Luxuria", "PeccatumMortale", "BonumCommune", "Consensus"]
@english_summary "Container isolating the five unstated Scholastic/Aristotelian/Patristic bridge assumptions (IP-1511..IP-1515) presupposed across ST II-II qq. 151-154 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesII_II_Q151_Q154_DeTemperantia where
  /-- `IP-1511` (`ST II-II, q. 151, aa. 1-4`; Aristotle *Nic. Eth.* II, 6; III, 10-12; *De Anima* III, 9):
  Scholastic faculty psychology and touch-matter individuation of temperance: moral virtues
  rectify sensitive appetites insofar as they participate in `Ratio`; pleasures of touch
  specifically divide by biological finality into individual preservation (*abstinentia*) and
  species preservation (`castitas`), with `pudicitia` governing external circumstances and signs. -/
  ip_1511_faculty_psychology_touch_species_preservation : Prop

  /-- `IP-1512` (`ST II-II, q. 152, aa. 1-5`; Jerome *Contra Jovin.* I; Augustine *De Sancta Virginitate*; 1 Cor 7):
  Axiological primacy of spiritual and contemplative goods over bodily goods `simpliciter`,
  paired with the collective-vs.-distributive distinction for natural precepts: the precept of
  bodily multiplication binds the human multitude collectively (`bonum commune` of the species)
  rather than every individual `Persona`, rendering dedicated virginity lawful and more
  excellent than marriage in its genus. -/
  ip_1512_spiritual_contemplative_primacy_collective_precept : Prop

  /-- `IP-1513` (`ST II-II, q. 153, aa. 2-3`; `q. 154, a. 2`; Aristotle *Nic. Eth.* VIII, 12; *Politics* II):
  Aristotelian-Thomistic developmental teleology of human generation: human procreation is
  ordered not merely to biological conception but to prolonged rational and moral upbringing
  (*educatio et instructio prolis*) requiring a stable, determinate union of parents in marriage,
  grounding why disordered venereal acts are `perSe` `peccatum mortale`. -/
  ip_1513_generative_teleology_and_educatio_prolis : Prop

  /-- `IP-1514` (`ST II-II, q. 153, a. 5`; `q. 154, aa. 4-5`; Gregory *Moral.* XXXI, 45; Aristotle *Nic. Eth.* VII, 3):
  Voluntary-deliberate imputation (`actusHumanus` vs. `actusHominis`) and passion-reason
  interference: moral guilt requires rational `consensus`, exonerating involuntary sleep
  phenomena (*nocturna pollutio*) `secundumSe` while explaining how vehement concupiscence
  clouds intellect and will (*filiae luxuriae*). -/
  ip_1514_voluntary_consensus_and_appetite_interference : Prop

  /-- `IP-1515` (`ST II-II, q. 154, aa. 6-12`; Aristotle *Metaphysics* V, 4; Augustine *Confess.* III, 8):
  Principle-corruption gravity axiom and normative priority of `ordo naturae` over derived
  reason: in every genus, corruption of the first principle is worst; hence disorders
  violating the natural generative mode (*vitium contra naturam*) exceed in formal gravity
  within the genus of lust those violations of right reason that preserve the natural mode. -/
  ip_1515_ordo_naturae_and_principle_corruption_gravity : Prop

/-! ### Modular 13th-Century Cosmological Substrate (`IP-PHYS-1511`) -/

/--
@provenance st_id="II-II.q151.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Motus", "Accidens", "SecundumSe", "PerAccidens"]
@english_summary "Isolated medieval generative-physiology substrate presupposition (IP-PHYS-1511) tied to the swappable PhysicalCosmology typeclass. PhysicalCosmology flagged st_ids in II-II.q151-q154: none."
-/
structure PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia [PhysicalCosmology] where
  /-- `IP-PHYS-1511` (`ST II-II, q. 151, a. 3`; `q. 153, a. 3`; `q. 154, a. 5`; PhysicalCosmology flagged `st_id`s: none):
  Although zero articles in `II-II.q151-q154` depend on 13th-century celestial or elemental
  cosmology, any ancillary medieval physiological presuppositions concerning humoral surplus
  in seminal formation or successive embryonic animation (`animatioSuccessivaEmbryonis`) are
  isolated behind `PhysicalCosmology` so core moral theorems remain cosmology-invariant. -/
  ip_phys_1511_medieval_generative_physiology_substrate : Prop

  /-- Coupling invariant tying `IP-PHYS-1511` to `PhysicalCosmology` natural-philosophy hypotheses. -/
  ip_phys_1511_coupled_to_cosmology :
    ip_phys_1511_medieval_generative_physiology_substrate →
      (PhysicalCosmology.animatioSuccessivaEmbryonis ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Concrete Default Witness & Separation Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-1511..IP-1515` grounded solely in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q151_Q154_DeTemperantia where
  ip_1511_faculty_psychology_touch_species_preservation :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  ip_1512_spiritual_contemplative_primacy_collective_precept :=
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p
  ip_1513_generative_teleology_and_educatio_prolis :=
    ∀ (l : Lex SpeciesIuris), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune
  ip_1514_voluntary_consensus_and_appetite_interference :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_1515_ordo_naturae_and_principle_corruption_gravity :=
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum

/--
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Castitas"]
@english_summary "Witness proving IP-1511 separates rational-mean temperance virtues (mediumRationis) from real-mean justice (mediumRei) in the Kernel taxonomy."
-/
theorem defaultIP_1511_holds :
    defaultIP.ip_1511_faculty_psychology_touch_species_preservation := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q152.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Virginitas", "Persona"]
@english_summary "Witness proving IP-1512 inhabits the Kernel modal distinction between fitting excellence (conveniens) and absolute necessity."
-/
theorem defaultIP_1512_holds :
    defaultIP.ip_1512_spiritual_contemplative_primacy_collective_precept :=
  conveniens_non_est_necessariumAbsolute

/--
@provenance st_id="II-II.q154.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "BonumCommune", "PeccatumMortale"]
@english_summary "Witness proving IP-1513 extracts rational ordination and common-good finality from every genuine law (estLexVera)."
-/
theorem defaultIP_1513_holds :
    defaultIP.ip_1513_generative_teleology_and_educatio_prolis := by
  intro _ hl
  exact ⟨hl.1, hl.2.1⟩

/--
@provenance st_id="II-II.q154.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "SecundumSe", "PerAccidens"]
@english_summary "Witness proving IP-1514 preserves the Kernel distinction between deliberate human acts (actusHumanus) and non-deliberate physiological acts (actusHominis)."
-/
theorem defaultIP_1514_holds :
    defaultIP.ip_1514_voluntary_consensus_and_appetite_interference := by
  dsimp [defaultIP]
  decide

/--
@provenance st_id="II-II.q154.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Vitium"]
@english_summary "Witness proving IP-1515 distinguishes natural order (iusNaturale) from positive determination (iusPositivum) in the Kernel taxonomy."
-/
theorem defaultIP_1515_holds :
    defaultIP.ip_1515_ordo_naturae_and_principle_corruption_gravity := by
  dsimp [defaultIP]
  decide

/-- Complete bundle proof showing `defaultIP` is jointly inhabited without invoking `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1511_faculty_psychology_touch_species_preservation ∧
    defaultIP.ip_1512_spiritual_contemplative_primacy_collective_precept ∧
    defaultIP.ip_1513_generative_teleology_and_educatio_prolis ∧
    defaultIP.ip_1514_voluntary_consensus_and_appetite_interference ∧
    defaultIP.ip_1515_ordo_naturae_and_principle_corruption_gravity :=
  ⟨defaultIP_1511_holds, defaultIP_1512_holds, defaultIP_1513_holds,
   defaultIP_1514_holds, defaultIP_1515_holds⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1511` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    id

/-- Detached modern instantiation of `IP-PHYS-1511` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia.mk ModernDetachedCosmology
    (@PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    id

/-- Physics-invariance witness: `IP-PHYS-1511` is falsified under `ModernDetachedCosmology`,
while `defaultIP` (`IP-1511..IP-1515`) remains untouched. -/
theorem ip_phys_1511_refuted_under_modern_cosmology
    (P : @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia ModernDetachedCosmology) :
    ¬ @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia.ip_phys_1511_medieval_generative_physiology_substrate
        ModernDetachedCosmology P := by
  intro h
  exact (@PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia.ip_phys_1511_coupled_to_cosmology
    ModernDetachedCosmology P h).1

/-- Clean separation witness: `historicalPhysIP` is satisfiable while `detachedPhysIP` is not,
confirming `IP-PHYS-1511` stays strictly isolated behind `PhysicalCosmology`. -/
theorem ip_phys_1511_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia.ip_phys_1511_medieval_generative_physiology_substrate
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q151_Q154_DeTemperantia.ip_phys_1511_medieval_generative_physiology_substrate
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, ip_phys_1511_refuted_under_modern_cosmology detachedPhysIP⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_1511` .. `bridge_ip_1514`) -/

/-- Deductive bridge for `IP-1511`: chastity moderates venereal pleasures according to `mediumRationis` (`≠ mediumRei`) in `substantiaCompositaRationalis` (`≠ substantiaCorporeaBruta`). -/
theorem bridge_ip_1511_castitas_medium_rationis
    (P : ImplicitPremisesII_II_Q151_Q154_DeTemperantia) (mv : MediumVirtutis) (ge : GradusEntis)
    (hIP : P.ip_1511_faculty_psychology_touch_species_preservation)
    (hCas : P.ip_1511_faculty_psychology_touch_species_preservation →
      mv = MediumVirtutis.mediumRationis ∧ ge = GradusEntis.substantiaCompositaRationalis) :
    mv ≠ MediumVirtutis.mediumRei ∧ ge ≠ GradusEntis.substantiaCorporeaBruta := by
  rcases hCas hIP with ⟨hmv, hge⟩
  rw [hmv, hge]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-1512`: primacy of consecrated virginity over marriage obeys `distinguo_simpliciter_secundumQuid` and evangelical counsel fittingness (`conv_impl_poss`). -/
theorem bridge_ip_1512_virginitas_conveniens_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q151_Q154_DeTemperantia) (M : OrdoModalis)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus) (virg : Prop)
    (hIP : P.ip_1512_spiritual_contemplative_primacy_collective_precept)
    (hVirg : P.ip_1512_spiritual_contemplative_primacy_collective_precept →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x ∧ M.conveniens virg) :
    (¬ Q.simpliciter x ∧ Q.secundumQuid r x) ∧ M.possibile virg := by
  rcases hVirg hIP with ⟨hNS, hSec, hConv⟩
  exact ⟨distinguo_simpliciter_secundumQuid Q x r hNS hSec, M.conv_impl_poss virg hConv⟩

/-- Deductive bridge for `IP-1514`: nocturnal or involuntary bodily commotion (`actusHominis`) is separated from deliberate mortal consent (`actusHumanus`) and `perSe` (`≠ perAccidens`) imputation. -/
theorem bridge_ip_1514_consensus_actus_humanus
    (P : ImplicitPremisesII_II_Q151_Q154_DeTemperantia) (ga : GenusActus) (m : CausalitasModus)
    (hIP : P.ip_1514_voluntary_consensus_and_appetite_interference)
    (hCon : P.ip_1514_voluntary_consensus_and_appetite_interference →
      ga = GenusActus.actusHumanus ∧ m = CausalitasModus.perSe) :
    ga ≠ GenusActus.actusHominis ∧ m ≠ CausalitasModus.perAccidens := by
  rcases hCon hIP with ⟨hga, hm⟩
  rw [hga, hm]
  exact ⟨by decide, by decide⟩

end FormalSumma.ImplicitPremises.II_II_Q151_Q154_DeTemperantia
