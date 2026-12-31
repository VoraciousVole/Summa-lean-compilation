import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione

/-!
@provenance st_id="III.q15.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Natura", "Suppositum", "Persona", "Hypostasis", "Substantia", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "SecundumSe", "IdemRe", "DifferensRatione", "Ratio", "Gratia", "Virtus", "Vitium", "Motus", "Beatitudo", "Viator", "Possibile", "Conveniens"]
@english_summary "Phase 5B.1 D3_FIRST_ORDER_DEEP Adjudicated Lean 4 formalization of Summa Theologiae, Tertia Pars, Questions 15-17 (III_Q15_Q17_DeIncarnatione, 24 articles, register S1_METAPHYSICS) parameterized over a first-order typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags), total negatively-guarded Option ModusResponsionis Disputatio coverage across all 24 articles (including non-bijective q15.a4 and q16.a7), active deductive consumption of bridge_ip_0151..0171, ActionCorridor virtue integration, and full reconciliation of all 9 dual-blind divergences."
-/

namespace FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione

/-! ## Adjudicated Christological Taxonomies -/

/-- Respects qualifying how "sin" is denied or predicated of Christ (`ST III, q. 15, a. 1`; 2 Cor. 5:21). -/
inductive RespectusPeccatiChristi where
  | ratioCulpae
  | ratioPoenaeAssumptae
  | ratioSacrificiiProPeccato
  deriving DecidableEq, Repr

/-- Faculties of Christ's human soul ordered under fullness of grace and virtue (`ST III, q. 15, aa. 1–6`). -/
inductive FacultasAnimaeChristi where
  | intellectusSuperior
  | voluntasSuperior
  | appetitusSensitivus
  deriving DecidableEq, Repr

/-- Fourfold taxonomy of Christ's knowledge governing ignorance and wonder (`ST III, q. 15, aa. 3, 8`). -/
inductive GenusScientiaeChristi where
  | scientiaDivina
  | scientiaBeata
  | scientiaInfusa
  | scientiaAcquisita
  deriving DecidableEq, Repr

/-- Bodily passion, animal passion, reason-governed `propassio`, and vicious full `passio` (`ST III, q. 15, a. 4`). -/
inductive ModusPassionis where
  | passioCorporalis
  | passioAnimalisSubRatione
  | propassioModerata
  | passioVitiosaContraRationem
  deriving DecidableEq, Repr

/-- Natural shrinking from apprehended evil vs. fear from rational uncertainty or sin (`ST III, q. 15, a. 7`). -/
inductive ModusTimoris where
  | timorNaturalisMaliApprehensi
  | timorExIncertitudineRationis
  | timorExCulpaPeccati
  deriving DecidableEq, Repr

/-- Zealous anger moderated by reason vs. vicious anger disturbing reason (`ST III, q. 15, a. 9`). -/
inductive GenusIrae where
  | iraPerZelumRationis
  | iraPerVitiumContraRationem
  deriving DecidableEq, Repr

/-- Dual respects allowing Christ to be simultaneously `comprehensor` and `viator` (`ST III, q. 15, a. 10`). -/
inductive RespectusStatusChristi where
  | secundumAnimaeFruitionem
  | secundumCorporisPassibilitatem
  deriving DecidableEq, Repr

/-- Grounds of predication in Christological propositions (`ST III, q. 16, aa. 1–4`). -/
inductive ModusPraedicationis where
  | identitasNaturae
  | identitasSuppositi
  | unioAccidentalis
  | denominatioParticipata
  deriving DecidableEq, Repr

/-- Christological predicates tested across concrete suppositum vs. abstract nature (`ST III, q. 16, aa. 1–5`). -/
inductive ProprietasChristologica where
  | divinaAeternaImmutabilis
  | humanaCreataPassibilis
  | homoDominicusExtrinsecus
  deriving DecidableEq, Repr

/-- Three grammatical/ontological readings of *homo factus est Deus* (`ST III, q. 16, a. 7`). -/
inductive SensusFactusQ16A7 where
  | determinatSubiectumPraeexistens
  | determinatPraedicatumUtFieriSuppositi
  | significatTerminumAssumptionisIncarnationem
  deriving DecidableEq, Repr

/-- Qualification respects contrasting the eternal Suppositum with the assumed human nature (`ST III, q. 16, aa. 8–9`; `q. 17, a. 1`). -/
inductive RespectusNaturaeVelSuppositi where
  | rationeSuppositiAeterni
  | rationeNaturaeHumanaeAssumptae
  deriving DecidableEq, Repr

/-- Two interpretive senses of the reduplication *secundum quod homo* (`ST III, q. 16, aa. 10–12`). -/
inductive ModusReduplicationis where
  | rationeNaturae
  | rationeSuppositi
  deriving DecidableEq, Repr

/-- Respects of `esse` distinguished in Christ (`ST III, q. 17, a. 2`). -/
inductive AspectusEntis where
  | essePersonaleSimpliciter
  | esseSecundumQuidNaturae
  deriving DecidableEq, Repr

/-! ## Complete Negatively-Guarded `Option` *Disputatio* Architecture (`qq. 15–17`, 24 Articles) -/

/-- Closed enumeration of all 24 articles of `ST III, qq. 15–17`. -/
inductive ArticulusQ15Q17 where
  | q15_a1 | q15_a2 | q15_a3 | q15_a4 | q15_a5
  | q15_a6 | q15_a7 | q15_a8 | q15_a9 | q15_a10
  | q16_a1 | q16_a2 | q16_a3 | q16_a4 | q16_a5 | q16_a6
  | q16_a7 | q16_a8 | q16_a9 | q16_a10 | q16_a11 | q16_a12
  | q17_a1 | q17_a2
  deriving DecidableEq, Repr

/-- Bijection from `ArticulusQ15Q17` to canonical `ArticulusId` strings. -/
def articulusIdOf : ArticulusQ15Q17 → ArticulusId
  | .q15_a1  => ⟨"III.q15.a1"⟩
  | .q15_a2  => ⟨"III.q15.a2"⟩
  | .q15_a3  => ⟨"III.q15.a3"⟩
  | .q15_a4  => ⟨"III.q15.a4"⟩
  | .q15_a5  => ⟨"III.q15.a5"⟩
  | .q15_a6  => ⟨"III.q15.a6"⟩
  | .q15_a7  => ⟨"III.q15.a7"⟩
  | .q15_a8  => ⟨"III.q15.a8"⟩
  | .q15_a9  => ⟨"III.q15.a9"⟩
  | .q15_a10 => ⟨"III.q15.a10"⟩
  | .q16_a1  => ⟨"III.q16.a1"⟩
  | .q16_a2  => ⟨"III.q16.a2"⟩
  | .q16_a3  => ⟨"III.q16.a3"⟩
  | .q16_a4  => ⟨"III.q16.a4"⟩
  | .q16_a5  => ⟨"III.q16.a5"⟩
  | .q16_a6  => ⟨"III.q16.a6"⟩
  | .q16_a7  => ⟨"III.q16.a7"⟩
  | .q16_a8  => ⟨"III.q16.a8"⟩
  | .q16_a9  => ⟨"III.q16.a9"⟩
  | .q16_a10 => ⟨"III.q16.a10"⟩
  | .q16_a11 => ⟨"III.q16.a11"⟩
  | .q16_a12 => ⟨"III.q16.a12"⟩
  | .q17_a1  => ⟨"III.q17.a1"⟩
  | .q17_a2  => ⟨"III.q17.a2"⟩

/-- Resolution source locus within an article's Scholastic *Disputatio* (`Respondeo` or `RES_1..RES_7`). -/
inductive FonsResolutionis where
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  | res6
  | res7
  deriving DecidableEq, Repr

/-- Target locus addressed by a resolution (`OBJ_1..OBJ_7` or `SC_1`). -/
inductive ScopusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | obj6
  | obj7
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical disposition tagging each *Disputatio* resolution edge. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Exact `numObjections` count matching `FormalSumma/Structure/TertiaPars.lean`. -/
def canonNumObjections : ArticulusQ15Q17 → Nat
  | .q15_a1 => 5
  | .q15_a6 | .q16_a1 | .q16_a7 | .q17_a2 => 4
  | .q17_a1 => 7
  | _       => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/TertiaPars.lean` (`1` across all 24 articles). -/
def canonNumSedContra : ArticulusQ15Q17 → Nat
  | _ => 1

/-- Exact `resolutions.length` count matching `FormalSumma/Structure/TertiaPars.lean` (`3` for `q16.a7` with `DirectResp:OBJ_3`). -/
def canonNumResolutions : ArticulusQ15Q17 → Nat
  | .q15_a1 => 5
  | .q15_a6 | .q16_a1 | .q17_a2 => 4
  | .q17_a1 => 7
  | _       => 3

/--
Total, negatively-guarded `Option ModusResponsionis` *Disputatio* table across all 24 articles of
`ST III, qq. 15–17`, matching `FormalSumma/Structure/TertiaPars.lean` and returning `none` on
every non-edge, out-of-range locus, or unmapped *ad* slot.
-/
def canonDisputatioEdge (a : ArticulusQ15Q17) (src : FonsResolutionis)
    (tgt : ScopusDisputationis) : Option ModusResponsionis :=
  match a with
  | .q15_a1 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .refutedPremise
      | .res5, .obj5 => some .refutedPremise
      | _, _         => none
  | .q15_a3 | .q15_a9 | .q16_a11 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q15_a4 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res2, .obj3 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q15_a6 | .q17_a2 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .refutedPremise
      | _, _         => none
  | .q16_a1 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q16_a6 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q16_a7 =>
      match src, tgt with
      | .res1,      .obj1 => some .refutedPremise
      | .res2,      .obj2 => some .refutedPremise
      | .respondeo, .obj3 => some .directRespondeo
      | .res3,      .obj4 => some .refutedPremise
      | _, _              => none
  | .q16_a9 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q16_a10 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q16_a12 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q17_a1 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .refutedPremise
      | .res5, .obj5 => some .distinguishedSecundumQuid
      | .res6, .obj6 => some .refutedPremise
      | .res7, .obj7 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q15_a2 | .q15_a5 | .q15_a7 | .q15_a8 | .q15_a10
  | .q16_a2 | .q16_a3 | .q16_a4 | .q16_a5 | .q16_a8 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none

/-! ## First-Order Typed Carrier State (`100%` Rich Non-`Prop` Fields, `0` Bare `: Prop` Flags) -/

/--
First-order typed model state for `III_Q15_Q17_DeIncarnatione` (`ST III, qq. 15–17`) parameterized
over `(U : Type)`. Every field is a typed Kernel/Corridor record, entity anchor, relational/functional
predicate over `U`, `Suppositum U`, `Natura U`, `Esse U`, `QualifiedPred` (with carrier ≠ respect),
`DistinctioReEtRatione U`, or total `Option ModusResponsionis` *Disputatio* map (`0` bare `: Prop`
flags, `0` `QualifiedPred α α` conflations, `0` unused fields).
-/
structure III_Q15_Q17_DeIncarnationeState (U : Type) where
  /-- Isolated unstated Scholastic/Aristotelian/Patristic bridge premises (`IP-0151`..`IP-0171`). -/
  ip          : ImplicitPremisesIII_Q15_Q17_DeIncarnatione
  /-- Core `Prima Pars` ontology separating `actusPurusDeus` from composite creatures. -/
  ontologia   : OntologiaPrima U
  /-- Non-collapsing Thomistic modal hierarchy (`necessariumAbsolute`, `conveniens`, `possibile`). -/
  ordoModalis : OrdoModalis

  -- Complete 24-article negatively-guarded Disputatio table and corpus counts
  numObjections  : ArticulusQ15Q17 → Nat
  numSedContra   : ArticulusQ15Q17 → Nat
  numResolutions : ArticulusQ15Q17 → Nat
  disputatioEdge : ArticulusQ15Q17 → FonsResolutionis → ScopusDisputationis → Option ModusResponsionis

  -- Core hypostatic-union domain subjects, natures, suppositum, and personal esse
  personaVerbi            : U
  christus                : U
  animaChristi            : U
  corpusChristi           : U
  suppositumUnicum        : Suppositum U
  naturaDivina            : Natura U
  naturaHumana            : Natura U
  essePersonaleVerbi      : Esse U
  distinctioHypostatica   : DistinctioReEtRatione U
  subsistitInNatura       : Suppositum U → Natura U → Prop
  unioInNaturaConfusa     : Natura U → Natura U → Prop

  -- III.q15.aa.1–3: Sinlessness, fullness of grace/virtue (ActionCorridor), fomes, and 4-fold knowledge
  habetGratiamPlenam         : U → Prop
  habitusAnimae              : U → HabitusCorridorSpec U FacultasAnimaeChristi Ratio
  habetPeccatum              : QualifiedPred U RespectusPeccatiChristi
  causalitasDefectusAssumpti : U → CausalitasModus
  appetitusSubiectusRationi  : U → Prop
  habetFomitemPeccati        : U → Prop
  habetScientiamPlenam       : U → GenusScientiaeChristi → Prop
  habetIgnorantiam           : QualifiedPred U GenusScientiaeChristi
  profectusExperientiae      : U → GenusScientiaeChristi → Prop

  -- III.q15.aa.4–10: Propassiones, dispensation of non-redundancy, pain, sorrow, fear, wonder, anger, & simul viator/comprehensor
  patiturAnimaSecundum            : U → ModusPassionis → Prop
  causalitasPassionisCorporalis   : U → CausalitasModus
  passionesRegulataeRatione       : U → Prop
  redundantiaBeatitudinisSuspensa : U → Prop
  estCorpusPassibileEtMortale     : U → Prop
  habetDoloremSensibilem          : U → Prop
  habetGaudiumFruitionis          : U → Prop
  habetTristitiamVeram            : U → Prop
  habetTimoremSecundum            : U → ModusTimoris → Prop
  admiratioInChristo              : QualifiedPred U GenusScientiaeChristi
  iraQualificata                  : QualifiedPred U GenusIrae
  habetStatumViae                 : U → StatusViae → Prop
  statusSecundumRespectum         : U → RespectusStatusChristi → StatusViae

  -- III.q16.aa.1–12: Communicatio idiomatum (concrete vs. abstract), fieri without divine mutation, creaturehood, & reduplication
  praedicaturConcreteDeSupposito : U → ModusPraedicationis → ProprietasChristologica → Prop
  praedicaturAbstracteDeNatura   : Natura U → ProprietasChristologica → Prop
  factusEstInNatura              : Suppositum U → Natura U → Prop
  subitMutationemIntrinsecam     : Natura U → Prop
  relatioRealisAssumptionis      : Natura U → Suppositum U → Prop
  homoFactusDeusQual             : QualifiedPred U SensusFactusQ16A7
  estCreaturaQual                : QualifiedPred U RespectusNaturaeVelSuppositi
  incoepitEsseQual               : QualifiedPred U RespectusNaturaeVelSuppositi
  fuitAbAeterno                  : U → Prop
  reduplicatioCreaturaQual       : QualifiedPred U ModusReduplicationis
  reduplicatioDeusQual           : QualifiedPred U ModusReduplicationis
  reduplicatioHypostasisQual     : QualifiedPred U ModusReduplicationis

  -- III.q17.aa.1–2: Unum simpliciter vs. duo secundum quid, and single personal esse of the suppositum
  estUnumSimpliciter             : U → Prop
  estDuoQual                     : QualifiedPred U RespectusNaturaeVelSuppositi
  naturaeInChristo               : List (Natura U)
  suppositaInChristo             : List (Suppositum U)
  essePertinetPerSeAdSuppositum  : Esse U → Suppositum U → Prop
  pluralitasEsseQual             : QualifiedPred U AspectusEntis
  esseSimpliciterInChristo       : List (Esse U)

/-! ## Per-Article Negatively-Guarded *Disputatio* Predicates (All 24 Articles) -/

/-- Exact total *Disputatio* soundness across all 24 articles of `ST III, qq. 15–17`. -/
def DisputatioClusterSound {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (∀ a : ArticulusQ15Q17, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusQ15Q17, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusQ15Q17, M.numResolutions a = canonNumResolutions a) ∧
  (∀ a : ArticulusQ15Q17, ∀ src : FonsResolutionis, ∀ tgt : ScopusDisputationis,
    M.disputatioEdge a src tgt = canonDisputatioEdge a src tgt)

def disputatio_q15_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a1 = 5 ∧ M.numSedContra .q15_a1 = 1 ∧ M.numResolutions .q15_a1 = 5 ∧
  M.disputatioEdge .q15_a1 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q15_a1 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a1 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a1 .res4 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q15_a1 .res5 .obj5 = some .refutedPremise ∧
  M.disputatioEdge .q15_a1 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a1 .res6 .obj6 = none

def disputatio_q15_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a2 = 3 ∧ M.numSedContra .q15_a2 = 1 ∧ M.numResolutions .q15_a2 = 3 ∧
  M.disputatioEdge .q15_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a2 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a2 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a2 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a2 .res4 .obj4 = none

def disputatio_q15_a3 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a3 = 3 ∧ M.numSedContra .q15_a3 = 1 ∧ M.numResolutions .q15_a3 = 3 ∧
  M.disputatioEdge .q15_a3 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q15_a3 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a3 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a3 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a3 .res4 .obj4 = none

/-- Non-bijective *Disputatio* of `III.q15.a4`: `RES_2` targets `OBJ_1`, `OBJ_2`, and `OBJ_3`, while `RES_1` targets only `OBJ_1` and `RES_3` targets only `OBJ_3`. -/
def disputatio_q15_a4 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a4 = 3 ∧ M.numSedContra .q15_a4 = 1 ∧ M.numResolutions .q15_a4 = 3 ∧
  M.disputatioEdge .q15_a4 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a4 .res2 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a4 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a4 .res2 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a4 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a4 .res1 .obj2 = none ∧
  M.disputatioEdge .q15_a4 .res1 .obj3 = none ∧
  M.disputatioEdge .q15_a4 .res3 .obj1 = none ∧
  M.disputatioEdge .q15_a4 .res3 .obj2 = none ∧
  M.disputatioEdge .q15_a4 .respondeo .obj1 = none

def disputatio_q15_a5 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a5 = 3 ∧ M.numSedContra .q15_a5 = 1 ∧ M.numResolutions .q15_a5 = 3 ∧
  M.disputatioEdge .q15_a5 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a5 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a5 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a5 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a5 .res4 .obj4 = none

def disputatio_q15_a6 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a6 = 4 ∧ M.numSedContra .q15_a6 = 1 ∧ M.numResolutions .q15_a6 = 4 ∧
  M.disputatioEdge .q15_a6 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a6 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a6 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a6 .res4 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q15_a6 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a6 .res5 .obj5 = none

def disputatio_q15_a7 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a7 = 3 ∧ M.numSedContra .q15_a7 = 1 ∧ M.numResolutions .q15_a7 = 3 ∧
  M.disputatioEdge .q15_a7 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a7 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a7 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a7 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a7 .res4 .obj4 = none

def disputatio_q15_a8 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a8 = 3 ∧ M.numSedContra .q15_a8 = 1 ∧ M.numResolutions .q15_a8 = 3 ∧
  M.disputatioEdge .q15_a8 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a8 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a8 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a8 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a8 .res4 .obj4 = none

def disputatio_q15_a9 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a9 = 3 ∧ M.numSedContra .q15_a9 = 1 ∧ M.numResolutions .q15_a9 = 3 ∧
  M.disputatioEdge .q15_a9 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q15_a9 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a9 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a9 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a9 .res4 .obj4 = none

def disputatio_q15_a10 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q15_a10 = 3 ∧ M.numSedContra .q15_a10 = 1 ∧ M.numResolutions .q15_a10 = 3 ∧
  M.disputatioEdge .q15_a10 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q15_a10 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q15_a10 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q15_a10 .respondeo .obj1 = none ∧
  M.disputatioEdge .q15_a10 .res4 .obj4 = none

def disputatio_q16_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a1 = 4 ∧ M.numSedContra .q16_a1 = 1 ∧ M.numResolutions .q16_a1 = 4 ∧
  M.disputatioEdge .q16_a1 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a1 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a1 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a1 .res4 .obj4 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a1 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a1 .res5 .obj5 = none

def disputatio_q16_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a2 = 3 ∧ M.numSedContra .q16_a2 = 1 ∧ M.numResolutions .q16_a2 = 3 ∧
  M.disputatioEdge .q16_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a2 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a2 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a2 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a2 .res4 .obj4 = none

def disputatio_q16_a3 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a3 = 3 ∧ M.numSedContra .q16_a3 = 1 ∧ M.numResolutions .q16_a3 = 3 ∧
  M.disputatioEdge .q16_a3 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a3 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a3 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a3 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a3 .res4 .obj4 = none

def disputatio_q16_a4 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a4 = 3 ∧ M.numSedContra .q16_a4 = 1 ∧ M.numResolutions .q16_a4 = 3 ∧
  M.disputatioEdge .q16_a4 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a4 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a4 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a4 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a4 .res4 .obj4 = none

def disputatio_q16_a5 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a5 = 3 ∧ M.numSedContra .q16_a5 = 1 ∧ M.numResolutions .q16_a5 = 3 ∧
  M.disputatioEdge .q16_a5 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a5 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a5 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a5 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a5 .res4 .obj4 = none

def disputatio_q16_a6 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a6 = 3 ∧ M.numSedContra .q16_a6 = 1 ∧ M.numResolutions .q16_a6 = 3 ∧
  M.disputatioEdge .q16_a6 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a6 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a6 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a6 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a6 .res4 .obj4 = none

/-- Non-bijective *Disputatio* of `III.q16.a7`: `OBJ_3` is answered directly in `Respondeo` (with zero standalone *ad 3* edges) while `RES_3` targets `OBJ_4`. -/
def disputatio_q16_a7 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a7 = 4 ∧ M.numSedContra .q16_a7 = 1 ∧ M.numResolutions .q16_a7 = 3 ∧
  M.disputatioEdge .q16_a7 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a7 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a7 .respondeo .obj3 = some .directRespondeo ∧
  M.disputatioEdge .q16_a7 .res3 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q16_a7 .res1 .obj3 = none ∧
  M.disputatioEdge .q16_a7 .res2 .obj3 = none ∧
  M.disputatioEdge .q16_a7 .res3 .obj3 = none ∧
  M.disputatioEdge .q16_a7 .res4 .obj4 = none

def disputatio_q16_a8 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a8 = 3 ∧ M.numSedContra .q16_a8 = 1 ∧ M.numResolutions .q16_a8 = 3 ∧
  M.disputatioEdge .q16_a8 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a8 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a8 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a8 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a8 .res4 .obj4 = none

def disputatio_q16_a9 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a9 = 3 ∧ M.numSedContra .q16_a9 = 1 ∧ M.numResolutions .q16_a9 = 3 ∧
  M.disputatioEdge .q16_a9 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a9 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a9 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a9 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a9 .res4 .obj4 = none

def disputatio_q16_a10 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a10 = 3 ∧ M.numSedContra .q16_a10 = 1 ∧ M.numResolutions .q16_a10 = 3 ∧
  M.disputatioEdge .q16_a10 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q16_a10 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a10 .res3 .obj3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a10 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a10 .res4 .obj4 = none

def disputatio_q16_a11 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a11 = 3 ∧ M.numSedContra .q16_a11 = 1 ∧ M.numResolutions .q16_a11 = 3 ∧
  M.disputatioEdge .q16_a11 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a11 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q16_a11 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q16_a11 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a11 .res4 .obj4 = none

def disputatio_q16_a12 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q16_a12 = 3 ∧ M.numSedContra .q16_a12 = 1 ∧ M.numResolutions .q16_a12 = 3 ∧
  M.disputatioEdge .q16_a12 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a12 .res2 .obj2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a12 .res3 .obj3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q16_a12 .respondeo .obj1 = none ∧
  M.disputatioEdge .q16_a12 .res4 .obj4 = none

def disputatio_q17_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q17_a1 = 7 ∧ M.numSedContra .q17_a1 = 1 ∧ M.numResolutions .q17_a1 = 7 ∧
  M.disputatioEdge .q17_a1 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q17_a1 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q17_a1 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q17_a1 .res4 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q17_a1 .res5 .obj5 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q17_a1 .res6 .obj6 = some .refutedPremise ∧
  M.disputatioEdge .q17_a1 .res7 .obj7 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q17_a1 .respondeo .obj1 = none

def disputatio_q17_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.numObjections .q17_a2 = 4 ∧ M.numSedContra .q17_a2 = 1 ∧ M.numResolutions .q17_a2 = 4 ∧
  M.disputatioEdge .q17_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q17_a2 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q17_a2 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q17_a2 .res4 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q17_a2 .respondeo .obj1 = none ∧
  M.disputatioEdge .q17_a2 .res5 .obj5 = none

/-! ## Foundational Hypostatic-Union & Per-Article First-Order Clauses -/

/-- Isolated implicit-premise bundle active across `III.qq.15–17` (`IP-0151`..`IP-0171`). -/
def allChristologicalIP (P : ImplicitPremisesIII_Q15_Q17_DeIncarnatione) : Prop :=
  P.IP_0151_assumptio_defectuum_sine_culpa ∧
  P.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧
  P.IP_0161_communicatio_idiomatum_in_concreto ∧
  P.IP_0162_reduplicatio_et_fieri_sine_mutatione ∧
  P.IP_0171_unitas_et_esse_pertinent_ad_suppositum

/-- Foundational Chalcedonian ontology over `(U : Type)` uniting two unconfused natures in one divine Suppositum. -/
def HypostaticFoundation {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.suppositumUnicum.subiectum = M.personaVerbi ∧
  M.ontologia.gradus M.personaVerbi = .actusPurusDeus ∧
  M.ontologia.gradus M.naturaDivina.principium = .actusPurusDeus ∧
  M.ontologia.gradus M.naturaHumana.principium = .substantiaCompositaRationalis ∧
  M.ontologia.habetPotentiamPass M.naturaHumana.principium ∧
  M.ontologia.habetPotentiamPass M.animaChristi ∧
  M.ontologia.materiaPrima M.corpusChristi ∧
  ¬ M.ontologia.aptitudoAdSubiectum M.naturaHumana.principium ∧
  M.distinctioHypostatica.idemRe M.personaVerbi M.christus ∧
  M.distinctioHypostatica.differensRatione M.personaVerbi M.christus ∧
  M.subsistitInNatura M.suppositumUnicum M.naturaDivina ∧
  M.subsistitInNatura M.suppositumUnicum M.naturaHumana ∧
  ¬ M.unioInNaturaConfusa M.naturaDivina M.naturaHumana ∧
  M.habetGratiamPlenam M.christus ∧
  M.habetGratiamPlenam M.animaChristi ∧
  estVirtusPerfectaSimpliciter (M.habitusAnimae M.animaChristi) ∧
  (M.habitusAnimae M.animaChristi).origo = .infususADeo ∧
  M.redundantiaBeatitudinisSuspensa M.christus ∧
  M.estCorpusPassibileEtMortale M.christus ∧
  M.estCorpusPassibileEtMortale M.corpusChristi ∧
  M.habetGaudiumFruitionis M.animaChristi

/-- `III.q15.a1`: Christ assumed penal defects and sacrificial offering without sin *simpliciter* or guilt (`divergences` q15.a1). -/
def clause_q15_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.habetGratiamPlenam M.christus) →
    ¬ M.habetPeccatum.simpliciter M.christus ∧
    ¬ M.habetPeccatum.secundumQuid .ratioCulpae M.christus ∧
    M.habetPeccatum.secundumQuid .ratioPoenaeAssumptae M.christus ∧
    M.habetPeccatum.secundumQuid .ratioSacrificiiProPeccato M.christus ∧
    M.ordoModalis.conveniens (M.habetPeccatum.secundumQuid .ratioPoenaeAssumptae M.christus) ∧
    M.causalitasDefectusAssumpti M.christus = .perSe

/-- `III.q15.a2`: Fullness of grace and virtue keeps the lower appetite subject to reason, excluding the *fomes* of sin. -/
def clause_q15_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.habetGratiamPlenam M.christus) →
    M.appetitusSubiectusRationi M.christus ∧
    M.appetitusSubiectusRationi M.animaChristi ∧
    ¬ M.habetFomitemPeccati M.christus ∧
    ¬ M.habetFomitemPeccati M.animaChristi ∧
    M.ordoModalis.conveniens (M.appetitusSubiectusRationi M.christus) ∧
    (∃ v : U, v ≠ M.christus ∧ M.habetFomitemPeccati v)

/-- `III.q15.a3`: Fullness of fourfold knowledge excludes privative ignorance while permitting experiential progress in `scientiaAcquisita` (`divergences` q15.a3). -/
def clause_q15_a3 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.habetGratiamPlenam M.christus) →
    (∀ g : GenusScientiaeChristi, M.habetScientiamPlenam M.christus g) ∧
    ¬ M.habetIgnorantiam.simpliciter M.christus ∧
    ¬ M.habetIgnorantiam.secundumQuid .scientiaDivina M.christus ∧
    ¬ M.habetIgnorantiam.secundumQuid .scientiaBeata M.christus ∧
    ¬ M.habetIgnorantiam.secundumQuid .scientiaInfusa M.christus ∧
    M.habetIgnorantiam.secundumQuid .scientiaAcquisita M.christus ∧
    (∀ g : GenusScientiaeChristi,
      M.profectusExperientiae M.christus g ↔ g = .scientiaAcquisita) ∧
    M.ordoModalis.conveniens (M.profectusExperientiae M.christus .scientiaAcquisita)

/-- `III.q15.a4`: Christ's soul was passible via bodily passion (*per accidens*) and moderated *propassiones* without vicious passion (`divergences` q15.a4). -/
def clause_q15_a4 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.ip.IP_0151_assumptio_defectuum_sine_culpa →
    M.patiturAnimaSecundum M.animaChristi .passioCorporalis ∧
    M.patiturAnimaSecundum M.animaChristi .passioAnimalisSubRatione ∧
    M.patiturAnimaSecundum M.animaChristi .propassioModerata ∧
    ¬ M.patiturAnimaSecundum M.animaChristi .passioVitiosaContraRationem ∧
    M.causalitasPassionisCorporalis M.animaChristi = .perAccidens ∧
    M.passionesRegulataeRatione M.animaChristi ∧
    M.ordoModalis.conveniens (M.patiturAnimaSecundum M.animaChristi .propassioModerata)

/-- `III.q15.a5`: True sensible pain in Christ through bodily passibility and withheld beatific overflow (`IP-0152`). -/
def clause_q15_a5 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧
   M.redundantiaBeatitudinisSuspensa M.christus ∧
   M.estCorpusPassibileEtMortale M.christus) →
    M.habetDoloremSensibilem M.christus ∧
    M.ordoModalis.conveniens (M.habetDoloremSensibilem M.christus)

/-- `III.q15.a6`: True interior sorrow alongside beatific fruition under `dispensatio non redundantiae` (`IP-0152`). -/
def clause_q15_a6 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧
   M.redundantiaBeatitudinisSuspensa M.christus ∧
   M.habetGaudiumFruitionis M.animaChristi) →
    M.habetTristitiamVeram M.christus

/-- `III.q15.a7`: Natural shrinking fear of future bodily evil without rational uncertainty or guilt (`IP-0151`, `IP-0152`). -/
def clause_q15_a7 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧
   M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧
   M.redundantiaBeatitudinisSuspensa M.christus) →
    M.habetTimoremSecundum M.christus .timorNaturalisMaliApprehensi ∧
    ¬ M.habetTimoremSecundum M.christus .timorExIncertitudineRationis ∧
    ¬ M.habetTimoremSecundum M.christus .timorExCulpaPeccati ∧
    M.ordoModalis.conveniens (M.habetTimoremSecundum M.christus .timorNaturalisMaliApprehensi)

/-- `III.q15.a8`: Wonder denied *simpliciter* on `M.christus` and restricted *secundum quid* solely to `scientiaAcquisita` (`divergences` q15.a8). -/
def clause_q15_a8 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  ¬ M.admiratioInChristo.simpliciter M.christus ∧
  (∀ g : GenusScientiaeChristi,
    M.admiratioInChristo.secundumQuid g M.christus ↔ g = .scientiaAcquisita)

/-- `III.q15.a9`: Vicious anger excluded from Christ while reason-governed zealous anger holds *secundum quid*. -/
def clause_q15_a9 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0151_assumptio_defectuum_sine_culpa ∧ M.passionesRegulataeRatione M.animaChristi) →
    ¬ M.iraQualificata.simpliciter M.christus ∧
    M.iraQualificata.secundumQuid .iraPerZelumRationis M.christus ∧
    ¬ M.iraQualificata.secundumQuid .iraPerVitiumContraRationem M.christus ∧
    M.ordoModalis.conveniens (M.iraQualificata.secundumQuid .iraPerZelumRationis M.christus)

/-- `III.q15.a10`: Christ was simultaneously `viator` (passible body) and `comprehensorBeatus` (beatified soul), whereas non-dispensed agents have a single mutually exclusive `StatusViae`. -/
def clause_q15_a10 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧
   M.redundantiaBeatitudinisSuspensa M.christus ∧
   M.estCorpusPassibileEtMortale M.christus ∧
   M.habetGaudiumFruitionis M.animaChristi) →
    M.habetStatumViae M.christus .inVia ∧
    M.habetStatumViae M.christus .comprehensorBeatus ∧
    ¬ M.habetStatumViae M.christus .damnatus ∧
    M.statusSecundumRespectum M.christus .secundumCorporisPassibilitatem = .inVia ∧
    M.statusSecundumRespectum M.christus .secundumAnimaeFruitionem = .comprehensorBeatus ∧
    (∀ u : U, ¬ M.redundantiaBeatitudinisSuspensa u →
      ∀ s1 s2 : StatusViae, M.habetStatumViae u s1 → M.habetStatumViae u s2 → s1 = s2)

/-- `III.q16.a1`: "God is man" holds of `personaVerbi` solely by `identitasSuppositi`, excluding confusion of natures or accidental union. -/
def clause_q16_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧
   M.subsistitInNatura M.suppositumUnicum M.naturaDivina ∧
   M.subsistitInNatura M.suppositumUnicum M.naturaHumana) →
    ∀ m : ModusPraedicationis,
      M.praedicaturConcreteDeSupposito M.personaVerbi m .humanaCreataPassibilis ↔
        m = .identitasSuppositi

/-- `III.q16.a2`: "Man is God" holds of `christus` solely by `identitasSuppositi`. -/
def clause_q16_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧
   M.distinctioHypostatica.idemRe M.personaVerbi M.christus) →
    ∀ m : ModusPraedicationis,
      M.praedicaturConcreteDeSupposito M.christus m .divinaAeternaImmutabilis ↔
        m = .identitasSuppositi

/-- `III.q16.a3`: Christ cannot be called *homo dominicus* under any mode of predication because one Suppositum excludes extrinsic lordly possession. -/
def clause_q16_a3 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.distinctioHypostatica.idemRe M.personaVerbi M.christus →
    ∀ m : ModusPraedicationis,
      ¬ M.praedicaturConcreteDeSupposito M.christus m .homoDominicusExtrinsecus ∧
      ¬ M.praedicaturConcreteDeSupposito M.personaVerbi m .homoDominicusExtrinsecus

/-- `III.q16.a4`: Mutual concrete *communicatio idiomatum* licenses predicating both divine and human concrete properties of `personaVerbi` and `christus`. -/
def clause_q16_a4 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧
   M.distinctioHypostatica.idemRe M.personaVerbi M.christus) →
    M.praedicaturConcreteDeSupposito M.personaVerbi .identitasSuppositi .divinaAeternaImmutabilis ∧
    M.praedicaturConcreteDeSupposito M.personaVerbi .identitasSuppositi .humanaCreataPassibilis ∧
    M.praedicaturConcreteDeSupposito M.christus .identitasSuppositi .divinaAeternaImmutabilis ∧
    M.praedicaturConcreteDeSupposito M.christus .identitasSuppositi .humanaCreataPassibilis

/-- `III.q16.a5`: Abstract natures preserve a strict predication barrier: human properties cannot be predicated of `naturaDivina` nor divine properties of `naturaHumana` (`divergences` q16.a5). -/
def clause_q16_a5 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0161_communicatio_idiomatum_in_concreto ∧
   ¬ M.unioInNaturaConfusa M.naturaDivina M.naturaHumana) →
    M.praedicaturAbstracteDeNatura M.naturaDivina .divinaAeternaImmutabilis ∧
    M.praedicaturAbstracteDeNatura M.naturaHumana .humanaCreataPassibilis ∧
    ¬ M.praedicaturAbstracteDeNatura M.naturaDivina .humanaCreataPassibilis ∧
    ¬ M.praedicaturAbstracteDeNatura M.naturaHumana .divinaAeternaImmutabilis

/-- `III.q16.a6`: "God was made man" holds via a real relation of assumption in `naturaHumana` without intrinsic mutation in `naturaDivina` or pre-existing `naturaHumana` (`divergences` q16.a6). -/
def clause_q16_a6 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.ip.IP_0162_reduplicatio_et_fieri_sine_mutatione →
    M.factusEstInNatura M.suppositumUnicum M.naturaHumana ∧
    ¬ M.subitMutationemIntrinsecam M.naturaDivina ∧
    ¬ M.subitMutationemIntrinsecam M.naturaHumana ∧
    M.relatioRealisAssumptionis M.naturaHumana M.suppositumUnicum ∧
    ¬ M.relatioRealisAssumptionis M.naturaDivina M.suppositumUnicum

/-- `III.q16.a7`: "Man was made God" is false *simpliciter* and when *factus* determines subject or predicate, holding solely as signifying the terminus of the Incarnation (`divergences` q16.a7). -/
def clause_q16_a7 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.ip.IP_0162_reduplicatio_et_fieri_sine_mutatione →
    ¬ M.homoFactusDeusQual.simpliciter M.christus ∧
    (∀ s : SensusFactusQ16A7,
      M.homoFactusDeusQual.secundumQuid s M.christus ↔
        s = .significatTerminumAssumptionisIncarnationem)

/-- `III.q16.a8`: Christ is not a creature *simpliciter* or *ratione suppositi aeterni*, but only *secundum quid* by reason of his assumed human nature. -/
def clause_q16_a8 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.ip.IP_0161_communicatio_idiomatum_in_concreto →
    ¬ M.estCreaturaQual.simpliciter M.christus ∧
    ¬ M.estCreaturaQual.secundumQuid .rationeSuppositiAeterni M.christus ∧
    M.estCreaturaQual.secundumQuid .rationeNaturaeHumanaeAssumptae M.christus

/-- `III.q16.a9`: "This Man" (`christus`) existed eternally and did not begin to be *simpliciter*, beginning to be only *secundum quid* in human nature. -/
def clause_q16_a9 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.ip.IP_0161_communicatio_idiomatum_in_concreto →
    M.fuitAbAeterno M.christus ∧
    ¬ M.incoepitEsseQual.simpliciter M.christus ∧
    ¬ M.incoepitEsseQual.secundumQuid .rationeSuppositiAeterni M.christus ∧
    M.incoepitEsseQual.secundumQuid .rationeNaturaeHumanaeAssumptae M.christus

/-- `III.q16.aa.10–12`: Reduplication *secundum quod homo* splits cleanly between `rationeNaturae` (creature) and `rationeSuppositi` (God, hypostasis/person). -/
def clause_q16_a10_a12 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.ip.IP_0162_reduplicatio_et_fieri_sine_mutatione →
    ¬ M.reduplicatioCreaturaQual.simpliciter M.christus ∧
    (∀ m : ModusReduplicationis,
      M.reduplicatioCreaturaQual.secundumQuid m M.christus ↔ m = .rationeNaturae) ∧
    ¬ M.reduplicatioDeusQual.simpliciter M.christus ∧
    (∀ m : ModusReduplicationis,
      M.reduplicatioDeusQual.secundumQuid m M.christus ↔ m = .rationeSuppositi) ∧
    ¬ M.reduplicatioHypostasisQual.simpliciter M.christus ∧
    (∀ m : ModusReduplicationis,
      M.reduplicatioHypostasisQual.secundumQuid m M.christus ↔ m = .rationeSuppositi)

/-- `III.q17.a1`: Christ is one *simpliciter* (one `Suppositum U`) and two only *secundum quid* in `Natura U` (`divergences` q17.a1). -/
def clause_q17_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (M.ip.IP_0171_unitas_et_esse_pertinent_ad_suppositum ∧
   ¬ M.unioInNaturaConfusa M.naturaDivina M.naturaHumana) →
    M.estUnumSimpliciter M.christus ∧
    ¬ M.estDuoQual.simpliciter M.christus ∧
    ¬ M.estDuoQual.secundumQuid .rationeSuppositiAeterni M.christus ∧
    M.estDuoQual.secundumQuid .rationeNaturaeHumanaeAssumptae M.christus ∧
    M.naturaeInChristo = [M.naturaDivina, M.naturaHumana] ∧
    M.suppositaInChristo = [M.suppositumUnicum]

/-- `III.q17.a2`: Substantial personal `Esse U` belongs *per se* and uniquely to `suppositumUnicum`, excluding two personal acts of being (`divergences` q17.a2). -/
def clause_q17_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.ip.IP_0171_unitas_et_esse_pertinent_ad_suppositum →
    M.essePertinetPerSeAdSuppositum M.essePersonaleVerbi M.suppositumUnicum ∧
    (∀ e : Esse U, M.essePertinetPerSeAdSuppositum e M.suppositumUnicum →
      e = M.essePersonaleVerbi) ∧
    ¬ M.pluralitasEsseQual.simpliciter M.christus ∧
    ¬ M.pluralitasEsseQual.secundumQuid .essePersonaleSimpliciter M.christus ∧
    M.pluralitasEsseQual.secundumQuid .esseSecundumQuidNaturae M.christus ∧
    M.esseSimpliciterInChristo = [M.essePersonaleVerbi]

/-! ## Restrictive Cluster Conjunction (`RespondeoBody`) -/

/--
Restrictive first-order conjunction of isolated `ImplicitPremises` (`IP-0151`..`IP-0171`),
total negatively-guarded 24-article `Option ModusResponsionis` *Disputatio* soundness,
Chalcedonian hypostatic foundation, and per-article doctrinal clauses for `ST III, qq. 15–17`.
-/
def RespondeoBody {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  allChristologicalIP M.ip ∧
  DisputatioClusterSound M ∧
  HypostaticFoundation M ∧
  clause_q15_a1 M ∧
  clause_q15_a2 M ∧
  clause_q15_a3 M ∧
  clause_q15_a4 M ∧
  clause_q15_a5 M ∧
  clause_q15_a6 M ∧
  clause_q15_a7 M ∧
  clause_q15_a8 M ∧
  clause_q15_a9 M ∧
  clause_q15_a10 M ∧
  clause_q16_a1 M ∧
  clause_q16_a2 M ∧
  clause_q16_a3 M ∧
  clause_q16_a4 M ∧
  clause_q16_a5 M ∧
  clause_q16_a6 M ∧
  clause_q16_a7 M ∧
  clause_q16_a8 M ∧
  clause_q16_a9 M ∧
  clause_q16_a10_a12 M ∧
  clause_q17_a1 M ∧
  clause_q17_a2 M

/-! ## Adjudicated Article Theorems (24 Articles: `III.q15.a1` .. `III.q17.a2`) -/

/--
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "Simpliciter", "SecundumQuid", "Gratia", "Virtus", "Ratio", "Suppositum"]
@english_summary "There was no sin in Christ simpliciter or as guilt secundum quid; by fullness of grace and perfect infused virtue he assumed penal defects and the role of sacrifice for sin secundum quid (deducing possibility and perSe satisfaction via bridge_ip_0151_passibilitas_sine_peccato_modalis)."
-/
theorem thm_III_q15_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.habetPeccatum.simpliciter M.christus ∧
    ¬ M.habetPeccatum.secundumQuid .ratioCulpae M.christus ∧
    M.habetPeccatum.secundumQuid .ratioPoenaeAssumptae M.christus ∧
    M.habetPeccatum.secundumQuid .ratioSacrificiiProPeccato M.christus ∧
    M.ordoModalis.possibile (M.habetPeccatum.secundumQuid .ratioPoenaeAssumptae M.christus) ∧
    M.causalitasDefectusAssumpti M.christus ≠ .perAccidens ∧
    estVirtusPerfectaSimpliciter (M.habitusAnimae M.animaChristi) ∧
    disputatio_q15_a1 M := by
  have hIP151 := hB.1.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hGrat := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hVirt := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNSimp, hNCulpa, hPoena, hSacr, hConv, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have hDist :=
    distinguo_simpliciter_secundumQuid M.habetPeccatum M.christus .ratioPoenaeAssumptae hNSimp hPoena
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.habetPeccatum.secundumQuid .ratioPoenaeAssumptae M.christus)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  exact ⟨hDist.1, hNCulpa, hDist.2, hSacr, hBridge.1, hBridge.2, hVirt,
    ⟨hNO .q15_a1, hNS .q15_a1, hNR .q15_a1,
      hDisp .q15_a1 .res1 .obj1, hDisp .q15_a1 .res2 .obj2, hDisp .q15_a1 .res3 .obj3,
      hDisp .q15_a1 .res4 .obj4, hDisp .q15_a1 .res5 .obj5,
      hDisp .q15_a1 .respondeo .obj1, hDisp .q15_a1 .res6 .obj6⟩⟩

/--
@provenance st_id="III.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FomesPeccati", "Gratia", "Virtus", "Ratio", "Motus", "Simpliciter"]
@english_summary "Because Christ possessed fullness of grace and virtue keeping the lower appetite subject to reason, there was no fomes of sin in him (unlike fallen wayfarers), with modal possibility via bridge_ip_0151."
-/
theorem thm_III_q15_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.habetGratiamPlenam M.christus ∧
    M.appetitusSubiectusRationi M.christus ∧
    ¬ M.habetFomitemPeccati M.christus ∧
    ¬ M.habetFomitemPeccati M.animaChristi ∧
    M.ordoModalis.possibile (M.appetitusSubiectusRationi M.christus) ∧
    (∃ v : U, v ≠ M.christus ∧ M.habetFomitemPeccati v) ∧
    disputatio_q15_a2 M := by
  have hIP151 := hB.1.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hGrat := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨_, _, _, _, _, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have ⟨hSubC, _, hNFomC, hNFomA, hConv, hExFom⟩ := hB.2.2.2.2.1 ⟨hIP151, hGrat⟩
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.appetitusSubiectusRationi M.christus)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  exact ⟨hGrat, hSubC, hNFomC, hNFomA, hBridge.1, hExFom,
    ⟨hNO .q15_a2, hNS .q15_a2, hNR .q15_a2,
      hDisp .q15_a2 .res1 .obj1, hDisp .q15_a2 .res2 .obj2, hDisp .q15_a2 .res3 .obj3,
      hDisp .q15_a2 .respondeo .obj1, hDisp .q15_a2 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ignorantia", "Scientia", "Gratia", "Virtus", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Fullness of divine, beatific, infused, and acquired knowledge excludes privative ignorance simpliciter while permitting experiential progress in scientiaAcquisita (possibile deduced via bridge_ip_0151)."
-/
theorem thm_III_q15_a3 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    (∀ g : GenusScientiaeChristi, M.habetScientiamPlenam M.christus g) ∧
    ¬ M.habetIgnorantiam.simpliciter M.christus ∧
    ¬ M.habetIgnorantiam.secundumQuid .scientiaDivina M.christus ∧
    ¬ M.habetIgnorantiam.secundumQuid .scientiaBeata M.christus ∧
    ¬ M.habetIgnorantiam.secundumQuid .scientiaInfusa M.christus ∧
    M.profectusExperientiae M.christus .scientiaAcquisita ∧
    ¬ M.profectusExperientiae M.christus .scientiaDivina ∧
    M.ordoModalis.possibile (M.profectusExperientiae M.christus .scientiaAcquisita) ∧
    disputatio_q15_a3 M := by
  have hIP151 := hB.1.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hGrat := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨_, _, _, _, _, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have ⟨hSci, hNSimp, hNDiv, hNBeata, hNInf, hAcqQ, hProfIff, hConv⟩ :=
    hB.2.2.2.2.2.1 ⟨hIP151, hGrat⟩
  have hDist :=
    distinguo_simpliciter_secundumQuid M.habetIgnorantiam M.christus .scientiaAcquisita hNSimp hAcqQ
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.profectusExperientiae M.christus .scientiaAcquisita)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  have hNProfDiv : ¬ M.profectusExperientiae M.christus .scientiaDivina := by
    intro h; cases (hProfIff .scientiaDivina).mp h
  exact ⟨hSci, hDist.1, hNDiv, hNBeata, hNInf, (hProfIff .scientiaAcquisita).mpr rfl,
    hNProfDiv, hBridge.1,
    ⟨hNO .q15_a3, hNS .q15_a3, hNR .q15_a3,
      hDisp .q15_a3 .res1 .obj1, hDisp .q15_a3 .res2 .obj2, hDisp .q15_a3 .res3 .obj3,
      hDisp .q15_a3 .respondeo .obj1, hDisp .q15_a3 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q15.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Passibilis", "PerAccidens", "SecundumQuid", "Ratio", "Vitium", "Motus"]
@english_summary "Christ's soul was passible by bodily passion per accidens and reason-regulated propassiones without vicious full passion; certifies non-bijective Disputatio III.q15.a4 where RES_2 refutes OBJ_1, OBJ_2, and OBJ_3 with negative none guards."
-/
theorem thm_III_q15_a4 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.patiturAnimaSecundum M.animaChristi .passioCorporalis ∧
    M.patiturAnimaSecundum M.animaChristi .passioAnimalisSubRatione ∧
    M.patiturAnimaSecundum M.animaChristi .propassioModerata ∧
    ¬ M.patiturAnimaSecundum M.animaChristi .passioVitiosaContraRationem ∧
    M.causalitasPassionisCorporalis M.animaChristi = .perAccidens ∧
    M.passionesRegulataeRatione M.animaChristi ∧
    M.ordoModalis.possibile (M.patiturAnimaSecundum M.animaChristi .propassioModerata) ∧
    disputatio_q15_a4 M := by
  have hIP151 := hB.1.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hGrat := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨_, _, _, _, _, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have ⟨hCorp, hAnim, hProp, hNVit, hPerAcc, hReg, hConv⟩ := hB.2.2.2.2.2.2.1 hIP151
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.patiturAnimaSecundum M.animaChristi .propassioModerata)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  exact ⟨hCorp, hAnim, hProp, hNVit, hPerAcc, hReg, hBridge.1,
    ⟨hNO .q15_a4, hNS .q15_a4, hNR .q15_a4,
      hDisp .q15_a4 .res1 .obj1, hDisp .q15_a4 .res2 .obj1, hDisp .q15_a4 .res2 .obj2,
      hDisp .q15_a4 .res2 .obj3, hDisp .q15_a4 .res3 .obj3,
      hDisp .q15_a4 .res1 .obj2, hDisp .q15_a4 .res1 .obj3,
      hDisp .q15_a4 .res3 .obj1, hDisp .q15_a4 .res3 .obj2,
      hDisp .q15_a4 .respondeo .obj1⟩⟩

/--
@provenance st_id="III.q15.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DolorSensibilis", "Passibilis", "Beatitudo", "Motus", "Natura"]
@english_summary "True sensible pain existed in Christ through bodily passibility and divine dispensation withholding beatific overflow (possibile deduced via bridge_ip_0151)."
-/
theorem thm_III_q15_a5 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.habetDoloremSensibilem M.christus ∧
    M.estCorpusPassibileEtMortale M.christus ∧
    M.redundantiaBeatitudinisSuspensa M.christus ∧
    M.ordoModalis.possibile (M.habetDoloremSensibilem M.christus) ∧
    disputatio_q15_a5 M := by
  have hIP151 := hB.1.1
  have hIP152 := hB.1.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hGrat := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hRed := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hCorp := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨_, _, _, _, _, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have ⟨hDol, hConv⟩ := hB.2.2.2.2.2.2.2.1 ⟨hIP152, hRed, hCorp⟩
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.habetDoloremSensibilem M.christus)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  exact ⟨hDol, hCorp, hRed, hBridge.1,
    ⟨hNO .q15_a5, hNS .q15_a5, hNR .q15_a5,
      hDisp .q15_a5 .res1 .obj1, hDisp .q15_a5 .res2 .obj2, hDisp .q15_a5 .res3 .obj3,
      hDisp .q15_a5 .respondeo .obj1, hDisp .q15_a5 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q15.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Tristitia", "Beatitudo", "Gaudium", "Anima", "Ratio", "Natura"]
@english_summary "True interior sorrow coexisted in Christ alongside beatific joy of fruition in his soul because divine dispensation restrained higher overflow into the lower powers (4 OBJ / 4 RES)."
-/
theorem thm_III_q15_a6 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.habetTristitiamVeram M.christus ∧
    M.habetGaudiumFruitionis M.animaChristi ∧
    M.redundantiaBeatitudinisSuspensa M.christus ∧
    M.causalitasDefectusAssumpti M.christus ≠ .perAccidens ∧
    disputatio_q15_a6 M := by
  have hIP151 := hB.1.1
  have hIP152 := hB.1.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hGrat := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hRed := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hGaud := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have ⟨_, _, _, _, hConv, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.habetPeccatum.secundumQuid .ratioPoenaeAssumptae M.christus)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  have hTrist := hB.2.2.2.2.2.2.2.2.1 ⟨hIP152, hRed, hGaud⟩
  exact ⟨hTrist, hGaud, hRed, hBridge.2,
    ⟨hNO .q15_a6, hNS .q15_a6, hNR .q15_a6,
      hDisp .q15_a6 .res1 .obj1, hDisp .q15_a6 .res2 .obj2,
      hDisp .q15_a6 .res3 .obj3, hDisp .q15_a6 .res4 .obj4,
      hDisp .q15_a6 .respondeo .obj1, hDisp .q15_a6 .res5 .obj5⟩⟩

/--
@provenance st_id="III.q15.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Timor", "Tristitia", "Motus", "Ratio", "Peccatum", "Natura"]
@english_summary "Natural fear of apprehended future bodily evil existed in Christ's sensitive appetite without uncertainty of reason or sin (possibile via bridge_ip_0151)."
-/
theorem thm_III_q15_a7 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.habetTimoremSecundum M.christus .timorNaturalisMaliApprehensi ∧
    ¬ M.habetTimoremSecundum M.christus .timorExIncertitudineRationis ∧
    ¬ M.habetTimoremSecundum M.christus .timorExCulpaPeccati ∧
    M.ordoModalis.possibile (M.habetTimoremSecundum M.christus .timorNaturalisMaliApprehensi) ∧
    disputatio_q15_a7 M := by
  have hIP151 := hB.1.1
  have hIP152 := hB.1.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hGrat := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hRed := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨_, _, _, _, _, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have ⟨hTim, hNInc, hNCulp, hConv⟩ := hB.2.2.2.2.2.2.2.2.2.1 ⟨hIP151, hIP152, hRed⟩
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.habetTimoremSecundum M.christus .timorNaturalisMaliApprehensi)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  exact ⟨hTim, hNInc, hNCulp, hBridge.1,
    ⟨hNO .q15_a7, hNS .q15_a7, hNR .q15_a7,
      hDisp .q15_a7 .res1 .obj1, hDisp .q15_a7 .res2 .obj2, hDisp .q15_a7 .res3 .obj3,
      hDisp .q15_a7 .respondeo .obj1, hDisp .q15_a7 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q15.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Admiratio", "Simpliciter", "SecundumQuid", "QuoIntelligitur", "Ratio"]
@english_summary "Wonder was absent from Christ simpliciter and relative to divine, beatific, and infused knowledge, occurring solely secundum quid in acquired experimental cognition."
-/
theorem thm_III_q15_a8 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.admiratioInChristo.simpliciter M.christus ∧
    ¬ M.admiratioInChristo.secundumQuid .scientiaDivina M.christus ∧
    ¬ M.admiratioInChristo.secundumQuid .scientiaBeata M.christus ∧
    ¬ M.admiratioInChristo.secundumQuid .scientiaInfusa M.christus ∧
    M.admiratioInChristo.secundumQuid .scientiaAcquisita M.christus ∧
    disputatio_q15_a8 M := by
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hNSimp, hIff⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have hAcq := (hIff .scientiaAcquisita).mpr rfl
  have hDist :=
    distinguo_simpliciter_secundumQuid M.admiratioInChristo M.christus .scientiaAcquisita hNSimp hAcq
  refine ⟨hDist.1, ?_, ?_, ?_, hDist.2,
    ⟨hNO .q15_a8, hNS .q15_a8, hNR .q15_a8,
      hDisp .q15_a8 .res1 .obj1, hDisp .q15_a8 .res2 .obj2, hDisp .q15_a8 .res3 .obj3,
      hDisp .q15_a8 .respondeo .obj1, hDisp .q15_a8 .res4 .obj4⟩⟩
  · intro h; cases (hIff .scientiaDivina).mp h
  · intro h; cases (hIff .scientiaBeata).mp h
  · intro h; cases (hIff .scientiaInfusa).mp h

/--
@provenance st_id="III.q15.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ira", "Vitium", "Virtus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Vicious unregulated anger was absent from Christ, whereas zealous anger moderated by reason was present secundum quid (possibile via bridge_ip_0151)."
-/
theorem thm_III_q15_a9 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.iraQualificata.simpliciter M.christus ∧
    M.iraQualificata.secundumQuid .iraPerZelumRationis M.christus ∧
    ¬ M.iraQualificata.secundumQuid .iraPerVitiumContraRationem M.christus ∧
    M.ordoModalis.possibile (M.iraQualificata.secundumQuid .iraPerZelumRationis M.christus) ∧
    disputatio_q15_a9 M := by
  have hIP151 := hB.1.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hGrat := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨_, _, _, _, _, hPerSe⟩ := hB.2.2.2.1 ⟨hIP151, hGrat⟩
  have hReg := (hB.2.2.2.2.2.2.1 hIP151).2.2.2.2.2.1
  have ⟨hNSimp, hZel, hNVit, hConv⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP151, hReg⟩
  have hDist :=
    distinguo_simpliciter_secundumQuid M.iraQualificata M.christus .iraPerZelumRationis hNSimp hZel
  have hBridge :=
    bridge_ip_0151_passibilitas_sine_peccato_modalis M.ip M.ordoModalis
      (M.causalitasDefectusAssumpti M.christus)
      (M.iraQualificata.secundumQuid .iraPerZelumRationis M.christus)
      hIP151 (fun _ => ⟨hConv, hPerSe⟩)
  exact ⟨hDist.1, hDist.2, hNVit, hBridge.1,
    ⟨hNO .q15_a9, hNS .q15_a9, hNR .q15_a9,
      hDisp .q15_a9 .res1 .obj1, hDisp .q15_a9 .res2 .obj2, hDisp .q15_a9 .res3 .obj3,
      hDisp .q15_a9 .respondeo .obj1, hDisp .q15_a9 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q15.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "Beatitudo", "Natura", "Simpliciter"]
@english_summary "Christ was simultaneously viator (in his passible mortal body) and comprehensorBeatus (in his beatified soul) where StatusViae.inVia ≠ StatusViae.comprehensorBeatus, while non-dispensed agents inhabit at most one StatusViae."
-/
theorem thm_III_q15_a10 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.habetStatumViae M.christus .inVia ∧
    M.habetStatumViae M.christus .comprehensorBeatus ∧
    ¬ M.habetStatumViae M.christus .damnatus ∧
    M.statusSecundumRespectum M.christus .secundumCorporisPassibilitatem ≠
      M.statusSecundumRespectum M.christus .secundumAnimaeFruitionem ∧
    (∀ u : U, ¬ M.redundantiaBeatitudinisSuspensa u →
      ∀ s1 s2 : StatusViae, M.habetStatumViae u s1 → M.habetStatumViae u s2 → s1 = s2) ∧
    disputatio_q15_a10 M := by
  have hIP152 := hB.1.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hRed := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hCorp := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hGaud := hFound.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hVia, hComp, hNDamn, hRespC, hRespA, hExcl⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP152, hRed, hCorp, hGaud⟩
  have hNe : M.statusSecundumRespectum M.christus .secundumCorporisPassibilitatem ≠
      M.statusSecundumRespectum M.christus .secundumAnimaeFruitionem := by
    rw [hRespC, hRespA]; decide
  exact ⟨hVia, hComp, hNDamn, hNe, hExcl,
    ⟨hNO .q15_a10, hNS .q15_a10, hNR .q15_a10,
      hDisp .q15_a10 .res1 .obj1, hDisp .q15_a10 .res2 .obj2, hDisp .q15_a10 .res3 .obj3,
      hDisp .q15_a10 .respondeo .obj1, hDisp .q15_a10 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Persona", "Hypostasis", "Natura", "PerSe", "Accidens", "Simpliciter"]
@english_summary "'God is man' is true of personaVerbi solely by identitasSuppositi—excluding identitasNaturae, unioAccidentalis (substantiaCompositaRationalis ≠ accidensInhaerens via bridge_ip_0171), and denominatioParticipata."
-/
theorem thm_III_q16_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.praedicaturConcreteDeSupposito M.personaVerbi .identitasSuppositi .humanaCreataPassibilis ∧
    ¬ M.praedicaturConcreteDeSupposito M.personaVerbi .identitasNaturae .humanaCreataPassibilis ∧
    ¬ M.praedicaturConcreteDeSupposito M.personaVerbi .unioAccidentalis .humanaCreataPassibilis ∧
    ¬ M.praedicaturConcreteDeSupposito M.personaVerbi .denominatioParticipata .humanaCreataPassibilis ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens ∧
    disputatio_q16_a1 M := by
  have hIP161 := hB.1.2.2.1
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hGradV := hFound.2.1
  have hSubD := hFound.2.2.2.2.2.2.2.2.2.2.1
  have hSubH := hFound.2.2.2.2.2.2.2.2.2.2.2.1
  have hIff := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP161, hSubD, hSubH⟩
  have hBridge :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.personaVerbi
      hIP171 (fun _ => hGradV)
  refine ⟨(hIff .identitasSuppositi).mpr rfl, ?_, ?_, ?_, hBridge.2,
    ⟨hNO .q16_a1, hNS .q16_a1, hNR .q16_a1,
      hDisp .q16_a1 .res1 .obj1, hDisp .q16_a1 .res2 .obj2,
      hDisp .q16_a1 .res3 .obj3, hDisp .q16_a1 .res4 .obj4,
      hDisp .q16_a1 .respondeo .obj1, hDisp .q16_a1 .res5 .obj5⟩⟩
  · intro h; cases (hIff .identitasNaturae).mp h
  · intro h; cases (hIff .unioAccidentalis).mp h
  · intro h; cases (hIff .denominatioParticipata).mp h

/--
@provenance st_id="III.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Natura", "Substantia", "Accidens"]
@english_summary "'Man is God' is true of christus solely by identitasSuppositi (with divine simplicity of personaVerbi via bridge_ip_0171), excluding identitasNaturae, unioAccidentalis, and denominatioParticipata."
-/
theorem thm_III_q16_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.praedicaturConcreteDeSupposito M.christus .identitasSuppositi .divinaAeternaImmutabilis ∧
    ¬ M.praedicaturConcreteDeSupposito M.christus .identitasNaturae .divinaAeternaImmutabilis ∧
    ¬ M.praedicaturConcreteDeSupposito M.christus .unioAccidentalis .divinaAeternaImmutabilis ∧
    ¬ M.praedicaturConcreteDeSupposito M.christus .denominatioParticipata .divinaAeternaImmutabilis ∧
    M.ontologia.esseIdemCumEssentia M.personaVerbi ∧
    disputatio_q16_a2 M := by
  have hIP161 := hB.1.2.2.1
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hGradV := hFound.2.1
  have hIdem := hFound.2.2.2.2.2.2.2.2.1
  have hIff := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP161, hIdem⟩
  have hBridge :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.personaVerbi
      hIP171 (fun _ => hGradV)
  refine ⟨(hIff .identitasSuppositi).mpr rfl, ?_, ?_, ?_, hBridge.1.1,
    ⟨hNO .q16_a2, hNS .q16_a2, hNR .q16_a2,
      hDisp .q16_a2 .res1 .obj1, hDisp .q16_a2 .res2 .obj2, hDisp .q16_a2 .res3 .obj3,
      hDisp .q16_a2 .respondeo .obj1, hDisp .q16_a2 .res4 .obj4⟩⟩
  · intro h; cases (hIff .identitasNaturae).mp h
  · intro h; cases (hIff .unioAccidentalis).mp h
  · intro h; cases (hIff .denominatioParticipata).mp h

/--
@provenance st_id="III.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Persona", "Natura", "Ratio"]
@english_summary "Christ cannot properly be called a 'lordly man' (homo dominicus) under any predication mode because personaVerbi and christus are idemRe in one Suppositum while differensRatione."
-/
theorem thm_III_q16_a3 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    (∀ m : ModusPraedicationis,
      ¬ M.praedicaturConcreteDeSupposito M.christus m .homoDominicusExtrinsecus ∧
      ¬ M.praedicaturConcreteDeSupposito M.personaVerbi m .homoDominicusExtrinsecus) ∧
    M.distinctioHypostatica.idemRe M.personaVerbi M.christus ∧
    M.distinctioHypostatica.differensRatione M.personaVerbi M.christus ∧
    M.ontologia.esseIdemCumEssentia M.personaVerbi ∧
    disputatio_q16_a3 M := by
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hIdem := hFound.2.2.2.2.2.2.2.2.1
  have hDiff := hFound.2.2.2.2.2.2.2.2.2.1
  have hA3 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIdem
  have hBridge :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.personaVerbi
      hIP171 (fun _ => hFound.2.1)
  exact ⟨hA3, hIdem, hDiff, hBridge.1.1,
    ⟨hNO .q16_a3, hNS .q16_a3, hNR .q16_a3,
      hDisp .q16_a3 .res1 .obj1, hDisp .q16_a3 .res2 .obj2, hDisp .q16_a3 .res3 .obj3,
      hDisp .q16_a3 .respondeo .obj1, hDisp .q16_a3 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Persona", "Natura"]
@english_summary "Concrete properties of both natures are mutually predicated of personaVerbi and christus via identitasSuppositi because suppositumUnicum.subiectum = personaVerbi (with divine simplicity via bridge_ip_0171)."
-/
theorem thm_III_q16_a4 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.praedicaturConcreteDeSupposito M.personaVerbi .identitasSuppositi .divinaAeternaImmutabilis ∧
    M.praedicaturConcreteDeSupposito M.personaVerbi .identitasSuppositi .humanaCreataPassibilis ∧
    M.praedicaturConcreteDeSupposito M.christus .identitasSuppositi .divinaAeternaImmutabilis ∧
    M.praedicaturConcreteDeSupposito M.christus .identitasSuppositi .humanaCreataPassibilis ∧
    M.suppositumUnicum.subiectum = M.personaVerbi ∧
    M.ontologia.esseIdemCumEssentia M.personaVerbi ∧
    disputatio_q16_a4 M := by
  have hIP161 := hB.1.2.2.1
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hIdem := hFound.2.2.2.2.2.2.2.2.1
  have ⟨h1, h2, h3, h4⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP161, hIdem⟩
  have hBridge :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.personaVerbi
      hIP171 (fun _ => hFound.2.1)
  exact ⟨h1, h2, h3, h4, hFound.1, hBridge.1.1,
    ⟨hNO .q16_a4, hNS .q16_a4, hNR .q16_a4,
      hDisp .q16_a4 .res1 .obj1, hDisp .q16_a4 .res2 .obj2, hDisp .q16_a4 .res3 .obj3,
      hDisp .q16_a4 .respondeo .obj1, hDisp .q16_a4 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Hypostasis", "SecundumSe"]
@english_summary "Abstract properties proper to human nature cannot be predicated of naturaDivina nor divine properties of naturaHumana, with naturaDivina ≠ naturaHumana deduced from ActusPurus vs. passive potency via bridge_ip_0171."
-/
theorem thm_III_q16_a5 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.praedicaturAbstracteDeNatura M.naturaDivina .humanaCreataPassibilis ∧
    ¬ M.praedicaturAbstracteDeNatura M.naturaHumana .divinaAeternaImmutabilis ∧
    M.naturaDivina ≠ M.naturaHumana ∧
    disputatio_q16_a5 M := by
  have hIP161 := hB.1.2.2.1
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hGradD := hFound.2.2.1
  have hPassH := hFound.2.2.2.2.1
  have hNConf := hFound.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨_, _, hNDH, hNHD⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP161, hNConf⟩
  have hBridge :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.naturaDivina.principium
      hIP171 (fun _ => hGradD)
  have hNeNat : M.naturaDivina ≠ M.naturaHumana := by
    intro hEq
    have hEqP : M.naturaDivina.principium = M.naturaHumana.principium := congrArg Natura.principium hEq
    rw [← hEqP] at hPassH
    exact hBridge.1.2.1 hPassH
  exact ⟨hNDH, hNHD, hNeNat,
    ⟨hNO .q16_a5, hNS .q16_a5, hNR .q16_a5,
      hDisp .q16_a5 .res1 .obj1, hDisp .q16_a5 .res2 .obj2, hDisp .q16_a5 .res3 .obj3,
      hDisp .q16_a5 .respondeo .obj1, hDisp .q16_a5 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Natura", "Hypostasis", "SecundumQuid"]
@english_summary "'God was made man' holds because suppositumUnicum began to subsist in naturaHumana through a real relation on the created side, with zero passive potency or mutation in naturaDivina (via bridge_ip_0171) and no alteration of a pre-existing human nature."
-/
theorem thm_III_q16_a6 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.factusEstInNatura M.suppositumUnicum M.naturaHumana ∧
    ¬ M.subitMutationemIntrinsecam M.naturaDivina ∧
    ¬ M.subitMutationemIntrinsecam M.naturaHumana ∧
    ¬ M.ontologia.habetPotentiamPass M.naturaDivina.principium ∧
    M.relatioRealisAssumptionis M.naturaHumana M.suppositumUnicum ∧
    ¬ M.relatioRealisAssumptionis M.naturaDivina M.suppositumUnicum ∧
    disputatio_q16_a6 M := by
  have hIP162 := hB.1.2.2.2.1
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hGradD := hB.2.2.1.2.2.1
  have ⟨hFact, hNMutD, hNMutH, hRelH, hNRelD⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP162
  have hBridge :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.naturaDivina.principium
      hIP171 (fun _ => hGradD)
  exact ⟨hFact, hNMutD, hNMutH, hBridge.1.2.1, hRelH, hNRelD,
    ⟨hNO .q16_a6, hNS .q16_a6, hNR .q16_a6,
      hDisp .q16_a6 .res1 .obj1, hDisp .q16_a6 .res2 .obj2, hDisp .q16_a6 .res3 .obj3,
      hDisp .q16_a6 .respondeo .obj1, hDisp .q16_a6 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "'Man was made God' is false simpliciter and when 'factus' determines subject or predicate, holding only secundum quid as signifying the terminus of assumption (bridge_ip_0161); certifies non-bijective Disputatio III.q16.a7 (OBJ_3 in Respondeo, RES_3 -> OBJ_4, RES_i -> OBJ_3 = none)."
-/
theorem thm_III_q16_a7 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.homoFactusDeusQual.simpliciter M.christus ∧
    ¬ M.homoFactusDeusQual.secundumQuid .determinatSubiectumPraeexistens M.christus ∧
    ¬ M.homoFactusDeusQual.secundumQuid .determinatPraedicatumUtFieriSuppositi M.christus ∧
    M.homoFactusDeusQual.secundumQuid .significatTerminumAssumptionisIncarnationem M.christus ∧
    disputatio_q16_a7 M := by
  have hIP161 := hB.1.2.2.1
  have hIP162 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hNSimp, hIff⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP162
  have hTerm := (hIff .significatTerminumAssumptionisIncarnationem).mpr rfl
  have hBridge :=
    bridge_ip_0161_communicatio_idiomatum_distinguo M.ip M.homoFactusDeusQual M.christus
      .significatTerminumAssumptionisIncarnationem hIP161 (fun _ => ⟨hNSimp, hTerm⟩)
  refine ⟨hBridge.1, ?_, ?_, hBridge.2,
    ⟨hNO .q16_a7, hNS .q16_a7, hNR .q16_a7,
      hDisp .q16_a7 .res1 .obj1, hDisp .q16_a7 .res2 .obj2,
      hDisp .q16_a7 .respondeo .obj3, hDisp .q16_a7 .res3 .obj4,
      hDisp .q16_a7 .res1 .obj3, hDisp .q16_a7 .res2 .obj3,
      hDisp .q16_a7 .res3 .obj3, hDisp .q16_a7 .res4 .obj4⟩⟩
  · intro h; cases (hIff .determinatSubiectumPraeexistens).mp h
  · intro h; cases (hIff .determinatPraedicatumUtFieriSuppositi).mp h

/--
@provenance st_id="III.q16.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Natura", "Suppositum"]
@english_summary "Christ is not a creature simpliciter or ratione suppositi aeterni, but only secundum quid by reason of his assumed human nature (bridge_ip_0161_communicatio_idiomatum_distinguo)."
-/
theorem thm_III_q16_a8 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.estCreaturaQual.simpliciter M.christus ∧
    ¬ M.estCreaturaQual.secundumQuid .rationeSuppositiAeterni M.christus ∧
    M.estCreaturaQual.secundumQuid .rationeNaturaeHumanaeAssumptae M.christus ∧
    disputatio_q16_a8 M := by
  have hIP161 := hB.1.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hNSimp, hNSupp, hSecHum⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP161
  have hBridge :=
    bridge_ip_0161_communicatio_idiomatum_distinguo M.ip M.estCreaturaQual M.christus
      .rationeNaturaeHumanaeAssumptae hIP161 (fun _ => ⟨hNSimp, hSecHum⟩)
  exact ⟨hBridge.1, hNSupp, hBridge.2,
    ⟨hNO .q16_a8, hNS .q16_a8, hNR .q16_a8,
      hDisp .q16_a8 .res1 .obj1, hDisp .q16_a8 .res2 .obj2, hDisp .q16_a8 .res3 .obj3,
      hDisp .q16_a8 .respondeo .obj1, hDisp .q16_a8 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "Suppositum", "Natura"]
@english_summary "'This Man' (christus) supposits for the eternal Person, so he existed eternally and did not begin to be simpliciter, beginning to be only secundum quid in human nature (bridge_ip_0161)."
-/
theorem thm_III_q16_a9 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.fuitAbAeterno M.christus ∧
    ¬ M.incoepitEsseQual.simpliciter M.christus ∧
    ¬ M.incoepitEsseQual.secundumQuid .rationeSuppositiAeterni M.christus ∧
    M.incoepitEsseQual.secundumQuid .rationeNaturaeHumanaeAssumptae M.christus ∧
    disputatio_q16_a9 M := by
  have hIP161 := hB.1.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hSemper, hNSimp, hNSupp, hSecHum⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP161
  have hBridge :=
    bridge_ip_0161_communicatio_idiomatum_distinguo M.ip M.incoepitEsseQual M.christus
      .rationeNaturaeHumanaeAssumptae hIP161 (fun _ => ⟨hNSimp, hSecHum⟩)
  exact ⟨hSemper, hBridge.1, hNSupp, hBridge.2,
    ⟨hNO .q16_a9, hNS .q16_a9, hNR .q16_a9,
      hDisp .q16_a9 .res1 .obj1, hDisp .q16_a9 .res2 .obj2, hDisp .q16_a9 .res3 .obj3,
      hDisp .q16_a9 .respondeo .obj1, hDisp .q16_a9 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Suppositum", "SecundumQuid"]
@english_summary "'Christ as man is a creature' holds secundum quid when 'as man' is reduplicated rationeNaturae and fails rationeSuppositi (bridge_ip_0161)."
-/
theorem thm_III_q16_a10 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.reduplicatioCreaturaQual.simpliciter M.christus ∧
    M.reduplicatioCreaturaQual.secundumQuid .rationeNaturae M.christus ∧
    ¬ M.reduplicatioCreaturaQual.secundumQuid .rationeSuppositi M.christus ∧
    disputatio_q16_a10 M := by
  have hIP161 := hB.1.2.2.1
  have hIP162 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hNSimp, hCrIff, _⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP162
  have hNat := (hCrIff .rationeNaturae).mpr rfl
  have hBridge :=
    bridge_ip_0161_communicatio_idiomatum_distinguo M.ip M.reduplicatioCreaturaQual M.christus
      .rationeNaturae hIP161 (fun _ => ⟨hNSimp, hNat⟩)
  have hNSupp : ¬ M.reduplicatioCreaturaQual.secundumQuid .rationeSuppositi M.christus := by
    intro h; cases (hCrIff .rationeSuppositi).mp h
  exact ⟨hBridge.1, hBridge.2, hNSupp,
    ⟨hNO .q16_a10, hNS .q16_a10, hNR .q16_a10,
      hDisp .q16_a10 .res1 .obj1, hDisp .q16_a10 .res2 .obj2, hDisp .q16_a10 .res3 .obj3,
      hDisp .q16_a10 .respondeo .obj1, hDisp .q16_a10 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Suppositum"]
@english_summary "'Christ as man is God' is false rationeNaturae and true secundum quid only when reduplicated rationeSuppositi (bridge_ip_0161)."
-/
theorem thm_III_q16_a11 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.reduplicatioDeusQual.simpliciter M.christus ∧
    ¬ M.reduplicatioDeusQual.secundumQuid .rationeNaturae M.christus ∧
    M.reduplicatioDeusQual.secundumQuid .rationeSuppositi M.christus ∧
    disputatio_q16_a11 M := by
  have hIP161 := hB.1.2.2.1
  have hIP162 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨_, _, hNSimp, hDeIff, _⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP162
  have hSupp := (hDeIff .rationeSuppositi).mpr rfl
  have hBridge :=
    bridge_ip_0161_communicatio_idiomatum_distinguo M.ip M.reduplicatioDeusQual M.christus
      .rationeSuppositi hIP161 (fun _ => ⟨hNSimp, hSupp⟩)
  have hNNat : ¬ M.reduplicatioDeusQual.secundumQuid .rationeNaturae M.christus := by
    intro h; cases (hDeIff .rationeNaturae).mp h
  exact ⟨hBridge.1, hNNat, hBridge.2,
    ⟨hNO .q16_a11, hNS .q16_a11, hNR .q16_a11,
      hDisp .q16_a11 .res1 .obj1, hDisp .q16_a11 .res2 .obj2, hDisp .q16_a11 .res3 .obj3,
      hDisp .q16_a11 .respondeo .obj1, hDisp .q16_a11 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q16.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Hypostasis", "Persona", "Natura", "Suppositum", "Ratio"]
@english_summary "'Christ as man is a hypostasis or person' is false rationeNaturae (human nature constitutes no second person) and true rationeSuppositi (bridge_ip_0161)."
-/
theorem thm_III_q16_a12 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    ¬ M.reduplicatioHypostasisQual.simpliciter M.christus ∧
    ¬ M.reduplicatioHypostasisQual.secundumQuid .rationeNaturae M.christus ∧
    M.reduplicatioHypostasisQual.secundumQuid .rationeSuppositi M.christus ∧
    disputatio_q16_a12 M := by
  have hIP161 := hB.1.2.2.1
  have hIP162 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨_, _, _, _, hNSimp, hHyIff⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP162
  have hSupp := (hHyIff .rationeSuppositi).mpr rfl
  have hBridge :=
    bridge_ip_0161_communicatio_idiomatum_distinguo M.ip M.reduplicatioHypostasisQual M.christus
      .rationeSuppositi hIP161 (fun _ => ⟨hNSimp, hSupp⟩)
  have hNNat : ¬ M.reduplicatioHypostasisQual.secundumQuid .rationeNaturae M.christus := by
    intro h; cases (hHyIff .rationeNaturae).mp h
  exact ⟨hBridge.1, hNNat, hBridge.2,
    ⟨hNO .q16_a12, hNS .q16_a12, hNR .q16_a12,
      hDisp .q16_a12 .res1 .obj1, hDisp .q16_a12 .res2 .obj2, hDisp .q16_a12 .res3 .obj3,
      hDisp .q16_a12 .respondeo .obj1, hDisp .q16_a12 .res4 .obj4⟩⟩

/--
@provenance st_id="III.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Hypostasis", "Suppositum", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Christ is unum simpliciter (|suppositaInChristo| = 1) and two only secundum quid in distinct natures (|naturaeInChristo| = 2, naturaDivina ≠ naturaHumana, non-accidental union via bridge_ip_0161 and bridge_ip_0171; 7 OBJ / 7 RES)."
-/
theorem thm_III_q17_a1 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.estUnumSimpliciter M.christus ∧
    ¬ M.estDuoQual.simpliciter M.christus ∧
    ¬ M.estDuoQual.secundumQuid .rationeSuppositiAeterni M.christus ∧
    M.estDuoQual.secundumQuid .rationeNaturaeHumanaeAssumptae M.christus ∧
    M.naturaeInChristo.length = 2 ∧
    M.suppositaInChristo.length = 1 ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens ∧
    disputatio_q17_a1 M := by
  have hIP161 := hB.1.2.2.1
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hFound := hB.2.2.1
  have hNConf := hFound.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hUnum, hNDuoS, hNDuoSupp, hDuoNat, hListNat, hListSupp⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 ⟨hIP171, hNConf⟩
  have hBridge161 :=
    bridge_ip_0161_communicatio_idiomatum_distinguo M.ip M.estDuoQual M.christus
      .rationeNaturaeHumanaeAssumptae hIP161 (fun _ => ⟨hNDuoS, hDuoNat⟩)
  have hBridge171 :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.personaVerbi
      hIP171 (fun _ => hFound.2.1)
  have hLenNat : M.naturaeInChristo.length = 2 := by rw [hListNat]; rfl
  have hLenSupp : M.suppositaInChristo.length = 1 := by rw [hListSupp]; rfl
  exact ⟨hUnum, hBridge161.1, hNDuoSupp, hBridge161.2, hLenNat, hLenSupp, hBridge171.2,
    ⟨hNO .q17_a1, hNS .q17_a1, hNR .q17_a1,
      hDisp .q17_a1 .res1 .obj1, hDisp .q17_a1 .res2 .obj2, hDisp .q17_a1 .res3 .obj3,
      hDisp .q17_a1 .res4 .obj4, hDisp .q17_a1 .res5 .obj5, hDisp .q17_a1 .res6 .obj6,
      hDisp .q17_a1 .res7 .obj7, hDisp .q17_a1 .respondeo .obj1⟩⟩

/--
@provenance st_id="III.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Hypostasis", "Suppositum", "Natura", "PerSe", "Simpliciter", "SecundumQuid", "Ens"]
@english_summary "Because substantial personal Esse U belongs per se to suppositumUnicum (whose divine simplicity and non-accidental human union follow via bridge_ip_0171), there is uniquely one personal esse simpliciter in Christ and zero dual personal acts of being (4 OBJ / 4 RES)."
-/
theorem thm_III_q17_a2 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) (hB : RespondeoBody M) :
    M.essePertinetPerSeAdSuppositum M.essePersonaleVerbi M.suppositumUnicum ∧
    ¬ (∃ e1 e2 : Esse U, e1 ≠ e2 ∧
        M.essePertinetPerSeAdSuppositum e1 M.suppositumUnicum ∧
        M.essePertinetPerSeAdSuppositum e2 M.suppositumUnicum) ∧
    ¬ M.pluralitasEsseQual.simpliciter M.christus ∧
    ¬ M.pluralitasEsseQual.secundumQuid .essePersonaleSimpliciter M.christus ∧
    M.pluralitasEsseQual.secundumQuid .esseSecundumQuidNaturae M.christus ∧
    M.esseSimpliciterInChristo.length = 1 ∧
    M.ontologia.esseIdemCumEssentia M.personaVerbi ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens ∧
    disputatio_q17_a2 M := by
  have hIP171 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hGradV := hB.2.2.1.2.1
  have ⟨hPert, hUniq, hNSimp, hNPlPers, hSecNat, hListEsse⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 hIP171
  have hBridge171 :=
    bridge_ip_0171_unum_esse_personale_non_accidens M.ip M.ontologia M.personaVerbi
      hIP171 (fun _ => hGradV)
  have hNoTwo :
      ¬ (∃ e1 e2 : Esse U, e1 ≠ e2 ∧
          M.essePertinetPerSeAdSuppositum e1 M.suppositumUnicum ∧
          M.essePertinetPerSeAdSuppositum e2 M.suppositumUnicum) := by
    rintro ⟨e1, e2, hNe, h1, h2⟩
    exact hNe ((hUniq e1 h1).trans (hUniq e2 h2).symm)
  have hDist :=
    distinguo_simpliciter_secundumQuid M.pluralitasEsseQual M.christus .esseSecundumQuidNaturae
      hNSimp hSecNat
  have hLenEsse : M.esseSimpliciterInChristo.length = 1 := by rw [hListEsse]; rfl
  exact ⟨hPert, hNoTwo, hDist.1, hNPlPers, hDist.2, hLenEsse, hBridge171.1.1, hBridge171.2,
    ⟨hNO .q17_a2, hNS .q17_a2, hNR .q17_a2,
      hDisp .q17_a2 .res1 .obj1, hDisp .q17_a2 .res2 .obj2,
      hDisp .q17_a2 .res3 .obj3, hDisp .q17_a2 .res4 .obj4,
      hDisp .q17_a2 .respondeo .obj1, hDisp .q17_a2 .res5 .obj5⟩⟩

end FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione
