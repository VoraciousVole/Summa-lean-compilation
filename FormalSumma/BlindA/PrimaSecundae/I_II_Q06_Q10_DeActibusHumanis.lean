import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
Slice: `I_II_Q06_Q10_DeActibusHumanis`
Authorship: `AUTHENTIC_ST` | Register: `S3_ACTION_LAW_VIRTUE`
Pure specification-only BlindA Lean 4 module formalizing *Summa Theologiae*
Prima Secundae, Questions 6 through 10 (25 articles):
- Q. 6 (`I-II.q6.a1`..`a8`): *De voluntario et involuntario*
- Q. 7 (`I-II.q7.a1`..`a4`): *De circumstantiis humanorum actuum*
- Q. 8 (`I-II.q8.a1`..`a3`): *De voluntate, quorum sit*
- Q. 9 (`I-II.q9.a1`..`a6`): *De motivo voluntatis*
- Q. 10 (`I-II.q10.a1`..`a4`): *De modo quo voluntas movetur*

Non-bijective Disputatio structures explicitly encoded:
- `I-II.q6.a8` (0 separate replies; objections 1-3 discharged directly in the respondeo)
- `I-II.q8.a1` (3 replies where reply 2 refutes the common premise of objections 1, 2, and 3)
- `I-II.q8.a3` (4 replies where reply 4 qualifies sed contra 1)

Physics-invariance module (`PhysicalCosmology`) explicitly isolated in `I-II.q9.a5`.
-/

namespace FormalSumma.BlindA.I_II_Q06_Q10_DeActibusHumanis

open FormalSumma.Kernel

/-- Scholastic respects qualifying voluntariness and involuntariness across ST I-II, q. 6. -/
inductive RespectusVoluntarii where
  | cognitioImperfectaFinis
  | secundumSeExtraCircumstantias
  | quoadActumIgnoratum
  | exConcupiscentia
  deriving DecidableEq, Repr

/-- Threefold relation of ignorance to the act of the will (`ST I-II, q. 6, a. 8`). -/
inductive ModusIgnorantiae where
  | concomitans
  | consequens
  | antecedens
  deriving DecidableEq, Repr

/-- Classical enumeration of circumstances (`ST I-II, q. 7, a. 3`, Ethics III and Tully). -/
inductive SpeciesCircumstantiae where
  | quis
  | quid
  | circaQuid
  | ubi
  | quibusAuxiliis
  | cur
  | quomodo
  | quando
  deriving DecidableEq, Repr

/-- Twofold mode in which a power of the soul is moved (`ST I-II, q. 9, a. 1`). -/
inductive ModusMotionisVoluntatis where
  | quoadExercitium
  | quoadSpecificationem
  deriving DecidableEq, Repr

/-- Disputatio relation tag used in explicit non-bijective mappings. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeoDischarge
  deriving DecidableEq, Repr

/-- Objections of `I-II.q6.a8` (non-bijective: 3 objections, 0 separate replies). -/
inductive ObjQ6A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Direct respondeo discharge map for `I-II.q6.a8` (`DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatioDirectRespQ6A8 (o : ObjQ6A8) (m : ModusIgnorantiae) : DisputatioRelatio → Prop
  | DisputatioRelatio.directRespondeoDischarge =>
      (o = ObjQ6A8.obj1 ∧ m = ModusIgnorantiae.concomitans) ∨
      (o = ObjQ6A8.obj2 ∧ m = ModusIgnorantiae.consequens) ∨
      (o = ObjQ6A8.obj3 ∧ m = ModusIgnorantiae.antecedens)
  | _ => False

/-- Separate reply count for `I-II.q6.a8` (zero separate replies). -/
def numerusReplySeparatumQ6A8 : Nat := 0

/-- Objections of `I-II.q8.a1` (non-bijective: `RES_2` answers `OBJ_1`, `OBJ_2`, `OBJ_3`). -/
inductive ObjQ8A1 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Replies of `I-II.q8.a1`. -/
inductive ResQ8A1 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Many-to-many Disputatio map for `I-II.q8.a1`. -/
def disputatioMapQ8A1 (r : ResQ8A1) (o : ObjQ8A1) (rel : DisputatioRelatio) : Prop :=
  rel = DisputatioRelatio.refutedPremise ∧
    ((r = ResQ8A1.res1 ∧ o = ObjQ8A1.obj1) ∨
     (r = ResQ8A1.res2 ∧ (o = ObjQ8A1.obj1 ∨ o = ObjQ8A1.obj2 ∨ o = ObjQ8A1.obj3)) ∨
     (r = ResQ8A1.res3 ∧ o = ObjQ8A1.obj3))

/-- Target nodes (3 objections + 1 sed contra) of `I-II.q8.a3`. -/
inductive TargetQ8A3 where
  | obj1
  | obj2
  | obj3
  | sc1
  deriving DecidableEq, Repr

/-- Replies (4 total) of `I-II.q8.a3`, where `res4` qualifies `sc1`. -/
inductive ResQ8A3 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Non-bijective Disputatio map for `I-II.q8.a3` (`RES_4 -> SC_1: QUALIFIED_SED_CONTRA`). -/
def disputatioMapQ8A3 (r : ResQ8A3) (t : TargetQ8A3) (rel : DisputatioRelatio) : Prop :=
  (r = ResQ8A3.res1 ∧ t = TargetQ8A3.obj1 ∧ rel = DisputatioRelatio.refutedPremise) ∨
  (r = ResQ8A3.res2 ∧ t = TargetQ8A3.obj2 ∧ rel = DisputatioRelatio.refutedPremise) ∨
  (r = ResQ8A3.res3 ∧ t = TargetQ8A3.obj3 ∧ rel = DisputatioRelatio.refutedPremise) ∨
  (r = ResQ8A3.res4 ∧ t = TargetQ8A3.sc1  ∧ rel = DisputatioRelatio.qualifiedSedContra)

/--
Core domain specification interface for `ST I-II, qq. 6-10` (*De actibus humanis*).
All doctrinal claims are expressed as pure `Prop` definitions below, parameterized over `U : Type`.
-/
structure SpecI_II_Q06_Q10_DeActibusHumanis (U : Type) where
  ontologia                         : OntologiaPrima U
  modalitas                         : OrdoModalis
  genusActus                        : U → GenusActus
  statusViae                        : U → StatusViae
  estAgensRationale                 : U → Prop
  estAnimalBrutum                   : U → Prop
  estVoluntas                       : U → Prop
  estIntellectus                    : U → Prop
  estAppetitusSensitivus            : U → Prop
  estCorpusCaeleste                 : U → Prop
  estPrincipiumExterius             : U → Prop
  estActusAgentis                   : U → U → Prop
  estActusHumanus                   : U → U → Prop
  estActusElicitus                  : U → U → Prop
  estActusImperatus                 : U → U → Prop
  estActusVoluntatisProprie         : U → Prop
  estActusVoluntatisLargoModo       : U → Prop
  estActusElectionis                : U → Prop
  principiumIntrinsecum             : U → Prop
  cognoscitRationemFinis            : U → Prop
  cognoscitFinemImperfecte          : U → Prop
  voluntarium                       : QualifiedPred U RespectusVoluntarii
  involuntarium                     : QualifiedPred U RespectusVoluntarii
  directeVoluntarium                : U → Prop
  indirecteVoluntarium              : U → Prop
  magisVoluntarium                  : U → Prop
  absqueOmniActu                    : U → Prop
  potestAgere                       : U → U → Prop
  debetAgere                        : U → U → Prop
  nonAgit                           : U → U → Prop
  exViolentia                       : U → Prop
  patiturViolentiam                 : U → Prop
  potestPatiViolentiam              : U → Prop
  exMetu                            : U → Prop
  exConcupiscentia                  : U → U → Prop
  proceditExIgnorantia              : ModusIgnorantiae → U → Prop
  nonRepugnatVoluntatiSiSciretur    : U → Prop
  ignorantiaVoluntariaInCausa       : U → Prop
  estCircumstantia                  : U → U → Prop
  estAccidensActus                  : U → U → Prop
  speciesCircumstantiae             : U → SpeciesCircumstantiae
  adConsiderationemTheologi         : U → U → Prop
  ordinaturAdBeatitudinem           : U → Prop
  afficitBonitatemVelMalitiam       : U → U → Prop
  afficitMeritumVelDemeritum        : U → U → Prop
  pertinetAdSubstantiamActus        : SpeciesCircumstantiae → Prop
  pertinetAdActumIpsum              : SpeciesCircumstantiae → Prop
  pertinetAdCausamActus             : SpeciesCircumstantiae → Prop
  enumerataInEthicaIII              : SpeciesCircumstantiae → Prop
  estCircumstantiaPrincipalissima   : SpeciesCircumstantiae → Prop
  estCircumstantiaSecundaPrincipalis : SpeciesCircumstantiae → Prop
  priorCircumstantia                : SpeciesCircumstantiae → SpeciesCircumstantiae → Prop
  datSpeciemMoralemExFine           : U → Prop
  datSpeciemExObiecto               : U → Prop
  estFinis                          : U → Prop
  estAdFinem                        : U → U → Prop
  estBonumInCommuni                 : U → Prop
  estBonumExOmniParte               : U → Prop
  estBonumParticulare               : U → Prop
  estBonumVerum                     : U → Prop
  estBonumApparens                  : U → Prop
  apprehenditurSubRationeBoni       : U → Prop
  appetit                           : U → U → Prop
  appetitSubRationeMaliPerSe        : U → U → Prop
  potestTenditAd                    : U → U → Prop
  tenditAdActu                      : U → U → Prop
  actusVultInSe                     : U → U → U → Prop
  vultQuaAdFinem                    : U → U → U → Prop
  vultInActu                        : U → U → Prop
  volitioParticularis               : U → U → Prop
  movetSecundumModum                : U → U → ModusMotionisVoluntatis → Prop
  movetDirecte                      : U → U → Prop
  movetPerModumObiecti              : U → U → Prop
  movetPerAccidensPerCorpus         : U → U → Prop
  movetAppetitumSensitivum          : U → U → Prop
  praesentatBonumIntellectum        : U → U → Prop
  alteratApprehensionemConveniens   : U → U → Prop
  movetSeSecundumIdem               : U → Prop
  movetSeQuoadExercitiumPerConsilium : U → U → U → Prop
  semperInActuVolendi               : U → Prop
  regressusInInfinitumMoventium     : U → Prop
  movetAbIntrinsecoQuoadExercitium  : U → U → Prop
  estCausaUniversalisNaturae        : U → U → Prop
  moveturNaturaliter                : U → U → Prop
  moveturPerViolentiam              : U → U → Prop
  necessitasExercitii               : U → U → Prop
  necessitasSpecificationis         : U → U → Prop
  actualiterConsideratur            : U → U → Prop
  ususRationisManet                 : U → Prop
  totaliterLigatRationem            : U → U → Prop
  movetDeNecessitate                : U → U → Prop
  movetSecundumModumNaturae         : U → U → Prop
  movetEfficaciter                  : U → U → U → Prop
  manetContingentiaEtLibertas       : U → U → Prop

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "PrincipiumIntrinsecum", "RatioFinis", "ActusHumanus"]
@english_summary "Human acts necessarily contain voluntariness simpliciter because rational agents act from an intrinsic principle with perfect knowledge of the end and of the proportion of the act to the end."
-/
def thesis_I_II_q6_a1 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (x a : U),
    S.estAgensRationale x →
    S.ontologia.gradus x = GradusEntis.substantiaCompositaRationalis →
    S.estActusHumanus x a →
    (S.principiumIntrinsecum a ∧ S.cognoscitRationemFinis x ∧ S.voluntarium.simpliciter a ∧
      S.genusActus a = GenusActus.actusHumanus)

/--
@provenance st_id="I-II.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "CognitioFinis", "SubstantiaCorporeaBruta"]
@english_summary "Irrational animals lack knowledge of the ratio finis and proportion to the end, so there is no voluntarium simpliciter in them, only voluntarium secundum quid through imperfect knowledge of the end."
-/
def thesis_I_II_q6_a2 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (x a : U),
    S.estAnimalBrutum x →
    S.ontologia.gradus x = GradusEntis.substantiaCorporeaBruta →
    S.estActusAgentis x a →
    (¬ S.cognoscitRationemFinis x ∧ S.cognoscitFinemImperfecte x ∧
      ¬ S.voluntarium.simpliciter a ∧
      S.voluntarium.secundumQuid RespectusVoluntarii.cognitioImperfectaFinis a)

/--
@provenance st_id="I-II.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Actus", "Omissio", "Directe", "Indirecte"]
@english_summary "Voluntariness directly proceeds from an act of the will and cannot be direct without any act; however, without either interior or exterior act, an omission is indirectly voluntary when the agent can and ought to act."
-/
def thesis_I_II_q6_a3 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  (∀ (a : U), S.absqueOmniActu a → ¬ S.directeVoluntarium a) ∧
  (∀ (x a : U),
    S.estAgensRationale x → S.absqueOmniActu a →
    S.potestAgere x a → S.debetAgere x a → S.nonAgit x a →
    S.indirecteVoluntarium a)

/--
@provenance st_id="I-II.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Violentia", "Voluntas", "ActusElicitus", "ActusImperatus", "PrincipiumIntrinsecum"]
@english_summary "Violence cannot be inflicted upon the elicited act of the will, which proceeds from an intrinsic principle, though it can be inflicted upon commanded exterior acts executed through bodily members."
-/
def thesis_I_II_q6_a4 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  (∀ (w a : U), S.estVoluntas w → S.estActusElicitus w a → ¬ S.patiturViolentiam a) ∧
  (∀ (w a : U), S.estVoluntas w → S.estActusImperatus w a → S.potestPatiViolentiam a)

/--
@provenance st_id="I-II.q6.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Violentia", "Involuntarium", "Voluntarium", "Simpliciter"]
@english_summary "Because violence proceeds from an extrinsic principle with nothing contributed by the patient, it is directly opposed to the voluntary and causes involuntariness simpliciter."
-/
def thesis_I_II_q6_a5 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (a : U),
    S.exViolentia a →
    (S.involuntarium.simpliciter a ∧ ¬ S.voluntarium.simpliciter a)

/--
@provenance st_id="I-II.q6.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Metus", "Voluntarium", "Involuntarium", "Simpliciter", "SecundumQuid"]
@english_summary "Acts done through fear are mixed yet more voluntary than involuntary: they are voluntary simpliciter here and now, and involuntary only secundum quid when considered outside the present circumstances."
-/
def thesis_I_II_q6_a6 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (a : U),
    S.exMetu a →
    (S.voluntarium.simpliciter a ∧
      ¬ S.involuntarium.simpliciter a ∧
      S.involuntarium.secundumQuid RespectusVoluntarii.secundumSeExtraCircumstantias a)

/--
@provenance st_id="I-II.q6.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Concupiscentia", "Voluntarium", "Involuntarium", "Motus"]
@english_summary "Concupiscence does not cause involuntariness, because it inclines the will from within toward the object and thereby renders the act more voluntary."
-/
def thesis_I_II_q6_a7 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (x a : U),
    S.estAgensRationale x →
    S.exConcupiscentia x a →
    (¬ S.involuntarium.simpliciter a ∧ S.magisVoluntarium a ∧
      S.voluntarium.secundumQuid RespectusVoluntarii.exConcupiscentia a)

/--
@provenance st_id="I-II.q6.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ignorantia", "Involuntarium", "NonVoluntarium", "Simpliciter", "SecundumQuid", "Concomitans", "Consequens", "Antecedens"]
@english_summary "Non-bijective respondeo directly answering OBJ_1, OBJ_2, and OBJ_3 with zero separate replies: concomitant ignorance yields only non-voluntariness, consequent ignorance is voluntary in its cause and involuntary only secundum quid, and antecedent ignorance causes involuntariness simpliciter."
-/
def thesis_I_II_q6_a8 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  numerusReplySeparatumQ6A8 = 0 ∧
  disputatioDirectRespQ6A8 ObjQ6A8.obj1 ModusIgnorantiae.concomitans DisputatioRelatio.directRespondeoDischarge ∧
  disputatioDirectRespQ6A8 ObjQ6A8.obj2 ModusIgnorantiae.consequens DisputatioRelatio.directRespondeoDischarge ∧
  disputatioDirectRespQ6A8 ObjQ6A8.obj3 ModusIgnorantiae.antecedens DisputatioRelatio.directRespondeoDischarge ∧
  (∀ (a : U), S.proceditExIgnorantia ModusIgnorantiae.concomitans a →
    S.nonRepugnatVoluntatiSiSciretur a →
    (¬ S.voluntarium.simpliciter a ∧ ¬ S.involuntarium.simpliciter a)) ∧
  (∀ (a : U), S.proceditExIgnorantia ModusIgnorantiae.consequens a →
    (S.ignorantiaVoluntariaInCausa a ∧
      ¬ S.involuntarium.simpliciter a ∧
      S.involuntarium.secundumQuid RespectusVoluntarii.quoadActumIgnoratum a)) ∧
  (∀ (a : U), S.proceditExIgnorantia ModusIgnorantiae.antecedens a →
    S.involuntarium.simpliciter a)

/--
@provenance st_id="I-II.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "ActusHumanus", "Substantia"]
@english_summary "A circumstance stands outside the substance of a human act yet touches it in some respect, and therefore is an accident of the human act."
-/
def thesis_I_II_q7_a1 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (c a : U),
    S.estCircumstantia c a →
    (S.estAccidensActus c a ∧ S.ontologia.gradus c = GradusEntis.accidensInhaerens)

/--
@provenance st_id="I-II.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Beatitudo", "ActusHumanus", "Meritum", "Theologus"]
@english_summary "Theologians must consider circumstances because human acts are ordered to beatitude, evaluated as morally good or evil, and judged meritorious or demeritorious according to circumstances."
-/
def thesis_I_II_q7_a2 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (c a : U),
    S.estCircumstantia c a →
    (S.adConsiderationemTheologi c a ∧
      (S.ordinaturAdBeatitudinem a ∨ S.afficitBonitatemVelMalitiam c a ∨ S.afficitMeritumVelDemeritum c a))

/--
@provenance st_id="I-II.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Quis", "Quid", "CircaQuid", "Ubi", "QuibusAuxiliis", "Cur", "Quomodo", "Quando"]
@english_summary "The Ethics III and Ciceronian taxonomy classifies circumstances into those touching the act itself (ubi, quando, quomodo), those touching its causes (cur, circa quid, quis, quibus auxiliis), and quid signifying the substance of the act."
-/
def thesis_I_II_q7_a3 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  S.pertinetAdSubstantiamActus SpeciesCircumstantiae.quid ∧
  S.pertinetAdActumIpsum SpeciesCircumstantiae.ubi ∧
  S.pertinetAdActumIpsum SpeciesCircumstantiae.quando ∧
  S.pertinetAdActumIpsum SpeciesCircumstantiae.quomodo ∧
  S.pertinetAdCausamActus SpeciesCircumstantiae.cur ∧
  S.pertinetAdCausamActus SpeciesCircumstantiae.circaQuid ∧
  S.pertinetAdCausamActus SpeciesCircumstantiae.quis ∧
  S.pertinetAdCausamActus SpeciesCircumstantiae.quibusAuxiliis ∧
  (∀ (sp : SpeciesCircumstantiae),
    sp ≠ SpeciesCircumstantiae.quid → S.enumerataInEthicaIII sp)

/--
@provenance st_id="I-II.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Cur", "CircaQuid", "Finis", "Obiectum"]
@english_summary "The most important circumstance is cur (the final cause motivating the will), followed by circa quid (the object/matter in which the act consists)."
-/
def thesis_I_II_q7_a4 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  S.estCircumstantiaPrincipalissima SpeciesCircumstantiae.cur ∧
  S.estCircumstantiaSecundaPrincipalis SpeciesCircumstantiae.circaQuid ∧
  S.priorCircumstantia SpeciesCircumstantiae.cur SpeciesCircumstantiae.circaQuid ∧
  (∀ (sp : SpeciesCircumstantiae),
    sp ≠ SpeciesCircumstantiae.cur →
    sp ≠ SpeciesCircumstantiae.circaQuid →
    S.priorCircumstantia SpeciesCircumstantiae.circaQuid sp) ∧
  (∀ (c : U),
    (S.speciesCircumstantiae c = SpeciesCircumstantiae.cur → S.datSpeciemMoralemExFine c) ∧
    (S.speciesCircumstantiae c = SpeciesCircumstantiae.circaQuid → S.datSpeciemExObiecto c))

/--
@provenance st_id="I-II.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Bonum", "AppetitusRationalis", "RatioBoni", "BonumApparens"]
@english_summary "The will as rational appetite tends only to what is apprehended sub ratione boni (true or apparent good), never to evil per se; non-bijective Disputatio records RES_2 refuting the common premise of OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_I_II_q8_a1 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  disputatioMapQ8A1 ResQ8A1.res1 ObjQ8A1.obj1 DisputatioRelatio.refutedPremise ∧
  disputatioMapQ8A1 ResQ8A1.res2 ObjQ8A1.obj1 DisputatioRelatio.refutedPremise ∧
  disputatioMapQ8A1 ResQ8A1.res2 ObjQ8A1.obj2 DisputatioRelatio.refutedPremise ∧
  disputatioMapQ8A1 ResQ8A1.res2 ObjQ8A1.obj3 DisputatioRelatio.refutedPremise ∧
  disputatioMapQ8A1 ResQ8A1.res3 ObjQ8A1.obj3 DisputatioRelatio.refutedPremise ∧
  (∀ (w y : U),
    S.estVoluntas w →
    S.appetit w y →
    (S.apprehenditurSubRationeBoni y ∧
      (S.estBonumVerum y ∨ S.estBonumApparens y) ∧
      ¬ S.appetitSubRationeMaliPerSe w y))

/--
@provenance st_id="I-II.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Finis", "EaQuaeSuntAdFinem", "Electio", "Potentia", "Actus"]
@english_summary "As a power, voluntas extends to both the end and the means; as an act properly taken it regards the end itself, while extending to the means broadly as ordered to the end through choice."
-/
def thesis_I_II_q8_a2 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  (∀ (w f m : U),
    S.estVoluntas w → S.estFinis f → S.estAdFinem m f →
    (S.potestTenditAd w f ∧ S.potestTenditAd w m)) ∧
  (∀ (a : U),
    S.estActusVoluntatisProprie a →
    ∃ f : U, S.tenditAdActu a f ∧ S.estFinis f) ∧
  (∀ (a m f : U),
    S.estActusElectionis a → S.tenditAdActu a m → S.estAdFinem m f →
    S.estActusVoluntatisLargoModo a)

/--
@provenance st_id="I-II.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Finis", "EaQuaeSuntAdFinem", "Motus", "UnusMotus"]
@english_summary "The will can tend to the end alone without the means (separate acts), whereas tending to the means qua ordered to the end moves the will to both in a single act; non-bijective Disputatio records RES_4 qualifying SC_1."
-/
def thesis_I_II_q8_a3 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  disputatioMapQ8A3 ResQ8A3.res1 TargetQ8A3.obj1 DisputatioRelatio.refutedPremise ∧
  disputatioMapQ8A3 ResQ8A3.res2 TargetQ8A3.obj2 DisputatioRelatio.refutedPremise ∧
  disputatioMapQ8A3 ResQ8A3.res3 TargetQ8A3.obj3 DisputatioRelatio.refutedPremise ∧
  disputatioMapQ8A3 ResQ8A3.res4 TargetQ8A3.sc1 DisputatioRelatio.qualifiedSedContra ∧
  (∀ (w f m : U),
    S.estVoluntas w → S.estFinis f → S.estAdFinem m f →
    ∃ a : U, S.actusVultInSe w a f ∧ ¬ S.tenditAdActu a m) ∧
  (∀ (w m f : U),
    S.estVoluntas w → S.estAdFinem m f → S.vultQuaAdFinem w m f →
    ∃ a : U, S.tenditAdActu a f ∧ S.tenditAdActu a m)

/--
@provenance st_id="I-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Intellectus", "Motus", "QuoadSpecificationem", "QuoadExercitium"]
@english_summary "The intellect moves the will quoad specificationem by presenting the apprehended good as object, whereas the will moves the intellect and other powers quoad exercitium actus."
-/
def thesis_I_II_q9_a1 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (i w : U),
    S.estIntellectus i →
    S.estVoluntas w →
    (S.praesentatBonumIntellectum i w ∧
      S.movetSecundumModum i w ModusMotionisVoluntatis.quoadSpecificationem ∧
      ¬ S.movetSecundumModum i w ModusMotionisVoluntatis.quoadExercitium ∧
      S.movetSecundumModum w i ModusMotionisVoluntatis.quoadExercitium)

/--
@provenance st_id="I-II.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "AppetitusSensitivus", "Conveniens", "Motus", "PerModumObiecti"]
@english_summary "The sensitive appetite cannot move the will directly, but moves it indirectly on the part of the object insofar as passion alters how something appears fitting to the agent."
-/
def thesis_I_II_q9_a2 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (p w : U),
    S.estAppetitusSensitivus p →
    S.estVoluntas w →
    (¬ S.movetDirecte p w ∧
      (S.movetPerModumObiecti p w → S.alteratApprehensionemConveniens p w))

/--
@provenance st_id="I-II.q9.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Motus", "Finis", "EaQuaeSuntAdFinem", "Consilium"]
@english_summary "The will moves itself not in the same respect, but from being in act regarding the end to reducing itself from potency to act regarding the means through deliberation."
-/
def thesis_I_II_q9_a3 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (w f m : U),
    S.estVoluntas w → S.estFinis f → S.estAdFinem m f → S.vultInActu w f →
    (¬ S.movetSeSecundumIdem w ∧ S.movetSeQuoadExercitiumPerConsilium w f m)

/--
@provenance st_id="I-II.q9.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "PrincipiumExterius", "Motus", "QuoadExercitium"]
@english_summary "Because the will is not always in act of willing and cannot regress infinitely in moving itself, it must be moved quoad exercitium by some exterior principle."
-/
def thesis_I_II_q9_a4 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (w : U),
    S.estVoluntas w →
    ¬ S.semperInActuVolendi w →
    ∃ ext : U,
      S.estPrincipiumExterius ext ∧
      S.movetSecundumModum ext w ModusMotionisVoluntatis.quoadExercitium ∧
      ¬ S.regressusInInfinitumMoventium w

/--
@provenance st_id="I-II.q9.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "CorpusCaeleste", "PerSe", "PerAccidens", "AppetitusSensitivus"]
@english_summary "A corporeal heavenly body cannot move the immaterial will directly either quoad exercitium or quoad specificationem, but only per accidens through bodily organs and sensitive appetite; invariant across any PhysicalCosmology instantiation."
-/
def thesis_I_II_q9_a5 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (c : PhysicalCosmology) (b w : U),
    S.estCorpusCaeleste b →
    S.estVoluntas w →
    (¬ S.movetDirecte b w ∧
      ¬ S.movetSecundumModum b w ModusMotionisVoluntatis.quoadExercitium ∧
      ¬ S.movetSecundumModum b w ModusMotionisVoluntatis.quoadSpecificationem ∧
      (S.movetPerAccidensPerCorpus b w → S.movetAppetitumSensitivum b w) ∧
      (c.corpusCaelesteIncorruptibile → ¬ S.movetDirecte b w) ∧
      (¬ c.corpusCaelesteIncorruptibile → ¬ S.movetDirecte b w))

/--
@provenance st_id="I-II.q9.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "ActusPurus", "PrincipiumExterius", "Natura", "Esse"]
@english_summary "Only God, as Actus Purus and universal cause of the will's nature, can move the will efficaciously from within quoad exercitium as exterior principle without violence."
-/
def thesis_I_II_q9_a6 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  (∀ (ext w : U),
    S.estVoluntas w →
    S.movetAbIntrinsecoQuoadExercitium ext w →
    (S.ontologia.gradus ext = GradusEntis.actusPurusDeus ∧
      S.estCausaUniversalisNaturae ext w)) ∧
  (∀ (cr w : U),
    S.estVoluntas w →
    S.ontologia.gradus cr ≠ GradusEntis.actusPurusDeus →
    ¬ S.movetAbIntrinsecoQuoadExercitium cr w)

/--
@provenance st_id="I-II.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Natura", "BonumInCommuni", "Beatitudo", "Violentia"]
@english_summary "The will is moved naturally (and not by violence) toward the universal good (bonum in communi), just as the intellect naturally adheres to first principles."
-/
def thesis_I_II_q10_a1 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (w b : U),
    S.estVoluntas w →
    S.estBonumInCommuni b →
    (S.moveturNaturaliter w b ∧ ¬ S.moveturPerViolentiam w b)

/--
@provenance st_id="I-II.q10.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Obiectum", "Necessitas", "BonumExOmniParte", "BonumParticulare"]
@english_summary "In statu viae no object necessitates the will quoad exercitium; quoad specificationem, a universally complete good necessitates by supposition when actually considered, whereas particular goods do not necessitate."
-/
def thesis_I_II_q10_a2 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (x w o : U),
    S.estAgensRationale x →
    S.statusViae x = StatusViae.inVia →
    S.estVoluntas w →
    (¬ S.necessitasExercitii o w ∧
      (S.estBonumExOmniParte o →
        S.actualiterConsideratur o x →
        S.modalitas.necessariumExSuppositione
          (S.movetSecundumModum o w ModusMotionisVoluntatis.quoadSpecificationem)) ∧
      (S.estBonumParticulare o →
        ¬ S.modalitas.necessariumAbsolute
          (S.movetSecundumModum o w ModusMotionisVoluntatis.quoadSpecificationem) ∧
        ¬ S.necessitasSpecificationis o w))

/--
@provenance st_id="I-II.q10.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "AppetitusSensitivus", "Ratio", "ActusHumanus", "ActusHominis"]
@english_summary "So long as the use of reason remains, the lower appetite never moves the will of necessity; only if passion totally binds reason does the resulting act drop out of deliberate human agency into actus hominis."
-/
def thesis_I_II_q10_a3 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (x p w a : U),
    S.estAgensRationale x →
    S.estAppetitusSensitivus p →
    S.estVoluntas w →
    ((S.ususRationisManet x → ¬ S.movetDeNecessitate p w) ∧
      (S.totaliterLigatRationem p x →
        S.estActusAgentis x a →
        S.genusActus a = GenusActus.actusHominis))

/--
@provenance st_id="I-II.q10.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "ActusPurus", "Natura", "Contingens", "NecessariumAbsolute"]
@english_summary "God moves every being according to the mode of its own nature; thus His efficacious motion of the will toward particular goods preserves contingency and freedom rather than imposing absolute necessity."
-/
def thesis_I_II_q10_a4 {U : Type} (S : SpecI_II_Q06_Q10_DeActibusHumanis U) : Prop :=
  ∀ (g w b : U),
    S.ontologia.gradus g = GradusEntis.actusPurusDeus →
    S.estVoluntas w →
    (S.movetSecundumModumNaturae g w ∧
      (S.estBonumParticulare b →
        S.movetEfficaciter g w b →
        (S.manetContingentiaEtLibertas w b ∧
          ¬ S.modalitas.necessariumAbsolute (S.volitioParticularis w b))))

end FormalSumma.BlindA.I_II_Q06_Q10_DeActibusHumanis
