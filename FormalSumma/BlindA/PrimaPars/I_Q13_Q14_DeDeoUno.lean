import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I.q13.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Natura", "Suppositum", "Substantia", "ActusPurus", "Ratio", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "Conveniens", "RelatioRealis", "Virtus", "QuodIntelligitur", "PotentiaActiva", "Motus", "Contingens", "MateriaPrima"]
@english_summary "Specification-only Lean 4 module for Summa Theologiae Prima Pars, Questions 13-14 (De nominibus Dei et de scientia Dei), comprising 28 articles including explicit non-bijective Disputatio encodings for I.q13.a4, I.q13.a10, I.q14.a4, I.q14.a15, and I.q14.a16."
-/
namespace FormalSumma.BlindA.I_Q13_Q14_DeDeoUno

open FormalSumma.Kernel

/-- Qualification aspects (`respectus`) used across ST I qq. 13-14 distinctions. -/
inductive RespectusI_Q13_Q14 where
  | quoadSe
  | quoadNos
  | resSignificata
  | modusSignificandi
  | impositioNominis
  | ratio
  | similitudo
  | opinio
  | ordoAdOpus
  | resScita
  | tempus
  deriving DecidableEq, Repr

/-- Modes of predication of divine names (`I.q13.a2`, `I.q13.a3`). -/
inductive ModusNominisDei where
  | negativus
  | relativus
  | substantivus
  | proprius
  | metaphoricus
  deriving DecidableEq, Repr

/-- Threefold mode of applying the name `Deus` (`I.q13.a10`). -/
inductive AcceptioNominisDeus where
  | perNaturam
  | perParticipationem
  | secundumOpinionem
  deriving DecidableEq, Repr

/-- Scholastic Disputatio resolution tags matching the corpus packet. -/
inductive ResolutionTag where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | directRespInRespondeo
  deriving DecidableEq, Repr

/-- Formal record of a non-bijective reply mapping in an article's Disputatio. -/
structure DisputatioLink where
  sourceLabel : String
  targetLabel : String
  tag         : ResolutionTag
  proposition : Prop

/-- Pure specification signature for ST I qq. 13-14 (`De nominibus Dei` & `De scientia Dei`). -/
structure SpecI_Q13_Q14_DeDeoUno (U : Type) where
  /-- Underlying Prima Pars ontology (`ActusPurus`, `materiaPrima`, `esseIdemCumEssentia`, etc.). -/
  ontologia                  : OntologiaPrima U
  /-- Modal hierarchy distinguishing absolute necessity, suppositional necessity, and contingency. -/
  modalis                    : OrdoModalis
  /-- Designated entity representing God (`ActusPurus`). -/
  deus                       : U
  /-- Type of linguistic names (`nomina`). -/
  Nomen                      : Type
  /-- Type of concepts / notions (`rationes`). -/
  Conceptus                  : Type
  /-- Type of enunciable propositions (`enuntiabilia`). -/
  Enuntiabile                : Type
  /-- Type of temporal instants (`ex tempore`). -/
  Tempus                     : Type
  /-- Real identity vs. conceptual distinction (`idem re, differens ratione`). -/
  distinctioDeus             : DistinctioReEtRatione Conceptus
  /-- God satisfies `GradusEntis.actusPurusDeus`. -/
  deus_est_actusPurus        : ontologia.gradus deus = GradusEntis.actusPurusDeus
  /-- Canonical divine names. -/
  nomenDeus                  : Nomen
  nomenQuiEst                : Nomen
  /-- Distinction between `res significata` and `modus significandi`. -/
  resSignificata             : Nomen → U → Prop
  significatSubstantialiter  : Nomen → U → Prop
  modusSignificandi          : Nomen → ModusNominisDei → Prop
  includitImperfectionem     : Nomen → Prop
  conceptusNominis           : Nomen → Conceptus
  synonyma                   : Nomen → Nomen → Prop
  /-- Nameability of God by us (`I.q13.a1`). -/
  nominabilisANobis          : QualifiedPred U RespectusI_Q13_Q14
  /-- Literal vs. metaphorical predication (`I.q13.a3`). -/
  diciturProprie             : Nomen → U → Prop
  diciturMetaphorice         : Nomen → U → Prop
  /-- Analogy of names said of God and creatures (`I.q13.a5`). -/
  analogiaNominis            : Nomen → AnalogiaEntis
  ordoAdUnum                 : Nomen → U → U → Prop
  /-- Priority of predication (`I.q13.a6`). -/
  praedicaturPerPriusDe      : RespectusI_Q13_Q14 → Nomen → U → Prop
  /-- Temporal predication and real relation vs. relation of reason (`I.q13.a7`). -/
  diciturExTempore           : Nomen → Tempus → Prop
  implicatRelationemCreatura : Nomen → U → Prop
  relatioRealisIn            : U → U → Prop
  relatioRationisIn          : U → U → Prop
  mutaturIn                  : U → Tempus → Prop
  /-- `Deus` as name of nature vs. operation (`I.q13.a8`). -/
  significatNaturam          : Nomen → Natura U → Prop
  imponiturAbOperatione      : Nomen → Prop
  naturaDivina               : Natura U
  /-- Communicability of `Deus` (`I.q13.a9`). -/
  communicabile              : QualifiedPred Nomen RespectusI_Q13_Q14
  /-- Threefold acceptation of `Deus` (`I.q13.a10`). -/
  acceptioDeus               : AcceptioNominisDeus → U → Prop
  ratioDeusInclusaIn         : AcceptioNominisDeus → Prop
  analogiaAcceptioDeus       : AnalogiaEntis
  /-- `Qui est` as most proper name (`I.q13.a11`). -/
  significatIpsumEsse        : Nomen → Prop
  universaleIndeterminatum   : Nomen → Prop
  consignificatPraesens      : Nomen → Prop
  maximePropriumNomenDei     : Nomen → Prop
  /-- Affirmative propositions about God (`I.q13.a12`). -/
  propositioAffirmativa      : Enuntiabile → Prop
  subiectumSupponit          : Enuntiabile → Suppositum U → Prop
  praedicatumEnuntiabilis    : Enuntiabile → Nomen → Prop
  veraDeDeo                  : Enuntiabile → Prop
  /-- Cognitive predicates for God's knowledge (`I.q14`). -/
  immaterialis               : U → Prop
  habetScientiam             : U → Prop
  intelligit                 : U → U → Prop
  comprehendit               : U → U → Prop
  intelligereEstSubstantia   : U → Prop
  virtusCognoscitivaInfinita : U → Prop
  intellectus                : U → Conceptus
  cognitioMediumDei          : CognitioMedium U Conceptus
  potentiaActiva             : U → U → Prop
  cognitioPropria            : U → U → Prop
  scientiaDiscursiva         : U → Prop
  causaRerumPerScientiam     : U → U → Prop
  voluntasConiuncta          : U → U → Prop
  existitInActu              : U → Prop
  possibileInPotentiaDei     : U → Prop
  scientiaVisionis           : U → U → Prop
  scientiaSimplicisIntell    : U → U → Prop
  scientiaApprobationis      : U → U → Prop
  estMalum                   : U → Prop
  bonumOppositum             : U → U → Prop
  scitPerOppositum           : U → U → Prop
  estSingulare               : U → Prop
  scitSingulariter           : U → U → Prop
  scitInfinita               : U → Prop
  perMotumSuccessivum        : U → Prop
  futurumContingens          : U → Prop
  contingens                 : Prop → Prop
  eventus                    : U → Prop
  praesensInAeternitate      : U → Prop
  scitEnuntiabile            : U → Enuntiabile → Prop
  componendoEtDividendo      : U → Prop
  scientiaVariabilis         : QualifiedPred U RespectusI_Q13_Q14
  resScitaMutabilis          : U → Tempus → Prop
  scientiaSpeculativa        : QualifiedPred U RespectusI_Q13_Q14
  scientiaPractica           : QualifiedPred U RespectusI_Q13_Q14
  /-- Explicit many-to-many Disputatio links for the 5 non-bijective articles. -/
  disputatio_q13_a4_res1     : DisputatioLink
  disputatio_q13_a4_res2     : DisputatioLink
  disputatio_q13_a10_res1    : DisputatioLink
  disputatio_q13_a10_res2    : DisputatioLink
  disputatio_q13_a10_res3    : DisputatioLink
  disputatio_q13_a10_direct  : DisputatioLink
  disputatio_q14_a4_res1     : DisputatioLink
  disputatio_q14_a4_res2     : DisputatioLink
  disputatio_q14_a4_direct   : DisputatioLink
  disputatio_q14_a15_res1    : DisputatioLink
  disputatio_q14_a15_res2    : DisputatioLink
  disputatio_q14_a15_res3    : DisputatioLink
  disputatio_q14_a16_res1    : DisputatioLink
  disputatio_q14_a16_res2    : DisputatioLink
  disputatio_q14_a16_res3    : DisputatioLink

/--
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Nomen", "Essentia", "QuoadSe", "QuoadNos", "Simpliciter", "SecundumQuid"]
@english_summary "God is not nameable by us according to His essence simpliciter, yet He is truly nameable secundum quid from creatures as from effects."
-/
def thesis_I_q13_a1 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ¬ S.nominabilisANobis.simpliciter S.deus ∧
  S.nominabilisANobis.secundumQuid RespectusI_Q13_Q14.quoadNos S.deus

/--
@provenance st_id="I.q13.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Nomen", "ModusSignificandi", "ResSignificata"]
@english_summary "Negative and relative names do not signify the divine substance directly, whereas absolute perfection names are predicated of God substantially."
-/
def thesis_I_q13_a2 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (∃ n : S.Nomen,
    S.modusSignificandi n ModusNominisDei.substantivus ∧
    S.significatSubstantialiter n S.deus ∧
    S.resSignificata n S.deus) ∧
  (∀ n : S.Nomen,
    (S.modusSignificandi n ModusNominisDei.negativus ∨
     S.modusSignificandi n ModusNominisDei.relativus) →
    ¬ S.significatSubstantialiter n S.deus)

/--
@provenance st_id="I.q13.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Proprie", "Metaphorice", "ResSignificata", "ModusSignificandi", "SecundumQuid"]
@english_summary "Names whose signified perfection excludes imperfection are predicated properly (literally) of God as to res significata, though their mode of signifying remains creaturely; names including imperfection are said metaphorically."
-/
def thesis_I_q13_a3 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (∃ n : S.Nomen,
    ¬ S.includitImperfectionem n ∧
    S.diciturProprie n S.deus ∧
    S.modusSignificandi n ModusNominisDei.proprius) ∧
  (∀ n : S.Nomen,
    S.includitImperfectionem n →
    S.diciturMetaphorice n S.deus ∧ ¬ S.diciturProprie n S.deus)

/--
@provenance st_id="I.q13.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Synonyma", "IdemRe", "DifferensRatione", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Multiple names predicated substantially of God are not synonymous: they are idem re yet differens ratione. Non-bijective Disputatio: RES_1 refutes the shared premise of OBJ_1, OBJ_2, and OBJ_3; RES_2 distinguishes OBJ_3 secundum quid."
-/
def thesis_I_q13_a4 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (∃ n₁ n₂ : S.Nomen,
    S.significatSubstantialiter n₁ S.deus ∧
    S.significatSubstantialiter n₂ S.deus ∧
    S.distinctioDeus.idemRe (S.conceptusNominis n₁) (S.conceptusNominis n₂) ∧
    S.distinctioDeus.differensRatione (S.conceptusNominis n₁) (S.conceptusNominis n₂) ∧
    ¬ S.synonyma n₁ n₂) ∧
  (S.disputatio_q13_a4_res1.sourceLabel = "RES_1" ∧
   S.disputatio_q13_a4_res1.targetLabel = "OBJ_1,OBJ_2,OBJ_3" ∧
   S.disputatio_q13_a4_res1.tag = ResolutionTag.refutedPremise ∧
   S.disputatio_q13_a4_res1.proposition) ∧
  (S.disputatio_q13_a4_res2.sourceLabel = "RES_2" ∧
   S.disputatio_q13_a4_res2.targetLabel = "OBJ_3" ∧
   S.disputatio_q13_a4_res2.tag = ResolutionTag.distinguishedSecundumQuid ∧
   S.disputatio_q13_a4_res2.proposition)

/--
@provenance st_id="I.q13.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Univocum", "Aequivocum", "AnalogiaAttributionis", "OrdoAdUnum"]
@english_summary "Names applied to God and creatures are predicated neither univocally nor purely equivocally, but analogically according to proportion or order of creatures to God."
-/
def thesis_I_q13_a5 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∃ (n : S.Nomen) (c : U),
    S.ontologia.gradus c ≠ GradusEntis.actusPurusDeus ∧
    S.analogiaNominis n ≠ AnalogiaEntis.univocum ∧
    S.analogiaNominis n ≠ AnalogiaEntis.aequivocum ∧
    S.analogiaNominis n = AnalogiaEntis.analogiaAttributionis ∧
    S.ordoAdUnum n c S.deus

/--
@provenance st_id="I.q13.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerPrius", "ResSignificata", "ImpositioNominis", "QuoadSe", "QuoadNos", "Metaphorice"]
@english_summary "Pure perfection names are predicated primarily of God as to res significata, yet primarily of creatures as to imposition of the name; metaphorical names are predicated primarily of creatures even as to res significata."
-/
def thesis_I_q13_a6 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∃ (n : S.Nomen) (m : S.Nomen) (c : U),
    S.ontologia.gradus c ≠ GradusEntis.actusPurusDeus ∧
    S.diciturProprie n S.deus ∧
    S.praedicaturPerPriusDe RespectusI_Q13_Q14.resSignificata n S.deus ∧
    S.praedicaturPerPriusDe RespectusI_Q13_Q14.impositioNominis n c ∧
    S.diciturMetaphorice m S.deus ∧
    S.praedicaturPerPriusDe RespectusI_Q13_Q14.resSignificata m c

/--
@provenance st_id="I.q13.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ExTempore", "RelatioRealis", "RelatioRationis", "ActusPurus", "Mutatio"]
@english_summary "Names implying relation to creatures are predicated of God temporally without any real mutation in God: the relation is real in the creature and of reason only in God."
-/
def thesis_I_q13_a7 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∃ (n : S.Nomen) (c : U) (t : S.Tempus),
    S.ontologia.gradus c ≠ GradusEntis.actusPurusDeus ∧
    S.implicatRelationemCreatura n c ∧
    S.diciturExTempore n t ∧
    S.relatioRealisIn c S.deus ∧
    S.relatioRationisIn S.deus c ∧
    ¬ S.relatioRealisIn S.deus c ∧
    ¬ S.mutaturIn S.deus t

/--
@provenance st_id="I.q13.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Operatio", "ImpositioNominis", "ResSignificata"]
@english_summary "The name 'Deus' is imposed from God's universal operation, yet it is imposed to signify the divine nature itself."
-/
def thesis_I_q13_a8 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.imponiturAbOperatione S.nomenDeus ∧
  S.significatNaturam S.nomenDeus S.naturaDivina

/--
@provenance st_id="I.q13.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Communicabile", "Simpliciter", "SecundumQuid", "Similitudo", "Opinio"]
@english_summary "The name 'Deus' is incommunicable properly and according to nature, yet communicable secundum quid by likeness (participation) or opinion."
-/
def thesis_I_q13_a9 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ¬ S.communicabile.simpliciter S.nomenDeus ∧
  S.communicabile.secundumQuid RespectusI_Q13_Q14.similitudo S.nomenDeus ∧
  S.communicabile.secundumQuid RespectusI_Q13_Q14.opinio S.nomenDeus

/--
@provenance st_id="I.q13.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Univocum", "Aequivocum", "PerNaturam", "PerParticipationem", "SecundumOpinionem"]
@english_summary "Applied by nature, by participation, and according to opinion, 'Deus' is predicated analogically rather than univocally or purely equivocally. Non-bijective Disputatio: RES_1 distinguishes OBJ_1 secundum quid, DirectResp answers OBJ_2 in respondeo, RES_2 qualifies SC_1, and RES_3 refutes OBJ_3."
-/
def thesis_I_q13_a10 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (S.analogiaAcceptioDeus ≠ AnalogiaEntis.univocum ∧
   S.analogiaAcceptioDeus ≠ AnalogiaEntis.aequivocum ∧
   S.analogiaAcceptioDeus = AnalogiaEntis.analogiaAttributionis ∧
   S.ratioDeusInclusaIn AcceptioNominisDeus.perParticipationem ∧
   S.ratioDeusInclusaIn AcceptioNominisDeus.secundumOpinionem) ∧
  (S.disputatio_q13_a10_res1.sourceLabel = "RES_1" ∧
   S.disputatio_q13_a10_res1.targetLabel = "OBJ_1" ∧
   S.disputatio_q13_a10_res1.tag = ResolutionTag.distinguishedSecundumQuid ∧
   S.disputatio_q13_a10_res1.proposition) ∧
  (S.disputatio_q13_a10_res2.sourceLabel = "RES_2" ∧
   S.disputatio_q13_a10_res2.targetLabel = "SC_1" ∧
   S.disputatio_q13_a10_res2.tag = ResolutionTag.qualifiedSedContra ∧
   S.disputatio_q13_a10_res2.proposition) ∧
  (S.disputatio_q13_a10_res3.sourceLabel = "RES_3" ∧
   S.disputatio_q13_a10_res3.targetLabel = "OBJ_3" ∧
   S.disputatio_q13_a10_res3.tag = ResolutionTag.refutedPremise ∧
   S.disputatio_q13_a10_res3.proposition) ∧
  (S.disputatio_q13_a10_direct.sourceLabel = "RESPONDEO" ∧
   S.disputatio_q13_a10_direct.targetLabel = "OBJ_2" ∧
   S.disputatio_q13_a10_direct.tag = ResolutionTag.directRespInRespondeo ∧
   S.disputatio_q13_a10_direct.proposition)

/--
@provenance st_id="I.q13.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuiEst", "Esse", "Essentia", "ActusPurus", "MaximeProprium"]
@english_summary "'HE WHO IS' (Qui est) is the most proper name of God by reason of its signification (ipsum esse), its universality, and its consignification of the present tense."
-/
def thesis_I_q13_a11 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.ontologia.esseIdemCumEssentia S.deus ∧
  S.significatIpsumEsse S.nomenQuiEst ∧
  S.universaleIndeterminatum S.nomenQuiEst ∧
  S.consignificatPraesens S.nomenQuiEst ∧
  S.maximePropriumNomenDei S.nomenQuiEst

/--
@provenance st_id="I.q13.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Enuntiabile", "Suppositum", "IdemRe", "DifferensRatione", "Simpliciter"]
@english_summary "True affirmative propositions can be formed about God because subject and predicate signify the same simple reality (idem re) under distinct intellectual conceptions (differens ratione)."
-/
def thesis_I_q13_a12 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∃ (e : S.Enuntiabile) (sup : Suppositum U) (p : S.Nomen),
    S.propositioAffirmativa e ∧
    S.subiectumSupponit e sup ∧
    sup.subiectum = S.deus ∧
    S.praedicatumEnuntiabilis e p ∧
    S.significatSubstantialiter p S.deus ∧
    S.veraDeDeo e

/--
@provenance st_id="I.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Scientia", "Immaterialitas", "MateriaPrima", "ActusPurus"]
@english_summary "Knowledge exists in God most perfectly because immateriality is the root of cognition and God is wholly free of prime matter and passive potency."
-/
def thesis_I_q14_a1 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ¬ S.ontologia.materiaPrima S.deus ∧
  ¬ S.ontologia.habetPotentiamPass S.deus ∧
  S.immaterialis S.deus ∧
  S.habetScientiam S.deus

/--
@provenance st_id="I.q14.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuodIntelligitur", "QuoIntelligitur", "Essentia", "PerSe"]
@english_summary "God understands Himself through Himself, because in Him intellect, intelligible species (quo intelligitur), and object understood (quod intelligitur) are identical with His essence."
-/
def thesis_I_q14_a2 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.intelligit S.deus S.deus ∧
  S.cognitioMediumDei.quodIntelligitur = S.deus ∧
  S.distinctioDeus.idemRe (S.intellectus S.deus) S.cognitioMediumDei.quoIntelligitur

/--
@provenance st_id="I.q14.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Comprehensio", "Virtus", "Essentia"]
@english_summary "God comprehends Himself perfectly because His infinite cognitive power is wholly commensurate with the infinite knowability of His essence."
-/
def thesis_I_q14_a3 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.virtusCognoscitivaInfinita S.deus ∧
  S.comprehendit S.deus S.deus

/--
@provenance st_id="I.q14.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intelligere", "Substantia", "Esse", "Essentia", "ActusPurus"]
@english_summary "God's act of understanding is His very substance, essence, and esse. Non-bijective Disputatio: RES_1 refutes OBJ_1, RES_2 refutes OBJ_2, and DirectResp answers OBJ_3 directly in the respondeo."
-/
def thesis_I_q14_a4 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (S.intelligereEstSubstantia S.deus ∧
   S.ontologia.esseIdemCumEssentia S.deus ∧
   ¬ S.ontologia.habetPotentiamPass S.deus) ∧
  (S.disputatio_q14_a4_res1.sourceLabel = "RES_1" ∧
   S.disputatio_q14_a4_res1.targetLabel = "OBJ_1" ∧
   S.disputatio_q14_a4_res1.tag = ResolutionTag.refutedPremise ∧
   S.disputatio_q14_a4_res1.proposition) ∧
  (S.disputatio_q14_a4_res2.sourceLabel = "RES_2" ∧
   S.disputatio_q14_a4_res2.targetLabel = "OBJ_2" ∧
   S.disputatio_q14_a4_res2.tag = ResolutionTag.refutedPremise ∧
   S.disputatio_q14_a4_res2.proposition) ∧
  (S.disputatio_q14_a4_direct.sourceLabel = "RESPONDEO" ∧
   S.disputatio_q14_a4_direct.targetLabel = "OBJ_3" ∧
   S.disputatio_q14_a4_direct.tag = ResolutionTag.directRespInRespondeo ∧
   S.disputatio_q14_a4_direct.proposition)

/--
@provenance st_id="I.q14.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaActiva", "PerSe", "CausaEfficiens"]
@english_summary "God knows things other than Himself because knowing Himself perfectly entails knowing His active power and every effect to which it extends."
-/
def thesis_I_q14_a5 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ x : U,
    S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    S.potentiaActiva S.deus x →
    S.intelligit S.deus x

/--
@provenance st_id="I.q14.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CognitioPropria", "Essentia", "SecundumSe"]
@english_summary "God knows things other than Himself by proper knowledge of each creature's distinct perfection, not merely in general."
-/
def thesis_I_q14_a6 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ x : U,
    S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    S.potentiaActiva S.deus x →
    S.cognitioPropria S.deus x

/--
@provenance st_id="I.q14.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ScientiaDiscursiva", "Motus", "ActusPurus"]
@english_summary "God's knowledge is not discursive: He sees all things simultaneously in one simple act through His own essence, without successive movement of reason."
-/
def thesis_I_q14_a7 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ¬ S.scientiaDiscursiva S.deus ∧ ¬ S.perMotumSuccessivum S.deus

/--
@provenance st_id="I.q14.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Causa", "ScientiaApprobationis", "Voluntas"]
@english_summary "God's knowledge is the cause of things insofar as His will is conjoined to it (scientia approbationis)."
-/
def thesis_I_q14_a8 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ x : U,
    S.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    S.voluntasConiuncta S.deus x →
    S.causaRerumPerScientiam S.deus x

/--
@provenance st_id="I.q14.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ScientiaVisionis", "ScientiaSimplicisIntelligentiae", "Ens", "PotentiaActiva"]
@english_summary "God knows things that are not currently in act: past/future actuals by scientia visionis, and purely possible things by scientia simplicis intelligentiae."
-/
def thesis_I_q14_a9 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ x : U,
    ¬ S.existitInActu x →
    S.possibileInPotentiaDei x →
    (S.scientiaVisionis S.deus x ∨ S.scientiaSimplicisIntell S.deus x) ∧
    S.intelligit S.deus x

/--
@provenance st_id="I.q14.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Malum", "Bonum", "Privatio", "ScientiaApprobationis"]
@english_summary "God knows evil things not through an idea of evil itself, but through the opposite good of which evil is the privation, without causing evil by scientia approbationis."
-/
def thesis_I_q14_a10 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ m : U,
    S.estMalum m →
    ∃ b : U,
      S.bonumOppositum b m ∧
      S.scitPerOppositum S.deus m ∧
      ¬ S.scientiaApprobationis S.deus m

/--
@provenance st_id="I.q14.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Singularia", "MateriaPrima", "Causa"]
@english_summary "God knows singular things directly and properly because His causal knowledge extends to both form and individuating matter."
-/
def thesis_I_q14_a11 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ s : U,
    S.estSingulare s →
    S.scitSingulariter S.deus s ∧ S.cognitioPropria S.deus s

/--
@provenance st_id="I.q14.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinita", "Motus", "Virtus"]
@english_summary "God knows infinite things simultaneously in His infinite essence, without successive traversal."
-/
def thesis_I_q14_a12 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.scitInfinita S.deus ∧ ¬ S.perMotumSuccessivum S.deus

/--
@provenance st_id="I.q14.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Contingens", "FuturumContingens", "NecessariumAbsolute", "NecessariumExSuppositione"]
@english_summary "God knows future contingent things infallibly as present in His eternity; divine knowledge implies only suppositional necessity, not absolute necessity, preserving contingency."
-/
def thesis_I_q14_a13 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ x : U,
    S.futurumContingens x →
    S.praesensInAeternitate x ∧
    S.intelligit S.deus x ∧
    S.modalis.necessariumExSuppositione (S.eventus x) ∧
    ¬ S.modalis.necessariumAbsolute (S.eventus x) ∧
    S.contingens (S.eventus x)

/--
@provenance st_id="I.q14.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Enuntiabile", "Simpliciter", "CompositioEtDivisio"]
@english_summary "God knows all enunciables (propositions), yet not by composing and dividing in His own intellect, but through His single simple act of understanding."
-/
def thesis_I_q14_a14 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (∀ e : S.Enuntiabile, S.scitEnuntiabile S.deus e) ∧
  ¬ S.componendoEtDividendo S.deus

/--
@provenance st_id="I.q14.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Scientia", "Invariabilis", "Simpliciter", "SecundumQuid", "ResScita", "Tempus"]
@english_summary "God's knowledge is immutable simpliciter, while the things known vary over time (conceded secundum quid). Non-bijective Disputatio: RES_1 distinguishes OBJ_1 secundum quid, RES_2 distinguishes OBJ_2 secundum quid, and RES_3 concedes OBJ_3 secundum quid."
-/
def thesis_I_q14_a15 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (¬ S.scientiaVariabilis.simpliciter S.deus ∧
   (∃ (x : U) (t : S.Tempus), S.resScitaMutabilis x t) ∧
   S.scientiaVariabilis.secundumQuid RespectusI_Q13_Q14.resScita S.deus) ∧
  (S.disputatio_q14_a15_res1.sourceLabel = "RES_1" ∧
   S.disputatio_q14_a15_res1.targetLabel = "OBJ_1" ∧
   S.disputatio_q14_a15_res1.tag = ResolutionTag.distinguishedSecundumQuid ∧
   S.disputatio_q14_a15_res1.proposition) ∧
  (S.disputatio_q14_a15_res2.sourceLabel = "RES_2" ∧
   S.disputatio_q14_a15_res2.targetLabel = "OBJ_2" ∧
   S.disputatio_q14_a15_res2.tag = ResolutionTag.distinguishedSecundumQuid ∧
   S.disputatio_q14_a15_res2.proposition) ∧
  (S.disputatio_q14_a15_res3.sourceLabel = "RES_3" ∧
   S.disputatio_q14_a15_res3.targetLabel = "OBJ_3" ∧
   S.disputatio_q14_a15_res3.tag = ResolutionTag.concededSecundumQuid ∧
   S.disputatio_q14_a15_res3.proposition)

/--
@provenance st_id="I.q14.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ScientiaSpeculativa", "ScientiaPractica", "OrdoAdOpus", "Simpliciter", "SecundumQuid"]
@english_summary "God has purely speculative knowledge of Himself and unactualized possibles, and both speculative (by mode) and practical (by order to work) knowledge of creatures. Non-bijective Disputatio: RES_1 refutes OBJ_1, RES_2 distinguishes OBJ_2 secundum quid, and RES_3 qualifies SC_1."
-/
def thesis_I_q14_a16 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (S.scientiaSpeculativa.simpliciter S.deus ∧
   ¬ S.scientiaPractica.simpliciter S.deus ∧
   S.scientiaPractica.secundumQuid RespectusI_Q13_Q14.ordoAdOpus S.deus) ∧
  (S.disputatio_q14_a16_res1.sourceLabel = "RES_1" ∧
   S.disputatio_q14_a16_res1.targetLabel = "OBJ_1" ∧
   S.disputatio_q14_a16_res1.tag = ResolutionTag.refutedPremise ∧
   S.disputatio_q14_a16_res1.proposition) ∧
  (S.disputatio_q14_a16_res2.sourceLabel = "RES_2" ∧
   S.disputatio_q14_a16_res2.targetLabel = "OBJ_2" ∧
   S.disputatio_q14_a16_res2.tag = ResolutionTag.distinguishedSecundumQuid ∧
   S.disputatio_q14_a16_res2.proposition) ∧
  (S.disputatio_q14_a16_res3.sourceLabel = "RES_3" ∧
   S.disputatio_q14_a16_res3.targetLabel = "SC_1" ∧
   S.disputatio_q14_a16_res3.tag = ResolutionTag.qualifiedSedContra ∧
   S.disputatio_q14_a16_res3.proposition)

end FormalSumma.BlindA.I_Q13_Q14_DeDeoUno
