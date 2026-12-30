import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
Specification-only BlindB Lean 4 module for `ST I-II, qq. 6-10` (*De actibus humanis*:
voluntary and involuntary acts, circumstances, the will and its objects, what moves the will,
and the manner in which the will is moved).
Part: `I-II` | Authorship: `AUTHENTIC_ST` | Register: `S3_ACTION_LAW_VIRTUE` | Articles: 25.
Non-bijective Disputatio articles encoded explicitly: `I-II.q6.a8`, `I-II.q8.a1`, `I-II.q8.a3`.
Physics-isolated article parameterized over `PhysicalCosmology`: `I-II.q9.a5`.
-/
namespace FormalSumma.BlindB.I_II_Q06_Q10_DeActibusHumanis

open FormalSumma.Kernel

/-- Qualifying respects (`secundum quid`) separating Scholastic senses of `voluntarium` and `involuntarium`. -/
inductive RespectusVoluntarii where
  | ratioImperfecta
  | abstracteSineCircumstantia
  | quoadActumIgnoratum
  deriving DecidableEq, Repr

/-- The eight classical circumstances enumerated in `Ethics III` and harmonized with Cicero's sevenfold list. -/
inductive CircumstantiaSpecies where
  | quis
  | quid
  | circaQuid
  | ubi
  | quibusAuxiliis
  | cur
  | quomodo
  | quando
  deriving DecidableEq, Repr

/-- Structural relation of a circumstance to the act itself, its causes, or its effect (`ST I-II, q. 7, a. 3`). -/
inductive SedesCircumstantiae where
  | actusIpseMensura
  | actusIpseQualitas
  | causaFinalis
  | causaMaterialisObiectum
  | causaEfficiensPrincipalis
  | causaInstrumentalis
  | effectusActus
  deriving DecidableEq, Repr

/-- Twofold mode of moving the will: exercise (`exercitiumActus`) vs. specification (`specificatioActus`). -/
inductive ModusMotionisVoluntatis where
  | exercitiumActus
  | specificatioActus
  deriving DecidableEq, Repr

/-- Classification of Disputatio reply edges recorded in the packet's many-to-many map. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Source node (objection or sed contra) targeted by a reply or directly by the respondeo. -/
inductive NodusDisputationis where
  | obj (n : Nat)
  | sc  (n : Nat)
  deriving DecidableEq, Repr

/-- Explicit record of a Disputatio article's many-to-many reply graph. -/
structure DisputatioMap where
  numObj     : Nat
  numSc      : Nat
  numRes     : Nat
  resEdges   : List (Nat × List NodusDisputationis × ModusResponsionis)
  directResp : List NodusDisputationis
  deriving DecidableEq, Repr

/-- Exact non-bijective Disputatio graph for `I-II.q6.a8`: 3 OBJs, 1 SC, 0 RES, direct respondeo to OBJ 1-3. -/
def disputatio_I_II_q6_a8 : DisputatioMap :=
  { numObj     := 3
    numSc      := 1
    numRes     := 0
    resEdges   := []
    directResp := [.obj 1, .obj 2, .obj 3] }

/-- Exact non-bijective Disputatio graph for `I-II.q8.a1`: RES_2 spans OBJ_1, OBJ_2, and OBJ_3 alongside RES_1 and RES_3. -/
def disputatio_I_II_q8_a1 : DisputatioMap :=
  { numObj     := 3
    numSc      := 1
    numRes     := 3
    resEdges   := [ (1, [.obj 1], .refutedPremise)
                  , (2, [.obj 1, .obj 2, .obj 3], .refutedPremise)
                  , (3, [.obj 3], .refutedPremise) ]
    directResp := [] }

/-- Exact non-bijective Disputatio graph for `I-II.q8.a3`: 4 RES entries, with RES_4 qualifying SC_1. -/
def disputatio_I_II_q8_a3 : DisputatioMap :=
  { numObj     := 3
    numSc      := 1
    numRes     := 4
    resEdges   := [ (1, [.obj 1], .refutedPremise)
                  , (2, [.obj 2], .refutedPremise)
                  , (3, [.obj 3], .refutedPremise)
                  , (4, [.sc 1], .qualifiedSedContra) ]
    directResp := [] }

/-- Classifier mapping each `Ethics III` circumstance to its structural seat in `ST I-II, q. 7, a. 3`. -/
def sedesCircumstantiae : CircumstantiaSpecies → SedesCircumstantiae
  | .quando         => .actusIpseMensura
  | .ubi            => .actusIpseMensura
  | .quomodo        => .actusIpseQualitas
  | .cur            => .causaFinalis
  | .circaQuid      => .causaMaterialisObiectum
  | .quis           => .causaEfficiensPrincipalis
  | .quibusAuxiliis => .causaInstrumentalis
  | .quid           => .effectusActus

/-- Folding of `circaQuid` into `quid` reconciling Aristotle's eightfold list with Tully's sevenfold list. -/
def inIndiceTulliano : CircumstantiaSpecies → CircumstantiaSpecies
  | .circaQuid => .quid
  | s          => s

/-- Core domain signature over universe `U` encoding the primitives of `ST I-II, qq. 6-10`. -/
structure ActusHumanusDomain (U : Type) where
  ontologia                    : OntologiaPrima U
  ordoModalis                  : OrdoModalis
  regestum                     : RegestumLogicum
  statusViae                   : StatusViae
  genusActus                   : U → GenusActus
  naturaAgens                  : U → Natura U
  ratioAgendi                  : U → Ratio
  distinctioVoluntatis         : DistinctioReEtRatione Ratio
  causalitasMod                : U → U → CausalitasModus
  disputatioArticuli           : String → DisputatioMap
  -- Agents, faculties, entities
  homo                         : U → Prop
  animalBrutum                 : U → Prop
  estVoluntas                  : U → Prop
  estIntellectus               : U → Prop
  estAppetitusSensitivus       : U → Prop
  estCorpusCaeleste            : U → Prop
  estPrincipiumExterius        : U → U → Prop
  potentiaImmaterialis         : U → Prop
  ensCorporeum                 : U → Prop
  -- Acts and voluntary/involuntary predicates
  actusAgentis                 : U → U → Prop
  actusAgentisDeVoluntate      : U → U → Prop
  actusCircaObiectum           : U → U → U → Prop
  actusHumanusDeliberatus      : U → Prop
  actusVoluntatisElicitus      : U → Prop
  actusVoluntatisImperatus     : U → Prop
  exApprehensioneSensitiva     : U → Prop
  principiumIntrinsecum        : U → Prop
  cognitioFinisPerfecta        : U → Prop
  voluntarium                  : QualifiedPred U RespectusVoluntarii
  involuntarium                : QualifiedPred U RespectusVoluntarii
  voluntariumDirecte           : U → Prop
  voluntariumIndirecte         : U → Prop
  nonVoluntarium               : U → Prop
  augetVoluntarium             : U → Prop
  habetActumExteriorem         : U → Prop
  habetActumInteriorem         : U → Prop
  potestEtDebetAgere           : U → Prop
  patiturViolentiam            : U → Prop
  exViolentia                  : U → Prop
  exMetu                       : U → Prop
  exConcupiscentia             : U → Prop
  habetUsumRationis            : U → Prop
  ignorantiaConcomitans        : U → Prop
  ignorantiaConsequens         : U → Prop
  ignorantiaAntecedens         : U → Prop
  voluntariaIgnorantia         : U → Prop
  causaActusNonAliterFacturi   : U → Prop
  passioTollitTotaliterRationem : U → U → Prop
  vultActum                    : U → Prop
  actusContingens              : U → Prop
  -- Circumstances
  estCircumstantia             : U → U → Prop
  extraSubstantiamActus        : U → U → Prop
  attingitActum                : U → U → Prop
  ordinatAdBeatitudinem        : U → U → Prop
  mutatBonitatemVelMalitiam    : U → U → Prop
  afficitVoluntariumEtMeritum  : U → U → Prop
  theologusAttendit            : U → U → Prop
  speciesCircumstantiae        : U → CircumstantiaSpecies
  estPrincipaliorCircumstantia : CircumstantiaSpecies → CircumstantiaSpecies → Prop
  -- Will, goods, ends, means
  estActusVoluntatis           : U → Prop
  habetObiectum                : U → U → Prop
  bonumVerum                   : U → Prop
  bonumApparens                : U → Prop
  subRationeMaliPerSe          : U → U → Prop
  estFinis                     : U → Prop
  estMediumAdFinem             : U → Prop
  ordinaturAd                  : U → U → Prop
  voluntasPotentiaTenditAd     : U → Prop
  voluntasActusPropriusTenditAd : U → Prop
  electioTenditAd              : U → Prop
  voluntasInOrdineAdFinem      : U → Prop
  vultFinemSineMediis          : U → Prop
  vultMediumUtAdFinem          : U → Prop
  vultFinemPropterQuem         : U → Prop
  vultMediumPropterFinem       : U → U → Prop
  unoActuVult                  : U → U → Prop
  -- Motion of the will and necessity
  movetQuoad                   : U → U → ModusMotionisVoluntatis → Prop
  movetVoluntasIntellectum     : U → U → Prop
  movetPerSe                   : U → U → Prop
  movetPerAccidensExObiecto    : U → U → Prop
  medianteCorporeEtSensu       : U → U → Prop
  movetSeipsamSecundumIdem     : U → Prop
  inActuQuoadFinem             : U → U → Prop
  movetSeipsamQuoadExercitium  : U → U → U → Prop
  primumMotumVoluntatis        : U → Prop
  causaPrimaSuiPrimiActus      : U → Prop
  bonumUniversale              : U → Prop
  bonumUniversaleExOmniParte   : U → Prop
  bonumParticulare             : U → Prop
  clareVisum                   : U → Prop
  naturaliterTendit            : U → U → Prop
  sineViolentia                : U → Prop
  necessitatQuoad              : U → U → ModusMotionisVoluntatis → Prop
  siActumElicitNonContrarium   : U → U → Prop
  necessitatVoluntatem         : U → U → Prop
  conservatNaturamVoluntatis   : U → U → Prop

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Natura", "Simpliciter", "Ratio"]
@english_summary "In human acts there is voluntariness in the full sense, because their principle is intrinsic with perfect knowledge of the end and the proportion of means to end."
-/
def thesis_I_II_q6_a1 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∃ a : U, D.genusActus a = GenusActus.actusHumanus ∧
            D.voluntarium.simpliciter a ∧
            D.voluntariumDirecte a) ∧
  (∀ a : U, D.voluntariumDirecte a →
            D.principiumIntrinsecum a ∧ D.cognitioFinisPerfecta a) ∧
  (∀ a : U, D.principiumIntrinsecum a ∧ D.cognitioFinisPerfecta a →
            D.voluntarium.simpliciter a)

/--
@provenance st_id="I-II.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Ratio", "Natura"]
@english_summary "Irrational animals lack voluntariness simpliciter (perfect knowledge of the ratio of end) yet exhibit voluntariness secundum quid through imperfect sensory apprehension of the end."
-/
def thesis_I_II_q6_a2 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ b a : U, D.animalBrutum b → D.actusAgentis b a →
              ¬ D.voluntarium.simpliciter a ∧ ¬ D.cognitioFinisPerfecta a) ∧
  (∃ b a : U, D.animalBrutum b ∧ D.actusAgentis b a ∧
              D.exApprehensioneSensitiva a ∧
              D.voluntarium.secundumQuid RespectusVoluntarii.ratioImperfecta a)

/--
@provenance st_id="I-II.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Voluntariness can occur indirectly without any exterior or even interior act when an agent can and ought to act yet omits doing so; direct voluntariness requires an interior act of the will."
-/
def thesis_I_II_q6_a3 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∃ a : U, ¬ D.habetActumExteriorem a ∧ ¬ D.habetActumInteriorem a ∧
            D.potestEtDebetAgere a ∧ D.voluntariumIndirecte a) ∧
  (∀ a : U, D.voluntariumDirecte a → D.habetActumInteriorem a) ∧
  (∀ a : U, ¬ D.habetActumExteriorem a ∧ ¬ D.habetActumInteriorem a ∧
            ¬ D.potestEtDebetAgere a → ¬ D.voluntariumIndirecte a)

/--
@provenance st_id="I-II.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Imperium", "Natura", "Motus"]
@english_summary "Violence cannot be inflicted on the elicited act of the will since it proceeds from an intrinsic inclination, but violence can impede commanded exterior acts exercised through bodily powers."
-/
def thesis_I_II_q6_a4 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ a : U, D.actusVoluntatisElicitus a →
            ¬ D.patiturViolentiam a ∧
            ¬ D.ordoModalis.possibile (D.patiturViolentiam a)) ∧
  (∃ a : U, D.actusVoluntatisImperatus a ∧
            D.ordoModalis.possibile (D.patiturViolentiam a))

/--
@provenance st_id="I-II.q6.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Natura", "Simpliciter"]
@english_summary "Violence is directly opposed to the voluntary as an extrinsic force to which the sufferer contributes nothing, and therefore causes involuntariness simpliciter."
-/
def thesis_I_II_q6_a5 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ a : U, D.exViolentia a →
            D.involuntarium.simpliciter a ∧ ¬ D.voluntarium.simpliciter a) ∧
  (∀ a : U, D.exViolentia a → D.patiturViolentiam a) ∧
  (∃ a : U, D.exViolentia a)

/--
@provenance st_id="I-II.q6.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "SecundumSe"]
@english_summary "Acts done through fear are voluntary simpliciter here and now, because the will chooses the lesser evil in the present circumstance, and involuntary only secundum quid when considered abstractly."
-/
def thesis_I_II_q6_a6 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ a : U, D.exMetu a →
            ¬ D.exViolentia a ∧
            D.voluntarium.simpliciter a ∧
            ¬ D.involuntarium.simpliciter a ∧
            D.involuntarium.secundumQuid RespectusVoluntarii.abstracteSineCircumstantia a) ∧
  (∃ a : U, D.exMetu a)

/--
@provenance st_id="I-II.q6.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "Simpliciter", "Motus"]
@english_summary "Concupiscence does not cause involuntariness while reason remains, but rather inclines the will from within and renders the act more voluntary; if it wholly removes the use of reason, no human act remains."
-/
def thesis_I_II_q6_a7 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ a : U, D.exConcupiscentia a → D.habetUsumRationis a →
            ¬ D.involuntarium.simpliciter a ∧
            D.voluntarium.simpliciter a ∧
            D.augetVoluntarium a ∧
            ¬ D.involuntarium.secundumQuid RespectusVoluntarii.abstracteSineCircumstantia a) ∧
  (∀ a : U, D.exConcupiscentia a → ¬ D.habetUsumRationis a →
            D.genusActus a ≠ GenusActus.actusHumanus) ∧
  (∃ a : U, D.exConcupiscentia a ∧ D.habetUsumRationis a)

/--
@provenance st_id="I-II.q6.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "Ratio"]
@english_summary "Ignorance is threefold: concomitant causes non-voluntariness, consequent is itself voluntary and yields involuntariness only secundum quid, while antecedent non-voluntary ignorance causing the act produces involuntariness simpliciter. Non-bijective Disputatio: all 3 objections are answered directly in the respondeo with 0 separate replies."
-/
def thesis_I_II_q6_a8 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (D.disputatioArticuli "I-II.q6.a8" = disputatio_I_II_q6_a8) ∧
  (disputatio_I_II_q6_a8.numObj = 3 ∧
   disputatio_I_II_q6_a8.numSc = 1 ∧
   disputatio_I_II_q6_a8.numRes = 0 ∧
   disputatio_I_II_q6_a8.directResp = [.obj 1, .obj 2, .obj 3]) ∧
  (∀ a : U, D.ignorantiaConcomitans a →
            ¬ D.involuntarium.simpliciter a ∧ D.nonVoluntarium a) ∧
  (∀ a : U, D.ignorantiaConsequens a →
            D.voluntariaIgnorantia a ∧
            ¬ D.involuntarium.simpliciter a ∧
            D.involuntarium.secundumQuid RespectusVoluntarii.quoadActumIgnoratum a) ∧
  (∀ a : U, D.ignorantiaAntecedens a →
            ¬ D.voluntariaIgnorantia a →
            D.causaActusNonAliterFacturi a →
            D.involuntarium.simpliciter a ∧ ¬ D.voluntarium.simpliciter a) ∧
  (∃ a : U, D.ignorantiaConcomitans a) ∧
  (∃ a : U, D.ignorantiaConsequens a) ∧
  (∃ a : U, D.ignorantiaAntecedens a ∧ ¬ D.voluntariaIgnorantia a ∧ D.causaActusNonAliterFacturi a)

/--
@provenance st_id="I-II.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Substantia", "Ens", "SecundumQuid"]
@english_summary "A circumstance is an accident of a human act: lying outside the substance of the act yet touching and modifying it."
-/
def thesis_I_II_q7_a1 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ c a : U, D.estCircumstantia c a →
              D.extraSubstantiamActus c a ∧
              D.attingitActum c a ∧
              D.ontologia.gradus c = GradusEntis.accidensInhaerens) ∧
  (∃ c a : U, D.estCircumstantia c a)

/--
@provenance st_id="I-II.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Beatitudo", "Voluntarium", "Ratio"]
@english_summary "Theologians must attend to circumstances of human acts for three reasons: order to beatitude, moral goodness or malice, and voluntariness affecting merit or demerit."
-/
def thesis_I_II_q7_a2 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ c a : U, D.estCircumstantia c a →
              D.genusActus a = GenusActus.actusHumanus →
              D.theologusAttendit c a) ∧
  (∃ c a : U, D.estCircumstantia c a ∧ D.ordinatAdBeatitudinem c a) ∧
  (∃ c a : U, D.estCircumstantia c a ∧ D.mutatBonitatemVelMalitiam c a) ∧
  (∃ c a : U, D.estCircumstantia c a ∧ D.afficitVoluntariumEtMeritum c a)

/--
@provenance st_id="I-II.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "Accidens", "Conveniens"]
@english_summary "The circumstances listed in Ethics III properly classify every condition touching the act itself (when, where, how), its causes (why, about what, who, by what aids), or its effect (what), reconciling with Tully's sevenfold list."
-/
def thesis_I_II_q7_a3 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (sedesCircumstantiae .quando = .actusIpseMensura ∧
   sedesCircumstantiae .ubi = .actusIpseMensura ∧
   sedesCircumstantiae .quomodo = .actusIpseQualitas ∧
   sedesCircumstantiae .cur = .causaFinalis ∧
   sedesCircumstantiae .circaQuid = .causaMaterialisObiectum ∧
   sedesCircumstantiae .quis = .causaEfficiensPrincipalis ∧
   sedesCircumstantiae .quibusAuxiliis = .causaInstrumentalis ∧
   sedesCircumstantiae .quid = .effectusActus) ∧
  (inIndiceTulliano .circaQuid = inIndiceTulliano .quid) ∧
  (∀ c a : U, D.estCircumstantia c a →
              ∃ s : CircumstantiaSpecies, D.speciesCircumstantiae c = s)

/--
@provenance st_id="I-II.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Voluntarium", "Substantia", "Ratio"]
@english_summary "The most principal circumstances are 'why' (the final cause/motive) above all, and secondarily 'in what the act consists' (circa quid, touching the object/substance of the act)."
-/
def thesis_I_II_q7_a4 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ s : CircumstantiaSpecies, ¬ D.estPrincipaliorCircumstantia s s) ∧
  (∀ s : CircumstantiaSpecies, s ≠ .cur →
    D.estPrincipaliorCircumstantia .cur s) ∧
  (∀ s : CircumstantiaSpecies, s ≠ .cur → s ≠ .circaQuid →
    D.estPrincipaliorCircumstantia .circaQuid s)

/--
@provenance st_id="I-II.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "Conveniens", "PerSe", "PerAccidens"]
@english_summary "The will as rational appetite tends only toward what is truly good or apprehended as good, never toward evil per se. Non-bijective Disputatio: RES_2 refutes OBJ_1, OBJ_2, and OBJ_3 together alongside RES_1->OBJ_1 and RES_3->OBJ_3."
-/
def thesis_I_II_q8_a1 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (D.disputatioArticuli "I-II.q8.a1" = disputatio_I_II_q8_a1) ∧
  ((1, [.obj 1], .refutedPremise) ∈ disputatio_I_II_q8_a1.resEdges ∧
   (2, [.obj 1, .obj 2, .obj 3], .refutedPremise) ∈ disputatio_I_II_q8_a1.resEdges ∧
   (3, [.obj 3], .refutedPremise) ∈ disputatio_I_II_q8_a1.resEdges) ∧
  (∀ a o : U, D.estActusVoluntatis a → D.habetObiectum a o →
              (D.bonumVerum o ∨ D.bonumApparens o) ∧ ¬ D.subRationeMaliPerSe a o) ∧
  (∃ a o : U, D.estActusVoluntatis a ∧ D.habetObiectum a o)

/--
@provenance st_id="I-II.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Voluntarium", "SecundumSe", "PerSe"]
@english_summary "As a power, the will extends to both end and means; as a distinct act, simple volition properly regards the end in itself while choice regards the means ordered to the end."
-/
def thesis_I_II_q8_a2 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ o : U, (D.estFinis o ∨ D.estMediumAdFinem o) → D.voluntasPotentiaTenditAd o) ∧
  (∀ o : U, D.voluntasActusPropriusTenditAd o → D.estFinis o) ∧
  (∀ o : U, D.electioTenditAd o →
            D.estMediumAdFinem o ∧ ∃ f : U, D.estFinis f ∧ D.ordinaturAd o f) ∧
  (∀ o : U, D.estMediumAdFinem o → D.voluntasInOrdineAdFinem o)

/--
@provenance st_id="I-II.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Voluntarium", "PerSe", "Ratio"]
@english_summary "The will can tend to the end alone without willing the means, cannot will means as means without willing the end, and when willing means for the sake of the end does so by one single act. Non-bijective Disputatio: 4 RES entries with RES_4 qualifying SC_1."
-/
def thesis_I_II_q8_a3 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (D.disputatioArticuli "I-II.q8.a3" = disputatio_I_II_q8_a3) ∧
  (disputatio_I_II_q8_a3.numRes = 4 ∧
   (4, [.sc 1], .qualifiedSedContra) ∈ disputatio_I_II_q8_a3.resEdges) ∧
  (∃ f : U, D.estFinis f ∧ D.vultFinemSineMediis f) ∧
  (∀ m : U, D.estMediumAdFinem m → D.vultMediumUtAdFinem m →
            ∃ f : U, D.estFinis f ∧ D.ordinaturAd m f ∧ D.vultFinemPropterQuem f) ∧
  (∀ f m : U, D.estFinis f → D.estMediumAdFinem m →
              D.ordinaturAd m f → D.vultMediumPropterFinem m f →
              D.unoActuVult m f)

/--
@provenance st_id="I-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Voluntarium", "Imperium"]
@english_summary "The intellect moves the will as to specification of the act by presenting the understood good as object, whereas the will moves the intellect and other powers as to the exercise of the act."
-/
def thesis_I_II_q9_a1 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w : U, D.estVoluntas w →
            ∃ i : U, D.estIntellectus i ∧
                     D.movetQuoad w i ModusMotionisVoluntatis.specificatioActus) ∧
  (∀ w i : U, D.estVoluntas w → D.estIntellectus i →
              ¬ D.movetQuoad w i ModusMotionisVoluntatis.exercitiumActus ∧
              D.movetVoluntasIntellectum w i)

/--
@provenance st_id="I-II.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "PerSe", "PerAccidens", "Conveniens", "Ratio"]
@english_summary "The sensitive appetite cannot move the will per se, yet can incline it per accidens on the part of the object by disposing the agent so that a particular good appears fitting."
-/
def thesis_I_II_q9_a2 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w s : U, D.estVoluntas w → D.estAppetitusSensitivus s →
              ¬ D.movetPerSe w s ∧
              ¬ D.movetQuoad w s ModusMotionisVoluntatis.exercitiumActus ∧
              D.ordoModalis.possibile (D.movetPerAccidensExObiecto w s))

/--
@provenance st_id="I-II.q9.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Voluntarium", "SecundumQuid", "Ratio"]
@english_summary "The will does not move itself in the same respect (act/potency), but insofar as it is in act by willing the end it moves itself to act regarding the means as to the exercise of the act."
-/
def thesis_I_II_q9_a3 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w : U, D.estVoluntas w → ¬ D.movetSeipsamSecundumIdem w) ∧
  (∀ w f m : U, D.estVoluntas w → D.estFinis f → D.estMediumAdFinem m →
                D.ordinaturAd m f → D.inActuQuoadFinem w f →
                D.ordoModalis.possibile (D.movetSeipsamQuoadExercitium w f m))

/--
@provenance st_id="I-II.q9.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Voluntarium", "Ens"]
@english_summary "Because the will reduces itself to act regarding means only by presupposing an act of willing the end, its initial movement as to exercise requires an exterior principle."
-/
def thesis_I_II_q9_a4 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w : U, D.estVoluntas w →
            D.primumMotumVoluntatis w →
            ¬ D.causaPrimaSuiPrimiActus w ∧
            ∃ p : U, D.estPrincipiumExterius p w ∧
                     D.movetQuoad w p ModusMotionisVoluntatis.exercitiumActus)

/--
@provenance st_id="I-II.q9.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorpusCaeleste", "Motus", "PerSe", "PerAccidens", "MateriaPrima"]
@english_summary "A heavenly body cannot move the immaterial will per se or quoad exercitium under any cosmology; even granting medieval celestial motion of bodies, any influence is strictly per accidens via corporeal/sensory organs and never necessitates the will."
-/
def thesis_I_II_q9_a5 {U : Type} (D : ActusHumanusDomain U) (C : PhysicalCosmology) : Prop :=
  (∀ w c : U, D.estVoluntas w → D.estCorpusCaeleste c →
              D.potentiaImmaterialis w ∧
              D.ensCorporeum c ∧
              ¬ D.movetPerSe w c ∧
              ¬ D.movetQuoad w c ModusMotionisVoluntatis.exercitiumActus ∧
              ¬ D.necessitatVoluntatem w c) ∧
  ((C.motusOrbiumCaelestium ∨ C.corpusCaelesteIncorruptibile) →
    ∀ w c : U, D.estVoluntas w → D.estCorpusCaeleste c →
      (D.movetPerAccidensExObiecto w c →
        D.medianteCorporeEtSensu w c ∧ ¬ D.necessitatVoluntatem w c))

/--
@provenance st_id="I-II.q9.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ens", "Natura", "BonumCommune", "Motus"]
@english_summary "As exterior principle moving the will from within as to exercise, God alone (pure act and universal good) moves the will, since only the creator of rational nature and the universal good can incline it interiorly without violence."
-/
def thesis_I_II_q9_a6 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w p : U, D.estVoluntas w → D.estPrincipiumExterius p w →
              D.movetQuoad w p ModusMotionisVoluntatis.exercitiumActus →
              D.ontologia.gradus p = GradusEntis.actusPurusDeus) ∧
  (∃ g : U, D.ontologia.gradus g = GradusEntis.actusPurusDeus ∧
            ∀ w : U, D.estVoluntas w →
              D.estPrincipiumExterius g w ∧
              D.movetQuoad w g ModusMotionisVoluntatis.exercitiumActus)

/--
@provenance st_id="I-II.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Beatitudo", "BonumCommune", "Voluntarium"]
@english_summary "The will is naturally moved toward the universal good and beatitude in general (and naturally fitting goods), providing the intrinsic first principle of deliberate willing without violence."
-/
def thesis_I_II_q10_a1 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w : U, D.estVoluntas w → ∃ u : U, D.bonumUniversale u ∧ D.naturaliterTendit w u) ∧
  (∀ w b : U, D.estVoluntas w → D.bonumUniversale b →
              D.naturaliterTendit w b ∧ D.sineViolentia b)

/--
@provenance st_id="I-II.q10.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Motus", "Conveniens", "Ratio", "SecundumSe"]
@english_summary "In this life no object moves the will of necessity quoad exercitium; quoad specificationem, a universal good without defect clearly seen moves the will with suppositional necessity, whereas a deficient particular good does not necessitate even specification."
-/
def thesis_I_II_q10_a2 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w o : U, D.estVoluntas w → D.statusViae = StatusViae.inVia →
              ¬ D.necessitatQuoad w o ModusMotionisVoluntatis.exercitiumActus) ∧
  (∀ w o : U, D.estVoluntas w → D.bonumUniversaleExOmniParte o → D.clareVisum o →
              D.necessitatQuoad w o ModusMotionisVoluntatis.specificatioActus ∧
              D.ordoModalis.necessariumExSuppositione (D.siActumElicitNonContrarium w o)) ∧
  (∀ w o : U, D.estVoluntas w → D.bonumParticulare o →
              ¬ D.necessitatQuoad w o ModusMotionisVoluntatis.specificatioActus)

/--
@provenance st_id="I-II.q10.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Voluntarium", "SecundumQuid"]
@english_summary "The lower sensitive appetite does not move the will of necessity whenever the use of reason remains; only if passion totally absorbs reason does deliberation cease and no human act remain."
-/
def thesis_I_II_q10_a3 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w s a : U, D.estVoluntas w → D.estAppetitusSensitivus s →
                D.actusAgentisDeVoluntate w a → D.habetUsumRationis a →
                ¬ D.necessitatVoluntatem w s) ∧
  (∀ w s a : U, D.estVoluntas w → D.estAppetitusSensitivus s →
                D.passioTollitTotaliterRationem s a →
                ¬ D.habetUsumRationis a ∧ D.genusActus a ≠ GenusActus.actusHumanus)

/--
@provenance st_id="I-II.q10.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Contingens", "Gratia", "Voluntarium", "Motus"]
@english_summary "Because divine providence preserves rather than destroys each thing's nature, God moves the human will without violence and without imposing absolute necessity upon contingent particular choices, preserving contingency and voluntariness."
-/
def thesis_I_II_q10_a4 {U : Type} (D : ActusHumanusDomain U) : Prop :=
  (∀ w g : U, D.estVoluntas w → D.ontologia.gradus g = GradusEntis.actusPurusDeus →
              D.conservatNaturamVoluntatis g w) ∧
  (∀ w g a o : U, D.estVoluntas w →
                  D.ontologia.gradus g = GradusEntis.actusPurusDeus →
                  D.movetQuoad w g ModusMotionisVoluntatis.exercitiumActus →
                  D.bonumParticulare o →
                  D.actusCircaObiectum w o a →
                  D.actusHumanusDeliberatus a →
                  ¬ D.patiturViolentiam a ∧
                  ¬ D.ordoModalis.necessariumAbsolute (D.vultActum a) ∧
                  D.actusContingens a ∧
                  D.voluntarium.simpliciter a)

/-- Complete BlindB specification bundling all 25 article theses for `I_II_Q06_Q10_DeActibusHumanis`, with physics invariance over `PhysicalCosmology`. -/
structure SpecI_II_Q06_Q10_DeActibusHumanis (U : Type) where
  domain      : ActusHumanusDomain U
  regestum_eq : domain.regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE
  q6_a1       : thesis_I_II_q6_a1 domain
  q6_a2       : thesis_I_II_q6_a2 domain
  q6_a3       : thesis_I_II_q6_a3 domain
  q6_a4       : thesis_I_II_q6_a4 domain
  q6_a5       : thesis_I_II_q6_a5 domain
  q6_a6       : thesis_I_II_q6_a6 domain
  q6_a7       : thesis_I_II_q6_a7 domain
  q6_a8       : thesis_I_II_q6_a8 domain
  q7_a1       : thesis_I_II_q7_a1 domain
  q7_a2       : thesis_I_II_q7_a2 domain
  q7_a3       : thesis_I_II_q7_a3 domain
  q7_a4       : thesis_I_II_q7_a4 domain
  q8_a1       : thesis_I_II_q8_a1 domain
  q8_a2       : thesis_I_II_q8_a2 domain
  q8_a3       : thesis_I_II_q8_a3 domain
  q9_a1       : thesis_I_II_q9_a1 domain
  q9_a2       : thesis_I_II_q9_a2 domain
  q9_a3       : thesis_I_II_q9_a3 domain
  q9_a4       : thesis_I_II_q9_a4 domain
  q9_a5       : ∀ (C : PhysicalCosmology), thesis_I_II_q9_a5 domain C
  q9_a6       : thesis_I_II_q9_a6 domain
  q10_a1      : thesis_I_II_q10_a1 domain
  q10_a2      : thesis_I_II_q10_a2 domain
  q10_a3      : thesis_I_II_q10_a3 domain
  q10_a4      : thesis_I_II_q10_a4 domain

end FormalSumma.BlindB.I_II_Q06_Q10_DeActibusHumanis
