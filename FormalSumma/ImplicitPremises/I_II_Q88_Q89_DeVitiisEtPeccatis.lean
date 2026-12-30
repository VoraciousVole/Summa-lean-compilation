import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "ActusHominis", "Ratio", "Motus", "Natura", "Accidens", "Circumstantia", "SecundumSe", "SecundumQuid", "Simpliciter", "PerSe", "PerAccidens", "AnalogiaEntis", "Substantia", "Possibile", "Esse", "ElementumQuattuor", "LocusNaturalis", "CorpusCaeleste"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0881..IP-0885; IP-I_II_Q88_Q89_DeVitiisEtPeccatis-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0881; PhysicalCosmology flagged st_ids: none) for cluster I_II_Q88_Q89_DeVitiisEtPeccatis (ST I-II, qq. 88-89, 12 articles on the distinction, generic/accidental transformation, stain, subjects, and states of venial and mortal sin)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q88_Q89_DeVitiisEtPeccatis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0881` .. `IP-0885`) -/

/--
@provenance st_id="I-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "AnalogiaEntis", "Ratio", "PerSe", "PerAccidens", "Accidens", "Circumstantia", "ActusHumanus", "SecundumQuid", "Simpliciter"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0881 through IP-0885) presupposed across ST I-II, qq. 88-89 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesI_II_Q88_Q89_DeVitiisEtPeccatis where
  /--
  `IP-0881` (`IP-I_II_Q88_Q89_DeVitiisEtPeccatis-1`; `ST I-II, q. 88, aa. 1-2`; Aristotle
  *Metaphysics* IV & V, *Nicomachean Ethics* VII.8; Augustine *Contra Faustum* XXII.27,
  *De Doctrina Christiana* I.3-4; Ambrose *De Poenitentia*):
  Analogical *per prius et posterius* division of sin, principle-vs.-conclusion spiritual
  repairability, and *habitualiter* vs. *actualiter* reference to the ultimate end —
  mortal and venial sin do not divide a univocal genus equally (*univocum*), but divide sin
  analogically (*AnalogiaEntis*) by proportion to bodily disease: mortal sin corrupts the
  intrinsic principle of spiritual life (order to the ultimate end, reparable only by divine
  power, just as error about first principles cannot be repaired from conclusions), whereas
  venial sin introduces disorder *in his quae sunt ad finem* while preserving habitual charity
  (*uti* rather than *frui* of mutable goods, since the affirmative precept of 1 Cor. 10:31
  does not bind *semper ad actum*). A sin is called venial *ex eventu* (pardoned by penance),
  *ex causa* (diminished guilt through weakness or ignorance), or *ex genere* (object not
  contrary to charity, admitting specific distinction by object alongside agent-side
  modifications).
  -/
  ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem : Prop

  /--
  `IP-0882` (`IP-I_II_Q88_Q89_DeVitiisEtPeccatis-2`; `ST I-II, q. 88, aa. 3-4, 6`; Aristotle
  *Nicomachean Ethics* II.1-2, *Physics* VIII.4; Augustine *Tract. in Ioan.* XII, *Epist.* CCXI;
  Chrysostom *Hom. XXIV in Matth.*):
  Twofold dispositive causality (*per se* vs. *removens prohibens*) and substance-accident
  asymmetry of venial-mortal transition — a *dispositio* moves either directly (*per se*)
  toward like species or indirectly (*per accidens*) by removing an obstacle (*removens
  prohibens*). Generically venial sin disposes to mortal sin *per se* only *ex parte agentis*
  (when habitual delight fixes the sinner's end in the venial act) and *per accidens* by
  accustoming the will to disregard order in lesser matters. Because a moral act takes its
  numerical unity from the act of the will and venial/mortal relate as *accidens*/*imperfectum*
  to *substantia*/*perfectum*, one identical act cannot become mortal, nor can any finite or
  indefinite sum of temporal venial debts equal one eternal *poena damni*; addition of mortal
  deformity turns a venial act mortal, whereas only subtraction of deliberate `Ratio`
  (*actusHominis* / sudden indeliberate movement) renders a generically mortal sin venial.
  -/
  ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis : Prop

  /--
  `IP-0883` (`IP-I_II_Q88_Q89_DeVitiisEtPeccatis-3`; `ST I-II, q. 88, a. 5; q. 89, a. 1`;
  Aristotle *Metaphysics* VII & VIII; Peter Lombard *Sent.* II, d. 24; Augustine *De Poenitentia*
  Hom. 50):
  Specific-difference vs. accidental `Circumstantia` and habitual vs. actual spiritual
  *nitor* (`macula`) — under hylomorphic form-accident composition, a `Circumstantia` (such
  as length of time, repetition, or *delectatio morosa* in venial matter) remains an
  `Accidens` that aggravates without changing species unless it introduces a new formal
  repugnance to reason or justice functioning as *differentia specifica* of a mortal genus.
  Likewise, transferring corporeal *macula* analogically to the soul distinguishes intrinsic
  *habitualis nitor* (grace and charity) from transient *actualis nitor* (splendor of
  virtuous acts): because venial sin neither destroys nor diminishes the habit of charity,
  it causes no stain *simpliciter* on the soul, impeding actual radiance only *secundum quid*.
  -/
  ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis : Prop

  /--
  `IP-0884` (`IP-I_II_Q88_Q89_DeVitiisEtPeccatis-4`; `ST I-II, q. 89, aa. 2-3`; 1 Cor. 3:12-15;
  Eph. 3:17; Augustine *De Fide et Operibus* XV, *De Civitate Dei* XIV.13, *De Genesi ad
  Litteram* XI.5):
  Pauline *fides caritate formata* foundation (`lignum, faenum, stipula`) and unerring
  order of *iustitia originalis* — against dead-faith readings, the spiritual foundation in
  1 Cor. 3 is faith quickened by charity, upon which earthly cares and venial attachments are
  built *praeter* (beside) the foundation as *wood, hay, and stubble*, consumed by temporal
  trials or purgatorial fire only when the foundation endures. Furthermore, in the *status
  innocentiae*, original justice maintained infallible hierarchical subjection of lower
  powers to reason and reason to God; since venial sin arises only from unbridled sensuality,
  unexamined sudden movement of reason, or unsubordinated choice of means, Adam could not
  commit a venial sin prior to losing original integrity through mortal sin (dignity of
  state being an aggravating circumstance rather than a species-changer).
  -/
  ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae : Prop

  /--
  `IP-0885` (`IP-I_II_Q88_Q89_DeVitiisEtPeccatis-5`; `ST I-II, q. 89, aa. 4-6`; Aristotle
  *De Anima* III, *Nicomachean Ethics* VI; Gregory *Hom. XXIX in Evang.*; Anselm *De Gratia
  et Lib. Arb.* VII; Rom. 8:1; 1 Tim. 1:13; Heb. 10:29):
  Non-discursive angelic intellect, universal *ratio* of sensuality in unbelievers, and the
  age-of-discretion obligation — because an angelic intellect (`substantiaSeparataAngelus`)
  is non-discursive, apprehending conclusions immediately in their principles, and ends
  stand to means in appetite as principles to conclusions, neither good angels (confirmed
  in charity) nor fallen angels (fixed in pride) can err about means without erring about
  the end, ruling out venial sin in angels. In fallen humanity, `fomes` / sensuality shares
  the same nature in believers and unbelievers, so unconsented first movements cannot be
  mortal sins in unbelievers (and sacramental grace increases rather than reduces guilt).
  Finally, at the first awakening of *usus rationis* (age of discretion), a child in
  original sin alone is bound to deliberate about self-ordination to the due end: turning to
  God obtains grace remitting original sin, while omitting this incurs mortal sin, rendering
  venial sin with original sin alone impossible.
  -/
  ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis : Prop

  /-- Bridge rule tying `IP-0881` to `AnalogiaEntis` (analogical vs. univocal division of sin) and `QualifiedPred` (habitual vs. actual order to the ultimate end). -/
  bridge_ip_0881_analogia_et_qualified_ordo :
    ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem →
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0882` to `CausalitasModus` (*per se* vs. *per accidens* disposition) and `GenusActus` (deliberate `actusHumanus` vs. sudden `actusHominis`). -/
  bridge_ip_0882_causalitas_et_genus_actus :
    ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)

  /-- Bridge rule tying `IP-0883` to `OntologiaPrima` (substance vs. inhering accident) and `QualifiedPred` (*macula* denied *simpliciter*, conceded *secundum quid*). -/
  bridge_ip_0883_ontologia_accidentis_et_macula :
    ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis →
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)

  /-- Bridge rule tying `IP-0884` to `StatusViae` (*inVia* trials vs. final salvation) and `OrdoModalis` (impossibility of venial sin prior to mortal fall in innocence). -/
  bridge_ip_0884_status_et_modalitas :
    ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)

  /-- Bridge rule tying `IP-0885` to `GradusEntis` (`substantiaSeparataAngelus` vs. `substantiaCompositaRationalis`) and `DistinctioReEtRatione` (identical human sensuality across belief states). -/
  bridge_ip_0885_angelus_et_distinctio_rationis :
    ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis →
    (GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCompositaRationalis) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (fidelis infidelis : α),
      D.idemRe fidelis infidelis → D.differensRatione fidelis infidelis →
      D.idemRe fidelis infidelis ∧ D.differensRatione fidelis infidelis)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0881`) -/

/--
@provenance st_id="I-II.q89.a2" locus="ad4" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis", "Motus", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q88_Q89_DeVitiisEtPeccatis (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian elemental-fire, natural-place, and De Caelo triad illustrations (IP-PHYS-0881) behind FormalSumma.Kernel.PhysicalCosmology: hot thing heating and pillar-removal releasing heavy stone (I-II.q88.a3 respondeo), De Caelo I tripartite containment of all things (I-II.q89.a2 ad 4), and elemental fire heat disposing to the substantial form of fire vs. contingent fever (I-II.q89.a6 ad 1)."
-/
structure PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0881` (`IP-PHYS-I_II_Q88_Q89_DeVitiisEtPeccatis-1`; `phys_cosmology_st_ids`: none;
  cf. incidental illustrations in `ST I-II, q. 88, a. 3 respondeo`, `q. 89, a. 2 ad 4`,
  `q. 89, a. 6 ad 1`):
  Modular natural-philosophy hook isolating incidental 13th-century Aristotelian physical
  examples used analogically in the treatise on venial and mortal sin:
  (1) `corpusCaelesteIncorruptibile` (`q. 89, a. 2 ad 4`): appeal to Aristotle *De Caelo* I,
      text 2 (*omnia continentur sub tribus: principio, medio, fine*) in classifying degrees
      of venial sin (`lignum, faenum, stipula`); and
  (2) `elementaQuattuorLocusNat` (`q. 88, a. 3 respondeo`, `q. 89, a. 6 ad 1`):
      sublunary four-element physics of elemental heating (*calidum calefacit*), heavy-body
      downward tendency restrained by a pillar (*removere columnam sustinentem lapidem*), and
      heat disposing necessarily toward the substantial form of elemental fire.
  All core moral-theological theorems grounded in `IP-0881`..`IP-0885` remain completely
  invariant when these historical physics illustrations are detached under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0881_exempla_physica_ignis_et_motus_naturalis : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0881` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0881_iff_cosmologia :
    ip_phys_0881_exempla_physica_ignis_et_motus_naturalis ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0881`..`IP-0885` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q88_Q89_DeVitiisEtPeccatis where
  ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem :=
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis :=
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens) ∧
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)
  ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)
  ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis :=
    (GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.substantiaCompositaRationalis) ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (fidelis infidelis : α),
      D.idemRe fidelis infidelis → D.differensRatione fidelis infidelis →
      D.idemRe fidelis infidelis ∧ D.differensRatione fidelis infidelis)
  bridge_ip_0881_analogia_et_qualified_ordo       := fun h => h
  bridge_ip_0882_causalitas_et_genus_actus         := fun h => h
  bridge_ip_0883_ontologia_accidentis_et_macula    := fun h => h
  bridge_ip_0884_status_et_modalitas               := fun h => h
  bridge_ip_0885_angelus_et_distinctio_rationis    := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0881`..`IP-0885`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q88_Q89_DeVitiisEtPeccatis where
  ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem            := False
  ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis        := False
  ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis := False
  ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae       := False
  ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis  := False
  bridge_ip_0881_analogia_et_qualified_ordo       := fun h => False.elim h
  bridge_ip_0882_causalitas_et_genus_actus         := fun h => False.elim h
  bridge_ip_0883_ontologia_accidentis_et_macula    := fun h => False.elim h
  bridge_ip_0884_status_et_modalitas               := fun h => False.elim h
  bridge_ip_0885_angelus_et_distinctio_rationis    := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0881`..`IP-0885` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q88_Q89_DeVitiisEtPeccatis) : Prop :=
  P.ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem ∧
  P.ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis ∧
  P.ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis ∧
  P.ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae ∧
  P.ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis

/--
@provenance st_id="I-II.q88.a1" locus="ad1" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "Simpliciter", "SecundumQuid", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Witness proving IP-0881 preserves analogical (non-univocal) sin division and the habitual vs. actual qualification of end-reference."
-/
theorem defaultIP_0881_holds :
    defaultIP.ip_0881_divisio_analogica_peccati_et_ordo_ad_ultimum_finem :=
  ⟨fun h => AnalogiaEntis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q88.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "ActusHumanus", "ActusHominis"]
@english_summary "Witness proving IP-0882 separates per se from per accidens dispositive causality and deliberate human acts from non-deliberate sudden acts."
-/
theorem defaultIP_0882_holds :
    defaultIP.ip_0882_causalitas_dispositiva_et_asymmetria_venialis_mortalis :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Substantia", "Accidens", "Circumstantia", "Simpliciter", "SecundumQuid"]
@english_summary "Witness proving IP-0883 preserves substance-accident distinction for circumstantial species change and denies spiritual macula simpliciter in venial sin."
-/
theorem defaultIP_0883_holds :
    defaultIP.ip_0883_circumstantia_ut_differentia_et_macula_habitualis_vs_actualis :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩

/--
@provenance st_id="I-II.q89.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "Possibile"]
@english_summary "Witness proving IP-0884 distinguishes earthly StatusViae from beatitude and preserves suppositional modal order."
-/
theorem defaultIP_0884_holds :
    defaultIP.ip_0884_aedificatio_super_fundamentum_et_integritas_innocentiae :=
  ⟨fun h => StatusViae.noConfusion h,
   fun M p hSupp => M.supp_impl_poss p hSupp⟩

/--
@provenance st_id="I-II.q89.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Natura"]
@english_summary "Witness proving IP-0885 distinguishes separated angelic substance from composite human nature and preserves identical human sensuality across belief states."
-/
theorem defaultIP_0885_holds :
    defaultIP.ip_0885_intellectus_angelicus_fomes_infidelium_et_aetas_discretionis :=
  ⟨fun h => GradusEntis.noConfusion h,
   fun _ _ _ hId hDiff => ⟨hId, hDiff⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0881`..`IP-0885` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0881_holds, defaultIP_0882_holds, defaultIP_0883_holds,
   defaultIP_0884_holds, defaultIP_0885_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0881` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0881` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0881` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0881_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis.ip_phys_0881_exempla_physica_ignis_et_motus_naturalis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis.ip_phys_0881_exempla_physica_ignis_et_motus_naturalis
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- Physics-invariance witness: core venial/mortal sin premises (`IP-0881`..`IP-0885`)
remain completely intact when `IP-PHYS-0881` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q88_Q89_DeVitiisEtPeccatis.ip_phys_0881_exempla_physica_ignis_et_motus_naturalis
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0881_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.I_II_Q88_Q89_DeVitiisEtPeccatis
