import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw

/-!
Spec-only BlindA formalization for `III_Q15_Q17_DeIncarnatione` (24 articles, S1_METAPHYSICS).
Covers the defects of soul assumed by Christ (III, q. 15), predication of divine and human
attributes via `communicatio idiomatum` and reduplication (III, q. 16), and the unity of Christ
in suppositum and `esse` (III, q. 17).
-/

namespace FormalSumma.BlindA.III_Q15_Q17_DeIncarnatione

open FormalSumma.Kernel

/-- Modes of taking the reduplication *secundum quod homo* (`ST III, q. 16, aa. 10-12`). -/
inductive ModusReduplicationis where
  | rationeNaturae
  | rationeSuppositi
  deriving DecidableEq, Repr

/-- Three ways of understanding the proposition *homo factus est Deus* (`ST III, q. 16, a. 7`). -/
inductive SensusHomoFactusEstDeus where
  | subiectumHumanumPraeexistens
  | suppositumAeternumUtFieri
  | terminusAssumptionisSecundumQuid
  deriving DecidableEq, Repr

/-- Explicit Disputatio mapping for non-bijective article `III.q15.a4` (3 OBJ, 1 SC, 3 RES; `RES_2` covers `OBJ_1`, `OBJ_2`, `OBJ_3`). -/
structure DisputatioQ15A4 where
  obj1 : Prop
  obj2 : Prop
  obj3 : Prop
  sedContra : Prop
  res1_refutes_obj1 : Prop
  res2_refutes_obj1 : Prop
  res2_refutes_obj2 : Prop
  res2_refutes_obj3 : Prop
  res3_refutes_obj3 : Prop

/-- Explicit Disputatio mapping for non-bijective article `III.q16.a7` (4 OBJ, 1 SC, 3 RES; `OBJ_3` answered directly in `respondeo`, `RES_3` covers `OBJ_4`). -/
structure DisputatioQ16A7 where
  obj1 : Prop
  obj2 : Prop
  obj3 : Prop
  obj4 : Prop
  sedContra : Prop
  res1_refutes_obj1 : Prop
  res2_refutes_obj2 : Prop
  directResp_answers_obj3 : Prop
  res3_refutes_obj4 : Prop

/-- Core Christological domain signature for `ST III, qq. 15-17` over universe `U`. -/
structure SpecIII_Q15_Q17_DeIncarnatione (U : Type) where
  ontologia : OntologiaPrima U
  ordoModalis : OrdoModalis
  distinctio : DistinctioReEtRatione U
  -- Primary Christological subjects and natures
  christus : U
  personaVerbi : U
  naturaDivinaObj : U
  naturaHumanaObj : U
  animaChristi : U
  corpusChristi : U
  suppositumChristi : Suppositum U
  naturaDivina : Natura U
  naturaHumana : Natura U
  essentiaDivina : Essentia U
  essentiaHumana : Essentia U
  esseDivinum : Esse U
  esseHumanumSecundumQuid : Esse U
  ratioDivinitatis : Ratio
  ratioHumanitatis : Ratio
  ratioSuppositiAeterni : Ratio
  ratioNaturaeHumanae : Ratio
  ratioPoenae : Ratio
  ratioCulpae : Ratio
  ratioScientiaeAcquisitae : Ratio
  ratioScientiaeDivinae : Ratio
  ratioZeli : Ratio
  ratioVitii : Ratio
  -- Hypostatic union coherence
  unioInHypostasi : Prop
  unioSecundumEssentiam : Prop
  duaeNaturaeDistinctae : Prop
  unusSuppositus : Prop
  personaVerbiEstChristus : distinctio.idemRe personaVerbi christus
  suppositumEstVerbum : suppositumChristi.subiectum = personaVerbi
  naturaDivinaEstDeus : ontologia.gradus naturaDivinaObj = GradusEntis.actusPurusDeus
  -- III.q15: Defects of soul assumed by Christ
  habetPeccatum : QualifiedPred U Ratio
  habetFomitemPeccati : U → Prop
  habetGratiamPlenam : U → Prop
  habetIgnorantiam : QualifiedPred U Ratio
  passioCorporalis : U → Prop
  passioAnimalisSubRatione : U → Prop
  passioAnimalisContraRationem : U → Prop
  animaPassibilis : QualifiedPred U Ratio
  disputatioQ15A4 : DisputatioQ15A4
  dolorSensibilis : U → Prop
  dispensatioDivinaNonRedundat : Prop
  tristitia : U → Prop
  gaudiumFruitionis : U → Prop
  timor : U → Prop
  timorExIncertitudineVelPeccato : U → Prop
  admiratio : QualifiedPred U Ratio
  ira : QualifiedPred U Ratio
  statusViaeChristi : StatusViae → Prop
  beatitudoInAnima : U → Prop
  corpusPassibileEtMortale : U → Prop
  -- III.q16: Predication, communicatio idiomatum, becoming, and reduplication
  praedicaturDeSupposito : U → (U → Prop) → Prop
  praedicaturDeNatura : U → (U → Prop) → Prop
  estDeus : U → Prop
  estHomo : U → Prop
  diciturHomoDominicus : U → Prop
  propriumNaturaeHumanae : U → Prop
  propriumNaturaeDivinae : U → Prop
  factusEstHomo : U → Prop
  mutatioInNaturaDivina : Prop
  homoFactusEstDeusSecundum : SensusHomoFactusEstDeus → Prop
  disputatioQ16A7 : DisputatioQ16A7
  estCreatura : QualifiedPred U Ratio
  incoepitEsse : QualifiedPred U Ratio
  estCreaturaSecundumQuodHomo : ModusReduplicationis → Prop
  estDeusSecundumQuodHomo : ModusReduplicationis → Prop
  estHypostasisSecundumQuodHomo : ModusReduplicationis → Prop
  -- III.q17: Unity of Christ in suppositum and esse
  christusUnumSimpliciter : Prop
  christusDuo : QualifiedPred U Ratio
  unumEssePersonale : Prop
  duoEssePersonalia : Prop
  esseSecundumQuidAdNaturaHumana : Prop
  possibileAssumereSinPeccato : ordoModalis.possibile (¬ habetPeccatum.simpliciter christus)
  conveniensAssumerePoenam : ordoModalis.conveniens (habetPeccatum.secundumQuid ratioPoenae christus)

/--
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "Simpliciter", "SecundumQuid", "Gratia", "Virtus", "Ratio", "Suppositum"]
@english_summary "There was no sin in Christ simpliciter; he assumed the penalty of sin secundum quid without guilt."
-/
def thesis_III_q15_a1 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.habetPeccatum.simpliciter S.christus ∧
  ¬ S.habetPeccatum.secundumQuid S.ratioCulpae S.christus ∧
  S.habetPeccatum.secundumQuid S.ratioPoenae S.christus ∧
  S.habetGratiamPlenam S.christus

/--
@provenance st_id="III.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FomesPeccati", "Gratia", "Virtus", "Ratio", "Motus"]
@english_summary "Because Christ possessed the fullness of grace and virtue keeping lower powers subject to reason, there was no fomes of sin in him."
-/
def thesis_III_q15_a2 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.habetGratiamPlenam S.christus → ¬ S.habetFomitemPeccati S.christus

/--
@provenance st_id="III.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ignorantia", "Simpliciter", "SecundumQuid", "Gratia", "Virtus", "Ratio"]
@english_summary "There was no ignorance simpliciter in Christ as a privation of due knowledge, distinguished from absence of acquired experiential knowledge secundum quid."
-/
def thesis_III_q15_a3 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.habetGratiamPlenam S.christus →
  ¬ S.habetIgnorantiam.simpliciter S.christus ∧
  ¬ S.habetIgnorantiam.secundumQuid S.ratioScientiaeDivinae S.christus

/--
@provenance st_id="III.q15.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Passibilis", "PerAccidens", "SecundumQuid", "Simpliciter", "Ratio"]
@english_summary "Christ's soul was passible both by bodily passion per accidens and by animal passion regulated by reason, never overwhelming reason; encodes non-bijective Disputatio where RES_2 refutes OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_III_q15_a4 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (S.passioCorporalis S.animaChristi ∧
    S.passioAnimalisSubRatione S.animaChristi ∧
    ¬ S.passioAnimalisContraRationem S.animaChristi ∧
    S.animaPassibilis.secundumQuid S.ratioNaturaeHumanae S.animaChristi) ∧
  (S.disputatioQ15A4.res1_refutes_obj1 ∧
    S.disputatioQ15A4.res2_refutes_obj1 ∧
    S.disputatioQ15A4.res2_refutes_obj2 ∧
    S.disputatioQ15A4.res2_refutes_obj3 ∧
    S.disputatioQ15A4.res3_refutes_obj3) ∧
  (S.disputatioQ15A4.sedContra →
    (¬ S.disputatioQ15A4.obj1 ∧ ¬ S.disputatioQ15A4.obj2 ∧ ¬ S.disputatioQ15A4.obj3))

/--
@provenance st_id="III.q15.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DolorSensibilis", "Passibilis", "Anima", "Corpus", "Ratio"]
@english_summary "True sensible pain was in Christ through bodily hurt and its apprehension in the sensitive appetite, under divine dispensation preventing overflow of fruition."
-/
def thesis_III_q15_a5 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.dispensatioDivinaNonRedundat →
  S.dolorSensibilis S.christus ∧ S.corpusPassibileEtMortale S.christus

/--
@provenance st_id="III.q15.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Tristitia", "Beatitudo", "Gaudium", "Anima", "Ratio"]
@english_summary "True sorrow existed in Christ alongside beatific joy of fruition because by divine dispensation higher joy did not overflow into the lower sensitive appetite."
-/
def thesis_III_q15_a6 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.dispensatioDivinaNonRedundat →
  S.tristitia S.christus ∧ S.gaudiumFruitionis S.animaChristi

/--
@provenance st_id="III.q15.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Timor", "Tristitia", "Anima", "Ratio", "Peccatum"]
@english_summary "Fear of apprehended future evil existed in Christ's sensitive appetite without uncertainty, sin, or loss of rational governance."
-/
def thesis_III_q15_a7 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.timor S.christus ∧ ¬ S.timorExIncertitudineVelPeccato S.christus

/--
@provenance st_id="III.q15.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Admiratio", "Simpliciter", "SecundumQuid", "Ratio", "Scientia"]
@english_summary "Christ had no wonder with respect to divine or infused knowledge, though wonder could occur secundum quid with respect to newly encountered experimental knowledge."
-/
def thesis_III_q15_a8 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.admiratio.secundumQuid S.ratioScientiaeDivinae S.christus ∧
  S.admiratio.secundumQuid S.ratioScientiaeAcquisitae S.christus

/--
@provenance st_id="III.q15.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ira", "Vitium", "Zelus", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Vicious unregulated anger was absent from Christ, whereas righteous anger through zeal governed by reason was present in him."
-/
def thesis_III_q15_a9 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.ira.secundumQuid S.ratioVitii S.christus ∧
  S.ira.secundumQuid S.ratioZeli S.christus

/--
@provenance st_id="III.q15.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "Comprehensor", "Beatitudo", "Anima", "Corpus"]
@english_summary "Christ was simultaneously a wayfarer in his passible body tending to immortality and a comprehensor in his soul possessing beatific fruition."
-/
def thesis_III_q15_a10 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.statusViaeChristi StatusViae.inVia ∧
  S.statusViaeChristi StatusViae.comprehensorBeatus ∧
  S.corpusPassibileEtMortale S.christus ∧
  S.beatitudoInAnima S.animaChristi

/--
@provenance st_id="III.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Deus", "Homo", "Hypostasis", "Suppositum", "Natura", "Simpliciter"]
@english_summary "The proposition 'God is man' is true properly and simpliciter because both divine and human natures subsist in the one hypostasis of the Word."
-/
def thesis_III_q16_a1 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (S.unioInHypostasi ∧ S.duaeNaturaeDistinctae) →
  S.praedicaturDeSupposito S.personaVerbi S.estHomo

/--
@provenance st_id="III.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Homo", "Deus", "Hypostasis", "Suppositum", "Natura"]
@english_summary "The proposition 'Man is God' is true properly because 'man' supposits for the one divine hypostasis subsisting in human nature."
-/
def thesis_III_q16_a2 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (S.unioInHypostasi ∧ S.unusSuppositus) →
  S.praedicaturDeSupposito S.christus S.estDeus

/--
@provenance st_id="III.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["HomoDominicus", "Suppositum", "Persona", "Natura"]
@english_summary "Christ must not be called a 'lordly man' (homo dominicus) because the denomination implies extrinsic belonging and a distinct subject from the Lord."
-/
def thesis_III_q16_a3 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.unusSuppositus → ¬ S.diciturHomoDominicus S.christus

/--
@provenance st_id="III.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CommunicatioIdiomatum", "Hypostasis", "Suppositum", "Natura", "Persona"]
@english_summary "What belongs to the human nature may be predicated concretely of the Son of God, and vice versa, because both terms supposit for the same single hypostasis."
-/
def thesis_III_q16_a4 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (S.unioInHypostasi ∧ S.distinctio.idemRe S.personaVerbi S.christus) →
  S.praedicaturDeSupposito S.personaVerbi S.propriumNaturaeHumanae ∧
  S.praedicaturDeSupposito S.christus S.propriumNaturaeDivinae

/--
@provenance st_id="III.q16.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Hypostasis", "CommunicatioIdiomatum"]
@english_summary "Abstract predicates proper to the human nature cannot be predicated of the Divine Nature, nor divine predicates of the human nature, since the natures remain distinct."
-/
def thesis_III_q16_a5 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.duaeNaturaeDistinctae →
  ¬ S.praedicaturDeNatura S.naturaDivinaObj S.propriumNaturaeHumanae ∧
  ¬ S.praedicaturDeNatura S.naturaHumanaObj S.propriumNaturaeDivinae

/--
@provenance st_id="III.q16.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FactusEstHomo", "Motus", "Natura", "Hypostasis", "SecundumQuid"]
@english_summary "'God was made man' is true because the eternal Son began to subsist in human nature, without any mutation occurring in the immutable Divine Nature."
-/
def thesis_III_q16_a6 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.factusEstHomo S.personaVerbi ∧ ¬ S.mutatioInNaturaDivina

/--
@provenance st_id="III.q16.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["HomoFactusEstDeus", "Suppositum", "Natura", "SecundumQuid"]
@english_summary "'Man was made God' is false of a preexisting human subject and of the eternal suppositum, and holds only in the qualified sense of human nature assumed into God; encodes non-bijective Disputatio with OBJ_3 answered directly in respondeo and RES_3 refuting OBJ_4."
-/
def thesis_III_q16_a7 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (¬ S.homoFactusEstDeusSecundum SensusHomoFactusEstDeus.subiectumHumanumPraeexistens ∧
    ¬ S.homoFactusEstDeusSecundum SensusHomoFactusEstDeus.suppositumAeternumUtFieri ∧
    S.homoFactusEstDeusSecundum SensusHomoFactusEstDeus.terminusAssumptionisSecundumQuid) ∧
  (S.disputatioQ16A7.res1_refutes_obj1 ∧
    S.disputatioQ16A7.res2_refutes_obj2 ∧
    S.disputatioQ16A7.directResp_answers_obj3 ∧
    S.disputatioQ16A7.res3_refutes_obj4) ∧
  (S.disputatioQ16A7.sedContra →
    (¬ S.disputatioQ16A7.obj1 ∧ ¬ S.disputatioQ16A7.obj2 ∧
     ¬ S.disputatioQ16A7.obj3 ∧ ¬ S.disputatioQ16A7.obj4))

/--
@provenance st_id="III.q16.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Creatura", "Simpliciter", "SecundumQuid", "Natura", "Suppositum"]
@english_summary "It must not be said simpliciter that Christ is a creature, but only secundum quid by reason of his created human nature."
-/
def thesis_III_q16_a8 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.estCreatura.simpliciter S.christus ∧
  S.estCreatura.secundumQuid S.ratioNaturaeHumanae S.christus

/--
@provenance st_id="III.q16.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IncoepitEsse", "Esse", "Simpliciter", "SecundumQuid", "Suppositum"]
@english_summary "We must not say simpliciter that 'this Man' (Christ) began to be, because the subject supposits for the eternal Person; it is true only secundum quid with respect to human nature."
-/
def thesis_III_q16_a9 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.incoepitEsse.simpliciter S.christus ∧
  S.incoepitEsse.secundumQuid S.ratioNaturaeHumanae S.christus

/--
@provenance st_id="III.q16.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SecundumQuodHomo", "Creatura", "Natura", "Suppositum"]
@english_summary "'Christ as man is a creature' is true when 'as man' is taken ratione naturae, and false when taken ratione suppositi."
-/
def thesis_III_q16_a10 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.estCreaturaSecundumQuodHomo ModusReduplicationis.rationeNaturae ∧
  ¬ S.estCreaturaSecundumQuodHomo ModusReduplicationis.rationeSuppositi

/--
@provenance st_id="III.q16.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SecundumQuodHomo", "Deus", "Natura", "Suppositum"]
@english_summary "'Christ as man is God' is false when 'as man' is taken ratione naturae, and true when taken ratione suppositi."
-/
def thesis_III_q16_a11 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.estDeusSecundumQuodHomo ModusReduplicationis.rationeNaturae ∧
  S.estDeusSecundumQuodHomo ModusReduplicationis.rationeSuppositi

/--
@provenance st_id="III.q16.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SecundumQuodHomo", "Hypostasis", "Persona", "Natura", "Suppositum"]
@english_summary "'Christ as man is a hypostasis or person' is false ratione naturae (since human nature yields no second person) and true ratione suppositi."
-/
def thesis_III_q16_a12 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.estHypostasisSecundumQuodHomo ModusReduplicationis.rationeNaturae ∧
  S.estHypostasisSecundumQuodHomo ModusReduplicationis.rationeSuppositi

/--
@provenance st_id="III.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Unum", "Duo", "Natura", "Hypostasis", "Suppositum", "Simpliciter", "SecundumQuid"]
@english_summary "Because Christ has one hypostasis and two distinct natures, he is one simpliciter and not two in suppositum, being two only secundum quid by reason of his two natures."
-/
def thesis_III_q17_a1 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (S.unioInHypostasi ∧ S.unusSuppositus ∧ S.duaeNaturaeDistinctae ∧ ¬ S.unioSecundumEssentiam) →
  S.christusUnumSimpliciter ∧
  ¬ S.christusDuo.simpliciter S.christus ∧
  ¬ S.christusDuo.secundumQuid S.ratioSuppositiAeterni S.christus ∧
  S.christusDuo.secundumQuid S.ratioNaturaeHumanae S.christus

/--
@provenance st_id="III.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Hypostasis", "Suppositum", "Natura", "PerSe", "SecundumQuid"]
@english_summary "In Christ there is only one personal or substantial esse (that of the single eternal suppositum of the Son), never two personal acts of being; any esse relating to the human nature is only secundum quid."
-/
def thesis_III_q17_a2 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (S.unusSuppositus ∧ S.duaeNaturaeDistinctae) →
  S.unumEssePersonale ∧ ¬ S.duoEssePersonalia ∧ S.esseSecundumQuidAdNaturaHumana

end FormalSumma.BlindA.III_Q15_Q17_DeIncarnatione
