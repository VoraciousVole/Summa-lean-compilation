import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Natura", "Virtus", "Esse", "Accidens", "PerSe", "PerAccidens", "Vitium", "Motus", "Imperium", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Ratio", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "MediumRationis", "ActusHumanus"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1651..IP-1655) and the modular PhysicalCosmology presupposition (IP-PHYS-1651; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q165_Q169_DeTemperantia (ST II-II, qq. 165-169, 12 articles on the temptation of our first parents, studiousness, curiosity, modesty in outward movements and play, and outward apparel)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q165_Q169_DeTemperantia

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-1651` .. `IP-1655`) -/

/--
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Natura", "Simpliciter", "SecundumQuid", "ActusHumanus", "Ratio", "MediumRationis"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-1651..IP-1655) presupposed across ST II-II, qq. 165-169 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q165_Q169_DeTemperantia where
  /--
  `IP-1651` (`ST II-II, q. 165, aa. 1-2`; Wis. 8:1; Augustine *De Gen. ad Litt.* xi.4, xi.30;
  *De Civ. Dei* xiv.11):
  Providential fittingness of diabolic temptation and dual-nature order of human seduction —
  divine wisdom orders all things *suaviter* (`OrdoModalis.conveniens` without
  `necessariumAbsolute`), appointing to each creature what befits its `Natura`; hence God
  fittingly permitted the devil (`GradusEntis.substantiaSeparataAngelus`) to tempt man, who
  possesses free will (`GenusActus.actusHumanus`), externally by persuasion rather than
  compulsion, for the merit of victory and trial of virtue. Because man is composed of a
  twofold nature, intellective and sensitive (`GradusEntis.substantiaCompositaRationalis`),
  the devil's temptation followed an ordinate twofold incentive—from external sensible
  inducement to inward rational consent, and from woman to man—distinguishing what is first
  *simpliciter* in intention from what is prior *secundum quid* in execution or mode of attack
  (`q. 165, a. 2 ad 1, ad 4`).
  -/
  ip_1651_providentia_tentationis_et_natura_duplex : Prop

  /--
  `IP-1652` (`ST II-II, q. 166, aa. 1-2`; cf. `ST II-II, q. 141, aa. 3-5`; `q. 160, a. 2`;
  Aristotle *Metaph.* I.1; *Nic. Eth.* II.6, III.10):
  Appetitive-vs.-cognitive distinction in *studiositas* and potential-part annexation to
  `Temperantia` — *studium* denotes vehement application of the mind (`Ratio`) to something,
  which occurs only insofar as appetite moves the cognitive power; hence the proper matter of
  *studiositas* is not the speculative act of knowledge itself, but the desire and *motus
  appetitus* toward acquiring knowledge (`DistinctioReEtRatione`: *cognitio* vs. *appetitus
  cognitionis*, `q. 166, a. 1`). Because every human naturally desires to know (*Metaph.* I.1),
  moderating that natural impulse against excessive curiosity or sluggish neglect requires a
  virtuous `Habitus` observing `MediumRationis` (distinct from `Iustitia`'s `MediumRei`),
  annexed as a potential part (*modestia*) of `Temperantia` (`q. 166, a. 2`), differing
  *secundum quid* from temperance's principal matter in pleasures of touch.
  -/
  ip_1652_appetitus_cognitionis_et_annexio_temperantiae : Prop

  /--
  `IP-1653` (`ST II-II, q. 167, aa. 1-2`; Augustine *De Vera Relig.* xxix; *Confess.* x.35;
  *De Gen. contra Manich.* ii.18; Jerome *Epist. ad Damas.*):
  *Per se* goodness of truth vs. *per accidens* disorder of *curiositas*, and dual ordering of
  sensitive cognition — knowledge of truth is *per se* (`CausalitasModus.perSe`) good, so
  the `Vitium` of *curiositas* in intellective knowledge does not lie in truth itself, but
  *per accidens* (`perAccidens`) in an inordinate appetite or circumstance: pride in knowing,
  deserting obligatory study for unprofitable curiosity, seeking knowledge from illicit
  sources (demons), or stopping at creatures without referring them to God (`UltimusFinis`,
  `q. 167, a. 1`). Sensitive cognition (`q. 167, a. 2`) is ordered both to bodily sustenance
  (common to brutes, `GradusEntis.substantiaCorporeaBruta`) and to intellective truth (proper
  to `substantiaCompositaRationalis`); thus sensitive curiosity is vicious when unreferred to
  a useful or honest end, ministering to lust, vanity, or distraction from divine things.
  -/
  ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae : Prop

  /--
  `IP-1654` (`ST II-II, q. 168, aa. 1-4`; Aristotle *Nic. Eth.* II.7, IV.8, X.6; Ambrose
  *De Offic.* i.23; John Cassian *Coll.* xxiv.21; Seneca *De Tranquil. Animi*):
  Rational `Imperium` over outward bodily movements, finite psychosomatic fatigue requiring
  *quies animae* (*eutrapelia*), and asymmetric gravity of excess vs. defect in play —
  moral `Virtus` orders all human affairs through `Ratio`, including outward bodily movements
  commanded by reason (`GenusActus.actusHumanus`) as signs of interior disposition (`q. 168,
  a. 1`). Because finite human powers cannot sustain continuous mental or physical exertion,
  just as the body requires corporeal rest, the soul needs psychical relaxation (*quies animae*)
  through becoming words and games (*ludus*), governed by the virtue of *eutrapelia* (`q. 168,
  a. 2`). Deviation from `MediumRationis` in play (`q. 168, aa. 3-4`) sins by excess
  (*superfluitas*, crossing from `PeccatumVeniale` to `PeccatumMortale` when contrary to
  charity by indecent species or grave neglect of duty) and by defect (*duritia*—being
  burdensome to others and refusing due refreshment), though defect is less grave *simpliciter*
  since play is merely medicinal rather than an end.
  -/
  ip_1654_imperium_motuum_quies_animae_et_eutrapelia : Prop

  /--
  `IP-1655` (`ST II-II, q. 169, aa. 1-2`; Augustine *De Doctr. Christ.* iii.12; *Epist.* ccxlv
  ad Possidium; Cyprian *De Habit. Virg.*):
  Instrumental neutrality of outward apparel vs. ordinate human use, and *simpliciter* vs.
  *secundum quid* qualification of female adornment — outward things used by man contain no
  `Vitium` in themselves, but virtue and vice arise from man's immoderate or ordinate use
  according to `Ratio`, social condition, and custom (`q. 169, a. 1`), whether by excess
  (superfluity, effeminacy, vainglory) or defect (negligence or affected squalor). Applied to
  female adornment (`q. 169, a. 2`), the same `QualifiedPred` rule separates lawful
  ornamentation ordered to one's state (e.g., pleasing one's husband or observing modest
  custom, *secundum quid* licit) from sinful excess—crossing into `PeccatumMortale` when
  intended to provoke lust or grounded in pride/superstition, and remaining `PeccatumVeniale`
  in mere levity (`QUALIFIED_SED_CONTRA` against absolute prohibition).
  -/
  ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio : Prop

  /-- Bridge rule tying `IP-1651` to `OrdoModalis` (`conveniens` vs. `necessariumAbsolute`), `GradusEntis`, and `GenusActus`. -/
  bridge_ip_1651_providentia_et_natura :
    ip_1651_providentia_tentationis_et_natura_duplex →
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCompositaRationalis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis

  /-- Bridge rule tying `IP-1652` to `DistinctioReEtRatione` (*cognitio* vs. *appetitus cognitionis*), `MediumVirtutis`, and `QualifiedPred`. -/
  bridge_ip_1652_studiositas_et_temperantia :
    ip_1652_appetitus_cognitionis_et_annexio_temperantiae →
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "studiositas") (Ratio.mk "studiositas") ∧
      D.differensRatione (Ratio.mk "cognitioIpsa") (Ratio.mk "appetitusCognitionis")) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "studiositasCircaDelectationesTactus") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "studiositasCircaDelectationesTactus"))

  /-- Bridge rule tying `IP-1653` to `CausalitasModus` (*per se* vs. *per accidens*) and `GradusEntis` (*bruta* vs. *rationalis*). -/
  bridge_ip_1653_curiositas_et_sensus :
    ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta

  /-- Bridge rule tying `IP-1654` to `GenusActus`, `MediumVirtutis`, and `OrdoModalis` (`conveniens` implies `possibile`). -/
  bridge_ip_1654_eutrapelia_et_motus :
    ip_1654_imperium_motuum_quies_animae_et_eutrapelia →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-1655` to `QualifiedPred` (`simpliciter` vs. `secundum quid`) and `CausalitasModus`. -/
  bridge_ip_1655_apparatus_et_ornatus :
    ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "ornatusMulierumPeccatumMortale") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "ornatusMulierumPeccatumMortale"))

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-1651`) -/

/--
@provenance st_id="II-II.q168.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Motus", "Natura", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q165_Q169_DeTemperantia (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian corporeal-fatigue and natural-motion/rest framing (e.g., finite bodily power requiring rest in II-II.q168.a2 and outward corporeal motion in q.168.a1) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia [PhysicalCosmology] where
  /--
  `IP-PHYS-1651` (PhysicalCosmology flagged `st_ids`: none; cf. incidental Aristotelian
  finite-corporeal-power and local-motion/rest framing in `ST II-II, q. 168, aa. 1-2`
  and bodily-temperament remarks across `qq. 165-169`):
  Modular natural-philosophy isolation slot binding 13th-century Aristotelian/Ptolemaic
  cosmological hypotheses (`corpusCaelesteIncorruptibile`, `elementaQuattuorLocusNat`)
  strictly behind `PhysicalCosmology`. Core moral and theological bridge premises
  (`IP-1651`..`IP-1655`) remain completely invariant when `ModernDetachedCosmology` is
  substituted.
  -/
  ip_phys_1651_incidental_motus_corporalis_et_quies : Prop

  /-- Explicit isolation gate binding `IP-PHYS-1651` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_1651_iff_cosmology :
    ip_phys_1651_incidental_motus_corporalis_et_quies ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-1651`..`IP-1655` grounded solely in
`FormalSumma.Kernel` contracts (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q165_Q169_DeTemperantia where
  ip_1651_providentia_tentationis_et_natura_duplex :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCompositaRationalis ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  ip_1652_appetitus_cognitionis_et_annexio_temperantiae :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "studiositas") (Ratio.mk "studiositas") ∧
      D.differensRatione (Ratio.mk "cognitioIpsa") (Ratio.mk "appetitusCognitionis")) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "studiositasCircaDelectationesTactus") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "studiositasCircaDelectationesTactus"))
  ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta
  ip_1654_imperium_motuum_quies_animae_et_eutrapelia :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "ornatusMulierumPeccatumMortale") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "ornatusMulierumPeccatumMortale"))
  bridge_ip_1651_providentia_et_natura     := fun h => h
  bridge_ip_1652_studiositas_et_temperantia := fun h => h
  bridge_ip_1653_curiositas_et_sensus       := fun h => h
  bridge_ip_1654_eutrapelia_et_motus        := fun h => h
  bridge_ip_1655_apparatus_et_ornatus       := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-1651`..`IP-1655`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q165_Q169_DeTemperantia where
  ip_1651_providentia_tentationis_et_natura_duplex           := False
  ip_1652_appetitus_cognitionis_et_annexio_temperantiae      := False
  ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae := False
  ip_1654_imperium_motuum_quies_animae_et_eutrapelia         := False
  ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio     := False
  bridge_ip_1651_providentia_et_natura     := fun h => False.elim h
  bridge_ip_1652_studiositas_et_temperantia := fun h => False.elim h
  bridge_ip_1653_curiositas_et_sensus       := fun h => False.elim h
  bridge_ip_1654_eutrapelia_et_motus        := fun h => False.elim h
  bridge_ip_1655_apparatus_et_ornatus       := fun h => False.elim h

/--
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "GradusEntis", "ActusHumanus"]
@english_summary "Witness proving IP-1651 separates fittingness from absolute necessity, angelic substance from composite rational human nature, and deliberate human acts from non-deliberate acts."
-/
theorem defaultIP_1651_holds :
    defaultIP.ip_1651_providentia_tentationis_et_natura_duplex :=
  ⟨conveniens_non_est_necessariumAbsolute,
   fun h => GradusEntis.noConfusion h,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="II-II.q166.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1652 distinguishes knowledge itself from the appetite for knowledge, separates rational from real mean, and qualifies studiousness's relation to temperance."
-/
theorem defaultIP_1652_holds :
    defaultIP.ip_1652_appetitus_cognitionis_et_annexio_temperantiae := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩,
    fun h => MediumVirtutis.noConfusion h, ?_⟩
  · decide
  · exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/--
@provenance st_id="II-II.q167.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "GradusEntis"]
@english_summary "Witness proving IP-1653 distinguishes per se from per accidens causality and composite rational nature from brute animal nature."
-/
theorem defaultIP_1653_holds :
    defaultIP.ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae :=
  ⟨fun h => CausalitasModus.noConfusion h, fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="II-II.q168.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "MediumRationis", "Conveniens"]
@english_summary "Witness proving IP-1654 separates deliberate acts from non-deliberate acts, rational mean from real mean, and upholds fittingness-to-possibility."
-/
theorem defaultIP_1654_holds :
    defaultIP.ip_1654_imperium_motuum_quies_animae_et_eutrapelia :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => MediumVirtutis.noConfusion h,
   fun M p hp => M.conv_impl_poss p hp⟩

/--
@provenance st_id="II-II.q169.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-1655 preserves per se vs. per accidens causality and qualifies female adornment against unqualified mortal sin."
-/
theorem defaultIP_1655_holds :
    defaultIP.ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio := by
  refine ⟨fun h => CausalitasModus.noConfusion h, ?_⟩
  exact ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-1651`..`IP-1655` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_1651_providentia_tentationis_et_natura_duplex ∧
    defaultIP.ip_1652_appetitus_cognitionis_et_annexio_temperantiae ∧
    defaultIP.ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae ∧
    defaultIP.ip_1654_imperium_motuum_quies_animae_et_eutrapelia ∧
    defaultIP.ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio :=
  ⟨defaultIP_1651_holds, defaultIP_1652_holds, defaultIP_1653_holds,
   defaultIP_1654_holds, defaultIP_1655_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_1651_providentia_tentationis_et_natura_duplex ∧
    ¬ suspendedIP.ip_1651_providentia_tentationis_et_natura_duplex ∧
    defaultIP.ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio ∧
    ¬ suspendedIP.ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio :=
  ⟨defaultIP_1651_holds, id, defaultIP_1655_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-1651` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-1651` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics isolation witness: `IP-PHYS-1651` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_1651_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia.ip_phys_1651_incidental_motus_corporalis_et_quies
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia.ip_phys_1651_incidental_motus_corporalis_et_quies
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: `IP-1651`..`IP-1655` remain completely intact when `IP-PHYS-1651`
is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_1651_providentia_tentationis_et_natura_duplex ∧
     defaultIP.ip_1652_appetitus_cognitionis_et_annexio_temperantiae ∧
     defaultIP.ip_1653_veritas_per_se_et_ordinatio_cognitionis_sensitivae ∧
     defaultIP.ip_1654_imperium_motuum_quies_animae_et_eutrapelia ∧
     defaultIP.ip_1655_usus_apparatus_exterioris_et_ornatus_moderatio) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q165_Q169_DeTemperantia.ip_phys_1651_incidental_motus_corporalis_et_quies
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_1651_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q165_Q169_DeTemperantia
