import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I.q13.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Ens", "Esse", "MateriaPrima", "Simpliciter", "PerSe", "Essentia", "Conveniens", "RelatioRealis", "Natura", "SecundumSe", "Suppositum", "Substantia", "ActusPurus", "Virtus", "QuodIntelligitur", "PotentiaActiva", "Motus", "Contingens", "SecundumQuid"]
@english_summary "BlindB pure specification module for Summa Theologiae Prima Pars, qq. 13-14 (De Nominibus Dei & De Scientia Dei): 28 articles, including 5 non-bijective Disputatio structures."
-/

namespace FormalSumma.BlindB.I_Q13_Q14_DeDeoUno

open FormalSumma.Kernel

/-- Disputatio relation tags capturing many-to-many and direct-respondeo mappings. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | concededSecundumQuid
  | directRespInRespondeo
  deriving DecidableEq, Repr

/-- Source locus categories inside a Scholastic *disputatio* article. -/
inductive LocusDisputationis where
  | obj1 | obj2 | obj3
  | sc1
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Three ways the name *Deus* is applied in *ST* I, q. 13, a. 10. -/
inductive ModusNominisDei where
  | perNaturam
  | perParticipationem
  | secundumOpinionem
  deriving DecidableEq, Repr

/-- Temporal and modal status of objects known by God (*ST* I, q. 14, a. 9). -/
inductive StatusTemporalis where
  | praeteritum
  | praesens
  | futurum
  | merePossibile
  deriving DecidableEq, Repr

/-- Division of divine knowledge into speculative, actually practical, and virtually practical (*ST* I, q. 14, a. 16). -/
inductive GenusScientiae where
  | speculativa
  | practicaActualis
  | practicaVirtualis
  deriving DecidableEq, Repr

/-- Respects used in *secundum quid* qualifications for naming and divine knowledge. -/
inductive RespectusPredicationis where
  | resSignificata
  | modusSignificandi
  | impositioNominis
  | quoadNos
  | quoadSe
  | exParteCreaturae
  | exParteDei
  | secundumCausasProximas
  | secundumAeternitatem
  | secundumIdQuodScitur
  | secundumActumSciendi
  deriving DecidableEq, Repr

/-- Pure specification signature for *ST* I, qq. 13-14 over a domain universe `U`. -/
structure SpecI_Q13_Q14_DeDeoUno (U : Type) where
  -- Core Kernel anchors
  ontologia                    : OntologiaPrima U
  modalis                      : OrdoModalis
  deus                         : U
  deus_est_actusPurus          : ontologia.gradus deus = GradusEntis.actusPurusDeus
  essentiaDei                  : Essentia U
  esseDei                      : Esse U
  naturaDei                    : Natura U
  suppositumDei                : Suppositum U
  -- Semantic / logical carriers
  Nomen                        : Type
  Propositio                   : Type
  SpeciesIntelligibilis        : Type
  Tempus                       : Type
  distinctioNominum            : DistinctioReEtRatione Nomen

  -- Q.13: De Nominibus Dei
  nomenDeus                    : Nomen
  nomenQuiEst                  : Nomen
  nominabilis                  : U → Prop
  nomenNominat                 : Nomen → U → Prop
  nominatExCreaturis           : Nomen → U → Prop
  comprehenditEssentiam        : Nomen → U → Prop
  ratioNominis                 : Nomen → Ratio
  estPerfectioPura             : Nomen → Prop
  praedicaturSubstantialiter   : Nomen → U → Prop
  repraesentatAdaequate        : Nomen → U → Prop
  estTantumCausale             : Nomen → Prop
  estTantumNegativum           : Nomen → Prop
  praedicaturProprie           : QualifiedPred (Nomen × U) RespectusPredicationis
  praedicaturMetaphorice       : Nomen → U → Prop
  synonyma                     : Nomen → Nomen → Prop
  significatIdemRe             : Nomen → Nomen → U → Prop
  modusPraedicationisInter     : Nomen → U → U → AnalogiaEntis
  priorInPraedicatione         : RespectusPredicationis → Nomen → U → U → Prop
  implicatRelationemAdCreat    : Nomen → Prop
  praedicaturExTempore         : Nomen → U → Prop
  relatioRealisIn              : U → U → Prop
  relatioRationisIn            : U → U → Prop
  mutaturRealiter              : U → Prop
  impositumAbOperatione        : Nomen → Prop
  significatNaturam            : Nomen → Natura U → Prop
  estCommunicabile             : QualifiedPred Nomen RespectusPredicationis
  naturaEstIncommunicabilis    : Natura U → Prop
  analogiaNominisDeus          : ModusNominisDei → ModusNominisDei → AnalogiaEntis
  participatRatioProvidentiae  : ModusNominisDei → Prop
  significatIpsumEsse          : Nomen → Prop
  determinatModumEssendi       : Nomen → Prop
  cosignificatPraesens         : Nomen → Prop
  maximePropriumNomenDei       : Nomen → Prop
  estAffirmativa               : Propositio → Prop
  estDeDeo                     : Propositio → Prop
  estVera                      : Propositio → Prop
  compositioInIntellectu       : Propositio → Prop
  compositioInRe               : Propositio → Prop

  -- Q.14: De Scientia Dei
  scientiaStatus               : QualifiedPred U RespectusPredicationis
  estImmaterialis              : U → Prop
  cognoscens                   : U → Prop
  inGraduPerfectissimo         : U → Prop
  intelligit                   : U → U → Prop
  mediumCognoscendi            : U → CognitioMedium U SpeciesIntelligibilis
  identicumCumEssentia         : SpeciesIntelligibilis → U → Prop
  comprehendit                 : U → U → Prop
  virtusCognoscendiAdaequat    : U → U → Prop
  estSubstantia                : U → U → Prop
  estActusImmanens             : U → Prop
  intelligereUtEns             : U → U
  estCreatura                  : U → Prop
  virtusActivaExtenditurAd     : U → U → Prop
  cognoscitProprie             : U → U → Prop
  ratioPropriaIn               : U → U → Prop
  cognitioEstDiscursiva        : U → Prop
  cognoscitSimulInUno          : U → Prop
  causaRerumPerScientiam       : U → U → Prop
  voluntasConiuncta            : U → Prop
  statusTemporalis             : U → StatusTemporalis
  scitVisione                  : U → U → Prop
  scitSimpliciIntelligentia    : U → U → Prop
  estMalum                     : U → Prop
  estPrivatioBoni              : U → Prop
  habetPropriamRationemInDeo   : U → Prop
  bonumOppositum               : U → U
  estSingulare                 : U → Prop
  estInfinitumMultitudine      : U → Prop
  potestScireInfinita          : U → Prop
  estContingens                : U → Prop
  estFuturum                   : U → Prop
  scitInfallibiliter           : U → U → Prop
  praesensInAeternitate        : U → U → Prop
  enuntiabileDe                : Propositio → Prop
  scitEnuntiabile              : U → Propositio → Prop
  scitComponendoEtDividendo    : U → Propositio → Prop
  scientiaVariabilis           : QualifiedPred U RespectusPredicationis
  habetScientiamGenus          : U → U → GenusScientiae → Prop
  estFaciendumABeo             : U → U → Prop
  potestFieriABeo              : U → U → Prop
  numquamFiet                  : U → Prop

  -- Explicit Non-Bijective Disputatio Mappings (5 articles)
  disp_I_q13_a4                : LocusDisputationis → LocusDisputationis → Option ModusResponsionis
  disp_I_q13_a10               : LocusDisputationis → LocusDisputationis → Option ModusResponsionis
  directResp_I_q13_a10         : LocusDisputationis → Prop
  disp_I_q14_a4                : LocusDisputationis → LocusDisputationis → Option ModusResponsionis
  directResp_I_q14_a4          : LocusDisputationis → Prop
  disp_I_q14_a15               : LocusDisputationis → LocusDisputationis → Option ModusResponsionis
  disp_I_q14_a16               : LocusDisputationis → LocusDisputationis → Option ModusResponsionis

-- ============================================================================
-- QUESTION 13: DE NOMINIBUS DEI (I.q13.a1 – I.q13.a12)
-- ============================================================================

/--
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Nomen", "Essentia", "Ratio", "ModusSignificandi", "Creatura"]
@english_summary "God can be named by us from creatures, insofar as our intellect knows Him through created effects, yet no human name comprehends or expresses His essence as it is in itself."
-/
def thesis_I_q13_a1 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.nominabilis S.deus ∧
  (∃ n : S.Nomen, S.nomenNominat n S.deus ∧ S.nominatExCreaturis n S.deus) ∧
  (∀ n : S.Nomen, S.nomenNominat n S.deus → ¬ S.comprehenditEssentiam n S.deus)

/--
@provenance st_id="I.q13.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Ratio", "Nomen", "Simpliciter"]
@english_summary "Absolute perfection names are predicated of God substantially, not merely causally or negatively, although they fall short of representing the divine substance adequately."
-/
def thesis_I_q13_a2 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∃ n : S.Nomen,
    S.estPerfectioPura n ∧
    S.praedicaturSubstantialiter n S.deus ∧
    ¬ S.estTantumCausale n ∧
    ¬ S.estTantumNegativum n ∧
    ¬ S.repraesentatAdaequate n S.deus

/--
@provenance st_id="I.q13.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SecundumQuid", "Simpliciter", "ResSignificata", "ModusSignificandi", "Perfectio"]
@english_summary "Some names are predicated of God properly with respect to the perfection signified, while their mode of signifying belongs properly to creatures; other names are predicated metaphorically."
-/
def thesis_I_q13_a3 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (∃ n : S.Nomen,
    S.estPerfectioPura n ∧
    S.praedicaturProprie.secundumQuid RespectusPredicationis.resSignificata (n, S.deus) ∧
    ¬ S.praedicaturProprie.secundumQuid RespectusPredicationis.modusSignificandi (n, S.deus) ∧
    ¬ S.praedicaturMetaphorice n S.deus) ∧
  (∃ m : S.Nomen, S.praedicaturMetaphorice m S.deus)

/--
@provenance st_id="I.q13.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "IdemRe", "DifferensRatione", "Essentia", "SecundumQuid"]
@english_summary "Multiple names attributed to God are not synonymous: they signify the single simple divine essence (idem re), yet under distinct intellective rationes (differens ratione). Non-bijective Disputatio: RES_1 jointly refutes OBJ_1, OBJ_2, OBJ_3; RES_2 distinguishes OBJ_3 secundum quid."
-/
def thesis_I_q13_a4 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (∃ n₁ n₂ : S.Nomen,
    S.nomenNominat n₁ S.deus ∧
    S.nomenNominat n₂ S.deus ∧
    S.significatIdemRe n₁ n₂ S.deus ∧
    S.distinctioNominum.idemRe n₁ n₂ ∧
    S.distinctioNominum.differensRatione n₁ n₂ ∧
    S.ratioNominis n₁ ≠ S.ratioNominis n₂ ∧
    ¬ S.synonyma n₁ n₂) ∧
  (S.disp_I_q13_a4 LocusDisputationis.res1 LocusDisputationis.obj1 = some ModusResponsionis.refutedPremise ∧
   S.disp_I_q13_a4 LocusDisputationis.res1 LocusDisputationis.obj2 = some ModusResponsionis.refutedPremise ∧
   S.disp_I_q13_a4 LocusDisputationis.res1 LocusDisputationis.obj3 = some ModusResponsionis.refutedPremise ∧
   S.disp_I_q13_a4 LocusDisputationis.res2 LocusDisputationis.obj3 = some ModusResponsionis.distinguishedSecundumQuid)

/--
@provenance st_id="I.q13.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Univocum", "Aequivocum", "Ratio", "Esse", "Essentia"]
@english_summary "Names applied to God and creatures are predicated neither univocally nor purely equivocally, but analogically according to a proportion to God as principle."
-/
def thesis_I_q13_a5 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ (n : S.Nomen) (c : U),
    S.estPerfectioPura n →
    S.estCreatura c →
    S.modusPraedicationisInter n S.deus c ≠ AnalogiaEntis.univocum ∧
    S.modusPraedicationisInter n S.deus c ≠ AnalogiaEntis.aequivocum ∧
    (S.modusPraedicationisInter n S.deus c = AnalogiaEntis.analogiaAttributionis ∨
     S.modusPraedicationisInter n S.deus c = AnalogiaEntis.analogiaProportionalitatis)

/--
@provenance st_id="I.q13.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "ResSignificata", "ImpositioNominis", "QuoadNos", "QuoadSe"]
@english_summary "Analogous perfection names are predicated primarily of God as to the thing signified (ontologically prior), but primarily of creatures as to the imposition of the name (quoad nos)."
-/
def thesis_I_q13_a6 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ (n : S.Nomen) (c : U),
    S.estPerfectioPura n →
    S.estCreatura c →
    ¬ S.praedicaturMetaphorice n S.deus →
    S.priorInPraedicatione RespectusPredicationis.resSignificata n S.deus c ∧
    S.priorInPraedicatione RespectusPredicationis.impositioNominis n c S.deus

/--
@provenance st_id="I.q13.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["RelatioRealis", "RelatioRationis", "ExTempore", "Mutatio", "ActusPurus"]
@english_summary "Names implying relation to creatures are predicated of God temporally because the relation is real in the creature and rational only in God, entailing no real change in God."
-/
def thesis_I_q13_a7 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ (n : S.Nomen) (c : U),
    S.implicatRelationemAdCreat n →
    S.estCreatura c →
    S.praedicaturExTempore n S.deus ∧
    S.relatioRealisIn c S.deus ∧
    S.relatioRationisIn S.deus c ∧
    ¬ S.relatioRealisIn S.deus c ∧
    ¬ S.mutaturRealiter S.deus

/--
@provenance st_id="I.q13.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Operatio", "Essentia", "Ratio"]
@english_summary "The name 'God' (Deus) is imposed from an operation (universal providence), yet it signifies the divine nature itself rather than merely the operation."
-/
def thesis_I_q13_a8 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.impositumAbOperatione S.nomenDeus ∧
  S.significatNaturam S.nomenDeus S.naturaDei ∧
  S.praedicaturSubstantialiter S.nomenDeus S.deus

/--
@provenance st_id="I.q13.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Simpliciter", "SecundumQuid", "Communicabilis"]
@english_summary "The name 'God' is incommunicable in reality because the divine nature is singular and subsistent, yet communicable according to opinion or by likeness and participation."
-/
def thesis_I_q13_a9 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.naturaEstIncommunicabilis S.naturaDei ∧
  ¬ S.estCommunicabile.simpliciter S.nomenDeus ∧
  S.estCommunicabile.secundumQuid RespectusPredicationis.exParteCreaturae S.nomenDeus

/--
@provenance st_id="I.q13.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Natura", "Participatio", "Ratio", "SecundumQuid"]
@english_summary "The name 'God' applied by nature, by participation, and according to opinion is predicated analogically (not univocally or purely equivocally), ordered to God by nature. Non-bijective Disputatio: RES_1 distinguishes OBJ_1; RES_2 qualifies SC_1; RES_3 refutes OBJ_3; OBJ_2 answered directly in respondeo."
-/
def thesis_I_q13_a10 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (∀ m : ModusNominisDei,
    S.participatRatioProvidentiae m ∧
    (m ≠ ModusNominisDei.perNaturam →
      S.analogiaNominisDeus ModusNominisDei.perNaturam m = AnalogiaEntis.analogiaAttributionis)) ∧
  (S.disp_I_q13_a10 LocusDisputationis.res1 LocusDisputationis.obj1 = some ModusResponsionis.distinguishedSecundumQuid ∧
   S.disp_I_q13_a10 LocusDisputationis.res2 LocusDisputationis.sc1 = some ModusResponsionis.qualifiedSedContra ∧
   S.disp_I_q13_a10 LocusDisputationis.res3 LocusDisputationis.obj3 = some ModusResponsionis.refutedPremise ∧
   S.directResp_I_q13_a10 LocusDisputationis.obj2 ∧
   (∀ r : LocusDisputationis, S.disp_I_q13_a10 r LocusDisputationis.obj2 = none))

/--
@provenance st_id="I.q13.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "ActusPurus", "Nomen", "Aeternitas"]
@english_summary "'HE WHO IS' (QUI EST) is the most proper name of God because it signifies ipsum esse itself (identical with God's essence), determines no restricted mode of being, and cosignifies the present tense fitting eternity."
-/
def thesis_I_q13_a11 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.significatIpsumEsse S.nomenQuiEst ∧
  ¬ S.determinatModumEssendi S.nomenQuiEst ∧
  S.cosignificatPraesens S.nomenQuiEst ∧
  S.ontologia.esseIdemCumEssentia S.deus ∧
  S.maximePropriumNomenDei S.nomenQuiEst

/--
@provenance st_id="I.q13.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Propositio", "Simpliciter", "IdemRe", "Ratio", "Essentia"]
@english_summary "True affirmative propositions can be formed about God: the composition belongs to the intellect's mode of apprehending, while the reality signified remains wholly simple and unified."
-/
def thesis_I_q13_a12 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∃ p : S.Propositio,
    S.estAffirmativa p ∧
    S.estDeDeo p ∧
    S.estVera p ∧
    S.compositioInIntellectu p ∧
    ¬ S.compositioInRe p

-- ============================================================================
-- QUESTION 14: DE SCIENTIA DEI (I.q14.a1 – I.q14.a16)
-- ============================================================================

/--
@provenance st_id="I.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Scientia", "Immaterialitas", "ActusPurus", "MateriaPrima", "Simpliciter"]
@english_summary "Knowledge exists in God in the highest degree because immateriality is the root of cognition, and God as pure act is utterly free from matter and passive potency."
-/
def thesis_I_q14_a1 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.estImmaterialis S.deus ∧
  ¬ S.ontologia.materiaPrima S.deus ∧
  ¬ S.ontologia.habetPotentiamPass S.deus ∧
  S.scientiaStatus.simpliciter S.deus ∧
  S.inGraduPerfectissimo S.deus

/--
@provenance st_id="I.q14.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuodIntelligitur", "QuoIntelligitur", "Essentia", "PerSe", "ActusPurus"]
@english_summary "God understands Himself through Himself: His object of understanding (quod intelligitur) and His intelligible species (quo intelligitur) are both identical with His own essence."
-/
def thesis_I_q14_a2 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.intelligit S.deus S.deus ∧
  (S.mediumCognoscendi S.deus).quodIntelligitur = S.deus ∧
  S.identicumCumEssentia (S.mediumCognoscendi S.deus).quoIntelligitur S.deus

/--
@provenance st_id="I.q14.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Scientia", "Essentia", "Simpliciter"]
@english_summary "God comprehends Himself perfectly because His infinite power of knowing is completely equal to His infinite knowability."
-/
def thesis_I_q14_a3 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.virtusCognoscendiAdaequat S.deus S.deus ∧
  S.comprehendit S.deus S.deus

/--
@provenance st_id="I.q14.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Esse", "Essentia", "ActusPurus", "PerSe"]
@english_summary "God's act of understanding is His very substance and His esse, since understanding is an immanent act and God excludes all potency-act composition. Non-bijective Disputatio: RES_1 refutes OBJ_1; RES_2 refutes OBJ_2; OBJ_3 answered directly in respondeo."
-/
def thesis_I_q14_a4 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (S.estActusImmanens (S.intelligereUtEns S.deus) ∧
   S.estSubstantia (S.intelligereUtEns S.deus) S.deus ∧
   S.ontologia.esseIdemCumEssentia S.deus ∧
   ¬ S.ontologia.habetPotentiamPass S.deus) ∧
  (S.disp_I_q14_a4 LocusDisputationis.res1 LocusDisputationis.obj1 = some ModusResponsionis.refutedPremise ∧
   S.disp_I_q14_a4 LocusDisputationis.res2 LocusDisputationis.obj2 = some ModusResponsionis.refutedPremise ∧
   S.directResp_I_q14_a4 LocusDisputationis.obj3 ∧
   (∀ r : LocusDisputationis, S.disp_I_q14_a4 r LocusDisputationis.obj3 = none))

/--
@provenance st_id="I.q14.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "PotentiaActiva", "Creatura", "Essentia"]
@english_summary "God necessarily knows things other than Himself because by perfectly knowing His own essence and active power, He knows every effect to which His power extends."
-/
def thesis_I_q14_a5 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ c : U,
    S.estCreatura c →
    S.virtusActivaExtenditurAd S.deus c ∧
    S.intelligit S.deus c

/--
@provenance st_id="I.q14.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Essentia", "Creatura", "Scientia"]
@english_summary "God knows things other than Himself by proper and distinct knowledge, not merely in general, since each creature's proper perfection pre-exists according to its proper ratio in the divine essence."
-/
def thesis_I_q14_a6 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ c : U,
    S.estCreatura c →
    S.ratioPropriaIn c S.deus ∧
    S.cognoscitProprie S.deus c

/--
@provenance st_id="I.q14.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Scientia", "Motus", "ActusPurus", "Simpliciter"]
@english_summary "God's knowledge is not discursive, neither by succession nor by causal inference from principles to conclusions; He sees all things simultaneously in one single act through His essence."
-/
def thesis_I_q14_a7 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ¬ S.cognitioEstDiscursiva S.deus ∧
  S.cognoscitSimulInUno S.deus

/--
@provenance st_id="I.q14.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaEfficiens", "Voluntas", "Scientia", "Creatura"]
@english_summary "God's knowledge is the cause of things insofar as His will is joined to it, ordering intelligible forms to production."
-/
def thesis_I_q14_a8 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.voluntasConiuncta S.deus ∧
  (∀ c : U, S.estCreatura c → S.causaRerumPerScientiam S.deus c)

/--
@provenance st_id="I.q14.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ScientiaVisionis", "ScientiaSimplicisIntelligentiae", "Esse", "Possibile"]
@english_summary "God knows things that do not actually exist: past, present, and future actuals by knowledge of vision, and merely possible non-actuals by knowledge of simple intelligence."
-/
def thesis_I_q14_a9 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ x : U,
    (S.statusTemporalis x = StatusTemporalis.praeteritum ∨
     S.statusTemporalis x = StatusTemporalis.praesens ∨
     S.statusTemporalis x = StatusTemporalis.futurum →
      S.scitVisione S.deus x) ∧
    (S.statusTemporalis x = StatusTemporalis.merePossibile →
      S.scitSimpliciIntelligentia S.deus x ∧ ¬ S.scitVisione S.deus x)

/--
@provenance st_id="I.q14.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Malum", "Privatio", "Ratio", "Bonum", "Scientia"]
@english_summary "God knows evil things not through a proper positive idea or ratio of evil in Himself (since evil is a privation), but through the good to which the evil is opposed."
-/
def thesis_I_q14_a10 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ m : U,
    S.estMalum m →
    S.estPrivatioBoni m ∧
    ¬ S.habetPropriamRationemInDeo m ∧
    S.intelligit S.deus (S.bonumOppositum m) ∧
    S.intelligit S.deus m

/--
@provenance st_id="I.q14.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Singulare", "MateriaPrima", "FormaSubstantialis", "CausaEfficiens"]
@english_summary "God knows singular material things because His knowledge is causal and extends to both form and matter, the principle of individuation."
-/
def thesis_I_q14_a11 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ s : U,
    S.estSingulare s →
    S.causaRerumPerScientiam S.deus s ∧
    S.cognoscitProprie S.deus s

/--
@provenance st_id="I.q14.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Infinitum", "ScientiaSimplicisIntelligentiae", "Essentia", "Virtus"]
@english_summary "God knows infinite things (including infinitely many possible creatures) by His infinite essence and knowledge of simple intelligence."
-/
def thesis_I_q14_a12 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  S.potestScireInfinita S.deus ∧
  (∀ x : U, S.estInfinitumMultitudine x → S.scitSimpliciIntelligentia S.deus x)

/--
@provenance st_id="I.q14.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Contingens", "Aeternitas", "NecessariumAbsolute", "NecessariumExSuppositione"]
@english_summary "God knows future contingent things infallibly as present in His eternity, without collapsing their contingency into absolute metaphysical necessity (only suppositional necessity applies)."
-/
def thesis_I_q14_a13 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ x : U,
    S.estContingens x →
    S.estFuturum x →
    S.praesensInAeternitate x S.deus ∧
    S.scitInfallibiliter S.deus x ∧
    S.modalis.necessariumExSuppositione (S.scitInfallibiliter S.deus x) ∧
    ¬ S.modalis.necessariumAbsolute (S.statusTemporalis x = StatusTemporalis.praesens)

/--
@provenance st_id="I.q14.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Enuntiabile", "Propositio", "Simpliciter", "Scientia"]
@english_summary "God knows all enunciable propositions, yet not by composing and dividing in a discursive propositional act; He knows them through simple, unitary understanding."
-/
def thesis_I_q14_a14 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ∀ p : S.Propositio,
    S.enuntiabileDe p →
    S.estVera p →
    S.scitEnuntiabile S.deus p ∧
    ¬ S.scitComponendoEtDividendo S.deus p

/--
@provenance st_id="I.q14.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Immutabilis", "Substantia", "Contingens"]
@english_summary "God's knowledge is invariable simpliciter because it is identical with His immutable substance; secundum quid, variability may be spoken of only with respect to the mutable things known. Non-bijective Disputatio: RES_1 and RES_2 distinguish OBJ_1 and OBJ_2; RES_3 concedes OBJ_3 secundum quid."
-/
def thesis_I_q14_a15 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  (¬ S.scientiaVariabilis.simpliciter S.deus ∧
   S.scientiaVariabilis.secundumQuid RespectusPredicationis.secundumIdQuodScitur S.deus ∧
   ¬ S.scientiaVariabilis.secundumQuid RespectusPredicationis.secundumActumSciendi S.deus) ∧
  (S.disp_I_q14_a15 LocusDisputationis.res1 LocusDisputationis.obj1 = some ModusResponsionis.distinguishedSecundumQuid ∧
   S.disp_I_q14_a15 LocusDisputationis.res2 LocusDisputationis.obj2 = some ModusResponsionis.distinguishedSecundumQuid ∧
   S.disp_I_q14_a15 LocusDisputationis.res3 LocusDisputationis.obj3 = some ModusResponsionis.concededSecundumQuid)

/--
@provenance st_id="I.q14.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Scientia", "Speculativa", "Practica", "SecundumQuid", "Voluntas"]
@english_summary "God has purely speculative knowledge of Himself; both speculative and actually practical knowledge of things He makes; and speculative plus virtually practical knowledge of unmade possibles. Non-bijective Disputatio: RES_1 refutes OBJ_1; RES_2 distinguishes OBJ_2; RES_3 qualifies SC_1."
-/
def thesis_I_q14_a16 {U : Type} (S : SpecI_Q13_Q14_DeDeoUno U) : Prop :=
  ((S.habetScientiamGenus S.deus S.deus GenusScientiae.speculativa ∧
    ¬ S.habetScientiamGenus S.deus S.deus GenusScientiae.practicaActualis ∧
    ¬ S.habetScientiamGenus S.deus S.deus GenusScientiae.practicaVirtualis) ∧
   (∀ x : U, S.estFaciendumABeo S.deus x →
     S.habetScientiamGenus S.deus x GenusScientiae.speculativa ∧
     S.habetScientiamGenus S.deus x GenusScientiae.practicaActualis) ∧
   (∀ x : U, S.potestFieriABeo S.deus x → S.numquamFiet x →
     S.habetScientiamGenus S.deus x GenusScientiae.speculativa ∧
     S.habetScientiamGenus S.deus x GenusScientiae.practicaVirtualis ∧
     ¬ S.habetScientiamGenus S.deus x GenusScientiae.practicaActualis)) ∧
  (S.disp_I_q14_a16 LocusDisputationis.res1 LocusDisputationis.obj1 = some ModusResponsionis.refutedPremise ∧
   S.disp_I_q14_a16 LocusDisputationis.res2 LocusDisputationis.obj2 = some ModusResponsionis.distinguishedSecundumQuid ∧
   S.disp_I_q14_a16 LocusDisputationis.res3 LocusDisputationis.sc1 = some ModusResponsionis.qualifiedSedContra)

end FormalSumma.BlindB.I_Q13_Q14_DeDeoUno
