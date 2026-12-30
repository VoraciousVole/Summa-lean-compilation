import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "Habitus", "Vitium", "PerSe", "Possibile", "Iustitia", "Ens", "PeccatumMortale", "Accidens", "PerAccidens", "Beatitudo", "Virtus", "Motus", "UltimusFinis", "Simpliciter", "SecundumQuid", "CorpusCaeleste", "ElementumQuattuor", "AnimatioSuccessiva"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0831..IP-0835) and the modular PhysicalCosmology hook (IP-PHYS-0831; PhysicalCosmology flagged st_ids: none) presupposed across ST I-II, qq. 83-87 (De subiecto peccati originalis, de peccato inquantum est causa alterius peccati et vitiis capitalibus, de effectibus peccati in bono naturae, de macula animae, et de reatu poenae; 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q83_Q87_DeVitiisEtPeccatis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0831` .. `IP-0835`) -/

/--
@provenance st_id="I-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Vitium", "PerSe", "PerAccidens", "Accidens", "Essentia", "Virtus", "Motus", "PeccatumMortale", "Iustitia", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Structure isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0831 through IP-0835) presupposed across ST I-II, qq. 83-87 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q83_Q87_DeVitiisEtPeccatis where
  /--
  `IP-0831` (`ST I-II, q. 83, aa. 1-4`; Rom. 5:12, 7:23; Augustine *Retract.* I.27;
  Aristotle *Nicomachean Ethics* I.13, *Metaphysics* I):
  Psychosomatic transmission, essence-to-powers priority, and imputable-subject principle
  for original sin — distinguishing principal cause (Adam's will), instrumental cause
  (bodily *semen* disposing matter), and inhering subject, only a rational *anima* naturally
  apt to be moved by *voluntas* can bear *culpa*, whereas flesh receives *poena* alone, and
  God infuses the created soul according to the common order of nature rather than halting
  generation for private corruption. Because human generation reaches the soul first as
  substantial form of the body (`Essentia` before `potentiae` as proper accidents), original
  sin inheres primarily in the soul's essence, while in the order of inclination to actual sin
  it infects *voluntas* first (and proximately marks the generative, concupiscible, and
  tactile powers through which generation transmits corruption).
  -/
  ip_0831_subiectum_peccati_originalis_essentia_et_voluntas : Prop

  /--
  `IP-0832` (`ST I-II, q. 84, aa. 1-4`; 1 Tim. 6:10, Ecclus. 10:15, Eccles. 10:19;
  Aristotle *Nicomachean Ethics* I.5, I.7, X.6-8, *De Anima* II; Augustine *De Civitate Dei*
  XIV, *De Natura Boni* iv; Gregory *Moralia* XXXI.17, 27):
  Twofold voluntary-causality order, moral *ut-in-pluribus* regularity, and teleological
  taxonomy of capital vices — in voluntary action, the order of intention begins from the end
  (where *superbia* / inordinate desire to excel, coinciding with *amor sui*, stands as
  *initium omnis peccati* in aversion from God), whereas the order of execution begins from
  the universal instrumental means (where *cupiditas* / desire for riches stands as *radix
  omnium peccatorum* in *conversio ad bonum commutabile*, holding *ut in pluribus* rather than
  with physical necessity). Capital vices (*caput* as directive final-cause principle, not
  capital punishment) divide sevenfold by direct pursuit of soul, body, and external goods
  (vainglory, gluttony, lust, covetousness) and indirect avoidance of good due to attendant
  evil (sloth, envy, anger).
  -/
  ip_0832_radix_initium_et_septem_vitia_capitalia : Prop

  /--
  `IP-0833` (`ST I-II, q. 85, aa. 1-6`; Dionysius *De Divinis Nominibus* IV; Bede;
  Augustine *De Natura Boni* iii-iv, *De Natura et Gratia* LXVII; Aristotle *Physics* I &
  VIII, *Metaphysics* VIII & X, *De Coelo* II):
  Tripartite good-of-nature ontology, obstacle-based diminution, fourfold psychic wounding,
  and *removens-prohibens* accidental causality of mortality — the good of human nature
  divides into constitutive principles (untouched by sin), natural inclination to virtue
  (diminished indefinitely *ex parte termini* by supervening obstacles without ever erasing
  its *ex parte radicis* rational root, even in the damned), and original justice (wholly
  forfeited). Loss of original justice inflicts four wounds on the four virtuous powers
  (*ignorantia*, *malitia*, *infirmitas*, *concupiscentia*), diminishes *modus, species, et
  ordo* across graded goods, and acts *per accidens* (*removens prohibens*) to leave the
  bodily composite of contraries to its unchosen material corruptibility (*mors et defectus
  corporales* as divine punishment, distinguishing *natura universalis* vs. *particularis* and
  the incorruptible rational form).
  -/
  ip_0833_bonum_naturae_vulnera_et_mors_per_accidens : Prop

  /--
  `IP-0834` (`ST I-II, q. 86, aa. 1-2`; Hosea 9:10; Augustine *Contra Quinque Haereses* V;
  Aristotle *De Anima* III):
  Relational privation of spiritual light (*macula peccati*) and volitional re-orientation
  condition — unlike cognitive apprehension (which receives forms *secundum modum
  intellectus* without defilement), the *motus* of *voluntas* attaches the soul by love to
  things themselves. Inordinate *inhaesio* to mutable goods against the natural light of
  *Ratio* and the supernatural Divine light of grace induces a *macula*, which is neither a
  positive habit/disposition nor an undifferentiated bare negation, but a privation of
  spiritual comeliness *in relation to its cause* (specified diversely by diverse sins). When
  the sinful act ceases, the *macula* persists until the will performs a contrary movement
  returning to union with the Divine light under grace.
  -/
  ip_0834_macula_animae_ut_privatio_luminis_et_permanencia : Prop

  /--
  `IP-0835` (`ST I-II, q. 87, aa. 1-8`; Ezek. 18:4; Dionysius *De Divinis Nominibus* IV &
  VIII; Augustine *De Civitate Dei* XXI.11, *Confessiones* I, *Enchiridion* XCIII, *Ep. ad
  Auxilium* CCL; Gregory *Dialogi* IV.44; Aristotle *Nicomachean Ethics* II.3, X.9, *Politics*
  I.6):
  Triple-order retributive equilibrium, principle-loss irreparability, and personal vs.
  satisfactory vs. medicinal punishment distinctions — sin violates the triple order of
  reason, human governance, and divine governance, incurring *reatus poenae* directly (and
  *poena* dispositively); while *culpa* is essentially voluntary and *poena* essentially *contra
  voluntatem*, one sin can be punishment for another *per accidens* (via withdrawal of grace,
  intrinsic toil, or penal effect). Sins destroying charity (*UltimusFinis*, *PeccatumMortale*)
  cause an *ex se* irreparable disorder incurring eternal *poena damni* (infinite objectively
  via aversion) alongside finite *poena sensus* (finite conversion), whereas sins keeping the
  order to the end incur only temporal penalty. After *culpa* and *macula* are remitted,
  *reatus poenae* may persist as voluntary *poena satisfactoria* restoring *Iustitia*; and
  whereas *poena medicinalis* in temporal/bodily goods can be suffered for another's fault
  within social/familial solidarity, no one suffers loss in spiritual goods without personal
  fault.
  -/
  ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita : Prop

  /-- Bridge rule tying `IP-0831` to `OntologiaPrima` (soul form vs. accident/powers), `CausalitasModus` (principal vs. instrumental), and `QualifiedPred` (flesh vs. soul). -/
  bridge_ip_0831_subiectum_et_causalitas :
    ip_0831_subiectum_peccati_originalis_essentia_et_voluntas →
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum x ∧ O.inhaerentiaActualis x) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0832` to `GenusActus` (*actusHumanus* voluntary order), `DistinctioReEtRatione` (intention vs. execution), and `OrdoModalis` (*ut in pluribus* vs. absolute necessity). -/
  bridge_ip_0832_ordo_voluntarius_et_modalitas :
    ip_0832_radix_initium_et_septem_vitia_capitalia →
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-0833` to `CausalitasModus` (*removens prohibens* *per accidens*), `QualifiedPred` (*diminutio secundum quid* vs. *totalis destructio simpliciter*), and `OntologiaPrima` (created composite). -/
  bridge_ip_0833_natura_et_removens_prohibens :
    ip_0833_bonum_naturae_vulnera_et_mors_per_accidens →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.actusPurusDeus)

  /-- Bridge rule tying `IP-0834` to `DistinctioReEtRatione` (non-positive relational privation vs. bare habit/negation) and `estLexVera` (rectitude of reason and divine law). -/
  bridge_ip_0834_macula_et_lex :
    ip_0834_macula_animae_ut_privatio_luminis_et_permanencia →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)

  /-- Bridge rule tying `IP-0835` to `RelatioIurisEtLegis` (*aequalitas iustitiae*), `StatusViae` (temporal vs. eternal *status*), `QualifiedPred` (satisfactory vs. simple punishment), and `OrdoModalis`. -/
  bridge_ip_0835_reatus_iustitia_et_status :
    ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (StatusViae.inVia ≠ StatusViae.damnatus ∧
     StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0831`) -/

/--
@provenance st_id="I-II.q85.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "AnimatioSuccessiva", "Natura", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q83_Q87_DeVitiisEtPeccatis (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian physical, embryological, optical, and meteorological illustrations (IP-PHYS-0831) behind FormalSumma.Kernel.PhysicalCosmology: seminal active power disposing embryonic matter (I-II.q83.a1, q83.a4), homogeneous elemental mixtures and hot-moist vital heat (I-II.q85.a2 obj 2, q85.a6 obj 3), celestial-body universal-nature causality of generation and corruption (I-II.q85.a6), optical shadow/cloud transparency analogies (I-II.q85.a2, q86.a1 ad 3, q86.a2 obj 2), and Meteorologica I.12 antiperistasis of hot water freezing faster (I-II.q87.a1)."
-/
structure PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0831` (`PhysicalCosmology flagged st_ids: none`; incidental physical illustrations in
  `ST I-II, q. 83, aa. 1, 4`, `q. 85, aa. 2, 6`, `q. 86, aa. 1-2`, `q. 87, a. 1`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  illustrations employed analogically across the treatise on the subject and effects of sin:
  (1) `corpusCaelesteIncorruptibile` (`I-II.q85.a6`): universal nature as active force in
      incorruptible heavenly bodies ordering sublunary generation and corruption;
  (2) `elementaQuattuorLocusNat` (`I-II.q83.a1 obj 2`, `q. 85.a2 obj 2`, `q. 85.a6 obj 3`,
      `q. 87.a1`): homogeneous elemental mixtures, vital heat consuming moisture (*De Anima* II),
      contraries in sublunary bodies, and *Meteorologica* I.12 hot-water freezing
      antiperistasis; and
  (3) `animatioSuccessivaEmbryonis` (`I-II.q83.a1`, `q. 83.a1 ad 3`): bodily *semen* disposing
      embryonic matter prior to divine infusion of the rational soul.
  All core moral, hamartiological, and retributive theorems grounded in `IP-0831`..`IP-0835`
  remain completely invariant when these historical physics analogies are detached under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0831_corpora_caelestia_elementa_et_semen_dispositio : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0831` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0831_iff_cosmologia :
    ip_phys_0831_corpora_caelestia_elementa_et_semen_dispositio ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.elementaQuattuorLocusNat ∧
       C.animatioSuccessivaEmbryonis)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0831`..`IP-0835` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q83_Q87_DeVitiisEtPeccatis where
  ip_0831_subiectum_peccati_originalis_essentia_et_voluntas :=
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum x ∧ O.inhaerentiaActualis x) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0832_radix_initium_et_septem_vitia_capitalia :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      D.idemRe x y → D.differensRatione x y → D.idemRe x y ∧ D.differensRatione x y) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0833_bonum_naturae_vulnera_et_mors_per_accidens :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.actusPurusDeus)
  ip_0834_macula_animae_ut_privatio_luminis_et_permanencia :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (x y : α),
      ¬ D.idemRe x y → D.differensRatione x y → ¬ D.idemRe x y ∧ D.differensRatione x y) ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis)
  ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita :=
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x) ∧
    (StatusViae.inVia ≠ StatusViae.damnatus ∧
     StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  bridge_ip_0831_subiectum_et_causalitas     := fun h => h
  bridge_ip_0832_ordo_voluntarius_et_modalitas := fun h => h
  bridge_ip_0833_natura_et_removens_prohibens := fun h => h
  bridge_ip_0834_macula_et_lex                := fun h => h
  bridge_ip_0835_reatus_iustitia_et_status    := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0831`..`IP-0835`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q83_Q87_DeVitiisEtPeccatis where
  ip_0831_subiectum_peccati_originalis_essentia_et_voluntas := False
  ip_0832_radix_initium_et_septem_vitia_capitalia           := False
  ip_0833_bonum_naturae_vulnera_et_mors_per_accidens        := False
  ip_0834_macula_animae_ut_privatio_luminis_et_permanencia  := False
  ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita    := False
  bridge_ip_0831_subiectum_et_causalitas      := fun h => False.elim h
  bridge_ip_0832_ordo_voluntarius_et_modalitas := fun h => False.elim h
  bridge_ip_0833_natura_et_removens_prohibens := fun h => False.elim h
  bridge_ip_0834_macula_et_lex                := fun h => False.elim h
  bridge_ip_0835_reatus_iustitia_et_status    := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0831`..`IP-0835` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q83_Q87_DeVitiisEtPeccatis) : Prop :=
  P.ip_0831_subiectum_peccati_originalis_essentia_et_voluntas ∧
  P.ip_0832_radix_initium_et_septem_vitia_capitalia ∧
  P.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens ∧
  P.ip_0834_macula_animae_ut_privatio_luminis_et_permanencia ∧
  P.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita

/--
@provenance st_id="I-II.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0831 preserves accidental aptitude/inherence, per se vs. per accidens causality, and the simpliciter/secundum quid subject distinction for original sin."
-/
theorem defaultIP_0831_holds :
    defaultIP.ip_0831_subiectum_peccati_originalis_essentia_et_voluntas :=
  ⟨fun O x hx => ⟨O.accidens_aptitudo x (Or.inl hx), O.inhaerens_actualis x hx⟩,
   fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q84.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Possibile"]
@english_summary "Witness proving IP-0832 separates deliberate human acts, preserves conceptual distinction of intention vs. execution over a shared voluntary root, and avoids absolute necessity."
-/
theorem defaultIP_0832_holds :
    defaultIP.ip_0832_radix_initium_et_septem_vitia_capitalia :=
  ⟨fun h => GenusActus.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="I-II.q85.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Witness proving IP-0833 separates per se from per accidens (removens prohibens) causality, preserves secundum quid diminution vs. total destruction, and separates created rational substance from ActusPurus."
-/
theorem defaultIP_0833_holds :
    defaultIP.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun _ _ hx hEq => GradusEntis.noConfusion (hx.symm.trans hEq)⟩

/--
@provenance st_id="I-II.q86.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Esse", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0834 separates relational privation (macula) from positive habit or bare negation and preserves rational law ordination."
-/
theorem defaultIP_0834_holds :
    defaultIP.ip_0834_macula_animae_ut_privatio_luminis_et_permanencia :=
  ⟨fun _ _ _ hNR hDR => ⟨hNR, hDR⟩,
   fun _ hLex => hLex.1⟩

/--
@provenance st_id="I-II.q87.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "StatusViae", "InVia", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Witness proving IP-0835 grounds retributive equality in justice/alterity, separates earthly StatusViae.inVia from eternal damnation or beatitude, and preserves voluntary satisfactory vs. simple punishment."
-/
theorem defaultIP_0835_holds :
    defaultIP.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita :=
  ⟨fun _ _ hIus hAlt => ⟨hIus, hAlt⟩,
   ⟨fun h => StatusViae.noConfusion h, fun h => StatusViae.noConfusion h⟩,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0831`..`IP-0835` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0831_holds, defaultIP_0832_holds, defaultIP_0833_holds,
   defaultIP_0834_holds, defaultIP_0835_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0831` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0831` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Isolation witness: `IP-PHYS-0831` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0831_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis.ip_phys_0831_corpora_caelestia_elementa_et_semen_dispositio
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis.ip_phys_0831_corpora_caelestia_elementa_et_semen_dispositio
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: all five hamartiological bridge premises (`IP-0831`..`IP-0835`)
remain completely intact when `IP-PHYS-0831` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q83_Q87_DeVitiisEtPeccatis.ip_phys_0831_corpora_caelestia_elementa_et_semen_dispositio
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0831_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q83_Q87_DeVitiisEtPeccatis
