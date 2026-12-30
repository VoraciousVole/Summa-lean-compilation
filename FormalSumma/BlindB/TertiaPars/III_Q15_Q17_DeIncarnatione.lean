import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw

/-!
@provenance st_id="III.q15.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Natura", "Suppositum", "Persona", "Hypostasis", "Substantia", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "SecundumSe", "Ratio", "Gratia", "Virtus", "Vitium", "Motus", "Beatitudo", "Viator", "Possibile", "QuoIntelligitur"]
@english_summary "Specification-only Lean 4 formalization of Summa Theologiae Tertia Pars, Questions 15-17: defects of soul assumed by Christ (q.15), predication and communicatio idiomatum in Christ (q.16), and unity of Christ in suppositum and esse (q.17)."
-/

namespace FormalSumma.BlindB.III_Q15_Q17_DeIncarnatione

open FormalSumma.Kernel

/-! ## Auxiliary Types for Christological Ontology and Predication -/

/-- Categories of soul defects examined in `ST III, q. 15`. -/
inductive DefectusAnimae where
  | peccatum
  | fomesPeccati
  | ignorantia
  | passibilitasAnimae
  | dolorSensibilis
  | tristitia
  | timor
  | admiratio
  | ira
  deriving DecidableEq, Repr

/-- Distinction of bodily passion, animal passion, reason-governed propassio, and vicious passion. -/
inductive ModusPassionis where
  | passioCorporalis
  | passioAnimalis
  | propassioModerata
  | passioVitiosa
  deriving DecidableEq, Repr

/-- Fourfold taxonomy of Christ's knowledge relevant to ignorance and wonder (`q. 15, aa. 3, 8`). -/
inductive GenusScientiaeChristi where
  | scientiaDivina
  | scientiaBeata
  | scientiaInfusa
  | scientiaAcquisita
  deriving DecidableEq, Repr

/-- Distinction between zealous anger moderated by reason and vicious anger (`q. 15, a. 9`). -/
inductive GenusIrae where
  | iraPerZelum
  | iraPerVitium
  deriving DecidableEq, Repr

/-- Grounds of predication in Christological propositions (`q. 16, aa. 1-5`). -/
inductive ModusPraedicationis where
  | identitasNaturae
  | identitasSuppositi
  | unioAccidentalis
  | denominatioParticipata
  deriving DecidableEq, Repr

/-- Three interpretive senses of *homo factus est Deus* (`q. 16, a. 7`). -/
inductive SensusFactus where
  | determinatSubiectum
  | determinatPraedicatum
  | significatIncarnationem
  deriving DecidableEq, Repr

/-- Reduplicative senses of *secundum quod homo* (`q. 16, aa. 10-12`). -/
inductive SensusReduplicativus where
  | rationeNaturae
  | rationeSuppositi
  deriving DecidableEq, Repr

/-- Respects of being (`esse`) distinguished in Christ (`q. 17, a. 2`). -/
inductive AspectusEntis where
  | essePersonaleSimpliciter
  | esseSecundumQuidNaturae
  deriving DecidableEq, Repr

/-! ## Explicit Non-Bijective Disputatio Encodings -/

/-- Disputatio relation tag matching the corpus schema. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Objections of `III.q15.a4` (NON-BIJ: 3 OBJ, 3 RES with multi-target `RES_2`). -/
inductive ObjIIIq15a4 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Replies of `III.q15.a4`. -/
inductive ResIIIq15a4 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Many-to-many Disputatio map for `III.q15.a4`: `RES_2` targets `OBJ_1`, `OBJ_2`, and `OBJ_3`. -/
structure DisputatioIIIq15a4 where
  respondet : ResIIIq15a4 → ObjIIIq15a4 → Prop
  modus     : ResIIIq15a4 → ObjIIIq15a4 → ModusResponsionis → Prop
  res1_to_obj1 : respondet .res1 .obj1 ∧ modus .res1 .obj1 .refutedPremise
  res2_to_obj1 : respondet .res2 .obj1 ∧ modus .res2 .obj1 .refutedPremise
  res2_to_obj2 : respondet .res2 .obj2 ∧ modus .res2 .obj2 .refutedPremise
  res2_to_obj3 : respondet .res2 .obj3 ∧ modus .res2 .obj3 .refutedPremise
  res3_to_obj3 : respondet .res3 .obj3 ∧ modus .res3 .obj3 .refutedPremise
  res1_only_obj1 : ∀ o, respondet .res1 o → o = .obj1
  res3_only_obj3 : ∀ o, respondet .res3 o → o = .obj3

/-- Objections of `III.q16.a7` (NON-BIJ: 4 OBJ, 3 RES with `DirectResp:OBJ_3`). -/
inductive ObjIIIq16a7 where
  | obj1
  | obj2
  | obj3
  | obj4
  deriving DecidableEq, Repr

/-- Replies of `III.q16.a7` (no separate `ad 3`). -/
inductive ResIIIq16a7 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Non-bijective Disputatio map for `III.q16.a7`: `OBJ_3` is answered directly in the respondeo, while `RES_3` targets `OBJ_4`. -/
structure DisputatioIIIq16a7 where
  respondet          : ResIIIq16a7 → ObjIIIq16a7 → Prop
  directRespondeoObj : ObjIIIq16a7 → Prop
  modus              : ResIIIq16a7 → ObjIIIq16a7 → ModusResponsionis → Prop
  res1_to_obj1 : respondet .res1 .obj1 ∧ modus .res1 .obj1 .refutedPremise
  res2_to_obj2 : respondet .res2 .obj2 ∧ modus .res2 .obj2 .refutedPremise
  res3_to_obj4 : respondet .res3 .obj4 ∧ modus .res3 .obj4 .refutedPremise
  obj3_direct  : directRespondeoObj .obj3
  obj3_no_res  : ∀ r, ¬ respondet r .obj3
  res3_only_obj4 : ∀ o, respondet .res3 o → o = .obj4

/-! ## Master Specification Structure -/

/-- Pure specification structure modeling `ST III, qq. 15-17` over carrier universe `U`. -/
structure SpecIII_Q15_Q17_DeIncarnatione (U : Type) where
  ontologia          : OntologiaPrima U
  ordoModalis        : OrdoModalis
  christus           : Suppositum U
  verbumDivinum      : PersonaDivina
  naturaDivina       : Natura U
  naturaHumana       : Natura U
  animaChristi       : U
  corpusChristi      : U
  hypostasisUnica    : Suppositum U → Prop
  estCreata          : Natura U → Prop
  estAeterna         : Natura U → Prop
  estImmutabilis     : Natura U → Prop
  substantiaCompleta : U → Prop
  accidensInhaerens  : U → Prop
  ratioSignificata   : Ratio → U → Prop
  quoIntelligitur    : CognitioMedium U U
  distinctioNaturarum : DistinctioReEtRatione (Natura U)
  causalitasUnionis  : CausalitasModus

  -- Core Incarnational setup linking q.15-17
  duaeNaturaeDistinctae :
    distinctioNaturarum.idemRe naturaDivina naturaHumana = False ∧
    naturaDivina ≠ naturaHumana
  unaHypostasisChristi :
    hypostasisUnica christus ∧ verbumDivinum = PersonaDivina.filius
  naturaDivinaAeternaImmutabilis :
    estAeterna naturaDivina ∧ estImmutabilis naturaDivina ∧ ¬ estCreata naturaDivina
  naturaHumanaCreata :
    estCreata naturaHumana ∧ ¬ estAeterna naturaHumana
  unioNonAccidentalis :
    causalitasUnionis = CausalitasModus.perSe ∧ ¬ accidensInhaerens animaChristi

  -- Q.15: Defects of soul in Christ
  habetDefectum              : QualifiedPred DefectusAnimae Ratio
  peccatumInChristo          : QualifiedPred U Ratio
  fomesInChristo             : Prop
  plenitudoGratiaeEtVirtutum : Prop
  appetitusInferiorSubiectus : Prop
  ignorantiaInChristo        : Prop
  scientiaPlena              : GenusScientiaeChristi → Prop
  experientiaCrescit         : Prop
  animaPassibilis            : ModusPassionis → Prop
  passionesRegulataeRatione  : Prop
  dolorSensibilisInChristo   : Prop
  laetitiaFruitionis         : Prop
  dispensatioNonRedundat     : Prop
  tristitiaInChristo         : Prop
  timorInChristo             : Prop
  incertitudoRationis        : Prop
  admiratioInChristo         : QualifiedPred U GenusScientiaeChristi
  iraInChristo               : QualifiedPred GenusIrae Ratio
  statusViatoris             : StatusViae → Prop
  statusComprehensoris       : StatusViae → Prop
  corpusPassibileMortale     : Prop
  visioBeataAnimae           : Prop
  ratioPeccatiProSacrificio  : Ratio
  ratioZeliRationis          : Ratio
  ratioScientiaeAcquisitae   : GenusScientiaeChristi

  -- Q.15.a4 explicit non-bijective Disputatio record
  disputatio_q15_a4 : DisputatioIIIq15a4

  -- Q.16: Predication, communicatio idiomatum, becoming, and reduplication
  veraDeusEstHomo          : Prop
  modusDeusEstHomo         : ModusPraedicationis → Prop
  veraHomoEstDeus          : Prop
  modusHomoEstDeus         : ModusPraedicationis → Prop
  diciturHomoDominicus     : Prop
  implicatDivisionem       : Prop
  praedicaturDeSupposito   : Natura U → U → Prop
  praedicaturDeNatura      : Natura U → Natura U → Prop
  proprietasHumana         : U
  proprietasDivina         : U
  veraFiliusDeiFactusHomo  : Prop
  mutatioInNaturaDivina    : Prop
  mutatioInNaturaHumana    : Prop
  veraHomoFactusDeus       : SensusFactus → Prop
  veraHomoFactusDeusSimp   : Prop
  veraChristusEstCreatura  : QualifiedPred (Suppositum U) (Natura U)
  veraIsteHomoIncoepitEsse : QualifiedPred (Suppositum U) (Natura U)
  veraIsteHomoFuitSemper   : Prop
  reduplicatioCreatura     : SensusReduplicativus → Prop
  reduplicatioDeus         : SensusReduplicativus → Prop
  reduplicatioHypostasis   : SensusReduplicativus → Prop

  -- Q.16.a7 explicit non-bijective Disputatio record
  disputatio_q16_a7 : DisputatioIIIq16a7

  -- Q.17: Unity of Christ in suppositum and esse
  christusEstUnum          : Prop
  christusEstDuo           : Prop
  numerusNaturarum         : Nat
  numerusSuppositorum      : Nat
  esseChristi              : AspectusEntis → Prop
  essePertinetAdSuppositum : Esse U → Suppositum U → Prop
  esseUnicumSuppositi      : Esse U
  numerusEsseSimpliciter   : Nat

/-! ## Article Thesis Definitions (24 Articles) -/

/--
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "Natura", "Virtus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "There was no sin in Christ simpliciter, since sin neither aids satisfaction, reveals true human nature, nor exemplifies virtue; he is called sin only secundum quid as a sacrifice for sin."
-/
def thesis_III_q15_a1 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.habetDefectum.simpliciter .peccatum ∧
  ¬ S.peccatumInChristo.simpliciter S.animaChristi ∧
  S.peccatumInChristo.secundumQuid S.ratioPeccatiProSacrificio S.animaChristi

/--
@provenance st_id="III.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FomesPeccati", "Gratia", "Virtus", "Ratio", "Simpliciter"]
@english_summary "Because Christ possessed the fullness of grace and all virtues with the lower appetite wholly subject to reason, there was no fomes of sin in him."
-/
def thesis_III_q15_a2 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.plenitudoGratiaeEtVirtutum ∧
  S.appetitusInferiorSubiectus ∧
  ¬ S.fomesInChristo ∧
  ¬ S.habetDefectum.simpliciter .fomesPeccati

/--
@provenance st_id="III.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ignorantia", "Scientia", "Gratia", "Virtus", "Possibile"]
@english_summary "Because Christ possessed the fullness of divine, beatific, infused, and acquired knowledge, there was no privative ignorance in him, though progression in experiential cognition remains possible."
-/
def thesis_III_q15_a3 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  (∀ g : GenusScientiaeChristi, S.scientiaPlena g) ∧
  ¬ S.ignorantiaInChristo ∧
  ¬ S.habetDefectum.simpliciter .ignorantia ∧
  S.ordoModalis.possibile S.experientiaCrescit

/--
@provenance st_id="III.q15.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaPassibilis", "Passio", "Propassio", "Ratio", "Vitium", "Motus"]
@english_summary "Christ's soul was passible with both bodily and animal passions, yet moderated by reason as propassiones without vicious disorder. Non-bijective Disputatio: RES_2 answers OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_III_q15_a4 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.animaPassibilis .passioCorporalis ∧
  S.animaPassibilis .passioAnimalis ∧
  S.animaPassibilis .propassioModerata ∧
  ¬ S.animaPassibilis .passioVitiosa ∧
  S.passionesRegulataeRatione ∧
  S.habetDefectum.simpliciter .passibilitasAnimae ∧
  S.disputatio_q15_a4.respondet .res1 .obj1 ∧
  S.disputatio_q15_a4.respondet .res2 .obj1 ∧
  S.disputatio_q15_a4.respondet .res2 .obj2 ∧
  S.disputatio_q15_a4.respondet .res2 .obj3 ∧
  S.disputatio_q15_a4.respondet .res3 .obj3

/--
@provenance st_id="III.q15.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DolorSensibilis", "Beatitudo", "Motus", "Natura"]
@english_summary "By divine dispensation preventing the overflow of beatific joy into the lower powers, there was true sensible pain in Christ."
-/
def thesis_III_q15_a5 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.dolorSensibilisInChristo ∧
  S.laetitiaFruitionis ∧
  S.dispensatioNonRedundat ∧
  S.habetDefectum.simpliciter .dolorSensibilis

/--
@provenance st_id="III.q15.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Tristitia", "Beatitudo", "Ratio", "Natura"]
@english_summary "By the same divine dispensation restraining the redundancy of beatific joy, Christ experienced true sorrow over apprehended present evils."
-/
def thesis_III_q15_a6 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.tristitiaInChristo ∧
  S.laetitiaFruitionis ∧
  S.dispensatioNonRedundat ∧
  S.habetDefectum.simpliciter .tristitia

/--
@provenance st_id="III.q15.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Timor", "Motus", "Ratio", "Natura"]
@english_summary "There was fear in Christ concerning future bodily evils apprehended by the sensitive appetite, yet without uncertainty or hesitation of reason."
-/
def thesis_III_q15_a7 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.timorInChristo ∧
  ¬ S.incertitudoRationis ∧
  S.habetDefectum.simpliciter .timor

/--
@provenance st_id="III.q15.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Admiratio", "Simpliciter", "SecundumQuid", "QuoIntelligitur"]
@english_summary "Wonder did not exist in Christ simpliciter with respect to divine or beatific knowledge, but only secundum quid relative to acquired experimental cognition."
-/
def thesis_III_q15_a8 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.admiratioInChristo.simpliciter S.animaChristi ∧
  S.admiratioInChristo.secundumQuid S.ratioScientiaeAcquisitae S.animaChristi ∧
  S.scientiaPlena .scientiaDivina ∧
  S.scientiaPlena .scientiaBeata

/--
@provenance st_id="III.q15.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ira", "Virtus", "Vitium", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Vicious anger disturbing reason was absent from Christ simpliciter, while zealous anger moderated by reason was present secundum quid."
-/
def thesis_III_q15_a9 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.iraInChristo.simpliciter .iraPerVitium ∧
  S.iraInChristo.secundumQuid S.ratioZeliRationis .iraPerZelum ∧
  S.passionesRegulataeRatione

/--
@provenance st_id="III.q15.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "Comprehensor", "Beatitudo", "Natura", "Simpliciter"]
@english_summary "Christ was simultaneously a wayfarer (viator) in respect of bodily passibility and mortality, and a comprehensor in respect of the beatific vision possessed by his soul."
-/
def thesis_III_q15_a10 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.statusViatoris .inVia ∧
  S.statusComprehensoris .comprehensorBeatus ∧
  S.corpusPassibileMortale ∧
  S.visioBeataAnimae

/--
@provenance st_id="III.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Persona", "Hypostasis", "Natura", "PerSe", "Accidens"]
@english_summary "The proposition 'God is man' is true by identity of the single divine suppositum subsisting in both natures, not by identity of natures or accidental union."
-/
def thesis_III_q16_a1 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.veraDeusEstHomo ∧
  S.modusDeusEstHomo .identitasSuppositi ∧
  ¬ S.modusDeusEstHomo .identitasNaturae ∧
  ¬ S.modusDeusEstHomo .unioAccidentalis

/--
@provenance st_id="III.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Natura", "Substantia"]
@english_summary "Granted the reality of both natures united in one suppositum, the proposition 'Man is God' is true by identity of suppositum."
-/
def thesis_III_q16_a2 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.veraHomoEstDeus ∧
  S.modusHomoEstDeus .identitasSuppositi ∧
  ¬ S.modusHomoEstDeus .identitasNaturae ∧
  ¬ S.modusHomoEstDeus .unioAccidentalis

/--
@provenance st_id="III.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["HomoDominicus", "Suppositum", "Persona", "Ratio"]
@english_summary "Christ cannot properly be called a 'lordly man' (homo dominicus), since that expression implies a distinct suppositum or mere denomination by participation."
-/
def thesis_III_q16_a3 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.diciturHomoDominicus ∧
  S.implicatDivisionem

/--
@provenance st_id="III.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CommunicatioIdiomatum", "Suppositum", "Hypostasis", "Natura"]
@english_summary "Properties of human nature may be predicated of the Son of God and vice versa in concrete terms because both signify the same single hypostasis."
-/
def thesis_III_q16_a4 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.praedicaturDeSupposito S.naturaDivina S.proprietasHumana ∧
  S.praedicaturDeSupposito S.naturaHumana S.proprietasDivina ∧
  S.hypostasisUnica S.christus

/--
@provenance st_id="III.q16.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Suppositum", "SecundumSe"]
@english_summary "Abstract properties of the human nature cannot be predicated of the divine nature, nor vice versa, because the two natures remain distinct without confusion."
-/
def thesis_III_q16_a5 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.praedicaturDeNatura S.naturaDivina S.naturaHumana ∧
  ¬ S.praedicaturDeNatura S.naturaHumana S.naturaDivina ∧
  S.naturaDivina ≠ S.naturaHumana

/--
@provenance st_id="III.q16.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Fieri", "Motus", "Natura", "Suppositum", "SecundumQuid"]
@english_summary "The Son of God was made man because 'man' began to be predicated of him in time without any intrinsic change in the immutable divine nature."
-/
def thesis_III_q16_a6 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.veraFiliusDeiFactusHomo ∧
  ¬ S.mutatioInNaturaDivina ∧
  S.mutatioInNaturaHumana

/--
@provenance st_id="III.q16.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Fieri", "Suppositum", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "'Man was made God' is false simpliciter whether 'made' determines subject or predicate, and true only in the sense signifying the Incarnation. Non-bijective Disputatio: OBJ_3 is answered directly in the respondeo and RES_3 answers OBJ_4."
-/
def thesis_III_q16_a7 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.veraHomoFactusDeusSimp ∧
  ¬ S.veraHomoFactusDeus .determinatSubiectum ∧
  ¬ S.veraHomoFactusDeus .determinatPraedicatum ∧
  S.veraHomoFactusDeus .significatIncarnationem ∧
  S.disputatio_q16_a7.respondet .res1 .obj1 ∧
  S.disputatio_q16_a7.respondet .res2 .obj2 ∧
  S.disputatio_q16_a7.respondet .res3 .obj4 ∧
  S.disputatio_q16_a7.directRespondeoObj .obj3 ∧
  (∀ r, ¬ S.disputatio_q16_a7.respondet r .obj3)

/--
@provenance st_id="III.q16.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Creatura", "Simpliciter", "SecundumQuid", "Natura", "Suppositum"]
@english_summary "Christ is not to be called a creature simpliciter, since he supposits as the uncreated Person, but only secundum quid according to his created human nature."
-/
def thesis_III_q16_a8 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.veraChristusEstCreatura.simpliciter S.christus ∧
  S.veraChristusEstCreatura.secundumQuid S.naturaHumana S.christus

/--
@provenance st_id="III.q16.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Natura", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "'This man' pointing to Christ supposits for the eternal Word, so he did not begin to be simpliciter and was always, though he began to be secundum quid in human nature."
-/
def thesis_III_q16_a9 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.veraIsteHomoIncoepitEsse.simpliciter S.christus ∧
  S.veraIsteHomoIncoepitEsse.secundumQuid S.naturaHumana S.christus ∧
  S.veraIsteHomoFuitSemper

/--
@provenance st_id="III.q16.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Reduplicatio", "Ratio", "Natura", "Suppositum", "SecundumQuid"]
@english_summary "'Christ as man is a creature' is true when 'man' is reduplicated ratione naturae, and false when taken ratione suppositi."
-/
def thesis_III_q16_a10 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.reduplicatioCreatura .rationeNaturae ∧
  ¬ S.reduplicatioCreatura .rationeSuppositi

/--
@provenance st_id="III.q16.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Reduplicatio", "Ratio", "Natura", "Suppositum", "Deus"]
@english_summary "'Christ as man is God' is false when 'man' is reduplicated ratione naturae, and true only when taken ratione suppositi."
-/
def thesis_III_q16_a11 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.reduplicatioDeus .rationeNaturae ∧
  S.reduplicatioDeus .rationeSuppositi

/--
@provenance st_id="III.q16.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Reduplicatio", "Hypostasis", "Persona", "Natura", "Suppositum"]
@english_summary "'Christ as man is a hypostasis or person' is false when 'man' is reduplicated ratione naturae, and true when taken ratione suppositi."
-/
def thesis_III_q16_a12 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  ¬ S.reduplicatioHypostasis .rationeNaturae ∧
  S.reduplicatioHypostasis .rationeSuppositi

/--
@provenance st_id="III.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Unum", "Natura", "Suppositum", "Hypostasis", "Simpliciter", "PerSe"]
@english_summary "Because there are two distinct natures but one single suppositum/hypostasis, Christ is one (unum) simpliciter and not two."
-/
def thesis_III_q17_a1 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.christusEstUnum ∧
  ¬ S.christusEstDuo ∧
  S.numerusNaturarum = 2 ∧
  S.numerusSuppositorum = 1

/--
@provenance st_id="III.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Suppositum", "Hypostasis", "Natura", "Simpliciter", "SecundumQuid", "PerAccidens", "Ens"]
@english_summary "Since esse properly pertains to the suppositum, there is only one personal/substantial esse simpliciter in Christ, while human nature yields only an aspect of esse secundum quid."
-/
def thesis_III_q17_a2 {U : Type} (S : SpecIII_Q15_Q17_DeIncarnatione U) : Prop :=
  S.esseChristi .essePersonaleSimpliciter ∧
  S.esseChristi .esseSecundumQuidNaturae ∧
  S.essePertinetAdSuppositum S.esseUnicumSuppositi S.christus ∧
  S.numerusEsseSimpliciter = 1

end FormalSumma.BlindB.III_Q15_Q17_DeIncarnatione
