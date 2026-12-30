import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione

/-!
Adjudicated Lean 4 formalization of `Summa Theologiae`, Tertia Pars, Questions 15-17
(`III_Q15_Q17_DeIncarnatione`, 24 articles, register `S1_METAPHYSICS`).

Reconciles the two independent blind specifications covering:
- `III, q. 15` (aa. 1-10): defects of soul assumed by Christ (sin, fomes, ignorance,
  passibility, sensible pain, sorrow, fear, wonder, anger, and Christ as simultaneous
  `viator` and `comprehensor`), including non-bijective Disputatio `III.q15.a4`.
- `III, q. 16` (aa. 1-12): Christological predication, `communicatio idiomatum` in concrete
  vs. abstract terms, becoming (`factus est`), creaturehood, beginning to be, and
  reduplication (`secundum quod homo`), including non-bijective Disputatio `III.q16.a7`.
- `III, q. 17` (aa. 1-2): unity of Christ (`unum simpliciter`) and unity of personal `esse`.

All five unstated Scholastic/Patristic bridge assumptions (`IP-0151`..`IP-0171`) are
isolated in `FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione` and carried
explicitly in `III_Q15_Q17_DeIncarnationeState.ip`.
-/

namespace FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione

/-! ## Auxiliary Inductive Taxonomies -/

/-- Distinction of bodily passion, animal passion, reason-governed `propassio`, and vicious passion (`III.q15.a4`). -/
inductive ModusPassionis where
  | passioCorporalis
  | passioAnimalis
  | propassioModerata
  | passioVitiosa
  deriving DecidableEq, Repr

/-- Fourfold taxonomy of Christ's knowledge relevant to ignorance and wonder (`III.q15.aa.3, 8`). -/
inductive GenusScientiaeChristi where
  | scientiaDivina
  | scientiaBeata
  | scientiaInfusa
  | scientiaAcquisita
  deriving DecidableEq, Repr

/-- Distinction between zealous anger moderated by reason and vicious anger (`III.q15.a9`). -/
inductive GenusIrae where
  | iraPerZelum
  | iraPerVitium
  deriving DecidableEq, Repr

/-- Grounds of predication in Christological propositions (`III.q16.aa.1-2`). -/
inductive ModusPraedicationis where
  | identitasNaturae
  | identitasSuppositi
  | unioAccidentalis
  | denominatioParticipata
  deriving DecidableEq, Repr

/-- Three interpretive senses of *homo factus est Deus* (`III.q16.a7`). -/
inductive SensusHomoFactusEstDeus where
  | subiectumHumanumPraeexistens
  | suppositumAeternumUtFieri
  | terminusAssumptionisSecundumQuid
  deriving DecidableEq, Repr

/-- Two interpretive senses of the reduplication *secundum quod homo* (`III.q16.aa.10-12`). -/
inductive ModusReduplicationis where
  | rationeNaturae
  | rationeSuppositi
  deriving DecidableEq, Repr

/-- Respects of `esse` distinguished in Christ (`III.q17.a2`). -/
inductive AspectusEntis where
  | essePersonaleSimpliciter
  | esseSecundumQuidNaturae
  deriving DecidableEq, Repr

/-! ## Explicit Non-Bijective Disputatio Encodings -/

/-- Disputatio response tag matching the corpus schema. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Objections of `III.q15.a4` (NON-BIJ: 3 OBJ, 1 SC, 3 RES with multi-target `RES_2`). -/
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

/-- Open Disputatio record for non-bijective article `III.q15.a4`. -/
structure DisputatioIIIq15a4 where
  obj       : ObjIIIq15a4 → Prop
  sedContra : Prop
  respondet : ResIIIq15a4 → ObjIIIq15a4 → Prop
  modus     : ResIIIq15a4 → ObjIIIq15a4 → ModusResponsionis → Prop

/-- Soundness predicate for `III.q15.a4`: `RES_1 -> OBJ_1`, `RES_2 -> {OBJ_1, OBJ_2, OBJ_3}`, `RES_3 -> OBJ_3`. -/
def DisputatioQ15A4Sound (d : DisputatioIIIq15a4) : Prop :=
  (d.respondet .res1 .obj1 ∧ d.modus .res1 .obj1 .refutedPremise) ∧
  (d.respondet .res2 .obj1 ∧ d.modus .res2 .obj1 .refutedPremise) ∧
  (d.respondet .res2 .obj2 ∧ d.modus .res2 .obj2 .refutedPremise) ∧
  (d.respondet .res2 .obj3 ∧ d.modus .res2 .obj3 .refutedPremise) ∧
  (d.respondet .res3 .obj3 ∧ d.modus .res3 .obj3 .refutedPremise) ∧
  (∀ o, d.respondet .res1 o → o = .obj1) ∧
  (∀ o, d.respondet .res3 o → o = .obj3) ∧
  (d.sedContra → ∀ o, ¬ d.obj o)

/-- Objections of `III.q16.a7` (NON-BIJ: 4 OBJ, 1 SC, 3 RES with `DirectResp:OBJ_3`). -/
inductive ObjIIIq16a7 where
  | obj1
  | obj2
  | obj3
  | obj4
  deriving DecidableEq, Repr

/-- Replies of `III.q16.a7` (no separate `ad 3`; `RES_3` targets `OBJ_4`). -/
inductive ResIIIq16a7 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Open Disputatio record for non-bijective article `III.q16.a7`. -/
structure DisputatioIIIq16a7 where
  obj                : ObjIIIq16a7 → Prop
  sedContra          : Prop
  respondet          : ResIIIq16a7 → ObjIIIq16a7 → Prop
  directRespondeoObj : ObjIIIq16a7 → Prop
  modus              : ResIIIq16a7 → ObjIIIq16a7 → ModusResponsionis → Prop

/-- Soundness predicate for `III.q16.a7`: `RES_1 -> OBJ_1`, `RES_2 -> OBJ_2`, `DirectResp:OBJ_3`, `RES_3 -> OBJ_4`. -/
def DisputatioQ16A7Sound (d : DisputatioIIIq16a7) : Prop :=
  (d.respondet .res1 .obj1 ∧ d.modus .res1 .obj1 .refutedPremise) ∧
  (d.respondet .res2 .obj2 ∧ d.modus .res2 .obj2 .refutedPremise) ∧
  (d.respondet .res3 .obj4 ∧ d.modus .res3 .obj4 .refutedPremise) ∧
  d.directRespondeoObj .obj3 ∧
  (∀ r, ¬ d.respondet r .obj3) ∧
  (∀ o, d.respondet .res3 o → o = .obj4) ∧
  (d.sedContra → ∀ o, ¬ d.obj o)

/-! ## Open Adjudicated State Record -/

/--
Open model state for `III_Q15_Q17_DeIncarnatione` (ST III, qq. 15-17).
Every key doctrinal proposition is exposed as an independent field so a separate
Verifier can instantiate it over the canonical model and flip individual fields
for counterfeit-satisfiable mutant checks.
-/
structure III_Q15_Q17_DeIncarnationeState where
  /-- Isolated unstated Scholastic/Aristotelian/Patristic bridge premises (`IP-0151`..`IP-0171`). -/
  ip : ImplicitPremisesIII_Q15_Q17_DeIncarnatione

  -- Core hypostatic-union foundation linking qq. 15-17
  unioInHypostasi           : Prop
  unioSecundumEssentiam     : Prop
  unioAccidentalis          : Prop
  duaeNaturaeDistinctae     : Prop
  unusSuppositus            : Prop
  suppositumEstAeternum     : Prop
  naturaDivinaImmutabilis   : Prop
  naturaHumanaCreata        : Prop

  -- III.q15.a1: Sin in Christ
  plenitudoGratiaeEtVirtutum      : Prop
  peccatumSimpliciter             : Prop
  peccatumSecundumQuidCulpa       : Prop
  peccatumSecundumQuidPoena       : Prop
  peccatumSecundumQuidSacrificium : Prop

  -- III.q15.a2: Fomes of sin
  appetitusInferiorSubiectus : Prop
  fomesPeccatiInChristo      : Prop

  -- III.q15.a3: Ignorance
  scientiaPlena                : GenusScientiaeChristi → Prop
  ignorantiaSimpliciter        : Prop
  ignorantiaSecundumQuidDivina : Prop
  experientiaCrescitPossibile  : Prop

  -- III.q15.a4 [NON-BIJ]: Passibility of Christ's soul
  animaPassibilis             : ModusPassionis → Prop
  passionesRegulataeRatione   : Prop
  animaPassibilisSecundumQuid : Prop
  disputatioQ15A4             : DisputatioIIIq15a4

  -- III.q15.a5: Sensible pain
  dispensatioNonRedundat    : Prop
  corpusPassibileEtMortale  : Prop
  dolorSensibilisInChristo  : Prop

  -- III.q15.a6: Sorrow
  gaudiumFruitionis    : Prop
  tristitiaInChristo   : Prop

  -- III.q15.a7: Fear
  timorInChristo       : Prop
  incertitudoRationis  : Prop
  timorExPeccato       : Prop

  -- III.q15.a8: Wonder
  admiratioSimpliciter  : Prop
  admiratioSecundumQuid : GenusScientiaeChristi → Prop

  -- III.q15.a9: Anger
  iraSecundumQuid : GenusIrae → Prop

  -- III.q15.a10: Simultaneous viator and comprehensor
  statusViaeChristi : StatusViae → Prop
  beatitudoInAnima  : Prop

  -- III.q16.a1: "God is man"
  veraDeusEstHomo  : Prop
  modusDeusEstHomo : ModusPraedicationis → Prop

  -- III.q16.a2: "Man is God"
  veraHomoEstDeus  : Prop
  modusHomoEstDeus : ModusPraedicationis → Prop

  -- III.q16.a3: "homo dominicus"
  diciturHomoDominicus            : Prop
  homoDominicusImplicatDivisionem : Prop

  -- III.q16.a4: Concrete communicatio idiomatum
  praedicatioConcretaHumanaDeDeo    : Prop
  praedicatioConcretaDivinaDeHomine : Prop

  -- III.q16.a5: Abstract barrier between natures
  praedicatioAbstractaHumanaDeDivina : Prop
  praedicatioAbstractaDivinaDeHumana : Prop

  -- III.q16.a6: "God was made man"
  filiusDeiFactusEstHomo      : Prop
  mutatioInNaturaDivina       : Prop
  relatioAssumptionisInHumana : Prop

  -- III.q16.a7 [NON-BIJ]: "Man was made God"
  homoFactusEstDeusSimpliciter : Prop
  homoFactusEstDeusSecundum    : SensusHomoFactusEstDeus → Prop
  disputatioQ16A7              : DisputatioIIIq16a7

  -- III.q16.a8: "Christ is a creature"
  christusCreaturaSimpliciter  : Prop
  christusCreaturaSecundumQuid : Prop

  -- III.q16.a9: "This Man began to be"
  isteHomoIncoepitEsseSimpliciter  : Prop
  isteHomoIncoepitEsseSecundumQuid : Prop
  isteHomoFuitSemper               : Prop

  -- III.q16.a10-12: Reduplication ("secundum quod homo")
  reduplicatioCreatura   : ModusReduplicationis → Prop
  reduplicatioDeus       : ModusReduplicationis → Prop
  reduplicatioHypostasis : ModusReduplicationis → Prop

  -- III.q17.a1: "Christ is one or two"
  christusUnumSimpliciter         : Prop
  christusDuoSimpliciter          : Prop
  christusDuoSecundumQuidSuppositi : Prop
  christusDuoSecundumQuidNaturarum : Prop
  numerusNaturarum                : Nat
  numerusSuppositorum             : Nat

  -- III.q17.a2: "Only one being (esse) in Christ"
  esseChristi                   : AspectusEntis → Prop
  duoEssePersonalia             : Prop
  essePertinetPerSeAdSuppositum : Prop
  numerusEsseSimpliciter        : Nat

/-! ## Restrictive `RespondeoBody` -/

/--
Conjunction of core doctrinal propositions, isolated `ImplicitPremises` (`IP-0151`..`IP-0171`),
hypostatic-union grounding implications, and non-bijective Disputatio soundness predicates for
`ST III, qq. 15-17`.
-/
def RespondeoBody (M : III_Q15_Q17_DeIncarnationeState) : Prop :=
  -- Isolated implicit premises (`IP-0151`..`IP-0171`)
  M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧
  M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧
  M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧
  M.ip.IP_0162_reduplicatio_et_fieri_sine_mutatione ∧
  M.ip.IP_0171_unitas_et_esse_pertinent_ad_suppositum ∧
  -- Foundational Christological ontology
  M.unioInHypostasi ∧
  ¬ M.unioSecundumEssentiam ∧
  ¬ M.unioAccidentalis ∧
  M.duaeNaturaeDistinctae ∧
  M.unusSuppositus ∧
  M.suppositumEstAeternum ∧
  M.naturaDivinaImmutabilis ∧
  M.naturaHumanaCreata ∧
  M.plenitudoGratiaeEtVirtutum ∧
  M.dispensatioNonRedundat ∧
  M.corpusPassibileEtMortale ∧
  M.beatitudoInAnima ∧
  M.gaudiumFruitionis ∧
  -- III.q15 doctrinal rules (grounded in IP-0151 and IP-0152)
  ((M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.plenitudoGratiaeEtVirtutum) →
    ¬ M.peccatumSimpliciter ∧
    ¬ M.peccatumSecundumQuidCulpa ∧
    M.peccatumSecundumQuidPoena ∧
    M.peccatumSecundumQuidSacrificium) ∧
  ((M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.plenitudoGratiaeEtVirtutum) →
    M.appetitusInferiorSubiectus ∧ ¬ M.fomesPeccatiInChristo) ∧
  ((M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.plenitudoGratiaeEtVirtutum) →
    (∀ g : GenusScientiaeChristi, M.scientiaPlena g) ∧
    ¬ M.ignorantiaSimpliciter ∧
    ¬ M.ignorantiaSecundumQuidDivina ∧
    M.experientiaCrescitPossibile) ∧
  (M.animaPassibilis .passioCorporalis ∧
    M.animaPassibilis .passioAnimalis ∧
    M.animaPassibilis .propassioModerata ∧
    ¬ M.animaPassibilis .passioVitiosa ∧
    M.passionesRegulataeRatione ∧
    M.animaPassibilisSecundumQuid) ∧
  DisputatioQ15A4Sound M.disputatioQ15A4 ∧
  ((M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧ M.dispensatioNonRedundat ∧ M.corpusPassibileEtMortale) →
    M.dolorSensibilisInChristo) ∧
  ((M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧ M.dispensatioNonRedundat ∧ M.gaudiumFruitionis) →
    M.tristitiaInChristo) ∧
  ((M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧ M.dispensatioNonRedundat ∧ M.ip.IP_0151_assumptio_defectuum_sine_culpa) →
    M.timorInChristo ∧ ¬ M.incertitudoRationis ∧ ¬ M.timorExPeccato) ∧
  (¬ M.admiratioSimpliciter ∧
    (∀ g : GenusScientiaeChristi,
      M.admiratioSecundumQuid g ↔ g = .scientiaAcquisita)) ∧
  ((M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.passionesRegulataeRatione) →
    ¬ M.iraSecundumQuid .iraPerVitium ∧ M.iraSecundumQuid .iraPerZelum) ∧
  ((M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧ M.corpusPassibileEtMortale ∧ M.beatitudoInAnima) →
    M.statusViaeChristi .inVia ∧ M.statusViaeChristi .comprehensorBeatus) ∧
  -- III.q16 doctrinal rules (grounded in IP-0161 and IP-0162)
  ((M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧ M.unioInHypostasi ∧ M.duaeNaturaeDistinctae) →
    M.veraDeusEstHomo ∧
    (∀ m : ModusPraedicationis, M.modusDeusEstHomo m ↔ m = .identitasSuppositi)) ∧
  ((M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧ M.unioInHypostasi ∧ M.unusSuppositus) →
    M.veraHomoEstDeus ∧
    (∀ m : ModusPraedicationis, M.modusHomoEstDeus m ↔ m = .identitasSuppositi)) ∧
  ((M.unusSuppositus ∧ M.homoDominicusImplicatDivisionem) →
    ¬ M.diciturHomoDominicus) ∧
  M.homoDominicusImplicatDivisionem ∧
  ((M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧ M.unioInHypostasi ∧ M.unusSuppositus) →
    M.praedicatioConcretaHumanaDeDeo ∧ M.praedicatioConcretaDivinaDeHomine) ∧
  ((M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧ M.duaeNaturaeDistinctae) →
    ¬ M.praedicatioAbstractaHumanaDeDivina ∧ ¬ M.praedicatioAbstractaDivinaDeHumana) ∧
  ((M.ip.IP_0162_reduplicatio_et_fieri_sine_mutatione ∧ M.naturaDivinaImmutabilis) →
    M.filiusDeiFactusEstHomo ∧ ¬ M.mutatioInNaturaDivina ∧ M.relatioAssumptionisInHumana) ∧
  ((M.ip.IP_0162_reduplicatio_et_fieri_sine_mutatione ∧ M.suppositumEstAeternum) →
    ¬ M.homoFactusEstDeusSimpliciter ∧
    (∀ s : SensusHomoFactusEstDeus,
      M.homoFactusEstDeusSecundum s ↔ s = .terminusAssumptionisSecundumQuid)) ∧
  DisputatioQ16A7Sound M.disputatioQ16A7 ∧
  ((M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧ M.suppositumEstAeternum ∧ M.naturaHumanaCreata) →
    ¬ M.christusCreaturaSimpliciter ∧ M.christusCreaturaSecundumQuid) ∧
  ((M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧ M.suppositumEstAeternum ∧ M.naturaHumanaCreata) →
    ¬ M.isteHomoIncoepitEsseSimpliciter ∧
    M.isteHomoIncoepitEsseSecundumQuid ∧
    M.isteHomoFuitSemper) ∧
  ((M.ip.IP_0162_reduplicatio_et_fieri_sine_mutatione ∧ M.naturaHumanaCreata ∧ M.suppositumEstAeternum) →
    (∀ m : ModusReduplicationis, M.reduplicatioCreatura m ↔ m = .rationeNaturae) ∧
    (∀ m : ModusReduplicationis, M.reduplicatioDeus m ↔ m = .rationeSuppositi) ∧
    (∀ m : ModusReduplicationis, M.reduplicatioHypostasis m ↔ m = .rationeSuppositi)) ∧
  -- III.q17 doctrinal rules (grounded in IP-0171)
  ((M.ip.IP_0171_unitas_et_esse_pertinent_ad_suppositum ∧
    M.unioInHypostasi ∧ M.unusSuppositus ∧ M.duaeNaturaeDistinctae ∧ ¬ M.unioSecundumEssentiam) →
    M.christusUnumSimpliciter ∧
    ¬ M.christusDuoSimpliciter ∧
    ¬ M.christusDuoSecundumQuidSuppositi ∧
    M.christusDuoSecundumQuidNaturarum ∧
    M.numerusNaturarum = 2 ∧
    M.numerusSuppositorum = 1) ∧
  ((M.ip.IP_0171_unitas_et_esse_pertinent_ad_suppositum ∧ M.unusSuppositus ∧ M.duaeNaturaeDistinctae) →
    M.esseChristi .essePersonaleSimpliciter ∧
    M.esseChristi .esseSecundumQuidNaturae ∧
    ¬ M.duoEssePersonalia ∧
    M.essePertinetPerSeAdSuppositum ∧
    M.numerusEsseSimpliciter = 1)

/-! ## Adjudicated Theorems (24 Articles: `III.q15.a1` .. `III.q17.a2`) -/

/--
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "Simpliciter", "SecundumQuid", "Gratia", "Virtus", "Ratio", "Suppositum"]
@english_summary "There was no sin in Christ simpliciter or as guilt secundum quid; by fullness of grace he assumed only penal defects and the role of sacrifice for sin secundum quid."
-/
theorem thm_III_q15_a1 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.peccatumSimpliciter ∧
    ¬ M.peccatumSecundumQuidCulpa ∧
    M.peccatumSecundumQuidPoena ∧
    M.peccatumSecundumQuidSacrificium ∧
    M.plenitudoGratiaeEtVirtutum := by
  rcases hB with ⟨hIP151, _, _, _, _, _, _, _, _, _, _, _, _, hGrat, _, _, _, _,
    hA1, _⟩
  rcases hA1 ⟨hIP151, hGrat⟩ with ⟨hNoSimp, hNoCulpa, hPoena, hSacr⟩
  let QP : QualifiedPred Unit Unit := ⟨fun _ => M.peccatumSimpliciter, fun _ _ => M.peccatumSecundumQuidPoena⟩
  have hDist := distinguo_simpliciter_secundumQuid QP () () hNoSimp hPoena
  exact ⟨hDist.1, hNoCulpa, hDist.2, hSacr, hGrat⟩

/--
@provenance st_id="III.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FomesPeccati", "Gratia", "Virtus", "Ratio", "Motus", "Simpliciter"]
@english_summary "Because Christ possessed the fullness of grace and virtue keeping the lower appetite subject to reason, there was no fomes of sin in him."
-/
theorem thm_III_q15_a2 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.plenitudoGratiaeEtVirtutum ∧
    M.appetitusInferiorSubiectus ∧
    ¬ M.fomesPeccatiInChristo := by
  rcases hB with ⟨hIP151, _, _, _, _, _, _, _, _, _, _, _, _, hGrat, _, _, _, _,
    _, hA2, _⟩
  rcases hA2 ⟨hIP151, hGrat⟩ with ⟨hSub, hNoFomes⟩
  exact ⟨hGrat, hSub, hNoFomes⟩

/--
@provenance st_id="III.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ignorantia", "Scientia", "Gratia", "Virtus", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Because Christ possessed fullness of divine, beatific, infused, and acquired knowledge, there was no privative ignorance in him simpliciter or in divine knowledge, while progression in experiential cognition remains possible."
-/
theorem thm_III_q15_a3 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    (∀ g : GenusScientiaeChristi, M.scientiaPlena g) ∧
    ¬ M.ignorantiaSimpliciter ∧
    ¬ M.ignorantiaSecundumQuidDivina ∧
    M.experientiaCrescitPossibile := by
  rcases hB with ⟨hIP151, _, _, _, _, _, _, _, _, _, _, _, _, hGrat, _, _, _, _,
    _, _, hA3, _⟩
  exact hA3 ⟨hIP151, hGrat⟩

/--
@provenance st_id="III.q15.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Passibilis", "PerAccidens", "SecundumQuid", "Ratio", "Vitium", "Motus"]
@english_summary "Christ's soul was passible by bodily passion per accidens and animal passion regulated as propassiones without vicious disorder; encodes non-bijective Disputatio III.q15.a4 where RES_2 refutes OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_III_q15_a4 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    (M.animaPassibilis .passioCorporalis ∧
      M.animaPassibilis .passioAnimalis ∧
      M.animaPassibilis .propassioModerata ∧
      ¬ M.animaPassibilis .passioVitiosa ∧
      M.passionesRegulataeRatione ∧
      M.animaPassibilisSecundumQuid) ∧
    (∀ o : ObjIIIq15a4, M.disputatioQ15A4.respondet .res2 o) ∧
    (∀ o : ObjIIIq15a4, M.disputatioQ15A4.respondet .res1 o ↔ o = .obj1) ∧
    (∀ o : ObjIIIq15a4, M.disputatioQ15A4.respondet .res3 o ↔ o = .obj3) ∧
    (M.disputatioQ15A4.sedContra → ∀ o : ObjIIIq15a4, ¬ M.disputatioQ15A4.obj o) := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, hA4, hDisp, _⟩
  rcases hDisp with ⟨hR1O1, hR2O1, hR2O2, hR2O3, hR3O3, hR1Only, hR3Only, hSC⟩
  refine ⟨hA4, ?_, ?_, ?_, hSC⟩
  · intro o
    cases o with
    | obj1 => exact hR2O1.1
    | obj2 => exact hR2O2.1
    | obj3 => exact hR2O3.1
  · intro o
    constructor
    · exact hR1Only o
    · intro ho; rw [ho]; exact hR1O1.1
  · intro o
    constructor
    · exact hR3Only o
    · intro ho; rw [ho]; exact hR3O3.1

/--
@provenance st_id="III.q15.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DolorSensibilis", "Passibilis", "Beatitudo", "Motus", "Natura"]
@english_summary "True sensible pain existed in Christ through bodily passibility and divine dispensation withholding the overflow of beatific joy into the lower powers."
-/
theorem thm_III_q15_a5 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.dolorSensibilisInChristo ∧
    M.corpusPassibileEtMortale ∧
    M.dispensatioNonRedundat := by
  rcases hB with ⟨_, hIP152, _, _, _, _, _, _, _, _, _, _, _, _, hDisp, hCorp, _, _,
    _, _, _, _, _, hA5, _⟩
  exact ⟨hA5 ⟨hIP152, hDisp, hCorp⟩, hCorp, hDisp⟩

/--
@provenance st_id="III.q15.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Tristitia", "Beatitudo", "Gaudium", "Anima", "Ratio", "Natura"]
@english_summary "True sorrow existed in Christ alongside beatific joy of fruition because divine dispensation restrained the overflow of higher fruition into the sensitive appetite."
-/
theorem thm_III_q15_a6 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.tristitiaInChristo ∧
    M.gaudiumFruitionis ∧
    M.dispensatioNonRedundat := by
  rcases hB with ⟨_, hIP152, _, _, _, _, _, _, _, _, _, _, _, _, hDisp, _, _, hGaud,
    _, _, _, _, _, _, hA6, _⟩
  exact ⟨hA6 ⟨hIP152, hDisp, hGaud⟩, hGaud, hDisp⟩

/--
@provenance st_id="III.q15.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Timor", "Tristitia", "Motus", "Ratio", "Peccatum", "Natura"]
@english_summary "Fear of apprehended future evil existed in Christ's sensitive appetite without uncertainty of reason or sin."
-/
theorem thm_III_q15_a7 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.timorInChristo ∧
    ¬ M.incertitudoRationis ∧
    ¬ M.timorExPeccato := by
  rcases hB with ⟨hIP151, hIP152, _, _, _, _, _, _, _, _, _, _, _, _, hDisp, _, _, _,
    _, _, _, _, _, _, _, hA7, _⟩
  exact hA7 ⟨hIP152, hDisp, hIP151⟩

/--
@provenance st_id="III.q15.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Admiratio", "Simpliciter", "SecundumQuid", "QuoIntelligitur", "Ratio"]
@english_summary "Wonder was absent from Christ simpliciter and relative to divine, beatific, and infused knowledge, occurring only secundum quid in acquired experimental cognition."
-/
theorem thm_III_q15_a8 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.admiratioSimpliciter ∧
    ¬ M.admiratioSecundumQuid .scientiaDivina ∧
    ¬ M.admiratioSecundumQuid .scientiaBeata ∧
    ¬ M.admiratioSecundumQuid .scientiaInfusa ∧
    M.admiratioSecundumQuid .scientiaAcquisita := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, hA8, _⟩
  rcases hA8 with ⟨hNoSimp, hIff⟩
  refine ⟨hNoSimp, ?_, ?_, ?_, (hIff .scientiaAcquisita).2 rfl⟩
  · intro h; cases (hIff .scientiaDivina).1 h
  · intro h; cases (hIff .scientiaBeata).1 h
  · intro h; cases (hIff .scientiaInfusa).1 h

/--
@provenance st_id="III.q15.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ira", "Vitium", "Virtus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Vicious unregulated anger was absent from Christ, whereas zealous anger moderated by reason was present in him secundum quid."
-/
theorem thm_III_q15_a9 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.iraSecundumQuid .iraPerVitium ∧
    M.iraSecundumQuid .iraPerZelum ∧
    M.passionesRegulataeRatione := by
  rcases hB with ⟨hIP151, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, hA4, _, _, _, _, _, hA9, _⟩
  rcases hA9 ⟨hIP151, hA4.2.2.2.2.1⟩ with ⟨hNoVit, hZel⟩
  exact ⟨hNoVit, hZel, hA4.2.2.2.2.1⟩

/--
@provenance st_id="III.q15.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "Beatitudo", "Natura", "Simpliciter"]
@english_summary "Christ was simultaneously a wayfarer (viator) in his passible mortal body and a comprehensor in his soul enjoying beatific vision."
-/
theorem thm_III_q15_a10 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.statusViaeChristi .inVia ∧
    M.statusViaeChristi .comprehensorBeatus ∧
    M.corpusPassibileEtMortale ∧
    M.beatitudoInAnima := by
  rcases hB with ⟨_, hIP152, _, _, _, _, _, _, _, _, _, _, _, _, _, hCorp, hBeat, _,
    _, _, _, _, _, _, _, _, _, _, hA10, _⟩
  rcases hA10 ⟨hIP152, hCorp, hBeat⟩ with ⟨hVia, hComp⟩
  exact ⟨hVia, hComp, hCorp, hBeat⟩

/--
@provenance st_id="III.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Persona", "Hypostasis", "Natura", "PerSe", "Accidens", "Simpliciter"]
@english_summary "The proposition 'God is man' is true by identity of the single divine suppositum subsisting in both natures, not by identity of natures, accidental union, or participated denomination."
-/
theorem thm_III_q16_a1 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.veraDeusEstHomo ∧
    M.modusDeusEstHomo .identitasSuppositi ∧
    ¬ M.modusDeusEstHomo .identitasNaturae ∧
    ¬ M.modusDeusEstHomo .unioAccidentalis ∧
    ¬ M.modusDeusEstHomo .denominatioParticipata := by
  rcases hB with ⟨_, _, hIP161, _, _, hUnio, _, _, hDuae, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, hA1, _⟩
  rcases hA1 ⟨hIP161, hUnio, hDuae⟩ with ⟨hVera, hIff⟩
  refine ⟨hVera, (hIff .identitasSuppositi).2 rfl, ?_, ?_, ?_⟩
  · intro h; cases (hIff .identitasNaturae).1 h
  · intro h; cases (hIff .unioAccidentalis).1 h
  · intro h; cases (hIff .denominatioParticipata).1 h

/--
@provenance st_id="III.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Natura", "Substantia", "Accidens"]
@english_summary "Granted the reality of both natures united in one suppositum, 'Man is God' is true by identity of suppositum, not by identity of natures, accidental union, or participated denomination."
-/
theorem thm_III_q16_a2 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.veraHomoEstDeus ∧
    M.modusHomoEstDeus .identitasSuppositi ∧
    ¬ M.modusHomoEstDeus .identitasNaturae ∧
    ¬ M.modusHomoEstDeus .unioAccidentalis ∧
    ¬ M.modusHomoEstDeus .denominatioParticipata := by
  rcases hB with ⟨_, _, hIP161, _, _, hUnio, _, _, _, hUnus, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, hA2, _⟩
  rcases hA2 ⟨hIP161, hUnio, hUnus⟩ with ⟨hVera, hIff⟩
  refine ⟨hVera, (hIff .identitasSuppositi).2 rfl, ?_, ?_, ?_⟩
  · intro h; cases (hIff .identitasNaturae).1 h
  · intro h; cases (hIff .unioAccidentalis).1 h
  · intro h; cases (hIff .denominatioParticipata).1 h

/--
@provenance st_id="III.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Persona", "Natura", "Ratio"]
@english_summary "Christ cannot properly be called a 'lordly man' (homo dominicus), since that denomination implies a distinct subject or extrinsic belonging incompatible with one suppositum."
-/
theorem thm_III_q16_a3 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.diciturHomoDominicus ∧ M.homoDominicusImplicatDivisionem := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, hUnus, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, hA3, hDiv, _⟩
  exact ⟨hA3 ⟨hUnus, hDiv⟩, hDiv⟩

/--
@provenance st_id="III.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Persona", "Natura"]
@english_summary "Concrete properties of the human nature may be predicated of the Son of God, and concrete divine properties of Christ as man, because both terms signify the same single hypostasis."
-/
theorem thm_III_q16_a4 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.praedicatioConcretaHumanaDeDeo ∧
    M.praedicatioConcretaDivinaDeHomine ∧
    M.unusSuppositus := by
  rcases hB with ⟨_, _, hIP161, _, _, hUnio, _, _, _, hUnus, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA4, _⟩
  rcases hA4 ⟨hIP161, hUnio, hUnus⟩ with ⟨hHD, hDH⟩
  exact ⟨hHD, hDH, hUnus⟩

/--
@provenance st_id="III.q16.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Hypostasis", "SecundumSe"]
@english_summary "Abstract properties proper to human nature cannot be predicated of the Divine Nature, nor divine properties of the human nature, because the two natures remain distinct."
-/
theorem thm_III_q16_a5 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.praedicatioAbstractaHumanaDeDivina ∧
    ¬ M.praedicatioAbstractaDivinaDeHumana ∧
    M.duaeNaturaeDistinctae := by
  rcases hB with ⟨_, _, hIP161, _, _, _, _, _, hDuae, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA5, _⟩
  rcases hA5 ⟨hIP161, hDuae⟩ with ⟨hHD, hDH⟩
  exact ⟨hHD, hDH, hDuae⟩

/--
@provenance st_id="III.q16.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Natura", "Hypostasis", "SecundumQuid"]
@english_summary "'God was made man' is true because the immutable eternal Son began to subsist in human nature through a real relation on the created human side without mutation in the Divine Nature."
-/
theorem thm_III_q16_a6 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.filiusDeiFactusEstHomo ∧
    ¬ M.mutatioInNaturaDivina ∧
    M.relatioAssumptionisInHumana := by
  rcases hB with ⟨_, _, _, hIP162, _, _, _, _, _, _, _, hImmut, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA6, _⟩
  exact hA6 ⟨hIP162, hImmut⟩

/--
@provenance st_id="III.q16.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "'Man was made God' is false simpliciter for a preexisting human subject and for the eternal suppositum, holding only in the sense signifying the terminus of assumption; encodes non-bijective Disputatio III.q16.a7 where OBJ_3 is answered directly in respondeo and RES_3 targets OBJ_4."
-/
theorem thm_III_q16_a7 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    (¬ M.homoFactusEstDeusSimpliciter ∧
      ¬ M.homoFactusEstDeusSecundum .subiectumHumanumPraeexistens ∧
      ¬ M.homoFactusEstDeusSecundum .suppositumAeternumUtFieri ∧
      M.homoFactusEstDeusSecundum .terminusAssumptionisSecundumQuid) ∧
    (M.disputatioQ16A7.respondet .res1 .obj1 ∧
      M.disputatioQ16A7.respondet .res2 .obj2 ∧
      M.disputatioQ16A7.directRespondeoObj .obj3 ∧
      (∀ r : ResIIIq16a7, ¬ M.disputatioQ16A7.respondet r .obj3) ∧
      (∀ o : ObjIIIq16a7, M.disputatioQ16A7.respondet .res3 o ↔ o = .obj4) ∧
      (M.disputatioQ16A7.sedContra → ∀ o : ObjIIIq16a7, ¬ M.disputatioQ16A7.obj o)) := by
  rcases hB with ⟨_, _, _, hIP162, _, _, _, _, _, _, hAet, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA7, hDisp, _⟩
  rcases hA7 ⟨hIP162, hAet⟩ with ⟨hNoSimp, hIff⟩
  rcases hDisp with ⟨hR1O1, hR2O2, hR3O4, hDir3, hNoR3, hR3Only, hSC⟩
  refine ⟨⟨hNoSimp, ?_, ?_, (hIff .terminusAssumptionisSecundumQuid).2 rfl⟩,
    ⟨hR1O1.1, hR2O2.1, hDir3, hNoR3, ?_, hSC⟩⟩
  · intro h; cases (hIff .subiectumHumanumPraeexistens).1 h
  · intro h; cases (hIff .suppositumAeternumUtFieri).1 h
  · intro o
    constructor
    · exact hR3Only o
    · intro ho; rw [ho]; exact hR3O4.1

/--
@provenance st_id="III.q16.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Natura", "Suppositum"]
@english_summary "Christ is not to be called a creature simpliciter, because he supposits as the uncreated Person, but only secundum quid by reason of his created human nature."
-/
theorem thm_III_q16_a8 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.christusCreaturaSimpliciter ∧ M.christusCreaturaSecundumQuid := by
  rcases hB with ⟨_, _, hIP161, _, _, _, _, _, _, _, hAet, _, hHumCre, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA8, _⟩
  rcases hA8 ⟨hIP161, hAet, hHumCre⟩ with ⟨hNoSimp, hSec⟩
  let QP : QualifiedPred Unit Unit :=
    ⟨fun _ => M.christusCreaturaSimpliciter, fun _ _ => M.christusCreaturaSecundumQuid⟩
  exact distinguo_simpliciter_secundumQuid QP () () hNoSimp hSec

/--
@provenance st_id="III.q16.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "Suppositum", "Natura"]
@english_summary "'This Man' (Christ) supposits for the eternal Person, so he did not begin to be simpliciter and was always; he began to be only secundum quid with respect to his human nature."
-/
theorem thm_III_q16_a9 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.isteHomoIncoepitEsseSimpliciter ∧
    M.isteHomoIncoepitEsseSecundumQuid ∧
    M.isteHomoFuitSemper := by
  rcases hB with ⟨_, _, hIP161, _, _, _, _, _, _, _, hAet, _, hHumCre, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA9, _⟩
  exact hA9 ⟨hIP161, hAet, hHumCre⟩

/--
@provenance st_id="III.q16.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Suppositum", "SecundumQuid"]
@english_summary "'Christ as man is a creature' is true when 'man' is reduplicated ratione naturae and false when taken ratione suppositi."
-/
theorem thm_III_q16_a10 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.reduplicatioCreatura .rationeNaturae ∧
    ¬ M.reduplicatioCreatura .rationeSuppositi := by
  rcases hB with ⟨_, _, _, hIP162, _, _, _, _, _, _, hAet, _, hHumCre, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA10_12, _⟩
  rcases hA10_12 ⟨hIP162, hHumCre, hAet⟩ with ⟨hCr, _, _⟩
  refine ⟨(hCr .rationeNaturae).2 rfl, ?_⟩
  intro h; cases (hCr .rationeSuppositi).1 h

/--
@provenance st_id="III.q16.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Suppositum"]
@english_summary "'Christ as man is God' is false when 'man' is reduplicated ratione naturae and true only when taken ratione suppositi."
-/
theorem thm_III_q16_a11 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.reduplicatioDeus .rationeNaturae ∧
    M.reduplicatioDeus .rationeSuppositi := by
  rcases hB with ⟨_, _, _, hIP162, _, _, _, _, _, _, hAet, _, hHumCre, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA10_12, _⟩
  rcases hA10_12 ⟨hIP162, hHumCre, hAet⟩ with ⟨_, hDe, _⟩
  refine ⟨?_, (hDe .rationeSuppositi).2 rfl⟩
  intro h; cases (hDe .rationeNaturae).1 h

/--
@provenance st_id="III.q16.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Hypostasis", "Persona", "Natura", "Suppositum", "Ratio"]
@english_summary "'Christ as man is a hypostasis or person' is false ratione naturae (since human nature yields no second person) and true ratione suppositi."
-/
theorem thm_III_q16_a12 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.reduplicatioHypostasis .rationeNaturae ∧
    M.reduplicatioHypostasis .rationeSuppositi := by
  rcases hB with ⟨_, _, _, hIP162, _, _, _, _, _, _, hAet, _, hHumCre, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA10_12, _⟩
  rcases hA10_12 ⟨hIP162, hHumCre, hAet⟩ with ⟨_, _, hHy⟩
  refine ⟨?_, (hHy .rationeSuppositi).2 rfl⟩
  intro h; cases (hHy .rationeNaturae).1 h

/--
@provenance st_id="III.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Hypostasis", "Suppositum", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Because Christ has two distinct natures united in one hypostasis/suppositum, he is one simpliciter and not two in suppositum, being two only secundum quid by reason of his two natures."
-/
theorem thm_III_q17_a1 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.christusUnumSimpliciter ∧
    ¬ M.christusDuoSimpliciter ∧
    ¬ M.christusDuoSecundumQuidSuppositi ∧
    M.christusDuoSecundumQuidNaturarum ∧
    M.numerusNaturarum = 2 ∧
    M.numerusSuppositorum = 1 := by
  rcases hB with ⟨_, _, _, _, hIP171, hUnio, hNoEss, _, hDuae, hUnus, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ17A1, _⟩
  exact hQ17A1 ⟨hIP171, hUnio, hUnus, hDuae, hNoEss⟩

/--
@provenance st_id="III.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Hypostasis", "Suppositum", "Natura", "PerSe", "Simpliciter", "SecundumQuid", "Ens"]
@english_summary "Because substantial esse belongs properly per se to the subsisting suppositum, there is only one personal esse simpliciter in Christ, while any esse pertaining to human nature is only secundum quid."
-/
theorem thm_III_q17_a2 (M : III_Q15_Q17_DeIncarnationeState) (hB : RespondeoBody M) :
    M.esseChristi .essePersonaleSimpliciter ∧
    M.esseChristi .esseSecundumQuidNaturae ∧
    ¬ M.duoEssePersonalia ∧
    M.essePertinetPerSeAdSuppositum ∧
    M.numerusEsseSimpliciter = 1 := by
  rcases hB with ⟨_, _, _, _, hIP171, _, _, _, hDuae, hUnus, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQ17A2⟩
  exact hQ17A2 ⟨hIP171, hUnus, hDuae⟩

end FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione
