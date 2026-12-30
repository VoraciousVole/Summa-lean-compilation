import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Trinity

/-!
@provenance st_id="II-II.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "VeritasPrima", "ObiectumMateriale", "RatioFormalis", "Enuntiabile", "Credere", "Cogitatio", "Assensus", "Confessio", "Symbolum", "ArticulusFidei", "Scientia", "Beatitudo", "Habitus", "Ratio", "SecundumSe", "Simpliciter", "PerSe", "PerAccidens", "Possibile", "Natura", "Motus", "ActusHumanus", "Determinatio", "BonumCommune"]
@english_summary "Pure specification-only BlindB Lean 4 formalization of Summa Theologiae II-II, qq. 1-3 (De Fide: object of faith, interior act of believing, and exterior act of confession) with explicit non-bijective Disputatio encodings for II-II.q1.a1 and II-II.q2.a2."
-/
namespace FormalSumma.BlindB.II_II_Q01_Q03_DeFide

open FormalSumma.Kernel

/-! ### Auxiliary Thomistic taxonomies and Disputatio encodings -/

/-- Qualification separating the material object (`obiectumMateriale`) from the formal aspect (`ratioFormalisObiecti`) of a cognitive habit. -/
inductive RespectusObiecti where
  | obiectumMateriale
  | ratioFormalisObiecti
  deriving DecidableEq, Repr

/-- Dual aspect of faith's propositionality: incomplex on the part of the thing believed vs. complex on the part of the believer's intellect. -/
inductive RespectusComplexitatis where
  | exParteReiCreditae
  | exParteCredentis
  deriving DecidableEq, Repr

/-- Qualification separating incompatibility of science and faith in the same subject vs. compatibility across distinct subjects. -/
inductive RespectusScientiae where
  | idemSubiectumEodemTempore
  | diversaSubiecta
  deriving DecidableEq, Repr

/-- Qualification separating divine truth as unified in itself (`secundumSe`) vs. articulated for human intellect (`quoadNos`). -/
inductive RespectusArticulationis where
  | secundumSe
  | quoadNos
  deriving DecidableEq, Repr

/-- Qualification separating the invariant substance of articles of faith from their progressive explicit unfolding over time. -/
inductive RespectusTemporisFidei where
  | quantumAdSubstantiam
  | quantumAdExplicationem
  deriving DecidableEq, Repr

/-- Twofold ordering of the articles of faith toward eternal beatitude: Divinity and Humanity of Christ. -/
inductive SensusArticuliFidei where
  | adDivinitatem
  | adHumanitatemChristi
  deriving DecidableEq, Repr

/-- Six cognitive stances distinguished by inquiry (`cogitatio`), firm assent (`assensus`), and moving principle. -/
inductive ModusActusIntellectus where
  | intellectusPrincipiorum
  | scientiaDemonstrativa
  | dubitatio
  | suspicio
  | opinio
  | fides
  deriving DecidableEq, Repr

/-- Threefold relation within the single act of faith (`credere Deo`, `credere Deum`, `credere in Deum`). -/
inductive RespectusActusFidei where
  | credereDeo
  | credereDeum
  | credereInDeum
  deriving DecidableEq, Repr

/-- Distinction between primary truths of faith requiring explicit belief and secondary truths held implicitly. -/
inductive RespectusExpliciti where
  | primaCredibilia
  | secundariaCredibilia
  deriving DecidableEq, Repr

/-- Hierarchy of believers with respect to office and degree of explicit faith required. -/
inductive GradusFidelium where
  | maioresDoctores
  | minoresSimplices
  deriving DecidableEq, Repr

/-- Redemptive-historical dispensation governing explicitness of faith in Christ and the Trinity. -/
inductive DispensatioTemporis where
  | anteChristum
  | postChristum
  deriving DecidableEq, Repr

/-- Ordering of human reason relative to the will's assent of faith (`ratio praecedens` vs. `ratio consequens`). -/
inductive OrdoRationisHumanae where
  | ratioPraecedens
  | ratioConsequens
  deriving DecidableEq, Repr

/-- Aspect under which outward confession is compared to the interior act of faith. -/
inductive RespectusConfessionis where
  | actusInteriorCredere
  | actusExteriorConfessio
  | imperatumAFide
  deriving DecidableEq, Repr

/-- Classification of divine precepts into negative (binding always and for every moment) and affirmative (binding always, not for every moment). -/
inductive ModusPraecepti where
  | praeceptumNegativum
  | praeceptumAffirmativum
  deriving DecidableEq, Repr

/-- Disputatio reply taxonomy matching the corpus packet mapping tags. -/
inductive StatusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Structural counts and bijectivity flag for a Disputatio article. -/
structure DisputatioMeta where
  numObjectiones  : Nat
  numSedContra    : Nat
  numResponsiones : Nat
  estNonBijectiva : Bool
  deriving DecidableEq, Repr

/-- Objections of `II-II.q1.a1` (3 OBJ, 1 SC, 2 RES, `DirectResp:OBJ_2`). -/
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

/-- Explicit reply-to-objection mapping for `II-II.q1.a1`: `RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`. -/
def mapResQ1A1 : ResQ1A1 → ObjQ1A1
  | .res1 => .obj1
  | .res2 => .obj3

/-- Resolution status of each explicit `ad` reply in `II-II.q1.a1`. -/
def statusResQ1A1 : ResQ1A1 → StatusResponsionis
  | .res1 => .refutedPremise
  | .res2 => .refutedPremise

/-- Objection answered directly in the `respondeo` of `II-II.q1.a1` (`DirectResp:OBJ_2`). -/
def directRespQ1A1 (o : ObjQ1A1) : Prop :=
  o = ObjQ1A1.obj2

/-- Packet-faithful Disputatio metadata for `II-II.q1.a1`. -/
def metaDisputatio_II_II_q1_a1 : DisputatioMeta := {
  numObjectiones  := 3
  numSedContra    := 1
  numResponsiones := 2
  estNonBijectiva := true
}

/-- Explicit non-bijective Disputatio relation for `II-II.q1.a1`: injective partial reply map leaving `OBJ_2` resolved directly in `respondeo`. -/
def nonBijectivaQ1A1 : Prop :=
  metaDisputatio_II_II_q1_a1.numObjectiones = 3 ∧
  metaDisputatio_II_II_q1_a1.numSedContra = 1 ∧
  metaDisputatio_II_II_q1_a1.numResponsiones = 2 ∧
  metaDisputatio_II_II_q1_a1.estNonBijectiva = true ∧
  (∀ r1 r2 : ResQ1A1, mapResQ1A1 r1 = mapResQ1A1 r2 → r1 = r2) ∧
  (mapResQ1A1 ResQ1A1.res1 = ObjQ1A1.obj1 ∧ statusResQ1A1 ResQ1A1.res1 = StatusResponsionis.refutedPremise) ∧
  (mapResQ1A1 ResQ1A1.res2 = ObjQ1A1.obj3 ∧ statusResQ1A1 ResQ1A1.res2 = StatusResponsionis.refutedPremise) ∧
  (∃ o : ObjQ1A1, directRespQ1A1 o ∧ ∀ r : ResQ1A1, mapResQ1A1 r ≠ o)

/-- Objections of `II-II.q2.a2` (4 OBJ, 1 SC, 3 RES, `DirectResp:OBJ_2`). -/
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

/-- Explicit reply-to-objection mapping for `II-II.q2.a2`: `RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`, `RES_3 -> OBJ_4`. -/
def mapResQ2A2 : ResQ2A2 → ObjQ2A2
  | .res1 => .obj1
  | .res2 => .obj3
  | .res3 => .obj4

/-- Resolution status of each explicit `ad` reply in `II-II.q2.a2`. -/
def statusResQ2A2 : ResQ2A2 → StatusResponsionis
  | .res1 => .refutedPremise
  | .res2 => .refutedPremise
  | .res3 => .refutedPremise

/-- Objection answered directly in the `respondeo` of `II-II.q2.a2` (`DirectResp:OBJ_2`). -/
def directRespQ2A2 (o : ObjQ2A2) : Prop :=
  o = ObjQ2A2.obj2

/-- Packet-faithful Disputatio metadata for `II-II.q2.a2`. -/
def metaDisputatio_II_II_q2_a2 : DisputatioMeta := {
  numObjectiones  := 4
  numSedContra    := 1
  numResponsiones := 3
  estNonBijectiva := true
}

/-- Explicit non-bijective Disputatio relation for `II-II.q2.a2`: injective partial reply map leaving `OBJ_2` resolved directly in `respondeo`. -/
def nonBijectivaQ2A2 : Prop :=
  metaDisputatio_II_II_q2_a2.numObjectiones = 4 ∧
  metaDisputatio_II_II_q2_a2.numSedContra = 1 ∧
  metaDisputatio_II_II_q2_a2.numResponsiones = 3 ∧
  metaDisputatio_II_II_q2_a2.estNonBijectiva = true ∧
  (∀ r1 r2 : ResQ2A2, mapResQ2A2 r1 = mapResQ2A2 r2 → r1 = r2) ∧
  (mapResQ2A2 ResQ2A2.res1 = ObjQ2A2.obj1 ∧ statusResQ2A2 ResQ2A2.res1 = StatusResponsionis.refutedPremise) ∧
  (mapResQ2A2 ResQ2A2.res2 = ObjQ2A2.obj3 ∧ statusResQ2A2 ResQ2A2.res2 = StatusResponsionis.refutedPremise) ∧
  (mapResQ2A2 ResQ2A2.res3 = ObjQ2A2.obj4 ∧ statusResQ2A2 ResQ2A2.res3 = StatusResponsionis.refutedPremise) ∧
  (∃ o : ObjQ2A2, directRespQ2A2 o ∧ ∀ r : ResQ2A2, mapResQ2A2 r ≠ o)

/-! ### Core Specification Structure for `II_II_Q01_Q03_DeFide` -/

/-- Specification interface modeling the conceptual apparatus of `ST II-II, qq. 1-3` (*De Fide*) over universe `U`. -/
structure SpecII_II_Q01_Q03_DeFide (U : Type) where
  -- Kernel operators
  modalitas                     : OrdoModalis
  ratioFidei                    : Ratio
  naturaRationalis              : Natura U
  lexDivina                     : Lex U
  -- Sorts over U
  estDeus                       : U → Prop
  estVeritasPrima               : U → Prop
  estRes                        : U → Prop
  estEnuntiabile                : U → Prop
  estArticulus                  : U → Prop
  estSymbolum                   : U → Prop
  estSubiectum                  : U → Prop
  estActusCredendi              : U → Prop
  estActusConfessionis          : U → Prop
  estRatioHumana                : U → Prop
  estPraeceptum                 : U → Prop
  estAuctoritasEcclesiae        : U → Prop
  estSummusPontifex             : U → Prop
  estEpoca                      : U → Prop
  estTempusLocus                : U → Prop
  -- q1.a1: formal and material object of faith
  obiectumFidei                 : QualifiedPred U RespectusObiecti
  revelatioDivina               : U → Prop
  ordinaturAdDeum               : U → Prop
  -- q1.a2: incomplex reality vs. complex proposition
  obiectumComplexum             : QualifiedPred U RespectusComplexitatis
  crederePerEnuntiabile         : U → U → Prop
  significatRem                 : U → U → Prop
  terminaturAd                  : U → U → Prop
  -- q1.a3: exclusion of falsity from faith
  subestFidei                   : U → Prop
  estVerum                      : U → Prop
  estFalsum                     : U → Prop
  opinioErronea                 : U → Prop
  -- q1.a4: non-visibility of the object of faith
  statusViae                    : U → StatusViae
  estVisum                      : U → U → Prop
  estCreditum                   : U → U → Prop
  habetAssensum                 : U → U → Prop
  motusPerVoluntatem            : U → U → Prop
  -- q1.a5: incompatibility of science and faith in the same subject
  estScitum                     : U → U → Prop
  scibileEtCredibileSimul       : QualifiedPred (U × U) RespectusScientiae
  -- q1.a6: articulation of credibilia
  statusArticulationis          : PerSeNotumStatus
  distinctioArticulorum         : QualifiedPred U RespectusArticulationis
  habetSpecialemDifficultatem   : U → Prop
  divisioInArticulos            : Prop
  -- q1.a7: constancy of substance vs. growth of explication over time
  contineturInArticulis         : U → U → Prop
  articulatioTemporalis         : QualifiedPred U RespectusTemporisFidei
  preceditTempore               : U → U → Prop
  expliciteCreditaInEpoca       : U → U → Prop
  substantiaEademInEpoca        : U → U → Prop
  estPrimaVeritasCredita        : U → Prop
  -- q1.a8: formulation and number of articles (7 Divinity + 7 Humanity of Christ)
  sensusArticuli                : U → SensusArticuliFidei
  numArticuliDivinitatis        : Nat
  numArticuliHumanitatis        : Nat
  numArticuliTotales            : Nat
  pertinetAdBeatitudinem        : U → Prop
  personaTrinitatisArticulus    : PersonaDivina → U → Prop
  -- q1.a9: collection into a symbol (creed)
  collectioInSymbolo            : U → Prop
  breveEtClarumCompendium       : U → Prop
  regulaUnitatisContraErrores   : U → Prop
  servatSubstantiamFidei        : U → Prop
  -- q1.a10: authority of the Sovereign Pontiff to publish a symbol
  errorInsurgitContraFidem      : U → Prop
  determinatioFinalisFidei      : U → U → Prop
  potestasOrdinandiSymbolum     : U → Prop
  determinatioStatus            : U → Prop
  -- q2.a1: credere est cum assensione cogitare
  habetCogitationemInquisitivam : ModusActusIntellectus → Prop
  habetAssensumFirmum           : ModusActusIntellectus → Prop
  motusAbObiectoViso            : ModusActusIntellectus → Prop
  motusAbImperioVoluntatis      : ModusActusIntellectus → Prop
  -- q2.a2: single act under three aspects
  aspectusActusFidei            : U → RespectusActusFidei → Prop
  unusActusHabitusFidei         : U → Prop
  finisUltimusVoluntatis        : U → Prop
  adFormalemVeritatemPrimam     : U → Prop
  adMaterialemDeum              : U → Prop
  -- q2.a3: necessity of believing things above natural reason for salvation
  beatitudoSupernaturalis       : U → Prop
  supraRationemNaturalem        : U → Prop
  participatioScientiaeDivinae  : U → Prop
  necessariumAdSalutem          : U → Prop
  -- q2.a4: necessity of believing truths reachable by natural reason
  probabileRationeNaturali      : U → Prop
  relictumSoliRationi           : U → Prop
  cognosciturAPaucis            : U → Prop
  postLongumTempus              : U → Prop
  cumAdmixtioneErroris          : U → Prop
  sineHisInconvenientibus       : U → Prop
  -- q2.a5: explicit vs. implicit belief
  obligatioExplicite            : QualifiedPred U RespectusExpliciti
  teneturExplicite              : U → U → Prop
  teneturImplicite              : U → U → Prop
  inPraeparationeAnimi          : U → U → Prop
  -- q2.a6: unequal obligation to explicit faith
  gradusFidelis                 : U → GradusFidelium
  mensuraExplicationis          : U → Nat
  habetOfficiumDocendi          : U → Prop
  inFideMaiorum                 : U → U → Prop
  -- q2.a7: explicit faith in Christ before and after the Incarnation
  dispensatio                   : U → DispensatioTemporis
  mysteriumChristi              : U
  teneturExpliciteAd            : U → U → U → Prop
  teneturImpliciteAd            : U → U → U → Prop
  -- q2.a8: explicit faith in the Trinity before and after the Incarnation
  mysteriumTrinitatis           : U
  significatPersonam            : U → PersonaDivina → Prop
  -- q2.a9: meritoriousness of the act of faith
  genusActusFidei               : U → GenusActus
  actusIntellectus              : U → Prop
  imperaturAVoluntate           : U → Prop
  motusAGratia                  : U → Prop
  fidesFormataCaritate          : U → Prop
  fidesInformis                 : U → Prop
  estMeritoriusVitaeAeternae    : U → Prop
  -- q2.a10: human reason preceding vs. following assent
  ordoRationis                  : U → OrdoRationisHumanae
  diminuitMeritumFidei          : U → Prop
  augetMeritumFidei             : U → Prop
  refutatCredereSineRatione     : U → Prop
  inquirereExAmoreVeritatis     : U → Prop
  -- q3.a1: confession as an exterior act of faith
  ordinaturAdFinemFidei         : U → Prop
  aspectusConfessionis          : QualifiedPred U RespectusConfessionis
  imperaturAFide                : U → Prop
  actusVirtutisFidei            : U → Prop
  manifestatioVeritatisDivinae  : U → Prop
  -- q3.a2: necessity of confession of faith for salvation
  modusPraecepti                : U → ModusPraecepti
  praeceptumConfessionis        : U
  praeceptumNegationis          : U
  obligatSemper                 : U → Prop
  obligatInOmniTempore          : U → Prop
  honorDeiVelUtilitasProximi    : U → Prop
  obligatProLocoEtTempore       : U → U → Prop
  negatioFidei                  : U → Prop
  compatibileCumSalute          : U → Prop

/-! ### Per-Article Bilingual Specifications (`II-II.q1.a1` through `II-II.q3.a2`) -/

/--
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "VeritasPrima", "ObiectumMateriale", "RatioFormalis", "RevelatioDivina", "Habitus", "Ratio", "SecundumSe"]
@english_summary "The formal aspect of the object of faith is the First Truth, and its material object comprises God primarily and other things only as ordered to God. Encodes the non-bijective Disputatio structure (3 OBJ, 1 SC, 2 RES, DirectResp:OBJ_2)."
-/
def thesis_II_II_q1_a1 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  nonBijectivaQ1A1 ∧
  (∀ x : U, S.obiectumFidei.secundumQuid RespectusObiecti.ratioFormalisObiecti x ↔
    (S.estVeritasPrima x ∧ S.revelatioDivina x)) ∧
  (∀ x : U, S.obiectumFidei.secundumQuid RespectusObiecti.obiectumMateriale x →
    (S.estDeus x ∨ S.ordinaturAdDeum x)) ∧
  (∀ x : U, S.subestFidei x →
    (S.revelatioDivina x ∧ (S.estDeus x ∨ S.ordinaturAdDeum x)))

/--
@provenance st_id="II-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "VeritasPrima", "Enuntiabile", "Res", "Incomplexum", "Complexum", "ActusHumanus", "Ratio"]
@english_summary "On the part of the thing believed, the object of faith is simple (the First Truth); on the part of the believer's intellect, it is complex (a proposition, enuntiabile), yet the act of believing terminates at the reality signified rather than at the proposition itself."
-/
def thesis_II_II_q1_a2 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ x : U, S.estVeritasPrima x →
    ¬ S.obiectumComplexum.secundumQuid RespectusComplexitatis.exParteReiCreditae x) ∧
  (∀ p : U, S.estEnuntiabile p ∧ S.subestFidei p →
    S.obiectumComplexum.secundumQuid RespectusComplexitatis.exParteCredentis p) ∧
  (∀ (a p r : U), S.estActusCredendi a ∧ S.estEnuntiabile p ∧ S.estRes r ∧
    S.crederePerEnuntiabile a p ∧ S.significatRem p r →
    (S.terminaturAd a r ∧ ¬ S.terminaturAd a p))

/--
@provenance st_id="II-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "VeritasPrima", "Falsum", "RatioFormalis", "Habitus", "Possibile", "PerSe"]
@english_summary "Because nothing falls under faith except through its formal aspect of First Truth, which cannot contain falsity, nothing false can possibly come under the habit of faith; assent to a falsehood belongs only to erroneous opinion."
-/
def thesis_II_II_q1_a3 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ p : U, ¬ S.modalitas.possibile (S.subestFidei p ∧ S.estFalsum p)) ∧
  (∀ p : U, S.subestFidei p → (S.estVerum p ∧ ¬ S.estFalsum p)) ∧
  (∀ p : U, S.estFalsum p ∧ S.opinioErronea p → ¬ S.subestFidei p)

/--
@provenance st_id="II-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Visum", "Assensus", "Intellectus", "Voluntas", "StatusViae", "Beatitudo", "Possibile", "Simpliciter"]
@english_summary "Faith implies firm assent of the intellect through the will rather than through the evident object itself; hence it is impossible for the same object to be simultaneously both seen and believed by the same subject, separating in-via faith from beatific vision."
-/
def thesis_II_II_q1_a4 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ (s x : U), S.estSubiectum s →
    ¬ S.modalitas.possibile (S.estVisum s x ∧ S.estCreditum s x)) ∧
  (∀ (s x : U), S.estCreditum s x →
    (S.habetAssensum s x ∧ S.motusPerVoluntatem s x ∧ S.statusViae s = StatusViae.inVia)) ∧
  (∀ (s x : U), S.statusViae s = StatusViae.comprehensorBeatus ∧ S.estVisum s x →
    ¬ S.estCreditum s x)

/--
@provenance st_id="II-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Scientia", "PerSe", "Visum", "Simpliciter", "SecundumQuid", "Possibile", "Ratio"]
@english_summary "Because demonstrated science derives from self-evident and seen principles, the same thing cannot be simultaneously known by science and believed by faith by the same person; yet across distinct persons, what one knows by demonstration another may hold by faith."
-/
def thesis_II_II_q1_a5 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ (s x : U), S.estScitum s x → S.estVisum s x) ∧
  (∀ (s x : U), S.estSubiectum s →
    ¬ S.modalitas.possibile (S.estScitum s x ∧ S.estCreditum s x)) ∧
  (∀ (s x : U),
    ¬ S.scibileEtCredibileSimul.secundumQuid RespectusScientiae.idemSubiectumEodemTempore (s, x)) ∧
  (∃ (s1 s2 x : U), s1 ≠ s2 ∧ S.estSubiectum s1 ∧ S.estSubiectum s2 ∧
    S.estScitum s1 x ∧ S.estCreditum s2 x ∧
    S.scibileEtCredibileSimul.secundumQuid RespectusScientiae.diversaSubiecta (s1, x))

/--
@provenance st_id="II-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "VeritasPrima", "SecundumSe", "QuoadNos", "Ratio", "Simpliciter", "Conveniens"]
@english_summary "Though divine truth is one and unified in itself (secundum se), relative to human intellect (quoad nos) things of faith are fittingly divided into distinct articles according to distinct aspects of special difficulty tending toward divine truth."
-/
def thesis_II_II_q1_a6 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  S.modalitas.conveniens S.divisioInArticulos ∧
  (∀ x : U, S.subestFidei x →
    ¬ S.distinctioArticulorum.secundumQuid RespectusArticulationis.secundumSe x) ∧
  (∀ a : U, S.estArticulus a →
    (S.distinctioArticulorum.secundumQuid RespectusArticulationis.quoadNos a ∧
     S.habetSpecialemDifficultatem a)) ∧
  (S.statusArticulationis.quoadSe ∧ ¬ S.statusArticulationis.quoadNos ∧ S.divisioInArticulos)

/--
@provenance st_id="II-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "VeritasPrima", "SecundumSe", "Substantia", "Explicatio", "Ratio", "Simpliciter"]
@english_summary "In substance the articles of faith remain invariant across all times, all being implicitly contained in the primary truths of God's existence and providence; yet in explicit unfolding, the number of articles has increased over successive epochs of revelation."
-/
def thesis_II_II_q1_a7 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ x : U, S.subestFidei x →
    ¬ S.articulatioTemporalis.secundumQuid RespectusTemporisFidei.quantumAdSubstantiam x) ∧
  (∀ (t1 t2 : U), S.estEpoca t1 ∧ S.estEpoca t2 ∧ S.preceditTempore t1 t2 →
    S.substantiaEademInEpoca t1 t2) ∧
  (∃ (t1 t2 a : U), S.estEpoca t1 ∧ S.estEpoca t2 ∧ S.preceditTempore t1 t2 ∧
    S.estArticulus a ∧
    S.articulatioTemporalis.secundumQuid RespectusTemporisFidei.quantumAdExplicationem a ∧
    ¬ S.expliciteCreditaInEpoca t1 a ∧ S.expliciteCreditaInEpoca t2 a) ∧
  (∀ x : U, S.subestFidei x →
    ∃ p : U, S.estPrimaVeritasCredita p ∧ S.contineturInArticulis p x)

/--
@provenance st_id="II-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Divinitas", "HumanitasChristi", "Beatitudo", "Conveniens", "PersonaDivina", "SecundumSe"]
@english_summary "The articles of faith are fittingly arranged around the vision of eternal beatitude into two groups: seven pertaining to the Divinity (unity, Trinity of Persons, and works of nature, grace, and glory) and seven pertaining to the Humanity of Christ."
-/
def thesis_II_II_q1_a8 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ a : U, S.estArticulus a →
    (S.pertinetAdBeatitudinem a ∧
     (S.sensusArticuli a = SensusArticuliFidei.adDivinitatem ∨
      S.sensusArticuli a = SensusArticuliFidei.adHumanitatemChristi))) ∧
  S.modalitas.conveniens
    (S.numArticuliDivinitatis = 7 ∧
     S.numArticuliHumanitatis = 7 ∧
     S.numArticuliTotales = S.numArticuliDivinitatis + S.numArticuliHumanitatis) ∧
  (∀ p : PersonaDivina, ∃ a : U,
    S.estArticulus a ∧
    S.sensusArticuli a = SensusArticuliFidei.adDivinitatem ∧
    S.personaTrinitatisArticulus p a)

/--
@provenance st_id="II-II.q1.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "ArticulusFidei", "Fides", "Conveniens", "BonumCommune", "Ratio", "Substantia"]
@english_summary "It is fitting that the articles of faith be gathered into a symbol (creed) providing a brief, clear summary of Sacred Scripture for all faithful and a uniform rule against rising errors, while preserving the underlying substance of faith."
-/
def thesis_II_II_q1_a9 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∃ sym : U, S.estSymbolum sym ∧
    S.modalitas.conveniens (S.collectioInSymbolo sym) ∧
    S.breveEtClarumCompendium sym ∧
    S.regulaUnitatisContraErrores sym ∧
    S.servatSubstantiamFidei sym

/--
@provenance st_id="II-II.q1.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "SummusPontifex", "Determinatio", "BonumCommune", "Fides", "Substantia", "Ratio"]
@english_summary "Because a single faith must be held uniformly by the whole Church, issuing a new edition of a symbol to determine matters of faith against rising errors belongs properly to the authority of the Sovereign Pontiff, while keeping the substance of faith unchanged."
-/
def thesis_II_II_q1_a10 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ sym : U, S.estSymbolum sym → S.servatSubstantiamFidei sym) ∧
  (∀ (e p : U), S.errorInsurgitContraFidem e ∧ S.estAuctoritasEcclesiae p ∧
    S.determinatioFinalisFidei p e →
      (S.estSummusPontifex p ∧ S.potestasOrdinandiSymbolum p ∧ S.determinatioStatus e))

/--
@provenance st_id="II-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Credere", "Cogitatio", "Assensus", "Intellectus", "Voluntas", "Scientia", "Opinio", "ActusHumanus"]
@english_summary "To believe is to think with assent: unlike understanding and science (firm assent without ongoing inquiry) or doubt, suspicion, and opinion (inquiry without firm assent), faith joins inquisitive thought with firm assent moved by the will's command."
-/
def thesis_II_II_q2_a1 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (S.habetAssensumFirmum ModusActusIntellectus.intellectusPrincipiorum ∧
   S.motusAbObiectoViso ModusActusIntellectus.intellectusPrincipiorum ∧
   ¬ S.habetCogitationemInquisitivam ModusActusIntellectus.intellectusPrincipiorum) ∧
  (S.habetAssensumFirmum ModusActusIntellectus.scientiaDemonstrativa ∧
   S.motusAbObiectoViso ModusActusIntellectus.scientiaDemonstrativa ∧
   ¬ S.habetCogitationemInquisitivam ModusActusIntellectus.scientiaDemonstrativa) ∧
  (S.habetCogitationemInquisitivam ModusActusIntellectus.dubitatio ∧
   ¬ S.habetAssensumFirmum ModusActusIntellectus.dubitatio) ∧
  (S.habetCogitationemInquisitivam ModusActusIntellectus.suspicio ∧
   ¬ S.habetAssensumFirmum ModusActusIntellectus.suspicio) ∧
  (S.habetCogitationemInquisitivam ModusActusIntellectus.opinio ∧
   ¬ S.habetAssensumFirmum ModusActusIntellectus.opinio) ∧
  (S.habetCogitationemInquisitivam ModusActusIntellectus.fides ∧
   S.habetAssensumFirmum ModusActusIntellectus.fides ∧
   ¬ S.motusAbObiectoViso ModusActusIntellectus.fides ∧
   S.motusAbImperioVoluntatis ModusActusIntellectus.fides)

/--
@provenance st_id="II-II.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Credere", "VeritasPrima", "ObiectumMateriale", "RatioFormalis", "Voluntas", "Habitus", "Motus", "Beatitudo"]
@english_summary "Believing God (formal object), believing a God (material object), and believing in God (will tending toward God as ultimate end) are three respects of one single act of faith rather than three distinct acts. Encodes the non-bijective Disputatio structure (4 OBJ, 1 SC, 3 RES, DirectResp:OBJ_2)."
-/
def thesis_II_II_q2_a2 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  nonBijectivaQ2A2 ∧
  (∀ a : U, S.estActusCredendi a →
    (S.unusActusHabitusFidei a ∧
     (S.aspectusActusFidei a RespectusActusFidei.credereDeo ↔ S.adFormalemVeritatemPrimam a) ∧
     (S.aspectusActusFidei a RespectusActusFidei.credereDeum ↔ S.adMaterialemDeum a) ∧
     (S.aspectusActusFidei a RespectusActusFidei.credereInDeum ↔ S.finisUltimusVoluntatis a)))

/--
@provenance st_id="II-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Ratio", "Natura", "Beatitudo", "Participatio", "Possibile", "Motus", "StatusViae"]
@english_summary "Because human rational nature is ordered to supernatural beatitude exceeding natural reason, it is necessary by suppositional necessity for salvation that man receive a higher participation of divine knowledge by believing truths above natural reason."
-/
def thesis_II_II_q2_a3 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ x : U, S.beatitudoSupernaturalis x ∧ S.supraRationemNaturalem x →
    (S.participatioScientiaeDivinae x ∧
     S.modalitas.necessariumExSuppositione (S.necessariumAdSalutem x) ∧
     ¬ S.modalitas.necessariumAbsolute (S.necessariumAdSalutem x))

/--
@provenance st_id="II-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Ratio", "Natura", "Possibile", "Beatitudo", "BonumCommune", "Simpliciter"]
@english_summary "It is necessary by suppositional necessity for salvation that man accept by faith even truths about God reachable by natural reason, lest knowledge of God be limited to a few, attained only after long time, and mixed with frequent error."
-/
def thesis_II_II_q2_a4 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ x : U, S.probabileRationeNaturali x ∧ S.subestFidei x →
    (S.modalitas.necessariumExSuppositione (S.necessariumAdSalutem x) ∧
     S.sineHisInconvenientibus x ∧
     (S.relictumSoliRationi x →
       (S.cognosciturAPaucis x ∧ S.postLongumTempus x ∧ S.cumAdmixtioneErroris x)))

/--
@provenance st_id="II-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Explicite", "Implicite", "Lex", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Under the precepts of divine law, man is bound to believe primary truths of faith explicitly at all times, whereas secondary truths virtually contained therein need only be held implicitly in readiness of mind."
-/
def thesis_II_II_q2_a5 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  estLexVera S.lexDivina ∧
  (∀ x : U, S.obligatioExplicite.secundumQuid RespectusExpliciti.primaCredibilia x →
    ∀ s : U, S.estSubiectum s → S.teneturExplicite s x) ∧
  (∀ x : U, S.obligatioExplicite.secundumQuid RespectusExpliciti.secundariaCredibilia x →
    ¬ S.obligatioExplicite.simpliciter x ∧
    ∀ s : U, S.estSubiectum s → (S.inPraeparationeAnimi s x → S.teneturImplicite s x))

/--
@provenance st_id="II-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Explicite", "Implicite", "RevelatioDivina", "BonumCommune", "Habitus", "Ratio"]
@english_summary "Not all believers are equally bound to explicit faith: teachers and superiors charged with instructing others must hold fuller explicit knowledge, while the simple may hold secondary matters implicitly in the faith of their superiors grounded in divine revelation."
-/
def thesis_II_II_q2_a6 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∃ (m s : U), S.estSubiectum m ∧ S.estSubiectum s ∧
    S.gradusFidelis m = GradusFidelium.maioresDoctores ∧
    S.gradusFidelis s = GradusFidelium.minoresSimplices ∧
    S.habetOfficiumDocendi m ∧
    ¬ S.habetOfficiumDocendi s ∧
    S.mensuraExplicationis s < S.mensuraExplicationis m ∧
    (∀ x : U, S.subestFidei x ∧
      S.obligatioExplicite.secundumQuid RespectusExpliciti.secundariaCredibilia x →
        S.inFideMaiorum s x)

/--
@provenance st_id="II-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Explicite", "Implicite", "Christus", "Beatitudo", "SecundumQuid", "Possibile"]
@english_summary "After the coming of Christ, all believers are bound to explicit faith in the mystery of Christ; before His coming, leaders held it explicitly while the simple held it implicitly within faith in divine providence."
-/
def thesis_II_II_q2_a7 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ (t s : U), S.estEpoca t ∧ S.dispensatio t = DispensatioTemporis.postChristum ∧
    S.estSubiectum s →
      S.modalitas.necessariumExSuppositione (S.teneturExpliciteAd t s S.mysteriumChristi)) ∧
  (∀ (t s : U), S.estEpoca t ∧ S.dispensatio t = DispensatioTemporis.anteChristum ∧
    S.estSubiectum s ∧ S.gradusFidelis s = GradusFidelium.maioresDoctores →
      S.teneturExpliciteAd t s S.mysteriumChristi) ∧
  (∀ (t s : U), S.estEpoca t ∧ S.dispensatio t = DispensatioTemporis.anteChristum ∧
    S.estSubiectum s ∧ S.gradusFidelis s = GradusFidelium.minoresSimplices →
      (S.teneturImpliciteAd t s S.mysteriumChristi ∧
       ¬ S.teneturExpliciteAd t s S.mysteriumChristi))

/--
@provenance st_id="II-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fides", "Trinitas", "PersonaDivina", "Explicite", "Implicite", "Christus", "Possibile"]
@english_summary "Because explicit belief in the mystery of Christ is impossible without belief in the Trinity of Divine Persons, after the revelation of grace all are bound to explicit faith in the Trinity, whereas before Christ leaders held it explicitly and the simple implicitly."
-/
def thesis_II_II_q2_a8 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ p : PersonaDivina, S.significatPersonam S.mysteriumTrinitatis p) ∧
  (∀ (t s : U), S.estEpoca t ∧ S.estSubiectum s →
    ¬ S.modalitas.possibile
      (S.teneturExpliciteAd t s S.mysteriumChristi ∧
       ¬ S.teneturExpliciteAd t s S.mysteriumTrinitatis)) ∧
  (∀ (t s : U), S.estEpoca t ∧ S.dispensatio t = DispensatioTemporis.postChristum ∧
    S.estSubiectum s →
      S.modalitas.necessariumExSuppositione (S.teneturExpliciteAd t s S.mysteriumTrinitatis)) ∧
  (∀ (t s : U), S.estEpoca t ∧ S.dispensatio t = DispensatioTemporis.anteChristum ∧
    S.estSubiectum s ∧ S.gradusFidelis s = GradusFidelium.maioresDoctores →
      S.teneturExpliciteAd t s S.mysteriumTrinitatis) ∧
  (∀ (t s : U), S.estEpoca t ∧ S.dispensatio t = DispensatioTemporis.anteChristum ∧
    S.estSubiectum s ∧ S.gradusFidelis s = GradusFidelium.minoresSimplices →
      (S.teneturImpliciteAd t s S.mysteriumTrinitatis ∧
       ¬ S.teneturExpliciteAd t s S.mysteriumTrinitatis))

/--
@provenance st_id="II-II.q2.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Credere", "Meritum", "ActusHumanus", "Intellectus", "Voluntas", "Caritas", "Habitus", "Beatitudo"]
@english_summary "Although directly an act of the intellect, believing is a deliberate human act commanded by free will; moved by grace and formed by charity it is meritorious of eternal life, whereas unformed faith lacks such merit."
-/
def thesis_II_II_q2_a9 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ a : U, S.estActusCredendi a →
    (S.genusActusFidei a = GenusActus.actusHumanus ∧
     S.actusIntellectus a ∧
     S.imperaturAVoluntate a)) ∧
  (∀ a : U, S.estActusCredendi a ∧ S.motusAGratia a ∧ S.fidesFormataCaritate a →
    S.estMeritoriusVitaeAeternae a) ∧
  (∀ a : U, S.estActusCredendi a ∧ S.fidesInformis a →
    ¬ S.estMeritoriusVitaeAeternae a)

/--
@provenance st_id="II-II.q2.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Meritum", "Fides", "Voluntas", "Credere", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Human reason preceding the will's assent—refusing to believe except on natural proof—diminishes the merit of faith; human reason following firm assent on divine authority out of love for the truth believed does not diminish, and rather increases, merit."
-/
def thesis_II_II_q2_a10 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ r : U, S.estRatioHumana r ∧
    S.ordoRationis r = OrdoRationisHumanae.ratioPraecedens ∧
    S.refutatCredereSineRatione r →
      S.diminuitMeritumFidei r) ∧
  (∀ r : U, S.estRatioHumana r ∧
    S.ordoRationis r = OrdoRationisHumanae.ratioConsequens ∧
    S.inquirereExAmoreVeritatis r →
      (¬ S.diminuitMeritumFidei r ∧ S.augetMeritumFidei r))

/--
@provenance st_id="II-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Confessio", "Fides", "ActusHumanus", "Habitus", "SecundumQuid", "Ratio", "VeritasPrima"]
@english_summary "Outward actions belong properly to the virtue to whose end they are ordered; therefore confession of faith, commanded by faith and ordered to manifesting divine truth, is properly an act of faith distinct from its interior act of believing."
-/
def thesis_II_II_q3_a1 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ c : U, S.estActusConfessionis c →
    (S.ordinaturAdFinemFidei c ∧
     S.manifestatioVeritatisDivinae c ∧
     S.imperaturAFide c ∧
     S.actusVirtutisFidei c ∧
     S.aspectusConfessionis.secundumQuid RespectusConfessionis.actusExteriorConfessio c ∧
     S.aspectusConfessionis.secundumQuid RespectusConfessionis.imperatumAFide c ∧
     ¬ S.aspectusConfessionis.secundumQuid RespectusConfessionis.actusInteriorCredere c)

/--
@provenance st_id="II-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Confessio", "Lex", "Fides", "BonumCommune", "Beatitudo", "Determinatio", "Possibile", "ActusHumanus"]
@english_summary "Confession of faith falls under an affirmative divine precept: unlike the negative prohibition against denying faith (binding at every moment), confession is necessary for salvation in due time and place whenever omission would detract from God's honor or a neighbor's profit."
-/
def thesis_II_II_q3_a2 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  estLexVera S.lexDivina ∧
  S.estPraeceptum S.praeceptumNegationis ∧
  S.estPraeceptum S.praeceptumConfessionis ∧
  S.modusPraecepti S.praeceptumNegationis = ModusPraecepti.praeceptumNegativum ∧
  S.modusPraecepti S.praeceptumConfessionis = ModusPraecepti.praeceptumAffirmativum ∧
  (S.obligatSemper S.praeceptumNegationis ∧
   S.obligatInOmniTempore S.praeceptumNegationis ∧
   ∀ a : U, S.negatioFidei a → ¬ S.modalitas.possibile (S.compatibileCumSalute a)) ∧
  (S.obligatSemper S.praeceptumConfessionis ∧
   ¬ S.obligatInOmniTempore S.praeceptumConfessionis ∧
   ∀ l : U, S.estTempusLocus l ∧ S.honorDeiVelUtilitasProximi l →
     S.modalitas.necessariumExSuppositione (S.obligatProLocoEtTempore S.praeceptumConfessionis l))

end FormalSumma.BlindB.II_II_Q01_Q03_DeFide
