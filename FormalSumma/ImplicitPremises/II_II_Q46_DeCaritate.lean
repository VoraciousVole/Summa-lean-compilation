import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Fatuitas", "SensusSpiritualis", "Esse", "Peccatum", "Luxuria", "ActusHumanus", "ActusHominis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Possibile", "NecessariumExSuppositione"]
@english_summary "Explicit isolation of four unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0461..IP-0464) and the modular PhysicalCosmology hook (IP-PHYS-0461; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q46_DeCaritate (ST II-II, q. 46, 3 articles on folly as the vice opposed to the gift of wisdom)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q46_DeCaritate

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0461` .. `IP-0464`) -/

/--
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Fatuitas", "SensusSpiritualis", "Esse", "Simpliciter", "SecundumQuid"]
@english_summary "Structure isolating the four unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0461 through IP-0464) presupposed across ST II-II, q. 46 without embedding them inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q46_DeCaritate where
  /--
  `IP-0461` (`ST II-II, q. 46, a. 1`; Isidore *Etymologiae* X; Aristotle *Metaphysics* I.2 & *Nicomachean Ethics* VI.7):
  Contrariety of habits and acts around the highest formal object — `sapientia` is the habit of
  judging rightly through the highest cause (*causa altissima*), which is the First Principle of
  `Esse` and the ultimate end. Folly (`stultitia`, named from *stupor*, dullness of spiritual sense
  in judging, distinct from total natural privation *fatuitas*) is therefore directly contrary to
  wisdom `simpliciter`, whereas worldly cunning/folly (*stultitia* or *sapientia huius mundi*,
  1 Cor. 3:19) is wisdom or folly only `secundum quid` relative to an inferior, temporal end.
  -/
  ip_0461_oppositio_stultitiae_et_sapientiae : Prop

  /--
  `IP-0462` (`ST II-II, q. 46, a. 2`; Augustine *De Vera Religione* XIV.27; Aristotle *Nicomachean Ethics* III.1 & III.5):
  Voluntariness and *voluntarium in causa* as the threshold of moral sin — every `Peccatum`
  requires a deliberate human act (`ActusHumanus` as distinct from `ActusHominis`). Hence dullness
  of judgment arising solely from congenital or natural bodily indisposition (*ex naturali
  indispositione*, as in *amentes*) is not a sin, whereas dullness contracted voluntarily in its
  cause by turning the mind away from divine truth and plunging one's sense into earthly things
  (*immergens sensum suum rebus terrenis*) is culpably sinful.
  -/
  ip_0462_voluntarium_in_causa_et_indispositio_naturalis : Prop

  /--
  `IP-0463` (`ST II-II, q. 46, aa. 2-3`; *ST II-II*, q. 45, a. 2; Pseudo-Dionysius *De Divinis Nominibus* II.9; 1 Cor. 2:14):
  Cognitive-affective connaturality of the `SensusSpiritualis` — sound judgment concerning
  divine things and the ultimate ground of `Esse` requires an unclouded `SensusSpiritualis`
  attuned by charity; when disordered affection immerses the soul's interior attention in sensible
  things, it dulls (*hebetat*) the spiritual sense *secundum quid* without destroying the radical
  rational power *simpliciter*, yielding a real distinction in moral culpability alongside unity of
  cognitive subject (`DistinctioReEtRatione`).
  -/
  ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas : Prop

  /--
  `IP-0464` (`ST II-II, q. 46, a. 3`; *ST I-II*, q. 33, a. 3; Gregory *Moralia* XXXI.45; Aristotle *Nicomachean Ethics* VII.11 & X.5):
  Capital-vice causality of lust (*luxuria*) absorbing the soul's attention — sins are ordered as
  capital vices and daughters according to direct motivational and dispositional causality. Because
  `luxuria` pursues the most intense bodily pleasures (*maximae delectationes corporales*), it
  absorbs the soul's cognitive attention into earthly goods *per se* and renders the mind
  disproportionately inept for spiritual judgment *per accidens*, making `stultitia` a proper
  daughter of `luxuria` (more directly than of anger, which chiefly perturbs bodily spirits).
  -/
  ip_0464_luxuria_absorbens_animum_et_filia_stultitiae : Prop

  /-- Bridge rule tying `IP-0461` to `QualifiedPred` (*simpliciter* vs. *secundum quid* wisdom/folly) and `OrdoModalis`. -/
  bridge_ip_0461_simpliciter_et_secundum_quid :
    ip_0461_oppositio_stultitiae_et_sapientiae →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)

  /-- Bridge rule tying `IP-0462` to deliberate moral agency (`GenusActus.actusHumanus ≠ GenusActus.actusHominis`) and `estLexVera`. -/
  bridge_ip_0462_actus_humanus_et_lex :
    ip_0462_voluntarium_in_causa_et_indispositio_naturalis →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)

  /-- Bridge rule tying `IP-0463` to `DistinctioReEtRatione` over `Esse` / `SensusSpiritualis` and suppositional modality. -/
  bridge_ip_0463_sensus_spiritualis_et_distinctio :
    ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas →
    (∃ (D : DistinctioReEtRatione (Esse RegestumLogicum)),
      D.idemRe ⟨.S3_ACTION_LAW_VIRTUE⟩ ⟨.S3_ACTION_LAW_VIRTUE⟩ ∧
      D.differensRatione ⟨.S3_ACTION_LAW_VIRTUE⟩ ⟨.S1_METAPHYSICS⟩) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0464` to `CausalitasModus` (*per se* vs. *per accidens*) and `DistinctioReEtRatione`. -/
  bridge_ip_0464_causalitas_luxuriae :
    ip_0464_luxuria_absorbens_animum_et_filia_stultitiae →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0461`) -/

/--
@provenance st_id="II-II.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "SensusSpiritualis", "Simpliciter", "SecundumQuid"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q46_DeCaritate (PhysicalCosmology flagged st_ids: none), isolating any incidental 13th-century Aristotelian natural-philosophy analogies behind FormalSumma.Kernel.PhysicalCosmology so theorems on folly, spiritual dullness, and lust remain physics-invariant."
-/
structure PhysicalCosmologyPremisesII_II_Q46_DeCaritate [PhysicalCosmology] where
  /--
  `IP-PHYS-0461` (`phys_cosmology_st_ids`: none across `ST II-II, q. 46`):
  Modular natural-philosophy isolation slot reserving a clean boundary behind
  `FormalSumma.Kernel.PhysicalCosmology` for any incidental 13th-century Aristotelian
  natural-philosophy or sublunary-bodily analogies (such as celestial incorruptibility
  or elemental temperament analogies compared to mental dullness). Core moral-theological
  theorems grounded in `IP-0461`..`IP-0464` remain strictly invariant when this slot is
  falsified under `ModernDetachedCosmology`.
  -/
  ip_phys_0461_analogiae_physicae_stultitiae : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0461` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0461_iff_cosmologia :
    ip_phys_0461_analogiae_physicae_stultitiae ↔
      (PhysicalCosmology.corpusCaelesteIncorruptibile ∧
       PhysicalCosmology.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0461`..`IP-0464` grounded solely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q46_DeCaritate where
  ip_0461_oppositio_stultitiae_et_sapientiae :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)
  ip_0462_voluntarium_in_causa_et_indispositio_naturalis :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)
  ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas :=
    (∃ (D : DistinctioReEtRatione (Esse RegestumLogicum)),
      D.idemRe ⟨.S3_ACTION_LAW_VIRTUE⟩ ⟨.S3_ACTION_LAW_VIRTUE⟩ ∧
      D.differensRatione ⟨.S3_ACTION_LAW_VIRTUE⟩ ⟨.S1_METAPHYSICS⟩) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0464_luxuria_absorbens_animum_et_filia_stultitiae :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  bridge_ip_0461_simpliciter_et_secundum_quid := fun h => h
  bridge_ip_0462_actus_humanus_et_lex := fun h => h
  bridge_ip_0463_sensus_spiritualis_et_distinctio := fun h => h
  bridge_ip_0464_causalitas_luxuriae := fun h => h

/-- Suspended baseline in which all four bridge premises (`IP-0461`..`IP-0464`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q46_DeCaritate where
  ip_0461_oppositio_stultitiae_et_sapientiae             := False
  ip_0462_voluntarium_in_causa_et_indispositio_naturalis := False
  ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas  := False
  ip_0464_luxuria_absorbens_animum_et_filia_stultitiae   := False
  bridge_ip_0461_simpliciter_et_secundum_quid     := fun h => False.elim h
  bridge_ip_0462_actus_humanus_et_lex             := fun h => False.elim h
  bridge_ip_0463_sensus_spiritualis_et_distinctio := fun h => False.elim h
  bridge_ip_0464_causalitas_luxuriae              := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0461`..`IP-0464` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q46_DeCaritate) : Prop :=
  P.ip_0461_oppositio_stultitiae_et_sapientiae ∧
  P.ip_0462_voluntarium_in_causa_et_indispositio_naturalis ∧
  P.ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas ∧
  P.ip_0464_luxuria_absorbens_animum_et_filia_stultitiae

/--
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0461 preserves the simpliciter/secundum quid distinguo and fittingness-to-possibility modality for wisdom vs. folly."
-/
theorem defaultIP_0461_holds :
    defaultIP.ip_0461_oppositio_stultitiae_et_sapientiae :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun M p hConv => M.conv_impl_poss p hConv⟩

/--
@provenance st_id="II-II.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Peccatum", "ActusHumanus", "ActusHominis"]
@english_summary "Witness proving IP-0462 separates deliberate human acts from non-deliberate acts and preserves rational ordination in estLexVera."
-/
theorem defaultIP_0462_holds :
    defaultIP.ip_0462_voluntarium_in_causa_et_indispositio_naturalis :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ hl => ⟨hl.1, hl.2.1⟩⟩

/--
@provenance st_id="II-II.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SensusSpiritualis", "Esse", "IdemRe", "DifferensRatione", "NecessariumExSuppositione"]
@english_summary "Witness proving IP-0463 inhabits a non-collapsing DistinctioReEtRatione separation over Esse and preserves suppositional necessity to possibility."
-/
theorem defaultIP_0463_holds :
    defaultIP.ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩,
          fun M p hSupp => M.supp_impl_poss p hSupp⟩
  intro h
  cases h

/--
@provenance st_id="II-II.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Luxuria", "SensusSpiritualis", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0464 separates per se from per accidens causality and preserves DistinctioReEtRatione for lust generating folly."
-/
theorem defaultIP_0464_holds :
    defaultIP.ip_0464_luxuria_absorbens_animum_et_filia_stultitiae :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0461`..`IP-0464` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0461_holds, defaultIP_0462_holds, defaultIP_0463_holds, defaultIP_0464_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0461` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q46_DeCaritate AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q46_DeCaritate.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0461` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q46_DeCaritate ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q46_DeCaritate.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0461` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0461_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q46_DeCaritate.ip_phys_0461_analogiae_physicae_stultitiae
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q46_DeCaritate.ip_phys_0461_analogiae_physicae_stultitiae
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core moral and theological premises on folly, wisdom, and lust
(`IP-0461`..`IP-0464`) remain completely intact when `IP-PHYS-0461` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q46_DeCaritate.ip_phys_0461_analogiae_physicae_stultitiae
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0461_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q46_DeCaritate
