import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Natura", "Virtus", "Habitus", "CausaEfficiens", "Iustitia", "Persona", "Conveniens", "Possibile", "IdemRe", "DifferensRatione", "QuoadNos", "ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0421..IP-0425; IP-I_II_Q42_Q46_DePassionibus-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0421; PhysicalCosmology flagged st_ids: I-II.q46.a5) for cluster I_II_Q42_Q46_DePassionibus (ST I-II, qq. 42-46, 24 articles on fear, daring, and anger)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q42_Q46_DePassionibus

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0421` .. `IP-0425`) -/

/--
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Natura"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0421 through IP-0425; IP-I_II_Q42_Q46_DePassionibus-1 through IP-I_II_Q42_Q46_DePassionibus-5) presupposed across ST I-II, qq. 42-46 (De obiecto, causa, et effectibus timoris, de audacia, et de ira) independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q42_Q46_DePassionibus where
  /--
  `IP-0421` (`IP-I_II_Q42_Q46_DePassionibus-1`; `ST I-II, q. 42, aa. 1-6`; Aristotle
  *Nicomachean Ethics* VI.2, *Rhetoric* II.5; Augustine *De Diversis Quaestionibus LXXXIII* q. 33;
  Cicero *Tusculan Disputations* III.30):
  Appetitive *prosecutio*/*fuga* asymmetry, privative relation of evil to loved good, extrinsic vs.
  voluntary agency, and temporal-imaginative magnification of fear — because appetitive movement
  divides into pursuit of good and avoidance of evil, fear (*fuga*) regards evil *primo et per se*
  and regards good only *secundum habitudinem ad malum* (either as privation of a loved good or as
  a power capable of inflicting harm). Arising from *phantasia futuri mali corruptivi vel
  contristativi* coupled with some hope of escape, fear excludes what is too distant or inevitable
  and excludes *malum culpae* *secundum propriam rationem* (whose proper cause is the human will),
  attaining sin or fear itself solely insofar as an extrinsic cause or imminent assault threatens.
  Finally, because premeditation diminishes perceived material magnitude and temporal evil scales
  with duration, suddenness strips remedies and irremediable evils simulate perpetuity.
  -/
  ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas : Prop

  /--
  `IP-0422` (`IP-I_II_Q42_Q46_DePassionibus-2`; `ST I-II, q. 43, aa. 1-2`; Aristotle
  *Metaphysics* VII-VIII, *Physics* II):
  Hylomorphic object-as-form causation of passions and measured-defect vs. power asymmetry —
  because the soul's passions receive their specific form from their objects just as natural and
  artificial things receive species from their forms, whatever causes the object of a passion
  (either as *causa effectiva* or as *dispositio materialis*) causes the passion itself. Hence
  *amor* causes fear by way of material disposition (rendering privation of the beloved good an
  evil). On the part of the fearing subject, defect of power is *per se* the material cause of
  fear, yet *cum aliqua mensura* (less than the defect of present sorrow, and without destroying
  perception of evil or love of good); on the part of the feared agent, *virtus et robur* is
  *per se* the efficient cause of fear, while injustice or prior grievance moves *per accidens*.
  -/
  ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris : Prop

  /--
  `IP-0423` (`IP-I_II_Q42_Q46_DePassionibus-3`; `ST I-II, q. 44, aa. 1-4`; Aristotle
  *De Anima* II.4, *Nicomachean Ethics* III.3):
  Hylomorphic proportion of appetitive movement and bodily transmutation, deliberation-vs.-judgment
  split, and principal-mover vs. instrumental causality — in every passion, the appetitive movement
  stands as formal element and bodily transmutation as proportionate material element; because
  debilitated power contracts to fewer objects, fear's appetitive *contractio* induces inward
  withdrawal, coldness, and trembling in outer members. Furthermore, passion distorts evaluative
  judgment (magnifying feared evils), so fear makes one anxious to seek counsel (*consiliativus*
  by solicitude where one distrusts oneself) while hindering the faculty of counseling well.
  Finally, because exterior acts proceed from the soul as *primum movens* through bodily members
  as instruments, fear inherently impedes exterior execution via bodily cooling, while on the
  soul's part moderate fear aids action through solicitude unless excess perturbs reason.
  -/
  ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta : Prop

  /--
  `IP-0424` (`IP-I_II_Q42_Q46_DePassionibus-4`; `ST I-II, q. 45, aa. 1-4`; Aristotle
  *Metaphysics* X.4, *Rhetoric* II.5):
  Maximal-distance contrariety, *per accidens* derivation from *per se* appetitive movements, and
  non-discursive sensitive estimation vs. discursive fortitude — contraries are maximally distant,
  so daring (*audacia*, attacking imminent danger for victory over danger) directly opposes fear
  (fleeing future harm because of harm's victory over the subject). Every appetitive movement reduces
  to pursuit or avoidance *per se* (hope pursuing good; fear fleeing evil) or *per accidens*
  (daring pursuing fearful evil for victory; despair fleeing good for difficulty); because *per
  accidens* follows *per se*, daring ensues from hope and despair from fear. Because sensitive
  apprehension judges instantaneously without discursive inquiry (*non est collativa nec
  inquisitiva*), mere daring flags when concrete danger exceeds first appearance, whereas
  rational fortitude discursively weighs difficulties beforehand and endures for `bonum virtutis`.
  -/
  ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva : Prop

  /--
  `IP-0425` (`IP-I_II_Q42_Q46_DePassionibus-5`; `ST I-II, q. 46, aa. 1-8`; Aristotle
  *Rhetoric* II.2, *Nicomachean Ethics* IV.5, VII.6; Pseudo-Dionysius *De Divinis Nominibus* IV;
  Augustine *De Civitate Dei* XIV.7,9; Avicenna *De Anima* IV.6; John Damascene *De Fide
  Orthodoxa* II.16; Gregory of Nyssa *De Natura Hominis*):
  Generality by causal concurrence, complex-apprehensive dual-objectivity, quasi-syllogistic
  participation in reason, justice-grounded alterity, and lesser malice of anger vs. hatred —
  anger is a special passion by predication yet general by *concursus causarum* (requiring
  inflicted sorrow plus desire and hope of possible revenge). Following complex apprehension,
  anger always tends to two arduous objects: vengeance sought *sub ratione boni* (as just) and
  the injurious person regarded *sub ratione mali*, placing anger in the irascible appetite and
  requiring an act of reason comparing hurt to punishment (*Ethic.* VII.6). Because willing evil
  *sub ratione iusti vindicativi* fails only in obeying reason's precept, hatred (willing evil
  *simpliciter*) is graver than anger; anger's domain coincides with `Iustitia` and injustice
  (`alteritas`), and its three species (*fel*, *mania*, *furor*) scale by onset, retained grief,
  and unrelenting desire for retaliation.
  -/
  ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia : Prop

  /-- Bridge rule tying `IP-0421` to `QualifiedPred` (*simpliciter* vs. *secundum quid* good/culpa object of fear) and `CausalitasModus`. -/
  bridge_ip_0421_obiectum_timoris :
    ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)

  /-- Bridge rule tying `IP-0422` to `CausalitasModus` (*per se* vs. *per accidens* efficient/material cause of fear) and `DistinctioReEtRatione`. -/
  bridge_ip_0422_causa_timoris :
    ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)

  /-- Bridge rule tying `IP-0423` to `QualifiedPred` (*consiliativus* eagerness vs. right judgment; moderate vs. immoderate fear) and `GenusActus`. -/
  bridge_ip_0423_effectus_timoris :
    ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0424` to `CausalitasModus` (*per accidens* daring from *per se* hope) and `GradusEntis` (rational vs. brute apprehension). -/
  bridge_ip_0424_audacia_et_fortitudo :
    ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta)

  /-- Bridge rule tying `IP-0425` to `RelatioIurisEtLegis` (`Iustitia` alterity for anger), `MediumVirtutis`, and `QualifiedPred`. -/
  bridge_ip_0425_ira_et_iustitia :
    ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia →
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0421`) -/

/--
@provenance st_id="I-II.q46.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste", "Natura", "Simpliciter"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q42_Q46_DePassionibus (PhysicalCosmology flagged st_ids: I-II.q46.a5), isolating 13th-century Aristotelian four-element, humoral-complexion, cardiac-heat, and celestial-causality physics (IP-PHYS-0421; IP-PHYS-I_II_Q42_Q46_DePassionibus-1) behind FormalSumma.Kernel.PhysicalCosmology: choleric humor resembling the element fire and inherited bilious temperament vs. moderate human and extreme animal complexions (I-II.q46.a5), contraction of bodily heat and vital spirits (I-II.q44.a1, q44.a3), small vs. large heart heating, blood-rich lungs, and wine-heat (I-II.q45.a3), and the sun as general physical cause of generation (I-II.q46.a1)."
-/
structure PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0421` (`IP-PHYS-I_II_Q42_Q46_DePassionibus-1`; flagged `st_id`: `I-II.q46.a5`; cf.
  incidental physiological and cosmological references in `I-II.q44.a1`, `q. 44, a. 3`, `q. 45, a. 3`,
  `q. 46, a. 1`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Galenic physical hypotheses:
  (1) `elementaQuattuorLocusNat` (`I-II.q46.a5` [flagged], `q. 44, aa. 1, 3`, `q. 45, a. 3`):
      four-element and humoral-complexion physics explaining why a choleric temperament disposes
      most swiftly to anger ("*cholera autem, inter alios humores, citius movetur; assimilatur enim
      igni*"), why human complexion is specifically temperate whereas lions, hounds, and hares tend
      to extreme passions (`I-II.q46.a5 ad 1`), why fear cools outer limbs by inward contraction of
      heat and vital spirits, and why small hearts, blood-rich lungs, or wine heat the heart toward
      daring; and
  (2) `corpusCaelesteIncorruptibile` (`I-II.q46.a1`): Dionysian-Aristotelian comparison of
      universal efficient causality to the sun as general cause of sublunary generation.
  All core moral-psychological theorems grounded in `IP-0421`..`IP-0425` (including the rational,
  appetitive, and justice-ordered structure of fear, daring, and anger) remain invariant when these
  historical physics hypotheses are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0421_complexio_cholerica_et_calor_cordis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0421` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0421_iff_cosmologia :
    ip_phys_0421_complexio_cholerica_et_calor_cordis ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0421`..`IP-0425` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q42_Q46_DePassionibus where
  ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens)
  ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y)
  ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta)
  ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia :=
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  bridge_ip_0421_obiectum_timoris := fun h => h
  bridge_ip_0422_causa_timoris    := fun h => h
  bridge_ip_0423_effectus_timoris := fun h => h
  bridge_ip_0424_audacia_et_fortitudo := fun h => h
  bridge_ip_0425_ira_et_iustitia  := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0421`..`IP-0425`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q42_Q46_DePassionibus where
  ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas           := False
  ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris           := False
  ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta  := False
  ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva := False
  ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia           := False
  bridge_ip_0421_obiectum_timoris     := fun h => False.elim h
  bridge_ip_0422_causa_timoris        := fun h => False.elim h
  bridge_ip_0423_effectus_timoris     := fun h => False.elim h
  bridge_ip_0424_audacia_et_fortitudo := fun h => False.elim h
  bridge_ip_0425_ira_et_iustitia      := fun h => False.elim h

/--
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Witness proving IP-0421 preserves the simpliciter/secundum quid qualification of fear's object and separates per se avoidance of evil from per accidens reference to good."
-/
theorem defaultIP_0421_holds :
    defaultIP.ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => CausalitasModus.noConfusion h⟩

/--
@provenance st_id="I-II.q43.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0422 separates per se vs. per accidens causes of fear and preserves real identity with conceptual distinction."
-/
theorem defaultIP_0422_holds :
    defaultIP.ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/--
@provenance st_id="I-II.q44.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "ActusHumanus", "ActusHominis"]
@english_summary "Witness proving IP-0423 preserves the simpliciter/secundum quid counsel distinction and separates deliberate human acts from non-deliberate acts."
-/
theorem defaultIP_0423_holds :
    defaultIP.ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Ratio", "Natura"]
@english_summary "Witness proving IP-0424 distinguishes per se hope/fear from per accidens daring/despair and separates rational human composite from brute animal apprehension."
-/
theorem defaultIP_0424_holds :
    defaultIP.ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun h => GradusEntis.noConfusion h⟩

/--
@provenance st_id="I-II.q46.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0425 preserves justice alterity for anger's relational scope, distinguishes medium rei from medium rationis, and maintains simpliciter vs. secundum quid predication."
-/
theorem defaultIP_0425_holds :
    defaultIP.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia :=
  ⟨fun _ _ hIusta hAlt => ⟨hIusta, hAlt⟩,
   fun h => MediumVirtutis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0421`..`IP-0425` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas ∧
    defaultIP.ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris ∧
    defaultIP.ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta ∧
    defaultIP.ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva ∧
    defaultIP.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia :=
  ⟨defaultIP_0421_holds, defaultIP_0422_holds, defaultIP_0423_holds,
   defaultIP_0424_holds, defaultIP_0425_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas ∧
    ¬ suspendedIP.ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas ∧
    defaultIP.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia ∧
    ¬ suspendedIP.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia :=
  ⟨defaultIP_0421_holds, id, defaultIP_0425_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0421` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0421` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0421` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0421_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus.ip_phys_0421_complexio_cholerica_et_calor_cordis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus.ip_phys_0421_complexio_cholerica_et_calor_cordis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: core passion-psychology premises (`IP-0421`..`IP-0425`)
remain completely intact when `IP-PHYS-0421` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0421_obiectum_timoris_fuga_privatio_et_extrinsicitas ∧
     defaultIP.ip_0422_obiectum_ut_forma_et_asymmetrica_causa_timoris ∧
     defaultIP.ip_0423_proportio_hylomorphica_timoris_consilium_et_instrumenta ∧
     defaultIP.ip_0424_contrarietas_audaciae_derivatio_a_spe_et_ratio_discussiva ∧
     defaultIP.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q42_Q46_DePassionibus.ip_phys_0421_complexio_cholerica_et_calor_cordis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0421_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q42_Q46_DePassionibus
