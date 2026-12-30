import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
# BlindB Specification: `I_Q79_Q83_DeHomine`
- Corpus slice: Summa Theologiae, Prima Pars, qq. 79-83 (27 articles)
- Register: `S1_METAPHYSICS` | Authorship: `AUTHENTIC_ST`
- Non-bijective Disputatio article encoded explicitly: `I.q82.a5`
- Physics-invariance (`PhysicalCosmology`) article encoded explicitly: `I.q81.a3`
-/

namespace FormalSumma.BlindB.I_Q79_Q83_DeHomine

open FormalSumma.Kernel

/-- Ontological mode of a principle within the soul: essence, power, natural habit, or act. -/
inductive StatusInAnima where
  | essentiaAnimae
  | potentia
  | habitusNaturalis
  | actus
  deriving DecidableEq, Repr

/-- Respects distinguishing corruptive passivity from receptive perfection (`I.q79.a2`). -/
inductive RespectusPassivitatis where
  | cumAbiectioneAlterationis
  | receptionePerfectionisSineCorruptione
  deriving DecidableEq, Repr

/-- Respects distinguishing universal separated cause from participated soul-power (`I.q79.a4`). -/
inductive RespectusIntellectusAgentis where
  | causaUniversalisSeparataDeus
  | virtusParticipataInAnima
  deriving DecidableEq, Repr

/-- Respects distinguishing sensitive memory of past particulars from intellectual retention (`I.q79.a6`). -/
inductive RespectusMemoriae where
  | subRationePraeteritiParticulari
  | conservatioSpecierumIntelligibilium
  deriving DecidableEq, Repr

/-- Mode of rule exerted by reason over bodily organs vs. sensitive appetites (`I.q81.a3`). -/
inductive ModusPrincipatus where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Distinction between necessity of coercion and natural necessity of the ultimate end (`I.q82.a1`). -/
inductive ModusNecessitatis where
  | coactionis
  | naturalisFinis
  deriving DecidableEq, Repr

/-- Respects comparing intellect and will in eminence (`I.q82.a3`). -/
inductive RespectusEminentiae where
  | secundumSeEtObiectumUniversale
  | respectuReiSuperiorisUtDeus
  | respectuReiInferioris
  deriving DecidableEq, Repr

/-- Kind of moving causality between intellect and will (`I.q82.a4`). -/
inductive ModusCausalitatisMotus where
  | perModumFinisEtSpecificationis
  | perModumAgentisEtExercitii
  deriving DecidableEq, Repr

/-- Mode of judgment governing movement (`I.q83.a1`). -/
inductive ModoIudicii where
  | sineIudicioNatura
  | iudiciumNaturaleInstinctus
  | iudiciumRationisCollativum
  deriving DecidableEq, Repr

/-- Powers, habits, and acts examined across ST I, qq. 79-83. -/
inductive FaciesPotentiae where
  | intellectusPossibilis
  | intellectusAgens
  | memoriaIntellectiva
  | ratio
  | ratioSuperior
  | ratioInferior
  | intelligentia
  | intellectusSpeculativus
  | intellectusPracticus
  | synderesis
  | conscientia
  | appetitusSensitivus
  | sensualitas
  | concupiscibilis
  | irascibilis
  | voluntas
  | liberumArbitrium
  deriving DecidableEq, Repr

/-- Explicit objection index for non-bijective Disputatio article `I.q82.a5` (3 objections). -/
inductive Obj_I_q82_a5 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Explicit separate reply index for `I.q82.a5` (2 separate replies; `obj3` resolved directly in respondeo). -/
inductive Res_I_q82_a5 where
  | res1
  | res2
  deriving DecidableEq, Repr

/-- Disputatio reply taxonomy matching the corpus digest. -/
inductive StatusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Non-bijective Disputatio structure for `I.q82.a5`: 3 OBJ, 1 SC, 2 RES, with `OBJ_3` answered directly in respondeo. -/
structure Disputatio_I_q82_a5 where
  resMap      : Res_I_q82_a5 → Obj_I_q82_a5
  resStatus   : Res_I_q82_a5 → StatusResolutionis
  directResp  : Obj_I_q82_a5 → Prop
  map_res1    : resMap Res_I_q82_a5.res1 = Obj_I_q82_a5.obj1
  map_res2    : resMap Res_I_q82_a5.res2 = Obj_I_q82_a5.obj2
  status_res1 : resStatus Res_I_q82_a5.res1 = StatusResolutionis.distinguishedSecundumQuid
  status_res2 : resStatus Res_I_q82_a5.res2 = StatusResolutionis.refutedPremise
  direct_obj3 : directResp Obj_I_q82_a5.obj3
  no_direct_1 : ¬ directResp Obj_I_q82_a5.obj1
  no_direct_2 : ¬ directResp Obj_I_q82_a5.obj2
  non_surjective_res : ∃ o : Obj_I_q82_a5, ∀ r : Res_I_q82_a5, resMap r ≠ o
  all_resolved : ∀ o : Obj_I_q82_a5, (∃ r : Res_I_q82_a5, resMap r = o) ∨ directResp o

/-- Pure semantic signature for the De Homine treatise (`ST I, qq. 79-83`). -/
structure DeHomineSignature (U : Type) where
  ontologia                          : OntologiaPrima U
  ordoModalis                        : OrdoModalis
  distinctioPotentiarum              : DistinctioReEtRatione FaciesPotentiae
  estPotentiaDistincta               : FaciesPotentiae → FaciesPotentiae → Prop
  ratioPotentiae                     : FaciesPotentiae → Ratio
  essentiaAnimae                     : U → Essentia U
  naturaAnimae                       : U → Natura U
  estAnimaHumana                     : U → Prop
  estDeus                            : U → Prop
  estResIntelligibilisInPotentia     : U → Prop
  estPhantasma                       : U → Prop
  estSpeciesIntelligibilis           : U → Prop
  estFinisUltimus                    : U → Prop
  estBonumParticulare                : U → Prop
  necessarioConnexumBeatitudini      : U → Prop
  intellectusEstEssentia             : U → Prop
  statusInAnima                      : U → FaciesPotentiae → StatusInAnima
  passivitasIntellectus              : QualifiedPred U RespectusPassivitatis
  habetIntellectumAgentem            : U → Prop
  abstractioExPhantasmate            : U → U → U → Prop
  intellectusAgensIntrinsicus        : QualifiedPred U RespectusIntellectusAgentis
  intellectusAgensProprius           : U → U
  memoriaInIntellectu                : QualifiedPred U RespectusMemoriae
  concursusCumAppetituElicito        : U → Prop
  estVirtusAppetitivaTantum          : U → FaciesPotentiae → Prop
  principatusRationis                : U → ModusPrincipatus → Prop
  necessitasVoluntatis               : U → ModusNecessitatis → Prop
  vultExNecessitate                  : U → U → Prop
  eminentiaVoluntatisSupraIntellect  : QualifiedPred U RespectusEminentiae
  movetPotentiam                     : U → FaciesPotentiae → FaciesPotentiae → ModusCausalitatisMotus → Prop
  voluntasDividiturIrascConcup       : U → Prop
  disputatio_I_q82_a5                : Disputatio_I_q82_a5
  habetLiberumArbitrium              : U → Prop
  modusIudiciiActionis               : U → ModoIudicii
  genusActusElectionis               : U → GenusActus
  estAppetitivaLiberumArbitrium      : U → Prop
  estCognitivaLiberumArbitrium       : U → Prop
  praesupponitConsilium              : U → Prop

/-!
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "Potentia", "Essentia", "Esse", "ActusPurus"]
@english_summary "Only in God (actus purus) is intellect identical with essence; in the human soul the intellect is a power, not its essence."
-/
def thesis_I_q79_a1 {U : Type} (M : DeHomineSignature U) : Prop :=
  (∀ g : U, M.ontologia.gradus g = GradusEntis.actusPurusDeus →
    M.intellectusEstEssentia g) ∧
  (∀ x : U, M.estAnimaHumana x →
    ¬ M.intellectusEstEssentia x ∧
    M.statusInAnima x FaciesPotentiae.intellectusPossibilis = StatusInAnima.potentia)

/-!
@provenance st_id="I.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaPassiva", "Simpliciter", "SecundumQuid", "ActusPurus"]
@english_summary "The human intellect is not passive via corruptive alteration, but is a passive power secundum quid as receiving intelligible perfection without loss; God's intellect is not passive simpliciter."
-/
def thesis_I_q79_a2 {U : Type} (M : DeHomineSignature U) : Prop :=
  (∀ g : U, M.ontologia.gradus g = GradusEntis.actusPurusDeus →
    ¬ M.passivitasIntellectus.simpliciter g) ∧
  (∀ x : U, M.estAnimaHumana x →
    ¬ M.passivitasIntellectus.secundumQuid RespectusPassivitatis.cumAbiectioneAlterationis x ∧
    M.passivitasIntellectus.secundumQuid RespectusPassivitatis.receptionePerfectionisSineCorruptione x)

/-!
@provenance st_id="I.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "IntellectusPossibilis", "PotentiaActiva", "SpeciesIntelligibilis"]
@english_summary "Because material things are only potentially intelligible, an active intellect must be posited to abstract actually intelligible species from phantasms."
-/
def thesis_I_q79_a3 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    (∃ m : U, M.estResIntelligibilisInPotentia m) →
      M.habetIntellectumAgentem x ∧
      (∀ p : U, M.estPhantasma p →
        ∃ s : U, M.estSpeciesIntelligibilis s ∧ M.abstractioExPhantasmate x p s)

/-!
@provenance st_id="I.q79.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "Potentia", "SecundumQuid", "ActusPurus"]
@english_summary "Beyond God as universal separated illuminating cause, the active intellect is a participated power intrinsic to the human soul itself."
-/
def thesis_I_q79_a4 {U : Type} (M : DeHomineSignature U) : Prop :=
  (∀ d : U, M.estDeus d →
    M.intellectusAgensIntrinsicus.secundumQuid RespectusIntellectusAgentis.causaUniversalisSeparataDeus d) ∧
  (∀ x : U, M.estAnimaHumana x →
    M.intellectusAgensIntrinsicus.secundumQuid RespectusIntellectusAgentis.virtusParticipataInAnima x ∧
    M.statusInAnima x FaciesPotentiae.intellectusAgens = StatusInAnima.potentia)

/-!
@provenance st_id="I.q79.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "Natura", "Substantia", "PotentiaActiva"]
@english_summary "The active intellect is not numerically one in all human beings; it is multiplied according to the multiplication of human souls."
-/
def thesis_I_q79_a5 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x y : U, M.estAnimaHumana x → M.estAnimaHumana y → x ≠ y →
    M.intellectusAgensProprius x ≠ M.intellectusAgensProprius y

/-!
@provenance st_id="I.q79.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Memoria", "Intellectus", "SecundumQuid", "SpeciesIntelligibilis"]
@english_summary "Memory belongs to the intellect not as apprehending particular pastness in time, but as retaining intelligible species habitually."
-/
def thesis_I_q79_a6 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    ¬ M.memoriaInIntellectu.secundumQuid RespectusMemoriae.subRationePraeteritiParticulari x ∧
    M.memoriaInIntellectu.secundumQuid RespectusMemoriae.conservatioSpecierumIntelligibilium x

/-!
@provenance st_id="I.q79.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Memoria", "IntellectusPossibilis", "Potentia", "Ratio"]
@english_summary "Intellectual memory is not a power distinct from the possible intellect; receiving and conserving species belong to the same passive power."
-/
def thesis_I_q79_a7 {U : Type} (M : DeHomineSignature U) : Prop :=
  M.distinctioPotentiarum.idemRe FaciesPotentiae.memoriaIntellectiva FaciesPotentiae.intellectusPossibilis ∧
  M.distinctioPotentiarum.differensRatione FaciesPotentiae.memoriaIntellectiva FaciesPotentiae.intellectusPossibilis ∧
  ¬ M.estPotentiaDistincta FaciesPotentiae.memoriaIntellectiva FaciesPotentiae.intellectusPossibilis

/-!
@provenance st_id="I.q79.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Intellectus", "Motus", "Potentia"]
@english_summary "Reason and intellect in man are the same power, differing conceptually as discursive movement differs from simple apprehension."
-/
def thesis_I_q79_a8 {U : Type} (M : DeHomineSignature U) : Prop :=
  M.distinctioPotentiarum.idemRe FaciesPotentiae.ratio FaciesPotentiae.intellectusPossibilis ∧
  M.distinctioPotentiarum.differensRatione FaciesPotentiae.ratio FaciesPotentiae.intellectusPossibilis ∧
  M.ratioPotentiae FaciesPotentiae.ratio ≠ M.ratioPotentiae FaciesPotentiae.intellectusPossibilis

/-!
@provenance st_id="I.q79.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Potentia", "Habitus", "PerSe"]
@english_summary "Higher reason (regarding eternal things) and lower reason (regarding temporal things) are not distinct powers, differing only by acts and habits."
-/
def thesis_I_q79_a9 {U : Type} (M : DeHomineSignature U) : Prop :=
  M.distinctioPotentiarum.idemRe FaciesPotentiae.ratioSuperior FaciesPotentiae.ratioInferior ∧
  M.distinctioPotentiarum.differensRatione FaciesPotentiae.ratioSuperior FaciesPotentiae.ratioInferior ∧
  M.ratioPotentiae FaciesPotentiae.ratioSuperior ≠ M.ratioPotentiae FaciesPotentiae.ratioInferior

/-!
@provenance st_id="I.q79.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intelligentia", "Intellectus", "Actus", "Potentia"]
@english_summary "Intelligence designates the act of the intellect rather than a separate power distinct from the intellect itself."
-/
def thesis_I_q79_a10 {U : Type} (M : DeHomineSignature U) : Prop :=
  (∀ x : U, M.estAnimaHumana x →
    M.statusInAnima x FaciesPotentiae.intelligentia = StatusInAnima.actus ∧
    M.statusInAnima x FaciesPotentiae.intelligentia ≠ StatusInAnima.potentia) ∧
  ¬ M.estPotentiaDistincta FaciesPotentiae.intelligentia FaciesPotentiae.intellectusPossibilis

/-!
@provenance st_id="I.q79.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusSpeculativus", "IntellectusPracticus", "Potentia", "Ratio"]
@english_summary "Speculative and practical intellects are not distinct powers; ordering apprehended truth to operation is accidental to the object's formal ratio."
-/
def thesis_I_q79_a11 {U : Type} (M : DeHomineSignature U) : Prop :=
  M.distinctioPotentiarum.idemRe FaciesPotentiae.intellectusSpeculativus FaciesPotentiae.intellectusPracticus ∧
  M.distinctioPotentiarum.differensRatione FaciesPotentiae.intellectusSpeculativus FaciesPotentiae.intellectusPracticus ∧
  M.ratioPotentiae FaciesPotentiae.intellectusSpeculativus ≠ M.ratioPotentiae FaciesPotentiae.intellectusPracticus

/-!
@provenance st_id="I.q79.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Synderesis", "Habitus", "Potentia", "Natura"]
@english_summary "Synderesis is not a distinct power of the soul, but a natural habit of first practical principles."
-/
def thesis_I_q79_a12 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.statusInAnima x FaciesPotentiae.synderesis = StatusInAnima.habitusNaturalis ∧
    M.statusInAnima x FaciesPotentiae.synderesis ≠ StatusInAnima.potentia

/-!
@provenance st_id="I.q79.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conscientia", "Actus", "Habitus", "Potentia"]
@english_summary "Conscience is neither a power nor a habit, but an act applying knowledge to a particular deed."
-/
def thesis_I_q79_a13 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.statusInAnima x FaciesPotentiae.conscientia = StatusInAnima.actus ∧
    M.statusInAnima x FaciesPotentiae.conscientia ≠ StatusInAnima.potentia ∧
    M.statusInAnima x FaciesPotentiae.conscientia ≠ StatusInAnima.habitusNaturalis

/-!
@provenance st_id="I.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Appetitus", "Potentia", "Natura", "Forma"]
@english_summary "Beyond natural inclination and cognition, the soul requires elicited appetite as a special power following apprehended form."
-/
def thesis_I_q80_a1 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.concursusCumAppetituElicito x ∧
    M.statusInAnima x FaciesPotentiae.appetitusSensitivus = StatusInAnima.potentia ∧
    M.statusInAnima x FaciesPotentiae.voluntas = StatusInAnima.potentia

/-!
@provenance st_id="I.q80.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AppetitusSensitivus", "Voluntas", "Potentia", "Ratio"]
@english_summary "Sensitive appetite and intellectual appetite (will) are distinct powers because their objects differ formally via sensitive versus intellectual apprehension."
-/
def thesis_I_q80_a2 {U : Type} (M : DeHomineSignature U) : Prop :=
  ¬ M.distinctioPotentiarum.idemRe FaciesPotentiae.appetitusSensitivus FaciesPotentiae.voluntas ∧
  M.distinctioPotentiarum.differensRatione FaciesPotentiae.appetitusSensitivus FaciesPotentiae.voluntas ∧
  M.estPotentiaDistincta FaciesPotentiae.appetitusSensitivus FaciesPotentiae.voluntas

/-!
@provenance st_id="I.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Sensualitas", "AppetitusSensitivus", "Potentia"]
@english_summary "Sensuality strictly denotes only the sensitive appetitive power, not the sensitive cognitive powers."
-/
def thesis_I_q81_a1 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.estVirtusAppetitivaTantum x FaciesPotentiae.sensualitas ∧
    M.statusInAnima x FaciesPotentiae.sensualitas = StatusInAnima.potentia ∧
    M.distinctioPotentiarum.idemRe FaciesPotentiae.sensualitas FaciesPotentiae.appetitusSensitivus

/-!
@provenance st_id="I.q81.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Concupiscibilis", "Irascibilis", "AppetitusSensitivus", "Potentia"]
@english_summary "The sensitive appetite divides into concupiscible and irascible as genuinely distinct powers aimed respectively at simple sensible good and arduous sensible good."
-/
def thesis_I_q81_a2 {U : Type} (M : DeHomineSignature U) : Prop :=
  ¬ M.distinctioPotentiarum.idemRe FaciesPotentiae.concupiscibilis FaciesPotentiae.irascibilis ∧
  M.distinctioPotentiarum.differensRatione FaciesPotentiae.concupiscibilis FaciesPotentiae.irascibilis ∧
  M.estPotentiaDistincta FaciesPotentiae.concupiscibilis FaciesPotentiae.irascibilis ∧
  (∀ x : U, M.estAnimaHumana x →
    M.statusInAnima x FaciesPotentiae.concupiscibilis = StatusInAnima.potentia ∧
    M.statusInAnima x FaciesPotentiae.irascibilis = StatusInAnima.potentia)

/-!
@provenance st_id="I.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Irascibilis", "Concupiscibilis", "Ratio", "Imperium"]
@english_summary "The irascible and concupiscible appetites obey reason not by despotic rule, but by political and royal rule; this thesis is invariant across PhysicalCosmology instantiations."
-/
def thesis_I_q81_a3 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ (_ : PhysicalCosmology) (x : U), M.estAnimaHumana x →
    M.principatusRationis x ModusPrincipatus.politicusEtRegalis ∧
    ¬ M.principatusRationis x ModusPrincipatus.despoticus

/-!
@provenance st_id="I.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Beatitudo", "NecessariumExSuppositione", "Voluntarium"]
@english_summary "The will excludes necessity of coercion, yet adheres by natural necessity of the end to beatitude (the ultimate end)."
-/
def thesis_I_q82_a1 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    ¬ M.necessitasVoluntatis x ModusNecessitatis.coactionis ∧
    M.necessitasVoluntatis x ModusNecessitatis.naturalisFinis ∧
    (∀ f : U, M.estFinisUltimus f →
      M.vultExNecessitate x f ∧
      M.ordoModalis.necessariumExSuppositione (M.vultExNecessitate x f))

/-!
@provenance st_id="I.q82.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Beatitudo", "NecessariumAbsolute", "SecundumQuid"]
@english_summary "The will does not necessarily desire particular finite goods lacking necessary connection to beatitude."
-/
def thesis_I_q82_a2 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x b : U, M.estAnimaHumana x →
    M.estBonumParticulare b →
    ¬ M.necessarioConnexumBeatitudini b →
      ¬ M.vultExNecessitate x b ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.vultExNecessitate x b)

/-!
@provenance st_id="I.q82.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Simpliciter", "SecundumQuid"]
@english_summary "Considered simpliciter and regarding things below the soul, the intellect is higher than the will; considered secundum quid regarding God, love/will is higher than knowledge."
-/
def thesis_I_q82_a3 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid RespectusEminentiae.secundumSeEtObiectumUniversale x ∧
    ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid RespectusEminentiae.respectuReiInferioris x ∧
    M.eminentiaVoluntatisSupraIntellect.secundumQuid RespectusEminentiae.respectuReiSuperiorisUtDeus x

/-!
@provenance st_id="I.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Motus", "PerSe"]
@english_summary "The will moves the intellect by way of efficient exercise (per modum agentis), while the intellect moves the will by way of final specification (per modum finis)."
-/
def thesis_I_q82_a4 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.movetPotentiam x FaciesPotentiae.voluntas FaciesPotentiae.intellectusPossibilis
      ModusCausalitatisMotus.perModumAgentisEtExercitii ∧
    M.movetPotentiam x FaciesPotentiae.intellectusPossibilis FaciesPotentiae.voluntas
      ModusCausalitatisMotus.perModumFinisEtSpecificationis

/-!
@provenance st_id="I.q82.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Irascibilis", "Concupiscibilis", "SecundumQuid"]
@english_summary "The superior appetite (will) is not divided into irascible and concupiscible powers; non-bijective Disputatio maps RES_1->OBJ_1, RES_2->OBJ_2, and answers OBJ_3 directly in respondeo."
-/
def thesis_I_q82_a5 {U : Type} (M : DeHomineSignature U) : Prop :=
  (∀ x : U, M.estAnimaHumana x → ¬ M.voluntasDividiturIrascConcup x) ∧
  (∃ o : Obj_I_q82_a5, ∀ r : Res_I_q82_a5, M.disputatio_I_q82_a5.resMap r ≠ o) ∧
  M.disputatio_I_q82_a5.directResp Obj_I_q82_a5.obj3 ∧
  (∀ o : Obj_I_q82_a5,
    (∃ r : Res_I_q82_a5, M.disputatio_I_q82_a5.resMap r = o) ∨
    M.disputatio_I_q82_a5.directResp o)

/-!
@provenance st_id="I.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Ratio", "Consilium", "Electio"]
@english_summary "Man possesses free-will because he acts by collative rational judgment capable of choosing among contingent alternatives, not by necessity or mere instinct."
-/
def thesis_I_q83_a1 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.habetLiberumArbitrium x ∧
    M.modusIudiciiActionis x = ModoIudicii.iudiciumRationisCollativum ∧
    M.genusActusElectionis x = GenusActus.actusHumanus

/-!
@provenance st_id="I.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Potentia", "Habitus", "Actus"]
@english_summary "Free-will is a power of the soul, not merely an act (such as choice) nor a habit."
-/
def thesis_I_q83_a2 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.statusInAnima x FaciesPotentiae.liberumArbitrium = StatusInAnima.potentia ∧
    M.statusInAnima x FaciesPotentiae.liberumArbitrium ≠ StatusInAnima.habitusNaturalis ∧
    M.statusInAnima x FaciesPotentiae.liberumArbitrium ≠ StatusInAnima.actus

/-!
@provenance st_id="I.q83.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Appetitus", "Electio", "Consilium"]
@english_summary "Free-will is essentially an appetitive power whose proper act is choice (electio), while presupposing rational counsel (consilium)."
-/
def thesis_I_q83_a3 {U : Type} (M : DeHomineSignature U) : Prop :=
  ∀ x : U, M.estAnimaHumana x →
    M.estAppetitivaLiberumArbitrium x ∧
    ¬ M.estCognitivaLiberumArbitrium x ∧
    M.praesupponitConsilium x

/-!
@provenance st_id="I.q83.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Voluntas", "Potentia", "Ratio"]
@english_summary "Free-will and will are one and the same real power, differing conceptually as choosing means differs from simply willing the end."
-/
def thesis_I_q83_a4 {U : Type} (M : DeHomineSignature U) : Prop :=
  M.distinctioPotentiarum.idemRe FaciesPotentiae.liberumArbitrium FaciesPotentiae.voluntas ∧
  M.distinctioPotentiarum.differensRatione FaciesPotentiae.liberumArbitrium FaciesPotentiae.voluntas ∧
  M.ratioPotentiae FaciesPotentiae.liberumArbitrium ≠ M.ratioPotentiae FaciesPotentiae.voluntas

/-- Complete BlindB specification bundling all 27 theses of `ST I, qq. 79-83`. -/
structure SpecI_Q79_Q83_DeHomine (U : Type) extends DeHomineSignature U where
  h_I_q79_a1  : thesis_I_q79_a1  toDeHomineSignature
  h_I_q79_a2  : thesis_I_q79_a2  toDeHomineSignature
  h_I_q79_a3  : thesis_I_q79_a3  toDeHomineSignature
  h_I_q79_a4  : thesis_I_q79_a4  toDeHomineSignature
  h_I_q79_a5  : thesis_I_q79_a5  toDeHomineSignature
  h_I_q79_a6  : thesis_I_q79_a6  toDeHomineSignature
  h_I_q79_a7  : thesis_I_q79_a7  toDeHomineSignature
  h_I_q79_a8  : thesis_I_q79_a8  toDeHomineSignature
  h_I_q79_a9  : thesis_I_q79_a9  toDeHomineSignature
  h_I_q79_a10 : thesis_I_q79_a10 toDeHomineSignature
  h_I_q79_a11 : thesis_I_q79_a11 toDeHomineSignature
  h_I_q79_a12 : thesis_I_q79_a12 toDeHomineSignature
  h_I_q79_a13 : thesis_I_q79_a13 toDeHomineSignature
  h_I_q80_a1  : thesis_I_q80_a1  toDeHomineSignature
  h_I_q80_a2  : thesis_I_q80_a2  toDeHomineSignature
  h_I_q81_a1  : thesis_I_q81_a1  toDeHomineSignature
  h_I_q81_a2  : thesis_I_q81_a2  toDeHomineSignature
  h_I_q81_a3  : thesis_I_q81_a3  toDeHomineSignature
  h_I_q82_a1  : thesis_I_q82_a1  toDeHomineSignature
  h_I_q82_a2  : thesis_I_q82_a2  toDeHomineSignature
  h_I_q82_a3  : thesis_I_q82_a3  toDeHomineSignature
  h_I_q82_a4  : thesis_I_q82_a4  toDeHomineSignature
  h_I_q82_a5  : thesis_I_q82_a5  toDeHomineSignature
  h_I_q83_a1  : thesis_I_q83_a1  toDeHomineSignature
  h_I_q83_a2  : thesis_I_q83_a2  toDeHomineSignature
  h_I_q83_a3  : thesis_I_q83_a3  toDeHomineSignature
  h_I_q83_a4  : thesis_I_q83_a4  toDeHomineSignature

end FormalSumma.BlindB.I_Q79_Q83_DeHomine
