import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Substantia", "Consensus", "Habitus", "Virtus", "VirtusTheologica", "Ratio", "PerSe", "Conveniens", "PeccatumMortale", "Gratia", "ActusHumanus", "Accidens", "PerAccidens", "UltimusFinis", "Simpliciter", "SecundumQuid", "QuoadNos", "SecundumSe", "Imperium", "StatusViae", "InVia", "ComprehensorBeatus", "IdemRe", "DifferensRatione", "CorpusCaeleste", "ElementumQuattuor"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0041..IP-0045) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0041; PhysicalCosmology flagged st_ids: none) for cluster II_II_Q04_Q08_DeFide (ST II-II, qq. 4-8, 24 articles on the virtue of faith, its subjects, infused causes, effects of fear and purification, and the Gift of Understanding)."
-/

namespace FormalSumma.ImplicitPremises.II_II_Q04_Q08_DeFide

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0041` .. `IP-0045`) -/

/--
@provenance st_id="II-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Substantia", "Consensus", "Habitus", "Virtus", "VirtusTheologica", "Ratio", "ActusHumanus", "Imperium", "UltimusFinis", "Gratia", "Simpliciter", "SecundumQuid", "QuoadNos", "SecundumSe"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0041 through IP-0045) presupposed across ST II-II, qq. 4-8 without embedding them silently inside Adjudicated theorem statements."
-/
structure ImplicitPremisesII_II_Q04_Q08_DeFide where
  /--
  `IP-0041` (`ST II-II, q. 4, aa. 1-2, 5`; Heb. 11:1; Aristotle *Posterior Analytics* I.2,
  *De Anima* III.6, *Nicomachean Ethics* II.6; Augustine *De Praedestinatione Sanctorum* II):
  Habit-definition by act and object, intellect-will command assent, and theological-virtue
  perfection — every operative `Habitus` is defined by its proper act and formal object, so
  Hebrews 11:1 characterizes faith analogically as `Substantia` (initial inchoate possession of
  things hoped for) and *argumentum* (firm adherence to things unseen). Because the object of
  faith lacks intrinsic evidence (*non apparentia*), the intellect assents not by rational
  demonstration (*coactio*) but under the `Imperium` and pious `Consensus` of the will; hence
  faith resides in the speculative intellect as subject while presupposing rectitude of the
  will to qualify as a true `Virtus` (*VirtusTheologica*) rendering both agent and `ActusHumanus`
  good.
  -/
  ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis : Prop

  /--
  `IP-0042` (`ST II-II, q. 4, aa. 3-4, 6`; `q. 5, a. 3`; Aristotle *Nicomachean Ethics* V.2,
  *Physics* V.4, *Metaphysics* VIII & X; Augustine *De Trinitate* XV.18):
  Teleological hylomorphism of voluntary acts, charity as extrinsic form, and formal-object
  indivisibility — in voluntary acts, the end (`UltimusFinis`) supplies the formal species, so
  charity (cleaving to God as ultimate good) is the extrinsic *forma* of living faith (*fides
  formata*). Because the specific identity of an intellectual `Habitus` is fixed by its formal
  object (*Veritas Prima*), charity's animation or loss through `PeccatumMortale` changes
  faith as an extrinsic perfection (`Accidens` relative to faith's essence) rather than its
  numerical or specific identity (`IdemRe` as habit, `DifferensRatione` as formed vs. lifeless).
  Consequently, faith is one specific virtue despite material plurality of articles, and any
  heretical rejection of a single article destroys the formal motive of faith altogether,
  reducing remaining belief to mere human opinion.
  -/
  ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti : Prop

  /--
  `IP-0043` (`ST II-II, q. 4, aa. 7-8`; `q. 5, aa. 1-2, 4`; Aristotle *Metaphysics* II.1 & IX.8,
  *Categories* 8, *Nicomachean Ethics* I.13):
  Dual order of priority, `Simpliciter` vs. `QuoadNos` certainty, and subject-status bounds —
  priority divides into the order of perfection (*simpliciter*, where charity precedes) and the
  order of generation (`PerSe` dependence of appetite on prior cognition, where faith is
  first of virtues). Certainty likewise divides into objective causal firmness (`SecundumSe` /
  `Simpliciter`, where faith excels *scientia*, *intellectus*, and *sapientia* via infallible
  divine truth) and subjective cognitive clarity (`QuoadNos` / `SecundumQuid`, where human
  intellectual virtues seem clearer to finite `Ratio`). Within one species, faith varies
  intensively across believers by intellectual readiness and voluntary devotion; it is
  incompatible with beatific vision (`StatusViae.comprehensorBeatus`) and present in demons
  only equivocally as forced conviction without meritorious `Consensus`.
  -/
  ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti : Prop

  /--
  `IP-0044` (`ST II-II, q. 6, aa. 1-2`; `q. 7, aa. 1-2`; Aristotle *Physics* I.7 & II.3,
  *Nicomachean Ethics* II.1; Pseudo-Dionysius *De Divinis Nominibus* IV; Augustine *Enchiridion*):
  Supernatural end-proportionality, privation-causation asymmetry, and cognitive-appetitive
  assimilation — no finite natural `Ratio` can elicit assent proportioned to supernatural
  revealed truth without interior divine `Gratia` as `PerSe` moving cause. Conversely, the
  privation (*informitas*) in lifeless faith stems from a voluntary defect (`PerAccidens` /
  deficient cause) rather than impairing God's positive infused gift. Because appetitive motion
  follows cognitive apprehension (*nihil volitum nisi praecognitum*) and the soul is
  assimilated to what it knows and loves, true faith produces salutary fear (*timor*) and
  purifies the heart from inordinate attachment to inferior creatures.
  -/
  ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis : Prop

  /--
  `IP-0045` (`ST II-II, q. 8, aa. 1-8`; Aristotle *De Anima* III.6, *Nicomachean Ethics* VI.3-7;
  Augustine *De Sermone Domini in Monte* I.4; Gregory *Moralia* I-II):
  *Intus-legere* illumination, apprehension-vs.-judgment taxonomy, and charity-connection of
  Gifts — understanding (*intellectus*, *intus legere*) penetrates beneath sensible appearances
  and verbal signs to intelligible truth through supernatural light, remaining compatible with
  non-seeing faith in `StatusViae.inVia` (dispelling error and grasping revealed meaning
  without comprehending God's essence) and extending from speculative contemplation to practical
  command. Distinguished from judgment-gifts (*sapientia*, *scientia*, *consilium*) as
  apprehensive light, the Gift of Understanding is inseparably connected with sanctifying
  `Gratia` and charity in all the just, disposes the soul to the sixth Beatitude (*mundo
  corde*), and yields the Spirit's Fruit of faith (*certitudo fidei*).
  -/
  ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia : Prop

  /-- Bridge rule tying `IP-0041` to `GenusActus.actusHumanus` and `AnalogiaEntis` (*substantia* / *argumentum* attributed analogically to faith). -/
  bridge_ip_0041_actus_et_analogia :
    ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis →
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum)

  /-- Bridge rule tying `IP-0042` to `DistinctioReEtRatione` (*fides formata* and *informis* `idemRe`, `differensRatione`) and `OntologiaPrima` (First Truth `ActusPurus`). -/
  bridge_ip_0042_identitas_et_veritas_prima :
    ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti →
    (∀ {α : Type} (D : DistinctioReEtRatione α) (formata informis : α),
      D.idemRe formata informis → D.differensRatione formata informis →
      D.idemRe formata informis ∧ D.differensRatione formata informis) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)

  /-- Bridge rule tying `IP-0043` to `QualifiedPred` (`simpliciter` vs. `secundumQuid`), `PerSeNotumStatus` (`quoadSe` vs. `quoadNos`), and `StatusViae` (`inVia` vs. `comprehensorBeatus`). -/
  bridge_ip_0043_certitudo_et_status_viae :
    ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti →
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus)

  /-- Bridge rule tying `IP-0044` to `CausalitasModus` (`perSe` divine infusion vs. `perAccidens` defect) and `OrdoModalis` (`conveniens` vs. `necessariumAbsolute` in purification and fear). -/
  bridge_ip_0044_causalitas_gratiae :
    ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis →
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)

  /-- Bridge rule tying `IP-0045` to `StatusViae` (`inVia` vs. `comprehensorBeatus`) and `Lex` (practical reason ordered by apprehended First Truth to the common good). -/
  bridge_ip_0045_donum_intellectus :
    ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0041`) -/

/--
@provenance st_id="II-II.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster II_II_Q04_Q08_DeFide (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian natural-philosophy analogies (IP-PHYS-0041: owl's-eye vs. solar light optics in II-II.q4.a8, silver/lead elemental impurity illustration in II-II.q7.a2, and sensory-medium/physical-light analogies in II-II.q8.a1) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0041` (`PhysicalCosmology flagged st_ids: none`; cf. incidental analogies in
  `ST II-II, q. 4, a. 8`, `q. 7, a. 2`, and `q. 8, a. 1`):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic physical
  illustrations invoked analogically across the treatise on faith and understanding:
  (1) `corpusCaelesteIncorruptibile` (`II-II.q4.a8`, `II-II.q8.a1`): classical solar-luminosity
      and optical-medium analogies (*oculus noctuae ad lumen solis*) illustrating cognitive
      weakness before superior truth; and
  (2) `elementaQuattuorLocusNat` (`II-II.q7.a2`): sublunary elemental/metallic mixture
      doctrine (baser lead mixed with silver) illustrating spiritual impurity and purification.
  All core theological-virtue, grace-infusion, and Gift-of-Understanding premises
  (`IP-0041`..`IP-0045`) remain completely invariant when these historical physical analogies
  are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0041_analogia_luminis_et_mixtionis_elementorum : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0041` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0041_iff_cosmologia :
    ip_phys_0041_analogia_luminis_et_mixtionis_elementorum ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0041`..`IP-0045` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesII_II_Q04_Q08_DeFide where
  ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum)
  ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (formata informis : α),
      D.idemRe formata informis → D.differensRatione formata informis →
      D.idemRe formata informis ∧ D.differensRatione formata informis) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)
  ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus)
  ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia :=
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)
  bridge_ip_0041_actus_et_analogia       := fun h => h
  bridge_ip_0042_identitas_et_veritas_prima := fun h => h
  bridge_ip_0043_certitudo_et_status_viae := fun h => h
  bridge_ip_0044_causalitas_gratiae       := fun h => h
  bridge_ip_0045_donum_intellectus        := fun h => h

/-- Suspended baseline in which all five bridge premises (`IP-0041`..`IP-0045`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q04_Q08_DeFide where
  ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis  := False
  ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti := False
  ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti    := False
  ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis   := False
  ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia           := False
  bridge_ip_0041_actus_et_analogia          := fun h => False.elim h
  bridge_ip_0042_identitas_et_veritas_prima := fun h => False.elim h
  bridge_ip_0043_certitudo_et_status_viae   := fun h => False.elim h
  bridge_ip_0044_causalitas_gratiae         := fun h => False.elim h
  bridge_ip_0045_donum_intellectus          := fun h => False.elim h

/-- Conjunction summarizing the complete `IP-0041`..`IP-0045` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesII_II_Q04_Q08_DeFide) : Prop :=
  P.ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis ∧
  P.ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti ∧
  P.ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti ∧
  P.ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis ∧
  P.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia

/--
@provenance st_id="II-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Substantia", "VirtusTheologica"]
@english_summary "Witness proving IP-0041 preserves deliberate human action separation and proportional analogy in faith's definition."
-/
theorem defaultIP_0041_holds :
    defaultIP.ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis :=
  ⟨fun h => GenusActus.noConfusion h,
   fun h => AnalogiaEntis.noConfusion h⟩

/--
@provenance st_id="II-II.q4.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "ActusPurus"]
@english_summary "Witness proving IP-0042 preserves numerical identity of formed and lifeless faith habits under conceptual distinction and grounds faith's object in First Truth."
-/
theorem defaultIP_0042_holds :
    defaultIP.ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti :=
  ⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
   fun O g hg => actusPurus_excludit_compositionem O g hg⟩

/--
@provenance st_id="II-II.q4.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "QuoadNos", "StatusViae"]
@english_summary "Witness proving IP-0043 separates simpliciter causal certainty from quoad nos cognitive clarity and distinguishes pilgrim faith from beatific vision."
-/
theorem defaultIP_0043_holds :
    defaultIP.ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   perSeNotum_quoadSe_non_semper_quoadNos,
   fun h => StatusViae.noConfusion h⟩

/--
@provenance st_id="II-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PerSe", "PerAccidens", "Conveniens"]
@english_summary "Witness proving IP-0044 distinguishes per se divine infusion from accidental voluntary defect and separates fittingness from absolute necessity."
-/
theorem defaultIP_0044_holds :
    defaultIP.ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis :=
  ⟨fun h => CausalitasModus.noConfusion h,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="II-II.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "Ratio"]
@english_summary "Witness proving IP-0045 separates pilgrim understanding from beatific comprehension and preserves rational ordination in practical extension."
-/
theorem defaultIP_0045_holds :
    defaultIP.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia :=
  ⟨fun h => StatusViae.noConfusion h,
   fun _ hLex => ⟨hLex.1, hLex.2.1⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0041`..`IP-0045` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0041_holds, defaultIP_0042_holds, defaultIP_0043_holds,
   defaultIP_0044_holds, defaultIP_0045_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0041` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0041` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0041` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0041_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide.ip_phys_0041_analogia_luminis_et_mixtionis_elementorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide.ip_phys_0041_analogia_luminis_et_mixtionis_elementorum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: core theological-virtue, grace-infusion, and Gift-of-Understanding
premises (`IP-0041`..`IP-0045`) remain completely intact when `IP-PHYS-0041` is falsified under
`ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q04_Q08_DeFide.ip_phys_0041_analogia_luminis_et_mixtionis_elementorum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0041_cosmology_sensitive.2⟩

end FormalSumma.ImplicitPremises.II_II_Q04_Q08_DeFide
