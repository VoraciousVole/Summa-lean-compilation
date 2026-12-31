import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Trinity
import FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide

/-!
Adjudicated formalization for `II_II_Q01_Q03_DeFide` (`ST II-II, qq. 1–3`, *De Fide*,
22 articles, register `S3_ACTION_LAW_VIRTUE`, authorship `AUTHENTIC_ST`).

Reconciles the independent BlindA and BlindB specifications over an open, mutable
state record (`II_II_Q01_Q03_DeFideState`) embedding the explicit implicit-premise
bundle (`ImplicitPremisesII_II_Q01_Q03_DeFide`, `IP-0011` through `IP-0015`), a
restrictive `RespondeoBody` conjunction, and 22 proven per-article theorems including
explicit non-bijective Disputatio soundness for `II-II.q1.a1` and `II-II.q2.a2`.
-/
namespace FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide

/-! ### Disputatio topology and non-bijective reply encodings -/

/-- Structural mode by which Aquinas responds to a Disputatio objection. -/
inductive StatusDisputatioResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Single edge in a many-to-many Disputatio map between objections and replies. -/
structure DisputatioLink where
  objIndex : Nat
  resIndex : Option Nat
  modus    : StatusDisputatioResponsionis
  deriving DecidableEq, Repr

/-- Structural descriptor for a Summa article's Disputatio objection-reply topology. -/
structure DisputatioForma where
  stId          : String
  numObj        : Nat
  numSc         : Nat
  numRes        : Nat
  links         : List DisputatioLink
  directRespObj : List Nat
  deriving DecidableEq, Repr

/-- Predicate characterizing non-bijective Disputatio articles (objection answered directly in `respondeo`). -/
def DisputatioForma.isNonBijective (d : DisputatioForma) : Prop :=
  d.numObj ≠ d.numRes ∨ d.directRespObj ≠ []

/-- Non-bijective Disputatio topology for `II-II.q1.a1`: 3 OBJ, 1 SC, 2 RES; `OBJ_2` answered directly in `respondeo`. -/
def disputatio_II_II_q1_a1 : DisputatioForma :=
  { stId := "II-II.q1.a1"
    numObj := 3
    numSc := 1
    numRes := 2
    links :=
      [ { objIndex := 1, resIndex := some 1, modus := .refutedPremise }
      , { objIndex := 2, resIndex := none,   modus := .directRespondeo }
      , { objIndex := 3, resIndex := some 2, modus := .refutedPremise } ]
    directRespObj := [2] }

/-- Objections of `II-II.q1.a1` (`3 OBJ, 1 SC, 2 RES, DirectResp:OBJ_2`). -/
inductive ObjQ1A1 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Explicit `ad` replies of `II-II.q1.a1`. -/
inductive ResQ1A1 where
  | res1
  | res2
  deriving DecidableEq, Repr

/-- Explicit partial reply-to-objection mapping for `II-II.q1.a1`: `RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`. -/
def mapResQ1A1 : ResQ1A1 → ObjQ1A1
  | .res1 => .obj1
  | .res2 => .obj3

/-- Resolution status of each explicit `ad` reply in `II-II.q1.a1`. -/
def statusResQ1A1 : ResQ1A1 → StatusDisputatioResponsionis
  | .res1 => .refutedPremise
  | .res2 => .refutedPremise

/-- Objection resolved directly in the `respondeo` of `II-II.q1.a1` (`DirectResp:OBJ_2`). -/
def directRespQ1A1 (o : ObjQ1A1) : Prop :=
  o = .obj2

/-- Soundness predicate for the non-bijective Disputatio graph of `II-II.q1.a1`. -/
def nonBijectivaQ1A1 : Prop :=
  disputatio_II_II_q1_a1.numObj = 3 ∧
  disputatio_II_II_q1_a1.numSc = 1 ∧
  disputatio_II_II_q1_a1.numRes = 2 ∧
  disputatio_II_II_q1_a1.isNonBijective ∧
  (∀ r₁ r₂ : ResQ1A1, mapResQ1A1 r₁ = mapResQ1A1 r₂ → r₁ = r₂) ∧
  (mapResQ1A1 .res1 = .obj1 ∧ statusResQ1A1 .res1 = .refutedPremise) ∧
  (mapResQ1A1 .res2 = .obj3 ∧ statusResQ1A1 .res2 = .refutedPremise) ∧
  (∃ o : ObjQ1A1, directRespQ1A1 o ∧ ∀ r : ResQ1A1, mapResQ1A1 r ≠ o)

/-- Non-bijective Disputatio topology for `II-II.q2.a2`: 4 OBJ, 1 SC, 3 RES; `OBJ_2` answered directly in `respondeo`. -/
def disputatio_II_II_q2_a2 : DisputatioForma :=
  { stId := "II-II.q2.a2"
    numObj := 4
    numSc := 1
    numRes := 3
    links :=
      [ { objIndex := 1, resIndex := some 1, modus := .refutedPremise }
      , { objIndex := 2, resIndex := none,   modus := .directRespondeo }
      , { objIndex := 3, resIndex := some 2, modus := .refutedPremise }
      , { objIndex := 4, resIndex := some 3, modus := .refutedPremise } ]
    directRespObj := [2] }

/-- Objections of `II-II.q2.a2` (`4 OBJ, 1 SC, 3 RES, DirectResp:OBJ_2`). -/
inductive ObjQ2A2 where
  | obj1
  | obj2
  | obj3
  | obj4
  deriving DecidableEq, Repr

/-- Explicit `ad` replies of `II-II.q2.a2`. -/
inductive ResQ2A2 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Explicit partial reply-to-objection mapping for `II-II.q2.a2`: `RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`, `RES_3 -> OBJ_4`. -/
def mapResQ2A2 : ResQ2A2 → ObjQ2A2
  | .res1 => .obj1
  | .res2 => .obj3
  | .res3 => .obj4

/-- Resolution status of each explicit `ad` reply in `II-II.q2.a2`. -/
def statusResQ2A2 : ResQ2A2 → StatusDisputatioResponsionis
  | .res1 => .refutedPremise
  | .res2 => .refutedPremise
  | .res3 => .refutedPremise

/-- Objection resolved directly in the `respondeo` of `II-II.q2.a2` (`DirectResp:OBJ_2`). -/
def directRespQ2A2 (o : ObjQ2A2) : Prop :=
  o = .obj2

/-- Soundness predicate for the non-bijective Disputatio graph of `II-II.q2.a2`. -/
def nonBijectivaQ2A2 : Prop :=
  disputatio_II_II_q2_a2.numObj = 4 ∧
  disputatio_II_II_q2_a2.numSc = 1 ∧
  disputatio_II_II_q2_a2.numRes = 3 ∧
  disputatio_II_II_q2_a2.isNonBijective ∧
  (∀ r₁ r₂ : ResQ2A2, mapResQ2A2 r₁ = mapResQ2A2 r₂ → r₁ = r₂) ∧
  (mapResQ2A2 .res1 = .obj1 ∧ statusResQ2A2 .res1 = .refutedPremise) ∧
  (mapResQ2A2 .res2 = .obj3 ∧ statusResQ2A2 .res2 = .refutedPremise) ∧
  (mapResQ2A2 .res3 = .obj4 ∧ statusResQ2A2 .res3 = .refutedPremise) ∧
  (∃ o : ObjQ2A2, directRespQ2A2 o ∧ ∀ r : ResQ2A2, mapResQ2A2 r ≠ o)

private theorem nonBijectivaQ1A1_holds : nonBijectivaQ1A1 := by
  refine ⟨rfl, rfl, rfl, ?_, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ?_⟩
  · exact Or.inl (by decide)
  · intro r₁ r₂ h
    cases r₁ <;> cases r₂ <;> cases h <;> rfl
  · refine ⟨.obj2, rfl, ?_⟩
    intro r h
    cases r <;> cases h

private theorem nonBijectivaQ2A2_holds : nonBijectivaQ2A2 := by
  refine ⟨rfl, rfl, rfl, ?_, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ?_⟩
  · exact Or.inl (by decide)
  · intro r₁ r₂ h
    cases r₁ <;> cases r₂ <;> cases h <;> rfl
  · refine ⟨.obj2, rfl, ?_⟩
    intro r h
    cases r <;> cases h

/-! ### Reconciled Thomistic taxonomies for `ST II-II, qq. 1–3` -/

/-- Respect separating the material object from the formal aspect of faith (`ST II-II, q. 1, a. 1`). -/
inductive RespectusObiecti where
  | obiectumMateriale
  | ratioFormalisObiecti
  deriving DecidableEq, Repr

/-- Respect separating incompatibility of science and faith in one subject vs. compatibility across distinct subjects (`ST II-II, q. 1, a. 5`). -/
inductive RespectusScientiae where
  | idemSubiectumEodemTempore
  | diversaSubiecta
  deriving DecidableEq, Repr

/-- Respect separating unity in itself (`secundumSe`) from articulation for human intellect (`quoadNos`) (`ST II-II, q. 1, a. 6`). -/
inductive RespectusArticulationis where
  | secundumSe
  | quoadNos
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

/-- Cognitive acts of the intellect differentiated by inquiry, firm assent, and evident sight (`ST II-II, q. 2, a. 1`). -/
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

/-- Grounds of fitting necessity for believing *praeambula fidei* (`ST II-II, q. 2, a. 4`). -/
inductive RatioPraeambuli where
  | citius
  | communius
  | certius
  deriving DecidableEq, Repr

/-- Respect separating primary credible truths (explicit) from secondary truths (implicit) (`ST II-II, q. 2, a. 5`). -/
inductive RespectusExpliciti where
  | primaCredibilia
  | secundariaCredibilia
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

/-! ### Open Adjudicated State Record & Restrictive `RespondeoBody` -/

/--
Open, mutable state record adjudicating `ST II-II, qq. 1–3` (*De Fide*).
Individual `Prop`, structural, numeric, Disputatio, and `ip` fields may be
instantiated over a concrete witness domain or individually flipped to produce
counterfeit-satisfiable mutants.
-/
structure II_II_Q01_Q03_DeFideState where
  -- Kernel operators and shared structures
  ratioFidei                                       : Ratio
  ordoModalis                                      : OrdoModalis
  lexDivina                                        : Lex GenusPraecepti
  statusArticulationis                             : PerSeNotumStatus
  distinctioTriplexActus                           : DistinctioReEtRatione RelatioActusFidei
  cognitioFidei                                    : CognitioMedium RespectusObiecti Ratio
  -- Explicit implicit-premise bundle (IP-0011 .. IP-0015)
  ip                                               : ImplicitPremisesII_II_Q01_Q03_DeFide
  -- Non-bijective Disputatio records
  disputatio_q1_a1                                 : DisputatioForma
  disputatio_q2_a2                                 : DisputatioForma
  -- q1.a1: formal and material object of faith
  obiectumFormaleEstVeritasPrimaRevelata           : Prop
  obiectumMaterialeInOrdineAdDeum                  : Prop
  nihilSubFideNisiPerVeritatemPrimam               : Prop
  -- q1.a2: incomplex reality vs. complex proposition
  obiectumComplexumExParteRei                      : Prop
  resCreditaEstIncomplexa                          : Prop
  enuntiabileComplexumExParteCredentis             : Prop
  actusCredendiTerminaturAdRemNonEnuntiabile       : Prop
  -- q1.a3: exclusion of falsity per se from faith
  falsumSubestFideiPerSe                           : Prop
  veritasPrimaExcluditFalsum                       : Prop
  falsumTantumPerAccidens                          : Prop
  opinioErroneaExtraFidem                          : Prop
  -- q1.a4: non-visibility of the object of faith
  assensusFideiPerVoluntatemInVia                  : Prop
  visumEtCreditumSimulEodemSubiecto                : Prop
  visioBeataExcluditFidem                          : Prop
  -- q1.a5: incompatibility of science and faith in the same subject
  scientiaExPrincipiisVisis                        : Prop
  perSeNotumDemonstrabileQuoadNos                  : Prop
  scitumEtCreditumSimulEodemSubiecto               : Prop
  scitumEtCreditumInDiversisSubiectis              : Prop
  -- q1.a6: articulation of credibilia
  divisioInArticulos                               : Prop
  distinctioArticulorumSecundumSe                  : Prop
  distinctioArticulorumQuoadNosSpecialisDifficultas : Prop
  -- q1.a7: constancy of substance vs. growth of explication over time
  substantiaArticulorumInvarians                   : Prop
  creveruntArticuliQuantumAdSubstantiam            : Prop
  creveruntArticuliQuantumAdExplicationem          : Prop
  contineturInPrimisPrincipiis                     : Prop
  explicatioArticulorum                            : TempusSalvationis → Nat
  -- q1.a8: formulation and number of articles (7 Divinity + 7 Humanity of Christ)
  articuliOrdinanturAdBeatitudinem                 : Prop
  partitioDivinitasVelHumanitasChristi             : Prop
  numArticuliDivinitatis                           : Nat
  numArticuliHumanitatis                           : Nat
  numArticuliTotales                               : Nat
  trinitasArticulusPersonam                        : PersonaDivina → Prop
  -- q1.a9: collection of articles into a symbol
  collectioInSymbolo                               : Prop
  breveEtClarumCompendium                          : Prop
  regulaUnitatisContraErrores                      : Prop
  servatSubstantiamFidei                           : Prop
  -- q1.a10: authority of the Sovereign Pontiff to publish a symbol
  summusPontifexHabetAuctoritatemUniversalem       : Prop
  potestasOrdinandiSymbolumSummiPontificis         : Prop
  novaEditioContraErroresServatSubstantiam         : Prop
  -- q2.a1: credere est cum assensione cogitare
  cogitatioActus                                   : ModusActusIntellectus → Prop
  assensusFirmusActus                              : ModusActusIntellectus → Prop
  motusAbObiectoViso                               : ModusActusIntellectus → Prop
  credereMotusAbImperioVoluntatis                  : Prop
  -- q2.a2: single act under three conceptual relations
  unusActusUnusHabitusFidei                        : Prop
  credereDeoEstRatioFormalis                       : Prop
  credereDeumEstObiectumMateriale                  : Prop
  credereInDeumEstFinisVoluntatis                  : Prop
  -- q2.a3: necessity of believing things above natural reason
  naturaHumanaSubordinataAdBeatitudinemSupernaturalem : Prop
  participatioScientiaeDivinae                     : Prop
  credereSupraRationemNecessariumAdSalutem         : Prop
  -- q2.a4: necessity of believing praeambula fidei reachable by reason
  crederePraeambulaNecessariumAdSalutem            : Prop
  confertRationePraeambuli                         : RatioPraeambuli → Prop
  relictumSoliRationiTriplexInconveniens           : Prop
  -- q2.a5: explicit vs. implicit belief
  primaCredibiliaExpliciteNecessitateMedii         : Prop
  secundariaCredibiliaExpliciteSimpliciter         : Prop
  secundariaCredibiliaImpliciteInPraeparationeAnimi : Prop
  secundariaVirtuteInPrimisPrincipiis              : Prop
  -- q2.a6: unequal obligation to explicit faith (maiores vs. minores)
  omnesAequaliterTenenturExplicite                 : Prop
  maioresHabentOfficiumDocendi                     : Prop
  minoresHabentOfficiumDocendi                     : Prop
  minoresSubordinanturInFideMaiorum                : Prop
  mensuraExplicationis                             : GradusFidelis → Nat
  -- q2.a7: explicit faith in the mystery of Christ across epochs
  fidesChristiNecessitateMediiSemper               : Prop
  explicitaChristiPostGratiamProOmnibus            : Prop
  explicitaChristiAnteChristum                     : GradusFidelis → Prop
  implicitaChristiAnteChristumMinores              : Prop
  -- q2.a8: explicit faith in the Trinity across epochs
  trinitasImplicatPersonam                         : PersonaDivina → Prop
  explicitaChristiImplicatTrinitatem               : Prop
  explicitaChristiSineTrinitate                    : Prop
  explicitaTrinitatisPostGratiamProOmnibus         : Prop
  explicitaTrinitatisAnteChristum                  : GradusFidelis → Prop
  implicitaTrinitatisAnteChristumMinores           : Prop
  -- q2.a9: meritoriousness of the act of faith
  genusActusCredendi                               : GenusActus
  actusCredendiEstIntellectusImperatusAVoluntate   : Prop
  fidesFormataCumGratiaEtLiberoMeritoria           : Prop
  fidesInformisMeritoria                           : Prop
  actusSineLiberoArbitrioMeritorius                : Prop
  -- q2.a10: human reason preceding vs. following assent
  ratioDiminuitMeritum                             : OrdoRationisHumanae → Prop
  ratioPraecedensCompellensDiminuit                : Prop
  refutatCredereSineRatione                        : Prop
  ratioConsequensAugetMeritum                      : Prop
  ratioConsequensExAmoreVeritatis                  : Prop
  -- q3.a1: confession as an exterior act of faith
  confessioEstActusExterior                        : Prop
  confessioEstActusInteriorCredere                 : Prop
  confessioOrdinaturAdFinemFidei                   : Prop
  confessioEstActusFidei                           : Prop
  confessioManifestatioVeritatisDivinae            : Prop
  confessioElicitusVelImperatus                    : Prop
  -- q3.a2: necessity of confession of faith for salvation
  praeceptumObligatSemper                          : GenusPraecepti → Prop
  praeceptumObligatAdSemper                        : GenusPraecepti → Prop
  negatioFideiCompatibilisCumSalute                : Prop
  confessioProLocoEtTemporeHonorisVelUtilitatis    : Prop

/--
Restrictive doctrinal specification of `ST II-II, qq. 1–3` (*De Fide*).
Conjoins all 22 articles' Thomistic theses, explicit implicit-premise bundles
(`IP-0011` through `IP-0015`) with bridge implications, modal separations,
genuine divine-law conditions (`estLexVera`), and non-bijective Disputatio
soundness for `II-II.q1.a1` and `II-II.q2.a2`.
-/
def RespondeoBody (M : II_II_Q01_Q03_DeFideState) : Prop :=
  -- Implicit premises (IP-0011 .. IP-0015) and bridge obligations
  M.ip.ip_0011_cognitumPerModumCognoscentis ∧
  M.ip.ip_0012_habitusPerRationemFormalem ∧
  M.ip.ip_0013_evidensNecessitatAssensum ∧
  M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori ∧
  M.ip.ip_0015_actusExteriorEtPraeceptumAffirmativum ∧
  -- Non-bijective Disputatio bindings
  M.disputatio_q1_a1 = disputatio_II_II_q1_a1 ∧
  M.disputatio_q2_a2 = disputatio_II_II_q2_a2 ∧
  -- q1.a1
  (M.cognitioFidei.quoIntelligitur = M.ratioFidei ∧
    M.cognitioFidei.quodIntelligitur = .obiectumMateriale ∧
    (M.ip.ip_0012_habitusPerRationemFormalem → M.obiectumFormaleEstVeritasPrimaRevelata)) ∧
  M.obiectumMaterialeInOrdineAdDeum ∧
  M.nihilSubFideNisiPerVeritatemPrimam ∧
  -- q1.a2
  ¬ M.obiectumComplexumExParteRei ∧
  M.resCreditaEstIncomplexa ∧
  (M.ip.ip_0011_cognitumPerModumCognoscentis →
    M.enuntiabileComplexumExParteCredentis ∧ M.actusCredendiTerminaturAdRemNonEnuntiabile) ∧
  -- q1.a3
  ¬ M.falsumSubestFideiPerSe ∧
  ¬ M.ordoModalis.possibile M.falsumSubestFideiPerSe ∧
  M.veritasPrimaExcluditFalsum ∧
  M.falsumTantumPerAccidens ∧
  M.opinioErroneaExtraFidem ∧
  -- q1.a4
  M.assensusFideiPerVoluntatemInVia ∧
  ¬ M.visumEtCreditumSimulEodemSubiecto ∧
  ¬ M.ordoModalis.possibile M.visumEtCreditumSimulEodemSubiecto ∧
  M.visioBeataExcluditFidem ∧
  -- q1.a5
  M.scientiaExPrincipiisVisis ∧
  ¬ M.perSeNotumDemonstrabileQuoadNos ∧
  ¬ M.scitumEtCreditumSimulEodemSubiecto ∧
  ¬ M.ordoModalis.possibile M.scitumEtCreditumSimulEodemSubiecto ∧
  M.scitumEtCreditumInDiversisSubiectis ∧
  -- q1.a6
  M.ordoModalis.conveniens M.divisioInArticulos ∧
  ¬ M.distinctioArticulorumSecundumSe ∧
  M.distinctioArticulorumQuoadNosSpecialisDifficultas ∧
  M.statusArticulationis.quoadSe ∧
  ¬ M.statusArticulationis.quoadNos ∧
  -- q1.a7
  M.substantiaArticulorumInvarians ∧
  ¬ M.creveruntArticuliQuantumAdSubstantiam ∧
  M.creveruntArticuliQuantumAdExplicationem ∧
  M.contineturInPrimisPrincipiis ∧
  M.explicatioArticulorum .antePeccatum ≤ M.explicatioArticulorum .postPeccatumAnteChristum ∧
  M.explicatioArticulorum .postPeccatumAnteChristum ≤ M.explicatioArticulorum .postGratiamRevelatam ∧
  M.explicatioArticulorum .antePeccatum < M.explicatioArticulorum .postGratiamRevelatam ∧
  -- q1.a8
  M.articuliOrdinanturAdBeatitudinem ∧
  M.partitioDivinitasVelHumanitasChristi ∧
  M.numArticuliDivinitatis = 7 ∧
  M.numArticuliHumanitatis = 7 ∧
  M.numArticuliTotales = M.numArticuliDivinitatis + M.numArticuliHumanitatis ∧
  M.ordoModalis.conveniens (M.numArticuliDivinitatis = 7 ∧ M.numArticuliHumanitatis = 7 ∧ M.numArticuliTotales = 14) ∧
  (∀ p : PersonaDivina, M.trinitasArticulusPersonam p) ∧
  -- q1.a9
  M.ordoModalis.conveniens M.collectioInSymbolo ∧
  M.breveEtClarumCompendium ∧
  M.regulaUnitatisContraErrores ∧
  M.servatSubstantiamFidei ∧
  -- q1.a10
  M.summusPontifexHabetAuctoritatemUniversalem ∧
  (M.summusPontifexHabetAuctoritatemUniversalem → M.potestasOrdinandiSymbolumSummiPontificis) ∧
  (M.potestasOrdinandiSymbolumSummiPontificis → M.summusPontifexHabetAuctoritatemUniversalem) ∧
  M.novaEditioContraErroresServatSubstantiam ∧
  -- q2.a1
  M.cogitatioActus .dubitatio ∧ ¬ M.assensusFirmusActus .dubitatio ∧ ¬ M.motusAbObiectoViso .dubitatio ∧
  M.cogitatioActus .suspicio ∧ ¬ M.assensusFirmusActus .suspicio ∧ ¬ M.motusAbObiectoViso .suspicio ∧
  M.cogitatioActus .opinio ∧ ¬ M.assensusFirmusActus .opinio ∧ ¬ M.motusAbObiectoViso .opinio ∧
  ¬ M.cogitatioActus .intellectusPrincipiorum ∧ M.assensusFirmusActus .intellectusPrincipiorum ∧ M.motusAbObiectoViso .intellectusPrincipiorum ∧
  ¬ M.cogitatioActus .scientiaDemonstrativa ∧ M.assensusFirmusActus .scientiaDemonstrativa ∧ M.motusAbObiectoViso .scientiaDemonstrativa ∧
  ¬ M.cogitatioActus .visioBeata ∧ M.assensusFirmusActus .visioBeata ∧ M.motusAbObiectoViso .visioBeata ∧
  M.cogitatioActus .fides ∧ M.assensusFirmusActus .fides ∧ ¬ M.motusAbObiectoViso .fides ∧
  M.credereMotusAbImperioVoluntatis ∧
  -- q2.a2
  M.unusActusUnusHabitusFidei ∧
  (∀ r₁ r₂ : RelatioActusFidei, M.distinctioTriplexActus.idemRe r₁ r₂) ∧
  (∀ r₁ r₂ : RelatioActusFidei, r₁ ≠ r₂ → M.distinctioTriplexActus.differensRatione r₁ r₂) ∧
  M.credereDeoEstRatioFormalis ∧
  M.credereDeumEstObiectumMateriale ∧
  M.credereInDeumEstFinisVoluntatis ∧
  -- q2.a3
  M.naturaHumanaSubordinataAdBeatitudinemSupernaturalem ∧
  (M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori → M.participatioScientiaeDivinae) ∧
  M.ordoModalis.necessariumExSuppositione M.credereSupraRationemNecessariumAdSalutem ∧
  ¬ M.ordoModalis.necessariumAbsolute M.credereSupraRationemNecessariumAdSalutem ∧
  -- q2.a4
  M.ordoModalis.necessariumExSuppositione M.crederePraeambulaNecessariumAdSalutem ∧
  (∀ r : RatioPraeambuli, M.confertRationePraeambuli r) ∧
  M.relictumSoliRationiTriplexInconveniens ∧
  -- q2.a5
  estLexVera M.lexDivina ∧
  M.primaCredibiliaExpliciteNecessitateMedii ∧
  ¬ M.secundariaCredibiliaExpliciteSimpliciter ∧
  M.secundariaCredibiliaImpliciteInPraeparationeAnimi ∧
  M.secundariaVirtuteInPrimisPrincipiis ∧
  -- q2.a6
  ¬ M.omnesAequaliterTenenturExplicite ∧
  M.maioresHabentOfficiumDocendi ∧
  ¬ M.minoresHabentOfficiumDocendi ∧
  M.minoresSubordinanturInFideMaiorum ∧
  M.mensuraExplicationis .minorSimplex < M.mensuraExplicationis .maiorPraelatus ∧
  -- q2.a7
  M.fidesChristiNecessitateMediiSemper ∧
  M.ordoModalis.necessariumExSuppositione M.explicitaChristiPostGratiamProOmnibus ∧
  M.explicitaChristiAnteChristum .maiorPraelatus ∧
  ¬ M.explicitaChristiAnteChristum .minorSimplex ∧
  M.implicitaChristiAnteChristumMinores ∧
  -- q2.a8
  (∀ p : PersonaDivina, M.trinitasImplicatPersonam p) ∧
  M.explicitaChristiImplicatTrinitatem ∧
  ¬ M.explicitaChristiSineTrinitate ∧
  ¬ M.ordoModalis.possibile M.explicitaChristiSineTrinitate ∧
  M.ordoModalis.necessariumExSuppositione M.explicitaTrinitatisPostGratiamProOmnibus ∧
  M.explicitaTrinitatisAnteChristum .maiorPraelatus ∧
  ¬ M.explicitaTrinitatisAnteChristum .minorSimplex ∧
  M.implicitaTrinitatisAnteChristumMinores ∧
  -- q2.a9
  M.genusActusCredendi = GenusActus.actusHumanus ∧
  M.actusCredendiEstIntellectusImperatusAVoluntate ∧
  M.fidesFormataCumGratiaEtLiberoMeritoria ∧
  ¬ M.fidesInformisMeritoria ∧
  ¬ M.actusSineLiberoArbitrioMeritorius ∧
  -- q2.a10
  M.ratioDiminuitMeritum .praecedensAssensum ∧
  ¬ M.ratioDiminuitMeritum .consequensAssensum ∧
  M.ratioPraecedensCompellensDiminuit ∧
  M.ratioConsequensAugetMeritum ∧
  (M.refutatCredereSineRatione ∧
    (M.refutatCredereSineRatione → M.ratioDiminuitMeritum .praecedensAssensum) ∧
    M.ratioConsequensExAmoreVeritatis ∧
    (M.ratioConsequensExAmoreVeritatis →
      ¬ M.ratioDiminuitMeritum .consequensAssensum ∧ M.ratioConsequensAugetMeritum)) ∧
  -- q3.a1
  M.confessioEstActusExterior ∧
  ¬ M.confessioEstActusInteriorCredere ∧
  M.confessioOrdinaturAdFinemFidei ∧
  (M.ip.ip_0015_actusExteriorEtPraeceptumAffirmativum ∧ M.confessioOrdinaturAdFinemFidei →
    M.confessioEstActusFidei) ∧
  M.confessioManifestatioVeritatisDivinae ∧
  M.confessioElicitusVelImperatus ∧
  -- q3.a2
  (∀ g : GenusPraecepti, M.praeceptumObligatSemper g) ∧
  M.praeceptumObligatAdSemper .negativum ∧
  ¬ M.praeceptumObligatAdSemper .affirmativum ∧
  ¬ M.negatioFideiCompatibilisCumSalute ∧
  ¬ M.ordoModalis.possibile M.negatioFideiCompatibilisCumSalute ∧
  M.ordoModalis.necessariumExSuppositione M.confessioProLocoEtTemporeHonorisVelUtilitatis ∧
  M.lexDivina.praecipit .negativum ∧
  M.lexDivina.praecipit .affirmativum

/-! ### Helper projections from `RespondeoBody` -/

private theorem resp_ip_0011 {M : II_II_Q01_Q03_DeFideState} (hB : RespondeoBody M) :
    M.ip.ip_0011_cognitumPerModumCognoscentis := hB.1

private theorem resp_ip_0012 {M : II_II_Q01_Q03_DeFideState} (hB : RespondeoBody M) :
    M.ip.ip_0012_habitusPerRationemFormalem := hB.2.1

private theorem resp_ip_0013 {M : II_II_Q01_Q03_DeFideState} (hB : RespondeoBody M) :
    M.ip.ip_0013_evidensNecessitatAssensum := hB.2.2.1

private theorem resp_ip_0014 {M : II_II_Q01_Q03_DeFideState} (hB : RespondeoBody M) :
    M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori := hB.2.2.2.1

private theorem resp_ip_0015 {M : II_II_Q01_Q03_DeFideState} (hB : RespondeoBody M) :
    M.ip.ip_0015_actusExteriorEtPraeceptumAffirmativum := hB.2.2.2.2.1

/-! ### Per-Article Adjudicated Theorems (`II-II.q1.a1` through `II-II.q3.a2`) -/

/--
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "VeritasPrima", "RatioFormalis", "ObiectumMateriale", "RevelatioDivina", "InOrdineAdDeum", "Ratio", "Habitus"]
@english_summary "The formal aspect of the object of faith is the First Truth revealed by God (via IP-0012), and its material object falls under faith only as ordered to God. Certifies the non-bijective Disputatio topology (3 OBJ, 1 SC, 2 RES; RES_1->OBJ_1, RES_2->OBJ_3, DirectResp:OBJ_2)."
-/
theorem thm_II_II_q1_a1 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.obiectumFormaleEstVeritasPrimaRevelata ∧
    M.obiectumMaterialeInOrdineAdDeum ∧
    M.nihilSubFideNisiPerVeritatemPrimam ∧
    M.disputatio_q1_a1.numObj = 3 ∧
    M.disputatio_q1_a1.numSc = 1 ∧
    M.disputatio_q1_a1.numRes = 2 ∧
    2 ∈ M.disputatio_q1_a1.directRespObj ∧
    M.disputatio_q1_a1.isNonBijective ∧
    nonBijectivaQ1A1 ∧
    M.cognitioFidei.quoIntelligitur = M.ratioFidei ∧
    M.cognitioFidei.quodIntelligitur = .obiectumMateriale := by
  have h12 := resp_ip_0012 hB
  rcases hB with ⟨_, _, _, _, _, hD1, _, ⟨hQuo, hQuod, hFormImp⟩, hMat, hSub, _⟩
  refine ⟨hFormImp h12, hMat, hSub, ?_, ?_, ?_, ?_, ?_, nonBijectivaQ1A1_holds, hQuo, hQuod⟩
  · rw [hD1]; rfl
  · rw [hD1]; rfl
  · rw [hD1]; rfl
  · rw [hD1]; simp [disputatio_II_II_q1_a1]
  · rw [hD1]; exact Or.inl (by decide)

/--
@provenance st_id="II-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "Res", "Enuntiabile", "Incomplexum", "Complexum", "ActusHumanus", "SecundumQuid"]
@english_summary "On the part of the reality believed, the object of faith is simple (res incomplexa), while via IP-0011 on the part of the human knower it is received as a complex proposition (enuntiabile); yet the act of believing terminates at the reality signified rather than at the proposition."
-/
theorem thm_II_II_q1_a2 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0011_cognitumPerModumCognoscentis ∧
    ¬ M.obiectumComplexumExParteRei ∧
    M.resCreditaEstIncomplexa ∧
    M.enuntiabileComplexumExParteCredentis ∧
    M.actusCredendiTerminaturAdRemNonEnuntiabile := by
  have h11 := resp_ip_0011 hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, hNotCpx, hIncx, hImp, _⟩
  obtain ⟨hEnunt, hTerm⟩ := hImp h11
  exact ⟨h11, hNotCpx, hIncx, hEnunt, hTerm⟩

/--
@provenance st_id="II-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VeritasPrima", "Falsum", "RatioFormalis", "PerSe", "PerAccidens", "Possibile", "Habitus"]
@english_summary "Nothing false can fall per se or possibly under genuine faith, since faith assents under the formal aspect of infallible First Truth; falsehood arises only per accidens in erroneous opinion outside genuine revelation."
-/
theorem thm_II_II_q1_a3 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    ¬ M.falsumSubestFideiPerSe ∧
    ¬ M.ordoModalis.possibile M.falsumSubestFideiPerSe ∧
    M.veritasPrimaExcluditFalsum ∧
    M.falsumTantumPerAccidens ∧
    M.opinioErroneaExtraFidem ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hNF, hNPos, hVEx, hPA, hOp, _⟩
  exact ⟨hNF, hNPos, hVEx, hPA, hOp, by decide⟩

/--
@provenance st_id="II-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "Visum", "Assensus", "Voluntas", "StatusViae", "Beatitudo", "Possibile"]
@english_summary "Faith gives assent through command of the will rather than sight (IP-0013); hence the same object cannot simultaneously be seen and believed by the same subject, and beatific vision in patria excludes faith."
-/
theorem thm_II_II_q1_a4 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0013_evidensNecessitatAssensum ∧
    M.assensusFideiPerVoluntatemInVia ∧
    ¬ M.visumEtCreditumSimulEodemSubiecto ∧
    ¬ M.ordoModalis.possibile M.visumEtCreditumSimulEodemSubiecto ∧
    M.visioBeataExcluditFidem ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus := by
  have h13 := resp_ip_0013 hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAss, hNVS, hNPV, hVB, _⟩
  exact ⟨h13, hAss, hNVS, hNPV, hVB, by decide⟩

/--
@provenance st_id="II-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scientia", "Fides", "PerSe", "QuoadNos", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Because demonstrative science proceeds from undemonstrated self-evident principles (per se nota quoad nos), the same person cannot simultaneously know by science and believe by faith the same object, though across distinct subjects one may demonstrate what another believes."
-/
theorem thm_II_II_q1_a5 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.scientiaExPrincipiisVisis ∧
    ¬ M.perSeNotumDemonstrabileQuoadNos ∧
    ¬ M.ordoModalis.possibile M.scitumEtCreditumSimulEodemSubiecto ∧
    (let P : QualifiedPred Unit RespectusScientiae :=
      { simpliciter := fun _ => M.scitumEtCreditumSimulEodemSubiecto
        secundumQuid := fun r _ =>
          match r with
          | .idemSubiectumEodemTempore => M.scitumEtCreditumSimulEodemSubiecto
          | .diversaSubiecta => M.scitumEtCreditumInDiversisSubiectis }
     ¬ P.simpliciter () ∧ P.secundumQuid .diversaSubiecta ()) := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSci, hNPSN, hNSC, hNPSC, hDiv, _⟩
  refine ⟨hSci, hNPSN, hNPSC, ?_⟩
  exact distinguo_simpliciter_secundumQuid
    { simpliciter := fun _ => M.scitumEtCreditumSimulEodemSubiecto
      secundumQuid := fun r _ =>
        match r with
        | RespectusScientiae.idemSubiectumEodemTempore => M.scitumEtCreditumSimulEodemSubiecto
        | RespectusScientiae.diversaSubiecta => M.scitumEtCreditumInDiversisSubiectis }
    () RespectusScientiae.diversaSubiecta hNSC hDiv

/--
@provenance st_id="II-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "VeritasPrima", "SecundumSe", "QuoadNos", "Simpliciter", "SecundumQuid", "Conveniens", "Possibile"]
@english_summary "Although divine truth is unified in itself (secundum se), relative to human intellect (quoad nos) credible truths are fittingly and possibly divided into distinct articles wherever a special difficulty demands explicit formulation."
-/
theorem thm_II_II_q1_a6 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.divisioInArticulos ∧
    M.ordoModalis.possibile M.divisioInArticulos ∧
    M.statusArticulationis.quoadSe ∧
    ¬ M.statusArticulationis.quoadNos ∧
    (let P : QualifiedPred Unit RespectusArticulationis :=
      { simpliciter := fun _ => M.distinctioArticulorumSecundumSe
        secundumQuid := fun r _ =>
          match r with
          | .secundumSe => M.distinctioArticulorumSecundumSe
          | .quoadNos => M.distinctioArticulorumQuoadNosSpecialisDifficultas }
     ¬ P.simpliciter () ∧ P.secundumQuid .quoadNos ()) := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hConv, hNSec, hQN, hSQS, hNQN, _⟩
  refine ⟨hConv, M.ordoModalis.conv_impl_poss _ hConv, hSQS, hNQN, ?_⟩
  exact distinguo_simpliciter_secundumQuid
    { simpliciter := fun _ => M.distinctioArticulorumSecundumSe
      secundumQuid := fun r _ =>
        match r with
        | RespectusArticulationis.secundumSe => M.distinctioArticulorumSecundumSe
        | RespectusArticulationis.quoadNos => M.distinctioArticulorumQuoadNosSpecialisDifficultas }
    () RespectusArticulationis.quoadNos hNSec hQN

/--
@provenance st_id="II-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Substantia", "Explicatio", "SecundumQuid", "Simpliciter", "Ratio"]
@english_summary "In substance all articles of faith remain invariant and implicitly contained in the primary principles of faith across all epochs; in explicit unfolding, the number of articles increases monotonically and strictly from before the Fall to the time of revealed grace."
-/
theorem thm_II_II_q1_a7 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.substantiaArticulorumInvarians ∧
    M.contineturInPrimisPrincipiis ∧
    M.explicatioArticulorum .antePeccatum ≤ M.explicatioArticulorum .postGratiamRevelatam ∧
    M.explicatioArticulorum .antePeccatum < M.explicatioArticulorum .postGratiamRevelatam ∧
    (let P : QualifiedPred Unit RespectusTemporisFidei :=
      { simpliciter := fun _ => M.creveruntArticuliQuantumAdSubstantiam
        secundumQuid := fun r _ =>
          match r with
          | .quantumAdSubstantiam => M.creveruntArticuliQuantumAdSubstantiam
          | .quantumAdExplicationem => M.creveruntArticuliQuantumAdExplicationem }
     ¬ P.simpliciter () ∧ P.secundumQuid .quantumAdExplicationem ()) := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hInv, hNCSub, hCExp, hCont, hLe1, hLe2, hLt, _⟩
  refine ⟨hInv, hCont, Nat.le_trans hLe1 hLe2, hLt, ?_⟩
  exact distinguo_simpliciter_secundumQuid
    { simpliciter := fun _ => M.creveruntArticuliQuantumAdSubstantiam
      secundumQuid := fun r _ =>
        match r with
        | RespectusTemporisFidei.quantumAdSubstantiam => M.creveruntArticuliQuantumAdSubstantiam
        | RespectusTemporisFidei.quantumAdExplicationem => M.creveruntArticuliQuantumAdExplicationem }
    () RespectusTemporisFidei.quantumAdExplicationem hNCSub hCExp

/--
@provenance st_id="II-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Divinitas", "HumanitasChristi", "Beatitudo", "PersonaDivina", "Conveniens", "Possibile"]
@english_summary "The articles of faith are fittingly enumerated around eternal beatitude as fourteen: seven pertaining to the majesty of the Godhead (explicitly involving Father, Son, and Holy Spirit) and seven pertaining to the mystery of Christ's humanity."
-/
theorem thm_II_II_q1_a8 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.articuliOrdinanturAdBeatitudinem ∧
    M.partitioDivinitasVelHumanitasChristi ∧
    M.numArticuliDivinitatis + M.numArticuliHumanitatis = 14 ∧
    M.numArticuliTotales = 14 ∧
    M.ordoModalis.possibile (M.numArticuliDivinitatis = 7 ∧ M.numArticuliHumanitatis = 7 ∧ M.numArticuliTotales = 14) ∧
    (M.trinitasArticulusPersonam .pater ∧
     M.trinitasArticulusPersonam .filius ∧
     M.trinitasArticulusPersonam .spiritusSanctus) := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hBeat, hPart, hD7, hH7, hTotEq, hConv, hTrin, _⟩
  refine ⟨hBeat, hPart, ?_, ?_, M.ordoModalis.conv_impl_poss _ hConv, ⟨hTrin .pater, hTrin .filius, hTrin .spiritusSanctus⟩⟩
  · omega
  · omega

/--
@provenance st_id="II-II.q1.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "ArticulusFidei", "Conveniens", "Possibile", "BonumCommune", "Substantia"]
@english_summary "It is fitting (and therefore possible, distinct from absolute necessity) to gather the articles of faith into a symbol offering a clear compendium for all faithful and a rule of unity against rising errors while preserving the substance of faith."
-/
theorem thm_II_II_q1_a9 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.collectioInSymbolo ∧
    M.ordoModalis.possibile M.collectioInSymbolo ∧
    M.breveEtClarumCompendium ∧
    M.regulaUnitatisContraErrores ∧
    M.servatSubstantiamFidei := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hConv, hBreve, hReg, hServ, _⟩
  exact ⟨hConv, M.ordoModalis.conv_impl_poss _ hConv, hBreve, hReg, hServ⟩

/--
@provenance st_id="II-II.q1.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "SummusPontifex", "Determinatio", "BonumCommune", "Substantia", "Ratio"]
@english_summary "Issuing an authoritative edition of a symbol of faith to safeguard unity against emerging errors belongs properly to the Sovereign Pontiff, holding universal authority over the Church, while preserving the substance of faith unchanged."
-/
theorem thm_II_II_q1_a10 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    (M.potestasOrdinandiSymbolumSummiPontificis ↔ M.summusPontifexHabetAuctoritatemUniversalem) ∧
    M.potestasOrdinandiSymbolumSummiPontificis ∧
    M.novaEditioContraErroresServatSubstantiam := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSP, hFwd, hBwd, hNova, _⟩
  exact ⟨⟨hBwd, hFwd⟩, hFwd hSP, hNova⟩

/--
@provenance st_id="II-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Credere", "Cogitatio", "Assensus", "Dubitatio", "Opinio", "Scientia", "Ratio"]
@english_summary "To believe is to think with assent: among all seven cognitive modes, faith alone combines inquisitive cogitation with firm assent without evident vision, being moved by the command of the will (IP-0013)."
-/
theorem thm_II_II_q2_a1 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0013_evidensNecessitatAssensum ∧
    M.credereMotusAbImperioVoluntatis ∧
    ¬ M.motusAbObiectoViso .fides ∧
    (∀ m : ModusActusIntellectus,
      (M.cogitatioActus m ∧ M.assensusFirmusActus m) ↔ m = .fides) := by
  have h13 := resp_ip_0013 hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, hDubA, _, _, hSusA, _, _, hOpiA, _, hIntC, _, _, hSciC, _, _, hVisC, _, _, hFidC, hFidA, hFidNV, hWill, _⟩
  refine ⟨h13, hWill, hFidNV, ?_⟩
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
@english_summary "Believing God (formal motive), believing in a God (material object), and believing in God (end moving the will) are really identical yet conceptually distinct relations of one act and habit of faith (IP-0012). Certifies the non-bijective Disputatio topology (4 OBJ, 1 SC, 3 RES; RES_1->OBJ_1, RES_2->OBJ_3, RES_3->OBJ_4, DirectResp:OBJ_2)."
-/
theorem thm_II_II_q2_a2 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0012_habitusPerRationemFormalem ∧
    M.unusActusUnusHabitusFidei ∧
    (∀ r₁ r₂ : RelatioActusFidei,
      M.distinctioTriplexActus.idemRe r₁ r₂ ∧
      (r₁ ≠ r₂ → M.distinctioTriplexActus.differensRatione r₁ r₂)) ∧
    M.credereDeoEstRatioFormalis ∧
    M.credereDeumEstObiectumMateriale ∧
    M.credereInDeumEstFinisVoluntatis ∧
    M.disputatio_q2_a2.numObj = 4 ∧
    M.disputatio_q2_a2.numSc = 1 ∧
    M.disputatio_q2_a2.numRes = 3 ∧
    2 ∈ M.disputatio_q2_a2.directRespObj ∧
    M.disputatio_q2_a2.isNonBijective ∧
    nonBijectivaQ2A2 := by
  have h12 := resp_ip_0012 hB
  rcases hB with ⟨_, _, _, _, _, _, hD2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hUnus, hIdem, hDiff, hDeo, hDeum, hInDeum, _⟩
  refine ⟨h12, hUnus, fun r₁ r₂ => ⟨hIdem r₁ r₂, hDiff r₁ r₂⟩, hDeo, hDeum, hInDeum, ?_, ?_, ?_, ?_, ?_, nonBijectivaQ2A2_holds⟩
  · rw [hD2]; rfl
  · rw [hD2]; rfl
  · rw [hD2]; rfl
  · rw [hD2]; simp [disputatio_II_II_q2_a2]
  · rw [hD2]; exact Or.inl (by decide)

/--
@provenance st_id="II-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Beatitudo", "Ratio", "NecessariumExSuppositione", "NecessariumAbsolute", "Possibile"]
@english_summary "Because human rational nature is subordinated to supernatural beatitude exceeding natural power (IP-0014), receiving a higher participation of divine knowledge by believing truths above reason is suppositionally necessary—not absolutely necessary—for salvation."
-/
theorem thm_II_II_q2_a3 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori ∧
    M.naturaHumanaSubordinataAdBeatitudinemSupernaturalem ∧
    M.participatioScientiaeDivinae ∧
    M.ordoModalis.necessariumExSuppositione M.credereSupraRationemNecessariumAdSalutem ∧
    ¬ M.ordoModalis.necessariumAbsolute M.credereSupraRationemNecessariumAdSalutem ∧
    M.ordoModalis.possibile M.credereSupraRationemNecessariumAdSalutem := by
  have h14 := resp_ip_0014 hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSub, hPartImp, hSupp, hNAbs, _⟩
  exact ⟨h14, hSub, hPartImp h14, hSupp, hNAbs, M.ordoModalis.supp_impl_poss _ hSupp⟩

/--
@provenance st_id="II-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "NecessariumExSuppositione", "Possibile", "BonumCommune", "Simpliciter"]
@english_summary "Accepting by faith even truths about God reachable by natural reason is suppositionally necessary for salvation, so that knowledge of God may be attained more quickly (citius), more universally (communius), and more certainly (certius), avoiding scarcity, delay, and error."
-/
theorem thm_II_II_q2_a4 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori ∧
    M.ordoModalis.necessariumExSuppositione M.crederePraeambulaNecessariumAdSalutem ∧
    M.ordoModalis.possibile M.crederePraeambulaNecessariumAdSalutem ∧
    (M.confertRationePraeambuli .citius ∧
     M.confertRationePraeambuli .communius ∧
     M.confertRationePraeambuli .certius) ∧
    M.relictumSoliRationiTriplexInconveniens := by
  have h14 := resp_ip_0014 hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSupp, hConf, hInconv, _⟩
  exact ⟨h14, hSupp, M.ordoModalis.supp_impl_poss _ hSupp, ⟨hConf .citius, hConf .communius, hConf .certius⟩, hInconv⟩

/--
@provenance st_id="II-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Fides", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Under genuine divine law (estLexVera), man is bound to believe the primary credible truths explicitly by necessity of means, while secondary truths virtually contained in them need not be held explicitly simpliciter, sufficing implicitly in readiness of mind."
-/
theorem thm_II_II_q2_a5 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    estLexVera M.lexDivina ∧
    M.primaCredibiliaExpliciteNecessitateMedii ∧
    M.secundariaVirtuteInPrimisPrincipiis ∧
    (let P : QualifiedPred Unit RespectusExpliciti :=
      { simpliciter := fun _ => M.secundariaCredibiliaExpliciteSimpliciter
        secundumQuid := fun r _ =>
          match r with
          | .primaCredibilia => M.primaCredibiliaExpliciteNecessitateMedii
          | .secundariaCredibilia => M.secundariaCredibiliaImpliciteInPraeparationeAnimi }
     ¬ P.simpliciter () ∧ P.secundumQuid .secundariaCredibilia ()) := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hLex, hPrim, hNSec, hImp, hVirt, _⟩
  refine ⟨hLex, hPrim, hVirt, ?_⟩
  exact distinguo_simpliciter_secundumQuid
    { simpliciter := fun _ => M.secundariaCredibiliaExpliciteSimpliciter
      secundumQuid := fun r _ =>
        match r with
        | RespectusExpliciti.primaCredibilia => M.primaCredibiliaExpliciteNecessitateMedii
        | RespectusExpliciti.secundariaCredibilia => M.secundariaCredibiliaImpliciteInPraeparationeAnimi }
    () RespectusExpliciti.secundariaCredibilia hNSec hImp

/--
@provenance st_id="II-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "BonumCommune", "SecundumQuid"]
@english_summary "Believers are not equally bound to explicit faith: superiors and teachers (maiores) bear the office of instruction and require a strictly greater measure of explicit knowledge, whereas the simple (minores) rely implicitly on the faith of their superiors (IP-0014)."
-/
theorem thm_II_II_q2_a6 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori ∧
    ¬ M.omnesAequaliterTenenturExplicite ∧
    M.maioresHabentOfficiumDocendi ∧
    ¬ M.minoresHabentOfficiumDocendi ∧
    M.minoresSubordinanturInFideMaiorum ∧
    M.mensuraExplicationis .minorSimplex < M.mensuraExplicationis .maiorPraelatus := by
  have h14 := resp_ip_0014 hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNAeq, hMai, hNMin, hSub, hLt, _⟩
  exact ⟨h14, hNAeq, hMai, hNMin, hSub, hLt⟩

/--
@provenance st_id="II-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "NecessariumExSuppositione", "Possibile", "SecundumQuid"]
@english_summary "Faith in the mystery of Christ is necessary for salvation at all times: after revealed grace explicit faith is suppositionally necessary for all, whereas before Christ explicit obligation belonged to the maiores while implicit faith sufficed for the minores."
-/
theorem thm_II_II_q2_a7 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.fidesChristiNecessitateMediiSemper ∧
    M.ordoModalis.necessariumExSuppositione M.explicitaChristiPostGratiamProOmnibus ∧
    M.ordoModalis.possibile M.explicitaChristiPostGratiamProOmnibus ∧
    (∀ g : GradusFidelis, M.explicitaChristiAnteChristum g ↔ g = .maiorPraelatus) ∧
    M.implicitaChristiAnteChristumMinores := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSemper, hPost, hAntMai, hNAntMin, hImpMin, _⟩
  refine ⟨hSemper, hPost, M.ordoModalis.supp_impl_poss _ hPost, ?_, hImpMin⟩
  intro g
  cases g
  · exact ⟨fun _ => rfl, fun _ => hAntMai⟩
  · exact ⟨fun h => False.elim (hNAntMin h), fun h => by cases h⟩

/--
@provenance st_id="II-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "Fides", "NecessariumExSuppositione", "Possibile", "SecundumQuid"]
@english_summary "Because explicit belief in Christ is impossible without explicit faith in the Trinity (Father, Son, Holy Spirit), explicit Trinitarian faith is suppositionally necessary for all after revealed grace, and bound the maiores explicitly (and minores implicitly) before Christ."
-/
theorem thm_II_II_q2_a8 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    (M.trinitasImplicatPersonam .pater ∧
     M.trinitasImplicatPersonam .filius ∧
     M.trinitasImplicatPersonam .spiritusSanctus) ∧
    M.explicitaChristiImplicatTrinitatem ∧
    ¬ M.ordoModalis.possibile M.explicitaChristiSineTrinitate ∧
    M.ordoModalis.necessariumExSuppositione M.explicitaTrinitatisPostGratiamProOmnibus ∧
    M.ordoModalis.possibile M.explicitaTrinitatisPostGratiamProOmnibus ∧
    (∀ g : GradusFidelis, M.explicitaTrinitatisAnteChristum g ↔ g = .maiorPraelatus) ∧
    M.implicitaTrinitatisAnteChristumMinores := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hTrinP, hCImpT, _, hNPosCST, hPost, hAntMai, hNAntMin, hImpMin, _⟩
  refine ⟨⟨hTrinP .pater, hTrinP .filius, hTrinP .spiritusSanctus⟩,
    hCImpT, hNPosCST, hPost, M.ordoModalis.supp_impl_poss _ hPost, ?_, hImpMin⟩
  intro g
  cases g
  · exact ⟨fun _ => rfl, fun _ => hAntMai⟩
  · exact ⟨fun h => False.elim (hNAntMin h), fun h => by cases h⟩

/--
@provenance st_id="II-II.q2.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Habitus", "Fides", "Beatitudo"]
@english_summary "Believing is a deliberate human act (actusHumanus, not actusHominis) of the intellect commanded by the will; moved by grace and formed by charity it is meritorious, whereas unformed faith or an act lacking free will is not meritorious."
-/
theorem thm_II_II_q2_a9 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.genusActusCredendi = GenusActus.actusHumanus ∧
    M.genusActusCredendi ≠ GenusActus.actusHominis ∧
    M.actusCredendiEstIntellectusImperatusAVoluntate ∧
    M.fidesFormataCumGratiaEtLiberoMeritoria ∧
    ¬ M.fidesInformisMeritoria ∧
    ¬ M.actusSineLiberoArbitrioMeritorius := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, hGen, hImp, hForm, hNInf, hNLib, _⟩
  refine ⟨hGen, ?_, hImp, hForm, hNInf, hNLib⟩
  rw [hGen]; decide

/--
@provenance st_id="II-II.q2.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Fides", "Voluntas", "SecundumQuid"]
@english_summary "Human reasons preceding and compelling assent diminish the merit of faith, whereas reasons sought consequently out of love for the truth believed do not diminish merit and instead increase it."
-/
theorem thm_II_II_q2_a10 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    (∀ o : OrdoRationisHumanae, M.ratioDiminuitMeritum o ↔ o = .praecedensAssensum) ∧
    M.ratioPraecedensCompellensDiminuit ∧
    M.refutatCredereSineRatione ∧
    M.ratioConsequensAugetMeritum ∧
    M.ratioConsequensExAmoreVeritatis := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, hDimP, hNDimC, hComp, hAug, ⟨hRef, _, hAmor, _⟩, _⟩
  refine ⟨?_, hComp, hRef, hAug, hAmor⟩
  intro o
  cases o
  · exact ⟨fun _ => rfl, fun _ => hDimP⟩
  · exact ⟨fun h => False.elim (hNDimC h), fun h => by cases h⟩

/--
@provenance st_id="II-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ConfessioFidei", "ActusHumanus", "Fides", "Simpliciter", "SecundumQuid", "VeritasPrima"]
@english_summary "Because outward actions belong to the virtue to whose end they are ordered (IP-0015), confession of faith is properly an act of faith manifesting divine truth, distinct from the interior act of believing as an exterior elicited or commanded act."
-/
theorem thm_II_II_q3_a1 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    M.ip.ip_0015_actusExteriorEtPraeceptumAffirmativum ∧
    M.confessioEstActusFidei ∧
    M.confessioOrdinaturAdFinemFidei ∧
    M.confessioManifestatioVeritatisDivinae ∧
    M.confessioElicitusVelImperatus ∧
    (let P : QualifiedPred Unit RespectusConfessionis :=
      { simpliciter := fun _ => M.confessioEstActusInteriorCredere
        secundumQuid := fun r _ =>
          match r with
          | .actusInteriorCredere => M.confessioEstActusInteriorCredere
          | .actusExteriorConfessio => M.confessioEstActusExterior }
     ¬ P.simpliciter () ∧ P.secundumQuid .actusExteriorConfessio ()) := by
  have h15 := resp_ip_0015 hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hExt, hNInt, hOrd, hActImp, hMan, hEli, _⟩
  refine ⟨h15, hActImp ⟨h15, hOrd⟩, hOrd, hMan, hEli, ?_⟩
  exact distinguo_simpliciter_secundumQuid
    { simpliciter := fun _ => M.confessioEstActusInteriorCredere
      secundumQuid := fun r _ =>
        match r with
        | RespectusConfessionis.actusInteriorCredere => M.confessioEstActusInteriorCredere
        | RespectusConfessionis.actusExteriorConfessio => M.confessioEstActusExterior }
    () RespectusConfessionis.actusExteriorConfessio hNInt hExt

/--
@provenance st_id="II-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ConfessioFidei", "LexDivina", "BonumCommune", "NecessariumExSuppositione", "Possibile", "SecundumQuid"]
@english_summary "Under genuine divine law (estLexVera), both negative and affirmative precepts bind semper, yet only the negative prohibition of denying faith binds ad semper; affirmative confession is suppositionally necessary pro loco et tempore when silence would harm God's honor or a neighbor's good."
-/
theorem thm_II_II_q3_a2 (M : II_II_Q01_Q03_DeFideState) (hB : RespondeoBody M) :
    estLexVera M.lexDivina ∧
    (∀ g : GenusPraecepti, M.praeceptumObligatSemper g) ∧
    (∀ g : GenusPraecepti, M.praeceptumObligatAdSemper g ↔ g = .negativum) ∧
    ¬ M.ordoModalis.possibile M.negatioFideiCompatibilisCumSalute ∧
    M.ordoModalis.necessariumExSuppositione M.confessioProLocoEtTemporeHonorisVelUtilitatis ∧
    M.ordoModalis.possibile M.confessioProLocoEtTemporeHonorisVelUtilitatis ∧
    (M.lexDivina.praecipit .negativum ∧ M.lexDivina.praecipit .affirmativum) := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hLex, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSemper, hAdNeg, hNAdAff, _, hNPosSal, hSuppConf, hPrNeg, hPrAff⟩
  refine ⟨hLex, hSemper, ?_, hNPosSal, hSuppConf, M.ordoModalis.supp_impl_poss _ hSuppConf, ⟨hPrNeg, hPrAff⟩⟩
  intro g
  cases g
  · exact ⟨fun _ => rfl, fun _ => hAdNeg⟩
  · exact ⟨fun h => False.elim (hNAdAff h), fun h => by cases h⟩

end FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide
