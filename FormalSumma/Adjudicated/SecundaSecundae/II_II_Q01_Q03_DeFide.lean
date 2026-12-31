import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide

/-!
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "VeritasPrima", "RatioFormalis", "ObiectumMateriale", "Enuntiabile", "Credere", "ArticulusFidei", "Symbolum", "SummusPontifex", "FidesInformis", "ConfessioFidei", "LexDivina", "ActusHumanus", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP Adjudicated formalization of Summa Theologiae II-II, qq. 1–3 (De Fide, 22 articles), parameterized over a typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags, 0 unused fields, 0 QualifiedPred self-conflations), ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec separating informed faith from unformed infused faith), active deductive consumption of ImplicitPremises bridges (bridge_ip_0011, bridge_ip_0012, bridge_ip_0014), preservation of all Wave-2 and divergence commitments, and a total negatively-guarded Option ModusResponsionisFidei Disputatio table across all 22 articles."
-/
namespace FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide

/-! ### Complete 22-Article *Disputatio* Enumeration & Total Negatively-Guarded `Option` Table -/

/-- All 22 articles of `ST II-II, qq. 1–3` (*De Fide*) for total *Disputatio* graph coverage. -/
inductive ArticulusFidei where
  | q1_a1 | q1_a2 | q1_a3 | q1_a4 | q1_a5 | q1_a6 | q1_a7 | q1_a8 | q1_a9 | q1_a10
  | q2_a1 | q2_a2 | q2_a3 | q2_a4 | q2_a5 | q2_a6 | q2_a7 | q2_a8 | q2_a9 | q2_a10
  | q3_a1 | q3_a2
  deriving DecidableEq, Repr

/-- Dialectical resolution mode across all 22 articles of `ST II-II, qq. 1–3`. -/
inductive ModusResponsionisFidei where
  | refutedPremise
  | distinguishedSecundumQuid
  | directInRespondeo
  deriving DecidableEq, Repr

/-- Canonical `ArticulusId` projection matching `FormalSumma/Structure/SecundaSecundae.lean`. -/
def articulusIdOf : ArticulusFidei → ArticulusId
  | .q1_a1  => ⟨"II-II.q1.a1"⟩
  | .q1_a2  => ⟨"II-II.q1.a2"⟩
  | .q1_a3  => ⟨"II-II.q1.a3"⟩
  | .q1_a4  => ⟨"II-II.q1.a4"⟩
  | .q1_a5  => ⟨"II-II.q1.a5"⟩
  | .q1_a6  => ⟨"II-II.q1.a6"⟩
  | .q1_a7  => ⟨"II-II.q1.a7"⟩
  | .q1_a8  => ⟨"II-II.q1.a8"⟩
  | .q1_a9  => ⟨"II-II.q1.a9"⟩
  | .q1_a10 => ⟨"II-II.q1.a10"⟩
  | .q2_a1  => ⟨"II-II.q2.a1"⟩
  | .q2_a2  => ⟨"II-II.q2.a2"⟩
  | .q2_a3  => ⟨"II-II.q2.a3"⟩
  | .q2_a4  => ⟨"II-II.q2.a4"⟩
  | .q2_a5  => ⟨"II-II.q2.a5"⟩
  | .q2_a6  => ⟨"II-II.q2.a6"⟩
  | .q2_a7  => ⟨"II-II.q2.a7"⟩
  | .q2_a8  => ⟨"II-II.q2.a8"⟩
  | .q2_a9  => ⟨"II-II.q2.a9"⟩
  | .q2_a10 => ⟨"II-II.q2.a10"⟩
  | .q3_a1  => ⟨"II-II.q3.a1"⟩
  | .q3_a2  => ⟨"II-II.q3.a2"⟩

/-- Exact `numObjections` count from `FormalSumma/Structure/SecundaSecundae.lean` across all 22 articles. -/
def canonNumObjections : ArticulusFidei → Nat
  | .q1_a3 | .q1_a4 | .q1_a5 | .q1_a7 | .q2_a2 => 4
  | .q1_a8 | .q1_a9                            => 6
  | _                                          => 3

/-- Exact `numSedContra` count from `FormalSumma/Structure/SecundaSecundae.lean` (`1` across all 22 articles). -/
def canonNumSedContra : ArticulusFidei → Nat :=
  fun _ => 1

/-- Exact standalone `ad` reply count (`2` for `q1.a1`, `3` for `q2.a2`, matching `numObjections` elsewhere). -/
def canonNumResponsiones : ArticulusFidei → Nat
  | .q1_a1                            => 2
  | .q2_a2                            => 3
  | .q1_a3 | .q1_a4 | .q1_a5 | .q1_a7 => 4
  | .q1_a8 | .q1_a9                   => 6
  | _                                 => 3

/-- Total `Option ModusResponsionisFidei` map for objections answered directly inside the *Respondeo*
    (`some .directInRespondeo` solely on `OBJ_2` of `q1.a1` and `OBJ_2` of `q2.a2`, `none` everywhere else). -/
def canonDirectRespondeo (a : ArticulusFidei) (obj : Nat) : Option ModusResponsionisFidei :=
  match a, obj with
  | .q1_a1, 2 => some .directInRespondeo
  | .q2_a2, 2 => some .directInRespondeo
  | _, _      => none

/-- Total, negatively-guarded `Option ModusResponsionisFidei` edge table `(art, res, obj)` across all
    22 articles of `ST II-II, qq. 1–3`, returning `none` on all non-edges, out-of-range indices, and
    direct-*respondeo* objections (`q1.a1 OBJ_2`, `q2.a2 OBJ_2`). -/
def canonDisputatioEdge (a : ArticulusFidei) (res obj : Nat) : Option ModusResponsionisFidei :=
  match a with
  | .q1_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 3 => some .refutedPremise
      | _, _ => none
  | .q1_a3 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .q1_a4 | .q1_a7 =>
      match res, obj with
      | 1, 1 | 3, 3 | 4, 4 => some .refutedPremise
      | 2, 2               => some .distinguishedSecundumQuid
      | _, _               => none
  | .q1_a5 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | 3, 3 | 4, 4 => some .distinguishedSecundumQuid
      | _, _        => none
  | .q1_a6 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3        => some .refutedPremise
      | _, _        => none
  | .q1_a8 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 | 5, 5 | 6, 6 => some .refutedPremise
      | _, _ => none
  | .q1_a9 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 | 6, 6 => some .refutedPremise
      | 5, 5                             => some .distinguishedSecundumQuid
      | _, _                             => none
  | .q2_a2 =>
      match res, obj with
      | 1, 1 | 2, 3 | 3, 4 => some .refutedPremise
      | _, _               => none
  | .q2_a3 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | 3, 3        => some .distinguishedSecundumQuid
      | _, _        => none
  | .q2_a5 =>
      match res, obj with
      | 1, 1        => some .refutedPremise
      | 2, 2 | 3, 3 => some .distinguishedSecundumQuid
      | _, _        => none
  | .q2_a7 | .q3_a1 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2        => some .distinguishedSecundumQuid
      | _, _        => none
  | .q1_a2 | .q1_a10 | .q2_a1 | .q2_a4 | .q2_a6 | .q2_a8 | .q2_a9 | .q2_a10 | .q3_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _               => none

/-- Typed objections of non-bijective `II-II.q1.a1` (`3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_2`). -/
inductive ObjQ1A1 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Typed `ad` replies of `II-II.q1.a1`. -/
inductive ResQ1A1 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Typed non-bijective reply ledger for `II-II.q1.a1`: `RES_1 -> OBJ_1`, `DirectResp: OBJ_2`, `RES_2 -> OBJ_3`. -/
def disputatioMapQ1A1 : ObjQ1A1 → Option ResQ1A1 × ModusResponsionisFidei
  | .obj1 => (some .res1, .refutedPremise)
  | .obj2 => (none, .directInRespondeo)
  | .obj3 => (some .res2, .refutedPremise)

/-- Typed objections of non-bijective `II-II.q2.a2` (`4 OBJ, 1 SC, 3 RES, DirectResp: OBJ_2`). -/
inductive ObjQ2A2 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Typed `ad` replies of `II-II.q2.a2`. -/
inductive ResQ2A2 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Typed non-bijective reply ledger for `II-II.q2.a2`: `RES_1 -> OBJ_1`, `DirectResp: OBJ_2`, `RES_2 -> OBJ_3`, `RES_3 -> OBJ_4`. -/
def disputatioMapQ2A2 : ObjQ2A2 → Option ResQ2A2 × ModusResponsionisFidei
  | .obj1 => (some .res1, .refutedPremise)
  | .obj2 => (none, .directInRespondeo)
  | .obj3 => (some .res2, .refutedPremise)
  | .obj4 => (some .res3, .refutedPremise)

theorem disputatioMapQ1A1_non_bijective :
    (disputatioMapQ1A1 .obj2).1 = none ∧
    (∀ r : ResQ1A1, (disputatioMapQ1A1 .obj2).1 ≠ some r) ∧
    (∀ o : ObjQ1A1, o ≠ .obj2 → ∃ r : ResQ1A1, (disputatioMapQ1A1 o).1 = some r) := by
  refine ⟨rfl, ?_, ?_⟩
  · intro _ h; cases h
  · intro o ho
    cases o
    · exact ⟨.res1, rfl⟩
    · exact False.elim (ho rfl)
    · exact ⟨.res2, rfl⟩

theorem disputatioMapQ2A2_non_bijective :
    (disputatioMapQ2A2 .obj2).1 = none ∧
    (∀ r : ResQ2A2, (disputatioMapQ2A2 .obj2).1 ≠ some r) ∧
    (∀ o : ObjQ2A2, o ≠ .obj2 → ∃ r : ResQ2A2, (disputatioMapQ2A2 o).1 = some r) := by
  refine ⟨rfl, ?_, ?_⟩
  · intro _ h; cases h
  · intro o ho
    cases o
    · exact ⟨.res1, rfl⟩
    · exact False.elim (ho rfl)
    · exact ⟨.res2, rfl⟩
    · exact ⟨.res3, rfl⟩

/-! ### First-Order Epistemic, Action-Corridor, and Ecclesial Taxonomies (`ST II-II, qq. 1–3`) -/

/-- Operative faculties hosting habits and acts of faith (`ST II-II, q. 2, a. 9; q. 4, a. 2`). -/
inductive FacultasFidei where
  | intellectusSubImperioVoluntatis
  | voluntasImperans
  | locutioExterior
  deriving DecidableEq, Repr

/-- Exterior/elicited moral objects projected into `ActusCorridorSpec` across `ST II-II, qq. 2–3`. -/
inductive ObiectumActusFidei where
  | assensusVeritatiPrimae
  | confessioVeritatisDivinae
  | negatioFideiExterior
  deriving DecidableEq, Repr

/-- Operative ends (`finisOperantis`) projected into `ActusCorridorSpec` across `ST II-II, qq. 2–3`. -/
inductive FinisActusFidei where
  | beatitudoAeternaEtHonorDei
  | utilitasProximiInFide
  | evasioPericuliTemporalis
  deriving DecidableEq, Repr

/-- Respect separating the simple reality believed from human propositional reception (`ST II-II, q. 1, a. 2`). -/
inductive RespectusComplexitatis where
  | exParteReiCreditae
  | exParteIntellectusCognoscentis
  deriving DecidableEq, Repr

/-- Respect separating incompatibility of science and faith in one subject vs. compatibility across distinct subjects (`ST II-II, q. 1, a. 5`). -/
inductive RespectusScientiae where
  | idemSubiectumEodemTempore
  | diversaSubiecta
  deriving DecidableEq, Repr

/-- Respect separating unity of First Truth in itself (`secundumSe`) from articulation for us (`quoadNos`) (`ST II-II, q. 1, a. 6`). -/
inductive RespectusArticulationis where
  | secundumSe
  | quoadNosSpecialisDifficultas
  deriving DecidableEq, Repr

/-- Epochs of salvation history governing explicit unfolding and obligation (`ST II-II, q. 1, a. 7; q. 2, aa. 7–8`). -/
inductive TempusSalvationis where
  | antePeccatum
  | postPeccatumAnteChristum
  | postGratiamRevelatam
  deriving DecidableEq, Repr

/-- Respect separating invariant substance from progressive explicit unfolding across history (`ST II-II, q. 1, a. 7`). -/
inductive RespectusTemporisFidei where
  | quantumAdSubstantiam
  | quantumAdExplicationem
  deriving DecidableEq, Repr

/-- Twofold christocentric partition of the articles of the Creed (`ST II-II, q. 1, a. 8`). -/
inductive ParsSymboli where
  | maiestasDivinitatis
  | mysteriumHumanitatisChristi
  deriving DecidableEq, Repr

/-- Seven cognitive acts of the intellect differentiated by inquiry, firm assent, and evident sight (`ST II-II, q. 2, a. 1`). -/
inductive ModusActusIntellectus where
  | intellectusPrincipiorum
  | scientiaDemonstrativa
  | visioBeata
  | dubitatio
  | suspicio
  | opinio
  | fides
  deriving DecidableEq, Repr

/-- Threefold conceptual relation within the single act of faith (`ST II-II, q. 2, a. 2`). -/
inductive RelatioActusFidei where
  | credereDeo
  | credereDeum
  | credereInDeum
  deriving DecidableEq, Repr

/-- Grounds of fitting suppositional necessity for believing *praeambula fidei* (`ST II-II, q. 2, a. 4`). -/
inductive RatioPraeambuli where
  | citius
  | communius
  | certius
  deriving DecidableEq, Repr

/-- Respect separating primary credible truths (explicit) from secondary truths (implicit) (`ST II-II, q. 2, a. 5`). -/
inductive RespectusExpliciti where
  | primaCredibiliaExplicite
  | secundariaCredibiliaInPraeparationeAnimi
  deriving DecidableEq, Repr

/-- Epistemic and pastoral rank among believers (`ST II-II, q. 2, aa. 6–8`). -/
inductive GradusFidelis where
  | maiorPraelatus
  | minorSimplex
  deriving DecidableEq, Repr

/-- Ordering of human reason relative to the will's assent of faith (`ST II-II, q. 2, a. 10`). -/
inductive OrdoRationisHumanae where
  | praecedensAssensum
  | consequensAssensum
  deriving DecidableEq, Repr

/-- Respect distinguishing interior belief from exterior confession of faith (`ST II-II, q. 3, a. 1`). -/
inductive RespectusConfessionis where
  | actusInteriorCredere
  | actusExteriorConfessio
  deriving DecidableEq, Repr

/-- Classification of divine precepts governing denial and confession of faith (`ST II-II, q. 3, a. 2`). -/
inductive GenusPraecepti where
  | negativum
  | affirmativum
  deriving DecidableEq, Repr

/-! ### Semantically Deepened First-Order Typed State Record (`100%` Rich Non-`Prop` Fields) -/

/--
First-order typed state record for `ST II-II, qq. 1–3` (*De Fide*) over carrier `(U : Type)`.
Contains 100% rich non-`Prop` fields (zero bare `: Prop` flags, zero unused fields,
zero `QualifiedPred α α` self-conflations), wiring `OntologiaPrima U`, `OrdoModalis`,
`Lex`, `CognitioMedium`, `DistinctioReEtRatione`, `PerSeNotumStatus`, `QualifiedPred`,
`ActusCorridorSpec`, `HabitusCorridorSpec`, `ImplicitPremises`, and the complete
22-article negatively-guarded `Option ModusResponsionisFidei` *Disputatio* table.
-/
structure II_II_Q01_Q03_DeFideState (U : Type) where
  -- Kernel operators & isolated ImplicitPremises (IP-0011 .. IP-0015)
  ip          : ImplicitPremisesII_II_Q01_Q03_DeFide
  ontologia   : OntologiaPrima U
  ordoModalis : OrdoModalis
  lexDivina   : Lex GenusPraecepti

  -- Complete 22-article negatively-guarded Disputatio table + dedicated q1.a1 / q2.a2 ledgers
  numObjections   : ArticulusFidei → Nat
  numSedContra    : ArticulusFidei → Nat
  numResponsiones : ArticulusFidei → Nat
  disputatioEdge  : ArticulusFidei → Nat → Nat → Option ModusResponsionisFidei
  directRespondeo : ArticulusFidei → Nat → Option ModusResponsionisFidei
  q1a1Ledger      : ObjQ1A1 → Option ResQ1A1 × ModusResponsionisFidei
  q2a2Ledger      : ObjQ2A2 → Option ResQ2A2 × ModusResponsionisFidei

  -- Cross-treatise ActionCorridor (HabitusCorridorSpec & ActusCorridorSpec)
  habitusFideiFormatae  : U
  habitusFideiInformis  : U
  habitusCorridor       : U → HabitusCorridorSpec U FacultasFidei Ratio
  actusCredendiFormatus : U
  actusCredendiInformis : U
  actusConfessionis     : U
  actusNegationisFidei  : U
  actusCorridor         : U → ActusCorridorSpec U ObiectumActusFidei FinisActusFidei

  -- q1.a1: Formal ratio (Veritas Prima revealed by God) & material object via CognitioMedium
  deusVeritasPrima        : U
  effectusOrdinatusAdDeum : U
  resSaecularisExtraDeum  : U
  ratioVeritatisPrimae    : Ratio
  cognitioFidei           : U → CognitioMedium U Ratio
  estVeritasPrimaRatio    : Ratio → Prop
  estRevelataADeoRatio    : Ratio → Prop
  estRatioFormalisFidei   : Ratio → Prop
  subestFideiMaterialiter : U → Prop
  ordinaturAdDeum         : U → Prop

  -- q1.a2 & q1.a3: Res incomplexa vs. enuntiabile; exclusion of falsity per se vs. per accidens error
  enuntiabileArticuli        : U
  enuntiabileFalsumErroneum  : U
  complexitasObiecti         : QualifiedPred U RespectusComplexitatis
  terminaturAssensusAd       : U → U → Prop
  subestFideiModo            : U → CausalitasModus → Prop
  estEnuntiabileFalsum       : U → Prop
  estOpinioErroneaExtraFidem : U → Prop

  -- q1.a4 & q1.a5: Non-visibility, beatific exclusion, undemonstrated per se nota quoad nos, & universal science/faith separation
  viatorFidelis               : U
  viatorDemonstrans           : U
  comprehensorPatriae         : U
  principiumPerSeNotum        : U
  praeambulumDeumEsse         : U
  mysteriumSupraRationem      : U
  statusViaeSubiecti          : U → StatusViae
  visumAb                     : U → U → Prop
  scitumAb                    : U → U → Prop
  creditumAb                  : U → U → Prop
  scibileEtCredibileDiversis  : U → U → U → Prop
  compatibilitasScientiaeQual : QualifiedPred U RespectusScientiae
  perSeNotumStatus            : U → PerSeNotumStatus
  estDemonstrabileRatione     : U → Prop

  -- q1.a6 & q1.a7: Articulation quoad nos vs. unity quoad se; invariant substance vs. monotonic explication
  distinctioArticulorum          : QualifiedPred U RespectusArticulationis
  divisibilisInArticulos         : U → Prop
  incrementumArticulorum         : QualifiedPred U RespectusTemporisFidei
  contineturInSubstantiaPrimorum : U → Prop
  explicatioArticulorum          : TempusSalvationis → Nat

  -- q1.a8, q1.a9, q1.a10: 7+7=14 Creed articles, Trinity persons, Symbol compendium, & Sovereign Pontiff authority
  symbolumFidei               : U
  summusPontifex              : U
  numArticuliPartis           : ParsSymboli → Nat
  numArticuliTotales          : U → Nat
  articulusImplicatPersonam   : U → PersonaDivina → Prop
  ordinaturAdBeatitudinem     : U → Prop
  estCompendiumRegulaeFidei   : U → Prop
  servatSubstantiamFidei      : U → Prop
  habetAuctoritatemUniversalem : U → Prop
  habetPotestatemEdendiSymbolum : U → Prop

  -- q2.a1 & q2.a2: Cum assensione cogitare across 7 modes & triplex relatio (DistinctioReEtRatione)
  habetCogitationemInquisitivam : ModusActusIntellectus → Prop
  habetAssensumFirmum           : ModusActusIntellectus → Prop
  moveturAbObiectoViso          : ModusActusIntellectus → Prop
  moveturAbImperioVoluntatis    : U → Prop
  distinctioTriplexActus        : DistinctioReEtRatione RelatioActusFidei
  unusActusEtHabitusFidei       : U → Prop
  aspectusActusFidei            : U → RelatioActusFidei → Prop
  respicitRationemFormalem      : U → Prop
  respicitObiectumMateriale     : U → Prop
  ordinaturAdFinemVoluntatis    : U → Prop

  -- q2.a3, q2.a4, q2.a5: Subordination to supernatural beatitude, praeambula inconveniences + RatioPraeambuli, & explicit/implicit QualifiedPred
  subordinaturBeatitudiniSupernaturali : U → Prop
  participatScientiamDivinam           : U → Prop
  necessariumCredereAdSalutem          : U → Prop
  relictumSoliRationi                  : U → Prop
  cognosciturAPaucis                   : U → Prop
  cognosciturPostLongumTempus          : U → Prop
  cognosciturCumAdmixtioneErroris      : U → Prop
  confertRationePraeambuli             : U → RatioPraeambuli → Prop
  articulusSecundarius                 : U
  teneturCredereQual                   : QualifiedPred U RespectusExpliciti

  -- q2.a6, q2.a7, q2.a8: Maiores vs. minores inequality & explicit faith in Christ and Trinity across epochs
  habetOfficiumDocendi       : GradusFidelis → Prop
  subordinaturInFideMaiorum  : GradusFidelis → Prop
  mensuraExplicationis       : GradusFidelis → Nat
  teneturExpliciteChristum   : TempusSalvationis → GradusFidelis → Prop
  teneturExpliciteTrinitatem : TempusSalvationis → GradusFidelis → Prop
  explicitaChristiSineTrinitate : U → Prop

  -- q2.a9 & q2.a10: Meritoriousness of formed faith with free will vs. unformed faith; preceding vs. following human reason
  actusSineLiberoArbitrio       : U
  habetLiberumArbitrium         : U → Prop
  estActusMeritorius            : U → Prop
  ratioHumanaPraecedensRefutans : U
  ratioHumanaConsequensAmans    : U
  ordoRationisHumanae           : U → OrdoRationisHumanae
  refutatCredereSineRatione     : U → Prop
  inquirereExAmoreVeritatis     : U → Prop
  diminuitMeritumFidei          : U → Prop
  augetMeritumFidei             : U → Prop

  -- q3.a1 & q3.a2: Exterior confession ordered to faith's end; negative vs. affirmative divine precepts & omission harm pro loco et tempore
  confessioQual                    : QualifiedPred U RespectusConfessionis
  manifestatVeritatemDivinam       : U → Prop
  praeceptumObligatSemper          : GenusPraecepti → Prop
  praeceptumObligatAdSemper        : GenusPraecepti → Prop
  locusPersecutionisPublicae       : U
  locusTranquillusPrivatus         : U
  estTempusEtLocus                 : U → Prop
  omissioDetrahitHonoriVelUtilitati : U → Prop
  obligatConfessioProLocoEtTempore : U → Prop
  compatibilisCumSalute            : U → Prop

/-! ### Modular First-Order Doctrinal Clauses & Restrictive `RespondeoBody` -/

/-- Complete negatively-guarded 22-article *Disputatio* soundness matching `Structure/SecundaSecundae.lean`. -/
def DisputatioClusterSound {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  (∀ a : ArticulusFidei, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusFidei, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusFidei, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusFidei, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  (∀ a : ArticulusFidei, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o) ∧
  (∀ o : ObjQ1A1, M.q1a1Ledger o = disputatioMapQ1A1 o) ∧
  (∀ o : ObjQ2A2, M.q2a2Ledger o = disputatioMapQ2A2 o)

/-- Explicit `IP-0011`..`IP-0015` assumption bundle for `II_II_Q01_Q03_DeFide`. -/
def ImplicitPremisesSound {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  M.ip.ip_0011_cognitumPerModumCognoscentis ∧
  M.ip.ip_0012_habitusPerRationemFormalem ∧
  M.ip.ip_0013_evidensNecessitatAssensum ∧
  M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori ∧
  M.ip.ip_0015_actusExteriorEtPraeceptumAffirmativum

/-- Cross-treatise `ActionCorridor` coupling (`HabitusCorridorSpec` for formed vs. unformed infused faith;
    `ActusCorridorSpec` for interior believing, exterior confession, and exterior denial of faith). -/
def CorridorFideiSound {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  -- Informed theological faith vs. unformed infused faith (ST II-II, q. 2, a. 9; q. 4, aa. 4-5)
  ((M.habitusCorridor M.habitusFideiFormatae).facultas = .intellectusSubImperioVoluntatis ∧
   (M.habitusCorridor M.habitusFideiFormatae).ratioFormalis = M.ratioVeritatisPrimae ∧
   (M.habitusCorridor M.habitusFideiFormatae).origo = .infususADeo ∧
   (M.habitusCorridor M.habitusFideiFormatae).habetCaritatem = true ∧
   (M.habitusCorridor M.habitusFideiFormatae).habetPrudentiam = true ∧
   (M.habitusCorridor M.habitusFideiInformis).facultas = .intellectusSubImperioVoluntatis ∧
   (M.habitusCorridor M.habitusFideiInformis).ratioFormalis = M.ratioVeritatisPrimae ∧
   (M.habitusCorridor M.habitusFideiInformis).origo = .infususADeo ∧
   (M.habitusCorridor M.habitusFideiInformis).habetCaritatem = false) ∧
  -- Interior act of formed faith, unformed act, upright confession, and intrinsically evil denial of faith
  ((M.actusCorridor M.actusCredendiFormatus).genus = .actusHumanus ∧
   (M.actusCorridor M.actusCredendiFormatus).obiectumExterius = .assensusVeritatiPrimae ∧
   (M.actusCorridor M.actusCredendiFormatus).finisOperantis = .beatitudoAeternaEtHonorDei ∧
   (M.actusCorridor M.actusCredendiFormatus).qualObiecti = .bonum ∧
   (M.actusCorridor M.actusCredendiFormatus).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusCredendiFormatus).qualFinis = .bonum ∧
   (M.actusCorridor M.actusCredendiFormatus).conscientia = .recta ∧
   (M.actusCorridor M.actusCredendiFormatus).sequiturConscientiam = true ∧
   (M.actusCorridor M.actusCredendiInformis).genus = .actusHumanus ∧
   (M.actusCorridor M.actusConfessionis).genus = .actusHumanus ∧
   (M.actusCorridor M.actusConfessionis).obiectumExterius = .confessioVeritatisDivinae ∧
   (M.actusCorridor M.actusConfessionis).finisOperantis = .utilitasProximiInFide ∧
   (M.actusCorridor M.actusConfessionis).qualObiecti = .bonum ∧
   (M.actusCorridor M.actusConfessionis).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusConfessionis).qualFinis = .bonum ∧
   (M.actusCorridor M.actusConfessionis).conscientia = .recta ∧
   (M.actusCorridor M.actusConfessionis).sequiturConscientiam = true ∧
   (M.actusCorridor M.actusNegationisFidei).genus = .actusHumanus ∧
   (M.actusCorridor M.actusNegationisFidei).obiectumExterius = .negatioFideiExterior ∧
   (M.actusCorridor M.actusNegationisFidei).finisOperantis = .evasioPericuliTemporalis ∧
   (M.actusCorridor M.actusNegationisFidei).qualObiecti = .malum ∧
   (M.actusCorridor M.actusNegationisFidei).qualFinis = .bonum)

/-- First-order doctrinal specification for `ST II-II, q. 1` (`aa. 1–10`: *De Obiecto Fidei*). -/
def Q1Doctrina {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  -- q1.a1: CognitioMedium (quoIntelligitur/quodIntelligitur) + biconditional ratioFormalisFidei
  (M.ontologia.gradus M.deusVeritasPrima = .actusPurusDeus ∧
   (∀ r : Ratio, M.estRatioFormalisFidei r ↔ (M.estVeritasPrimaRatio r ∧ M.estRevelataADeoRatio r)) ∧
   M.estRatioFormalisFidei M.ratioVeritatisPrimae ∧
   (∀ x : U, M.subestFideiMaterialiter x ↔
      ((M.cognitioFidei x).quodIntelligitur = x ∧
       M.estRatioFormalisFidei (M.cognitioFidei x).quoIntelligitur ∧
       (x = M.deusVeritasPrima ∨ M.ordinaturAdDeum x))) ∧
   M.subestFideiMaterialiter M.deusVeritasPrima ∧
   M.subestFideiMaterialiter M.effectusOrdinatusAdDeum ∧
   ¬ M.ordinaturAdDeum M.resSaecularisExtraDeum ∧
   M.resSaecularisExtraDeum ≠ M.deusVeritasPrima) ∧
  -- q1.a2: Res incomplexa vs. enuntiabile complexum (QualifiedPred U RespectusComplexitatis)
  ((M.cognitioFidei M.deusVeritasPrima).quodIntelligitur = M.deusVeritasPrima ∧
   ¬ M.complexitasObiecti.simpliciter M.deusVeritasPrima ∧
   ¬ M.complexitasObiecti.secundumQuid .exParteReiCreditae M.deusVeritasPrima ∧
   M.complexitasObiecti.secundumQuid .exParteIntellectusCognoscentis M.deusVeritasPrima ∧
   M.complexitasObiecti.secundumQuid .exParteIntellectusCognoscentis M.enuntiabileArticuli ∧
   M.terminaturAssensusAd M.enuntiabileArticuli M.deusVeritasPrima ∧
   ¬ M.terminaturAssensusAd M.enuntiabileArticuli M.enuntiabileArticuli) ∧
  -- q1.a3: Modal exclusion of falsity per se under First Truth + per accidens erroneous opinion
  ((∀ p : U, M.subestFideiModo p .perSe → ¬ M.estEnuntiabileFalsum p) ∧
   ¬ M.ordoModalis.possibile (∃ p : U, M.subestFideiModo p .perSe ∧ M.estEnuntiabileFalsum p) ∧
   M.subestFideiModo M.enuntiabileArticuli .perSe ∧
   M.estEnuntiabileFalsum M.enuntiabileFalsumErroneum ∧
   M.subestFideiModo M.enuntiabileFalsumErroneum .perAccidens ∧
   M.estOpinioErroneaExtraFidem M.enuntiabileFalsumErroneum) ∧
  -- q1.a4: Inevident object moved by will in via; beatific vision excludes faith
  (M.statusViaeSubiecti M.viatorFidelis = .inVia ∧
   M.statusViaeSubiecti M.viatorDemonstrans = .inVia ∧
   M.statusViaeSubiecti M.comprehensorPatriae = .comprehensorBeatus ∧
   M.creditumAb M.viatorFidelis M.mysteriumSupraRationem ∧
   M.visumAb M.comprehensorPatriae M.mysteriumSupraRationem ∧
   (∀ s x : U, ¬ (M.visumAb s x ∧ M.creditumAb s x)) ∧
   (∀ s x : U, ¬ M.ordoModalis.possibile (M.visumAb s x ∧ M.creditumAb s x)) ∧
   (∀ s x : U, M.statusViaeSubiecti s = .comprehensorBeatus → ¬ M.creditumAb s x)) ∧
  -- q1.a5: Wave-2 repair — per se nota quoad nos are NOT demonstrable; universal cross-subject distinctness + modal exclusion
  ((M.perSeNotumStatus M.principiumPerSeNotum).quoadSe ∧
   (M.perSeNotumStatus M.principiumPerSeNotum).quoadNos ∧
   (∀ p : U, (M.perSeNotumStatus p).quoadNos → ¬ M.estDemonstrabileRatione p) ∧
   M.estDemonstrabileRatione M.praeambulumDeumEsse ∧
   ¬ (M.perSeNotumStatus M.praeambulumDeumEsse).quoadNos ∧
   (∀ s₁ s₂ x : U, M.scitumAb s₁ x → M.creditumAb s₂ x → s₁ ≠ s₂) ∧
   (∀ s x : U, ¬ M.ordoModalis.possibile (M.scitumAb s x ∧ M.creditumAb s x)) ∧
   (∀ s₁ s₂ x : U, M.scibileEtCredibileDiversis s₁ s₂ x ↔
      (s₁ ≠ s₂ ∧ M.scitumAb s₁ x ∧ M.creditumAb s₂ x)) ∧
   ¬ M.compatibilitasScientiaeQual.simpliciter M.praeambulumDeumEsse ∧
   ¬ M.compatibilitasScientiaeQual.secundumQuid .idemSubiectumEodemTempore M.praeambulumDeumEsse ∧
   M.compatibilitasScientiaeQual.secundumQuid .diversaSubiecta M.praeambulumDeumEsse) ∧
  -- q1.a6 & q1.a7: Articulation quoad nos (not quoad se) & invariant substance vs. monotonic epoch explication
  ((M.perSeNotumStatus M.deusVeritasPrima).quoadSe ∧
   ¬ (M.perSeNotumStatus M.deusVeritasPrima).quoadNos ∧
   M.ordoModalis.conveniens (M.divisibilisInArticulos M.enuntiabileArticuli) ∧
   ¬ M.distinctioArticulorum.simpliciter M.deusVeritasPrima ∧
   ¬ M.distinctioArticulorum.secundumQuid .secundumSe M.deusVeritasPrima ∧
   M.distinctioArticulorum.secundumQuid .quoadNosSpecialisDifficultas M.deusVeritasPrima ∧
   M.contineturInSubstantiaPrimorum M.enuntiabileArticuli ∧
   ¬ M.incrementumArticulorum.simpliciter M.symbolumFidei ∧
   ¬ M.incrementumArticulorum.secundumQuid .quantumAdSubstantiam M.symbolumFidei ∧
   M.incrementumArticulorum.secundumQuid .quantumAdExplicationem M.symbolumFidei ∧
   M.explicatioArticulorum .antePeccatum ≤ M.explicatioArticulorum .postPeccatumAnteChristum ∧
   M.explicatioArticulorum .postPeccatumAnteChristum ≤ M.explicatioArticulorum .postGratiamRevelatam ∧
   M.explicatioArticulorum .antePeccatum < M.explicatioArticulorum .postGratiamRevelatam) ∧
  -- q1.a8, q1.a9, q1.a10: 7+7=14 Creed articles, Trinity persons, Symbol compendium, & Sovereign Pontiff authority
  (M.ordinaturAdBeatitudinem M.symbolumFidei ∧
   M.numArticuliPartis .maiestasDivinitatis = 7 ∧
   M.numArticuliPartis .mysteriumHumanitatisChristi = 7 ∧
   M.numArticuliTotales M.symbolumFidei =
     M.numArticuliPartis .maiestasDivinitatis + M.numArticuliPartis .mysteriumHumanitatisChristi ∧
   M.ordoModalis.conveniens
     (M.numArticuliPartis .maiestasDivinitatis = 7 ∧
      M.numArticuliPartis .mysteriumHumanitatisChristi = 7 ∧
      M.numArticuliTotales M.symbolumFidei = 14) ∧
   (∀ p : PersonaDivina, M.articulusImplicatPersonam M.symbolumFidei p) ∧
   M.ordoModalis.conveniens (M.estCompendiumRegulaeFidei M.symbolumFidei) ∧
   M.servatSubstantiamFidei M.symbolumFidei ∧
   M.habetAuctoritatemUniversalem M.summusPontifex ∧
   (∀ x : U, M.habetPotestatemEdendiSymbolum x ↔ M.habetAuctoritatemUniversalem x))

/-- First-order doctrinal specification for `ST II-II, q. 2` (`aa. 1–10`: *De Actu Interiore Fidei*). -/
def Q2Doctrina {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  -- q2.a1: Cum assensione cogitare across all 7 cognitive modes
  (M.habetCogitationemInquisitivam .dubitatio ∧ ¬ M.habetAssensumFirmum .dubitatio ∧ ¬ M.moveturAbObiectoViso .dubitatio ∧
   M.habetCogitationemInquisitivam .suspicio ∧ ¬ M.habetAssensumFirmum .suspicio ∧ ¬ M.moveturAbObiectoViso .suspicio ∧
   M.habetCogitationemInquisitivam .opinio ∧ ¬ M.habetAssensumFirmum .opinio ∧ ¬ M.moveturAbObiectoViso .opinio ∧
   ¬ M.habetCogitationemInquisitivam .intellectusPrincipiorum ∧ M.habetAssensumFirmum .intellectusPrincipiorum ∧ M.moveturAbObiectoViso .intellectusPrincipiorum ∧
   ¬ M.habetCogitationemInquisitivam .scientiaDemonstrativa ∧ M.habetAssensumFirmum .scientiaDemonstrativa ∧ M.moveturAbObiectoViso .scientiaDemonstrativa ∧
   ¬ M.habetCogitationemInquisitivam .visioBeata ∧ M.habetAssensumFirmum .visioBeata ∧ M.moveturAbObiectoViso .visioBeata ∧
   M.habetCogitationemInquisitivam .fides ∧ M.habetAssensumFirmum .fides ∧ ¬ M.moveturAbObiectoViso .fides ∧
   M.moveturAbImperioVoluntatis M.actusCredendiFormatus) ∧
  -- q2.a2: Triplex relatio (idem re, differens ratione) + per-act biconditionals
  (M.unusActusEtHabitusFidei M.actusCredendiFormatus ∧
   (∀ r₁ r₂ : RelatioActusFidei, M.distinctioTriplexActus.idemRe r₁ r₂) ∧
   (∀ r₁ r₂ : RelatioActusFidei, r₁ ≠ r₂ → M.distinctioTriplexActus.differensRatione r₁ r₂) ∧
   (∀ a : U, M.unusActusEtHabitusFidei a →
      (M.aspectusActusFidei a .credereDeo ↔ M.respicitRationemFormalem a) ∧
      (M.aspectusActusFidei a .credereDeum ↔ M.respicitObiectumMateriale a) ∧
      (M.aspectusActusFidei a .credereInDeum ↔ M.ordinaturAdFinemVoluntatis a)) ∧
   M.respicitRationemFormalem M.actusCredendiFormatus ∧
   M.respicitObiectumMateriale M.actusCredendiFormatus ∧
   M.ordinaturAdFinemVoluntatis M.actusCredendiFormatus) ∧
  -- q2.a3 & q2.a4: Subordination to supernatural beatitude & praeambula counterfactual inconveniences + RatioPraeambuli
  (M.subordinaturBeatitudiniSupernaturali M.viatorFidelis ∧
   (M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori → M.participatScientiamDivinam M.viatorFidelis) ∧
   M.ordoModalis.necessariumExSuppositione (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) ∧
   ¬ M.ordoModalis.necessariumAbsolute (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) ∧
   M.ordoModalis.necessariumExSuppositione (M.necessariumCredereAdSalutem M.praeambulumDeumEsse) ∧
   (∀ r : RatioPraeambuli, M.confertRationePraeambuli M.praeambulumDeumEsse r) ∧
   M.relictumSoliRationi M.praeambulumDeumEsse ∧
   (∀ x : U, M.estDemonstrabileRatione x → M.relictumSoliRationi x →
      M.cognosciturAPaucis x ∧ M.cognosciturPostLongumTempus x ∧ M.cognosciturCumAdmixtioneErroris x)) ∧
  -- q2.a5 & q2.a6: Explicit primary vs. implicit secondary credibilia; unequal measure of maiores vs. minores
  (estLexVera M.lexDivina ∧
   M.teneturCredereQual.simpliciter M.mysteriumSupraRationem ∧
   M.teneturCredereQual.secundumQuid .primaCredibiliaExplicite M.mysteriumSupraRationem ∧
   ¬ M.teneturCredereQual.simpliciter M.articulusSecundarius ∧
   M.teneturCredereQual.secundumQuid .secundariaCredibiliaInPraeparationeAnimi M.articulusSecundarius ∧
   M.contineturInSubstantiaPrimorum M.articulusSecundarius ∧
   M.habetOfficiumDocendi .maiorPraelatus ∧
   ¬ M.habetOfficiumDocendi .minorSimplex ∧
   M.subordinaturInFideMaiorum .minorSimplex ∧
   M.mensuraExplicationis .minorSimplex < M.mensuraExplicationis .maiorPraelatus) ∧
  -- q2.a7 & q2.a8: Explicit faith in Christ and Trinity across salvation history
  (M.ordoModalis.necessariumExSuppositione
     (∀ g : GradusFidelis, M.teneturExpliciteChristum .postGratiamRevelatam g) ∧
   M.teneturExpliciteChristum .postPeccatumAnteChristum .maiorPraelatus ∧
   ¬ M.teneturExpliciteChristum .postPeccatumAnteChristum .minorSimplex ∧
   (∀ p : PersonaDivina, M.articulusImplicatPersonam M.mysteriumSupraRationem p) ∧
   (∀ x : U, ¬ M.ordoModalis.possibile (M.explicitaChristiSineTrinitate x)) ∧
   M.ordoModalis.necessariumExSuppositione
     (∀ g : GradusFidelis, M.teneturExpliciteTrinitatem .postGratiamRevelatam g) ∧
   M.teneturExpliciteTrinitatem .postPeccatumAnteChristum .maiorPraelatus ∧
   ¬ M.teneturExpliciteTrinitatem .postPeccatumAnteChristum .minorSimplex) ∧
  -- q2.a9 & q2.a10: Merit of formed faith + free will; volitional conditions refutatCredereSineRatione & inquirereExAmoreVeritatis
  (M.habetLiberumArbitrium M.actusCredendiFormatus ∧
   M.habetLiberumArbitrium M.actusCredendiInformis ∧
   ¬ M.habetLiberumArbitrium M.actusSineLiberoArbitrio ∧
   (M.actusCorridor M.actusSineLiberoArbitrio).genus = .actusHominis ∧
   M.estActusMeritorius M.actusCredendiFormatus ∧
   ¬ M.estActusMeritorius M.actusCredendiInformis ∧
   ¬ M.estActusMeritorius M.actusSineLiberoArbitrio ∧
   M.ordoRationisHumanae M.ratioHumanaPraecedensRefutans = .praecedensAssensum ∧
   M.refutatCredereSineRatione M.ratioHumanaPraecedensRefutans ∧
   M.ordoRationisHumanae M.ratioHumanaConsequensAmans = .consequensAssensum ∧
   M.inquirereExAmoreVeritatis M.ratioHumanaConsequensAmans ∧
   (∀ r : U, M.ordoRationisHumanae r = .praecedensAssensum →
      (M.diminuitMeritumFidei r ↔ M.refutatCredereSineRatione r)) ∧
   (∀ r : U, M.ordoRationisHumanae r = .consequensAssensum →
      (¬ M.diminuitMeritumFidei r ∧ (M.augetMeritumFidei r ↔ M.inquirereExAmoreVeritatis r))))

/-- First-order doctrinal specification for `ST II-II, q. 3` (`aa. 1–2`: *De Actu Exteriore Confessionis Fidei*). -/
def Q3Doctrina {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  -- q3.a1: Exterior confession ordered to end of faith manifesting divine truth
  ((M.cognitioFidei M.actusConfessionis).quodIntelligitur = M.actusConfessionis ∧
   ¬ M.confessioQual.simpliciter M.actusConfessionis ∧
   ¬ M.confessioQual.secundumQuid .actusInteriorCredere M.actusConfessionis ∧
   M.confessioQual.secundumQuid .actusExteriorConfessio M.actusConfessionis ∧
   M.manifestatVeritatemDivinam M.actusConfessionis) ∧
  -- q3.a2: Precepts semper vs. ad semper; circumstance l where omission harms God's honor or neighbor's utility; impossibility of denial with salvation
  ((∀ g : GenusPraecepti, M.praeceptumObligatSemper g) ∧
   M.praeceptumObligatAdSemper .negativum ∧
   ¬ M.praeceptumObligatAdSemper .affirmativum ∧
   M.lexDivina.praecipit .negativum ∧
   M.lexDivina.praecipit .affirmativum ∧
   M.estTempusEtLocus M.locusPersecutionisPublicae ∧
   M.omissioDetrahitHonoriVelUtilitati M.locusPersecutionisPublicae ∧
   M.estTempusEtLocus M.locusTranquillusPrivatus ∧
   ¬ M.omissioDetrahitHonoriVelUtilitati M.locusTranquillusPrivatus ∧
   ¬ M.obligatConfessioProLocoEtTempore M.locusTranquillusPrivatus ∧
   (∀ l : U, M.estTempusEtLocus l ∧ M.omissioDetrahitHonoriVelUtilitati l →
      M.ordoModalis.necessariumExSuppositione (M.obligatConfessioProLocoEtTempore l)) ∧
   ¬ M.compatibilisCumSalute M.actusNegationisFidei ∧
   ¬ M.ordoModalis.possibile (M.compatibilisCumSalute M.actusNegationisFidei))

/--
Restrictive first-order `RespondeoBody` across all 22 articles of `ST II-II, qq. 1–3` (*De Fide*),
conjoining the total negatively-guarded 22-article `Option ModusResponsionisFidei` *Disputatio* table,
`ImplicitPremises` (`IP-0011`..`IP-0015`), cross-treatise `ActionCorridor` coupling, and `Q1Doctrina`..`Q3Doctrina`.
-/
def RespondeoBody {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  DisputatioClusterSound M ∧
  ImplicitPremisesSound M ∧
  CorridorFideiSound M ∧
  Q1Doctrina M ∧
  Q2Doctrina M ∧
  Q3Doctrina M

/-! ### Private Projection Helpers -/

private theorem rb_disp {U : Type} {M : II_II_Q01_Q03_DeFideState U} (hB : RespondeoBody M) :
    DisputatioClusterSound M := hB.1

private theorem rb_ip {U : Type} {M : II_II_Q01_Q03_DeFideState U} (hB : RespondeoBody M) :
    ImplicitPremisesSound M := hB.2.1

private theorem rb_corr {U : Type} {M : II_II_Q01_Q03_DeFideState U} (hB : RespondeoBody M) :
    CorridorFideiSound M := hB.2.2.1

private theorem rb_q1 {U : Type} {M : II_II_Q01_Q03_DeFideState U} (hB : RespondeoBody M) :
    Q1Doctrina M := hB.2.2.2.1

private theorem rb_q2 {U : Type} {M : II_II_Q01_Q03_DeFideState U} (hB : RespondeoBody M) :
    Q2Doctrina M := hB.2.2.2.2.1

private theorem rb_q3 {U : Type} {M : II_II_Q01_Q03_DeFideState U} (hB : RespondeoBody M) :
    Q3Doctrina M := hB.2.2.2.2.2

/-! ### Per-Article Adjudicated Theorems (`II-II.q1.a1` through `II-II.q3.a2`) -/

/--
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "VeritasPrima", "RatioFormalis", "ObiectumMateriale", "RevelatioDivina", "InOrdineAdDeum", "Ratio", "Habitus"]
@english_summary "The formal aspect of the object of faith is the First Truth revealed by God (deduced with bridge_ip_0012), while material objects fall under faith via CognitioMedium iff ordered to God. Certifies non-bijective Disputatio topology (3 OBJ, 1 SC, 2 RES; RES_1->OBJ_1, DirectResp:OBJ_2, RES_2->OBJ_3) with explicit = none negative guards."
-/
theorem thm_II_II_q1_a1 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.deusVeritasPrima = .actusPurusDeus ∧
    (∀ r : Ratio, M.estRatioFormalisFidei r ↔ (M.estVeritasPrimaRatio r ∧ M.estRevelataADeoRatio r)) ∧
    M.subestFideiMaterialiter M.deusVeritasPrima ∧
    M.subestFideiMaterialiter M.effectusOrdinatusAdDeum ∧
    ¬ M.subestFideiMaterialiter M.resSaecularisExtraDeum ∧
    M.estRatioFormalisFidei (M.cognitioFidei M.effectusOrdinatusAdDeum).quoIntelligitur ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
     (M.actusCorridor M.actusCredendiFormatus).genus ≠ .actusHominis) ∧
    M.numObjections .q1_a1 = 3 ∧
    M.numSedContra .q1_a1 = 1 ∧
    M.numResponsiones .q1_a1 = 2 ∧
    M.disputatioEdge .q1_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q1_a1 2 3 = some .refutedPremise ∧
    M.directRespondeo .q1_a1 2 = some .directInRespondeo ∧
    M.disputatioEdge .q1_a1 1 2 = none ∧
    M.disputatioEdge .q1_a1 2 2 = none ∧
    M.disputatioEdge .q1_a1 3 1 = none ∧
    (M.q1a1Ledger .obj2).1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq1 := (rb_q1 hB).1
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hQuoEff : M.estRatioFormalisFidei (M.cognitioFidei M.effectusOrdinatusAdDeum).quoIntelligitur :=
    ((hq1.2.2.2.1 M.effectusOrdinatusAdDeum).mp hq1.2.2.2.2.2.1).2.1
  have hNotSaec : ¬ M.subestFideiMaterialiter M.resSaecularisExtraDeum := by
    intro hSub
    rcases ((hq1.2.2.2.1 M.resSaecularisExtraDeum).mp hSub).2.2 with hEq | hOrd
    · exact hq1.2.2.2.2.2.2.2 hEq
    · exact hq1.2.2.2.2.2.2.1 hOrd
  refine ⟨hq1.1, hq1.2.1, hq1.2.2.2.2.1, hq1.2.2.2.2.2.1, hNotSaec, hQuoEff, hBr12,
    hd.1 .q1_a1, hd.2.1 .q1_a1, hd.2.2.1 .q1_a1,
    hd.2.2.2.1 .q1_a1 1 1, hd.2.2.2.1 .q1_a1 2 3, hd.2.2.2.2.1 .q1_a1 2,
    hd.2.2.2.1 .q1_a1 1 2, hd.2.2.2.1 .q1_a1 2 2, hd.2.2.2.1 .q1_a1 3 1, ?_⟩
  rw [hd.2.2.2.2.2.1 .obj2]
  exact disputatioMapQ1A1_non_bijective.1

/--
@provenance st_id="II-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "Res", "Enuntiabile", "Incomplexum", "Complexum", "ActusHumanus", "SecundumQuid"]
@english_summary "Via bridge_ip_0011 (cognitum est in cognoscente per modum cognoscentis), the divine object is simple on the part of the reality believed yet received as a complex proposition on the part of the human intellect, while assent terminates at the reality signified."
-/
theorem thm_II_II_q1_a2 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    (¬ M.complexitasObiecti.simpliciter M.deusVeritasPrima ∧
     M.complexitasObiecti.secundumQuid .exParteIntellectusCognoscentis M.deusVeritasPrima) ∧
    ¬ M.complexitasObiecti.secundumQuid .exParteReiCreditae M.deusVeritasPrima ∧
    M.terminaturAssensusAd M.enuntiabileArticuli M.deusVeritasPrima ∧
    ¬ M.terminaturAssensusAd M.enuntiabileArticuli M.enuntiabileArticuli ∧
    M.disputatioEdge .q1_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q1_a2 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq := (rb_q1 hB).2.1
  have hBr11 := bridge_ip_0011_enuntiabile_et_res_distinguo
    M.ip (M.cognitioFidei M.deusVeritasPrima) M.complexitasObiecti
    .exParteIntellectusCognoscentis hip.1
    (fun _ => by rw [hq.1]; exact ⟨hq.2.1, hq.2.2.2.1⟩)
  rw [hq.1] at hBr11
  exact ⟨hBr11, hq.2.2.1, hq.2.2.2.2.2.1, hq.2.2.2.2.2.2,
    hd.2.2.2.1 .q1_a2 1 1, hd.2.2.2.1 .q1_a2 4 1⟩

/--
@provenance st_id="II-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VeritasPrima", "Falsum", "RatioFormalis", "PerSe", "PerAccidens", "Possibile", "Habitus"]
@english_summary "Via bridge_ip_0012, nothing false can fall per se or possibly under genuine faith specified by First Truth, while accidental falsehood occurs only per accidens in erroneous opinion outside genuine revelation."
-/
theorem thm_II_II_q1_a3 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    (∀ p : U, M.subestFideiModo p .perSe → ¬ M.estEnuntiabileFalsum p) ∧
    ¬ M.ordoModalis.possibile (∃ p : U, M.subestFideiModo p .perSe ∧ M.estEnuntiabileFalsum p) ∧
    ¬ M.subestFideiModo M.enuntiabileFalsumErroneum .perSe ∧
    M.subestFideiModo M.enuntiabileFalsumErroneum .perAccidens ∧
    M.estOpinioErroneaExtraFidem M.enuntiabileFalsumErroneum ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.numObjections .q1_a3 = 4 ∧
    M.disputatioEdge .q1_a3 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q1_a3 5 5 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq := (rb_q1 hB).2.2.1
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hNotPerSe : ¬ M.subestFideiModo M.enuntiabileFalsumErroneum .perSe :=
    fun hPS => hq.1 M.enuntiabileFalsumErroneum hPS hq.2.2.2.1
  exact ⟨hq.1, hq.2.1, hNotPerSe, hq.2.2.2.2.1, hq.2.2.2.2.2, hBr12.1,
    hd.1 .q1_a3, hd.2.2.2.1 .q1_a3 4 4, hd.2.2.2.1 .q1_a3 5 5⟩

/--
@provenance st_id="II-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "Visum", "Assensus", "Voluntas", "StatusViae", "Beatitudo", "Possibile"]
@english_summary "Faith is a deliberate actusHumanus moved by the will in via (deduced via bridge_ip_0012 & bridge_ip_0014); the same object cannot simultaneously or possibly be seen and believed by the same subject, and beatific vision in patria excludes faith."
-/
theorem thm_II_II_q1_a4 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ip.ip_0013_evidensNecessitatAssensum ∧
    M.statusViaeSubiecti M.viatorFidelis ≠ .comprehensorBeatus ∧
    (∀ s x : U, ¬ (M.visumAb s x ∧ M.creditumAb s x)) ∧
    (∀ s x : U, ¬ M.ordoModalis.possibile (M.visumAb s x ∧ M.creditumAb s x)) ∧
    ¬ M.creditumAb M.comprehensorPatriae M.mysteriumSupraRationem ∧
    M.disputatioEdge .q1_a4 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q1_a4 1 2 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq2_3 := (rb_q2 hB).2.2.1
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hq2_3.2.2.1⟩)
  exact ⟨hip.2.2.1, hBr14.1, hq4.2.2.2.2.2.1, hq4.2.2.2.2.2.2.1,
    hq4.2.2.2.2.2.2.2 M.comprehensorPatriae M.mysteriumSupraRationem hq4.2.2.1,
    hd.2.2.2.1 .q1_a4 2 2, hd.2.2.2.1 .q1_a4 1 2⟩

/--
@provenance st_id="II-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scientia", "Fides", "PerSe", "QuoadNos", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Principles per se nota quoad nos are undemonstrated premises (not demonstrable conclusions), and it is modally impossible for one subject simultaneously to hold demonstrative science and faith of the same truth, whereas distinct subjects (s₁ ≠ s₂) may respectively know and believe the same praeambulum."
-/
theorem thm_II_II_q1_a5 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    (M.perSeNotumStatus M.principiumPerSeNotum).quoadNos ∧
    ¬ M.estDemonstrabileRatione M.principiumPerSeNotum ∧
    (∀ p : U, (M.perSeNotumStatus p).quoadNos → ¬ M.estDemonstrabileRatione p) ∧
    (∀ s₁ s₂ x : U, M.scitumAb s₁ x → M.creditumAb s₂ x → s₁ ≠ s₂) ∧
    (∀ s x : U, ¬ M.ordoModalis.possibile (M.scitumAb s x ∧ M.creditumAb s x)) ∧
    (∀ s₁ s₂ x : U, M.scibileEtCredibileDiversis s₁ s₂ x ↔
      (s₁ ≠ s₂ ∧ M.scitumAb s₁ x ∧ M.creditumAb s₂ x)) ∧
    (¬ M.compatibilitasScientiaeQual.simpliciter M.praeambulumDeumEsse ∧
     M.compatibilitasScientiaeQual.secundumQuid .diversaSubiecta M.praeambulumDeumEsse) ∧
    (M.actusCorridor M.actusCredendiFormatus).genus ≠ .actusHominis ∧
    M.disputatioEdge .q1_a5 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q1_a5 4 4 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q1_a5 5 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq5 := (rb_q1 hB).2.2.2.2.1
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hDist := distinguo_simpliciter_secundumQuid
    M.compatibilitasScientiaeQual M.praeambulumDeumEsse .diversaSubiecta
    hq5.2.2.2.2.2.2.2.2.1 hq5.2.2.2.2.2.2.2.2.2.2
  exact ⟨hq5.2.1, hq5.2.2.1 M.principiumPerSeNotum hq5.2.1, hq5.2.2.1,
    hq5.2.2.2.2.2.1, hq5.2.2.2.2.2.2.1, hq5.2.2.2.2.2.2.2.1, hDist, hBr12.2,
    hd.2.2.2.1 .q1_a5 3 3, hd.2.2.2.1 .q1_a5 4 4, hd.2.2.2.1 .q1_a5 5 1⟩

/--
@provenance st_id="II-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "VeritasPrima", "SecundumSe", "QuoadNos", "Simpliciter", "SecundumQuid", "Conveniens", "Possibile"]
@english_summary "Although First Truth is unified in itself (quoadSe, not quoadNos), via bridge_ip_0011 credible truths are fittingly and possibly articulated quoad nos wherever a special difficulty arises for human cognition."
-/
theorem thm_II_II_q1_a6 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens (M.divisibilisInArticulos M.enuntiabileArticuli) ∧
    M.ordoModalis.possibile (M.divisibilisInArticulos M.enuntiabileArticuli) ∧
    (M.perSeNotumStatus M.deusVeritasPrima).quoadSe ∧
    ¬ (M.perSeNotumStatus M.deusVeritasPrima).quoadNos ∧
    (¬ M.distinctioArticulorum.simpliciter M.deusVeritasPrima ∧
     M.distinctioArticulorum.secundumQuid .quoadNosSpecialisDifficultas M.deusVeritasPrima) ∧
    M.disputatioEdge .q1_a6 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q1_a6 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q1_a6 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq2 := (rb_q1 hB).2.1
  have hq6 := (rb_q1 hB).2.2.2.2.2.1
  have hBr11 := bridge_ip_0011_enuntiabile_et_res_distinguo
    M.ip (M.cognitioFidei M.deusVeritasPrima) M.distinctioArticulorum
    .quoadNosSpecialisDifficultas hip.1
    (fun _ => by rw [hq2.1]; exact ⟨hq6.2.2.2.1, hq6.2.2.2.2.2.1⟩)
  rw [hq2.1] at hBr11
  exact ⟨hq6.2.2.1, M.ordoModalis.conv_impl_poss _ hq6.2.2.1, hq6.1, hq6.2.1, hBr11,
    hd.2.2.2.1 .q1_a6 1 1, hd.2.2.2.1 .q1_a6 2 2, hd.2.2.2.1 .q1_a6 4 1⟩

/--
@provenance st_id="II-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Substantia", "Explicatio", "SecundumQuid", "Simpliciter", "Ratio"]
@english_summary "In substance all articles remain invariant and implicitly contained in the primary truths of faith; in explicit unfolding (secundumQuid .quantumAdExplicationem), the articles grow monotonically and strictly across epochs."
-/
theorem thm_II_II_q1_a7 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.contineturInSubstantiaPrimorum M.enuntiabileArticuli ∧
    M.explicatioArticulorum .antePeccatum ≤ M.explicatioArticulorum .postGratiamRevelatam ∧
    M.explicatioArticulorum .antePeccatum < M.explicatioArticulorum .postGratiamRevelatam ∧
    (¬ M.incrementumArticulorum.simpliciter M.symbolumFidei ∧
     M.incrementumArticulorum.secundumQuid .quantumAdExplicationem M.symbolumFidei) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .q1_a7 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q1_a7 5 2 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq6 := (rb_q1 hB).2.2.2.2.2.1
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hLe := Nat.le_trans hq6.2.2.2.2.2.2.2.2.2.2.1 hq6.2.2.2.2.2.2.2.2.2.2.2.1
  have hDist := distinguo_simpliciter_secundumQuid
    M.incrementumArticulorum M.symbolumFidei .quantumAdExplicationem
    hq6.2.2.2.2.2.2.2.1 hq6.2.2.2.2.2.2.2.2.2.1
  exact ⟨hq6.2.2.2.2.2.2.1, hLe, hq6.2.2.2.2.2.2.2.2.2.2.2.2, hDist, hBr12.1,
    hd.2.2.2.1 .q1_a7 2 2, hd.2.2.2.1 .q1_a7 5 2⟩

/--
@provenance st_id="II-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Divinitas", "HumanitasChristi", "Beatitudo", "PersonaDivina", "Conveniens", "Possibile"]
@english_summary "Ordered to eternal beatitude, the articles of the Creed are fittingly and possibly enumerated as fourteen (seven on the majesty of the Godhead involving Father, Son, and Holy Spirit, and seven on Christ's humanity)."
-/
theorem thm_II_II_q1_a8 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ordinaturAdBeatitudinem M.symbolumFidei ∧
    M.numArticuliPartis .maiestasDivinitatis + M.numArticuliPartis .mysteriumHumanitatisChristi = 14 ∧
    M.numArticuliTotales M.symbolumFidei = 14 ∧
    M.ordoModalis.possibile
      (M.numArticuliPartis .maiestasDivinitatis = 7 ∧
       M.numArticuliPartis .mysteriumHumanitatisChristi = 7 ∧
       M.numArticuliTotales M.symbolumFidei = 14) ∧
    (M.articulusImplicatPersonam M.symbolumFidei .pater ∧
     M.articulusImplicatPersonam M.symbolumFidei .filius ∧
     M.articulusImplicatPersonam M.symbolumFidei .spiritusSanctus) ∧
    M.statusViaeSubiecti M.viatorFidelis ≠ .comprehensorBeatus ∧
    M.numObjections .q1_a8 = 6 ∧
    M.disputatioEdge .q1_a8 6 6 = some .refutedPremise ∧
    M.disputatioEdge .q1_a8 7 7 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq8 := (rb_q1 hB).2.2.2.2.2.2
  have hq2_3 := (rb_q2 hB).2.2.1
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hq2_3.2.2.1⟩)
  have h7d := hq8.2.1
  have h7h := hq8.2.2.1
  have hTot := hq8.2.2.2.1
  have hTrin := hq8.2.2.2.2.2.1
  refine ⟨hq8.1, by omega, by omega,
    M.ordoModalis.conv_impl_poss _ hq8.2.2.2.2.1,
    ⟨hTrin .pater, hTrin .filius, hTrin .spiritusSanctus⟩, hBr14.1,
    hd.1 .q1_a8, hd.2.2.2.1 .q1_a8 6 6, hd.2.2.2.1 .q1_a8 7 7⟩

/--
@provenance st_id="II-II.q1.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "ArticulusFidei", "Conveniens", "Possibile", "BonumCommune", "Substantia"]
@english_summary "Gathering the articles of faith into a public Symbol is fitting and possible as a compendium of unity against errors while preserving the invariant substance of faith."
-/
theorem thm_II_II_q1_a9 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens (M.estCompendiumRegulaeFidei M.symbolumFidei) ∧
    M.ordoModalis.possibile (M.estCompendiumRegulaeFidei M.symbolumFidei) ∧
    M.servatSubstantiamFidei M.symbolumFidei ∧
    (¬ M.complexitasObiecti.simpliciter M.deusVeritasPrima ∧
     M.complexitasObiecti.secundumQuid .exParteIntellectusCognoscentis M.deusVeritasPrima) ∧
    M.numObjections .q1_a9 = 6 ∧
    M.disputatioEdge .q1_a9 5 5 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q1_a9 7 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq2 := (rb_q1 hB).2.1
  have hq8 := (rb_q1 hB).2.2.2.2.2.2
  have hBr11 := bridge_ip_0011_enuntiabile_et_res_distinguo
    M.ip (M.cognitioFidei M.deusVeritasPrima) M.complexitasObiecti
    .exParteIntellectusCognoscentis hip.1
    (fun _ => by rw [hq2.1]; exact ⟨hq2.2.1, hq2.2.2.2.1⟩)
  rw [hq2.1] at hBr11
  have hConv := hq8.2.2.2.2.2.2.1
  exact ⟨hConv, M.ordoModalis.conv_impl_poss _ hConv, hq8.2.2.2.2.2.2.2.1, hBr11,
    hd.1 .q1_a9, hd.2.2.2.1 .q1_a9 5 5, hd.2.2.2.1 .q1_a9 7 1⟩

/--
@provenance st_id="II-II.q1.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "SummusPontifex", "Determinatio", "BonumCommune", "Substantia", "Ratio"]
@english_summary "Publishing an authoritative edition of the Symbol against rising errors belongs iff universal ecclesial authority is held (specifically by the Sovereign Pontiff), preserving the substance of faith unchanged."
-/
theorem thm_II_II_q1_a10 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    (∀ x : U, M.habetPotestatemEdendiSymbolum x ↔ M.habetAuctoritatemUniversalem x) ∧
    M.habetPotestatemEdendiSymbolum M.summusPontifex ∧
    M.servatSubstantiamFidei M.symbolumFidei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .q1_a10 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q1_a10 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq8 := (rb_q1 hB).2.2.2.2.2.2
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hIff := hq8.2.2.2.2.2.2.2.2.2
  have hSP := hq8.2.2.2.2.2.2.2.2.1
  exact ⟨hIff, (hIff M.summusPontifex).mpr hSP, hq8.2.2.2.2.2.2.2.1, hBr12.1,
    hd.2.2.2.1 .q1_a10 3 3, hd.2.2.2.1 .q1_a10 4 1⟩

/--
@provenance st_id="II-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Credere", "Cogitatio", "Assensus", "Dubitatio", "Opinio", "Scientia", "Ratio"]
@english_summary "To believe is cum assensione cogitare: among all seven intellectual modes, faith alone combines inquisitive cogitation with firm assent without evident sight, moved by command of the will as a deliberate actusHumanus (via bridge_ip_0012)."
-/
theorem thm_II_II_q2_a1 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ip.ip_0013_evidensNecessitatAssensum ∧
    M.moveturAbImperioVoluntatis M.actusCredendiFormatus ∧
    ¬ M.moveturAbObiectoViso .fides ∧
    (M.actusCorridor M.actusCredendiFormatus).genus ≠ .actusHominis ∧
    (∀ m : ModusActusIntellectus,
      (M.habetCogitationemInquisitivam m ∧ M.habetAssensumFirmum m) ↔ m = .fides) ∧
    M.disputatioEdge .q2_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q2_a1 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  rcases (rb_q2 hB).1 with
    ⟨_, hDubA, _, _, hSusA, _, _, hOpiA, _, hIntC, _, _, hSciC, _, _, hVisC, _, _, hFidC, hFidA, hFidNV, hWill⟩
  refine ⟨hip.2.2.1, hWill, hFidNV, hBr12.2, ?_,
    hd.2.2.2.1 .q2_a1 2 2, hd.2.2.2.1 .q2_a1 4 1⟩
  intro m
  cases m
  · exact ⟨fun ⟨hc, _⟩ => False.elim (hIntC hc), fun h => by cases h⟩
  · exact ⟨fun ⟨hc, _⟩ => False.elim (hSciC hc), fun h => by cases h⟩
  · exact ⟨fun ⟨hc, _⟩ => False.elim (hVisC hc), fun h => by cases h⟩
  · exact ⟨fun ⟨_, ha⟩ => False.elim (hDubA ha), fun h => by cases h⟩
  · exact ⟨fun ⟨_, ha⟩ => False.elim (hSusA ha), fun h => by cases h⟩
  · exact ⟨fun ⟨_, ha⟩ => False.elim (hOpiA ha), fun h => by cases h⟩
  · exact ⟨fun _ => rfl, fun _ => ⟨hFidC, hFidA⟩⟩

/--
@provenance st_id="II-II.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CredereDeo", "CredereDeum", "CredereInDeum", "IdemRe", "DifferensRatione", "Habitus", "RatioFormalis"]
@english_summary "Credere Deo (formal motive), credere Deum (material object), and credere in Deum (end moving the will) are really identical yet conceptually distinct aspects of one act and habit of faith (deduced with bridge_ip_0012). Certifies non-bijective Disputatio topology (4 OBJ, 1 SC, 3 RES; DirectResp:OBJ_2) with explicit = none negative guards."
-/
theorem thm_II_II_q2_a2 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.unusActusEtHabitusFidei M.actusCredendiFormatus ∧
    (∀ r₁ r₂ : RelatioActusFidei,
      M.distinctioTriplexActus.idemRe r₁ r₂ ∧
      (r₁ ≠ r₂ → M.distinctioTriplexActus.differensRatione r₁ r₂)) ∧
    M.aspectusActusFidei M.actusCredendiFormatus .credereDeo ∧
    M.aspectusActusFidei M.actusCredendiFormatus .credereDeum ∧
    M.aspectusActusFidei M.actusCredendiFormatus .credereInDeum ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.numObjections .q2_a2 = 4 ∧
    M.numResponsiones .q2_a2 = 3 ∧
    M.disputatioEdge .q2_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q2_a2 2 3 = some .refutedPremise ∧
    M.disputatioEdge .q2_a2 3 4 = some .refutedPremise ∧
    M.directRespondeo .q2_a2 2 = some .directInRespondeo ∧
    M.disputatioEdge .q2_a2 2 2 = none ∧
    M.disputatioEdge .q2_a2 4 4 = none ∧
    (M.q2a2Ledger .obj2).1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq := (rb_q2 hB).2.1
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hAsp := hq.2.2.2.1 M.actusCredendiFormatus hq.1
  refine ⟨hq.1, fun r₁ r₂ => ⟨hq.2.1 r₁ r₂, hq.2.2.1 r₁ r₂⟩,
    hAsp.1.mpr hq.2.2.2.2.1, hAsp.2.1.mpr hq.2.2.2.2.2.1, hAsp.2.2.mpr hq.2.2.2.2.2.2,
    hBr12.1, hd.1 .q2_a2, hd.2.2.1 .q2_a2,
    hd.2.2.2.1 .q2_a2 1 1, hd.2.2.2.1 .q2_a2 2 3, hd.2.2.2.1 .q2_a2 3 4,
    hd.2.2.2.2.1 .q2_a2 2, hd.2.2.2.1 .q2_a2 2 2, hd.2.2.2.1 .q2_a2 4 4, ?_⟩
  rw [hd.2.2.2.2.2.2 .obj2]
  exact disputatioMapQ2A2_non_bijective.1

/--
@provenance st_id="II-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Beatitudo", "Ratio", "NecessariumExSuppositione", "NecessariumAbsolute", "Possibile"]
@english_summary "Because human rational nature is subordinated to supernatural beatitude exceeding natural power (bridge_ip_0014), believing mysteries above natural reason is suppositionally (and possibly, not absolutely) necessary for salvation in via."
-/
theorem thm_II_II_q2_a3 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.subordinaturBeatitudiniSupernaturali M.viatorFidelis ∧
    M.participatScientiamDivinam M.viatorFidelis ∧
    M.statusViaeSubiecti M.viatorFidelis ≠ .comprehensorBeatus ∧
    M.ordoModalis.necessariumExSuppositione (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) ∧
    M.ordoModalis.possibile (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) ∧
    M.disputatioEdge .q2_a3 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q2_a3 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq := (rb_q2 hB).2.2.1
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hq.2.2.1⟩)
  exact ⟨hq.1, hq.2.1 hip.2.2.2.1, hBr14.1, hq.2.2.1, hq.2.2.2.1, hBr14.2,
    hd.2.2.2.1 .q2_a3 3 3, hd.2.2.2.1 .q2_a3 4 1⟩

/--
@provenance st_id="II-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "NecessariumExSuppositione", "Possibile", "BonumCommune", "Simpliciter"]
@english_summary "Via bridge_ip_0014, believing even rationally demonstrable praeambula fidei is suppositionally necessary for salvation: left to unaided reason, knowledge of God would reach only a few, after a long time, and mixed with error, whereas faith confers it citius, communius, and certius."
-/
theorem thm_II_II_q2_a4 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ordoModalis.necessariumExSuppositione (M.necessariumCredereAdSalutem M.praeambulumDeumEsse) ∧
    M.ordoModalis.possibile (M.necessariumCredereAdSalutem M.praeambulumDeumEsse) ∧
    (M.confertRationePraeambuli M.praeambulumDeumEsse .citius ∧
     M.confertRationePraeambuli M.praeambulumDeumEsse .communius ∧
     M.confertRationePraeambuli M.praeambulumDeumEsse .certius) ∧
    (M.cognosciturAPaucis M.praeambulumDeumEsse ∧
     M.cognosciturPostLongumTempus M.praeambulumDeumEsse ∧
     M.cognosciturCumAdmixtioneErroris M.praeambulumDeumEsse) ∧
    M.disputatioEdge .q2_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q2_a4 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq5 := (rb_q1 hB).2.2.2.2.1
  have hq := (rb_q2 hB).2.2.1
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (M.necessariumCredereAdSalutem M.praeambulumDeumEsse) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hq.2.2.2.2.1⟩)
  have hConf := hq.2.2.2.2.2.1
  have hInc := hq.2.2.2.2.2.2.2 M.praeambulumDeumEsse hq5.2.2.2.1 hq.2.2.2.2.2.2.1
  exact ⟨hq.2.2.2.2.1, hBr14.2, ⟨hConf .citius, hConf .communius, hConf .certius⟩, hInc,
    hd.2.2.2.1 .q2_a4 1 1, hd.2.2.2.1 .q2_a4 4 1⟩

/--
@provenance st_id="II-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Fides", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Under genuine divine law (estLexVera), primary credible truths bind explicitly by necessity of means, whereas secondary truths contained in primary principles need not be held explicitly simpliciter, sufficing implicitly in readiness of mind."
-/
theorem thm_II_II_q2_a5 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    estLexVera M.lexDivina ∧
    M.teneturCredereQual.simpliciter M.mysteriumSupraRationem ∧
    M.contineturInSubstantiaPrimorum M.articulusSecundarius ∧
    (¬ M.teneturCredereQual.simpliciter M.articulusSecundarius ∧
     M.teneturCredereQual.secundumQuid .secundariaCredibiliaInPraeparationeAnimi M.articulusSecundarius) ∧
    (M.actusCorridor M.actusCredendiFormatus).genus ≠ .actusHominis ∧
    M.disputatioEdge .q2_a5 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q2_a5 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q2_a5 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq := (rb_q2 hB).2.2.2.1
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hDist := distinguo_simpliciter_secundumQuid
    M.teneturCredereQual M.articulusSecundarius .secundariaCredibiliaInPraeparationeAnimi
    hq.2.2.2.1 hq.2.2.2.2.1
  exact ⟨hq.1, hq.2.1, hq.2.2.2.2.2.1, hDist, hBr12.2,
    hd.2.2.2.1 .q2_a5 2 2, hd.2.2.2.1 .q2_a5 3 3, hd.2.2.2.1 .q2_a5 4 1⟩

/--
@provenance st_id="II-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "BonumCommune", "SecundumQuid"]
@english_summary "Via bridge_ip_0014, hierarchical subordination requires that teachers (maiores) hold the office of instruction and a strictly greater measure of explicit faith than the simple faithful (minores)."
-/
theorem thm_II_II_q2_a6 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.habetOfficiumDocendi .maiorPraelatus ∧
    ¬ M.habetOfficiumDocendi .minorSimplex ∧
    M.subordinaturInFideMaiorum .minorSimplex ∧
    M.mensuraExplicationis .minorSimplex < M.mensuraExplicationis .maiorPraelatus ∧
    M.mensuraExplicationis .minorSimplex ≠ M.mensuraExplicationis .maiorPraelatus ∧
    M.statusViaeSubiecti M.viatorFidelis ≠ .comprehensorBeatus ∧
    M.disputatioEdge .q2_a6 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q2_a6 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq2_3 := (rb_q2 hB).2.2.1
  have hq := (rb_q2 hB).2.2.2.1
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (M.necessariumCredereAdSalutem M.mysteriumSupraRationem) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hq2_3.2.2.1⟩)
  have hLt := hq.2.2.2.2.2.2.2.2.2
  exact ⟨hq.2.2.2.2.2.2.1, hq.2.2.2.2.2.2.2.1, hq.2.2.2.2.2.2.2.2.1, hLt, Nat.ne_of_lt hLt,
    hBr14.1, hd.2.2.2.1 .q2_a6 3 3, hd.2.2.2.1 .q2_a6 4 1⟩

/--
@provenance st_id="II-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "NecessariumExSuppositione", "Possibile", "SecundumQuid"]
@english_summary "Via bridge_ip_0014, after revealed grace explicit faith in the mystery of Christ is suppositionally (and possibly) necessary for all degrees of believers, whereas before Christ explicit obligation bound the maiores while implicit faith sufficed for the minores."
-/
theorem thm_II_II_q2_a7 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ordoModalis.necessariumExSuppositione
      (∀ g : GradusFidelis, M.teneturExpliciteChristum .postGratiamRevelatam g) ∧
    M.ordoModalis.possibile
      (∀ g : GradusFidelis, M.teneturExpliciteChristum .postGratiamRevelatam g) ∧
    (∀ g : GradusFidelis,
      M.teneturExpliciteChristum .postPeccatumAnteChristum g ↔ g = .maiorPraelatus) ∧
    M.disputatioEdge .q2_a7 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q2_a7 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq := (rb_q2 hB).2.2.2.2.1
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (∀ g : GradusFidelis, M.teneturExpliciteChristum .postGratiamRevelatam g) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hq.1⟩)
  refine ⟨hq.1, hBr14.2, ?_, hd.2.2.2.1 .q2_a7 2 2, hd.2.2.2.1 .q2_a7 4 1⟩
  intro g
  cases g
  · exact ⟨fun _ => rfl, fun _ => hq.2.1⟩
  · exact ⟨fun h => False.elim (hq.2.2.1 h), fun h => by cases h⟩

/--
@provenance st_id="II-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "Fides", "NecessariumExSuppositione", "Possibile", "SecundumQuid"]
@english_summary "Explicit belief in Christ without the Trinity is modally impossible; hence via bridge_ip_0014 explicit Trinitarian faith (Father, Son, Holy Spirit) is suppositionally necessary for all after revealed grace and bound the maiores explicitly before Christ."
-/
theorem thm_II_II_q2_a8 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    (M.articulusImplicatPersonam M.mysteriumSupraRationem .pater ∧
     M.articulusImplicatPersonam M.mysteriumSupraRationem .filius ∧
     M.articulusImplicatPersonam M.mysteriumSupraRationem .spiritusSanctus) ∧
    (∀ x : U, ¬ M.ordoModalis.possibile (M.explicitaChristiSineTrinitate x)) ∧
    M.ordoModalis.necessariumExSuppositione
      (∀ g : GradusFidelis, M.teneturExpliciteTrinitatem .postGratiamRevelatam g) ∧
    M.ordoModalis.possibile
      (∀ g : GradusFidelis, M.teneturExpliciteTrinitatem .postGratiamRevelatam g) ∧
    (∀ g : GradusFidelis,
      M.teneturExpliciteTrinitatem .postPeccatumAnteChristum g ↔ g = .maiorPraelatus) ∧
    M.disputatioEdge .q2_a8 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q2_a8 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq := (rb_q2 hB).2.2.2.2.1
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (∀ g : GradusFidelis, M.teneturExpliciteTrinitatem .postGratiamRevelatam g) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hq.2.2.2.2.2.1⟩)
  have hTrin := hq.2.2.2.1
  refine ⟨⟨hTrin .pater, hTrin .filius, hTrin .spiritusSanctus⟩, hq.2.2.2.2.1,
    hq.2.2.2.2.2.1, hBr14.2, ?_, hd.2.2.2.1 .q2_a8 1 1, hd.2.2.2.1 .q2_a8 4 1⟩
  intro g
  cases g
  · exact ⟨fun _ => rfl, fun _ => hq.2.2.2.2.2.2.1⟩
  · exact ⟨fun h => False.elim (hq.2.2.2.2.2.2.2 h), fun h => by cases h⟩

/--
@provenance st_id="II-II.q2.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Habitus", "Fides", "FidesInformis", "Caritas", "Virtus", "Beatitudo"]
@english_summary "Believing is a deliberate actusHumanus (deduced ≠ actusHominis via bridge_ip_0012); in HabitusCorridorSpec, charity-informed faith satisfies estVirtusPerfectaSimpliciter and elicits an estActusBonusSimpliciter meritorious act, whereas infused unformed faith (fidesInformis) lacks charity (¬ estVirtusPerfectaSimpliciter, non-meritorious) while also being non-acquired (¬ estVirtusImperfectaSecundumQuid)."
-/
theorem thm_II_II_q2_a9 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    (M.actusCorridor M.actusCredendiFormatus).genus = .actusHumanus ∧
    (M.actusCorridor M.actusCredendiFormatus).genus ≠ .actusHominis ∧
    estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFideiFormatae) ∧
    ¬ estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFideiInformis) ∧
    ¬ estVirtusImperfectaSecundumQuid (M.habitusCorridor M.habitusFideiInformis) ∧
    estActusBonusSimpliciter (M.actusCorridor M.actusCredendiFormatus) ∧
    M.estActusMeritorius M.actusCredendiFormatus ∧
    ¬ M.estActusMeritorius M.actusCredendiInformis ∧
    ¬ M.estActusMeritorius M.actusSineLiberoArbitrio ∧
    M.disputatioEdge .q2_a9 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q2_a9 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq := (rb_q2 hB).2.2.2.2.2
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hPerf : estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFideiFormatae) :=
    ⟨hcorr.1.2.2.2.1, hcorr.1.2.2.2.2.1⟩
  have hNotPerfInf : ¬ estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFideiInformis) := by
    intro hP
    have hC := hP.1
    rw [hcorr.1.2.2.2.2.2.2.2.2] at hC
    cases hC
  have hNotAcqImp : ¬ estVirtusImperfectaSecundumQuid (M.habitusCorridor M.habitusFideiInformis) := by
    intro hI
    have hO := hI.1
    rw [hcorr.1.2.2.2.2.2.2.2.1] at hO
    cases hO
  have hBon : estActusBonusSimpliciter (M.actusCorridor M.actusCredendiFormatus) := by
    rcases hcorr.2 with ⟨hCG, _, _, hCO, hCC, hCF, hCCon, hCSeq, _⟩
    refine ⟨hCG, ?_, ?_, hCF, hCSeq, Or.inl hCCon⟩
    · rw [hCO]; decide
    · rw [hCC]; decide
  exact ⟨hcorr.2.1, hBr12.2, hPerf, hNotPerfInf, hNotAcqImp, hBon,
    hq.2.2.2.2.1, hq.2.2.2.2.2.1, hq.2.2.2.2.2.2.1,
    hd.2.2.2.1 .q2_a9 3 3, hd.2.2.2.1 .q2_a9 4 1⟩

/--
@provenance st_id="II-II.q2.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Fides", "Voluntas", "SecundumQuid"]
@english_summary "Human reason preceding assent diminishes merit iff accompanied by volitional refusal to believe without human proof (refutatCredereSineRatione), whereas consequent reason never diminishes merit and increases merit iff sought out of love for the believed truth (inquirereExAmoreVeritatis)."
-/
theorem thm_II_II_q2_a10 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    (∀ r : U, M.ordoRationisHumanae r = .praecedensAssensum →
      (M.diminuitMeritumFidei r ↔ M.refutatCredereSineRatione r)) ∧
    (∀ r : U, M.ordoRationisHumanae r = .consequensAssensum →
      (¬ M.diminuitMeritumFidei r ∧ (M.augetMeritumFidei r ↔ M.inquirereExAmoreVeritatis r))) ∧
    M.diminuitMeritumFidei M.ratioHumanaPraecedensRefutans ∧
    ¬ M.diminuitMeritumFidei M.ratioHumanaConsequensAmans ∧
    M.augetMeritumFidei M.ratioHumanaConsequensAmans ∧
    (M.actusCorridor M.actusCredendiFormatus).genus ≠ .actusHominis ∧
    M.disputatioEdge .q2_a10 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q2_a10 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq := (rb_q2 hB).2.2.2.2.2
  have hBr12 := bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    M.ip .perSe (M.actusCorridor M.actusCredendiFormatus).genus hip.2.1
    (fun _ => ⟨rfl, hcorr.2.1⟩)
  have hPraecLaw := hq.2.2.2.2.2.2.2.2.2.2.2.1
  have hConsLaw := hq.2.2.2.2.2.2.2.2.2.2.2.2
  have hDimP := (hPraecLaw M.ratioHumanaPraecedensRefutans hq.2.2.2.2.2.2.2.1).mpr hq.2.2.2.2.2.2.2.2.1
  have hConsInst := hConsLaw M.ratioHumanaConsequensAmans hq.2.2.2.2.2.2.2.2.2.1
  exact ⟨hPraecLaw, hConsLaw, hDimP, hConsInst.1, hConsInst.2.mpr hq.2.2.2.2.2.2.2.2.2.2.1,
    hBr12.2, hd.2.2.2.1 .q2_a10 2 2, hd.2.2.2.1 .q2_a10 4 1⟩

/--
@provenance st_id="II-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ConfessioFidei", "ActusHumanus", "Fides", "Simpliciter", "SecundumQuid", "VeritasPrima"]
@english_summary "Because outward actions belong to the virtue to whose end they are ordered (IP-0015), exterior confession of faith manifesting divine truth is an upright actusHumanus (estActusBonusSimpliciter in ActusCorridorSpec), distinguished via bridge_ip_0011 from interior credere."
-/
theorem thm_II_II_q3_a1 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    M.ip.ip_0015_actusExteriorEtPraeceptumAffirmativum ∧
    estActusBonusSimpliciter (M.actusCorridor M.actusConfessionis) ∧
    M.manifestatVeritatemDivinam M.actusConfessionis ∧
    (¬ M.confessioQual.simpliciter M.actusConfessionis ∧
     M.confessioQual.secundumQuid .actusExteriorConfessio M.actusConfessionis) ∧
    M.disputatioEdge .q3_a1 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q3_a1 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq3_1 := (rb_q3 hB).1
  have hBr11 := bridge_ip_0011_enuntiabile_et_res_distinguo
    M.ip (M.cognitioFidei M.actusConfessionis) M.confessioQual
    .actusExteriorConfessio hip.1
    (fun _ => by rw [hq3_1.1]; exact ⟨hq3_1.2.1, hq3_1.2.2.2.1⟩)
  rw [hq3_1.1] at hBr11
  have hBonConf : estActusBonusSimpliciter (M.actusCorridor M.actusConfessionis) := by
    rcases hcorr.2 with ⟨_, _, _, _, _, _, _, _, _, hConfG, _, _, hConfO, hConfC, hConfF, hConfCon, hConfSeq, _⟩
    refine ⟨hConfG, ?_, ?_, hConfF, hConfSeq, Or.inl hConfCon⟩
    · rw [hConfO]; decide
    · rw [hConfC]; decide
  exact ⟨hip.2.2.2.2, hBonConf, hq3_1.2.2.2.2, hBr11,
    hd.2.2.2.1 .q3_a1 2 2, hd.2.2.2.1 .q3_a1 4 1⟩

/--
@provenance st_id="II-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ConfessioFidei", "LexDivina", "BonumCommune", "NecessariumExSuppositione", "Possibile", "SecundumQuid"]
@english_summary "Under genuine divine law (estLexVera), negative and affirmative precepts bind semper, yet only the negative precept forbidding denial binds ad semper: ActionCorridor.malum_ex_obiecto_non_excusatur_fine proves exterior denial of faith is estActusMalusSimpliciter even for a good end (escaping temporal peril), while affirmative confession binds pro loco et tempore when omission harms God's honor or neighbor's utility (bridge_ip_0014)."
-/
theorem thm_II_II_q3_a2 {U : Type} (M : II_II_Q01_Q03_DeFideState U) (hB : RespondeoBody M) :
    estLexVera M.lexDivina ∧
    (∀ g : GenusPraecepti, M.praeceptumObligatSemper g) ∧
    (∀ g : GenusPraecepti, M.praeceptumObligatAdSemper g ↔ g = .negativum) ∧
    (estActusMalusSimpliciter (M.actusCorridor M.actusNegationisFidei) ∧
     ¬ estActusBonusSimpliciter (M.actusCorridor M.actusNegationisFidei)) ∧
    ¬ M.ordoModalis.possibile (M.compatibilisCumSalute M.actusNegationisFidei) ∧
    M.ordoModalis.necessariumExSuppositione
      (M.obligatConfessioProLocoEtTempore M.locusPersecutionisPublicae) ∧
    M.ordoModalis.possibile
      (M.obligatConfessioProLocoEtTempore M.locusPersecutionisPublicae) ∧
    ¬ M.obligatConfessioProLocoEtTempore M.locusTranquillusPrivatus ∧
    (M.lexDivina.praecipit .negativum ∧ M.lexDivina.praecipit .affirmativum) ∧
    M.disputatioEdge .q3_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q3_a2 4 1 = none := by
  have hd := rb_disp hB
  have hip := rb_ip hB
  have hcorr := rb_corr hB
  have hq4 := (rb_q1 hB).2.2.2.1
  have hq2_5 := (rb_q2 hB).2.2.2.1
  have hq3_2 := (rb_q3 hB).2
  rcases hcorr.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNegG, _, _, hNegO, _⟩
  have hMalNeg := malum_ex_obiecto_non_excusatur_fine
    (M.actusCorridor M.actusNegationisFidei) hNegG hNegO
  have hSuppConf := hq3_2.2.2.2.2.2.2.2.2.2.2.1 M.locusPersecutionisPublicae
    ⟨hq3_2.2.2.2.2.2.1, hq3_2.2.2.2.2.2.2.1⟩
  have hBr14 := bridge_ip_0014_fides_necessitas_suppositionis
    M.ip M.ordoModalis (M.statusViaeSubiecti M.viatorFidelis)
    (M.obligatConfessioProLocoEtTempore M.locusPersecutionisPublicae) hip.2.2.2.1
    (fun _ => ⟨hq4.1, hSuppConf⟩)
  refine ⟨hq2_5.1, hq3_2.1, ?_, hMalNeg, hq3_2.2.2.2.2.2.2.2.2.2.2.2.2,
    hSuppConf, hBr14.2, hq3_2.2.2.2.2.2.2.2.2.2.1,
    ⟨hq3_2.2.2.2.1, hq3_2.2.2.2.2.1⟩,
    hd.2.2.2.1 .q3_a2 3 3, hd.2.2.2.1 .q3_a2 4 1⟩
  intro g
  cases g
  · exact ⟨fun _ => rfl, fun _ => hq3_2.2.1⟩
  · exact ⟨fun h => False.elim (hq3_2.2.2.1 h), fun h => by cases h⟩

end FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide
