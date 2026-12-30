import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw

/-!
@provenance st_id="I-II.q71.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "Peccatum", "Habitus", "Natura", "Ratio", "ActusHumanus", "LexAeterna", "PeccatumMortale", "PeccatumVeniale", "Circumstantia", "Persona", "Intentio", "Voluntarium", "Iustitia"]
@english_summary "Pure specification-only BlindB Lean 4 module formalizing ST I-II qq. 71-73 (De vitiis et peccatis) across 25 articles, including explicit non-bijective Disputatio encodings for I-II.q72.a2 and I-II.q72.a4."
-/
namespace FormalSumma.BlindB.I_II_Q71_Q73_DeVitiisEtPeccatis

open FormalSumma.Kernel

/-- Respects for `contraNaturam` (`I-II.q71.a2`): rational human nature vs. lower sensitive nature. -/
inductive RespectusNaturae where
  | naturaRationalis
  | naturaSensitiva
  deriving DecidableEq, Repr

/-- Respects for comparing vice and vicious act (`I-II.q71.a3`): intensity of actual evil vs. permanence/proneness. -/
inductive RespectusPeioris where
  | intensioMalitiaeActus
  | permanentiaEtInclinatio
  deriving DecidableEq, Repr

/-- Respects for compatibility of sin and virtue (`I-II.q71.a4`): habit kind (`virtusAcquisita` vs. `virtusInfusa`). -/
inductive GenusVirtutis where
  | virtusAcquisita
  | virtusInfusa
  deriving DecidableEq, Repr

/-- The four Aristotelian causes examined for specific distinction of sins (`I-II.q72.a3`). -/
inductive GenusCausae where
  | causaMaterialis
  | causaFormalis
  | causaEfficiens
  | causaFinalis
  deriving DecidableEq, Repr

/-- Threefold order of human reason violated by sin (`I-II.q72.a4`). -/
inductive OrdoPeccati where
  | inDeum
  | inSeipsum
  | inProximum
  deriving DecidableEq, Repr

/-- Debt of punishment distinguishing mortal and venial sin (`I-II.q72.a5`). -/
inductive ReatusPoenae where
  | poenaAeterna
  | poenaTemporalis
  deriving DecidableEq, Repr

/-- Three stages of execution in the process of a sinful act (`I-II.q72.a7`). -/
inductive GradusProcessusPeccati where
  | cogitatioCordis
  | locutioOris
  | opusExterius
  deriving DecidableEq, Repr

/-- Deviation side from the mean of virtue (`I-II.q72.a8`). -/
inductive DeviatioAMedio where
  | superabundantia
  | defectus
  deriving DecidableEq, Repr

/-- Epistemic and volitional relation of resulting harm to a sinful act (`I-II.q73.a8`). -/
inductive RelatioNocumenti where
  | praevisumEtIntentum
  | praevisumNonIntentum
  | necPraevisumNecIntentum
  deriving DecidableEq, Repr

/-- Mode of origin for a sin relative to deliberation (`I-II.q73.a10`). -/
inductive ModusOriginisPeccati where
  | exDeliberationeMalitia
  | exInfirmitatePassione
  | exIgnorantia
  deriving DecidableEq, Repr

/-- Disputatio link status matching the packet map schema. -/
inductive StatusDisputatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Objection indices for the non-bijective article `I-II.q72.a2` (4 OBJ, 1 SC, 3 RES). -/
inductive ObjQ72A2 where
  | obj1
  | obj2
  | obj3
  | obj4
  deriving DecidableEq, Repr

/-- Reply indices for the non-bijective article `I-II.q72.a2` (3 RES). -/
inductive ResQ72A2 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Objection indices for the non-bijective article `I-II.q72.a4` (3 OBJ, 1 SC, 3 RES). -/
inductive ObjQ72A4 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Reply indices for the non-bijective article `I-II.q72.a4` (3 RES). -/
inductive ResQ72A4 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Unified semantic interface for `ST I-II, qq. 71-73` (*De vitiis et peccatis*). -/
structure SpecI_II_Q71_Q73_DeVitiisEtPeccatis (U : Type) where
  -- Lexicon-anchored wrappers and core ontological predicates
  essentiaDe             : U → Essentia U
  esseDe                 : U → Esse U
  naturaDe               : U → Natura U
  ratioPropria           : U → Ratio
  substantiaSubiectum    : U → Prop
  accidensInhaerens      : U → Prop
  genusActusDe           : U → GenusActus
  estVoluntarium         : U → Prop
  estIntentio            : U → U → Prop
  estMotus               : U → Prop
  estPossibile           : Prop → Prop

  -- Virtue, vice, habit, sin, and act classification
  estHabitus             : U → Prop
  estVirtus              : U → Prop
  genusVirtutis          : U → GenusVirtutis
  estVitium              : U → Prop
  estActus               : U → Prop
  estActusMalus          : U → Prop
  estActusVirtuosus      : U → Prop
  estActusInterior       : U → Prop
  estActusExterior       : U → Prop
  estActusVoluntatis     : U → Prop
  estActusPraecedens     : U → U → Prop
  estPeccatum            : U → Prop
  estPeccatumMortale     : U → Prop
  estPeccatumVeniale     : U → Prop
  estPeccatumCommissionis : U → Prop
  estPeccatumOmissionis  : U → Prop
  pertinetAdPeccatum     : U → U → Prop
  estIustitia            : U → Prop

  -- Opposition, nature, compatibility, and comparative predicates
  contrariatur           : U → U → Prop
  opponiturVirtuti       : U → U → CausalitasModus → Prop
  contraNaturam          : QualifiedPred U RespectusNaturae
  secundumNaturam        : RespectusNaturae → U → Prop
  peior                  : U → U → Prop
  peiorRespectu          : RespectusPeioris → U → U → Prop
  simulEssePotest        : U → U → Prop
  destruitStatim         : U → U → Prop
  actusVitiiEiusdem      : U → U → Prop

  -- Law, dictum/factum/concupitum, and eternal law
  lexAeterna             : Lex U
  contraLegemAeternam    : U → Prop
  deordinatioRationis    : U → Prop
  estDictum              : U → Prop
  estFactum              : U → Prop
  estConcupitum          : U → Prop
  estBonumCommutabile    : U → Prop
  estFinisUltimus        : U → Prop
  aversioAFineUltimo     : U → Prop
  conversioAdCommutabile : U → U → Prop

  -- Specific differentiation of sins (`q72`)
  obiectumFormale        : U → U → Prop
  differuntSpecie        : U → U → Prop
  distinctioReEtRatione  : DistinctioReEtRatione U
  estPeccatumSpirituale  : U → Prop
  estPeccatumCarnale     : U → Prop
  delectatioSpiritus     : U → Prop
  delectatioCarnis       : U → Prop
  causaPeccati           : GenusCausae → U → U → Prop
  diversificatSpeciem    : U → U → Prop
  peccatumContraOrd      : OrdoPeccati → U → Prop
  violatDirecteOrd       : OrdoPeccati → U → Prop
  reatusPeccati          : U → ReatusPoenae
  differentiaConstitutiva : U → U → Prop
  differentiaConsequens  : U → U → Prop
  ordinaturAdEundemFinem : U → U → Prop
  differuntMaterialiter  : U → U → Prop
  gradusProcessus        : U → GradusProcessusPeccati
  mediumVirtutis         : U → MediumVirtutis
  deviatio               : U → DeviatioAMedio
  circumstantiaDe        : U → Prop
  circumstantiaInPeccato : U → U → Prop
  inducitNovamDeformitatem : U → U → Prop
  transitInConditionemObiecti : U → U → Prop
  aggravatPeccatum       : U → U → Prop
  multiplicatDeformitatem : U → U → Prop
  mutatSpeciemInGraviorem : U → U → Prop

  -- Comparison and gravity of sins (`q73`)
  connexumCum            : U → U → Prop
  aequaliaGravitate      : U → U → Prop
  gravior                : U → U → Prop
  digniorBonum           : U → U → Prop
  virtusNobilior         : U → U → Prop
  ceterisParibus         : U → U → Prop
  maiorisCulpae          : U → U → Prop
  maiorisInfamiae        : U → U → Prop
  modusOriginis          : U → ModusOriginisPeccati
  diminuitVoluntarium    : U → U → Prop
  augetVoluntarium       : U → U → Prop
  nocumentumExPeccato    : U → U → RelatioNocumenti → Prop
  sequiturPerSe          : U → U → Prop
  persona                : U → Prop
  personaInQuam          : U → U → Prop
  personaPeccans         : U → U → Prop
  digniorPersona         : U → U → Prop
  vinculumProximitatis   : U → U → Prop
  inducitScandalum       : U → Prop
  maiorObligatioStatus   : U → U → Prop
  maiorGratitudoDebita   : U → U → Prop

  -- Explicit non-bijective Disputatio structures for `I-II.q72.a2` and `I-II.q72.a4`
  resQ72A2Answers        : ResQ72A2 → ObjQ72A2 → StatusDisputatio → Prop
  directRespQ72A2        : ObjQ72A2 → Prop
  resQ72A4Answers        : ResQ72A4 → ObjQ72A4 → StatusDisputatio → Prop

/--
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Habitus", "Peccatum", "ActusMalus", "ActusVirtuosus"]
@english_summary "Vice is directly contrary to virtue as an evil habit opposed to a good habit perfecting a power to act according to reason, while sin denotes an inordinate evil act contrary to a virtuous act."
-/
def thesis_I_II_q71_a1 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ v b : U,
    S.estVitium v → S.estVirtus b → S.opponiturVirtuti v b CausalitasModus.perSe →
      S.estHabitus v ∧ S.estHabitus b ∧ S.contrariatur v b) ∧
  (∀ p : U, S.estPeccatum p → S.estActusMalus p ∧ ¬ (S.estActusVirtuosus p)) ∧
  (∀ v : U, S.estVitium v → ¬ (S.estVirtus v))

/--
@provenance st_id="I-II.q71.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Natura", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Vice is unqualifiedly (simpliciter) contrary to human rational nature, even though in a qualified respect (secundum quid, per RES_3->OBJ_3) it may agree with lower sensitive nature considered apart from reason."
-/
def thesis_I_II_q71_a2 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ v : U, S.estVitium v →
    S.contraNaturam.simpliciter v ∧
    S.contraNaturam.secundumQuid RespectusNaturae.naturaRationalis v) ∧
  (∀ b : U, S.estVirtus b → S.secundumNaturam RespectusNaturae.naturaRationalis b) ∧
  (∃ v : U, S.estVitium v ∧
    S.contraNaturam.simpliciter v ∧
    S.secundumNaturam RespectusNaturae.naturaSensitiva v)

/--
@provenance st_id="I-II.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Habitus", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Unqualifiedly (simpliciter) a vicious act is worse than a habit of vice because a habit stands midway between power and act and is ordered to act; yet secundum quid (RES_1->OBJ_1, RES_2->OBJ_2) the habit can be called worse in respect of permanence and proneness to evil acts."
-/
def thesis_I_II_q71_a3 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ v a : U, S.estVitium v → S.actusVitiiEiusdem a v →
    S.estHabitus v ∧ S.estActusMalus a ∧
    S.peior a v ∧
    S.peiorRespectu RespectusPeioris.intensioMalitiaeActus a v ∧
    S.peiorRespectu RespectusPeioris.permanentiaEtInclinatio v a

/--
@provenance st_id="I-II.q71.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Virtus", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Possibile"]
@english_summary "A single sinful act is compatible with acquired moral virtue because one act does not immediately destroy a habit (RES_3->OBJ_3 distinction); likewise venial sin coexists with infused virtue, whereas mortal sin destroys infused virtue immediately."
-/
def thesis_I_II_q71_a4 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ b s : U,
    S.estVirtus b → S.genusVirtutis b = GenusVirtutis.virtusAcquisita →
    S.estPeccatum s →
      S.estPossibile (S.simulEssePotest s b) ∧ ¬ (S.destruitStatim s b)) ∧
  (∀ b s : U,
    S.estVirtus b → S.genusVirtutis b = GenusVirtutis.virtusInfusa →
    S.estPeccatumVeniale s →
      S.estPossibile (S.simulEssePotest s b) ∧ ¬ (S.destruitStatim s b)) ∧
  (∀ b s : U,
    S.estVirtus b → S.genusVirtutis b = GenusVirtutis.virtusInfusa →
    S.estPeccatumMortale s →
      S.destruitStatim s b ∧ ¬ (S.simulEssePotest s b))

/--
@provenance st_id="I-II.q71.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "ActusHumanus", "Voluntarium", "PerSe", "PerAccidens"]
@english_summary "Every sin includes some voluntary act: sins of commission include a direct act, and sins of omission, even when lacking an exterior act, always involve either an interior act of the will or a preceding voluntary act acting as cause of the omission."
-/
def thesis_I_II_q71_a5 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ s : U, S.estPeccatumCommissionis s →
    ∃ a : U, S.pertinetAdPeccatum a s ∧ S.estActusVoluntatis a) ∧
  (∀ s : U, S.estPeccatumOmissionis s →
    ∃ a : U, S.pertinetAdPeccatum a s ∧ S.estActusVoluntatis a ∧
      (S.estActusInterior a ∨ ∃ p : U, S.estActusPraecedens p a ∧ S.estActusVoluntatis p)) ∧
  (∃ s : U, S.estPeccatumOmissionis s ∧
    ¬ (∃ e : U, S.pertinetAdPeccatum e s ∧ S.estActusExterior e))

/--
@provenance st_id="I-II.q71.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "LexAeterna", "ActusHumanus", "Ratio", "Voluntarium"]
@english_summary "Augustine's definition is fitting: sin is a voluntary human act in word, deed, or desire (dictum, factum, concupitum) contrary to the eternal law, which satisfies all conditions of genuine law."
-/
def thesis_I_II_q71_a6 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  estLexVera S.lexAeterna ∧
  (∀ p : U,
    S.estPeccatum p ↔
      (S.genusActusDe p = GenusActus.actusHumanus ∧
       S.estVoluntarium p ∧
       (S.estDictum p ∨ S.estFactum p ∨ S.estConcupitum p) ∧
       S.contraLegemAeternam p ∧
       S.deordinatioRationis p))

/--
@provenance st_id="I-II.q72.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "ActusHumanus", "Essentia", "Ratio"]
@english_summary "Sins differ in species according to their formal objects, since a sin is a voluntary act turning toward a mutable good under a specific formal ratio."
-/
def thesis_I_II_q72_a1 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ p₁ p₂ o₁ o₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.obiectumFormale p₁ o₁ → S.obiectumFormale p₂ o₂ →
    S.estBonumCommutabile o₁ → S.estBonumCommutabile o₂ →
      (S.differuntSpecie p₁ p₂ ↔ S.distinctioReEtRatione.differensRatione o₁ o₂)

/--
@provenance st_id="I-II.q72.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Ratio", "Essentia", "ActusHumanus"]
@english_summary "Spiritual and carnal sins are fittingly distinguished by whether the delectation/good constituting the formal object pertains to the spirit alone or to the flesh. Non-bijective Disputatio (4 OBJ, 1 SC, 3 RES): RES_1->OBJ_1, RES_2->OBJ_3, RES_3->OBJ_4 (REFUTED_PREMISE), while OBJ_2 is answered directly by the respondeo."
-/
def thesis_I_II_q72_a2 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p : U, S.estPeccatumSpirituale p →
    S.estPeccatum p ∧ S.delectatioSpiritus p ∧ ¬ (S.estPeccatumCarnale p)) ∧
  (∀ p : U, S.estPeccatumCarnale p →
    S.estPeccatum p ∧ S.delectatioCarnis p ∧ ¬ (S.estPeccatumSpirituale p)) ∧
  (∀ p₁ p₂ : U, S.estPeccatumSpirituale p₁ → S.estPeccatumCarnale p₂ →
    S.differuntSpecie p₁ p₂) ∧
  -- Explicit non-bijective Disputatio encoding: 4 OBJ, 3 RES, DirectResp:OBJ_2
  S.resQ72A2Answers ResQ72A2.res1 ObjQ72A2.obj1 StatusDisputatio.refutedPremise ∧
  S.resQ72A2Answers ResQ72A2.res2 ObjQ72A2.obj3 StatusDisputatio.refutedPremise ∧
  S.resQ72A2Answers ResQ72A2.res3 ObjQ72A2.obj4 StatusDisputatio.refutedPremise ∧
  S.directRespQ72A2 ObjQ72A2.obj2 ∧
  ¬ (∃ r : ResQ72A2, ∃ st : StatusDisputatio, S.resQ72A2Answers r ObjQ72A2.obj2 st)

/--
@provenance st_id="I-II.q72.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Intentio", "PerSe", "PerAccidens"]
@english_summary "Among the four causes, final and formal causes determine the specific nature of sin per se (because the end is the proper object of the will), whereas material and efficient causes do not per se diversify the species of sins."
-/
def thesis_I_II_q72_a3 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p₁ p₂ c₁ c₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.causaPeccati GenusCausae.causaFinalis c₁ p₁ →
    S.causaPeccati GenusCausae.causaFinalis c₂ p₂ →
    S.distinctioReEtRatione.differensRatione c₁ c₂ →
      S.differuntSpecie p₁ p₂) ∧
  (∀ p₁ p₂ c₁ c₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.causaPeccati GenusCausae.causaFormalis c₁ p₁ →
    S.causaPeccati GenusCausae.causaFormalis c₂ p₂ →
    S.distinctioReEtRatione.differensRatione c₁ c₂ →
      S.differuntSpecie p₁ p₂) ∧
  ¬ (∀ p₁ p₂ c₁ c₂ : U,
      S.estPeccatum p₁ → S.estPeccatum p₂ →
      (S.causaPeccati GenusCausae.causaMaterialis c₁ p₁ ∨
       S.causaPeccati GenusCausae.causaEfficiens c₁ p₁) →
      (S.causaPeccati GenusCausae.causaMaterialis c₂ p₂ ∨
       S.causaPeccati GenusCausae.causaEfficiens c₂ p₂) →
      S.distinctioReEtRatione.differensRatione c₁ c₂ →
        S.differuntSpecie p₁ p₂)

/--
@provenance st_id="I-II.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Ratio", "Persona", "Iustitia", "LexAeterna"]
@english_summary "Sin is fittingly divided into sin against God, against oneself, and against one's neighbor according to the threefold order of reason directly violated. Non-bijective Disputatio (3 OBJ, 1 SC, 3 RES): RES_1->OBJ_1,OBJ_2,OBJ_3 (REFUTED_PREMISE), RES_2->OBJ_2 (REFUTED_PREMISE), RES_3->OBJ_3 (REFUTED_PREMISE)."
-/
def thesis_I_II_q72_a4 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p : U, S.estPeccatum p →
    S.peccatumContraOrd OrdoPeccati.inDeum p ∨
    S.peccatumContraOrd OrdoPeccati.inSeipsum p ∨
    S.peccatumContraOrd OrdoPeccati.inProximum p) ∧
  (∀ p₁ p₂ : U, ∀ o₁ o₂ : OrdoPeccati,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.violatDirecteOrd o₁ p₁ → S.violatDirecteOrd o₂ p₂ → o₁ ≠ o₂ →
      S.differuntSpecie p₁ p₂) ∧
  -- Explicit non-bijective many-to-many Disputatio encoding: RES_1 hits all 3 OBJ; RES_2->OBJ_2; RES_3->OBJ_3
  S.resQ72A4Answers ResQ72A4.res1 ObjQ72A4.obj1 StatusDisputatio.refutedPremise ∧
  S.resQ72A4Answers ResQ72A4.res1 ObjQ72A4.obj2 StatusDisputatio.refutedPremise ∧
  S.resQ72A4Answers ResQ72A4.res1 ObjQ72A4.obj3 StatusDisputatio.refutedPremise ∧
  S.resQ72A4Answers ResQ72A4.res2 ObjQ72A4.obj2 StatusDisputatio.refutedPremise ∧
  S.resQ72A4Answers ResQ72A4.res3 ObjQ72A4.obj3 StatusDisputatio.refutedPremise ∧
  ¬ (∀ r₁ r₂ : ResQ72A4, ∀ o : ObjQ72A4,
      (∃ st₁ : StatusDisputatio, S.resQ72A4Answers r₁ o st₁) →
      (∃ st₂ : StatusDisputatio, S.resQ72A4Answers r₂ o st₂) →
        r₁ = r₂)

/--
@provenance st_id="I-II.q72.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Essentia", "PerSe"]
@english_summary "Mortal and venial sin differ primarily by their constitutive disorder toward the ultimate end (irreparable aversion vs. reparable disorder preserving the end), and only consequently by the debt of eternal vs. temporal punishment; debt of punishment alone is not the constitutive specific difference."
-/
def thesis_I_II_q72_a5 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ m : U, S.estPeccatumMortale m →
    S.aversioAFineUltimo m ∧ S.reatusPeccati m = ReatusPoenae.poenaAeterna) ∧
  (∀ v : U, S.estPeccatumVeniale v →
    ¬ (S.aversioAFineUltimo v) ∧ S.reatusPeccati v = ReatusPoenae.poenaTemporalis) ∧
  (∀ m v : U, S.estPeccatumMortale m → S.estPeccatumVeniale v →
    S.differentiaConstitutiva m v ∧ S.differentiaConsequens m v) ∧
  ¬ (∀ p₁ p₂ : U, S.estPeccatum p₁ → S.estPeccatum p₂ →
      S.reatusPeccati p₁ ≠ S.reatusPeccati p₂ →
        S.differentiaConstitutiva p₁ p₂ ∧ ¬ (S.differentiaConsequens p₁ p₂))

/--
@provenance st_id="I-II.q72.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "PerSe", "PerAccidens", "Intentio"]
@english_summary "Sins of commission and omission differ materially (positive act vs. negation) but do not necessarily differ specifically when ordered to the same moral end and opposed to the same precept."
-/
def thesis_I_II_q72_a6 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ c o : U, S.estPeccatumCommissionis c → S.estPeccatumOmissionis o →
    S.differuntMaterialiter c o) ∧
  (∃ c o : U, S.estPeccatumCommissionis c ∧ S.estPeccatumOmissionis o ∧
    S.ordinaturAdEundemFinem c o ∧ ¬ (S.differuntSpecie c o))

/--
@provenance st_id="I-II.q72.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Sins of thought, word, and deed do not constitute distinct complete species simpliciter when sharing the same formal object, but are fittingly divided secundum quid (RES_3->OBJ_3) according to the three progressive grades in the execution of one sinful act."
-/
def thesis_I_II_q72_a7 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p : U, S.estPeccatum p →
    S.gradusProcessus p = GradusProcessusPeccati.cogitatioCordis ∨
    S.gradusProcessus p = GradusProcessusPeccati.locutioOris ∨
    S.gradusProcessus p = GradusProcessusPeccati.opusExterius) ∧
  (∃ p₁ p₂ : U, ∃ o : U,
    S.estPeccatum p₁ ∧ S.estPeccatum p₂ ∧
    S.obiectumFormale p₁ o ∧ S.obiectumFormale p₂ o ∧
    S.gradusProcessus p₁ ≠ S.gradusProcessus p₂ ∧
    ¬ (S.differuntSpecie p₁ p₂))

/--
@provenance st_id="I-II.q72.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Virtus", "Ratio", "PerSe"]
@english_summary "Excess (superabundantia) and deficiency (defectus) deviate from the virtuous mean (medium rationis or medium rei) in contrary directions under distinct formal motives, and thus per se diversify the species of sins."
-/
def thesis_I_II_q72_a8 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ p₁ p₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.deviatio p₁ = DeviatioAMedio.superabundantia →
    S.deviatio p₂ = DeviatioAMedio.defectus →
    S.mediumVirtutis p₁ = S.mediumVirtutis p₂ →
      S.differuntSpecie p₁ p₂

/--
@provenance st_id="I-II.q72.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Peccatum", "Ratio", "Accidens"]
@english_summary "Different circumstances do not diversify the species of sin unless a circumstance introduces a new special deformity contrary to reason, thereby passing into the condition of the formal object."
-/
def thesis_I_II_q72_a9 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p₁ p₂ c : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.circumstantiaDe c → S.circumstantiaInPeccato c p₂ →
    S.inducitNovamDeformitatem c p₂ → S.transitInConditionemObiecti c p₂ →
      S.diversificatSpeciem p₁ p₂) ∧
  (∀ p₁ p₂ c : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.circumstantiaDe c → S.circumstantiaInPeccato c p₂ →
    S.ceterisParibus p₁ p₂ →
    ¬ (S.inducitNovamDeformitatem c p₂) →
      ¬ (S.diversificatSpeciem p₁ p₂))

/--
@provenance st_id="I-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Vitium", "Intentio", "Virtus"]
@english_summary "All sins and vices are not connected with one another, because unlike virtues unified under a single intention of the ultimate end according to reason, sins turn toward diverse and often mutually opposed mutable goods."
-/
def thesis_I_II_q73_a1 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ¬ (∀ p₁ p₂ : U, S.estPeccatum p₁ → S.estPeccatum p₂ → S.connexumCum p₁ p₂) ∧
  (∃ p₁ p₂ g₁ g₂ : U,
    S.estPeccatum p₁ ∧ S.estPeccatum p₂ ∧
    S.conversioAdCommutabile p₁ g₁ ∧ S.conversioAdCommutabile p₂ g₂ ∧
    S.contrariatur g₁ g₂ ∧ ¬ (S.connexumCum p₁ p₂))

/--
@provenance st_id="I-II.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Ratio", "Simpliciter"]
@english_summary "Rejecting the Stoic thesis, not all sins are equal: although mortal sins share aversion from the ultimate end, sins vary in degree of departure from the rectitude of reason and in their turning toward mutable goods."
-/
def thesis_I_II_q73_a2 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ¬ (∀ p₁ p₂ : U, S.estPeccatum p₁ → S.estPeccatum p₂ → S.aequaliaGravitate p₁ p₂) ∧
  (∃ p₁ p₂ : U, S.estPeccatum p₁ ∧ S.estPeccatum p₂ ∧ S.gravior p₁ p₂ ∧ ¬ (S.aequaliaGravitate p₁ p₂))

/--
@provenance st_id="I-II.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Ratio", "Essentia"]
@english_summary "The gravity of sins varies per se according to their formal objects: a sin against a higher good in the order to the ultimate end is graver than one against a lesser good."
-/
def thesis_I_II_q73_a3 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ p₁ p₂ o₁ o₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.obiectumFormale p₁ o₁ → S.obiectumFormale p₂ o₂ →
    S.ceterisParibus p₁ p₂ →
    S.digniorBonum o₁ o₂ →
      S.gravior p₁ p₂

/--
@provenance st_id="I-II.q73.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Virtus", "PerSe", "PerAccidens"]
@english_summary "Comparing sins directly (per se) opposed to virtues, the sin opposed to the more excellent virtue is graver, whereas indirect (per accidens) opposition does not preserve this ordering universally."
-/
def thesis_I_II_q73_a4 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p₁ p₂ b₁ b₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.estVirtus b₁ → S.estVirtus b₂ →
    S.opponiturVirtuti p₁ b₁ CausalitasModus.perSe →
    S.opponiturVirtuti p₂ b₂ CausalitasModus.perSe →
    S.ceterisParibus p₁ p₂ →
    S.virtusNobilior b₁ b₂ →
      S.gravior p₁ p₂) ∧
  ¬ (∀ p₁ p₂ b₁ b₂ : U,
      S.estPeccatum p₁ → S.estPeccatum p₂ →
      S.estVirtus b₁ → S.estVirtus b₂ →
      S.opponiturVirtuti p₁ b₁ CausalitasModus.perAccidens →
      S.opponiturVirtuti p₂ b₂ CausalitasModus.perAccidens →
      S.virtusNobilior b₁ b₂ →
        S.gravior p₁ p₂)

/--
@provenance st_id="I-II.q73.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Simpliciter", "Voluntarium"]
@english_summary "Spiritual sins carry greater guilt (maioris culpae) than carnal sins, other things being equal, even if carnal sins often carry greater outward infamy (maioris infamiae)."
-/
def thesis_I_II_q73_a5 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ sp ca : U,
    S.estPeccatumSpirituale sp → S.estPeccatumCarnale ca →
    S.ceterisParibus sp ca →
      S.maiorisCulpae sp ca ∧ S.gravior sp ca) ∧
  (∃ sp ca : U,
    S.estPeccatumSpirituale sp ∧ S.estPeccatumCarnale ca ∧
      S.maiorisInfamiae ca sp ∧ S.maiorisCulpae sp ca)

/--
@provenance st_id="I-II.q73.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Voluntarium", "Intentio"]
@english_summary "The gravity of a sin follows the strength of its proper cause, namely the will: sins from deliberate malice increase voluntariness and gravity, whereas sins from passion or ignorance that diminish voluntariness lessen guilt."
-/
def thesis_I_II_q73_a6 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p₁ p₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.modusOriginis p₁ = ModusOriginisPeccati.exDeliberationeMalitia →
    (S.modusOriginis p₂ = ModusOriginisPeccati.exInfirmitatePassione ∨
     S.modusOriginis p₂ = ModusOriginisPeccati.exIgnorantia) →
    S.ceterisParibus p₁ p₂ →
      S.gravior p₁ p₂) ∧
  (∀ c p : U, S.estPeccatum p → S.augetVoluntarium c p → S.aggravatPeccatum c p) ∧
  (∀ c p : U, S.estPeccatum p → S.diminuitVoluntarium c p → ¬ (S.aggravatPeccatum c p))

/--
@provenance st_id="I-II.q73.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Peccatum", "Accidens", "PerSe"]
@english_summary "A circumstance aggravates a sin either by shifting it into a graver species, by multiplying the deformity within the same species, or by intensifying the disorder relative to the principal condition."
-/
def thesis_I_II_q73_a7 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ c p : U,
    S.estPeccatum p → S.circumstantiaDe c → S.circumstantiaInPeccato c p →
    (S.mutatSpeciemInGraviorem c p ∨ S.multiplicatDeformitatem c p ∨ S.inducitNovamDeformitatem c p) →
      S.aggravatPeccatum c p

/--
@provenance st_id="I-II.q73.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Peccatum", "Intentio", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Harm aggravates sin directly when foreseen and intended, and also when foreseen though not intended; harm neither foreseen nor intended does not aggravate per se when incidental (per accidens), though it may aggravate secundum quid (RES_2->OBJ_2, RES_3->OBJ_3) when following per se from the act."
-/
def thesis_I_II_q73_a8 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p h : U, S.estPeccatum p →
    S.nocumentumExPeccato p h RelatioNocumenti.praevisumEtIntentum →
      S.aggravatPeccatum h p) ∧
  (∀ p h : U, S.estPeccatum p →
    S.nocumentumExPeccato p h RelatioNocumenti.praevisumNonIntentum →
      S.aggravatPeccatum h p) ∧
  (∀ p h : U, S.estPeccatum p →
    S.nocumentumExPeccato p h RelatioNocumenti.necPraevisumNecIntentum →
    ¬ (S.sequiturPerSe h p) →
      ¬ (S.aggravatPeccatum h p)) ∧
  (∀ p h : U, S.estPeccatum p →
    S.nocumentumExPeccato p h RelatioNocumenti.necPraevisumNecIntentum →
    S.sequiturPerSe h p →
      S.aggravatPeccatum h p)

/--
@provenance st_id="I-II.q73.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Peccatum", "Iustitia", "Ratio"]
@english_summary "Because the person sinned against functions as the object of the sin, greater dignity or closer bond (vinculum proximitatis) of the offended person aggravates the sin, other things being equal."
-/
def thesis_I_II_q73_a9 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  ∀ p₁ p₂ x₁ x₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.persona x₁ → S.persona x₂ →
    S.personaInQuam x₁ p₁ → S.personaInQuam x₂ p₂ →
    S.ceterisParibus p₁ p₂ →
    (S.digniorPersona x₁ x₂ ∨ S.vinculumProximitatis x₁ x₂) →
      S.gravior p₁ p₂

/--
@provenance st_id="I-II.q73.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Peccatum", "Voluntarium", "Simpliciter", "SecundumQuid"]
@english_summary "In deliberate sin, the excellence of the person sinning aggravates the sin through greater obligation of state, greater ingratitude, and greater scandal; in sins of sudden weakness/infirmity, excellence does not universally aggravate the sin."
-/
def thesis_I_II_q73_a10 {U : Type} (S : SpecI_II_Q71_Q73_DeVitiisEtPeccatis U) : Prop :=
  (∀ p₁ p₂ x₁ x₂ : U,
    S.estPeccatum p₁ → S.estPeccatum p₂ →
    S.persona x₁ → S.persona x₂ →
    S.personaPeccans x₁ p₁ → S.personaPeccans x₂ p₂ →
    S.modusOriginis p₁ = ModusOriginisPeccati.exDeliberationeMalitia →
    S.modusOriginis p₂ = ModusOriginisPeccati.exDeliberationeMalitia →
    S.ceterisParibus p₁ p₂ →
    S.digniorPersona x₁ x₂ →
    (S.maiorObligatioStatus x₁ x₂ ∨ S.maiorGratitudoDebita x₁ x₂ ∨ S.inducitScandalum p₁) →
      S.gravior p₁ p₂) ∧
  ¬ (∀ p₁ p₂ x₁ x₂ : U,
      S.estPeccatum p₁ → S.estPeccatum p₂ →
      S.persona x₁ → S.persona x₂ →
      S.personaPeccans x₁ p₁ → S.personaPeccans x₂ p₂ →
      S.modusOriginis p₁ = ModusOriginisPeccati.exInfirmitatePassione →
      S.modusOriginis p₂ = ModusOriginisPeccati.exInfirmitatePassione →
      S.digniorPersona x₁ x₂ →
        S.gravior p₁ p₂)

end FormalSumma.BlindB.I_II_Q71_Q73_DeVitiisEtPeccatis
